Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 226B2606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0FH4xPON
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 06B6310EE33;
	Wed, 16 Dec 2026 17:34:10 +0000 (UTC)
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com
 [209.85.219.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9904510ED53
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 17:34:03 +0000 (UTC)
Received: by mail-qv1-f52.google.com with SMTP id
 6a1803df08f44-921df8e6848so1529016d6.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:34:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797442442; x=1798047242; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=afMNvajUc/QkCH7B5d6FLRmeyIgLqdpLjj0Rld9UmBU=;
 b=0FH4xPONK9C+brr8uTz/MAPtgYxhS9m+xMRevZRHoJO+Y78UnK+GjcuYogsHAwPBTM
 pxxrFNmFV/SxMJ8DZBGb8VYLNRO4BxFDKlu4KjobvAEZ0PRxeS7TBOIlxCj2ei4G9Mv0
 Oimr26E52cIcYEaZPhGHdNv9qdXA+FZRdYH7CuitgIzvSUUpk4y42iARDr/Gid4waqqt
 NLreFE2QK70sQoxAL0GuvR8MICvvCkG/4ZoczXixqxtIoxWILjpvTBONAWMFzQv+pSyH
 5ccrql7Jtgu+jXrRk8USvDzxtCk0Zb1xe47jJ+Xpv+LuLM96wn6sjFvzvrszp3ioRPPw
 8HPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797442442; x=1798047242;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=afMNvajUc/QkCH7B5d6FLRmeyIgLqdpLjj0Rld9UmBU=;
 b=YHByjA7iCRzz4gXsnnUDjmyUgJHzIyrs9YvYDyPQ+wQyis8LITsg7omZY8z5uFXTcS
 +3IvA276Vyv64ye3QGHVnZNfSgjtY7l0Y4TX151NfLFVNMxySBk0jdV4b5JLM1AIOxMR
 +sQB+xCJ69EOpXtbhc0EGWkzu41pWXZzwbTbMyUmIaFEgr5k2xoHAqm8v9P472si9VpG
 3uDo0SD4ywbEjQFGT+0F/nqXMvJp/5CtTn94LmRjWgvnaW+RjySamp3RvsTQN1ob+dcC
 uuVQOvGzJwEE6NUtQYpAgLwtr5Ej1bT3HgKc5M11ogQWA4lJmDhfolq2QtzYeVpFbOw0
 7y+w==
X-Forwarded-Encrypted: i=1;
 AL+hErEhUZrEHld0iOD+wwqLesBNBF+Df9hp6mJSobLWGgbyHTNceu/tEDvWCN1I2FJmNgBNHkdwXBK5UVs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHEcbpgR3MBwQS98BHuoZVQv5lLP4hhoC/2UnafcpnK4NR+AFlK
 q5Tc9fo7KroqxPVfjmq0zMbjd808G+Y2KgEX+VQOZ4YrVQRyTaWsYAe98tO80lvG
X-Gm-Gg: AZFdTZeNmQuPiCHdA+tztzsNUQOSjBzGwFCcNrPNLtIVhDyG3xctpJ5Eu0gb9PeFXDR
 HwTgIwlflM73SyrVjvBM2PKpD64FUQVnfuvJjHrTA15AsPMTu3wZhQL78e7cB62D42JOTp8cPZx
 zq41yjwmOxJiFhttjxBh1uZawXod5IOws8jabU/cBTSPXLNtybZBm2nufXQpny1li9nOuL84CKh
 4hiwnq+6dOpFOmTQmLQ63bijCUnRofC02dN77d/FNShSgLLe8tvMkD68zbicEI4C6MP/WZ3BHM0
 Opdz3jvc6G5mOWqi4dPUxf7IYSNdHzZi/YnU0AKcTQoD8WJ5axspT9BDcZCpf2/HsgY2nG9oZj+
 tu45GozMXYONq76htVQFm2lZcI/l8XFfmD4TM7I9x0kZ7P7jrZGAbIAbTwE8OysTiFkf2t6eY8d
 gKZ9oephqPOt6vHDHXtqNJG3A8VmIdbX2Tq+RAFxlViJMzcYDYADpMuasZKTE1Mg5UtD9y50I6K
 sGEQNSiaHKjZtzUDd1cU0vngxRZThJlPa52bNQFCkYx8f3nx11xoTn58Q/cQKSvk23/GdXQyxko
 CtDSAoUyj0wIkN2vM6oXUZfGvTY2sDA+y8DtULriZGhxMGqdZjEKsdpavsfFwHjJ/JUrEIXhft9
 KUumYLmMf6p5OVlqFeRkvrgJM3lpj5kmc
X-Received: by 2002:a05:6214:d87:b0:922:f0e7:5e5e with SMTP id
 6a1803df08f44-924358100b4mr77908556d6.4.1797442442162; 
 Wed, 16 Dec 2026 09:34:02 -0800 (PST)
Received: from [192.168.50.20] ([142.255.23.46])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-924357d1b4bsm23142926d6.14.2026.12.16.09.34.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 09:34:01 -0800 (PST)
From: Connor Abbott <cwabbott0@gmail.com>
Subject: [PATCH 0/2] drm/msm: Add MSM_PARAM_GMEM_BASE_V2 to fix value
 returned to userspace
Date: Wed, 16 Dec 2026 12:32:50 -0500
Message-Id: <20261216-b4-msm-gmem-base-a7xx-v1-0-cbbab670f691@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWTuQibWiVxEXSfytI6RKpkqg9
 O5GXX6L9xYyFIXRsVuo4K2mj6lBNh2lW5hGsF6ayTs/iJeBY8/ZMo8ZmWMwcNjXyge3FRf7XRA
 kau2z4Kr19z2d/7ZXvCPN3xmt6wdWHh/OeQAAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797442441; l=2852;
 i=cwabbott0@gmail.com; s=20240426; h=from:subject:message-id;
 bh=52pLggaDIvU6/+OY4NyqT9Udwnaa1+eoGk4/cVTbUDA=;
 b=Pr/kRlEy3z0h4Fih4MpEjnkRpxTFN5TfD1Jcgk5pUVoq76OB7Ysp4cL4cDGMoQH8YFy/kuYyW
 ybT5ZnNSL19DyeAq1ms9W7p80YuyGWrH0c10LTLxD7RBzIAiG+T2r9i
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
all the way since A650. On A650 (A6xx "gen 3") through A730 (A7xx "gen
1"), this was hidden because the kernel also started programming the
GMEM base to 0, but this changed back, with an offset of 16MB on newer
A7xx. We would've noticed the breakage then, but we forgot to change the
value returned by MSM_PARAM_GMEM_BASE and the kernel kept returning 0
even when it wasn't. The two bugs cancelled out and it happened to work.

This all fell apart with mesh shading, which uses GMEM with "normal"
loads and stores and therefore still uses the GMEM aperture. There may
be other cases we want to actually use the GMEM aperture in the future
too.

We can't just fix the value returned by the kernel, because Mesa before
this MR still relies on the wrong value being returned. We also don't
want to fix the value forever in Mesa. So we have to add a new
MSM_PARAM_GMEM_BASE_V2 param. If the kernel doesn't support it, we fix
it up in Mesa, after the change which makes us correctly ignore it for
textures. This is kinda ugly, but is the price of backwards
compatibility. At some point, Mesa can rely on a newer kernel and drop
support for MSM_PARAM_GMEM_BASE and the kludges for it.

This is the kernel half of the fix. The Mesa half is at [1].

[1] https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/47521

Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
---
Connor Abbott (2):
      drm/msm: Split GMEM base determination from programming
      drm/msm: Add MSM_PARAM_GMEM_BASE_V2

 drivers/gpu/drm/msm/adreno/a5xx_gpu.c   |  4 ++--
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c   | 16 ++++------------
 drivers/gpu/drm/msm/adreno/a8xx_gpu.c   |  7 ++-----
 drivers/gpu/drm/msm/adreno/adreno_gpu.c | 27 +++++++++++++++++++++++++--
 drivers/gpu/drm/msm/adreno/adreno_gpu.h |  2 ++
 include/uapi/drm/msm_drm.h              |  1 +
 6 files changed, 36 insertions(+), 21 deletions(-)
---
base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
change-id: 20261216-b4-msm-gmem-base-a7xx-90310b45a1ec

Best regards,
--  
Connor Abbott <cwabbott0@gmail.com>

