Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73010606A339
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=NICofuBL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9EAFA112D17;
	Fri,  4 Dec 2026 07:59:48 +0000 (UTC)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com
 [209.85.128.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2070510EB3C
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 19:58:40 +0000 (UTC)
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so1503485e9.2
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 11:58:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796327918; x=1796932718;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fIryBjok8Z1U25bjySLEKg4s6zT70qYo1QBEXsg1EUs=;
 b=NICofuBLHLkpUYFT/11AXvP+PGJ0lbqtqlXCrU7N2vAaCdSUqatAENjEWYt2k++TnC
 WqzVo3wn+m6QTlCnUSXNlMZPZCxhtwsmpcvDjgoGbvGS3kpExlBj0+Tv7d3XkxO1MqHF
 eVHq0nspl3XnX0hz4GVWR5/MnDPvX3KBKUL+BmNKiQ+sitWdXjSGO10myWfkoL0QF/tI
 B/tPnDy5pJEAMl7spJq2l57yuERA2FMe2rdEYtIgO/QKqoL1yEgJOQgYvvjpEJRaKn6q
 UAUiOqEzz00L1OFy3nUjGXLkMqLfD5h6DSfBA2KCvR0Royy4lkSsEFN/HOAA8X53r+nA
 TJRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796327918; x=1796932718;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fIryBjok8Z1U25bjySLEKg4s6zT70qYo1QBEXsg1EUs=;
 b=rJ26sX+t9S9FiONnZA6XiXUnzHleMKNm+Ga/nryAKSs2kLmUpGlm7gmeFGUdOmd05k
 pFKlERA4EU1Cjcp2eKbRBbtnvpOQWSPqnie/WDMM15FwZG9EAQpr2JFpSpXJkxS+Dnor
 +zlBCIBfYrrwgUTQe5wvJMfYXLLeB5nQlJDUVXZwx8Oa3tDAAIGSVrF4PM+lzj7VB4kA
 auB2z5SWjyuOY2lSyo9O3ChD9w30BZTSFdTTUSiVWLEA00v3JE6ZCBGr+RxNOtMXNBDd
 JqXDZLGrP7mTQEKWLwO4rM5gdiSN/VJhZPuu0dHJcfWxMUe6zdU3AZtDHVmAcjW6FMUZ
 UYqQ==
X-Gm-Message-State: APuU4Z8e2r64Em2OhBcdDi5pPNjd1ufRJKiCbuHKnLmk6tCIJ81HL1yY
 7SDMAPq36IwomG9sCIOEcCskYIwQvnvCWbOXwPN6X9X8L6k/HrxX+MGvdCRNVY8J3o4=
X-Gm-Gg: AZFdTZfzxEuYi2L/Sc2ANeFNY/Kh4AcDMP48IVxhCAUvTkI5RHD7VmPtqBNAkzJD9YG
 Xb1GZDKd5iUmsSJOzv7yKC/zvBk2VmjHCE1cEOYWB2ohQDjRYoVB4MXF/XVMoszDGvITgpFlzhF
 vkmpM3WCTrJfavaw8CvZ7ddTDM/++tUhJGWZEuxibbHDrdEsklpTr8qhsjXXGhfY2eC6lmgSLxE
 EVcOfMbJ5URLcER29MGIHu2Ezdn64t29ndt/FfCWuGiiNbPaQUn1rujxvF6iBRqimMqMGzo+J06
 XI94LK1iD3kpFxIEKe2/Tn36g98R4aV8BIsa0o5d15HLg6oWkARrQ91lXyu2hubPgrwnX1C6zYm
 uxp+C5ZBDzIDSG8uQ0bzGxWGQf7+r/JPPrlrkJw5gB4W5VVpQ6gVEIXK7fXebaETysS/Mz0L0At
 jIcPmFdaVUygfAw9cXg52jQyScDK8OTaeydsCjjRpp5JzWdh8RlqVTUufhmPzvHK0Cq7gmEmWNn
 eOw+g2tRAWdvWL7iOOMRu6EgM5H9/4/grMs842ED680katklwWBGjEDm6Khi+RwSJ9vu3U28Dqn
 P4s0F+oFTe2ctI/zxO0xbU2+9nLPQ3Ebl7SbYH4PpXBz+xFXjBE=
X-Received: by 2002:a05:600c:34d0:b0:4bb:6a5a:7839 with SMTP id
 5b1f17b1804b1-4bb889428eamr906871585e9.34.1796327918549; 
 Thu, 03 Dec 2026 11:58:38 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00df154sm109336975e9.14.2026.12.03.11.58.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 11:58:38 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 03 Dec 2026 20:55:55 +0100
Subject: [PATCH v3 7/9] drm/meson: serialize OSD state updates with the IRQ
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-meson-g12a-osd2-v3-7-2cf76729b5d5@baylibre.com>
References: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
In-Reply-To: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796327911; l=4291;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=fqjC388oyBOIEjX8YSzN/fhx/4Pv/oPRyFtLqpEN9ko=;
 b=TbDM/hLGTceB4d8T6VBv2+ZYmr2n41laBRx+yeP13DjOipmBDZaEBbWvykfelWJncTNVksOH2
 gJ0G8/bl1dWA53XGtGxsqQ6fmAauMRpK7kTh1wMPbki7P0G2GjhJINe
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-Mailman-Approved-At: Fri, 04 Dec 2026 07:59:46 +0000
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
index 79b86d5338d8..ab3faa8d5226 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -408,6 +408,12 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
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
@@ -421,9 +427,6 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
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

