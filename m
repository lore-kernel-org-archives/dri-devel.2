Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EF6B606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 21:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KG+7z6gR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 71CF710EA37;
	Wed, 16 Dec 2026 21:13:11 +0000 (UTC)
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com
 [209.85.222.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CCF4F10EA3C
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 21:13:05 +0000 (UTC)
Received: by mail-qk1-f176.google.com with SMTP id
 af79cd13be357-93cb60c9315so2308285a.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797455585; x=1798060385; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=kPJ7w9zZalQQFfu975X/DRdK0EEFdfYm0fkOEDK9JLU=;
 b=KG+7z6gRUUTLJxRv2WAFum/jXUoPuT+8KRufiFT3o9ErMfyMNdUmCQH+e6k164yr8e
 zQZ+V2bYkr59HbFwAIv/cCoHcYz6jLeUT6080u3coz7ywVLVIhXezy9BXlHL0DRZiI3+
 f1kTa28mosKvMj38eh5wBK6s+T2EyqTEhKk1laqVtLSjH53KDTdXgDmAhtUT05fgiJ6i
 QBjsDwW4S7QMKXNvS5VvQjd8mMnDSOpwjx8Lqo6IDHBoy3TZBjUKpXqTfTU/QzkEzgZh
 BrGeuJLC20tC51QtoFetTU+lEs3AL8/MGo6VmDmdd3YE/C0b7dZ2gsNiVeaCta5bQutK
 Zzow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797455585; x=1798060385;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=kPJ7w9zZalQQFfu975X/DRdK0EEFdfYm0fkOEDK9JLU=;
 b=xFyHn4n2hAVgmnm4JnHKQAbJFk1PeJDg9pUt4VIetvcZ/cMDPD3Ac3JE5V4VCe6dyv
 M5H851//Gw85XYgzrcWS6ZOgJ1DvgpT07F1q+pTH8fuVpXeM56l/ymdZyBjnKHrdiQE/
 0M12UpEOqcJqy8kIIHQsEG2FlOH/qI85hHN9aYsHUMJ09hFimSf7/ra31yq9lJsko3Pe
 smqVCmx7ltTNQt9WbBEwtYKLu03XZvst6FXujTu3UEWTk76XqBG3JPTdiI0svkTfEiTV
 w79LIqQCWITPUF0EPTYs/CrpomTRvjGEw+Pqg6k2G+z3Va7cLRY1AN0svtWbp50/hj/W
 EebQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG8jsxAsG53zSpaqcyTR9wagW8i8Debc96kuW/EhVxf6I9NXp99QaPhS+CpcnJzgYEP9RBZTI0UY5s=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFqng5a/938WY/A7AacwnJwnffrs+DKyZMBHsUpXAYHR6N6/6zh
 EiICjRZJk8g/D4nS6P2TZ8mbXzUmd6lpi0yqNWFI8jY1LoIP3o0IG+HV
X-Gm-Gg: AZFdTZeusK4KCaOLAKCwO1t9vgr06FT2eQGkuVNI4lFxqnz82qUw9UBaU6OBDO/9Fzk
 PwcTtt3pAWHryrdzmpivhUo5eLodFgX2Xop5G/v8r99It4TUD3+WGR9BBHDR6gcJg8xA3KsbKDS
 77LxdUes2CNkTm99RKWooSBIOaCRgShVkmQZDWd9zBU6IfsOFLyVsmE6oEymO4S/DZ5rGrHmMKy
 +eAIIU9uZoaHEGlhLMDKKE9pVP5HIsB7IEhvEF7lMOL/gk72kTHvdiZG4Yb7jBk2yM/SeXie9u0
 AL9vS34x30DMSeAn8tRs7Aq8ORGhIw7oeRuLtveET3PjufUufA/TNlGEU+jCCgna4POzA6nzhji
 ULKgc9q2zAFdv44HrioBunahCKSkBaCi7QlwhdejuMuOY71TrAbfpmaxu7/vRusP0zGHehI8azV
 QNAjLwWVXGz2Ov5sFaFi5ARajgoILkFnQf8j4sWsj5VydeoDnE/D5kZWk/N0GwOjGwpsoZ9XoEG
 SuVhdOalPfEfHK10UpOsu6cWAlh3Gd8QzCODM7rcvz0i5JU6VFb9yGvLV8dxf+aUc+zLz5+JWEO
 0cCSQZJePv1oUAlEnq+CAn7mJdbYzlICzxM17s0amCqFrrbQebPNEGQ52FXVpWEsX0LPIn3UuCO
 ny53Fdtzgd/4=
X-Received: by 2002:a05:620a:6797:b0:94e:55f:763e with SMTP id
 af79cd13be357-94e055f809emr366112585a.5.1797455584356; 
 Wed, 16 Dec 2026 13:13:04 -0800 (PST)
Received: from [192.168.50.20] ([142.255.23.46])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d3ea7f459sm265005285a.26.2026.12.16.13.13.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 13:13:03 -0800 (PST)
From: Connor Abbott <cwabbott0@gmail.com>
Subject: [PATCH v3 0/2] drm/msm: Fix MSM_PARAM_GMEM_BASE
Date: Wed, 16 Dec 2026 16:11:45 -0500
Message-Id: <20261216-b4-msm-gmem-base-a7xx-v3-0-757f87bba9c5@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NwQ6CMBAFf4X07Jp2wRI8+R/GQ1sWqLFiWmwwh
 H+3xYs3PU7y3szCAnlLgR2LhXmKNtjxnqDcFcwM6t4T2DYxQ45SoJCgK3DBQe/IgVaBQNXzDA0
 vBdfVQQkyLH0fnjo7b97z5cPhqa9kpizLi8GGafSvLRxF3v1qRAEcjNZKy5p3shGn3il725vRs
 dyI+JcFkwWJ102LukZZfVvWdX0DEwkn2BIBAAA=
X-Change-ID: 20261216-b4-msm-gmem-base-a7xx-90310b45a1ec
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Connor Abbott <cwabbott0@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797455583; l=3814;
 i=cwabbott0@gmail.com; s=20240426; h=from:subject:message-id;
 bh=EnYH6iDRy1mywz7J7xd6RZnIBZGQUFysSFfskEEPtkg=;
 b=Vq2qwI7yeR1PiatV6HfRyZN15atdIpv3IQ+k35wCT+v9ieSseYjtJlaT5vR26yn8GzTzCZltM
 j1WocWo8m3lBHRSbqFyfh1rj1wygZnqozUqnCW3QMHwWlZLYPgg8OJZ
X-Developer-Key: i=cwabbott0@gmail.com; a=ed25519;
 pk=dkpOeRSXLzVgqhy0Idr3nsBr4ranyERLMnoAgR4cHmY=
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

All modern Adreno GPUs have a "GMEM aperture" in UCHE. This is a
programmable region in UCHE where accesses are redirected to GMEM. The
kernel programs a base address for the aperture (the "GMEM base") and
communicates this to userspace via MSM_PARAM_GMEM_BASE.

Currently, we only use the GMEM aperture to read the contents of
attachments in GMEM as a texture (i.e. framebuffer fetch in GL or input
attachments in Vulkan). This uses a special tiling in the texture
descriptor, and it turns out that all the way since A650, this tiling
makes the HW bypass the GMEM aperture, and the base address of the
texture is reinterpreted as an offset in GMEM. We assumed this was only
true on A8xx when bringing up A8xx, but actually this has been broken
all the way since A650, and Mesa has been adding the GMEM base where it
shouldn't on A650 through A7xx. On A650 (A6xx "gen 3") through A730
(A7xx "gen 1"), the GMEM aperture disappeared, but it was added back on
A740, for use with "generic" loads/stores not through a texture, with a
base of 16MB. However, we forgot to change the value returned by
MSM_PARAM_GMEM_BASE and the kernel kept returning 0 even when the GMEM
base wasn't actually 0. On A702 we had the opposite problem, where we
returned a GMEM base of 1MB even when the UCHE aperture doesn't exist,
making Mesa add an offset of 1MB when it shouldn't, but that
happened to work due to the HW ignoring the high bits of the offset.

This all fell apart with mesh shading, which uses GMEM with "normal"
loads and stores and therefore still uses the GMEM aperture. There may
be other cases we want to actually use the GMEM aperture on A740+ in the
future too.

We already fixed A8xx, which was simpler case because Mesa already
correctly ignored GMEM_BASE for textures. This is a more complete fix,
which reworks how we program the registers so that they can never get
out of sync again. We also bump the version so that Mesa can work around
the issue with older kernels. It only avoids breaking old Mesa on A7xx
GPUs with a GMEM aperture by relying on an undocumented HW feature. It
turns out that when reading textures from GMEM the TP simply ignores
offsets that are a multiple of 16MB (the largest GMEM size on A7xx is
only 3MB), so adding the GMEM base of 16MB happens to work even on old
Mesa that incorrectly adds the GMEM base for textures.

This is the kernel half of the fix. The Mesa half is at [1].

[1] https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/47521

Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
---
Changes in v3:
- Rework series to not add a new param, since it turns out that changing
  GMEM_BASE won't actually break old Mesa after testing on A750. Instead
  bump the driver version.
- Link to v2: https://patch.msgid.link/20261216-b4-msm-gmem-base-a7xx-v2-0-2e079d2b7264@gmail.com

Changes in v2:
- Fix missing "return 0" (sashiko)
- Don't program GMEM aperture on GPUs where it is 0, following downstream
  (sashiko)
- Link to v1: https://patch.msgid.link/20261216-b4-msm-gmem-base-a7xx-v1-0-cbbab670f691@gmail.com

---
Connor Abbott (2):
      drm/msm: Split GMEM base determination from programming
      drm/msm: Fix MSM_PARAM_GMEM_BASE

 drivers/gpu/drm/msm/adreno/a5xx_gpu.c   |  4 ++--
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c   | 14 ++++----------
 drivers/gpu/drm/msm/adreno/a8xx_gpu.c   |  7 ++-----
 drivers/gpu/drm/msm/adreno/adreno_gpu.c | 20 ++++++++++++++------
 drivers/gpu/drm/msm/adreno/adreno_gpu.h |  2 ++
 drivers/gpu/drm/msm/msm_drv.c           |  3 ++-
 6 files changed, 26 insertions(+), 24 deletions(-)
---
base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
change-id: 20261216-b4-msm-gmem-base-a7xx-90310b45a1ec

Best regards,
--  
Connor Abbott <cwabbott0@gmail.com>

