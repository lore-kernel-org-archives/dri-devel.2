Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B64AB606A321
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 08:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yGw8/WMf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 24C6910E7FC;
	Sun,  6 Dec 2026 08:11:16 +0000 (UTC)
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com
 [209.85.210.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A67D310E7FC
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 08:11:09 +0000 (UTC)
Received: by mail-pf1-f180.google.com with SMTP id
 d2e1a72fcca58-8e060f22dc2so240404b3a.0
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 00:11:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796544669; x=1797149469; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3f4RZkzH1bE1FAJCL9oqE3urxdkw9tLV2rjzrpb4VZM=;
 b=yGw8/WMf9zGYeuNVi9/EVJg1NgArnh78dVkkZ8J2Hpz+eDquqGoeGzUzbRObwbYgMY
 pnk6nLkI4pjRw0ePMGHnhDP0IdAshMKW7YZc2jO4DC+t43HQQo3Ml6B3hXFODWE5sbt2
 6iiAz+gJL6Mh3rXCyawk6uhFslRzsBREwNAlkKLNze/x8QKAEhynNHjnnsW1WT3szdVS
 U/W9grwTQuT9Ds4dFkkHTNYaU9Rvq4MYFDdvGNpRetSJDtxrshROdIWC5PnqMl5+K6Dk
 JJRTtB3t3wn4iU3mKxqlfcJljqC7j/iaFGDBGnPOLzSh1Do+NmFUwMoPTLhyzud5QDfy
 USUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796544669; x=1797149469;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3f4RZkzH1bE1FAJCL9oqE3urxdkw9tLV2rjzrpb4VZM=;
 b=gmKU2HRzt2xY7mY1vnnH+3Fg2dOkxSbGHERPmnWFjBXLGgYSRs7QDLyUlAX+gmOr3H
 LYa8yPcmR1XmHafdxwMTNtZVP82Ddsi/6ujdaP+9HIcAZMK2abP4khyDFmOvpxEuZgb4
 KMY6Uf2qojzQyAhsOr6WkHSDsd3sU4wEmDrXRHMp/opQ1R7StFdWnAU4j8zc2M2Os7VD
 hYqhBL0NLpIUeP5Ai4RO+yoNjCaHCEsV6XX+JprhFgA6uett33JYu7By/clWYOyBLQwV
 rgu7EkLze7kWmI++XIfJ6FtT7UKqLXjFNOej4tsH6jvrLISJLSWCYD3YlaRH1z6KfqBZ
 upIg==
X-Gm-Message-State: AB4q+uG8CZXwdrhUKXKqTc/oAF37R+8PWD45PCBeN9ymr3iszPzWpsRX
 foRxt6uP/8m6vMIpWHPzt5W9L16IgtW7PtNFeKAEG+RkwZJyhB/sdyJTLngy7euK
X-Gm-Gg: AZFdTZeE9Rp8Ad5iLhqYT4vhgsWIXZECHT8bc+A2ZvtKs4ZdrTpQshRan7J/eOI/hyG
 1v/XBVd4cNGC9jGGyBJedexnNPnr8Ze+NgscDIss1kzFu7I7tqRqFOJlqm1b/T0jRqh2NNS4HEc
 jpQ0FlSNawnEJu70SHrWZFIpLUd0SS2XgZbvABtHLxaQQbaGrPciPyVI87UOevWq7IOfptuphjr
 tXlLe6MTGQ3erhaTjZUnn8SdE+FrWamCj3QjFv9H2J7Tpb5QbmfQMQI4DxVcaC5Ap0ikcdYQvlq
 Dcc8mxiTrA3urozdULkdvK24v8whjhCBbMOocingds5mFafujp528JWgreU0bnI/Ulawn/goWkL
 l/mM+1dfp15OcYQEbPYRnKvn0YkqX00ArxCTE1vkzcZU92sHkxh9HFjqQPFhWJTzrtyD3E+yteX
 6d/jgfodb8izzyCyDT6zUf12ynNW9DZV7SVtUNCy7wDFFe7vQVI4pvFubv9QTsDQfyWEly9dowG
 W2qkfLN3KNSkUQ//wMz5FV0kONkftlDOUJAX/qCQS3dHlbUFMZPHg/WIbVGSiARNUsM2mjz4eTU
 rE9JnuA68ShoYE+Mt6hcHodYpesD9UfYDaKY2g/ZnZuJ8J0jQlQNsQ+Tcu29DnRCSNs7V4ip+Fu
 0NFroiYr1GrEu75jWvgdZiPafAG4/2yvdqhmiK6qR
X-Received: by 2002:a17:90b:2590:b0:3ac:a11a:7c7f with SMTP id
 98e67ed59e1d1-3b5e0622a0fmr5719639a91.23.1796544668974; 
 Sun, 06 Dec 2026 00:11:08 -0800 (PST)
Received: from hostname.tail4fb79.ts.net
 ([2401:7400:c804:b668:a144:150d:733a:5ba2])
 by smtp.googlemail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d78d88sm17613202a91.13.2026.12.06.00.11.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 00:11:08 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, linux-kernel@vger.kernel.org
Subject: [PATCH v4 3/4] drm/ms91xx: Add atomic modesetting and USB framebuffer
 transfers
Date: Sun,  6 Dec 2026 16:10:13 +0800
Message-ID: <20261206081017.109737-4-hjf3108@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206081017.109737-1-hjf3108@gmail.com>
References: <20261206081017.109737-1-hjf3108@gmail.com>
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

Add atomic modesetting and stream packed UYVY damage rectangles over
a ring of 128 KiB bulk URBs. Clip damage to the visible source and
use scanout-relative offsets and whole UYVY pixel pairs. Convert
groups of complete rows with drm_fb_xrgb8888_to_uyvy() so no row
spans two URBs. Send the frame trailer in its own URB.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/gpu/drm/ms91xx/ms91xx_drv.c      | 497 +++++++++++++++++++++++
 drivers/gpu/drm/ms91xx/ms91xx_transfer.c | 257 ++++++++++++
 2 files changed, 754 insertions(+)
 create mode 100644 drivers/gpu/drm/ms91xx/ms91xx_drv.c
 create mode 100644 drivers/gpu/drm/ms91xx/ms91xx_transfer.c

diff --git a/drivers/gpu/drm/ms91xx/ms91xx_drv.c b/drivers/gpu/drm/ms91xx/ms91xx_drv.c
new file mode 100644
index 000000000000..f19698fc9bf1
--- /dev/null
+++ b/drivers/gpu/drm/ms91xx/ms91xx_drv.c
@@ -0,0 +1,497 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2022-2026 Ho Jie Feng <hjf3108@gmail.com>
+ */
+
+#include <linux/array_size.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/errno.h>
+#include <linux/fs.h>
+#include <linux/limits.h>
+#include <linux/minmax.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/pm.h>
+#include <linux/types.h>
+#include <linux/usb.h>
+
+#include <drm/clients/drm_client_setup.h>
+#include <drm/drm_atomic.h>
+#include <drm/drm_atomic_helper.h>
+#include <drm/drm_atomic_state_helper.h>
+#include <drm/drm_crtc_helper.h>
+#include <drm/drm_damage_helper.h>
+#include <drm/drm_drv.h>
+#include <drm/drm_fbdev_shmem.h>
+#include <drm/drm_file.h>
+#include <drm/drm_fourcc.h>
+#include <drm/drm_framebuffer.h>
+#include <drm/drm_gem.h>
+#include <drm/drm_gem_atomic_helper.h>
+#include <drm/drm_gem_framebuffer_helper.h>
+#include <drm/drm_gem_shmem_helper.h>
+#include <drm/drm_ioctl.h>
+#include <drm/drm_managed.h>
+#include <drm/drm_mode_config.h>
+#include <drm/drm_modes.h>
+#include <drm/drm_modeset_helper.h>
+#include <drm/drm_modeset_helper_vtables.h>
+#include <drm/drm_probe_helper.h>
+#include <drm/drm_print.h>
+#include <drm/drm_rect.h>
+
+#include "ms91xx.h"
+
+static int ms91xx_usb_suspend(struct usb_interface *interface,
+			      pm_message_t message)
+{
+	struct ms91xx_device *ms91xx = usb_get_intfdata(interface);
+	int ret;
+
+	ret = drm_mode_config_helper_suspend(&ms91xx->drm);
+	if (ret)
+		return ret;
+
+	ms91xx_stop_io(ms91xx);
+	return 0;
+}
+
+static int ms91xx_usb_resume(struct usb_interface *interface)
+{
+	struct ms91xx_device *ms91xx = usb_get_intfdata(interface);
+
+	return drm_mode_config_helper_resume(&ms91xx->drm);
+}
+
+DEFINE_DRM_GEM_FOPS(ms91xx_driver_fops);
+
+static const struct drm_driver ms91xx_drm_driver = {
+	.driver_features = DRIVER_ATOMIC | DRIVER_GEM | DRIVER_MODESET,
+
+	/* GEM hooks */
+	.fops = &ms91xx_driver_fops,
+	DRM_GEM_SHMEM_DRIVER_OPS,
+	DRM_FBDEV_SHMEM_DRIVER_OPS,
+
+	.name = DRIVER_NAME,
+	.desc = DRIVER_DESC,
+	.major = DRIVER_MAJOR,
+	.minor = DRIVER_MINOR,
+};
+
+static const struct drm_mode_config_funcs ms91xx_mode_config_funcs = {
+	.fb_create = drm_gem_fb_create_with_dirty,
+	.atomic_check = drm_atomic_helper_check,
+	.atomic_commit = drm_atomic_helper_commit,
+};
+
+static const struct drm_mode_config_helper_funcs
+ms91xx_mode_config_helper_funcs = {
+	.atomic_commit_tail = drm_atomic_helper_commit_tail_rpm,
+};
+
+static const struct ms91xx_mode ms91xx_mode_list[] = {
+	/* Found in captures of the Windows driver and dumped from device */
+	MS91XX_MODE(720,   480, 60, 0x02), /* 60.00 Hz */
+	MS91XX_MODE(720,   576, 50, 0x11), /* 50.00 Hz */
+	MS91XX_MODE(1280,  720, 50, 0x13), /* 50.00 Hz */
+	MS91XX_MODE(1920, 1080, 50, 0x1f), /* 50.00 Hz */
+	MS91XX_MODE(1920, 1080, 30, 0x22), /* 30.00 Hz */
+	MS91XX_MODE(640,   480, 60, 0x40), /* 59.94 Hz */
+	MS91XX_MODE(800,   600, 60, 0x42), /* 60.32 Hz */
+	MS91XX_MODE(800,   600, 75, 0x44), /* 75.00 Hz */
+	MS91XX_MODE(1024,  768, 60, 0x47), /* 60.00 Hz */
+	MS91XX_MODE(1024,  768, 75, 0x49), /* 75.03 Hz */
+	MS91XX_MODE(1152,  864, 60, 0x4c), /* 60.00 Hz */
+	MS91XX_MODE(1280,  600, 60, 0x4e), /* 60.00 Hz */
+	MS91XX_MODE(1280,  720, 60, 0x4f), /* 60.00 Hz */
+	MS91XX_MODE(1280,  768, 60, 0x54), /* 59.87 Hz */
+	MS91XX_MODE(1280,  768, 75, 0x56), /* 74.89 Hz */
+	MS91XX_MODE(1280,  800, 60, 0x57), /* 59.81 Hz */
+	MS91XX_MODE(1280,  960, 60, 0x5b), /* 60.00 Hz */
+	MS91XX_MODE(1280, 1024, 60, 0x60), /* 60.02 Hz */
+	MS91XX_MODE(1280, 1024, 75, 0x61), /* 75.02 Hz */
+	MS91XX_MODE(1360,  768, 60, 0x64), /* 60.02 Hz */
+	MS91XX_MODE(1366,  768, 60, 0x66), /* 59.79 Hz */
+	MS91XX_MODE(1400, 1050, 60, 0x67), /* 59.98 Hz */
+	MS91XX_MODE(1440,  900, 60, 0x6b), /* 59.89 Hz */
+	MS91XX_MODE(1600, 1200, 60, 0x73), /* 60.00 Hz */
+	MS91XX_MODE(1680, 1050, 60, 0x78), /* 59.95 Hz */
+	MS91XX_MODE(1920, 1080, 60, 0x81), /* 60.00 Hz */
+};
+
+static const struct ms91xx_mode *
+ms91xx_get_mode(struct ms91xx_device *ms91xx,
+		const struct drm_display_mode *mode)
+{
+	unsigned int i;
+	int width = mode->hdisplay;
+	int height = mode->vdisplay;
+	int hz = drm_mode_vrefresh(mode);
+
+	for (i = 0; i < ms91xx->num_custom_modes; i++) {
+		const struct ms91xx_mode *custom_mode =
+			&ms91xx->custom_modes[i].mode;
+
+		if ((ms91xx->custom_modes[i].display_mode.flags ^ mode->flags) &
+		    DRM_MODE_FLAG_INTERLACE)
+			continue;
+
+		if (custom_mode->width == width &&
+		    custom_mode->height == height &&
+		    custom_mode->hz == hz)
+			return custom_mode;
+	}
+
+	if (mode->flags & DRM_MODE_FLAG_INTERLACE)
+		return NULL;
+
+	for (i = 0; i < ARRAY_SIZE(ms91xx_mode_list); i++) {
+		if (ms91xx_mode_list[i].width == width &&
+		    ms91xx_mode_list[i].height == height &&
+		    ms91xx_mode_list[i].hz == hz) {
+			return &ms91xx_mode_list[i];
+		}
+	}
+	return NULL;
+}
+
+static int ms91xx_plane_atomic_check(struct drm_plane *plane,
+				     struct drm_atomic_commit *state)
+{
+	struct drm_plane_state *old_plane_state;
+	struct drm_plane_state *new_plane_state;
+	struct drm_crtc_state *crtc_state = NULL;
+
+	old_plane_state = drm_atomic_get_old_plane_state(state, plane);
+	new_plane_state = drm_atomic_get_new_plane_state(state, plane);
+	if (new_plane_state->crtc)
+		crtc_state = drm_atomic_get_new_crtc_state(state,
+							   new_plane_state->crtc);
+
+	/*
+	 * A mode set does change how the device interprets the framebuffer
+	 * so ask for a full plane update for the first frame after one.
+	 */
+	new_plane_state->ignore_damage_clips =
+		old_plane_state->fb != new_plane_state->fb ||
+		(crtc_state && drm_atomic_crtc_needs_modeset(crtc_state));
+
+	return drm_atomic_helper_check_plane_state(new_plane_state, crtc_state,
+						   DRM_PLANE_NO_SCALING,
+						   DRM_PLANE_NO_SCALING, false, false);
+}
+
+static void ms91xx_clear_rect(struct drm_rect *rect)
+{
+	rect->x1 = INT_MAX;
+	rect->y1 = INT_MAX;
+	rect->x2 = 0;
+	rect->y2 = 0;
+}
+
+static void ms91xx_merge_rects(struct drm_rect *dest, struct drm_rect *r1,
+			       struct drm_rect *r2)
+{
+	dest->x1 = min(r1->x1, r2->x1);
+	dest->y1 = min(r1->y1, r2->y1);
+	dest->x2 = max(r1->x2, r2->x2);
+	dest->y2 = max(r1->y2, r2->y2);
+}
+
+static void ms91xx_plane_atomic_update(struct drm_plane *plane,
+				       struct drm_atomic_commit *state)
+{
+	struct drm_plane_state *old_plane_state;
+	struct drm_plane_state *new_plane_state;
+	struct drm_crtc_state *new_crtc_state;
+	struct drm_shadow_plane_state *shadow_plane_state;
+	struct ms91xx_device *ms91xx = to_ms91xx(plane->dev);
+	struct drm_rect current_rect, rect, src;
+
+	old_plane_state = drm_atomic_get_old_plane_state(state, plane);
+	new_plane_state = drm_atomic_get_new_plane_state(state, plane);
+
+	if (!new_plane_state->fb)
+		return;
+	new_crtc_state = drm_atomic_get_new_crtc_state(state,
+						       new_plane_state->crtc);
+	shadow_plane_state = to_drm_shadow_plane_state(new_plane_state);
+
+	/* Damage from the previous mode may not fit the new framebuffer. */
+	if (drm_atomic_crtc_needs_modeset(new_crtc_state))
+		ms91xx_clear_rect(&ms91xx->update_rect);
+
+	/* The device accepts only one rectangle per vblank. */
+	if (drm_atomic_helper_damage_merged(old_plane_state, new_plane_state,
+					    &current_rect)) {
+		drm_rect_fp_to_int(&src, &new_plane_state->src);
+		if (!drm_rect_intersect(&current_rect, &src))
+			return;
+
+		/*
+		 * The device double buffers, so we need to send the update
+		 * rects of the last two frames.
+		 */
+		ms91xx_merge_rects(&rect, &current_rect, &ms91xx->update_rect);
+		drm_rect_intersect(&rect, &src);
+		if (ms91xx_fb_send_rect(new_plane_state->fb,
+				       &shadow_plane_state->data[0],
+				       &shadow_plane_state->fmtcnv_state,
+				       &rect, &src)) {
+			/* In case of error, merge the rects to update later */
+			ms91xx->update_rect = rect;
+		} else {
+			ms91xx->update_rect = current_rect;
+		}
+	}
+}
+
+static const struct drm_plane_helper_funcs ms91xx_plane_helper_funcs = {
+	DRM_GEM_SHADOW_PLANE_HELPER_FUNCS,
+	.atomic_check = ms91xx_plane_atomic_check,
+	.atomic_update = ms91xx_plane_atomic_update,
+};
+
+static const struct drm_plane_funcs ms91xx_plane_funcs = {
+	.update_plane = drm_atomic_helper_update_plane,
+	.disable_plane = drm_atomic_helper_disable_plane,
+	.destroy = drm_plane_cleanup,
+	DRM_GEM_SHADOW_PLANE_FUNCS,
+};
+
+static void ms91xx_crtc_atomic_enable(struct drm_crtc *crtc,
+				      struct drm_atomic_commit *state)
+{
+	struct drm_crtc_state *crtc_state =
+		drm_atomic_get_new_crtc_state(state, crtc);
+	struct drm_device *dev = crtc->dev;
+	struct ms91xx_device *ms91xx = to_ms91xx(dev);
+	const struct ms91xx_mode *ms_mode;
+	int ret;
+
+	ms91xx_stop_io(ms91xx);
+
+	ret = ms91xx_power_on(ms91xx);
+	if (ret) {
+		drm_dbg(dev, "failed to power on display: %d\n", ret);
+		return;
+	}
+
+	ms_mode = ms91xx_get_mode(ms91xx, &crtc_state->mode);
+	if (!ms_mode) {
+		drm_dbg(dev, "unsupported mode passed to CRTC enable\n");
+		return;
+	}
+
+	ret = ms91xx_set_resolution(ms91xx, ms_mode);
+	if (ret)
+		drm_dbg(dev, "failed to set display mode: %d\n", ret);
+}
+
+static void ms91xx_crtc_atomic_disable(struct drm_crtc *crtc,
+				       struct drm_atomic_commit *state)
+{
+	struct drm_device *dev = crtc->dev;
+	struct ms91xx_device *ms91xx = to_ms91xx(dev);
+	int ret;
+
+	ms91xx_stop_io(ms91xx);
+	ret = ms91xx_power_off(ms91xx);
+	if (ret && ret != -ENODEV)
+		drm_dbg(dev, "failed to power off display: %d\n", ret);
+}
+
+static enum drm_mode_status
+ms91xx_crtc_mode_valid(struct drm_crtc *crtc,
+		       const struct drm_display_mode *mode)
+{
+	struct ms91xx_device *ms91xx = to_ms91xx(crtc->dev);
+	const struct ms91xx_mode *ms_mode = ms91xx_get_mode(ms91xx, mode);
+
+	if (!ms_mode)
+		return MODE_BAD;
+
+	return MODE_OK;
+}
+
+static const struct drm_crtc_helper_funcs ms91xx_crtc_helper_funcs = {
+	.mode_valid = ms91xx_crtc_mode_valid,
+	.atomic_check = drm_crtc_helper_atomic_check,
+	.atomic_enable = ms91xx_crtc_atomic_enable,
+	.atomic_disable = ms91xx_crtc_atomic_disable,
+};
+
+static const struct drm_crtc_funcs ms91xx_crtc_funcs = {
+	.atomic_create_state = drm_atomic_helper_crtc_create_state,
+	.destroy = drm_crtc_cleanup,
+	.set_config = drm_atomic_helper_set_config,
+	.page_flip = drm_atomic_helper_page_flip,
+	.atomic_duplicate_state = drm_atomic_helper_crtc_duplicate_state,
+	.atomic_destroy_state = drm_atomic_helper_crtc_destroy_state,
+};
+
+static const u32 ms91xx_plane_formats[] = {
+	DRM_FORMAT_XRGB8888,
+};
+
+static const u8 ms91xx_bulk_out_endpoints[] = {
+	MS91XX_BULK_OUT_ENDPOINT, 0
+};
+
+static int ms91xx_usb_probe(struct usb_interface *interface,
+			    const struct usb_device_id *id)
+{
+	int ret;
+	unsigned int i;
+	struct ms91xx_device *ms91xx;
+	struct drm_device *dev;
+	struct device *dma_dev;
+	struct usb_device *usbdev;
+
+	ms91xx = devm_drm_dev_alloc(&interface->dev, &ms91xx_drm_driver,
+				    struct ms91xx_device, drm);
+	if (IS_ERR(ms91xx))
+		return PTR_ERR(ms91xx);
+
+	ms91xx->intf = interface;
+	ret = devm_mutex_init(&interface->dev, &ms91xx->ctrl_lock);
+	if (ret)
+		return ret;
+
+	if (!usb_check_bulk_endpoints(interface, ms91xx_bulk_out_endpoints))
+		return -ENXIO;
+
+	ret = ms91xx_read_custom_timing(ms91xx);
+	if (ret < 0) {
+		drm_warn(&ms91xx->drm,
+			 "failed to read custom timing: %d\n", ret);
+	}
+	for (i = 0; i < ms91xx->num_custom_modes; i++) {
+		const struct ms91xx_mode *mode = &ms91xx->custom_modes[i].mode;
+
+		drm_info(&ms91xx->drm,
+			 "custom mode %dx%d@%d uses mode 0x%02x\n",
+			 mode->width, mode->height, mode->hz, mode->mode);
+	}
+
+	usbdev = interface_to_usbdev(interface);
+	ms91xx->bulk_pipe =
+		usb_sndbulkpipe(usbdev, MS91XX_BULK_OUT_ENDPOINT);
+	dev = &ms91xx->drm;
+
+	dma_dev = usb_intf_get_dma_device(interface);
+	if (dma_dev) {
+		drm_dev_set_dma_dev(dev, dma_dev);
+		put_device(dma_dev);
+	} else {
+		drm_warn(dev,
+			 "buffer sharing not supported\n"); /* not an error */
+	}
+	ret = drmm_mode_config_init(dev);
+	if (ret)
+		return ret;
+
+	dev->mode_config.min_width = 0;
+	dev->mode_config.max_width = MS91XX_MAX_WIDTH;
+	dev->mode_config.min_height = 0;
+	dev->mode_config.max_height = MS91XX_MAX_HEIGHT;
+	dev->mode_config.funcs = &ms91xx_mode_config_funcs;
+	dev->mode_config.helper_private = &ms91xx_mode_config_helper_funcs;
+
+	/* This stops weird behavior in the device */
+	ret = ms91xx_set_resolution(ms91xx, &ms91xx_mode_list[0]);
+	if (ret)
+		return ret;
+
+	ret = ms91xx_alloc_urbs(ms91xx);
+	if (ret)
+		return ret;
+
+	ret = drm_universal_plane_init(dev, &ms91xx->plane, 0,
+				       &ms91xx_plane_funcs,
+				       ms91xx_plane_formats,
+				       ARRAY_SIZE(ms91xx_plane_formats), NULL,
+				       DRM_PLANE_TYPE_PRIMARY, NULL);
+	if (ret)
+		goto err_free_urbs;
+
+	drm_plane_helper_add(&ms91xx->plane, &ms91xx_plane_helper_funcs);
+	drm_plane_enable_fb_damage_clips(&ms91xx->plane);
+	ms91xx_clear_rect(&ms91xx->update_rect);
+
+	ret = drm_crtc_init_with_planes(dev, &ms91xx->crtc, &ms91xx->plane,
+					NULL, &ms91xx_crtc_funcs, NULL);
+	if (ret)
+		goto err_free_urbs;
+
+	drm_crtc_helper_add(&ms91xx->crtc, &ms91xx_crtc_helper_funcs);
+
+	ret = ms91xx_connector_init(ms91xx);
+	if (ret)
+		goto err_free_urbs;
+
+	drm_mode_config_reset(dev);
+
+	usb_set_intfdata(interface, ms91xx);
+
+	drmm_kms_helper_poll_init(dev);
+
+	ret = drm_dev_register(dev, 0);
+	if (ret)
+		goto err_free_urbs;
+
+	drm_client_setup(dev, NULL);
+
+	return 0;
+
+err_free_urbs:
+	ms91xx_free_urbs(ms91xx);
+	return ret;
+}
+
+static void ms91xx_usb_disconnect(struct usb_interface *interface)
+{
+	struct ms91xx_device *ms91xx = usb_get_intfdata(interface);
+	struct drm_device *dev = &ms91xx->drm;
+
+	drm_dev_unplug(dev);
+	drm_atomic_helper_shutdown(dev);
+	ms91xx_free_urbs(ms91xx);
+}
+
+static void ms91xx_usb_shutdown(struct usb_interface *interface)
+{
+	struct ms91xx_device *ms91xx = usb_get_intfdata(interface);
+
+	drm_atomic_helper_shutdown(&ms91xx->drm);
+	ms91xx_stop_io(ms91xx);
+}
+
+static const struct usb_device_id id_table[] = {
+	/* USB 2 */
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x534d, 0x6021, 0xff, 0x00, 0x00) },
+	/* USB 2 Sometimes this PID will pop up */
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x534d, 0x0821, 0xff, 0x00, 0x00) },
+	/* USB 3 */
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x345f, 0x9132, 0xff, 0x00, 0x00) },
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x345f, 0x9133, 0xff, 0x00, 0x00) },
+	{ USB_DEVICE_AND_INTERFACE_INFO(0x345f, 0x9135, 0xff, 0x00, 0x00) },
+	{ }
+};
+MODULE_DEVICE_TABLE(usb, id_table);
+
+static struct usb_driver ms91xx_driver = {
+	.name = DRIVER_NAME,
+	.probe = ms91xx_usb_probe,
+	.disconnect = ms91xx_usb_disconnect,
+	.suspend = ms91xx_usb_suspend,
+	.resume = ms91xx_usb_resume,
+	.reset_resume = ms91xx_usb_resume,
+	.shutdown = ms91xx_usb_shutdown,
+	.id_table = id_table,
+};
+module_usb_driver(ms91xx_driver);
+MODULE_DESCRIPTION(DRIVER_DESC);
+MODULE_LICENSE("GPL");
diff --git a/drivers/gpu/drm/ms91xx/ms91xx_transfer.c b/drivers/gpu/drm/ms91xx/ms91xx_transfer.c
new file mode 100644
index 000000000000..06a28e3ef5e9
--- /dev/null
+++ b/drivers/gpu/drm/ms91xx/ms91xx_transfer.c
@@ -0,0 +1,257 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2022-2026 Ho Jie Feng <hjf3108@gmail.com>
+ */
+
+#include <asm/byteorder.h>
+#include <linux/align.h>
+#include <linux/atomic.h>
+#include <linux/completion.h>
+#include <linux/dma-direction.h>
+#include <linux/err.h>
+#include <linux/errno.h>
+#include <linux/gfp.h>
+#include <linux/iosys-map.h>
+#include <linux/jiffies.h>
+#include <linux/minmax.h>
+#include <linux/slab.h>
+#include <linux/string.h>
+#include <linux/types.h>
+#include <linux/unaligned.h>
+#include <linux/usb.h>
+
+#include <drm/drm_drv.h>
+#include <drm/drm_format_helper.h>
+#include <drm/drm_framebuffer.h>
+#include <drm/drm_gem_framebuffer_helper.h>
+#include <drm/drm_print.h>
+#include <drm/drm_rect.h>
+
+#include "ms91xx.h"
+
+#define MS91XX_BULK_TIMEOUT_MS	5000
+
+static void ms91xx_reset(struct ms91xx_device *ms91xx, int error)
+{
+	if (atomic_xchg(&ms91xx->needs_reset, 1))
+		return;
+
+	drm_err(&ms91xx->drm, "USB transfer failed: %d, resetting adapter\n",
+		error);
+	usb_queue_reset_device(ms91xx->intf);
+}
+
+static void ms91xx_urb_complete(struct urb *urb)
+{
+	struct ms91xx_transfer *transfer = urb->context;
+
+	switch (urb->status) {
+	case -ENOENT:
+	case -ECONNRESET:
+	case -ESHUTDOWN:
+		break;
+	case 0:
+		if (urb->actual_length == urb->transfer_buffer_length)
+			break;
+		fallthrough;
+	default:
+		ms91xx_reset(transfer->ms91xx, urb->status ?: -EIO);
+		break;
+	}
+
+	complete(&transfer->done);
+}
+
+static struct ms91xx_transfer *
+ms91xx_get_next_urb(struct ms91xx_device *ms91xx)
+{
+	struct ms91xx_transfer *transfer =
+		&ms91xx->transfers[ms91xx->next_transfer];
+
+	if (atomic_read(&ms91xx->needs_reset))
+		return ERR_PTR(-EIO);
+
+	if (!wait_for_completion_timeout(&transfer->done,
+					 msecs_to_jiffies(MS91XX_BULK_TIMEOUT_MS))) {
+		ms91xx_reset(ms91xx, -ETIMEDOUT);
+		return ERR_PTR(-ETIMEDOUT);
+	}
+
+	if (atomic_read(&ms91xx->needs_reset)) {
+		complete(&transfer->done);
+		return ERR_PTR(-EIO);
+	}
+
+	ms91xx->next_transfer =
+		(ms91xx->next_transfer + 1) % MS91XX_NUM_URBS;
+
+	return transfer;
+}
+
+static int ms91xx_submit_urb(struct ms91xx_transfer *transfer, size_t len)
+{
+	int ret;
+
+	transfer->urb->transfer_buffer_length = len;
+	ret = usb_submit_urb(transfer->urb, GFP_KERNEL);
+	if (ret) {
+		ms91xx_reset(transfer->ms91xx, ret);
+		complete(&transfer->done);
+	}
+
+	return ret;
+}
+
+void ms91xx_stop_io(struct ms91xx_device *ms91xx)
+{
+	unsigned int i;
+
+	for (i = 0; i < MS91XX_NUM_URBS; i++)
+		usb_kill_urb(ms91xx->transfers[i].urb);
+}
+
+void ms91xx_free_urbs(struct ms91xx_device *ms91xx)
+{
+	unsigned int i;
+
+	for (i = 0; i < MS91XX_NUM_URBS; i++) {
+		usb_kill_urb(ms91xx->transfers[i].urb);
+		usb_free_urb(ms91xx->transfers[i].urb);
+		ms91xx->transfers[i].urb = NULL;
+	}
+}
+
+int ms91xx_alloc_urbs(struct ms91xx_device *ms91xx)
+{
+	struct usb_device *udev = interface_to_usbdev(ms91xx->intf);
+	struct ms91xx_transfer *transfer;
+	struct urb *urb;
+	void *buf;
+	unsigned int i;
+
+	ms91xx->next_transfer = 0;
+	atomic_set(&ms91xx->needs_reset, 0);
+
+	for (i = 0; i < MS91XX_NUM_URBS; i++) {
+		transfer = &ms91xx->transfers[i];
+		transfer->ms91xx = ms91xx;
+		init_completion(&transfer->done);
+		complete(&transfer->done);
+
+		urb = usb_alloc_urb(0, GFP_KERNEL);
+		if (!urb)
+			goto err_free_urbs;
+		transfer->urb = urb;
+
+		buf = kmalloc(MS91XX_URB_BUF_SIZE, GFP_KERNEL);
+		if (!buf)
+			goto err_free_urbs;
+
+		usb_fill_bulk_urb(urb, udev, ms91xx->bulk_pipe, buf,
+				  MS91XX_URB_BUF_SIZE, ms91xx_urb_complete,
+				  transfer);
+		urb->transfer_flags |= URB_FREE_BUFFER;
+	}
+
+	return 0;
+
+err_free_urbs:
+	ms91xx_free_urbs(ms91xx);
+	return -ENOMEM;
+}
+
+static const u8 ms91xx_end_of_buffer[] = { 0xff, 0xc0, 0x00, 0x00,
+				    0x00, 0x00, 0x00, 0x00 };
+
+static void ms91xx_fb_xrgb8888_to_yuv422(void *dst,
+					 const struct iosys_map *src,
+					 struct drm_framebuffer *fb,
+					 const struct drm_rect *rect,
+					 struct drm_format_conv_state *fmtcnv_state)
+{
+	struct iosys_map dst_map;
+
+	iosys_map_set_vaddr(&dst_map, dst);
+	drm_fb_xrgb8888_to_uyvy(&dst_map, NULL, src, fb, rect, fmtcnv_state);
+}
+
+int ms91xx_fb_send_rect(struct drm_framebuffer *fb, const struct iosys_map *map,
+			struct drm_format_conv_state *fmtcnv_state,
+			const struct drm_rect *rect, const struct drm_rect *src)
+{
+	struct ms91xx_device *ms91xx = to_ms91xx(fb->dev);
+	struct ms91xx_frame_update_header *header;
+	struct ms91xx_transfer *transfer;
+	struct drm_rect clip;
+	struct iosys_map fb_map;
+	size_t len;
+	u32 position, dimensions;
+	unsigned int width, row_len;
+	int idx, ret, x1, x2, height, y, lines;
+
+	/* UYVY stores pixels in pairs. Expand damage to a complete pair. */
+	x1 = ALIGN_DOWN(rect->x1 - src->x1, 2);
+	x2 = ALIGN(rect->x2 - src->x1, 2);
+	width = x2 - x1;
+	height = drm_rect_height(rect);
+	row_len = width * 2;
+
+	if (!drm_dev_enter(&ms91xx->drm, &idx))
+		return -ENODEV;
+
+	if (!drm_format_conv_state_reserve(fmtcnv_state, width * sizeof(u32),
+					   GFP_KERNEL)) {
+		ret = -ENOMEM;
+		goto dev_exit;
+	}
+
+	ret = drm_gem_fb_begin_cpu_access(fb, DMA_FROM_DEVICE);
+	if (ret)
+		goto dev_exit;
+
+	transfer = ms91xx_get_next_urb(ms91xx);
+	if (IS_ERR(transfer)) {
+		ret = PTR_ERR(transfer);
+		goto end_cpu_access;
+	}
+
+	header = transfer->urb->transfer_buffer;
+	header->marker = cpu_to_be16(0xff00);
+	position = (x1 << 12) | (rect->y1 - src->y1);
+	dimensions = ((width & 0xfff) << 12) | (height & 0xfff);
+	put_unaligned_be24(position, header->position);
+	put_unaligned_be24(dimensions, header->dimensions);
+	len = sizeof(*header);
+
+	fb_map = IOSYS_MAP_INIT_OFFSET(map, rect->y1 * fb->pitches[0] +
+				     src->x1 * sizeof(u32));
+	drm_rect_init(&clip, x1, 0, width, height);
+	for (y = 0; y < height; y += lines) {
+		lines = min_t(int, height - y, (MS91XX_URB_BUF_SIZE - len) / row_len);
+		clip.y1 = y;
+		clip.y2 = y + lines;
+		ms91xx_fb_xrgb8888_to_yuv422(transfer->urb->transfer_buffer + len,
+					     &fb_map, fb, &clip, fmtcnv_state);
+		len += lines * row_len;
+
+		ret = ms91xx_submit_urb(transfer, len);
+		if (ret)
+			goto end_cpu_access;
+		transfer = ms91xx_get_next_urb(ms91xx);
+		if (IS_ERR(transfer)) {
+			ret = PTR_ERR(transfer);
+			goto end_cpu_access;
+		}
+		len = 0;
+	}
+
+	memcpy(transfer->urb->transfer_buffer, ms91xx_end_of_buffer,
+	       sizeof(ms91xx_end_of_buffer));
+	ret = ms91xx_submit_urb(transfer, sizeof(ms91xx_end_of_buffer));
+
+end_cpu_access:
+	drm_gem_fb_end_cpu_access(fb, DMA_FROM_DEVICE);
+dev_exit:
+	drm_dev_exit(idx);
+	return ret;
+}
-- 
2.55.0

