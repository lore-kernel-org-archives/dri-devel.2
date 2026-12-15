Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CE0A606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 06:22:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YWsbQVFt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 766A610E7CE;
	Tue, 15 Dec 2026 06:22:09 +0000 (UTC)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 236BD10E681
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 06:22:04 +0000 (UTC)
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so2786795e9.1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 22:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797315722; x=1797920522; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=z91fMXXb3+YpDPQfVfiaj1xy1x0bBaAan3OqN9+ii/s=;
 b=YWsbQVFtme/fIvBhKQpVXeG4fdLuFNRlSnA5tFxFK1XsNc7tsQT/Y2ECBa+Av7gQBG
 T/COgJckeo4QmnG1yGQC/x08dHMX6dfRTRi1Q2yNLolIgGaVi5uvxnGpKsVFyuoDMM5Z
 wkcoe0JyVZ4sXydG1x7KmavbpZAV9Am8MyAIDkCUnB/LxvnTdDJY16zsYUf7aeuJeYyu
 3/3Udo/R14v5YH+XcO17stO/R9YEQzCUqvUrEIWkLrym+NCOj0Cwv8ZmQenQzXi4ovw5
 jw3jyuq6d2uLRAB7AVHZzXUpYX44DBiRQWiGciMZBNsfrIB/mnD2g3Rj43htJDBd+HjT
 zx1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797315722; x=1797920522;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=z91fMXXb3+YpDPQfVfiaj1xy1x0bBaAan3OqN9+ii/s=;
 b=l85BE6OAPDwc3oVpcrxdqZ1yEv96JQygJR9+ckoV+FXD58PVtKVN0O/6PN1PHQsqQ1
 5BRIz5XmfjzVe3LHd1nGV95RsgKdGAOHTquYHRKJzXuiunshXq4d5nErXm1te0we4AAO
 7EBAu3H+Tne5Do7YPOn0sElTNx3cBHIbae45onZCEph8Ms1HqrTRtVGPKDQc7dFsFWez
 ftCVMxAFClp8eQmUSSGXjUFAId2dlMOrSDTiKrJzkIufpnwI0DyF3NJxJlzlrRCxwMX3
 AqHAbsSerIwphmaqvgc8r5EhaaTtY49686JsVKQwMyBiLY3uvHbKQz+Sksiy6hlSUVmZ
 ri7A==
X-Gm-Message-State: APuU4Z+Qwuo8QEaEzojf+Yl6raG0Xm3DWw8goyNqtB3T7DYHbb5yyT+E
 QYges4MLpMOlnN8FBJsFjtu8n9CU+GvGyEICqcvW6RjOXPEO+k7mSJDK
X-Gm-Gg: AZFdTZcKfDg3FC0EPTcTC8zIAnNzt6mi+MWY5gSv8VEAQePnpv7YQKkqU79iIRTmssy
 p2EmsM8RpTeJBHlqR4DW6g710jEfSTczRrjydX/NszrLkQBxvd1Hw+PHa7/WYpeu2Cjw3k0kZ+P
 /XYCYdyRJluMhl82LnLMmphekDNWtTqyuMvTFavTTRhWzAvoGUnE559FJp4DWTbJ1jocT+JCp2x
 2IC4xaFuII+x8igDb9LCw5uAxZgEkRzJzUwwXLu4s2r0g7ueqBOXmT57kVrXCXRd9WDID2qwO/P
 3q+gUqAuGdusFvN8A8bzyQ6zAx4CXlY/C9+URSwVQhebq7j/BbxgnKsI59kvME4qsejZ9/oMgsm
 vbq7+HbCnpG5UP+F3cBA6F2bYfRzDuqsDx1WuaNnvFgJNcZ2PkelkXM6CP7x1zcQLNPgDvQsuty
 pfdr9J699GXwIr7q6t261nap/vpCLDZgnCWseC9pm/PSkKAk/6Lbi/v0bsVR7hs3t6hJCMIJv5m
 Txq5brhOIKYIEQmUnUNbjtD3MWaZv5kcnHqnUXmbwwwxoyIJxNY9nXyGSkklUJ3BJnvpGt4iby1
 H3rLIilDNjd8YBcyhoQvZ0Um32/G9kOuv05k3chV2O4SZ+fGTHpFqOLE28lL
X-Received: by 2002:a05:600c:1991:b0:4bc:2d6f:cea5 with SMTP id
 5b1f17b1804b1-4bc36818c8fmr148592415e9.2.1797315722282; 
 Mon, 14 Dec 2026 22:22:02 -0800 (PST)
Received: from [172.28.226.198] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfd2b3dsm27483785e9.13.2026.12.14.22.21.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 22:22:01 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Tue, 15 Dec 2026 07:21:32 +0100
Subject: [PATCH 2/3] drm/vkms: create the output components after
 drm_vblank_init()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-vkms-init-decouple-v1-2-bc7eec579815@gmail.com>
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

The writeback cleanup calls drm_crtc_vblank_put(), so the output
components must be registered after drm_vblank_init(); otherwise drmm
frees the vblank array before their cleanup runs and the put touches
freed memory. The initial atomic state must also be created after
drm_vblank_init(), so drm_crtc_vblank_reset() is not skipped.

Move drm_vblank_init() between vkms_modeset_init_pipeline() and
vkms_modeset_init_output(), so the output components and the initial
atomic state are created after the vblank array.

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/vkms_drv.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
index 1362f0bed92a..c5c26ff143a2 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.c
+++ b/drivers/gpu/drm/vkms/vkms_drv.c
@@ -198,6 +198,12 @@ static int vkms_modeset_init(struct vkms_device *vkmsdev)
 	if (ret)
 		return ret;
 
+	ret = drm_vblank_init(dev, dev->mode_config.num_crtc);
+	if (ret) {
+		DRM_ERROR("Failed to init vblank\n");
+		return ret;
+	}
+
 	return vkms_modeset_init_output(vkmsdev);
 }
 
@@ -240,13 +246,6 @@ int vkms_create(struct vkms_config *config)
 	if (ret)
 		goto out_devres;
 
-	ret = drm_vblank_init(&vkms_device->drm,
-			      vkms_config_get_num_crtcs(config));
-	if (ret) {
-		DRM_ERROR("Failed to vblank\n");
-		goto out_devres;
-	}
-
 	vkms_config_register_debugfs(vkms_device);
 
 	ret = drm_dev_register(&vkms_device->drm, 0);

-- 
2.56.1

