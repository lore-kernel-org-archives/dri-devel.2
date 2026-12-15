Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74BD0606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 07:24:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ZczyuuzQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CAFC810FB75;
	Tue, 15 Dec 2026 07:24:40 +0000 (UTC)
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com
 [209.85.210.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 50D7610FB45
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:24:32 +0000 (UTC)
Received: by mail-pf1-f180.google.com with SMTP id
 d2e1a72fcca58-8e060f22dc2so237964b3a.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 23:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1797319472; x=1797924272;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2qYxCAK+FYbrBAfgjQlHW35+rOjjVwMOeiBe8ej7vj4=;
 b=ZczyuuzQs5DtSd07/I0r4LGCTTGsKfHvsLBBzr8AU1qW9xHoY8V6Qd1MZE0yPwAmSP
 p+AZebG1A5XLQmcFrem8kbntlZCMW5SsRjs5yrthBaAJ/54YMvOUZatk1fjxSvSDqRfM
 YSydVyXktRJoOS4Sb3nRqHD8KqfYM3YcnKIKQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797319472; x=1797924272;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2qYxCAK+FYbrBAfgjQlHW35+rOjjVwMOeiBe8ej7vj4=;
 b=rGCgX3rZ78nejJsf7PQC0Z77u/QYUlrU6QgZyyHuI0ww3RkB6ZwK25yKyZyjUm9xzR
 hPedniNvac6EYXxYAllWPUXMiKXm1SyABUjwVwP8j46TVkZQzGpiCN/1txD6L8GCJQgD
 Uk5/yNXZJiIltFA8Nv2g0CVinivUR68ZZTLk8KPBfH60HynMj9sJiiVP02z40lK39R2S
 U8f3NN76g1o742Q4ONmtoJvHsiaJC379FWK3c9gLMFwmFYYs+AybQg2ixgfTMoeCSfb9
 xx5oGBw8ocHpqgIhuwB3JaYNaSt8xPP2OiRmy+tSK2M3BEyeolM2zq2Uaf1Zfl2gbxaJ
 iowA==
X-Forwarded-Encrypted: i=1;
 AL+hErFIdZfr0eLSDjwuA2RmkVIfxnN74QrbbKDF54r7sMcwVJMNi1lykx/W7u6YPqews0bIBusSbuoBx/8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFktJtUoGduOlRB3MK8Zj7VhnYpwOLKLJJiZ3Hz8mWng9hs+u65
 dBid0ndGDUopkkV0C4cibTyh+5BXHs513y8CUxJxhcMPQHDTev5oGKFxBf1jInUt4w==
X-Gm-Gg: AZFdTZeXOpX0GKL5feHgKSPCuP+j68cW3O3tUdSuCuVQTman9lYG1wa4degtyMtzzr8
 gRdBl8ZXodBcz4WKPDmKHVZM8+joKcR3c2W3Fj6Hq82Rfq7EYyDQ6CF/cpXmT2lqf5k13J9oBDg
 TJUHwjIhHaeSfNJmQXUPLbF6y+SkIM/340BQ0tEBves7Wfn4R5w6D3suMMibauCrVrriKq5V4BS
 2xR+o9s+fydx3n7fPPY6e5KalqZcfHmAiFuJacFDjXIrPVoIJj3KcGQBKD/EXwOsVIxSStthjDA
 A+uzRcqd+ZWXyUmrWiPiRWHOkcXsRoIY4vvZg6MzfZNqvgM7KtS7wtbiWXf/DvDHmyE1bjbWOoN
 JEfzdJuJgjnoiziaSXYjONUWfJKo+a9wOyp1Jpc1rItknWRT3QTyTD6c9QD1GzTFP8M+1yb9RaI
 1EncF/AasnIbz30Kl6vbtIhJi19tKkTsFvMsRTBfTu/QIq217rOh0p/7YzVJo6Y9nQCzGApflyc
 Sh1UHqz0mllXK9aCCRuN9BZ9TMmlWZg0Tr+gMWuQ/5Q44oFwZq7pV3ocVp2GnOI7mH37eKtyB2k
 gOLHcFvoyWtLM7nZOk+vN1a/Wapnyty/41VR0bO6g+PdOSeRlYojeP8SY5zYMYztWeC91lQKhzQ
 JHmXRzA==
X-Received: by 2002:a17:90b:1dc7:b0:3b4:c0a:9b01 with SMTP id
 98e67ed59e1d1-3b9314ac83fmr1118012a91.35.1797319471751; 
 Mon, 14 Dec 2026 23:24:31 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:29a6:a57d:f4d4:52ff])
 by smtp.gmail.com with UTF8SMTPSA id
 98e67ed59e1d1-3b934bbbedfsm2355789a91.12.2026.12.14.23.24.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 23:24:31 -0800 (PST)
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
Subject: [PATCH 2/3] drm/exynos: mixer: Update MXR_BIT_INTERLACE in
 mixer_commit()
Date: Tue, 15 Dec 2026 15:24:13 +0800
Message-ID: <20261215072415.2975393-3-wenst@chromium.org>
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

mixer_mode_fixup() currently updates ctx->flags (MXR_BIT_INTERLACE)
using non-atomic __set_bit()/__clear_bit() based on the unadjusted
mode->flags.

This violates atomic check semantics and causes several issues:
- Atomic check callbacks must not mutate live device state. A failed
  modeset or DRM_MODE_ATOMIC_TEST_ONLY check requesting an interlaced
  mode leaves MXR_BIT_INTERLACE set on an active progressive CRTC (and
  vice versa), corrupting subsequent vp_video_buffer() programming and
  mixer_irq_handler() VSYNC handling.
- hdmi_atomic_check() can replace adjusted_mode with a fallback mode
  from connector->modes whose interlace flag differs from mode->flags,
  leaving MXR_BIT_INTERLACE out of sync with adjusted_mode.
- Non-atomic __set_bit()/__clear_bit() on ctx->flags in
  mixer_mode_fixup(), mixer_enable_vblank(), and mixer_disable_vblank()
  can race with concurrent updates to other bits on ctx->flags
  (including during the initial enable after boot, since exynos_drm
  does not call drm_crtc_vblank_reset()).

Move the MXR_BIT_INTERLACE update back to mixer_commit(), deriving it
from adjusted_mode->flags with atomic set_bit()/clear_bit(), and switch
mixer_enable_vblank()/mixer_disable_vblank() to atomic
set_bit()/clear_bit() as well so all runtime updates to ctx->flags are
atomic.

This bug was identified and the fix and commit message were drafted with
an AI coding assistant (Antigravity / Gemini 4 Neon). Compile-tested for
arm64 with LLVM=1 W=1; not runtime-tested on Exynos hardware.

Fixes: 0df5e4acf584 ("drm/exynos/mixer: replace MXR_INT_EN register cache with flag")
Fixes: acc8bf040c39 ("drm/exynos/mixer: pass actual mode on MIXER to encoder")
Cc: stable@vger.kernel.org
Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---
 drivers/gpu/drm/exynos/exynos_mixer.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_mixer.c b/drivers/gpu/drm/exynos/exynos_mixer.c
index 5da871e5ac9c..840d6911043c 100644
--- a/drivers/gpu/drm/exynos/exynos_mixer.c
+++ b/drivers/gpu/drm/exynos/exynos_mixer.c
@@ -512,6 +512,11 @@ static void mixer_commit(struct mixer_context *ctx)
 {
 	struct drm_display_mode *mode = &ctx->crtc->base.state->adjusted_mode;
 
+	if (mode->flags & DRM_MODE_FLAG_INTERLACE)
+		set_bit(MXR_BIT_INTERLACE, &ctx->flags);
+	else
+		clear_bit(MXR_BIT_INTERLACE, &ctx->flags);
+
 	mixer_cfg_scan(ctx, mode->hdisplay, mode->vdisplay);
 	mixer_cfg_rgb_fmt(ctx, mode);
 	mixer_run(ctx);
@@ -916,7 +921,7 @@ static int mixer_enable_vblank(struct exynos_drm_crtc *crtc)
 {
 	struct mixer_context *mixer_ctx = crtc->ctx;
 
-	__set_bit(MXR_BIT_VSYNC, &mixer_ctx->flags);
+	set_bit(MXR_BIT_VSYNC, &mixer_ctx->flags);
 	if (!test_bit(MXR_BIT_POWERED, &mixer_ctx->flags))
 		return 0;
 
@@ -931,7 +936,7 @@ static void mixer_disable_vblank(struct exynos_drm_crtc *crtc)
 {
 	struct mixer_context *mixer_ctx = crtc->ctx;
 
-	__clear_bit(MXR_BIT_VSYNC, &mixer_ctx->flags);
+	clear_bit(MXR_BIT_VSYNC, &mixer_ctx->flags);
 
 	if (!test_bit(MXR_BIT_POWERED, &mixer_ctx->flags))
 		return;
@@ -1094,11 +1099,6 @@ static bool mixer_mode_fixup(struct exynos_drm_crtc *crtc,
 						MXR_CFG_SCAN_HD }
 	};
 
-	if (mode->flags & DRM_MODE_FLAG_INTERLACE)
-		__set_bit(MXR_BIT_INTERLACE, &ctx->flags);
-	else
-		__clear_bit(MXR_BIT_INTERLACE, &ctx->flags);
-
 	if (ctx->mxr_ver == MXR_VER_128_0_0_184)
 		return true;
 
-- 
2.56.1.987.g2ec0ab4260-goog

