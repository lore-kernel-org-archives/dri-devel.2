Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A70606A334
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:47:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H4LG6UHK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 216BA10E8A9;
	Wed,  9 Dec 2026 15:47:50 +0000 (UTC)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3AFFD10E8A9
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 15:47:43 +0000 (UTC)
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bb6ba3b244so8518955e9.3
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 07:47:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796831261; x=1797436061; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=vSZQfNhxt/qCJ81ZmSUXW3FcLTpZncgxBdHmT9Ec3yA=;
 b=H4LG6UHKRvUFCe1IqsPtSLDvanqPVhE60EK2CafBdg+zLT/gtLqPDDZBdTjSosiaEV
 urU5uuMBbqIKXukXDpEvp+lGOa8xoWCJTsoTrnDYk72wmGDLnTA+tdhTUU1Bi6LjfOwV
 1RTGCD0vddOGn1dVuyw4m496J0hUjc0FkatFD0T4k8V+iUjnpI6iKz6mhaZ5JdZmkoDP
 DUXoBN0iHBAnNrlJgjKZImSqv2VNh1MJx/OTc8uUOtuKQ94E0duE0hRO5uqKSVaeA4Jv
 1dXy6PFxUAjtdYLUjH/7rd7A+njPY4QT8z8up1uaiPO/Gflif8ClvXxQ4zVnhpCmcWpJ
 dsBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796831261; x=1797436061;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vSZQfNhxt/qCJ81ZmSUXW3FcLTpZncgxBdHmT9Ec3yA=;
 b=0Ge1IGgQcfGB69/2h3+gZkUOKN5dNSfZ/yHC1u/0dD1F7gMJeaMx3gZGrRX2wtl5dA
 HpgOmIDbwN0o3AlNC0yqm7sKY02K033OdDuU0KbaCYPzZkuwwMaovrX4WbLc+I+fqB8M
 vX0yByKprfh4sfgrd3S94j4m4MvIMHe25haWhDGfByRJ18M3ejmpu3wqrfXmiEFO3sPC
 I+33zSJdfPG2WWhncwC8906mZD6m5iEbuowKYhojY0pxFxVDcnbsnfS0I7yHeqpdRdaK
 jhjds4HFmsE2+JeX41MWsXqo0I0q8ulMXej8VoV5g5up20XkkayvZn7rGaqZmbAyoU1t
 GL+Q==
X-Gm-Message-State: APuU4Z+jxJrSOzj1m57BQRLwN6f+7ga+TF625ocbfQxRXZ0HEdn9NGPc
 IudFpqIJqPWMnI/28WiYOBBb8dM21vMYQu6UMSuBOxIvpFQ4VS6Wsx4q
X-Gm-Gg: AZFdTZeN2/9JuIKP8yUpiPVnnzU55hyNrnShTUUcxyq9G45L5dLNPbJY3SUg400R5/9
 EQsbAmvjNIw8WAuwTThKx6WIV7+YiNv0haRfR8gsyIZHBKUIzv7+gDLwHjJZDM2iZJbx8cuNIEk
 bh4M2znlPXOAykq/q4Pdi51M8qcc1qh+LQ3KMs4XoVJGiAljtdLH+iqgddvlr75D8u+WUPaLNCM
 dkYAzwON8fCTV2ZjP78I2FD2jgqp87KPla4PeMGAn5QSzXlKnJcfYKacGVVMa6YmwySdTNG5wdA
 WDITncYoB4JAGZvcJD9enJoVjLR4mmvnWRIUpNwLSu1TouhtAB4x8aN4ctJPSUZRrmq1RGLqmrY
 psvxq+16MWlDXtwDrH1UH+FHES+TasU0rqW5cyySOhxl9vCft0MhvgsnCQOaLTasZIYitmlSszW
 cDDp48tA82P0GybYIaUkWqFrD/Q20xWSxyP5RsiZQAJWfCd3SEzlzjToPSaTk01gqLn5vqU+31p
 LvY33zFv21ag0cS+fr2thlPO3HLFUwfhQh+JD81h4+7005SCbNgIkuOo5jSsHocN3BzI1L84CHW
 p+D4L/4IVmJGw+CvFX/gJFkREDg5XBA=
X-Received: by 2002:a05:600c:1390:b0:4bc:4e6:6a6a with SMTP id
 5b1f17b1804b1-4bc0ecc486amr59962775e9.3.1796831261425; 
 Wed, 09 Dec 2026 07:47:41 -0800 (PST)
Received: from ArchOarora ([95.179.249.152]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11d8ffd9sm42789965e9.3.2026.12.09.07.47.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 07:47:40 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/vkms: stop the composer before the vblank state is
 released
Date: Wed,  9 Dec 2026 16:47:33 +0100
Message-ID: <20261209154734.552453-1-oaroraetimis@gmail.com>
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

The writeback cleanup can outlive dev->vblank and call
drm_crtc_vblank_put() on the freed array. Drop the composer reference in
vkms_destroy() while the array is still allocated, and take the put under
out->lock; otherwise a concurrent cleanup can clear the flag, get
preempted before the put, and let vkms_destroy() free the array first.

Fixes: 45fbe4a3df44 ("drm/vkms: init vblank after modeset")
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/vkms_composer.c | 3 +--
 drivers/gpu/drm/vkms/vkms_drv.c      | 5 +++++
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_composer.c b/drivers/gpu/drm/vkms/vkms_composer.c
index 6ef98984183d..3b04e478af5a 100644
--- a/drivers/gpu/drm/vkms/vkms_composer.c
+++ b/drivers/gpu/drm/vkms/vkms_composer.c
@@ -837,10 +837,9 @@ void vkms_set_composer(struct vkms_output *out, bool enabled)
 	spin_lock_irq(&out->lock);
 	old_enabled = out->composer_enabled;
 	out->composer_enabled = enabled;
-	spin_unlock_irq(&out->lock);
-
 	if (old_enabled)
 		drm_crtc_vblank_put(&out->crtc);
+	spin_unlock_irq(&out->lock);
 }
 
 int vkms_set_crc_source(struct drm_crtc *crtc, const char *src_name)
diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
index 4458f063fd96..99bbc7436b0b 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.c
+++ b/drivers/gpu/drm/vkms/vkms_drv.c
@@ -251,6 +251,7 @@ static int __init vkms_init(void)
 
 void vkms_destroy(struct vkms_config *config)
 {
+	struct drm_crtc *crtc;
 	struct faux_device *fdev;
 
 	if (!config->dev) {
@@ -262,6 +263,10 @@ void vkms_destroy(struct vkms_config *config)
 
 	drm_dev_unregister(&config->dev->drm);
 	drm_atomic_helper_shutdown(&config->dev->drm);
+
+	drm_for_each_crtc(crtc, &config->dev->drm)
+		vkms_set_composer(drm_crtc_to_vkms_output(crtc), false);
+
 	devres_release_group(&fdev->dev, NULL);
 	faux_device_destroy(fdev);
 
-- 
2.56.1

