Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 011D9606A321
	for <dri-devel@archiver.kernel.org>; Sat, 28 Nov 2026 17:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vDlZ6Pmw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 543DE10E7D4;
	Sat, 28 Nov 2026 17:16:27 +0000 (UTC)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com
 [209.85.221.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 761F910E7D4
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 17:16:21 +0000 (UTC)
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-491971ac844so7955080f8f.2
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 09:16:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795886180; x=1796490980; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Yd/VwvUqJJIqFqY9twXj4iOv0vtupXkf/Ao+p68hXVU=;
 b=vDlZ6PmwZ596xZvfBlJkX2g2HtU8TeWtbHkgj7vZ6dbKgGneJH1UPq2FbhA6UGe66A
 Ns5+aHnbjgNJQz4cWqe5ksz0Rbv0lv7gb3+CWorutA1T0K1halykhkJ20wgzB3f0/F9l
 NwV7pbeONTnAAxs7PF4ukR2Fo8SC56VKC0rjy56D/k8GF2R1SAJVXY/EvBw76+Tt1uy8
 Jc/7FUoRLoH0zfFBPOv178F8UHHotiIXGF2GfJHleGuhG73AimZcQF+gVCsyFiZB8jLt
 YhnBjV84TZ/BB/Bu1bei8MkSdaWktdtuWKUK6PQ+hBvaU+c+3YKE/gZuJowr3QH6P6h8
 zhvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795886180; x=1796490980;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Yd/VwvUqJJIqFqY9twXj4iOv0vtupXkf/Ao+p68hXVU=;
 b=2KXLQlFQaIT3gQfEcUhl+w0ACOnKun1cKbQ64Ro/M1FPWLxRpKijOq7aU/0cAySh4I
 RqkyrYzTabPopUnG6jQffvtDh5QZ0uiKS06mPHXEMYv8603sEWcfylEWcJsmmFds9fhg
 FUlQKg+pCCNaKIDf8Naol1qhOIqXxjyp6Zzf6ITNoE96YFL1Z8RNhTHqTAFokpgZMrCv
 IqH3yP30svBdNqVWbeQjXHK4g5kIi6PC91ySDQINSNIaAu7YEjLphFzcwdYVtt/lxTHG
 oc5bf23VBmnMU7LasufzC0KWnT769uo6khLomzowo0GDDhqUG/QeRPUqpAIRTORoGtGD
 rmRQ==
X-Gm-Message-State: APuU4Z+IWojcGcdSx+nJYzC+TQpOpBZ3d1q8+kZkXdoFXsWUGtn9vb7J
 l0vWGOdnIO8dQhysKR9JgPH6MaK73ZaKaFBsNtk77W0MZ8rvNf2F21c6
X-Gm-Gg: AZFdTZcG11eW60GhhfnOmIvn+sE0IL1uaamCV4QsSICiXSgfrhEiE9cct3dDstfk7p+
 ifysLu+10eV1XBHfNju6ZfH6Vq7d/58pw4wiSjqBOLnaddsOGmWajFWtAA991oPph+Un/BW8kVK
 sQE5gOpJsAdLhseyc+PUXZ+O6NeAhLUvAsD9NyVG7bdUvusM07AZgX82XvmhjaHdfLg0CjPu9KM
 VqNTKoynRJX7qd3BJlr6hnZS6i8uToSEvIDRqe8A4NvRGPImEHEzUVtWjDoD+MVxzs8EUysxt6N
 qZNaivuY3iwJ7Gu5/Fu31ogEUtwpXYcrgiSv7YcEVixjs+YHvfT3bwwjWuQeAntqPhZUEDy+5jA
 T0kooJyVFKe7t/le20E/lhieHsgIwjcgyw6jKzBOqaqrV0BxFN2JYwb8gTz70dngQ8juSJBMBeI
 u6VKir5tEswcqVl/Cf/dBh7txTIsdP5Mi6OOWZEkQ+qmTua5U68GRYxd0D0EQ2/KsgSu6WqiqB/
 3+cEMO8br4UFxPQDnDpuq/scnQFcMK164IPEMxre2GoexDqsDGgeQn5wxcZ5vQjYQRoOmHokVBc
 DTMMx5csrE2tJMA05I5iJqDAmjWR9Rcq614OPA==
X-Received: by 2002:a05:6000:2c05:b0:48e:870:7791 with SMTP id
 ffacd0b85a97d-4abb18cbe21mr55732970f8f.26.1795886179740; 
 Sat, 28 Nov 2026 09:16:19 -0800 (PST)
Received: from [10.56.169.198] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6baa3c4dsm45654229f8f.46.2026.11.28.09.16.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 09:16:18 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Sat, 28 Nov 2026 18:15:23 +0100
Subject: [PATCH 5/7] drm/vkms: add a 3D LUT colorop
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-colorop-v1-5-dd79919f822b@gmail.com>
References: <20261128-colorop-v1-0-dd79919f822b@gmail.com>
In-Reply-To: <20261128-colorop-v1-0-dd79919f822b@gmail.com>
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
The composer picks the cell each value falls in and weights the four
corners of the selected tetrahedron. Red is the fastest moving index, as
the uapi documents.

The existing colorops and their order are unchanged.

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/vkms_colorop.c  |  19 ++++++
 drivers/gpu/drm/vkms/vkms_composer.c | 126 +++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/vkms/vkms_composer.h |   2 +
 drivers/gpu/drm/vkms/vkms_drv.h      |   2 +
 4 files changed, 149 insertions(+)

diff --git a/drivers/gpu/drm/vkms/vkms_colorop.c b/drivers/gpu/drm/vkms/vkms_colorop.c
index 584305b0abfd..cceb9acca0da 100644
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
index e00d1d0b2f2d..51ac2ae75cf0 100644
--- a/drivers/gpu/drm/vkms/vkms_composer.c
+++ b/drivers/gpu/drm/vkms/vkms_composer.c
@@ -256,6 +256,115 @@ VISIBLE_IF_KUNIT u16 apply_lut32_to_channel_value(const struct drm_color_lut32 *
 }
 EXPORT_SYMBOL_IF_KUNIT(apply_lut32_to_channel_value);
 
+/*
+ * Tetrahedral interpolation of one channel in a 3D LUT. The input value of
+ * each axis selects a cell of the LUT; the fractions pick one of the six
+ * tetrahedra the cell is split into, and the four corners of that
+ * tetrahedron are weighted.
+ */
+static u16 apply_3dlut_to_channel_value(const struct drm_color_lut32 *lut, u32 size,
+			       enum lut_channel channel, u16 r, u16 g, u16 b)
+{
+	u32 max_index = size - 1;
+	u32 r_index, g_index, b_index;
+	u32 r_fraction, g_fraction, b_fraction;
+	const struct drm_color_lut32 *v000;
+	u64 position, sum;
+	u16 v000_c, v100_c, v010_c, v001_c;
+	u16 v110_c, v101_c, v011_c, v111_c;
+
+	position = (u64)r * max_index;
+	r_index = position / U16_MAX;
+	r_fraction = position - (u64)r_index * U16_MAX;
+
+	position = (u64)g * max_index;
+	g_index = position / U16_MAX;
+	g_fraction = position - (u64)g_index * U16_MAX;
+
+	position = (u64)b * max_index;
+	b_index = position / U16_MAX;
+	b_fraction = position - (u64)b_index * U16_MAX;
+
+	if (r_index >= max_index) {
+		r_index = max_index - 1;
+		r_fraction = U16_MAX;
+	}
+
+	if (g_index >= max_index) {
+		g_index = max_index - 1;
+		g_fraction = U16_MAX;
+	}
+
+	if (b_index >= max_index) {
+		b_index = max_index - 1;
+		b_fraction = U16_MAX;
+	}
+
+	v000 = &lut[r_index + size * (g_index + size * b_index)];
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
+	if (r_fraction >= g_fraction) {
+		if (g_fraction >= b_fraction)
+			sum = (u64)v000_c * (U16_MAX - r_fraction) +
+			      (u64)v100_c * (r_fraction - g_fraction) +
+			      (u64)v110_c * (g_fraction - b_fraction) +
+			      (u64)v111_c * b_fraction;
+		else if (r_fraction >= b_fraction)
+			sum = (u64)v000_c * (U16_MAX - r_fraction) +
+			      (u64)v100_c * (r_fraction - b_fraction) +
+			      (u64)v101_c * (b_fraction - g_fraction) +
+			      (u64)v111_c * g_fraction;
+		else
+			sum = (u64)v000_c * (U16_MAX - b_fraction) +
+			      (u64)v001_c * (b_fraction - r_fraction) +
+			      (u64)v101_c * (r_fraction - g_fraction) +
+			      (u64)v111_c * g_fraction;
+	} else {
+		if (r_fraction >= b_fraction)
+			sum = (u64)v000_c * (U16_MAX - g_fraction) +
+			      (u64)v010_c * (g_fraction - r_fraction) +
+			      (u64)v110_c * (r_fraction - b_fraction) +
+			      (u64)v111_c * b_fraction;
+		else if (g_fraction >= b_fraction)
+			sum = (u64)v000_c * (U16_MAX - g_fraction) +
+			      (u64)v010_c * (g_fraction - b_fraction) +
+			      (u64)v011_c * (b_fraction - r_fraction) +
+			      (u64)v111_c * r_fraction;
+		else
+			sum = (u64)v000_c * (U16_MAX - b_fraction) +
+			      (u64)v001_c * (b_fraction - g_fraction) +
+			      (u64)v011_c * (g_fraction - r_fraction) +
+			      (u64)v111_c * r_fraction;
+	}
+
+	return (u16)min_t(u64, DIV_ROUND_CLOSEST_ULL(sum, U16_MAX), U16_MAX);
+}
+
+VISIBLE_IF_KUNIT void apply_3dlut_to_pixel(struct pixel_argb_s32 *pixel,
+					   const struct drm_color_lut32 *lut,
+					   u32 size)
+{
+	u16 r = clamp_val(pixel->r, 0, 0xffff);
+	u16 g = clamp_val(pixel->g, 0, 0xffff);
+	u16 b = clamp_val(pixel->b, 0, 0xffff);
+
+	if (size < 2)
+		return;
+
+	pixel->r = apply_3dlut_to_channel_value(lut, size, LUT_RED, r, g, b);
+	pixel->g = apply_3dlut_to_channel_value(lut, size, LUT_GREEN, r, g, b);
+	pixel->b = apply_3dlut_to_channel_value(lut, size, LUT_BLUE, r, g, b);
+}
+EXPORT_SYMBOL_IF_KUNIT(apply_3dlut_to_pixel);
+
 
 static void apply_lut(const struct vkms_crtc_state *crtc_state, struct line_buffer *output_buffer)
 {
@@ -347,6 +456,20 @@ static void apply_1d_lut(struct pixel_argb_s32 *pixel,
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
@@ -363,6 +486,9 @@ static void apply_colorop(struct pixel_argb_s32 *pixel,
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

