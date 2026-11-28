Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AAAC606A31C
	for <dri-devel@archiver.kernel.org>; Sat, 28 Nov 2026 18:20:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e4HTX7HP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 94F1810EAE9;
	Sat, 28 Nov 2026 18:20:44 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C9E9A10E4DF
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 18:20:38 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bb72b44a97so78051215e9.0
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 10:20:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795890037; x=1796494837; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OX/ogoA/Poa1YXYy+DQ2lGJp7WvqKOjJFO4iIIBZCE0=;
 b=e4HTX7HPDFmmEVDD2YJcdbB2hZHmFwgiJRUi11OXGhK+SA7kAucXLP4Pz2no60JM7m
 iHwHaBbhlQWSe3y68Ub9F6N5PdLmjSdCmE9kUI4I2NAa2T0aeZcGZCTf5qZ2RDqN0//D
 t8eY2pa85/XiL4bBKFOORfzhMSLm2YlAMTm9UshmaRxeNoqI+hl2Zhw35j4cAJYgI0ZN
 czfsMufEgXzHchRf2N9Zjmrv0uyXBKFyPnbHnhQoWYtkExzYKaRUSRPqN2jgArlX1eaw
 LCf3WWVdgtJFiVTtZIEs1uvK5Pxtgk3QOj2yEYl207DnXpyhlFd2otMcBVTWXCucuMK8
 DVdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795890037; x=1796494837;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OX/ogoA/Poa1YXYy+DQ2lGJp7WvqKOjJFO4iIIBZCE0=;
 b=rDWgBsbIutN/rn57gPP0ERQwPbZoXSr2Z7vOjQPUi4HNQoOZSba7MF9eOzUPrP8H+7
 J9MnGH4Edv0dWX2u+3IeKznZ6RYm8STuzt549O0CCAGVlTlzR4vtteFj4Y3H6DQYQTwe
 flLvgymGeQYIy6kHcJEcy8AMrOPXl4RehgFdzxsM0wl0D8oBdMlq3zLLmaLmS0YEFae7
 lqdrLeu+7nIMtjlVICsLjZeBnIgY/QGuysX6kEauVO1mXRyjAg3fXQdNJETpsozAj5uH
 5aNyLsUlVZuKFU9JXgnewHRP+colJnRt4TWKIezXOxsINF7oic3c5ssLG+4xuqPGPLXJ
 u4KA==
X-Gm-Message-State: APuU4Z8TZCC5NhMDURWL3mU9cf257gXNRszaB0CrKywhhAnExiUQMlol
 exefwEKgCJIPEiKY53ug6OuySit7jTRyAGJ6KfTNgn87A1ksCKYudLy4aKRk3cI4TpnhHkFA
X-Gm-Gg: AZFdTZe8SRL3gZ7M5T8XGg0ioYbpEbyMlRxPJDe6fnXSOpbckmHurAT8qcSdkSzrmyC
 6WsozImMY2CrZ66jvjO8WEvGpUy8c24VJpj0e9qlDQIRb9YTP8do0ZFa4BtKiz6uOV+tTajL9+p
 SLouK6H1ySHcHN9whhAIs2nIuYk+LzkTMnQRww8mvsjrizIb4zwj7RV40uB2NsjyA/uZWGdocMf
 fZfz/tE6wqvv5NjLQLTyg8Gy/TwO08FYZdioAMMLRGopk5A5jX5IchBVEl7PZR4aayv4wjtTgMN
 4ktF+7CfA1UL7GBk98zCsbUmAsybl2ubtjermVFgAJ84FxG9ffbOelnltXN0Hru+a+e3WHpmQQq
 RXW+9cz+vjJDy/BUWsAP1AefIVOwXEH/Js78MPb8U2yghz2/vmANy1RwsNcustjKCHzhNFi6gxO
 K9xYFyN1nlCsIBQQAcZ4oNj3Ip2xun7wDrRQgTTfnJNLXHW26ZCRgSmAHZ21l8ca+pzdQHCKj35
 srHibFIyIrKhyRr0MT8C5v9F7Niz30+jqzcASXzlvx3SHwKER4Oy52/nUdJsI3FZ9Oahg4zG4ck
 eSW7jNAI2Yo31IpLHqdxY0iR/PD5xaFfCqaDHI1c5GHT0HFD+M/v+aAgYOo=
X-Received: by 2002:a05:600c:c8c:b0:4b7:6942:39bd with SMTP id
 5b1f17b1804b1-4bb88820e06mr571907565e9.26.1795890037134; 
 Sat, 28 Nov 2026 10:20:37 -0800 (PST)
Received: from [10.56.169.198] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853b2437sm1101005055e9.13.2026.11.28.10.20.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 10:20:36 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Sat, 28 Nov 2026 19:19:44 +0100
Subject: [PATCH v2 6/7] drm/vkms: add a multiplier colorop
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-colorop-v2-6-6e76c66cf1eb@gmail.com>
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
index 9ffc6e354206..94f419658073 100644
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
index 671c16854a49..6aef2a6faf09 100644
--- a/drivers/gpu/drm/vkms/vkms_composer.c
+++ b/drivers/gpu/drm/vkms/vkms_composer.c
@@ -378,6 +378,17 @@ VISIBLE_IF_KUNIT void apply_3dlut_to_pixel(struct pixel_argb_s32 *pixel,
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
@@ -502,6 +513,9 @@ static void apply_colorop(struct pixel_argb_s32 *pixel,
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

