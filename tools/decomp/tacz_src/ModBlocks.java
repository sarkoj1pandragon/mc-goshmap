/*
 * Decompiled with CFR 0.152.
 * 
 * Could not load the following classes:
 *  com.tacz.guns.block.AmmoStorageBlock
 *  com.tacz.guns.block.GunDisplayCaseBlock
 *  com.tacz.guns.block.GunPegboardBlock
 *  com.tacz.guns.block.StatueBlock
 *  com.tacz.guns.block.TargetBlock
 *  com.tacz.guns.block.entity.AmmoStorageBlockEntity
 *  com.tacz.guns.block.entity.GunDisplayCaseBlockEntity
 *  com.tacz.guns.block.entity.GunPegboardBlockEntity
 *  com.tacz.guns.block.entity.GunSmithTableBlockEntity
 *  com.tacz.guns.block.entity.StatueBlockEntity
 *  com.tacz.guns.block.entity.TargetBlockEntity
 *  net.minecraft.resources.ResourceLocation
 *  net.minecraft.tags.BlockTags
 *  net.minecraft.tags.TagKey
 *  net.minecraft.world.level.block.Block
 *  net.minecraft.world.level.block.entity.BlockEntityType
 *  net.minecraftforge.registries.DeferredRegister
 *  net.minecraftforge.registries.ForgeRegistries
 *  net.minecraftforge.registries.IForgeRegistry
 *  net.minecraftforge.registries.RegistryObject
 */
package com.tacz.guns.init;

import com.tacz.guns.block.AmmoStorageBlock;
import com.tacz.guns.block.GunDisplayCaseBlock;
import com.tacz.guns.block.GunPegboardBlock;
import com.tacz.guns.block.GunSmithTableBlockA;
import com.tacz.guns.block.GunSmithTableBlockB;
import com.tacz.guns.block.GunSmithTableBlockC;
import com.tacz.guns.block.StatueBlock;
import com.tacz.guns.block.TargetBlock;
import com.tacz.guns.block.entity.AmmoStorageBlockEntity;
import com.tacz.guns.block.entity.GunDisplayCaseBlockEntity;
import com.tacz.guns.block.entity.GunPegboardBlockEntity;
import com.tacz.guns.block.entity.GunSmithTableBlockEntity;
import com.tacz.guns.block.entity.StatueBlockEntity;
import com.tacz.guns.block.entity.TargetBlockEntity;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.tags.BlockTags;
import net.minecraft.tags.TagKey;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.block.entity.BlockEntityType;
import net.minecraftforge.registries.DeferredRegister;
import net.minecraftforge.registries.ForgeRegistries;
import net.minecraftforge.registries.IForgeRegistry;
import net.minecraftforge.registries.RegistryObject;

public class ModBlocks {
    public static final DeferredRegister<Block> BLOCKS = DeferredRegister.create((IForgeRegistry)ForgeRegistries.BLOCKS, (String)"tacz");
    public static final DeferredRegister<BlockEntityType<?>> TILE_ENTITIES = DeferredRegister.create((IForgeRegistry)ForgeRegistries.BLOCK_ENTITY_TYPES, (String)"tacz");
    public static RegistryObject<Block> GUN_SMITH_TABLE = BLOCKS.register("gun_smith_table", GunSmithTableBlockB::new);
    public static RegistryObject<Block> WORKBENCH_111 = BLOCKS.register("workbench_a", GunSmithTableBlockA::new);
    public static RegistryObject<Block> WORKBENCH_211 = BLOCKS.register("workbench_b", GunSmithTableBlockB::new);
    public static RegistryObject<Block> WORKBENCH_121 = BLOCKS.register("workbench_c", GunSmithTableBlockC::new);
    public static RegistryObject<Block> TARGET = BLOCKS.register("target", TargetBlock::new);
    public static RegistryObject<Block> STATUE = BLOCKS.register("statue", StatueBlock::new);
    public static RegistryObject<Block> GUN_PEGBOARD = BLOCKS.register("gun_pegboard", GunPegboardBlock::new);
    public static RegistryObject<Block> GLOW_GUN_PEGBOARD = BLOCKS.register("glow_gun_pegboard", () -> new GunPegboardBlock(true));
    public static RegistryObject<Block> AMMO_STORAGE = BLOCKS.register("ammo_storage", () -> new AmmoStorageBlock(216));
    public static RegistryObject<Block> AMMO_STORAGE_GOLD = BLOCKS.register("ammo_storage_gold", () -> new AmmoStorageBlock(432));
    public static RegistryObject<Block> AMMO_STORAGE_DIAMOND = BLOCKS.register("ammo_storage_diamond", () -> new AmmoStorageBlock(864));
    public static RegistryObject<Block> GUN_DISPLAY_CASE = BLOCKS.register("gun_display_case", GunDisplayCaseBlock::new);
    public static RegistryObject<BlockEntityType<GunSmithTableBlockEntity>> GUN_SMITH_TABLE_BE = TILE_ENTITIES.register("gun_smith_table", () -> GunSmithTableBlockEntity.TYPE);
    public static RegistryObject<BlockEntityType<TargetBlockEntity>> TARGET_BE = TILE_ENTITIES.register("target", () -> TargetBlockEntity.TYPE);
    public static RegistryObject<BlockEntityType<StatueBlockEntity>> STATUE_BE = TILE_ENTITIES.register("statue", () -> StatueBlockEntity.TYPE);
    public static RegistryObject<BlockEntityType<GunPegboardBlockEntity>> GUN_PEGBOARD_BE = TILE_ENTITIES.register("gun_pegboard", () -> GunPegboardBlockEntity.TYPE);
    public static RegistryObject<BlockEntityType<AmmoStorageBlockEntity>> AMMO_STORAGE_BE = TILE_ENTITIES.register("ammo_storage", () -> AmmoStorageBlockEntity.TYPE);
    public static RegistryObject<BlockEntityType<GunDisplayCaseBlockEntity>> GUN_DISPLAY_CASE_BE = TILE_ENTITIES.register("gun_display_case", () -> GunDisplayCaseBlockEntity.TYPE);
    public static final TagKey<Block> BULLET_IGNORE_BLOCKS = BlockTags.create((ResourceLocation)new ResourceLocation("tacz", "bullet_ignore"));
}
