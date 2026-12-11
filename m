Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7000D606A325
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 21:30:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QkqsNXUI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CCA7410EEF0;
	Fri, 11 Dec 2026 21:29:56 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC60410EEF0
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 21:29:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 73B2A45764;
 Fri, 11 Dec 2026 21:29:50 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797024590;
 b=o/iDMmcZK6suJnPXesPSExo4PYWLD/zTihCBClE6F/jjI0UFxXMJNV3m636cDkGcKP6j
 hdi3veuT7IKRHv7DzWHfgmkU6MwmEljQi8XsY9C//p35feU0x2ZkFFgdCwA52TJ4HZiT3
 3UotbR0URYKATdLa4fOfYuDSZrBOB4ZTQ5zyV2wOcj2W4ViegcWraXNyiDTMHMdmwI7aU
 yJnt9qv1fy7CxQxoqoLUiapFFS9AzMBgZYGGDwaXyepEYNDzOVjXRYkN3+9lsQzbco/43
 hwq+mF/zApJRtTi4n/EWx6VZfoFc44aKnApr3NQt2+lX6Q/oI9lhkeP3P/GjjG1XE/A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797024590;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=/1wOQDHb+Bs+qZjMh6RYyrjX+v0418BMHzO5T4wUmqE=;
 b=lu5K4Np8JCXFYIe09PoNYEV0VqtL9LuOg00X8lPRQCnQB4WqBJ0M4Hz2WBgcIgSVpxQt
 XNQ6c2fF8wTB5zQ5FVDsnpZdiLKMPCETn4z2KlI9pktzZxssApienl1tbxhgfvVwHIsQE
 GZYbJqmblGGahD8MEfD29/1yWIj97seJ86MhGE/8Sdnyavj8YQNYCLzokX0gH3eEo+B8l
 IkJsmRt4OSXy9gdga34faluuFnlpSckNEN13BwjxqsNaPrCJDNSvTeaT8p61mZSdvu4Ai
 IDeZojxgOr6+hgkWdOnZnyuMv0/kyfPzjFN95iGo6v3y6gborN3pxxtN/TgPsjO0ADA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id BC0D21F01562;
 Fri, 11 Dec 2026 21:29:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797024590;
 bh=/1wOQDHb+Bs+qZjMh6RYyrjX+v0418BMHzO5T4wUmqE=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=QkqsNXUI+lDB0huv7XZ2ALGIcOaY2ZQ7ABahUAvzsZ+jjPZaIDhCcFeoCG+jZDnge
 JnbBT9SRBpKSGtBIuaeMOpQju4MmApYC0TdOlSjkptWXPUoOdYMZTZYb7IDkIj13nA
 0seF7Ex5oIBUDP2VT5ZsCHgvi9EP/Thz51mY8zgMrlaKqeeKppk5AHCGuS3DpmSd95
 ow2wwqY+epjaT+m5c5c6VQOTDpD4qggx0iC+KAQrJY+B4zAVsUApFRYoCDdlIOc3Pe
 lTOjFcp0+aAmLOZuMRpZ2IY/eqHz1GpD46qKvPK7/PROh1aCjVTWANYRuhuWjCme94
 3RwpaO5s1LAYg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 4870552AB7;
 Fri, 11 Dec 2026 21:29:49 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Fri, 11 Dec 2026 21:26:34 +0000
Subject: [PATCH 6.1.y] udmabuf: change folios array from kmalloc to
 kvmalloc
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261211-udmabuf-61-v1-1-b48743a6657b@certik.com>
X-B4-Tracking: v=1; b=H4sIAIlqHGsC/0WNwQ7CIBBEf6XZs1tdNGj8FeNhga3FKBgoRtP03
 wU9eJyXmTczZEleMhy7GZI8ffYx1ECrDuzI4SLoXc2gNkqTIsLi7mzKgJqQt3vesTDJgaAOHkk
 G//rKTqB76t9w/uFczFXs1EStaDgLmsTBjg1lCW6K8YaNr/8HsCwfAMPwnKAAAAA=
X-Change-ID: 20261211-udmabuf-61-a37a4aea1e81
To: stable@vger.kernel.org
Cc: Huan Yang <link@vivo.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Christian Koenig <christian.koenig@amd.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797024393; l=3703;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=pLRme2JeJ0vKOZlP/Mjrl+XJTPe+vFvgyZuylhERxcg=;
 b=1UQaqnWoHzw7LiSeZiftqLbX0k6ZfIE47tNYkUGuD5JmnpfvxYS4dsj5r8pNUEyZfx41GGBrI
 7Rmb/abbQ6jDFEO3J+dybVaLUQGu4yQ/uvAM4erWL9AYuKnQk5RYDqq
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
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
Reply-To: dickson.wu@certik.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Huan Yang <link@vivo.com>

commit 1c0844c6184e658064e14c4335885785ad3bf84b upstream.

When PAGE_SIZE 4096, MAX_PAGE_ORDER 10, 64bit machine,
page_alloc only support 4MB.
If above this, trigger this warn and return NULL.

udmabuf can change size limit, if change it to 3072(3GB), and then alloc
3GB udmabuf, will fail create.

[ 4080.876581] ------------[ cut here ]------------
[ 4080.876843] WARNING: CPU: 3 PID: 2015 at mm/page_alloc.c:4556 __alloc_pages+0x2c8/0x350
[ 4080.878839] RIP: 0010:__alloc_pages+0x2c8/0x350
[ 4080.879470] Call Trace:
[ 4080.879473]  <TASK>
[ 4080.879473]  ? __alloc_pages+0x2c8/0x350
[ 4080.879475]  ? __warn.cold+0x8e/0xe8
[ 4080.880647]  ? __alloc_pages+0x2c8/0x350
[ 4080.880909]  ? report_bug+0xff/0x140
[ 4080.881175]  ? handle_bug+0x3c/0x80
[ 4080.881556]  ? exc_invalid_op+0x17/0x70
[ 4080.881559]  ? asm_exc_invalid_op+0x1a/0x20
[ 4080.882077]  ? udmabuf_create+0x131/0x400

Because MAX_PAGE_ORDER, kmalloc can max alloc 4096 * (1 << 10), 4MB
memory, each array entry is pointer(8byte), so can save 524288 pages(2GB).

Further more, costly order(order 3) may not be guaranteed that it can be
applied for, due to fragmentation.

This patch change udmabuf array use kvmalloc_array, this can fallback
alloc into vmalloc, which can guarantee allocation for any size and does
not affect the performance of kmalloc allocations.

Signed-off-by: Huan Yang <link@vivo.com>
Acked-by: Christian König <christian.koenig@amd.com>
Acked-by: Vivek Kasireddy <vivek.kasireddy@intel.com>
Signed-off-by: Vivek Kasireddy <vivek.kasireddy@intel.com>
Link: https://patchwork.freedesktop.org/patch/msgid/20240918025238.2957823-3-link@vivo.com
[ adapted to 6.1.y: use the page array as in the 6.6.y backport ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
6.1.y still uses the struct page array, so only the pages allocation
and its two kfree() calls change, as in the 6.6.y backport (same
patch-id). The offsets and vmap hunks have no counterpart here.

Tested on v6.1.194: x86_64 allmodconfig W=1 build of
drivers/dma-buf/udmabuf.o, base vs patched, no new warnings. Both
kernels boot under QEMU/KVM and pass the udmabuf selftest, plus a
64 MiB memfd export and an invalid-memfd error path. The high-order
allocation failure itself was not reproduced.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 drivers/dma-buf/udmabuf.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/dma-buf/udmabuf.c b/drivers/dma-buf/udmabuf.c
index 3ba357451074..1342037420f1 100644
--- a/drivers/dma-buf/udmabuf.c
+++ b/drivers/dma-buf/udmabuf.c
@@ -118,7 +118,7 @@ static void release_udmabuf(struct dma_buf *buf)
 
 	for (pg = 0; pg < ubuf->pagecount; pg++)
 		put_page(ubuf->pages[pg]);
-	kfree(ubuf->pages);
+	kvfree(ubuf->pages);
 	kfree(ubuf);
 }
 
@@ -205,8 +205,8 @@ static long udmabuf_create(struct miscdevice *device,
 	if (!ubuf->pagecount)
 		goto err;
 
-	ubuf->pages = kmalloc_array(ubuf->pagecount, sizeof(*ubuf->pages),
-				    GFP_KERNEL);
+	ubuf->pages = kvmalloc_array(ubuf->pagecount, sizeof(*ubuf->pages),
+				     GFP_KERNEL);
 	if (!ubuf->pages) {
 		ret = -ENOMEM;
 		goto err;
@@ -305,7 +305,7 @@ static long udmabuf_create(struct miscdevice *device,
 		put_page(ubuf->pages[--pgbuf]);
 	if (memfd)
 		fput(memfd);
-	kfree(ubuf->pages);
+	kvfree(ubuf->pages);
 	kfree(ubuf);
 	return ret;
 }

---
base-commit: 4560fa720c48d7341a248bbd0d722db71ba6b421
change-id: 20261211-udmabuf-61-a37a4aea1e81

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


