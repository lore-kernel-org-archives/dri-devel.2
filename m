Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D21B5606A321
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gB4B9SDw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F22810EE37;
	Wed, 16 Dec 2026 17:34:19 +0000 (UTC)
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com
 [209.85.219.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9A78410EE37
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 17:34:05 +0000 (UTC)
Received: by mail-qv1-f48.google.com with SMTP id
 6a1803df08f44-920fa86531fso1867456d6.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:34:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797442444; x=1798047244; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CMWPvF05sggkQXn0g1hMi4Io1MdD+uptbJmEQLyQxFk=;
 b=gB4B9SDwQw9yBapu0f1DblEMIS+WS3yorbF5A2U1YZCsRrVXWwN2yDbAVze0IHoAU3
 9yH//RTyi+lfjy8PHLaUoOmY6G5Ga9k6Ie71ZnBHMZv7ArIQi9m+YMwp0xeaSFOCb7pT
 An0cGHxvifQ25yEEdUlDmonDK6+jlF24qQQOnMvXBvyOQupjHX7X4MQ1gXytxSg5lEP+
 BQyRoInh1RdCkw5O3j9Qarnruf4NwyvegFuHXUuUVjpiwaps9rN3M7ic+tV2JOxd73Dr
 B33PuXYJ2HN+ceEQ7CAaQRa5LHXTrRkki889Sbx4z3PMylVMqVv10m0LBIRpNMGQiLgK
 a7Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797442444; x=1798047244;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CMWPvF05sggkQXn0g1hMi4Io1MdD+uptbJmEQLyQxFk=;
 b=1zvKlWc4nS7tdwAxapNZSZqANjuidyJE9m//ridqzxpPnXiZ9a4/PeiIUTNwstyyf2
 dyDmf7JQCKRJqg5oBLkfCF2PNKWe+2kxj1YHMCmzBq+jXk1RNYZsgIE9xPN4IjwLrSBr
 /C+FUio1+LcCKhAQpvgJlF5rXDoWZcQ9gMNXL4gNoGSr8ouBLtgGo7A4O++zcATdKNV3
 ziBVkdO+OgGlljMA6aWeQqefXlQWbTgj4NRDCSJlRmqleH4SdxGX9YSA6AkJfOd5L+Tb
 MYglqpJHtNE42r83l56NzBhFZJjdRI37db96UfzNkV8j3WxNxfMef04xxREU2/axWA4i
 tZmA==
X-Forwarded-Encrypted: i=1;
 AL+hErGUVK1t7hN3IFM23bFdT8zGz3lAGDu8lzYUtbcVMaDtDW0c1oQKrXmVFkwj+VfFetTCrv7Oj29xLS8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFfHzMeBWgYcwWfht9oCK7zEU4/8V3pIs62afuC5NiYTjv5EByP
 cRCSwo4SM1acHeRC6ZhYmSLsu6UyoEd4Vth/FyBLDAxYE4smeM3UgDzMTUFrOqXw
X-Gm-Gg: AZFdTZc9Ryu2PBCVUmmcEVyLuEAHtHzEYQU+0zPjepdMh3Y8I8ETwiguJdrC3pVydOW
 JMMqlP2+wrINs2rBhqE09vaYRa9hWSKgkDcdWLBlzHAWPcFBxDOnUsar1AK9qTsA/0ouq16mc0Y
 qb7qMfHgxrKFuSblr6OSC2ye3D1a4C/fkR/6Vv+/469SCKGTTORLTSRoxEQtur8bd2DWdKDlR/N
 l8M5dtb789I3rdW3zsE91rPAYE5XeWhEql326xvsbtGILcYrhHtO4bb0JQ//dw8YTPu2HPdy/GB
 1QrFQmFCiSBWVsKjiq1/eDUooFM1WK9YQWnhA/h2rvNtf9E8aZososLXBDMYcA2Z7QyTs1Gmwzz
 nQEoipc85kTQwwuXQZ5UG3rvWb1uQ5goSPal+8fKTNFw7VotK7cXiynsFlbMZ/Zc5kojigcaAr9
 7LNc+4EvtwOwCscheLOzwfiff3C5pftyw2nkHURbiuJq7n2CUuMU2Dsq15h4P8IRd5J2zCG/FJW
 dkmgm2YnSTpF+4fEmeDug/h3x3ntqLt+DW++Bw5+HDd3+Ftegu4ILsXltu8gTLLTYEr1topCen/
 fU2MhrLJt8Dwk8/ulSE9figO64MM5vFwgGOQx3yl5lC/gymml+Zaqoaf6LaBMA+tx0lMvEgUfSg
 8Mt1NP8ZWAg==
X-Received: by 2002:a05:6214:2502:b0:921:e1b1:77cb with SMTP id
 6a1803df08f44-924352a6ce0mr75633746d6.0.1797442444356; 
 Wed, 16 Dec 2026 09:34:04 -0800 (PST)
Received: from [192.168.50.20] ([142.255.23.46])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-924357d1b4bsm23142926d6.14.2026.12.16.09.34.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 09:34:04 -0800 (PST)
From: Connor Abbott <cwabbott0@gmail.com>
Date: Wed, 16 Dec 2026 12:32:52 -0500
Subject: [PATCH 2/2] drm/msm: Add MSM_PARAM_GMEM_BASE_V2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-b4-msm-gmem-base-a7xx-v1-2-cbbab670f691@gmail.com>
References: <20261216-b4-msm-gmem-base-a7xx-v1-0-cbbab670f691@gmail.com>
In-Reply-To: <20261216-b4-msm-gmem-base-a7xx-v1-0-cbbab670f691@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797442441; l=2316;
 i=cwabbott0@gmail.com; s=20240426; h=from:subject:message-id;
 bh=A0r5g6Nl8xweW4/hLSLAyRfhNCvtGMTFB2Nzf3xzQtY=;
 b=8bLuoqEEWau5NRaaTR5mKS8EVH/E58Pun5jMhxGApNe2DzxcFFa7fUU8BKEMSD8JjXmr9nRTz
 2Q0XrOTbFHZDqrXuBYd0+eWhXxJoqvA4aOL0E6Ns4QF2l+A9BfVdJXN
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

We can't fix the existing MSM_PARAM_GMEM_BASE since old userspace
accidentally relies on us returning the wrong value on some a7xx GPUs.
Instead we have to create a new parameter and migrate everything over to
it. However we can fix MSM_PARAM_GMEM_BASE to use the single source of
truth for GPUs where Mesa doesn't rely on it being broken.

Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
---
 drivers/gpu/drm/msm/adreno/adreno_gpu.c | 14 ++++++++++++--
 include/uapi/drm/msm_drm.h              |  1 +
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
index 2c0f4d4dad91..c0cda17d9e2f 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
@@ -383,13 +383,23 @@ int adreno_get_param(struct msm_gpu *gpu, struct msm_context *ctx,
 		*value = adreno_gpu->gmem;
 		return 0;
 	case MSM_PARAM_GMEM_BASE:
+		/*
+		 * This is wrong! However it is kept for backwards
+		 * compatibility with (broken) old userspace. Older Mesa relies
+		 * on this being 0 for ADRENO_6XX_GEN3 up to A7xx, but the
+		 * actual value is non-zero for some A7xx. It still relies on
+		 * it being correct up on A6XX_GEN1 through A6XX_GEN2, so still
+		 * return the correct value there.
+		 */
 		if (adreno_gpu->info->family >= ADRENO_8XX_GEN1)
-			*value = SZ_64M;
+			*value = adreno_gpu->gmem_base;
 		else if (adreno_gpu->info->family >= ADRENO_6XX_GEN3)
 			*value = 0;
 		else
-			*value = 0x100000;
+			*value = adreno_gpu->gmem_base;
 		return 0;
+	case MSM_PARAM_GMEM_BASE_V2:
+		*value = adreno_gpu->gmem_base;
 	case MSM_PARAM_CHIP_ID:
 		*value = adreno_gpu->chip_id;
 		if (!adreno_gpu->info->revn)
diff --git a/include/uapi/drm/msm_drm.h b/include/uapi/drm/msm_drm.h
index 3d363f12f66a..d48db0f5085b 100644
--- a/include/uapi/drm/msm_drm.h
+++ b/include/uapi/drm/msm_drm.h
@@ -118,6 +118,7 @@ struct drm_msm_timespec {
  */
 #define MSM_PARAM_EN_VM_BIND 0x16  /* WO, once */
 #define MSM_PARAM_AQE	     0x17  /* RO */
+#define MSM_PARAM_GMEM_BASE_V2 0x18 /* RO */
 
 /* For backwards compat.  The original support for preemption was based on
  * a single ring per priority level so # of priority levels equals the #

-- 
2.55.0

