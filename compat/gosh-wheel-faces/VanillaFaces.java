package gosh.wheelfaces.mixin;

import gosh.wheelfaces.WheelFaces;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.block.state.BlockState;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Redirect;

@Mixin(value=Block.class,remap=false)
abstract class VanillaFaces {
    @Redirect(method="m_152444_",at=@At(value="INVOKE",
        target="Lnet/minecraft/world/level/block/state/BlockState;m_60815_()Z"),remap=false,require=1)
    private static boolean gosh$keepWheelNeighbor(BlockState adjacent) {
        // Bypass the vanilla per-state culling cache for wheel neighbors only.
        return adjacent.m_60815_() && !WheelFaces.isWheel(adjacent);
    }
}
