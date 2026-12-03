Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D76606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=D/48nT1A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6844F112D3A;
	Fri,  4 Dec 2026 08:00:00 +0000 (UTC)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com
 [209.85.221.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 03A0E112AFC
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 19:22:09 +0000 (UTC)
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4a9be758734so184105f8f.1
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 11:22:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796325727; x=1796930527;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HtVzpjqpsWdgSiITZloiTrl307fGwUycaKlDNBaCjBo=;
 b=D/48nT1AF9feg8ZDv/CL5BFiXFuihU4qaEQTogiGVePs6Hsw6C3Bp+LyE8fnowsjxY
 zZqQjOTTvkZbm5tuPMutaYJkpmYq8v4Us+rC8cTQ8ayuJ/42kkbxJXILtMcAtYb2jG+i
 ZmFIaHhGzFHtmUNcS4aCcb7EnMr9cVzXjXQM7La5SgS/RRhM2IE81tSdzE212NvtlBSB
 NLCxuBv9ueTiaKizOLImxBxv9YM5nbmbBLBhV7AJuUQWGrZCYT6mL4wQb0EJVji9nlt4
 9V/pj7JZGlLQpHXPbB66d2hoQfx8+g2hdx/8iRIOESGU8B8LQatKkBdE6eNUMp/WNkV4
 FE5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796325727; x=1796930527;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HtVzpjqpsWdgSiITZloiTrl307fGwUycaKlDNBaCjBo=;
 b=CsiM9EbWV3+S0k1JaaVZWZ6rzx/OGUNzQ+c8m1Wd7eR986DaMwua2GsGVjg+qzZ0o4
 v93Gwpq+Kogq+aG9jCnWLo2IKYO37qYYXS0hmeugwF/aQEkeuNiGjPFMHAgTuCjg1aC1
 uaiMcvpf5FmE7ASRMWrbtu2oETAbLlXKJ/Jbv9K3MYac7+IEWOveWRn2GLyjzad4NYPj
 343rYDs7x0QFaFDq6xpu9wfp+lJcV4qnhq5yNGz1wLRx86W8tX/3oSFJZ37a607iz2ej
 zDCgUhB6eGwrenmHjLQN8XTmc65BbRvXunoYMnHyZhiTxXtbfZeqrt4UdkJYJjkvDDlp
 83VA==
X-Gm-Message-State: APuU4Z832DEwbeRiT3ezBXZvbX62pb0F8c9QNgJAyzKxJnE/YLh+HM/w
 x+hFe0WM+qYN7gD7cjbeAB2G4Ldw3Qoqp6bHWAzwBMhKA/rvDlbqDLsYX7hsXp9z9z8=
X-Gm-Gg: AZFdTZcdusfkmDtcpVWItPhJg2pZ46sTvUUtwW1bOsI8wCbeDwWnvHiiH8lYPGbdQbN
 Kk7VVxvy1t52JA4Zcfj+F6dmxJoCJdvRQWYxQHEdR3+7vhMefAJPIpfFQjs1hH+ciC3i72dl4o7
 WAmm0yVALl0r6+LtcvSGuGHL2P2SJVqrYtqkKnJI74wuyReC/ZyFxBcSeI5PLLD1ysNp6qc5gyF
 ykco+7kawqDAbQEfken4j4GQjI5UX187o1Fs+h6Wb7tD2E4aN8aWCgRHwuGDWI1Y/75PFI60Pi8
 cXdrMvQPuZZHLF00aIt5UERAR/GA0kCLQ6fxc+WkSmgAw7YGjyxws3IFuM9FOBA5+i2Wd7+OO/n
 VSSOm9lGpFK5rt5VTZ0oGWuQENT29mmqZ9sji2Pq+eIdno7ZfdGLYQxZP1GFAySWW640CiIEySC
 o1jAAX8KDsibwqO1dVb7sZ9Rhvv4MdeVbqzj3AaI3R7hootagt52d5CeMBV0ySkkRpDEiy6fwmm
 7bCJjmqlmIube08IomlZR9vabEtmdU2G31JXs22vyGz4ZMUmH0qyl8ov1EvK51MXUA1VF3+Xfjt
 Ktu2Yxt9BFxxNWofyRVSIB0t4HoiXfHev1iSzZxWinXAugTlD78=
X-Received: by 2002:a05:6000:2902:b0:4ba:e268:831a with SMTP id
 ffacd0b85a97d-4bae2688342mr61982621f8f.6.1796325727414; 
 Thu, 03 Dec 2026 11:22:07 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1723b8a92sm878935f8f.19.2026.12.03.11.22.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 11:22:06 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 03 Dec 2026 20:21:53 +0100
Subject: [PATCH v2 7/9] drm/meson: serialize OSD state updates with the IRQ
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-meson-g12a-osd2-v2-7-8a4a57d32e20@baylibre.com>
References: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
In-Reply-To: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796325720; l=4291;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=li9ZGA7uYM392XTtbyuMkI9JTegs3Go9rrbrF6hJmM0=;
 b=1yyo6AJu8xqo/Rx8csldDtoWGHV2BtzKzb/5bCaOuNZaXUownp1njQ8S4VLl2k1xaJXWIE5kc
 WQM8Yj1FjVPAmG3HmtlFh/AnIEXx6PfgvRqQwkDtQowF8h2LoAl4yHJ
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
index 4d8580263d36..ea198582ebbc 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -413,6 +413,12 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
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
@@ -426,9 +432,6 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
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

