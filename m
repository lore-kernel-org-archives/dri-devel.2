Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C014606A683
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UwppqK0w
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 382CB112DEF;
	Fri,  4 Dec 2026 08:48:39 +0000 (UTC)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com
 [209.85.221.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6BAE3112D7B
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 08:11:11 +0000 (UTC)
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4c3f0acc1easo413799f8f.0
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 00:11:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796371870; x=1796976670;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zgljJlON4X8udBo5qQ5mH8uIc+jLIazzC+CjfgoIp1A=;
 b=UwppqK0wWor3k8JvrC0govTUiIbpcuzXz+uT2ghDHK4vqS01r37ytLXMeNI7lJbwDr
 XcyClAdc3NLIOFIr7LTALcUv1WeuPVpHmRwsvUw83hwkRKAZ43eRFUBC7//iQj1iTRLO
 UEF0Zs718G9t6f1os/V32llw4N/OH8ZvZq1ntFni28ILNHSCxlwkfZ56AVUcSIZ+Xs75
 NDWgv4jbbSSoz6qpa5DnsQQhcCMvtLMqOVjYocYYkLFPO2Q9kfoW3gURKUU66uQFOOOn
 gTQeH7bAxozbVk/pJwh9VmkgLP18Rx5LgquRcMgaHuOxb1dj2Zpg1/zHmjJZ+wByPrce
 4wkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796371870; x=1796976670;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zgljJlON4X8udBo5qQ5mH8uIc+jLIazzC+CjfgoIp1A=;
 b=jFPpmbqt+sPOnhBaIHb1chG4PQtdgNtdST894OoMzc0xDc2j2ZsDsZDcUcuuAAoKBL
 ZuQkuk6rDx4bhB1DZcRuS/n1Bh/oqTdnJpnCAsmQFp2uKSO3ZgluRvApTHk9oMBrBiRu
 uM8ppglEpdVL7SN9uq/REAQn4T+5mz+EgHS+0CQ12rqR5o+O89l31qVVggMI9NkCivBa
 A8MJR9fDW01Ae6K2TyEhmxvNRjjbBw9A+GBjm3VHq/5RNRN3Wkh2KL6XPG4U8Li8+mru
 jhIpdOazPFhrZZIN71nvnLO6LJXqtFnoY+Ft6NrZQHEQvEzaVqMvllXdWZd2fKXCXiVf
 HUqA==
X-Gm-Message-State: APuU4Z+KYH7tkH+YBpsd5JJL9BYJDJyOKBpEXHCMrJH/MnFNPnzEgHGJ
 lozzjAfm1IfhJT1ChN3gpDt52RTwhfTvBK7kMj/T+57OGQ/LhyiBbpOUvTFl/04YIg4=
X-Gm-Gg: AZFdTZeJ/j1BUWQ/oRQxDP9Q8ZRDWnPG/AvkD9ya1VRRDasAkahOGSJzwmLpTnZ9aQK
 MIIVImpHaRKoiXK6DkZ263f+y54E97cEV3MCTF0gcJ2fxXpL3VQHPG/4jP+M8KDwKtrpNIKYrOH
 U+hxAa7j1wthS3ZWxYuWLneoozDBzpoKVilUZAnDH7+2CBp9vxLQ/0gGacbjHmPIdgl0+LmaJnx
 l0a06Ua1lp+qBULvopMl4gaYTuZV8XzSZoU6QWsGp2XS9Nmcowo6dnFnckO0ZFyWwV81vbTSZWO
 LU8xkNpzM4F7ww+fLNlVY5o6MA4e2MwJ4cz9dQVzgmv7667CDxASMHjQZhg6GPLBJ2jgQpKx7wr
 VVqq53dsWvs34Bq4nFD7yDmD3PztpdeFM0U4RPT+sWJc6NyxawtN4V/bX8400trUPYv0YRpJXiT
 JVRs+Fcrgso4g7IQHfl53mZbIoYyqLKy6TOdHACbX9DotuQLFY1zP1NNFiSlJ0AHr0MA2sfHKXm
 W0dHL4Yv8UYFYp9ElwQmSqr1MrT7Nf5HO80YE+d7echZnbPH5/HW4WXwXA5tL0IQWyLNA2ediFQ
 LAVveks2kRIQta8H5OHwnd1gTy16wo+ytizzp7bLyDiy6NIEzwhSw6HVOjr0hPghWZ00Puc/
X-Received: by 2002:a05:6000:27c9:10b0:491:cd7:e96b with SMTP id
 ffacd0b85a97d-4cf498bbb1dmr6779648f8f.15.1796371869888; 
 Fri, 04 Dec 2026 00:11:09 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17445284esm4107729f8f.44.2026.12.04.00.11.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 00:11:09 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Fri, 04 Dec 2026 09:08:09 +0100
Subject: [PATCH v4 8/9] drm/meson: publish pending OSD updates with the
 flip event
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-meson-g12a-osd2-v4-8-ad356340dbd6@baylibre.com>
References: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
In-Reply-To: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796371859; l=4705;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=zxopF4ffN/KXbc2T+gkwxEKZPAtYCpPg0kfm8pzekG4=;
 b=LhayPKykLAJ39lnVCopl0GgFmKQdjAjArpZwSHqYIu62eS1ni/2iDveBW0nilTuiWfG9Sw7gt
 JP6LsWqWjqpBhXtDFINeEqhhrFJ7A2Xpz33bLCcmUL2YdDxHTA2smJL
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-Mailman-Approved-At: Fri, 04 Dec 2026 08:48:38 +0000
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

atomic_begin exposes the flip event before atomic_flush publishes the
plane updates. An IRQ can complete the commit early and leave a pending
OSD1 update behind while the plane is disabled.

Publish the event and pending updates together under event_lock. Take
the matching event when the IRQ consumes the register cache, so an event
published later waits for the next IRQ. Clear the primary pending flag
on disable and leave it clear while the plane is disabled.

Fixes: cc0c43a0450c ("drm/meson: Use crtc_state for hdisplay and fix atomic flush/enable sync for vsync commit")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c  | 38 ++++++++++++++++---------------------
 drivers/gpu/drm/meson/meson_plane.c |  1 +
 2 files changed, 17 insertions(+), 22 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 70acb034b812..6fefae538766 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -224,44 +224,33 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
 	}
 }
 
-static void meson_crtc_atomic_begin(struct drm_crtc *crtc,
+static void meson_crtc_atomic_flush(struct drm_crtc *crtc,
 				    struct drm_atomic_commit *state)
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
+	struct meson_drm *priv = meson_crtc->priv;
 	unsigned long flags;
 
-	if (crtc->state->event) {
+	if (crtc->state->event)
 		WARN_ON(drm_crtc_vblank_get(crtc) != 0);
 
-		spin_lock_irqsave(&crtc->dev->event_lock, flags);
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
+	priv->viu.osd[0].commit = priv->viu.osd[0].enabled;
+	priv->viu.vd1_commit = true;
+	if (crtc->state->event) {
 		meson_crtc->event = crtc->state->event;
-		spin_unlock_irqrestore(&crtc->dev->event_lock, flags);
 		crtc->state->event = NULL;
 	}
-}
-
-static void meson_crtc_atomic_flush(struct drm_crtc *crtc,
-				    struct drm_atomic_commit *state)
-{
-	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
-	struct meson_drm *priv = meson_crtc->priv;
-	unsigned long flags;
-
-	spin_lock_irqsave(&priv->drm->event_lock, flags);
-	priv->viu.osd[0].commit = true;
-	priv->viu.vd1_commit = true;
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 }
 
 static const struct drm_crtc_helper_funcs meson_crtc_helper_funcs = {
-	.atomic_begin	= meson_crtc_atomic_begin,
 	.atomic_flush	= meson_crtc_atomic_flush,
 	.atomic_enable	= meson_crtc_atomic_enable,
 	.atomic_disable	= meson_crtc_atomic_disable,
 };
 
 static const struct drm_crtc_helper_funcs meson_g12a_crtc_helper_funcs = {
-	.atomic_begin	= meson_crtc_atomic_begin,
 	.atomic_flush	= meson_crtc_atomic_flush,
 	.atomic_enable	= meson_g12a_crtc_atomic_enable,
 	.atomic_disable	= meson_g12a_crtc_atomic_disable,
@@ -340,6 +329,7 @@ static void meson_g12a_crtc_enable_vd1(struct meson_drm *priv)
 void meson_crtc_irq(struct meson_drm *priv)
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(priv->crtc);
+	struct drm_pending_vblank_event *event = NULL;
 	unsigned long flags;
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
@@ -400,8 +390,13 @@ void meson_crtc_irq(struct meson_drm *priv)
 			priv->afbcd.ops->enable(priv);
 			meson_crtc->vsync_forced = true;
 		}
+	}
+	priv->viu.osd[0].commit = false;
 
-		priv->viu.osd[0].commit = false;
+	/* Complete only the event associated with the updates just applied. */
+	if (!meson_crtc->vsync_disabled) {
+		event = meson_crtc->event;
+		meson_crtc->event = NULL;
 	}
 
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
@@ -681,10 +676,9 @@ void meson_crtc_irq(struct meson_drm *priv)
 	drm_crtc_handle_vblank(priv->crtc);
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
-	if (meson_crtc->event) {
-		drm_crtc_send_vblank_event(priv->crtc, meson_crtc->event);
+	if (event) {
+		drm_crtc_send_vblank_event(priv->crtc, event);
 		drm_crtc_vblank_put(priv->crtc);
-		meson_crtc->event = NULL;
 	}
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 }
diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 2a45f5653f48..694c54fa52d8 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -430,6 +430,7 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	meson_plane->enabled = false;
 	priv->viu.osd[meson_plane->index].enabled = false;
+	priv->viu.osd[meson_plane->index].commit = false;
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	if (priv->afbcd.ops) {

-- 
2.34.1

