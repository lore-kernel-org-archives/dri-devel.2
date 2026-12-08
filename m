Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAAB3606A68E
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fF5JPuwk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1DFC110E5C4;
	Tue,  8 Dec 2026 15:33:20 +0000 (UTC)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com
 [209.85.221.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 223B910E5C4
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 15:33:14 +0000 (UTC)
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-48e3b22e971so2244403f8f.0
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 07:33:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796743992; x=1797348792; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DFhNGMAOlTGMompLd1Itgah++uNcdvIw+i58DkgAT98=;
 b=fF5JPuwkgAdF4n+2/++tbPn702uqiajjfdpiOcuEsJMUys0X8UvZz00DdodO/dWoeT
 oondm7QpBJdihkFTol55D7LW9eRqQ/tOXEr3yBjM6QmzGDTVNBi+t4Jy0ZfIEu4b7WXV
 IaAJCVpAAZv5AeVnuLYojy965sZH4j4O5mEJBzpe//LePr+M8KQ9CQdiKZHhttJ0A6cX
 zTvNKCyJ1vtTgIfyxJ1fWVgrzsFYTRyML9ORK8CH7osox92obK/RaGMfKNZNxwSsjAZl
 XZGfBcbifnWMLhn/r9rWmdebqTO0vr8235o6oX9GmQRLQXlm2RWof81OP8zoFSp+2Y29
 KWvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796743992; x=1797348792;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DFhNGMAOlTGMompLd1Itgah++uNcdvIw+i58DkgAT98=;
 b=z8ji7pLhKhunf3zwpMLfzK+zyjO04fXJfZ6qPOve7KebkXsVm/kxoMN0b3yukpXuVl
 t5HixY75IUOVQCacf8Sy5OH5alfTgst1AFGaN4xK9dSDWMNLP5eCTbMYXow1J+EgdSjf
 j2Ie/mPwIes+gTJIqaYi+XASSAauyb1WkMfnBAuoVI7i2jUnNpFLH7DSvtMCdaCKxs9y
 XIoT4+HyqpiNZ66roBSWHNustEFESA2xLy0DhaoYV8ohiL4AENJkE1Zqc1Rs1qYPhhhW
 CoKQZr9ufOOemuZ7p7YAM/kDo4wRmNzyiBpRB8nkTI6CRfA1z11VFW9gVGg5YAncf74y
 n9EA==
X-Forwarded-Encrypted: i=1;
 AL+hErFE9paNbpgt0vsM4lN7+9mRESmPm3G05DsQSPy83sdZiO5f5NbYUT1vJZ8erulU3W4/HFnrZ+Ivc1E=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFIe/POlX3xqjIMFTebJirDaOum/N6rUa6oPDc4gG9aaauif2hL
 4egbJx85bbQfmzM8OXVOayBYrhPMkz9CQ1ZDtSF+7451tfkbV5wE5Ls/
X-Gm-Gg: AZFdTZdA7KRaNTojHcyF1k5AatuT3z4iZafg7e5F0bE1M24+37QYFzT87Xbh3RisUGU
 FJXPkt22WP6AXX9cXp7jGbQxrAFwCBM5ejmvt1GFnvZgBU866Vsw6wiyWW5akPoEzNCQ4QV2G4A
 Bz0WkzxLcijH9fK3EfxfJWL49pU4n0bothgmq18CLjwr1wmk+BeOHRVjpyAXyJVM7XC7u40r3xx
 3sBQGZSYz3MofINEjF8N3Se+cgrAJHHCakeqeLger4an8GvhdYi4oHSUpATfhunh11MwFjT8grU
 T1FZ/7kf7nOwjBmNMtFtCA9XiIasusOIg/JWp9BYdGLON3xukAZI151TjL80KSiZ2G+hoGVk+Ov
 aPEsL1Dnkt1N67l+O+yZNNqED/tU1WspV0S+NS2pbfFaeB/CL95PFeN08axDGKMU9Gju14Mraln
 vp1gCy/kw+6V+D4MWXwXBv0NI+Boclf9mY4tsBh/72KRf6WcF7I2gsdCVwv4vDIk9Gu7seFjOWe
 Mhj67iJeIAeNNsOLvU6M0sbc75/fnCEByZ71FoyLtEWzjX3fYI3wIbaa0SfHkSt3BhpF0TewUws
 8lz7JYeM+2hmUcBi1DLQMm2Q9/nNWBVmGgnRD+BfmnIk5N9qQbs=
X-Received: by 2002:a05:6000:4809:b0:4bb:c812:4ea4 with SMTP id
 ffacd0b85a97d-4d1e8dbcd39mr27472988f8f.10.1796743992261; 
 Tue, 08 Dec 2026 07:33:12 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1723b8ac3sm30228566f8f.13.2026.12.08.07.33.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 07:33:11 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Thomas Zimmermann <tzimmermann@suse.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, dri-devel@lists.freedesktop.org
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Javier Martinez Canillas <javierm@redhat.com>,
 linux-kernel@vger.kernel.org,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v4] drm/fbdev-dma: Copy the shadow buffer on unblank
Date: Tue,  8 Dec 2026 16:33:09 +0100
Message-ID: <20261208153310.2383544-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261114201351.2788719-1-angelo.compagnucci@gmail.com>
References: <20261114201351.2788719-1-angelo.compagnucci@gmail.com>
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

With a shadow buffer, what userspace draws in fbdev reaches the
framebuffer memory only when the damage worker runs. Deferred I/O starts
it HZ / 20 after the first write, that is 50 ms later. The unblank
commit shows the framebuffer memory as it is. So a program that draws
its first picture and unblanks right away, such as a boot splash, shows
an older picture first.

Seen with an ILI9341 panel on an Arietta G25 (SAM9G25). The boot splash
maps the framebuffer, draws while the display is blanked, and unblanks
with FBIOBLANK. The unblank commit turns the panel and the backlight on,
and then sends the whole framebuffer memory, still black. The splash
appears only when the damage worker runs: a black flash at each boot.

On unblank, copy the whole shadow buffer into the framebuffer memory
before the commit. This is only a memory copy. It does not flush the
damage before the CRTC is on, as some hardware needs it on first (see
drm_atomic_helper_commit_tail_rpm()).

Pending damage is left queued. The damage worker still flushes it after
the unblank, as before, which also covers writes made after the copy.
So the damaged area reaches the display twice, as it already did.

The copy takes a mutex. Skip it during an oops, when the console is
unblanked in atomic context: drm_fb_helper_blank() does nothing then.

Fixes: 360399643299 ("drm/fbdev-dma: Add shadow buffering for deferred I/O")
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
fbdev-ttm has the same shadow buffer design. This patch changes only
fbdev-dma, the helper it was tested with. fbdev-ttm can get the same
change if this approach is fine.

Changes v3 -> v4:
  - Rework the commit message [Thomas Zimmermann]:
    - say why the damage is not flushed before the CRTC is on
    - add the timing of the boot splash case
    - describe the unblank of the ILI9341 with the current atomic
      helpers
  - Say why the damage worker still flushes after the unblank
    [Sashiko AI review]

Changes v2 -> v3:
  - Skip the copy during an oops: it takes a mutex, and the console is
    then unblanked in atomic context [Sashiko AI review]
  - Add the Fixes tag [Sashiko AI review]

Changes v1 -> v2:
  - Do not flush the damage before unblanking. Instead, in fbdev-dma,
    copy the whole shadow buffer into the framebuffer memory on unblank
    [Thomas Zimmermann]
  - The fbdev helpers are unchanged, so the title changed too; v1 was
    "drm/fb-helper: flush damage before unblanking"

 drivers/gpu/drm/drm_fbdev_dma.c | 48 ++++++++++++++++++++++++++-------
 1 file changed, 39 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/drm_fbdev_dma.c b/drivers/gpu/drm/drm_fbdev_dma.c
index 452f844003504..3effc5c05d9ce 100644
--- a/drivers/gpu/drm/drm_fbdev_dma.c
+++ b/drivers/gpu/drm/drm_fbdev_dma.c
@@ -93,15 +93,6 @@ static void drm_fbdev_dma_shadowed_fb_destroy(struct fb_info *info)
 	drm_client_release(&fb_helper->client);
 }
 
-static const struct fb_ops drm_fbdev_dma_shadowed_fb_ops = {
-	.owner = THIS_MODULE,
-	.fb_open = drm_fbdev_dma_fb_open,
-	.fb_release = drm_fbdev_dma_fb_release,
-	FB_DEFAULT_DEFERRED_OPS(drm_fbdev_dma_shadowed),
-	DRM_FB_HELPER_DEFAULT_OPS,
-	.fb_destroy = drm_fbdev_dma_shadowed_fb_destroy,
-};
-
 /*
  * struct drm_fb_helper
  */
@@ -196,6 +187,45 @@ static const struct drm_fb_helper_funcs drm_fbdev_dma_helper_funcs = {
  * struct drm_fb_helper
  */
 
+static int drm_fbdev_dma_shadowed_fb_blank(int blank, struct fb_info *info)
+{
+	struct drm_fb_helper *fb_helper = info->par;
+	struct drm_clip_rect clip = {
+		.x2 = fb_helper->fb->width,
+		.y2 = fb_helper->fb->height,
+	};
+
+	/*
+	 * Turning the display on shows the framebuffer memory. Copy the
+	 * shadow buffer into it first, so it holds what was drawn. This
+	 * does not need the display; the damage worker still flushes the
+	 * damage once the display is on.
+	 *
+	 * The copy takes a mutex, so skip it during an oops, where the
+	 * console is unblanked in atomic context. drm_fb_helper_blank()
+	 * does nothing then.
+	 */
+	if (blank == FB_BLANK_UNBLANK && !oops_in_progress)
+		drm_fbdev_dma_damage_blit(fb_helper, &clip);
+
+	return drm_fb_helper_blank(blank, info);
+}
+
+static const struct fb_ops drm_fbdev_dma_shadowed_fb_ops = {
+	.owner = THIS_MODULE,
+	.fb_open = drm_fbdev_dma_fb_open,
+	.fb_release = drm_fbdev_dma_fb_release,
+	FB_DEFAULT_DEFERRED_OPS(drm_fbdev_dma_shadowed),
+	/* DRM_FB_HELPER_DEFAULT_OPS, with a blank that copies the shadow */
+	.fb_check_var = drm_fb_helper_check_var,
+	.fb_set_par = drm_fb_helper_set_par,
+	.fb_setcmap = drm_fb_helper_setcmap,
+	.fb_blank = drm_fbdev_dma_shadowed_fb_blank,
+	.fb_pan_display = drm_fb_helper_pan_display,
+	.fb_ioctl = drm_fb_helper_ioctl,
+	.fb_destroy = drm_fbdev_dma_shadowed_fb_destroy,
+};
+
 static int drm_fbdev_dma_driver_fbdev_probe_tail(struct drm_fb_helper *fb_helper,
 						 struct drm_fb_helper_surface_size *sizes)
 {

base-commit: c59071b63b57ce15d1ac84e6f7b71537e66c36a3
-- 
2.53.0

