import java.nio.file.Files;
import java.nio.file.Path;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.tree.*;
import static org.objectweb.asm.Opcodes.*;

// Build-time only. Keep the mod's original drawing code, public API and kill events.
final class PatchHud {
    private static final String CLIENT = "com/hlhtstudios/taczcustomdeath/client/";
    private static final String MSG = CLIENT + "KillHUD$KillMessage";
    private static final String WIDTHS = CLIENT + "IconWidths";
    private static final String ICON = "Lnet/minecraft/resources/ResourceLocation;";
    private static final String FIELD = "gosh$iconWidths";

    private static FieldInsnNode widths(int opcode) {
        return new FieldInsnNode(opcode, MSG, FIELD, "L" + WIDTHS + ";");
    }

    private static MethodInsnNode read() {
        return new MethodInsnNode(INVOKESTATIC, WIDTHS, "read", "(" + ICON + ")L" + WIDTHS + ";");
    }

    private static void patchRender(MethodNode render) {
        // 1.0.2c uses slot 11 for the message and 12 for the uncropped width.
        if (render.tryCatchBlocks.size() != 1) throw new IllegalStateException("Unexpected render block");
        var block = render.tryCatchBlocks.remove(0);
        var code = render.instructions;
        var exit = block.end.getNext();
        while (exit != null && exit.getOpcode() < 0) exit = exit.getNext();
        if (!(exit instanceof JumpInsnNode jump) || exit.getOpcode() != GOTO)
            throw new IllegalStateException("Unexpected image fallback");
        var resume = jump.label;
        // Replace both the per-frame NativeImage allocation and its exception handler.
        while (block.start.getNext() != resume) code.remove(block.start.getNext());
        render.localVariables.removeIf(v -> !code.contains(v.start) || !code.contains(v.end));

        var load = new InsnList();
        var ready = new LabelNode();
        load.add(new VarInsnNode(ALOAD, 11));
        load.add(widths(GETFIELD));
        load.add(new JumpInsnNode(IFNONNULL, ready));
        load.add(new VarInsnNode(ALOAD, 11));
        load.add(new VarInsnNode(ALOAD, 11));
        load.add(new FieldInsnNode(GETFIELD, MSG, "weaponIcon", ICON));
        load.add(read());
        load.add(widths(PUTFIELD));
        load.add(ready);
        load.add(new VarInsnNode(ALOAD, 11));
        load.add(widths(GETFIELD));
        load.add(new FieldInsnNode(GETFIELD, WIDTHS, "total", "I"));
        load.add(new VarInsnNode(ISTORE, 12));
        code.insertBefore(resume, load);

        // The layout expression now reads msg.gosh$iconWidths.visible.
        int calls = 0;
        for (var insn : code.toArray()) {
            if (insn instanceof MethodInsnNode m && m.name.equals("getVisibleIconWidth")
                    && m.getPrevious() instanceof FieldInsnNode f && f.name.equals("weaponIcon")) {
                code.set(f, widths(GETFIELD));
                code.set(m, new FieldInsnNode(GETFIELD, WIDTHS, "visible", "I"));
                ++calls;
            }
        }
        if (calls != 1) throw new IllegalStateException("Unexpected width calls");
    }

    private static void patch(Path path) throws Exception {
        var node = new ClassNode();
        new ClassReader(Files.readAllBytes(path)).accept(node, ClassReader.SKIP_FRAMES);
        if (node.name.equals(MSG)) {
            node.visitField(ACC_SYNTHETIC, FIELD, "L" + WIDTHS + ";", null, null);
        } else {
            var render = node.methods.stream().filter(m -> m.name.equals("render")).findFirst().orElseThrow();
            patchRender(render);
            var api = node.methods.stream().filter(m -> m.name.equals("getVisibleIconWidth")).findFirst().orElseThrow();
            api.instructions.clear();
            api.tryCatchBlocks.clear();
            api.localVariables.clear();
            api.instructions.add(new VarInsnNode(ALOAD, 0));
            api.instructions.add(read());
            api.instructions.add(new FieldInsnNode(GETFIELD, WIDTHS, "visible", "I"));
            api.instructions.add(new InsnNode(IRETURN));
        }
        var writer = new ClassWriter(ClassWriter.COMPUTE_FRAMES);
        node.accept(writer);
        Files.write(path, writer.toByteArray());
    }

    public static void main(String[] args) throws Exception {
        for (String path : args) patch(Path.of(path));
    }
}
