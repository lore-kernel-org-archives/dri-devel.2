Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68D1C606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 11:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=Pi19T/4A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C675410E1F7;
	Sat, 26 Dec 2026 11:16:13 +0000 (UTC)
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E070010E1F7
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 11:16:07 +0000 (UTC)
Received: from fencepost.gnu.org ([2001:470:142:3::e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <j@gnu.org>)
 id 1xhPks-0007Dl-R5; Sat, 26 Dec 2026 06:16:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
 s=fencepost-gnu-org; h=MIME-Version:References:Date:In-Reply-To:Subject:To:
 From; bh=OPtR6gNVNk8SemV2OgtLuZ4eM4ImkWhagun6vZfLL8U=; b=Pi19T/4Aq6TArWlZzfIN
 FUnPgQJ80PPdwESBP0qGiHvKzvbNJX7dqLtSqjUQ5pyG8GSjCMBVd7EuvgZms3Rn/j6Du4n1ocWb6
 Mgq2VK4EJ+RXym36LsQWa0kIDCZmgBbFgyJI3+cD941t/ScJdB1afE4b5/WSh6XSH8oEAZDbP71rh
 VZjerxNzUp1vJ+3ewwbSSdnDYtbmasrCE9Xyd3vPmTbQn8Z4SPJHZ2sizyzoZ8TNQuFXYRmpPj+0s
 ++qs8ctP2riPIQwr0jGjO8P+PtriS06gEcMeBUkLWVfc/IS7Ebvn39Zk8kvXKDwLy0dGWfddALiQ6
 Go+JUJVy3LvIEw==;
From: Anush Veeranala <j@gnu.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Helge Deller <deller@gmx.de>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Scott Wells <gscottwells@protonmail.com>,
 Craig Andrews <candrews@integralblue.com>,
 John Mehawej <john.mehawej@gmail.com>, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v7 2/3] drm/fb-helper: Keep blanked outputs off across restores
In-Reply-To: <cover.1798282399.git.j@gnu.org>
Date: Sat, 26 Dec 2026 16:44:45 +0530
Message-ID: <264634545fd15ac5d96b85317920ed79b474e3cb.1798282399.git.j@gnu.org>
References: <cover.1798282399.git.j@gnu.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When fbdev is blanked, drm_fb_helper_blank() commits the fbdev client's
modeset with the CRTCs inactive. A restore commits it again with them
active: drm_lastclose() runs one when the device's last user closes it,
and a hotplug event ends in one. fbcon isn't told and still counts the
console as blanked, so the display stays lit until a key is pressed.
Opening and closing the DRM device, as fwupd does, or plugging in a
display is enough.

Remember the requested DPMS mode even if a DRM master prevents the
commit. On atomic drivers, restore in that mode unless forced. Keep
legacy restores as they are, since legacy DPMS wouldn't apply a new
hotplug configuration. During an oops remember only the unblank, so
the next restore lights the console.

A forced restore for sysrq or a switch back to text mode still lights
the outputs and resets the mode to on if the commit succeeds. Consume
FB_ACTIVATE_KD_TEXT in drm_fb_helper_set_par(). While fbcon is
suspended there's no redraw to clear it, so a later mode change through
sysfs could force another restore. Restore unforced and directly on
hotplug, which doesn't hold the console lock to update info->var.

This depends on "fbcon: Keep a framebuffer's blank state in step with
the console", without which a restore can leave an unblanked console's
display dark.

Claude Code (Claude Opus 5.5) helped me identify the cause and write
this patch and its description, in a session I started to find out why
a blanked laptop panel stayed lit.

Fixes: bbb1e52402b2 ("drm/fb-helper: atomic restore_fbdev_mode()..")
Link: https://lore.kernel.org/r/jxSZB-mm5RDRBSJ5T_QZQ8fpytL0-9CGfU5YvGulxWrGAzaMem1KF_NacZXs49bsxONzoAZYNecuH4CEno9hFmQ3iqXnT1CCN4gs0vVUv_Q=@protonmail.com
Reported-by: Craig Andrews <candrews@integralblue.com>
Closes: https://lore.kernel.org/r/20261219004622.269963-1-candrews@integralblue.com
Tested-by: John Mehawej <john.mehawej@gmail.com>
Tested-by: Craig Andrews <candrews@integralblue.com>
Cc: stable@vger.kernel.org
Signed-off-by: Anush Veeranala <j@gnu.org>
---
 drivers/gpu/drm/clients/drm_fbdev_helper.c | 75 ++++++++++++++++++----
 include/drm/clients/drm_fbdev_helper.h     | 13 ++++
 2 files changed, 75 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/clients/drm_fbdev_helper.c b/drivers/gpu/drm/clients/drm_fbdev_helper.c
index 415764ee0..73f0db14c 100644
--- a/drivers/gpu/drm/clients/drm_fbdev_helper.c
+++ b/drivers/gpu/drm/clients/drm_fbdev_helper.c
@@ -89,6 +89,7 @@ __drm_fb_helper_restore_fbdev_mode_unlocked(struct drm_fb_helper *fb_helper,
 					    bool force)
 {
 	bool do_delayed;
+	int dpms_mode;
 	int ret;
 
 	if (!drm_fbdev_emulation || !fb_helper)
@@ -98,6 +99,7 @@ __drm_fb_helper_restore_fbdev_mode_unlocked(struct drm_fb_helper *fb_helper,
 		return 0;
 
 	mutex_lock(&fb_helper->lock);
+	dpms_mode = READ_ONCE(fb_helper->dpms_mode);
 	if (force) {
 		/*
 		 * Yes this is the _locked version which expects the master lock
@@ -105,6 +107,23 @@ __drm_fb_helper_restore_fbdev_mode_unlocked(struct drm_fb_helper *fb_helper,
 		 * racing here, see drm_fb_helper_set_par().
 		 */
 		ret = drm_client_modeset_commit_locked(&fb_helper->client);
+		/*
+		 * Forced restores light the outputs, blanked or not: fbcon
+		 * forces one when switching back to text mode and then
+		 * unblanks, and sysrq forces one to show the console. Later
+		 * restores, such as the delayed hotplug's below, keep them on.
+		 * A failed commit leaves them as they were.
+		 */
+		if (!ret)
+			WRITE_ONCE(fb_helper->dpms_mode, DRM_MODE_DPMS_ON);
+	} else if (dpms_mode != DRM_MODE_DPMS_ON &&
+		   drm_drv_uses_atomic_modeset(fb_helper->dev)) {
+		/*
+		 * Keep blanked outputs off. Legacy DPMS doesn't commit the
+		 * configuration, so legacy drivers keep committing it with the
+		 * outputs on.
+		 */
+		ret = drm_client_modeset_dpms(&fb_helper->client, dpms_mode);
 	} else {
 		ret = drm_client_modeset_commit(&fb_helper->client);
 	}
@@ -130,7 +149,9 @@ __drm_fb_helper_restore_fbdev_mode_unlocked(struct drm_fb_helper *fb_helper,
  *
  * This helper should be called from fbdev emulation's &drm_client_funcs.restore
  * callback. It ensures that the user isn't greeted with a black screen when the
- * userspace compositor releases the display device.
+ * userspace compositor releases the display device. On atomic drivers, if
+ * fbdev is blanked, the outputs stay off unless @force is set, which turns them
+ * on until the next blank request.
  *
  * Returns:
  * 0 on success, or a negative errno code otherwise.
@@ -141,13 +162,30 @@ int drm_fb_helper_restore_fbdev_mode_unlocked(struct drm_fb_helper *fb_helper, b
 }
 EXPORT_SYMBOL(drm_fb_helper_restore_fbdev_mode_unlocked);
 
-static void drm_fb_helper_dpms(struct fb_info *info, int dpms_mode)
+static int drm_fb_helper_dpms(struct fb_info *info, int dpms_mode)
 {
 	struct drm_fb_helper *fb_helper = info->par;
 
+	/*
+	 * Record the mode even when a DRM master keeps it from being
+	 * committed: fbcon counts the console blanked or unblanked all the
+	 * same, and the next restore applies it. An oops can't take the lock,
+	 * so record only the unblank it makes: a blank refused then that
+	 * fbcon doesn't count would turn an unblanked console's outputs off,
+	 * and one it counts is only left lit.
+	 */
+	if (oops_in_progress) {
+		if (dpms_mode == DRM_MODE_DPMS_ON)
+			WRITE_ONCE(fb_helper->dpms_mode, dpms_mode);
+		return -EBUSY;
+	}
+
 	mutex_lock(&fb_helper->lock);
+	WRITE_ONCE(fb_helper->dpms_mode, dpms_mode);
 	drm_client_modeset_dpms(&fb_helper->client, dpms_mode);
 	mutex_unlock(&fb_helper->lock);
+
+	return 0;
 }
 
 /**
@@ -157,32 +195,31 @@ static void drm_fb_helper_dpms(struct fb_info *info, int dpms_mode)
  */
 int drm_fb_helper_blank(int blank, struct fb_info *info)
 {
-	if (oops_in_progress)
-		return -EBUSY;
+	int ret = 0;
 
 	switch (blank) {
 	/* Display: On; HSync: On, VSync: On */
 	case FB_BLANK_UNBLANK:
-		drm_fb_helper_dpms(info, DRM_MODE_DPMS_ON);
+		ret = drm_fb_helper_dpms(info, DRM_MODE_DPMS_ON);
 		break;
 	/* Display: Off; HSync: On, VSync: On */
 	case FB_BLANK_NORMAL:
-		drm_fb_helper_dpms(info, DRM_MODE_DPMS_STANDBY);
+		ret = drm_fb_helper_dpms(info, DRM_MODE_DPMS_STANDBY);
 		break;
 	/* Display: Off; HSync: Off, VSync: On */
 	case FB_BLANK_HSYNC_SUSPEND:
-		drm_fb_helper_dpms(info, DRM_MODE_DPMS_STANDBY);
+		ret = drm_fb_helper_dpms(info, DRM_MODE_DPMS_STANDBY);
 		break;
 	/* Display: Off; HSync: On, VSync: Off */
 	case FB_BLANK_VSYNC_SUSPEND:
-		drm_fb_helper_dpms(info, DRM_MODE_DPMS_SUSPEND);
+		ret = drm_fb_helper_dpms(info, DRM_MODE_DPMS_SUSPEND);
 		break;
 	/* Display: Off; HSync: Off, VSync: Off */
 	case FB_BLANK_POWERDOWN:
-		drm_fb_helper_dpms(info, DRM_MODE_DPMS_OFF);
+		ret = drm_fb_helper_dpms(info, DRM_MODE_DPMS_OFF);
 		break;
 	}
-	return 0;
+	return ret;
 }
 EXPORT_SYMBOL(drm_fb_helper_blank);
 
@@ -372,6 +409,7 @@ void drm_fb_helper_prepare(struct drm_device *dev, struct drm_fb_helper *helper,
 	helper->funcs = funcs;
 	helper->dev = dev;
 	helper->preferred_bpp = preferred_bpp;
+	helper->dpms_mode = DRM_MODE_DPMS_ON;
 }
 EXPORT_SYMBOL(drm_fb_helper_prepare);
 
@@ -1193,8 +1231,7 @@ EXPORT_SYMBOL(drm_fb_helper_check_var);
  * @info: fbdev registered by the helper
  *
  * This will let fbcon do the mode init and is called at initialization time by
- * the fbdev core when registering the driver, and later on through the hotplug
- * callback.
+ * the fbdev core when registering the driver.
  */
 int drm_fb_helper_set_par(struct fb_info *info)
 {
@@ -1222,6 +1259,12 @@ int drm_fb_helper_set_par(struct fb_info *info)
 	 * an active drm master.
 	 */
 	force = var->activate & FB_ACTIVATE_KD_TEXT;
+	/*
+	 * A switch to text mode while fbcon is suspended skips the redraw
+	 * that clears this flag. A later mode change through sysfs could
+	 * then force another restore.
+	 */
+	var->activate &= ~FB_ACTIVATE_KD_TEXT;
 
 	__drm_fb_helper_restore_fbdev_mode_unlocked(fb_helper, force);
 
@@ -1826,7 +1869,13 @@ int drm_fb_helper_hotplug_event(struct drm_fb_helper *fb_helper)
 	drm_setup_crtcs_fb(fb_helper);
 	mutex_unlock(&fb_helper->lock);
 
-	drm_fb_helper_set_par(fb_helper->info);
+	/*
+	 * Not drm_fb_helper_set_par(), which reads and clears
+	 * FB_ACTIVATE_KD_TEXT in info->var, guarded by the console lock a
+	 * hotplug doesn't hold. A hotplug's restore is never forced.
+	 */
+	if (!oops_in_progress)
+		__drm_fb_helper_restore_fbdev_mode_unlocked(fb_helper, false);
 
 	return 0;
 }
diff --git a/include/drm/clients/drm_fbdev_helper.h b/include/drm/clients/drm_fbdev_helper.h
index 7575aaf34..5debf6a4e 100644
--- a/include/drm/clients/drm_fbdev_helper.h
+++ b/include/drm/clients/drm_fbdev_helper.h
@@ -187,6 +187,19 @@ struct drm_fb_helper {
 	 */
 	bool deferred_setup;
 
+	/**
+	 * @dpms_mode:
+	 *
+	 * DPMS mode of the last blank request, or %DRM_MODE_DPMS_ON after a
+	 * forced restore that committed. On atomic drivers, restores that
+	 * aren't forced keep the outputs in this mode, as nothing tells fbcon
+	 * that they turned them on.
+	 *
+	 * Protected by @lock, but written without it during an oops, so read
+	 * with READ_ONCE() and written with WRITE_ONCE().
+	 */
+	int dpms_mode;
+
 	/**
 	 * @preferred_bpp:
 	 *
-- 
2.47.3

