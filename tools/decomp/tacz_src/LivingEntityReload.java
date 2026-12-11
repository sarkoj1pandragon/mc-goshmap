/*
 * Decompiled with CFR 0.152.
 * 
 * Could not load the following classes:
 *  com.tacz.guns.api.TimelessAPI
 *  com.tacz.guns.api.entity.IGunOperator
 *  com.tacz.guns.api.entity.ReloadState
 *  com.tacz.guns.api.entity.ReloadState$StateType
 *  com.tacz.guns.api.event.common.GunFinishReloadEvent
 *  com.tacz.guns.api.event.common.GunReloadEvent
 *  com.tacz.guns.api.item.gun.AbstractGunItem
 *  com.tacz.guns.entity.shooter.LivingEntityDrawGun
 *  com.tacz.guns.entity.shooter.LivingEntityShoot
 *  com.tacz.guns.entity.shooter.ShooterDataHolder
 *  com.tacz.guns.network.NetworkHandler
 *  com.tacz.guns.network.message.event.ServerMessageGunFinishReload
 *  com.tacz.guns.network.message.event.ServerMessageGunReload
 *  com.tacz.guns.resource.pojo.data.gun.Bolt
 *  com.tacz.guns.util.time.GunTime
 *  net.minecraft.resources.ResourceLocation
 *  net.minecraft.world.entity.Entity
 *  net.minecraft.world.entity.LivingEntity
 *  net.minecraft.world.item.Item
 *  net.minecraft.world.item.ItemStack
 *  net.minecraftforge.common.MinecraftForge
 *  net.minecraftforge.eventbus.api.Event
 *  net.minecraftforge.fml.LogicalSide
 */
package com.tacz.guns.entity.shooter;

import com.tacz.guns.api.TimelessAPI;
import com.tacz.guns.api.entity.IGunOperator;
import com.tacz.guns.api.entity.ReloadState;
import com.tacz.guns.api.event.common.GunFinishReloadEvent;
import com.tacz.guns.api.event.common.GunReloadEvent;
import com.tacz.guns.api.item.gun.AbstractGunItem;
import com.tacz.guns.entity.shooter.LivingEntityDrawGun;
import com.tacz.guns.entity.shooter.LivingEntityShoot;
import com.tacz.guns.entity.shooter.ShooterDataHolder;
import com.tacz.guns.network.NetworkHandler;
import com.tacz.guns.network.message.event.ServerMessageGunFinishReload;
import com.tacz.guns.network.message.event.ServerMessageGunReload;
import com.tacz.guns.resource.pojo.data.gun.Bolt;
import com.tacz.guns.util.time.GunTime;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.entity.LivingEntity;
import net.minecraft.world.item.Item;
import net.minecraft.world.item.ItemStack;
import net.minecraftforge.common.MinecraftForge;
import net.minecraftforge.eventbus.api.Event;
import net.minecraftforge.fml.LogicalSide;

public class LivingEntityReload {
    private final LivingEntity shooter;
    private final ShooterDataHolder data;
    private final LivingEntityDrawGun draw;
    private final LivingEntityShoot shoot;

    public LivingEntityReload(LivingEntity shooter, ShooterDataHolder data, LivingEntityDrawGun draw, LivingEntityShoot shoot) {
        this.shooter = shooter;
        this.data = data;
        this.draw = draw;
        this.shoot = shoot;
    }

    public void reload() {
        if (this.data.currentGunItem == null) {
            return;
        }
        ItemStack currentGunItem = (ItemStack)this.data.currentGunItem.get();
        Item item = currentGunItem.m_41720_();
        if (!(item instanceof AbstractGunItem)) {
            return;
        }
        AbstractGunItem gunItem = (AbstractGunItem)item;
        ResourceLocation gunId = gunItem.getGunId(currentGunItem);
        TimelessAPI.getCommonGunIndex((ResourceLocation)gunId).ifPresent(gunIndex -> {
            if (gunItem.useInventoryAmmo(currentGunItem)) {
                return;
            }
            if (this.data.reloadStateType.isReloading()) {
                return;
            }
            if (this.shoot.getShootCoolDown() != 0L) {
                return;
            }
            if (this.draw.getDrawCoolDown() != 0L) {
                return;
            }
            if (this.data.isBolting) {
                return;
            }
            IGunOperator gunOperator = IGunOperator.fromLivingEntity((LivingEntity)this.shooter);
            if (gunOperator.needCheckAmmo() && !gunItem.canReload(this.shooter, currentGunItem)) {
                return;
            }
            if (MinecraftForge.EVENT_BUS.post((Event)new GunReloadEvent(this.shooter, currentGunItem, LogicalSide.SERVER))) {
                return;
            }
            NetworkHandler.sendToTrackingEntity((Object)new ServerMessageGunReload(this.shooter.m_19879_(), currentGunItem), (Entity)this.shooter);
            Bolt boltType = gunIndex.getGunData().getBolt();
            int ammoCount = gunItem.getCurrentAmmoCount(currentGunItem) + (gunItem.hasBulletInBarrel(currentGunItem) && boltType != Bolt.OPEN_BOLT ? 1 : 0);
            this.data.reloadStateType = ammoCount <= 0 ? ReloadState.StateType.EMPTY_RELOAD_FEEDING : ReloadState.StateType.TACTICAL_RELOAD_FEEDING;
            this.data.reloadTimestamp = GunTime.nowMillis();
            if (!gunItem.startReload(this.data, currentGunItem, this.shooter)) {
                this.data.reloadStateType = ReloadState.StateType.NOT_RELOADING;
                this.data.reloadTimestamp = -1L;
            } else if (gunIndex.getGunData().isForceAimExitOnReload()) {
                gunOperator.aim(false);
            }
        });
    }

    public void cancelReload() {
        if (this.data.currentGunItem == null) {
            return;
        }
        ItemStack currentGunItem = (ItemStack)this.data.currentGunItem.get();
        Item item = currentGunItem.m_41720_();
        if (!(item instanceof AbstractGunItem)) {
            return;
        }
        AbstractGunItem gunItem = (AbstractGunItem)item;
        if (!this.data.reloadStateType.isReloading()) {
            return;
        }
        gunItem.interruptReload(this.data, currentGunItem, this.shooter);
    }

    public ReloadState tickReloadState() {
        AbstractGunItem abstractGunItem;
        Item item;
        ReloadState result = new ReloadState();
        if (this.data.reloadTimestamp == -1L) {
            return result;
        }
        ItemStack currentGunItem = this.data.currentGunItem == null ? ItemStack.f_41583_ : (ItemStack)this.data.currentGunItem.get();
        boolean finishedReload = false;
        if (currentGunItem != null && (item = currentGunItem.m_41720_()) instanceof AbstractGunItem && TimelessAPI.getCommonGunIndex((ResourceLocation)(abstractGunItem = (AbstractGunItem)item).getGunId(currentGunItem)).isPresent()) {
            result = abstractGunItem.tickReload(this.data, currentGunItem, this.shooter);
            finishedReload = this.data.reloadTimestamp != -1L && this.data.reloadStateType.isReloading() && !result.getStateType().isReloading() && !currentGunItem.m_41619_();
        }
        this.data.reloadStateType = result.getStateType();
        if (!result.getStateType().isReloading()) {
            this.data.reloadTimestamp = -1L;
        }
        if (finishedReload) {
            MinecraftForge.EVENT_BUS.post((Event)new GunFinishReloadEvent(this.shooter, currentGunItem, LogicalSide.SERVER));
            NetworkHandler.sendToTrackingEntityAndSelf((Entity)this.shooter, (Object)new ServerMessageGunFinishReload(this.shooter.m_19879_(), currentGunItem));
        }
        return result;
    }
}
