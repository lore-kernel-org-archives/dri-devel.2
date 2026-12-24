Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A45D3606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:35:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1zkDfYM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F2E2110F3A6;
	Fri, 25 Dec 2026 09:35:50 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1AC5F10E4C3
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 12:21:25 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bd84544573so20370905e9.0
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 04:21:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798114883; x=1798719683; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=7fxocxCNJwrJCNO27QVYWvegggthtYxBuHyBgV6A1Iw=;
 b=k1zkDfYMijEfKszY1bEUGQjz7lHJsr3jx/deVv2Xco7tv1T5w7t4mpuUfr6vjR3pMl
 w6Ozc1jC1jPaTbRujEmUpssNu+qpIzhA0P4ACgaNLdRZyCket6J3m87rVhvfzRcqN5kD
 l+MvI12HZjlcpeFtYW0igKvNExi/KISmGLoRAfa44QhARv3rOk7UDsDLLzBeHrZ+yakr
 +OnZF+cQGfvmw/iMRzrGhMlufu2Gj6L2bs67I/rLdw8kq80ifOoi8Ei+Qp6kOyDwaN/S
 QW/vdf/HODZaipN0v+UONrz4CAwnWrohNnkU9Oo1jJARF4Ww/b+dslUGXtIrhmGOzwEG
 ooaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798114883; x=1798719683;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7fxocxCNJwrJCNO27QVYWvegggthtYxBuHyBgV6A1Iw=;
 b=ol8Bsk2JioiOatL7mkpnaCRKixxSUuHBvrgdcx4N5GgNLbJXAtanmvE03Vt5Y5NGZP
 aRBIezZxz44LMf/kZYggoFY62fe2zHYbGUW2mhoKx2qj+v6lOZrAP5jbHOVod/ENJr9m
 4B/nyvED96NavS/OgYFg2s5G97TgFjuA7oq6ShFmX4wAV9OMBbBJcDW/MeP09Gz2koFF
 o9sqDApFOi7RZz+apg8lGr+X28HYiR8eg+07uwRHS1iGuuhU7PMlyvyE8WSc01kIjtjl
 iuv96vhN+x1E7DNZBRYlx0cyZrbrxtVYuQHooiKlCWdyGP5DCQWJ49loorbWROdoRIr6
 VKWg==
X-Forwarded-Encrypted: i=1;
 AL+hErFqyJCIpujXVOKrlyg+JT40BfmnhvtKOR5aKHAuweYQtNvquGsG7Szf2VCWg8GkeYhuAVUPc9MM/ME=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEC4CnEt5qliPaSZKgPeHdfzhfldN4ZFtj1q+yUhe7mI+Y+Jh5w
 /M+FKwRzEdVeas7Mrwfhi0DEYse/WNuKE2XLkPA/WYDcqWm8MwFTaF3H
X-Gm-Gg: AZFdTZerZ49mgmGofBFfJhAs27X6T72Lwk5pfk6MSNYHaUOjGVHJJCDX/7N8ocHRyrE
 2YCTGRxAi7YaioKjdxpU49NGRwzHuRQeN7Uo40SVlxaMoU66ZrU8Wcr7s6Zxp9nc9u/6Uk+ynDd
 lnNzNb3kKZ0ZFwLxZhN/RwibUlZPy1q/zDCuI/a+ke3utuib5678VhXtzZcPOLogLh8nQPafGAD
 HMHmSLTfKZx3vqP4SdLsBrUT6lSOgEtzVHfbNw9UWMCtrXfOLFewXlZyrTOibXiYHRaALhEoJov
 mlILG3GK3nq0P5KRCjt0S+zB965AZRA86PNlbm56VsqzRuDfIbsY3EvKsYzEioIbNhC60FJUtc3
 gjVix68rvv/UvSK86WJoxzFLvtKSJQo/NYci/RcF9iiKQLNih3f2/5xqiBYUIdpEmaLuCvfoC27
 umWOJnuXIp1IN5RVIW2euDRoCGHEGyULCeDULMsfAnKfJCDukLoHXrQI6kueLbZeKbFPHfgR+pm
 DYXNQuQLUp7v6ztzKzQjKbAeo9pNc8bVYTZfryqdstI49uHuXLprBrr1/KBeRJz6o/Fj0fkwoJG
 XmI9UEUzuj0ohSAq6i0mBPpsKsrMsHNCNy//oEIrRjgi4cl90SuW3caTItr6BhR3WxW1m/RNiO6
 ZU1T0zYKC66m1l8KR6eKLucjoSNOCqVgQ
X-Received: by 2002:a05:600d:82c5:b0:4bd:afed:266f with SMTP id
 5b1f17b1804b1-4bdcf896660mr142530455e9.15.1798114883030; 
 Thu, 24 Dec 2026 04:21:23 -0800 (PST)
Received: from lorenzcoder.home (217-149-162-234.nat.highway.telekom.at.
 [217.149.162.234]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efae474099sm30522371f8f.1.2026.12.24.04.21.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 04:21:22 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: Anitha Chrisanthus <anitha.chrisanthus@intel.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Lorenz Barta <lorenz.b.barta@gmail.com>
Subject: [PATCH] drm/kmb: convert to drm_mode_config_helper_suspend/resume()
Date: Thu, 24 Dec 2026 13:21:19 +0100
Message-ID: <20261224122119.112309-1-lorenz.b.barta@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:33:16 +0000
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

Use drm_mode_config_helper_suspend() and

drm_mode_config_helper_resume() instead of open-coding

suspend/resume with drm_atomic_helper_suspend/resume() and

drm_kms_helper_poll_disable/enable(), and remove the now

unused state field from struct kmb_drm_private.

Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
---
 drivers/gpu/drm/kmb/kmb_drv.c | 20 ++++----------------
 drivers/gpu/drm/kmb/kmb_drv.h |  1 -
 2 files changed, 4 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/kmb/kmb_drv.c b/drivers/gpu/drm/kmb/kmb_drv.c
index 7c2eb1152f..c62062fd66 100644
--- a/drivers/gpu/drm/kmb/kmb_drv.c
+++ b/drivers/gpu/drm/kmb/kmb_drv.c
@@ -19,6 +19,7 @@
 #include <drm/drm_fbdev_dma.h>
 #include <drm/drm_gem_dma_helper.h>
 #include <drm/drm_gem_framebuffer_helper.h>
+#include <drm/drm_modeset_helper.h>
 #include <drm/drm_module.h>
 #include <drm/drm_print.h>
 #include <drm/drm_probe_helper.h>
@@ -591,31 +592,18 @@ MODULE_DEVICE_TABLE(of, kmb_of_match);
 static int __maybe_unused kmb_pm_suspend(struct device *dev)
 {
 	struct drm_device *drm = dev_get_drvdata(dev);
-	struct kmb_drm_private *kmb = to_kmb(drm);
-
-	drm_kms_helper_poll_disable(drm);
-
-	kmb->state = drm_atomic_helper_suspend(drm);
-	if (IS_ERR(kmb->state)) {
-		drm_kms_helper_poll_enable(drm);
-		return PTR_ERR(kmb->state);
-	}
 
-	return 0;
+	return drm_mode_config_helper_suspend(drm);
 }
 
 static int __maybe_unused kmb_pm_resume(struct device *dev)
 {
 	struct drm_device *drm = dev_get_drvdata(dev);
-	struct kmb_drm_private *kmb = drm ? to_kmb(drm) : NULL;
 
-	if (!kmb)
+	if (!drm)
 		return 0;
 
-	drm_atomic_helper_resume(drm, kmb->state);
-	drm_kms_helper_poll_enable(drm);
-
-	return 0;
+	return drm_mode_config_helper_resume(drm);
 }
 
 static SIMPLE_DEV_PM_OPS(kmb_pm_ops, kmb_pm_suspend, kmb_pm_resume);
diff --git a/drivers/gpu/drm/kmb/kmb_drv.h b/drivers/gpu/drm/kmb/kmb_drv.h
index 52ec4c2369..1ef38e3734 100644
--- a/drivers/gpu/drm/kmb/kmb_drv.h
+++ b/drivers/gpu/drm/kmb/kmb_drv.h
@@ -52,7 +52,6 @@ struct kmb_drm_private {
 	struct kmb_clock		kmb_clk;
 	struct drm_crtc			crtc;
 	struct kmb_plane		*plane;
-	struct drm_atomic_commit		*state;
 	spinlock_t			irq_lock;
 	int				irq_lcd;
 	int				sys_clk_mhz;
-- 
2.53.0

