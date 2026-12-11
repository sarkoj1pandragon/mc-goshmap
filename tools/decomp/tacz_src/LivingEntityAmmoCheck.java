/*
 * Decompiled with CFR 0.152.
 * 
 * Could not load the following classes:
 *  com.tacz.guns.config.common.GunConfig
 *  net.minecraft.world.entity.LivingEntity
 *  net.minecraft.world.entity.player.Player
 */
package com.tacz.guns.entity.shooter;

import com.tacz.guns.config.common.GunConfig;
import net.minecraft.world.entity.LivingEntity;
import net.minecraft.world.entity.player.Player;

public class LivingEntityAmmoCheck {
    private final LivingEntity shooter;

    public LivingEntityAmmoCheck(LivingEntity shooter) {
        this.shooter = shooter;
    }

    public boolean needCheckAmmo() {
        LivingEntity livingEntity = this.shooter;
        if (livingEntity instanceof Player) {
            Player player = (Player)livingEntity;
            return !player.m_7500_();
        }
        return true;
    }

    public boolean consumesAmmoOrNot() {
        LivingEntity livingEntity = this.shooter;
        if (livingEntity instanceof Player) {
            Player player = (Player)livingEntity;
            return !player.m_7500_() || (Boolean)GunConfig.CREATIVE_PLAYER_CONSUME_AMMO.get() != false;
        }
        return true;
    }
}
