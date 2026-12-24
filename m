Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27CFB606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 19:24:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=MWp271Vk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 91EB510E88F;
	Thu, 24 Dec 2026 19:24:06 +0000 (UTC)
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 89B5E10E88F
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 19:23:59 +0000 (UTC)
Received: from fencepost.gnu.org ([2001:470:142:3::e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <j@gnu.org>)
 id 1xgoPr-0000sS-Tg; Thu, 24 Dec 2026 14:23:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
 s=fencepost-gnu-org; h=MIME-Version:References:Date:In-Reply-To:Subject:To:
 From; bh=3HqTvWinoy1n8buX/zlN5VwSez8fXIq0dfJ66IHdYXU=; b=MWp271VkpZ0zm3WDERR8
 d19mpOY8ONX36IYSulZEJEqm3OnsRwYUfQgZQvlimicUy96jWNigLvT9gwMzTp/z0gYqfklTT4JUg
 wQ1TmQftieT/FtKAJamHG1ZjXg84wo2C5Sq3oBnvDmARatbuqbBSMa6Xo9Bfxrf9ITtSe5rwhsRVK
 pjP6t8GN4VXfvqE/tzr+eb2dJLOPIIl09+XgGGQDpWr8BhjHCLgZ9gbmABz2QqF1g0EtXpo2T5UEJ
 qcabsAHLDiR7gzU1RwZq8t7pTgqXhBHyL/rSaaEIglVKGtdLT7+G2kAww/f3HBqf7WU3FJeic1VRz
 su0KF6HWLM5EpQ==;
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
Subject: [PATCH v6 1/3] fbcon: Keep a framebuffer's blank state in step with
 the console
In-Reply-To: <cover.1798137943.git.j@gnu.org>
Date: Fri, 25 Dec 2026 00:52:00 +0530
Message-ID: <4924a756bbd3b382e621958fa224a0f2dcf5b38f.1798137943.git.j@gnu.org>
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

fbcon blanks and unblanks only the framebuffer of the console in front,
in text mode, and doesn't act on a blank of any other made through sysfs
or FBIOBLANK. So a framebuffer can stay blanked under an unblanked
console: after an unblank while another framebuffer's console is in
front or while the framebuffer is suspended, after such a blank, or
after fbcon gives the framebuffer up and takes it back. Neither a switch
to its console nor a key press unblanks it.

On atomic DRM drivers, the switch's fb_set_par() and pan light it
anyway, but in the first case fbcon still counts it blanked and skips
it at the next blank, so it stays lit.

Record in fbcon's state each blank and unblank that fb_blank() applies
to a framebuffer fbcon isn't drawing on, and have fbcon_switch() unblank
a framebuffer that state says is blanked while the console isn't. Keep
the state in a new fb_info field while fbcon isn't using the
framebuffer, rather than in fb_info's blank, which
register_framebuffer() sets to powered down for a driver with fb_blank.
With fbcon on only some VTs (fbcon=vc:), the VT it last drew on can be
deallocated while another is in front: record a blank made then too,
rather than dereferencing that VT's NULL vc_data.

Claude Code (Claude Opus 5.5) helped me write this patch and its
description.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Anush Veeranala <j@gnu.org>
---
 drivers/video/fbdev/core/fbcon.c | 44 ++++++++++++++++++++++++--------
 drivers/video/fbdev/core/fbcon.h |  5 ++--
 drivers/video/fbdev/core/fbmem.c |  2 +-
 include/linux/fb.h               |  2 ++
 4 files changed, 40 insertions(+), 13 deletions(-)

diff --git a/drivers/video/fbdev/core/fbcon.c b/drivers/video/fbdev/core/fbcon.c
index 7720dfc80..55f3f0acf 100644
--- a/drivers/video/fbdev/core/fbcon.c
+++ b/drivers/video/fbdev/core/fbcon.c
@@ -765,6 +765,7 @@ static void fbcon_release(struct fb_info *info)
 	if (info->fbcon_par) {
 		struct fbcon_par *par = info->fbcon_par;
 
+		info->fbcon_blank_state = par->blank_state;
 		fbcon_del_cursor_work(info);
 		kfree(par->cursor_state.mask);
 		kfree(par->cursor_data);
@@ -801,6 +802,7 @@ static int fbcon_open(struct fb_info *info)
 
 	INIT_DELAYED_WORK(&par->cursor_work, fb_flashcursor);
 	par->info = info;
+	par->blank_state = info->fbcon_blank_state;
 	info->fbcon_par = par;
 	par->cur_blink_jiffies = HZ / 5;
 
@@ -2189,6 +2191,19 @@ static bool fbcon_switch(struct vc_data *vc)
 			fbcon_del_cursor_work(old_info);
 	}
 
+	/*
+	 * fbcon blanks and unblanks only the framebuffer of the console in
+	 * front, so this one can be blanked while the console isn't. Where
+	 * fb_blank() failed, fbcon blanked it in software, which the switch's
+	 * redraw undoes, so it counts as unblanked either way, as in
+	 * fbcon_unblank().
+	 */
+	if (!console_blanked && fbcon_is_active(vc, info) &&
+	    par->blank_state != FB_BLANK_UNBLANK) {
+		par->blank_state = FB_BLANK_UNBLANK;
+		fb_blank(info, FB_BLANK_UNBLANK);
+	}
+
 	if (!fbcon_is_active(vc, info) || par->blank_state != FB_BLANK_UNBLANK)
 		fbcon_del_cursor_work(info);
 	else
@@ -3080,24 +3095,33 @@ int fbcon_fb_registered(struct fb_info *info)
 	return ret;
 }
 
-void fbcon_fb_blanked(struct fb_info *info, int blank)
+void fbcon_fb_blanked(struct fb_info *info, int blank, int ret)
 {
 	struct fbcon_par *par = info->fbcon_par;
 	struct vc_data *vc;
 
-	if (!par || par->currcon < 0)
+	/*
+	 * Record what fb_blank() applied to a framebuffer fbcon isn't drawing
+	 * on, which fbcon_open(), fbcon_switch() and fbcon_unblank() go by.
+	 */
+	if (!par) {
+		if (!ret)
+			info->fbcon_blank_state = info->blank;
 		return;
+	}
 
-	vc = vc_cons[par->currcon].d;
-	if (vc->vc_mode != KD_TEXT || fbcon_info_from_console(par->currcon) != info)
+	vc = par->currcon < 0 ? NULL : vc_cons[par->currcon].d;
+	if (!vc || vc->vc_mode != KD_TEXT || !con_is_visible(vc) ||
+	    fbcon_info_from_console(par->currcon) != info) {
+		if (!ret)
+			par->blank_state = info->blank;
 		return;
-
-	if (con_is_visible(vc)) {
-		if (blank)
-			do_blank_screen(0);
-		else
-			do_unblank_screen(0);
 	}
+
+	if (blank)
+		do_blank_screen(0);
+	else
+		do_unblank_screen(0);
 	par->blank_state = blank;
 }
 
diff --git a/drivers/video/fbdev/core/fbcon.h b/drivers/video/fbdev/core/fbcon.h
index d93a89877..6c3a5d977 100644
--- a/drivers/video/fbdev/core/fbcon.h
+++ b/drivers/video/fbdev/core/fbcon.h
@@ -260,7 +260,7 @@ void fbcon_delete_modelist(struct list_head *head);
 void fbcon_new_modelist(struct fb_info *info);
 void fbcon_get_requirement(struct fb_info *info,
 			   struct fb_blit_caps *caps);
-void fbcon_fb_blanked(struct fb_info *info, int blank);
+void fbcon_fb_blanked(struct fb_info *info, int blank, int ret);
 int  fbcon_modechange_possible(struct fb_info *info,
 			       struct fb_var_screeninfo *var);
 void fbcon_update_vcs(struct fb_info *info, bool all);
@@ -281,7 +281,8 @@ static inline void fbcon_delete_modelist(struct list_head *head) {}
 static inline void fbcon_new_modelist(struct fb_info *info) {}
 static inline void fbcon_get_requirement(struct fb_info *info,
 					 struct fb_blit_caps *caps) {}
-static inline void fbcon_fb_blanked(struct fb_info *info, int blank) {}
+static inline void fbcon_fb_blanked(struct fb_info *info, int blank,
+				    int ret) {}
 static inline int  fbcon_modechange_possible(struct fb_info *info,
 				struct fb_var_screeninfo *var) { return 0; }
 static inline void fbcon_update_vcs(struct fb_info *info, bool all) {}
diff --git a/drivers/video/fbdev/core/fbmem.c b/drivers/video/fbdev/core/fbmem.c
index c8aa163b0..44c46b510 100644
--- a/drivers/video/fbdev/core/fbmem.c
+++ b/drivers/video/fbdev/core/fbmem.c
@@ -430,7 +430,7 @@ int fb_blank_from_user(struct fb_info *info, int blank)
 	int ret = fb_blank(info, blank);
 
 	/* might again call into fb_blank */
-	fbcon_fb_blanked(info, blank);
+	fbcon_fb_blanked(info, blank, ret);
 
 	return ret;
 }
diff --git a/include/linux/fb.h b/include/linux/fb.h
index e9a26e823..50e3fb960 100644
--- a/include/linux/fb.h
+++ b/include/linux/fb.h
@@ -503,6 +503,8 @@ struct fb_info {
 #define FBINFO_STATE_RUNNING	0
 #define FBINFO_STATE_SUSPENDED	1
 	u32 state;			/* Hardware state i.e suspend */
+	/* fbcon use-only: blank state while fbcon_par is NULL */
+	int fbcon_blank_state;
 	struct fbcon_par *fbcon_par;    /* fbcon use-only private area */
 	/* From here on everything is device dependent */
 	void *par;
-- 
2.47.3

