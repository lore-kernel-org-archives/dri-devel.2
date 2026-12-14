Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DA6C606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 03:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MKyXKxM9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C8D2D10E47C;
	Mon, 14 Dec 2026 03:37:16 +0000 (UTC)
X-Greylist: delayed 386 seconds by postgrey-1.36 at gabe;
 Mon, 14 Dec 2026 03:37:10 UTC
Received: from proxy25211.mail.163.com (proxy25211.mail.163.com
 [103.129.252.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 02F9C10E0A1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 03:37:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=sL
 zFZ1ojWWxZ3KHifSXEcAOyr6sqON4mgeODSuEn9jM=; b=MKyXKxM9zB9/BS0ti8
 tmpziU6u5z/EZdOIkPk87J/vWSg6oxCPReCDYK3uz9Aq5ZFMHwKUC3S3m8mX1m1Q
 GbEKl8vB0FU5LWtWywThh4BCtD2hDReuGIEmsVehuVNX3ep0GIV+yJrabQZKdHzd
 RjL1jJJie+Hb9FAWqzhfbNZBc=
Received: from localhost.localdomain (unknown [])
 by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id
 _____wDnF2IRYh9rNea6Pg--.63261S3; 
 Mon, 14 Dec 2026 11:27:17 +0800 (CST)
From: oushixiong1025@163.com
To: Thomas Zimmermann <tzimmermann@suse.de>
Cc: Dave Airlie <airlied@redhat.com>, Sean Paul <sean@poorly.run>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Shixiong Ou <oushixiong@kylinos.cn>
Subject: [PATCH 2/2] [RFC] drm/udl: Defer damage upload to a plane damage
 worker
Date: Mon, 14 Dec 2026 11:27:12 +0800
Message-Id: <20261214032712.270540-2-oushixiong1025@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261214032712.270540-1-oushixiong1025@163.com>
References: <20261214032712.270540-1-oushixiong1025@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDnF2IRYh9rNea6Pg--.63261S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxtrykWF13AF1ktr4xGFWxZwb_yoWxZry3pF
 45AF98trW5tFs8Wa47Cw42yrW3Ca1xKa48KrW8G39a9F15Kry7Cas5AF93uF45JrWDW3W3
 Xr9FyryDC3Wjkr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jI1v3UUUUU=
X-CM-SenderInfo: xrxvxxx0lr0wirqskqqrwthudrp/xtbC4hVAT2sfYhUbEwAA3z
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shixiong Ou <oushixiong@kylinos.cn>

Convert udl to drm_plane_damage_worker. The USB transfer no longer runs
from atomic_update(), but from a workqueue at a rate limited by the
display refresh. Drop the shadow-plane state, which is no longer needed
now that the worker maps the framebuffer itself.

Cancel pending damage flushes on suspend and before tearing down the
URB list.

Signed-off-by: Shixiong Ou <oushixiong@kylinos.cn>
---
 drivers/gpu/drm/udl/udl_drv.c     |  3 ++
 drivers/gpu/drm/udl/udl_drv.h     |  3 ++
 drivers/gpu/drm/udl/udl_main.c    |  3 ++
 drivers/gpu/drm/udl/udl_modeset.c | 62 +++++++++++++++----------------
 4 files changed, 39 insertions(+), 32 deletions(-)

diff --git a/drivers/gpu/drm/udl/udl_drv.c b/drivers/gpu/drm/udl/udl_drv.c
index 1922988625eb..11f202a6c5bb 100644
--- a/drivers/gpu/drm/udl/udl_drv.c
+++ b/drivers/gpu/drm/udl/udl_drv.c
@@ -29,6 +29,9 @@ static int udl_usb_suspend(struct usb_interface *interface,
 	if (ret)
 		return ret;
 
+	/* Stop damage flushing before the USB device goes to sleep */
+	drm_plane_damage_worker_cleanup(&udl->damage_worker);
+
 	udl_sync_pending_urbs(udl);
 	return 0;
 }
diff --git a/drivers/gpu/drm/udl/udl_drv.h b/drivers/gpu/drm/udl/udl_drv.h
index 145bb95ccc48..6e8c94ec2eea 100644
--- a/drivers/gpu/drm/udl/udl_drv.h
+++ b/drivers/gpu/drm/udl/udl_drv.h
@@ -16,6 +16,7 @@
 
 #include <drm/drm_connector.h>
 #include <drm/drm_crtc.h>
+#include <drm/drm_plane_damage_worker.h>
 #include <drm/drm_device.h>
 #include <drm/drm_encoder.h>
 #include <drm/drm_framebuffer.h>
@@ -59,6 +60,8 @@ struct udl_device {
 	struct drm_connector connector;
 
 	struct urb_list urbs;
+
+	struct drm_plane_damage_worker damage_worker;
 };
 
 #define to_udl(x) container_of(x, struct udl_device, drm)
diff --git a/drivers/gpu/drm/udl/udl_main.c b/drivers/gpu/drm/udl/udl_main.c
index 17950fe3a0ec..9e6aaf1a7b95 100644
--- a/drivers/gpu/drm/udl/udl_main.c
+++ b/drivers/gpu/drm/udl/udl_main.c
@@ -380,6 +380,9 @@ int udl_init(struct udl_device *udl)
 
 int udl_drop_usb(struct udl_device *udl)
 {
+	/* No more damage flushes once the URB list is gone */
+	drm_plane_damage_worker_cleanup(&udl->damage_worker);
+
 	udl_free_urb_list(udl);
 
 	return 0;
diff --git a/drivers/gpu/drm/udl/udl_modeset.c b/drivers/gpu/drm/udl/udl_modeset.c
index 02138457a97b..3196ab5a7a0d 100644
--- a/drivers/gpu/drm/udl/udl_modeset.c
+++ b/drivers/gpu/drm/udl/udl_modeset.c
@@ -9,15 +9,15 @@
  */
 
 #include <linux/bitfield.h>
+#include <linux/iosys-map.h>
 
 #include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_crtc_helper.h>
-#include <drm/drm_damage_helper.h>
+#include <drm/drm_plane_damage_worker.h>
 #include <drm/drm_drv.h>
 #include <drm/drm_edid.h>
 #include <drm/drm_fourcc.h>
-#include <drm/drm_gem_atomic_helper.h>
 #include <drm/drm_gem_framebuffer_helper.h>
 #include <drm/drm_gem_shmem_helper.h>
 #include <drm/drm_modeset_helper_vtables.h>
@@ -202,12 +202,12 @@ static long udl_log_cpp(unsigned int cpp)
 }
 
 static int udl_handle_damage(struct drm_framebuffer *fb,
-			     const struct iosys_map *map,
+			     const struct iosys_map *data,
 			     const struct drm_rect *clip)
 {
 	struct drm_device *dev = fb->dev;
 	struct udl_device *udl = to_udl(dev);
-	void *vaddr = map->vaddr; /* TODO: Use mapping abstraction properly */
+	void *vaddr = data->vaddr; /* TODO: Use mapping abstraction properly */
 	int i, ret;
 	char *cmd;
 	struct urb *urb;
@@ -249,6 +249,22 @@ static int udl_handle_damage(struct drm_framebuffer *fb,
 	return 0;
 }
 
+/*
+ * Flush callback of the damage worker. Uploads the accumulated damage
+ * area from the framebuffer's current content to the device.
+ */
+static void udl_damage_flush(struct drm_plane_damage_worker *worker,
+			     struct drm_framebuffer *fb,
+			     struct iosys_map *data,
+			     const struct drm_rect *clip)
+{
+	int ret;
+
+	ret = udl_handle_damage(fb, data, clip);
+	if (ret)
+		drm_warn(fb->dev, "Failed to flush plane damage: %d\n", ret);
+}
+
 /*
  * Primary plane
  */
@@ -282,38 +298,15 @@ static int udl_primary_plane_helper_atomic_check(struct drm_plane *plane,
 static void udl_primary_plane_helper_atomic_update(struct drm_plane *plane,
 						   struct drm_atomic_commit *state)
 {
-	struct drm_device *dev = plane->dev;
-	struct drm_plane_state *plane_state = drm_atomic_get_new_plane_state(state, plane);
-	struct drm_shadow_plane_state *shadow_plane_state = to_drm_shadow_plane_state(plane_state);
-	struct drm_framebuffer *fb = plane_state->fb;
+	struct udl_device *udl = to_udl(plane->dev);
 	struct drm_plane_state *old_plane_state = drm_atomic_get_old_plane_state(state, plane);
-	struct drm_atomic_helper_damage_iter iter;
-	struct drm_rect damage;
-	int ret, idx;
-
-	if (!fb)
-		return; /* no framebuffer; plane is disabled */
-
-	ret = drm_gem_fb_begin_cpu_access(fb, DMA_FROM_DEVICE);
-	if (ret)
-		return;
-
-	if (!drm_dev_enter(dev, &idx))
-		goto out_drm_gem_fb_end_cpu_access;
-
-	drm_atomic_helper_damage_iter_init(&iter, old_plane_state, plane_state);
-	drm_atomic_for_each_plane_damage(&iter, &damage) {
-		udl_handle_damage(fb, &shadow_plane_state->data[0], &damage);
-	}
-
-	drm_dev_exit(idx);
+	struct drm_plane_state *plane_state = drm_atomic_get_new_plane_state(state, plane);
 
-out_drm_gem_fb_end_cpu_access:
-	drm_gem_fb_end_cpu_access(fb, DMA_FROM_DEVICE);
+	drm_plane_damage_worker_update(&udl->damage_worker, old_plane_state,
+				       plane_state);
 }
 
 static const struct drm_plane_helper_funcs udl_primary_plane_helper_funcs = {
-	DRM_GEM_SHADOW_PLANE_HELPER_FUNCS,
 	.atomic_check = udl_primary_plane_helper_atomic_check,
 	.atomic_update = udl_primary_plane_helper_atomic_update,
 };
@@ -322,7 +315,9 @@ static const struct drm_plane_funcs udl_primary_plane_funcs = {
 	.update_plane = drm_atomic_helper_update_plane,
 	.disable_plane = drm_atomic_helper_disable_plane,
 	.destroy = drm_plane_cleanup,
-	DRM_GEM_SHADOW_PLANE_FUNCS,
+	.atomic_create_state = drm_atomic_helper_plane_create_state,
+	.atomic_duplicate_state = drm_atomic_helper_plane_duplicate_state,
+	.atomic_destroy_state = drm_atomic_helper_plane_destroy_state,
 };
 
 /*
@@ -543,6 +538,9 @@ int udl_modeset_init(struct udl_device *udl)
 	ret = drm_mode_config_create_initial_state(dev);
 	if (ret)
 		return ret;
+
+	drm_plane_damage_worker_init(&udl->damage_worker, dev, udl_damage_flush);
+
 	drmm_kms_helper_poll_init(dev);
 
 	return 0;
-- 
2.25.1


No virus found
		Checked by Hillstone Network AntiVirus

