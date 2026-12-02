Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F276606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DB7gHDkR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C76061125A7;
	Wed,  2 Dec 2026 21:22:57 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 92AEE1125A9
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 21:22:51 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4c84abcb7bdso1969525f8f.1
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 13:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796246570; x=1796851370; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:sender:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=0yqrcKSdzlCs8nXuVf7us6bMe4eOMwiTbWugotvHCAo=;
 b=DB7gHDkRq776YXVfJUqKzIUPfY/bG0SqJY0KDrrokDZ5OuwlUINgFE9DKMM7CboMM6
 RN6v0VnQ5geopG3wR/jHfvSoDspn685fnspGUiVJ2B2TS99Wag3tBZ/K1867tIlKlnw+
 0kaajmonZazY0AEV1FiF37JxgR71FwxE3BVeLoCMS/d8w8gTktBY+v1A5dvt2KkAyOX+
 fZoij34YsrOUVK28+XtfRqnNeJKhsCbHMQwNNfpbPMNiAXOxwG2zITOzXh8UpJIjEOBe
 RYJHnI/GzMsmmWh3BTQe+oKaiiOhmb1oHLLWCZVH1VR4Y7W2eqGvH4ZF+7FHIjNmGgJK
 Sn4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796246570; x=1796851370;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0yqrcKSdzlCs8nXuVf7us6bMe4eOMwiTbWugotvHCAo=;
 b=DX/GaoSpu2IoDvphzsZtklSRo2qAh8TEkBcuwIfCLuxWCGpTsaCmn73LnWuFrY2j8O
 IUBxdNfxRnpvBsoH9f6UY8s8b4PCRfLOuysBbYTVYzjWwe9oR8ORYI3395zIaFlBiuOp
 jaF1o3P0HkbD5lPU52yDBgx4Zy7Vj4WHIX6rDX3j4XgOKSJp13snp4vKz3mbDn6/jxxP
 UHSiyaQjDsFP7w6Gc7L8K0CJSF2teG16h+DTNp0yxclkwIum+fzMYsH1syavHlP2tCLA
 8VDVXTmslroCWLNvs8Pz4wbLwXB5X7OhIBKd9I5+eZW0j7QIJSpvYSbJx7UK647IbFX0
 fObw==
X-Forwarded-Encrypted: i=1;
 AL+hErFhNTDtHTdGmrq4nX9RkIZrsvGrjiuy+sMsw1GUp9IoM1b5v+Ui9C4aSWZ5/DxKN5XXrY0B0Ead1ck=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8Uw4I5MFpb9xvueKzjqHaABIL8SbYAy+XK82CZqkkG1ctegkm4
 sk4Rb823fZhyrqOWxDH92Qiq1CvhwmXq0E12GaEZViQNa9tTRY91+KOz
X-Gm-Gg: AZFdTZckHmgx0zmyoMP9zsslmGY63kbziXPQy8ZpmV3jw9I0tEkqgbErVIPYDnc00kt
 gNjcdJqg7Q1Md3boVe53bwsi+RkHqt80tr1U1TEvEdRgY+O4lA3zFDFYrJycji1lu3BWfbZxZwI
 fgPtM18xxqiuMwDmFK6egYjyV3p8AozGCsQZOQTCZxucqLRlKe7LiQzUHpEQY6vxOwEg29zx9Xr
 H7Ll05jxSwqVBryD4aPnCqd3SDbCKE2ecdPry1MY1XckFATmfeK/Mc8QvMK2T7NcqLrvPZ4Ue5W
 ZWMP1BcSVWV/j/uObM2OKb1z8ypdzvnI3++3KsRjVZqla4RklSu5DjlKx6D3moCwbCbaDCGHNoZ
 eJ5xYGj3dEt+/43iAJmB4LA+o4LwTx8933KRPhKUkeijS3DrGz9Dbtb4BWrW/ryLfQpJDCz4cBp
 dDtcOPMN7ILkNa6nUuF10j/HPkl7g3gEYOfg7hGqtNlLCBEfAe0RRVWcso0UTfWKEyXmIw2M4kB
 QLwazI9zbV/nbmWvxIDp8ryJ8s1t299MUovC/SROdSeOpCIVR21uX5amNAh79TagdI83TdHKyK4
 tgM1nA0sVZhizXpvuiOn+gRr5nFfw5BRVhYOQ7tpsAGAxJD7Hn4KwNO2SKqbgWTus8+sO/WLMle
 kskkY33GZsfvJxfJNFvnqzoseuQluKG1axGkyEeQ=
X-Received: by 2002:a05:6000:29d8:b0:4ce:4963:cbe3 with SMTP id
 ffacd0b85a97d-4ce4963ce23mr1877108f8f.17.1796246569839; 
 Wed, 02 Dec 2026 13:22:49 -0800 (PST)
Received: from nixos-office (195-23-151-163.net.novis.pt. [195.23.151.163])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b10b1ebsm78545313f8f.33.2026.12.02.13.22.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 13:22:49 -0800 (PST)
From: Julian Braha <julianbraha@gmail.com>
To: alexander.deucher@amd.com, christian.koenig@amd.com, airlied@gmail.com,
 simona@ffwll.ch
Cc: linux-kernel@vger.kernel.org, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, Julian Braha <julianbraha@gmail.com>
Subject: [PATCH] drm/amdgpu: cleanup dead dimgrey_cavefish_reg_init.c
Date: Wed,  2 Dec 2026 21:22:47 +0000
Message-ID: <20261202212247.2174902-1-julianbraha@gmail.com>
X-Mailer: git-send-email 2.56.0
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 0d055f09e121 ("drm/amdgpu: drop navi reg init functions") removed
several other navi register init files, but seems to have accidentally
missed this file:
    drivers/gpu/drm/amd/amdgpu/dimgrey_cavefish_reg_init.c

It is not referenced in any Makefiles and not included by any other
C source files, making it dead code. Let's remove it.

Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
 .../amd/amdgpu/dimgrey_cavefish_reg_init.c    | 54 -------------------
 1 file changed, 54 deletions(-)
 delete mode 100644 drivers/gpu/drm/amd/amdgpu/dimgrey_cavefish_reg_init.c

diff --git a/drivers/gpu/drm/amd/amdgpu/dimgrey_cavefish_reg_init.c b/drivers/gpu/drm/amd/amdgpu/dimgrey_cavefish_reg_init.c
deleted file mode 100644
index e9f177e9e3cf..000000000000
--- a/drivers/gpu/drm/amd/amdgpu/dimgrey_cavefish_reg_init.c
+++ /dev/null
@@ -1,54 +0,0 @@
-/*
- * Copyright 2020 Advanced Micro Devices, Inc.
- *
- * Permission is hereby granted, free of charge, to any person obtaining a
- * copy of this software and associated documentation files (the "Software"),
- * to deal in the Software without restriction, including without limitation
- * the rights to use, copy, modify, merge, publish, distribute, sublicense,
- * and/or sell copies of the Software, and to permit persons to whom the
- * Software is furnished to do so, subject to the following conditions:
- *
- * The above copyright notice and this permission notice shall be included in
- * all copies or substantial portions of the Software.
- *
- * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
- * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
- * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
- * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
- * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
- * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
- * OTHER DEALINGS IN THE SOFTWARE.
- *
- */
-#include "amdgpu.h"
-#include "nv.h"
-
-#include "soc15_common.h"
-#include "soc15_hw_ip.h"
-#include "dimgrey_cavefish_ip_offset.h"
-
-int dimgrey_cavefish_reg_base_init(struct amdgpu_device *adev)
-{
-	/* HW has more IP blocks,  only initialize the block needed by driver */
-	uint32_t i;
-	for (i = 0 ; i < MAX_INSTANCE ; ++i) {
-		adev->reg_offset[GC_HWIP][i] = (uint32_t *)(&(GC_BASE.instance[i]));
-		adev->reg_offset[HDP_HWIP][i] = (uint32_t *)(&(HDP_BASE.instance[i]));
-		adev->reg_offset[MMHUB_HWIP][i] = (uint32_t *)(&(MMHUB_BASE.instance[i]));
-		adev->reg_offset[ATHUB_HWIP][i] = (uint32_t *)(&(ATHUB_BASE.instance[i]));
-		adev->reg_offset[NBIO_HWIP][i] = (uint32_t *)(&(NBIO_BASE.instance[i]));
-		adev->reg_offset[MP0_HWIP][i] = (uint32_t *)(&(MP0_BASE.instance[i]));
-		adev->reg_offset[MP1_HWIP][i] = (uint32_t *)(&(MP1_BASE.instance[i]));
-		adev->reg_offset[VCN_HWIP][i] = (uint32_t *)(&(VCN0_BASE.instance[i]));
-		adev->reg_offset[DF_HWIP][i] = (uint32_t *)(&(DF_BASE.instance[i]));
-		adev->reg_offset[DCE_HWIP][i] = (uint32_t *)(&(DCN_BASE.instance[i]));
-		adev->reg_offset[OSSSYS_HWIP][i] = (uint32_t *)(&(OSSSYS_BASE.instance[i]));
-		adev->reg_offset[SDMA0_HWIP][i] = (uint32_t *)(&(GC_BASE.instance[i]));
-		adev->reg_offset[SDMA1_HWIP][i] = (uint32_t *)(&(GC_BASE.instance[i]));
-		adev->reg_offset[SDMA2_HWIP][i] = (uint32_t *)(&(GC_BASE.instance[i]));
-		adev->reg_offset[SDMA3_HWIP][i] = (uint32_t *)(&(GC_BASE.instance[i]));
-		adev->reg_offset[SMUIO_HWIP][i] = (uint32_t *)(&(SMUIO_BASE.instance[i]));
-		adev->reg_offset[THM_HWIP][i] = (uint32_t *)(&(THM_BASE.instance[i]));
-	}
-	return 0;
-}
-- 
2.56.0

