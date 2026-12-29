Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5861606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:35:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=PAw62dEi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 51EAE10F80F;
	Tue, 29 Dec 2026 16:35:11 +0000 (UTC)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 13CF510F80F
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 16:34:48 +0000 (UTC)
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bd85564de9so44538915e9.2
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 08:34:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798562086; x=1799166886;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rDCd0S8GCaCGAr27bUUj/EHkYcrrgUxfLH1v742ACcE=;
 b=PAw62dEi92R86pRiZJBqOHTNFds9YSRFebsu684ZUYW8LlUZH/W4Jdnx4ZI8gKSij0
 +oOjoD42iKeHDkAswyB+iCqJrXFYJNgoTbHnlInt+NINA8pnS5aVSOKnWF86NXsgLwp2
 zL7mwnUlm/hrtRgc+W8G9X36Ur7Qa9agC20Y0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798562086; x=1799166886;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rDCd0S8GCaCGAr27bUUj/EHkYcrrgUxfLH1v742ACcE=;
 b=LpBOXDG2FQYhJEzx/hTXF5fnr6f8PKryZvPaxuASgt66tFgFpSt7I418gExWVSFVD/
 +JOfX1T4Y8iSjS2ysxco6dWQot9/yu8C7AZmJw5UIlriDxBrw2M/HfGY6sp3Thg9V/Kq
 TVhA+xtNjoWerJJ5ncOzZSZTFr1bvfrChwHTYYwsZIv5AIj62K7bDdUR5wJhLqMEdAUV
 zciqCqBCRRHW/thPBFFVzqU8O3JDGY4PzbiXB1KHE5wGBEuxqSURdNiXrYiDOu9Q1zdN
 YQzTpINSc99c8Ql6pBi7PryHdilaR2g0FDlVIwRbzOhu4F8KZs+KfT3e/m7oVAeaTtal
 UdxA==
X-Forwarded-Encrypted: i=1;
 AL+hErFU6ofI8hzpYPYGmSL8oxB0ykn3ZA5KuHNxXUorRWMtfrNbNwEtWIGo1Hf47XfgIGLgTMFQ5iIpQoY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHwbr8uIqf7FybRtjF7OOmA5gfjNh2djkQfYDCC/qEwMGL8epdn
 WEm1b+bTLU721HKlz8M0K5hYLhAt861F56ZYL6odvbqqqJghYpIm1O3NTeVLJKxBlX0=
X-Gm-Gg: AZFdTZcV2GrBI/FN1mkapIRdQFIqw2EKfjQK1w1eWfBeTNGSygk8Gk2vPXfFPHNLbij
 cdvIVEutaUbeGknABBWgJ4+RyGCvgepjDmafdcD/xQ/wIy3Yu79NRpH5rFLNecGvYbFB3rH+S4a
 Jn+xc/EgTUjKFI8y5wnCkOY3dtUkrnbgwRMa9uUV0CPyrxTT914007Dkk58h5PlYkQV8lvHqF6W
 PBRbiqfHu+AsrX9H4m/5fQE8ZSHmllWqJRxnmJweZ6ZcjmPd/9Tc3b5cD8fKXfgNwcydt6layxJ
 CY8FHLU9cbWY+V1v2pJdLjmnNxcgAucDKKjbws/qIwJl1zpk6uzhwH9uX+vNL+ayehHce9z37YU
 TcEOtUO0oLaT3w1kY51OYvpYlieKhby73kI+AvC2VxsZAaE1cCH7qBvzPuQgCO/GYsPk9v6B4gD
 mgbEyxfqoijxdL7KRbtA3m748fMjvgo+QfwIqEd2QJp4YB5gW+uETPN/L/4KaFkYFWxDM7ZSRNP
 r6vaYZqHCettGj1bbfPCIKgdvYaa3H4eCAqdSYoyVqQJheSnRTSrg0sU81qz1zXk+pJlBasyC/A
 hj4FA0oXqA5st9GF9mvRsUYpCUzFXbKbPVqMh/I+B+3RMNm+D2Af22u5UO48O8lXHzVmdXe6tlT
 BD6Vgl5/pO/wB9XHSTjh66V6uCPMOm7H5+OThjwPWAxkQZSp+cWXJ2DvOYTIhpeJezFlVny9ejB
 fW8xg27j3Xehdp++k+JB4er+NXmaqJZ4KWCUADEfbmyHsA
X-Received: by 2002:a05:600c:8b74:b0:4bc:2528:e971 with SMTP id
 5b1f17b1804b1-4bdcf89135amr345888625e9.11.1798562086535; 
 Tue, 29 Dec 2026 08:34:46 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f6307sm851597905e9.13.2026.12.29.08.34.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 08:34:46 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: linux-amarula@amarulasolutions.com, michael@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 David Airlie <airlied@gmail.com>, Fabio Estevam <festevam@gmail.com>,
 Frank Li <Frank.Li@nxp.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Marek Vasut <marex@denx.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Sascha Hauer <s.hauer@pengutronix.de>, Simona Vetter <simona@ffwll.ch>,
 Stefan Agner <stefan@agner.ch>, Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [RFC PATCH 6/6] drm/lcdif: Skip the modeset for an equivalent mode
Date: Tue, 29 Dec 2026 17:34:13 +0100
Message-ID: <20261229163429.400131-7-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
References: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The clock of a mode read out from the hardware is the one of the
closest standard refresh rate, which may differ by a few kHz from the
one of the panel mode. The first commit of a client is then a full
modeset, although the pixel clock already runs at the rate the panel
mode asks for, and the state read back after it does not match.

Consider two modes equivalent when they have the same timings and the
rate of the pixel clock does not change. Clear mode_changed for such
a mode when the CRTC stays active, and ignore the clock difference in
the state comparison.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

 drivers/gpu/drm/mxsfb/lcdif_kms.c | 43 +++++++++++++++++++++++++++++--
 1 file changed, 41 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/mxsfb/lcdif_kms.c b/drivers/gpu/drm/mxsfb/lcdif_kms.c
index d784486848da..ce60c463f51a 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_kms.c
+++ b/drivers/gpu/drm/mxsfb/lcdif_kms.c
@@ -444,12 +444,35 @@ static void lcdif_crtc_mode_set_nofb(struct drm_crtc_state *crtc_state,
 	lcdif_set_mode(lcdif, lcdif_crtc_state->bus_flags);
 }
 
+/*
+ * The clock of a mode read out is the one of a standard refresh rate, so
+ * compare the rates the controller runs at.
+ */
+static bool lcdif_mode_equal(struct lcdif_drm_private *lcdif,
+			     const struct drm_display_mode *cur_mode,
+			     const struct drm_display_mode *new_mode)
+{
+	if (!drm_mode_match(cur_mode, new_mode,
+			    DRM_MODE_MATCH_TIMINGS |
+			    DRM_MODE_MATCH_FLAGS |
+			    DRM_MODE_MATCH_3D_FLAGS |
+			    DRM_MODE_MATCH_ASPECT_RATIO))
+		return false;
+
+	return cur_mode->clock == new_mode->clock ||
+	       clk_round_rate(lcdif->clk, new_mode->clock * 1000) ==
+	       clk_get_rate(lcdif->clk);
+}
+
 static int lcdif_crtc_atomic_check(struct drm_crtc *crtc,
 				   struct drm_atomic_commit *state)
 {
+	struct lcdif_drm_private *lcdif = to_lcdif_drm_private(crtc->dev);
 	struct drm_device *drm = crtc->dev;
 	struct drm_crtc_state *crtc_state = drm_atomic_get_new_crtc_state(state,
 									  crtc);
+	struct drm_crtc_state *old_crtc_state = drm_atomic_get_old_crtc_state(state,
+									      crtc);
 	struct lcdif_crtc_state *lcdif_crtc_state = to_lcdif_crtc_state(crtc_state);
 	bool has_primary = crtc_state->plane_mask &
 			   drm_plane_mask(crtc->primary);
@@ -461,6 +484,14 @@ static int lcdif_crtc_atomic_check(struct drm_crtc *crtc,
 	bool format_set = false, flags_set = false;
 	int ret, i;
 
+	/* The new mode programs the running controller as the old one. */
+	if (crtc_state->mode_changed && crtc_state->active &&
+	    !crtc_state->active_changed && !crtc_state->connectors_changed &&
+	    lcdif_mode_equal(lcdif, &old_crtc_state->mode, &crtc_state->mode) &&
+	    lcdif_mode_equal(lcdif, &old_crtc_state->adjusted_mode,
+			     &crtc_state->adjusted_mode))
+		crtc_state->mode_changed = false;
+
 	/* The primary plane has to be enabled when the CRTC is active. */
 	if (crtc_state->active && !has_primary)
 		return -EINVAL;
@@ -761,9 +792,17 @@ static bool lcdif_crtc_compare_state(struct drm_crtc *crtc,
 {
 	struct lcdif_crtc_state *l_expected = to_lcdif_crtc_state(expected);
 	struct lcdif_crtc_state *l_actual = to_lcdif_crtc_state(actual);
-	bool ret = drm_atomic_helper_crtc_compare_state(crtc, p, expected,
-							actual);
+	struct lcdif_drm_private *lcdif = to_lcdif_drm_private(crtc->dev);
 	u32 bus_flags = l_expected->bus_flags & LCDIF_BUS_FLAGS_MASK;
+	bool ret;
+
+	if (lcdif_mode_equal(lcdif, &actual->mode, &expected->mode))
+		actual->mode.clock = expected->mode.clock;
+	if (lcdif_mode_equal(lcdif, &actual->adjusted_mode,
+			     &expected->adjusted_mode))
+		actual->adjusted_mode.clock = expected->adjusted_mode.clock;
+
+	ret = drm_atomic_helper_crtc_compare_state(crtc, p, expected, actual);
 
 	/* The bus configuration of a disabled CRTC is not read out */
 	if (!expected->active && !actual->active)
-- 
2.43.0

