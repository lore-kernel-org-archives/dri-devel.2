Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E22AE606A330
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 08:00:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nFbrBHdq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF27810F4ED;
	Tue,  1 Dec 2026 07:59:52 +0000 (UTC)
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com
 [209.85.128.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C2C8C10E32A
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 21:58:56 +0000 (UTC)
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bb702a7548so100968605e9.1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 13:58:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796075935; x=1796680735;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lmsCPahnOJhbp+NkdsObOair5So/TI8LF+IQKGvHjTs=;
 b=nFbrBHdqGAGz0lg8XzpJCXu2X1Od0F+UVb6d55FpI5vklatbTW0MtwritArTAwgLsD
 BYMyat1pfb4S1d2UhX5KWu2/KUtX2Vx5nvBjF8Gc20k3NnL13Lw1kLioNarg5WiqWTAw
 cIvzIpiOw1SwgDe0EfigUjKbiLXJBKmvgclXOMchIWiiARMuL53RAx76mp8fwZS2D1QP
 b82hXEF0nWuY3hcFQ70c3AxefMCzwtIekOh5cMJdy4xaM4A4IGwHJ/F58tpZ6QibsPZw
 +1dYwGz9aoYB+eBbs6TyqVdqYEOGpuSkVLEyTlt7v16s90Yo8RUrb1o2ivzqHGjtg8uh
 pT1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075935; x=1796680735;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lmsCPahnOJhbp+NkdsObOair5So/TI8LF+IQKGvHjTs=;
 b=nX5gzPZv1q4Em/kwhD3iX+GUzykyxffmyK9e8zkcxoBOFpAzvnZhPduzgK4HAiTlbi
 IjWQnXLXFpO62llwp3QXMEVPIXwDO2h+WQJb80KGs2Yo1nJq1atUzvdwUZ3LSNY6PoIV
 rUHH8CVAlNajoXKy82jc6d5lfbkdKxa09X3O6i+Ro6cj6H74+Eegw6ujEp5JBf72NH/7
 t5doxAoH/dXdHK7b0gWztFkruyOZTs8XF7L4zEwBjwhoWMar2B2/edO6h3Dub5EiQgBu
 DPynlPhEY8F+G1/BIm/XGomXnt7WZ9KqSGxHlMfbV59XB7i3ZbBNCf1x3cquqWhnQPlz
 G4TQ==
X-Gm-Message-State: APuU4Z/AhE0nY4SZVUDnWIa1QIxVsnQcSwzvU6iDPFwM+0GZp10SNfUN
 4SkyjBCtfSvPudZ3s7fyzvjYucFmaR2d6qvurNiKqID4qtyr7wudYW5APqnVHGie7gs=
X-Gm-Gg: AZFdTZeZUeLTaT+/7gqr+UM7JavEixokVGxF7GqiNgJR03kI/xGoov3Gb7br4/LVu5y
 pvVT122FHVz5PbHLohlPp9tkG5i5lDG+gb9rXTV0gDK1xuI4FU1KuwAaPntvwJRNDEpFaRvegFO
 t9f9qVuFE8XLWmrgjtdJAXBiZh2SGxjOWKKDWxbbMvvF4bK0f9DvU1hzvoU1CcMDBx5knnjeLyh
 UzVQzes2Jn8UY2ihXiIRpcaOOBfV2JdduuzCSR8Q23HPNuS+BTNYa2nv0Mg2+OjLu1+jagTUTof
 r32LJznI7O2S3sUTEoWHMJzgwPpcxm5YBjDvpcNUYGB9cBb+zwdXVDasb9lapE0KctPFxBgGVP4
 teR/uQ7AcrS5wHMgnYbRGBfEdgWEV0aOTjtj8oWw+2hOr/W9YfCtAqGIvkZkAJgBmHc4cPQ5DzD
 IcVPyGRwSW/DEbunDGVMzZ9eeq/wGkwkcQJqkzwCUbmlGQUTTtCQAaeRyzWfiCXtT9M8+BV46UR
 tdwTFpx9B2RFGFwZb9Z6C8kDdPtZMZWE2pFCmrCPFgUyIypFEVXsm4mzJqQ8jmsJF1x9vAKDaig
 Tu3C7g6Brn45V2DWmlKA7YUquEoFKKbKatOqmQcNQd7C21kt5gw=
X-Received: by 2002:a05:600c:840d:b0:4bb:6814:738c with SMTP id
 5b1f17b1804b1-4bb88820cedmr729443775e9.22.1796075935184; 
 Mon, 30 Nov 2026 13:58:55 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b9add26sm67416090f8f.44.2026.11.30.13.58.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:58:54 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 30 Nov 2026 22:57:56 +0100
Subject: [PATCH 7/8] drm/meson: serialize OSD state updates with the IRQ
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-meson-g12a-osd2-v1-7-aa982300c20e@baylibre.com>
References: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
In-Reply-To: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796075927; l=3481;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=CRre4rv454fwp/JOWiHRNtwGSzqFDQRR7KDlnaU/tvg=;
 b=xxPKwx/nai+Z9a3/pG9iEtJzVGEZWZzB8I3s/Gwq3WrqPEwRRDHwhb9VNXYeUkn4+xzMfjHkl
 tT4vL2TJFnZCwz2DjaC05hdt1EWbzZdpVyxmY6wJHMRDIL+Su6R3j1f
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-Mailman-Approved-At: Tue, 01 Dec 2026 07:59:46 +0000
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use event_lock when the IRQ consumes the cached OSD state and when atomic
flush publishes the commit flags, matching the lock held by plane update.

Clear the cached enable state under the same lock before disabling the
primary hardware. This prevents the IRQ from programming it during
teardown and prepares the shared state handling for a second OSD.

Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c  | 10 ++++++++++
 drivers/gpu/drm/meson/meson_plane.c |  9 ++++++---
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 55edb8e2e1af..b2181151acd6 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -170,13 +170,16 @@ static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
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
@@ -241,9 +244,12 @@ static void meson_crtc_atomic_flush(struct drm_crtc *crtc,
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
@@ -335,6 +341,8 @@ void meson_crtc_irq(struct meson_drm *priv)
 	struct meson_crtc *meson_crtc = to_meson_crtc(priv->crtc);
 	unsigned long flags;
 
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
+
 	/* Update the OSD registers */
 	if (priv->viu.osd[0].enabled && priv->viu.osd[0].commit) {
 		meson_crtc_flush_osd(priv, 0);
@@ -395,6 +403,8 @@ void meson_crtc_irq(struct meson_drm *priv)
 		priv->viu.osd[0].commit = false;
 	}
 
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
+
 	/* Update the VD1 registers */
 	if (priv->viu.vd1_enabled && priv->viu.vd1_commit) {
 
diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index dca295841728..1af65299497f 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -415,6 +415,12 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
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
@@ -428,9 +434,6 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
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

