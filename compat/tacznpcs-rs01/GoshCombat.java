package mod.cdv.tnpc.entity;

import com.tacz.guns.api.entity.ReloadState;
import com.tacz.guns.api.entity.ShootResult;
import com.tacz.guns.api.event.common.EntityHurtByGunEvent;
import com.tacz.guns.entity.EntityKineticBullet;
import com.tacz.guns.entity.shooter.LivingEntityReload;
import com.tacz.guns.util.time.GunTime;
import java.util.concurrent.ThreadLocalRandom;
import java.util.function.Supplier;
import mod.cdv.tnpc.entity.goal.FireAtNearestTargetGoal;
import net.minecraftforge.event.entity.EntityJoinLevelEvent;
import net.minecraftforge.eventbus.api.SubscribeEvent;
import net.minecraftforge.fml.common.Mod;

/** Forge 47.4.29 SRG names. BuildRs01 attaches one timing state to each NPC. */
@Mod.EventBusSubscriber(modid = "tacznpcs", bus = Mod.EventBusSubscriber.Bus.FORGE)
public final class GoshCombat {
    private static final String DAMAGE = "gosh.enemy.shotDamage";
    private long nextShot;
    private long reloadClock;
    private double reloadExtra;
    private double remainder;

    private static boolean managed(AutoGunOperator npc) {
        return !npc.m_9236_().f_46443_ && npc.m_19880_().contains("gosh.en.owned");
    }

    // Read only published scores on the shooter. Never create a missing score.
    private static int score(AutoGunOperator npc, String name, int fallback) {
        var board = npc.m_9236_().m_6188_();
        var objective = board.m_83477_(name);
        String id = npc.m_6302_();
        return objective != null && board.m_83461_(id, objective)
                ? board.m_83471_(id, objective).m_83400_() : fallback;
    }

    public static int burst(AutoGunOperator npc) {
        int count = managed(npc) ? score(npc, "gosh.en.burst", 0) : 0;
        return count > 0 ? count : npc.getStateBurst();
    }

    public static void afterReload(FireAtNearestTargetGoal<?> goal, AutoGunOperator npc) {
        int delay = managed(npc) ? score(npc, "gosh.en.post", -1) : -1;
        if (delay < 0) {
            goal.attackDelay();
            return;
        }
        // The native goal enters LOADED during TaCZ's finishing animation.
        // Start counting only once the server has completed the reload.
        if (npc.tacz$data.reloadStateType != ReloadState.StateType.NOT_RELOADING) {
            goal.gunState = FireAtNearestTargetGoal.GunState.RELOADING;
            return;
        }
        if (delay <= 1) {
            goal.attackDelay = 0;
            goal.attackBurst = burst(npc);
            goal.gunState = FireAtNearestTargetGoal.GunState.READY_TO_ATTACK;
            var target = npc.m_5448_();
            if (target != null) npc.aim(npc.m_20280_(target) > 10.0);
        } else {
            // LOADED prepares aim and burst one tick before the next shot attempt.
            goal.attackDelay = delay - 1;
        }
    }

    // The successful end-of-burst transition has its own delay.
    public static void afterBurst(FireAtNearestTargetGoal<?> goal, AutoGunOperator npc) {
        if (!managed(npc)) return;
        int delay = score(npc, "gosh.en.delay", 0);
        if (delay == 0) {
            int percent = score(npc, "gosh.en.pace", 100);
            goal.attackDelay = Math.max(1, Math.round(goal.attackDelay * percent / 100f));
        } else if (delay == 1) {
            goal.gunState = FireAtNearestTargetGoal.GunState.READY_TO_ATTACK;
            goal.attackBurst = burst(npc);
            goal.attackDelay = 0;
        } else {
            goal.attackDelay = delay - 1;
        }
    }

    public static ShootResult shoot(AutoGunOperator npc, Supplier<Float> pitch,
                                    Supplier<Float> yaw, GoshCombat state) {
        if (!managed(npc)) return npc.shoot(pitch, yaw);
        long tick = npc.m_9236_().m_46467_();
        if (tick < state.nextShot) return ShootResult.COOL_DOWN;
        int accuracy = score(npc, "gosh.en.aim", -1);
        ShootResult result;
        if (accuracy >= 0 && accuracy < 100) {
            // One uniform disk sample per trigger pull, shared by all pellets.
            var rng = ThreadLocalRandom.current();
            double radius = (100 - accuracy) * 0.12 * Math.sqrt(rng.nextDouble());
            double angle = rng.nextDouble(2 * Math.PI);
            float dx = (float) (radius * Math.cos(angle));
            float dy = (float) (radius * Math.sin(angle));
            result = npc.shoot(() -> Math.max(-90f, Math.min(90f, pitch.get() + dy)),
                               () -> yaw.get() + dx);
        } else {
            result = npc.shoot(pitch, yaw);
        }
        if (result == ShootResult.SUCCESS) {
            state.nextShot = tick + score(npc, "gosh.en.shot", 0);
        }
        return result;
    }

    public static void reload(LivingEntityReload reload, AutoGunOperator npc, GoshCombat state) {
        long previous = npc.tacz$data.reloadTimestamp;
        reload.reload();
        long start = npc.tacz$data.reloadTimestamp;
        if (start == -1 || start == previous || !managed(npc)) return;
        state.reloadClock = GunTime.nowMillis();
        state.reloadExtra = score(npc, "gosh.en.reload", 10000) / 10000.0 - 1;
        state.remainder = 0;
    }

    // Advance the existing reload clock once per server tick. Apply only the
    // extra elapsed time so TaCZ can still adjust the clock for shell-by-shell feeds.
    public static void beforeReloadTick(AutoGunOperator npc, GoshCombat state) {
        if (state.reloadExtra == 0) return;
        var data = npc.tacz$data;
        if (data.reloadTimestamp == -1 || !managed(npc)) {
            state.reloadExtra = 0;
            return;
        }
        long now = GunTime.nowMillis();
        double extra = Math.max(0L, now - state.reloadClock) * state.reloadExtra + state.remainder;
        long whole = Math.round(extra);
        state.remainder = extra - whole;
        state.reloadClock = now;
        data.reloadTimestamp -= whole;
    }

    // Freeze damage on the projectile, including independent shotgun pellets.
    @SubscribeEvent
    public static void onJoin(EntityJoinLevelEvent event) {
        if (event.getLevel().f_46443_ || event.loadedFromDisk()
                || !(event.getEntity() instanceof EntityKineticBullet bullet)
                || !(bullet.m_19749_() instanceof AutoGunOperator npc) || !managed(npc)) return;
        int scale = score(npc, "gosh.en.dmg", 10000);
        if (scale != 10000) bullet.getPersistentData().m_128350_(DAMAGE, scale / 10000f);
    }

    @SubscribeEvent
    public static void onHit(EntityHurtByGunEvent.Pre event) {
        if (!(event.getBullet() instanceof EntityKineticBullet bullet)
                || bullet.m_9236_().f_46443_ || !(event.getAttacker() instanceof AutoGunOperator)) return;
        var tag = bullet.getPersistentData();
        if (tag.m_128441_(DAMAGE)) event.setBaseAmount(event.getBaseAmount() * tag.m_128457_(DAMAGE));
    }
}
