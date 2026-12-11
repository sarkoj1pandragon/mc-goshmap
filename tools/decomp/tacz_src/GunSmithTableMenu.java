/*
 * Decompiled with CFR 0.152.
 * 
 * Could not load the following classes:
 *  com.tacz.guns.api.DefaultAssets
 *  com.tacz.guns.api.TimelessAPI
 *  com.tacz.guns.config.sync.SyncConfig
 *  com.tacz.guns.crafting.GunSmithTableIngredient
 *  com.tacz.guns.crafting.GunSmithTableRecipe
 *  com.tacz.guns.network.NetworkHandler
 *  com.tacz.guns.network.message.ServerMessageCraft
 *  com.tacz.guns.resource.filter.RecipeFilter
 *  com.tacz.guns.resource.index.CommonBlockIndex
 *  com.tacz.guns.resource.pojo.data.block.TabConfig
 *  it.unimi.dsi.fastutil.ints.Int2IntArrayMap
 *  it.unimi.dsi.fastutil.ints.IntIterator
 *  javax.annotation.Nullable
 *  net.minecraft.resources.ResourceLocation
 *  net.minecraft.world.entity.Entity
 *  net.minecraft.world.entity.item.ItemEntity
 *  net.minecraft.world.entity.player.Inventory
 *  net.minecraft.world.entity.player.Player
 *  net.minecraft.world.inventory.AbstractContainerMenu
 *  net.minecraft.world.inventory.MenuType
 *  net.minecraft.world.item.ItemStack
 *  net.minecraft.world.item.crafting.Recipe
 *  net.minecraft.world.item.crafting.RecipeManager
 *  net.minecraft.world.level.Level
 *  net.minecraftforge.common.capabilities.ForgeCapabilities
 *  net.minecraftforge.common.extensions.IForgeMenuType
 */
package com.tacz.guns.inventory;

import com.tacz.guns.api.DefaultAssets;
import com.tacz.guns.api.TimelessAPI;
import com.tacz.guns.config.sync.SyncConfig;
import com.tacz.guns.crafting.GunSmithTableIngredient;
import com.tacz.guns.crafting.GunSmithTableRecipe;
import com.tacz.guns.network.NetworkHandler;
import com.tacz.guns.network.message.ServerMessageCraft;
import com.tacz.guns.resource.filter.RecipeFilter;
import com.tacz.guns.resource.index.CommonBlockIndex;
import com.tacz.guns.resource.pojo.data.block.TabConfig;
import it.unimi.dsi.fastutil.ints.Int2IntArrayMap;
import it.unimi.dsi.fastutil.ints.IntIterator;
import java.util.List;
import javax.annotation.Nullable;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.entity.item.ItemEntity;
import net.minecraft.world.entity.player.Inventory;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.inventory.AbstractContainerMenu;
import net.minecraft.world.inventory.MenuType;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.item.crafting.Recipe;
import net.minecraft.world.item.crafting.RecipeManager;
import net.minecraft.world.level.Level;
import net.minecraftforge.common.capabilities.ForgeCapabilities;
import net.minecraftforge.common.extensions.IForgeMenuType;

public class GunSmithTableMenu
extends AbstractContainerMenu {
    public static final MenuType<GunSmithTableMenu> TYPE = IForgeMenuType.create((windowId, inv, data) -> {
        ResourceLocation blockId = data.m_130281_();
        return new GunSmithTableMenu(windowId, inv, blockId);
    });
    private final ResourceLocation blockId;
    private final RecipeFilter filter;
    @Nullable
    private ResourceLocation requestedRecipeId;

    public GunSmithTableMenu(int id, Inventory inventory, @Nullable ResourceLocation resourceLocation) {
        super(TYPE, id);
        this.blockId = resourceLocation;
        this.filter = TimelessAPI.getCommonBlockIndex((ResourceLocation)this.getBlockId()).map(CommonBlockIndex::getFilter).orElse(null);
    }

    @Nullable
    public ResourceLocation getBlockId() {
        return this.blockId;
    }

    public boolean canSelectRecipe(ResourceLocation recipeId, RecipeManager recipeManager) {
        if (this.blockId == null || TimelessAPI.getCommonBlockIndex((ResourceLocation)this.blockId).isEmpty()) {
            return false;
        }
        GunSmithTableRecipe recipe = this.getRecipe(recipeId, recipeManager);
        if (recipe == null) {
            return false;
        }
        if (DefaultAssets.DEFAULT_BLOCK_ID.equals((Object)this.blockId) && !((Boolean)SyncConfig.ENABLE_TABLE_FILTER.get()).booleanValue()) {
            return TabConfig.DEFAULT_TABS.stream().anyMatch(tab -> tab.id().equals((Object)recipe.getTab()));
        }
        return true;
    }

    public void requestRecipeSelection(ResourceLocation recipeId) {
        this.requestedRecipeId = recipeId;
    }

    @Nullable
    public ResourceLocation consumeRecipeSelection() {
        ResourceLocation recipeId = this.requestedRecipeId;
        this.requestedRecipeId = null;
        return recipeId;
    }

    public ItemStack m_7648_(Player player, int pIndex) {
        return ItemStack.f_41583_;
    }

    public boolean m_6875_(Player player) {
        return player.m_6084_();
    }

    @Nullable
    private GunSmithTableRecipe getRecipe(ResourceLocation recipeId, RecipeManager recipeManager) {
        if (!(DefaultAssets.DEFAULT_BLOCK_ID.equals((Object)this.getBlockId()) && !((Boolean)SyncConfig.ENABLE_TABLE_FILTER.get()).booleanValue() || this.filter == null || this.filter.contains(recipeId))) {
            return null;
        }
        Recipe recipe = recipeManager.m_44043_(recipeId).orElse(null);
        if (recipe instanceof GunSmithTableRecipe) {
            GunSmithTableRecipe gunSmithTableRecipe = (GunSmithTableRecipe)recipe;
            boolean flag = TimelessAPI.getCommonBlockIndex((ResourceLocation)this.getBlockId()).map(blockIndex -> blockIndex.getData().getTabs().stream().noneMatch(tab -> tab.id().equals((Object)gunSmithTableRecipe.getTab()))).orElse(true);
            if (DefaultAssets.DEFAULT_BLOCK_ID.equals((Object)this.getBlockId()) && !((Boolean)SyncConfig.ENABLE_TABLE_FILTER.get()).booleanValue()) {
                flag = false;
            }
            if (flag) {
                return null;
            }
            return gunSmithTableRecipe;
        }
        return null;
    }

    public void doCraft(ResourceLocation recipeId, Player player) {
        GunSmithTableRecipe recipe = this.getRecipe(recipeId, player.m_9236_().m_7465_());
        if (recipe == null) {
            return;
        }
        player.getCapability(ForgeCapabilities.ITEM_HANDLER, null).ifPresent(handler -> {
            if (!player.m_7500_()) {
                Int2IntArrayMap recordCount = new Int2IntArrayMap();
                List ingredients = recipe.getInputs();
                for (GunSmithTableIngredient ingredient : ingredients) {
                    int count = 0;
                    for (int slotIndex = 0; slotIndex < handler.getSlots(); ++slotIndex) {
                        ItemStack stack = handler.getStackInSlot(slotIndex);
                        int stackCount = stack.m_41613_();
                        if (stack.m_41619_() || !ingredient.getIngredient().test(stack)) continue;
                        if ((count += stackCount) <= ingredient.getCount()) {
                            recordCount.put(slotIndex, stackCount);
                            continue;
                        }
                        int remaining = count - ingredient.getCount();
                        recordCount.put(slotIndex, stackCount - remaining);
                        break;
                    }
                    if (count >= ingredient.getCount()) continue;
                    return;
                }
                IntIterator intIterator = recordCount.keySet().iterator();
                while (intIterator.hasNext()) {
                    int slotIndex = (Integer)intIterator.next();
                    handler.extractItem(slotIndex, recordCount.get(slotIndex), false);
                }
            }
            Level level = player.m_9236_();
            if (!level.f_46443_) {
                ItemStack result = recipe.m_8043_(level.m_9598_());
                int stackLimit = Math.max(1, Math.min(result.m_41741_(), 127));
                while (!result.m_41619_()) {
                    ItemStack stack = result.m_41620_(stackLimit);
                    ItemEntity itemEntity = new ItemEntity(level, player.m_20185_(), player.m_20186_() + 0.5, player.m_20189_(), stack);
                    itemEntity.m_32010_(0);
                    level.m_7967_((Entity)itemEntity);
                }
            }
            player.f_36095_.m_182423_();
            NetworkHandler.sendToClientPlayer((Object)new ServerMessageCraft(this.f_38840_), (Player)player);
        });
    }
}
