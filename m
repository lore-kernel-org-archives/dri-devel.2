Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C1C606A32D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 07:24:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=BwFykg7D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 529C310E880;
	Tue, 15 Dec 2026 07:24:29 +0000 (UTC)
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com
 [209.85.215.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 56B1410E880
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:24:23 +0000 (UTC)
Received: by mail-pg1-f175.google.com with SMTP id
 41be03b00d2f7-ce1d6df6071so165783a12.3
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 23:24:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1797319463; x=1797924263;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=3s/c7GgR2tXHb/9oYUwGNMt8Bcw3iXMRSrLFyupQvdY=;
 b=BwFykg7Drdn4oZOR03KbEbwjQwrV3HgyFN0iM/qyfNbvpgCgvLgvYQcPxLB3/kZL7n
 BSGo/ishVrzTYY8As6Ry6M6cH0JDrmVdYVvpafGx6rOLLoMzzLtPVi2XFWYI9/WyeGP5
 knMggYSu7cxhGfltZ54sx9l2TUqWzes7mxA7c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797319463; x=1797924263;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3s/c7GgR2tXHb/9oYUwGNMt8Bcw3iXMRSrLFyupQvdY=;
 b=xq3DkzkH6XuoztLhtHrVBd94z9Vo0F2JyhymFgn34uqxbngjcXu7kugI511GSu2TN4
 sLJp0Daut6pF2g5zYpbTbavSiYCkcFB1q9nhJbXQUy4gu6iQxObFUe1jY9boFBgwEics
 DA4rQ6QiZBMtqVaskL+WT0UfDwUEnilQ7HLrxp0S+qFZLXNLv6mFagBLoT3aOH4CYChR
 JFSasBY0C1kIR2i+3dWcmUByOb7Ik5LUk3zUgqdkWw10A5L7f35x+ajqSBFYtOm2xjBQ
 mK1xrA/RsEXSY97FL7q4/jXpnldUr/ckObJ7O9uLmxxZBn4EIxULeQ1sVInMmkCMFnvf
 S5gw==
X-Forwarded-Encrypted: i=1;
 AL+hErHIVg1h3RV3vU1Cl7LUuiIfefscz4HSm/5ekFEEp3o4uYiq4IqUjEzdt0ItcjZ1ajgv5gibRBsPngg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGl3qB07D2fKS6yywODwo3WEeHEJnZYfSxFRssh1MapUWM1BwM1
 rbmEcxYJ9dkjxtEw3VLHjM274XcTZUbO2sK2ApwJOWwxbLQeCT9bbO7xCgiuwMp4zQ==
X-Gm-Gg: AZFdTZfxRTj40r0VHbn/WIZtoomQok0RKzE2/q4q+W7jAWttr3XDtldjaSkoOVQo/Sb
 48dWvgUyfodMEwjOE/4r2RzeMUgXJSm1aCy5XF4LiiRVFinztA5xJLafyWkc5kO6dpTpJ027nIJ
 oMcfS07K4/CRWZHndg5dQY7J1VHabVoeDDmnMzRGHhoV+qY8mUFpqcvEDbM2AjDyDKmr/E7/oM1
 jZHwHyjhboQOCqnJfACFBOL8nh03ItDpVDRUuyh/gkzIUi2KVBnTHQIWnPhFmIioR8jVZ6qhSIv
 gCI3PfeW62NgeTzK9yXfpG7mW5V2GcvVGN2Vp2zkW1Yacdck8hk4L+nOs5I40kwP4T79xUdJe6f
 SJ/YS1B/q9iUvauuJAbXwC4RDVSw2JJPs4Ty5UUXFs131dqbT3BNIsSuMNqR9XRVSX8grXto5jf
 6hVc0k82CQWFnx6LS7Zhoe+RaV+37oUsiUDtYgyVvdJehE4w6lIucwZ6moZTL4yidx05oNRE/+l
 48u9XiBOr2DRg86ECHHZpFYNw+ZPDxbOWFsZxAvhfAJMInkJ3XXMy97l3vNejve/xZFwG+NN5lq
 mUTRFAFnK4nRHMZPHBd/UwEcPjub6d22Ke3l62cfsRZMK8nTMLmebN0PM01/AWlv5jBjin1rh/i
 3c23KXTA=
X-Received: by 2002:a17:90b:1643:b0:3b8:ba9b:d4ce with SMTP id
 98e67ed59e1d1-3b9314e8893mr1273023a91.58.1797319462534; 
 Mon, 14 Dec 2026 23:24:22 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:29a6:a57d:f4d4:52ff])
 by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-2f509cfbd50sm9803115ad.73.2026.12.14.23.24.19
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 23:24:22 -0800 (PST)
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
Subject: [PATCH 0/3] drm/exynos: Fix interlaced VP scanout validation
Date: Tue, 15 Dec 2026 15:24:11 +0800
Message-ID: <20261215072415.2975393-1-wenst@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi everyone,

This short series fixes an out-of-bounds DMA read in Exynos Mixer's
Video Processor (VP) interlaced scanout path, reported by Sashiko AI
review on "[PATCH] drm/exynos: Switch to drm_gem_fb_create()" [1], along
with two prerequisite atomic state-handling fixes that prevent the new
validation from being bypassed:

- Patch 1 converts hdmi_mode_fixup() to .atomic_check(), using
  &hdata->connector directly instead of scanning legacy
  connector->encoder pointers and returning early when neither
  mode_changed nor connectors_changed is set so adjusted_mode is only
  modified during actual modesets.
- Patch 2 moves the MXR_BIT_INTERLACE flag update out of
  mixer_mode_fixup() back into mixer_commit() using adjusted_mode->flags
  and atomic bitops, and switches MXR_BIT_VSYNC in
  mixer_enable_vblank()/mixer_disable_vblank() to atomic bitops as well
  so all runtime updates to ctx->flags are atomic and MXR_BIT_INTERLACE
  stays in sync with adjusted_mode.
- Patch 3 adds mixer_atomic_check() to reject interlaced modes when the
  VP plane framebuffer height is smaller than 2 * fb->format->vsub,
  keeping the bottom-field pointers (VP_BOT_Y_PTR / VP_BOT_C_PTR) within
  validated buffer bounds.

This series has no dependency on [1] and should ideally be applied
before it so that the drm_gem_fb_create() conversion does not widen the
out-of-bounds read window.

Other pre-existing issues noticed during review, left out of scope for
this series:
- hdmi_atomic_check() still traverses connector->modes without
  mode_config.mutex (which cannot be taken inside atomic_check due to
  lock ordering with drm_helper_probe_single_connector_modes(), where
  drm_mode_sort() mutates the list after dropping modeset locks);
  exynos_hdmi and mixer_mode_fixup() also still read crtc->state->mode
  rather than adjusted_mode in several paths when a fallback mode is
  picked.
- mixer_mode_fixup() still mutates ctx->scan_value during atomic check
  (orthogonal to interlaced VP scanout).
- exynos_drm does not call drm_crtc_vblank_reset() at init, allowing
  vblank enable/disable before the first CRTC disable (mitigated for
  ctx->flags by Patch 2's atomic bitops).

These fixes and commit messages were identified and drafted with an AI
coding assistant (Antigravity / Gemini 4 Neon) following the Sashiko AI
review report on [1]. All patches were compile-tested for arm64 with
LLVM=1 W=1, and have not been runtime-tested on Exynos hardware.

[1] https://lore.kernel.org/all/20261209092741.3169037-1-wenst@chromium.org/

Thanks
Chen-Yu

Chen-Yu Tsai (3):
  drm/exynos: hdmi: Convert hdmi_mode_fixup() to atomic_check
  drm/exynos: mixer: Update MXR_BIT_INTERLACE in mixer_commit()
  drm/exynos: mixer: Validate VP framebuffer height in interlaced mode

 drivers/gpu/drm/exynos/exynos_hdmi.c  | 40 ++++++++-------------
 drivers/gpu/drm/exynos/exynos_mixer.c | 52 +++++++++++++++++++++++----
 2 files changed, 59 insertions(+), 33 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

