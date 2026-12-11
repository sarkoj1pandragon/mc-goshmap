/*
 * Decompiled with CFR 0.152.
 * 
 * Could not load the following classes:
 *  dev.kosmx.playerAnim.minecraftApi.PlayerAnimationAccess
 *  net.minecraft.client.player.AbstractClientPlayer
 */
package mod.cdv.tnpc.client;

import dev.kosmx.playerAnim.minecraftApi.PlayerAnimationAccess;
import java.util.Map;
import mod.cdv.tnpc.client.FakePlayer;
import mod.cdv.tnpc.client.render.AutoGunOperatorRenderer;
import mod.cdv.tnpc.entity.AutoGunOperator;
import net.minecraft.client.player.AbstractClientPlayer;

public final class FakePlayerPlayerAnimatorEvent {
    public static void animateTick() {
        AutoGunOperatorRenderer.fakePlayerCache.entrySet().removeIf(entry -> ((AutoGunOperator)((Object)((Object)entry.getKey()))).m_213877_());
        for (Map.Entry<AutoGunOperator, FakePlayer> set : AutoGunOperatorRenderer.fakePlayerCache.entrySet()) {
            FakePlayer plr = set.getValue();
            double dx = plr.link.m_20185_() - plr.link.f_19854_;
            double dz = plr.link.m_20189_() - plr.link.f_19856_;
            float movement = (float)Math.sqrt(dx * dx + dz * dz) * 4.0f;
            movement = Math.min(movement, 1.0f);
            plr.f_267362_.m_267566_(movement, 0.2f);
            PlayerAnimationAccess.getPlayerAnimLayer((AbstractClientPlayer)plr).tick();
        }
    }
}

