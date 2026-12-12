Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7583606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 12:31:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=He4JeLmH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 31D4110E861;
	Sat, 12 Dec 2026 12:31:39 +0000 (UTC)
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com
 [209.85.215.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B499A10E417
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 12:31:32 +0000 (UTC)
Received: by mail-pg1-f179.google.com with SMTP id
 41be03b00d2f7-ce1991bec28so722596a12.1
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 04:31:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797078692; x=1797683492; darn=lists.freedesktop.org;
 h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5pZcs+NHUF4kyRhFhGB6LkP1oYJ1tYDfY7C/0VfnTFo=;
 b=He4JeLmHv8nzccl/Mmrt/rsiHXXeRtw9eUyB4/ry0kUy4GGPnEZhwgdR8P5ooRbJz3
 khjCGW7DHsDhEUBQtpsUalvRMT2hWGMYZaX+7f/u62BWK1tJT/hs/V6dC2hpeMEZ+vMC
 9Xd5Elc0+ZD/904vgs1ZforeMzPVg2d5XIYNnDYCEFBHGIIeQ//v9pfRcgA3x4MouW4n
 KsZsmtL38pbtbss3oCZ+lqCank4+Au6ywbs2vWz/mX1Cj86YqiabXHOWRViUWeq4bqox
 klbwV3wufH93kScAfsIeCVFnbpJwoASBFdWqPeybRHKaf7OAU1AjK+A4cGxwpYnCoD4v
 TKyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797078692; x=1797683492;
 h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5pZcs+NHUF4kyRhFhGB6LkP1oYJ1tYDfY7C/0VfnTFo=;
 b=rDTaeq6bSr8OV1W8rRedZN42ZWLP6+062/EqVtbAz9jw8INHyrJEFEgg6Grc1Vz8kE
 HpFT2ebIfJ8kKA0mJ/C3Glvo6E4k6iQp4sHx3XeRfp0DfZHQ1vVBCyGM4AIS6PPuzSmS
 uneAh8XRlMhegTTbEU1MbcTKrTo/VHFZHNK83IsFTC1Bw17M4eLiDF1EYwnXdLCLKwJR
 boP8ci+g4G6ujdSoXAwjJMpRX3APD1+MI2nI5IuEsuPVYK+htacbzE6PneHbl6FiHoAV
 BCcSX1HssiQtdx9D+r1xSr5P1gRIEV0YNQytNfC1glhBsdUVPb+MUnBr26OX0v+bDTXa
 DYWQ==
X-Gm-Message-State: APuU4Z9FsZUppZdZ0na4bsjViu2qryJdY8QBHlJfzHFmfxI4E0WqyfpB
 GtWZJACnkTMR5NchZrBT7yg+KBwoRVBMEMQNj8r6srkeCOEQ11Qc/mvg
X-Gm-Gg: AZFdTZfVmGkQdOfsK1YG5dF9jIDwTWdyi+WOMbliC5hBpcMAnfvgbeCXe6ZStgbW0kc
 6vEoOFs5seLytCYntKe9iN6yS1+KiTXZfQoyr+dyenwckRRtRvihH4JTaHeXPe0nD0k0iAwB0ez
 Aat/5mhGo8KB3FDwQJOt4T3wE68MQ+xeee+zxvjFYBD/mV9kWd59Fpc8bnmoivs3t8HFl5OY7di
 8Or1cK4CNYfMOenRTrdMNmwep33fsjnPm+8VSUEkFxouNwv8V6tPEz5td+0Juw5rqGHTQCAf06f
 lsECBZ8+pcSkac2Nob74SpogJ+nYyJZJR0gUy6qHxzmppRtnAf+S0MWjFb34mkxSSwuFWHLkE7q
 wDOc9PMg3m+g+PBFAg+2CNdCEhNX4KFxMo6Ml0gyKx/tDNhC3h7GVlrGMeMCpjvSlNE/cNAoDol
 Yky8J7bltlMH4MMbgQLeJhY0X6M2BfSORxiVoBErOLm4ZGJOM4cGct8wljDDsbTAy70GJ6OyPYX
 EVDgex18w7qV+FkECpHytONbTllAMkr6gj3NlbLXk1xQbCciynyK//geNMdutc+lq4apDB21tPj
 QkwJrIhmvfYMC3OHEnrEcK5DzaCXEiYmv9Bcunwu
X-Received: by 2002:a05:6a20:7f95:b0:41d:8af1:cf0 with SMTP id
 adf61e73a8af0-42341e1b65fmr693297637.55.1797078692057; 
 Sat, 12 Dec 2026 04:31:32 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce195c772bfsm3482169a12.16.2026.12.12.04.31.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 04:31:31 -0800 (PST)
Subject: [PATCH] drm/malidp: Reject AFBC SPLIT modifiers on hardware without
 SPLIT support
From: Alex Guo <alexguo1023@gmail.com>
To: Liviu Dudau <liviu.dudau@arm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Date: Sat, 12 Dec 2026 12:31:26 +0000
Message-ID: <179707868623.2589857.9992492716752404063@gmail.com>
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

malidp_format_mod_supported() checks a modifier against the global
malidp_format_modifiers list, which includes the SPLIT variants, and never
looks at the device's MALIDP_DEVICE_AFBC_SUPPORT_SPLIT feature. The
driver already removes the SPLIT modifiers from the list it advertises for
devices without that feature (malidp_de_planes_init()), but
drm_plane_has_format() relies only on this callback.

On a DP500, which has no SPLIT support, userspace can therefore create an
AFBC framebuffer with the SPLIT bit and attach it to a plane. The display
engine is then programmed with block-split AFBC it cannot decode, and the
plane scans out corrupted data.

Return false for SPLIT modifiers when the device does not have the
feature.

Fixes: 25570b5e333f ("drm/arm/malidp: Added support for AFBC modifiers for all layers except DE_SMART")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
      DRM_IOCTL_MODE_ADDFB2 / atomic commit -> drm_atomic_plane_check() ->
      drm_plane_has_format() (drm_plane.c:926) ->
      malidp_format_mod_supported_per_plane() -> malidp_format_mod_supported()
      (drivers/gpu/drm/arm/malidp_planes.c:141) accepts SPLIT modifiers on DP500
      (features only LV_HAS_3_STRIDES, malidp_hw.c:984) ->
      malidp_de_set_plane_afbc() sets MALIDP_AD_BS (:774).
    
    Similar fixes: same driver, malidp_de_planes_init() (:942-955) already drops
    SPLIT modifiers for devices without MALIDP_DEVICE_AFBC_SUPPORT_SPLIT; the
    callback was the part left out. The YUV420 10-bit SPLIT test just below uses the
    same map->features style.

 drivers/gpu/drm/arm/malidp_planes.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/arm/malidp_planes.c b/drivers/gpu/drm/arm/malidp_planes.c
index 38db3d192773..974f7b4bbe8c 100644
--- a/drivers/gpu/drm/arm/malidp_planes.c
+++ b/drivers/gpu/drm/arm/malidp_planes.c
@@ -217,6 +217,11 @@ bool malidp_format_mod_supported(struct drm_device *drm,
 	}
 
 	if (modifier & AFBC_SPLIT) {
+		if (!(map->features & MALIDP_DEVICE_AFBC_SUPPORT_SPLIT)) {
+			DRM_DEBUG_KMS("SPLIT is not supported by this device\n");
+			return false;
+		}
+
 		if (!info->is_yuv) {
 			if (info->cpp[0] <= 2) {
 				DRM_DEBUG_KMS("RGB formats <= 16bpp are not supported with SPLIT\n");
-- 
2.43.0

