package com.hlhtstudios.taczcustomdeath.client;

import com.mojang.blaze3d.platform.NativeImage;
import net.minecraft.client.Minecraft;
import net.minecraft.resources.ResourceLocation;

/** Cached on one kill message. Neither the texture nor the resource manager is retained. */
final class IconWidths {
    private static final IconWidths FALLBACK = new IconWidths(384, 384);
    final int total;
    final int visible;

    private IconWidths(int total, int visible) {
        this.total = total;
        this.visible = visible;
    }

    static IconWidths read(ResourceLocation icon) {
        try {
            var resource = Minecraft.m_91087_().m_91098_().m_213713_(icon);
            if (resource.isEmpty()) return FALLBACK;
            // In 1.20.1 NativeImage.read also closes its input stream on decode failure.
            try (var image = NativeImage.m_85058_(resource.get().m_215507_())) {
                int width = image.m_84982_();
                int left = 0, right = width - 1;
                while (left <= right && transparent(image, left)) ++left;
                while (right > left && transparent(image, right)) --right;
                return new IconWidths(width, right - left + 1);
            }
        } catch (Exception missingOrInvalidIcon) {
            // Preserve the original full-width layout on a broken gun pack.
            return FALLBACK;
        }
    }

    private static boolean transparent(NativeImage image, int x) {
        for (int y = 0, h = image.m_85084_(); y < h; ++y) {
            if ((image.m_84985_(x, y) >>> 24) != 0) return false;
        }
        return true;
    }
}
