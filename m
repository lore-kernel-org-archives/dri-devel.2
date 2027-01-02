Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C535A606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 02:55:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDB0CKx4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F339E10E27D;
	Sat,  2 Jan 2027 02:55:37 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E991110E095;
 Sat,  2 Jan 2027 02:55:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AC8CB41B62;
 Sat,  2 Jan 2027 02:55:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798858531;
 b=FovTUiK+0mzuEMl9/K+rd9Cjox4zz7HuxD/jNp4HnG+r7ykzlm1/7hKpZoQFhU9obobJ
 wU8CYEV1AzkVvdzWx6ck90rOHrSh0e5sFPjBRnNglf68iWt7zXM5zM08SXFcP4MifinEK
 XTz7F53gZ7mP9ChfwK7KYjeDb/Ao+PpVfHLcm1WqougpU9X6d79rjCUq+twbggP8BJyKR
 qSnm7BrXEGoSoYVc0gAqDGO4+aQ9nQTiS3t9W9XDy6y9r5lhy9cpie2QI91Gync9nl2SJ
 ya54mDnNmNRmniXjAbj+1G/MyNql9qBoh9A8hoDvZiLsaeg/sPVwcAwGOO1wVCKYfXQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798858531;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=Ge+EcdTLM4mDreYoej7x3p7EKThIityq8Gb21+FK1Oc=;
 b=zqGN7JQGMj/QkKHcTJzyzj3GFQ9u+agyY7cKg3D/h/W2hMBdX9hIqZ3HHX6hrSMtt8ll
 B0k/KYBVVlQNAoY9m3STIMtZYvwp03gmkOV+9WeQuxVQvzRyCaZU9MQMLbQxudQz/QdYW
 Ws8+kvZyfO1jd0sGy0paUIRdPGRc2sFherS52q2HM0fQROnKFzcLHePpGDe01EMgb6cF2
 uZHTQb/NKQWfoI9WmEjVG1+FrQz+mQAPAPBRrt/zAIJqT9Mn8Y4aPmyCPmT5IvaTvOtlw
 ricKA6SLjuhBje/M5+NziDFv7WVT3N5mtFqaWBdrZ7LSWsSW3FhWJHaqa1e34Zj9uXw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 25D8D1F000CA;
 Sat,  2 Jan 2027 02:55:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798858531;
 bh=Ge+EcdTLM4mDreYoej7x3p7EKThIityq8Gb21+FK1Oc=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=DDB0CKx4AlXVkHeYcIXg7U9DQYoFZcbccto1xfB6xN5Ouy1qXi3qZMtmVwNpThjwd
 nHze1asQdwJTq5rPs+2N/Yr6ObGGTlG9a685T4V8Fj834on1h2bNuKD+/v24VN/K2t
 RdB4S0HkaLSZWmKLo8dVJsvyLA0c9n1d8gKSGSHEytDykBSCa3l51KmjUMw88EKQ77
 D+ugh3AR9H4SqkgUptNnSWPj9csOUgw3FvKLjL/Ft+NH2UE9R0UC+NV9rmOPP7ikf2
 0uZ+PsGfgAE6K59QUyjwfS3ZYLyTYcPQhwb/24+xkdE59glJm7HqnRGkE4RV+jJz0H
 xzFZ1iKCtlvkQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A4810593FB;
 Sat,  2 Jan 2027 02:55:30 +0000 (UTC)
From: Edward Jessen via B4 Relay <devnull+edwardjessen.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 20:55:31 -0600
Subject: [PATCH] drm/msm/a5xx: Program UCHE highest_bank_bit on Adreno 508
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270101-a508-uche-hbb-v1-1-2811a0a50254@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqEMAxA0atI1hNoI1XxKjKLtkYbFyqtiiDe3
 Y6zfIv/L0gchRO0xQWRD0myzBn6U4APdh4Zpc8GUlQrrTRaoxrcfWAMzqFpqCdb0mCogtyskQc
 531/3/TvtbmK//SZw3w9A25IQcQAAAA==
X-Change-ID: 20270101-a508-uche-hbb-582d2a32f526
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jordan Crouse <jordan@cosmicpenguin.net>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, Edward Jessen <edwardjessen@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798858530; l=2259;
 i=edwardjessen@gmail.com; h=from:subject:message-id;
 bh=cW/YgKpQLi0qN+snI/I/9nrR1qD6ErpbqRxOEEkCXpA=;
 b=BjmByRFArLZ3CLxBiTlDrPmYRX+gZV5ks8QCQ8wOmansk+uHo39NQuTUaNkh+RclkVaWRuGMJ
 Qj9lo2zNy/yBgJPw9F0pBJrN3yWm6VqE7QEKfHgdU8IlBroQ8rJUMLR
X-Developer-Key: i=edwardjessen@gmail.com; a=ed25519;
 pk=i/CaLjB/3M5LmIrYjEEcl4NadtmQXb5CS2fgn8A5PkQ=
X-Endpoint-Received: by B4 Relay for edwardjessen@gmail.com/default with
 auth_id=2081
X-Original-From: Edward Jessen <edwardjessen@gmail.com>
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
Reply-To: edwardjessen@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Edward Jessen <edwardjessen@gmail.com>

On Qualcomm SDM630 (Adreno 508 / A508), ubwc_config reports
highest_bank_bit = 14 (hbb = 1), which a5xx_hw_init() writes into
REG_A5XX_TPL1_MODE_CNTL and REG_A5XX_RB_MODE_CNTL.

However, Adreno 508 was omitted from the condition programming
REG_A5XX_UCHE_DBG_ECO_CNTL_2 (which listed only A509, A512, and A540),
leaving UCHE's bank-bit configuration mismatched against TPL1 and RB.
With Mesa Freedreno's TILE5_3 hardware texture macrotiling enabled, this
bank-swizzle mismatch corrupts 2D tiled textures (such as Wayland/Phosh
launcher icons).

Include adreno_is_a508() alongside A509, A512, and A540 when writing
REG_A5XX_UCHE_DBG_ECO_CNTL_2 so hardware macrotiling renders cleanly on
SDM630 / Adreno 508.

Fixes: 1d832ab30ce6 ("drm/msm/a5xx: Add support for Adreno 508, 509, 512 GPUs")
Signed-off-by: Edward Jessen <edwardjessen@gmail.com>
---
Tested on Motorola Moto X4 (XT1900-1, SDM630 / Adreno 508) with Mesa
Freedreno TILE5_3 hardware macrotiling enabled: eliminates 2D tiled
texture corruption in Wayland/Phosh.

Tool-Generated Content Disclosure: Patch analysis and commit message
drafted with assistance from Google Antigravity and reviewed,
hardware-tested, and signed off by Edward Jessen.
---
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
index 4af6501ef463..ae22d46171ad 100644
--- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
@@ -840,8 +840,8 @@ static int a5xx_hw_init(struct msm_gpu *gpu)
 	gpu_write(gpu, REG_A5XX_TPL1_MODE_CNTL, hbb << 7);
 	gpu_write(gpu, REG_A5XX_RB_MODE_CNTL, hbb << 1);
 
-	if (adreno_is_a509(adreno_gpu) || adreno_is_a512(adreno_gpu) ||
-	    adreno_is_a540(adreno_gpu))
+	if (adreno_is_a508(adreno_gpu) || adreno_is_a509(adreno_gpu) ||
+	    adreno_is_a512(adreno_gpu) || adreno_is_a540(adreno_gpu))
 		gpu_write(gpu, REG_A5XX_UCHE_DBG_ECO_CNTL_2, hbb);
 
 	/* Disable All flat shading optimization (ALLFLATOPTDIS) */

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20270101-a508-uche-hbb-582d2a32f526

Best regards,
--  
Edward Jessen <edwardjessen@gmail.com>


