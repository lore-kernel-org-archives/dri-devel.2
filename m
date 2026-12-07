Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D41606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:12:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bJn4GV8q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F2FEC10F470;
	Mon,  7 Dec 2026 16:12:05 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 769CD10F465
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 16:11:58 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so2943873f8f.2
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 08:11:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796659917; x=1797264717;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=P4GbuaIoWxEUz4ROm7WQ+MVrmU2rrjh0B+Gk3Pr95Bk=;
 b=bJn4GV8qosHJdXamB+r/S0BLrYqcBxTjguVkT0zH8bQQm1t1KeoMRi/6Cm2f3L0+mt
 b+kLgKlMgEArFEYBUW0d0YKPsMN9iysrMfbuBlB4+bAilqNu7GzjDNAIfxWUCfz/VDDY
 K+L0jwgM3IMOcuVFdL/g4X2363xqkEfbDMyrgn8q6W99APczS8C9Sx7e2yAEouHTokzv
 ZP43mP8oXDIpW8z6Pa3jFUV870fvh/Nd/+z3wKTuys9oKo7OnnXzd9EF4XTHBjfVOyMY
 wCpXujS+evr4YZrXuaG+6ddegaOrwDHe3Fp7rxiN62xGOvKvI/ZD+SihmgW4//+2XT2B
 4/0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796659917; x=1797264717;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=P4GbuaIoWxEUz4ROm7WQ+MVrmU2rrjh0B+Gk3Pr95Bk=;
 b=gYNO8iqIQZ4ndrU4NY2NM0JIwpskF3Sr/Q4hS7Y1/+7eTVMFFmCVX1jpqsA1OpPRgd
 NKnWEbPg55NTzgaOzEcRzN+5v89oP3V4lm24st3aL0VdtCFxbj0/G75WvC/9AhZWJBmA
 H945tkaqjVZ9PQWaeWUbqsh+KxezikHPDVr5IM4+bTXfgugLVyhcUaGfNm8hTY5fsM1t
 cXKJDqb8wgohb9o4zmhRTjk/1O3vNhexVaqA3F8myqCNhxL/w+NjbiUqt7jkHLy+WwG2
 8BoWxBjhaC0u33VU39OGPcyYCRV5uET2wO80xvVk0ONNXWjsuHs7yLZK6dpMJ8iqkDor
 kKhw==
X-Gm-Message-State: APuU4Z+wX/KjqxF5u1Y07IAwWUVC1BtoZ37/4MpKa2F3w8TARJeerphq
 kAVb2AlLuwCgDCgxoBjWDArUOhKLU2fTln94vXiCrQ22F3b23PHvqnfgwOYSrxVwP2g=
X-Gm-Gg: AZFdTZdYfxMGNU26RU/+SU6VU+w3uN7On2V4fOmZeCexSFImOBNV80U9SOpp5phAyI2
 Y6fqvpN5SBGViYC5+fM29vtOslYdPIzO74DkVbsU+DcN4K4mhD1SB+eA0qAw/zoG8zMmbi8Ic1G
 itWd1uxYx2QZgd2o0N7qudXqPrZro7L/rDMAPnuW6zCjNZbIOrdkdX3PCXTEDymdOegcGvugtcm
 pinqAncYUnewrGZW3LzPd1m7HBkZ35cJzMn+pBT3URgsI4NdryMygnSgpKbHgjVKfZcc9yKf9UT
 Mg1VmgTmt3rblcRb8FnSjJ0pm9xP/TR9WiydUBEKRXbhg4JmtYJAaaYYVJ3zUoIGozfB3v2LftN
 VznEJ1uEdMfQL7ekGj2NLUYmzI7OubnNcRInRut4X+kPViYJiFp/zJ9FGPgQy8K2PJtyqADq7AI
 tuS4C2zpSTCaUv0rN/Y/9u9YQ4iE9Thob2wT6EVNsFkb3Z4+VOpQogFpwAXfAZaArd/Yf2peNrO
 ReOIe7xGQqx3v4f856K1uFBevg6FThzfoeBbtmQxUF91P86t4Z5EBRtUYYBLqxaIQpRBx3AOy+X
 yWRkzLgGhPQonW+P1VlhdBKMk2d4f+91+L8s5VXEw5ka2IBeie+kPuk+EsMGDQCEi+HToPVm
X-Received: by 2002:a05:600c:4714:b0:4a3:59c9:a756 with SMTP id
 5b1f17b1804b1-4bbeb850fa7mr221354925e9.6.1796659916634; 
 Mon, 07 Dec 2026 08:11:56 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea285a26sm281859075e9.7.2026.12.07.08.11.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:11:56 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 07 Dec 2026 17:10:55 +0100
Subject: [PATCH v5 11/11] drm/meson: add a linear RGB overlay on G12A OSD2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-meson-g12a-osd2-v5-11-b51b88720aa7@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659903; l=24800;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=Qlqg09G1+QO/16+nhHElCi7STW8vaDcJvqyfGNZDMMA=;
 b=anR415aiJi+LWrgAAkaHzvQBNfOg8FHyhD+Wu31+BHhrPVg2Qv2dQuDs2oOUu1Tnt7lRfrypp
 ueFiAu8n9wzAvZ/Cgv56zvaHqjXNHLBac9mKKHuZ1HKnD83G8fGMuYm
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

The VD1 overlay cannot scan out the RGB buffers used by the UI. Expose
OSD2 above the primary plane on G12A, G12B and SM1 to allow hardware
composition of another RGB layer.

The RGB-to-YUV CSC expects straight RGB. Enable the alpha divider for
premultiplied buffers and use straight alpha at postblend. Limit this
plane to linear buffers without scaling or interlace.

Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c        |  72 +++++++++++++-
 drivers/gpu/drm/meson/meson_drv.c         |  17 +++-
 drivers/gpu/drm/meson/meson_drv.h         |   3 +
 drivers/gpu/drm/meson/meson_encoder_dsi.c |   2 +
 drivers/gpu/drm/meson/meson_plane.c       | 156 +++++++++++++++++++++---------
 drivers/gpu/drm/meson/meson_registers.h   |   5 +
 drivers/gpu/drm/meson/meson_viu.c         |  21 +++-
 drivers/gpu/drm/meson/meson_vpp.c         |   3 +-
 8 files changed, 227 insertions(+), 52 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index b92fed015c39..ad25a2d0cf83 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -12,6 +12,7 @@
 #include <linux/bitfield.h>
 #include <linux/soc/amlogic/meson-canvas.h>
 
+#include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_device.h>
 #include <drm/drm_print.h>
@@ -154,13 +155,65 @@ static void meson_crtc_flush_osd(struct meson_drm *priv, unsigned int index)
 	u32 blk0_cfg4 = index ? VIU_OSD2_BLK0_CFG_W4 : VIU_OSD1_BLK0_CFG_W4;
 	unsigned int i;
 
-	writel_relaxed(osd->ctrl_stat, priv->io_base + _REG(ctrl_stat));
+	if (!osd->enabled) {
+		writel_bits_relaxed(OSD_ENABLE | OSD_BLK0_ENABLE, 0,
+				    priv->io_base + _REG(ctrl_stat));
+		if (index) {
+			writel_bits_relaxed(OSD_BLEND_POSTBLD_SRC_MASK, 0,
+					    priv->io_base + _REG(OSD2_BLEND_SRC_CTRL));
+			writel_bits_relaxed(VIU_OSD_BLEND_DIN_EN(8), 0,
+					    priv->io_base + _REG(VIU_OSD_BLEND_CTRL));
+		}
+		return;
+	}
+
+	if (!index)
+		writel_relaxed(osd->ctrl_stat, priv->io_base + _REG(ctrl_stat));
 	writel_relaxed(osd->ctrl_stat2, priv->io_base + _REG(ctrl_stat2));
 	for (i = 0; i < 4; i++)
 		writel_relaxed(osd->blk0_cfg[i],
 			       priv->io_base + _REG(blk0_cfg + i));
 
 	writel_relaxed(osd->blk0_cfg[4], priv->io_base + _REG(blk0_cfg4));
+
+	if (!index)
+		return;
+
+	meson_canvas_config(priv->canvas, priv->canvas_id_osd[index],
+			    osd->addr, osd->stride, osd->height,
+			    MESON_CANVAS_WRAP_NONE,
+			    MESON_CANVAS_BLKMODE_LINEAR, 0);
+
+	writel_bits_relaxed(OSD_MALI_ALPHA_DIV_EN,
+			    osd->alpha_div ? OSD_MALI_ALPHA_DIV_EN : 0,
+			    priv->io_base + _REG(VIU_OSD2_MALI_UNPACK_CTRL));
+	writel_relaxed(osd->blk0_cfg[3],
+		       priv->io_base + _REG(VIU_OSD_BLEND_DIN3_SCOPE_H));
+	writel_relaxed(osd->blk0_cfg[4],
+		       priv->io_base + _REG(VIU_OSD_BLEND_DIN3_SCOPE_V));
+	/*
+	 * DIN0 and DIN3 feed DOUT0 and DOUT1 directly. The BLEND1-to-BLEND2
+	 * route stays configured but is outside both bypass paths. DIN3 and
+	 * VPP scopes stay in CRTC coordinates; BLEND1_SIZE is the clipped
+	 * OSD2 raster size without the CRTC offset.
+	 */
+	writel_relaxed(osd->blend_size,
+		       priv->io_base + _REG(VIU_OSD_BLEND_BLEND1_SIZE));
+	writel_relaxed((osd->blk0_cfg[3] << 16) | (osd->blk0_cfg[3] >> 16),
+		       priv->io_base + _REG(VPP_OSD2_BLD_H_SCOPE));
+	writel_relaxed((osd->blk0_cfg[4] << 16) | (osd->blk0_cfg[4] >> 16),
+		       priv->io_base + _REG(VPP_OSD2_BLD_V_SCOPE));
+	writel_bits_relaxed(VIU_OSD_BLEND_REORDER(3, 0xf) |
+			    VIU_OSD_BLEND_DIN_EN(8),
+			    VIU_OSD_BLEND_REORDER(3, 2) |
+			    VIU_OSD_BLEND_DIN_EN(8),
+			    priv->io_base + _REG(VIU_OSD_BLEND_CTRL));
+	writel_relaxed(osd->ctrl_stat, priv->io_base + _REG(ctrl_stat));
+	/* DIN3 bypasses the OSD blender, so VPP receives straight alpha. */
+	writel_bits_relaxed(OSD_BLEND_POSTBLD_SRC_MASK |
+			    OSD_BLEND_POSTBLD_PREMULT_EN,
+			    OSD_BLEND_POSTBLD_SRC_OSD2,
+			    priv->io_base + _REG(OSD2_BLEND_SRC_CTRL));
 }
 
 static void meson_crtc_send_pending_event(struct drm_crtc *crtc)
@@ -189,6 +242,9 @@ static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	priv->viu.osd[0].enabled = false;
 	priv->viu.osd[0].commit = false;
+	priv->viu.osd[1].enabled = false;
+	priv->viu.osd[1].commit = false;
+	meson_crtc_flush_osd(priv, 1);
 
 	priv->viu.vd1_enabled = false;
 	priv->viu.vd1_commit = false;
@@ -218,6 +274,8 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	priv->viu.osd[0].enabled = false;
 	priv->viu.osd[0].commit = false;
+	priv->viu.osd[1].enabled = false;
+	priv->viu.osd[1].commit = false;
 
 	priv->viu.vd1_enabled = false;
 	priv->viu.vd1_commit = false;
@@ -250,6 +308,9 @@ static void meson_crtc_atomic_flush(struct drm_crtc *crtc,
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	priv->viu.osd[0].commit = priv->viu.osd[0].enabled;
+	if (priv->osd2_plane &&
+	    drm_atomic_get_new_plane_state(state, priv->osd2_plane))
+		priv->viu.osd[1].commit = true;
 	priv->viu.vd1_commit = priv->viu.vd1_enabled;
 	if (crtc->state->event) {
 		meson_crtc->event = crtc->state->event;
@@ -307,7 +368,8 @@ static void meson_g12a_crtc_enable_osd1(struct meson_drm *priv)
 	writel_relaxed(priv->viu.osd[0].blend_size,
 		       priv->io_base +
 		       _REG(VIU_OSD_BLEND_BLEND0_SIZE));
-	writel_relaxed(priv->viu.osd[0].blend_size,
+	writel_relaxed(priv->viu.osd[1].enabled ? priv->viu.osd[1].blend_size :
+		       priv->viu.osd[0].blend_size,
 		       priv->io_base +
 		       _REG(VIU_OSD_BLEND_BLEND1_SIZE));
 	writel_bits_relaxed(3 << 8, 3 << 8,
@@ -349,6 +411,12 @@ void meson_crtc_irq(struct meson_drm *priv)
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
 
+	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A) &&
+	    priv->viu.osd[1].commit) {
+		meson_crtc_flush_osd(priv, 1);
+		priv->viu.osd[1].commit = false;
+	}
+
 	/* Update the OSD registers */
 	if (priv->viu.osd[0].enabled && priv->viu.osd[0].commit) {
 		meson_crtc_flush_osd(priv, 0);
diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index 8ca096d7c2b8..d6742e857644 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -344,9 +344,14 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 	ret = meson_canvas_alloc(priv->canvas, &priv->canvas_id_osd[0]);
 	if (ret)
 		goto free_drm;
+	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
+		ret = meson_canvas_alloc(priv->canvas, &priv->canvas_id_osd[1]);
+		if (ret)
+			goto free_canvas_osd1;
+	}
 	ret = meson_canvas_alloc(priv->canvas, &priv->canvas_id_vd1_0);
 	if (ret)
-		goto free_canvas_osd1;
+		goto free_canvas_osd2;
 	ret = meson_canvas_alloc(priv->canvas, &priv->canvas_id_vd1_1);
 	if (ret)
 		goto free_canvas_vd1_0;
@@ -429,6 +434,11 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 	ret = meson_overlay_create(priv);
 	if (ret)
 		goto exit_afbcd;
+	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
+		ret = meson_plane_create(priv, 1);
+		if (ret)
+			goto exit_afbcd;
+	}
 
 	ret = meson_crtc_create(priv);
 	if (ret)
@@ -465,6 +475,9 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 	meson_canvas_free(priv->canvas, priv->canvas_id_vd1_1);
 free_canvas_vd1_0:
 	meson_canvas_free(priv->canvas, priv->canvas_id_vd1_0);
+free_canvas_osd2:
+	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A))
+		meson_canvas_free(priv->canvas, priv->canvas_id_osd[1]);
 free_canvas_osd1:
 	meson_canvas_free(priv->canvas, priv->canvas_id_osd[0]);
 free_drm:
@@ -497,6 +510,8 @@ static void meson_drv_unbind(struct device *dev)
 
 	if (priv->canvas) {
 		meson_canvas_free(priv->canvas, priv->canvas_id_osd[0]);
+		if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A))
+			meson_canvas_free(priv->canvas, priv->canvas_id_osd[1]);
 		meson_canvas_free(priv->canvas, priv->canvas_id_vd1_0);
 		meson_canvas_free(priv->canvas, priv->canvas_id_vd1_1);
 		meson_canvas_free(priv->canvas, priv->canvas_id_vd1_2);
diff --git a/drivers/gpu/drm/meson/meson_drv.h b/drivers/gpu/drm/meson/meson_drv.h
index c365e1c83d0b..fcb5487b8950 100644
--- a/drivers/gpu/drm/meson/meson_drv.h
+++ b/drivers/gpu/drm/meson/meson_drv.h
@@ -44,6 +44,7 @@ struct meson_drm_soc_limits {
  * struct meson_osd_state - RGB plane registers applied at vblank
  * @enabled: Whether the OSD is enabled for scanout
  * @commit: Whether the register cache is ready to be applied
+ * @alpha_div: Convert premultiplied RGB to straight RGB before the CSC
  * @ctrl_stat: OSD control and global alpha
  * @ctrl_stat2: Pixel alpha replacement control
  * @blk0_cfg: Format and source/destination rectangles
@@ -56,6 +57,7 @@ struct meson_drm_soc_limits {
 struct meson_osd_state {
 	bool enabled;
 	bool commit;
+	bool alpha_div;
 	u32 ctrl_stat;
 	u32 ctrl_stat2;
 	u32 blk0_cfg[5];
@@ -82,6 +84,7 @@ struct meson_drm {
 	struct drm_device *drm;
 	struct drm_crtc *crtc;
 	struct drm_plane *primary_plane;
+	struct drm_plane *osd2_plane;
 	struct drm_plane *overlay_plane;
 	void *encoders[MESON_ENC_LAST];
 
diff --git a/drivers/gpu/drm/meson/meson_encoder_dsi.c b/drivers/gpu/drm/meson/meson_encoder_dsi.c
index faa309cb97a6..8283734aedac 100644
--- a/drivers/gpu/drm/meson/meson_encoder_dsi.c
+++ b/drivers/gpu/drm/meson/meson_encoder_dsi.c
@@ -74,6 +74,7 @@ static void meson_encoder_dsi_atomic_enable(struct drm_bridge *bridge,
 	writel_relaxed(0, priv->io_base + _REG(ENCL_TST_EN));
 
 	writel_bits_relaxed(BIT(0), 0, priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_EN_CTRL));
+	writel_bits_relaxed(BIT(0), 0, priv->io_base + _REG(VPP_WRAP_OSD2_MATRIX_EN_CTRL));
 
 	writel_relaxed(1, priv->io_base + _REG(ENCL_VIDEO_EN));
 }
@@ -88,6 +89,7 @@ static void meson_encoder_dsi_atomic_disable(struct drm_bridge *bridge,
 	writel_relaxed(0, priv->io_base + _REG(ENCL_VIDEO_EN));
 
 	writel_bits_relaxed(BIT(0), BIT(0), priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_EN_CTRL));
+	writel_bits_relaxed(BIT(0), BIT(0), priv->io_base + _REG(VPP_WRAP_OSD2_MATRIX_EN_CTRL));
 }
 
 static const struct drm_bridge_funcs meson_encoder_dsi_bridge_funcs = {
diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index a45255e6567d..e9f3ff3755fb 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -10,6 +10,7 @@
  */
 
 #include <linux/bitfield.h>
+#include <linux/sizes.h>
 
 #include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
@@ -94,16 +95,16 @@ static int meson_plane_atomic_check(struct drm_plane *plane,
 	if (IS_ERR(crtc_state))
 		return PTR_ERR(crtc_state);
 
-	/*
-	 * Only allow :
-	 * - Upscaling up to 5x, vertical and horizontal
-	 * - Final coordinates must match crtc size
-	 */
-	ret = drm_atomic_helper_check_plane_state(new_plane_state,
-						  crtc_state,
-						  FRAC_16_16(1, 5),
+	if (meson_plane->index &&
+	    crtc_state->adjusted_mode.flags & DRM_MODE_FLAG_INTERLACE)
+		return -EINVAL;
+
+	/* OSD1 can upscale up to 5x; OSD2 is positioned without scaling. */
+	ret = drm_atomic_helper_check_plane_state(new_plane_state, crtc_state,
+						  meson_plane->index ?
+						  DRM_PLANE_NO_SCALING : FRAC_16_16(1, 5),
 						  DRM_PLANE_NO_SCALING,
-						  false, true);
+						  meson_plane->index != 0, true);
 	if (ret)
 		return ret;
 
@@ -115,6 +116,20 @@ static int meson_plane_atomic_check(struct drm_plane *plane,
 	if (!IS_ALIGNED(gem->dma_addr + fb->offsets[0], alignment))
 		return -EINVAL;
 
+	if (!meson_plane->index || !new_plane_state->visible)
+		return 0;
+
+	if ((new_plane_state->src.x1 | new_plane_state->src.y1 |
+	     new_plane_state->src.x2 | new_plane_state->src.y2) & 0xffff)
+		return -EINVAL;
+
+	/* The canvas stride is a 12-bit field in units of eight bytes. */
+	if (fb->pitches[0] >= SZ_32K)
+		return -EINVAL;
+
+	if (!IS_ALIGNED(fb->pitches[0], 8))
+		return -EINVAL;
+
 	return 0;
 }
 
@@ -275,6 +290,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	unsigned long flags;
 	unsigned int index = meson_plane->index;
 	struct meson_osd_state *osd = &priv->viu.osd[index];
+	bool afbcd = false;
 
 	/*
 	 * Update Coordinates
@@ -284,18 +300,27 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	 */
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
 
-	/* Check if AFBC decoder is required for this buffer */
-	if ((meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM) ||
-	     meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) &&
-	    drm_is_afbc(fb->modifier))
-		priv->viu.osd1_afbcd = true;
-	else
-		priv->viu.osd1_afbcd = false;
+	if (index && !new_state->visible) {
+		osd->enabled = false;
+		spin_unlock_irqrestore(&priv->drm->event_lock, flags);
+		return;
+	}
+
+	if (index) {
+		dest = new_state->dst;
+	} else {
+		/* Only OSD1 has an AFBC decoder in this pipeline. */
+		if ((meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM) ||
+		     meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) &&
+		    drm_is_afbc(fb->modifier))
+			afbcd = true;
+		priv->viu.osd1_afbcd = afbcd;
+	}
 
-	/* Enable OSD and BLK0, set max global alpha */
-	osd->ctrl_stat = OSD_ENABLE |
-				   (0x100 << OSD_GLOBAL_ALPHA_SHIFT) |
-				   OSD_BLK0_ENABLE;
+	/* Enable OSD and BLK0. */
+	osd->ctrl_stat = OSD_ENABLE | OSD_BLK0_ENABLE |
+		((index ? DIV_ROUND_CLOSEST(new_state->alpha * 256, 0xffff) :
+		  0x100) << OSD_GLOBAL_ALPHA_SHIFT);
 
 	osd->ctrl_stat2 = readl(priv->io_base +
 					  _REG(index ? VIU_OSD2_CTRL_STAT2 : VIU_OSD1_CTRL_STAT2));
@@ -303,7 +328,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	/* Set up BLK0 to point to the right canvas */
 	osd->blk0_cfg[0] = priv->canvas_id_osd[index] << OSD_CANVAS_SEL;
 
-	if (priv->viu.osd1_afbcd) {
+	if (afbcd) {
 		if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
 			/* This is the internal decoding memory address */
 			priv->viu.osd1_blk1_cfg4 = MESON_G12A_AFBCD_OUT_ADDR;
@@ -327,7 +352,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXBB))
 		osd->blk0_cfg[0] |= OSD_OUTPUT_COLOR_RGB;
 
-	if (priv->viu.osd1_afbcd &&
+	if (afbcd &&
 	    meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
 		osd->blk0_cfg[0] |= OSD_MALI_SRC_EN |
 			priv->afbcd.ops->fmt_to_blk_mode(fb->modifier,
@@ -363,7 +388,14 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 		/* Use the pixel's alpha */
 		osd->ctrl_stat2 &= ~OSD_REPLACE_EN;
 
-	meson_plane_setup_scaler(priv, new_state, &dest);
+	if (index) {
+		/* The RGB-to-YUV CSC requires straight RGB components. */
+		osd->alpha_div = fb->format->has_alpha &&
+			new_state->pixel_blend_mode == DRM_MODE_BLEND_PREMULTI;
+	}
+
+	if (!index)
+		meson_plane_setup_scaler(priv, new_state, &dest);
 
 	/*
 	 * The format of these registers is (x2 << 16 | x1),
@@ -383,8 +415,12 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 		int dst_w = new_state->crtc_w;
 		int dst_h = new_state->crtc_h;
 
-		if (new_state->crtc->mode.flags & DRM_MODE_FLAG_INTERLACE)
+		if (index) {
+			dst_w = drm_rect_width(&dest);
+			dst_h = drm_rect_height(&dest);
+		} else if (new_state->crtc->mode.flags & DRM_MODE_FLAG_INTERLACE) {
 			dst_h /= 2;
+		}
 
 		osd->blend_size = dst_h << 16 | dst_w;
 	}
@@ -397,7 +433,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	osd->height = fb->height;
 	osd->width = fb->width;
 
-	if (priv->viu.osd1_afbcd) {
+	if (afbcd) {
 		priv->afbcd.modifier = fb->modifier;
 		priv->afbcd.format = fb->format->format;
 		priv->afbcd.aligned_height = fb_to_afbc_fb(fb)->aligned_height;
@@ -408,7 +444,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 				meson_g12a_afbcd_line_stride(priv);
 	}
 
-	if (!meson_plane->enabled) {
+	if (!index && !meson_plane->enabled) {
 		/* Reset OSD1 before enabling it on GXL+ SoCs */
 		if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM) ||
 		    meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXL))
@@ -435,6 +471,9 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 	priv->viu.osd[meson_plane->index].commit = false;
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
+	if (meson_plane->index)
+		return;
+
 	if (priv->afbcd.ops) {
 		priv->afbcd.ops->reset(priv);
 		priv->afbcd.ops->disable(priv);
@@ -468,6 +507,9 @@ static bool meson_plane_format_mod_supported(struct drm_plane *plane,
 	if (modifier == DRM_FORMAT_MOD_LINEAR)
 		return true;
 
+	if (meson_plane->index)
+		return false;
+
 	if (!meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM) &&
 	    !meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A))
 		return false;
@@ -510,6 +552,13 @@ static const uint32_t supported_drm_formats[] = {
 	DRM_FORMAT_RGB565,
 };
 
+static const u32 supported_drm_formats_osd2[] = {
+	DRM_FORMAT_ARGB8888,
+	DRM_FORMAT_ABGR8888,
+	DRM_FORMAT_XRGB8888,
+	DRM_FORMAT_XBGR8888,
+};
+
 static const uint64_t format_modifiers_afbc_gxm[] = {
 	DRM_FORMAT_MOD_ARM_AFBC(AFBC_FORMAT_MOD_BLOCK_SIZE_16x16 |
 				AFBC_FORMAT_MOD_SPARSE |
@@ -562,7 +611,7 @@ static const uint64_t format_modifiers_default[] = {
 /**
  * meson_plane_create - Register an RGB plane
  * @priv: Meson DRM device
- * @index: Zero-based OSD index
+ * @index: OSD index, 0 for the primary plane or 1 for the G12A overlay
  *
  * Return: 0 on success or a negative error code.
  */
@@ -571,8 +620,9 @@ int meson_plane_create(struct meson_drm *priv, unsigned int index)
 	struct meson_plane *meson_plane;
 	struct drm_plane *plane;
 	const uint64_t *format_modifiers = format_modifiers_default;
+	unsigned int blend_modes = BIT(DRM_MODE_BLEND_PIXEL_NONE) |
+				   BIT(DRM_MODE_BLEND_COVERAGE);
 	int ret;
-	unsigned int blend_modes = BIT(DRM_MODE_BLEND_PIXEL_NONE) | BIT(DRM_MODE_BLEND_COVERAGE);
 
 	meson_plane = devm_kzalloc_obj(priv->drm->dev, *meson_plane);
 	if (!meson_plane)
@@ -582,17 +632,21 @@ int meson_plane_create(struct meson_drm *priv, unsigned int index)
 	meson_plane->index = index;
 	plane = &meson_plane->base;
 
-	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM))
-		format_modifiers = format_modifiers_afbc_gxm;
-	else if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A))
-		format_modifiers = format_modifiers_afbc_g12a;
-
-	ret = drm_universal_plane_init(priv->drm, plane, 0xFF,
-					&meson_plane_funcs,
-					supported_drm_formats,
-					ARRAY_SIZE(supported_drm_formats),
-					format_modifiers,
-					DRM_PLANE_TYPE_PRIMARY, "meson_primary_plane");
+	if (!index) {
+		if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM))
+			format_modifiers = format_modifiers_afbc_gxm;
+		else if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A))
+			format_modifiers = format_modifiers_afbc_g12a;
+	}
+
+	ret = drm_universal_plane_init(priv->drm, plane, BIT(0),
+				       &meson_plane_funcs,
+				       index ? supported_drm_formats_osd2 : supported_drm_formats,
+				       index ? ARRAY_SIZE(supported_drm_formats_osd2) :
+					       ARRAY_SIZE(supported_drm_formats),
+				       format_modifiers,
+				       index ? DRM_PLANE_TYPE_OVERLAY : DRM_PLANE_TYPE_PRIMARY,
+				       index ? "meson_osd2_plane" : "meson_primary_plane");
 	if (ret) {
 		devm_kfree(priv->drm->dev, meson_plane);
 		return ret;
@@ -600,18 +654,30 @@ int meson_plane_create(struct meson_drm *priv, unsigned int index)
 
 	drm_plane_helper_add(plane, &meson_plane_helper_funcs);
 
-	/* For now, OSD Primary plane is always on the front */
 	ret = drm_plane_create_zpos_immutable_property(plane, index + 1);
-	if (ret) {
-		drm_plane_cleanup(plane);
-		return ret;
+	if (ret)
+		goto cleanup;
+
+	if (index) {
+		ret = drm_plane_create_alpha_property(plane);
+		if (ret)
+			goto cleanup;
+
+		blend_modes |= BIT(DRM_MODE_BLEND_PREMULTI);
 	}
 
 	ret = drm_plane_create_blend_mode_property(plane, blend_modes);
 	if (ret)
-		return ret;
+		goto cleanup;
 
-	priv->primary_plane = plane;
+	if (index)
+		priv->osd2_plane = plane;
+	else
+		priv->primary_plane = plane;
 
 	return 0;
+
+cleanup:
+	drm_plane_cleanup(plane);
+	return ret;
 }
diff --git a/drivers/gpu/drm/meson/meson_registers.h b/drivers/gpu/drm/meson/meson_registers.h
index 3d73d00a1f4c..4b882d628192 100644
--- a/drivers/gpu/drm/meson/meson_registers.h
+++ b/drivers/gpu/drm/meson/meson_registers.h
@@ -238,6 +238,9 @@
 #define VIU_OSD2_TEST_RDDATA 0x1a4c
 #define VIU_OSD2_PROT_CTRL 0x1a4e
 #define VIU_OSD2_MALI_UNPACK_CTRL 0x1abd
+#define		OSD_MALI_ALPHA_DIV_EN		BIT(28)
+#define		OSD_MALI_ALPHA_DIV_CLK_GATE	GENMASK(27, 26)
+#define		OSD_MALI_ALPHA_MAPPING		GENMASK(25, 24)
 #define VIU_OSD2_DIMM_CTRL 0x1acf
 
 #define VIU_OSD3_CTRL_STAT 0x3d80
@@ -1896,6 +1899,8 @@
 #define		VD_BLEND_POSTBLD_PREMULT_EN     BIT(16)
 #define OSD1_BLEND_SRC_CTRL 0x1dfd
 #define OSD2_BLEND_SRC_CTRL 0x1dfe
+#define		OSD_BLEND_POSTBLD_PREMULT_EN    BIT(16)
+#define		OSD_BLEND_POSTBLD_SRC_MASK      GENMASK(11, 8)
 #define		OSD_BLEND_POSTBLD_SRC_VD1       (1 << 8)
 #define		OSD_BLEND_POSTBLD_SRC_VD2       (2 << 8)
 #define		OSD_BLEND_POSTBLD_SRC_OSD1      (3 << 8)
diff --git a/drivers/gpu/drm/meson/meson_viu.c b/drivers/gpu/drm/meson/meson_viu.c
index f618e6ba4731..29562da3efa1 100644
--- a/drivers/gpu/drm/meson/meson_viu.c
+++ b/drivers/gpu/drm/meson/meson_viu.c
@@ -24,6 +24,8 @@
  * - OSD1 RGB565/RGB888/xRGB8888 scanout
  * - RGB conversion to x/cb/cr
  * - Progressive or Interlace buffer scanout
+ * - Linear 32-bit RGB on OSD2 with plane alpha on G12A, G12B and SM1
+ *   (progressive scanout without scaling)
  * - OSD1 Commit on Vsync
  * - HDR OSD matrix for GXL/GXM
  *
@@ -35,8 +37,7 @@
  * - Colorkey Alpha matching
  * - Big endian scanout
  * - X/Y reverse scanout
- * - Global alpha setup
- * - OSD2 support, would need interlace switching on vsync
+ * - Global alpha setup on OSD1
  * - OSD1 full scaling to support TV overscan
  */
 
@@ -428,6 +429,7 @@ void meson_viu_init(struct meson_drm *priv)
 		meson_viu_load_matrix(priv);
 	else if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
 		meson_viu_set_g12a_osd_matrix(priv, 0, RGB709_to_YUV709l_coeff);
+		meson_viu_set_g12a_osd_matrix(priv, 1, RGB709_to_YUV709l_coeff);
 		/* fix green/pink color distortion from vendor u-boot */
 		writel_bits_relaxed(OSD1_HDR2_CTRL_REG_ONLY_MAT |
 				OSD1_HDR2_CTRL_VDIN0_HDR2_TOP_EN, 0,
@@ -495,6 +497,19 @@ void meson_viu_init(struct meson_drm *priv)
 				    priv->io_base + _REG(DOLBY_PATH_CTRL));
 
 		meson_viu_g12a_disable_osd1_afbc(priv);
+
+		/* OSD2 uses the canvas path without its scaler or AFBC decoder. */
+		writel_relaxed(0, priv->io_base + _REG(OSD2_SC_CTRL0));
+		writel_relaxed(0, priv->io_base + _REG(OSD2_VSC_CTRL0));
+		writel_relaxed(0, priv->io_base + _REG(OSD2_HSC_CTRL0));
+		writel_relaxed(0, priv->io_base + _REG(VIU_OSD2_DIMM_CTRL));
+		writel_bits_relaxed(OSD_PATH_OSD_AXI_SEL_OSD2_AFBCD, 0,
+				    priv->io_base + _REG(OSD_PATH_MISC_CTRL));
+		writel_bits_relaxed(VIU_OSD1_MALI_UNPACK_EN |
+				    OSD_MALI_ALPHA_DIV_EN |
+				    OSD_MALI_ALPHA_DIV_CLK_GATE |
+				    OSD_MALI_ALPHA_MAPPING, 0,
+				    priv->io_base + _REG(VIU_OSD2_MALI_UNPACK_CTRL));
 	}
 
 	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM))
@@ -502,5 +517,7 @@ void meson_viu_init(struct meson_drm *priv)
 
 	priv->viu.osd[0].enabled = false;
 	priv->viu.osd[0].commit = false;
+	priv->viu.osd[1].enabled = false;
+	priv->viu.osd[1].commit = false;
 	priv->viu.osd1_interlace = false;
 }
diff --git a/drivers/gpu/drm/meson/meson_vpp.c b/drivers/gpu/drm/meson/meson_vpp.c
index 5df1957c8e41..6ca1ce744f7b 100644
--- a/drivers/gpu/drm/meson/meson_vpp.c
+++ b/drivers/gpu/drm/meson/meson_vpp.c
@@ -18,8 +18,7 @@
  * VPP Handles all the Post Processing after the Scanout from the VIU
  * We handle the following post processings :
  *
- * - Postblend, Blends the OSD1 only
- *	We exclude OSD2, VS1, VS1 and Preblend output
+ * - Postblend for OSD1, and for OSD2 on G12A, G12B and SM1
  * - Vertical OSD Scaler for OSD1 only, we disable vertical scaler and
  *	use it only for interlace scanout
  * - Intermediate FIFO with default Amlogic values

-- 
2.34.1

