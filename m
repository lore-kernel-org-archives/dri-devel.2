Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17499606A32E
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 07:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=OYqTkbpp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 57AC810FB64;
	Tue, 15 Dec 2026 07:24:35 +0000 (UTC)
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com
 [209.85.215.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D600C10FB64
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:24:27 +0000 (UTC)
Received: by mail-pg1-f171.google.com with SMTP id
 41be03b00d2f7-cdac6d19ddaso190444a12.2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 23:24:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1797319467; x=1797924267;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YQEoNNegFvzLQ8EIenBb9kF+xBkhqFZnxlmypLcj1g8=;
 b=OYqTkbppN8W7LqB+2ksy4TeMFtlA/WuVD6o9yVskBXkqDBvPH+qTDiF0HkZiS9HpR5
 7raMNKkbdtMh8TAKx0XLCa1T3iwel0pJaQJiPegjJOY0AOGvZy265x7W+aNghDxXErAT
 7PkctJNjth+Xu1tLIDcQHEraarwAQPr0gEEXE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797319467; x=1797924267;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YQEoNNegFvzLQ8EIenBb9kF+xBkhqFZnxlmypLcj1g8=;
 b=ySQudwpOv+GxLARojtcj7ZnJQ3WpNHt2Gv07UiiKV4F0JtBO7+nid7X18KjgF2PxX6
 uNVfbRZKMEG0TlOHJsq9e7xNVJ8sa4/UiSzULZN0GrpISvbEv1w61t3OPUYWFRZRhgJ6
 4hirAQ0SYJ6TnQkz5VtDeEdxBzWBy/w+xUl9fNuQTh/Z69JtRLfAku8tyvBlq7oz/ypw
 MKJezwhvzylcd3LLTLCmGVeCxKxegIwlWlvoW0LrbIjBCdMDOFR8ipcHjgQUobYRVUBr
 DRc1YPfCdCawALkgeWbR5mOtqTbx3p8gcUYmZPsB3sEhr9/gVlN52bxGGnlGWEMcJZ9a
 b5PA==
X-Forwarded-Encrypted: i=1;
 AL+hErFqfUYJRmjwN+m1OPfUZg7lYIrvW9vvLQUCUZVI5L52OtKmnN0EhBFdFcUFAT7bzNp4aJ/qqsyac/s=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9ZPsheu5BIsq9dTsjarEJ24dVoCgDGVNO/M2yTf4WOO6RhrYrT
 wtHZRo/oTjdQOjf3Cld8M8cFfiO+xHJaSPH+1/3sjo0a5A1FgiN3v5chxHL4kVwueg==
X-Gm-Gg: AZFdTZfCq8RCYFI/vragtWuGCS/z6w++T6jFMnmPEqtlRtwZUKWa+m3uBFr4JFuP2Ur
 0X4Swka+7QRP3hIRsRnQBiay2uGgrVsZkMfo2NeufQinN2Hk1maALkIMLGMaoTGWKx019diia06
 sB7ho1A1PtharCPcEDC0nVhFMRFAKFi8i2FFUpApIliqFXnpKImassVZKihUpVcBjUB7cJtrjhf
 w9glDDp6khBjoQckqiCzAfWPx6mGZKiSFk8uFu7pa7y93akChkxDoVCvvVuSuZURMfboM/OM5Dr
 hvCfPwg62o5Ij4s1Y8vQkhyQ6kBuTGYxtNXwN0eF8mroL3SL78wPMJbEPLCEA3IGtHCVYdn6ldS
 TuuDx98yD8+sa25Aoxc6SVzt7Y7n0JLiGWcpWEa40Ol3De0XY8Fn9Oi3bIVB9FfYbUKAb3PuD/w
 vVwQ5wysZrZ3y/J4hyn0yJpzMoO4do3Vq1clNrph5KdKZZKNPMM+R/kz1ruNdFouO8kOqkgdzDk
 5foHNgbVj6wYeeioSRMdzbyZAo/hHOd/2BSsWI8pzNFvcomOJ/6FEm1zAqZPrZnoZi4oGR01CAh
 IU/ENggCdrCC43Th8bYJHTiI/y1M9PzS/VyKYz6QDLV9awzx++tgH6RuHKtjt6JiKPZeFgwpkBQ
 cb+lRtg==
X-Received: by 2002:a05:6a20:258b:b0:3e8:b7fd:628f with SMTP id
 adf61e73a8af0-42340c29fe3mr9077797637.22.1797319467332; 
 Mon, 14 Dec 2026 23:24:27 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:29a6:a57d:f4d4:52ff])
 by smtp.gmail.com with UTF8SMTPSA id
 41be03b00d2f7-ce3c8487effsm778196a12.29.2026.12.14.23.24.24
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 23:24:26 -0800 (PST)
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
Subject: [PATCH 1/3] drm/exynos: hdmi: Convert hdmi_mode_fixup() to
 atomic_check
Date: Tue, 15 Dec 2026 15:24:12 +0800
Message-ID: <20261215072415.2975393-2-wenst@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261215072415.2975393-1-wenst@chromium.org>
References: <20261215072415.2975393-1-wenst@chromium.org>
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hdmi_mode_fixup() currently scans all connectors looking for one whose
legacy connector->encoder matches the HDMI encoder, and runs on every
atomic commit that includes the connector.

This causes two issues under atomic modesetting:
- On an initial enable from a disabled CRTC, legacy connector->encoder
  is still NULL during atomic check, so hdmi_mode_fixup() skips mode
  adjustment on the first modeset.
- drm_atomic_helper_check_modeset()'s mode_fixup() invokes encoder
  ->mode_fixup() even when neither mode_changed nor connectors_changed
  is set. On a subsequent non-modeset commit that includes the
  connector, connector->encoder now matches and hdmi_mode_fixup() can
  silently replace crtc_state->adjusted_mode with a fallback mode from
  connector->modes without triggering a modeset, leaving hardware state
  (such as Mixer's MXR_BIT_INTERLACE) out of sync with adjusted_mode and
  skipping drm_atomic_add_affected_planes().

Convert hdmi_mode_fixup() to .atomic_check(), use &hdata->connector
directly instead of scanning legacy connector->encoder pointers, and
return early when neither mode_changed nor connectors_changed is set so
adjusted_mode is only modified during actual modesets. Also call
drm_mode_set_crtcinfo() after copying a fallback mode into
adjusted_mode.

This bug was identified and the fix and commit message were drafted with
an AI coding assistant (Antigravity / Gemini 4 Neon). Compile-tested for
arm64 with LLVM=1 W=1; not runtime-tested on Exynos hardware.

Fixes: 47a7deff3606 ("drm/exynos: atomic phase 3: use atomic .set_config helper")
Cc: stable@vger.kernel.org
Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---
 drivers/gpu/drm/exynos/exynos_hdmi.c | 40 ++++++++++------------------
 1 file changed, 14 insertions(+), 26 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_hdmi.c b/drivers/gpu/drm/exynos/exynos_hdmi.c
index ad36446c6bbb..a961bf3718e3 100644
--- a/drivers/gpu/drm/exynos/exynos_hdmi.c
+++ b/drivers/gpu/drm/exynos/exynos_hdmi.c
@@ -993,34 +993,24 @@ static int hdmi_create_connector(struct drm_encoder *encoder)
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
+	struct hdmi_context *hdata = encoder_to_hdmi(encoder);
+	struct drm_display_mode *adjusted_mode = &crtc_state->adjusted_mode;
+	struct drm_connector *connector = &hdata->connector;
 	struct drm_display_mode *m;
-	struct drm_connector_list_iter conn_iter;
 	int mode_ok;
 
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
+	if (!crtc_state->mode_changed && !crtc_state->connectors_changed)
+		return 0;
 
-	if (!connector)
-		return true;
+	drm_mode_set_crtcinfo(adjusted_mode, 0);
 
 	mode_ok = hdmi_mode_valid(connector, adjusted_mode);
-
 	if (mode_ok == MODE_OK)
-		goto cleanup;
+		return 0;
 
 	/*
 	 * Find the most suitable mode and copy it to adjusted_mode.
@@ -1032,20 +1022,18 @@ static bool hdmi_mode_fixup(struct drm_encoder *encoder,
 			DRM_INFO("desired mode doesn't exist so\n");
 			DRM_INFO("use the most suitable mode among modes.\n");
 
-			DRM_DEV_DEBUG_KMS(dev->dev,
+			DRM_DEV_DEBUG_KMS(hdata->dev,
 					  "Adjusted Mode: [%d]x[%d] [%d]Hz\n",
 					  m->hdisplay, m->vdisplay,
 					  drm_mode_vrefresh(m));
 
 			drm_mode_copy(adjusted_mode, m);
+			drm_mode_set_crtcinfo(adjusted_mode, 0);
 			break;
 		}
 	}
 
-cleanup:
-	drm_connector_put(connector);
-
-	return true;
+	return 0;
 }
 
 static void hdmi_reg_acr(struct hdmi_context *hdata, u32 freq)
@@ -1580,7 +1568,7 @@ static const struct drm_encoder_funcs exynos_hdmi_encoder_funcs = {
 };
 
 static const struct drm_encoder_helper_funcs exynos_hdmi_encoder_helper_funcs = {
-	.mode_fixup	= hdmi_mode_fixup,
+	.atomic_check	= hdmi_atomic_check,
 	.enable		= hdmi_enable,
 	.disable	= hdmi_disable,
 };
-- 
2.56.1.987.g2ec0ab4260-goog

