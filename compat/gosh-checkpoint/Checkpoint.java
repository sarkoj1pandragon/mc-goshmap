package gosh.checkpoint;

import java.util.UUID;
import java.util.concurrent.atomic.AtomicReference;
import net.minecraft.nbt.CompoundTag;
import net.minecraft.network.chat.Component;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.entity.Entity;
import net.minecraftforge.api.distmarker.Dist;
import net.minecraftforge.common.MinecraftForge;
import net.minecraftforge.event.entity.living.LivingDeathEvent;
import net.minecraftforge.event.entity.player.PlayerEvent;
import net.minecraftforge.event.server.ServerStoppedEvent;
import net.minecraftforge.eventbus.api.EventPriority;
import net.minecraftforge.eventbus.api.SubscribeEvent;
import net.minecraftforge.fml.ModList;
import net.minecraftforge.fml.common.Mod;

@Mod("gosh_checkpoint")
public final class Checkpoint {
    enum Action { RETRY, RESTART, SAFEHOUSE }
    // Integrated server and local client share only one immutable death ticket and a one-shot choice.
    record Ticket(MinecraftServer server, UUID player, int run, int checkpoint, AtomicReference<Action> choice) {}
    static volatile Ticket current;
    private static final ResourceLocation CALL = new ResourceLocation("gosh_protocol","call");

    public Checkpoint() {
        // Keep all optional TaCZ types out of the death-menu subscribers.
        if (ModList.get().isLoaded("tacz")) MinecraftForge.EVENT_BUS.register(GunStats.class);
    }

    // Always run on the server thread. Preserve the caller's entire protocol envelope.
    static CompoundTag invoke(Entity actor, String api, CompoundTag packet) {
        var server = actor.m_20194_();
        var storage = server.m_129897_();
        var prior = storage.m_78044_(CALL).m_6426_();
        var request = new CompoundTag();
        request.m_128365_("packet", packet);
        try {
            storage.m_78046_(CALL, request);
            server.m_129892_().m_230957_(actor.m_20203_().m_81325_(2).m_81324_(),
                "function gosh_chapter:api/" + api);
            return storage.m_78044_(CALL).m_128469_("result");
        } finally {
            storage.m_78046_(CALL, prior);
        }
    }

    @Mod.EventBusSubscriber(modid="gosh_checkpoint", value=Dist.CLIENT)
    public static final class Events {
        @SubscribeEvent(priority=EventPriority.LOWEST)
        public static void death(LivingDeathEvent event) {
            if (!(event.getEntity() instanceof ServerPlayer player)) return;
            current = null;
            var server = player.m_20194_();
            if (server.m_129910_().m_5466_() || server.m_6846_().m_11314_().size()!=1) return;
            var data = invoke(player, "death_menu", new CompoundTag());
            if (data.m_128471_("ok")) {
                current = new Ticket(server,player.m_20148_(),data.m_128451_("run_id"),
                    data.m_128451_("checkpoint"),new AtomicReference<>());
            }
        }

        @SubscribeEvent
        public static void respawn(PlayerEvent.PlayerRespawnEvent event) {
            if (!(event.getEntity() instanceof ServerPlayer player) || event.isEndConquered()) return;
            Ticket t = current;
            if (t == null || t.server()!=player.m_20194_() || !t.player().equals(player.m_20148_())) return;
            current = null;
            Action action = t.choice().get();
            if (action == null) return;
            CompoundTag packet = new CompoundTag();
            packet.m_128405_("run_id",t.run());
            packet.m_128405_("checkpoint",t.checkpoint());
            packet.m_128359_("action",action.name().toLowerCase(java.util.Locale.ROOT));
            var result = invoke(player,"death_action",packet);
            if (!result.m_128471_("ok")) {
                player.m_5661_(Component.m_237113_("§c[章节] 恢复失败，已原版重生。原因 " + result.m_128461_("reason")),false);
            }
            System.getLogger("gosh_checkpoint").log(System.Logger.Level.INFO, action + " " + result);
        }

        @SubscribeEvent
        public static void stop(ServerStoppedEvent event) { current = null; }
    }
}
