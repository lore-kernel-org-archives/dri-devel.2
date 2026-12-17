Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E9BA606A320
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 03:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYusRQPR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B339E10E013;
	Thu, 17 Dec 2026 03:38:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A617110E013
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 03:37:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A3CD561EEB;
 Thu, 17 Dec 2026 03:37:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797478673;
 b=tyaWa4ifuEhtkn73bgrzVffmMXpTFQE/NRNkGYc7A2lgkx76RHdp64LeEFq3rfAy1si+
 k9dDVUGz+aNvHWDDg2wk7Us5fqK7Fu8JAENuNgsHoCh2xkDzMtvIuGtjklnFf31PXi0fc
 5rOh5MIQuMSSCZ9w/7n7bSFTziKvsVblqPm1+qi3HIpOlZD/+UDCVUoL3pZZzjGJELWWu
 PtgReTuSPK5dawuXmnlHM/p+cqkW1Zsvnf1pppFkjpCtaHdHIb5Yvd5JYy1nYD5fB/m2V
 UsMXk7nR0PU2kxIDP2lPs7FMsLi/h4K2W1jQheWdde2DZaFaEXXeOybAKbWShdb7XGg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797478673;
 h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=rJ6W27nHxzCY8M4ZT0unyiZnEhy8Ds2S5FDOZmUv1RM=;
 b=IlsVNA4HQLgpNRqLIeu0eePYb+5y+/8JQQA2HnADqgZaioo0IczBcyH675jv8HVqrZoo
 Vjb26+eUuH1SDnWfq+6MwXIVu5L3vnQ3+PBS+ap8H53Jk8k+L+iIJi+Yw2aZSTZAIJH3j
 gdWsRhH2pPK/W4XG5qeFWoDchUKINBlrHjG6M8Nb1HdUh7B2xx6l8BitZkde5U7ImUCQb
 A/qPpDcAduftXsIHFQ9DmfLKPNP6FKyodbDH1dyTO3W1GlOz8P8esFy1Nek45VKUK8R3n
 kc/8qrDl7VnN5guoBXU9cQOTTEjyjnY+d+ie3pacwBTu21TKpmL6NjV7w11rA8jc+qQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id D059C1F0156A;
 Thu, 17 Dec 2026 03:37:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797478673;
 bh=rJ6W27nHxzCY8M4ZT0unyiZnEhy8Ds2S5FDOZmUv1RM=;
 h=From:To:Cc:Subject:Date:Reply-To;
 b=XYusRQPRGSXe2GXTIiojV+OpEYmNheIs6//j5vxp5NDxzlUVRHsrqspm6foPmsuyT
 ohztCc05secjMxB+ZOxeTJGxkcIJGvzsST40OGAv2aKhzz3sZcKqqTqicPgNiYWGCJ
 aYCxPm/RMYh+rqPMr2gjMqazTg7WwILuksuFFOpZIkeaHQ8lK7+yo3eKUwCdwiZi/T
 WkwpsjD64i0x3cIzn5tCLw7wFFvysTT4tVWBp84F1/5mR25Lfk9YaxwwMO0WsOZRok
 33mY0lIOaoCOhBdfSx1ps6NiuIQFpCWU0Bv6youYWC7E9NsSCPENeHASTnY5Nev/bw
 fRkk4os94A3SQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 609E754A0C;
 Thu, 17 Dec 2026 03:37:52 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>
Cc: Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, dri-devel@lists.freedesktop.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v2] dma-buf/udmabuf: serialize sg_table init and map
 bidirectionally
Date: Thu, 17 Dec 2026 11:37:51 +0800
Message-ID: <20261217033751.512-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797478671; l=5622;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=JTPFDSCpRW1McqVUHg/I3TFGUjg4tPK58phk+BHtTmE=;
 b=zyOl/ikwxvYNSQ8elzXyJx8wRdlLNG6BeXn6ntU84P1DwpARXImNfPREjpwQc/1N8U98QJpzW
 AX4CPLlnUOgDUmfTv+0aNJ6mEw7bQ1ES1IfFFYF/64yAVOOv85n4hPX
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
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
Reply-To: luob87709@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bin Luo <luob87709@gmail.com>

dma_buf_begin_cpu_access() and dma_buf_end_cpu_access() invoke the
exporter's .begin_cpu_access() and .end_cpu_access() callbacks without
holding any lock.  In udmabuf, begin_cpu_udmabuf() lazily allocates and
DMA-maps ubuf->sg without synchronization, causing three issues:

1. Concurrent DMA_BUF_IOCTL_SYNC (DMA_BUF_SYNC_START) calls on a fresh
   udmabuf race on `if (!ubuf->sg)` and concurrently call get_sg_table().
   The overlapping writes to ubuf->sg leak both the displaced sg_table
   allocations and their active DMA mappings, and trigger overlapping
   cacheline warnings under CONFIG_DMA_API_DEBUG=y:

   DMA-API: exceeded 7 overlapping mappings of cacheline 0x000000000028a0c0
   WARNING: kernel/dma/debug.c:465 at add_dma_entry+0x312/0x3d0
    debug_dma_map_sg+0x51b/0xcb0
    dma_map_sgtable+0x6a/0xe0
    get_sg_table.isra.0+0xcc/0x150
    begin_cpu_udmabuf+0x161/0x230

2. Assigning `ubuf->sg = get_sg_table(...)` before checking IS_ERR()
   transiently exposes an ERR_PTR() in ubuf->sg to concurrent
   begin_cpu_udmabuf() and end_cpu_udmabuf() callers.

3. Mapping the cached buffer-wide ubuf->sg with the first caller's
   unidirectional direction (e.g., DMA_FROM_DEVICE) triggers a DMA-API
   direction-mismatch warning as soon as a subsequent sync uses a
   different direction (e.g., DMA_TO_DEVICE or DMA_BIDIRECTIONAL):

   DMA-API: misc udmabuf: device driver syncs DMA memory with different
   direction [mapped with DMA_FROM_DEVICE] [synced with DMA_BIDIRECTIONAL]
   WARNING: kernel/dma/debug.c:1183 at check_sync+0xd7b/0x1bd0
    end_cpu_udmabuf+0x13e/0x1a0

Because ubuf->sg is write-once (allocated once in begin_cpu_udmabuf() and
freed only in release_udmabuf()), use smp_load_acquire() on the fast path
in both begin_cpu_udmabuf() and end_cpu_udmabuf(), and take a per-buffer
mutex only on the one-time NULL initialization path in begin_cpu_udmabuf(),
publishing the mapped table via smp_store_release() only after
get_sg_table() succeeds.  Map and unmap the cached ubuf->sg with
DMA_BIDIRECTIONAL (keeping DMA_ATTR_SKIP_CPU_SYNC in get_sg_table() so
each sync still performs only the caller-requested direction).

Fixes: 284562e1f348 ("udmabuf: implement begin_cpu_access/end_cpu_access hooks")
Fixes: fb7b1a0ab25a ("udmabuf: fix DMA direction mismatch in release_udmabuf()")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
Changes in v2:
- Use lock-free smp_load_acquire()/smp_store_release() on the steady-state
  fast path of begin_cpu_udmabuf() and end_cpu_udmabuf() so ubuf->lock is
  only acquired during one-time ubuf->sg initialization (suggested by Sashiko).
- Re-tested with W=1, checkpatch --strict, and 500-iteration concurrent KVM
  regression with CONFIG_DMA_API_DEBUG=y (delta=0, BAD_COUNT=0).

 drivers/dma-buf/udmabuf.c | 41 +++++++++++++++++++++++++--------------
 1 file changed, 26 insertions(+), 15 deletions(-)

diff --git a/drivers/dma-buf/udmabuf.c b/drivers/dma-buf/udmabuf.c
index df6dd00..544a7f9 100644
--- a/drivers/dma-buf/udmabuf.c
+++ b/drivers/dma-buf/udmabuf.c
@@ -9,6 +9,7 @@
 #include <linux/memfd.h>
 #include <linux/miscdevice.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/shmem_fs.h>
 #include <linux/hugetlb.h>
 #include <linux/slab.h>
@@ -39,8 +40,8 @@ struct udmabuf {
 	pgoff_t nr_pinned;
 	struct folio **pinned_folios;
 
+	struct mutex lock; /* protects one-time sg initialization */
 	struct sg_table *sg;
-	enum dma_data_direction sg_dir;
 	struct miscdevice *device;
 };
 
@@ -213,7 +214,7 @@ static void release_udmabuf(struct dma_buf *buf)
 	struct device *dev = ubuf->device->this_device;
 
 	if (ubuf->sg)
-		put_sg_table(dev, ubuf->sg, ubuf->sg_dir);
+		put_sg_table(dev, ubuf->sg, DMA_BIDIRECTIONAL);
 
 	deinit_udmabuf(ubuf);
 	kfree(ubuf);
@@ -224,21 +225,26 @@ static int begin_cpu_udmabuf(struct dma_buf *buf,
 {
 	struct udmabuf *ubuf = buf->priv;
 	struct device *dev = ubuf->device->this_device;
+	struct sg_table *sg;
 
-	if (!ubuf->sg) {
-		ubuf->sg = get_sg_table(dev, buf, direction);
-		if (IS_ERR(ubuf->sg)) {
-			int ret;
-
-			ret = PTR_ERR(ubuf->sg);
-			ubuf->sg = NULL;
-			return ret;
-		} else {
-			ubuf->sg_dir = direction;
+	/* Pairs with smp_store_release() below */
+	sg = smp_load_acquire(&ubuf->sg);
+	if (!sg) {
+		mutex_lock(&ubuf->lock);
+		sg = ubuf->sg;
+		if (!sg) {
+			sg = get_sg_table(dev, buf, DMA_BIDIRECTIONAL);
+			if (IS_ERR(sg)) {
+				mutex_unlock(&ubuf->lock);
+				return PTR_ERR(sg);
+			}
+			/* Publish mapped sg_table before lockless readers see it */
+			smp_store_release(&ubuf->sg, sg);
 		}
+		mutex_unlock(&ubuf->lock);
 	}
 
-	dma_sync_sgtable_for_cpu(dev, ubuf->sg, direction);
+	dma_sync_sgtable_for_cpu(dev, sg, direction);
 	return 0;
 }
 
@@ -247,11 +253,14 @@ static int end_cpu_udmabuf(struct dma_buf *buf,
 {
 	struct udmabuf *ubuf = buf->priv;
 	struct device *dev = ubuf->device->this_device;
+	struct sg_table *sg;
 
-	if (!ubuf->sg)
+	/* Pairs with smp_store_release() in begin_cpu_udmabuf() */
+	sg = smp_load_acquire(&ubuf->sg);
+	if (!sg)
 		return -EINVAL;
 
-	dma_sync_sgtable_for_device(dev, ubuf->sg, direction);
+	dma_sync_sgtable_for_device(dev, sg, direction);
 	return 0;
 }
 
@@ -363,6 +372,8 @@ static long udmabuf_create(struct miscdevice *device,
 	if (!ubuf)
 		return -ENOMEM;
 
+	mutex_init(&ubuf->lock);
+
 	pglimit = ((u64)size_limit_mb * 1024 * 1024) >> PAGE_SHIFT;
 	for (i = 0; i < head->count; i++) {
 		pgoff_t subpgcnt;
-- 
2.43.0



