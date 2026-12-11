/*
 * Decompiled with CFR 0.152.
 * 
 * Could not load the following classes:
 *  com.tacz.guns.item.ModernKineticGunItem
 *  net.minecraft.world.entity.Entity
 *  net.minecraft.world.entity.ai.goal.Goal
 *  net.minecraft.world.entity.ai.goal.Goal$Flag
 */
package mod.cdv.tnpc.entity.goal;

import com.tacz.guns.item.ModernKineticGunItem;
import java.util.EnumSet;
import mod.cdv.tnpc.entity.AutoGunOperator;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.entity.ai.goal.Goal;

public class GunMeleeGoal<T extends AutoGunOperator>
extends Goal {
    private final T mob;
    private final int minDistance;
    private int cooldown = 0;

    public GunMeleeGoal(T mob, int minDistance) {
        this.mob = mob;
        this.minDistance = minDistance;
        this.m_7021_(EnumSet.of(Goal.Flag.MOVE, Goal.Flag.LOOK));
    }

    public boolean m_8036_() {
        return this.mob.m_5448_() != null && this.isHoldingGun() && this.mob.m_20280_((Entity)this.mob.m_5448_()) <= (double)this.minDistance;
    }

    private boolean isHoldingGun() {
        return this.mob.m_21093_(is -> is.m_41720_() instanceof ModernKineticGunItem);
    }

    public void m_8037_() {
        this.mob.m_21563_().m_24960_((Entity)this.mob.m_5448_(), 30.0f, 30.0f);
        if (this.mob.m_21574_().m_148306_((Entity)this.mob.m_5448_())) {
            if (this.cooldown == 0) {
                ((AutoGunOperator)((Object)this.mob)).melee();
                this.cooldown = this.mob.m_217043_().m_216339_(80, 200);
            }
            --this.cooldown;
        }
    }
}

