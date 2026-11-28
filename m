Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2023606A31C
	for <dri-devel@archiver.kernel.org>; Sat, 28 Nov 2026 17:16:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FKxeYCwx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4DEA110E7EF;
	Sat, 28 Nov 2026 17:16:20 +0000 (UTC)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com
 [209.85.221.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 31F1810E4BE
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 17:16:12 +0000 (UTC)
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4acb44dcd7bso8119992f8f.0
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 09:16:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795886170; x=1796490970; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2ZxV2xEqsnONcYdp4yXmDN2ul3Nqgcm2H/bI+3LUGKI=;
 b=FKxeYCwxU6RoiguchqjbW2oy8gu3BsAn4Aiq+eFkfGe5upRSTHmg3p7hypZ4V4qnwD
 /FGNnaCknt2Djy2fq6ADhEvDLxVpF3AVrU+9U33NZLAKl/VInCC/DGzOQcVFsYSO0YW1
 MU8Qib1De/3ZXaibDIJWBDxycIovOkSvWWhivMP5/+5g5PLaeIS4WD69NBTodTG76cii
 7R7Y8OjbcDvE6Mz6hw6QEQkIafG0kGRxldTa2wQ19SSZOiUgjLQ2TxjB7e9eDGFWlKwZ
 oBX+OBR7Txdu8N3oNz2nr+HV8lJw1uCYmOIn2NOavaGigStG8QQhDQQdL9k2wEEiOoXv
 jqvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795886170; x=1796490970;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2ZxV2xEqsnONcYdp4yXmDN2ul3Nqgcm2H/bI+3LUGKI=;
 b=qOEdfZYUrxbVI97iNcdXU6ktrP3qhCz2REnQ3tq/Azaqz1h3xAFSD0ySsIVfHhEA6t
 ypFMm2bHzXrQZbynckJ+DxU9iw4zlUX9Dnal42slG2s8GO9rd2dTkAxkCluEWh+QA9Qo
 GV6s2Ck2/3PgA3H10BQHWHZDlEqSonOrZDuqjixMCA7Wp3gtw0Ub1w6eBx7h0lbdTQQ6
 E/0bJxJZMBsXiUEo/jqaKkv33cbr1Sko2f0IJ/H/R32QsNf+YjbgoQIc+XFMjH/iUS7V
 FgT8OFu/fPitj+mvlI3uJFdGp93FtVbXSCiLL5e0lRmJgnUBE3//QIra3GSRg0C+c8PQ
 LrEg==
X-Gm-Message-State: APuU4Z/S906ImDDB79EDoIX7jyRXR+eYoXVP/TyVb60cyy16qIVLPGfA
 0LBE/P893Rxi9Zym3n8VI8wh66TYLqGyEwgsQtGdufEEcN7XgfTUI2bW
X-Gm-Gg: AZFdTZcGkWeOSKVU19G0V9sYU0rmck9g0kfGjDeGjzuT19s7OmqG8fQO+06oibnRbcM
 5qyUKo0rFsWXA5nrUql5S74twri8sqQDVppGFW8UB+8wJbqB65Si83EcavIX+53wc0iyRkI6C/T
 l2HC6aeySmoxohmcaq3CDYzST43vrt8jmZECp1OV2mRpKoYcUmW1CSAi9guaZ5OeI4SYkezKhFq
 9kXgQvPRcY7F3UgXn86FQTxo2adrirWNGnqVdUpLNQQ9bBGNWMTRJZYuRxDsuj8ln5ax7AjXdac
 HdCNNdkv01Qi3+e9ZJOnlrxat5F0cMWFnDTTNIwId9Zf3teEd2xVHpdB4XA2ziQv3W5MTVkGghg
 WNiTYg8hYneEqLFGMUCsxw96uWdI45DV+qY4NTFaSHaKgeCcHQG3aM0hM4h2kOa7EGrGwi2AfVN
 9m9FPfW8tbW3r4n6XMs7dyFOfM/PTtkSQfpSuwEICykvKC4PTqabQdcEoabc3HWzV1dPiWeZXME
 9TR0qhBcgutAW6LAG2QaHBCy89CrqkvvmuqImCUDrIq6ZPAEK7WFtU/ky0oyHIyMNnLU5u+wmS+
 EH34M1qMiH5l8YNhE7swvaYiYrfDPU0GaBM1pQ==
X-Received: by 2002:a5d:5888:0:b0:48e:60ed:b012 with SMTP id
 ffacd0b85a97d-4abb514607bmr54403429f8f.57.1795886170353; 
 Sat, 28 Nov 2026 09:16:10 -0800 (PST)
Received: from [10.56.169.198] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6baa3c4dsm45654229f8f.46.2026.11.28.09.16.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 09:16:09 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Sat, 28 Nov 2026 18:15:22 +0100
Subject: [PATCH 4/7] drm/vkms: add a programmable 1D LUT colorop
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-colorop-v1-4-dd79919f822b@gmail.com>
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The two curve stages apply a curve built into the driver, so userspace
can pick one but cannot supply a table.

Add a 1D LUT colorop with 256 entries and linear interpolation, and look
the entries up in the composer from the blob it carries. The values are
U0.32 and are scaled to the 16-bit range the composer works in.

Add KUnit coverage for the interpolation, including a table that
decreases.

The existing colorops and their order are unchanged.

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/tests/vkms_color_test.c | 89 ++++++++++++++++++++++++++++
 drivers/gpu/drm/vkms/vkms_colorop.c          | 19 ++++++
 drivers/gpu/drm/vkms/vkms_composer.c         | 80 +++++++++++++++++++++++++
 drivers/gpu/drm/vkms/vkms_composer.h         |  2 +
 drivers/gpu/drm/vkms/vkms_drv.h              |  3 +
 5 files changed, 193 insertions(+)

diff --git a/drivers/gpu/drm/vkms/tests/vkms_color_test.c b/drivers/gpu/drm/vkms/tests/vkms_color_test.c
index c3c61037cb71..0d68de6462d9 100644
--- a/drivers/gpu/drm/vkms/tests/vkms_color_test.c
+++ b/drivers/gpu/drm/vkms/tests/vkms_color_test.c
@@ -120,6 +120,91 @@ static void vkms_color_test_linear(struct kunit *test)
 	}
 }
 
+/*
+ * A two-entry LUT that maps 0 to 0 and 1.0 to 1.0 is the identity, so every
+ * input has to come back unchanged, including the ones between the entries.
+ */
+static const struct drm_color_lut32 test_lut32_identity[] = {
+	{ 0x00000000, 0x00000000, 0x00000000, 0 },
+	{ 0xffffffff, 0xffffffff, 0xffffffff, 0 },
+};
+
+static void vkms_color_test_lut32_identity(struct kunit *test)
+{
+	static const u16 inputs[] = { 0x0000, 0x4000, 0x8000, 0xc000, 0xffff };
+
+	for (size_t i = 0; i < ARRAY_SIZE(inputs); i++)
+		KUNIT_EXPECT_EQ(test, inputs[i],
+				apply_lut32_to_channel_value(test_lut32_identity,
+							     ARRAY_SIZE(test_lut32_identity),
+							     inputs[i], LUT_RED));
+}
+
+/*
+ * Three entries at 0, 0.5 and 1.0. The values tested here fall exactly on
+ * the entries or halfway between two of them, so the expected output is
+ * exact.
+ */
+static const struct drm_color_lut32 test_lut32_three_points[] = {
+	{ 0x00000000, 0x00000000, 0x00000000, 0 },
+	{ 0x80000000, 0x80000000, 0x80000000, 0 },
+	{ 0xffffffff, 0xffffffff, 0xffffffff, 0 },
+};
+
+static void vkms_color_test_lut32_three_points(struct kunit *test)
+{
+	static const struct {
+		u16 input;
+		u16 expected;
+	} cases[] = {
+		{ 0x0000, 0x0000 },
+		{ 0x4000, 0x4000 },
+		{ 0x8000, 0x8000 },
+		{ 0xc000, 0xc000 },
+		{ 0xffff, 0xffff },
+	};
+
+	for (size_t i = 0; i < ARRAY_SIZE(cases); i++)
+		KUNIT_EXPECT_EQ(test, cases[i].expected,
+				apply_lut32_to_channel_value(test_lut32_three_points,
+							     ARRAY_SIZE(test_lut32_three_points),
+							     cases[i].input, LUT_RED));
+}
+
+/* A single-entry LUT returns that entry for every input. */
+static const struct drm_color_lut32 test_lut32_single[] = {
+	{ 0x12345678, 0x12345678, 0x12345678, 0 },
+};
+
+/* A decreasing table must round the same way an increasing one does. */
+static const struct drm_color_lut32 test_lut32_descending[] = {
+	{ 0xffffffff, 0xffffffff, 0xffffffff, 0 },
+	{ 0x00000000, 0x00000000, 0x00000000, 0 },
+};
+
+static void vkms_color_test_lut32_descending(struct kunit *test)
+{
+	KUNIT_EXPECT_EQ(test, 0xffff,
+			apply_lut32_to_channel_value(test_lut32_descending, 2,
+						     0x0000, LUT_RED));
+	KUNIT_EXPECT_EQ(test, 0x7fff,
+			apply_lut32_to_channel_value(test_lut32_descending, 2,
+						     0x8000, LUT_RED));
+	KUNIT_EXPECT_EQ(test, 0x0000,
+			apply_lut32_to_channel_value(test_lut32_descending, 2,
+						     0xffff, LUT_RED));
+}
+
+static void vkms_color_test_lut32_single_entry(struct kunit *test)
+{
+	KUNIT_EXPECT_EQ(test, 0x1234,
+			apply_lut32_to_channel_value(test_lut32_single, 1,
+						     0x0000, LUT_RED));
+	KUNIT_EXPECT_EQ(test, 0x1234,
+			apply_lut32_to_channel_value(test_lut32_single, 1,
+						     0xffff, LUT_RED));
+}
+
 static void vkms_color_srgb_inv_srgb(struct kunit *test)
 {
 	u16 srgb, final;
@@ -385,6 +470,10 @@ static struct kunit_case vkms_color_test_cases[] = {
 	KUNIT_CASE(vkms_color_test_get_uniform_lut_index),
 	KUNIT_CASE(vkms_color_test_lerp),
 	KUNIT_CASE(vkms_color_test_linear),
+	KUNIT_CASE(vkms_color_test_lut32_identity),
+	KUNIT_CASE(vkms_color_test_lut32_three_points),
+	KUNIT_CASE(vkms_color_test_lut32_single_entry),
+	KUNIT_CASE(vkms_color_test_lut32_descending),
 	KUNIT_CASE(vkms_color_srgb_inv_srgb),
 	KUNIT_CASE(vkms_color_ctm_3x4_50_desat),
 	KUNIT_CASE(vkms_color_ctm_3x4_bt709),
diff --git a/drivers/gpu/drm/vkms/vkms_colorop.c b/drivers/gpu/drm/vkms/vkms_colorop.c
index 01b1ed2a5991..584305b0abfd 100644
--- a/drivers/gpu/drm/vkms/vkms_colorop.c
+++ b/drivers/gpu/drm/vkms/vkms_colorop.c
@@ -119,6 +119,25 @@ static int vkms_initialize_color_pipeline(struct drm_plane *plane, struct drm_pr
 
 	drm_colorop_set_next_property(ops[i - 1], ops[i]);
 
+	i++;
+
+	/* 6th op: 1D LUT */
+	ops[i] = kzalloc_obj(*ops[i]);
+	if (!ops[i]) {
+		drm_err(dev, "KMS: Failed to allocate colorop\n");
+		ret = -ENOMEM;
+		goto cleanup;
+	}
+
+	ret = drm_plane_colorop_curve_1d_lut_init(dev, ops[i], plane, &vkms_colorop_funcs,
+						  VKMS_LUT1D_SIZE,
+						  DRM_COLOROP_LUT1D_INTERPOLATION_LINEAR,
+						  DRM_COLOROP_FLAG_ALLOW_BYPASS);
+	if (ret)
+		goto cleanup;
+
+	drm_colorop_set_next_property(ops[i - 1], ops[i]);
+
 	list->name = kasprintf(GFP_KERNEL, "Color Pipeline %d", ops[0]->base.id);
 
 	return 0;
diff --git a/drivers/gpu/drm/vkms/vkms_composer.c b/drivers/gpu/drm/vkms/vkms_composer.c
index 2cd909bc8adc..e00d1d0b2f2d 100644
--- a/drivers/gpu/drm/vkms/vkms_composer.c
+++ b/drivers/gpu/drm/vkms/vkms_composer.c
@@ -1,10 +1,13 @@
 // SPDX-License-Identifier: GPL-2.0+
 
+#include <linux/bits.h>
 #include <linux/crc32.h>
+#include <linux/limits.h>
 
 #include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_blend.h>
+#include <drm/drm_color_mgmt.h>
 #include <drm/drm_colorop.h>
 #include <drm/drm_fourcc.h>
 #include <drm/drm_fixed.h>
@@ -198,6 +201,61 @@ VISIBLE_IF_KUNIT u16 apply_lut_to_channel_value(const struct vkms_color_lut *lut
 }
 EXPORT_SYMBOL_IF_KUNIT(apply_lut_to_channel_value);
 
+static u16 lut32_channel_value(const struct drm_color_lut32 *entry,
+			       enum lut_channel channel)
+{
+	switch (channel) {
+	case LUT_RED:
+		return drm_color_lut32_extract(entry->red, BITS_PER_TYPE(u16));
+	case LUT_GREEN:
+		return drm_color_lut32_extract(entry->green, BITS_PER_TYPE(u16));
+	case LUT_BLUE:
+		return drm_color_lut32_extract(entry->blue, BITS_PER_TYPE(u16));
+	case LUT_RESERVED:
+		break;
+	}
+
+	return 0;
+}
+
+/*
+ * Apply a uniformly spaced 1D LUT to one channel, interpolating linearly
+ * between the two entries around the input value.
+ */
+VISIBLE_IF_KUNIT u16 apply_lut32_to_channel_value(const struct drm_color_lut32 *lut,
+						  u32 lut_size, u16 channel_value,
+						  enum lut_channel channel)
+{
+	u64 position;
+	u32 index, fraction;
+	s64 delta, result;
+	u16 floor_value, ceil_value;
+
+	if (!lut_size)
+		return channel_value;
+
+	if (lut_size == 1)
+		return lut32_channel_value(&lut[0], channel);
+
+	position = (u64)channel_value * (lut_size - 1);
+	index = position / U16_MAX;
+
+	if (index >= lut_size - 1)
+		return lut32_channel_value(&lut[lut_size - 1], channel);
+
+	fraction = position - (u64)index * U16_MAX;
+
+	floor_value = lut32_channel_value(&lut[index], channel);
+	ceil_value = lut32_channel_value(&lut[index + 1], channel);
+
+	delta = (s64)ceil_value - (s64)floor_value;
+	result = (s64)floor_value +
+		 DIV_ROUND_CLOSEST(delta * fraction, (s64)U16_MAX);
+
+	return (u16)clamp(result, 0LL, (s64)U16_MAX);
+}
+EXPORT_SYMBOL_IF_KUNIT(apply_lut32_to_channel_value);
+
 
 static void apply_lut(const struct vkms_crtc_state *crtc_state, struct line_buffer *output_buffer)
 {
@@ -270,6 +328,25 @@ static void apply_1d_curve(struct pixel_argb_s32 *pixel,
 	}
 }
 
+static void apply_1d_lut(struct pixel_argb_s32 *pixel,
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
+	pixel->r = apply_lut32_to_channel_value(lut, colorop->size,
+						clamp_val(pixel->r, 0, 0xffff), LUT_RED);
+	pixel->g = apply_lut32_to_channel_value(lut, colorop->size,
+						clamp_val(pixel->g, 0, 0xffff), LUT_GREEN);
+	pixel->b = apply_lut32_to_channel_value(lut, colorop->size,
+						clamp_val(pixel->b, 0, 0xffff), LUT_BLUE);
+}
+
 static void apply_colorop(struct pixel_argb_s32 *pixel,
 			  const struct vkms_colorop_state *state)
 {
@@ -283,6 +360,9 @@ static void apply_colorop(struct pixel_argb_s32 *pixel,
 		if (state->data)
 			apply_3x4_matrix(pixel, (struct drm_color_ctm_3x4 *)state->data->data);
 		break;
+	case DRM_COLOROP_1D_LUT:
+		apply_1d_lut(pixel, state);
+		break;
 	case DRM_COLOROP_FIXED_MATRIX:
 		break;
 	default:
diff --git a/drivers/gpu/drm/vkms/vkms_composer.h b/drivers/gpu/drm/vkms/vkms_composer.h
index fa003af12f85..6da85efc5524 100644
--- a/drivers/gpu/drm/vkms/vkms_composer.h
+++ b/drivers/gpu/drm/vkms/vkms_composer.h
@@ -22,6 +22,8 @@ u16 lerp_u16(u16 a, u16 b, s64 t);
 s64 get_uniform_lut_index(const struct vkms_color_lut *lut, u16 channel_value);
 u16 apply_lut_to_channel_value(const struct vkms_color_lut *lut, u16 channel_value,
 			       enum lut_channel channel);
+u16 apply_lut32_to_channel_value(const struct drm_color_lut32 *lut, u32 lut_size,
+				 u16 channel_value, enum lut_channel channel);
 void apply_3x4_matrix(struct pixel_argb_s32 *pixel, const struct drm_color_ctm_3x4 *matrix);
 #endif
 
diff --git a/drivers/gpu/drm/vkms/vkms_drv.h b/drivers/gpu/drm/vkms/vkms_drv.h
index 1c5205aa6e0c..05fba864cf36 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.h
+++ b/drivers/gpu/drm/vkms/vkms_drv.h
@@ -35,6 +35,9 @@
 
 #define VKMS_GAMMA_LUT_SIZE 256
 
+/* Entries in the 1D LUT colorop of a plane's color pipeline. */
+#define VKMS_LUT1D_SIZE 256
+
 /**
  * struct vkms_frame_info - Structure to store the state of a frame
  *

-- 
2.56.1

