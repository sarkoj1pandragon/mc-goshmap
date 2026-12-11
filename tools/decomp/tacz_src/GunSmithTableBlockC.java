/*
 * Decompiled with CFR 0.152.
 * 
 * Could not load the following classes:
 *  net.minecraft.core.BlockPos
 *  net.minecraft.core.Direction
 *  net.minecraft.core.Direction$Axis
 *  net.minecraft.world.entity.LivingEntity
 *  net.minecraft.world.entity.player.Player
 *  net.minecraft.world.item.ItemStack
 *  net.minecraft.world.item.context.BlockPlaceContext
 *  net.minecraft.world.level.Level
 *  net.minecraft.world.level.LevelAccessor
 *  net.minecraft.world.level.block.Block
 *  net.minecraft.world.level.block.Blocks
 *  net.minecraft.world.level.block.state.BlockState
 *  net.minecraft.world.level.block.state.StateDefinition$Builder
 *  net.minecraft.world.level.block.state.properties.BlockStateProperties
 *  net.minecraft.world.level.block.state.properties.DoubleBlockHalf
 *  net.minecraft.world.level.block.state.properties.EnumProperty
 *  net.minecraft.world.level.block.state.properties.Property
 *  org.jetbrains.annotations.Nullable
 */
package com.tacz.guns.block;

import com.tacz.guns.block.AbstractGunSmithTableBlock;
import net.minecraft.core.BlockPos;
import net.minecraft.core.Direction;
import net.minecraft.world.entity.LivingEntity;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.item.context.BlockPlaceContext;
import net.minecraft.world.level.Level;
import net.minecraft.world.level.LevelAccessor;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.block.Blocks;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.level.block.state.StateDefinition;
import net.minecraft.world.level.block.state.properties.BlockStateProperties;
import net.minecraft.world.level.block.state.properties.DoubleBlockHalf;
import net.minecraft.world.level.block.state.properties.EnumProperty;
import net.minecraft.world.level.block.state.properties.Property;
import org.jetbrains.annotations.Nullable;

public class GunSmithTableBlockC
extends AbstractGunSmithTableBlock {
    public static final EnumProperty<DoubleBlockHalf> HALF = BlockStateProperties.f_61401_;

    public GunSmithTableBlockC() {
        this.m_49959_((BlockState)((BlockState)((BlockState)this.f_49792_.m_61090_()).m_61124_((Property)FACING, (Comparable)Direction.NORTH)).m_61124_(HALF, (Comparable)DoubleBlockHalf.LOWER));
    }

    @Override
    protected void m_7926_(StateDefinition.Builder<Block, BlockState> builder) {
        builder.m_61104_(new Property[]{FACING, HALF});
    }

    public BlockState m_5573_(BlockPlaceContext context) {
        Direction direction = context.m_8125_().m_122424_();
        BlockPos clickedPos = context.m_8083_();
        BlockPos above = clickedPos.m_7494_();
        Level level = context.m_43725_();
        if (level.m_8055_(above).m_60629_(context) && level.m_6857_().m_61937_(above)) {
            return (BlockState)this.m_49966_().m_61124_((Property)FACING, (Comparable)direction);
        }
        return null;
    }

    @Override
    public void m_6402_(Level world, BlockPos pos, BlockState state, @Nullable LivingEntity placer, ItemStack stack) {
        super.m_6402_(world, pos, state, placer, stack);
        if (!world.f_46443_) {
            BlockPos above = pos.m_7494_();
            world.m_7731_(above, (BlockState)state.m_61124_(HALF, (Comparable)DoubleBlockHalf.UPPER), 3);
            world.m_6289_(pos, Blocks.f_50016_);
            state.m_60701_((LevelAccessor)world, pos, 3);
        }
    }

    public BlockState m_7417_(BlockState state, Direction facing, BlockState facingState, LevelAccessor level, BlockPos currentPos, BlockPos facingPos) {
        DoubleBlockHalf half = (DoubleBlockHalf)state.m_61143_(HALF);
        if (facing.m_122434_() == Direction.Axis.Y && (half.equals((Object)DoubleBlockHalf.LOWER) && facing == Direction.UP || half.equals((Object)DoubleBlockHalf.UPPER) && facing == Direction.DOWN) && !facingState.m_60713_((Block)this)) {
            return Blocks.f_50016_.m_49966_();
        }
        return state;
    }

    public void m_5707_(Level level, BlockPos pos, BlockState blockState, Player player) {
        BlockPos blockpos;
        BlockState blockstate;
        DoubleBlockHalf half;
        if (!level.f_46443_ && player.m_7500_() && (half = (DoubleBlockHalf)blockState.m_61143_(HALF)) == DoubleBlockHalf.UPPER && (blockstate = level.m_8055_(blockpos = pos.m_7495_())).m_60713_((Block)this) && blockstate.m_61143_(HALF) == DoubleBlockHalf.LOWER) {
            level.m_7731_(blockpos, Blocks.f_50016_.m_49966_(), 35);
            level.m_5898_(player, 2001, blockpos, Block.m_49956_((BlockState)blockstate));
        }
        super.m_5707_(level, pos, blockState, player);
    }

    @Override
    public boolean isRoot(BlockState blockState) {
        return ((DoubleBlockHalf)blockState.m_61143_(HALF)).equals((Object)DoubleBlockHalf.LOWER);
    }

    @Override
    public BlockPos getRootPos(BlockPos pos, BlockState blockState) {
        return ((DoubleBlockHalf)blockState.m_61143_(HALF)).equals((Object)DoubleBlockHalf.LOWER) ? pos : pos.m_7495_();
    }
}
