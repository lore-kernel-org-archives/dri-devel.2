Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2671B606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:16:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oqC9eJ2R
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0B68B10F1A9;
	Mon, 30 Nov 2026 15:16:39 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB5A010E156
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 01:18:03 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bba5e17728so36335735e9.2
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 17:18:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795915082; x=1796519882; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=tl4kIay33mipDRaM61u+EywfGNCnygE2i6xUjT3lGA0=;
 b=oqC9eJ2RwLlho2oV73VUHFXLgJ4Bg0ykeI1g8fjXU5+biJNqip1zRAggDE3Dqp8sZ/
 9E4nUp2QVL25jr6koUz3PUe6fo4cQiSUOl+UYHo1SkltAIq/EXLyZAhWKNNSLpZDN0VH
 cyflpFCS2p1xn1pCVqrWNaT40jaiBO2RpdysIgnmG/IXaQmKZuoQWsebmt9xAiPOkAt0
 EIhjLKftUAVuryolHJzIFPJH9+13tBrI3u/oAcrLdc25jinQgBb/YS5B+AdwVbM7bFwy
 a/NFc5MoxCJpWJd6Qd3JPwSMfj5jubW7uIM1jhxphyU/Oi7y63vIRlF96CXPqiX7oy/p
 357A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795915082; x=1796519882;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tl4kIay33mipDRaM61u+EywfGNCnygE2i6xUjT3lGA0=;
 b=pgPuuBT9GQqBNSN/i/+Ytzt1rc3vPtL2+Vljc+yo5L2iUsDG16cNUKS0b5WnhNh4vs
 rqGKJYMQ6gV4wpWWAjS6nXsWp16zq7iH9NtUHeFRdYC/fdMiv2I4oKKZp84xpr75gXy9
 iH0FULYp0TkX0qVavDflttO8bG6+cEJhRKlBkj9xUbs0d/1BAKRsUKllU+J8tJiWdILH
 HYd+ndNUowBkAcPE8dr02bMO5nDiebydP+KTxy1/owh0O2aKZ5wFhaik6qpSpPPCg3rC
 z+hRHv+wqwl3uJ0VToOPZSKz+RB0B7xIoR8rpfYl9+P465nh0+nAqOSsqfpuv2Rfivm8
 dDDw==
X-Forwarded-Encrypted: i=1;
 AL+hErHnO0/YD+ohNm3F5B10mIHgQTsrN7oI79O1q2QezBMxrZDYpfXBSD3TXEXxVF0ZuUrE13/+b36f7L4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z87BbWd9v4oS+D3aqTv/xL1323LzI/bssuqIuBedxHO4EsPhSoN
 BkkQ4HQNzv5hxuW3Ttoz+GJ3lHL9WKfrtYIwfxTRlN5Dr8qBFjELRDxq
X-Gm-Gg: AZFdTZcb+kpsD7r1cN4UTiBtyESNHKUOpEmrJaILJtkmG438QP0aO/zKumULPLXDFNw
 1WrOyQoXnGiu58byTtONiDiEcG3OLpIxEcOcMJkWWpXZUSCFqcrdop3yfsB4erbgJ+NJIRlg6wF
 52gv92oagVCiJ7Wh0MBLVVkpQGE+DGLltHFI+Z1cKVIFbNJTDl7BrW8aoS67qh155xyc4zt/oAJ
 K/RGWedFmWyWEtby8wp+7cY3ep7cCdhasj/5jYAg0LDkoCyGHpvOasvAiJy5g7JVaRcX+n1JM8z
 aVrcrqLA546XFZ10Sh4b3A565lyTQ0h2+It3qXYmwRHISdMd4Paw4d3nPf6irOzqqpLOKUhMod+
 KLlcphzh/cT2W0J3zQ8CMyfRA0FLubW+URDjhvFW7C/mPFLJyBS7f4snVGn6UNV3MJQmcidf6tf
 fQphqFP8ERQ7odLvIZu8QmeRBWXvrR5UZeHYZX4KRqipxqjiVlfbRCPrgbP5BIEJK543ztoJYI0
 BSOJxi7rvcAJhNDyY/saCT0KjNcYMzkqfKC0H/MoV4PqIzzFnJgvH6Jx5V3Nz2oQ6q2EVtQ4kNQ
 0xzrtuzMTgch83+ZXEgB1vNsU+FX1RYyatiGGFgKSKXCJ4QjaNrnvN4C9NLBy5uewt5Fe7GcE58
 A
X-Received: by 2002:a05:600c:468c:b0:4bb:6d61:af7c with SMTP id
 5b1f17b1804b1-4bb88944bf5mr572834705e9.35.1795915081911; 
 Sat, 28 Nov 2026 17:18:01 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de.
 [188.245.103.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884ab091sm1125159865e9.11.2026.11.28.17.17.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 17:18:00 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Vladimir Bely <vlwwwwww@gmail.com>, stable@vger.kernel.org
Subject: [PATCH v2] drm/msm/gem: defer shared GPU VM teardown until last VMA
 user
Date: Sun, 29 Nov 2026 04:17:58 +0300
Message-ID: <20261129011759.1025516-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129000944.986285-1-vlwwwwww@gmail.com>
References: <20261129000944.986285-1-vlwwwwww@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_LOCAL_NOVOWEL,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On GPUs without per-process pagetables (a2xx-a5xx), every context shares
priv->gpu->vm.  When a buffer is shared between two processes (for example,
an app and a compositor via dma-buf), closing the handle in one process
calls msm_gem_close() -> put_iova_spaces(obj, ctx->vm, ...), which tears
down the single shared GPU VMA while the other process is still rendering
with it.  On Adreno 306 (MSM8916), this triggers continuous GPU IOMMU
faults and display corruption.

Skip the per-handle teardown in msm_gem_close() when ctx->vm is the shared
priv->gpu->vm, and instead tear down that mapping in msm_gem_vma_put() once
vma_ref drops to zero — matching how the shared priv->kms->vm is already
handled.  Check has_vma() before waiting on fences or locking priv->gpu->vm
so GPUs with per-process pagetables pay no extra cost.

After waiting unlocked for fences, re-check both vma_ref and fence
signaling under msm_gem_lock_vm_and_obj() before calling put_iova_spaces()
so a concurrent msm_gem_vma_get() (or a get/submit/put cycle) cannot race
with teardown.  Also re-check vma_ref under the lock for priv->kms->vm.

Fixes: 111fdd2198e6 ("drm/msm: Add drm_gpuvm support")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
Changes in v2:
- Re-check vma_ref after the unlocked dma_resv_wait_timeout() and again
  under msm_gem_lock_vm_and_obj() for both priv->gpu->vm and priv->kms->vm
  to close the TOCTOU race with concurrent msm_gem_vma_get() (reported by
  Sashiko AI review).
- Re-check dma_resv_test_signaled() under the lock and loop if a new fence
  was added during an ABA vma_get/submit/vma_put cycle.

 drivers/gpu/drm/msm/msm_gem.c | 60 ++++++++++++++++++++++++++++++++++-
 1 file changed, 59 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/msm_gem.c b/drivers/gpu/drm/msm/msm_gem.c
index 6ee0e7d14..191089304 100644
--- a/drivers/gpu/drm/msm/msm_gem.c
+++ b/drivers/gpu/drm/msm/msm_gem.c
@@ -53,8 +53,23 @@ static int msm_gem_open(struct drm_gem_object *obj, struct drm_file *file)
 static void put_iova_spaces(struct drm_gem_object *obj, struct drm_gpuvm *vm,
 			    bool close, const char *reason);
 
+static bool has_vma(struct drm_gem_object *obj, struct drm_gpuvm *vm)
+{
+	struct drm_gpuvm_bo *vm_bo;
+
+	guard(gem_lock)(obj);
+
+	drm_gem_for_each_gpuvm_bo(vm_bo, obj) {
+		if (vm_bo->vm == vm)
+			return true;
+	}
+
+	return false;
+}
+
 static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
 {
+	struct msm_drm_private *priv = obj->dev->dev_private;
 	struct msm_context *ctx = file->driver_priv;
 	struct drm_exec exec;
 
@@ -69,6 +84,15 @@ static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
 	if (!ctx->vm)
 		return;
 
+	/*
+	 * Without per-process pagetables, all contexts share priv->gpu->vm,
+	 * so tearing down the VMA on handle close would break other users of
+	 * an imported/shared buffer.  Leave it to msm_gem_vma_put() once the
+	 * last user is gone.
+	 */
+	if (priv->gpu && ctx->vm == priv->gpu->vm)
+		return;
+
 	/*
 	 * VM_BIND does not depend on implicit teardown of VMAs on handle
 	 * close, but instead on implicit teardown of the VM when the device
@@ -105,6 +129,39 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
 	if (atomic_dec_return(&to_msm_bo(obj)->vma_ref))
 		return;
 
+	/*
+	 * Without per-process pagetables, every context maps the object in
+	 * the shared global GPU VM, see msm_gem_close().  Drop that mapping,
+	 * and the reference it holds on the object, once the last user is
+	 * gone.  Check has_vma() first so GPUs with per-process pagetables
+	 * don't wait on fences or lock the global GPU VM.
+	 */
+	if (priv->gpu && priv->gpu->vm && has_vma(obj, priv->gpu->vm)) {
+		struct drm_exec exec;
+
+		for (;;) {
+			dma_resv_wait_timeout(obj->resv,
+					      DMA_RESV_USAGE_BOOKKEEP, false,
+					      MAX_SCHEDULE_TIMEOUT);
+			if (atomic_read(&to_msm_bo(obj)->vma_ref))
+				return;
+
+			msm_gem_lock_vm_and_obj(&exec, obj, priv->gpu->vm);
+			if (atomic_read(&to_msm_bo(obj)->vma_ref)) {
+				drm_exec_fini(&exec);
+				return;
+			}
+			if (dma_resv_test_signaled(obj->resv,
+						   DMA_RESV_USAGE_BOOKKEEP)) {
+				put_iova_spaces(obj, priv->gpu->vm, true,
+						"vma_put");
+				drm_exec_fini(&exec);
+				break;
+			}
+			drm_exec_fini(&exec);
+		}
+	}
+
 	if (!priv->kms)
 		return;
 
@@ -112,7 +169,8 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
 	struct drm_exec exec;
 
 	msm_gem_lock_vm_and_obj(&exec, obj, priv->kms->vm);
-	put_iova_spaces(obj, priv->kms->vm, true, "vma_put");
+	if (!atomic_read(&to_msm_bo(obj)->vma_ref))
+		put_iova_spaces(obj, priv->kms->vm, true, "vma_put");
 	drm_exec_fini(&exec);     /* drop locks */
 #endif
 }
-- 
2.43.0

