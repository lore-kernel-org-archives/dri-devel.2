Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B43606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=c512UWer
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3CF8E10FC8A;
	Tue,  8 Dec 2026 15:44:59 +0000 (UTC)
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com
 [45.254.49.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C63A210E059
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 13:29:25 +0000 (UTC)
Received: from localhost.localdomain (unknown [120.234.36.158])
 by smtp.qiye.163.com (Hmail) with ESMTP id 702b44683;
 Tue, 8 Dec 2026 21:29:22 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Johan Hovold <johan@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH v2 4/4] misc: fastrpc: validate VMA and bounds for mapped
 invoke args
Date: Tue,  8 Dec 2026 21:29:07 +0800
Message-ID: <20261208132907.25686-5-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208132907.25686-1-hujt25@mail2.sysu.edu.cn>
References: <20261208132907.25686-1-hujt25@mail2.sysu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa255d8362b03a1kunmcb9b92161176
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSh1PVkwZSUMaShhJTBoZTVYeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUtVSUhPVUhNVUpOQ1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
 Y+
DKIM-Signature: a=rsa-sha256;
 b=c512UWerE72jgBzERFJdtFCZRNAn/gd+tuaiywjuyINGO+s7aW6IO3Hdu2iqqsPogRmMHyyDbeqKTqJ5R3c4UNOMy6HaLNBgmnPgpOkIHUv6XQrhSLiFi1JJ2ef1PhAHWnRn4xMf4urzgW8GggVgBR400sIqD4dIDlL+WkzLgzw=;
 s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1; 
 bh=witUu2Yy7OrMurfKRPmI/4WKrAn71CllC4nITRo62yc=;
 h=date:mime-version:subject:message-id:from;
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In fastrpc_get_args(), mapped (dma-buf-backed) invoke arguments add
(ctx->args[i].ptr & PAGE_MASK) - vma->vm_start to
ctx->maps[i]->dma_addr whenever vma_lookup() finds any VMA containing
ctx->args[i].ptr.

vma_lookup() does not reject anonymous VMAs, nor does it check that the
derived offset plus length stays within the VMA and ctx->maps[i]->size.
A caller can allocate a small dma-buf, map an unrelated large VMA, and
pass a pointer deep inside that VMA to add an arbitrary offset to the
DSP IOVA, causing out-of-bounds DMA or SMMU context faults. Furthermore,
ctx->args[i].ptr + len - 1 is not checked for u64 overflow, and cached
lookups via fastrpc_map_lookup() do not re-check len against
ctx->maps[i]->size.

Verify that ptr + len - 1 does not overflow, require non-zero pointers
to lie within a file-backed VMA without crossing vma->vm_end, and bound
both the byte offset and length against ctx->maps[i]->size. Keep the
existing vm_start-relative offset without relying on vma->vm_pgoff or
requiring vma->vm_file == dmabuf->file so DRM PRIME exporters and
MAP_PRIVATE mappings remain unaffected.

Fixes: c68cfb718c8f ("misc: fastrpc: Add support for context Invoke method")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
Changes in v2:
- Drop vma->vm_pgoff handling to avoid breaking DRM PRIME fake VMA
  offsets (drm_gem_prime_mmap()) and MAP_PRIVATE remap_pfn_range()
  mappings where vm_pgoff stores the physical PFN.
- Check !vma->vm_file instead of vma->vm_file != ctx->maps[i]->buf->file
  so dma-buf exporters that replace vma->vm_file continue to work.
- Compute pg_start/pg_end directly via >> PAGE_SHIFT.

 drivers/misc/fastrpc.c | 41 +++++++++++++++++++++++++++++++----------
 1 file changed, 31 insertions(+), 10 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 20e005e..d2ff673 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -1172,20 +1172,41 @@ static int fastrpc_get_args(u32 kernel, struct fastrpc_invoke_ctx *ctx)
 
 		if (ctx->maps[i]) {
 			struct vm_area_struct *vma = NULL;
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
+				mmap_read_lock(current->mm);
+				vma = vma_lookup(current->mm, ctx->args[i].ptr);
+				if (!vma || !vma->vm_file ||
+				    end >= vma->vm_end) {
+					mmap_read_unlock(current->mm);
+					err = -EINVAL;
+					goto bail;
+				}
+				offset = ctx->args[i].ptr - vma->vm_start;
+				page_offset = (ctx->args[i].ptr & PAGE_MASK) -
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

