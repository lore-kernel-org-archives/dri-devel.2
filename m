Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 922B660A2601
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=2NHHVNdF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D0EB9113335;
	Thu, 17 Dec 2026 18:50:04 +0000 (UTC)
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com
 [101.71.155.101])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F092113323
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:49:21 +0000 (UTC)
Received: from localhost.localdomain (unknown [121.15.210.154])
 by smtp.qiye.163.com (Hmail) with ESMTP id 715571d1b;
 Fri, 18 Dec 2026 02:49:17 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Johan Hovold <johan@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH v3 0/4] misc: fastrpc: fix allocation, overflow, overlap,
 and VMA bounds bugs
Date: Fri, 18 Dec 2026 02:49:12 +0800
Message-ID: <20261217184916.26987-1-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2855655bb03a1kunm278146ac9e0a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSxlKVkkdT0tLSUwfSExOQlYeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlPS0hVSktJQk
 NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
 b=2NHHVNdFKZgWowKcM2xrjr+oVxhq7tGFd2tM5jJVw1/jwuoK5fgXDQLlop4N7JBr0lBLNE0h6TR/wLv6D2LsdcREFf1lk7o2vNb2fI+RkLqU7f+fZgomelyk21/UvfnfzouqvdHMFVQ/Fk2x4+lLRX40NfEvpXVhJks/TaI7EVE=;
 s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1; 
 bh=wijqTomqyXdgOi3UYbVaTBWwr99oMc7EMnCeVgtjxO0=;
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
   fastrpc_get_args() (ptr + len - 1 overflow, vma->vm_end bounds,
   and offset + len <= ctx->maps[i]->size), preventing arbitrary DSP
   IOVA offsets derived from unrelated VMAs.

All four patches are rebased onto linux-next (next-20261216), ordered
to apply cleanly without context conflicts, build cleanly with W=1 on
both arm64 and arm32 after every patch, and are suitable for stable
backporting.

Changes in v3 (addressing Sashiko AI review feedback and linux-next rebase):
- Patch 1: rebased onto next-20261216, no functional changes.
- Patch 2: rebased onto next-20261216 and free ctx->args on
  fastrpc_get_buff_overlaps() error in fastrpc_context_alloc().
- Patch 3: use READ_ONCE() on rpra[i].buf.pv and rpra[i].buf.len in
  fastrpc_put_args() to prevent compiler reloads against DSP-writable
  DMA memory, exclude the metadata header from buf_start by adding
  fastrpc_get_meta_size(ctx), bound len by ctx->args[i].length, and
  skip zero-length inline arguments in fastrpc_get_payload_size().
- Patch 4: drop the !vma->vm_file check so FASTRPC_MAP_FD_NOMAP users
  passing sub-buffer offsets via anonymous VMAs are not broken, and use
  round_down() instead of PAGE_MASK for 32-bit cleanliness.

Changes in v2:
- Patch 1-2: no changes.
- Patch 3: fix Fixes tag to cite 25e8dfb83cda ("misc: fastrpc: take into
  account of overlapping buffers"), and compare rpra[i].buf.pv as u64 in
  fastrpc_put_args() before casting on 32-bit builds.
- Patch 4: drop vma->vm_pgoff handling, relax vma->vm_file equality
  check, and avoid 32-bit PAGE_MASK truncation in pg_start/pg_end.

v2: https://lore.kernel.org/linux-arm-msm/20261208132907.25686-1-hujt25@mail2.sysu.edu.cn/
v1: https://lore.kernel.org/linux-arm-msm/20261208101641.11732-1-hujt25@mail2.sysu.edu.cn/

Juntao Hu (4):
  misc: fastrpc: reject zero-size and PAGE_ALIGN-overflow buffer
    allocations
  misc: fastrpc: prevent 64-bit overflow in fastrpc_get_payload_size()
  misc: fastrpc: exclude mapped buffers from inline overlap calculation
  misc: fastrpc: validate VMA and bounds for mapped invoke args

 drivers/misc/fastrpc.c | 146 +++++++++++++++++++++++++++++++++--------
 1 file changed, 120 insertions(+), 26 deletions(-)

-- 
2.34.1

