Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE382606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:52:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iSetJnAH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8182D10EBF6;
	Wed,  9 Dec 2026 15:51:56 +0000 (UTC)
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com
 [209.85.218.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6BB3E10E561
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 10:02:46 +0000 (UTC)
Received: by mail-ej1-f46.google.com with SMTP id
 a640c23a62f3a-c525b413cceso104254166b.1
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 02:02:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796810565; x=1797415365; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:cc:to:subject
 :date:from:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=gN+k0iukB8SgYAp417IoVAnzCrVbM8HCnG8oW+SBOOE=;
 b=iSetJnAHH3YJXm6vwJBGgLCCwxaqlLKcDbGsxqRfmtpar+51MAdFkJby53ikusB0Ea
 DPeE75+hz2rCzQ9+O7rp84QTXakbK6BwQicd68xq6WxIBG059SsOKCJqpAkjwCcIQlCd
 ikLI0o2DPejZIiqKMH4KWaeKicCETITDqltC51VXO3If4w/0CtX3kCi54ZmepPUPINur
 sj30iCvDjBhnMOr+vx4jNTJ2Rf3huDh/ElMJ95cKvQRcnZNQlMgCAUbX/lUA3x+3jVor
 G8uXONHoP9SQMaF/65h/8NBSAZsVyB8HxopKwV622nbfmG+radmGhnNPhly8TxFvAVNo
 k9GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796810565; x=1797415365;
 h=content-transfer-encoding:content-type:mime-version:cc:to:subject
 :date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=gN+k0iukB8SgYAp417IoVAnzCrVbM8HCnG8oW+SBOOE=;
 b=XCC8G5wVG4HIEVlkD2JI2ouKuI8x9Clgq4jO7fR1hkC+WTijEVHWK4QZByvP1P8QwX
 AndiY3f8AgZK8mvsJF8R8zhc6Fe2bSJylFXwuz0t/Y+SM7emep3koupTeoNfw5eSUSUj
 zeRzPqpRPhniJafm7ssipXWOC0XwgpcVtp++fMDKTJi5Kd2hQ7mVeF8TqN0LI8oBA/5B
 T4E1jzRpiCBFth7WGO6Csu3an86sFBubS+40YiM0Xrm5+tDjs0M5L53zsAVbVCYiTAdF
 Bq8d8YJPKIkk8gIroHV10o83TEKMPu2Au5FwBePXHhD3zVgI3++zD23QnLl0Bwg9DuJI
 YqHA==
X-Forwarded-Encrypted: i=1;
 AL+hErHlcOXh5drERnryOhqY+APbINiewjAYeIaVtULWBmjDZ6+PBxcmRcvWkBcNzfknd8SXzWcKk7bQMBE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+ZVd4hAt8ZCaJ+dd5BCrOett3QYhSk7uplHDVt8Wt6RxQiAW25
 MmNluZ0rqTssBlgWegENUaWPwG0XCwjBOAJfc3RMfnr67sT9KMZwDF80TEXIlCXhv3A=
X-Gm-Gg: AZFdTZd5xvLeAJIs9cAYBIZRtMLE9cgYSjPos6GHuOWlt1W7mNzjfH2IqPTnMYLoqEW
 GHKFAGieMh60bZDbINtMmVAkob3kIYPbKluHd81aLoU/ACWSqqzDQsPjnGm71IVh/z4CH+JlzoK
 GIwHPNZCnyseu7zNkq4HzZPx6HhFvqnQJOkz+5U1onlYQ06VKeCaJoawcyBWjYKzqN8R5pYYVgb
 MkrWXr5pdJ+5mIY4ef8egLR4mxxtU/efwkuDAH1GTSA2yx96gE6CTgNBuzvhewdsSNhimygZLqo
 nslfuu0Ps/8r/j40+wrqCBdMPv/QL9FJo2FaK/ICLRcssCIvn0/2/KLqBeW1PF+1Ot5DOyhSb9M
 rFjHTscLOiCGubNAFu3peUmnAIre7rMVk6g4KOKItYPgxG7rHbaDhJX/sRJqJ4dSBg6n3joQdv7
 x18XRegZaKVumwQN4PDt5FRZtcOE1IwD7WlVbZyuBH6kAimMKEL4qkjhOxaap1ED0ESh7bbSXHz
 vv7SVTsVV7HVdhzh9srY0tg4cyEwuhBsP2VF91aG4KcUdkn+u1IuEf0epQNST+7cwedOTg9Irze
 EeRFWqBmf5LLHus1h0EQ/zs2D48EiOV1dAR+iMaW2ah5jefMO6b1uqoHM18=
X-Received: by 2002:a17:907:eb06:b0:c55:8f9e:ad18 with SMTP id
 a640c23a62f3a-c55965bbc23mr114259066b.30.1796810564373; 
 Wed, 09 Dec 2026 02:02:44 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5597d79774sm63972866b.31.2026.12.09.02.02.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 02:02:43 -0800 (PST)
Message-ID: <6b192743.b3d8fc89.1ab502.b187@mx.google.com>
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Date: Wed, 9 Dec 2026 15:02:14 +0500
Subject: [PATCH v2] misc: fastrpc: claim a reusable remote heap before
 assigning it to the DSP
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Jianping Li <jianping.li@oss.qualcomm.com>,
 Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>,
 Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 09 Dec 2026 15:51:55 +0000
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 9e47ad9c562e ("misc: fastrpc: Allocate entire reserved
memory for Audio PD in probe"), rpmsg probe hands the whole Audio PD
memory-region to the DSP VMs with qcom_scm_assign_mem() using the
region's physical range directly. The binding describes that region as
a remote heap CMA pool, and sm8250, kodiak, sm8750, glymur, agatti and
talos all declare it reusable, with only LPASS and ADSP_HEAP in
qcom,vmids. Pages of a reusable pool stay with the page allocator until
someone allocates them, so after the assignment Linux keeps handing
them out for movable allocations although HLOS has lost access to them.

The first CPU access to such a page stalls the core for good: no
interrupts, not even pseudo-NMI, nothing logged, then RCU stalls and
"SMP: failed to stop secondary CPUs". On a Xiaomi Pad 6 (sm8250) this
reproduced within 1-3 minutes with a few browser windows open.

For a reusable region, allocate the whole pool from the device first
(the region is already attached to the rpmsg device as its DMA pool),
without a kernel mapping, and assign that allocation. Release it only
once it is back with HLOS: on remove, on a later probe error, or right
away if the assignment fails. If the hypervisor refuses to give the
pages back, keep them allocated. no-map regions keep the current
behaviour, except that a probe error now also returns them to HLOS.
The DMA mask has to be set before the allocation, so move it up.

The SDSP pool on sdm845 is not affected: its qcom,vmids include HLOS.

Tested on Xiaomi Pad 6 (sm8250) with the stock sm8250.dtsi: about four
hours of desktop use plus a one hour stress-ng --vm run at 85% of RAM
that drained the CMA area, with no hangs.

Fixes: 9e47ad9c562e ("misc: fastrpc: Allocate entire reserved memory for Audio PD in probe")
Cc: stable@vger.kernel.org
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
Changes in v2:
- Fix the driver instead of marking the sm8250 region no-map, which
  broke the DT ABI and kernels without 9e47ad9c562e (Sashiko review).
- Correct the Fixes: tag.
- Covers every SoC with a reusable remote heap, not only sm8250.

v1: https://lore.kernel.org/all/6b18147a.0b417f4e.2cb6bc.e17f@mx.google.com/

 drivers/misc/fastrpc.c | 112 +++++++++++++++++++++++++++++++----------
 1 file changed, 86 insertions(+), 26 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index cdc2627..4b112c1 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -317,6 +317,8 @@ struct fastrpc_channel_ctx {
 	/* Audio PD reserved remote heap region */
 	phys_addr_t remote_heap_addr;
 	u64 remote_heap_size;
+	/* DMA cookie of a remote heap claimed from a reusable (CMA) pool */
+	void *remote_heap_cookie;
 	u32 dsp_attributes[FASTRPC_MAX_DSP_ATTRIBUTES];
 	struct fastrpc_device *secure_fdevice;
 	struct fastrpc_device *fdevice;
@@ -2530,16 +2532,88 @@ static int fastrpc_init_reserved_mem(struct fastrpc_channel_ctx *cctx,
 	 * userspace.
 	 */
 	if (domain_id == ADSP_DOMAIN_ID) {
-		cctx->remote_heap_addr = res.start;
+		struct device_node *np;
+		bool reusable;
+
+		np = of_parse_phandle(rdev->of_node, "memory-region", 0);
+		reusable = of_property_read_bool(np, "reusable");
+		of_node_put(np);
+
 		cctx->remote_heap_size = resource_size(&res);
+		cctx->remote_heap_addr = res.start;
+
+		/*
+		 * A reusable region is a CMA pool: its pages stay with the page
+		 * allocator until they are allocated. Claim the whole pool before
+		 * handing it to the DSP, or HLOS keeps getting pages it can no
+		 * longer access once the hypervisor has reassigned them.
+		 */
+		if (reusable) {
+			dma_addr_t dma;
+
+			cctx->remote_heap_cookie =
+				dma_alloc_attrs(rdev, cctx->remote_heap_size,
+						&dma, GFP_KERNEL,
+						DMA_ATTR_NO_KERNEL_MAPPING);
+			if (!cctx->remote_heap_cookie)
+				return -ENOMEM;
+			cctx->remote_heap_addr = dma;
+		}
+
+		res.start = cctx->remote_heap_addr;
 	}
 
 	if (!cctx->vmcount)
 		return 0;
 
 	src_perms = BIT(QCOM_SCM_VMID_HLOS);
-	return qcom_scm_assign_mem(res.start, resource_size(&res), &src_perms,
+	err = qcom_scm_assign_mem(res.start, resource_size(&res), &src_perms,
 				  cctx->vmperms, cctx->vmcount);
+	if (err && cctx->remote_heap_cookie) {
+		/* Still owned by HLOS, safe to give back */
+		dma_free_attrs(rdev, cctx->remote_heap_size,
+			       cctx->remote_heap_cookie, cctx->remote_heap_addr,
+			       DMA_ATTR_NO_KERNEL_MAPPING);
+		cctx->remote_heap_cookie = NULL;
+	}
+
+	return err;
+}
+
+/*
+ * Give the Audio PD remote heap back to HLOS and release it. If the
+ * hypervisor refuses, the pages still belong to the DSP VMs: leak them
+ * rather than return pages HLOS cannot access to the allocator.
+ */
+static void fastrpc_free_remote_heap(struct fastrpc_channel_ctx *cctx,
+				     struct device *dev)
+{
+	if (cctx->remote_heap_size && cctx->vmcount) {
+		u64 src_perms = 0;
+		int err, i;
+		struct qcom_scm_vmperm dst_perms;
+
+		for (i = 0; i < cctx->vmcount; i++)
+			src_perms |= BIT(cctx->vmperms[i].vmid);
+
+		dst_perms.vmid = QCOM_SCM_VMID_HLOS;
+		dst_perms.perm = QCOM_SCM_PERM_RWX;
+
+		err = qcom_scm_assign_mem(cctx->remote_heap_addr,
+					  cctx->remote_heap_size, &src_perms,
+					  &dst_perms, 1);
+		if (err) {
+			dev_err(dev,
+				"Failed to assign memory back to HLOS: addr %pa size %#llx err %d\n",
+				&cctx->remote_heap_addr, cctx->remote_heap_size, err);
+			return;
+		}
+	}
+
+	if (cctx->remote_heap_cookie)
+		dma_free_attrs(dev, cctx->remote_heap_size,
+			       cctx->remote_heap_cookie, cctx->remote_heap_addr,
+			       DMA_ATTR_NO_KERNEL_MAPPING);
 }
 
 static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
@@ -2589,6 +2663,9 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		}
 	}
 
+	rdev->dma_mask = &data->dma_mask;
+	dma_set_mask_and_coherent(rdev, DMA_BIT_MASK(32));
+
 	err = fastrpc_init_reserved_mem(data, rdev, domain_id);
 	if (err)
 		goto err_free_data;
@@ -2607,7 +2684,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		data->unsigned_support = false;
 		err = fastrpc_device_register(rdev, data, secure_dsp, domain);
 		if (err)
-			goto err_free_data;
+			goto err_free_heap;
 		break;
 	case CDSP_DOMAIN_ID:
 	case GDSP_DOMAIN_ID:
@@ -2615,7 +2692,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		/* Create both device nodes so that we can allow both Signed and Unsigned PD */
 		err = fastrpc_device_register(rdev, data, true, domain);
 		if (err)
-			goto err_free_data;
+			goto err_free_heap;
 
 		err = fastrpc_device_register(rdev, data, false, domain);
 		if (err)
@@ -2623,14 +2700,12 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		break;
 	default:
 		err = -EINVAL;
-		goto err_free_data;
+		goto err_free_heap;
 	}
 
 	kref_init(&data->refcount);
 	atomic_set(&data->ctx_seq, 0);
 
-	rdev->dma_mask = &data->dma_mask;
-	dma_set_mask_and_coherent(rdev, DMA_BIT_MASK(32));
 	INIT_LIST_HEAD(&data->users);
 	INIT_LIST_HEAD(&data->invoke_interrupted_mmaps);
 	spin_lock_init(&data->lock);
@@ -2651,6 +2726,9 @@ err_deregister_fdev:
 	if (data->secure_fdevice)
 		misc_deregister(&data->secure_fdevice->miscdev);
 
+err_free_heap:
+	fastrpc_free_remote_heap(data, rdev);
+
 err_free_data:
 	kfree(data);
 	return err;
@@ -2691,25 +2769,7 @@ static void fastrpc_rpmsg_remove(struct rpmsg_device *rpdev)
 	list_for_each_entry_safe(buf, b, &cctx->invoke_interrupted_mmaps, node)
 		list_del(&buf->node);
 
-	if (cctx->remote_heap_size && cctx->vmcount) {
-		u64 src_perms = 0;
-		int err, i;
-		struct qcom_scm_vmperm dst_perms;
-
-		for (i = 0; i < cctx->vmcount; i++)
-			src_perms |= BIT(cctx->vmperms[i].vmid);
-
-		dst_perms.vmid = QCOM_SCM_VMID_HLOS;
-		dst_perms.perm = QCOM_SCM_PERM_RWX;
-
-		err = qcom_scm_assign_mem(cctx->remote_heap_addr,
-					  cctx->remote_heap_size, &src_perms,
-					  &dst_perms, 1);
-		if (err)
-			dev_err(&rpdev->dev,
-				"Failed to assign memory back to HLOS: addr %pa size %#llx err %d\n",
-				&cctx->remote_heap_addr, cctx->remote_heap_size, err);
-	}
+	fastrpc_free_remote_heap(cctx, &rpdev->dev);
 
 	of_platform_depopulate(&rpdev->dev);
 
