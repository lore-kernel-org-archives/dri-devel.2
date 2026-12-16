Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D6C4606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 21:13:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jeS9xgeH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5CADF10EB22;
	Wed, 16 Dec 2026 21:13:17 +0000 (UTC)
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com
 [209.85.222.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A6B5B10EB22
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 21:13:07 +0000 (UTC)
Received: by mail-qk1-f178.google.com with SMTP id
 af79cd13be357-939a5f8d16aso1703485a.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:13:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797455586; x=1798060386; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1oKCrbW3GrXbKs2/FECBimS5rfduSA4h4Kiz9mo6tb0=;
 b=jeS9xgeHg5QQXqFJ9ekQiAQNiJFozCN/RYJXvZyIrAFDH2UqCgRi+P+tCJhQu5Nqrk
 CULQmtDYDNPrQOKd8SHzdGaHaR9kOD4Nyhk3KNWl/yTh5WYoDxJQLosgnbDmSRACk0iG
 ZEE6Tkf3q3QgoX4Qjh7Jtutdt6cX126c8owTotHF/J6G649gsUcki1G4EnPiFwrXKYGW
 E2fxNiKoN/XGeRJJEaS7dNexG4M8zkjjsMpd837wVNfKcvatjXHIUaS8hBsxX9n0CKca
 3FHHYbaJequ14A4NSciOSJPhA5LIHFcDU13V0TOruqHBMDNczIReyXD+NhRrcHX/hngD
 8kxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797455586; x=1798060386;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1oKCrbW3GrXbKs2/FECBimS5rfduSA4h4Kiz9mo6tb0=;
 b=sweFv9h/lo/FKS5afCuppedxmrL0/I41eltXXmiXgnkMIO8seWxWV2NKz3+QEHw4SB
 DoxhN23SVf+9iHEQbXrnP1eUyONMCK5dD8+yRV01We72X/DlQAPwg76mcELCh9XdU8ML
 n9ZgofBOlwO5KqvtJBQIidjcFa8mCnwk+x+cKxm/X9Hdmks0Z7JRJ0a8ybO5GWB/F/ir
 UihdIBw/y50MRNI2PVY4qY+v9z3iGGS91+lsBtfARZx34GLfbBq9aTSzQCyxE2P9ifmI
 LRBBPe0uxiqDh3hgQNJD8O6qbRQoeAgIzw6miZt1rRuveq4HLPfH1z+MwtnRGSl55xoM
 J6JA==
X-Forwarded-Encrypted: i=1;
 AL+hErGv9goShNU/KuicDZPvKVFcvfWlPP72Yu7ta8cVZq8zWJrTSOjsAJMnnjOq957YdH6/MhYuTULFCLI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHY2a43zF3tAxitCTV2hp9dICLms13ceHpgLseP5vnjjtBdu8SU
 0U9Sk9p8w4ddip0mtg1CYBKUDWLF96Nfss6sPEjqWRq328d4+iua8tv/
X-Gm-Gg: AZFdTZfjtGcydHSTXEsyTUaR0D/plUGH0CVjUrTuJUn1+Ffc+mRNhdB6VlJP3K+wbcr
 imk7GfC7szxBNuI0tcWrnexcpmK8cde/ORpWfT4mS0ZMd4eiLI09X7swRDKShHuIOBWGT5pcFok
 22z3cdhuIRDq7zY/7ueao4AX/q9IXOqLoYNF44ZPaUyw0+ngoN3Iyj9V7V6jvuKHUBdUSjo6+8G
 WrqbBWYmTov/su6znOAx6l5RJyL6IvRCc9lanm2Xl9Io23iXZQB90SMgbKDBFZUlBApIJevv98O
 FpPALh9g5zTepg+TvlMsijSfSFObpjvQMx/+hThI8TSMGO8hNd3OQw04IJjnwa0kbmr+q45nrNd
 eWbQEB8S5N5Kqno9qeBwcmkHhulTJWSfHpeUbHc8cMfXTLSfJh5aDiu6FzoYskFy78gDDXGz6Gz
 czsbqRgxFbn8IzoTd/ZoC9QgK+AE4mpoi0Lfaquweh2/jx8HwNiYzHXqg/JI7ISPJ9H9yktSeyZ
 hPAf8cw0POr280DROeLmWMfH99+aelFGvyte2O/ReUqSCXoIw9b1zSrh7FZxv+yxprn2V4tlWtN
 cqTCHxQ3/AMYwnErL4MygXWNFWJCWqqAOJ143HKqp627oaBkELvvGz4EaubwFkBGMw68MenPBZJ
 ZKKbYpgLe/g==
X-Received: by 2002:a05:620a:2403:20b0:94b:7909:b201 with SMTP id
 af79cd13be357-94d49c05617mr635348085a.4.1797455586550; 
 Wed, 16 Dec 2026 13:13:06 -0800 (PST)
Received: from [192.168.50.20] ([142.255.23.46])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d3ea7f459sm265005285a.26.2026.12.16.13.13.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 13:13:06 -0800 (PST)
From: Connor Abbott <cwabbott0@gmail.com>
Date: Wed, 16 Dec 2026 16:11:47 -0500
Subject: [PATCH v3 2/2] drm/msm: Fix MSM_PARAM_GMEM_BASE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-b4-msm-gmem-base-a7xx-v3-2-757f87bba9c5@gmail.com>
References: <20261216-b4-msm-gmem-base-a7xx-v3-0-757f87bba9c5@gmail.com>
In-Reply-To: <20261216-b4-msm-gmem-base-a7xx-v3-0-757f87bba9c5@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797455583; l=2418;
 i=cwabbott0@gmail.com; s=20240426; h=from:subject:message-id;
 bh=KWxs3AW4eF87vMnVFcvlg2ClzwcegCpTfLQ6epiNGG0=;
 b=7kmku6O9sIZDsaNTkoR322sRZx6Ke8ZuWASl2EkviZx0rWDa6D+AQCZXMIgicC+cu45/VWgAl
 jMRTDNex6cdC8ijSNItWJIokETnDJnD60XvuJ1EkasxXBn9c0zZrTEj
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

Use the single source of truth to set it correctly.

This changes the value for certain GPUs including all A7xx GPUs after
A740, and A702:

- For A740+, we used to return 0 and now we return 16MB.
- For A702, we used to return 1MB and now we return 0.

On A702, we were adding the offset of 1MB incorrectly, but it happened
to work. Correctly returning 0 shouldn't make anything worse.

On A740+, we are supposed to not include the GMEM base in textures that
read from GMEM, but Mesa accidentally does. However it just so happens
that the hardware ignores the high bits of the offset, so an offset of
16MB is large enough that it still works. Mesa will fix this, but we
won't break old Mesa in practice by returning the correct value.

We bump the version so that new Mesa will know to trust a new-enough
kernel. Eventually we can drop support for older kernels in Mesa and
drop the workaround code in Mesa.

Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
---
 drivers/gpu/drm/msm/adreno/adreno_gpu.c | 7 +------
 drivers/gpu/drm/msm/msm_drv.c           | 3 ++-
 2 files changed, 3 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
index 2c0f4d4dad91..7d424bafeb32 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
@@ -383,12 +383,7 @@ int adreno_get_param(struct msm_gpu *gpu, struct msm_context *ctx,
 		*value = adreno_gpu->gmem;
 		return 0;
 	case MSM_PARAM_GMEM_BASE:
-		if (adreno_gpu->info->family >= ADRENO_8XX_GEN1)
-			*value = SZ_64M;
-		else if (adreno_gpu->info->family >= ADRENO_6XX_GEN3)
-			*value = 0;
-		else
-			*value = 0x100000;
+		*value = adreno_gpu->gmem_base;
 		return 0;
 	case MSM_PARAM_CHIP_ID:
 		*value = adreno_gpu->chip_id;
diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index 42cf102e9fd5..083930a52a9a 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -42,9 +42,10 @@
  * - 1.11.0 - Add wait boost (MSM_WAIT_FENCE_BOOST, MSM_PREP_BOOST)
  * - 1.12.0 - Add MSM_INFO_SET_METADATA and MSM_INFO_GET_METADATA
  * - 1.13.0 - Add VM_BIND
+ * - 1.14.0 - Fix MSM_PARAM_GMEM_BASE
  */
 #define MSM_VERSION_MAJOR	1
-#define MSM_VERSION_MINOR	13
+#define MSM_VERSION_MINOR	14
 #define MSM_VERSION_PATCHLEVEL	0
 
 bool dumpstate;

-- 
2.55.0

