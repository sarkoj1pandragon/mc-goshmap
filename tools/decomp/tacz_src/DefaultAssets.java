/*
 * Decompiled with CFR 0.152.
 * 
 * Could not load the following classes:
 *  net.minecraft.resources.ResourceLocation
 */
package com.tacz.guns.api;

import net.minecraft.resources.ResourceLocation;

public final class DefaultAssets {
    public static ResourceLocation DEFAULT_GUN_DISPLAY_ID = new ResourceLocation("tacz", "default");
    public static ResourceLocation EMPTY_GUN_ID = new ResourceLocation("tacz", "empty");
    public static ResourceLocation DEFAULT_AMMO_ID = new ResourceLocation("tacz", "762x39");
    public static ResourceLocation EMPTY_AMMO_ID = new ResourceLocation("tacz", "empty");
    public static ResourceLocation DEFAULT_BLOCK_ID = new ResourceLocation("tacz", "gun_smith_table");
    public static ResourceLocation EMPTY_BLOCK_ID = new ResourceLocation("tacz", "empty");
    public static ResourceLocation DEFAULT_ATTACHMENT_ID = new ResourceLocation("tacz", "sight_sro_dot");
    public static ResourceLocation EMPTY_ATTACHMENT_ID = new ResourceLocation("tacz", "empty");
    public static ResourceLocation DEFAULT_ATTACHMENT_SKIN_ID = new ResourceLocation("tacz", "sight_sro_dot_blue");
    public static ResourceLocation EMPTY_ATTACHMENT_SKIN_ID = new ResourceLocation("tacz", "empty");

    public static boolean isEmptyAttachmentId(ResourceLocation attachmentId) {
        return EMPTY_ATTACHMENT_ID.equals((Object)attachmentId);
    }
}
