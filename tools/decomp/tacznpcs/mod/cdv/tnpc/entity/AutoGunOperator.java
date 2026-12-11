/*
 * Decompiled with CFR 0.152.
 * 
 * Could not load the following classes:
 *  com.tacz.guns.api.DefaultAssets
 *  com.tacz.guns.api.TimelessAPI
 *  com.tacz.guns.api.entity.IGunOperator
 *  com.tacz.guns.api.entity.ReloadState
 *  com.tacz.guns.api.entity.ShootResult
 *  com.tacz.guns.api.item.GunTabType
 *  com.tacz.guns.api.item.IGun
 *  com.tacz.guns.api.item.attachment.AttachmentType
 *  com.tacz.guns.entity.shooter.LivingEntityAim
 *  com.tacz.guns.entity.shooter.LivingEntityAmmoCheck
 *  com.tacz.guns.entity.shooter.LivingEntityBolt
 *  com.tacz.guns.entity.shooter.LivingEntityCrawl
 *  com.tacz.guns.entity.shooter.LivingEntityDrawGun
 *  com.tacz.guns.entity.shooter.LivingEntityFireSelect
 *  com.tacz.guns.entity.shooter.LivingEntityMelee
 *  com.tacz.guns.entity.shooter.LivingEntityReload
 *  com.tacz.guns.entity.shooter.LivingEntityShoot
 *  com.tacz.guns.entity.shooter.LivingEntitySpeedModifier
 *  com.tacz.guns.entity.shooter.LivingEntitySprint
 *  com.tacz.guns.entity.shooter.ShooterDataHolder
 *  com.tacz.guns.entity.sync.ModSyncedEntityData
 *  com.tacz.guns.item.ModernKineticGunItem
 *  com.tacz.guns.resource.index.CommonGunIndex
 *  com.tacz.guns.resource.modifier.AttachmentCacheProperty
 *  com.tacz.guns.resource.modifier.AttachmentPropertyManager
 *  com.tacz.guns.resource.pojo.data.attachment.MeleeData
 *  com.tacz.guns.resource.pojo.data.gun.Bolt
 *  com.tacz.guns.resource.pojo.data.gun.BulletData
 *  com.tacz.guns.resource.pojo.data.gun.GunData
 *  com.tacz.guns.resource.pojo.data.gun.GunDefaultMeleeData
 *  it.unimi.dsi.fastutil.objects.ObjectArrayList
 *  net.minecraft.nbt.CompoundTag
 *  net.minecraft.nbt.Tag
 *  net.minecraft.network.chat.Component
 *  net.minecraft.network.syncher.EntityDataAccessor
 *  net.minecraft.network.syncher.EntityDataSerializer
 *  net.minecraft.network.syncher.EntityDataSerializers
 *  net.minecraft.network.syncher.SynchedEntityData
 *  net.minecraft.resources.ResourceLocation
 *  net.minecraft.server.level.ServerLevel
 *  net.minecraft.world.entity.Entity
 *  net.minecraft.world.entity.EntityType
 *  net.minecraft.world.entity.EntityType$Builder
 *  net.minecraft.world.entity.EquipmentSlot
 *  net.minecraft.world.entity.LivingEntity
 *  net.minecraft.world.entity.Mob
 *  net.minecraft.world.entity.MobCategory
 *  net.minecraft.world.entity.PathfinderMob
 *  net.minecraft.world.entity.ai.attributes.AttributeSupplier$Builder
 *  net.minecraft.world.entity.ai.attributes.Attributes
 *  net.minecraft.world.entity.ai.goal.AvoidEntityGoal
 *  net.minecraft.world.entity.ai.goal.FloatGoal
 *  net.minecraft.world.entity.ai.goal.Goal
 *  net.minecraft.world.entity.ai.goal.LookAtPlayerGoal
 *  net.minecraft.world.entity.ai.goal.MeleeAttackGoal
 *  net.minecraft.world.entity.ai.goal.WaterAvoidingRandomStrollGoal
 *  net.minecraft.world.entity.ai.goal.target.HurtByTargetGoal
 *  net.minecraft.world.entity.ai.goal.target.NearestAttackableTargetGoal
 *  net.minecraft.world.item.ArmorItem
 *  net.minecraft.world.item.Equipable
 *  net.minecraft.world.item.Item
 *  net.minecraft.world.item.ItemStack
 *  net.minecraft.world.level.Level
 *  net.minecraft.world.level.pathfinder.BlockPathTypes
 *  net.minecraft.world.level.storage.loot.BuiltInLootTables
 *  net.minecraft.world.level.storage.loot.LootParams
 *  net.minecraft.world.level.storage.loot.LootParams$Builder
 *  net.minecraft.world.level.storage.loot.LootTable
 *  net.minecraft.world.level.storage.loot.parameters.LootContextParamSet
 *  net.minecraftforge.network.PacketDistributor
 *  org.jetbrains.annotations.Nullable
 */
package mod.cdv.tnpc.entity;

import com.tacz.guns.api.DefaultAssets;
import com.tacz.guns.api.TimelessAPI;
import com.tacz.guns.api.entity.IGunOperator;
import com.tacz.guns.api.entity.ReloadState;
import com.tacz.guns.api.entity.ShootResult;
import com.tacz.guns.api.item.GunTabType;
import com.tacz.guns.api.item.IGun;
import com.tacz.guns.api.item.attachment.AttachmentType;
import com.tacz.guns.entity.shooter.LivingEntityAim;
import com.tacz.guns.entity.shooter.LivingEntityAmmoCheck;
import com.tacz.guns.entity.shooter.LivingEntityBolt;
import com.tacz.guns.entity.shooter.LivingEntityCrawl;
import com.tacz.guns.entity.shooter.LivingEntityDrawGun;
import com.tacz.guns.entity.shooter.LivingEntityFireSelect;
import com.tacz.guns.entity.shooter.LivingEntityMelee;
import com.tacz.guns.entity.shooter.LivingEntityReload;
import com.tacz.guns.entity.shooter.LivingEntityShoot;
import com.tacz.guns.entity.shooter.LivingEntitySpeedModifier;
import com.tacz.guns.entity.shooter.LivingEntitySprint;
import com.tacz.guns.entity.shooter.ShooterDataHolder;
import com.tacz.guns.entity.sync.ModSyncedEntityData;
import com.tacz.guns.item.ModernKineticGunItem;
import com.tacz.guns.resource.index.CommonGunIndex;
import com.tacz.guns.resource.modifier.AttachmentCacheProperty;
import com.tacz.guns.resource.modifier.AttachmentPropertyManager;
import com.tacz.guns.resource.pojo.data.attachment.MeleeData;
import com.tacz.guns.resource.pojo.data.gun.Bolt;
import com.tacz.guns.resource.pojo.data.gun.BulletData;
import com.tacz.guns.resource.pojo.data.gun.GunData;
import com.tacz.guns.resource.pojo.data.gun.GunDefaultMeleeData;
import it.unimi.dsi.fastutil.objects.ObjectArrayList;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.function.Supplier;
import mod.cdv.tnpc.data.EquipmentTable;
import mod.cdv.tnpc.data.NPCTemplate;
import mod.cdv.tnpc.data.TemplateDataManager;
import mod.cdv.tnpc.entity.goal.AlertAlliesGoal;
import mod.cdv.tnpc.entity.goal.AlertEnemiesGoal;
import mod.cdv.tnpc.entity.goal.FireAtNearestTargetGoal;
import mod.cdv.tnpc.network.AnimationPacket;
import mod.cdv.tnpc.network.NetworkManager;
import net.minecraft.nbt.CompoundTag;
import net.minecraft.nbt.Tag;
import net.minecraft.network.chat.Component;
import net.minecraft.network.syncher.EntityDataAccessor;
import net.minecraft.network.syncher.EntityDataSerializer;
import net.minecraft.network.syncher.EntityDataSerializers;
import net.minecraft.network.syncher.SynchedEntityData;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.entity.EntityType;
import net.minecraft.world.entity.EquipmentSlot;
import net.minecraft.world.entity.LivingEntity;
import net.minecraft.world.entity.Mob;
import net.minecraft.world.entity.MobCategory;
import net.minecraft.world.entity.PathfinderMob;
import net.minecraft.world.entity.ai.attributes.AttributeSupplier;
import net.minecraft.world.entity.ai.attributes.Attributes;
import net.minecraft.world.entity.ai.goal.AvoidEntityGoal;
import net.minecraft.world.entity.ai.goal.FloatGoal;
import net.minecraft.world.entity.ai.goal.Goal;
import net.minecraft.world.entity.ai.goal.LookAtPlayerGoal;
import net.minecraft.world.entity.ai.goal.MeleeAttackGoal;
import net.minecraft.world.entity.ai.goal.WaterAvoidingRandomStrollGoal;
import net.minecraft.world.entity.ai.goal.target.HurtByTargetGoal;
import net.minecraft.world.entity.ai.goal.target.NearestAttackableTargetGoal;
import net.minecraft.world.item.ArmorItem;
import net.minecraft.world.item.Equipable;
import net.minecraft.world.item.Item;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.level.Level;
import net.minecraft.world.level.pathfinder.BlockPathTypes;
import net.minecraft.world.level.storage.loot.BuiltInLootTables;
import net.minecraft.world.level.storage.loot.LootParams;
import net.minecraft.world.level.storage.loot.LootTable;
import net.minecraft.world.level.storage.loot.parameters.LootContextParamSet;
import net.minecraftforge.network.PacketDistributor;
import org.jetbrains.annotations.Nullable;

public class AutoGunOperator
extends PathfinderMob
implements IGunOperator {
    public static final EntityType<AutoGunOperator> NPC_TYPE = EntityType.Builder.m_20704_(AutoGunOperator::new, (MobCategory)MobCategory.MISC).m_20699_(0.75f, 1.85f).m_20712_("npc");
    public FireAtNearestTargetGoal<AutoGunOperator> fireAtNearestTargetGoal;
    private String templateId = "default";
    private boolean templateInitialized;
    private NPCTemplate template;
    private Set<EntityType<?>> hostileTypes;
    private int meleeCooldown;
    private static final EntityDataAccessor<CompoundTag> SYNCED_SKIN = SynchedEntityData.m_135353_(AutoGunOperator.class, (EntityDataSerializer)EntityDataSerializers.f_135042_);
    private final LivingEntity tacz$shooter = this;
    public final ShooterDataHolder tacz$data = new ShooterDataHolder();
    private final LivingEntityDrawGun tacz$draw;
    private final LivingEntityAim tacz$aim;
    private final LivingEntityCrawl tacz$crawl;
    private final LivingEntityAmmoCheck tacz$ammoCheck;
    private final LivingEntityFireSelect tacz$fireSelect;
    private final LivingEntityMelee tacz$melee;
    private final LivingEntityShoot tacz$shoot;
    private final LivingEntityBolt tacz$bolt;
    private final LivingEntityReload tacz$reload;
    private final LivingEntitySpeedModifier tacz$speed;
    private final LivingEntitySprint tacz$sprint;
    private boolean drawn = false;

    public AutoGunOperator(EntityType<? extends PathfinderMob> p_20966_, Level p_20967_) {
        super(p_20966_, p_20967_);
        this.m_21441_(BlockPathTypes.WATER, 1.0f);
        this.m_21441_(BlockPathTypes.WATER_BORDER, 1.0f);
        this.initialData();
        this.tacz$draw = new LivingEntityDrawGun(this.tacz$shooter, this.tacz$data);
        this.tacz$aim = new LivingEntityAim(this.tacz$shooter, this.tacz$data);
        this.tacz$crawl = new LivingEntityCrawl(this.tacz$shooter, this.tacz$data);
        this.tacz$ammoCheck = new LivingEntityAmmoCheck(this.tacz$shooter);
        this.tacz$fireSelect = new LivingEntityFireSelect(this.tacz$shooter, this.tacz$data);
        this.tacz$melee = new LivingEntityMelee(this.tacz$shooter, this.tacz$data, this.tacz$draw);
        this.tacz$shoot = new LivingEntityShoot(this.tacz$shooter, this.tacz$data, this.tacz$draw);
        this.tacz$bolt = new LivingEntityBolt(this.tacz$data, this.tacz$shooter, this.tacz$draw, this.tacz$shoot);
        this.tacz$reload = new LivingEntityReload(this.tacz$shooter, this.tacz$data, this.tacz$draw, this.tacz$shoot);
        this.tacz$speed = new LivingEntitySpeedModifier(this.tacz$shooter, this.tacz$data);
        this.tacz$sprint = new LivingEntitySprint(this.tacz$shooter, this.tacz$data);
    }

    public static AutoGunOperator create(Level level) {
        return new AutoGunOperator(NPC_TYPE, level);
    }

    public static AutoGunOperator create(Level level, String templateId) {
        CompoundTag tag = new CompoundTag();
        tag.m_128359_("template", templateId);
        tag.m_128359_("id", "tacznpcs:npc");
        return (AutoGunOperator)((Object)EntityType.m_20642_((CompoundTag)tag, (Level)level).orElseThrow());
    }

    public static AttributeSupplier.Builder createAttributes() {
        return AutoGunOperator.m_21552_().m_22268_(Attributes.f_22279_, 0.3).m_22268_(Attributes.f_22277_, 48.0).m_22268_(Attributes.f_22281_, 1.0);
    }

    protected void m_8099_() {
        this.fireAtNearestTargetGoal = new FireAtNearestTargetGoal<AutoGunOperator>(this, 1.0, 8.0f);
        this.f_21345_.m_25352_(0, (Goal)new FloatGoal((Mob)this));
        this.f_21345_.m_25352_(3, this.fireAtNearestTargetGoal);
        this.f_21345_.m_25352_(6, (Goal)new WaterAvoidingRandomStrollGoal(this, 1.0){

            public void m_8056_() {
                super.m_8056_();
                this.f_25725_.m_6858_(true);
            }

            public void m_8041_() {
                super.m_8041_();
                this.f_25725_.m_6858_(false);
            }
        });
        this.f_21345_.m_25352_(10, (Goal)new LookAtPlayerGoal((Mob)this, Mob.class, 15.0f));
        this.f_21346_.m_25352_(8, (Goal)new AlertAlliesGoal(this));
        this.f_21346_.m_25352_(8, (Goal)new AlertEnemiesGoal(this));
        this.f_21346_.m_25352_(8, (Goal)new HurtByTargetGoal(this, new Class[0]){

            public boolean m_8036_() {
                LivingEntity lv = this.f_26135_.m_21188_();
                if (lv == AutoGunOperator.this) {
                    return false;
                }
                if (AutoGunOperator.this.isAlliedTo(lv)) {
                    return false;
                }
                return super.m_8036_();
            }
        });
        this.f_21346_.m_25352_(3, (Goal)new MeleeAttackGoal(this, 1.0, false){

            public boolean m_8045_() {
                return super.m_8045_() && !AutoGunOperator.this.fireAtNearestTargetGoal.isHoldingGun();
            }

            public boolean m_8036_() {
                return !AutoGunOperator.this.fireAtNearestTargetGoal.isHoldingGun();
            }
        });
        this.f_21346_.m_25352_(2, (Goal)new NearestAttackableTargetGoal((Mob)this, LivingEntity.class, true, lv -> {
            if (this.template == null) {
                return false;
            }
            return this.isOpposedTo((LivingEntity)lv);
        }));
        this.f_21346_.m_25352_(4, (Goal)new AvoidWhileReloadingGoal(this, 12.0f, 1.25));
    }

    public boolean isAlliedTo(LivingEntity other) {
        if (other == null) {
            return false;
        }
        for (String id : this.getTemplate().aligned()) {
            AutoGunOperator au;
            if (AutoGunOperator.isValidMobCategory(id)) {
                MobCategory category = MobCategory.valueOf((String)id.toUpperCase());
                if (other.m_6095_().m_20674_() == category) {
                    return true;
                }
            }
            Set<EntityType<?>> faction = TemplateDataManager.FACTIONS.getOrDefault(id, TemplateDataManager.EMPTY_ENTITY);
            if (other instanceof AutoGunOperator && (au = (AutoGunOperator)other).getTemplate() != null && au.getTemplate().aligned().contains(id)) {
                return true;
            }
            if (!faction.contains(other.m_6095_())) continue;
            return true;
        }
        return false;
    }

    public boolean isOpposedTo(LivingEntity other) {
        if (other == null) {
            return false;
        }
        if (other instanceof AutoGunOperator) {
            AutoGunOperator au = (AutoGunOperator)other;
            if (au.template == null) {
                return false;
            }
            for (String str : this.template.opposed()) {
                if (!au.template.aligned().contains(str)) continue;
                return true;
            }
        } else {
            for (String id : this.template.opposed()) {
                Set<EntityType<?>> faction;
                if (AutoGunOperator.isValidMobCategory(id)) {
                    MobCategory category = MobCategory.valueOf((String)id.toUpperCase());
                    if (other.m_6095_().m_20674_() == category) {
                        return true;
                    }
                }
                if (!(faction = TemplateDataManager.FACTIONS.getOrDefault(id, TemplateDataManager.EMPTY_ENTITY)).contains(other.m_6095_())) continue;
                return true;
            }
        }
        return false;
    }

    public static boolean isValidMobCategory(String category) {
        return switch (category.toUpperCase()) {
            case "MONSTER", "CREATURE", "AMBIENT", "AXOLOTLS", "UNDERGROUND_WATER_CREATURE", "WATER_CREATURE", "WATER_AMBIENT", "MISC" -> true;
            default -> false;
        };
    }

    public boolean hasMelee() {
        Item item = this.m_21205_().m_41720_();
        if (!(item instanceof IGun)) {
            return false;
        }
        IGun iGun = (IGun)item;
        ResourceLocation gunId = iGun.getGunId(this.m_21205_());
        ResourceLocation muzzleId = iGun.getAttachmentId(this.m_21205_(), AttachmentType.MUZZLE);
        MeleeData muzzleMeleeData = this.getMeleeData(muzzleId);
        if (muzzleMeleeData != null) {
            return true;
        }
        ResourceLocation stockId = iGun.getAttachmentId(this.m_21205_(), AttachmentType.STOCK);
        MeleeData stockMeleeData = this.getMeleeData(stockId);
        if (stockMeleeData != null) {
            return true;
        }
        Optional index = TimelessAPI.getCommonGunIndex((ResourceLocation)gunId);
        if (index.isPresent()) {
            GunDefaultMeleeData defaultMeleeData = ((CommonGunIndex)index.get()).getGunData().getMeleeData().getDefaultMeleeData();
            return defaultMeleeData != null;
        }
        return false;
    }

    @Nullable
    private MeleeData getMeleeData(ResourceLocation attachmentId) {
        if (DefaultAssets.isEmptyAttachmentId((ResourceLocation)attachmentId)) {
            return null;
        }
        return TimelessAPI.getCommonAttachmentIndex((ResourceLocation)attachmentId).map(index -> index.getData().getMeleeData()).orElse(null);
    }

    public void m_8119_() {
        super.m_8119_();
        this.onTickServerSide();
        if (this.hasMelee()) {
            if (this.m_5448_() != null && this.m_20280_((Entity)this.m_5448_()) <= 4.0) {
                this.m_21391_((Entity)this.m_5448_(), 15.0f, 15.0f);
            }
            if (this.meleeCooldown > 0 && this.m_5448_() != null) {
                this.m_21566_().m_6849_(this.m_5448_().m_20185_(), this.m_5448_().m_20186_(), this.m_5448_().m_20189_(), 1.2);
            }
            if (this.m_21205_().m_41720_() instanceof ModernKineticGunItem && this.tacz$melee.getMeleeCoolDown() == 0L && this.meleeCooldown == 0 && this.m_5448_() != null && this.m_217066_(this.m_5448_()) && this.m_21574_().m_148306_((Entity)this.m_5448_())) {
                this.meleeCooldown = this.f_19796_.m_216339_(15, 25);
                this.fireAtNearestTargetGoal.attackDelay = (int)((double)this.meleeCooldown * 1.3);
                if (this.getSynMeleeCoolDown() == 0L && this.m_217066_(this.m_5448_())) {
                    this.melee();
                }
            }
            if (this.meleeCooldown != 0) {
                --this.meleeCooldown;
            }
        }
    }

    protected void m_8097_() {
        super.m_8097_();
        CompoundTag tag = new CompoundTag();
        tag.m_128359_("texture", NPCTemplate.DEFAULT_SKIN.texture());
        tag.m_128379_("slim", NPCTemplate.DEFAULT_SKIN.slim());
        this.f_19804_.m_135372_(SYNCED_SKIN, (Object)tag);
    }

    public ResourceLocation getPlayerSkin() {
        return ResourceLocation.parse((String)((CompoundTag)this.f_19804_.m_135370_(SYNCED_SKIN)).m_128461_("texture"));
    }

    public boolean isSlim() {
        return ((CompoundTag)this.f_19804_.m_135370_(SYNCED_SKIN)).m_128471_("slim");
    }

    public void m_7380_(CompoundTag tag) {
        super.m_7380_(tag);
        tag.m_128359_("template", this.templateId);
        if (this.templateInitialized) {
            tag.m_128379_("templateInitialized", true);
        }
        tag.m_128365_("skin", (Tag)this.f_19804_.m_135370_(SYNCED_SKIN));
    }

    public void m_7378_(CompoundTag tag) {
        Level level;
        super.m_7378_(tag);
        String templateTag = tag.m_128441_("template") ? tag.m_128461_("template") : "default";
        this.template = TemplateDataManager.TEMPLATES.get(templateTag);
        this.templateId = templateTag;
        this.templateInitialized = true;
        if (!(tag.m_128441_("templateInitialized") && tag.m_128471_("templateInitialized") || !((level = this.m_9236_()) instanceof ServerLevel))) {
            Level level2;
            ServerLevel sv = (ServerLevel)level;
            if (this.template.equipment() != null && (level2 = this.m_9236_()) instanceof ServerLevel) {
                ServerLevel svl = (ServerLevel)level2;
                this.equip(this.template.equipment(), new LootParams.Builder(svl).m_287235_(LootContextParamSet.m_165477_().m_81405_()));
            }
            for (ItemStack itemStack : this.template.randomEquip(sv)) {
                this.m_255207_(itemStack);
            }
            if (!this.template.names().isEmpty()) {
                this.m_6593_((Component)Component.m_237113_((String)this.template.names().get(this.f_19796_.m_188503_(this.template.names().size()))));
            }
        }
        if (tag.m_128441_("skin")) {
            this.f_19804_.m_135381_(SYNCED_SKIN, (Object)tag.m_128469_("skin"));
        } else {
            CompoundTag skin = new CompoundTag();
            NPCTemplate.SkinTemplate texture = this.template.texture().get(this.f_19796_.m_216339_(0, this.template.texture().size()));
            skin.m_128359_("texture", texture.texture());
            skin.m_128379_("slim", texture.slim());
            this.f_19804_.m_135381_(SYNCED_SKIN, (Object)skin);
        }
    }

    void equip(EquipmentTable equipmentTable, LootParams params) {
        this.equip(equipmentTable.lootTable(), params, equipmentTable.slotDropChances());
    }

    void equip(ResourceLocation equipmentLootTable, LootParams params, Map<EquipmentSlot, Float> slotDropChances) {
        this.equip(equipmentLootTable, params, 0L, slotDropChances);
    }

    void equip(ResourceLocation equipmentLootTable, LootParams params, long seed, Map<EquipmentSlot, Float> slotDropChances) {
        LootTable loottable;
        if (!equipmentLootTable.equals((Object)BuiltInLootTables.f_78712_) && (loottable = params.m_287182_().m_7654_().m_278653_().m_278676_(equipmentLootTable)) != LootTable.f_79105_) {
            ObjectArrayList list = loottable.m_287214_(params, seed);
            ArrayList<EquipmentSlot> list1 = new ArrayList<EquipmentSlot>();
            for (ItemStack itemstack : list) {
                EquipmentSlot equipmentslot = this.resolveSlot(itemstack, list1);
                if (equipmentslot == null) continue;
                this.m_8061_(equipmentslot, itemstack);
                Float f = slotDropChances.get(equipmentslot);
                if (f != null) {
                    this.m_21409_(equipmentslot, f.floatValue());
                }
                list1.add(equipmentslot);
            }
        }
    }

    EquipmentSlot resolveSlot(ItemStack stack, List<EquipmentSlot> excludedSlots) {
        if (stack.m_41619_()) {
            return null;
        }
        Equipable equipable = Equipable.m_269088_((ItemStack)stack);
        if (equipable != null) {
            EquipmentSlot equipmentslot = equipable.m_40402_();
            if (!excludedSlots.contains(equipmentslot)) {
                return equipmentslot;
            }
        } else if (!excludedSlots.contains(EquipmentSlot.MAINHAND)) {
            return EquipmentSlot.MAINHAND;
        }
        return null;
    }

    public int m_6056_() {
        return 3;
    }

    public boolean m_7243_(ItemStack p_21546_) {
        return p_21546_.m_41720_() instanceof ModernKineticGunItem || p_21546_.m_41720_() instanceof ArmorItem;
    }

    public boolean m_21531_() {
        return true;
    }

    public GunTabType heldGunType() {
        ModernKineticGunItem gun;
        Object object = this.m_21205_().m_41720_();
        if (object instanceof ModernKineticGunItem && TimelessAPI.getCommonGunIndex((ResourceLocation)(gun = (ModernKineticGunItem)object).getGunId(this.m_21205_())).isPresent()) {
            return switch (((CommonGunIndex)TimelessAPI.getCommonGunIndex((ResourceLocation)gun.getGunId(this.m_21205_())).get()).getType()) {
                case "pistol" -> GunTabType.PISTOL;
                case "rifle" -> GunTabType.RIFLE;
                case "sniper" -> GunTabType.SNIPER;
                case "smg" -> GunTabType.SMG;
                case "rpg" -> GunTabType.RPG;
                case "shotgun" -> GunTabType.SHOTGUN;
                case "mg" -> GunTabType.MG;
                default -> throw new IllegalStateException("Unexpected value: " + ((CommonGunIndex)TimelessAPI.getCommonGunIndex((ResourceLocation)gun.getGunId(this.m_21205_())).get()).getType());
            };
        }
        return GunTabType.PISTOL;
    }

    @Nullable
    public static GunTabType heldGunType(ItemStack gunStack) {
        Object object = gunStack.m_41720_();
        if (object instanceof ModernKineticGunItem) {
            ModernKineticGunItem gun = (ModernKineticGunItem)object;
            switch (((CommonGunIndex)TimelessAPI.getCommonGunIndex((ResourceLocation)gun.getGunId(gunStack)).get()).getType()) {
                case "pistol": {
                    return GunTabType.PISTOL;
                }
                case "rifle": {
                    return GunTabType.RIFLE;
                }
                case "sniper": {
                    return GunTabType.SNIPER;
                }
                case "smg": {
                    return GunTabType.SMG;
                }
                case "rpg": {
                    return GunTabType.RPG;
                }
                case "shotgun": {
                    return GunTabType.SHOTGUN;
                }
                case "mg": {
                    return GunTabType.MG;
                }
            }
        }
        return null;
    }

    public int getStateRangedCooldown() {
        if (this.heldGunType() != null) {
            return switch (this.heldGunType()) {
                case GunTabType.RIFLE -> 2;
                case GunTabType.PISTOL -> 3;
                case GunTabType.SNIPER -> 8;
                case GunTabType.SHOTGUN -> 5;
                case GunTabType.SMG -> 2;
                case GunTabType.MG -> 4;
                case GunTabType.RPG -> 12;
                default -> 5;
            };
        }
        return 5;
    }

    public int getStateBurst() {
        if (this.heldGunType() != null) {
            return switch (this.heldGunType()) {
                case GunTabType.SNIPER, GunTabType.SHOTGUN, GunTabType.RPG -> 1;
                case GunTabType.RIFLE -> this.f_19796_.m_216339_(1, 2);
                case GunTabType.PISTOL -> this.f_19796_.m_216339_(1, 3);
                case GunTabType.SMG, GunTabType.MG -> this.f_19796_.m_216339_(1, 4);
                default -> 1;
            };
        }
        return 1;
    }

    protected void reduceAmmo(ItemStack currentGunItem, ModernKineticGunItem gunitem) {
        Bolt boltType = TimelessAPI.getCommonGunIndex((ResourceLocation)gunitem.getGunId(currentGunItem)).map(index -> index.getGunData().getBolt()).orElse(null);
        if (boltType != null) {
            if (boltType == Bolt.MANUAL_ACTION) {
                gunitem.setBulletInBarrel(currentGunItem, false);
            } else if (boltType == Bolt.CLOSED_BOLT) {
                if (gunitem.getCurrentAmmoCount(currentGunItem) > 0) {
                    gunitem.reduceCurrentAmmoCount(currentGunItem);
                } else {
                    gunitem.setBulletInBarrel(currentGunItem, false);
                }
            } else {
                gunitem.reduceCurrentAmmoCount(currentGunItem);
            }
        }
    }

    public void draw(Supplier<ItemStack> gunItemSupplier) {
        this.tacz$draw.draw(gunItemSupplier);
        this.drawn = true;
    }

    public void reload() {
        this.tacz$reload.reload();
        NetworkManager.CHANNEL.send(PacketDistributor.TRACKING_ENTITY.with(() -> this), (Object)new AnimationPacket(0, this.m_19879_()));
    }

    public void aim(boolean isAim) {
        this.tacz$aim.aim(isAim);
    }

    public void crawl(boolean isCrawl) {
        this.tacz$crawl.crawl(isCrawl);
        NetworkManager.CHANNEL.send(PacketDistributor.TRACKING_ENTITY.with(() -> this), (Object)new AnimationPacket(2, this.m_19879_()));
    }

    public void updateCacheProperty(AttachmentCacheProperty cacheProperty) {
        this.tacz$data.cacheProperty = cacheProperty;
    }

    @Nullable
    public AttachmentCacheProperty getCacheProperty() {
        return this.tacz$data.cacheProperty;
    }

    public void fireSelect() {
        this.tacz$fireSelect.fireSelect();
    }

    public void zoom() {
        this.tacz$aim.zoom();
    }

    public long getSynShootCoolDown() {
        return (Long)ModSyncedEntityData.SHOOT_COOL_DOWN_KEY.getValue((Entity)this.tacz$shooter);
    }

    public long getSynMeleeCoolDown() {
        return (Long)ModSyncedEntityData.MELEE_COOL_DOWN_KEY.getValue((Entity)this.tacz$shooter);
    }

    public long getSynDrawCoolDown() {
        return (Long)ModSyncedEntityData.DRAW_COOL_DOWN_KEY.getValue((Entity)this.tacz$shooter);
    }

    public boolean getSynIsBolting() {
        return (Boolean)ModSyncedEntityData.IS_BOLTING_KEY.getValue((Entity)this.tacz$shooter);
    }

    public ReloadState getSynReloadState() {
        return (ReloadState)ModSyncedEntityData.RELOAD_STATE_KEY.getValue((Entity)this.tacz$shooter);
    }

    public float getSynAimingProgress() {
        return ((Float)ModSyncedEntityData.AIMING_PROGRESS_KEY.getValue((Entity)this.tacz$shooter)).floatValue();
    }

    public float getSynSprintTime() {
        return ((Float)ModSyncedEntityData.SPRINT_TIME_KEY.getValue((Entity)this.tacz$shooter)).floatValue();
    }

    public boolean getSynIsAiming() {
        return (Boolean)ModSyncedEntityData.IS_AIMING_KEY.getValue((Entity)this.tacz$shooter);
    }

    public void initialData() {
        this.tacz$data.initialData();
        AttachmentPropertyManager.postChangeEvent((LivingEntity)this.tacz$shooter, (ItemStack)this.tacz$shooter.m_21205_());
    }

    public void bolt() {
        this.tacz$bolt.bolt();
    }

    public void cancelReload() {
        this.tacz$reload.cancelReload();
    }

    public void melee() {
        this.tacz$melee.melee();
        NetworkManager.CHANNEL.send(PacketDistributor.TRACKING_ENTITY.with(() -> this), (Object)new AnimationPacket(1, this.m_19879_()));
    }

    public ShootResult shoot(Supplier<Float> pitch, Supplier<Float> yaw) {
        return this.shoot(pitch, yaw, System.currentTimeMillis() - this.tacz$data.baseTimestamp);
    }

    public ShootResult shoot(Supplier<Float> pitch, Supplier<Float> yaw, long timestamp) {
        return this.tacz$shoot.shoot(pitch, yaw, timestamp);
    }

    public boolean needCheckAmmo() {
        return false;
    }

    public boolean consumesAmmoOrNot() {
        return this.tacz$ammoCheck.consumesAmmoOrNot();
    }

    public boolean getProcessedSprintStatus(boolean sprint) {
        return this.tacz$sprint.getProcessedSprintStatus(sprint);
    }

    public ShooterDataHolder getDataHolder() {
        return this.tacz$data;
    }

    public boolean nextBulletIsTracer(int tracerCountInterval) {
        ++this.tacz$data.shootCount;
        if (tracerCountInterval == -1) {
            return false;
        }
        return this.tacz$data.shootCount % (tracerCountInterval + 1) == 0;
    }

    private void onTickServerSide() {
        if (!this.m_9236_().m_5776_()) {
            Item item = this.m_21205_().m_41720_();
            if (item instanceof ModernKineticGunItem) {
                Optional gunIndexOptional;
                ModernKineticGunItem gun = (ModernKineticGunItem)item;
                if (!this.drawn) {
                    this.draw(() -> ((AutoGunOperator)this).m_21205_());
                }
                ItemStack gunItem = this.m_21205_();
                ResourceLocation gunId = gun.getGunId(gunItem);
                IGun iGun = IGun.getIGunOrNull((ItemStack)gunItem);
                AutoGunOperator shooter = this;
                if (iGun != null && (gunIndexOptional = TimelessAPI.getCommonGunIndex((ResourceLocation)gunId)).isPresent()) {
                    CommonGunIndex gunIndex = (CommonGunIndex)gunIndexOptional.get();
                    BulletData bulletData = gunIndex.getBulletData();
                    GunData gunData = gunIndex.getGunData();
                    AttachmentCacheProperty property = new AttachmentCacheProperty();
                    property.eval(this.m_21205_(), gunData);
                    this.updateCacheProperty(property);
                }
            }
            this.bolt();
            ReloadState reloadState = this.tacz$reload.tickReloadState();
            this.tacz$aim.tickAimingProgress();
            this.tacz$aim.tickSprint();
            this.tacz$crawl.tickCrawling();
            this.tacz$bolt.tickBolt();
            this.tacz$melee.scheduleTickMelee();
            this.tacz$speed.updateSpeedModifier();
            this.tacz$shooter.m_6858_(this.getProcessedSprintStatus(this.tacz$shooter.m_20142_()));
            ModSyncedEntityData.SHOOT_COOL_DOWN_KEY.setValue((Entity)this.tacz$shooter, (Object)this.tacz$shoot.getShootCoolDown());
            ModSyncedEntityData.MELEE_COOL_DOWN_KEY.setValue((Entity)this.tacz$shooter, (Object)this.tacz$melee.getMeleeCoolDown());
            ModSyncedEntityData.DRAW_COOL_DOWN_KEY.setValue((Entity)this.tacz$shooter, (Object)this.tacz$draw.getDrawCoolDown());
            ModSyncedEntityData.IS_BOLTING_KEY.setValue((Entity)this.tacz$shooter, (Object)this.tacz$data.isBolting);
            ModSyncedEntityData.RELOAD_STATE_KEY.setValue((Entity)this.tacz$shooter, (Object)reloadState);
            ModSyncedEntityData.AIMING_PROGRESS_KEY.setValue((Entity)this.tacz$shooter, (Object)Float.valueOf(this.tacz$data.aimingProgress));
            ModSyncedEntityData.IS_AIMING_KEY.setValue((Entity)this.tacz$shooter, (Object)this.tacz$data.isAiming);
            ModSyncedEntityData.SPRINT_TIME_KEY.setValue((Entity)this.tacz$shooter, (Object)Float.valueOf(this.tacz$data.sprintTimeS));
        }
    }

    public boolean m_6052_() {
        return false;
    }

    public NPCTemplate getTemplate() {
        return this.template;
    }

    public class AvoidWhileReloadingGoal
    extends AvoidEntityGoal<LivingEntity> {
        @Nullable
        public LivingEntity storedTarget;
        public final double speedModifier;

        public AvoidWhileReloadingGoal(AutoGunOperator mob, float maxDistance, double speedModifier) {
            super((PathfinderMob)mob, LivingEntity.class, maxDistance, speedModifier, speedModifier);
            this.storedTarget = null;
            this.speedModifier = speedModifier;
        }

        public boolean m_8036_() {
            return super.m_8036_() && ((this.storedTarget == null || AutoGunOperator.this.m_20280_((Entity)this.storedTarget) <= 4.0) && (AutoGunOperator.this.fireAtNearestTargetGoal.gunState == FireAtNearestTargetGoal.GunState.RELOADING || AutoGunOperator.this.fireAtNearestTargetGoal.lastResult == ShootResult.IS_BOLTING) || this.storedTarget != null && AutoGunOperator.this.m_20280_((Entity)this.storedTarget) <= 4.0 && !AutoGunOperator.this.hasMelee());
        }

        public void m_8056_() {
            this.storedTarget = AutoGunOperator.this.m_5448_();
            AutoGunOperator.this.m_6710_(null);
            super.m_8056_();
        }

        public void m_8037_() {
            AutoGunOperator.this.m_6710_(null);
            if (this.f_25015_.m_20280_((Entity)this.f_25016_) < 49.0) {
                this.f_25015_.m_21573_().m_26517_(this.speedModifier);
            } else {
                this.f_25015_.m_21573_().m_26517_(this.speedModifier);
            }
        }

        public void m_8041_() {
            super.m_8041_();
            AutoGunOperator.this.m_6710_(this.storedTarget);
        }
    }
}

