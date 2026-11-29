Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A55606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:15:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hCxT7BTO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D98810F18D;
	Mon, 30 Nov 2026 15:15:26 +0000 (UTC)
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com
 [209.85.208.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3AC8110E536
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 19:30:10 +0000 (UTC)
Received: by mail-lj1-f182.google.com with SMTP id
 38308e7fff4ca-3adf9b1f5aeso91052631fa.0
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 11:30:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795980608; x=1796585408; darn=lists.freedesktop.org;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=+0Kmg8TaQ8aA/3jgyhSjPwBjMgNEGbZ4N4qDrkKLScg=;
 b=hCxT7BTOVfcIIFTQKxxK5PzAtP6kOX2v+uRKlA5AqV7Ghj+5f4k+Nc3mo5gMkGZEBa
 fJ/kgZa752L1w7HVIaRIb6Io3r6DGW2uTHrEw+xJbcZfd5ouD6NxQlc5UKBq8VgaLtPN
 ZZDz4hiMPyvZuVr+PVTvwMQUMvP/2/E1bLAICQqF3cp1hsZPte1zBpLoe0Js/1LcpIr2
 h14LmhvQx2HyGdpwZwHAShUoQwrPY4mxn3d5AYKb27NctaMEB1reC/ckRXVK2Hnd7ssU
 ePE4VwkSrJe9NuLqsLynoRqSCw8Qlh5x5DEoYgeBtv9A3hBPg68XurfIz94UA+CKPrvz
 U3iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795980608; x=1796585408;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=+0Kmg8TaQ8aA/3jgyhSjPwBjMgNEGbZ4N4qDrkKLScg=;
 b=UANmglER6B45Ucjm3W9x3kbMeOvM7Lj36Czp/dyaaZPRiAo0x0hBvOoQq1if4J1Xaa
 ZLe6cIp56EHtshK2KH+xiy0xFUrSODNunSGp8+h1ZdmfyvGtI+MnKGAgZDTGr84RC/oc
 /g0I4IIY4av7F1bbY829BfiqYwR2PPu/Ak2UQFKbjeRQWu9V4xZMCNBr5pXAj1Mm5QLl
 q6aLW/m8w3teY4CxGitIEzVZrj38TV2quPO60WBy3eUhI3NE4CqP7Y1PbaPobZTutyJ9
 5AdBzy0vEHyafDSS0hY4jLm20yxLuyQ1B3yPu0XZHvBmwFMpJKXvs03fcSqZ42g6SgHy
 S2BQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGEYdCG4gHQ9RvVj158DqP8myhAexmzTz6MftwtthqxgSn+FoLr6TLuqKuVr9X/IxcJX0zHIK0NQ1A=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8hc1yGFOS2rSJx4v7tSmla+DVbVotyzs30Av7CUox/J76N61GY
 jypM4fQywLfeHnGC6ybCEpZyGrcYMLitwsEjg25TrSdUEPDYLuoiXzPx
X-Gm-Gg: AZFdTZf04M/LfrFZoUWR6j0GsYysbUnjMjFB3koNemTvdJlNAa5ZxvEAjifxCEv6fTn
 vSoiGEvasn7wo4/hYAX5QxhM40OGrZ73dOfwGWBGUPmLv981FItTZjoS1WnGjMTRkdccjF0IijS
 V6fTrUq9ebLoipi9TiXwILVkWaSpHLe7JmY54hIVut0mM0zjXP3AnM0f79iGJnHw3LJNbbpXzKr
 E8twp0K5yf0Df8HKJawSBhK2gwkZCOi9WzxI0erzpyOB9RJEaloUqZ/WKYHjnhUqetueqnH3w66
 qMRERXeXe+weDxXje+6jglZOAw/yJ01J2Z82nh2KhvjmclU0IV3PMaAI4Q82pqVJLaaz6cselC8
 Ko8eZ+z3fzCKrsojPZJCT77vCwXEmJlyYcCV+UA8P9YZvgqsrOW6XwhnCF+4ihdLv5t2jKuvIqS
 J8e5Us4ChULR32MzssXKA2JXky7oEZ7V1zo5hOv6Iwjd0A6DXqy4PjbPOYa4GSFDnSUxaci5Oq0
 hb54XecXXkgtIu/0UDoyxHkxiytdoSfH70bBEj5o1NoxtjMmbOpUKHIWOJ5AANleBljfUh8gTzk
 7AVWOLVPA9V8RONKGPMYE1NANfHozA==
X-Received: by 2002:a05:6512:10c7:b0:5bf:ec95:41c7 with SMTP id
 2adb3069b0e04-5c1bc6f6aa8mr7707361e87.1.1795980607851; 
 Sun, 29 Nov 2026 11:30:07 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.30.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 11:30:06 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Marek Vasut <marex@denx.de>, Stefan Agner <stefan@agner.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, dri-devel@lists.freedesktop.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: [PATCH] drm/lcdif: Skip register access after a failed runtime resume
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598033666.2.3849271342627054474.pattern-ext-068.7@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On i.MX93, a MediaMix power-on timeout can fail the LCDIF runtime
resume before the power domain ungates the clocks and releases reset.
lcdif_crtc_atomic_enable() ignores the error and writes LCDIF registers
while the device is still suspended. DRM has already installed the active
CRTC state, so plane update and flush can also reach the registers.

Use pm_runtime_resume_and_get() and return on failure before programming
the controller. Track successful enablement to guard plane and flush
register access and to pair hardware teardown and the runtime PM put
with a successful enable. Send pending events immediately when scanout
is unavailable so the commit can complete.

Source review traced the PM, DRM
commit, and teardown paths. Both LCDIF objects compiled on ARM64 with
PM enabled and disabled. git diff --check and checkpatch.pl passed.
Runtime and hardware reproduction was not performed.

Fixes: 9db35bb349a0 ("drm: lcdif: Add support for i.MX8MP LCDIF variant")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/gpu/drm/mxsfb/lcdif_drv.h |  1 +
 drivers/gpu/drm/mxsfb/lcdif_kms.c | 33 ++++++++++++++++++++++---------
 2 files changed, 25 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/mxsfb/lcdif_drv.h b/drivers/gpu/drm/mxsfb/lcdif_drv.h
index 61483a4e058dd..35dcbb5f56728 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_drv.h
+++ b/drivers/gpu/drm/mxsfb/lcdif_drv.h
@@ -29,6 +29,7 @@ struct lcdif_drm_private {
 		/* i.MXRT does support overlay planes, add them here. */
 	} planes;
 	struct drm_crtc			crtc;
+	bool				enabled;	/* controller on, RPM reference held */
 };
 
 static inline struct lcdif_drm_private *
diff --git a/drivers/gpu/drm/mxsfb/lcdif_kms.c b/drivers/gpu/drm/mxsfb/lcdif_kms.c
index c67f58a408d0d..9e957e87035cd 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_kms.c
+++ b/drivers/gpu/drm/mxsfb/lcdif_kms.c
@@ -519,9 +519,11 @@ static void lcdif_crtc_atomic_flush(struct drm_crtc *crtc,
 	struct drm_pending_vblank_event *event;
 	u32 reg;
 
-	reg = readl(lcdif->base + LCDC_V8_CTRLDESCL0_5);
-	reg |= CTRLDESCL0_5_SHADOW_LOAD_EN;
-	writel(reg, lcdif->base + LCDC_V8_CTRLDESCL0_5);
+	if (lcdif->enabled) {
+		reg = readl(lcdif->base + LCDC_V8_CTRLDESCL0_5);
+		reg |= CTRLDESCL0_5_SHADOW_LOAD_EN;
+		writel(reg, lcdif->base + LCDC_V8_CTRLDESCL0_5);
+	}
 
 	event = crtc->state->event;
 	crtc->state->event = NULL;
@@ -530,7 +532,7 @@ static void lcdif_crtc_atomic_flush(struct drm_crtc *crtc,
 		return;
 
 	spin_lock_irq(&crtc->dev->event_lock);
-	if (drm_crtc_vblank_get(crtc) == 0)
+	if (lcdif->enabled && drm_crtc_vblank_get(crtc) == 0)
 		drm_crtc_arm_vblank_event(crtc, event);
 	else
 		drm_crtc_send_vblank_event(crtc, event);
@@ -547,10 +549,15 @@ static void lcdif_crtc_atomic_enable(struct drm_crtc *crtc,
 	struct drm_display_mode *m = &lcdif->crtc.state->adjusted_mode;
 	struct drm_device *drm = lcdif->drm;
 	dma_addr_t paddr;
+	int ret;
 
 	clk_set_rate(lcdif->clk, m->clock * 1000);
 
-	pm_runtime_get_sync(drm->dev);
+	ret = pm_runtime_resume_and_get(drm->dev);
+	if (ret < 0) {
+		drm_err(drm, "Failed to resume LCDIF: %d\n", ret);
+		return;
+	}
 
 	lcdif_crtc_mode_set_nofb(new_cstate, new_pstate);
 
@@ -565,6 +572,7 @@ static void lcdif_crtc_atomic_enable(struct drm_crtc *crtc,
 	lcdif_enable_controller(lcdif);
 
 	drm_crtc_vblank_on(crtc);
+	lcdif->enabled = true;
 }
 
 static void lcdif_crtc_atomic_disable(struct drm_crtc *crtc,
@@ -574,9 +582,10 @@ static void lcdif_crtc_atomic_disable(struct drm_crtc *crtc,
 	struct drm_device *drm = lcdif->drm;
 	struct drm_pending_vblank_event *event;
 
-	drm_crtc_vblank_off(crtc);
-
-	lcdif_disable_controller(lcdif);
+	if (lcdif->enabled) {
+		drm_crtc_vblank_off(crtc);
+		lcdif_disable_controller(lcdif);
+	}
 
 	spin_lock_irq(&drm->event_lock);
 	event = crtc->state->event;
@@ -586,7 +595,10 @@ static void lcdif_crtc_atomic_disable(struct drm_crtc *crtc,
 	}
 	spin_unlock_irq(&drm->event_lock);
 
-	pm_runtime_put_sync(drm->dev);
+	if (lcdif->enabled) {
+		lcdif->enabled = false;
+		pm_runtime_put_sync(drm->dev);
+	}
 }
 
 static void lcdif_crtc_atomic_destroy_state(struct drm_crtc *crtc,
@@ -697,6 +709,9 @@ static void lcdif_plane_primary_atomic_update(struct drm_plane *plane,
 									    plane);
 	dma_addr_t paddr;
 
+	if (!lcdif->enabled)
+		return;
+
 	paddr = drm_fb_dma_get_gem_addr(new_pstate->fb, new_pstate, 0);
 	if (paddr) {
 		writel(lower_32_bits(paddr),
-- 
2.34.1
