Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 270D3606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 06:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BgRoU0Ea
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 82F6110E681;
	Tue, 15 Dec 2026 06:22:16 +0000 (UTC)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com
 [209.85.128.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 20D3F10E7D6
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 06:22:10 +0000 (UTC)
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bc36889656so2531335e9.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 22:22:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797315728; x=1797920528; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lOeBymbnIk/H73XcqQqQxDD3NCmODEOgdlOzh789Vl4=;
 b=BgRoU0EaZRav4pw0vEp7G88cIth3Mwz4/pqi/XWj0m4yrToW/hLlE4HG2wGEtbdzq6
 HdjU8Pl5A7tpObeyNfluFV7M7WczhFRQDUOBCmSVV/ozdXTou3pGtUd9/4XruybW3zYt
 nI7I9foYt208yJCHv7onyC5Gt7sxgqggmimXBUopFDrSP1keS2rauu2JlboDk6kMRJvm
 6qNd02vUrUag+pU312/2VfxbLmkdY/p0hzobnySvSCJk19EO7WCvUvkRhl8xlqzoSQZ2
 0hByH0W4v539qPhzjLHdKxo/cZj4y09l2u3BZWlSetgAlo/CJJQWgZQlmh1jTXEqIygX
 9wlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797315728; x=1797920528;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lOeBymbnIk/H73XcqQqQxDD3NCmODEOgdlOzh789Vl4=;
 b=hll/o9MF+VJT/G4Uq+dmGiEPjuYetrPOsECdz3zb2GeHEOfbweCYaZYZLy9LHSUZk6
 xIWHm0SI1o49RndCetW7objwpX6fqVxTr8wbPughcwLiUE7mfH+D3QnRGrXn90lgcHFJ
 DOiTinC1e/IOVF+OzMX2LAltqWqDu34vvaThQDN255t59QXkifz76TPdoSew/+y92JjP
 VWSPESwoCoIbpqnwnWBeCSxSf1KgUdJnk3r4c7t3HKiMRqmn80BRjK8qBrQTMuc+an1L
 h2mrcUmeAPoLg+OzZEMhoSkVWqmxlKKKL7LwRyogivIE1Ol4iOUknS8cadzptbLngVd4
 cVNg==
X-Gm-Message-State: APuU4Z+DC01mf4NG4f1R29VcEx2asF+c+o+ZfR6/m4eX0J/btisbCv5T
 c+ZvCQsI7Q3CPOSHa63Kn7ZB2MqWKZtnK/6+K5NUPNkN3QGvL8DuWY/U
X-Gm-Gg: AZFdTZeRpRhduHQ73fSnIt5Yr76AT+me3Ox3snplZoQdNbcay7OdB9O3MfAnfS89nY2
 5ZhIFLWI9BVZyTAMp0305Gm1clm4oqgzznVxZ3s1eowktRgLgGzQ1sUs0d35j+Ni6PdWzvvpkWd
 n22AXDAT95symluTSZsDCIa1i4WnNG6jHfhPTCbEVxFWKMSS2F7I5ZAJEcKwHRJXdaR5BfLzkUI
 ZwG8UPbEUQlfXbHiP8iwJr6LtM4FyNOeMpWWQJut0tfJZzrONFv5DgosnvvHa/J18pAnT2jTWkA
 ZmKMHeAiMxqmpaNKdOmbCjmkacWMRcknMQpVwjdKGcPd7ZgY6BjBsxz87EmnGytfEidd9aAeh8y
 BENWSomnC6mMVbrnPRbOML9XKPCLyx5NY9+4HFfmnCnEoHw9dVLoOnJrGzz2fwyXNMhYtV41yTQ
 yT1U79qmD2ftMDE0qHZrfePYar/AXVhpoUcUd0fwiaHkmz5MWzBvFTQ854bzPXm2UzBw6tyEjMp
 NX0otztgZ8J8n2pHHSDSaESDyg8Z9/AFR+f6H4/nwpxQdTbyNk8fnw887sRHsO4uLNliR2PjiTt
 BUBQ1ftMIqJeSoqNldQtPiKp3IR8LhLrgaqSWnc8EFZAzOKv6huIEqeHfKae
X-Received: by 2002:a05:600d:82e1:b0:4bb:ac7a:23f7 with SMTP id
 5b1f17b1804b1-4bc368c580cmr153016775e9.26.1797315728433; 
 Mon, 14 Dec 2026 22:22:08 -0800 (PST)
Received: from [172.28.226.198] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfd2b3dsm27483785e9.13.2026.12.14.22.22.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 22:22:07 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Tue, 15 Dec 2026 07:21:33 +0100
Subject: [PATCH 3/3] drm/vkms: move the reset out of the modeset setup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-vkms-init-decouple-v1-3-bc7eec579815@gmail.com>
References: <20261215-vkms-init-decouple-v1-0-bc7eec579815@gmail.com>
In-Reply-To: <20261215-vkms-init-decouple-v1-0-bc7eec579815@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Oarora Etimis <oaroraetimis@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The initial atomic state creation is the reset stage; it is not part of
building the modeset objects. Move it out of vkms_modeset_init_output()
into a vkms_reset() step next to vkms_modeset_init() in vkms_drv.c,
called by vkms_create() after the modeset init.

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/vkms_drv.c    | 9 +++++++++
 drivers/gpu/drm/vkms/vkms_output.c | 2 +-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
index c5c26ff143a2..9fc93879cb39 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.c
+++ b/drivers/gpu/drm/vkms/vkms_drv.c
@@ -207,6 +207,11 @@ static int vkms_modeset_init(struct vkms_device *vkmsdev)
 	return vkms_modeset_init_output(vkmsdev);
 }
 
+static int vkms_reset(struct vkms_device *vkmsdev)
+{
+	return drm_mode_config_create_initial_state(&vkmsdev->drm);
+}
+
 int vkms_create(struct vkms_config *config)
 {
 	int ret;
@@ -246,6 +251,10 @@ int vkms_create(struct vkms_config *config)
 	if (ret)
 		goto out_devres;
 
+	ret = vkms_reset(vkms_device);
+	if (ret)
+		goto out_devres;
+
 	vkms_config_register_debugfs(vkms_device);
 
 	ret = drm_dev_register(&vkms_device->drm, 0);
diff --git a/drivers/gpu/drm/vkms/vkms_output.c b/drivers/gpu/drm/vkms/vkms_output.c
index e28c287b1b34..31631cd1160c 100644
--- a/drivers/gpu/drm/vkms/vkms_output.c
+++ b/drivers/gpu/drm/vkms/vkms_output.c
@@ -89,5 +89,5 @@ int vkms_modeset_init_output(struct vkms_device *vkmsdev)
 		}
 	}
 
-	return drm_mode_config_create_initial_state(dev);
+	return 0;
 }

-- 
2.56.1

