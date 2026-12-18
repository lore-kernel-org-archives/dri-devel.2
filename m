Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF914606A32C
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 06:25:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mKi3Ouj5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 22B0710EA6B;
	Fri, 18 Dec 2026 06:25:30 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 00F9310EA6B
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 06:25:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7EBC2403D5;
 Fri, 18 Dec 2026 06:25:23 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797575123;
 b=dga8mc1ZuoXml8+UoDn34SZRiAusQFdo8VvDpNX314qp7iLRPQN1HXMcshu8VDIVglWu
 pk0hoSjcqNs0aipXJA6Ax2akH5VyzxMRSLekvRs7tfR00EQWsrcJhO8Rrj+iGwR74hjJX
 DCTRIur+6lY2AARiPCnpYNkv4iWZB+YjoAdUQ8OBANIvGMZJfs5FB1dN/ftD6YqKLXwpa
 RIR+f2ExgS6xD5eNwyD1aTTxYniPhiHFw+/SaBq3XOZ0LHiBcwv7JW1AYhR1o7COeDTv+
 OWoR/ScJLuXKNQUUxjux5CpBYHCWV7WMmtfvdHTLKRqzm6bvQ1LzQ5LefCw1cBgUGNA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797575123;
 h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=4uPexbdd/7DjpeODlyqpOhHqn3ZRKUNvW7K3dW6dzpA=;
 b=V2hvOGAkdnj7Hvs3Z2jCvjJa85RWahjgqt2ZyLdNsylCSglRUUNqwNbfu4bL29bzEmyu
 YSCQQX2FOzrxzTs04AGGzjFeyNb6CrvqAFUd15WpSobevchM6oOORRu3P9rPoCV7Dtd5d
 /KH/qXPOZZQhZWuLrPB5dA42eGGGLYaHYooTmtGfSqi32cDEldE1bwoStk8rzOSRKW7IX
 uW2WKzbDQXie34ZTR2+RHUBrdYFvReHCSQjzVdijHzOLi7/S98rp0MXD0mpf9hs1L7oJQ
 mEnOdXR4SOMAATdDkkGh6ztWm/6kmBGZMob899zuyWMG0C3MVugJ9rGpcFWKM9LaSjw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 697AA1F000DB;
 Fri, 18 Dec 2026 06:25:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797575123;
 bh=4uPexbdd/7DjpeODlyqpOhHqn3ZRKUNvW7K3dW6dzpA=;
 h=From:To:Cc:Subject:Date:Reply-To;
 b=mKi3Ouj5vwwBLbdoZu6YEfIE/6fCaHal5oWn3ab0uofOw1jbDlXVe/swHECfofRp0
 UYBWj3Do4OjYJigiMk8RyYZ/mGOBjqz8IDE4YesTow6dCzmxPWWHgUiTM+a62Q6ABp
 iU/xM+005UWduTgIpLF1Tl87A4FUPHLvPgH1TpWarDen+71UNZDNacvtppUH702WG5
 2uKbUNR+ffbsv3nK7aK8ZXSEc+tf9xX7FRH6/8+Fj+g3U0YY2AtoUOGyMwPUJe8dx3
 1/BFygOXithaYTJshamvg0MZDIt8Ird2NuExZRCl8XvJv6B3WrQ1A73KtUl9/uCpw5
 dAhV9rzoSXFhA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id BA45549628;
 Fri, 18 Dec 2026 06:25:21 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>
Cc: Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, dri-devel@lists.freedesktop.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v3] dma-buf/udmabuf: serialize sg_table init and map
 bidirectionally
Date: Fri, 18 Dec 2026 14:25:21 +0800
Message-ID: <20261218062521.515-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797575121; l=4832;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=iAQiSMT+C3N3VaIHP7U8vj81F8ckEt2TsfqP4e3d4Io=;
 b=tZrCLlFv1UQjcHZND0Lc/bn8eNI31eVfxKxiWxTd/sP+sB7fIcskb8+XUIvTezyecEnLbd1wq
 O9IRIqUMTULC7jaNe8R0wltM1eJTu03u7Y0Z+wLkWd425bOiAykxVmu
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Serialize begin_cpu_udmabuf() and end_cpu_udmabuf() with the existing
dma_resv lock (buf->resv), storing ubuf->sg only after get_sg_table()
succeeds.  Map and unmap the cached ubuf->sg with DMA_BIDIRECTIONAL
(keeping DMA_ATTR_SKIP_CPU_SYNC in get_sg_table() so each sync still
performs only the caller-requested direction).

Fixes: 284562e1f348 ("udmabuf: implement begin_cpu_access/end_cpu_access hooks")
Fixes: fb7b1a0ab25a ("udmabuf: fix DMA direction mismatch in release_udmabuf()")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
Changes in v3:
- Drop the custom ubuf->lock mutex and smp_load_acquire()/smp_store_release()
  fast path; use the existing dma_resv lock (buf->resv) directly in
  begin_cpu_udmabuf() and end_cpu_udmabuf() (suggested by Christian K��nig).
- Re-tested with W=1, checkpatch --strict, and 500-iteration concurrent KVM
  regression with CONFIG_PROVE_LOCKING=y and CONFIG_DMA_API_DEBUG=y
  (delta=0, zero lockdep/KASAN/DMA-API warnings).

Changes in v2:
- Use lock-free smp_load_acquire()/smp_store_release() on the steady-state
  fast path (dropped in v3).
 drivers/dma-buf/udmabuf.c | 36 +++++++++++++++++++++---------------
 1 file changed, 21 insertions(+), 15 deletions(-)

diff --git a/drivers/dma-buf/udmabuf.c b/drivers/dma-buf/udmabuf.c
index df6dd00..71b202e 100644
--- a/drivers/dma-buf/udmabuf.c
+++ b/drivers/dma-buf/udmabuf.c
@@ -40,7 +40,6 @@ struct udmabuf {
 	struct folio **pinned_folios;
 
 	struct sg_table *sg;
-	enum dma_data_direction sg_dir;
 	struct miscdevice *device;
 };
 
@@ -213,7 +212,7 @@ static void release_udmabuf(struct dma_buf *buf)
 	struct device *dev = ubuf->device->this_device;
 
 	if (ubuf->sg)
-		put_sg_table(dev, ubuf->sg, ubuf->sg_dir);
+		put_sg_table(dev, ubuf->sg, DMA_BIDIRECTIONAL);
 
 	deinit_udmabuf(ubuf);
 	kfree(ubuf);
@@ -224,22 +223,24 @@ static int begin_cpu_udmabuf(struct dma_buf *buf,
 {
 	struct udmabuf *ubuf = buf->priv;
 	struct device *dev = ubuf->device->this_device;
+	int ret = 0;
+
+	dma_resv_lock(buf->resv, NULL);
 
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
+		struct sg_table *sg = get_sg_table(dev, buf, DMA_BIDIRECTIONAL);
+
+		if (IS_ERR(sg)) {
+			ret = PTR_ERR(sg);
+			goto out;
 		}
+		ubuf->sg = sg;
 	}
 
 	dma_sync_sgtable_for_cpu(dev, ubuf->sg, direction);
-	return 0;
+out:
+	dma_resv_unlock(buf->resv);
+	return ret;
 }
 
 static int end_cpu_udmabuf(struct dma_buf *buf,
@@ -247,12 +248,17 @@ static int end_cpu_udmabuf(struct dma_buf *buf,
 {
 	struct udmabuf *ubuf = buf->priv;
 	struct device *dev = ubuf->device->this_device;
+	int ret = 0;
+
+	dma_resv_lock(buf->resv, NULL);
 
 	if (!ubuf->sg)
-		return -EINVAL;
+		ret = -EINVAL;
+	else
+		dma_sync_sgtable_for_device(dev, ubuf->sg, direction);
 
-	dma_sync_sgtable_for_device(dev, ubuf->sg, direction);
-	return 0;
+	dma_resv_unlock(buf->resv);
+	return ret;
 }
 
 static const struct dma_buf_ops udmabuf_ops = {
-- 
2.43.0



