Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A523606A33F
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ypT8mEtY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CC50810FC2E;
	Tue,  8 Dec 2026 15:44:21 +0000 (UTC)
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com
 [209.85.216.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 558EA10E0C7
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 03:16:38 +0000 (UTC)
Received: by mail-pj1-f52.google.com with SMTP id
 98e67ed59e1d1-3b53c453402so379464a91.3
 for <dri-devel@lists.freedesktop.org>; Sat, 05 Dec 2026 19:16:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796526998; x=1797131798; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=2Z49ct6mG3zzLrKIrSKl3DSWB2cbtY7iOt7siLiUhuc=;
 b=ypT8mEtY/5JTZERHwGfVPVkEGkENzuyovDZswi7gONb5lDBSC6Uu0vQMxd7TMJ6OaJ
 akTYomL+orPQmn8mG8ISAtKjeD3zOoNo/1Mrbwrel9njnetLG1ciZmUTDLXex+zL+rh6
 7l6DA7NAi+3JcEZqiT2otExGGqv32BiqZEyex4v9Ktm81yzGczUZiaaZHWNINS7C2gat
 R8rBMRHZAPlAzz7gjgAcnvay5WHQ8b8DevpvJDuaWU9/2k2x04iPpGU6NBerEX/WfLps
 7kGNWlWcBEd14hwX0Rxw7aVpHuzSBKHxTvI9NMieHkSHqfkEnbAZrgg7INguYC3gfKyX
 nGEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796526998; x=1797131798;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2Z49ct6mG3zzLrKIrSKl3DSWB2cbtY7iOt7siLiUhuc=;
 b=UJdwFLCKeR//Jkss1P1B5q8Xe3pRK/Cmptclg4IkleG3zUBVE6Q5+KSXI5cBSDj7sn
 uGNQ66fsCLEljrFVXSM+W3x6Ips4yYsoMJ14sbFLpWlWF0nmfQviKChsT5td/Ib1DVeD
 hZyvdulNQxD1ZpWj40+woeIFhWP7nFSgQkz4L0SXDRrqFIx2gGiHwKWk+1j41F0p9iij
 iZjXvKnlOqjRRsD+Pe4JCNaeioPwW09ckFwO5vw9Xg2s/Q/6vwCbTlFupNPyBrFZPoLk
 gjV5B7oXuZyDJrpCR3rTepOxDUx5E2yS+9ZxwVawBuuGz//UWDjhJhOoaoWtFPvujHeZ
 74ug==
X-Gm-Message-State: AB4q+uEoyZm7FwwJ2KbvMK9C+icA71omg2G22JGiu31c6KlbZc2KeYXT
 x0LEoc+hIAA66xO7vQPrG4/PW5wUOdXPrfRciXP8qbf/5TfTODmfMSFu
X-Gm-Gg: AZFdTZf9pxUDjJLE0DiGzCvvtKYftBwHjCwiuqiuiFgzKAg1kTIDg976s26f/H/9MNG
 OTFs7v11vKj3DSXeysP9frs6eXoF4SvdaZssZKNOGVY4xqdqE3NWKbuXuKDhVW5Smyvgam1A1Ql
 RNcshzBkQHsUD98Aqx1uqMFPNGVZaftap9UbTjtSJ41fKTZWIB3ydG9te9Be4vkatayT5V4OK0k
 a8z/Xi0BCtQ4oehrzexmh1ftp6u4aXfgcg9UkS88zxotNV49sVaNWR8MnI2ZaSY5TcnntLitL/n
 qzfodyUXdlM0OD0yf8JErYdJwwUHOf/6qcC/RvCKGSWkTVEYbdUQyqLoSWXWlkEsw0oWU9YCHlK
 mkAFZ12Yy9ulKj4GV82EQKYPfHXyuhUDnm+pzDOQTzvcNsXOOi7uanPpIvhSS7jyHXSdeOmdtAJ
 pAQYadFgetzc0b5IQK+FGoIj8RsJBHcsxHjw3macA4b2VK89fnLutAa/JVWsRHb7sfqoqXM9BIU
 GAtLRdgFNLkNgs7/OTJymrQl7/MTZCutQlH+PXRaHU4YEs2BSh2xHudhAR4ubudb70GPAG29HpL
 JOSNzazOWQWoYPzTkTlnGGDwbg==
X-Received: by 2002:a17:90b:1cc5:b0:3b0:9e2c:9b55 with SMTP id
 98e67ed59e1d1-3b60e055076mr7160397a91.2.1796526997771; 
 Sat, 05 Dec 2026 19:16:37 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8de122ea4d8sm3983913b3a.14.2026.12.05.19.16.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 19:16:36 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: jeff.hugo@oss.qualcomm.com, carl.vanderlip@oss.qualcomm.com,
 ogabbay@kernel.org
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, Li Sheng <wirsbf@gmail.com>
Subject: [PATCH drm-misc-fixes] accel/qaic: Use dma_buf_{map,
 unmap}_attachment_unlocked()
Date: Sun,  6 Dec 2026 11:16:32 +0800
Message-ID: <20261206031632.531961-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

qaic_prepare_import_bo() and qaic_unprepare_import_bo() call
dma_buf_map_attachment() and dma_buf_unmap_attachment() without holding
the dma_buf reservation lock. Since commit 47e982d5195d ("dma-buf: Move
dma_buf_map_attachment() to dynamic locking specification"), both helpers
assert dma_resv_assert_held(attach->dmabuf->resv). Calling them unlocked
triggers lockdep warnings and risks racing with dynamic dma-buf exporters
during buffer migration or teardown.

All callers (qaic_attach_slice_bo_ioctl(), qaic_detach_slice_bo_ioctl(),
and release_dbc()) execute in sleepable context without holding spinlocks
or the dma_buf reservation lock. Switch both call sites to
dma_buf_map_attachment_unlocked() and dma_buf_unmap_attachment_unlocked().

Compile-tested only (no QAIC hardware available).

Fixes: ff13be830333 ("accel/qaic: Add datapath")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
Note: commit 77e0b2d2f4f3 in drm-misc-next renamed these helpers to
dma_buf_{map,unmap}_sgt_unlocked(); please adjust accordingly when
merging drm-misc-fixes into drm-misc-next.

 drivers/accel/qaic/qaic_data.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/qaic/qaic_data.c b/drivers/accel/qaic/qaic_data.c
index be3ceb8c5..988b8464e 100644
--- a/drivers/accel/qaic/qaic_data.c
+++ b/drivers/accel/qaic/qaic_data.c
@@ -895,7 +895,7 @@ static int qaic_prepare_import_bo(struct qaic_bo *bo, struct qaic_attach_slice_h
 	struct sg_table *sgt;
 	int ret;
 
-	sgt = dma_buf_map_attachment(obj->import_attach, hdr->dir);
+	sgt = dma_buf_map_attachment_unlocked(obj->import_attach, hdr->dir);
 	if (IS_ERR(sgt)) {
 		ret = PTR_ERR(sgt);
 		return ret;
@@ -936,7 +936,7 @@ static int qaic_prepare_bo(struct qaic_device *qdev, struct qaic_bo *bo,
 
 static void qaic_unprepare_import_bo(struct qaic_bo *bo)
 {
-	dma_buf_unmap_attachment(bo->base.import_attach, bo->sgt, bo->dir);
+	dma_buf_unmap_attachment_unlocked(bo->base.import_attach, bo->sgt, bo->dir);
 	bo->sgt = NULL;
 }
 
-- 
2.56.1

