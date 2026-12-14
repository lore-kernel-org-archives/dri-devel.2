Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37738606A68D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:16:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUoU+6pX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9C7AB10F4EA;
	Mon, 14 Dec 2026 11:15:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 25CDD10F4C5;
 Mon, 14 Dec 2026 11:15:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C70BF448D2;
 Mon, 14 Dec 2026 11:15:51 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797246951;
 b=kMwBYlFhuqbZJrQ1nU2jbomRksrAjujUivRgbmQVzmhgIb5MlWn/nEZYuoTWsQbExahh
 nJejKaniMTJAbtAvlfhxxV73MdomE2CZAyQVRTSdGTdxMfZ00HldIld5/l403WU6N+Gv8
 czHqgP8TIi6RCs+YUE1rPdsoY5hE9BFaf4iYt04hGwxj8f6awGJJuwjgbUn02LbS3kCCn
 AA4eUNLFEl/+8k4mlkCFQOvDBg/JqUAGf0xek9VtkqwtSJcCcJzYpaN0eCDrrrJLx0jbc
 C9pbfCOZfTNkQp0awlNh2FzCsIqKTJ1Znhq2tnuXvVcZ8UXpGJarB7DG1OVAQQzQ0FQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797246951;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=UBgJ8SNL2bFIM4TI1PSjpouQ6YdB/qfnTMhnGsZHDbk=;
 b=BzgH2B8u/yF+XWTwZcQLd4n7LMfTjx/BFp8RG15BaQxTOw7Mpip1/glCkuazoD/U79Rn
 qDQ8EBuvHSOYvkToegaBQMnjzdA3jHSZFF1bNAdnCDz2AmrWDq64AjvCzQpIlu+cqdMCt
 NvIJkpgEI3uMeRwGWIJ1AzsoLSZLW/p0Q+w0lr0JWPnulm3qoBbgVVomkWAjL8HRzuCXN
 gh18N31htIkt+5JrMpLBEXHVVs/e1DFC8fIMmjO5A6MFqNttgut9P+/iVKIs+xUlo1NU8
 JC5Hi0E9P08qrb8C4ylJOep7F8HOjtHzUbpcMURXd54svA4H9fYs09jx2B8h1mct4Ww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 398D51F00936;
 Mon, 14 Dec 2026 11:15:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797246951;
 bh=UBgJ8SNL2bFIM4TI1PSjpouQ6YdB/qfnTMhnGsZHDbk=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=aUoU+6pX1stKO0OZmLVQLyhIFI8EnzI40EiX8+qqoi6BRkO8dzawF8INBaFMrNagD
 6TJuOoNVK6wluHgV7rlbQbUG/GGtv36kEcS5b0LJZgdK6d5GkCtBbnoM5q9wKDKfoD
 Bg8oTOXDKNfbYpsC+sdOkWm1tYFhyHjX0wIVb5cR9HRfBuja8d+TXZdM72T1t/0e0W
 OiopmHDL/KrkT/G+Ha4GPJBs4XqnWgkMhNgTxynf1DcXrdfY9CspdUSDHffgjGN5cD
 kqnRxkHHUBW4lIT4lLoG1NswfsV7uyHYcwBMJ1+OiJPct3WRdXxCVvXkIUGwV/K3cs
 rnf73RoPCqfhQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id BA11853B12;
 Mon, 14 Dec 2026 11:15:50 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Mon, 14 Dec 2026 12:15:50 +0100
Subject: [PATCH] drm/msm/adreno: skip duplicate debugfs_init on unified
 debugfs root
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-b4-adreno-debugfs-dup-v1-1-0884deeac6b1@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ7CIBBFr9LM2jEWSQlexbhgYNrigjZMaUya3
 l3Q5Xv5/x0gnCMLPLoDMu9R4pIq9JcO/OzSxBhDZVA3NfSq10gaXcicFgxMZRoFQ1nRKKvu1g+
 GLEH9rpnH+Pl1n68/S6E3+63F2oKcMFJ2yc9N7eaqMXuDzcN5fgE+94shmQAAAA==
X-Change-ID: 20261214-b4-adreno-debugfs-dup-729239c67b9b
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797246949; l=1733;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=bQQ7UOqL2Ht2DqnQkUtA65JcXeWoJ5VWPck7WOfpW9Q=;
 b=lgNdhTyIhesP8HRs/jRzmGgLysbkjpQy/HTcOVniDJohh2T9N72zlKYVzcliQEHDnhOKXlw/p
 9PyUEOYswHuDtmQ9mEsJb8xuY2tVTJiisfDOC5oi3c5EW27AsnBpEIH
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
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
Reply-To: devopenm@proton.me
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Devon Openheim <devopenm@proton.me>

Since DRM unified minor->debugfs_root to point to dev->debugfs_root,
dev->primary->debugfs_root and dev->render->debugfs_root reference the
same dentry.

Calling gpu->funcs->debugfs_init() unconditionally for both
dev->primary and dev->render causes duplicate debugfs file creation
warnings (e.g. pfp, me, meq, roq, reset) during probe on Adreno GPUs.

Skip the dev->render debugfs_init() call when dev->render is NULL or
shares the same debugfs_root as dev->primary.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 drivers/gpu/drm/msm/adreno/adreno_device.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/adreno_device.c b/drivers/gpu/drm/msm/adreno/adreno_device.c
index 7108d4aa5..d3677aad6 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_device.c
+++ b/drivers/gpu/drm/msm/adreno/adreno_device.c
@@ -6,6 +6,8 @@
  * Copyright (c) 2014,2017 The Linux Foundation. All rights reserved.
  */
 
+#include <drm/drm_file.h>
+
 #include "adreno_gpu.h"
 
 bool hang_debug = false;
@@ -124,8 +126,11 @@ struct msm_gpu *adreno_load_gpu(struct drm_device *dev)
 
 #ifdef CONFIG_DEBUG_FS
 	if (gpu->funcs->debugfs_init) {
-		gpu->funcs->debugfs_init(gpu, dev->primary);
-		gpu->funcs->debugfs_init(gpu, dev->render);
+		if (dev->primary)
+			gpu->funcs->debugfs_init(gpu, dev->primary);
+		if (dev->render && (!dev->primary ||
+				    dev->render->debugfs_root != dev->primary->debugfs_root))
+			gpu->funcs->debugfs_init(gpu, dev->render);
 	}
 #endif
 

---
base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
change-id: 20261214-b4-adreno-debugfs-dup-729239c67b9b

Best regards,
--  
Devon Openheim <devopenm@proton.me>


