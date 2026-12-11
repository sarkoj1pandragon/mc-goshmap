/*
 * Decompiled with CFR 0.152.
 * 
 * Could not load the following classes:
 *  com.tacz.guns.api.TimelessAPI
 *  com.tacz.guns.client.resource.GunDisplayInstance
 *  com.tacz.guns.compat.playeranimator.PlayerAnimatorCompat
 *  com.tacz.guns.compat.playeranimator.animation.AnimationManager
 *  net.minecraft.client.Minecraft
 *  net.minecraft.client.player.AbstractClientPlayer
 *  net.minecraft.resources.ResourceLocation
 *  net.minecraft.world.entity.Entity
 *  net.minecraft.world.entity.Pose
 *  net.minecraft.world.item.ItemStack
 */
package mod.cdv.tnpc.client;

import com.tacz.guns.api.TimelessAPI;
import com.tacz.guns.client.resource.GunDisplayInstance;
import com.tacz.guns.compat.playeranimator.PlayerAnimatorCompat;
import com.tacz.guns.compat.playeranimator.animation.AnimationManager;
import mod.cdv.tnpc.client.FakePlayer;
import mod.cdv.tnpc.client.render.AutoGunOperatorRenderer;
import mod.cdv.tnpc.entity.AutoGunOperator;
import net.minecraft.client.Minecraft;
import net.minecraft.client.player.AbstractClientPlayer;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.entity.Pose;
import net.minecraft.world.item.ItemStack;

public final class ClientAnimationManager {
    public static void reload(int entityId) {
        FakePlayer plr = AutoGunOperatorRenderer.fakePlayerCache.get(Minecraft.m_91087_().f_91073_.m_6815_(entityId));
        if (plr != null) {
            TimelessAPI.getGunDisplay((ItemStack)plr.m_21205_()).ifPresent(index -> {
                if (!plr.m_6069_() && plr.m_20089_() == Pose.SWIMMING) {
                    AnimationManager.playOnceAnimation((AbstractClientPlayer)plr, (GunDisplayInstance)index, (ResourceLocation)PlayerAnimatorCompat.ONCE_UPPER_ANIMATION, (String)"lie_reload");
                } else {
                    AnimationManager.playOnceAnimation((AbstractClientPlayer)plr, (GunDisplayInstance)index, (ResourceLocation)PlayerAnimatorCompat.ONCE_UPPER_ANIMATION, (String)"reload_upper");
                }
            });
        }
    }

    public static void melee(int entityId) {
        FakePlayer plr = AutoGunOperatorRenderer.fakePlayerCache.get(Minecraft.m_91087_().f_91073_.m_6815_(entityId));
        if (plr != null) {
            TimelessAPI.getGunDisplay((ItemStack)plr.m_21205_()).ifPresent(index -> {
                int randomIndex = plr.m_217043_().m_188503_(3);
                String animationName = switch (randomIndex) {
                    case 0 -> "melee_upper";
                    case 1 -> "melee_2_upper";
                    default -> "melee_3_upper";
                };
                AnimationManager.playOnceAnimation((AbstractClientPlayer)plr, (GunDisplayInstance)index, (ResourceLocation)PlayerAnimatorCompat.ONCE_UPPER_ANIMATION, (String)animationName);
            });
        }
    }

    public static void crawl(int entityId) {
        Entity ent = Minecraft.m_91087_().f_91073_.m_6815_(entityId);
        if (ent instanceof AutoGunOperator) {
            AutoGunOperator au = (AutoGunOperator)ent;
            FakePlayer plr = AutoGunOperatorRenderer.fakePlayerCache.get(ent);
            if (plr != null) {
                plr.crawl(au.tacz$data.isCrawling);
            }
        }
    }
}

