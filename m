Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86AC2606A33C
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=oM4wSRND
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A1D73112DEB;
	Fri,  4 Dec 2026 08:48:45 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A33C0112D79
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 08:11:10 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-48dee593f18so641475f8f.3
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 00:11:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796371869; x=1796976669;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+Xd4fQvSga4/DbC87tLnppfp4teZwlUDOfHv9OpUU+M=;
 b=oM4wSRND3OLaVvVlPBc/Iytei74GiypeC0zw1JtopXncnJILLA0sUAYNBQeffkSVxo
 TJ8K+ziM0PGpER7adL2eK2FQ9cqv3Y1BJOestK6ZyD162wCLDVJASlwveJhxA5ixxH5q
 awNHDP8QadBRYio/x06rzAuRfsBN1Vr3f1U7qLjtpqLP6MyUyb06mR8Eb6l63BgZzvUr
 ddMo5Y3zQ53L1qzZCYCzznEMaQhtyDjX2fToiy7oBcE0qHc3739BghZD3DthdFbIWoJs
 Yh98yHOWK5ZDYLMRp17ZiAtVzwOKGo6T0n3OGTEJYfIWQ8NRnfIIyJ+iFSvBxAwTghXm
 QxJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796371869; x=1796976669;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+Xd4fQvSga4/DbC87tLnppfp4teZwlUDOfHv9OpUU+M=;
 b=B6s3puUFPYOAVxK3zvL2kgs4mdz3eqcxU95GqvsUSj+CuGMzlyYS6bnaCV9wOEJczE
 7aWYuHy6wVQlrKTzaEC0xNiTLY3wBQc6c8qlgaPjc0JWCVO5G2xp0kIVrod0iyHkLWSi
 uaifwp4Fjp6yJJ+IdHKcraylmQ2D/8UundfAJN8TTlxJY1pB+R+tMhSTds+Ls0ZdeXXl
 0aWmQUWv0GHySKjCDJI1VHs3DuDZtfmvZNuPubzdb5y1ogTRPgCet4B/551B7tyOdc8r
 EPOE7bJsQu0/YZEQ7xgxyeQBagHTnG7+hMYYIVwQUEejicHcMmkQfLwS5rkoUiovSc5d
 sFyQ==
X-Gm-Message-State: APuU4Z8uYy0+UDzEI3Sju10sYcA5Szen8g4eUqmg+xaEkHvhgMSxfkfR
 ZUF0AquHUSf//IhwH9O9ABiUC4FMesd2puZf/HLGujyChpfeztzOwgEdwpV2TA+XMAY=
X-Gm-Gg: AZFdTZebkADbIL0L4xUPdSUG/WiCNymni0f5GGXiAc0NL65tsIQJ5f0Rf+TMm44wO/Z
 PN8+mzEgfXUmfR2nkm53j4RFagmGUj4m+DYwFNvkQWxQVzpvuHO1KjJxNFqqRc2RUriMpXfgFTa
 ZhUnDN9wEmlZyQJ6SajtkW4dz+nkXfnhdWSNsfgrjZtu9nFZiJEy3YVa3l2EWn7VadHsmpnb6I5
 OXWvKexYZm+zsBBVSRNfXjXKtU+/gqf/9pO2E5g0bGl7zJp4OjTmmwMvPxQwU4+V9+9cf35oV6D
 uiJq6Q2245gSKyyYF4YZG0Q+VfPzs6Aq194r1RqklXA+wjf9zjxwD2MElBdF5ReeYAzIWNJdNMX
 d+F2bkMGsDjnL1E88hZilBEwlLANerruyX1HnJsTU+ryxn3wrfnSatyWCiQhc4Wk7jGiiSjJy9e
 hoStFP90o8uLZ+sZM1wQ/2a2QMYP2ccTzNjJwyjDPMj8TGtvrU9/LT/Ym/vtMif2iztyn3t/ilU
 knPr8fOqtP8O7bdwFKpeEhNCcuCV9Rm5xEOo2/VQcCdnCKsgFHRBCNqiSRh9KsuAJtN9FC6wF0j
 diPm0SAIfbTRyyIBua8CRk4Nj9Pge+Y8HwcEerJCPxTLhJh7qLw=
X-Received: by 2002:adf:e013:0:20b0:48d:f99d:a0d2 with SMTP id
 ffacd0b85a97d-4d1e8fa5e76mr1784897f8f.15.1796371869110; 
 Fri, 04 Dec 2026 00:11:09 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17445284esm4107729f8f.44.2026.12.04.00.11.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 00:11:08 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Fri, 04 Dec 2026 09:08:08 +0100
Subject: [PATCH v4 7/9] drm/meson: serialize OSD state updates with the IRQ
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-meson-g12a-osd2-v4-7-ad356340dbd6@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796371859; l=4291;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=OkbhxHlf+Jp8Kqct4lS5d8MBTAj4TJfp5cI39TCVA8I=;
 b=VRL4kev5CCgVrl1zi8Rao/sjXq5cjjv2M6BoHHYNPHlgT3meQiJThdAhF+wY48wst3LXsWA8P
 AhB/dHL+2d+BlPVvNPkwaJzVSCbRvMSR+eq8oUfGEorSNb/Kl6ZwBR6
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
index 7e8b87382fff..2a45f5653f48 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -425,6 +425,12 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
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
@@ -438,9 +444,6 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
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

