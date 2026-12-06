Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A476606A321
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 16:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EQdshWjE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BD86110E28F;
	Sun,  6 Dec 2026 16:33:30 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0AF1710E9CD
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 16:33:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Rm
 KAIuMkP2JWQcECgbDlFFz7omd3HzkcJIs0e8ikKl0=; b=EQdshWjEtSO/rmEjSu
 GYPV5QSzFc0OvsUcwyo8v4+e3XtNSoNOrph+bt1E59gMnsLj6zGl9aAogNyFofZw
 mG6CqlKgwabcvsBICw6K8M0t+niO52gtKEvIuPmPbEldNX7hKUXnQcbyb0FqE0lL
 IVKdYx49ojkWnrtbWK7GJeI+g=
Received: from localhost.localdomain (unknown [])
 by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id
 _____wBHNDYLjhVrChsHNA--.37790S2; 
 Mon, 07 Dec 2026 00:32:13 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: robin.clark@oss.qualcomm.com, sean@poorly.run, konradybcio@kernel.org,
 akhilpo@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
 jesszhan0024@gmail.com, marijn.suijten@somainline.org, airlied@gmail.com,
 simona@ffwll.ch, jordan@cosmicpenguin.net
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] drm/msm/a6xx: Clean up the GMU MMU if VM creation fails
Date: Mon,  7 Dec 2026 00:32:09 +0800
Message-Id: <20261206163209.3626174-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wBHNDYLjhVrChsHNA--.37790S2
X-Coremail-Antispam: 1Uf129KBjvdXoWruF1ftr1rXrWrZF1kWFWktFb_yoWkZFX_Ga
 1jgrZ7Ww47JF9YqF43A34fZFy2kFyrur4Fywn5K3yfJryUCw48AryaqrnxXFy5uF4xJF98
 Aw1DWw13Arn7KjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
 9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRR7PEUUUUUU==
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7Q3GNWsVjg1soAAA3i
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

msm_iommu_new() allocates an MMU and attaches its IOMMU domain to
the GMU device. If msm_gem_vm_create() fails, the caller still owns
the MMU. Returning immediately leaks the MMU and leaves its domain
attached to the device. Detach the domain and destroy the MMU before
returning the VM creation error.

Fixes: ccac7ce373c1 ("drm/msm: Refactor address space initialization")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index a1561ca41a5b..c9adde950f48 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -1609,8 +1609,11 @@ static int a6xx_gmu_memory_probe(struct drm_device *drm, struct a6xx_gmu *gmu)
 		return PTR_ERR(mmu);
 
 	gmu->vm = msm_gem_vm_create(drm, mmu, "gmu", 0x0, 0x80000000, true);
-	if (IS_ERR(gmu->vm))
+	if (IS_ERR(gmu->vm)) {
+		mmu->funcs->detach(mmu);
+		mmu->funcs->destroy(mmu);
 		return PTR_ERR(gmu->vm);
+	}
 
 	return 0;
 }
-- 
2.25.1

