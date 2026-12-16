Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2F6E606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:46:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=UAUv9Ud3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 967761125B0;
	Wed, 16 Dec 2026 08:46:47 +0000 (UTC)
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com
 [209.85.214.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 552C41125B6
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:46:37 +0000 (UTC)
Received: by mail-pl1-f182.google.com with SMTP id
 d9443c01a7336-2f05bc71e01so10734645ad.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:46:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1797410797; x=1798015597;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=e/58SAXSiq9xDKD+xNVw/Qm6D8fUqLTsm/NoIfzuPfQ=;
 b=UAUv9Ud3LBiv6B6/m7vlZ6ZtYiiMl8WNeBn1Lt2+Xrxc+VC/vpLUc21+uYtFoFeHyN
 +qfjlaiExW/V9I9/AxvszBIId6r3hbJ1EIVuoxCAHKXgN/RLSD2ESOWGwi4U2ElBQvx2
 RAfdkl1sUr5rq53Gg6+Oo9+jORd/Le9y18i3o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797410797; x=1798015597;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=e/58SAXSiq9xDKD+xNVw/Qm6D8fUqLTsm/NoIfzuPfQ=;
 b=2pLxHbpDqzuGhaGhJevYzKFeC8t+ZpTc+So/OPaHex8CXuJiHFK8q24dPYxsa6MNhi
 bxxP3pI/sUtG20aUZUEHt0XrXm5EF0Byy2/ObD1N9QxVTXVcq57L4DwUp+qSufQnhQq9
 9brB/FGQlv6Tc83leX1vowOkpJrspuSLnbHtcpSpJuc/6MMoXiTALSnO+ZJDTetsylSy
 wzaMt7B++cFqfSIOwwocQ57E32pg2l6VY3rQA7VMc28tUr5re8ZZe5HGiMCsiREfF2/o
 3J6rZJNPTm90omRWC7GZrtx0wAfdmE3xhKX8tDqQusiErNrwQbhJsxqZDACsCGJNQxu6
 Xv1Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFLrDrVV0QcH0BtbOL7E2Fhpr9z5I3pi7q0Kp0nCW1lvgb1ZGQxuqQD2S47xQxi2h7S25uGZ7I2MgU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG8pbrUQt9NrWyqSqR9SVLyyWpsIdMjaS9PFRxkCvxTxIbuMMTd
 40FcR3XsmMqJGwel7exT+pg3DIQ2NzfR+c77FhvdnX6boR4XSL2P+lI0tzdTPfN/XUa4WXppobB
 FTz3Q1A==
X-Gm-Gg: AZFdTZfJG4I/Cl3h33HY4BBsBR6OK0vt+8Z1hqWHOQESQJU01XtyWqWI0QsRhKi8kqE
 SUz4RNopFCUMoLlefZD2IFlXR7g49r1a48Qa+nCVQSUtKlTtxQNNsRU98ZbcSjZihNJYRJwMG0D
 nnxCv47UoKW2qyqLbk6rQaSRoMfDqvVOk8eqaRcchP97eiau26IYOk4xMUzYUOvROM3NfgVzZoM
 fBnjymAlRaMV3ZtBmzkpBMBpebFU9rbkPBR0Y+g+OGhtlpJ//V0H7hoyKOn8s7quZCdb0cyNxBC
 OefisP17wIKSNnSHRIcCYmoSpxbGz7dm/IzN0IcIDKp5orGABSn3rRA4EcwbcbFC7PgGmhtRWaH
 As+oNY1KxofRdFGH6LwVjPYMTm9lHrlmm32gKxNaDYtq2PF78lV/C9ZOdAaCkomhro287vZ/6bW
 ZTvfgZE+HyRDTsEYk2ZJEU6/pdqt61JAxGXA6CLqW8U2p0jHKS0/7Y433POtFGcGgStftYIjioJ
 DsE23ZU1M6NvbU3wIyiVlkZi6BjYeLOzQ0IJa7XPT3teM5Y11Vw8NSDk95RPlvHlsoGNFhebv84
 f9E4J6tOOFOQTcETbj1p9D/PX3uh4+hINiXN9tRrApDAinMDRd3zg89zVZr7dHy9nMvYN+YTam/
 VWAWyb0o=
X-Received: by 2002:a17:90b:1dcb:b0:3ab:36c4:b4ff with SMTP id
 98e67ed59e1d1-3b94c9896a4mr1157502a91.24.1797410796646; 
 Wed, 16 Dec 2026 00:46:36 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:c7f7:bb47:1ee2:f28c])
 by smtp.gmail.com with UTF8SMTPSA id
 98e67ed59e1d1-3b94aefd74asm1710125a91.4.2026.12.16.00.46.33
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 00:46:36 -0800 (PST)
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
Subject: [PATCH v2 2/3] drm/exynos: mixer: Update MXR_BIT_INTERLACE in
 mixer_commit()
Date: Wed, 16 Dec 2026 16:46:19 +0800
Message-ID: <20261216084621.861491-3-wenst@chromium.org>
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

mixer_mode_fixup() currently updates ctx->flags (MXR_BIT_INTERLACE)
using non-atomic __set_bit()/__clear_bit() based on the unadjusted
mode->flags.

This violates atomic check semantics and causes several issues:
- Atomic check callbacks must not mutate live device state. A failed
  modeset or DRM_MODE_ATOMIC_TEST_ONLY check requesting an interlaced
  mode leaves MXR_BIT_INTERLACE set on an active progressive CRTC (and
  vice versa), corrupting subsequent vp_video_buffer() programming and
  mixer_irq_handler() VSYNC handling.
- Inspecting the unadjusted mode->flags instead of adjusted_mode->flags
  leaves MXR_BIT_INTERLACE out of sync with adjusted_mode whenever an
  encoder or bridge modifies the mode.
- Non-atomic __set_bit()/__clear_bit() on ctx->flags in
  mixer_mode_fixup(), mixer_enable_vblank(), and mixer_disable_vblank()
  can race with each other on an active CRTC, since atomic check and
  vblank enable/disable do not share a lock.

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

