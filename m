Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E0C0606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L8ylM3YU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B763D1135A0;
	Fri, 18 Dec 2026 10:52:26 +0000 (UTC)
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com
 [209.85.221.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 46E2C113598
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:52:16 +0000 (UTC)
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4ed3146c1c5so408187f8f.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 02:52:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797591135; x=1798195935; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=cLHrxF0K5CQGIEVfR/1SSUvCvyg6s6qRM+2CobOs8xk=;
 b=L8ylM3YUeqO5TIycG4osppgFZG8enVhgkPeJpNIqnl6DwHgsae6nCUO+OiEkwbX8PG
 PiD5//AYIfLXhh15C4tpkCmfiMj582dytQIFTu05VwJjdpkWqQ7GkU6LGda3ifCTkVhM
 PRiwDVJ5keBT0Rdl8T2PCV4x+sFlfzGO5CwW3il/6A1VKxsE+xiPwJ/8kHSFnoWw+p+J
 gX/CQ4+S4BWhbTOtzOel2TtcpSySDiMk1l1rkSFEgRM7UPlPPAz+e6AihIPETdBucLRO
 /b6xv6Cjutikp2gX+J2P2o72XFGSmRBe3/qcR6piHc8CUjYX6D/9ks9O3BupUfH8Jco3
 LtJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797591135; x=1798195935;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cLHrxF0K5CQGIEVfR/1SSUvCvyg6s6qRM+2CobOs8xk=;
 b=d2Nogy6PkAZARck0eqP8IjjDH3zsRCngg/JKDPEwHKvsNt8aPGeq9leWABUYGLlcTx
 cskGbcbNb+QrpmqgEJmBo4/kVq7AVK1VZ5Ij5RQ6SpU0JMWIcwtVggrh5hf3I56Mku5v
 4xC1zhhzcXXTBUX/APYbbPE7lVYtGlf+jzV2mMeZoRFWTVHBOW/CyW/4C4r/pHKG6FHO
 GD4eLSKkKm/9qre+qbPIIQXXPDbtynUADEG9VvqP9WzOXQncHOV83hFLNI+9YfcjeWRs
 4YN2LZDKLqytEkYpERYBUjT1GGgQ5qvTKxmwuKzENSDvn6G3mLAxjSsU2EM+WdEXFLYs
 8M7w==
X-Forwarded-Encrypted: i=1;
 AL+hErEpee7fyBpNGl7j6/N4GMw0i5j8IbIHqmRrNwMa74pMmXKdquZVd3/KP1/brB/kqYVPeOUCuOTi42E=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGB22yoGAA+XPIdlmrKiQerWTYbv7rsj/sOSb53ft6R4YevpieC
 eL+Da+vvM+2nPbWkLMixi+Bq2eCwpD1yM/016opaK0ZwYptbRYCeaKA6
X-Gm-Gg: AZFdTZdlBGgnKosFoR+TS7Xn2b3eAXnrPZraSiTYOeAqDwMNCZYsk6/iD83CcJQtpVN
 pARBQgSfLvq74Zygs8Xm+EBvNYbrCMXbv3c65T6Mq26V9OyPIZrq6IufqSLgzkzz/GITSBhyfJb
 eGqx18iUBKUtGtGNil/K6JzWlzVZDmpw/c+JtDsOQclrl6vj+dHwVCY2gEGwNwhqJyfWd4j0an5
 Mbt3EHoQ/xNJRxTF9aqXX/b/B3WkMuccsG7JcfqKATv0R9eNoefZdqVTDUMBdKl1fe/745ECDN1
 5RRYogEZYv7RC5gFvTSXM8/Zdb0ouKcv2XVdmtZcXRS83hXCBiVW1tl+ttf1cm0xwovN/zyGb7l
 FRFmErlmIO2EEaZwEPj3k4n9asWpcIpKFa1NzmOXZiV9JTCqyNliavmMcwtaSXVMlPIt5tqKrjb
 XQzqV1LYZVA/fvtBwFz1tZyNfQBe6D68KtZQkLjpHA08jWNdY84lIWlRnonDnK7fObu4ZaPaRZd
 NxHsNvN+idhawHXPc41aN88PMPnFMxcgrYWYuE8xZDNP5irNsw1VtQSMJFz7+Q4keJ6TaK6FN/u
 4wazMbpaBS/3S2+qY/qPolhT09CJ58e63rXAfcm8tYadShCcMHJB/zyQC390gg6OF3pIQhR+lsz
 E7A==
X-Received: by 2002:a05:6000:1863:b0:4ed:ebf6:5d38 with SMTP id
 ffacd0b85a97d-4edebf65dd9mr1123402f8f.1.1797591134559; 
 Fri, 18 Dec 2026 02:52:14 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5d4cdsm18174524f8f.31.2026.12.18.02.52.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 02:52:14 -0800 (PST)
From: =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Ard Biesheuvel <ardb@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Helge Deller <deller@gmx.de>,
 Peter Jones <pjones@redhat.com>
Cc: Francesco Valla <francesco@valla.it>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Mario Limonciello <mario.limonciello@amd.com>,
 Javier Martinez Canillas <javierm@redhat.com>,
 Jocelyn Falempe <jfalempe@redhat.com>, Sam Ravnborg <sam@ravnborg.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, dri-devel@lists.freedesktop.org,
 linux-efi@vger.kernel.org, linux-fbdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-embedded@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v8 6/6] drm/client: splash: pick the image source in one place
Date: Fri, 18 Dec 2026 11:52:00 +0100
Message-Id: <20261218105200.1179158-7-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261218105200.1179158-1-maximpedraza@gmail.com>
References: <20261218105200.1179158-1-maximpedraza@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

The client chooses between two sources with a boolean: the BGRT if the
firmware left one, otherwise the BMP loaded as firmware. A third one is
coming, and with it an order of preference that a boolean cannot hold.

Name the source in use with an enum, picked once by
drm_splash_pick_source(), and have drm_splash_image_load() switch on
it. No functional change.

v7:
- DRM_SPLASH_SRC_FW for DRM_SPLASH_SRC_BMP: the BGRT is a BMP too

Suggested-by: Thomas Zimmermann <tzimmermann@suse.de>
Signed-off-by: Màxim Pedraza Padilla <maximpedraza@gmail.com>
---
 drivers/gpu/drm/clients/drm_splash.c | 46 ++++++++++++++++++++++------
 1 file changed, 37 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/clients/drm_splash.c b/drivers/gpu/drm/clients/drm_splash.c
index e90e441c820f..44546c969d1f 100644
--- a/drivers/gpu/drm/clients/drm_splash.c
+++ b/drivers/gpu/drm/clients/drm_splash.c
@@ -39,6 +39,16 @@
  * a static image.
  */
 
+/*
+ * Where the image comes from. drm_splash_pick_source() sets the order of
+ * preference; NONE is zero, so that a new splash starts without a source.
+ */
+enum drm_splash_source {
+	DRM_SPLASH_SRC_NONE,
+	DRM_SPLASH_SRC_BGRT,
+	DRM_SPLASH_SRC_FW,
+};
+
 struct drm_splash_scanout {
 	int id;
 	/* Modesets scanning this buffer out, by position in the list */
@@ -93,7 +103,7 @@ struct drm_splash {
 	const struct firmware *fw;
 	void *map_data;
 
-	bool use_bgrt;
+	enum drm_splash_source src;
 };
 
 static struct drm_splash *client_to_drm_splash(struct drm_client_dev *client)
@@ -441,7 +451,7 @@ static int drm_splash_bmp_to_scanout(struct drm_splash *splash,
 		return -EINVAL;
 	}
 
-	if (splash->use_bgrt) {
+	if (splash->src == DRM_SPLASH_SRC_BGRT) {
 		x_pad = efi_bgrt_image_offset_x();
 		y_pad = efi_bgrt_image_offset_y();
 
@@ -511,13 +521,31 @@ static int drm_splash_bmp_to_scanout(struct drm_splash *splash,
 static int drm_splash_image_load(struct drm_splash *splash, const u8 **img_data,
 				 size_t *img_data_len)
 {
-	if (splash->use_bgrt)
+	switch (splash->src) {
+	case DRM_SPLASH_SRC_BGRT:
 		return drm_splash_bgrt_load(splash, img_data, img_data_len);
+	case DRM_SPLASH_SRC_FW:
+		return drm_splash_fw_load(splash, img_data, img_data_len);
+	case DRM_SPLASH_SRC_NONE:
+		break;
+	}
 
-	if (!IS_ENABLED(CONFIG_DRM_CLIENT_SPLASH_SRC_FW))
-		return -ENOENT;
+	return -ENOENT;
+}
+
+/*
+ * Pick the one source the image will come from: the BGRT is whatever the
+ * firmware shows, and the BMP loaded as firmware is the fallback. With
+ * neither, only the background colour is drawn.
+ */
+static enum drm_splash_source drm_splash_pick_source(struct drm_splash *splash)
+{
+	if (drm_splash_bgrt_available(splash))
+		return DRM_SPLASH_SRC_BGRT;
+	if (IS_ENABLED(CONFIG_DRM_CLIENT_SPLASH_SRC_FW))
+		return DRM_SPLASH_SRC_FW;
 
-	return drm_splash_fw_load(splash, img_data, img_data_len);
+	return DRM_SPLASH_SRC_NONE;
 }
 
 /* At unregister, once nothing else can use the image */
@@ -872,10 +900,10 @@ static void drm_splash_rebuild(struct drm_splash *splash)
 
 	if (!splash->source_picked) {
 		splash->source_picked = true;
-		splash->use_bgrt = drm_splash_bgrt_available(splash);
+		splash->src = drm_splash_pick_source(splash);
 
-		/* If no other image has been loaded, try to load a BMP as firmware */
-		if (IS_ENABLED(CONFIG_DRM_CLIENT_SPLASH_SRC_FW) && !splash->use_bgrt) {
+		/* The BMP loaded as firmware is the only source that arrives later */
+		if (splash->src == DRM_SPLASH_SRC_FW) {
 			ret = drm_splash_fw_request(splash);
 			splash->fw_requested = !ret;
 			if (ret)
-- 
2.39.5

