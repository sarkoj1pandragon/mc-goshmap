package gosh.wheelfaces;

import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import com.mojang.logging.LogUtils;
import java.io.IOException;
import java.util.Collections;
import java.util.IdentityHashMap;
import java.util.Set;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.block.BlockModelShaper;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.server.packs.resources.ResourceManager;
import net.minecraft.util.RandomSource;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraftforge.api.distmarker.Dist;
import net.minecraftforge.client.event.ModelEvent;
import net.minecraftforge.eventbus.api.SubscribeEvent;
import net.minecraftforge.fml.common.Mod;
import net.minecraftforge.registries.ForgeRegistries;

@Mod("gosh_wheel_faces")
public final class WheelFaces {
    // BlockStates are immutable singletons. Publish one snapshot for all render workers.
    private record Active(Block terracotta, Block stairs, Set<BlockState> states) {}
    private static volatile Active current;

    public static boolean isWheel(BlockState neighbor) {
        Active active = current;
        if (active == null) return false;
        Block block = neighbor.m_60734_();
        if (block != active.terracotta && block != active.stairs) return false;
        return active.states.contains(neighbor);
    }

    @Mod.EventBusSubscriber(modid="gosh_wheel_faces", value=Dist.CLIENT, bus=Mod.EventBusSubscriber.Bus.MOD)
    public static final class Client {
        private static final ResourceLocation WHEEL =
            ResourceLocation.m_214293_("mclean", "models/block/county_wheel.json");

        private static Block collect(ModelEvent.BakingCompleted event, ResourceManager resources,
                                     String id, Set<BlockState> found) throws IOException {
            Block block=ForgeRegistries.BLOCKS.getValue(ResourceLocation.m_214293_("minecraft",id));
            if (block == null) return null;
            JsonObject variants;
            try (var in=resources.m_215597_(ResourceLocation.m_214293_("minecraft","blockstates/"+id+".json"))) {
                variants=JsonParser.parseReader(in).getAsJsonObject().getAsJsonObject("variants");
            }
            if (variants==null) return block;
            for (BlockState state : block.m_49965_().m_61056_()) {
                var key=BlockModelShaper.m_110895_(state);
                var spec=variants.get(key.m_119448_());
                if (spec==null || !spec.isJsonObject()) continue;
                var model=spec.getAsJsonObject().get("model");
                if (model==null || !"mclean:block/county_wheel".equals(model.getAsString())) continue;
                // Ignore a fallback cube or a missing model, even if a stale JSON mentions a wheel.
                var baked=event.getModels().get(key);
                if (baked!=null && baked.m_213637_(state,null,RandomSource.m_216335_(0L)).size()>=6) {
                    found.add(state);
                }
            }
            return block;
        }

        @SubscribeEvent
        public static void baked(ModelEvent.BakingCompleted event) {
            Active next=null;
            try {
                var resources=Minecraft.m_91087_().m_91098_();
                if (resources.m_213713_(WHEEL).isPresent()) {
                    Set<BlockState> selected=Collections.newSetFromMap(new IdentityHashMap<>());
                    Block terracotta=collect(event,resources,"black_glazed_terracotta",selected);
                    Block stairs=collect(event,resources,"blackstone_stairs",selected);
                    if (!selected.isEmpty()) next=new Active(terracotta,stairs,Collections.unmodifiableSet(selected));
                }
            } catch (IOException | RuntimeException problem) {
                LogUtils.getLogger().warn("[WheelFaces] Could not resolve active models",problem);
            }
            current=next;
            LogUtils.getLogger().info("[WheelFaces] Active wheel states: {}",next==null ? 0 : next.states.size());
        }
    }
}
