Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70063606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 19:24:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=d+iCLsJL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D2DC710F373;
	Thu, 24 Dec 2026 19:24:24 +0000 (UTC)
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9D6AF10F381
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 19:24:18 +0000 (UTC)
Received: from fencepost.gnu.org ([2001:470:142:3::e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <j@gnu.org>)
 id 1xgoQD-0003d7-GK; Thu, 24 Dec 2026 14:24:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
 s=fencepost-gnu-org; h=MIME-Version:References:Date:In-Reply-To:Subject:To:
 From; bh=Jn0K+fudUzjIPf+5yoLgDWOqHPfQRm5RoumGBl07X0c=; b=d+iCLsJLVS3p/WM6BbMK
 utFu9FQv5g5qieA3v1UhqTPkesqKw1kEhVqhN/nKYSISDzHSeiJEP/W3NtDCfT2Wa9M6moEwOMDSa
 Sq2qdSaO9iJC6G+vnnTLKGAgSwgk1JYrJyOG0I4ry3Fnii8UldhZ50qGl3xDxkgh6OYYB4unJqeL2
 NYVbmPYd8LHbOk9HOJTPr2bdw75Lt3uCUGmeLEL9ZGgHHHNBk6qJAhHaIJrhXqZgCCGe0J+I+0w9q
 egNEy+/qX/9nG5c31NX23lYUdjbU7VTvfMwKT7NYpTOWNiv4vnHT+q3qtGpyjohSV4AeWmuymkYhS
 4e1B4FbSHzKkdw==;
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
Subject: [PATCH v6 3/3] drm/fb-helper: Keep blanked outputs off across pans
In-Reply-To: <cover.1798137943.git.j@gnu.org>
Date: Fri, 25 Dec 2026 00:53:27 +0530
Message-ID: <25758dd64b9ea382357863a8bb40499a023e2334.1798137943.git.j@gnu.org>
References: <cover.1798137943.git.j@gnu.org>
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On atomic drivers, a pan commits the fbdev client's modeset with the
CRTCs active, which lights a blanked fbdev's outputs without telling
fbcon. fbcon pans on a switch between text consoles, which doesn't
unblank the console, and fb_set_var() pans after each mode set, so
running chvt is enough to light a blanked display until a key is
pressed.

While fb_helper->dpms_mode isn't on, check the new offsets with
drm_client_modeset_check(), so that offsets a CRTC can't show are still
refused, and skip the commit, leaving the offsets stored in the
client's modesets. Committing them with the CRTCs inactive would need a
drm_client_modeset_dpms() for callers that hold the master lock, as
drm_fb_helper_pan_display() does.

Claude Code (Claude Opus 5.5) helped me identify the cause and write
this patch and its description, in a session I started to find out why
a blanked laptop panel stayed lit.

Fixes: 1edf0269f02d ("drm/fb-helper: atomic pan_display()..")
Cc: stable@vger.kernel.org
Signed-off-by: Anush Veeranala <j@gnu.org>
---
 drivers/gpu/drm/clients/drm_fbdev_helper.c | 14 +++++++++++++-
 include/drm/clients/drm_fbdev_helper.h     |  6 +++---
 2 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/clients/drm_fbdev_helper.c b/drivers/gpu/drm/clients/drm_fbdev_helper.c
index 003609aa9..8dcabfbd4 100644
--- a/drivers/gpu/drm/clients/drm_fbdev_helper.c
+++ b/drivers/gpu/drm/clients/drm_fbdev_helper.c
@@ -1285,7 +1285,16 @@ static int pan_display_atomic(struct fb_var_screeninfo *var,
 	dy = var->yoffset - info->var.yoffset;
 	pan_set(fb_helper, dx, dy);
 
-	ret = drm_client_modeset_commit_locked(&fb_helper->client);
+	/*
+	 * Keep blanked outputs off, leaving the new offsets stored in the
+	 * client's modesets. Check them now, so that offsets a CRTC can't show
+	 * are refused here, as a commit refuses them, rather than making the
+	 * unblank's commit fail and leaving the outputs off.
+	 */
+	if (READ_ONCE(fb_helper->dpms_mode) == DRM_MODE_DPMS_ON)
+		ret = drm_client_modeset_commit_locked(&fb_helper->client);
+	else
+		ret = drm_client_modeset_check(&fb_helper->client);
 	if (!ret) {
 		info->var.xoffset = var->xoffset;
 		info->var.yoffset = var->yoffset;
@@ -1327,6 +1336,9 @@ static int pan_display_legacy(struct fb_var_screeninfo *var,
  * drm_fb_helper_pan_display - implementation for &fb_ops.fb_pan_display
  * @var: updated screen information
  * @info: fbdev registered by the helper
+ *
+ * On atomic drivers, the outputs of a blanked fbdev stay off, and the new
+ * offsets are stored without a commit.
  */
 int drm_fb_helper_pan_display(struct fb_var_screeninfo *var,
 			      struct fb_info *info)
diff --git a/include/drm/clients/drm_fbdev_helper.h b/include/drm/clients/drm_fbdev_helper.h
index 5debf6a4e..6826cbe37 100644
--- a/include/drm/clients/drm_fbdev_helper.h
+++ b/include/drm/clients/drm_fbdev_helper.h
@@ -191,9 +191,9 @@ struct drm_fb_helper {
 	 * @dpms_mode:
 	 *
 	 * DPMS mode of the last blank request, or %DRM_MODE_DPMS_ON after a
-	 * forced restore that committed. On atomic drivers, restores that
-	 * aren't forced keep the outputs in this mode, as nothing tells fbcon
-	 * that they turned them on.
+	 * forced restore that committed. On atomic drivers, pans and restores
+	 * that aren't forced keep the outputs in this mode, as nothing tells
+	 * fbcon that they turned them on.
 	 *
 	 * Protected by @lock, but written without it during an oops, so read
 	 * with READ_ONCE() and written with WRITE_ONCE().
-- 
2.47.3

