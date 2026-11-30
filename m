Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E042606A32D
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:15:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZ8UeEvY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9BE3A10F066;
	Mon, 30 Nov 2026 14:15:12 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 491E610F0F2;
 Mon, 30 Nov 2026 14:15:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2261561F97;
 Mon, 30 Nov 2026 14:15:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D99D1F00898;
 Mon, 30 Nov 2026 14:15:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796048104;
 bh=+FDIEtFCzhYb1FloU+s1EjVX/9EZek62bb84MMXe4dk=;
 h=From:To:Cc:Subject:Date;
 b=TZ8UeEvY8RYHK/cVGWSWLRhM/ON7+vhkf6SuTre/+IB3Y3cFm4hGUDq8bnfmC4mRN
 6cIwl32cq4VxuQqzTIxvPrF2cZtxgffoGIw9djOj3UzBvEP4+zYVdQ6i2nBgOG6b0g
 Use3GGLjHphOcGZYvhV0xOOtrSa+f38Tg+p0gO28DPnENjkgc9MCbRhA3L1M3AHH8f
 Zp+xmt4ER9yTI5yk0gkwYeV7Y40jbH2yEybdIhJn52pbY2pOZUY/q9cpxjp5Qgqh0p
 FA+7yOhxL8OU67M33PB1gRb+5dqRgzEV20ubf3TsMkTxcVkJ65gtVFW4WSaK4Ntbx2
 ICJjn1nGRfTKw==
From: Sasha Levin <sashal@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] drm/msm: Use designated initializers for the map_ops
 tables
Date: Mon, 30 Nov 2026 09:15:00 -0500
Message-ID: <20261130141501.1793800-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

struct map_ops has only function pointers, so CONFIG_RANDSTRUCT
randomizes its layout and it can't be initialized positionally. Builds
with RANDSTRUCT fail on both tables:

  drivers/gpu/drm/msm/msm_iommu.c:228:2: error: a randomized struct can only be initialized with a designated initializer
  drivers/gpu/drm/msm/msm_iommu.c:762:2: error: a randomized struct can only be initialized with a designated initializer

allmodconfig selects RANDSTRUCT_FULL when the compiler supports it and
no Rust toolchain is available, so KernelCI's allmodconfig builds
fail too.

Use designated initializers.

Fixes: aa20cf2a2960 ("drm/msm: Extract out map/unmap helpers")
Fixes: 1600c10eeda0 ("drm/msm: Convert iommu map/unmap to helpers")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261130033851.XvzzLGV5-lkp@intel.com/
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Built drivers/gpu/drm/msm/msm_iommu.o with clang 21, x86_64 allmodconfig and
CONFIG_RANDSTRUCT_FULL=y on top of msm-next: fails before, builds after.

 drivers/gpu/drm/msm/msm_iommu.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_iommu.c b/drivers/gpu/drm/msm/msm_iommu.c
index cc0856d4817d7..55655f25a1c75 100644
--- a/drivers/gpu/drm/msm/msm_iommu.c
+++ b/drivers/gpu/drm/msm/msm_iommu.c
@@ -225,7 +225,9 @@ __flush_pgtable(void *arg)
 }
 
 static const struct map_ops pgtable_ops = {
-	__unmap_pgtable, __map_pgtable, __flush_pgtable
+	.unmap = __unmap_pgtable,
+	.map = __map_pgtable,
+	.flush = __flush_pgtable,
 };
 
 static int msm_iommu_pagetable_unmap(struct msm_mmu *mmu, u64 iova, size_t size)
@@ -759,7 +761,9 @@ __flush_iommu(void *arg)
 }
 
 static const struct map_ops iommu_ops = {
-	__unmap_iommu, __map_iommu, __flush_iommu
+	.unmap = __unmap_iommu,
+	.map = __map_iommu,
+	.flush = __flush_iommu,
 };
 
 static int msm_iommu_map(struct msm_mmu *mmu, uint64_t iova,

base-commit: dca2f1b25860f8caa0406f858e76a3a21671a012
-- 
2.53.0

