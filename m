Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A15606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 07:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=JbyNwTOV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C80110FB73;
	Tue, 15 Dec 2026 07:24:45 +0000 (UTC)
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com
 [209.85.216.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8F14810FB73
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:24:36 +0000 (UTC)
Received: by mail-pj1-f52.google.com with SMTP id
 98e67ed59e1d1-3b4cd193b50so211786a91.1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 23:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1797319476; x=1797924276;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jToaG1UTebNkaUPbmGqX94EYWB2Wo2xGgU6T5YfijmQ=;
 b=JbyNwTOVpXSlb8GUc/zs6yd6q2qoPlNUGwR+DK5kY8ylNw+pb7bQwW0HUfhFLftjMY
 hoMwpKLkrPBQh4J6u1KzUm6K+m0VH5YLcPpPEPK+9tZQ/kSb+E/2S4leFtO0aih0lyVM
 2oRx7McV9d43luxBbIuC2TQOxMnos+N9tI4MY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797319476; x=1797924276;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=jToaG1UTebNkaUPbmGqX94EYWB2Wo2xGgU6T5YfijmQ=;
 b=dlUm6k/j3xvuiAvuajnxW/s08AIT6W+o4C0ZDqrte19a0AS1jZ1qn6pTdvocsCMENs
 zFCVLNeluLb9PtACfnLYU6Emtcr4ucsQ05wWj2XsJ40WcP8u7p5Ka7dbcwXuBAIk3oPe
 szbN9+Gk405FeffymTirmuX1j+KMx3CVczHSRSXm6SwNhSnayQ1dAs34a7GCXGliZ213
 I1DKAxo8GemHb9mKZKh1BhhZgzfdEFK3VGuwmaPr1EMPJxxTDiOWuBqHzso57S2sZc2b
 cp6iz+rFYcK/2MFwqUXbAGl8vkh8E8M17ZfWhW+pCBTJZzA5rtFO29PpdJwg6ySdJkLV
 Ijng==
X-Forwarded-Encrypted: i=1;
 AL+hErGVuGnakjpRz4oL9DH/OlkBwrTKbXbVMUvTZxBEFidiJv3Kl2oyNfiSLovDUe55xWOUtqtJaF7fcts=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEvZLRjSCVhnn10nYdKvPW44786oHnkSV5pPPy3DHDBXXdJ0J0v
 G0k4UF6b2UGEYiip3xjagU8UkBOyxP1hPW3WWSzqHq2fvQXPhFUnPpuLZjmLnPvK1A==
X-Gm-Gg: AZFdTZeQN5hbIDw0NXKzQR/F+KKSiT1/NQWDEPe3xVCmnkVvFUqYq9XPYxWJ972ZGGa
 kf6EnKw/CZ3hF9vsGp8WphIjXt2lF5POPH1tqNRfUoWHSYTwTI2zA1qLjN4WABS5fhLTrkLOdE2
 gqrCOjaFIynQCCOfBw1nq09cdhZL9JntwQCjUn2Jda9h8Ln96CEKsNT/Y49xVLSR0+//cbBkeW8
 2yTGmThpwPo/nzXmYARApCChqoU8iKyKoBQVU9IZLSrg5MZF533g6i9Wfoly7lkMgg2KsBSJ7vc
 cVBBhYzsJaCOkbbSWEdb6oVY250P3Dj/KNspBTNeMGamyR/+fNHKoejUC55pVrD1Eno5laXYzTX
 nouYHXkr9lxcDE6EtPixhmgWIFhfLuCeR8GdZTAz6Lbyo6N+4+agqtwMVuV7NGWGUOtz7hOGTPM
 tXy1dwBxPgaD4i0upvw9ENlB68ScFDlkUWqe8Xd+cb7+rLiR9Vj0dTxgUb4zMfSHGkpZbyUOYmB
 TrwpFNapKPacblZFSQpf5ss7xb9h5PcIxNt+CugPOVsHEhbncJQZrVpsPyH/9twLrexanSyR8xV
 /cTgV4Pc5zfneyhf7x59e5AyXawogLkU7hm6NJNlYJVBKMNxv/kSW3KMAZPQo9xMKHZvmHAjtUy
 X4abzvg==
X-Received: by 2002:a17:90b:314c:b0:3b7:dc53:d76c with SMTP id
 98e67ed59e1d1-3b8e9fee66dmr7058522a91.30.1797319476029; 
 Mon, 14 Dec 2026 23:24:36 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:29a6:a57d:f4d4:52ff])
 by smtp.gmail.com with UTF8SMTPSA id
 98e67ed59e1d1-3b934b95e13sm2057261a91.5.2026.12.14.23.24.33
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 23:24:35 -0800 (PST)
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Subject: [PATCH 3/3] drm/exynos: mixer: Validate VP framebuffer height in
 interlaced mode
Date: Tue, 15 Dec 2026 15:24:14 +0800
Message-ID: <20261215072415.2975393-4-wenst@chromium.org>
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

In interlaced mode, vp_video_buffer() programs VP_BOT_Y_PTR and
VP_BOT_C_PTR one pitch past the top-field addresses (luma_addr[0] +
fb->pitches[0] and chroma_addr[0] + fb->pitches[1]) for linear NV12/NV21
framebuffers.

However, nothing checks that the framebuffer contains at least two
complete scanlines in both the luma and chroma planes (fb->height >=
2 * vsub, i.e. 4 lines for 4:2:0 formats). A linear NV12/NV21
framebuffer with height <= 2 has only one chroma scanline, so
VP_BOT_C_PTR points past the chroma buffer and causes out-of-bounds DMA
reads or SysMMU page faults (and height < 4 leaves VP_IMG_SIZE_C with
fb->height / 2 < 2). When using drm_gem_fb_create(), a 1-line plane also
drops pitches[i] from the (height - 1) * pitches[i] + min_pitch +
offsets[i] GEM size check, leaving fb->pitches[i] bounded only by
UINT_MAX - offsets[i] and widening the out-of-bounds read to an
arbitrary 32-bit offset.

Add mixer_atomic_check() to reject interlaced modes when the VP plane is
enabled with a framebuffer whose height is smaller than
2 * fb->format->vsub. Requiring at least two scanlines per plane keeps
both top- and bottom-field pointers within the validated GEM buffer
bounds.

This fix and commit message were drafted with an AI coding assistant
(Antigravity / Gemini 4 Neon) in response to the Sashiko AI review
report. Compile-tested for arm64 with LLVM=1 W=1; not runtime-tested on
Exynos hardware.

Fixes: d84083268bd7 ("drm/exynos: added hdmi display support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-258431@kernel.org/
Cc: stable@vger.kernel.org
Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---
 drivers/gpu/drm/exynos/exynos_mixer.c | 38 +++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/drivers/gpu/drm/exynos/exynos_mixer.c b/drivers/gpu/drm/exynos/exynos_mixer.c
index 840d6911043c..c10463389d90 100644
--- a/drivers/gpu/drm/exynos/exynos_mixer.c
+++ b/drivers/gpu/drm/exynos/exynos_mixer.c
@@ -24,6 +24,7 @@
 #include <linux/spinlock.h>
 #include <linux/wait.h>
 
+#include <drm/drm_atomic.h>
 #include <drm/drm_blend.h>
 #include <drm/drm_edid.h>
 #include <drm/drm_fourcc.h>
@@ -946,6 +947,42 @@ static void mixer_disable_vblank(struct exynos_drm_crtc *crtc)
 	mixer_reg_writemask(mixer_ctx, MXR_INT_EN, 0, MXR_INT_EN_VSYNC);
 }
 
+static int mixer_atomic_check(struct exynos_drm_crtc *crtc,
+			      struct drm_crtc_state *state)
+{
+	struct mixer_context *ctx = crtc->ctx;
+	struct drm_plane *vp_plane;
+	struct drm_plane_state *plane_state;
+	struct drm_framebuffer *fb;
+
+	if (!test_bit(MXR_BIT_VP_ENABLED, &ctx->flags))
+		return 0;
+
+	if (!(state->adjusted_mode.flags & DRM_MODE_FLAG_INTERLACE))
+		return 0;
+
+	vp_plane = &ctx->planes[VP_DEFAULT_WIN].base;
+	plane_state = drm_atomic_get_new_plane_state(state->state, vp_plane);
+	if (!plane_state || !plane_state->fb)
+		return 0;
+
+	fb = plane_state->fb;
+
+	/*
+	 * Interlaced VP scanout programs VP_BOT_Y_PTR and VP_BOT_C_PTR one
+	 * pitch past the top field. Ensure both luma and chroma planes have
+	 * at least two scanlines so the bottom-field pointers stay in bounds.
+	 */
+	if (fb->height < 2 * fb->format->vsub) {
+		DRM_DEV_DEBUG_KMS(ctx->dev,
+				  "fb height %u too small for interlaced VP\n",
+				  fb->height);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
 static void mixer_atomic_begin(struct exynos_drm_crtc *crtc)
 {
 	struct mixer_context *ctx = crtc->ctx;
@@ -1128,6 +1165,7 @@ static const struct exynos_drm_crtc_ops mixer_crtc_ops = {
 	.atomic_disable		= mixer_atomic_disable,
 	.enable_vblank		= mixer_enable_vblank,
 	.disable_vblank		= mixer_disable_vblank,
+	.atomic_check		= mixer_atomic_check,
 	.atomic_begin		= mixer_atomic_begin,
 	.update_plane		= mixer_update_plane,
 	.disable_plane		= mixer_disable_plane,
-- 
2.56.1.987.g2ec0ab4260-goog

