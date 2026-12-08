Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F25606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:47:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=RTduQNnN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E509710FC5A;
	Tue,  8 Dec 2026 15:44:50 +0000 (UTC)
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com
 [45.254.49.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 920AB10FA9E
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 13:29:19 +0000 (UTC)
Received: from localhost.localdomain (unknown [120.234.36.158])
 by smtp.qiye.163.com (Hmail) with ESMTP id 702b435c4;
 Tue, 8 Dec 2026 21:29:14 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Johan Hovold <johan@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH v2 0/4] misc: fastrpc: fix allocation, overflow, overlap,
 and VMA bounds bugs
Date: Tue,  8 Dec 2026 21:29:03 +0800
Message-ID: <20261208132907.25686-1-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa255d8168b03a1kunmcb9b92161154
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSEhKVkMdSUJJHR5DTh9LGFYeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUtVSUhPVUhNVUpOQ1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
 Y+
DKIM-Signature: a=rsa-sha256;
 b=RTduQNnNrgim+/rX9PM2crHKhyrDIuYUWQaUOnhpcGxYn/Bvam4zMqV/BujSDMpWqbEuNIXDgyEQv4Rq6Y119Sx1Fz9bB+pTNa2hC7dwaXSTnwAAjMt80xSOKQ3bQs8UdqQrLQa7POzc/WxWS1A721YnNJM3CxWZwDJ5TtSv97w=;
 s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1; 
 bh=d1bg+rKKxZ+XFlI7C42E2ZU3TjGH5Lw4XLC3NttQQGk=;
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes four input validation and memory safety bugs in
drivers/misc/fastrpc.c affecting FASTRPC_IOCTL_MMAP,
FASTRPC_IOCTL_ALLOC_DMA_BUFF, and FASTRPC_IOCTL_INVOKE:

1. Reject zero-size and PAGE_ALIGN()-overflowing buffer allocations in
   __fastrpc_buf_alloc(), preventing a deterministic NULL pointer
   dereference (ZERO_SIZE_PTR) in sg_alloc_append_table_from_pages()
   on IOMMU-backed devices.
2. Prevent 64-bit integer overflow in fastrpc_get_buff_overlaps() and
   fastrpc_get_payload_size(), reject pkt_size < metalen, widen mlen,
   and fix the silent err=0 return on rlen < mlen, preventing
   undersized payload allocations and out-of-bounds copies.
3. Exclude dma-buf-backed ("mapped") arguments from inline overlap
   offset calculation in fastrpc_get_buff_overlaps(), and bound inline
   copy spans in fastrpc_get_args() and fastrpc_put_args(), preventing
   out-of-bounds kernel writes/reads when mapped and inline arguments
   overlap in user virtual address space.
4. Validate VMA and bounds for mapped invoke arguments in
   fastrpc_get_args() (ptr + len - 1 overflow, file-backed VMA bounds,
   and offset + len <= ctx->maps[i]->size), preventing arbitrary DSP
   IOVA offsets derived from unrelated VMAs.

All four patches are independent logical fixes targeting
drivers/misc/fastrpc.c, ordered to apply cleanly without context
conflicts, and each is suitable for stable backporting.

Changes in v2 (addressing Sashiko AI review feedback):
- Patch 1-2: no changes.
- Patch 3: fix Fixes tag to cite 25e8dfb83cda ("misc: fastrpc: take into
  account of overlapping buffers"), and compare rpra[i].buf.pv as u64 in
  fastrpc_put_args() before casting on 32-bit builds.
- Patch 4: drop vma->vm_pgoff handling (which broke DRM PRIME fake VMA
  offsets and MAP_PRIVATE remap_pfn_range PFN-in-vm_pgoff mappings),
  relax vma->vm_file equality check to !vma->vm_file so exporters that
  replace vma->vm_file remain supported, and avoid 32-bit PAGE_MASK
  truncation in pg_start/pg_end.

v1: https://lore.kernel.org/linux-arm-msm/20261208101641.11732-1-hujt25@mail2.sysu.edu.cn/

Juntao Hu (4):
  misc: fastrpc: reject zero-size and PAGE_ALIGN-overflow buffer
    allocations
  misc: fastrpc: prevent 64-bit overflow in fastrpc_get_payload_size()
  misc: fastrpc: exclude mapped buffers from inline overlap calculation
  misc: fastrpc: validate VMA and bounds for mapped invoke args

 drivers/misc/fastrpc.c | 134 ++++++++++++++++++++++++++++++++++-------
 1 file changed, 111 insertions(+), 23 deletions(-)

-- 
2.34.1

