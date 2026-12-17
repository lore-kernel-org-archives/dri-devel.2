Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27037606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WkLknOr3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D5C37112C12;
	Fri, 18 Dec 2026 08:34:31 +0000 (UTC)
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com
 [209.85.215.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 244C5113435
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 22:15:36 +0000 (UTC)
Received: by mail-pg1-f176.google.com with SMTP id
 41be03b00d2f7-ce170fb9dd4so753065a12.1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 14:15:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797545736; cv=none;
 d=google.com; s=arc-20260327;
 b=oYZ/ukdJxjQoxHo3C7n1NhF2JQRgg7YPUp59/3fYKAloyY2vX880PBd21LU6+APYm2
 DU6rQCqNVjzceACFTNE630ZoGhUsydk2+4s5IU5hfJNML8hpr4gNxF01fMg04K9C/M6O
 6Px/cW1XxdWAuii20Yo/K1GIQcoi4Jp2Jtkv4uKtIgpqrH7sMfxtGQfgmYHeMatbpnwc
 wE8kmq+JW8PNBV3N2aSBm4GsbNAh65ROqTZU9DS97Pg33xpZVepDQBBfa74nZdDLrNLQ
 CxI7xMIlaNOmssKYJ/6t7qI1YXLThXkMw9vpsxinQy9AcbThOBakSTh6PFrNPOidhod5
 8jhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
 :from:dkim-signature;
 bh=sfnyhewoGcISA7rLDg1LPmcOjHI0nzlaxVWiROfg/Lc=;
 fh=+iAR69OIExL9dy7oz78FCVQ72NdZ4GA/hIvJVPFrVcM=;
 b=BevK+chIYtHgXWeQ4o/ZHhm1paavCbwfylgBJgl7AU7IZpF3jf2gpEYksCCrBLONpa
 FBMfBx+MQ67e+WYD/p9GpiFRHn3o9DXXINu0H+eimV/sLXNJnhSvifWe2RSjcJjJkhOf
 1vZVyOz1PYSjBL/numWYFNIl7FNjECtoDjLkZ7XmE2KNO6P3i0L7KC/R+XIqMqsPCJel
 tZWkX2NB05zGlvW2G79OuddnIiVsg/5kSTDS23pJ5YmTFfZr3nLt14Gi/DZm1pHUbgdN
 Ppb7Cmp1YzBKaPUAucd+rUAxVRu5ZEAj7Hc6XlDsr/54x3l37qBvqZivIE2vinfvNVXN
 3eHg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797545736; x=1798150536; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=sfnyhewoGcISA7rLDg1LPmcOjHI0nzlaxVWiROfg/Lc=;
 b=WkLknOr3U6+btGpkzF7aXP3S9+ner05nwxE5eAPM9IDIA9z+pZDsKrvYnMca/Basx6
 CJMfNx8JK6bfZjyDTxDSvMMb7zoiqia+/JFGFuKnFYrR1lXGrupmc3q1PLDXr6vzMCwx
 wGGFy7B3oaPvmq/Ao2PuZSGlzEFYBQR5mFxO3bmOSzkEjIpHiSps9/nYE2tEMsFpU7EK
 499p29pxCkGZomkPxEqBk8EMNnDd16I+Bb2eA28EMjPYCwZR66l9yV4SPuCwADadXeaU
 uC8K97ET1Mv0S+QKLpm0PVOcQZEDPxFVM1JYcobLE8CUk6Ke8kjfTnAo5erVAFjCVexZ
 AVmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797545736; x=1798150536;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sfnyhewoGcISA7rLDg1LPmcOjHI0nzlaxVWiROfg/Lc=;
 b=uFgW1aR3ZiGPpKiGlx6P/sNeych4OAVisROdOefZGQnWyE+l0NBQo1EM2UvqdjfXpP
 skKb8m5xZ1GnBK6z1GLvEWMaLhSqeieWo1I8TzndOQCR0G4TQroZP2054H90LYG7oiIN
 dqHqIj2ZiYIFr0IuvQuqdEZGAcLCv4mI6+4VoUld8plGjQqrKRt4nNFp0N/PbMvITph3
 ggpE2ClvV4wO9//NECR8egYj74DykHZyz7BPhu7xNRo8YAmfwsmvqYv32VCriRHgz//a
 eCwdgk2+FfCSBLZwJFzaxK6bUZynn7WLsr++5j3OfxuJKEhNogobQD20Uu0etz6qgbJf
 ZFbw==
X-Forwarded-Encrypted: i=1;
 AL+hErEyZB5JCg81k1IYlMUq413/dGhiUtYSFpyiKzMvtKhmF3fnelmQaZjHr7CeS3CiT+WIsx9ig93Zmmw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFUcg1NEU276ImzgZBAMcojaKDrpUrOoa+E17ZGourPge0YM63h
 Na8mUQ0Yu302Y6ePJ+0l2jZs14dLbEf/FFymepteA+fCuGtg9Ih9hm5a/9HQ/nkhuJLboh6qqIn
 2+OkaOvLSuAX/LDhzsbE0an50iioabQE=
X-Gm-Gg: AZFdTZf5i3xE20pb1rXaH08iBUNlzR5ciG/DutAkJGeB4aEt+go9UiYd9NwUyGxhQ+l
 Ekaq/O2HilykOp+nqI21JuGkb7iN2feIJhalivSSxNSx52L97wlpvhHr4wgchH8MKRNwdWilD3z
 xXvtnnVKMADOikVNoMbxC6FpFvF4pR4i2DUMAIWtTWfdzBIz2F8cS5qsNquhr9URJcC9DiWYUx2
 aHxjoc+YKjtbGzCC6cLkumktdwcTRp30BWF0eLHuJ/hlsEMhigRZ9f6TVKuHTvDLibh2LlYVi4X
 17v1aHNFpvZ7SaGULrcyTlKrw5jhNo0Dfrce7GuPxIcmbiLXSOuT18utDtnTW+f0GR4GQYylcC5
 LFYGuM69fPKyFUIexHylPiKJYpJ2z8/YtxQFT64YbTg8efI3I1pC0A696lIoB4NPbZg==
X-Received: by 2002:a05:6a21:8a89:b0:423:9742:e3e6 with SMTP id
 adf61e73a8af0-42b422096aemr96180637.5.1797545735526; Thu, 17 Dec 2026
 14:15:35 -0800 (PST)
Received: from 697753085301 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 14:15:34 -0800
From: Jialin Yang <zeshimengxin71453@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAJ5MVFLC4jO_y3jLg2GEfLiUfBrrajr1hdxc_zKnzdx+v8UNPA@mail.gmail.com>
References: <CAJ5MVFLC4jO_y3jLg2GEfLiUfBrrajr1hdxc_zKnzdx+v8UNPA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 14:15:34 -0800
X-Gm-Features: Aa3M54ptY7DCB9NgnCQ-WU_IWj3WaPwae9owtk_gh05QnJNCPleq7au-UMVJAcQ
Message-ID: <CAJ5MVFLFw3Y9HjYqU0MTK=OcmchEyrKJdYCQmFxO8Axs8_oYpw@mail.gmail.com>
Subject: [PATCH 1/2] misc: fastrpc: allocate reserved DMA pool before SCM
 assign
To: Srinivas Kandagatla <srini@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, Arnd Bergmann <arnd@arndb.de>,
 Jianping Li <jianping.li@oss.qualcomm.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Fri, 18 Dec 2026 08:34:25 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 9e47ad9c562e ("misc: fastrpc: Allocate entire reserved
memory for Audio PD in probe"), fastrpc assigns the reserved-memory
region to the DSP at probe time without allocating it from the device's
DMA pool.  For a reusable shared-dma-pool region, the pages remain free
in the buddy allocator as MIGRATE_CMA while ownership has already been
transferred to the DSP.  The HLOS can then allocate, migrate or map
those pages through CMA, dma-heap or page migration and touch
XPU-protected memory, which hangs the CPU.

If the device has a CMA or coherent DMA pool, allocate the entire
region with dma_alloc_attrs(..., DMA_ATTR_NO_KERNEL_MAPPING) before
calling qcom_scm_assign_mem(), and verify that the returned DMA address
matches the reserved-memory range.  Release the region back to the
HLOS and then free it to the DMA pool on remove and on probe error.
Regions not backed by a DMA pool (no-map reserved memory) are never in
the buddy allocator, so keep their previous handling.

The DMA pool fields in struct device depend on CONFIG_DMA_CMA and
CONFIG_DMA_DECLARE_COHERENT, so guard their accesses with the matching
ifdefs to keep randconfig builds working.

Also set the DMA mask before devm_of_reserved_mem_device_init() so a
coherent pool is validated against the real mask, and initialize the
channel lock before the reserved memory is set up so the release path
can use it.  Keep the devres-managed reserved-memory lifetime instead
of calling of_reserved_mem_device_release() manually.

Fixes: 9e47ad9c562e ("misc: fastrpc: Allocate entire reserved memory
for Audio PD in probe")
Cc: stable@vger.kernel.org
Signed-off-by: Jialin Yang <zeshimengxin71453@gmail.com>
---
 drivers/misc/fastrpc.c | 156 ++++++++++++++++++++++++++++++++---------
 1 file changed, 124 insertions(+), 32 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index ca5af64f3..a0249f101 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -324,6 +324,8 @@ struct fastrpc_channel_ctx {
 	/* Audio PD reserved remote heap region */
 	phys_addr_t remote_heap_addr;
 	u64 remote_heap_size;
+	void *remote_heap_cookie;
+	bool remote_heap_assigned;
 	u32 dsp_attributes[FASTRPC_MAX_DSP_ATTRIBUTES];
 	struct fastrpc_device *secure_fdevice;
 	struct fastrpc_device *fdevice;
@@ -2625,6 +2627,72 @@ static const struct of_device_id
fastrpc_poll_supported_machines[] __maybe_unuse
 	{},
 };

+static bool fastrpc_has_dma_pool(struct device *dev)
+{
+#ifdef CONFIG_DMA_CMA
+	if (dev->cma_area)
+		return true;
+#endif
+#ifdef CONFIG_DMA_DECLARE_COHERENT
+	if (dev->dma_mem)
+		return true;
+#endif
+	return false;
+}
+
+static void fastrpc_release_reserved_mem(struct fastrpc_channel_ctx *cctx,
+					 struct device *rdev)
+{
+	unsigned long flags;
+	void *cookie;
+	phys_addr_t addr;
+	u64 size;
+	bool assigned;
+
+	spin_lock_irqsave(&cctx->lock, flags);
+	addr = cctx->remote_heap_addr;
+	size = cctx->remote_heap_size;
+	cookie = cctx->remote_heap_cookie;
+	assigned = cctx->remote_heap_assigned;
+	cctx->remote_heap_addr = 0;
+	cctx->remote_heap_size = 0;
+	cctx->remote_heap_cookie = NULL;
+	cctx->remote_heap_assigned = false;
+	spin_unlock_irqrestore(&cctx->lock, flags);
+
+	if (!addr && !size && !cookie && !assigned)
+		return;
+
+	if (assigned && cctx->vmcount) {
+		u64 src_perms = 0;
+		struct qcom_scm_vmperm dst_perms;
+		int err, i;
+
+		for (i = 0; i < cctx->vmcount; i++)
+			src_perms |= BIT(cctx->vmperms[i].vmid);
+
+		dst_perms.vmid = QCOM_SCM_VMID_HLOS;
+		dst_perms.perm = QCOM_SCM_PERM_RWX;
+
+		err = qcom_scm_assign_mem(addr, size, &src_perms,
+					  &dst_perms, 1);
+		if (err) {
+			/*
+			 * Leave the allocation unreleased: returning pages the
+			 * DSP still owns to the buddy allocator can hang the CPU.
+			 */
+			dev_err(rdev,
+				"Failed to assign memory back to HLOS: addr %pa size %#llx err %d\n",
+				&addr, size, err);
+			return;
+		}
+	}
+
+	if (cookie)
+		dma_free_attrs(rdev, size, cookie, addr,
+			       DMA_ATTR_NO_KERNEL_MAPPING);
+}
+
 static int fastrpc_init_reserved_mem(struct fastrpc_channel_ctx *cctx,
 				     struct device *rdev, u32 domain_id)
 {
@@ -2647,21 +2715,57 @@ static int fastrpc_init_reserved_mem(struct
fastrpc_channel_ctx *cctx,
 	}

 	/*
-	 * Audio PD (ADSP) is a static PD: cache the region so its lifetime
-	 * is tied to the rpmsg channel instead of being controlled by
-	 * userspace.
+	 * If the region is backed by a DMA pool, allocate it before assigning
+	 * it to remote processors. Reusable CMA pages are still in the buddy
+	 * allocator as MIGRATE_CMA until allocated, so assigning them to
+	 * another VMID while they remain allocatable lets the HLOS touch
+	 * memory owned by the DSP and hangs the CPU.
 	 */
-	if (domain_id == ADSP_DOMAIN_ID) {
-		cctx->remote_heap_addr = res.start;
-		cctx->remote_heap_size = resource_size(&res);
+	if (fastrpc_has_dma_pool(rdev)) {
+		dma_addr_t dma_addr;
+		void *cookie;
+
+		cookie = dma_alloc_attrs(rdev, resource_size(&res), &dma_addr,
+					 GFP_KERNEL,
+					 DMA_ATTR_NO_KERNEL_MAPPING);
+		if (!cookie) {
+			dev_err(rdev, "failed to allocate reserved heap %pR\n",
+				&res);
+			return -ENOMEM;
+		}
+
+		if (dma_addr != res.start) {
+			dev_err(rdev,
+				"reserved heap allocated at %pad, expected %pa\n",
+				&dma_addr, &res.start);
+			dma_free_attrs(rdev, resource_size(&res), cookie,
+				       dma_addr, DMA_ATTR_NO_KERNEL_MAPPING);
+			return -ENOMEM;
+		}
+
+		cctx->remote_heap_cookie = cookie;
 	}

+	/*
+	 * Cache the region so its lifetime is tied to the rpmsg channel
+	 * instead of being controlled by userspace.  Both ADSP and SDSP
+	 * regions are cached for teardown.
+	 */
+	cctx->remote_heap_addr = res.start;
+	cctx->remote_heap_size = resource_size(&res);
+
 	if (!cctx->vmcount)
 		return 0;

 	src_perms = BIT(QCOM_SCM_VMID_HLOS);
-	return qcom_scm_assign_mem(res.start, resource_size(&res), &src_perms,
+	err = qcom_scm_assign_mem(cctx->remote_heap_addr,
+				  cctx->remote_heap_size, &src_perms,
 				  cctx->vmperms, cctx->vmcount);
+	if (err)
+		return err;
+
+	cctx->remote_heap_assigned = true;
+	return 0;
 }

 static void fastrpc_notify_users(struct fastrpc_user *user)
@@ -2713,9 +2817,6 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		return -EINVAL;
 	}

-	if (devm_of_reserved_mem_device_init(rdev))
-		dev_dbg(rdev, "no reserved DMA memory for FASTRPC\n");
-
 	vmcount = of_property_read_variable_u32_array(rdev->of_node,
 				"qcom,vmids", &vmids[0], 0, FASTRPC_MAX_VMIDS);
 	if (vmcount < 0)
@@ -2727,6 +2828,13 @@ static int fastrpc_rpmsg_probe(struct
rpmsg_device *rpdev)
 	if (!data)
 		return -ENOMEM;

+	rdev->dma_mask = &data->dma_mask;
+	dma_set_mask_and_coherent(rdev, DMA_BIT_MASK(32));
+	spin_lock_init(&data->lock);
+
+	if (devm_of_reserved_mem_device_init(rdev))
+		dev_dbg(rdev, "no reserved DMA memory for FASTRPC\n");
+
 	if (vmcount) {
 		data->vmcount = vmcount;
 		for (i = 0; i < data->vmcount; i++) {
@@ -2748,10 +2856,7 @@ static int fastrpc_rpmsg_probe(struct
rpmsg_device *rpdev)
 	kref_init(&data->refcount);
 	atomic_set(&data->ctx_seq, 0);

-	rdev->dma_mask = &data->dma_mask;
-	dma_set_mask_and_coherent(rdev, DMA_BIT_MASK(32));
 	INIT_LIST_HEAD(&data->users);
-	spin_lock_init(&data->lock);
 	idr_init(&data->ctx_idr);
 	data->domain_id = domain_id;
 	data->rpdev = rpdev;
@@ -2809,10 +2914,15 @@ err_depopulate:
 	spin_unlock_irqrestore(&data->lock, flags);

 	of_platform_depopulate(rdev);
+	fastrpc_release_reserved_mem(data, rdev);
+	rdev->dma_mask = NULL;
 	fastrpc_channel_ctx_put(data);
 	return err;

 err_free_data:
+	fastrpc_release_reserved_mem(data, rdev);
+	rdev->dma_mask = NULL;
+	dev_set_drvdata(&rpdev->dev, NULL);
 	kfree(data);
 	return err;
 }
@@ -2836,25 +2946,7 @@ static void fastrpc_rpmsg_remove(struct
rpmsg_device *rpdev)
 		fastrpc_notify_users(user);
 	spin_unlock_irqrestore(&cctx->lock, flags);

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
+	fastrpc_release_reserved_mem(cctx, &rpdev->dev);

 	of_platform_depopulate(&rpdev->dev);

-- 
2.56.1
