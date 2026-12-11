/*
 * Decompiled with CFR 0.152.
 * 
 * Could not load the following classes:
 *  com.tacz.guns.api.entity.ReloadState$StateType
 *  com.tacz.guns.api.entity.ShootResult
 *  com.tacz.guns.item.ModernKineticGunItem
 *  net.minecraft.util.TimeUtil
 *  net.minecraft.util.valueproviders.UniformInt
 *  net.minecraft.world.entity.Entity
 *  net.minecraft.world.entity.LivingEntity
 *  net.minecraft.world.entity.ai.goal.Goal
 *  net.minecraft.world.entity.ai.goal.Goal$Flag
 *  net.minecraft.world.level.pathfinder.Path
 */
package mod.cdv.tnpc.entity.goal;

import com.tacz.guns.api.entity.ReloadState;
import com.tacz.guns.api.entity.ShootResult;
import com.tacz.guns.item.ModernKineticGunItem;
import java.util.EnumSet;
import mod.cdv.tnpc.entity.AutoGunOperator;
import net.minecraft.util.TimeUtil;
import net.minecraft.util.valueproviders.UniformInt;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.entity.LivingEntity;
import net.minecraft.world.entity.ai.goal.Goal;
import net.minecraft.world.level.pathfinder.Path;

public class FireAtNearestTargetGoal<T extends AutoGunOperator>
extends Goal {
    public static final UniformInt PATHFINDING_DELAY_RANGE = TimeUtil.m_145020_((int)1, (int)2);
    private final T mob;
    public GunState gunState;
    public ShootResult lastResult = ShootResult.NOT_GUN;
    public final double speedModifier;
    public final float attackRadiusSqr;
    public int seeTime;
    public int attackDelay;
    public int attackBurst;
    public int updatePathDelay;
    public Path panicPath;
    private boolean strafingBackwards;
    private boolean strafingClockwise;
    private int strafingTime;

    public FireAtNearestTargetGoal(T p_25814_, double p_25815_, float p_25816_) {
        this.gunState = GunState.EMPTY;
        this.mob = p_25814_;
        this.speedModifier = p_25815_;
        this.attackRadiusSqr = p_25816_ * p_25816_;
        this.m_7021_(EnumSet.of(Goal.Flag.MOVE, Goal.Flag.LOOK));
    }

    public boolean m_8036_() {
        return this.isValidTarget() && this.isHoldingGun();
    }

    public boolean isHoldingGun() {
        return this.mob.m_21093_(is -> is.m_41720_() instanceof ModernKineticGunItem);
    }

    public boolean m_8045_() {
        return this.isValidTarget() && (this.m_8036_() || !this.mob.m_21573_().m_26571_()) && this.isHoldingGun();
    }

    private boolean isValidTarget() {
        return this.mob.m_5448_() != null && this.mob.m_5448_().m_6084_();
    }

    public void m_8041_() {
        super.m_8041_();
        this.mob.m_21561_(false);
        this.mob.m_6710_(null);
        this.seeTime = 0;
        ((AutoGunOperator)((Object)this.mob)).aim(false);
    }

    public boolean m_183429_() {
        return true;
    }

    public void m_8037_() {
        LivingEntity livingentity = this.mob.m_5448_();
        if (livingentity != null) {
            boolean flag2;
            double d0;
            boolean flag1;
            this.panicPath = null;
            boolean flag = this.mob.m_21574_().m_148306_((Entity)livingentity);
            boolean bl = flag1 = this.seeTime > 0;
            if (flag != flag1) {
                this.seeTime = 0;
            }
            this.seeTime = flag ? ++this.seeTime : --this.seeTime;
            ++this.strafingTime;
            if (this.strafingTime >= 80) {
                if ((double)this.mob.m_217043_().m_188501_() < 0.3) {
                    boolean bl2 = this.strafingClockwise = !this.strafingClockwise;
                }
                if ((double)this.mob.m_217043_().m_188501_() < 0.3) {
                    this.strafingBackwards = !this.strafingBackwards;
                }
                this.strafingTime = 0;
            }
            if ((d0 = this.mob.m_20280_((Entity)livingentity)) > (double)(this.attackRadiusSqr * 0.75f)) {
                this.strafingBackwards = false;
            } else if (d0 < (double)(this.attackRadiusSqr * 0.25f)) {
                this.strafingBackwards = true;
            }
            boolean bl3 = flag2 = (d0 > (double)this.attackRadiusSqr || this.seeTime < 5) && this.attackDelay <= 0;
            if (flag2) {
                --this.updatePathDelay;
                if (this.updatePathDelay <= 0) {
                    this.mob.m_21573_().m_5624_((Entity)livingentity, this.canRun() ? this.speedModifier : this.speedModifier * (double)0.8f);
                    this.updatePathDelay = PATHFINDING_DELAY_RANGE.m_214085_(this.mob.m_217043_());
                }
            } else {
                this.updatePathDelay = 0;
                this.mob.m_21573_().m_26573_();
            }
            if (d0 <= 3.0 && ((AutoGunOperator)((Object)this.mob)).hasMelee()) {
                return;
            }
            this.mob.m_21563_().m_24960_((Entity)livingentity, 30.0f, 30.0f);
            if (this.gunState == GunState.EMPTY) {
                ((AutoGunOperator)((Object)this.mob)).reload();
                this.gunState = GunState.RELOADING;
            } else if (this.gunState == GunState.RELOADING) {
                if (((AutoGunOperator)((Object)this.mob)).getDataHolder().reloadStateType == ReloadState.StateType.TACTICAL_RELOAD_FINISHING || ((AutoGunOperator)((Object)this.mob)).getDataHolder().reloadStateType == ReloadState.StateType.EMPTY_RELOAD_FINISHING || ((AutoGunOperator)((Object)this.mob)).getDataHolder().reloadStateType == ReloadState.StateType.NOT_RELOADING) {
                    this.gunState = GunState.LOADED;
                    this.attackDelay();
                }
            } else if (this.gunState == GunState.LOADED) {
                --this.attackDelay;
                if (this.attackDelay <= 0) {
                    this.gunState = GunState.READY_TO_ATTACK;
                    this.attackBurst = ((AutoGunOperator)((Object)this.mob)).getStateBurst();
                    ((AutoGunOperator)((Object)this.mob)).aim(this.mob.m_20280_((Entity)this.mob.m_5448_()) > 10.0);
                }
            } else if (this.gunState == GunState.READY_TO_ATTACK && flag) {
                this.lastResult = ((AutoGunOperator)((Object)this.mob)).shoot(() -> Float.valueOf(this.mob.m_5686_(1.0f)), () -> Float.valueOf(this.mob.m_5675_(1.0f)));
                if (this.lastResult == ShootResult.NOT_DRAW) {
                    ((AutoGunOperator)((Object)this.mob)).draw(() -> this.mob.m_21205_());
                    return;
                }
                if (this.lastResult == ShootResult.NO_AMMO) {
                    this.gunState = GunState.EMPTY;
                    return;
                }
                if (this.lastResult == ShootResult.NEED_BOLT) {
                    ((AutoGunOperator)((Object)this.mob)).bolt();
                    return;
                }
                if (this.lastResult == ShootResult.SUCCESS) {
                    --this.attackBurst;
                    if (this.attackBurst == 0) {
                        this.attackDelay();
                        this.gunState = GunState.LOADED;
                    }
                }
            }
        }
    }

    public void attackDelay() {
        this.attackDelay = ((AutoGunOperator)((Object)this.mob)).getStateRangedCooldown() * this.mob.m_217043_().m_188503_(6) + (int)Math.min(this.mob.m_20280_((Entity)this.mob.m_5448_()) / 12.0, 8.0) + 5;
    }

    private boolean canRun() {
        return this.gunState == GunState.EMPTY;
    }

    public static enum GunState {
        EMPTY,
        RELOADING,
        LOADED,
        READY_TO_ATTACK;

    }
}

