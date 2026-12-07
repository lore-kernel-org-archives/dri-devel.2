Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F209A606D6FA
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:12:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=N0k3hTNj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 519EF10F474;
	Mon,  7 Dec 2026 16:11:59 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9507E10F467
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 16:11:53 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bb72b44a97so26365705e9.0
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 08:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796659912; x=1797264712;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hMtp67ak0oT0eOlxOYA5GgXLIzZlUj2xT5K7ve/rmv0=;
 b=N0k3hTNjaqhYullTmgp3XywiGyfh3t4F24Wjci5ImRS+9c1loiZUylEsNnbqKY016q
 1MIwaXVNq0sol42hO5WoX4Xo56LqbbRlabNQACcwv0IYnVrFm6FHzzrnKFm5pKisYsfw
 cDmTrmiAwLRNXF1c45i1Qp8GJnlHchjpFoAyeuNLMrF3mm7C13cGMqE73VMSg93mpsY3
 2yOJjnEoAi0+IqzM/f3GWIn7m4jz5v6I2FCfuTb4ShrKL883vgVws5+eSbKS73m+4nlC
 ihlpyUX4ncIkSpJMphhdt9NKfBv+4SY98eTW2WljbbUGbBoSgq+fAO51zyjBQTZgWYPH
 qH1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796659912; x=1797264712;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hMtp67ak0oT0eOlxOYA5GgXLIzZlUj2xT5K7ve/rmv0=;
 b=wswKRg4RYfXKrB2dEey3h9l72Phrw1rzPbe6MgW0HEQx89oX4XpY6lKlAmc0HrGmpG
 0EW4cTKiOSc6q3udHSPjYurRZ5hV6q7mBOnthLOAu4NE9uTAuwSHESjJUJZAsSbmGRPb
 6mhrGRzvbqNEvkgPR/T/8xEquX3Nvi9fm32hfpcU4eEhyiKECOqJbqdwGYKu2Zb9/64u
 WNJM2mFMVErFDDt8gCRrishUoEht5AiPdPVOM4an5OUwXLMQT3thMZlK9qFgW5WYBYQt
 3ECQNLIBb7yzz+D95fgvD5CdxEAwXbiPco2pqjqfohFtvkkPWmKDTsURYPqr5fFxlaI2
 H9VQ==
X-Gm-Message-State: APuU4Z98SlIEJZSbNDaAnrprAGsF4epwQY7Cc8Q4bwFvg0odD3PnuH2Q
 TW8RqQay5GYocIdU+TeKarOWgjOZS/++eQmGa58yyTtzEMnAliA8/rdyXL4sUsH6pgo=
X-Gm-Gg: AZFdTZdqF/YCD0bO0mD7Q4mUZF3547E53lQXDnS2U37jQ4CD7Y7Yu7opwxgkOAOIC23
 5Hn0v0kQzyYoy5JiJHAfeq6J04iIXOGbRno8jwLQJ1mhS2uIwdSHyJOaADHPvZCl6xFCStX8aKF
 RdKWy4mvQcSnLtOgVaxiD3tMt1nuueVgMkPu6LOSoKpIZueYKVikFA36RLNWJheyPPl8FjuL0ZI
 5QD6cvbiy3di6J83OG6q42uqdu7zhh/pdIcoNRJzQ+7vPkopzV9e12Rcv5YdtwGvb9wmr3dYTUl
 dkfwv04vz3UwfXWUMK+ROdaOMjHASWo0Vqpy1FYNDNzqAS1+qaPpNdyziy0xNU6JzAosi6Oi1Dt
 ND/UFyLE9Fe4dyH4CHDnj3VXUNePdCbtIynkE61U2hu7XKNnV4dYvIJ9sJbTgMjY/Bn9O++uJU3
 x97dne21vbtFkVD7Iq0ilPrcpzAoYeRIv6HwsYt9scFXofHrGk3CBDrJtoSEq2PKof5kGlylc86
 yVpFxuwya6W5A44ZMS3bUuGLkupT53JNsscdPaSEsd1huBYsmEj+M9pOQDx2VpVdld8Bv+lC1Qo
 lJjs+xknuMDWZPu1SLohrMyWNEGiq8hzCmT9mwumHP427Zlzj37wRizc1Fw2jgfRNtP1w/3W
X-Received: by 2002:a05:600c:4712:b0:4a2:1a:a120 with SMTP id
 5b1f17b1804b1-4bbeb8bd512mr219739155e9.6.1796659911968; 
 Mon, 07 Dec 2026 08:11:51 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea285a26sm281859075e9.7.2026.12.07.08.11.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:11:51 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 07 Dec 2026 17:10:51 +0100
Subject: [PATCH v5 07/11] drm/meson: serialize OSD state updates with the IRQ
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-meson-g12a-osd2-v5-7-b51b88720aa7@baylibre.com>
References: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
In-Reply-To: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Maxime Jourdan <mjourdan@baylibre.com>, 
 Chris Wilson <chris@chris-wilson.co.uk>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659903; l=4427;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=MdpSt5kOvYF6Dvs0Dwvt3jSzzEgpBD0pCKQ7vdiwEqA=;
 b=g6nB/XyTY8mM5t3xG29mR56KLxb0I4B7IujYC2+1PAVNfSe6Uy+tka3saB3LlvwTJF3MzD6lr
 9751tkwTMCyDx1sIbgRKGSl7U853tKC/FZnCxBb4HfmEa/KYSQ0ZUG4
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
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

Use event_lock when the IRQ consumes the cached OSD state and when atomic
flush publishes the commit flags, matching the lock held by plane update.

Clear the cached enable state under the same lock before disabling the
primary hardware. This prevents the IRQ from programming it during
teardown and prepares the shared state handling for a second OSD.

Fixes: bbbe775ec5b5 ("drm: Add support for Amlogic Meson Graphic Controller")
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c  | 13 +++++++++++++
 drivers/gpu/drm/meson/meson_plane.c |  9 ++++++---
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 71efaa58c183..70acb034b812 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -168,13 +168,16 @@ static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
 	struct meson_drm *priv = meson_crtc->priv;
+	unsigned long flags;
 
 	DRM_DEBUG_DRIVER("\n");
 
 	drm_crtc_vblank_off(crtc);
 
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	priv->viu.osd[0].enabled = false;
 	priv->viu.osd[0].commit = false;
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	priv->viu.vd1_enabled = false;
 	priv->viu.vd1_commit = false;
@@ -193,11 +196,13 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
 	struct meson_drm *priv = meson_crtc->priv;
+	unsigned long flags;
 
 	DRM_DEBUG_DRIVER("\n");
 
 	drm_crtc_vblank_off(crtc);
 
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	priv->viu.osd[0].enabled = false;
 	priv->viu.osd[0].commit = false;
 
@@ -208,6 +213,7 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
 	writel_bits_relaxed(VPP_OSD1_POSTBLEND | VPP_VD1_POSTBLEND |
 			    VPP_VD1_PREBLEND | VPP_POSTBLEND_ENABLE, 0,
 			    priv->io_base + _REG(VPP_MISC));
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	if (crtc->state->event && !crtc->state->active) {
 		spin_lock_irq(&crtc->dev->event_lock);
@@ -239,9 +245,12 @@ static void meson_crtc_atomic_flush(struct drm_crtc *crtc,
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
 	struct meson_drm *priv = meson_crtc->priv;
+	unsigned long flags;
 
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	priv->viu.osd[0].commit = true;
 	priv->viu.vd1_commit = true;
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 }
 
 static const struct drm_crtc_helper_funcs meson_crtc_helper_funcs = {
@@ -333,6 +342,8 @@ void meson_crtc_irq(struct meson_drm *priv)
 	struct meson_crtc *meson_crtc = to_meson_crtc(priv->crtc);
 	unsigned long flags;
 
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
+
 	/* Update the OSD registers */
 	if (priv->viu.osd[0].enabled && priv->viu.osd[0].commit) {
 		meson_crtc_flush_osd(priv, 0);
@@ -393,6 +404,8 @@ void meson_crtc_irq(struct meson_drm *priv)
 		priv->viu.osd[0].commit = false;
 	}
 
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
+
 	/* Update the VD1 registers */
 	if (priv->viu.vd1_enabled && priv->viu.vd1_commit) {
 
diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 85490a03d707..ffefe5ee1ecf 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -427,6 +427,12 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 {
 	struct meson_plane *meson_plane = to_meson_plane(plane);
 	struct meson_drm *priv = meson_plane->priv;
+	unsigned long flags;
+
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
+	meson_plane->enabled = false;
+	priv->viu.osd[meson_plane->index].enabled = false;
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	if (priv->afbcd.ops) {
 		priv->afbcd.ops->reset(priv);
@@ -440,9 +446,6 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 	else
 		writel_bits_relaxed(VPP_OSD1_POSTBLEND, 0,
 				    priv->io_base + _REG(VPP_MISC));
-
-	meson_plane->enabled = false;
-	priv->viu.osd[meson_plane->index].enabled = false;
 }
 
 static const struct drm_plane_helper_funcs meson_plane_helper_funcs = {

-- 
2.34.1

