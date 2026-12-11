/*
 * Decompiled with CFR 0.152.
 * 
 * Could not load the following classes:
 *  net.minecraft.world.entity.Entity
 *  net.minecraft.world.entity.LivingEntity
 *  net.minecraft.world.entity.Mob
 *  net.minecraft.world.entity.PathfinderMob
 *  net.minecraft.world.entity.ai.attributes.Attributes
 *  net.minecraft.world.entity.ai.goal.target.TargetGoal
 *  net.minecraft.world.entity.ai.targeting.TargetingConditions
 *  net.minecraft.world.phys.AABB
 */
package mod.cdv.tnpc.entity.goal;

import java.util.List;
import mod.cdv.tnpc.entity.AutoGunOperator;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.entity.LivingEntity;
import net.minecraft.world.entity.Mob;
import net.minecraft.world.entity.PathfinderMob;
import net.minecraft.world.entity.ai.attributes.Attributes;
import net.minecraft.world.entity.ai.goal.target.TargetGoal;
import net.minecraft.world.entity.ai.targeting.TargetingConditions;
import net.minecraft.world.phys.AABB;

public class AlertEnemiesGoal
extends TargetGoal {
    private final AutoGunOperator op;
    private final TargetingConditions attackTargeting = TargetingConditions.m_148352_().m_26883_(64.0);

    public AlertEnemiesGoal(AutoGunOperator op) {
        super((Mob)op, false, true);
        this.op = op;
    }

    public boolean m_8036_() {
        return true;
    }

    public void m_8037_() {
        if (this.op.getTemplate() == null) {
            return;
        }
        AABB aabb = this.op.m_20191_().m_82377_(24.0, 8.0, 24.0);
        List list = this.op.m_9236_().m_45971_(PathfinderMob.class, this.attackTargeting, (LivingEntity)this.op, aabb);
        for (PathfinderMob e : list) {
            if (e.m_5448_() != null || !((double)e.m_20270_((Entity)this.op) < e.m_21133_(Attributes.f_22277_)) || !this.op.isOpposedTo((LivingEntity)e)) continue;
            e.m_6710_((LivingEntity)this.op);
        }
    }
}

