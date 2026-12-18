Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B152606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:21:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S93U59nr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9D98611355F;
	Fri, 18 Dec 2026 10:21:27 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A53910F061
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:21:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 570154027C;
 Fri, 18 Dec 2026 10:21:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797589281;
 b=svhBoBfjyocmW97PXj/W0LmzZm7Ha4xyfZ7Lvb8VKwFdTS0ULoJ45eB0mCOopJsmgyrr
 WDxhsdNi3g7QT3PbpksWbit1eoBEQDBB8s9KIIFpr2jAFdRraDOFLhduIhvLoIwpAmKoJ
 eObJ3pnE0va+EqVv3RmTR9FhQZdMusOAb3H+8et5s1r84ZB43apIWSA0OrQVQhzf2smXJ
 sgtzUGRyWLBXF3vie1qXxHVOalrqVqxa2hpE/MZbNqmc0DQIWpNXX4X79vRmPCxDA72qz
 T2RHbodW9eScUtT7Os7vPcob25VwoUSSHPubFa4CW/XyBa6ocJMkNPeNVV6iTH9MKeA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797589281;
 h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
 In-Reply-To:References:X-Mailer:Content-Type:MIME-Version:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=E2Wkpc1YzWplc4xN3x/S7pddoXcBU1simBUK63mwBBk=;
 b=WPrYHYUAVk4tZN4+8eR/wdOpLr7TndMUtql6AIIeSGo3dx+iDoyh029i4vAFklvQhPw0
 UMNEg4ZqUeP6MlRqArBuROSRwdMOjesO+pDNq6FMJtr27tQV5I+sEF1amHLTIY/NXGbbq
 OEoNuREyzmmMomdaQNgeIqUp6UvNhCo2j7dKWi8DAQPnl4EJMugiWum1N/wVSRcAL4F/M
 gpbPHt9+Xpw7X5xKb9K0Flv9QqwfmoMoSdJSY9UgudS82TksoQCq9rdi1WlXzQK9w3pXG
 BrErV2LlejmiUCqKWuef7PdJ4qSrnDhMlduIBwtN37TqRldYEfxNCoQReW5PIi9aZcg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 735EC1F000D9;
 Fri, 18 Dec 2026 10:21:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797589281;
 bh=E2Wkpc1YzWplc4xN3x/S7pddoXcBU1simBUK63mwBBk=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
 b=S93U59nrFTwJkxCBOs3X4dwL33Rb3L28CVFnkRA34yOaT0lhVq9JZ2LZ+R47G87YK
 cfb3VwQlu2zRfyRqTit+aHmKRr8kBAhUe/kZU06c4EE+XsZyo0s4W+7oBpUFH27mAN
 Iz80T8DsNGir6A/xtt4HBz3ydVqkzL7iNVnxqVmIxqzvpoPWAuiEsnhOSlqqATmfnS
 OuaEEfZxwJimK3HvCmCs92BVMAVEynijZduZ2rvCSbbpPvfxpJ3Uwkd1v6Ox6uzHog
 n5a5yue+QZgWFhZt0ofAwAHi6cnUeD7sTv08llh71IZ6r+vs1JW3X4JdmtN0D6MrNB
 GgDWms3dqlfzA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id F3FD655224;
 Fri, 18 Dec 2026 10:21:19 +0000 (UTC)
From: Jialin Yang via B4 Relay <devnull+zeshimengxin71453.gmail.com@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, 
 Arnd Bergmann <arnd@arndb.de>, Jianping Li <jianping.li@oss.qualcomm.com>, 
 Jialin Yang <zeshimengxin71453@gmail.com>, stable@vger.kernel.org
Subject: [PATCH v2 2/2] misc: fastrpc: release unused remote heap on reboot
Date: Fri, 18 Dec 2026 18:21:20 +0800
Message-Id: <20261218-fastrpc-reusable-cma-v2-2-e7a1a8d46eef@gmail.com>
In-Reply-To: <20261218-fastrpc-reusable-cma-v2-0-e7a1a8d46eef@gmail.com>
References: <20261218-fastrpc-reusable-cma-v2-0-e7a1a8d46eef@gmail.com>
X-Mailer: b4 0.16.0
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797589278; l=6319;
 i=zeshimengxin71453@gmail.com; s=20261218; h=from:subject:message-id;
 bh=fjWm1ZQBet4s8vHGanw12Q5p76idp3XQGQSzGCrO5zQ=;
 b=pUxoVQfuZSI+MoppZUEXc6ZRcllMB5nRinigugaXi+8z9lthgA9cAv6EXkTJEJgNxFq5pT3kq
 fR6X/L84uA5CJg0dLqvp4CG6qWMZOP7OUuoM+huYxW+EMf+4PDZY0Wm
X-Developer-Key: i=zeshimengxin71453@gmail.com; a=ed25519;
 pk=xGA/zC6CKBm/ULj4hGbl9eLGeKlmdx5kfHaEtEOCjVI=
X-Endpoint-Received: by B4 Relay for zeshimengxin71453@gmail.com/20261218
 with auth_id=1923
X-Original-From: Jialin Yang <zeshimengxin71453@gmail.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: zeshimengxin71453@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jialin Yang <zeshimengxin71453@gmail.com>

fastrpc_init_reserved_mem() assigns the Audio PD reserved-memory region
to the DSP during rpmsg probe, but driver remove does not run on reboot.
If the Audio PD never received the heap address (audio_init_mem is
false), a warm reset leaves the XPU assignment in place, so the next
boot can hang when the HLOS accesses pages still owned by the DSP.

Register a reboot notifier that returns the region to the HLOS and
frees the DMA pool allocation when the Audio PD was never initialized.
If audio_init_mem is true, leave the region assigned because the DSP
may still be using it.  Place the notifier block at the end of struct
fastrpc_channel_ctx to keep the existing field layout unchanged.

Detach the cached region under cctx->lock while checking
audio_init_mem, and recheck the region under the same lock in
fastrpc_init_create_static_process(), so userspace cannot start handing
the heap to the DSP while it is being returned and freed.  Unregister
the reboot notifier at the start of fastrpc_rpmsg_remove(); the blocking
reboot notifier chain serializes unregister against an in-flight
callback before teardown clears cctx->rpdev.  Register the notifier only
when remote_heap_size is non-zero, so channels without a cached remote
heap do not register an unnecessary global notifier, and unregister it
conditionally when notifier_call is set.

Fixes: 9e47ad9c562e ("misc: fastrpc: Allocate entire reserved memory for Audio PD in probe")
Cc: stable@vger.kernel.org
Signed-off-by: Jialin Yang <zeshimengxin71453@gmail.com>
---
Changes in v2:
- Appended reboot_nb at the end of struct fastrpc_channel_ctx; no new
  bool fields or #ifdefs.
- Updated call sites for the patch 1 release helper rework and kept the
  Fixes tag on a single unbroken line; v1:
  https://lore.kernel.org/r/CAJ5MVFLC4jO_y3jLg2GEfLiUfBrrajr1hdxc_zKnzdx+v8UNPA@mail.gmail.com/

 drivers/misc/fastrpc.c | 56 +++++++++++++++++++++++++++++++++++++++---
 1 file changed, 52 insertions(+), 4 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 65ab9b8..2f1a797 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -16,6 +16,7 @@
 #include <linux/platform_device.h>
 #include <linux/sort.h>
 #include <linux/of_platform.h>
+#include <linux/reboot.h>
 #include <linux/rpmsg.h>
 #include <linux/scatterlist.h>
 #include <linux/slab.h>
@@ -335,6 +336,7 @@ struct fastrpc_channel_ctx {
 	atomic_t ctx_seq;
 	u64 dma_mask;
 	const struct fastrpc_soc_data *soc_data;
+	struct notifier_block reboot_nb;
 };
 
 struct fastrpc_device {
@@ -1623,6 +1625,11 @@ static int fastrpc_init_create_static_process(struct fastrpc_user *fl,
 	 * initialized memory pool.
 	 */
 	spin_lock_irqsave(&cctx->lock, flags);
+	if (!cctx->remote_heap_addr || !cctx->remote_heap_size) {
+		spin_unlock_irqrestore(&cctx->lock, flags);
+		err = -ENOMEM;
+		goto err_invoke;
+	}
 	if (!cctx->audio_init_mem) {
 		pages[0].addr = cctx->remote_heap_addr;
 		pages[0].size = cctx->remote_heap_size;
@@ -2627,7 +2634,8 @@ static const struct of_device_id fastrpc_poll_supported_machines[] __maybe_unuse
 };
 
 static void fastrpc_release_reserved_mem(struct fastrpc_channel_ctx *cctx,
-					 struct device *rdev)
+					 struct device *rdev,
+					 bool skip_if_used)
 {
 	unsigned long flags;
 	void *cookie;
@@ -2635,6 +2643,10 @@ static void fastrpc_release_reserved_mem(struct fastrpc_channel_ctx *cctx,
 	u64 size;
 
 	spin_lock_irqsave(&cctx->lock, flags);
+	if (skip_if_used && cctx->audio_init_mem) {
+		spin_unlock_irqrestore(&cctx->lock, flags);
+		return;
+	}
 	addr = cctx->remote_heap_addr;
 	size = cctx->remote_heap_size;
 	cookie = cctx->remote_heap_cookie;
@@ -2676,6 +2688,29 @@ static void fastrpc_release_reserved_mem(struct fastrpc_channel_ctx *cctx,
 			       DMA_ATTR_NO_KERNEL_MAPPING);
 }
 
+static int fastrpc_reboot_notify(struct notifier_block *nb,
+				 unsigned long action, void *data)
+{
+	struct fastrpc_channel_ctx *cctx = container_of(nb,
+			struct fastrpc_channel_ctx, reboot_nb);
+	struct device *rdev;
+	unsigned long flags;
+
+	spin_lock_irqsave(&cctx->lock, flags);
+	rdev = cctx->rpdev ? &cctx->rpdev->dev : NULL;
+	spin_unlock_irqrestore(&cctx->lock, flags);
+
+	/*
+	 * Driver remove does not run on reboot. When the Audio PD never
+	 * received the remote heap address, return the region to the HLOS
+	 * so a warm reset does not leave XPU-protected pages behind.
+	 */
+	if (rdev)
+		fastrpc_release_reserved_mem(cctx, rdev, true);
+
+	return NOTIFY_DONE;
+}
+
 static int fastrpc_init_reserved_mem(struct fastrpc_channel_ctx *cctx,
 				     struct device *rdev, u32 domain_id,
 				     bool has_dma_pool)
@@ -2889,6 +2924,16 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		goto err_depopulate;
 	}
 
+	if (data->remote_heap_size) {
+		data->reboot_nb.notifier_call = fastrpc_reboot_notify;
+		err = register_reboot_notifier(&data->reboot_nb);
+		if (err) {
+			dev_err(rdev,
+				"failed to register reboot notifier: %d\n", err);
+			goto err_deregister_fdev;
+		}
+	}
+
 	return 0;
 
 err_deregister_fdev:
@@ -2910,13 +2955,13 @@ err_depopulate:
 	spin_unlock_irqrestore(&data->lock, flags);
 
 	of_platform_depopulate(rdev);
-	fastrpc_release_reserved_mem(data, rdev);
+	fastrpc_release_reserved_mem(data, rdev, false);
 	rdev->dma_mask = NULL;
 	fastrpc_channel_ctx_put(data);
 	return err;
 
 err_free_data:
-	fastrpc_release_reserved_mem(data, rdev);
+	fastrpc_release_reserved_mem(data, rdev, false);
 	rdev->dma_mask = NULL;
 	dev_set_drvdata(&rpdev->dev, NULL);
 	kfree(data);
@@ -2929,6 +2974,9 @@ static void fastrpc_rpmsg_remove(struct rpmsg_device *rpdev)
 	struct fastrpc_user *user;
 	unsigned long flags;
 
+	if (cctx->reboot_nb.notifier_call)
+		unregister_reboot_notifier(&cctx->reboot_nb);
+
 	if (cctx->fdevice)
 		misc_deregister(&cctx->fdevice->miscdev);
 
@@ -2942,7 +2990,7 @@ static void fastrpc_rpmsg_remove(struct rpmsg_device *rpdev)
 		fastrpc_notify_users(user);
 	spin_unlock_irqrestore(&cctx->lock, flags);
 
-	fastrpc_release_reserved_mem(cctx, &rpdev->dev);
+	fastrpc_release_reserved_mem(cctx, &rpdev->dev, false);
 
 	of_platform_depopulate(&rpdev->dev);
 
-- 
2.56.1



