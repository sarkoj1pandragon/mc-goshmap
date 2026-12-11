/*
 * Decompiled with CFR 0.152.
 * 
 * Could not load the following classes:
 *  com.mojang.brigadier.CommandDispatcher
 *  com.mojang.brigadier.builder.LiteralArgumentBuilder
 *  net.minecraft.commands.CommandSourceStack
 *  net.minecraft.commands.Commands
 *  net.minecraft.core.BlockPos
 *  net.minecraft.core.Position
 *  net.minecraft.core.registries.Registries
 *  net.minecraft.network.chat.Component
 *  net.minecraft.resources.ResourceLocation
 *  net.minecraft.server.level.ServerLevel
 *  net.minecraft.world.entity.Entity
 *  net.minecraft.world.entity.EntityType
 *  net.minecraft.world.entity.MobSpawnType
 *  net.minecraft.world.level.Level
 *  net.minecraft.world.level.levelgen.structure.Structure
 *  net.minecraft.world.phys.Vec3
 *  net.minecraftforge.api.distmarker.Dist
 *  net.minecraftforge.client.event.EntityRenderersEvent$RegisterRenderers
 *  net.minecraftforge.common.MinecraftForge
 *  net.minecraftforge.event.RegisterCommandsEvent
 *  net.minecraftforge.event.TickEvent$ClientTickEvent
 *  net.minecraftforge.event.TickEvent$Phase
 *  net.minecraftforge.event.entity.living.MobSpawnEvent$FinalizeSpawn
 *  net.minecraftforge.event.server.ServerAboutToStartEvent
 *  net.minecraftforge.eventbus.api.IEventBus
 *  net.minecraftforge.eventbus.api.SubscribeEvent
 *  net.minecraftforge.fml.ModList
 *  net.minecraftforge.fml.common.Mod
 *  net.minecraftforge.fml.common.Mod$EventBusSubscriber
 *  net.minecraftforge.fml.common.Mod$EventBusSubscriber$Bus
 *  net.minecraftforge.fml.javafmlmod.FMLJavaModLoadingContext
 */
package mod.cdv.tnpc;

import com.mojang.brigadier.CommandDispatcher;
import com.mojang.brigadier.builder.LiteralArgumentBuilder;
import java.util.ArrayList;
import java.util.logging.Logger;
import mod.cdv.tnpc.client.FakePlayerPlayerAnimatorEvent;
import mod.cdv.tnpc.client.render.AutoGunOperatorRenderer;
import mod.cdv.tnpc.data.StructureTemplate;
import mod.cdv.tnpc.data.TemplateDataManager;
import mod.cdv.tnpc.entity.AutoGunOperator;
import mod.cdv.tnpc.entity.EntityEvents;
import mod.cdv.tnpc.entity.EntityRegistry;
import mod.cdv.tnpc.network.NetworkManager;
import net.minecraft.commands.CommandSourceStack;
import net.minecraft.commands.Commands;
import net.minecraft.core.BlockPos;
import net.minecraft.core.Position;
import net.minecraft.core.registries.Registries;
import net.minecraft.network.chat.Component;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.entity.EntityType;
import net.minecraft.world.entity.MobSpawnType;
import net.minecraft.world.level.Level;
import net.minecraft.world.level.levelgen.structure.Structure;
import net.minecraft.world.phys.Vec3;
import net.minecraftforge.api.distmarker.Dist;
import net.minecraftforge.client.event.EntityRenderersEvent;
import net.minecraftforge.common.MinecraftForge;
import net.minecraftforge.event.RegisterCommandsEvent;
import net.minecraftforge.event.TickEvent;
import net.minecraftforge.event.entity.living.MobSpawnEvent;
import net.minecraftforge.event.server.ServerAboutToStartEvent;
import net.minecraftforge.eventbus.api.IEventBus;
import net.minecraftforge.eventbus.api.SubscribeEvent;
import net.minecraftforge.fml.ModList;
import net.minecraftforge.fml.common.Mod;
import net.minecraftforge.fml.javafmlmod.FMLJavaModLoadingContext;

@Mod(value="tacznpcs")
public class TNPC {
    public static final String MODID = "tacznpcs";
    private static final Logger LOGGER = Logger.getLogger("tacznpcs");

    public TNPC() {
        IEventBus modEventBus = FMLJavaModLoadingContext.get().getModEventBus();
        EntityRegistry.ENTITY_TYPES.register(modEventBus);
        EntityEvents.init(modEventBus);
        MinecraftForge.EVENT_BUS.register((Object)this);
        MinecraftForge.EVENT_BUS.addListener(ClientEventHandler::clientTick);
        NetworkManager.register();
    }

    @SubscribeEvent
    public void serverLoading(ServerAboutToStartEvent event) {
        TemplateDataManager.init(event.getServer());
    }

    @SubscribeEvent
    public void registerCommands(RegisterCommandsEvent event) {
        CommandDispatcher dispatcher = event.getDispatcher();
        dispatcher.register((LiteralArgumentBuilder)Commands.m_82127_((String)"tacznpcs_reload").executes(context -> {
            TemplateDataManager.init(((CommandSourceStack)context.getSource()).m_81377_());
            ((CommandSourceStack)context.getSource()).m_288197_(() -> Component.m_237113_((String)"npc_loadouts.json reloaded"), false);
            ((CommandSourceStack)context.getSource()).m_288197_(() -> Component.m_237113_((String)"npc_factions.json reloaded"), false);
            return 1;
        }));
    }

    @Mod.EventBusSubscriber(modid="tacznpcs", bus=Mod.EventBusSubscriber.Bus.FORGE)
    public static class StructureSpawnHandler {
        @SubscribeEvent
        public static void onFinalizeSpawn(MobSpawnEvent.FinalizeSpawn event) {
            if (event.getSpawnType() == MobSpawnType.STRUCTURE || event.getSpawnType() == MobSpawnType.NATURAL) {
                ServerLevel level = event.getLevel().m_6018_();
                String originalEntityId = EntityType.m_20613_((EntityType)event.getEntity().m_6095_()).toString();
                Vec3 spawnPos = new Vec3(event.getX(), event.getY(), event.getZ());
                BlockPos blockPos = BlockPos.m_274446_((Position)spawnPos);
                for (Structure structure : level.m_215010_().m_220522_(blockPos).keySet()) {
                    ResourceLocation structureLocation = level.m_9598_().m_175515_(Registries.f_256944_).m_7981_((Object)structure);
                    if (structureLocation == null) continue;
                    String structureId = structureLocation.toString();
                    ArrayList templateArr = TemplateDataManager.STRUCTURES.getOrDefault(structureId, new ArrayList());
                    for (StructureTemplate template : templateArr) {
                        if (!template.toReplace().contains(originalEntityId) || !(level.f_46441_.m_188501_() < template.chance())) continue;
                        AutoGunOperator op = AutoGunOperator.create((Level)level, template.loadout());
                        op.m_20219_(spawnPos);
                        op.m_146926_(event.getEntity().m_146909_());
                        op.m_146922_(event.getEntity().m_146908_());
                        level.m_7967_((Entity)op);
                        event.getEntity().m_146870_();
                        event.setSpawnCancelled(true);
                    }
                }
            }
        }
    }

    @Mod.EventBusSubscriber(modid="tacznpcs", bus=Mod.EventBusSubscriber.Bus.MOD, value={Dist.CLIENT})
    public static final class ClientEventHandler {
        @SubscribeEvent
        public static void registerRenderers(EntityRenderersEvent.RegisterRenderers event) {
            event.registerEntityRenderer(AutoGunOperator.NPC_TYPE, AutoGunOperatorRenderer::new);
        }

        public static void clientTick(TickEvent.ClientTickEvent event) {
            if (event.phase == TickEvent.Phase.START && ModList.get().isLoaded("playeranimator")) {
                FakePlayerPlayerAnimatorEvent.animateTick();
            }
        }
    }
}

