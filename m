Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8034606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 05:42:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKO8JDLo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 402F110F1FB;
	Wed, 16 Dec 2026 05:42:01 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 08C0410EDFA
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 05:41:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 307FC60D16;
 Wed, 16 Dec 2026 05:41:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C7E51F0156B;
 Wed, 16 Dec 2026 05:41:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797399713;
 bh=+Uo7VXX8uf+aXhZp6lDo9ukFFd0ZKh1vhY/i1Jy1umw=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=nKO8JDLovT3tQ8KuYqvks85wltpYEUmDrsF54I9QUG3bce8AfiLpqkdJy1yOnYmFv
 uELasz6UXj/FTG3WS3b8IgH0BRWV5j5Wief/PtRsW6WjAOeQTYxiz87zhccdkNcrxJ
 XRHUkSeJB6XpvT2HPG8kl02wZqU/9QXIoNzlt0goviegkT1ReyKDnSp5gMSShCaHgH
 vXDYzuI+TMXZ4F0hfz90w6rulQ6q6ufFij2ZB5wZtjzvfGijP4mWG3vxG0idOTrk+j
 qxk9Tf9pIEh5QF+DE4v0pKqha63pzM+BpPCKSmC1+umtiGbJHgNFNhYMvVQGkZkikv
 xCfzilSaElOIQ==
From: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
To: linux-coco@lists.linux.dev
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Catalin Marinas <catalin.marinas@arm.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
 Marc Zyngier <maz@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>,
 Robin Murphy <robin.murphy@arm.com>, Steven Price <steven.price@arm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Will Deacon <will@kernel.org>,
 "T.J. Mercier" <tjmercier@google.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Heiko Carstens <hca@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 Kiryl Shutsemau <kas@kernel.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Dexuan Cui <decui@microsoft.com>, Andy Lutomirski <luto@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
 dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
 linaro-mm-sig@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
 linux-media@vger.kernel.org, linux-mm@kvack.org, kvmarm@lists.linux.dev,
 patches@lists.linux.dev
Subject: [PATCH v12 14/37] drivers: hv: Allocate shared VMBus chunks with
 alloc_cc_shared_node
Date: Wed, 16 Dec 2026 11:07:44 +0530
Message-ID: <20261216053807.127524-15-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use alloc_cc_shared_node() for VMBus chunks that need sharing,
preserving NUMA placement and the fallback to smaller requested orders.
Release each complete allocation with free_cc_shared() after removing
the vmap. Keep vzalloc() for buffers that do not require decryption.

Map only the requested pages from each chunk. If the sharing granule
requires a larger allocation, retain the unused pages.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 drivers/hv/channel.c | 44 +++++++++++++-------------------------------
 1 file changed, 13 insertions(+), 31 deletions(-)

diff --git a/drivers/hv/channel.c b/drivers/hv/channel.c
index 997e78182f8d..9f93cfeb17b9 100644
--- a/drivers/hv/channel.c
+++ b/drivers/hv/channel.c
@@ -8,6 +8,7 @@
  */
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/cc_shared.h>
 #include <linux/kernel.h>
 #include <linux/sched.h>
 #include <linux/wait.h>
@@ -634,15 +635,8 @@ void vmbus_free_buffer(void *addr, struct page **chunks, u32 chunk_cnt)
 
 	vunmap(addr);
 
-	for (i = 0; i < chunk_cnt; i++) {
-		unsigned long vaddr =
-			(unsigned long)page_address(chunks[i]);
-		unsigned int order = folio_order(page_folio(chunks[i]));
-
-		if (set_memory_encrypted(vaddr, 1U << order))
-			continue;
-		__free_pages(chunks[i], order);
-	}
+	for (i = 0; i < chunk_cnt; i++)
+		free_cc_shared(page_address(chunks[i]));
 
 	kvfree(chunks);
 }
@@ -661,9 +655,9 @@ EXPORT_SYMBOL_GPL(vmbus_free_buffer);
  *
  * Buffers requiring decryption are allocated as a series of
  * physically-contiguous chunks, starting at MAX_PAGE_ORDER and falling back to
- * smaller orders on allocation failure. Each chunk is transitioned to
- * host-visible via set_memory_decrypted() on its direct-map address, then all
- * chunks are combined into a virtually-contiguous range via vmap().
+ * smaller orders on allocation failure. alloc_cc_shared_node() makes each
+ * chunk host-visible and zeroes it, then the requested pages are combined
+ * into a virtually-contiguous range via vmap().
  *
  * Return: the buffer's virtual address, or NULL on failure.
  */
@@ -681,7 +675,6 @@ void *vmbus_alloc_buffer(struct vmbus_channel *channel,
 	u32 chunk_cnt = 0;
 	void *addr;
 	u32 i;
-	int ret;
 
 	*chunks_out = NULL;
 	*chunk_cnt_out = 0;
@@ -704,6 +697,7 @@ void *vmbus_alloc_buffer(struct vmbus_channel *channel,
 
 	while (remaining) {
 		struct page *page;
+		void *chunk;
 		gfp_t gfp;
 
 		order = min(order, ilog2(remaining));
@@ -712,30 +706,20 @@ void *vmbus_alloc_buffer(struct vmbus_channel *channel,
 		 * Use __GFP_NORETRY | __GFP_NOWARN to avoid OOM-killing,
 		 * but try harder at order 0 since that is the final
 		 * fallback.
-		 * __GFP_COMP stores order information in the page folio.
 		 */
-		gfp = GFP_KERNEL | __GFP_ZERO;
+		gfp = GFP_KERNEL;
 		if (order)
-			gfp |= __GFP_COMP | __GFP_NORETRY | __GFP_NOWARN;
+			gfp |= __GFP_NORETRY | __GFP_NOWARN;
 
-		page = alloc_pages_node(cpu_to_node(channel->target_cpu),
-					gfp, order);
-		if (!page) {
+		chunk = alloc_cc_shared_node(cpu_to_node(channel->target_cpu),
+					     gfp, PAGE_SIZE << order);
+		if (!chunk) {
 			if (!order--)
 				goto err;
 			continue;
 		}
 
-		ret = set_memory_decrypted((unsigned long)page_address(page),
-					   1U << order);
-		if (ret) {
-			/*
-			 * set_memory_decrypted() failed; the page state is
-			 * unknown so it must be leaked rather than freed.
-			 */
-			goto err;
-		}
-
+		page = virt_to_page(chunk);
 		chunks[chunk_cnt++] = page;
 
 		for (i = 0; i < (1U << order); i++)
@@ -748,8 +732,6 @@ void *vmbus_alloc_buffer(struct vmbus_channel *channel,
 	if (!addr)
 		goto err;
 
-	memset(addr, 0, nr_pages << PAGE_SHIFT);
-
 	kvfree(pages);
 	*chunks_out = chunks;
 	*chunk_cnt_out = chunk_cnt;
-- 
2.43.0

