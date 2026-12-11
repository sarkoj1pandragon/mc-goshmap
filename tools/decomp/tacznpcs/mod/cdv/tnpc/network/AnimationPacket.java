/*
 * Decompiled with CFR 0.152.
 * 
 * Could not load the following classes:
 *  net.minecraft.network.FriendlyByteBuf
 *  net.minecraftforge.network.NetworkEvent$Context
 */
package mod.cdv.tnpc.network;

import java.util.function.Supplier;
import mod.cdv.tnpc.client.ClientAnimationManager;
import net.minecraft.network.FriendlyByteBuf;
import net.minecraftforge.network.NetworkEvent;

public record AnimationPacket(byte animation, int id) {
    public static final byte RELOAD = 0;
    public static final byte MELEE = 1;
    public static final byte CRAWL = 2;

    public static void encode(AnimationPacket packet, FriendlyByteBuf buf) {
        buf.writeByte((int)packet.animation);
        buf.writeInt(packet.id);
    }

    public static AnimationPacket decode(FriendlyByteBuf buf) {
        return new AnimationPacket(buf.readByte(), buf.readInt());
    }

    public static void handle(AnimationPacket packet, Supplier<NetworkEvent.Context> ctx) {
        ctx.get().enqueueWork(() -> {
            switch (packet.animation) {
                case 0: {
                    ClientAnimationManager.reload(packet.id);
                    break;
                }
                case 1: {
                    ClientAnimationManager.melee(packet.id);
                    break;
                }
                case 2: {
                    ClientAnimationManager.crawl(packet.id);
                }
            }
        });
        ctx.get().setPacketHandled(true);
    }
}

