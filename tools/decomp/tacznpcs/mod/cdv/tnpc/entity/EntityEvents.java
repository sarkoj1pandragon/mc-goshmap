/*
 * Decompiled with CFR 0.152.
 * 
 * Could not load the following classes:
 *  net.minecraftforge.event.entity.EntityAttributeCreationEvent
 *  net.minecraftforge.eventbus.api.IEventBus
 */
package mod.cdv.tnpc.entity;

import mod.cdv.tnpc.entity.AutoGunOperator;
import net.minecraftforge.event.entity.EntityAttributeCreationEvent;
import net.minecraftforge.eventbus.api.IEventBus;

public final class EntityEvents {
    public static void init(IEventBus modBus) {
        modBus.addListener(EntityEvents::registerAttributes);
    }

    public static void registerAttributes(EntityAttributeCreationEvent event) {
        event.put(AutoGunOperator.NPC_TYPE, AutoGunOperator.createAttributes().m_22265_());
    }
}

