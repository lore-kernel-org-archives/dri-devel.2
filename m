Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F13606A32D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:46:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=cSRQU7w2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 65E161125A9;
	Wed, 16 Dec 2026 08:46:34 +0000 (UTC)
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com
 [209.85.216.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E15261125A9
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:46:27 +0000 (UTC)
Received: by mail-pj1-f41.google.com with SMTP id
 98e67ed59e1d1-3b542b4d7bcso742804a91.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:46:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1797410787; x=1798015587;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=E5RFiZF93B6anVbPFj1hbNDcN878vBdcVIYhTOcghrs=;
 b=cSRQU7w2F/jfgva37B/9CP4kAAFJcA5Itv9xhIsLguvN9i+602yiJ3MWxo8gOtuGbo
 AD18tWLeW63Xv8QsV4D69f9y6CobR1IsjM+osGa7AksV22VcQEUUOqyBGsbJXIZLJ9KQ
 6lUMulucHY/yOdAz9581YNrTiVaVKkDOmAx5Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797410787; x=1798015587;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=E5RFiZF93B6anVbPFj1hbNDcN878vBdcVIYhTOcghrs=;
 b=zrOCAPCAaXUajnp7DKLnxLnvPh4r4StqvsCowyAE9DulD9DXeifEu8XnusSvOion0G
 7smiCeKz6OM26/YMqYTURlwf1a99uVy8wjBDPIZVQRJ1DtE+08KWRcPogi3YLSsTCLJB
 NaKvtYTqqFq4LfuM1ceX+IzEbQCyVAqxs4D9lxjQyjz20wh/lQbNbe8u6swuehr3DXhQ
 BvolwupQdaJ9xJ2JY8TysC8SuRDan1gQnj95ZkIy71SHvHQC9soLga701x+B3C83TjKE
 Id+jzL2WJOoy2z+sgVWOTP1DsMl2CgVSvyPbXxeP65WLS/qUJe6/aSRIVqnMBC80RB1j
 pOPw==
X-Forwarded-Encrypted: i=1;
 AL+hErH7B258ncxQXkrzrxYEHjfb+OKlXoRa5QrFUjxuLc0fb5wbs58wtLGNj7CvijmK5u/Aywvc6VteLZ0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFGflkhsqxxDB43764oX2GlZHgfxa7Zb3Uj3aYqW2WFqx/QQUOh
 HRJh8+7lDoxuL9eU39aH+xqEvqviacmm/vecYUd0qDE/GbNr6qfKVtGBxKIXH965ow==
X-Gm-Gg: AZFdTZfVJu44Y99ly1wb6qktMD3EnOT1EqaR4edJbRirBCLfQ2XdXRF1OgvkCVr3uLE
 Nqno2IP1fpcsb5F97po/bZpgPqzz/HmApaa/1EU+f90/nZp6Rc1BR01LR28P9fCHq6fq3RGawvy
 +N2LBu70yLljsuqs+mXXOY7yQwGb1UoLl6L50UcetqIvENN8hWCHAnE6KXodqrgKUTZbDfUkb7j
 N2yxzryAl6E5vFVz+Z+r5KW/9ngt9UUhNmXe1yTkIPdM7X3BtR+JjeZIeOGOfByoAjzh5ODFtnI
 lss5dngm8W9/KOVNMTxTomEIW80ZPrFdAZh8AZMz2b1WFnCPh7w+yX4hIF8rpjvwW3GcvM3jQmn
 IE7nvR5EDAXSDqpOKpJCKmF1Xt2i5qOMCesvN1Ekqi4Saa2+/iIzJtRkYAdPr2XsZgfwhoc1ybd
 9zCH7vdaiAhN34FwYJIEI6K73ThSM87L8xergUEpg2k6N9f78jfLuqpRBXVUfxckVB9DJsbkMZM
 eGYkYAfRWSKXIy8tE9GdB2eOaGrmAup2mr3nf3edQp/itSWWWmbAh74QGdD2v3/UY+MGjtV5Pra
 hVj0oKrD4qrFkpX/c1n3SffTG8h3nYXvuHl4pb2pxd9LZ1TqkGoW6SL/qqru8N0wjEj6VRe9SIS
 TP0MsxA==
X-Received: by 2002:a17:90b:39c5:b0:3b5:35eb:5e89 with SMTP id
 98e67ed59e1d1-3b94c96d42bmr1145681a91.37.1797410787102; 
 Wed, 16 Dec 2026 00:46:27 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:c7f7:bb47:1ee2:f28c])
 by smtp.gmail.com with UTF8SMTPSA id
 98e67ed59e1d1-3b94aee8acdsm1589287a91.2.2026.12.16.00.46.24
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 00:46:26 -0800 (PST)
From: Chen-Yu Tsai <wenst@chromium.org>
To: Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>,
 Kyungmin Park <kyungmin.park@samsung.com>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Chen-Yu Tsai <wenst@chromium.org>, Andrzej Hajda <andrzej.hajda@intel.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-samsung-soc@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/3] drm/exynos: Fix interlaced VP scanout validation
Date: Wed, 16 Dec 2026 16:46:17 +0800
Message-ID: <20261216084621.861491-1-wenst@chromium.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi everyone,

This is v2 of the series fixing interlaced VP scanout validation in
Exynos DRM.

Changes since v1:
- Moved hdmi_mode_valid() to exynos_hdmi_encoder_helper_funcs and
  dropped the broken connector->modes fallback loop in Patch 1 to avoid
  desyncing the HDMI PHY from Mixer and to eliminate the unlocked
  connector->modes traversal (Sashiko AI review).
- Updated Patch 2's commit message to drop the reference to the removed
  hdmi_atomic_check() fallback and the inaccurate claim that exynos_drm
  does not call drm_crtc_vblank_reset().
- Tightened Patch 3's mixer_atomic_check() to require fb->height to be a
  non-zero multiple of 2 * fb->format->vsub (catching 4k + 2 heights
  with odd chroma scanline counts) and dropped the drm_gem_fb_create()
  description from Patch 3's commit body (Sashiko AI review).
- Link to v1:
  https://lore.kernel.org/all/20261215072415.2975393-1-wenst@chromium.org/

This short series fixes an out-of-bounds DMA read in Exynos Mixer's
Video Processor (VP) interlaced scanout path, reported by Sashiko AI
review on "[PATCH] drm/exynos: Switch to drm_gem_fb_create()" [1], along
with two prerequisite atomic state-handling fixes that prevent the new
validation from being bypassed:

- Patch 1 moves hdmi_mode_valid() to exynos_hdmi_encoder_helper_funcs so
  both mode probing and atomic modesets validate the HDMI PHY pixel
  clock and reject unsupported modes cleanly, and replaces
  hdmi_mode_fixup() (and its legacy connector->encoder scan and broken
  connector->modes fallback) with a minimal hdmi_atomic_check() that
  only updates crtcinfo on actual modesets.
- Patch 2 moves the MXR_BIT_INTERLACE flag update out of
  mixer_mode_fixup() back into mixer_commit() using adjusted_mode->flags
  and atomic bitops, and switches MXR_BIT_VSYNC in
  mixer_enable_vblank()/mixer_disable_vblank() to atomic bitops as well
  so all runtime updates to ctx->flags are atomic and MXR_BIT_INTERLACE
  stays in sync with adjusted_mode.
- Patch 3 adds mixer_atomic_check() to reject interlaced modes when the
  VP plane framebuffer height is smaller than, or not a multiple of,
  2 * fb->format->vsub, keeping both top- and bottom-field DMA accesses
  within validated buffer bounds.

This series has no dependency on [1] and should ideally be applied
before it so that the drm_gem_fb_create() conversion does not widen the
out-of-bounds read window.

Note: mixer_mode_fixup() also mutates ctx->scan_value during atomic
check; that pre-existing issue is orthogonal to interlaced VP scanout
and is left out of scope for this series.

These fixes and commit messages were identified and drafted with an AI
coding assistant (Antigravity / Gemini 4 Neon) following the Sashiko AI
review reports on [1] and v1. All patches were compile-tested for arm64
with LLVM=1 W=1, and have not been runtime-tested on Exynos hardware.

[1] https://lore.kernel.org/all/20261209092741.3169037-1-wenst@chromium.org/

Thanks
Chen-Yu

Chen-Yu Tsai (3):
  drm/exynos: hdmi: Move mode_valid to encoder and replace mode_fixup
  drm/exynos: mixer: Update MXR_BIT_INTERLACE in mixer_commit()
  drm/exynos: mixer: Validate VP framebuffer height in interlaced mode

 drivers/gpu/drm/exynos/exynos_hdmi.c  | 65 +++++----------------------
 drivers/gpu/drm/exynos/exynos_mixer.c | 56 ++++++++++++++++++++---
 2 files changed, 60 insertions(+), 61 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

