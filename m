Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F5A607189B
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:12:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=l1CGFmD7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9490C10F471;
	Mon,  7 Dec 2026 16:11:55 +0000 (UTC)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com
 [209.85.128.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 609C610F467
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 16:11:48 +0000 (UTC)
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bb6886d30aso33790565e9.3
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 08:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796659907; x=1797264707;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jaPguDpiNCL1U1v50aE44ZgRp4eO/T7wDRHipU49Of4=;
 b=l1CGFmD7wXXSLN2V/U0HZjqznVlVSPV3cWGZcX/A6FjFEUsIjlFGwul2rTwvGsRoEo
 VfFO5mau6aAAt9CbRgrtSt9X3NsxSdVMvhGDV0SUfjReHvarLkb4GYVRyemmcPjCjqT6
 nuQzOuMmJb2ZA+Y5VtSiTzo9fSO8o8qweEB0WR/45NxLX4gcgMM1BQJhxjpDPhuHdhvt
 +ZWB+gLNVZkQTa/NCPKhSd2fg/T0y124sELlHaYyKI6O02P8SZNUFXlXcoaCiTOrJtbs
 GA1WxjdXAxBhsYhqxGHCJIE2aZUddplpv0T3x8u0xOrDBeCWBnoDNHLUdXl35ACc9fpl
 qH1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796659907; x=1797264707;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jaPguDpiNCL1U1v50aE44ZgRp4eO/T7wDRHipU49Of4=;
 b=s7SvGSutu7ZAcwz+VC8TWhYs3HTbC57KKREArnvp0KzJLo++F95/5SA3Wx7aHUj4E3
 DgNbemWCKBunw1DUv/rvpiTOgMPuUAw+oFVv5h+q2RdxYeaqdG1YKQi+E+3v1wAtMj1I
 3cRDy7tsLBpKHtklM8SOOaTl27NWEajrfDyPQ7F30IUMCOSjS8bZjCsSsEvTPJ2R0Frr
 FycO1aSGIXP3GsLZ4xng7mhMsf3qDpe1I1XWCkGB/r0OS9Ejwn94vaRW/hjILLLHXB/I
 GvN7lNNeWfxu0Jggxlg3itN8Bc46FPh5csLHsyED2TURBERyw8OJKLRG9w8jWgyyYWEa
 KTnA==
X-Gm-Message-State: APuU4Z8tuTPgpuUvMOgh38ZhbbhyzL0Q8iZtTajM2iCoyOYJr31PCQkU
 Fj1HZNZD04a7IYJPo2vnIkdWP1D4Sbx9eeUY0mByVJfe/IB2/Mzij3kZ37Is/+ng4Gk=
X-Gm-Gg: AZFdTZdyvkggYaQ/0yeKJY/Xj/FBLqThIYIgU4y7ypxe7eiv0SW2g4EpCR/zNquccly
 9xmGW03ko+B9VIzPtMgYxjwdeTqtoAdzhf63Qx5fAEPj3NVoKDlGtWEbxWHBRozL9WQMnfBlMOU
 az9hcUzkJDzix8RHf/pNfijn7XRokX1+6IhOtc7KrfpSJ33RPSlV128CaGgJ0jiIH6IY5rDPoBy
 ZVE3VCIPN0NpGnL70luzT40Uv4DJY9fQME0B3o6d6CNwsakpfkHe+eDG/36/PFhTakQ0zAgwJCL
 LU3hTuBxsSDzQi2NQJDGpLCK+BsFCJVPFZ+N7O4NSPO/u/2zmxlSs4lgklCjqvREi1HxRJYoZJy
 EMVZDt5HlzYLth5Bx+rFZWOFyWNolg6tdOWhiEHbP1aOYkGK4xpBoXqi5VLw+dQKvWJRZNAuDsZ
 UHThxn1CXsJ4sPw4AeXsxfHz4rMFoHKe4CJDzVmOgk/I8NPhD7BfdA5b+fdBD1L+pCX1RqZLKsL
 wfz6oWUD2M7ipeuG8BurPe9A0Kz/AOnzhuihMVES6EtFbndthS6KRmwmCE2h1r+bhzGormJ4Aey
 8o+BQYiQyLGQ0Oa7ae+f2zE7okhdoEfqHYBAZ1sv+HUT9v3xJJ8=
X-Received: by 2002:a05:600c:1da5:b0:4a6:4d6b:a840 with SMTP id
 5b1f17b1804b1-4bbeb8c8ccdmr249198485e9.31.1796659906707; 
 Mon, 07 Dec 2026 08:11:46 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea285a26sm281859075e9.7.2026.12.07.08.11.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:11:46 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 07 Dec 2026 17:10:46 +0100
Subject: [PATCH v5 02/11] drm/meson: isolate primary plane scaler setup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-meson-g12a-osd2-v5-2-b51b88720aa7@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659903; l=9183;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=5mJTCyt7a7zUInjelcIt1/g/nTgq70x+dyQ3Jv5UMqk=;
 b=tywa7EBRhlheBj6tBTZD1vTnANpuiVsl9ul/GCm8ZWtzwWK2akAUMjAXWcn1OlXHS7lbzhQ6J
 LolJGbha5ycCC2iTtS2MRaKwZbIM1I62tHGQvABBacl5MmpqMFFLMwE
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

Separate the OSD1 scaler from format, buffer and geometry handling so
another RGB plane can reuse scanout setup without changing the primary
scaler state.

Keep the primary blender dimensions based on crtc_w and crtc_h,
including the existing height division for interlaced modes.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_plane.c | 224 +++++++++++++++++++-----------------
 1 file changed, 119 insertions(+), 105 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 7f57e9377b26..6ea21b143d60 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -149,6 +149,118 @@ static u32 meson_g12a_afbcd_line_stride(struct meson_drm *priv)
 	return ((line_stride + 1) >> 1) << 1;
 }
 
+static void meson_plane_setup_scaler(struct meson_drm *priv,
+				     struct drm_plane_state *new_state,
+				     struct drm_rect *dest)
+{
+	int vsc_ini_rcv_num, vsc_ini_rpt_p0_num;
+	int vsc_bot_rcv_num, vsc_bot_rpt_p0_num;
+	int hsc_ini_rcv_num, hsc_ini_rpt_p0_num;
+	int hf_phase_step, vf_phase_step;
+	int src_w, src_h, dst_w, dst_h;
+	int bot_ini_phase;
+	int hf_bank_len;
+	int vf_bank_len;
+
+	/* Default scaler parameters */
+	vsc_bot_rcv_num = 0;
+	vsc_bot_rpt_p0_num = 0;
+	hf_bank_len = 4;
+	vf_bank_len = 4;
+
+	if (new_state->crtc->mode.flags & DRM_MODE_FLAG_INTERLACE) {
+		vsc_bot_rcv_num = 6;
+		vsc_bot_rpt_p0_num = 2;
+	}
+
+	hsc_ini_rcv_num = hf_bank_len;
+	vsc_ini_rcv_num = vf_bank_len;
+	hsc_ini_rpt_p0_num = (hf_bank_len / 2) - 1;
+	vsc_ini_rpt_p0_num = (vf_bank_len / 2) - 1;
+
+	src_w = fixed16_to_int(new_state->src_w);
+	src_h = fixed16_to_int(new_state->src_h);
+	dst_w = new_state->crtc_w;
+	dst_h = new_state->crtc_h;
+
+	/*
+	 * When the output is interlaced, the OSD must switch between
+	 * each field using the INTERLACE_SEL_ODD (0) of VIU_OSD1_BLK0_CFG_W0
+	 * at each vsync.
+	 * But the vertical scaler can provide such funtionnality if
+	 * is configured for 2:1 scaling with interlace options enabled.
+	 */
+	if (new_state->crtc->mode.flags & DRM_MODE_FLAG_INTERLACE) {
+		dest->y1 /= 2;
+		dest->y2 /= 2;
+		dst_h /= 2;
+	}
+
+	hf_phase_step = ((src_w << 18) / dst_w) << 6;
+	vf_phase_step = (src_h << 20) / dst_h;
+
+	if (new_state->crtc->mode.flags & DRM_MODE_FLAG_INTERLACE)
+		bot_ini_phase = ((vf_phase_step / 2) >> 4);
+	else
+		bot_ini_phase = 0;
+
+	vf_phase_step = (vf_phase_step << 4);
+
+	/* In interlaced mode, scaler is always active */
+	if (src_h != dst_h || src_w != dst_w) {
+		priv->viu.osd_sc_i_wh_m1 = SCI_WH_M1_W(src_w - 1) |
+					   SCI_WH_M1_H(src_h - 1);
+		priv->viu.osd_sc_o_h_start_end = SCO_HV_START(dest->x1) |
+						 SCO_HV_END(dest->x2 - 1);
+		priv->viu.osd_sc_o_v_start_end = SCO_HV_START(dest->y1) |
+						 SCO_HV_END(dest->y2 - 1);
+		/* Enable OSD Scaler */
+		priv->viu.osd_sc_ctrl0 = SC_CTRL0_PATH_EN | SC_CTRL0_SEL_OSD1;
+	} else {
+		priv->viu.osd_sc_i_wh_m1 = 0;
+		priv->viu.osd_sc_o_h_start_end = 0;
+		priv->viu.osd_sc_o_v_start_end = 0;
+		priv->viu.osd_sc_ctrl0 = 0;
+	}
+
+	/* In interlaced mode, vertical scaler is always active */
+	if (src_h != dst_h) {
+		priv->viu.osd_sc_v_ctrl0 =
+					VSC_BANK_LEN(vf_bank_len) |
+					VSC_TOP_INI_RCV_NUM(vsc_ini_rcv_num) |
+					VSC_TOP_RPT_L0_NUM(vsc_ini_rpt_p0_num) |
+					VSC_VERTICAL_SCALER_EN;
+
+		if (new_state->crtc->mode.flags & DRM_MODE_FLAG_INTERLACE)
+			priv->viu.osd_sc_v_ctrl0 |=
+					VSC_BOT_INI_RCV_NUM(vsc_bot_rcv_num) |
+					VSC_BOT_RPT_L0_NUM(vsc_bot_rpt_p0_num) |
+					VSC_PROG_INTERLACE;
+
+		priv->viu.osd_sc_v_phase_step = SC_PHASE_STEP(vf_phase_step);
+		priv->viu.osd_sc_v_ini_phase = VSC_INI_PHASE_BOT(bot_ini_phase);
+	} else {
+		priv->viu.osd_sc_v_ctrl0 = 0;
+		priv->viu.osd_sc_v_phase_step = 0;
+		priv->viu.osd_sc_v_ini_phase = 0;
+	}
+
+	/* Horizontal scaler is only used if width does not match */
+	if (src_w != dst_w) {
+		priv->viu.osd_sc_h_ctrl0 =
+					HSC_BANK_LENGTH(hf_bank_len) |
+					HSC_INI_RCV_NUM0(hsc_ini_rcv_num) |
+					HSC_RPT_P0_NUM0(hsc_ini_rpt_p0_num) |
+					HSC_HORIZ_SCALER_EN;
+		priv->viu.osd_sc_h_phase_step = SC_PHASE_STEP(hf_phase_step);
+		priv->viu.osd_sc_h_ini_phase = 0;
+	} else {
+		priv->viu.osd_sc_h_ctrl0 = 0;
+		priv->viu.osd_sc_h_phase_step = 0;
+		priv->viu.osd_sc_h_ini_phase = 0;
+	}
+}
+
 static void meson_plane_atomic_update(struct drm_plane *plane,
 				      struct drm_atomic_commit *state)
 {
@@ -160,14 +272,6 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	struct drm_framebuffer *fb = new_state->fb;
 	struct drm_gem_dma_object *gem;
 	unsigned long flags;
-	int vsc_ini_rcv_num, vsc_ini_rpt_p0_num;
-	int vsc_bot_rcv_num, vsc_bot_rpt_p0_num;
-	int hsc_ini_rcv_num, hsc_ini_rpt_p0_num;
-	int hf_phase_step, vf_phase_step;
-	int src_w, src_h, dst_w, dst_h;
-	int bot_ini_phase;
-	int hf_bank_len;
-	int vf_bank_len;
 	u8 canvas_id_osd1;
 
 	/*
@@ -259,103 +363,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 		/* Use the pixel's alpha */
 		priv->viu.osd1_ctrl_stat2 &= ~OSD_REPLACE_EN;
 
-	/* Default scaler parameters */
-	vsc_bot_rcv_num = 0;
-	vsc_bot_rpt_p0_num = 0;
-	hf_bank_len = 4;
-	vf_bank_len = 4;
-
-	if (new_state->crtc->mode.flags & DRM_MODE_FLAG_INTERLACE) {
-		vsc_bot_rcv_num = 6;
-		vsc_bot_rpt_p0_num = 2;
-	}
-
-	hsc_ini_rcv_num = hf_bank_len;
-	vsc_ini_rcv_num = vf_bank_len;
-	hsc_ini_rpt_p0_num = (hf_bank_len / 2) - 1;
-	vsc_ini_rpt_p0_num = (vf_bank_len / 2) - 1;
-
-	src_w = fixed16_to_int(new_state->src_w);
-	src_h = fixed16_to_int(new_state->src_h);
-	dst_w = new_state->crtc_w;
-	dst_h = new_state->crtc_h;
-
-	/*
-	 * When the output is interlaced, the OSD must switch between
-	 * each field using the INTERLACE_SEL_ODD (0) of VIU_OSD1_BLK0_CFG_W0
-	 * at each vsync.
-	 * But the vertical scaler can provide such funtionnality if
-	 * is configured for 2:1 scaling with interlace options enabled.
-	 */
-	if (new_state->crtc->mode.flags & DRM_MODE_FLAG_INTERLACE) {
-		dest.y1 /= 2;
-		dest.y2 /= 2;
-		dst_h /= 2;
-	}
-
-	hf_phase_step = ((src_w << 18) / dst_w) << 6;
-	vf_phase_step = (src_h << 20) / dst_h;
-
-	if (new_state->crtc->mode.flags & DRM_MODE_FLAG_INTERLACE)
-		bot_ini_phase = ((vf_phase_step / 2) >> 4);
-	else
-		bot_ini_phase = 0;
-
-	vf_phase_step = (vf_phase_step << 4);
-
-	/* In interlaced mode, scaler is always active */
-	if (src_h != dst_h || src_w != dst_w) {
-		priv->viu.osd_sc_i_wh_m1 = SCI_WH_M1_W(src_w - 1) |
-					   SCI_WH_M1_H(src_h - 1);
-		priv->viu.osd_sc_o_h_start_end = SCO_HV_START(dest.x1) |
-						 SCO_HV_END(dest.x2 - 1);
-		priv->viu.osd_sc_o_v_start_end = SCO_HV_START(dest.y1) |
-						 SCO_HV_END(dest.y2 - 1);
-		/* Enable OSD Scaler */
-		priv->viu.osd_sc_ctrl0 = SC_CTRL0_PATH_EN | SC_CTRL0_SEL_OSD1;
-	} else {
-		priv->viu.osd_sc_i_wh_m1 = 0;
-		priv->viu.osd_sc_o_h_start_end = 0;
-		priv->viu.osd_sc_o_v_start_end = 0;
-		priv->viu.osd_sc_ctrl0 = 0;
-	}
-
-	/* In interlaced mode, vertical scaler is always active */
-	if (src_h != dst_h) {
-		priv->viu.osd_sc_v_ctrl0 =
-					VSC_BANK_LEN(vf_bank_len) |
-					VSC_TOP_INI_RCV_NUM(vsc_ini_rcv_num) |
-					VSC_TOP_RPT_L0_NUM(vsc_ini_rpt_p0_num) |
-					VSC_VERTICAL_SCALER_EN;
-
-		if (new_state->crtc->mode.flags & DRM_MODE_FLAG_INTERLACE)
-			priv->viu.osd_sc_v_ctrl0 |=
-					VSC_BOT_INI_RCV_NUM(vsc_bot_rcv_num) |
-					VSC_BOT_RPT_L0_NUM(vsc_bot_rpt_p0_num) |
-					VSC_PROG_INTERLACE;
-
-		priv->viu.osd_sc_v_phase_step = SC_PHASE_STEP(vf_phase_step);
-		priv->viu.osd_sc_v_ini_phase = VSC_INI_PHASE_BOT(bot_ini_phase);
-	} else {
-		priv->viu.osd_sc_v_ctrl0 = 0;
-		priv->viu.osd_sc_v_phase_step = 0;
-		priv->viu.osd_sc_v_ini_phase = 0;
-	}
-
-	/* Horizontal scaler is only used if width does not match */
-	if (src_w != dst_w) {
-		priv->viu.osd_sc_h_ctrl0 =
-					HSC_BANK_LENGTH(hf_bank_len) |
-					HSC_INI_RCV_NUM0(hsc_ini_rcv_num) |
-					HSC_RPT_P0_NUM0(hsc_ini_rpt_p0_num) |
-					HSC_HORIZ_SCALER_EN;
-		priv->viu.osd_sc_h_phase_step = SC_PHASE_STEP(hf_phase_step);
-		priv->viu.osd_sc_h_ini_phase = 0;
-	} else {
-		priv->viu.osd_sc_h_ctrl0 = 0;
-		priv->viu.osd_sc_h_phase_step = 0;
-		priv->viu.osd_sc_h_ini_phase = 0;
-	}
+	meson_plane_setup_scaler(priv, new_state, &dest);
 
 	/*
 	 * The format of these registers is (x2 << 16 | x1),
@@ -372,6 +380,12 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	priv->viu.osd1_blk0_cfg[4] = ((dest.y2 - 1) << 16) | dest.y1;
 
 	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
+		int dst_w = new_state->crtc_w;
+		int dst_h = new_state->crtc_h;
+
+		if (new_state->crtc->mode.flags & DRM_MODE_FLAG_INTERLACE)
+			dst_h /= 2;
+
 		priv->viu.osd_blend_din0_scope_h = ((dest.x2 - 1) << 16) | dest.x1;
 		priv->viu.osd_blend_din0_scope_v = ((dest.y2 - 1) << 16) | dest.y1;
 		priv->viu.osb_blend0_size = dst_h << 16 | dst_w;

-- 
2.34.1

