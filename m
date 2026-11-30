Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 926D9606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 01:10:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hNzS9C3X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 028E910E250;
	Mon, 30 Nov 2026 01:10:10 +0000 (UTC)
Received: from mail-wm2-f10.google.com (mail-wm2-f10.google.com
 [74.125.225.138])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C489310E278
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 01:10:03 +0000 (UTC)
Received: by mail-wm2-f10.google.com with SMTP id
 5b1f17b1804b1-4b886ebe069so26807185e9.1
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 17:10:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796001002; x=1796605802; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:subject:from:cc:to
 :content-language:user-agent:mime-version:date:message-id:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=uePKERkPYqyNMKFitbdJV3Xl/oPfgxHA9R+TZal+XKQ=;
 b=hNzS9C3XR8yNF4fixBNiV5Uat5Pzt6G7yThtN46deAn7NfWz/lgoFhdknv0YjqXADN
 +xkuyKFMPSafMxDV/Tqzwby6nHXNJLRi2q598751ZMIFiEzqLrDG+BU8JEu8+v4Nvq/z
 6UrgybwK7A1DzYCKHvo6i+pCx4UkP9In1teG5wz4DLC7+ewJ8vPK1iF0YOo+KFj4XTDD
 rSjkYHRetxI2OYJsaeLGcQqTMlWmFh6oj4zR9TwlirHVsuussDnI2xEm2FMGucAejWYd
 edvNgv5gQrN1m3OHZv0QCPGdECdrvSb41R6ALXjYkUyOzrWo3OxDmZL1Wklp3GNrkfNo
 WFkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796001002; x=1796605802;
 h=content-transfer-encoding:content-type:subject:from:cc:to
 :content-language:user-agent:mime-version:date:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uePKERkPYqyNMKFitbdJV3Xl/oPfgxHA9R+TZal+XKQ=;
 b=Vw5kT5VeL+pD5riI0O5Hh+4WP1lANDNCQFC87kYvzVpujGkoG8kPqfwbkgftRow5JN
 AWFQr9m1sEalMhUNqaN/ataY/GvvAbBt774Z6/QgrKl7lZWGFKgKnAlfAHVwbA14LoBN
 cEBZ1leun0PnFrpqS5Ksw9wByci5xVkibqRHEMXsR76qzI8MDYlCwZ9onQJJ9TVJffWD
 OG614hGNzufFYZd4foAwqDg+pqc0qblIjnANH7Rj0Mjeddb7Xy977Ie1SuB+84XF77j/
 uEQFzhGRksJ2izv0cYsuMjHifTVtlfm/Z2mr1kQTI3py/IQLlByqLNZu7BvIJ86GCPNe
 91Yg==
X-Forwarded-Encrypted: i=1;
 AL+hErFwkXo3AIG5zwFq7KVp+mI/a5QDQyDjWSyonxTK9W8bbactafNxbtWWXa9BPTofu6AxEkZjwVfLmsI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/CPsVkFRtwPQgkINMcBgS5UlKFbA3NoG2xTnFLRE0klrZDGp5J
 qz33nkQsrf/vz75E+UrUgwcI4w7i0+TAjzao2vbBMcKtoyDoTcYNnjI0
X-Gm-Gg: AZFdTZfQ518EEMqlYQIGDunUql7ApSg5lY30c8yibt3/R0jgOkjE84zOcMjHdf6ivqm
 Cf5Obt55VeNTHQRywoh0B4P0IJ5dLafEEq2qFyuPgH+Mwc2U7DEmS5A1KY8fF/WYp6mS/V9aIRa
 MJXMy6K1FAlXy+8DRXfLLTCntSpb48WqWcdMr83HYD+OYo0XsSNTc6Y3UFNcRRwOCxzGBMrkgbw
 a9Zf1QNYOWSHitT7JhQQGyQfp6eGcc2ZS1qU/5DsorTcG322MgV2G1B8N43tS4gj6r0vYtuE2X8
 Xpp6MGBjd5dUL8gv2iLtl+jS7PFCSDrMYv0ZD4q0dDuq1UyJ+U3A0gTjAeFN7+8/Wr/njr7EJz8
 iuWBTcefcSgt2mQxBAlMXPfisrHJ4dX1PKvbCrIFbgqsVUNQ+T7s+dmnmjnnmuE8Yz/hfhwEP6P
 m4Dnh7mw9r9DYm8c80th73iXWNMKrhrdvSja542BVL0pqK8bjLf850s1L340ESB0ZWQIW9+QvGZ
 3/pf0uMkEe9ZNhKkuvLjZHmKKw/G45vajCXxKlpfsY9/XYyND8rnjFQHIogwcsv0P7+5M/ut5AW
 kMoIx4eTuUbt9hYel6OudbIf4fq61RXgo3Kqej+FhHhJt8GvoHQ6ZINRjw==
X-Received: by 2002:a05:600c:83ca:b0:4a1:9661:14b5 with SMTP id
 5b1f17b1804b1-4bb888176eamr672975675e9.29.1796001002223; 
 Sun, 29 Nov 2026 17:10:02 -0800 (PST)
Received: from [192.168.1.11] ([31.94.68.154])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b110c3csm58781052f8f.36.2026.11.29.17.09.58
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 29 Nov 2026 17:10:00 -0800 (PST)
Message-ID: <14ea78a6-3ada-47ef-bf94-b69789093e49@gmail.com>
Date: Mon, 30 Nov 2026 01:09:57 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Cc: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Mario Limonciello <mario.limonciello@amd.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Richard Lane <richardlanedev@gmail.com>
From: Richard Lane <richardlanedev@gmail.com>
Subject: [PATCH v5 1/3] drm/amdgpu: use pitch and surface offset for GMC v7/v8
 fb size
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

gmc_v7_0_get_vbios_fb_size() and gmc_v8_0_get_vbios_fb_size() currently
calculate the pre-OS framebuffer reservation as VIEWPORT_WIDTH *
VIEWPORT_HEIGHT * 4, assuming the scanout stride matches the viewport
width and that the surface starts at offset 0 of VRAM.

On Apple Retina iMacs, EFI initializes a single-tile viewport at boot
but allocates a full-panel stride surface in mmGRPH_PITCH and places
mmGRPH_PRIMARY_SURFACE_ADDRESS at an offset (e.g. 0x300000) from
vram_start. Reserving only VIEWPORT_WIDTH * VIEWPORT_HEIGHT * 4 bytes
allows permanent TTM driver BOs to overlap the active scanout and
corrupt the boot splash screen.

Calculate the reservation size using mmGRPH_PITCH instead of
VIEWPORT_WIDTH and add the mmGRPH_PRIMARY_SURFACE_ADDRESS offset from
vram_start so the full active pre-OS scanout region is preserved.

Signed-off-by: Richard Lane <richardlanedev@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/gmc_v7_0.c | 8 +++++---
 drivers/gpu/drm/amd/amdgpu/gmc_v8_0.c | 8 +++++---
 2 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gmc_v7_0.c b/drivers/gpu/drm/amd/amdgpu/gmc_v7_0.c
index c09f5153679e..00704dbfc1bb 100644
--- a/drivers/gpu/drm/amd/amdgpu/gmc_v7_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gmc_v7_0.c
@@ -929,9 +929,11 @@ static unsigned int gmc_v7_0_get_vbios_fb_size(struct amdgpu_device *adev)
 	} else {
 		u32 viewport = RREG32(mmVIEWPORT_SIZE);
 
-		size = (REG_GET_FIELD(viewport, VIEWPORT_SIZE, VIEWPORT_HEIGHT) *
-			REG_GET_FIELD(viewport, VIEWPORT_SIZE, VIEWPORT_WIDTH) *
-			4);
+		size = REG_GET_FIELD(viewport, VIEWPORT_SIZE, VIEWPORT_HEIGHT) *
+		       RREG32(mmGRPH_PITCH) * 4;
+		if (size)
+			size += RREG32(mmGRPH_PRIMARY_SURFACE_ADDRESS) -
+				lower_32_bits(adev->gmc.vram_start);
 	}
 
 	return size;
diff --git a/drivers/gpu/drm/amd/amdgpu/gmc_v8_0.c b/drivers/gpu/drm/amd/amdgpu/gmc_v8_0.c
index 15592027e7c0..a64a3cc07858 100644
--- a/drivers/gpu/drm/amd/amdgpu/gmc_v8_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gmc_v8_0.c
@@ -1037,9 +1037,11 @@ static unsigned int gmc_v8_0_get_vbios_fb_size(struct amdgpu_device *adev)
 	} else {
 		u32 viewport = RREG32(mmVIEWPORT_SIZE);
 
-		size = (REG_GET_FIELD(viewport, VIEWPORT_SIZE, VIEWPORT_HEIGHT) *
-			REG_GET_FIELD(viewport, VIEWPORT_SIZE, VIEWPORT_WIDTH) *
-			4);
+		size = REG_GET_FIELD(viewport, VIEWPORT_SIZE, VIEWPORT_HEIGHT) *
+		       RREG32(mmGRPH_PITCH) * 4;
+		if (size)
+			size += RREG32(mmGRPH_PRIMARY_SURFACE_ADDRESS) -
+				lower_32_bits(adev->gmc.vram_start);
 	}
 
 	return size;
-- 
2.55.0
