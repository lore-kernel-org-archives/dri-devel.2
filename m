Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4452960A2638
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:49:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=ZfVgBu5I
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A2B72113326;
	Thu, 17 Dec 2026 18:49:31 +0000 (UTC)
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com
 [45.254.49.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F7C9113326
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:49:22 +0000 (UTC)
Received: from localhost.localdomain (unknown [121.15.210.154])
 by smtp.qiye.163.com (Hmail) with ESMTP id 715572bba;
 Fri, 18 Dec 2026 02:49:19 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Johan Hovold <johan@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH v3 4/4] misc: fastrpc: validate VMA and bounds for mapped
 invoke args
Date: Fri, 18 Dec 2026 02:49:16 +0800
Message-ID: <20261217184916.26987-5-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217184916.26987-1-hujt25@mail2.sysu.edu.cn>
References: <20261217184916.26987-1-hujt25@mail2.sysu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa285565e5903a1kunm278146ac9e0e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDQk4YVkxCQxgZH01JTkhMTFYeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlPS0hVSktJQk
 NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
 b=ZfVgBu5IwITsaKFMnknQo9nmFpkpom9/g2zbsf4Sayg+KvZT47Ef/6kEDe9wSq+p3+i7F0LKufNSvKnYvsEmi5HwvU52ovCmYvcA9vLUjUPQ9WpvblgzkiIVozRKsJyw4vOJ90/W285z6FNNt7XD85mRI0wn4XuRBlxFjPDV87g=;
 s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1; 
 bh=QIe9r5Vf7GIj54KG3i5OmjIbhmKZElXIY55hEASEPEo=;
 h=date:mime-version:subject:message-id:from;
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In fastrpc_get_args(), mapped (dma-buf-backed) invoke arguments add
(ctx->args[i].ptr & PAGE_MASK) - vma->vm_start to
ctx->maps[i]->dma_addr whenever vma_lookup() finds a VMA containing
ctx->args[i].ptr, without verifying that the derived offset and length
stay within the VMA or ctx->maps[i]->size.

A caller can allocate a small dma-buf, map an unrelated larger VMA, and
pass a pointer deep inside that VMA to add an arbitrary offset to the
DSP IOVA, causing out-of-bounds DMA or SMMU context faults. Furthermore,
ctx->args[i].ptr + len - 1 is not checked for u64 overflow, masking
with PAGE_MASK truncates high bits on 32-bit builds, and cached lookups
via fastrpc_map_lookup() do not re-check len against ctx->maps[i]->size.

Verify that ptr + len - 1 does not overflow, require non-zero pointers
to lie within a VMA without crossing vma->vm_end, compute the
page-aligned offset with round_down(), and bound both the byte offset
and length against ctx->maps[i]->size. Keep allowing anonymous VMAs so
FASTRPC_MAP_FD_NOMAP callers that pass sub-buffer offsets via an
anonymous VMA continue to work while remaining strictly bounded within
ctx->maps[i]->size.

Fixes: c68cfb718c8f ("misc: fastrpc: Add support for context Invoke method")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
Changes in v3 (addressing Sashiko AI review feedback):
- Drop the !vma->vm_file check so userspace callers using
  FASTRPC_MAP_FD_NOMAP with an anonymous VMA to encode sub-buffer
  offsets are not broken, while keeping full overflow, vma->vm_end,
  and ctx->maps[i]->size bounds enforcement.
- Use round_down(ctx->args[i].ptr, PAGE_SIZE) instead of PAGE_MASK
  when computing page_offset for 32-bit cleanliness.

Changes in v2:
- Drop vma->vm_pgoff handling to avoid breaking DRM PRIME fake VMA
  offsets (drm_gem_prime_mmap()) and MAP_PRIVATE remap_pfn_range()
  mappings where vm_pgoff stores the physical PFN.
- Compute pg_start/pg_end directly via >> PAGE_SHIFT.

 drivers/misc/fastrpc.c | 44 +++++++++++++++++++++++++++++++-----------
 1 file changed, 33 insertions(+), 11 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 52472e61d..8b27ccd65 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -1254,21 +1254,43 @@ static int fastrpc_get_args(u32 kernel, struct fastrpc_invoke_ctx *ctx)
 			continue;
 
 		if (ctx->maps[i]) {
-			struct vm_area_struct *vma = NULL;
+			u64 end, offset = 0, page_offset = 0;
 
-			rpra[i].buf.pv = (u64) ctx->args[i].ptr;
+			if (check_add_overflow(ctx->args[i].ptr, len - 1, &end)) {
+				err = -EINVAL;
+				goto bail;
+			}
+
+			rpra[i].buf.pv = (u64)ctx->args[i].ptr;
 			pages[i].addr = ctx->maps[i]->dma_addr;
 
-			mmap_read_lock(current->mm);
-			vma = vma_lookup(current->mm, ctx->args[i].ptr);
-			if (vma)
-				pages[i].addr += (ctx->args[i].ptr & PAGE_MASK) -
-						 vma->vm_start;
-			mmap_read_unlock(current->mm);
+			if (ctx->args[i].ptr) {
+				struct vm_area_struct *vma;
+
+				mmap_read_lock(current->mm);
+				vma = vma_lookup(current->mm, ctx->args[i].ptr);
+				if (!vma || end >= vma->vm_end) {
+					mmap_read_unlock(current->mm);
+					err = -EINVAL;
+					goto bail;
+				}
+				offset = ctx->args[i].ptr - vma->vm_start;
+				page_offset = round_down(ctx->args[i].ptr,
+							 PAGE_SIZE) -
+					      vma->vm_start;
+				mmap_read_unlock(current->mm);
+			}
+
+			if (offset > ctx->maps[i]->size ||
+			    len > ctx->maps[i]->size - offset) {
+				err = -EINVAL;
+				goto bail;
+			}
+
+			pages[i].addr += page_offset;
 
-			pg_start = (ctx->args[i].ptr & PAGE_MASK) >> PAGE_SHIFT;
-			pg_end = ((ctx->args[i].ptr + len - 1) & PAGE_MASK) >>
-				  PAGE_SHIFT;
+			pg_start = ctx->args[i].ptr >> PAGE_SHIFT;
+			pg_end = end >> PAGE_SHIFT;
 			pages[i].size = (pg_end - pg_start + 1) * PAGE_SIZE;
 
 		} else {
-- 
2.34.1

