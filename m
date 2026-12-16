Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0015B606A32E
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ege0+oLT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 62F61112B3E;
	Wed, 16 Dec 2026 17:57:21 +0000 (UTC)
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com
 [209.85.222.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EAF11112B3E
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 17:57:15 +0000 (UTC)
Received: by mail-qk1-f181.google.com with SMTP id
 af79cd13be357-947821be551so26798085a.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:57:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797443835; x=1798048635; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=gR1oymNE85xwH8LN8VhT7D76z0QRZNy9tJYu1KPQadk=;
 b=ege0+oLToeN27m4VD1JgMWWtqop/KEvh1hB6V8dtAawqdxChLiJ3f4aNAEHR0XQ+RG
 ZW91WGdAR0edF785XSh4evEFcWmkFQs8xiUVAuDlnhMU5UKDs+ED8HfGfwz9CByHMX+M
 xpe5KDiqipFDlK1MHjTXO6sanoeYJvS82/XyRk2PSLAEETWDNQruIqEJ5bi274KM/mU/
 u6rPmVjBiuzi9uT7V7KcXQIuuHE+uoNrRtmVaW9i9dC2/RdJfH5AA8+PRDOzaRZPpVyu
 l/C/05sxCH1JJN/7ESENDJeIggwhYSvHvLdZ2tUGakuqBC/aKSKd90eInuGkKOzuDpuh
 LxNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797443835; x=1798048635;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=gR1oymNE85xwH8LN8VhT7D76z0QRZNy9tJYu1KPQadk=;
 b=WTX05eClOqcxi8uwqYK7gS/XmJNfx3hEGlgB4NQL/q58+ZSSZi4ydBWCoppJy0pF6d
 FbhFipJ+hKa8TRtIIEuFAEtuD9qOr8LSSeGBcj9gIYpV9GiYbJC5Zq+gvM82LsaH+4rq
 0ETztbhzKaY3LyzHa3NN1LA0NzGdFTd223OghHhDY9P1fxQO0E+NsaYK1tvgZv6CIfP3
 REC2uaywk5XxiWUCPNzwTG/dLc4KZPZSo4D+5hKrpQGvzKTXue6C4nVsFzIGt2KvSxKW
 9k9amBNLTu2sBpSkkgXsLPVkZ4t8o/62D/4R3j74DOe8en8EbIyhqBNjsLp/KNk2/CQ8
 VcWg==
X-Forwarded-Encrypted: i=1;
 AL+hErFDqJbW4xyNWV5mo6H1MwDbgTHqRPRDXdzwSFns6w628uEWLTQJjtsYzmyGtbH+E0YND31aqKBlXSg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHQHD7ORnPuxDP69DAaY2pNexR+ML8X0mIyzK8cbMWhVQX57/TK
 pVR4pLJM5LZRhsPQIWgr9NbLPM/IJVa1JBB2g+gTbb2W8r8/IatgCmocZdO6nh9M
X-Gm-Gg: AZFdTZc6LIQ9hA93WJaOpgbjbKCrOgcE6Qj0exzMIgRiIMgQG/1hFNfb16y6WnsoKvI
 Fw9pqSppeOV6efH7FNRcAG9lGgA1Kg/Z2eCmS1V/OGVF5qxGnaD00MfVmpo5Ma4Usp+WUq/yz7B
 ihRp5d/MLYrvpz7L9RL4kp49EAJkvLr4Z8GQKJfA7e/ExavIlmWK0sVpSGqghRVjg4rIjtYxvy/
 9RMhGCNGTBujdxxJA6rPlTdwz9s/7QJ5QTCvnSSG41XxPVhOPh19FYMk/oT01fZ6ZVgQu4gCEgx
 FcFPBWIROOwSon8cn3ZknB87C++OViRlF1GtjV2Jz0UYvL3otua5UmSCZvd7fKyb9LiTpqS7f8i
 biy8lgnGNDRK0ZbfM4EekNRaRphV9Vwf37tSINghlTUAd1gyKHcOIVxIG2Wua/tVCNHjFMONGFu
 ThnX9We1jg0wAkvI3DDy/hPMYGOkZ48K4IHxaduysg+fUHmWJfLuO+Fh+hO495SWZ7schrEkdjR
 lOg3IrcKJBXmIqlIuHap/hOCqLYbySYfaTTmqB/x86becX1G7ifKcvpqluQ2rSIvJkJl5VYub8Z
 e7p16P1C1KvyQAniZQET1T7QGCsKQuvSpMnHT5ZCyYKOLj/jEUvTLhceuYfN/eccoF9gZ6BBsx8
 iC/qaIhHIgA==
X-Received: by 2002:a05:620a:a8c5:10b0:94a:ff6b:335e with SMTP id
 af79cd13be357-94d437f4151mr552002985a.2.1797443834641; 
 Wed, 16 Dec 2026 09:57:14 -0800 (PST)
Received: from [192.168.50.20] ([142.255.23.46])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d3df62fdbsm228915185a.8.2026.12.16.09.57.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 09:57:14 -0800 (PST)
From: Connor Abbott <cwabbott0@gmail.com>
Subject: [PATCH v2 0/2] drm/msm: Add MSM_PARAM_GMEM_BASE_V2 to fix value
 returned to userspace
Date: Wed, 16 Dec 2026 12:57:11 -0500
Message-Id: <20261216-b4-msm-gmem-base-a7xx-v2-0-2e079d2b7264@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBBFr0K6dkynYgmuvIdh0akD1FgwHSQYw
 t0FPIDLl7z//qyEU2BRl2xWiccgoe9WMIdM+dZ1DUO4r6yMNhYNWqAcokRoIkcgJwyumCYo9Qk
 15WeH7NW6fSWuw7R3b9WP5U0P9sMW24w2yNCnz3484ub9+xgRNHgiR7bQtS3x2kQXnkffR1Uty
 /IFfXYigswAAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797443833; l=3097;
 i=cwabbott0@gmail.com; s=20240426; h=from:subject:message-id;
 bh=S233Mv3D+VwQkekrDRew58w5nAkMeKZcWTfCkxBOJcw=;
 b=K83tLeuvNYw0sOffNffmBKXzFvMVDPyvZTJy8EMpYYjo+/GKtzOsp4HQEKor6AKwBloSMS5g3
 XNH4zeY4JO4DnopRNOJJ6hFiu0f3SfooSPSn21RXJFaaXrx1BWtHKD/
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
Changes in v2:
- Fix missing "return 0" (sashiko)
- Don't program GMEM aperture on GPUs where it is 0, following downstream
  (sashiko)
- Link to v1: https://patch.msgid.link/20261216-b4-msm-gmem-base-a7xx-v1-0-cbbab670f691@gmail.com

---
Connor Abbott (2):
      drm/msm: Split GMEM base determination from programming
      drm/msm: Add MSM_PARAM_GMEM_BASE_V2

 drivers/gpu/drm/msm/adreno/a5xx_gpu.c   |  4 ++--
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c   | 14 ++++----------
 drivers/gpu/drm/msm/adreno/a8xx_gpu.c   |  7 ++-----
 drivers/gpu/drm/msm/adreno/adreno_gpu.c | 28 ++++++++++++++++++++++++++--
 drivers/gpu/drm/msm/adreno/adreno_gpu.h |  2 ++
 include/uapi/drm/msm_drm.h              |  1 +
 6 files changed, 37 insertions(+), 19 deletions(-)
---
base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
change-id: 20261216-b4-msm-gmem-base-a7xx-90310b45a1ec

Best regards,
--  
Connor Abbott <cwabbott0@gmail.com>

