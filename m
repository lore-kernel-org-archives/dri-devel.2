Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3778B606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 16:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BoK1QySe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D36E10EB27;
	Sat, 12 Dec 2026 16:37:07 +0000 (UTC)
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C379810EE81
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 10:13:22 +0000 (UTC)
Received: by mail-dl1-f43.google.com with SMTP id
 a92af1059eb24-1b5ade5e0c1so3381853c88.1
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 02:13:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797070402; x=1797675202; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=7+TiowqYDktpSTdnSVdnO9JaoXc1iHrjUMfUMwS2oJE=;
 b=BoK1QySevog2Jd9jwdifTo1NO6zKSYYM7AoHBm/xXfZ65TuCWf3PugVxCPvg8wMO2e
 HI7sQJULe9yIEdh4u4XQV13QLWxvks631GOV/IKYRehTPN65Zuwwl9AVNUWyBTKg7H7V
 qu+hU8dAd2NxAbPKWfAPzYSdiOL6ochZpRkvdNEGFNBrVNBTK8xnLqt1M1h04oYX75Xd
 osssBFyOLIqY7p7SHga9wIg1kBpObVidjWUwtQi40ZD0xMMrrbtRgzy0M6wjbFzyjNiz
 hP8y+fl9HhO4j1cXl7SSRrQTCTY/k5n/wryLhdzT+Zv5rgCsaJnQAX+nNTb99sR3GQsD
 1GCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797070402; x=1797675202;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7+TiowqYDktpSTdnSVdnO9JaoXc1iHrjUMfUMwS2oJE=;
 b=qeJ7FAzR5/WyV7Mxk9xpgFJ9LVHrh3yztxKTMt7sUebHKWPZyugCr+hLI8FV92xPAM
 iKR9WI10vdokZ8whZABVkJstn4hCE5McFeJRr/0Eo5rFb8L/uHNlxr3pu2J3glquBess
 GDXootzLbcWFz2EVpK3KMxh+7pQbG5JCx0A3CwZqk+GFQaBCTGUca8Y674mbabeO1oio
 NXN+yLHitp1Ue+xi9gVzlBtbsHAK/15SwBR47ushqRLLeSo9VNd+3dY5YtGQhyv87E4W
 okl4HKOfvGI4oU3EKY0wpmNMPyX24IBN/I4UODFh6PKD9VJJyzYAU1A/xjB1IYc9apKz
 DveQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEsgvmYRs3BuJz6RnRDrIfCdaC065/rl4wWUggWsyx+mWuC/ob4hicpixfiHbBfbTeVLm5GJGkMuPk=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/EbWXw8zXWZ7KrIT8rYmXwNJ+FhigerKle/JLyIx1BdfrUOZSy
 9UEMgP1KCQYLTtGXEso2KhCltJWgGNOdUGbHd5jPgL3QTCskroWkwzGp
X-Gm-Gg: AZFdTZdibIbvC8ZMlIWAuh95NDZ0vODDJWtkF9XZt6s8jg7c0WWmPhllK5i4LRttNDS
 p7Jfp6mzSZ8EStnmK6VT+hUEv6dflEV+kd7wSm7ug6Tp4Vm4TjdBiUr0jlAC8DfdyNaBxzATR+F
 JAPEIdTEYCrtnF2DR+Si9ZTjqFn+RmlqfJ6ZPdgBDgMeaLqv/cKJ8JtDS2cevBREepeLnLf6/s6
 I/dduuakoIAqf1m8KE0crjSQ7IVV/U324W7PXMWwCzMyscZxVfTLU+G3aYG/3d4OkIyUx/yzxNR
 q7Cf+fO7l3ldoyIby7L65bl0n+/czJ+TO2VU4RCJ3ILuWiOOL96dyo2rzOxPCDJfDAH8y9Dl+J7
 e8LXeDt6xsEEYLtN3oXD6n889wAxbb3Sr7lNsk5nb13qE5o/6gVAhQvCnPldQXnHSOylhlIg5nu
 mYqn1eOpzyzdVJLro/hofFjeF1tmzuVvY/t5KaMuxEESWMNjhHDgzLbCpnMXMhGrjy+JHK8l/cS
 s4PQ5XDDPhAOH3IbB8bE+rE8CkDd3+1pr1IpcLdthaBIUKwKIibbYaSwhsUexcfJMnnEvhGxdYw
 MstGEoLoWj1A6uT160GyZBnEiHTm1uKUXM9wguP6ElrR
X-Received: by 2002:a05:701a:cc53:20b0:1b6:2426:d846 with SMTP id
 a92af1059eb24-1b62529ec1cmr289900c88.17.1797070401934; 
 Sat, 12 Dec 2026 02:13:21 -0800 (PST)
Received: from evo.www.tendawifi.com ([103.98.7.208])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b622146e01sm4803795c88.9.2026.12.12.02.13.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 02:13:21 -0800 (PST)
From: Archit More <architmore303@gmail.com>
To: Anitha Chrisanthus <anitha.chrisanthus@intel.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Archit More <architmore303@gmail.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] drm/kmb: Use simple modeset suspend/resume
Date: Sat, 12 Dec 2026 15:41:43 +0530
Message-Id: <20261212101144.23499-1-architmore303@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 12 Dec 2026 16:37:07 +0000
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

Replace open-coded output polling and drm_atomic_helper_suspend()/
drm_atomic_helper_resume() handling in kmb_pm_suspend() and
kmb_pm_resume() with drm_mode_config_helper_suspend() and
drm_mode_config_helper_resume().

Drop the state field from struct kmb_drm_private as unused.

Signed-off-by: Archit More <architmore303@gmail.com>
---
Compile-tested only on x86_64 (W=1, CONFIG_DRM_KMB_DISPLAY=m,
CONFIG_PM_SLEEP=y); no hardware available.

 drivers/gpu/drm/kmb/kmb_drv.c | 21 +++------------------
 drivers/gpu/drm/kmb/kmb_drv.h |  1 -
 2 files changed, 3 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/kmb/kmb_drv.c b/drivers/gpu/drm/kmb/kmb_drv.c
index fc8ab5124bd6..05707511197d 100644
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
@@ -590,31 +591,15 @@ MODULE_DEVICE_TABLE(of, kmb_of_match);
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
-
-	if (!kmb)
-		return 0;
 
-	drm_atomic_helper_resume(drm, kmb->state);
-	drm_kms_helper_poll_enable(drm);
-
-	return 0;
+	return drm_mode_config_helper_resume(drm);
 }
 
 static SIMPLE_DEV_PM_OPS(kmb_pm_ops, kmb_pm_suspend, kmb_pm_resume);
diff --git a/drivers/gpu/drm/kmb/kmb_drv.h b/drivers/gpu/drm/kmb/kmb_drv.h
index 52ec4c236982..1ef38e3734bc 100644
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
2.34.1

