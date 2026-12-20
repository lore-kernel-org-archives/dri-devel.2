Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA69606A337
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 17:55:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ObWLTZx2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 74FE110E29E;
	Sun, 20 Dec 2026 17:55:09 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E1AE210E29E
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 17:55:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 781E34229A;
 Sun, 20 Dec 2026 17:55:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797789303;
 b=1izYk98hB/JBHgX5mfPL2z9xmldHPhSALXJ/WH3/h5uCDRZUYqDMMLfuHglDg7Vlllcd
 8rU69iCufjXTjr3+wyhwIX6dPnppAx0Hj4Wqkd0rfuFV2r1H7kknr68pFgDa3UhAxobPU
 8RRsNBrGLaR106yl1bPjUbGI42EQsFNQoyLBufKHeVMAkQCF7/aii4BlOd/a5LkY2QNFr
 k1dkFL9hl9kJeNmK22qxu25XnX0QO4Tlwh3fTIOAd2FoujKbyuu8I8Hr31wamR9vAH6Av
 poJm/GGnSLhgkaaK5fuA+26EAlfTA3Y9DAp4vZpRL01hVZUJU8yNfj7Bo7pgUs236GQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797789303;
 h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
 In-Reply-To:References:X-Mailer:Content-Type:MIME-Version:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=7ujcFtNPGEp15PcesWTokp/b8k+y7lfoBGs6nQ5ge7k=;
 b=repO0G63gFzQJh1JUViwCmYY++HD79O0B0BHUc87uBbZtogs5If0qPRk2giGtESHmb2f
 xinFyCo775s51V8fq/Y8vDU4YCmiLPSt0ltsE96DTnvS/MRvu8tT9zS0AF4boTrOAT9Ur
 ErgiuV3McwQh2bAzYGMaHKm/ACq4Bh80whzvvt6b39He/7SiSh5vBENLqZ9lT5mUoTDil
 mfATZvQ0+t1QcYPA7K+9ceoakfhZtp2ygk3CArvzacP9LTeGyIN7W3yekcMCcIXSzn7jQ
 dB8o5yJt0TdFD+cA13yBSHMLH7kPZPDuVXkoqs9ixzkgZ7uNq78Vi+DOwWIAct6CcnA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 871651F000DA;
 Sun, 20 Dec 2026 17:55:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797789303;
 bh=7ujcFtNPGEp15PcesWTokp/b8k+y7lfoBGs6nQ5ge7k=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
 b=ObWLTZx20zkyB8xUHrg+v66eJ6fLRKE2eSSA996Z6rPbcUJgB2l50i8L8GrF0IUSw
 pC8ZjFHU1c0YyeUPrFkLRW1CoNC8NwNQjwV5S8HKJua44hyvYqr7LmWtJzCnlmkN54
 TFedvEvUbpQZE0Ex5pZUu06vAfylPUXNPpLUD/RXmXVx5Ejqpm/fmVQhQxWl/Bw9lq
 PWDNhLIAxCTvp+Z799ldRhRIx1+mVNLd3hT4gSdyRoGz3qyu+fgWl+Ws2bmCr7NRAR
 ANWRBaEzUA9cePMGl0b+lyaSBS9oLc7fPc2TJTTltq72Qw3kWIjCCnKSmtUutSFe29
 U41DXhQjWXNVQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 15D5855D8D;
 Sun, 20 Dec 2026 17:55:02 +0000 (UTC)
From: Jialin Yang via B4 Relay <devnull+zeshimengxin71453.gmail.com@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, 
 Arnd Bergmann <arnd@arndb.de>, Jianping Li <jianping.li@oss.qualcomm.com>, 
 Markus Elfring <Markus.Elfring@web.de>, 
 Jialin Yang <zeshimengxin71453@gmail.com>, stable@vger.kernel.org
Subject: [PATCH v3 2/2] misc: fastrpc: release unused remote heap on reboot
Date: Mon, 21 Dec 2026 01:55:03 +0800
Message-Id: <20261220-fastrpc-reusable-cma-v3-2-7eae4da1d12b@gmail.com>
In-Reply-To: <20261220-fastrpc-reusable-cma-v3-0-7eae4da1d12b@gmail.com>
References: <20261220-fastrpc-reusable-cma-v3-0-7eae4da1d12b@gmail.com>
X-Mailer: b4 0.16.0
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797789301; l=7119;
 i=zeshimengxin71453@gmail.com; s=20261218; h=from:subject:message-id;
 bh=HvzOi4BmuaRBwMr1BV3oGxnalQgorkBXTV4Z5H11XUM=;
 b=nl1E8ReyZyTGm9ioOvpp9NAp8i9kmGnYTRY6H3Ev2xgcPc46cRiUaA9Qo+5RAAHd+TQuKv4aG
 RuNQ1Od6IWgAqDp3UNu09cFsUAkAZL+kj2neYuJwZ6bLVFHOTLwppyd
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jialin Yang <zeshimengxin71453@gmail.com>

fastrpc_init_reserved_mem() assigns the Audio PD reserved-memory region
to the DSP during rpmsg probe, but driver remove does not run on reboot.
If the Audio PD never received the heap address, a warm reset leaves the
XPU assignment in place, so the next boot can hang when the HLOS
accesses pages still owned by the DSP.

Register a reboot notifier for ADSP_DOMAIN_ID channels with a cached
remote heap that returns the region to the HLOS and frees the coherent
CMA allocation when the Audio PD never received the heap.  Track this
with a monotonic remote_heap_sent latch placed in the existing padding
after audio_init_mem (no struct size growth), set under cctx->lock when
fastrpc_init_create_static_process() first prepares to pass the heap and
never cleared on invoke failure: if fastrpc_internal_invoke() fails
after delivering the address (e.g. -ETIMEDOUT), reboot must not revoke
XPU permissions from a potentially active Audio PD, while userspace can
still retry via audio_init_mem.

Because both fastrpc_release_reserved_mem() and
fastrpc_init_create_static_process() check and update the heap state
under scoped_guard(spinlock_irqsave, &cctx->lock), a concurrent reboot
either detaches the heap before static init sends it (causing static
init to fail with -ENOMEM) or leaves it assigned.  Unregister the
blocking reboot notifier at the start of fastrpc_rpmsg_remove() so any
in-flight callback finishes before teardown clears cctx->rpdev.

Fixes: 9e47ad9c562e ("misc: fastrpc: Allocate entire reserved memory for Audio PD in probe")
Cc: stable@vger.kernel.org
Signed-off-by: Jialin Yang <zeshimengxin71453@gmail.com>
---
Changes in v3:
- Restricted reboot notifier registration strictly to ADSP_DOMAIN_ID
  channels with a cached remote heap so SDSP pools are never revoked on
  reboot.
- Added a monotonic remote_heap_sent latch in the existing padding after
  audio_init_mem (0 extra bytes) so an invoke timeout/error that resets
  audio_init_mem cannot trick reboot into revoking a live Audio PD heap,
  and cleared reboot_nb.notifier_call if register_reboot_notifier() fails.
- Adopted scoped_guard(spinlock_irqsave, &cctx->lock) in
  fastrpc_reboot_notify() and fastrpc_release_reserved_mem() as suggested
  by Markus Elfring.
- v2: https://lore.kernel.org/r/20261218-fastrpc-reusable-cma-v2-0-e7a1a8d46eef@gmail.com/

Changes in v2:
- Appended reboot_nb at the end of struct fastrpc_channel_ctx; no #ifdefs
  and single-line Fixes tag.
- v1: https://lore.kernel.org/r/CAJ5MVFLC4jO_y3jLg2GEfLiUfBrrajr1hdxc_zKnzdx+v8UNPA@mail.gmail.com/

 drivers/misc/fastrpc.c | 51 ++++++++++++++++++++++++++++++++++++++----
 1 file changed, 47 insertions(+), 4 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index a91c311..5d04bc0 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -17,6 +17,7 @@
 #include <linux/platform_device.h>
 #include <linux/sort.h>
 #include <linux/of_platform.h>
+#include <linux/reboot.h>
 #include <linux/rpmsg.h>
 #include <linux/scatterlist.h>
 #include <linux/slab.h>
@@ -322,6 +323,8 @@ struct fastrpc_channel_ctx {
 	bool valid_attributes;
 	/* Flag if audio PD init mem was allocated */
 	bool audio_init_mem;
+	/* Flag if the remote heap was ever passed to an Audio PD invoke */
+	bool remote_heap_sent;
 	/* Audio PD reserved remote heap region */
 	phys_addr_t remote_heap_addr;
 	u64 remote_heap_size;
@@ -336,6 +339,7 @@ struct fastrpc_channel_ctx {
 	atomic_t ctx_seq;
 	u64 dma_mask;
 	const struct fastrpc_soc_data *soc_data;
+	struct notifier_block reboot_nb;
 };
 
 struct fastrpc_device {
@@ -1632,6 +1636,7 @@ static int fastrpc_init_create_static_process(struct fastrpc_user *fl,
 			pages[0].addr = cctx->remote_heap_addr;
 			pages[0].size = cctx->remote_heap_size;
 			cctx->audio_init_mem = true;
+			cctx->remote_heap_sent = true;
 			inbuf.pageslen = 1;
 			sent_heap = true;
 		} else {
@@ -2631,13 +2636,16 @@ static const struct of_device_id fastrpc_poll_supported_machines[] __maybe_unuse
 };
 
 static void fastrpc_release_reserved_mem(struct fastrpc_channel_ctx *cctx,
-					 struct device *rdev)
+					 struct device *rdev,
+					 bool skip_if_used)
 {
 	void *virt;
 	phys_addr_t addr;
 	u64 size;
 
 	scoped_guard(spinlock_irqsave, &cctx->lock) {
+		if (skip_if_used && cctx->remote_heap_sent)
+			return;
 		addr = cctx->remote_heap_addr;
 		size = cctx->remote_heap_size;
 		virt = cctx->remote_heap_virt;
@@ -2678,6 +2686,27 @@ static void fastrpc_release_reserved_mem(struct fastrpc_channel_ctx *cctx,
 		dma_free_coherent(rdev, size, virt, addr);
 }
 
+static int fastrpc_reboot_notify(struct notifier_block *nb,
+				 unsigned long action, void *data)
+{
+	struct fastrpc_channel_ctx *cctx = container_of(nb,
+			struct fastrpc_channel_ctx, reboot_nb);
+	struct device *rdev;
+
+	scoped_guard(spinlock_irqsave, &cctx->lock)
+		rdev = cctx->rpdev ? &cctx->rpdev->dev : NULL;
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
 				     int rmem_init_err)
@@ -2894,6 +2923,17 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		goto err_depopulate;
 	}
 
+	if (domain_id == ADSP_DOMAIN_ID && data->remote_heap_size) {
+		data->reboot_nb.notifier_call = fastrpc_reboot_notify;
+		err = register_reboot_notifier(&data->reboot_nb);
+		if (err) {
+			data->reboot_nb.notifier_call = NULL;
+			dev_err(rdev,
+				"failed to register reboot notifier: %d\n", err);
+			goto err_deregister_fdev;
+		}
+	}
+
 	return 0;
 
 err_deregister_fdev:
@@ -2915,13 +2955,13 @@ err_depopulate:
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
@@ -2934,6 +2974,9 @@ static void fastrpc_rpmsg_remove(struct rpmsg_device *rpdev)
 	struct fastrpc_user *user;
 	unsigned long flags;
 
+	if (cctx->reboot_nb.notifier_call)
+		unregister_reboot_notifier(&cctx->reboot_nb);
+
 	if (cctx->fdevice)
 		misc_deregister(&cctx->fdevice->miscdev);
 
@@ -2947,7 +2990,7 @@ static void fastrpc_rpmsg_remove(struct rpmsg_device *rpdev)
 		fastrpc_notify_users(user);
 	spin_unlock_irqrestore(&cctx->lock, flags);
 
-	fastrpc_release_reserved_mem(cctx, &rpdev->dev);
+	fastrpc_release_reserved_mem(cctx, &rpdev->dev, false);
 
 	of_platform_depopulate(&rpdev->dev);
 
-- 
2.56.1



