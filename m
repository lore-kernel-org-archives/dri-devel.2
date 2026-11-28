Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 879DE606A31C
	for <dri-devel@archiver.kernel.org>; Sat, 28 Nov 2026 17:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z+jq2SXV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E022810E4BE;
	Sat, 28 Nov 2026 17:16:35 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8159E10E4BE
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 17:16:29 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-490d59c3f0aso4141001f8f.1
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 09:16:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795886188; x=1796490988; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4iuG6AWSDaowvXh/YsqYhfb5Mttxr4/Y9Bs8/UE258w=;
 b=Z+jq2SXVrAMIG1Ir8K5S+EfLYXPEFmSAwSLlleAJLFdOhxSU7yC7y+mw7SGxf/jCLg
 pcEsTjUjt2jbADrFFIPDflvXX1bMLcsGPv9R3YdvzE4lJmdyXbVFPPcwFJAiADIH4ZpU
 JDjR2ZkmDYd+u7huAfyVOQobNIPvsynd3KJJIwCmfz55lARTHI+mxLRGATQxGMkyD5hb
 +/rKQ96y/QnsThOWKHvYKkBd/YJYx7OKbY4gWII02V01JNZ2+S2DvHGXexj+rWh9mvDn
 NxTNCKjdMfv9iGRYJjIklJlTBlMFsNZJN1/KyuRgu3knC2xXKvqMOvZ7oFi8nAlv4ODq
 +BoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795886188; x=1796490988;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4iuG6AWSDaowvXh/YsqYhfb5Mttxr4/Y9Bs8/UE258w=;
 b=bVgFuLxC06fjw896IiAjwpWOorjgqcFQZzaVpdPuXcMLSTa15CQnum1s/gg9qF8bsR
 GeLerrFJgC41riBOdssbZ0uonkAifjVZBSAZ7CGBzAcLE2he5fTNw77XIm+uVrxlI4TK
 KDK5pYRl+bZWsAg0xWqCz5sIJw9nZZyFRhEZ6HmGwGfiyaAJCl0JEjx4TKodYzNHFxOU
 9zIGs4oZCQpqGj8TNPr8e/4aLRK6BvRD/xAx4NqWlOeCK0y83UVg52E9EZNTh0BgU/co
 7SpzlP+IF+PpxUzotUNvslcJpla3zl4NvZTFMiEyBMq7mapH2WysDwRKdX/wlFLF93Uz
 oKMg==
X-Gm-Message-State: APuU4Z+o4y0I7LEpm69ZmjWJNhB2WyTQFpTQaI/nam/mfpgu4A2tsLmp
 PL50LM/qQSCq5OliuGe2H8BcD6DGPvQpaDgjJX8/c+ZwdQ7Bt+8T9BN3
X-Gm-Gg: AZFdTZcwkIr1rZMyAZKF+UxvtESFYTQEMhQlogQL3DK5IyrDvJmUbuOlOT0SUWRHmp1
 REObKTSzEqRRQB/ffnO/ILvr3A5o6jKO3p2giyJfDZp9yO5eVEQkOLgPgjD9fy3wJL4KGwskk39
 I3iJuDjiTyT9E5ZLSWvOL9cP1dEtUvAq57y8V9ws1DMcJscOYSDHwF2M+5eSndmZjJV71dLw1UZ
 ouYYgkKU9iWSABswAYmzzZbbIHZMjMzAGtoxkEo7EzIhJhR+kqtG7TFBlpgdUNzWxXnIVUuXrWm
 4D8mA4H/JsFABKF/FwDYAuWURYmJUJrkxwFs0h2vDgY5GTCAdKDLRSWF4qq/QlN2S+2kPubEKXE
 9o5EWbn6SjRrbzNV0N2iGzkgbueF4jrjsirtz+/yCEr8P+et3ztxFx0lc/0ERcdXUy6tUrITa8v
 GMM2Ik+3CGxvraCLy+YCEl3mp8Vr6XH746RWk4f53thUQ63HCjJ9AlJnBX7Y9/eQH63r6SLSVfX
 j3wu7GI7RVgVkVUP1oH4CXRfXt/KBiXuGmEReglp4aebLWm/E89pkqkjb2N2NJblWiCPCDPjjRT
 h0wmjfKqphYsMDgnLgVGLaAnLrPjx9Hnym7+dQ==
X-Received: by 2002:adf:e009:0:10b0:492:b1c5:6db4 with SMTP id
 ffacd0b85a97d-4abb4c7ab68mr39436606f8f.26.1795886187873; 
 Sat, 28 Nov 2026 09:16:27 -0800 (PST)
Received: from [10.56.169.198] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6baa3c4dsm45654229f8f.46.2026.11.28.09.16.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 09:16:26 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Sat, 28 Nov 2026 18:15:24 +0100
Subject: [PATCH 6/7] drm/vkms: add a multiplier colorop
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-colorop-v1-6-dd79919f822b@gmail.com>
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

Add a multiplier colorop that scales the channels by an S31.32 gain. The
value is sign-magnitude like the 3x4 matrix, so it goes through
drm_sm2fixp() first.

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/vkms_colorop.c  | 17 +++++++++++++++++
 drivers/gpu/drm/vkms/vkms_composer.c | 14 ++++++++++++++
 drivers/gpu/drm/vkms/vkms_composer.h |  1 +
 3 files changed, 32 insertions(+)

diff --git a/drivers/gpu/drm/vkms/vkms_colorop.c b/drivers/gpu/drm/vkms/vkms_colorop.c
index cceb9acca0da..1e1e470be4dd 100644
--- a/drivers/gpu/drm/vkms/vkms_colorop.c
+++ b/drivers/gpu/drm/vkms/vkms_colorop.c
@@ -157,6 +157,23 @@ static int vkms_initialize_color_pipeline(struct drm_plane *plane, struct drm_pr
 
 	drm_colorop_set_next_property(ops[i - 1], ops[i]);
 
+	i++;
+
+	/* 8th op: multiplier */
+	ops[i] = kzalloc_obj(*ops[i]);
+	if (!ops[i]) {
+		drm_err(dev, "KMS: Failed to allocate colorop\n");
+		ret = -ENOMEM;
+		goto cleanup;
+	}
+
+	ret = drm_plane_colorop_mult_init(dev, ops[i], plane, &vkms_colorop_funcs,
+					  DRM_COLOROP_FLAG_ALLOW_BYPASS);
+	if (ret)
+		goto cleanup;
+
+	drm_colorop_set_next_property(ops[i - 1], ops[i]);
+
 	list->name = kasprintf(GFP_KERNEL, "Color Pipeline %d", ops[0]->base.id);
 
 	return 0;
diff --git a/drivers/gpu/drm/vkms/vkms_composer.c b/drivers/gpu/drm/vkms/vkms_composer.c
index 51ac2ae75cf0..b94c51264c64 100644
--- a/drivers/gpu/drm/vkms/vkms_composer.c
+++ b/drivers/gpu/drm/vkms/vkms_composer.c
@@ -365,6 +365,17 @@ VISIBLE_IF_KUNIT void apply_3dlut_to_pixel(struct pixel_argb_s32 *pixel,
 }
 EXPORT_SYMBOL_IF_KUNIT(apply_3dlut_to_pixel);
 
+VISIBLE_IF_KUNIT void apply_multiplier_to_pixel(struct pixel_argb_s32 *pixel,
+						u64 multiplier)
+{
+	s64 gain = drm_sm2fixp(multiplier);
+
+	pixel->r = drm_fixp2int_round(drm_fixp_mul(drm_int2fixp(pixel->r), gain));
+	pixel->g = drm_fixp2int_round(drm_fixp_mul(drm_int2fixp(pixel->g), gain));
+	pixel->b = drm_fixp2int_round(drm_fixp_mul(drm_int2fixp(pixel->b), gain));
+}
+EXPORT_SYMBOL_IF_KUNIT(apply_multiplier_to_pixel);
+
 
 static void apply_lut(const struct vkms_crtc_state *crtc_state, struct line_buffer *output_buffer)
 {
@@ -489,6 +500,9 @@ static void apply_colorop(struct pixel_argb_s32 *pixel,
 	case DRM_COLOROP_3D_LUT:
 		apply_3d_lut(pixel, state);
 		break;
+	case DRM_COLOROP_MULTIPLIER:
+		apply_multiplier_to_pixel(pixel, state->multiplier);
+		break;
 	case DRM_COLOROP_FIXED_MATRIX:
 		break;
 	default:
diff --git a/drivers/gpu/drm/vkms/vkms_composer.h b/drivers/gpu/drm/vkms/vkms_composer.h
index 28323df662a4..5546ee864504 100644
--- a/drivers/gpu/drm/vkms/vkms_composer.h
+++ b/drivers/gpu/drm/vkms/vkms_composer.h
@@ -26,6 +26,7 @@ u16 apply_lut32_to_channel_value(const struct drm_color_lut32 *lut, u32 lut_size
 				 u16 channel_value, enum lut_channel channel);
 void apply_3dlut_to_pixel(struct pixel_argb_s32 *pixel,
 			  const struct drm_color_lut32 *lut, u32 size);
+void apply_multiplier_to_pixel(struct pixel_argb_s32 *pixel, u64 multiplier);
 void apply_3x4_matrix(struct pixel_argb_s32 *pixel, const struct drm_color_ctm_3x4 *matrix);
 #endif
 

-- 
2.56.1

