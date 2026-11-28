Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA11606A31C
	for <dri-devel@archiver.kernel.org>; Sat, 28 Nov 2026 18:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s5IEovWR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F5D910EAFE;
	Sat, 28 Nov 2026 18:20:51 +0000 (UTC)
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com
 [209.85.221.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6961810E4DF
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 18:20:33 +0000 (UTC)
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4a2f4ca0dcfso5195670f8f.1
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 10:20:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795890032; x=1796494832; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=E+LNoliuJndycOh7l7fxGld1ch53Z7LWjZaE5/JQPQo=;
 b=s5IEovWRAQT69NdKjo+n54wIsVULf87vJ55TyL3GbDi/JWA3trgfOcDX2uNDb3FPFk
 6JtPgimaPtZNk2FMUL94hqKBBbwzzqQzV+nh2VZP4s6Fh9y3yxmSnUQ1UrmpHiWvvt01
 2lbLimQ0hSIsBYKJ5x4CdrPp3FIa2s25EnCcmRuamaCUjdkrQkX8/9LumzCt4UFdwQKS
 83nPvxvtlAenZZlbH0wdgAa1H2omXBb67lkilzVQjI+P4Jt0SRPXEtY/Caj+LYpOgH0c
 fnj0Aq8hbEMN/9nJHtR3MukrJgr/wArEqAiJDqt2JACMQSCdYCuyXWMuuQwTpQLOrxsn
 oZhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795890032; x=1796494832;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=E+LNoliuJndycOh7l7fxGld1ch53Z7LWjZaE5/JQPQo=;
 b=QQpvYqWNsondWODmPcFvE54FEHyysEE4p0TwkRBs0WggmKdiaVec0gQL65zJ8vjDmy
 gJMWcpPzwNHx9miCe2KCzZBoMx/anskzOpTS+Rk+hdoZAmvipvSgixCq3/cL0wDWpBdr
 q11UqMPD6WKXMRk3qOgCWcNA4XxrgPHfcUFeTHMX3k1/pC9zCHXmhhiFDEA0CNmOXBcZ
 h7q8AgucIrws7xMtccVBqsxM051gOb72q4+5bBLAqwUat4t08wzpl2s9IGPrFw3hj6vG
 3wOcsKxam45hly7oU6d4Db3nnItby0hV5lQkIFvIvXKkNnHX6rn7v2+Qx80+BHWJ88wv
 Fz0A==
X-Gm-Message-State: APuU4Z+ZLhlQJ4k2soh78gGAwuAP+cEQTvcEk2P7XT5FBD550IpTak4W
 cmeP2oU0C5rBkAkiQLCGRMNcaIPppYXeafmhP4PAsoQm3XU86X6JKXU2Q8ns0FeEOIdJ0rM4
X-Gm-Gg: AZFdTZcHmCYrraqVNlLxlTdAT6xYKIeZeIPNx8Oji9S1iKqZ3yqGd9FgHP6ncL2kQvN
 6StSRdIdVQJEkF+NuiOrbjHmZUIPYbLZZpHDFyBuaDBVgsvFiNmpx0Sl1XgVzAKcyYxpd8r1KOj
 OPLRyYpWcnJL2DfjkqG1Z2+9EdfS0xtTftedtm7OpMXBueyNh+I+fPjISAK2InIyH/1SfOMNgAW
 40dCqqyHepU81YrjKSTLTEheP2QAq/Y9btvjmphGB33YOCv6holCZ1iq7FVfMA9c7lCpjGLzEiy
 GmH3kZER0VGngUY8N2OLceWoR4BMSZ846164Pi99+BExufeaELFnqABzh2YsKP0evASWn97WAfn
 Dd+zMkfDjeW1yXYwVPQulZBSNjqeSLYRI9Ye6zlJXThzHEmEZQAFSSi+uFXCgdVxXmeVq8zrePo
 PvMB7AAHPmsSPZh0On4iPkHc6b6AUtbCOyhMF1m8S/CH8ZFQYP1/uijfrI6SfZpdSntxzXRAUc8
 i4RDK8xPFHMURf/9cyUAyXk6ojF68za5wY7JLGHA9OOXiWiWUZ72k0jck0m8qQZKRfeKGOvoMkS
 9GUmPA40k2V0ULzBQ4GXARfwte5KlVnC0FQtBQ==
X-Received: by 2002:a05:600c:4ecd:b0:4a3:12fb:1ef1 with SMTP id
 5b1f17b1804b1-4bb8881e81cmr589857825e9.29.1795890031719; 
 Sat, 28 Nov 2026 10:20:31 -0800 (PST)
Received: from [10.56.169.198] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853b2437sm1101005055e9.13.2026.11.28.10.20.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 10:20:30 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Sat, 28 Nov 2026 19:19:43 +0100
Subject: [PATCH v2 5/7] drm/vkms: add a 3D LUT colorop
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-colorop-v2-5-6e76c66cf1eb@gmail.com>
References: <20261128-colorop-v2-0-6e76c66cf1eb@gmail.com>
In-Reply-To: <20261128-colorop-v2-0-6e76c66cf1eb@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Alex Hung <alex.hung@amd.com>, 
 Robert Mader <robert.mader@collabora.com>, 
 Harry Wentland <harry.wentland@amd.com>, Simon Ser <contact@emersion.fr>, 
 Daniel Stone <daniels@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a 3D LUT colorop of 17x17x17 entries, interpolated tetrahedrally.
The composer locates the cell of the pixel and weights the four corners
of the tetrahedron its fractions select. Red is the fastest moving
index, as the uapi documents.

The existing colorops and their order are unchanged.

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/vkms_colorop.c  |  19 +++++
 drivers/gpu/drm/vkms/vkms_composer.c | 140 +++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/vkms/vkms_composer.h |   2 +
 drivers/gpu/drm/vkms/vkms_drv.h      |   2 +
 4 files changed, 163 insertions(+)

diff --git a/drivers/gpu/drm/vkms/vkms_colorop.c b/drivers/gpu/drm/vkms/vkms_colorop.c
index fdbdad103412..9ffc6e354206 100644
--- a/drivers/gpu/drm/vkms/vkms_colorop.c
+++ b/drivers/gpu/drm/vkms/vkms_colorop.c
@@ -138,6 +138,25 @@ static int vkms_initialize_color_pipeline(struct drm_plane *plane, struct drm_pr
 
 	drm_colorop_set_next_property(ops[i - 1], ops[i]);
 
+	i++;
+
+	/* 7th op: 3D LUT */
+	ops[i] = kzalloc_obj(*ops[i]);
+	if (!ops[i]) {
+		drm_err(dev, "KMS: Failed to allocate colorop\n");
+		ret = -ENOMEM;
+		goto cleanup;
+	}
+
+	ret = drm_plane_colorop_3dlut_init(dev, ops[i], plane, &vkms_colorop_funcs,
+					   VKMS_LUT3D_SIZE,
+					   DRM_COLOROP_LUT3D_INTERPOLATION_TETRAHEDRAL,
+					   DRM_COLOROP_FLAG_ALLOW_BYPASS);
+	if (ret)
+		goto cleanup;
+
+	drm_colorop_set_next_property(ops[i - 1], ops[i]);
+
 	list->name = kasprintf(GFP_KERNEL, "Color Pipeline %d", ops[0]->base.id);
 
 	return 0;
diff --git a/drivers/gpu/drm/vkms/vkms_composer.c b/drivers/gpu/drm/vkms/vkms_composer.c
index 56749ecdd17f..671c16854a49 100644
--- a/drivers/gpu/drm/vkms/vkms_composer.c
+++ b/drivers/gpu/drm/vkms/vkms_composer.c
@@ -255,6 +255,129 @@ VISIBLE_IF_KUNIT u16 apply_lut32_to_channel_value(const struct drm_color_lut32 *
 }
 EXPORT_SYMBOL_IF_KUNIT(apply_lut32_to_channel_value);
 
+struct lut3d_cell {
+	u32 r_index, g_index, b_index;
+	u32 r_fraction, g_fraction, b_fraction;
+};
+
+/*
+ * Locate the cell of the 3D LUT a pixel falls in and the position inside it.
+ * The three axes share the same coordinates, so they are computed once for the
+ * pixel instead of once for each channel.
+ */
+static void lut3d_locate_cell(struct lut3d_cell *cell, u32 size,
+			      u16 r, u16 g, u16 b)
+{
+	u32 max_index = size - 1;
+	u64 position;
+
+	position = (u64)r * max_index;
+	cell->r_index = div_u64_rem(position, U16_MAX, &cell->r_fraction);
+
+	position = (u64)g * max_index;
+	cell->g_index = div_u64_rem(position, U16_MAX, &cell->g_fraction);
+
+	position = (u64)b * max_index;
+	cell->b_index = div_u64_rem(position, U16_MAX, &cell->b_fraction);
+
+	if (cell->r_index >= max_index) {
+		cell->r_index = max_index - 1;
+		cell->r_fraction = U16_MAX;
+	}
+
+	if (cell->g_index >= max_index) {
+		cell->g_index = max_index - 1;
+		cell->g_fraction = U16_MAX;
+	}
+
+	if (cell->b_index >= max_index) {
+		cell->b_index = max_index - 1;
+		cell->b_fraction = U16_MAX;
+	}
+}
+
+/*
+ * Tetrahedral interpolation of one channel in a 3D LUT. The fractions pick one
+ * of the six tetrahedra the cell is split into, and the four corners of that
+ * tetrahedron are weighted.
+ */
+static u16 apply_3dlut_to_channel_value(const struct drm_color_lut32 *lut, u32 size,
+					enum lut_channel channel,
+					const struct lut3d_cell *cell)
+{
+	const struct drm_color_lut32 *v000;
+	u64 sum;
+	u16 v000_c, v100_c, v010_c, v001_c;
+	u16 v110_c, v101_c, v011_c, v111_c;
+
+	v000 = &lut[cell->r_index + size * (cell->g_index + size * cell->b_index)];
+
+	v000_c = lut32_channel_value(v000, channel);
+	v100_c = lut32_channel_value(v000 + 1, channel);
+	v010_c = lut32_channel_value(v000 + size, channel);
+	v001_c = lut32_channel_value(v000 + size * size, channel);
+	v110_c = lut32_channel_value(v000 + size + 1, channel);
+	v101_c = lut32_channel_value(v000 + size * size + 1, channel);
+	v011_c = lut32_channel_value(v000 + size * size + size, channel);
+	v111_c = lut32_channel_value(v000 + size * size + size + 1, channel);
+
+	if (cell->r_fraction >= cell->g_fraction) {
+		if (cell->g_fraction >= cell->b_fraction)
+			sum = (u64)v000_c * (U16_MAX - cell->r_fraction) +
+			      (u64)v100_c * (cell->r_fraction - cell->g_fraction) +
+			      (u64)v110_c * (cell->g_fraction - cell->b_fraction) +
+			      (u64)v111_c * cell->b_fraction;
+		else if (cell->r_fraction >= cell->b_fraction)
+			sum = (u64)v000_c * (U16_MAX - cell->r_fraction) +
+			      (u64)v100_c * (cell->r_fraction - cell->b_fraction) +
+			      (u64)v101_c * (cell->b_fraction - cell->g_fraction) +
+			      (u64)v111_c * cell->g_fraction;
+		else
+			sum = (u64)v000_c * (U16_MAX - cell->b_fraction) +
+			      (u64)v001_c * (cell->b_fraction - cell->r_fraction) +
+			      (u64)v101_c * (cell->r_fraction - cell->g_fraction) +
+			      (u64)v111_c * cell->g_fraction;
+	} else {
+		if (cell->r_fraction >= cell->b_fraction)
+			sum = (u64)v000_c * (U16_MAX - cell->g_fraction) +
+			      (u64)v010_c * (cell->g_fraction - cell->r_fraction) +
+			      (u64)v110_c * (cell->r_fraction - cell->b_fraction) +
+			      (u64)v111_c * cell->b_fraction;
+		else if (cell->g_fraction >= cell->b_fraction)
+			sum = (u64)v000_c * (U16_MAX - cell->g_fraction) +
+			      (u64)v010_c * (cell->g_fraction - cell->b_fraction) +
+			      (u64)v011_c * (cell->b_fraction - cell->r_fraction) +
+			      (u64)v111_c * cell->r_fraction;
+		else
+			sum = (u64)v000_c * (U16_MAX - cell->b_fraction) +
+			      (u64)v001_c * (cell->b_fraction - cell->g_fraction) +
+			      (u64)v011_c * (cell->g_fraction - cell->r_fraction) +
+			      (u64)v111_c * cell->r_fraction;
+	}
+
+	return (u16)min_t(u64, DIV_ROUND_CLOSEST_ULL(sum, U16_MAX), U16_MAX);
+}
+
+VISIBLE_IF_KUNIT void apply_3dlut_to_pixel(struct pixel_argb_s32 *pixel,
+					   const struct drm_color_lut32 *lut,
+					   u32 size)
+{
+	struct lut3d_cell cell;
+	u16 r = clamp_val(pixel->r, 0, 0xffff);
+	u16 g = clamp_val(pixel->g, 0, 0xffff);
+	u16 b = clamp_val(pixel->b, 0, 0xffff);
+
+	if (size < 2)
+		return;
+
+	lut3d_locate_cell(&cell, size, r, g, b);
+
+	pixel->r = apply_3dlut_to_channel_value(lut, size, LUT_RED, &cell);
+	pixel->g = apply_3dlut_to_channel_value(lut, size, LUT_GREEN, &cell);
+	pixel->b = apply_3dlut_to_channel_value(lut, size, LUT_BLUE, &cell);
+}
+EXPORT_SYMBOL_IF_KUNIT(apply_3dlut_to_pixel);
+
 
 static void apply_lut(const struct vkms_crtc_state *crtc_state, struct line_buffer *output_buffer)
 {
@@ -346,6 +469,20 @@ static void apply_1d_lut(struct pixel_argb_s32 *pixel,
 						clamp_val(pixel->b, 0, 0xffff), LUT_BLUE);
 }
 
+static void apply_3d_lut(struct pixel_argb_s32 *pixel,
+			 const struct vkms_colorop_state *state)
+{
+	const struct drm_colorop *colorop = state->colorop;
+	const struct drm_color_lut32 *lut;
+
+	if (!state->data)
+		return;
+
+	lut = state->data->data;
+
+	apply_3dlut_to_pixel(pixel, lut, colorop->size);
+}
+
 static void apply_colorop(struct pixel_argb_s32 *pixel,
 			  const struct vkms_colorop_state *state)
 {
@@ -362,6 +499,9 @@ static void apply_colorop(struct pixel_argb_s32 *pixel,
 	case DRM_COLOROP_1D_LUT:
 		apply_1d_lut(pixel, state);
 		break;
+	case DRM_COLOROP_3D_LUT:
+		apply_3d_lut(pixel, state);
+		break;
 	case DRM_COLOROP_FIXED_MATRIX:
 		break;
 	default:
diff --git a/drivers/gpu/drm/vkms/vkms_composer.h b/drivers/gpu/drm/vkms/vkms_composer.h
index 6da85efc5524..28323df662a4 100644
--- a/drivers/gpu/drm/vkms/vkms_composer.h
+++ b/drivers/gpu/drm/vkms/vkms_composer.h
@@ -24,6 +24,8 @@ u16 apply_lut_to_channel_value(const struct vkms_color_lut *lut, u16 channel_val
 			       enum lut_channel channel);
 u16 apply_lut32_to_channel_value(const struct drm_color_lut32 *lut, u32 lut_size,
 				 u16 channel_value, enum lut_channel channel);
+void apply_3dlut_to_pixel(struct pixel_argb_s32 *pixel,
+			  const struct drm_color_lut32 *lut, u32 size);
 void apply_3x4_matrix(struct pixel_argb_s32 *pixel, const struct drm_color_ctm_3x4 *matrix);
 #endif
 
diff --git a/drivers/gpu/drm/vkms/vkms_drv.h b/drivers/gpu/drm/vkms/vkms_drv.h
index 05fba864cf36..d975cb684fd9 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.h
+++ b/drivers/gpu/drm/vkms/vkms_drv.h
@@ -38,6 +38,8 @@
 /* Entries in the 1D LUT colorop of a plane's color pipeline. */
 #define VKMS_LUT1D_SIZE 256
 
+/* Entries per dimension in the 3D LUT colorop of a plane's color pipeline. */
+#define VKMS_LUT3D_SIZE 17
 /**
  * struct vkms_frame_info - Structure to store the state of a frame
  *

-- 
2.56.1

