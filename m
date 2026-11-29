Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D95606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:17:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BzU2lUeZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C48B10F1B7;
	Mon, 30 Nov 2026 15:17:39 +0000 (UTC)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6001E10E512
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 09:00:18 +0000 (UTC)
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4a5b2be99a8so74746395e9.2
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 01:00:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795942816; x=1796547616; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=BjRdAvV7vfpefgvPjOIwn3YOZ/jl6nYphxqQ3ULCIJ8=;
 b=BzU2lUeZy70gEL/gk5dcI10eFf5RbwGsuhPIx6/pCTrwSOtTJKzYQHrD6p5GOEh0te
 qaMz/vOaZG99h2+A0S+FYc2lUNl6GFkaQjhk5y4NnIoq+7kduWsk7az2TChzXHMcaiD8
 WG726R/OYpivVCM4gTjgZod+J7//kXIZB4Rh/pmw5rh4EgGEBvm1U2B/oKu988OF5euK
 UI6hMP2iaRw1FFMWgOLWtpzu+yWQlVKvXAxkQfImmoZbMdjMzvjrm+Hz1Nmr33hETvaE
 7zBwIQfadL8bLrsVrya5ywxjnR6DnpsxJ/1q9ki7R6hnQBivxR3w2dzJAYPifJOHjNfS
 9M7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795942816; x=1796547616;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BjRdAvV7vfpefgvPjOIwn3YOZ/jl6nYphxqQ3ULCIJ8=;
 b=Z+XFXBxqqko13qgrQyoSHuQaPFSIToZdAy7L0R/fQ8AKonA3H5Qd+cPr/Clr/JDlyP
 6Tsqb0nlIPGhpwtyBZLuzeVnI72F5sr0Hu9NePyV6CNkUlSZ4xiONnMuvCLmeTKU7zXo
 UoLg4Jn8ejxCbmK3YdU7P46rfRxnn9kuw6DLIGD1eiG/G6kxfYL9FJTjhwitHuv0o7ig
 mFNfy+g7uito1WQteXeMCYn+z/5AlS0Zqsx0RJ/xsBSH1+5xNCEuqyO3sKqK7QMoHX1E
 cZjgi2KXSoTBnVuxYyCc2pMzFG1TW4LUjbEcqmMGQtFZr3IhLr2smTn06fWOFn75JgDM
 c5KA==
X-Forwarded-Encrypted: i=1;
 AL+hErEmHqo1qAlIRDZmA0jOHVn9lsPmw6YvBS2KuGun6InNNTEdeZQdiXzEckvk4ls70XFgcvKZsWw+uAU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+e7DtUsXWChBWplJVhQom4eO7kj886ha2eHAxZOgjQ2BKvk+xO
 jPv3i02zASFxF9kFdmHgnQDUEO6X9nCJ7NoHHL6SymIMaidS7gNBpfR+
X-Gm-Gg: AZFdTZeWgFfH9Uf40yN2G4qjkQO6s81y7eO0McMHl0OE0kck847RuZarakiXDHYceY/
 vDFkB179eqayAIOLJWTcOA883nyvnCwcmkKukFRFoYe/ouGhPk2cTESP/0QUdQVSw9jh3B3GiE/
 fCwtrQoiCqwyaQPd6kAyGFSY+dbWN0/uauTFqGpMHBOpKDBw7Zn0Rf60bldnujK9URGrxdYoplD
 gzxqhDCbpB+WcepP6KeP87jdEeApHnE7RRx0FCZ5m6hfrPZ/fDyJzBGn+RtPjRJkaDQ9PxS513I
 vuM9zEyb4GLLPLmoJXVFIxesTOkjZ1Aqwc2D1ijg3NGHz7oh4nK2KmrzhSoOeUcoCHMc9NZVTJU
 RvqUuCAL/lFEa0mySRVGEk4xmKXgSXI6Tm8d0umBFPvy8Zqna0oZh39D2BsayuGKyxVSpeQZc6s
 ATjACJyBbrydWtWFrk6TpWQ0bceyyvh10zfhqlyBw82IRUZzVx9fQRnBGZ4M9JMua2kYz0eDnmY
 /HHa1Pl7EI5V90NG9eImG8PFSGUP0JeAKYp/ABJoJeJdQtCm9gBIvLAjnp27WVHTJMszwuqoIWx
 4bfwur1rss/BsYByVTkp4z4MG/qWKgNC2+BVOiOtN/cQA6bKPSvlLk9oOq37bWxImMWP608eFO9
 XB7K6x1qAGO2XdQYkxmvG
X-Received: by 2002:a05:600c:800e:b0:4bb:7757:fe58 with SMTP id
 5b1f17b1804b1-4bb8881b9d7mr618645645e9.19.1795942815326; 
 Sun, 29 Nov 2026 01:00:15 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de.
 [188.245.103.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8538b2c5sm818074695e9.5.2026.11.29.01.00.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 01:00:14 -0800 (PST)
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
Subject: [PATCH v3] drm/msm/gem: defer shared GPU VM teardown until last VMA
 user
Date: Sun, 29 Nov 2026 12:00:12 +0300
Message-ID: <20261129090012.183245-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129011759.1025516-1-vlwwwwww@gmail.com>
References: <20261129011759.1025516-1-vlwwwwww@gmail.com>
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

Fixes: 111fdd2198e6 ("drm/msm: drm_gpuvm conversion")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
Changes in v3:
- Use msm_gem_lock()/msm_gem_unlock() directly in has_vma() instead of
  guard(gem_lock) so the patch builds on v7.4/drm-misc-next/stable trees
  as well as msm-next (reported by kernel test robot and Sashiko AI).
- Fix the commit subject in the Fixes: trailer.

Changes in v2:
- Re-check vma_ref after the unlocked dma_resv_wait_timeout() and again
  under msm_gem_lock_vm_and_obj() for both priv->gpu->vm and priv->kms->vm
  to close the TOCTOU race with concurrent msm_gem_vma_get() (reported by
  Sashiko AI review).
- Re-check dma_resv_test_signaled() under the lock and loop if a new fence
  was added during an ABA vma_get/submit/vma_put cycle.

 drivers/gpu/drm/msm/msm_gem.c | 63 ++++++++++++++++++++++++++++++++++-
 1 file changed, 62 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/msm_gem.c b/drivers/gpu/drm/msm/msm_gem.c
index 6ee0e7d14..d224082cd 100644
--- a/drivers/gpu/drm/msm/msm_gem.c
+++ b/drivers/gpu/drm/msm/msm_gem.c
@@ -53,8 +53,26 @@ static int msm_gem_open(struct drm_gem_object *obj, struct drm_file *file)
 static void put_iova_spaces(struct drm_gem_object *obj, struct drm_gpuvm *vm,
 			    bool close, const char *reason);
 
+static bool has_vma(struct drm_gem_object *obj, struct drm_gpuvm *vm)
+{
+	struct drm_gpuvm_bo *vm_bo;
+	bool found = false;
+
+	msm_gem_lock(obj);
+	drm_gem_for_each_gpuvm_bo(vm_bo, obj) {
+		if (vm_bo->vm == vm) {
+			found = true;
+			break;
+		}
+	}
+	msm_gem_unlock(obj);
+
+	return found;
+}
+
 static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
 {
+	struct msm_drm_private *priv = obj->dev->dev_private;
 	struct msm_context *ctx = file->driver_priv;
 	struct drm_exec exec;
 
@@ -69,6 +87,15 @@ static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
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
@@ -105,6 +132,39 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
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
 
@@ -112,7 +172,8 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
 	struct drm_exec exec;
 
 	msm_gem_lock_vm_and_obj(&exec, obj, priv->kms->vm);
-	put_iova_spaces(obj, priv->kms->vm, true, "vma_put");
+	if (!atomic_read(&to_msm_bo(obj)->vma_ref))
+		put_iova_spaces(obj, priv->kms->vm, true, "vma_put");
 	drm_exec_fini(&exec);     /* drop locks */
 #endif
 }

base-commit: dca2f1b25860f8caa0406f858e76a3a21671a012
-- 
2.43.0

