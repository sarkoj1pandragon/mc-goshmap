/*
 * Decompiled with CFR 0.152.
 * 
 * Could not load the following classes:
 *  net.minecraft.resources.ResourceLocation
 *  net.minecraft.world.entity.EquipmentSlot
 */
package mod.cdv.tnpc.data;

import java.util.Map;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.world.entity.EquipmentSlot;

public record EquipmentTable(ResourceLocation lootTable, Map<EquipmentSlot, Float> slotDropChances) {
}

