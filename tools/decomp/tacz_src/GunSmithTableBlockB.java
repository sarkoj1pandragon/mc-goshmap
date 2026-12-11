/*
 * Decompiled with CFR 0.152.
 * 
 * Could not load the following classes:
 *  net.minecraft.core.BlockPos
 *  net.minecraft.core.Direction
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
 *  net.minecraft.world.level.block.state.properties.BedPart
 *  net.minecraft.world.level.block.state.properties.BlockStateProperties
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
import net.minecraft.world.level.block.state.properties.BedPart;
import net.minecraft.world.level.block.state.properties.BlockStateProperties;
import net.minecraft.world.level.block.state.properties.EnumProperty;
import net.minecraft.world.level.block.state.properties.Property;
import org.jetbrains.annotations.Nullable;

public class GunSmithTableBlockB
extends AbstractGunSmithTableBlock {
    public static final EnumProperty<BedPart> PART = BlockStateProperties.f_61391_;

    public GunSmithTableBlockB() {
        this.m_49959_((BlockState)((BlockState)((BlockState)this.f_49792_.m_61090_()).m_61124_((Property)FACING, (Comparable)Direction.NORTH)).m_61124_(PART, (Comparable)BedPart.FOOT));
    }

    private static Direction getNeighbourDirection(BedPart bedPart, Direction direction) {
        return bedPart == BedPart.FOOT ? direction : direction.m_122424_();
    }

    @Override
    protected void m_7926_(StateDefinition.Builder<Block, BlockState> builder) {
        builder.m_61104_(new Property[]{FACING, PART});
    }

    public BlockState m_5573_(BlockPlaceContext context) {
        Direction direction = context.m_8125_().m_122427_();
        BlockPos clickedPos = context.m_8083_();
        BlockPos relative = clickedPos.m_121945_(direction);
        Level level = context.m_43725_();
        if (level.m_8055_(relative).m_60629_(context) && level.m_6857_().m_61937_(relative)) {
            return (BlockState)this.m_49966_().m_61124_((Property)FACING, (Comparable)direction);
        }
        return null;
    }

    @Override
    public void m_6402_(Level worldIn, BlockPos pos, BlockState state, @Nullable LivingEntity placer, ItemStack stack) {
        super.m_6402_(worldIn, pos, state, placer, stack);
        if (!worldIn.f_46443_) {
            BlockPos relative = pos.m_121945_((Direction)state.m_61143_((Property)FACING));
            worldIn.m_7731_(relative, (BlockState)state.m_61124_(PART, (Comparable)BedPart.HEAD), 3);
            worldIn.m_6289_(pos, Blocks.f_50016_);
            state.m_60701_((LevelAccessor)worldIn, pos, 3);
        }
    }

    public void m_5707_(Level level, BlockPos pos, BlockState blockState, Player player) {
        BlockPos blockpos;
        BlockState blockstate;
        BedPart bedPart;
        if (!level.f_46443_ && player.m_7500_() && (bedPart = (BedPart)blockState.m_61143_(PART)) == BedPart.FOOT && (blockstate = level.m_8055_(blockpos = pos.m_121945_(GunSmithTableBlockB.getNeighbourDirection(bedPart, (Direction)blockState.m_61143_((Property)FACING))))).m_60713_((Block)this) && blockstate.m_61143_(PART) == BedPart.HEAD) {
            level.m_7731_(blockpos, Blocks.f_50016_.m_49966_(), 35);
            level.m_5898_(player, 2001, blockpos, Block.m_49956_((BlockState)blockstate));
        }
        super.m_5707_(level, pos, blockState, player);
    }

    public BlockState m_7417_(BlockState state, Direction direction, BlockState facingState, LevelAccessor level, BlockPos currentPos, BlockPos facingPos) {
        if (direction == GunSmithTableBlockB.getNeighbourDirection((BedPart)state.m_61143_(PART), (Direction)state.m_61143_((Property)FACING))) {
            return facingState.m_60713_((Block)this) && facingState.m_61143_(PART) != state.m_61143_(PART) ? state : Blocks.f_50016_.m_49966_();
        }
        return super.m_7417_(state, direction, facingState, level, currentPos, facingPos);
    }

    @Override
    public boolean isRoot(BlockState blockState) {
        return ((BedPart)blockState.m_61143_(PART)).equals((Object)BedPart.FOOT);
    }

    @Override
    public float parseRotation(Direction direction) {
        return 90 - 90 * direction.m_122416_();
    }

    @Override
    public BlockPos getRootPos(BlockPos pos, BlockState blockState) {
        return ((BedPart)blockState.m_61143_(PART)).equals((Object)BedPart.FOOT) ? pos : pos.m_121945_(GunSmithTableBlockB.getNeighbourDirection(BedPart.HEAD, (Direction)blockState.m_61143_((Property)FACING)));
    }
}
