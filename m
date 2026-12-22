Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6227E606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hipaxzTN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C5D2810E657;
	Tue, 22 Dec 2026 14:58:23 +0000 (UTC)
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com
 [209.85.219.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 36ABA10E350
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:58:16 +0000 (UTC)
Received: by mail-qv1-f43.google.com with SMTP id
 6a1803df08f44-924824cbf5eso12830486d6.0
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 06:58:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797951495; x=1798556295; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MOi6xWCQKttnu6OCcsm8ERxWm7nyDTyFZjZ6i71zaKE=;
 b=hipaxzTNydaHBUWLpvIUBX6dLK3AZBQffISBjdObGt/r+jfJycjOpp0IOfvcOCbaub
 MhH9bhu5+JkDmapTcn3OLFMx8C102fveVnrUinSyKuXnUmnsNygIxVVvGGVV821T33AH
 jfW/nL3FwJKRveKkISDmowM/kzljO+sYIjcEGvPEpV7egV4ZqH3D8xPvacudTNmQ+pqA
 6YAPvLn+8vvI/yODMSPiJougBrUgXvqaBDyKNe+s3eeTwCTMLBoiij8TMYgjimMvddb2
 VICWxgOLm/hclA199CmwmkAChM3W+98u6fov+F3DLrOyVxotcHZpnT2tOK2gfYHF49Lv
 DlpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797951495; x=1798556295;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=MOi6xWCQKttnu6OCcsm8ERxWm7nyDTyFZjZ6i71zaKE=;
 b=SwmB55lRROu7kYVClJA0QoWIyix2y1VmJkYCVLvBAhCOhZ+VYD/SZlcZA2qgXfDUqX
 LwgbSrLr2dTc3YSZ72OBLbGKN+rqJ+nXc/BSnOFMFVOlS0ef+nwt+CaIYBkeIHB7KsPq
 Baqxr42H0dGZt4Q/hNmVbC2w48dehKsjEMyKo27j2tpr7fDzrh6L9EEx1aDVY7VgoR4G
 nCvflSIyPB4G9Rb5q7QZsXcIqniEZfaBXz380kWP02rS3kiK4sBEIOTszR7J89NyJB7N
 Bg4oa6+fBgQwdDF7mZWviXuPb9tvo/TDmEJBv5cpFkb4z7rP1HHJgO8qu7MzgLnC8u8K
 sZCQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHxMykRe5PD+uV6xz7RVs9iejUdDftHGhFE5k0TGj+mNbYa8DR+XSl9q+dvyeT8u9XbK6lzXOhJTU8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGwOjcqff8Cg01S3XE6RLqk9SvIlF4s7f8rX/jb1TTYh88TiP+r
 mQLmVk7pVtV+5hJFw1R7GGEbbDlQ0GJQmRoko02w1O47Gxv9RcDpoTdQ
X-Gm-Gg: AZFdTZd0v/T63/tnjmfvc6dKoTjYoJkwDSG01HMztjCgdAbNPoaZfc2mh5zLASYQ7Bf
 s8KMztZq0kAFtYvqMZa46bv51BPrNysO1OzeIy++2CNgSHN7NWjQvyhj93HIYqmbZamZVTAsMIr
 DjSD0QTAxd4NAzk1i9i+lNXmRAezEJnWvW3PUNHdu5GVuUcz5HiTg5MGpkhIjP2MRUoHTgMQ92q
 XNAQ/nwXztx+kVtyqcbmoWKiXOdcDw07LmihYqBkYJHD9CH2lJPDyDJpuZIZVrqgV/ESLAbx4fm
 +lGndnCLHeNuUw8uQgcb6ie4LB/fiQAqqli+pCdTmvTYRXErLXFMKIaMFRBBuId9f/cxr3KMIyQ
 dW6HK3xWbvzLmRUkmazfWhfF/xXmagAodCQoDvlywkmZje8NyP8Zlui5kCJZR65Ypx2PCdQ+d3D
 r5TxHdvMhhO9Bo0jBjhKLes0ND/Mv+m0d7Lh3rHu5e8z0KIIOt2ds22spFwx7ink9QA9zFo8Fk3
 thmJXbhMgHcGtL/27JT0tARIh2C0EBzYF1LA4Y2DmDRP3lvmNN779OERlv1fS1xqM/o6s3jTlxF
 c+qqQ8ApIN2Ic/jNr+vZf6lwr1FrRHzoNQgyghaD/o4sJjEudN6T0TbVJZnpuf2IKN0qGX8XiBJ
 JYMDZ4HJyRux4tpM0oUG0FxODWO2V
X-Received: by 2002:a05:6214:301e:b0:924:925d:90cb with SMTP id
 6a1803df08f44-9249fdc7f11mr39352066d6.13.1797951495020; 
 Tue, 22 Dec 2026 06:58:15 -0800 (PST)
Received: from holowork.tail3176d.ts.net ([71.104.86.121])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9246ef4244asm83032346d6.41.2026.12.22.06.58.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 06:58:14 -0800 (PST)
From: Fabio Piparo <holofermes@gmail.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Amit Barzilai <amit.barzilai22@gmail.com>,
 Mario Limonciello <mario.limonciello@amd.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Fabio Piparo <holofermes@gmail.com>
Subject: [PATCH v2 1/2] drm/ssd130x: Move init and set_contrast callbacks to
 ssd130x_deviceinfo
Date: Tue, 22 Dec 2026 09:54:59 -0500
Message-ID: <20261222145500.513462-2-holofermes@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222145500.513462-1-holofermes@gmail.com>
References: <20261222145500.513462-1-holofermes@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add .init and .set_contrast function pointers to struct ssd130x_deviceinfo
and wire every existing variant to its init and contrast helpers.

This removes the per-family encoder enable and backlight update wrappers
and allows controllers in the same family to provide their own init
sequence and contrast command.

Signed-off-by: Fabio Piparo <holofermes@gmail.com>
---
 drivers/gpu/drm/solomon/ssd130x.c | 325 ++++++++++--------------------
 drivers/gpu/drm/solomon/ssd130x.h |   5 +
 2 files changed, 115 insertions(+), 215 deletions(-)

diff --git a/drivers/gpu/drm/solomon/ssd130x.c b/drivers/gpu/drm/solomon/ssd130x.c
index a6dbefb37b2..c430146f05c 100644
--- a/drivers/gpu/drm/solomon/ssd130x.c
+++ b/drivers/gpu/drm/solomon/ssd130x.c
@@ -184,82 +184,6 @@
 
 #define MAX_CONTRAST 255
 
-const struct ssd130x_deviceinfo ssd130x_variants[] = {
-	[SH1106_ID] = {
-		.default_vcomh = 0x40,
-		.default_dclk_div = 1,
-		.default_dclk_frq = 5,
-		.default_width = 132,
-		.default_height = 64,
-		.page_mode_only = 1,
-		.family_id = SSD130X_FAMILY,
-	},
-	[SSD1305_ID] = {
-		.default_vcomh = 0x34,
-		.default_dclk_div = 1,
-		.default_dclk_frq = 7,
-		.default_width = 132,
-		.default_height = 64,
-		.family_id = SSD130X_FAMILY,
-	},
-	[SSD1306_ID] = {
-		.default_vcomh = 0x20,
-		.default_dclk_div = 1,
-		.default_dclk_frq = 8,
-		.need_chargepump = 1,
-		.default_width = 128,
-		.default_height = 64,
-		.family_id = SSD130X_FAMILY,
-	},
-	[SSD1307_ID] = {
-		.default_vcomh = 0x20,
-		.default_dclk_div = 2,
-		.default_dclk_frq = 12,
-		.need_pwm = 1,
-		.default_width = 128,
-		.default_height = 39,
-		.family_id = SSD130X_FAMILY,
-	},
-	[SSD1309_ID] = {
-		.default_vcomh = 0x34,
-		.default_dclk_div = 1,
-		.default_dclk_frq = 10,
-		.default_width = 128,
-		.default_height = 64,
-		.family_id = SSD130X_FAMILY,
-	},
-	/* ssd132x family */
-	[SSD1322_ID] = {
-		.default_width = 480,
-		.default_height = 128,
-		.family_id = SSD132X_FAMILY,
-	},
-	[SSD1325_ID] = {
-		.default_width = 128,
-		.default_height = 80,
-		.family_id = SSD132X_FAMILY,
-	},
-	[SSD1327_ID] = {
-		.default_width = 128,
-		.default_height = 128,
-		.family_id = SSD132X_FAMILY,
-	},
-	/* ssd133x family */
-	[SSD1331_ID] = {
-		.default_width = 96,
-		.default_height = 64,
-		.family_id = SSD133X_FAMILY,
-	},
-	/* ssd135x family */
-	[SSD1351_ID] = {
-		.default_width = 128,
-		.default_height = 128,
-		.family_id = SSD135X_FAMILY,
-		.cmd_params_are_data = true,
-	},
-};
-EXPORT_SYMBOL_NS_GPL(ssd130x_variants, "DRM_SSD130X");
-
 struct ssd130x_crtc_state {
 	struct drm_crtc_state base;
 	/* Buffer to store pixels in HW format and written to the panel */
@@ -655,6 +579,11 @@ static int ssd132x_init(struct ssd130x_device *ssd130x)
 	return ssd130x_run_cmd_seq(ssd130x, cmds);
 }
 
+static int ssd130x_set_contrast(struct ssd130x_device *ssd130x, u32 brightness)
+{
+	return ssd130x_write_cmd(ssd130x, 2, SSD13XX_CONTRAST, brightness);
+}
+
 /* Scale a channel's white-balance calibration contrast by the requested brightness */
 static u8 ssd130x_scale_contrast(u8 calibration, u32 brightness)
 {
@@ -774,6 +703,102 @@ static int ssd135x_init(struct ssd130x_device *ssd130x)
 	return ssd135x_set_contrast(ssd130x, ssd130x->contrast);
 }
 
+const struct ssd130x_deviceinfo ssd130x_variants[] = {
+	[SH1106_ID] = {
+		.default_vcomh = 0x40,
+		.default_dclk_div = 1,
+		.default_dclk_frq = 5,
+		.default_width = 132,
+		.default_height = 64,
+		.page_mode_only = 1,
+		.family_id = SSD130X_FAMILY,
+		.init = ssd130x_init,
+		.set_contrast = ssd130x_set_contrast,
+	},
+	[SSD1305_ID] = {
+		.default_vcomh = 0x34,
+		.default_dclk_div = 1,
+		.default_dclk_frq = 7,
+		.default_width = 132,
+		.default_height = 64,
+		.family_id = SSD130X_FAMILY,
+		.init = ssd130x_init,
+		.set_contrast = ssd130x_set_contrast,
+	},
+	[SSD1306_ID] = {
+		.default_vcomh = 0x20,
+		.default_dclk_div = 1,
+		.default_dclk_frq = 8,
+		.need_chargepump = 1,
+		.default_width = 128,
+		.default_height = 64,
+		.family_id = SSD130X_FAMILY,
+		.init = ssd130x_init,
+		.set_contrast = ssd130x_set_contrast,
+	},
+	[SSD1307_ID] = {
+		.default_vcomh = 0x20,
+		.default_dclk_div = 2,
+		.default_dclk_frq = 12,
+		.need_pwm = 1,
+		.default_width = 128,
+		.default_height = 39,
+		.family_id = SSD130X_FAMILY,
+		.init = ssd130x_init,
+		.set_contrast = ssd130x_set_contrast,
+	},
+	[SSD1309_ID] = {
+		.default_vcomh = 0x34,
+		.default_dclk_div = 1,
+		.default_dclk_frq = 10,
+		.default_width = 128,
+		.default_height = 64,
+		.family_id = SSD130X_FAMILY,
+		.init = ssd130x_init,
+		.set_contrast = ssd130x_set_contrast,
+	},
+	/* ssd132x family */
+	[SSD1322_ID] = {
+		.default_width = 480,
+		.default_height = 128,
+		.family_id = SSD132X_FAMILY,
+		.init = ssd132x_init,
+		.set_contrast = ssd130x_set_contrast,
+	},
+	[SSD1325_ID] = {
+		.default_width = 128,
+		.default_height = 80,
+		.family_id = SSD132X_FAMILY,
+		.init = ssd132x_init,
+		.set_contrast = ssd130x_set_contrast,
+	},
+	[SSD1327_ID] = {
+		.default_width = 128,
+		.default_height = 128,
+		.family_id = SSD132X_FAMILY,
+		.init = ssd132x_init,
+		.set_contrast = ssd130x_set_contrast,
+	},
+	/* ssd133x family */
+	[SSD1331_ID] = {
+		.default_width = 96,
+		.default_height = 64,
+		.family_id = SSD133X_FAMILY,
+		.init = ssd133x_init,
+		.set_contrast = ssd133x_set_contrast,
+	},
+	/* ssd135x family */
+	[SSD1351_ID] = {
+		.default_width = 128,
+		.default_height = 128,
+		.family_id = SSD135X_FAMILY,
+		.cmd_params_are_data = true,
+		.init = ssd135x_init,
+		.set_contrast = ssd135x_set_contrast,
+	},
+};
+EXPORT_SYMBOL_NS_GPL(ssd130x_variants, "DRM_SSD130X");
+
 static int ssd130x_update_rect(struct ssd130x_device *ssd130x,
 			       struct drm_rect *rect, u8 *buf,
 			       u8 *data_array)
@@ -1844,83 +1869,7 @@ static void ssd130x_encoder_atomic_enable(struct drm_encoder *encoder,
 	if (ret)
 		return;
 
-	ret = ssd130x_init(ssd130x);
-	if (ret)
-		goto power_off;
-
-	ssd130x_write_cmd(ssd130x, 1, SSD13XX_DISPLAY_ON);
-
-	backlight_enable(ssd130x->bl_dev);
-
-	return;
-
-power_off:
-	ssd130x_power_off(ssd130x);
-	return;
-}
-
-static void ssd132x_encoder_atomic_enable(struct drm_encoder *encoder,
-					  struct drm_atomic_commit *state)
-{
-	struct drm_device *drm = encoder->dev;
-	struct ssd130x_device *ssd130x = drm_to_ssd130x(drm);
-	int ret;
-
-	ret = ssd130x_power_on(ssd130x);
-	if (ret)
-		return;
-
-	ret = ssd132x_init(ssd130x);
-	if (ret)
-		goto power_off;
-
-	ssd130x_write_cmd(ssd130x, 1, SSD13XX_DISPLAY_ON);
-
-	backlight_enable(ssd130x->bl_dev);
-
-	return;
-
-power_off:
-	ssd130x_power_off(ssd130x);
-}
-
-static void ssd133x_encoder_atomic_enable(struct drm_encoder *encoder,
-					  struct drm_atomic_commit *state)
-{
-	struct drm_device *drm = encoder->dev;
-	struct ssd130x_device *ssd130x = drm_to_ssd130x(drm);
-	int ret;
-
-	ret = ssd130x_power_on(ssd130x);
-	if (ret)
-		return;
-
-	ret = ssd133x_init(ssd130x);
-	if (ret)
-		goto power_off;
-
-	ssd130x_write_cmd(ssd130x, 1, SSD13XX_DISPLAY_ON);
-
-	backlight_enable(ssd130x->bl_dev);
-
-	return;
-
-power_off:
-	ssd130x_power_off(ssd130x);
-}
-
-static void ssd135x_encoder_atomic_enable(struct drm_encoder *encoder,
-					  struct drm_atomic_commit *state)
-{
-	struct drm_device *drm = encoder->dev;
-	struct ssd130x_device *ssd130x = drm_to_ssd130x(drm);
-	int ret;
-
-	ret = ssd130x_power_on(ssd130x);
-	if (ret)
-		return;
-
-	ret = ssd135x_init(ssd130x);
+	ret = ssd130x->device_info->init(ssd130x);
 	if (ret)
 		goto power_off;
 
@@ -1947,23 +1896,9 @@ static void ssd130x_encoder_atomic_disable(struct drm_encoder *encoder,
 	ssd130x_power_off(ssd130x);
 }
 
-static const struct drm_encoder_helper_funcs ssd130x_encoder_helper_funcs[] = {
-	[SSD130X_FAMILY] = {
-		.atomic_enable = ssd130x_encoder_atomic_enable,
-		.atomic_disable = ssd130x_encoder_atomic_disable,
-	},
-	[SSD132X_FAMILY] = {
-		.atomic_enable = ssd132x_encoder_atomic_enable,
-		.atomic_disable = ssd130x_encoder_atomic_disable,
-	},
-	[SSD133X_FAMILY] = {
-		.atomic_enable = ssd133x_encoder_atomic_enable,
-		.atomic_disable = ssd130x_encoder_atomic_disable,
-	},
-	[SSD135X_FAMILY] = {
-		.atomic_enable = ssd135x_encoder_atomic_enable,
-		.atomic_disable = ssd130x_encoder_atomic_disable,
-	},
+static const struct drm_encoder_helper_funcs ssd130x_encoder_helper_funcs = {
+	.atomic_enable = ssd130x_encoder_atomic_enable,
+	.atomic_disable = ssd130x_encoder_atomic_disable,
 };
 
 static const struct drm_encoder_funcs ssd130x_encoder_funcs = {
@@ -2013,55 +1948,16 @@ static const struct drm_driver ssd130x_drm_driver = {
 };
 
 static int ssd130x_update_bl(struct backlight_device *bdev)
-{
-	struct ssd130x_device *ssd130x = bl_get_data(bdev);
-	int brightness = backlight_get_brightness(bdev);
-	int ret;
-
-	ssd130x->contrast = brightness;
-
-	ret = ssd130x_write_cmd(ssd130x, 1, SSD13XX_CONTRAST);
-	if (ret < 0)
-		return ret;
-
-	ret = ssd130x_write_cmd(ssd130x, 1, ssd130x->contrast);
-	if (ret < 0)
-		return ret;
-
-	return 0;
-}
-
-static int ssd133x_update_bl(struct backlight_device *bdev)
 {
 	struct ssd130x_device *ssd130x = bl_get_data(bdev);
 
 	ssd130x->contrast = backlight_get_brightness(bdev);
 
-	return ssd133x_set_contrast(ssd130x, ssd130x->contrast);
+	return ssd130x->device_info->set_contrast(ssd130x, ssd130x->contrast);
 }
 
-static int ssd135x_update_bl(struct backlight_device *bdev)
-{
-	struct ssd130x_device *ssd130x = bl_get_data(bdev);
-
-	ssd130x->contrast = backlight_get_brightness(bdev);
-
-	return ssd135x_set_contrast(ssd130x, ssd130x->contrast);
-}
-
-static const struct backlight_ops ssd130xfb_bl_ops[] = {
-	[SSD130X_FAMILY] = {
-		.update_status	= ssd130x_update_bl,
-	},
-	[SSD132X_FAMILY] = {
-		.update_status	= ssd130x_update_bl,
-	},
-	[SSD133X_FAMILY] = {
-		.update_status	= ssd133x_update_bl,
-	},
-	[SSD135X_FAMILY] = {
-		.update_status	= ssd135x_update_bl,
-	},
+static const struct backlight_ops ssd130xfb_bl_ops = {
+	.update_status	= ssd130x_update_bl,
 };
 
 static void ssd130x_parse_properties(struct ssd130x_device *ssd130x)
@@ -2195,7 +2091,7 @@ static int ssd130x_init_modeset(struct ssd130x_device *ssd130x)
 		return ret;
 	}
 
-	drm_encoder_helper_add(encoder, &ssd130x_encoder_helper_funcs[family_id]);
+	drm_encoder_helper_add(encoder, &ssd130x_encoder_helper_funcs);
 
 	encoder->possible_crtcs = drm_crtc_mask(crtc);
 
@@ -2266,8 +2162,7 @@ struct ssd130x_device *ssd130x_probe(struct device *dev, struct regmap *regmap)
 		return ERR_PTR(ret);
 
 	bl = devm_backlight_device_register(dev, dev_name(dev), dev, ssd130x,
-					    &ssd130xfb_bl_ops[ssd130x->device_info->family_id],
-					    NULL);
+					    &ssd130xfb_bl_ops, NULL);
 	if (IS_ERR(bl))
 		return ERR_PTR(dev_err_probe(dev, PTR_ERR(bl),
 					     "Unable to register backlight device\n"));
diff --git a/drivers/gpu/drm/solomon/ssd130x.h b/drivers/gpu/drm/solomon/ssd130x.h
index fd81262f2ce..c0d2397dd4e 100644
--- a/drivers/gpu/drm/solomon/ssd130x.h
+++ b/drivers/gpu/drm/solomon/ssd130x.h
@@ -48,6 +48,8 @@ enum ssd130x_variants {
 	NR_SSD130X_VARIANTS
 };
 
+struct ssd130x_device;
+
 struct ssd130x_deviceinfo {
 	u32 default_vcomh;
 	u32 default_dclk_div;
@@ -64,6 +66,9 @@ struct ssd130x_deviceinfo {
 	bool cmd_params_are_data;
 
 	enum ssd130x_family_ids family_id;
+
+	int (*init)(struct ssd130x_device *ssd130x);
+	int (*set_contrast)(struct ssd130x_device *ssd130x, u32 brightness);
 };
 
 struct ssd130x_device {
-- 
2.53.0

