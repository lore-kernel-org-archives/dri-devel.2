Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E5B606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 09:07:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tm1+CleU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C32FC11209F;
	Wed,  9 Dec 2026 09:07:31 +0000 (UTC)
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com
 [209.85.221.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3B92C1120BE
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 09:07:24 +0000 (UTC)
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4a357b1c649so410108f8f.3
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 01:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796807243; x=1797412043; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=RZ3aCbZyqbMpWGAIfn/OE1mGGW1/cdWO97figTNcQyE=;
 b=Tm1+CleUN2++mpo+nxP8lYTzKM+bJDS4a5ZDRH8wpfniMJETIBLficokqiMEcklbJD
 XbnkNUWLYSOoxWRlT2SjT908wqVzq7fOeJ5oYFtwm7MUJTEH22SfZrlW7t/tGlllYjz9
 7NpPEHD653NWL98b+dn/Ei4gOj+bOJZ2stG/rpRfLTMuywFz2jCly1ZohuoWgJXyBcPf
 FyV1wYhDI29ojr6u/mwaL2ZG2WLCDNDQsZex2AmC8O1ma3b3suQuwzvpWxmiwEQq5OSO
 LmtMnpucMjTj3hGsSaF0xwqcSdxjZzyzQg8kUVqAr/hXWcRRwGC+trb59/z+fBQKaY72
 Heig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796807243; x=1797412043;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RZ3aCbZyqbMpWGAIfn/OE1mGGW1/cdWO97figTNcQyE=;
 b=ganGG5ba+eXnpDnXtNAeJXUnmB4bE4UwvQPPRtRJ5TPjrPPotLuI873rhMRqGVzjTX
 pR2o7+7VEIPiAOTf1o23SETKtiG6b9KrgT4Xh00jO2SA+AYxeTvZ2+soMg+uLquwIwPz
 DU5l18CwTUPHcOWq2LC/1pwQfNiTRuzuEzRVpjrk7728FBQAK3SMMdz8mtAxMSXQ6bNk
 sPY93RSQz97YvluBQSPn3dRoxPE5PbO/tSJexpWljDP/BiG2EoxqKHilDFGauDbCx/WC
 RlQJ3Q8+folaZFiduwjYlNMjBSZm+widX0cW61MstfVp2O3QUkQ9h4cm8NKsuIVUw5jE
 geew==
X-Gm-Message-State: APuU4Z841MAD9wWf3wlr3iT/weksOU9CQYXZMaK1Ud+zAV0HWQ9UQALu
 EXKOdapGcPw1+eTO75Qb9suYR/V/4KCwPAZFi0HwFpmai99efBcWiOhl
X-Gm-Gg: AZFdTZeost+T+eX3Dh3RLoJ+ORHdSVbPAaQkHin/3MLe5y0BZyJfpNZz93wumOCok8E
 Y5XK/zx3FdU3i+VLYWcND7jRdTEXZFHF/IOxdseriai+Mzby9hb8FbvInMp/6ffftCXylaD7u7h
 SXdyVotOYil5YzZy44DS9jvDtJ4RqdtzM747+wnpBYwfDNurL3ilV5Fuf6MlHhcIR1uhIeikgFL
 zICi8Qe01CWXeVBcm9Hs/fKIt8/VbJjPS8ilPUWsAPolKUbFWBfzoK/K68jx5Xt+mNI595+7NLt
 TPABOSAET0UuJTpQX9w8vWHsQ5TkXdiuYvqoYIxPFd0x2GVfMhDmb/jELbI+u4jGe9E0q8wBnEL
 LhdcZNru573TN24+8MFEqscSc1AVJfAuHXlu8DMDUc5wORE0itMdzfPPpHcQrlQzmiDCrocwKNc
 48e5oYVc4sjMJb2ffKHufkV29QwE6pQD2LjUOGCXSynYFgL8Dr6dYWkIqpO6l7uuQ7xHMOlo8cv
 7h30DhKJ48800fxbzxEZHqt5UspBECP3AZHPa7ojpHedS4Q1PrRNUcUPaei5++VU+349l35qOEv
 N28Bavbh7tmX9/DUDLaDn1gxBlFHuEs=
X-Received: by 2002:a05:600c:3b1a:b0:4a2:1a:a120 with SMTP id
 5b1f17b1804b1-4bc0ed05378mr38686465e9.6.1796807242337; 
 Wed, 09 Dec 2026 01:07:22 -0800 (PST)
Received: from ArchOarora ([95.179.249.152]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11da44e0sm20227985e9.10.2026.12.09.01.07.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 01:07:21 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Harry Wentland <harry.wentland@amd.com>,
 =?UTF-8?q?Jos=C3=A9=20Exp=C3=B3sito?= <jose.exposito89@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/vkms: init vblank after modeset
Date: Wed,  9 Dec 2026 10:07:11 +0100
Message-ID: <20261209090712.478143-1-oaroraetimis@gmail.com>
X-Mailer: git-send-email 2.56.1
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

drm_vblank_init() registers its drmm release before vkms_modeset_init()
allocates the CRTCs, so the CRTCs are freed before the vblank timer is
canceled. An in-flight commit can re-enable a CRTC after
drm_atomic_helper_shutdown() and re-arm the timer; the timer callback
then runs on freed memory at the final drm_dev_put().

Call drm_vblank_init() after vkms_modeset_init().

Fixes: 13fc9b9745cc ("drm/vkms: Add and remove VKMS instances via configfs")
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/vkms_drv.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
index 28b99511f186..6b44ad9cecad 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.c
+++ b/drivers/gpu/drm/vkms/vkms_drv.c
@@ -192,6 +192,10 @@ int vkms_create(struct vkms_config *config)
 		goto out_devres;
 	}
 
+	ret = vkms_modeset_init(vkms_device);
+	if (ret)
+		goto out_devres;
+
 	ret = drm_vblank_init(&vkms_device->drm,
 			      vkms_config_get_num_crtcs(config));
 	if (ret) {
@@ -199,10 +203,6 @@ int vkms_create(struct vkms_config *config)
 		goto out_devres;
 	}
 
-	ret = vkms_modeset_init(vkms_device);
-	if (ret)
-		goto out_devres;
-
 	vkms_config_register_debugfs(vkms_device);
 
 	ret = drm_dev_register(&vkms_device->drm, 0);
-- 
2.56.1

