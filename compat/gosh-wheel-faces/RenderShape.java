package gosh.wheelfaces.mixin;

import gosh.wheelfaces.WheelFaces;
import net.minecraft.core.BlockPos;
import net.minecraft.core.Direction;
import net.minecraft.world.level.BlockAndTintGetter;
import net.minecraft.world.level.BlockGetter;
import net.minecraft.world.level.Level;
import net.minecraft.world.level.block.state.BlockBehaviour;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.phys.shapes.Shapes;
import net.minecraft.world.phys.shapes.VoxelShape;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfoReturnable;

// Mesh builders (including Embeddium) ask their render snapshot for a face shape.
// Do not modify either the BlockState cache or the shapes in a live level.
@Mixin(value=BlockBehaviour.BlockStateBase.class,remap=false)
abstract class RenderShape {
    @Inject(method="m_60655_", at=@At("HEAD"), cancellable=true, remap=false, require=1)
    private void gosh$wheelRenderShape(BlockGetter view, BlockPos pos, Direction side,
                                       CallbackInfoReturnable<VoxelShape> result) {
        if (view instanceof BlockAndTintGetter && !(view instanceof Level)
                && WheelFaces.isWheel((BlockState)(Object)this)) {
            result.setReturnValue(Shapes.m_83040_());
        }
    }
}
