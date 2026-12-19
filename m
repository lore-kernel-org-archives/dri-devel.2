Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93818606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paulm-com.20260707.gappssmtp.com header.i=@paulm-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TYT+TG7e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D39C110E5D4;
	Sun, 20 Dec 2026 11:04:17 +0000 (UTC)
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9B2CA10EB9A
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 08:00:06 +0000 (UTC)
Received: by mail-dl1-f43.google.com with SMTP id
 a92af1059eb24-1b5d5f5a5adso3674739c88.1
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 00:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=paulm-com.20260707.gappssmtp.com; s=20260707; t=1797667206; x=1798272006;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=qO/gJ4T0uio6f5j5gbZOQrpn9ZtVroM6NU1XNCacFm0=;
 b=TYT+TG7eXyH2/rMJ38lWWlun/ssAUjstGQlDjtW+APT74quAa3nHoZKoIQG9SdbHQc
 k/7IvNFTnEUXIROkEVi8Da8RcTZbqevx6AdZmBCLIhPGumz3sbtyoorzDYMeUFwvVP/U
 NLuNFw0tTr3o0+rOfTUJ6WDzQSQ4EGXUGD376mYCc77qJogUgM01JzvShqZs+9FMSkv2
 5Wa+VSUu31WWVkjWaffV/QnZDRUBhOWtpnjT9mgwN2fGOewxZ9J4MpDH4kHvpXjmjvfT
 ckzksJ5tsRCpGtfZc9Kmt95Nzj4LmQ2AcToAspvYDl+ErL056B1sIkb25ICy8z7gFOls
 JJ8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797667206; x=1798272006;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qO/gJ4T0uio6f5j5gbZOQrpn9ZtVroM6NU1XNCacFm0=;
 b=FvZpTil4VsA9Z66+TUxFNv9Y4Bspk39pEQuyjVwJWgiUSTbRhWcUGmElkgeWxmj7V2
 PoirgMCn4U8XK7ZvlHR2pUQecs8zl/ZBCOAjmQpNDY2quo+8kChSf4Dhh9HmM1YP+Dlj
 AUuw4hK/5E0IQKnN80FCbWO8O8H8KmdmI9NPPR7b9SVFWuikgmbQOq786BUNrO1lG/JP
 DPDbUtwOG7EVGj8dAb0MkDEaKPnJVhZjoZrWNPv0VcBe9fN9WuKHkNn0inINX3orvFag
 WzcV4EhwFpn1ClKAmERwLu6D0dg/hYO+HGHIjcsLmqVopM9crmhEEoNc9Eee9Morcie7
 lHeQ==
X-Gm-Message-State: AB4q+uFwWVRpO5zQThgpVpq60qgAGhn22q8umMfXyRPUSDcPRVvp71SI
 PMzG9ZOyjLzE6fuUs85JmGQvBQM2BLlWE7Z+iixuoavoqANCQf+8I+OmlkJX2kWYzZaNYZbPY5g
 TWkqq9Q==
X-Gm-Gg: AZFdTZdfWHwkPl68JQvZVH71QyL7rino8FUNsJ2k+pGTIv1QtkiGfLE4Uunl34LadoA
 ORSh4GGNXQX6mcjF7DveqlexzRwF2vtI+I8aI+SrJQ7mnUwAGR03lqXhOdbL5/vq+LIwsz9Knkm
 haqmElCEDosdGd3okQEbPLi6bqyyr3EehXpmpkEm5KXxPk/ryywc1yhKapQVakqn843qtgX0VuE
 rSlFbZpj8xuT/Oxg8tgQCWtOd0BFtcVXMCY1GKFi15brAZ2gGsIQ+DUfpo5CViE3v+WSzwtDIjC
 2oRZFg2FJ5yho3LmKeUP2Hq4ZAmKNI/lovkH/zbqxXdo8HhkPl1fI6G9bmo+FRLV67HL0FZsike
 4VJLCVrUGR0B2fL0kfiBpiHiiNkZ4FRAf1RTn3OL50ZGifumzpMunIwhMzExsfg1KyokEyYItA4
 rk4Oz5HnjJ5Eh56D6puW5BPupXCghPPWiXauAmG6NPLKAEN5pbjLCqVpRvoGR4QyHgN9peeH0DY
 Zzb6A/EdrKCQyspHU2TXpLvwaY2uzwK8BKmTyE3NuESBkI/u+2ZYRmhwHjgvW2kPN492P+t9Dlt
 PnU9JJ4rJMOO3BJ/brclRx8CqygCySGeD7tG8mFpZcBUZ6HQzMG4eSPl360eX8rM6mXB6HZUsl2
 ODhHwDzU7NnaY7bY5ndyJzgBias7fEwtOEsACuYz3Pi2b5EJmLzwSy1OcGsTTwmiE3UG4fEg=
X-Received: by 2002:a05:701a:8149:10b0:1b5:ff03:a5d6 with SMTP id
 a92af1059eb24-1c143d2edc0mr1341458c88.0.1797667205684; 
 Sat, 19 Dec 2026 00:00:05 -0800 (PST)
Received: from radix ([2600:1700:1153:f:1a31:bfff:fe2b:96d4])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15eb472absm4115316c88.8.2026.12.19.00.00.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 00:00:04 -0800 (PST)
Received: from localhost ([127.0.0.1] helo=radix.lan)
 by radix with esmtp (Exim 4.99.1) (envelope-from <paulm@paulm.com>)
 id 1xepMJ-0000000B7Lv-2Wr8; Sat, 19 Dec 2026 08:00:03 +0000
From: Paul Makepeace <paulm@paulm.com>
To: dri-devel@lists.freedesktop.org
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, linux-kernel@vger.kernel.org,
 Paul Makepeace <paulm@paulm.com>
Subject: [PATCH] drm/probe-helper: Prefer probed modes matching the video=
 interlace flag
Date: Sat, 19 Dec 2026 07:59:04 +0000
Message-ID: <20261219075904.2644897-1-paulm@paulm.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:04 +0000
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

drm_helper_probe_add_cmdline_mode() marks the first probed mode whose
width, height and (when given) refresh rate match the video= argument
with DRM_MODE_TYPE_USERDEF. It does not look at the interlace flag, so
a progressive video= mode can mark an interlaced probed mode listed
before the progressive one.

drm_connector_pick_cmdline_mode() returns a USERDEF mode before it
applies its own prefer-progressive rule, so on a pipeline that accepts
the interlaced mode, video=720x480 gets the console, and userspace that
honours USERDEF, 720x480i instead of 720x480p.

Where the pipeline rejects the interlaced mode, the result is a
spurious warning instead. A 4:3 HDMI panel on a Radxa ROCK Pi 4B
(RK3399, dw-hdmi) lists the CEA modes 720x480i (VIC 6, 13.5 MHz with
pixel repetition) before 720x480p (VIC 2); both have a vrefresh of 60.
dw-hdmi rejects double-clocked modes with MODE_BAD, and since the
rejected mode is USERDEF, drm_mode_prune_invalid() warns on every probe
with video=HDMI-A-1:720x480 or video=HDMI-A-1:720x480@60:

  [drm] User-defined mode not supported: "720x480i": 60 13500 720 739 801 858 480 488 494 525 0x60 0x101a

The console still comes up at 720x480p, so the warning is spurious:
the mode the user asked for is supported and in use.

Prefer a probed mode whose interlace flag matches the video= mode, and
accept either when none matches. For a progressive video= mode this is
the rule drm_connector_pick_cmdline_mode() already applies, and the
progressive 720x480 mode is the one marked USERDEF. An interlaced
video= mode now marks an interlaced probed mode ahead of a progressive
one listed before it, and still marks a progressive probed mode when
no interlaced one matches, as before. Nothing changes when no probed
mode matches the resolution.

Tested on the ROCK Pi 4B above with Debian's 6.12.117 kernel, by
building drm_kms_helper out of tree with and without this change and
reloading the display stack with video=HDMI-A-1:720x480: with the
change the warning is gone and fb0 is 720x480; without it the warning
appears and fb0 is also 720x480. The function is the same in
drm-misc-next. Not tested: an interlaced video= mode, and a pipeline
that accepts 720x480i.

I noticed the warning and used Claude Code (Opus 5.5) to trace it
to this function, write the change and this changelog, and build
and run the out-of-tree module test on the board. I reviewed the
code and the test results.

Fixes: ebdc02dd4c4b ("drm: Add DRM_MODE_TYPE_USERDEF flag to probed modes matching a video= argument")
Signed-off-by: Paul Makepeace <paulm@paulm.com>
---
 drivers/gpu/drm/drm_probe_helper.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_probe_helper.c b/drivers/gpu/drm/drm_probe_helper.c
index 856b40f..bc52293 100644
--- a/drivers/gpu/drm/drm_probe_helper.c
+++ b/drivers/gpu/drm/drm_probe_helper.c
@@ -147,12 +147,17 @@ static int drm_helper_probe_add_cmdline_mode(struct drm_connector *connector)
 {
 	struct drm_cmdline_mode *cmdline_mode;
 	struct drm_display_mode *mode;
+	bool match_interlace = true;
 
 	cmdline_mode = &connector->cmdline_mode;
 	if (!cmdline_mode->specified)
 		return 0;
 
-	/* Only add a GTF mode if we find no matching probed modes */
+	/*
+	 * Only create a mode if no probed mode matches. Prefer a probed mode
+	 * whose interlace flag matches the video= mode, then accept either.
+	 */
+again:
 	list_for_each_entry(mode, &connector->probed_modes, head) {
 		if (mode->hdisplay != cmdline_mode->xres ||
 		    mode->vdisplay != cmdline_mode->yres)
@@ -164,11 +169,20 @@ static int drm_helper_probe_add_cmdline_mode(struct drm_connector *connector)
 				continue;
 		}
 
+		if (match_interlace &&
+		    !!(mode->flags & DRM_MODE_FLAG_INTERLACE) != cmdline_mode->interlace)
+			continue;
+
 		/* Mark the matching mode as being preferred by the user */
 		mode->type |= DRM_MODE_TYPE_USERDEF;
 		return 0;
 	}
 
+	if (match_interlace) {
+		match_interlace = false;
+		goto again;
+	}
+
 	mode = drm_mode_create_from_cmdline_mode(connector->dev,
 						 cmdline_mode);
 	if (mode == NULL)
-- 
2.49.0

