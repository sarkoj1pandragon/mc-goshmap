/*
 * Decompiled with CFR 0.152.
 * 
 * Could not load the following classes:
 *  com.tacz.guns.api.TimelessAPI
 *  com.tacz.guns.api.entity.ReloadState
 *  com.tacz.guns.api.item.GunTabType
 *  com.tacz.guns.api.item.IAmmo
 *  com.tacz.guns.api.item.IAmmoBox
 *  com.tacz.guns.api.item.IAnimationItem
 *  com.tacz.guns.api.item.IAttachment
 *  com.tacz.guns.api.item.attachment.AttachmentType
 *  com.tacz.guns.api.item.builder.AmmoItemBuilder
 *  com.tacz.guns.api.item.builder.GunItemBuilder
 *  com.tacz.guns.api.item.gun.FireMode
 *  com.tacz.guns.client.resource.index.ClientGunIndex
 *  com.tacz.guns.entity.shooter.ShooterDataHolder
 *  com.tacz.guns.inventory.tooltip.GunTooltip
 *  com.tacz.guns.resource.index.CommonGunIndex
 *  com.tacz.guns.resource.pojo.data.gun.FeedType
 *  com.tacz.guns.resource.pojo.data.gun.GunData
 *  com.tacz.guns.util.AttachmentDataUtils
 *  com.tacz.guns.util.ContentPackOrder
 *  com.tacz.guns.util.DefaultGunAttachments
 *  com.tacz.guns.util.GunAmmoUnloadHelper
 *  com.tacz.guns.util.SlotAdapterHelper
 *  javax.annotation.Nonnull
 *  net.minecraft.core.NonNullList
 *  net.minecraft.network.chat.Component
 *  net.minecraft.resources.ResourceLocation
 *  net.minecraft.world.entity.Entity
 *  net.minecraft.world.entity.LivingEntity
 *  net.minecraft.world.entity.player.Player
 *  net.minecraft.world.entity.projectile.Projectile
 *  net.minecraft.world.inventory.tooltip.TooltipComponent
 *  net.minecraft.world.item.Item
 *  net.minecraft.world.item.Item$Properties
 *  net.minecraft.world.item.ItemStack
 *  net.minecraftforge.api.distmarker.Dist
 *  net.minecraftforge.api.distmarker.OnlyIn
 *  net.minecraftforge.client.extensions.common.IClientItemExtensions
 *  net.minecraftforge.common.capabilities.ForgeCapabilities
 *  net.minecraftforge.items.IItemHandler
 *  net.minecraftforge.items.ItemHandlerHelper
 */
package com.tacz.guns.api.item.gun;

import com.tacz.guns.api.DefaultAssets;
import com.tacz.guns.api.TimelessAPI;
import com.tacz.guns.api.entity.ReloadState;
import com.tacz.guns.api.item.GunTabType;
import com.tacz.guns.api.item.IAmmo;
import com.tacz.guns.api.item.IAmmoBox;
import com.tacz.guns.api.item.IAnimationItem;
import com.tacz.guns.api.item.IAttachment;
import com.tacz.guns.api.item.IGun;
import com.tacz.guns.api.item.attachment.AttachmentType;
import com.tacz.guns.api.item.builder.AmmoItemBuilder;
import com.tacz.guns.api.item.builder.GunItemBuilder;
import com.tacz.guns.api.item.gun.FireMode;
import com.tacz.guns.client.resource.index.ClientGunIndex;
import com.tacz.guns.entity.shooter.ShooterDataHolder;
import com.tacz.guns.inventory.tooltip.GunTooltip;
import com.tacz.guns.resource.index.CommonGunIndex;
import com.tacz.guns.resource.pojo.data.gun.FeedType;
import com.tacz.guns.resource.pojo.data.gun.GunData;
import com.tacz.guns.util.AttachmentDataUtils;
import com.tacz.guns.util.ContentPackOrder;
import com.tacz.guns.util.DefaultGunAttachments;
import com.tacz.guns.util.GunAmmoUnloadHelper;
import com.tacz.guns.util.SlotAdapterHelper;
import java.util.Comparator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Optional;
import java.util.function.Consumer;
import java.util.function.Supplier;
import javax.annotation.Nonnull;
import net.minecraft.core.NonNullList;
import net.minecraft.network.chat.Component;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.entity.LivingEntity;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.entity.projectile.Projectile;
import net.minecraft.world.inventory.tooltip.TooltipComponent;
import net.minecraft.world.item.Item;
import net.minecraft.world.item.ItemStack;
import net.minecraftforge.api.distmarker.Dist;
import net.minecraftforge.api.distmarker.OnlyIn;
import net.minecraftforge.client.extensions.common.IClientItemExtensions;
import net.minecraftforge.common.capabilities.ForgeCapabilities;
import net.minecraftforge.items.IItemHandler;
import net.minecraftforge.items.ItemHandlerHelper;

public abstract class AbstractGunItem
extends Item
implements IGun,
IAnimationItem {
    protected AbstractGunItem(Item.Properties pProperties) {
        super(pProperties);
    }

    private static Comparator<Map.Entry<ResourceLocation, CommonGunIndex>> idNameSort() {
        return ContentPackOrder.byNamespace().thenComparingInt(m -> ((CommonGunIndex)m.getValue()).getSort());
    }

    public abstract boolean startBolt(ShooterDataHolder var1, ItemStack var2, LivingEntity var3);

    public abstract boolean tickBolt(ShooterDataHolder var1, ItemStack var2, LivingEntity var3);

    public abstract void shoot(ShooterDataHolder var1, ItemStack var2, Supplier<Float> var3, Supplier<Float> var4, LivingEntity var5);

    public abstract boolean startReload(ShooterDataHolder var1, ItemStack var2, LivingEntity var3);

    public abstract ReloadState tickReload(ShooterDataHolder var1, ItemStack var2, LivingEntity var3);

    public abstract void interruptReload(ShooterDataHolder var1, ItemStack var2, LivingEntity var3);

    public void unloadAmmo(ShooterDataHolder dataHolder, ItemStack gunItem, LivingEntity shooter) {
        this.unloadAmmo(gunItem, shooter, true, -1);
    }

    public int unloadAmmo(ItemStack gunItem, LivingEntity shooter, boolean unloadBarrel, int amount) {
        return TimelessAPI.getCommonGunIndex((ResourceLocation)this.getGunId(gunItem)).map(index -> GunAmmoUnloadHelper.unloadAmmo((LivingEntity)shooter, (ItemStack)gunItem, (AbstractGunItem)this, (CommonGunIndex)index, (boolean)unloadBarrel, (int)amount)).orElse(0);
    }

    public abstract void fireSelect(ShooterDataHolder var1, ItemStack var2);

    public abstract void melee(ShooterDataHolder var1, LivingEntity var2, ItemStack var3);

    public void tickHeat(ShooterDataHolder dataHolder, ItemStack gunItem, LivingEntity shooter) {
    }

    public void doBulletSpread(ShooterDataHolder dataHolder, ItemStack gunItem, LivingEntity shooter, Projectile projectile, int bulletCnt, float processedSpeed, float inaccuracy, float pitch, float yaw) {
        projectile.m_37251_((Entity)shooter, pitch, yaw, 0.0f, processedSpeed, inaccuracy);
    }

    public boolean canReload(LivingEntity shooter, ItemStack gunItem) {
        int maxAmmoCount;
        ResourceLocation gunId = this.getGunId(gunItem);
        CommonGunIndex gunIndex = TimelessAPI.getCommonGunIndex((ResourceLocation)gunId).orElse(null);
        if (gunIndex == null) {
            return false;
        }
        int currentAmmoCount = this.getCurrentAmmoCount(gunItem);
        if (currentAmmoCount >= (maxAmmoCount = AttachmentDataUtils.getAmmoCountWithAttachment((ItemStack)gunItem, (GunData)gunIndex.getGunData()))) {
            return false;
        }
        if (this.useInventoryAmmo(gunItem)) {
            return false;
        }
        if (gunIndex.getGunData().getReloadData().isInfinite()) {
            return true;
        }
        if (this.useDummyAmmo(gunItem)) {
            return this.getDummyAmmoAmount(gunItem) > 0;
        }
        return shooter.getCapability(ForgeCapabilities.ITEM_HANDLER, null).map(cap -> {
            for (int i = 0; i < cap.getSlots(); ++i) {
                IAmmoBox iAmmoBox;
                IAmmo iAmmo;
                ItemStack checkAmmoStack = cap.getStackInSlot(i);
                Item patt6495$temp = checkAmmoStack.m_41720_();
                if (patt6495$temp instanceof IAmmo && (iAmmo = (IAmmo)patt6495$temp).isAmmoOfGun(gunItem, checkAmmoStack)) {
                    return true;
                }
                Item patt6666$temp = checkAmmoStack.m_41720_();
                if (!(patt6666$temp instanceof IAmmoBox) || !(iAmmoBox = (IAmmoBox)patt6666$temp).isAmmoBoxOfGun(gunItem, checkAmmoStack)) continue;
                return true;
            }
            return false;
        }).orElse(false);
    }

    @Override
    public void dropAllAmmo(Player player, ItemStack gunItem) {
        if (this.useInventoryAmmo(gunItem)) {
            return;
        }
        int ammoCount = this.getCurrentAmmoCount(gunItem);
        if (ammoCount <= 0) {
            return;
        }
        ResourceLocation gunId = this.getGunId(gunItem);
        TimelessAPI.getCommonGunIndex((ResourceLocation)gunId).ifPresent(index -> {
            if (this.useDummyAmmo(gunItem)) {
                this.setCurrentAmmoCount(gunItem, 0);
                if (index.getGunData().getReloadData().getType().equals((Object)FeedType.FUEL)) {
                    return;
                }
                this.addDummyAmmoAmount(gunItem, ammoCount);
                return;
            }
            ResourceLocation ammoId = index.getGunData().getAmmoId();
            if (player.m_7500_()) {
                int maxAmmCount = AttachmentDataUtils.getAmmoCountWithAttachment((ItemStack)gunItem, (GunData)index.getGunData());
                this.setCurrentAmmoCount(gunItem, maxAmmCount);
                return;
            }
            if (index.getGunData().getReloadData().getType().equals((Object)FeedType.FUEL)) {
                this.setCurrentAmmoCount(gunItem, 0);
                return;
            }
            TimelessAPI.getCommonAmmoIndex((ResourceLocation)ammoId).ifPresent(ammoIndex -> {
                int count;
                int stackSize = ammoIndex.getStackSize();
                for (int remaining = ammoCount; remaining > 0; remaining -= count) {
                    count = Math.min(remaining, stackSize);
                    ItemStack ammoItem = AmmoItemBuilder.create().setId(ammoId).setCount(count).build();
                    ItemHandlerHelper.giveItemToPlayer((Player)player, (ItemStack)ammoItem);
                }
                this.setCurrentAmmoCount(gunItem, 0);
            });
        });
    }

    @Deprecated
    public int findAndExtractInventoryAmmos(IItemHandler itemHandler, ItemStack gunItem, int needAmmoCount) {
        return this.findAndExtractInventoryAmmo(itemHandler, gunItem, needAmmoCount);
    }

    public int findAndExtractInventoryAmmo(IItemHandler itemHandler, ItemStack gunItem, int needAmmoCount) {
        Item extractItem;
        IAmmo iAmmo;
        ItemStack checkAmmoStack;
        Item item;
        int cnt = needAmmoCount;
        for (int i = 0; !(i >= itemHandler.getSlots() || (item = (checkAmmoStack = itemHandler.getStackInSlot(i)).m_41720_()) instanceof IAmmo && (iAmmo = (IAmmo)item).isAmmoOfGun(gunItem, checkAmmoStack) && (cnt -= (extractItem = itemHandler.extractItem(i, cnt, false)).m_41613_()) <= 0); ++i) {
            IAmmoBox iAmmoBox;
            extractItem = checkAmmoStack.m_41720_();
            if (!(extractItem instanceof IAmmoBox) || !(iAmmoBox = (IAmmoBox)extractItem).isAmmoBoxOfGun(gunItem, checkAmmoStack)) continue;
            int boxAmmoCount = iAmmoBox.getAmmoCount(checkAmmoStack);
            int extractCount = Math.min(boxAmmoCount, cnt);
            int remainCount = boxAmmoCount - extractCount;
            iAmmoBox.setAmmoCount(checkAmmoStack, remainCount);
            if (remainCount <= 0) {
                iAmmoBox.setAmmoId(checkAmmoStack, DefaultAssets.EMPTY_AMMO_ID);
            }
            if ((cnt -= extractCount) <= 0) break;
        }
        return needAmmoCount - cnt;
    }

    public int findAndExtractDummyAmmo(ItemStack gunItem, int needAmmoCount) {
        int dummyAmmoCount = this.getDummyAmmoAmount(gunItem);
        int extractCount = Math.min(dummyAmmoCount, needAmmoCount);
        this.addDummyAmmoAmount(gunItem, -extractCount);
        return extractCount;
    }

    @Override
    public boolean allowAttachment(ItemStack gun, ItemStack attachmentItem) {
        IAttachment iAttachment = IAttachment.getIAttachmentOrNull((ItemStack)attachmentItem);
        IGun iGun = IGun.getIGunOrNull(gun);
        if (iGun != null && iAttachment != null) {
            AttachmentType attachmentType = iAttachment.getType(attachmentItem);
            ResourceLocation attachmentId = iAttachment.getAttachmentId(attachmentItem);
            return SlotAdapterHelper.allowsAttachment((ItemStack)gun, (AttachmentType)attachmentType, (ResourceLocation)attachmentId);
        }
        return false;
    }

    @Override
    public boolean allowAttachmentType(ItemStack gun, AttachmentType type) {
        IGun iGun = IGun.getIGunOrNull(gun);
        if (iGun != null) {
            return TimelessAPI.getCommonGunIndex((ResourceLocation)iGun.getGunId(gun)).map(gunIndex -> {
                List allowAttachments = gunIndex.getGunData().getAllowAttachments();
                if (allowAttachments == null) {
                    return false;
                }
                return allowAttachments.contains(type);
            }).orElse(false);
        }
        return false;
    }

    @Nonnull
    @OnlyIn(value=Dist.CLIENT)
    public Component m_7626_(@Nonnull ItemStack stack) {
        ResourceLocation gunId = this.getGunId(stack);
        Optional gunIndex = TimelessAPI.getClientGunIndex((ResourceLocation)gunId);
        if (gunIndex.isPresent()) {
            return Component.m_237115_((String)((ClientGunIndex)gunIndex.get()).getName());
        }
        return super.m_7626_(stack);
    }

    public static NonNullList<ItemStack> fillItemCategory(GunTabType type) {
        NonNullList stacks = NonNullList.m_122779_();
        TimelessAPI.getAllCommonGunIndex().stream().sorted(AbstractGunItem.idNameSort()).forEach(entry -> {
            String indexType;
            CommonGunIndex index = (CommonGunIndex)entry.getValue();
            GunData gunData = index.getGunData();
            String key = type.name().toLowerCase(Locale.US);
            if (key.equals(indexType = index.getType())) {
                ItemStack itemStack = GunItemBuilder.create().setId((ResourceLocation)entry.getKey()).setFireMode((FireMode)gunData.getFireModeSet().get(0)).setAmmoCount(gunData.getAmmoAmount()).setHeatData(gunData.hasHeatData()).setAmmoInBarrel(true).putAllVirtualAttachment(DefaultGunAttachments.defaults((ResourceLocation)((ResourceLocation)entry.getKey()))).build();
                stacks.add((Object)itemStack);
            }
        });
        return stacks;
    }

    public boolean onEntitySwing(ItemStack stack, LivingEntity entity) {
        return true;
    }

    public void initializeClient(Consumer<IClientItemExtensions> consumer) {
        consumer.accept((IClientItemExtensions)new /* Unavailable Anonymous Inner Class!! */);
    }

    @Nonnull
    public Optional<TooltipComponent> m_142422_(ItemStack stack) {
        Item item = stack.m_41720_();
        if (item instanceof IGun) {
            IGun iGun = (IGun)item;
            Optional optional = TimelessAPI.getCommonGunIndex((ResourceLocation)this.getGunId(stack));
            if (optional.isPresent()) {
                CommonGunIndex gunIndex = (CommonGunIndex)optional.get();
                ResourceLocation ammoId = gunIndex.getGunData().getAmmoId();
                return Optional.of(new GunTooltip(stack, iGun, ammoId, gunIndex));
            }
        }
        return Optional.empty();
    }

    @Override
    public boolean useInventoryAmmo(ItemStack gun) {
        if (gun.m_41720_() instanceof IGun) {
            Optional gunIndexOptional = TimelessAPI.getCommonGunIndex((ResourceLocation)this.getGunId(gun));
            if (gunIndexOptional.isEmpty()) {
                return false;
            }
            CommonGunIndex gunIndex = (CommonGunIndex)gunIndexOptional.get();
            return gunIndex.getGunData().getReloadData().getType().equals((Object)FeedType.INVENTORY);
        }
        return false;
    }

    @Override
    public boolean hasInventoryAmmo(LivingEntity shooter, ItemStack gun, boolean needCheckAmmo) {
        if (!this.useInventoryAmmo(gun)) {
            return false;
        }
        if (!needCheckAmmo) {
            return true;
        }
        if (this.useDummyAmmo(gun)) {
            return this.getDummyAmmoAmount(gun) > 0;
        }
        return shooter.getCapability(ForgeCapabilities.ITEM_HANDLER, null).map(cap -> {
            for (int i = 0; i < cap.getSlots(); ++i) {
                IAmmoBox iAmmoBox;
                IAmmo iAmmo;
                ItemStack checkAmmoStack = cap.getStackInSlot(i);
                Item patt17104$temp = checkAmmoStack.m_41720_();
                if (patt17104$temp instanceof IAmmo && (iAmmo = (IAmmo)patt17104$temp).isAmmoOfGun(gun, checkAmmoStack)) {
                    return true;
                }
                Item patt17271$temp = checkAmmoStack.m_41720_();
                if (!(patt17271$temp instanceof IAmmoBox) || !(iAmmoBox = (IAmmoBox)patt17271$temp).isAmmoBoxOfGun(gun, checkAmmoStack)) continue;
                return true;
            }
            return false;
        }).orElse(false);
    }

    @Override
    public int getRPM(ItemStack gun) {
        Item item = gun.m_41720_();
        if (item instanceof IGun) {
            IGun iGun = (IGun)item;
            return TimelessAPI.getCommonGunIndex((ResourceLocation)this.getGunId(gun)).map(CommonGunIndex::getGunData).map(gunData -> {
                FireMode fireMode = this.getFireMode(gun);
                int rpm = gunData.getRoundsPerMinute(fireMode);
                if (iGun.hasHeatData(gun)) {
                    rpm *= (int)iGun.lerpRPM(gun);
                }
                return rpm;
            }).orElse(300);
        }
        return 300;
    }

    @Override
    public boolean isCanCrawl(ItemStack gun) {
        if (gun.m_41720_() instanceof IGun) {
            return TimelessAPI.getCommonGunIndex((ResourceLocation)this.getGunId(gun)).map(CommonGunIndex::getGunData).map(GunData::isCanCrawl).orElse(false);
        }
        return false;
    }

    public boolean isSame(ItemStack i, ItemStack j) {
        IGun iGun1 = IGun.getIGunOrNull(i);
        IGun iGun2 = IGun.getIGunOrNull(j);
        if (iGun1 != null && iGun2 != null) {
            return iGun1.getGunId(i).equals((Object)iGun2.getGunId(j)) && iGun1.getGunDisplayId(i).equals((Object)iGun2.getGunDisplayId(j));
        }
        if (i.m_41619_() || j.m_41619_()) {
            return i.m_41619_() && j.m_41619_();
        }
        return ItemStack.m_41728_((ItemStack)i, (ItemStack)j);
    }
}
