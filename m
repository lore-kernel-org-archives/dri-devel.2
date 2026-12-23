Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE6DE606A33D
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 20:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sJpG7fUg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2576010E642;
	Wed, 23 Dec 2026 20:14:49 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 40F7F10E642
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 20:14:43 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4efce145bdbso1263104f8f.0
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:14:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798056881; x=1798661681; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=vF+FmqM5gXzXyswpILwANISoVwBxdwgivsuDXye6MFc=;
 b=sJpG7fUgXjJyZWR3o8203TBBfhhs5aFLuHw4WHMciqy/r4n7tpVEJb51Cgyr8g7EcM
 61OkkdqTZCW4L8UQ/Fqqa3xGw21TQgL3qwiRzNlJalyE00LvDfiYj5BelLeAK+cYotjg
 RNZyHFx/9jmbSiVW/hcNnXNaBVuIlBB8XRnzNAOb2yCIRzaeUkOju0joEQ64fMaw/IfS
 t1gIdwV0HOCAFjfQjMjn+yf9P9Hr9ihaJquk9mGimvOvR+5IQ+Y6bWMvrvu83WMad0nB
 uXPiqX/1f1VreRPLol7EjxrturGNz/opWt1RfW0KoHho9rK90Spromb5ds+HrNAfBZiy
 H7vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798056881; x=1798661681;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vF+FmqM5gXzXyswpILwANISoVwBxdwgivsuDXye6MFc=;
 b=y00uiHDqvErGLj66t9udrzmpHG9rQkldyRCRI9LZYRK0pnwipErAvqHJT5I2MFpSCS
 Jbrop6hWLhFohF4iSYbtOZoyH7jvf0Iz8SJdfHz0dksBBDCtl7al8P+nWSArbKQYI5nu
 vKH0jreaWWUNOWhnfwIj7yAkKsll3dbM7GJgr6RLXLNG65lYN2P4agIMscOlk7GdEf0b
 atFmLhVAyyi+aYZgPDoKs30BogFlVPzYqM/dmkY1rhW22HcfpWrXmBtooEozb0T1QWU7
 ZgN2hzGnxebiigMSD1eWT8njp5ODuOy3OQD0shTKhjGO6Rx7c1LA8rt3gSC/yNsyDImc
 YFlA==
X-Forwarded-Encrypted: i=1;
 AL+hErH75tciHZUmgVfOK5zs9Au4fhrTJNqpS6nUxReI7rk6T8ZjQghpcPjjTeaHfSzJ9d968iZu9uBs0Fk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGV9bizts7470bNgCUEaO0DV8bXshFm0m7+xVq2EKDM34J5Wov7
 HoGPqx2TQkSaEPqVOSaDbWQESskI2vqqPhQUn3Ng1gvz/ZQAXWHnAkyB
X-Gm-Gg: AZFdTZfXnlKm+XcqJnxpt3L5lrhElByeO1MKdpWaBTrV106Y6/2Lio3gAbESMU33DMB
 h2L2a8/gDyLaq67qLXfrKYf7BoflObzZbixIIbd2leLNG9HEb+mM7wbxKhb4ib891JDzzf5/a5a
 EzYImeX6rAh4Xa6IPLfaepjZAJFtT1fccCqnQjq3FS2YkbPigU1HTJN7y59hBWcHTZvUGAz9kGq
 BHFIkvgWbn4KhRymW3IfoI8Oa+yYcqPecjhJdV+yzUwnob8rZo6YMi+16rXqNK7pGDNgoSXJmww
 ayWMJ5QdVZEtWaf2nL8BlwZdFlYDJt970hsGFmwNcp/N0bcxhUrL0gHAuFNFp4GW0lSxZx2dVqJ
 hZXH3mWVPp34yMcPzi+7P9qPsnNxOvJnBOPTRLiiBHtVsfcJlg2E6mGVcbNN8vinhNbaDLA27Xk
 GMXgfZqkpsKbZx+gGG+gz8QOmQCh9LrBkx5YhOYI29g/txJQvwSQN9ED/S4H3e2ssEaNAZ7Sl8O
 Qf0QfN/NN0xTBJIGyh0HM02f9iufQdSGnY+l7nsrKx3CBNpjILT+u+4C4JaTD7V7ptp41Oj/lSb
 pPdZ1Hmk3gNypd1SgGlhn+DBluUcBp8ayNuWV8BGlGru0SaHoiLTsNxheS7/DV8Ep6XjnEvQ
X-Received: by 2002:a05:6000:26ca:b0:4ef:f30f:28df with SMTP id
 ffacd0b85a97d-4f00def293dmr13100733f8f.56.1798056881360; 
 Wed, 23 Dec 2026 12:14:41 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef02241455sm32835867f8f.23.2026.12.23.12.14.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 12:14:39 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Thomas Zimmermann <tzimmermann@suse.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH] drm/mipi-dbi: Send the damaged areas separately
Date: Wed, 23 Dec 2026 21:14:38 +0100
Message-ID: <20261223201438.1149639-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The plane update merges all the damage clips into one rectangle, and
sends all of it. When something changes at two corners of the screen,
the whole screen goes over SPI.

Send each damage clip separately, with the damage iterator, as many
other drivers do.

The X server (modesetting driver), Weston and wlroots already pass
separate clips, so they can benefit without changes.

Time for one update on a 480x320 ILI9486 display, RGB565, with the SPI
clock at 20 MHz, best of 20:

                                   before      after
  2 small areas, far corners       144 ms     2.4 ms
  32 areas on the whole screen     114 ms      36 ms
  7 areas of a user interface       64 ms      43 ms
  1 small area                     2.1 ms     2.2 ms
  whole screen                     144 ms     144 ms
  32 areas of 4x4, side by side    1.7 ms     7.5 ms

Setting the window of each area takes about 0.2 ms, so only many tiny
areas close to each other get slower.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Tested on 7.4-rc7 with an ILI9486 display on an Allwinner T113-S3 board.
Compile-tested on drm-misc-next.

 drivers/gpu/drm/drm_mipi_dbi.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_mipi_dbi.c b/drivers/gpu/drm/drm_mipi_dbi.c
index 1583f7248573b..81a185cedbcb8 100644
--- a/drivers/gpu/drm/drm_mipi_dbi.c
+++ b/drivers/gpu/drm/drm_mipi_dbi.c
@@ -357,6 +357,7 @@ void drm_mipi_dbi_plane_helper_atomic_update(struct drm_plane *plane,
 	struct drm_shadow_plane_state *shadow_plane_state = to_drm_shadow_plane_state(plane_state);
 	struct drm_framebuffer *fb = plane_state->fb;
 	struct drm_plane_state *old_plane_state = drm_atomic_get_old_plane_state(state, plane);
+	struct drm_atomic_helper_damage_iter iter;
 	struct drm_rect rect;
 	int idx;
 
@@ -364,7 +365,8 @@ void drm_mipi_dbi_plane_helper_atomic_update(struct drm_plane *plane,
 		return;
 
 	if (drm_dev_enter(plane->dev, &idx)) {
-		if (drm_atomic_helper_damage_merged(old_plane_state, plane_state, &rect))
+		drm_atomic_helper_damage_iter_init(&iter, old_plane_state, plane_state);
+		drm_atomic_for_each_plane_damage(&iter, &rect)
 			mipi_dbi_fb_dirty(&shadow_plane_state->data[0], fb, &rect,
 					  &shadow_plane_state->fmtcnv_state);
 		drm_dev_exit(idx);
-- 
2.53.0

