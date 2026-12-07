Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1362C606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 04:12:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Pcm++YB6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5856C10EB02;
	Mon,  7 Dec 2026 04:12:22 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 65EC610EDFD
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 04:12:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=B6
 WocT9j37ihqKuxqZqnozkZRrIyrWmYjWMx52If32E=; b=Pcm++YB6oUQLcQRuAJ
 USe0gseIyXV8xB63bGkhKJzV3ZEbEVMbAajtC+7BgCE6IdDmw+YL6K5XFf97pzxY
 KRhQQgjOD3/2Bi1aVufaaoGEI5nqdQBTHVSx5NipnC+ytRbE6YPvP6iQDZCY3VI3
 4zZwTivIwZThg/RS8Kwy51KIc=
Received: from localhost.localdomain (unknown [])
 by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id
 _____wD330L_MRZrGHx_NA--.58839S2; 
 Mon, 07 Dec 2026 12:11:44 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
 ogabbay@kernel.org, jeff.hugo@oss.qualcomm.com, simona.vetter@ffwll.ch,
 jacek.lawrynowicz@linux.intel.com
Cc: dri-devel@lists.freedesktop.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] accel/ivpu: Unmap partially mapped pages on error
Date: Mon,  7 Dec 2026 12:11:42 +0800
Message-Id: <20261207041142.4000905-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD330L_MRZrGHx_NA--.58839S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJrW7ZrWDJF1kKw47Zr48Xrb_yoW8KF4xpF
 43AF98CrW8Xay5ZF9rt3W5Zas09w48XF48Wa4ft3sYkry8WwnFkF18Aa4FyF9agrWxGr4a
 yr4DGFyUAa1DAFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEJPE7UUUUU=
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7gHsW2sWMgER+wAA38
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

If ivpu_mmu_context_map_pages() fails partway through a scatterlist
entry, ivpu_mmu_context_map_sgt() only unmaps previously completed
entries, leaving the partially mapped PTEs. Unmap the already mapped
pages within the failed segment before returning the error.

Fixes: 263b2ba5fc93 ("accel/ivpu: Add Intel VPU MMU support")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/accel/ivpu/ivpu_mmu_context.c | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/drivers/accel/ivpu/ivpu_mmu_context.c b/drivers/accel/ivpu/ivpu_mmu_context.c
index bb3ca81838e3..ae0aacc0ac17 100644
--- a/drivers/accel/ivpu/ivpu_mmu_context.c
+++ b/drivers/accel/ivpu/ivpu_mmu_context.c
@@ -306,10 +306,20 @@ static void ivpu_mmu_context_unmap_page(struct ivpu_mmu_context *ctx, u64 vpu_ad
 	ctx->pgtable.pte_ptrs[pgd_idx][pud_idx][pmd_idx][pte_idx] = IVPU_MMU_ENTRY_INVALID;
 }
 
+static void ivpu_mmu_context_unmap_pages(struct ivpu_mmu_context *ctx, u64 vpu_addr, size_t size)
+{
+	while (size) {
+		ivpu_mmu_context_unmap_page(ctx, vpu_addr);
+		vpu_addr += IVPU_MMU_PAGE_SIZE;
+		size -= IVPU_MMU_PAGE_SIZE;
+	}
+}
+
 static int
 ivpu_mmu_context_map_pages(struct ivpu_device *vdev, struct ivpu_mmu_context *ctx,
 			   u64 vpu_addr, dma_addr_t dma_addr, size_t size, u64 prot)
 {
+	u64 start_vpu_addr = vpu_addr;
 	int map_size;
 	int ret;
 
@@ -323,8 +333,11 @@ ivpu_mmu_context_map_pages(struct ivpu_device *vdev, struct ivpu_mmu_context *ct
 			map_size = IVPU_MMU_PAGE_SIZE;
 		}
 
-		if (ret)
+		if (ret) {
+			ivpu_mmu_context_unmap_pages(ctx, start_vpu_addr,
+						     vpu_addr - start_vpu_addr);
 			return ret;
+		}
 
 		vpu_addr += map_size;
 		dma_addr += map_size;
@@ -419,15 +432,6 @@ ivpu_mmu_context_set_pages_ro(struct ivpu_device *vdev, struct ivpu_mmu_context
 	return 0;
 }
 
-static void ivpu_mmu_context_unmap_pages(struct ivpu_mmu_context *ctx, u64 vpu_addr, size_t size)
-{
-	while (size) {
-		ivpu_mmu_context_unmap_page(ctx, vpu_addr);
-		vpu_addr += IVPU_MMU_PAGE_SIZE;
-		size -= IVPU_MMU_PAGE_SIZE;
-	}
-}
-
 int
 ivpu_mmu_context_map_sgt(struct ivpu_device *vdev, struct ivpu_mmu_context *ctx, u64 vpu_addr,
 			 struct sg_table *sgt, size_t bo_size, bool llc_coherent, bool read_only)
-- 
2.25.1

