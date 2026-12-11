/*
 * Decompiled with CFR 0.152.
 * 
 * Could not load the following classes:
 *  com.mojang.authlib.GameProfile
 *  com.mojang.blaze3d.vertex.PoseStack
 *  net.minecraft.client.Minecraft
 *  net.minecraft.client.model.HumanoidArmorModel
 *  net.minecraft.client.model.HumanoidModel
 *  net.minecraft.client.model.HumanoidModel$ArmPose
 *  net.minecraft.client.model.PlayerModel
 *  net.minecraft.client.model.geom.ModelLayers
 *  net.minecraft.client.player.AbstractClientPlayer
 *  net.minecraft.client.renderer.MultiBufferSource
 *  net.minecraft.client.renderer.entity.EntityRendererProvider$Context
 *  net.minecraft.client.renderer.entity.HumanoidMobRenderer
 *  net.minecraft.client.renderer.entity.LivingEntityRenderer
 *  net.minecraft.client.renderer.entity.RenderLayerParent
 *  net.minecraft.client.renderer.entity.layers.ArrowLayer
 *  net.minecraft.client.renderer.entity.layers.BeeStingerLayer
 *  net.minecraft.client.renderer.entity.layers.CustomHeadLayer
 *  net.minecraft.client.renderer.entity.layers.ElytraLayer
 *  net.minecraft.client.renderer.entity.layers.HumanoidArmorLayer
 *  net.minecraft.client.renderer.entity.layers.ParrotOnShoulderLayer
 *  net.minecraft.client.renderer.entity.layers.PlayerItemInHandLayer
 *  net.minecraft.client.renderer.entity.layers.RenderLayer
 *  net.minecraft.client.renderer.entity.layers.SpinAttackEffectLayer
 *  net.minecraft.resources.ResourceLocation
 *  net.minecraft.world.InteractionHand
 *  net.minecraft.world.entity.EquipmentSlot
 *  net.minecraft.world.entity.HumanoidArm
 *  net.minecraft.world.entity.LivingEntity
 *  net.minecraft.world.entity.Mob
 *  net.minecraft.world.entity.player.PlayerModelPart
 *  net.minecraft.world.item.CrossbowItem
 *  net.minecraft.world.item.ItemStack
 *  net.minecraft.world.item.UseAnim
 *  net.minecraftforge.client.extensions.common.IClientItemExtensions
 *  org.jetbrains.annotations.NotNull
 */
package mod.cdv.tnpc.client.render;

import com.mojang.authlib.GameProfile;
import com.mojang.blaze3d.vertex.PoseStack;
import java.util.HashMap;
import mod.cdv.tnpc.client.FakePlayer;
import mod.cdv.tnpc.client.render.AutoGunOperatorModel;
import mod.cdv.tnpc.client.render.FakeInternalPlayerRenderer;
import mod.cdv.tnpc.entity.AutoGunOperator;
import net.minecraft.client.Minecraft;
import net.minecraft.client.model.HumanoidArmorModel;
import net.minecraft.client.model.HumanoidModel;
import net.minecraft.client.model.PlayerModel;
import net.minecraft.client.model.geom.ModelLayers;
import net.minecraft.client.player.AbstractClientPlayer;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.client.renderer.entity.EntityRendererProvider;
import net.minecraft.client.renderer.entity.HumanoidMobRenderer;
import net.minecraft.client.renderer.entity.LivingEntityRenderer;
import net.minecraft.client.renderer.entity.RenderLayerParent;
import net.minecraft.client.renderer.entity.layers.ArrowLayer;
import net.minecraft.client.renderer.entity.layers.BeeStingerLayer;
import net.minecraft.client.renderer.entity.layers.CustomHeadLayer;
import net.minecraft.client.renderer.entity.layers.ElytraLayer;
import net.minecraft.client.renderer.entity.layers.HumanoidArmorLayer;
import net.minecraft.client.renderer.entity.layers.ParrotOnShoulderLayer;
import net.minecraft.client.renderer.entity.layers.PlayerItemInHandLayer;
import net.minecraft.client.renderer.entity.layers.RenderLayer;
import net.minecraft.client.renderer.entity.layers.SpinAttackEffectLayer;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.world.InteractionHand;
import net.minecraft.world.entity.EquipmentSlot;
import net.minecraft.world.entity.HumanoidArm;
import net.minecraft.world.entity.LivingEntity;
import net.minecraft.world.entity.Mob;
import net.minecraft.world.entity.player.PlayerModelPart;
import net.minecraft.world.item.CrossbowItem;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.item.UseAnim;
import net.minecraftforge.client.extensions.common.IClientItemExtensions;
import org.jetbrains.annotations.NotNull;

public class AutoGunOperatorRenderer
extends HumanoidMobRenderer<AutoGunOperator, PlayerModel<AutoGunOperator>> {
    public static HashMap<AutoGunOperator, FakePlayer> fakePlayerCache = new HashMap();
    private final FakeInternalPlayerRenderer slimRenderer;
    private final FakeInternalPlayerRenderer wideRenderer;

    public AutoGunOperatorRenderer(EntityRendererProvider.Context context) {
        super(context, (HumanoidModel)new AutoGunOperatorModel(context.m_174023_(ModelLayers.f_171162_)), 0.5f);
        this.wideRenderer = new FakeInternalPlayerRenderer(context, false, this);
        this.slimRenderer = new FakeInternalPlayerRenderer(context, true, this);
        this.m_115326_((RenderLayer)new HumanoidArmorLayer((RenderLayerParent)this, (HumanoidModel)new HumanoidArmorModel(context.m_174023_(ModelLayers.f_171164_)), (HumanoidModel)new HumanoidArmorModel(context.m_174023_(ModelLayers.f_171165_)), context.m_266367_()));
        this.m_115326_((RenderLayer)new PlayerItemInHandLayer((RenderLayerParent)this, context.m_234598_()));
        this.m_115326_((RenderLayer)new ArrowLayer(context, (LivingEntityRenderer)this));
        this.m_115326_((RenderLayer)new CustomHeadLayer((RenderLayerParent)this, context.m_174027_(), context.m_234598_()));
        this.m_115326_((RenderLayer)new ElytraLayer((RenderLayerParent)this, context.m_174027_()));
        this.m_115326_((RenderLayer)new ParrotOnShoulderLayer((RenderLayerParent)this, context.m_174027_()));
        this.m_115326_((RenderLayer)new SpinAttackEffectLayer((RenderLayerParent)this, context.m_174027_()));
        this.m_115326_((RenderLayer)new BeeStingerLayer((LivingEntityRenderer)this));
    }

    public PlayerModel getModel() {
        return (PlayerModel)this.wideRenderer.m_7200_();
    }

    public void render(@NotNull AutoGunOperator op, float i1, float i2, PoseStack poseStack, MultiBufferSource bufferSource, int i3) {
        FakePlayer plr = fakePlayerCache.computeIfAbsent(op, e -> new FakePlayer(Minecraft.m_91087_().f_91073_, new GameProfile(op.m_20148_(), "npc"), op));
        plr.f_19797_ = op.f_19797_;
        plr.m_6034_(op.m_20185_(), op.m_20186_(), op.m_20189_());
        plr.f_19854_ = op.f_19854_;
        plr.f_19855_ = op.f_19855_;
        plr.f_19856_ = op.f_19856_;
        plr.m_20256_(op.m_20184_());
        plr.m_146922_(op.m_146908_());
        plr.f_19859_ = op.f_19859_;
        plr.m_146926_(op.m_146909_());
        plr.f_19860_ = op.f_19860_;
        plr.f_20885_ = op.f_20885_;
        plr.f_20886_ = op.f_20886_;
        plr.f_20883_ = op.f_20883_;
        plr.f_20884_ = op.f_20884_;
        plr.m_20124_(op.m_20089_());
        plr.m_6858_(op.m_20142_());
        plr.m_20260_(op.m_6047_());
        plr.f_20916_ = op.f_20916_;
        plr.f_20919_ = op.f_20919_;
        plr.f_20911_ = op.f_20911_;
        plr.f_20912_ = op.f_20912_;
        plr.f_20913_ = op.f_20913_;
        plr.m_21153_(op.m_21223_());
        for (EquipmentSlot value : EquipmentSlot.values()) {
            plr.m_8061_(value, op.m_6844_(value));
        }
        this.setModelProperties((AbstractClientPlayer)plr);
        if (plr.link.isSlim()) {
            this.slimRenderer.m_7392_((AbstractClientPlayer)plr, i1, i2, poseStack, bufferSource, i3);
        } else {
            this.wideRenderer.m_7392_((AbstractClientPlayer)plr, i1, i2, poseStack, bufferSource, i3);
        }
    }

    private void setModelProperties(AbstractClientPlayer p_117819_) {
        PlayerModel playermodel = this.getModel();
        if (p_117819_.m_5833_()) {
            playermodel.m_8009_(false);
            playermodel.f_102808_.f_104207_ = true;
            playermodel.f_102809_.f_104207_ = true;
        } else {
            playermodel.m_8009_(true);
            playermodel.f_102809_.f_104207_ = p_117819_.m_36170_(PlayerModelPart.HAT);
            playermodel.f_103378_.f_104207_ = p_117819_.m_36170_(PlayerModelPart.JACKET);
            playermodel.f_103376_.f_104207_ = p_117819_.m_36170_(PlayerModelPart.LEFT_PANTS_LEG);
            playermodel.f_103377_.f_104207_ = p_117819_.m_36170_(PlayerModelPart.RIGHT_PANTS_LEG);
            playermodel.f_103374_.f_104207_ = p_117819_.m_36170_(PlayerModelPart.LEFT_SLEEVE);
            playermodel.f_103375_.f_104207_ = p_117819_.m_36170_(PlayerModelPart.RIGHT_SLEEVE);
            playermodel.f_102817_ = p_117819_.m_6047_();
            HumanoidModel.ArmPose humanoidmodel$armpose = AutoGunOperatorRenderer.getArmPose(p_117819_, InteractionHand.MAIN_HAND);
            HumanoidModel.ArmPose humanoidmodel$armpose1 = AutoGunOperatorRenderer.getArmPose(p_117819_, InteractionHand.OFF_HAND);
            if (humanoidmodel$armpose.m_102897_()) {
                HumanoidModel.ArmPose armPose = humanoidmodel$armpose1 = p_117819_.m_21206_().m_41619_() ? HumanoidModel.ArmPose.EMPTY : HumanoidModel.ArmPose.ITEM;
            }
            if (p_117819_.m_5737_() == HumanoidArm.RIGHT) {
                playermodel.f_102816_ = humanoidmodel$armpose;
                playermodel.f_102815_ = humanoidmodel$armpose1;
            } else {
                playermodel.f_102816_ = humanoidmodel$armpose1;
                playermodel.f_102815_ = humanoidmodel$armpose;
            }
        }
    }

    private static HumanoidModel.ArmPose getArmPose(AbstractClientPlayer p_117795_, InteractionHand p_117796_) {
        HumanoidModel.ArmPose forgeArmPose;
        ItemStack itemstack = p_117795_.m_21120_(p_117796_);
        if (itemstack.m_41619_()) {
            return HumanoidModel.ArmPose.EMPTY;
        }
        if (p_117795_.m_7655_() == p_117796_ && p_117795_.m_21212_() > 0) {
            UseAnim useanim = itemstack.m_41780_();
            if (useanim == UseAnim.BLOCK) {
                return HumanoidModel.ArmPose.BLOCK;
            }
            if (useanim == UseAnim.BOW) {
                return HumanoidModel.ArmPose.BOW_AND_ARROW;
            }
            if (useanim == UseAnim.SPEAR) {
                return HumanoidModel.ArmPose.THROW_SPEAR;
            }
            if (useanim == UseAnim.CROSSBOW && p_117796_ == p_117795_.m_7655_()) {
                return HumanoidModel.ArmPose.CROSSBOW_CHARGE;
            }
            if (useanim == UseAnim.SPYGLASS) {
                return HumanoidModel.ArmPose.SPYGLASS;
            }
            if (useanim == UseAnim.TOOT_HORN) {
                return HumanoidModel.ArmPose.TOOT_HORN;
            }
            if (useanim == UseAnim.BRUSH) {
                return HumanoidModel.ArmPose.BRUSH;
            }
        } else if (!p_117795_.f_20911_ && itemstack.m_41720_() instanceof CrossbowItem && CrossbowItem.m_40932_((ItemStack)itemstack)) {
            return HumanoidModel.ArmPose.CROSSBOW_HOLD;
        }
        return (forgeArmPose = IClientItemExtensions.of((ItemStack)itemstack).getArmPose((LivingEntity)p_117795_, p_117796_, itemstack)) != null ? forgeArmPose : HumanoidModel.ArmPose.ITEM;
    }

    protected boolean shouldShowName(AutoGunOperator op) {
        return super.m_6512_((Mob)op) && !op.m_7755_().getString().isBlank();
    }

    public ResourceLocation getTextureLocation(AutoGunOperator autoGunOperator) {
        return autoGunOperator.getPlayerSkin();
    }
}

