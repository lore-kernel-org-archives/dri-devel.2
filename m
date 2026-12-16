Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E79606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:46:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=CfRSVVAq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 03FFE1125B2;
	Wed, 16 Dec 2026 08:46:48 +0000 (UTC)
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com
 [209.85.215.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E50991125B3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:46:41 +0000 (UTC)
Received: by mail-pg1-f176.google.com with SMTP id
 41be03b00d2f7-ce170fb9dd4so1055462a12.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:46:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1797410801; x=1798015601;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kOykqP9kr9O5ZeL7DKQq3NtqYRCMzfsXak0l0cmzVSA=;
 b=CfRSVVAqoDp3DRZ6e1tNeVnz+YC1VoB8oFI9FMmGGVAmTlsj17VeOm9d7PbmWZ+YWs
 Lsb2w/R1TAaR6kqmoPbn9vI4/RXDlE5fcIfKVFCYvSRPCXw/Nm84ik+kL2XF79viUIA7
 432Hsa1fHrgN4YHe/mfvp+rDrvfvtIoqYhSvk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797410801; x=1798015601;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kOykqP9kr9O5ZeL7DKQq3NtqYRCMzfsXak0l0cmzVSA=;
 b=oiJVsryZ6nDrVKLDIoELJMHU6f0UGSLs2UBUHZPxzZm338U87H+mcFV2QbLO6lJS2x
 vnuNJ9pgklTltfNwCcSkYu3ZwTLg+ws9Z4yeqAsDIR4BmMezuSIhmFDJgXhoYnrHJ72s
 7mY2DDXp3bcxG23n6cXiJxfy8iXWcVDqY5PY9l5npmh4WXWvkGrSpA9GVkKanaU6Yopm
 /wJeXZbbmZ1LZM5+8odwFWKrJPc3RQtd4njAxVVnkmwlP8aCHZ/uui0KZWXli71p3O1I
 QJAQ4jKIEIpDBUcYHNfEUWSFMWrQjJjBN1JBTTDVwW61cDobSfpaQec2W1MqI8eemCIj
 ahIg==
X-Forwarded-Encrypted: i=1;
 AL+hErGh3TVchP7tcwwW3K19JPdmmMPiDp/fry9eWtTjKJP8p3UifU63pRC1ForlVao64cEu2MatT4lWuzg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF/Cr7W6TXLbsQ5kxsZcy6n2ss1wstZvLMxSh/lz8KApVTGecOY
 WXAEgVxmLwAnE9DOJ3a0AIriSAgqx0FLleN4OfNS0XjwBVzaFyCcmfzcmLk4uvVveg==
X-Gm-Gg: AZFdTZcDofu4Pl6SOEyuvXLL9WpAFFJVxjajeOtCIu1NUPuzZOHKzmVp4MGiedgc96J
 Ui5efDSjEFvsv6zLVoFCC7XvT9iEYOJKnYjULyqBbK/0tZUwFt4Y1bD3z/W1IgTNGVuyQ2n+LRg
 RQ9tiI4gRgrj13YWstOzSP603nDjMSGxOyjraY+EhqDFfvUSj9FvRDsmxKyJHl4ZpXM8zYgEAEF
 zQrWkHNiyq2wsbfOl/R9Snx3hsxfDC5iUkS1PTlv1oowXJkoGGMDgL8AaWYvX0Ew0wP5JqPoLH2
 dPAwZGizggQSy+rsnbVp5tN0fvWT+hpSQ21HxxAy2YjnteuTobOezoymIt3xkSg+qkhwlxUBB+4
 sC9LEfHNb5wViBj+2FeZC8Ou7QNBZEuJPLtXF5qWl7vFrFYkUiJBNWGgn8nDGm3hpZHdgEMXLLY
 X3RBcLR8D9zDB9seJaIwz6yVN3HaL723fWjcCKDOLVHyasp9TXu466KbzXP97R26PqGzVag7SxZ
 pyqUqYjEpOe56a3186BO8TyTdfNHP/QVZdQoG0HJf8L29YKCctjrFX2FZAal+CHOMW0CfsSp8pK
 fQCh34kAI2ZebOndZw1ZSzBKV9q2QgIhXOjhszK7LDYnbU7zFKfWq/EjE7ps0KUfSgeJiVMG2ol
 I49gQ0g==
X-Received: by 2002:a17:90b:2704:b0:3ad:aa1a:312e with SMTP id
 98e67ed59e1d1-3b945e67672mr1963705a91.3.1797410801335; 
 Wed, 16 Dec 2026 00:46:41 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:c7f7:bb47:1ee2:f28c])
 by smtp.gmail.com with UTF8SMTPSA id
 98e67ed59e1d1-3b94580ca11sm2192807a91.0.2026.12.16.00.46.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 00:46:40 -0800 (PST)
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
Subject: [PATCH v2 3/3] drm/exynos: mixer: Validate VP framebuffer height in
 interlaced mode
Date: Wed, 16 Dec 2026 16:46:20 +0800
Message-ID: <20261216084621.861491-4-wenst@chromium.org>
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

In interlaced mode, vp_video_buffer() enables VP_MODE_LINE_SKIP (a
stride of two scanlines per field row) and programs VP_BOT_Y_PTR and
VP_BOT_C_PTR one pitch past the top-field addresses (luma_addr[0] +
fb->pitches[0] and chroma_addr[0] + fb->pitches[1]) for linear NV12/NV21
framebuffers.

However, nothing validates that the framebuffer height is a non-zero
multiple of 2 * fb->format->vsub (4 lines for 4:2:0 formats NV12/NV21).
When fb->height <= 2, the chroma plane has only one scanline so
VP_BOT_C_PTR points past the chroma buffer (and fb->height < 4 leaves
VP_IMG_SIZE_C with fb->height / 2 < 2). Similarly, when fb->height is
4k + 2 (such as 6 or 10), the chroma plane has an odd number of lines
(2k + 1, rows 0..2k), and with VP_BOT_C_PTR at row 1 and line-skip
stride 2 the bottom field reads chroma row 2k + 1 past the end of the
chroma buffer, causing out-of-bounds DMA reads or SysMMU page faults.

Add mixer_atomic_check() to reject interlaced modes when the VP plane is
enabled with a framebuffer whose height is smaller than, or not a
multiple of, 2 * fb->format->vsub. Requiring an even number of scanlines
per plane ensures both fields read an equal number of lines and stay
within the validated GEM buffer bounds.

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
 drivers/gpu/drm/exynos/exynos_mixer.c | 42 +++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/drivers/gpu/drm/exynos/exynos_mixer.c b/drivers/gpu/drm/exynos/exynos_mixer.c
index 840d6911043c..4086bf0bec0d 100644
--- a/drivers/gpu/drm/exynos/exynos_mixer.c
+++ b/drivers/gpu/drm/exynos/exynos_mixer.c
@@ -24,6 +24,7 @@
 #include <linux/spinlock.h>
 #include <linux/wait.h>
 
+#include <drm/drm_atomic.h>
 #include <drm/drm_blend.h>
 #include <drm/drm_edid.h>
 #include <drm/drm_fourcc.h>
@@ -946,6 +947,46 @@ static void mixer_disable_vblank(struct exynos_drm_crtc *crtc)
 	mixer_reg_writemask(mixer_ctx, MXR_INT_EN, 0, MXR_INT_EN_VSYNC);
 }
 
+static int mixer_atomic_check(struct exynos_drm_crtc *crtc,
+			      struct drm_crtc_state *state)
+{
+	struct mixer_context *ctx = crtc->ctx;
+	struct drm_plane *vp_plane;
+	struct drm_plane_state *plane_state;
+	struct drm_framebuffer *fb;
+	unsigned int v_align;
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
+	v_align = 2 * fb->format->vsub;
+
+	/*
+	 * Interlaced VP scanout sets VP_MODE_LINE_SKIP and programs
+	 * VP_BOT_Y_PTR and VP_BOT_C_PTR one pitch past the top field.
+	 * Require the framebuffer height to be a non-zero multiple of
+	 * 2 * vsub so both fields read an equal number of scanlines and
+	 * never read past the luma or chroma buffers.
+	 */
+	if (fb->height < v_align || fb->height % v_align) {
+		DRM_DEV_DEBUG_KMS(ctx->dev,
+				  "fb height %u not aligned to %u for interlaced VP\n",
+				  fb->height, v_align);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
 static void mixer_atomic_begin(struct exynos_drm_crtc *crtc)
 {
 	struct mixer_context *ctx = crtc->ctx;
@@ -1128,6 +1169,7 @@ static const struct exynos_drm_crtc_ops mixer_crtc_ops = {
 	.atomic_disable		= mixer_atomic_disable,
 	.enable_vblank		= mixer_enable_vblank,
 	.disable_vblank		= mixer_disable_vblank,
+	.atomic_check		= mixer_atomic_check,
 	.atomic_begin		= mixer_atomic_begin,
 	.update_plane		= mixer_update_plane,
 	.disable_plane		= mixer_disable_plane,
-- 
2.56.1.987.g2ec0ab4260-goog

