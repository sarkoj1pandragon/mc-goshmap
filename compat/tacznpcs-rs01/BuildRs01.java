// JDK 17 + ASM 9.9.1. From the repository root:
// java -cp <asm-9.9.1.jar> compat/tacznpcs-rs01/BuildRs01.java <.minecraft> <tacz.jar>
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
    private static final String COMBAT = "mod/cdv/tnpc/entity/GoshCombat";
    private static final String RELOAD = "com/tacz/guns/entity/shooter/LivingEntityReload";
    private static final String TIMING = "gosh$timing";
    private static final Path DIR = Path.of("compat/tacznpcs-rs01");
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

    private static void timing(MethodVisitor mv) {
        mv.visitFieldInsn(GETFIELD, NPC, TIMING, "L" + COMBAT + ";");
    }

    private static byte[] patch(byte[] original) {
        var reader = new ClassReader(original);
        var writer = new ClassWriter(reader, ClassWriter.COMPUTE_MAXS);
        var visitor = new ClassVisitor(ASM9, writer) {
            int changes;
            int hooks;

            @Override
            public void visitEnd() {
                if (reader.getClassName().equals(NPC)) {
                    super.visitField(ACC_PUBLIC | ACC_FINAL | ACC_SYNTHETIC, TIMING,
                                     "L" + COMBAT + ";", null, null).visitEnd();
                }
                super.visitEnd();
            }

            @Override
            public MethodVisitor visitMethod(int access, String name, String desc,
                                             String signature, String[] exceptions) {
                var method = super.visitMethod(access, name, desc, signature, exceptions);
                if (reader.getClassName().equals(NPC)) {
                    if (!name.equals("<init>") && !name.equals("reload") && !name.equals("onTickServerSide")) return method;
                    changes++;
                    return new MethodVisitor(ASM9, method) {
                        @Override
                        public void visitInsn(int opcode) {
                            if (name.equals("<init>") && opcode == RETURN) {
                                mv.visitVarInsn(ALOAD, 0);
                                mv.visitTypeInsn(NEW, COMBAT);
                                mv.visitInsn(DUP);
                                mv.visitMethodInsn(INVOKESPECIAL, COMBAT, "<init>", "()V", false);
                                mv.visitFieldInsn(PUTFIELD, NPC, TIMING, "L" + COMBAT + ";");
                                hooks++;
                            }
                            super.visitInsn(opcode);
                        }

                        @Override
                        public void visitMethodInsn(int op, String owner, String call, String type, boolean itf) {
                            if (owner.equals(RELOAD) && (call.equals("reload") || call.equals("tickReloadState"))) {
                                mv.visitVarInsn(ALOAD, 0);
                                mv.visitVarInsn(ALOAD, 0);
                                timing(mv);
                                hooks++;
                                if (call.equals("reload")) {
                                    mv.visitMethodInsn(INVOKESTATIC, COMBAT, "reload",
                                            "(L" + RELOAD + ";L" + NPC + ";L" + COMBAT + ";)V", false);
                                    return;
                                }
                                mv.visitMethodInsn(INVOKESTATIC, COMBAT, "beforeReloadTick",
                                        "(L" + NPC + ";L" + COMBAT + ";)V", false);
                            }
                            super.visitMethodInsn(op, owner, call, type, itf);
                        }
                    };
                }
                // Forge 1.20.1 SRG: Goal.tick()
                if (reader.getClassName().equals(FIRE)) {
                    if (!name.equals("m_8037_") || !desc.equals("()V")) return method;
                    changes++;
                    return new MethodVisitor(ASM9, method) {
                        int delays;

                        private void mob() {
                            mv.visitVarInsn(ALOAD, 0);
                            mv.visitFieldInsn(GETFIELD, FIRE, "mob", "L" + NPC + ";");
                        }

                        @Override
                        public void visitMethodInsn(int op, String owner, String call, String type, boolean itf) {
                            if (owner.equals(NPC) && call.equals("getStateBurst")) {
                                mv.visitMethodInsn(INVOKESTATIC, COMBAT, "burst", "(L" + NPC + ";)I", false);
                                hooks++;
                                return;
                            }
                            if (owner.equals(NPC) && call.equals("shoot")) {
                                mob();
                                timing(mv);
                                mv.visitMethodInsn(INVOKESTATIC, COMBAT, "shoot", "(L" + NPC
                                        + ";Ljava/util/function/Supplier;Ljava/util/function/Supplier;L"
                                        + COMBAT + ";)L" + RESULT + ";", false);
                                hooks++;
                                return;
                            }
                            // The first delay belongs to RELOADING -> LOADED, not a burst.
                            if (owner.equals(FIRE) && call.equals("attackDelay") && type.equals("()V")) {
                                if (++delays == 1) {
                                    mob();
                                    mv.visitMethodInsn(INVOKESTATIC, COMBAT, "afterReload",
                                            "(L" + FIRE + ";L" + NPC + ";)V", false);
                                    hooks++;
                                    return;
                                }
                            }
                            super.visitMethodInsn(op, owner, call, type, itf);
                        }

                        @Override
                        public void visitFieldInsn(int op, String owner, String field, String type) {
                            super.visitFieldInsn(op, owner, field, type);
                            // The second delay call follows the final SUCCESS. Wait until
                            // the original goal has written LOADED before adjusting it.
                            if (op == PUTFIELD && field.equals("gunState") && delays == 2) {
                                mv.visitVarInsn(ALOAD, 0);
                                mob();
                                mv.visitMethodInsn(INVOKESTATIC, COMBAT, "afterBurst",
                                        "(L" + FIRE + ";L" + NPC + ";)V", false);
                                hooks++;
                            }
                        }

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
                        Label vanilla = new Label(), stay = new Label(), stationary = new Label();
                        // Scripted patrols cannot finish a reload/bolt avoidance path while movement is locked.
                        hasTag("gosh.en.smoke");
                        visitJumpInsn(IFNE, stationary);
                        hasTag("gosh.en.patrol");
                        visitJumpInsn(IFEQ, vanilla);
                        visitLabel(stationary);
                        visitFrame(F_SAME, 0, null, 0, null);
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
        if (visitor.changes != (reader.getClassName().equals(NPC) ? 3 : 1)
                || visitor.hooks != (reader.getClassName().equals(GOAL) ? 0 : reader.getClassName().equals(FIRE) ? 4 : 3)) {
            throw new IllegalStateException("Unexpected hook count in " + reader.getClassName());
        }
        return writer.toByteArray();
    }

    private static byte[] compile(Path libraries, Path tacz, Path base) throws IOException {
        String forge = "1.20.1-47.4.29";
        String prefix = "net/minecraftforge/forge/" + forge + "/forge-" + forge;
        var paths = new java.util.ArrayList<String>();
        paths.add(base.toString());
        paths.add(tacz.toString());
        for (String library : java.util.List.of(prefix + "-client.jar", prefix + "-universal.jar",
                "net/minecraft/client/1.20.1-20230612.114412/client-1.20.1-20230612.114412-srg.jar",
                "net/minecraftforge/eventbus/6.2.33/eventbus-6.2.33.jar",
                "net/minecraftforge/mergetool/1.1.5/mergetool-1.1.5-api.jar",
                "com/mojang/brigadier/1.1.8/brigadier-1.1.8.jar")) {
            paths.add(libraries.resolve(library).toString());
        }
        for (String name : java.util.List.of("fmlcore", "fmlloader", "javafmllanguage")) {
            paths.add(libraries.resolve("net/minecraftforge/" + name + "/" + forge + "/" + name + "-" + forge + ".jar").toString());
        }
        Path out = Files.createTempDirectory("gosh-combat-");
        try {
            int code = javax.tools.ToolProvider.getSystemJavaCompiler().run(null, null, null,
                    "--release", "17", "-proc:none", "-encoding", "UTF-8", "-cp",
                    String.join(File.pathSeparator, paths), "-d", out.toString(), DIR.resolve("GoshCombat.java").toString());
            if (code != 0) throw new IOException("GoshCombat compilation failed");
            return Files.readAllBytes(out.resolve(COMBAT + ".class"));
        } finally {
            try (var files = Files.walk(out)) {
                for (var path : files.sorted(java.util.Comparator.reverseOrder()).toList()) Files.delete(path);
            }
        }
    }

    public static void main(String[] args) throws Exception {
        if (args.length != 2) throw new IllegalArgumentException("Expected .minecraft directory and TaCZ jar");
        String jar = "tacznpcs-2.1.0-1.20.1.jar";
        Path input = Path.of("compat/tacznpcs-clock", jar);
        byte[] base = Files.readAllBytes(input);
        if (!HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(base)).equals(BASE)) {
            throw new IOException("Expected the repository's 2.1.0 clock patch");
        }
        byte[] helper = compile(Path.of(args[0], "libraries"), Path.of(args[1]), input);
        var buffer = new ByteArrayOutputStream();
        var targets = new java.util.HashSet<>(java.util.Set.of(GOAL + ".class", FIRE + ".class", NPC + ".class"));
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
            var entry = new ZipEntry(COMBAT + ".class");
            entry.setTimeLocal(java.time.LocalDateTime.of(2023, 6, 12, 0, 0));
            out.putNextEntry(entry);
            out.write(helper);
            out.closeEntry();
        }
        if (!targets.isEmpty()) throw new IOException("Missing " + targets);
        Files.write(DIR.resolve(jar), buffer.toByteArray());
    }
}
