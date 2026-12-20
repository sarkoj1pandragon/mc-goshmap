// JDK 17 + ASM 9.9.1. From the repository root:
// java -cp <asm-9.9.1.jar> compat/tacznpcs-rs01/BuildRs01.java
import java.io.*;
import java.nio.file.*;
import java.security.MessageDigest;
import java.util.HexFormat;
import java.util.zip.*;
import org.objectweb.asm.*;
import static org.objectweb.asm.Opcodes.*;

class BuildRs01 {
    private static final String NPC = "mod/cdv/tnpc/entity/AutoGunOperator";
    private static final String GOAL = NPC + "$AvoidWhileReloadingGoal";
    private static final String BASE = "32ef9854e976ea93ed58282e08aaf84a6e6ac3268534e11717322e7d51d843e9";

    // The avoidance goal clears the target while navigating away. A stationary
    // sentry cannot finish that path. Keep normal reloading and firing intact.
    private static byte[] patch(byte[] original) {
        var reader = new ClassReader(original);
        var writer = new ClassWriter(reader, ClassWriter.COMPUTE_MAXS);
        var visitor = new ClassVisitor(ASM9, writer) {
            int changes;

            @Override
            public MethodVisitor visitMethod(int access, String name, String desc,
                                             String signature, String[] exceptions) {
                var method = super.visitMethod(access, name, desc, signature, exceptions);
                // Forge 1.20.1 SRG: Goal.canUse()
                if (!name.equals("m_8036_") || !desc.equals("()Z")) return method;
                changes++;
                return new MethodVisitor(ASM9, method) {
                    private void hasTag(String tag) {
                        visitVarInsn(ALOAD, 0);
                        visitFieldInsn(GETFIELD, GOAL, "this$0", "L" + NPC + ";");
                        // Entity.getTags()
                        visitMethodInsn(INVOKEVIRTUAL, NPC, "m_19880_", "()Ljava/util/Set;", false);
                        visitLdcInsn(tag);
                        visitMethodInsn(INVOKEINTERFACE, "java/util/Set", "contains", "(Ljava/lang/Object;)Z", true);
                    }

                    @Override
                    public void visitCode() {
                        super.visitCode();
                        Label vanilla = new Label(), stay = new Label();
                        // spawn/init tags RS-01 at test and field points. entity/unlock removes guard.
                        hasTag("gosh.en.smoke");
                        visitJumpInsn(IFEQ, vanilla);
                        hasTag("gosh.en.guard");
                        visitJumpInsn(IFNE, stay);
                        hasTag("gosh.en.hold");
                        visitJumpInsn(IFEQ, vanilla);
                        visitLabel(stay);
                        visitFrame(F_SAME, 0, null, 0, null);
                        visitInsn(ICONST_0);
                        visitInsn(IRETURN);
                        visitLabel(vanilla);
                        visitFrame(F_SAME, 0, null, 0, null);
                    }
                };
            }
        };
        reader.accept(visitor, 0);
        if (visitor.changes != 1) throw new IllegalStateException("Unexpected canUse method count");
        return writer.toByteArray();
    }

    public static void main(String[] args) throws Exception {
        String jar = "tacznpcs-2.1.0-1.20.1.jar";
        byte[] base = Files.readAllBytes(Path.of("compat/tacznpcs-clock", jar));
        if (!HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(base)).equals(BASE)) {
            throw new IOException("Expected the repository's 2.1.0 clock patch");
        }
        var buffer = new ByteArrayOutputStream();
        boolean patched = false;
        try (var in = new ZipInputStream(new ByteArrayInputStream(base));
             var out = new ZipOutputStream(buffer)) {
            for (ZipEntry entry; (entry = in.getNextEntry()) != null;) {
                var copy = new ZipEntry(entry.getName());
                copy.setTimeLocal(entry.getTimeLocal());
                out.putNextEntry(copy);
                if (entry.getName().equals(GOAL + ".class")) {
                    out.write(patch(in.readAllBytes()));
                    patched = true;
                } else {
                    in.transferTo(out);
                }
                out.closeEntry();
            }
        }
        if (!patched) throw new IOException("Missing " + GOAL);
        Files.write(Path.of("compat/tacznpcs-rs01", jar), buffer.toByteArray());
    }
}
