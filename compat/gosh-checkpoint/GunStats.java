package gosh.checkpoint;

import com.tacz.guns.api.event.common.GunFireEvent;
import com.tacz.guns.api.event.common.GunFirePostEvent;
import com.tacz.guns.api.item.IGun;
import com.tacz.guns.entity.EntityKineticBullet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.WeakHashMap;
import net.minecraft.commands.CommandFunction;
import net.minecraft.nbt.CompoundTag;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.item.ItemStack;
import net.minecraftforge.event.TickEvent;
import net.minecraftforge.event.entity.EntityJoinLevelEvent;
import net.minecraftforge.event.entity.living.LivingDamageEvent;
import net.minecraftforge.event.server.ServerStoppedEvent;
import net.minecraftforge.eventbus.api.EventPriority;
import net.minecraftforge.eventbus.api.SubscribeEvent;
import net.minecraftforge.fml.LogicalSide;

/** TaCZ server events are synchronous: Fire, zero or more projectiles, then Post on success. */
public final class GunStats {
    private static final ResourceLocation API = new ResourceLocation("gosh_chapter", "api/gun_stats");
    private static CommandFunction announced;
    private static final Map<ServerPlayer, Pending> pending = new HashMap<>();
    private static final Map<EntityKineticBullet, Shot> shots = new WeakHashMap<>();

    private record Pending(ItemStack stack, int before, List<EntityKineticBullet> bullets) {}

    // All pellets share one receipt. Never retain the projectiles from the weak map's value.
    private static final class Shot {
        final int run, visit;
        boolean counted;

        Shot(int run, int visit) {
            this.run = run;
            this.visit = visit;
        }
    }

    private static CommandFunction api(MinecraftServer server) {
        return server.m_129890_().m_136118_(API).orElse(null);
    }

    private static CompoundTag packet(String event) {
        var packet = new CompoundTag();
        packet.m_128359_("event", event);
        return packet;
    }

    @SubscribeEvent
    public static void tick(TickEvent.ServerTickEvent event) {
        if (event.phase != TickEvent.Phase.END) return;
        pending.clear(); // A cancelled shot or an empty chamber may have no Post.
        var server = event.getServer();
        var function = api(server);
        if (function == announced) return;
        if (function == null) {
            announced = null;
            shots.clear();
            return;
        }
        var players = server.m_6846_().m_11314_();
        if (players.isEmpty()) return;
        Checkpoint.invoke(players.get(0), "gun_stats", packet("ready"));
        announced = function;
    }

    private static int loaded(IGun gun, ItemStack stack) {
        // A bolt-action shot and a closed bolt's final round empty the chamber only.
        return gun.getCurrentAmmoCount(stack) + (gun.hasBulletInBarrel(stack) ? 1 : 0);
    }

    @SubscribeEvent(priority=EventPriority.LOWEST)
    public static void before(GunFireEvent event) {
        if (event.getLogicalSide() != LogicalSide.SERVER || !(event.getShooter() instanceof ServerPlayer player)) return;
        pending.remove(player);
        if (api(player.m_20194_()) == null) return;
        var stack = event.getGunItemStack();
        var gun = IGun.getIGunOrNull(stack);
        if (gun != null) pending.put(player, new Pending(stack, loaded(gun, stack), new ArrayList<>()));
    }

    @SubscribeEvent(priority=EventPriority.LOWEST)
    public static void joined(EntityJoinLevelEvent event) {
        if (event.loadedFromDisk() || !(event.getEntity() instanceof EntityKineticBullet bullet)
            || !(bullet.m_19749_() instanceof ServerPlayer player)) return;
        var group = pending.get(player);
        if (group != null) group.bullets().add(bullet);
    }

    @SubscribeEvent
    public static void fired(GunFirePostEvent event) {
        if (event.getLogicalSide() != LogicalSide.SERVER || !(event.getShooter() instanceof ServerPlayer player)) return;
        var group = pending.remove(player);
        var stack = event.getGunItemStack();
        if (group == null || group.stack() != stack || api(player.m_20194_()) == null) return;
        var gun = IGun.getIGunOrNull(stack);
        if (gun == null) return;
        var request = packet("shot");
        request.m_128405_("ammo", group.before() > loaded(gun, stack) ? 1 : 0);
        var result = Checkpoint.invoke(player, "gun_stats", request);
        if (!result.m_128471_("ok") || !result.m_128425_("run_id", 3) || !result.m_128425_("visit", 3)) return;
        var shot = new Shot(result.m_128451_("run_id"), result.m_128451_("visit"));
        for (var bullet : group.bullets()) shots.put(bullet, shot);
    }

    @SubscribeEvent(priority=EventPriority.LOWEST)
    public static void damage(LivingDamageEvent event) {
        if (!(event.getAmount() > 0) || !(event.getSource().m_7640_() instanceof EntityKineticBullet bullet)) return;
        var target = event.getEntity();
        var server = target.m_20194_();
        if (server == null) return;
        var shot = shots.get(bullet);
        if (shot == null || shot.counted || api(server) == null) return;
        var request = packet("hit");
        request.m_128405_("run_id", shot.run);
        request.m_128405_("visit", shot.visit);
        // Chapter checks this target's eligibility. A rejected target must not consume the shot.
        shot.counted = Checkpoint.invoke(target, "gun_stats", request).m_128471_("ok");
    }

    @SubscribeEvent
    public static void stop(ServerStoppedEvent event) {
        pending.clear();
        shots.clear();
        announced = null;
    }
}
