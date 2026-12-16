Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50BA3606A329
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:31:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIg3lXga
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B894211252D;
	Wed, 16 Dec 2026 08:30:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F3AA711252D
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:30:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AE06343973;
 Wed, 16 Dec 2026 08:30:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797409853;
 b=MSWauF6hghSZLkg4PDysED0u3CRFjOCo1i20r/ovV3EFO0S3oQmEZKpzzvWIxHwpzuw/
 OLW8V2s0lnxNcciADylT3G2Cf7OE/o244mEsplL/kBdDA+ve2198aIUgfHsGZM8miPaoc
 SUfmd6Lrn2bG1AhY4AsYBN0m3uaZwP/ALH8qUfxQMWa2LVBRIuIDGVVO8x9JUZGqvGBMl
 Zyy8B+HaRcbH/aHnZDqw5qApfXG4YZXgJ+4xjCD23NFqxSZuwi7j0rdSWmLUHdJxtft53
 /8u9IKEQLZUzYzcOMXrXvlYwEIOr0ok/nx2PE3HcrRyknIPXS9ykR+/rnkvP3OkLKhg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797409853;
 h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=DEtJBY2MAUBPpYEZIhQpJSeDFj8W2YKRBLFVxViHK68=;
 b=G+RiHKK3vkScaO3W6/6Cvc+E2u5lprdh46CTxqTE/RF46LVIxFnA+iWcI93U75lo01a7
 w4APzRBEM+qz+0Przl4L2lZ40fU+uZ+B56mZnFjqzfUsysGuuNMMFXysZNUVYBzII2AZW
 b3Gd2yk6zg1Ai4GbTOXA7Z/6T04OcXX8q+3oaiDl6xn8e93qZCvh+sWl8j73ZYgVnVZLL
 mKGPpCW+PSFEBMMyn+l2IQL+aLh9DKTGIkHktMJJa/3yrdiSYl4KefhnDR8z2LtabRZ0/
 OFbg5O2UMK291xbnfs3NiQCs/TQU2ItTlWw9Z1xV30IBuG2NYnYeI66S0Jbpq/hTjxA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 005B21F01565;
 Wed, 16 Dec 2026 08:30:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797409853;
 bh=DEtJBY2MAUBPpYEZIhQpJSeDFj8W2YKRBLFVxViHK68=;
 h=From:To:Cc:Subject:Date:Reply-To;
 b=cIg3lXgad9frcjkHdNjYUWCqYxUZ97w7LYrfbMKC3uYoywAzDaqotC8Bjroj9SKgr
 xx/BGTsbiROzdubfnxxyrK2hC7RsdubdBxNdziigCjVBMckJxXIBp8HlfHtg/oE6E4
 d+E+HZLvxdxBC8BEaFq2B+b8Z+FTN6SjWfaebpaHzv8CwX0o/hrnAKv6vrodUPLRHd
 qoLBN4H28+lX1x2EKUbG/8mU66L2PiJx/6hU5+r1MyZcGufuL8PMWD1DQv40JMvzey
 aEh7biijLbOq2MrN6py3GCNeIuxCwbaBX6C0+86wTqitT4AnQUs2Xn/SreksJFnxhC
 lH4oUPd+trLQA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 5348E5457D;
 Wed, 16 Dec 2026 08:30:52 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>
Cc: Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, dri-devel@lists.freedesktop.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] dma-buf/udmabuf: serialize CPU sync and map sg_table
 bidirectionally
Date: Wed, 16 Dec 2026 16:30:51 +0800
Message-ID: <20261216083051.377-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797409851; l=4865;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=+qKWuak7H0SxkQo6OzrqCjP6Mcf50f39dXIdSxX0MDk=;
 b=2fSGTSFNd98nNnVDRHsbbn51FnVpJUa+Qhz6DwB9LC+Dzprm7C1l2mgOzGAePgeHBpJHbDCX/
 bf/pBxhxBGDDfsA0Ud6mgda1l9XbjL+oIN1q8m8efBMdDKTTk2ydo82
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Protect ubuf->sg initialization and sync operations in begin_cpu_udmabuf()
and end_cpu_udmabuf() with a per-buffer mutex, assign ubuf->sg only after
get_sg_table() succeeds, and map/unmap the cached ubuf->sg with
DMA_BIDIRECTIONAL (keeping DMA_ATTR_SKIP_CPU_SYNC in get_sg_table() so
each sync still performs only the caller-requested direction).

Fixes: 284562e1f348 ("udmabuf: implement begin_cpu_access/end_cpu_access hooks")
Fixes: fb7b1a0ab25a ("udmabuf: fix DMA direction mismatch in release_udmabuf()")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/dma-buf/udmabuf.c | 45 ++++++++++++++++++++++++++-------------
 1 file changed, 30 insertions(+), 15 deletions(-)

diff --git a/drivers/dma-buf/udmabuf.c b/drivers/dma-buf/udmabuf.c
index df6dd00..09897ac 100644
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
 
+	struct mutex lock; /* protects sg allocation and CPU sync */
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
@@ -224,22 +225,26 @@ static int begin_cpu_udmabuf(struct dma_buf *buf,
 {
 	struct udmabuf *ubuf = buf->priv;
 	struct device *dev = ubuf->device->this_device;
+	int ret = 0;
+
+	mutex_lock(&ubuf->lock);
 
 	if (!ubuf->sg) {
-		ubuf->sg = get_sg_table(dev, buf, direction);
-		if (IS_ERR(ubuf->sg)) {
-			int ret;
-
-			ret = PTR_ERR(ubuf->sg);
-			ubuf->sg = NULL;
-			return ret;
-		} else {
-			ubuf->sg_dir = direction;
+		struct sg_table *sg;
+
+		sg = get_sg_table(dev, buf, DMA_BIDIRECTIONAL);
+		if (IS_ERR(sg)) {
+			ret = PTR_ERR(sg);
+			goto out_unlock;
 		}
+		ubuf->sg = sg;
 	}
 
 	dma_sync_sgtable_for_cpu(dev, ubuf->sg, direction);
-	return 0;
+
+out_unlock:
+	mutex_unlock(&ubuf->lock);
+	return ret;
 }
 
 static int end_cpu_udmabuf(struct dma_buf *buf,
@@ -247,12 +252,20 @@ static int end_cpu_udmabuf(struct dma_buf *buf,
 {
 	struct udmabuf *ubuf = buf->priv;
 	struct device *dev = ubuf->device->this_device;
+	int ret = 0;
 
-	if (!ubuf->sg)
-		return -EINVAL;
+	mutex_lock(&ubuf->lock);
+
+	if (!ubuf->sg) {
+		ret = -EINVAL;
+		goto out_unlock;
+	}
 
 	dma_sync_sgtable_for_device(dev, ubuf->sg, direction);
-	return 0;
+
+out_unlock:
+	mutex_unlock(&ubuf->lock);
+	return ret;
 }
 
 static const struct dma_buf_ops udmabuf_ops = {
@@ -363,6 +376,8 @@ static long udmabuf_create(struct miscdevice *device,
 	if (!ubuf)
 		return -ENOMEM;
 
+	mutex_init(&ubuf->lock);
+
 	pglimit = ((u64)size_limit_mb * 1024 * 1024) >> PAGE_SHIFT;
 	for (i = 0; i < head->count; i++) {
 		pgoff_t subpgcnt;
-- 
2.43.0



