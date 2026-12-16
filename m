Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1154606A32C
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:19:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QTATKzJ5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 227E6112519;
	Wed, 16 Dec 2026 08:19:20 +0000 (UTC)
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com
 [209.85.216.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 08C2F10E061
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:19:13 +0000 (UTC)
Received: by mail-pj1-f52.google.com with SMTP id
 98e67ed59e1d1-3b541ca85easo96406a91.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797409153; x=1798013953; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5YVzfSjnrSoI84zqkn72IvDpXl05xhDvydsMZLJG8Jo=;
 b=QTATKzJ52E905V1JBXQQ3pirlY8aOVDRppevbR1AQ7z2ZCs9KxgT7XDQFGUPSBKxCn
 8yaGWeAuFtgwONrXSH6OFoz/3pdmD4Tz4MC69eQD4QX5OvaCsz85oWZV3im2ZPnvIhso
 mP6wESpoV52yp3F29l/HNyyGormkbo9M46/Ho/JcD+OVSlqC6v3c8xnQwmlEiFEf+3uk
 UG8UvCsGKZrF/ESsa0Ac4HO27UFmUFFMcyN5z0pCiC6F5IxCZInWYaPigtc+2OX5rYmB
 ke3Y2umWV4APagGQdw8C60FjFxPHB7o+8Hpy++9/WJu8uqKgfAXGRoeY/TdLi0bngujm
 60yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797409153; x=1798013953;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5YVzfSjnrSoI84zqkn72IvDpXl05xhDvydsMZLJG8Jo=;
 b=HJUI4zfO9djtj4K62u1SkJtAEXxDZWMJuHxQRBZrZHZjzul3Lz20auDyB4TNgR0XcJ
 GlD4PyVkcTf9MhlFf/wE9Zh+wB8RTc+ZW2EAZ+eoqGHUZtkKsbx+M+qph4N7H2r9d04O
 Us3nMj3fsCIH8juJPf7120M+1KFH58U87XEwYoNIoHisr2tmj61EvDSpZjrSKLWP2XJ8
 rTWFaaE4+Oc5ru0ySxWBvkr340UChcG/QhZxvZIYcmDQfBI6REM4MezwICst8mJsJeU4
 Ajb2Tr6f7eb974QLWwvc7qODCtizBKJKg8qg3S6xKu6sI57eMyV1lhsITOqRf3xDE7Uf
 Ll6A==
X-Forwarded-Encrypted: i=1;
 AL+hErEz43Fz0LxrVk6WOq1uM1nbVy4v79RSphrsOxMoGh+pFXFzb//n47+1oFEEKOeqW1LlNp3RAj9wsAg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEqjym1VIJDVjZEeaLPYa/iYvSsQwbnDC+djnJvRt8unEfRtLOI
 EseZ2yz1SnlThyvp6lN2j1voYtcOFKwreaJibLdrnn070vsoSkLHf6pI
X-Gm-Gg: AZFdTZfQhmoqkcPwMR7/3qG2JFrky2CjrvbpU5Pph2bLG6zIQMSbch5B/Fej+giDm0P
 NjYJ3mlBgR8Dr337eLQlFHGnyg2pRgH5WMu9tpB460MDdLmgpGf1PXoS46DRjMxVTMIEaT0j45V
 U1C7mSW80ayGU22GHb9QMHiX36t7jXT0YaHwo6Tz6t13sFbm8IeQ+bMXgIOjNeg+OHNWisazHhA
 /0wmkSKi5FaZJi+W8Sm7/fY9aSCGB2UmXXgOg6CWPo7TZNmUCLgdIbmBeT36qiot/rpCxE/1Uwj
 Ksj4uZsXLbd2dnHQKbrfno16/ZEgV+09VIINpDrqiuo7RtEwO/NeD30z4j18ZEdJTuijpGekOlf
 LHG7Z71mV2rR18LZwk8UrPO3xQ9UK43rZSS+0CFZyPEbNy05N6pPH768a+FQMQ+/bUNdt7ip7cy
 xtyAi1g658MlE9GPMVQmtCNoRU0xU4I7ciyxu9niAv7uEjf33l101sqCk493hhT6ioOPSurDqRw
 +6imVyaebq+IEDfcMqLcRIv9jClFH7DW9r8esrWtrETv6rThwbn0G+bQyIxhzcisB3YEZCeCiDV
 p1dotHAKxdCRF9D3z1gmravYiWAHj3ukCemmD4Tzp8fdIVM=
X-Received: by 2002:a17:90b:394b:b0:3b8:b407:300 with SMTP id
 98e67ed59e1d1-3b946057994mr3346531a91.4.1797409153382; 
 Wed, 16 Dec 2026 00:19:13 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934bbc2f8sm8610401a91.11.2026.12.16.00.19.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 00:19:13 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Li Sheng <wirsbf@gmail.com>
Subject: [PATCH] accel/rocket: Fix iommu_map_sgtable() return value handling
Date: Wed, 16 Dec 2026 16:19:08 +0800
Message-ID: <20261216081908.2909797-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

iommu_map_sgtable() returns ssize_t, whereas rocket_ioctl_create_bo()
stores the return value in an int. On 64-bit platforms, mapping a BO
with PAGE_ALIGN(args->size) >= 2 GiB causes a successful return value
to wrap to a negative int (or to 0 at 4 GiB).

The error check then treats the mapping as failed and frees the shmem
backing pages without calling iommu_unmap(), leaving stale IOMMU
mappings pointing to freed pages.

Store the return value in ssize_t mapped, preserve negative error
codes, and call iommu_unmap() on a short mapping before tearing down
the BO.

Fixes: 658ebeac3351 ("accel/rocket: Add IOCTL for BO creation")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
 drivers/accel/rocket/rocket_gem.c | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 8f802df..2e3a305 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -66,6 +66,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	struct drm_gem_object *gem_obj;
 	struct rocket_vm *vm;
 	struct sg_table *sgt;
+	ssize_t mapped;
 	int ret;
 
 	shmem_obj = drm_gem_shmem_create(dev, args->size);
@@ -94,19 +95,21 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (ret)
 		goto err;
 
-	ret = iommu_map_sgtable(vm->domain,
-				rkt_obj->mm.start,
-				shmem_obj->sgt,
-				IOMMU_READ | IOMMU_WRITE);
-	if (ret < 0 || ret < args->size) {
-		drm_err(dev, "failed to map buffer: size=%d request_size=%u\n",
-			ret, args->size);
-		ret = -ENOMEM;
+	mapped = iommu_map_sgtable(vm->domain,
+				   rkt_obj->mm.start,
+				   shmem_obj->sgt,
+				   IOMMU_READ | IOMMU_WRITE);
+	if (mapped < 0 || (size_t)mapped < args->size) {
+		drm_err(dev, "failed to map buffer: size=%zd request_size=%u\n",
+			mapped, args->size);
+		if (mapped > 0)
+			iommu_unmap(vm->domain, rkt_obj->mm.start, mapped);
+		ret = mapped < 0 ? mapped : -ENOMEM;
 		goto err_remove_node;
 	}
 
 	/* iommu_map_sgtable might have aligned the size */
-	rkt_obj->size = ret;
+	rkt_obj->size = mapped;
 	args->offset = drm_vma_node_offset_addr(&gem_obj->vma_node);
 	args->dma_address = rkt_obj->mm.start;
 
-- 
2.56.1

