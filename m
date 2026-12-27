Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3D53606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fY+W326j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6980210EA55;
	Sun, 27 Dec 2026 17:19:55 +0000 (UTC)
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com
 [209.85.219.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A86F510E999
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 02:14:32 +0000 (UTC)
Received: by mail-qv1-f48.google.com with SMTP id
 6a1803df08f44-926505c05cbso33300446d6.3
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 18:14:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798337671; x=1798942471; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=zd5uMvFtyYA5ddervsDqXalvD7rqtVuzPzhW8sKcL2E=;
 b=fY+W326jGhB0I2MrN6Id9YANSFy0EwQHZrz2pOnNqkwwGyTdlLVrTEgJyyDc3DJL68
 f3r9Vmyn+ggC3Mj7tNEUAdkyvOMWb2ayneXifYEUvB2eMCweBcFSogp/QVjVxgHICtrf
 TtRVXfVU6yaoNFXuK88+KumClPkOkBsmUv9JkG22Lay/gedWE2YULIX48amhxe+h2yIr
 QMHZ87D58mxC3bl9w6s1l7UJ8Wf1Udt+fZJX0zOeseSZn/GFn+8Ffjq1mQ2VCMd01H3Q
 8lG7hsfaw8vdsYbfOr1mTEP//CHaIl19owOvTCtDWL0WMnbNZ4GosI8/KbDRmYL3GhAt
 QZRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798337671; x=1798942471;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=zd5uMvFtyYA5ddervsDqXalvD7rqtVuzPzhW8sKcL2E=;
 b=2XPc4nuYNj/Zhs89XLyN7H54H50aiTwY0VPlumO0s+MxXo3nTmVX/bAM5EYwXbO3iD
 g4pbb+e1Ww5GF3naNnurC6oTGPHdbDDEHLP3XAcUMIg3nVZYX1mhNtOkv/nbOi9USRlD
 pGsiqMAf+uMVnUtbt+SG5oy3DYxn2zfkQoXFyqIpRAOjscg7llU+SYAhiKYldHXFiIdI
 psRwZG0RLTJWgeVklhSk8TtF+bZjDzJdzXpwxDsdtmJZsaGeLEvnKKztcXv1G2IKbYCq
 ToFjw/6PbD7W/UrH8C/DRSxczBs9KXg2fkLSehXSCBQd5Jgtvxl8Ahvzlh2nk3hj8Kg3
 ScTA==
X-Forwarded-Encrypted: i=1;
 AL+hErFItjcCd+cm3B37xR3LL5f++u3OYSg2m0EZWOLzsYoU8tbcOhS8HkrtK5BEuGX2K8PQu/VUp/iWvfk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGpXqQBj5afIvLVR566ejQjFGnW8S86nwcAUvEb6nhHi8GmZwlS
 syG+92NNyzyp51RvaIJWJjBhfMLEDNDvUHPWs4+QMBT1vBpL0Xz80/rN
X-Gm-Gg: AZFdTZfTDk9QRUTpwYu5HYBMZRFhtQa4F7flN2/jeaTPXC4/wgbu9LWgd5dPGtPUDXE
 yAMs3479WEe7p/5BE1da/lfHcZpo4Rf2PkSb7NRdwHmdb1XLezVQB4kzRzgf8zcj09KnOFwwq5j
 dGlIS5aApZppGbfPoHGeWenGMjynolcbMMQImQ5BzdkCLnkokQnNQGd0I/anFVxp8Ga7AHgfsjR
 JIV8d+Yu7cwJ89LwCTqxzgMdBoDML0Xm+RcY78BBjybY/8nwkYQ9UyU8vJZC8DEnjtA+8HT4dcz
 ruwpB4s0AeC1gTOCevyc9p26iJk6d6uVggTdA1bPxj4UF/b7FBe2gkBU1BUIG1WydcRtABmKKbM
 W8uBS1hLoSMM+sYDz8+7XPeRZrOrzYu+Y7ecMuYd3V8ELJmWVKy1hnKk+Nz5hh9kyNgWn+qEHbL
 1rE+9w2pmYXJYbV7QIhWdLF7a0oP47bkRBhQahsacIWAASZDYYZPlW66gQDP3eFqHyL2Dn3/i20
 jZ77HnNXHjD2ROr2N/Jd+Cb6waKhX3fu+LZb7EW2vTfFCGzIGLmzsWWt55M5k4nMk7j8ARsjLx7
 ZsOC1mBsPAy30mWj+OFJZUvV9ssUp0b7Uo8izgdXvvVOutyJKWgge/T8ikxVmg2AsK9X6qXZzn2
 oC2G9ra06y3d6k9lpJyae9GlsZVQfpK/dHcqFJTXd5X+Mg9kCTDvQsh4Jo5bzVM32l44QU491Cv
 sorPrldRqaahkveHW6cTwwWuiTMkLhviAQ+kAaRwA8PN0Ll60QU1eB
X-Received: by 2002:a05:6214:1c44:b0:926:5309:7c97 with SMTP id
 6a1803df08f44-92653097e40mr206972516d6.20.1798337670986; 
 Sat, 26 Dec 2026 18:14:30 -0800 (PST)
Received: from [192.168.0.30] (modemcable047.139-175-137.mc.videotron.ca.
 [137.175.139.47]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9248fb96536sm161019866d6.4.2026.12.26.18.14.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 26 Dec 2026 18:14:29 -0800 (PST)
From: Olivier Pinard <olivierpinard92@gmail.com>
X-Google-Original-From: Olivier Pinard <OlivierPinard92@gmail.com>
Message-ID: <4b5c104d-0ed1-41cf-9915-63a80c2a2b0f@gmail.com>
Date: Sat, 26 Dec 2026 21:13:58 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [PATCH v2] drm/msm/gem: Don't unmap shared buffers from a shared GPU
 VM on close
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <cf4cb481-f091-4696-b265-9fe3c63f799b@gmail.com>
Content-Language: en-US
In-Reply-To: <cf4cb481-f091-4696-b265-9fe3c63f799b@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:19:51 +0000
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

GPUs without per-process address spaces (a2xx to a5xx) use one VM,
gpu->vm, for every context. msm_gem_close() tears down the buffer's VMA
in ctx->vm, so when one process closes its handle, the mapping also
disappears for every other process that still uses the buffer. Userspace
caches the iova, so the other process keeps submitting jobs with an
address that is no longer mapped.

With a Wayland compositor this happens whenever a client exits while its
last buffer is still on screen. On a Samsung Galaxy S5 (Adreno 330),
starting and closing glmark2 windows under Hyprland gives a burst of

  *** fault: iova=         6ed87c0, flags=0

at addresses spread over the size of the closed window's buffer, then
"hangcheck detected gpu lockup", from which the GPU does not recover.

Newer GPUs are affected as well if creating the per-process VM fails,
because the context then falls back to gpu->vm.

Mark gpu->vm as shared, leave its VMAs alone in msm_gem_close(), and tear
them down when the last handle or dma-buf is gone. This can't be left to
msm_gem_free_object(), because the VMA holds a reference to the object.

Count handles and dma-bufs separately from vma_ref, which framebuffers
hold as well. They only need the VMA in kms->vm, and their cleanup should
not have to wait for the GPU.

Fixes: 111fdd2198e6 ("drm/msm: drm_gpuvm conversion")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Olivier Pinard <OlivierPinard92@gmail.com>
---
v1: https://lore.kernel.org/linux-arm-msm/cf4cb481-f091-4696-b265-9fe3c63f799b@gmail.com/

Changes in v2, after the Sashiko review of v1 and a comment from Derek
Ross:
- Mark gpu->vm as shared instead of looking at create_private_vm, so that
  the fallback on a6xx and later is covered. priv->gpu isn't used any more.
- Count handles and dma-bufs separately from vma_ref, so that framebuffer
  cleanup doesn't wait for the GPU.
- Check the count again under the locks, in case the object was opened
  again, and wait once more there for a submit that was in progress.
- Do nothing if the locks can't be taken, or if the object has no VMA in
  the shared VM.

The release of the last dma-buf can still wait for the GPU, as
msm_gem_close() already does.

Tested on an Adreno 330 only (Samsung Galaxy S5, MSM8974 Pro), on 7.3.10
with GPU runtime PM and an A330 power-up fix that isn't in mainline: 331
glmark2 windows opened and closed under Hyprland without a fault or
lockup, and the number of GEM objects stayed level. With PROVE_LOCKING, 19
more windows and no report. The fallback on a6xx and later is untested.
This version, on msm-next, is build-tested only (arm and arm64, W=1).

 drivers/gpu/drm/msm/msm_gem.c       | 76 ++++++++++++++++++++++++++++-
 drivers/gpu/drm/msm/msm_gem.h       | 19 ++++++++
 drivers/gpu/drm/msm/msm_gem_prime.c |  4 +-
 drivers/gpu/drm/msm/msm_gpu.c       |  1 +
 4 files changed, 96 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem.c b/drivers/gpu/drm/msm/msm_gem.c
index 6ee0e7d146..eb41eecc36 100644
--- a/drivers/gpu/drm/msm/msm_gem.c
+++ b/drivers/gpu/drm/msm/msm_gem.c
@@ -45,7 +45,7 @@ static void update_ctx_mem(struct drm_file *file, ssize_t size)
 
 static int msm_gem_open(struct drm_gem_object *obj, struct drm_file *file)
 {
-	msm_gem_vma_get(obj);
+	msm_gem_share_get(obj);
 	update_ctx_mem(file, obj->size);
 	return 0;
 }
@@ -59,7 +59,7 @@ static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
 	struct drm_exec exec;
 
 	update_ctx_mem(file, -obj->size);
-	msm_gem_vma_put(obj);
+	msm_gem_share_put(obj);
 
 	/*
 	 * If VM isn't created yet, nothing to cleanup.  And in fact calling
@@ -77,6 +77,10 @@ static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
 	if (msm_context_is_vmbind(ctx))
 		return;
 
+	/* Other contexts may still use the VMA, see msm_gem_share_put() */
+	if (to_msm_vm(ctx->vm)->shared)
+		return;
+
 	/*
 	 * TODO we might need to kick this to a queue to avoid blocking
 	 * in CLOSE ioctl
@@ -117,6 +121,74 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
 #endif
 }
 
+/* Returns a reference to the shared GPU VM if obj has a VMA in it */
+static struct drm_gpuvm *get_shared_vm(struct drm_gem_object *obj)
+{
+	struct drm_gpuvm *vm = NULL;
+	struct drm_gpuvm_bo *vm_bo;
+
+	msm_gem_lock(obj);
+	drm_gem_for_each_gpuvm_bo (vm_bo, obj) {
+		if (to_msm_vm(vm_bo->vm)->shared) {
+			vm = drm_gpuvm_get(vm_bo->vm);
+			break;
+		}
+	}
+	msm_gem_unlock(obj);
+
+	return vm;
+}
+
+/*
+ * Get/put for the VMA in the shared GPU VM
+ *
+ * Userspace of any context may have cached the iova, so the VMA has to stay
+ * until the last handle and dma_buf are gone.
+ */
+
+void msm_gem_share_get(struct drm_gem_object *obj)
+{
+	atomic_inc(&to_msm_bo(obj)->share_ref);
+	msm_gem_vma_get(obj);
+}
+
+void msm_gem_share_put(struct drm_gem_object *obj)
+{
+	struct msm_gem_object *msm_obj = to_msm_bo(obj);
+	struct drm_gpuvm *vm;
+	struct drm_exec exec;
+
+	msm_gem_vma_put(obj);
+
+	if (atomic_dec_return(&msm_obj->share_ref))
+		return;
+
+	vm = get_shared_vm(obj);
+	if (!vm)
+		return;
+
+	/* Do most of the waiting without blocking other users of the VM */
+	dma_resv_wait_timeout(obj->resv, DMA_RESV_USAGE_BOOKKEEP, false,
+			      MAX_SCHEDULE_TIMEOUT);
+
+	if (msm_gem_lock_vm_and_obj(&exec, obj, vm))
+		goto out_unlock;
+
+	/* The object may have been opened again before we got the locks */
+	if (atomic_read(&msm_obj->share_ref))
+		goto out_unlock;
+
+	/* Catch a submit that was still in progress when we waited */
+	dma_resv_wait_timeout(obj->resv, DMA_RESV_USAGE_BOOKKEEP, false,
+			      MAX_SCHEDULE_TIMEOUT);
+
+	put_iova_spaces(obj, vm, true, "share_put");
+
+out_unlock:
+	drm_exec_fini(&exec);     /* drop locks */
+	drm_gpuvm_put(vm);
+}
+
 static void update_lru_active(struct drm_gem_object *obj)
 {
 	struct msm_drm_private *priv = obj->dev->dev_private;
diff --git a/drivers/gpu/drm/msm/msm_gem.h b/drivers/gpu/drm/msm/msm_gem.h
index 3825e8f07a..74fb6edb63 100644
--- a/drivers/gpu/drm/msm/msm_gem.h
+++ b/drivers/gpu/drm/msm/msm_gem.h
@@ -137,6 +137,14 @@ struct msm_gem_vm {
 	/** @managed: is this a kernel managed VM? */
 	bool managed;
 
+	/**
+	 * @shared: is this gpu->vm?
+	 *
+	 * Every context uses it on GPUs without per-process address spaces,
+	 * and any context can fall back to it on the others.
+	 */
+	bool shared;
+
 	/**
 	 * @unusable: True if the VM has turned unusable because something
 	 * bad happened during an asynchronous request.
@@ -259,11 +267,22 @@ struct msm_gem_object {
 	 * torn down.
 	 */
 	atomic_t vma_ref;
+
+	/**
+	 * @share_ref: Number of open userspace handles and dma_buf exports.
+	 *
+	 * Like @vma_ref, but without the framebuffers, which don't use the
+	 * GPU.  When it drops to zero, the VMA in the shared GPU VM will be
+	 * torn down.
+	 */
+	atomic_t share_ref;
 };
 #define to_msm_bo(x) container_of(x, struct msm_gem_object, base)
 
 void msm_gem_vma_get(struct drm_gem_object *obj);
 void msm_gem_vma_put(struct drm_gem_object *obj);
+void msm_gem_share_get(struct drm_gem_object *obj);
+void msm_gem_share_put(struct drm_gem_object *obj);
 
 int msm_gem_prot(struct drm_gem_object *obj);
 int msm_gem_pin_vma_locked(struct drm_gem_object *obj, struct drm_gpuva *vma);
diff --git a/drivers/gpu/drm/msm/msm_gem_prime.c b/drivers/gpu/drm/msm/msm_gem_prime.c
index e1e74e9b7e..0df410d70d 100644
--- a/drivers/gpu/drm/msm/msm_gem_prime.c
+++ b/drivers/gpu/drm/msm/msm_gem_prime.c
@@ -47,7 +47,7 @@ static void msm_gem_dmabuf_release(struct dma_buf *dma_buf)
 {
 	struct drm_gem_object *obj = dma_buf->priv;
 
-	msm_gem_vma_put(obj);
+	msm_gem_share_put(obj);
 	drm_gem_dmabuf_release(dma_buf);
 }
 
@@ -91,7 +91,7 @@ struct dma_buf *msm_gem_prime_export(struct drm_gem_object *obj, int flags)
 	if (to_msm_bo(obj)->flags & MSM_BO_NO_SHARE)
 		return ERR_PTR(-EPERM);
 
-	msm_gem_vma_get(obj);
+	msm_gem_share_get(obj);
 
 	struct drm_device *dev = obj->dev;
 	struct dma_buf_export_info exp_info = {
diff --git a/drivers/gpu/drm/msm/msm_gpu.c b/drivers/gpu/drm/msm/msm_gpu.c
index 9c4b07ed4c..1de279a436 100644
--- a/drivers/gpu/drm/msm/msm_gpu.c
+++ b/drivers/gpu/drm/msm/msm_gpu.c
@@ -1016,6 +1016,7 @@ int msm_gpu_init(struct drm_device *drm, struct platform_device *pdev,
 		ret = PTR_ERR(gpu->vm);
 		goto fail;
 	}
+	to_msm_vm(gpu->vm)->shared = true;
 
 	memptrs = msm_gem_kernel_new(drm,
 		sizeof(struct msm_rbmemptrs) * nr_rings,

base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
-- 
2.98.0

