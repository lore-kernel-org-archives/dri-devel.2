Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60284606A32D
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 07:59:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ROf4vryA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 62C26112D05;
	Fri,  4 Dec 2026 07:59:47 +0000 (UTC)
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com
 [209.85.210.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A9A60112AC6
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 06:47:58 +0000 (UTC)
Received: by mail-pf1-f169.google.com with SMTP id
 d2e1a72fcca58-8b5c3288e6cso286236b3a.3
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 22:47:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796366878; x=1796971678; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=kgB8/nrAtjnR1M/LLpkH9tcflwA+zBW237XfaJLN9Hk=;
 b=ROf4vryALDH/atQl0JRyYCLnK6jzv7Zzp88d7U6v7/q3re4cY5rIX6W3q4Jaz/Opt1
 Alue/POydz/AnYwdd1lPvhgCdCviMLZU9VFL0EqIsWmMTjyDYLMT2hgCa+OqkTgXr7Rf
 PUBPM+5tJrvYVfjxAOS/L//6G66GQIPw5KyLAlvUaXe+t4InRbxi+OEPnW5+bRTg3Je/
 2EF+gu0dZ37Ejfl7YHbyhbkjV4TTiqICpv6n5JO9K5u5H4UweWSgxvugs5cRg2t3GPsQ
 evha2yaPX0b6pHuYusL/MUMTMe3i/7Bf+DgEPHWD8t8P/fD7XUXDz18py3AFbg5Uy60S
 eYyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796366878; x=1796971678;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kgB8/nrAtjnR1M/LLpkH9tcflwA+zBW237XfaJLN9Hk=;
 b=zz5OxhPy8guQNEnUkf0ixJ01qzJArKOFmri1RCSRh8XfuGK5sughHMmKAhbJz18d7r
 Uu97RZ9A5e0mSOYh9k94K74FDP/SO+tbUqUFptUwQJ1K9EPmhcNjwkH4KK08DWWC/yEd
 9wIXHnVbkL+UKqnNUqfxfCW+dvH1JHu7UZ2yxUUJ1w08jsYicTFGGWmUFMhe18Q9SyKW
 XcKCKGrzat6OZhyaHPcNsiOENvQIcgUQ1wGJoOfBol6OcrwBDloVoW/F+/1UlJ4niN+p
 qqZL3n2FEbLHW/sX+7L1wwYMNrAUQTr3r4XD3KV4f4WTkKqd984U+Brid8YQwG/SMa9L
 MuvQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHg+mElYb7JGY7g0Ivul2v8OfkQdqDJjcFHiSz1mDKd6H60o6ul+aYl9qF3SIkcOVKeScRufbmvP34=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/c0eh2j6x26LQ4/WYUJXJS39n3S5BXfsswjjC3s8220Q6kl+ZH
 6GRLgnwbJISSavFau/gMxdKufeyUkdY0gUe0yhbKK1ajs2qwk7BRvosb
X-Gm-Gg: AZFdTZdzReioqZpS/V5v1cIEOcFbTsGvesgBC48wzGe481r4P7kwqXNs5sU7pqM4YRj
 z3u6UORlknsgQCDauc5OOstLeKKbfB1qulYUQ+hvKlNc6F0ssaLrMWPlQUH+ONOwsrGGj68Zus5
 7yqA6cLwlCqBVADAGz+vEde3zdudiVpVbyIkHFt6c/QAOmp5RCJK7BvlZJj8wVLxX6dOx4gcgEc
 ac5QL0pmBxV75n8PyFgVvjGAY3PMytoq2uITJFa/xh1uzdLgbQxEpsbYwuCjjKo/vVDvym7q5n7
 S7GsqNxUaDO49H7ZpocS41PGr1j6pMvGg5pxahUJTHsBysWx/DWYRMVDYQtHD9UJ8qaHSy9RM+I
 5qTUCy39yVcN7X7fjZ0AxKsXfiW3Z/odl4FfzJP1Gdy/Z0wBKIQj2bONGrUx7Mg2pJLo9L0nXnM
 AC8UEsRJjv7sTAV9FcaRBJnKNqv5hb92c4zU/ZOX1IFv0bIfn9mWsKjezJD+hyf/abuePvcTRGE
 F6wVfLEreW0k8631baast6w7auzT/TV407+a13fFaow9A7h75VpjROyo0iu9Xrso0j29OA85gyf
 cbPvQU+1tWcuPLU=
X-Received: by 2002:a17:90b:5904:b0:3ab:1b1c:8a70 with SMTP id
 98e67ed59e1d1-3b5e06bbad5mr903332a91.38.1796366878079; 
 Thu, 03 Dec 2026 22:47:58 -0800 (PST)
Received: from dell ([58.246.183.50]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce12355f3f4sm727078a12.7.2026.12.03.22.47.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 22:47:57 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH] drm/msm: fix double put of memptrs_bo on msm_gpu_init()
 failure
Date: Fri,  4 Dec 2026 14:47:42 +0800
Message-ID: <20261204064742.851564-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 04 Dec 2026 07:59:46 +0000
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

In msm_gpu_init(), gpu->memptrs_bo is allocated with
msm_gem_kernel_new(), which maps vaddr, pins the IOVA, and returns a GEM
object with a single reference (refcount == 1).

If creating a ringbuffer (msm_ringbuffer_new()) or initializing
performance counters (msm_perfcntr_init()) subsequently fails and jumps
to `fail:`, msm_gpu_init() destroys gpu->rb[i] and clears each slot to
NULL, then calls msm_gem_kernel_put(gpu->memptrs_bo, gpu->vm) -- dropping
the sole reference and freeing the GEM object -- without clearing
gpu->memptrs_bo to NULL.

All Adreno callers (a2xx_gpu_init(), a3xx_gpu_init(), a4xx_gpu_init(),
a5xx_gpu_init(), and a6xx_gpu_init()) respond to a non-zero return from
msm_gpu_init() by calling <gen>_destroy() -> adreno_gpu_cleanup() ->
msm_gpu_cleanup(), which unconditionally calls
msm_gem_kernel_put(gpu->memptrs_bo, gpu->vm) a second time on the
already-freed object.

Exercising msm_gpu_init() followed by msm_gpu_cleanup() in an x86_64
KASAN QEMU guest when msm_ringbuffer_new() fails with -ENOSPC triggers a
use-after-free in msm_gem_kernel_put():

  [drm:msm_gpu_init] *ERROR* could not create ringbuffer 0: -28
  BUG: KASAN: slab-use-after-free in msm_gem_kernel_put
  Call Trace:
   msm_gem_kernel_put
   msm_gpu_cleanup

Set gpu->memptrs_bo = NULL after msm_gem_kernel_put() in msm_gpu_init()'s
`fail:` path so the subsequent msm_gem_kernel_put(gpu->memptrs_bo, ...)
in msm_gpu_cleanup() returns early on IS_ERR_OR_NULL(bo).

Fixes: cd414f3d9316 ("drm/msm: Move memptrs to msm_gpu")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Testing:
- Compiled drivers/gpu/drm/msm/msm_gpu.o with W=1 on x86_64
  (CONFIG_DRM_MSM=y, CONFIG_COMPILE_TEST=y, CONFIG_KASAN=y) with 0
  warnings and 0 errors.
- Verified in an x86_64 KASAN QEMU guest using a reproducer module that
  triggers msm_ringbuffer_new() failure (-ENOSPC) in msm_gpu_init()
  followed by msm_gpu_cleanup(): before this fix it reliably triggered
  KASAN slab-use-after-free in msm_gem_kernel_put() and a fatal wild
  memory access panic; with this fix, 10 consecutive iterations returned
  -ENOSPC cleanly with gpu->memptrs_bo == NULL and 0 KASAN, BUG, or
  WARNING messages on unload.

 drivers/gpu/drm/msm/msm_gpu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/msm_gpu.c b/drivers/gpu/drm/msm/msm_gpu.c
index 831911904..6d95d8cfd 100644
--- a/drivers/gpu/drm/msm/msm_gpu.c
+++ b/drivers/gpu/drm/msm/msm_gpu.c
@@ -1034,6 +1034,7 @@ int msm_gpu_init(struct drm_device *drm, struct platform_device *pdev,
 	}
 
 	msm_gem_kernel_put(gpu->memptrs_bo, gpu->vm);
+	gpu->memptrs_bo = NULL;
 
 	platform_set_drvdata(pdev, NULL);
 	return ret;
-- 
2.53.0
