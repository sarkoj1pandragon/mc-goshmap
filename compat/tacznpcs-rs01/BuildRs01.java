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
    private static final String FIRE = "mod/cdv/tnpc/entity/goal/FireAtNearestTargetGoal";
    private static final String STATE = FIRE + "$GunState";
    private static final String RESULT = "com/tacz/guns/api/entity/ShootResult";
    private static final String GUN = "com/tacz/guns/api/item/IGun";
    private static final String STACK = "Lnet/minecraft/world/item/ItemStack;";
    private static final String BASE = "32ef9854e976ea93ed58282e08aaf84a6e6ac3268534e11717322e7d51d843e9";

    // Goals are constructed before spawn/init equips and tags the NPC. At tick
    // entry the original locals 1 and 2 are still free. Leave NO_AMMO alone.
    private static void initialLoad(MethodVisitor mv) {
        Label original = new Label(), loaded = new Label();
        mv.visitVarInsn(ALOAD, 0);
        mv.visitFieldInsn(GETFIELD, FIRE, "gunState", "L" + STATE + ";");
        mv.visitFieldInsn(GETSTATIC, STATE, "EMPTY", "L" + STATE + ";");
        mv.visitJumpInsn(IF_ACMPNE, original);
        mv.visitVarInsn(ALOAD, 0);
        mv.visitFieldInsn(GETFIELD, FIRE, "lastResult", "L" + RESULT + ";");
        mv.visitFieldInsn(GETSTATIC, RESULT, "NOT_GUN", "L" + RESULT + ";");
        mv.visitJumpInsn(IF_ACMPNE, original);
        mv.visitVarInsn(ALOAD, 0);
        mv.visitFieldInsn(GETFIELD, FIRE, "mob", "L" + NPC + ";");
        mv.visitMethodInsn(INVOKEVIRTUAL, NPC, "m_19880_", "()Ljava/util/Set;", false);
        mv.visitLdcInsn("gosh.en.owned");
        mv.visitMethodInsn(INVOKEINTERFACE, "java/util/Set", "contains", "(Ljava/lang/Object;)Z", true);
        mv.visitJumpInsn(IFEQ, original);

        mv.visitVarInsn(ALOAD, 0);
        mv.visitFieldInsn(GETFIELD, FIRE, "mob", "L" + NPC + ";");
        mv.visitMethodInsn(INVOKEVIRTUAL, NPC, "m_21205_", "()" + STACK, false);
        mv.visitVarInsn(ASTORE, 1);
        mv.visitVarInsn(ALOAD, 1);
        mv.visitMethodInsn(INVOKESTATIC, GUN, "getIGunOrNull", "(" + STACK + ")L" + GUN + ";", true);
        mv.visitVarInsn(ASTORE, 2);
        mv.visitVarInsn(ALOAD, 2);
        mv.visitJumpInsn(IFNULL, original);
        mv.visitVarInsn(ALOAD, 2);
        mv.visitVarInsn(ALOAD, 1);
        mv.visitMethodInsn(INVOKEINTERFACE, GUN, "hasBulletInBarrel", "(" + STACK + ")Z", true);
        mv.visitJumpInsn(IFNE, loaded);
        mv.visitVarInsn(ALOAD, 2);
        mv.visitVarInsn(ALOAD, 1);
        mv.visitMethodInsn(INVOKEINTERFACE, GUN, "getCurrentAmmoCount", "(" + STACK + ")I", true);
        mv.visitJumpInsn(IFLE, original);

        // LOADED lets the original goal set up aim and burst size before firing.
        mv.visitLabel(loaded);
        mv.visitFrame(F_SAME, 0, null, 0, null);
        mv.visitVarInsn(ALOAD, 0);
        mv.visitFieldInsn(GETSTATIC, STATE, "LOADED", "L" + STATE + ";");
        mv.visitFieldInsn(PUTFIELD, FIRE, "gunState", "L" + STATE + ";");
        mv.visitLabel(original);
        mv.visitFrame(F_SAME, 0, null, 0, null);
    }

    private static byte[] patch(byte[] original) {
        var reader = new ClassReader(original);
        var writer = new ClassWriter(reader, ClassWriter.COMPUTE_MAXS);
        var visitor = new ClassVisitor(ASM9, writer) {
            int changes;

            @Override
            public MethodVisitor visitMethod(int access, String name, String desc,
                                             String signature, String[] exceptions) {
                var method = super.visitMethod(access, name, desc, signature, exceptions);
                // Forge 1.20.1 SRG: Goal.tick()
                if (reader.getClassName().equals(FIRE)) {
                    if (!name.equals("m_8037_") || !desc.equals("()V")) return method;
                    changes++;
                    return new MethodVisitor(ASM9, method) {
                        @Override
                        public void visitCode() {
                            super.visitCode();
                            initialLoad(mv);
                        }
                    };
                }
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
        if (visitor.changes != 1) throw new IllegalStateException("Unexpected method count in " + reader.getClassName());
        return writer.toByteArray();
    }

    public static void main(String[] args) throws Exception {
        String jar = "tacznpcs-2.1.0-1.20.1.jar";
        byte[] base = Files.readAllBytes(Path.of("compat/tacznpcs-clock", jar));
        if (!HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(base)).equals(BASE)) {
            throw new IOException("Expected the repository's 2.1.0 clock patch");
        }
        var buffer = new ByteArrayOutputStream();
        var targets = new java.util.HashSet<>(java.util.Set.of(GOAL + ".class", FIRE + ".class"));
        try (var in = new ZipInputStream(new ByteArrayInputStream(base));
             var out = new ZipOutputStream(buffer)) {
            for (ZipEntry entry; (entry = in.getNextEntry()) != null;) {
                var copy = new ZipEntry(entry.getName());
                copy.setTimeLocal(entry.getTimeLocal());
                out.putNextEntry(copy);
                if (targets.remove(entry.getName())) {
                    out.write(patch(in.readAllBytes()));
                } else {
                    in.transferTo(out);
                }
                out.closeEntry();
            }
        }
        if (!targets.isEmpty()) throw new IOException("Missing " + targets);
        Files.write(Path.of("compat/tacznpcs-rs01", jar), buffer.toByteArray());
    }
}
