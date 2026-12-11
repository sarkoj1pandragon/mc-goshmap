/*
 * Decompiled with CFR 0.152.
 * 
 * Could not load the following classes:
 *  com.tacz.guns.api.TimelessAPI
 *  com.tacz.guns.api.item.builder.BlockItemBuilder
 *  com.tacz.guns.api.item.nbt.BlockItemDataAccessor
 *  com.tacz.guns.client.resource.index.ClientBlockIndex
 *  com.tacz.guns.inventory.tooltip.BlockItemTooltip
 *  com.tacz.guns.resource.index.CommonBlockIndex
 *  com.tacz.guns.util.ContentPackOrder
 *  javax.annotation.Nonnull
 *  net.minecraft.core.NonNullList
 *  net.minecraft.network.chat.Component
 *  net.minecraft.resources.ResourceLocation
 *  net.minecraft.world.inventory.tooltip.TooltipComponent
 *  net.minecraft.world.item.BlockItem
 *  net.minecraft.world.item.Item$Properties
 *  net.minecraft.world.item.ItemStack
 *  net.minecraft.world.level.ItemLike
 *  net.minecraft.world.level.block.Block
 *  net.minecraftforge.api.distmarker.Dist
 *  net.minecraftforge.api.distmarker.OnlyIn
 *  net.minecraftforge.client.extensions.common.IClientItemExtensions
 *  org.jetbrains.annotations.NotNull
 */
package com.tacz.guns.item;

import com.tacz.guns.api.TimelessAPI;
import com.tacz.guns.api.item.builder.BlockItemBuilder;
import com.tacz.guns.api.item.nbt.BlockItemDataAccessor;
import com.tacz.guns.client.resource.index.ClientBlockIndex;
import com.tacz.guns.inventory.tooltip.BlockItemTooltip;
import com.tacz.guns.resource.index.CommonBlockIndex;
import com.tacz.guns.util.ContentPackOrder;
import java.util.Optional;
import java.util.function.Consumer;
import javax.annotation.Nonnull;
import net.minecraft.core.NonNullList;
import net.minecraft.network.chat.Component;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.world.inventory.tooltip.TooltipComponent;
import net.minecraft.world.item.BlockItem;
import net.minecraft.world.item.Item;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.level.ItemLike;
import net.minecraft.world.level.block.Block;
import net.minecraftforge.api.distmarker.Dist;
import net.minecraftforge.api.distmarker.OnlyIn;
import net.minecraftforge.client.extensions.common.IClientItemExtensions;
import org.jetbrains.annotations.NotNull;

public class GunSmithTableItem
extends BlockItem
implements BlockItemDataAccessor {
    public GunSmithTableItem(Block block) {
        super(block, new Item.Properties().m_41487_(1));
    }

    public void initializeClient(Consumer<IClientItemExtensions> consumer) {
        consumer.accept((IClientItemExtensions)new /* Unavailable Anonymous Inner Class!! */);
    }

    public static NonNullList<ItemStack> fillItemCategory() {
        NonNullList stacks = NonNullList.m_122779_();
        TimelessAPI.getAllCommonBlockIndex().stream().sorted(ContentPackOrder.byNamespace()).forEach(blockIndex -> {
            BlockItem blockItem = ((CommonBlockIndex)blockIndex.getValue()).getBlock();
            if (!(blockItem instanceof GunSmithTableItem)) {
                return;
            }
            ItemStack stack = BlockItemBuilder.create((ItemLike)blockItem).setId((ResourceLocation)blockIndex.getKey()).build();
            stacks.add((Object)stack);
        });
        return stacks;
    }

    @Nonnull
    @OnlyIn(value=Dist.CLIENT)
    public Component m_7626_(@Nonnull ItemStack stack) {
        ResourceLocation blockId = this.getBlockId(stack);
        Optional blockIndex = TimelessAPI.getClientBlockIndex((ResourceLocation)blockId);
        if (blockIndex.isPresent()) {
            return Component.m_237115_((String)((ClientBlockIndex)blockIndex.get()).getName());
        }
        return super.m_7626_(stack);
    }

    @NotNull
    public Optional<TooltipComponent> m_142422_(ItemStack pStack) {
        return Optional.of(new BlockItemTooltip(this.getBlockId(pStack)));
    }
}
