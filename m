Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48CA7606A33A
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:57:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FH7QM3/4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 83CA3112B5C;
	Wed, 16 Dec 2026 17:57:27 +0000 (UTC)
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com
 [209.85.222.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8D15D112B5F
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 17:57:18 +0000 (UTC)
Received: by mail-qk1-f175.google.com with SMTP id
 af79cd13be357-94c7a39365bso16681585a.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:57:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797443837; x=1798048637; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U6x1FMyFuYH00NtEMLnlEoMk6J1Xf5aEGgrhWRp3cVg=;
 b=FH7QM3/4nTgsyGJPPLPyC+D/HsiEcCsGOFUHYWIwVgfq2YI54xmqO0QsKZR1Q7Rxvi
 4Aom0E/i3F3hwF0JawixKDUnZJG6fjjN0nm2ehXIsIJ2bY4FxB7SCCqn2iyBoQFVsqPx
 XDgArPsxjeQHaZHVEwPbm3sIZKsF+NmjhbQVn9DOr5mfmPt6QaSOFjgrdEVbjgbpWIAV
 8JxwgWwejD48u3Eo7BFgvqrQeR5U1fJ7KCLin5lfJw8K8hyf8R/KUI/jmXMdw45142kM
 MT0NtyiA1VN0xf6vJZCtTbUjWTRcKJ9rV0NIG8Wo30N3mbu9Hjp6LzkYev7Y620+2T5P
 U6wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797443837; x=1798048637;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=U6x1FMyFuYH00NtEMLnlEoMk6J1Xf5aEGgrhWRp3cVg=;
 b=hRPid3wVtUWIHZiTJ7CRGtDdoHKQU28u1BwhgaEK5sMz/wqcZKOH7dtBwxgAfifTdN
 xEkupTTcJ1Xr/g+OR8Ooa+WYFl9hC0SCyeMApR0RFQpGbL6iVb8oU/T/XbAZ3pqy3rZQ
 Gd/jwIu7NDZGxFwI+AettDaz2lojKJ+QDY5myUi9Yh5tagRdijsfsG5POy/N9kzg1tu1
 N9g6PKyc8TG7yDT9o/bxumQTlbmXfAt/nvNy/akF62pQuzPqJwoKyJLzu5F8NKq4iNwf
 FYC6WrNncluBOKshsaLaAL9zxvkF75UQtmpmzhDd/Bp92S14tmvo3dM0ckOOfbQOcNFj
 m7Sw==
X-Forwarded-Encrypted: i=1;
 AL+hErF08vmcCaWc4smzeVFUV6Hbl9Apb/uvkJdamnL8u0SyI/KrBptWGpOseGqJ4wI9MegIuK1Y5Wm1pRc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFW3m3zmF795c9XvH9IroPIHQSYY8sPe+Y4fDoQTq4QgYi4KP92
 Wr3xat0lzBl4UBs8mO4FQUe4WwSoGVzxD78PDM9FwmqGkirwPhtajVryXgn+ER6S
X-Gm-Gg: AZFdTZe70ju1WWBI4uDeSdVvQm2M7Hh4IkhwDm0qqLO/uSn0aD9MF0DIaj6m54uFv8U
 r2O4Mwq+86eKfm4N6dpmCw9WGHN7lHRrUGkMPH6582I/VDFPpF/uDVPA/Do9vbzHTpqp4LLtu/H
 5qpFHKxKXDQvFlEtO0YGPSBVxkII60C1L2Q7fnVriiaaOAiBLtcnrdKUT1yp/zbCjr9uXKlz1eE
 FPznabLFbXwqjmxBBV9gB0khJcLdBu1lpShBFUy1+hGhYMs0z31M3E5YmpekWEkIHGGMLed9/dP
 p2040r50ACu9gOo69phpiO+AZo5XZrwaY2NusHcfoUzQd5oMvuOmyYdikiCXCxDXOh3Qsy3QJs6
 NiRlkOW70ajL91LCoNoOQxj4iie4KtvnFT+4EGUb5i5uEJfzT5x4qaFQ1W+gsdEN+S+h5UhjGPd
 TUAl1ZW4Qi8o3fzAd/7rs9MeU8XPE1A8Js3fmhNhCgjlp0E3s/44wXx99aP5L4L8Z3G9PzLEpTV
 ESqXpx2pSQxD9Fq/WlLu/LszWmBdb6K92jfwFaclaSFwcAoni+J1w/9SlwvjvHkc8PptSqn3xfT
 ML21ls6pXyrNeJHZasD4dpBxFBy62lD5DV5rwOeWO5B/Bbj/m6GFEQHplas4u8ADaB7o9+9B3mA
 2GJ2Iq/pLyhImtSazNR8hnpiUXHDCfbI=
X-Received: by 2002:a05:620a:a883:20b0:94c:9c7c:ab5c with SMTP id
 af79cd13be357-94d4a991f3amr555206785a.6.1797443837399; 
 Wed, 16 Dec 2026 09:57:17 -0800 (PST)
Received: from [192.168.50.20] ([142.255.23.46])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d3df62fdbsm228915185a.8.2026.12.16.09.57.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 09:57:17 -0800 (PST)
From: Connor Abbott <cwabbott0@gmail.com>
Date: Wed, 16 Dec 2026 12:57:13 -0500
Subject: [PATCH v2 2/2] drm/msm: Add MSM_PARAM_GMEM_BASE_V2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-b4-msm-gmem-base-a7xx-v2-2-2e079d2b7264@gmail.com>
References: <20261216-b4-msm-gmem-base-a7xx-v2-0-2e079d2b7264@gmail.com>
In-Reply-To: <20261216-b4-msm-gmem-base-a7xx-v2-0-2e079d2b7264@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797443833; l=2298;
 i=cwabbott0@gmail.com; s=20240426; h=from:subject:message-id;
 bh=PgtyzTotDGWQ0/qtgk2fvSFw9V93O6KjNDEnbJbvuH8=;
 b=wWBm85TWb9CbM8JvfS5yZEmtEOkDkBhpRbWBJM38sJJj4+QRPd9978n3YNgrIUvGcKb5Ddj7A
 22ACDtd6QCTATG4fFcQQzpierKIPHzmeX3fOmmzWtOtCb1hds6EZyQM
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
 drivers/gpu/drm/msm/adreno/adreno_gpu.c | 15 +++++++++++++--
 include/uapi/drm/msm_drm.h              |  1 +
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
index 2c0f4d4dad91..9e31cb88f2b9 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
@@ -383,12 +383,23 @@ int adreno_get_param(struct msm_gpu *gpu, struct msm_context *ctx,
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
+		return 0;
+	case MSM_PARAM_GMEM_BASE_V2:
+		*value = adreno_gpu->gmem_base;
 		return 0;
 	case MSM_PARAM_CHIP_ID:
 		*value = adreno_gpu->chip_id;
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

