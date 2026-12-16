Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 268D5606A334
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=g31VoJsN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79AFE1125AD;
	Wed, 16 Dec 2026 08:46:38 +0000 (UTC)
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com
 [209.85.210.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D6571125AD
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:46:32 +0000 (UTC)
Received: by mail-pf1-f172.google.com with SMTP id
 d2e1a72fcca58-8e8253e8cc1so1015355b3a.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:46:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1797410792; x=1798015592;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GxhHF8Ao8d4RT7xV6EfYZgpeWaaj1dz0hUxYdKOtgP4=;
 b=g31VoJsNhy/jxGoXj3+zfWDGhyGkBtnHzXaEDVTwO9wtIbFlsAuxtVXlvHSyM5M2yX
 55rJcibcHU2/bwsmESVPmLyk2zY7zkvIEusOa04me/zZeIyUybQbQmy0IFR+nfWkf73T
 NSrzLYNoCHeAKBuqbe2XoC7+0fjdY4bKaSaoQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797410792; x=1798015592;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GxhHF8Ao8d4RT7xV6EfYZgpeWaaj1dz0hUxYdKOtgP4=;
 b=Y2WZ5rGH4rf8s6MOFSaw4NaZpw+HBohHYC1nJRTEn6sZY40Iew2g4BUqSrAvSKFKUb
 9hU+KNo5nEv3qZ7yta91/u/1kWC9DFyDWw9+PqiBKT/2+J47xZ9rOWIcNCbst1tz8C2U
 wzWH7ezwJqQgOTVL3M+bEBBuHOUaTZ9xVMJs1jsoe9CPgnJIkcu8y8VsXSVq9m8nNTOV
 STlibjyE+VtC4RX9C3XzAq8WBqYZGxHc7VSnJnBgU7iqGa6EvptMvamHxjUQeCXtSgM9
 4kXKxg25PsREZ8MyA8OcXhI/7Vi8RLxjaHXi0ik3SsVmOgDyX6OVcrWc3SCGkVFA/Kiw
 03EQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGDdanOCnVr4EavKLzX+u5d55bypWq1AvIBXF27MdMHhJ0k8ZjysE8VV/RWwF5GyPHuTRJwrIQqdbg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGFcDtbCo+QWFs1kSTnCkRz9HLYySTV/gF8McYcluxYNjH82i7t
 nRP3sUFAE8Sm9obhC0xqUcs04Ty2x0A3+f/ftECMpgSS+xJj6oe5iktUMToDXNjX3g==
X-Gm-Gg: AZFdTZfx2nH4SYLqb73MSfoUz6VcD14kK4TXmXiuKjgUKgHBwapV/mIfFNPA9yZY7LL
 4BNp2P2D8gM8WgpxiUPsam/pYDn/+T2P0cD6QfwHl8Dd/jAnPdpnvQD89xqMln+dl66W6q8BqOw
 RKd79zMj3VuTRG3dTFAERGIrwd5nLti1M2Y/zm3ezE9RRaiuQVXkftrGxjm+PYVPprhRSOED97Z
 kxC3i7g1tMutLZ4HwU/CfC+Hwnf6/v7/4SFpVpKsR2gae1h07IAkzcQfgt50bYejFvkBeEWAcSJ
 dbxMX6A5UY26zkfmPrk/POHaiEvzbYMSpN8FTPasM0dfgMpHS3oatmWAiu0kXeN1diM8+QJiZdY
 g7796higkaKhzi/e92vMgiT28REdAYDw7rvKlDNGJaDzbTs6SfrtSTCKRjxCX6fjk2IyL4pI6SS
 MHV7+cpazkp1eTy02VN86PIzEO1Keh5E6vnxgqeS4d+T8m7w47Qq8QTN0Z5UCXT7azkAGpz9ubw
 2SsB9qS0apA+t6xkxilp+eKo9LXsYYaGWa+YPBN74ec9ega02GzduTy12DNO+dVvWVmuCVWw2Ly
 /QUQDAmDetWGH4LghFki7PDQVShpuJuZv9q12q8cvBl156OYiAkp8Forzt+AuMfdrAnJdpHgb07
 ZtSNxOw==
X-Received: by 2002:a05:6a00:909a:b0:8e2:273d:5762 with SMTP id
 d2e1a72fcca58-8f09c431c56mr1370843b3a.0.1797410791908; 
 Wed, 16 Dec 2026 00:46:31 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:c7f7:bb47:1ee2:f28c])
 by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-8ef79aed4dfsm4296609b3a.26.2026.12.16.00.46.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 00:46:31 -0800 (PST)
From: Chen-Yu Tsai <wenst@chromium.org>
To: Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>,
 Kyungmin Park <kyungmin.park@samsung.com>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Chen-Yu Tsai <wenst@chromium.org>, Andrzej Hajda <andrzej.hajda@intel.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-samsung-soc@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH v2 1/3] drm/exynos: hdmi: Move mode_valid to encoder and
 replace mode_fixup
Date: Wed, 16 Dec 2026 16:46:18 +0800
Message-ID: <20261216084621.861491-2-wenst@chromium.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216084621.861491-1-wenst@chromium.org>
References: <20261216084621.861491-1-wenst@chromium.org>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hdmi_mode_fixup() currently scans all connectors looking for one whose
legacy connector->encoder matches the HDMI encoder, and falls back to
copying the first valid mode from connector->modes into adjusted_mode
whenever the requested pixel clock is unsupported.

This causes several issues under atomic modesetting:
- On an initial enable from a disabled CRTC, legacy connector->encoder
  is still NULL during atomic check, so hdmi_mode_fixup() skips mode
  validation on the first modeset.
- drm_atomic_helper_check_modeset()'s mode_fixup() invokes encoder
  ->mode_fixup() even when neither mode_changed nor connectors_changed
  is set. On a subsequent non-modeset commit that includes the
  connector, connector->encoder now matches and hdmi_mode_fixup() can
  silently replace crtc_state->adjusted_mode without triggering a
  modeset, leaving hardware state (such as Mixer's MXR_BIT_INTERLACE)
  out of sync with adjusted_mode and skipping
  drm_atomic_add_affected_planes().
- Even on a real modeset, substituting a fallback mode into
  adjusted_mode leaves the HDMI PHY and timing generator programmed for
  the unadjusted crtc->state->mode (failing the PHY configuration
  lookup) while Mixer uses the fallback adjusted_mode, and traverses
  connector->modes without holding dev->mode_config.mutex.

Move hdmi_mode_valid() from hdmi_connector_helper_funcs to
exynos_hdmi_encoder_helper_funcs so both mode probing (via
drm_mode_validate_pipeline()) and atomic modesets (via
drm_atomic_helper_check_modeset()) validate the HDMI PHY pixel clock and
reject unsupported modes cleanly. Replace hdmi_mode_fixup() with a
minimal hdmi_atomic_check() that drops the broken fallback loop and only
calls drm_mode_set_crtcinfo() when mode_changed or connectors_changed is
set.

This bug was identified and the fix and commit message were drafted with
an AI coding assistant (Antigravity / Gemini 4 Neon). Compile-tested for
arm64 with LLVM=1 W=1; not runtime-tested on Exynos hardware.

Fixes: 47a7deff3606 ("drm/exynos: atomic phase 3: use atomic .set_config helper")
Cc: stable@vger.kernel.org
Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---
 drivers/gpu/drm/exynos/exynos_hdmi.c | 65 +++++-----------------------
 1 file changed, 11 insertions(+), 54 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_hdmi.c b/drivers/gpu/drm/exynos/exynos_hdmi.c
index ad36446c6bbb..149dcd9492df 100644
--- a/drivers/gpu/drm/exynos/exynos_hdmi.c
+++ b/drivers/gpu/drm/exynos/exynos_hdmi.c
@@ -930,10 +930,10 @@ static int hdmi_find_phy_conf(struct hdmi_context *hdata, u32 pixel_clock)
 	return -EINVAL;
 }
 
-static enum drm_mode_status hdmi_mode_valid(struct drm_connector *connector,
+static enum drm_mode_status hdmi_mode_valid(struct drm_encoder *encoder,
 					    const struct drm_display_mode *mode)
 {
-	struct hdmi_context *hdata = connector_to_hdmi(connector);
+	struct hdmi_context *hdata = encoder_to_hdmi(encoder);
 	int ret;
 
 	DRM_DEV_DEBUG_KMS(hdata->dev,
@@ -952,7 +952,6 @@ static enum drm_mode_status hdmi_mode_valid(struct drm_connector *connector,
 
 static const struct drm_connector_helper_funcs hdmi_connector_helper_funcs = {
 	.get_modes = hdmi_get_modes,
-	.mode_valid = hdmi_mode_valid,
 };
 
 static int hdmi_create_connector(struct drm_encoder *encoder)
@@ -993,59 +992,16 @@ static int hdmi_create_connector(struct drm_encoder *encoder)
 	return ret;
 }
 
-static bool hdmi_mode_fixup(struct drm_encoder *encoder,
-			    const struct drm_display_mode *mode,
-			    struct drm_display_mode *adjusted_mode)
+static int hdmi_atomic_check(struct drm_encoder *encoder,
+			     struct drm_crtc_state *crtc_state,
+			     struct drm_connector_state *conn_state)
 {
-	struct drm_device *dev = encoder->dev;
-	struct drm_connector *connector;
-	struct drm_display_mode *m;
-	struct drm_connector_list_iter conn_iter;
-	int mode_ok;
-
-	drm_mode_set_crtcinfo(adjusted_mode, 0);
-
-	drm_connector_list_iter_begin(dev, &conn_iter);
-	drm_for_each_connector_iter(connector, &conn_iter) {
-		if (connector->encoder == encoder)
-			break;
-	}
-	if (connector)
-		drm_connector_get(connector);
-	drm_connector_list_iter_end(&conn_iter);
-
-	if (!connector)
-		return true;
-
-	mode_ok = hdmi_mode_valid(connector, adjusted_mode);
-
-	if (mode_ok == MODE_OK)
-		goto cleanup;
-
-	/*
-	 * Find the most suitable mode and copy it to adjusted_mode.
-	 */
-	list_for_each_entry(m, &connector->modes, head) {
-		mode_ok = hdmi_mode_valid(connector, m);
-
-		if (mode_ok == MODE_OK) {
-			DRM_INFO("desired mode doesn't exist so\n");
-			DRM_INFO("use the most suitable mode among modes.\n");
-
-			DRM_DEV_DEBUG_KMS(dev->dev,
-					  "Adjusted Mode: [%d]x[%d] [%d]Hz\n",
-					  m->hdisplay, m->vdisplay,
-					  drm_mode_vrefresh(m));
-
-			drm_mode_copy(adjusted_mode, m);
-			break;
-		}
-	}
+	if (!crtc_state->mode_changed && !crtc_state->connectors_changed)
+		return 0;
 
-cleanup:
-	drm_connector_put(connector);
+	drm_mode_set_crtcinfo(&crtc_state->adjusted_mode, 0);
 
-	return true;
+	return 0;
 }
 
 static void hdmi_reg_acr(struct hdmi_context *hdata, u32 freq)
@@ -1580,7 +1536,8 @@ static const struct drm_encoder_funcs exynos_hdmi_encoder_funcs = {
 };
 
 static const struct drm_encoder_helper_funcs exynos_hdmi_encoder_helper_funcs = {
-	.mode_fixup	= hdmi_mode_fixup,
+	.mode_valid	= hdmi_mode_valid,
+	.atomic_check	= hdmi_atomic_check,
 	.enable		= hdmi_enable,
 	.disable	= hdmi_disable,
 };
-- 
2.56.1.987.g2ec0ab4260-goog

