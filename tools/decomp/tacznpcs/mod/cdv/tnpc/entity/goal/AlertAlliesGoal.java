/*
 * Decompiled with CFR 0.152.
 * 
 * Could not load the following classes:
 *  javax.annotation.Nullable
 *  net.minecraft.world.entity.LivingEntity
 *  net.minecraft.world.entity.Mob
 *  net.minecraft.world.entity.ai.goal.Goal$Flag
 *  net.minecraft.world.entity.ai.goal.target.TargetGoal
 *  net.minecraft.world.entity.ai.targeting.TargetingConditions
 *  net.minecraft.world.entity.player.Player
 *  net.minecraft.world.phys.AABB
 */
package mod.cdv.tnpc.entity.goal;

import java.util.EnumSet;
import java.util.List;
import javax.annotation.Nullable;
import mod.cdv.tnpc.entity.AutoGunOperator;
import net.minecraft.world.entity.LivingEntity;
import net.minecraft.world.entity.Mob;
import net.minecraft.world.entity.ai.goal.Goal;
import net.minecraft.world.entity.ai.goal.target.TargetGoal;
import net.minecraft.world.entity.ai.targeting.TargetingConditions;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.phys.AABB;

public class AlertAlliesGoal
extends TargetGoal {
    private final AutoGunOperator op;
    @Nullable
    private LivingEntity potentialTarget;
    private final TargetingConditions attackTargeting = TargetingConditions.m_148352_().m_26883_(64.0);

    public AlertAlliesGoal(AutoGunOperator op) {
        super((Mob)op, false, true);
        this.op = op;
        this.m_7021_(EnumSet.of(Goal.Flag.TARGET));
    }

    public boolean m_8036_() {
        if (this.op.m_5448_() != null) {
            return false;
        }
        if (this.op.getTemplate() == null) {
            return false;
        }
        AABB aabb = this.op.m_20191_().m_82377_(24.0, 8.0, 24.0);
        List<LivingEntity> list = this.op.m_9236_().m_45971_(LivingEntity.class, this.attackTargeting, (LivingEntity)this.op, aabb).stream().filter(lv -> {
            if (lv == this.op) {
                return false;
            }
            return this.op.isAlliedTo((LivingEntity)lv);
        }).toList();
        for (LivingEntity livingentity : list) {
            if (livingentity.m_21188_() == null) continue;
            this.potentialTarget = livingentity.m_21188_();
        }
        return this.potentialTarget != null && (!(this.potentialTarget instanceof Player) || !this.potentialTarget.m_5833_() && !((Player)this.potentialTarget).m_7500_());
    }

    public void m_8056_() {
        this.op.m_6710_(this.potentialTarget);
        super.m_8056_();
    }

    public void m_8041_() {
    }
}

