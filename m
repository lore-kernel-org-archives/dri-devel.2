Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA81606A327
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:15:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HHTy1iMo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF73410F042;
	Mon, 30 Nov 2026 14:15:20 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 514B710F06C;
 Mon, 30 Nov 2026 14:15:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C9B756212F;
 Mon, 30 Nov 2026 14:15:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 205FB1F0089F;
 Mon, 30 Nov 2026 14:15:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796048106;
 bh=xYXNndqQtNNYRHxMeK9kogLyVcPh66QJOzTG0ClDEgM=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=HHTy1iMo/zLm2okGpBCo25V47OUTQUYK2HW9VycThnaPW4aC/qAS0x8wQMLAkosvH
 AQbUexQoyJ/mk+UyQypq1nuyK6MjwFOT1vrjMfMiRGrRRfKEHS30PYH/123xSxpfOc
 IiFivt7W6o2xQF2M69RQ8RHGnnXjWQ0KD2G60FbeO7By/8AyrhC7FKrbV7n4kjnduY
 HdV3d2B9/7uoEc8nfDBRWMPqiQZN9qqZNvb/NtDbkHt6eY8aNVPJehW2ZIdZNbSsai
 k4QTBdRIXzMOpjbRohvSUKtr8lNlWwfa3Q729aryOQ0qMvfbg9ZTLTJVPkcbZwWtps
 UtnGp6pXzaZOQ==
From: Sasha Levin <sashal@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] drm/msm: Fix the build without CONFIG_IOMMU_API
Date: Mon, 30 Nov 2026 09:15:01 -0500
Message-ID: <20261130141501.1793800-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130141501.1793800-1-sashal@kernel.org>
References: <20261130141501.1793800-1-sashal@kernel.org>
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

__map_iommu() and __unmap_iommu() call the domain's map_pages() and
unmap_pages() ops directly, but struct iommu_domain_ops is only defined
with CONFIG_IOMMU_API. imx_v6_v7_defconfig enables DRM_MSM without it
and fails to build:

  drivers/gpu/drm/msm/msm_iommu.c:742:27: error: invalid use of undefined type 'const struct iommu_domain_ops'
  drivers/gpu/drm/msm/msm_iommu.c:750:27: error: invalid use of undefined type 'const struct iommu_domain_ops'

Without CONFIG_IOMMU_API, iommu_paging_domain_alloc() always fails, so
msm_iommu_new() never creates an MMU and the two helpers can't be
reached. Give them stubs for that case.

Fixes: 1600c10eeda0 ("drm/msm: Convert iommu map/unmap to helpers")
Link: https://files.kernelci.org/kbuild-gcc-14-arm-imx_v6_v7_defconfig-6b0cabb2286e1965ecddf45b/build.log.gz
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Built drivers/gpu/drm/msm/msm_iommu.o with clang 21 and imx_v6_v7_defconfig on
top of msm-next: fails before, builds after. Also built with x86_64
allmodconfig (CONFIG_IOMMU_API=y). Not tested on hardware.

 drivers/gpu/drm/msm/msm_iommu.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_iommu.c b/drivers/gpu/drm/msm/msm_iommu.c
index 55655f25a1c75..ff2e37f939780 100644
--- a/drivers/gpu/drm/msm/msm_iommu.c
+++ b/drivers/gpu/drm/msm/msm_iommu.c
@@ -737,6 +737,7 @@ static void msm_iommu_detach(struct msm_mmu *mmu)
 	iommu_detach_device(iommu->domain, mmu->dev);
 }
 
+#ifdef CONFIG_IOMMU_API
 static size_t
 __unmap_iommu(void *arg, u64 iova, size_t pgsize, size_t pgcount)
 {
@@ -752,6 +753,21 @@ __map_iommu(void *arg, phys_addr_t paddr, u64 iova, size_t pgsize,
 	return domain->ops->map_pages(domain, iova, paddr, pgsize, pgcount,
 				      prot, GFP_KERNEL, mapped);
 }
+#else
+/* No struct iommu_domain_ops, and msm_iommu_new() can't allocate a domain */
+static size_t
+__unmap_iommu(void *arg, u64 iova, size_t pgsize, size_t pgcount)
+{
+	return 0;
+}
+
+static int
+__map_iommu(void *arg, phys_addr_t paddr, u64 iova, size_t pgsize,
+	    size_t pgcount, int prot, size_t *mapped)
+{
+	return -ENODEV;
+}
+#endif
 
 static void
 __flush_iommu(void *arg)
-- 
2.53.0

