Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C62B606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HBK2VvEt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0EDA510EA40;
	Sun, 27 Dec 2026 17:19:53 +0000 (UTC)
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com
 [209.85.222.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 98A5310E1D4
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 04:27:49 +0000 (UTC)
Received: by mail-qk1-f176.google.com with SMTP id
 af79cd13be357-94bc68130cfso463182285a.2
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 20:27:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798345667; x=1798950467; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=iszdOrAPNKFEAnHiXOteoJby6xuBqoYLzoc0VxvT0Fk=;
 b=HBK2VvEtWEUnSKhC4tR7vpfLx+8ObagsXvR4e8eWGvd/oUTFRVvuK0x5OrF46A+hrR
 VEhhNxsR7E6YG7ko/7+5tVpZiV+QJpAff87m0tbZmZYu7VT08OOtt/em4YLlVBdoW1A0
 DQPgFROM71Xjpu9h2LKrd9Jp/fW8dIp3/ZtyyBqH33dL+6slTKhr0e331X+64Bq1y+Do
 E1gyNs/+Uzs/BjhWCKGD95/bYYY74weEXoV1tI6RwiJ33Zm7ZwrCwMKRs1VbUMFzNa9A
 kKb5xeuKbTZ6mcoCuv/vzvfmdADBKEfaIZqQQF7tjbLTJJAyXPUkDaYPbzGeczTSi1ab
 kamA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798345667; x=1798950467;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=iszdOrAPNKFEAnHiXOteoJby6xuBqoYLzoc0VxvT0Fk=;
 b=odsoVRq01tZxUKMRhjQ/BN2NfGtFjO0EyjU/EgUx8oJ4SqMnAJz1z+bxKX4xiiwTp4
 ZmqKsz/JAGRS89qauxVO5pFOBwilMIpv4GxXyMBhOGNHG0hcxZ8/z20D5oe+x8ru0mWM
 Y33k/k+lPDBeLbzWWAc1TyF41LSMr4s68YrG4ScKGN4dOoshew9S78t9W+HLkO23R87V
 Z87W4Vyrsc1dgGOsz7/8pNprwC0NFR/YqgaLErPhq3vHHqOYjCcO/DzBdrDQ6EEyAObs
 bo6nHYEIUXnQ+HFqiEfaGB65g3GOKTa9o3RBn4wDuYMhCP+jaHAL/zcJi2+jEC9C2pWV
 RJ3Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFUm9Z2IaRw2jAN1GmOnlwG9wQ7ythnLfy9ssTqZPy+MCWrY1rKR8SI2tDv/FbG3p7WkTq2W915ROg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF25vldnVo/+P7EDDVF+IcXXD0vyduRXK87s8jA8+Eo9bbmGvB4
 FvCoT9U6DrdDpHzrcJOvUpgknrU9sCwIblM47np+2o+AnbgEkguZk5WY
X-Gm-Gg: AZFdTZfyKlyYwmdChR03dHXmCw3M5QPvfmCBLHGImZMN2QFgjKJQNVA6k89Dkm7J39I
 vGWca0lNdKIO7rzs1Ay/0j/M1MHXuWCOwFY2f5ilaWuX6sv4azLXPtZMdPRGCZFBVDIrDnwrcE7
 IGvsUYTnup6CdmmAD2cyGElnB9hZOGIoRM1YkqqY8oIDya8qQv8S+ZFoj1giDd6fGpbfX1TPtsu
 EbPiN1jXPB7nfO+GDEvAwkcCvC9tHp/F11myovFN1EbqUCB/a22KccY2LNubMOBlCJ2IKx0DyLs
 5f44n8GIv06Poq4f9CDbzehcTCxniDGOwtpiEus9MeSBisPadQ/WcAVEwN9v+N1WjMV/2OF2vYN
 BJEjP5K5r2o5fwnh55REsUm2Niya6Lbrm3snNwH2zYWbn7oMy6PHa5Dyl+C1A0zz/DF/33MUYw9
 fnggxGfilprZ7qxXoQnOrkD42bReKyiVOEMkjjvop5oaGvkTdjij5QAkNgClkRSOdG/8mTcQeCb
 9rvmIqBxy6JV3lw2DfC8XUxVGh6G7L06TQe/fryb3OiJ7QxEZA67cv5Cc1MfAlBgSjjIunT/9Ri
 /vqwLfKsTnceHk+IGc0f7ESCbVLusdO8XMcMPQ7FI65n5BLvgOSeG6olMJDz4QI0jZAHYZgih65
 gUGACx5ODqGjRgVDO4IhIvP+/8qJWLuoC4hP3zGIN+PvU7veyJkEV8enBBmeZIIZyyl5szw4+cf
 w8xqAHjunM4s49kbfnVXjw3LJroYBatEgID577+HjVuYB1NrR4ZMWS
X-Received: by 2002:a05:620a:17ab:b0:954:16db:36e8 with SMTP id
 af79cd13be357-9562c9bdda9mr3206498685a.48.1798345667110; 
 Sat, 26 Dec 2026 20:27:47 -0800 (PST)
Received: from [192.168.0.30] (modemcable047.139-175-137.mc.videotron.ca.
 [137.175.139.47]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-9527177d31bsm1785937685a.9.2026.12.26.20.27.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 26 Dec 2026 20:27:46 -0800 (PST)
From: Olivier Pinard <olivierpinard92@gmail.com>
X-Google-Original-From: Olivier Pinard <OlivierPinard92@gmail.com>
Message-ID: <0e98b021-6b81-49bb-95ca-3a91547e4431@gmail.com>
Date: Sat, 26 Dec 2026 23:27:14 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [PATCH v3] drm/msm/gem: Don't unmap shared buffers from a shared GPU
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
References: <4b5c104d-0ed1-41cf-9915-63a80c2a2b0f@gmail.com>
Content-Language: en-US
In-Reply-To: <4b5c104d-0ed1-41cf-9915-63a80c2a2b0f@gmail.com>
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

A submit or GET_IOVA that races with the last close could create the VMA
again after it was torn down, so refuse that in the shared VM, as if the
handle had been closed first.

Also take the reference for a dma-buf only after the export succeeded, so
that a failed one doesn't leave the VMA behind.

Fixes: 111fdd2198e6 ("drm/msm: drm_gpuvm conversion")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Olivier Pinard <OlivierPinard92@gmail.com>
---
Please don't use v2, it can deadlock: it waited for the GPU with the
object lock held, which gpu->worker needs to retire a submit. Thanks to
the Sashiko review for finding it.

v2: https://lore.kernel.org/linux-arm-msm/4b5c104d-0ed1-41cf-9915-63a80c2a2b0f@gmail.com/
v1: https://lore.kernel.org/linux-arm-msm/cf4cb481-f091-4696-b265-9fe3c63f799b@gmail.com/

Changes in v3:
- Only wait without locks held.
- Refuse to create or use a VMA in the shared VM once the last handle is
  closed. A submit or GET_IOVA racing with the close could create it again
  after the teardown, and nothing would have freed it.
- Drop the last reference under the object lock, and use share_gen to
  notice that the object was opened and closed again during the wait.
- Take the reference for a dma-buf only after the export has succeeded.

Not changed:
- The release of the last dma-buf can still wait for the GPU, as
  msm_gem_close() already does.
- If the locks can't be taken (-ENOMEM), the VMA stays and warns.
- The lock in the last put isn't new contention for per-process VMs,
  msm_gem_close() takes it there as well.

Tested on an Adreno 330 only (Samsung Galaxy S5, MSM8974 Pro), on 7.3.10
with GPU runtime PM and an A330 power-up fix that isn't in mainline. A
stress program races submits with the last close and with a reopen
through a dma-buf. With v2 it deadlocked in the second run, in less than
a minute, as the review predicted. With v3 it did about 7800 rounds
without a deadlock, fault, lockup or leaked object, and in one of the runs
36 submits were refused after the last close. 92 glmark2 windows under
Hyprland were fine as well.

With PROVE_LOCKING, DEBUG_ATOMIC_SLEEP and DEBUG_LIST, v3 did about 1400
more rounds and 8 windows without a report. The CPU clock driver was left
out there, because it triggers an unrelated lockdep report at boot.

The fallback on a6xx and later is untested. This version, on msm-next, is
build-tested only (arm and arm64, W=1).

 drivers/gpu/drm/msm/msm_gem.c       | 107 ++++++++++++++++++++++++++--
 drivers/gpu/drm/msm/msm_gem.h       |  27 +++++++
 drivers/gpu/drm/msm/msm_gem_prime.c |  11 +--
 drivers/gpu/drm/msm/msm_gpu.c       |   1 +
 4 files changed, 137 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem.c b/drivers/gpu/drm/msm/msm_gem.c
index 6ee0e7d146..c949dd2b3b 100644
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
@@ -117,6 +121,82 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
 #endif
 }
 
+/* Returns a reference to the shared GPU VM if obj has a VMA in it */
+static struct drm_gpuvm *get_shared_vm_locked(struct drm_gem_object *obj)
+{
+	struct drm_gpuvm_bo *vm_bo;
+
+	msm_gem_assert_locked(obj);
+
+	drm_gem_for_each_gpuvm_bo (vm_bo, obj) {
+		if (to_msm_vm(vm_bo->vm)->shared)
+			return drm_gpuvm_get(vm_bo->vm);
+	}
+
+	return NULL;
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
+	unsigned int gen;
+
+	msm_gem_vma_put(obj);
+
+	/* Fast path, this isn't the last one: */
+	if (atomic_add_unless(&msm_obj->share_ref, -1, 1))
+		return;
+
+	/*
+	 * A submit that had the obj lock before us has added its fence by now,
+	 * and later ones fail in get_user_vma_locked().
+	 */
+	msm_gem_lock(obj);
+	if (!atomic_dec_and_test(&msm_obj->share_ref)) {
+		msm_gem_unlock(obj);
+		return;
+	}
+	gen = ++msm_obj->share_gen;
+	vm = get_shared_vm_locked(obj);
+	msm_gem_unlock(obj);
+
+	if (!vm)
+		return;
+
+	/*
+	 * Don't wait with the obj lock held, retiring a submit needs it.
+	 */
+	dma_resv_wait_timeout(obj->resv, DMA_RESV_USAGE_BOOKKEEP, false,
+			      MAX_SCHEDULE_TIMEOUT);
+
+	/*
+	 * If the object was opened again in the meantime, then the VMA may be
+	 * in use again, even if it was closed since then.  The last one to
+	 * close it tears the VMA down.
+	 */
+	if (!msm_gem_lock_vm_and_obj(&exec, obj, vm) &&
+	    !atomic_read(&msm_obj->share_ref) && msm_obj->share_gen == gen)
+		put_iova_spaces(obj, vm, true, "share_put");
+
+	drm_exec_fini(&exec);     /* drop locks */
+	drm_gpuvm_put(vm);
+}
+
 static void update_lru_active(struct drm_gem_object *obj)
 {
 	struct msm_drm_private *priv = obj->dev->dev_private;
@@ -528,10 +608,27 @@ void msm_gem_unpin_active(struct drm_gem_object *obj)
 	update_lru_active(obj);
 }
 
+/*
+ * For objects that userspace looked up by handle.  If the last handle was
+ * closed since then, msm_gem_share_put() may be done already, and nobody
+ * would tear down a VMA that is created in the shared VM now.
+ */
+static struct drm_gpuva *get_user_vma_locked(struct drm_gem_object *obj,
+					     struct drm_gpuvm *vm,
+					     u64 range_start, u64 range_end)
+{
+	msm_gem_assert_locked(obj);
+
+	if (to_msm_vm(vm)->shared && !atomic_read(&to_msm_bo(obj)->share_ref))
+		return ERR_PTR(-EINVAL);
+
+	return get_vma_locked(obj, vm, range_start, range_end);
+}
+
 struct drm_gpuva *msm_gem_get_vma_locked(struct drm_gem_object *obj,
 					 struct drm_gpuvm *vm)
 {
-	return get_vma_locked(obj, vm, 0, U64_MAX);
+	return get_user_vma_locked(obj, vm, 0, U64_MAX);
 }
 
 static int get_and_pin_iova_range_locked(struct drm_gem_object *obj,
@@ -596,7 +693,7 @@ int msm_gem_get_iova(struct drm_gem_object *obj, struct drm_gpuvm *vm,
 	int ret = 0;
 
 	msm_gem_lock_vm_and_obj(&exec, obj, vm);
-	vma = get_vma_locked(obj, vm, 0, U64_MAX);
+	vma = get_user_vma_locked(obj, vm, 0, U64_MAX);
 	if (IS_ERR(vma)) {
 		ret = PTR_ERR(vma);
 	} else {
@@ -639,7 +736,7 @@ int msm_gem_set_iova(struct drm_gem_object *obj,
 		ret = clear_iova(obj, vm);
 	} else {
 		struct drm_gpuva *vma;
-		vma = get_vma_locked(obj, vm, iova, iova + obj->size);
+		vma = get_user_vma_locked(obj, vm, iova, iova + obj->size);
 		if (IS_ERR(vma)) {
 			ret = PTR_ERR(vma);
 		} else if (GEM_WARN_ON(vma->va.addr != iova)) {
diff --git a/drivers/gpu/drm/msm/msm_gem.h b/drivers/gpu/drm/msm/msm_gem.h
index 3825e8f07a..263617d50e 100644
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
@@ -259,11 +267,30 @@ struct msm_gem_object {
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
+
+	/**
+	 * @share_gen: Incremented when share_ref drops to zero.
+	 *
+	 * Tells msm_gem_share_put() if the object was opened and closed again
+	 * while it waited for the GPU.  Protected by the obj lock.
+	 */
+	unsigned int share_gen;
 };
 #define to_msm_bo(x) container_of(x, struct msm_gem_object, base)
 
 void msm_gem_vma_get(struct drm_gem_object *obj);
 void msm_gem_vma_put(struct drm_gem_object *obj);
+void msm_gem_share_get(struct drm_gem_object *obj);
+void msm_gem_share_put(struct drm_gem_object *obj);
 
 int msm_gem_prot(struct drm_gem_object *obj);
 int msm_gem_pin_vma_locked(struct drm_gem_object *obj, struct drm_gpuva *vma);
diff --git a/drivers/gpu/drm/msm/msm_gem_prime.c b/drivers/gpu/drm/msm/msm_gem_prime.c
index e1e74e9b7e..90e750449a 100644
--- a/drivers/gpu/drm/msm/msm_gem_prime.c
+++ b/drivers/gpu/drm/msm/msm_gem_prime.c
@@ -47,7 +47,7 @@ static void msm_gem_dmabuf_release(struct dma_buf *dma_buf)
 {
 	struct drm_gem_object *obj = dma_buf->priv;
 
-	msm_gem_vma_put(obj);
+	msm_gem_share_put(obj);
 	drm_gem_dmabuf_release(dma_buf);
 }
 
@@ -91,9 +91,8 @@ struct dma_buf *msm_gem_prime_export(struct drm_gem_object *obj, int flags)
 	if (to_msm_bo(obj)->flags & MSM_BO_NO_SHARE)
 		return ERR_PTR(-EPERM);
 
-	msm_gem_vma_get(obj);
-
 	struct drm_device *dev = obj->dev;
+	struct dma_buf *dma_buf;
 	struct dma_buf_export_info exp_info = {
 		.exp_name = KBUILD_MODNAME, /* white lie for debug */
 		.owner = dev->driver->fops->owner,
@@ -104,7 +103,11 @@ struct dma_buf *msm_gem_prime_export(struct drm_gem_object *obj, int flags)
 		.resv = obj->resv,
 	};
 
-	return drm_gem_dmabuf_export(dev, &exp_info);
+	dma_buf = drm_gem_dmabuf_export(dev, &exp_info);
+	if (!IS_ERR(dma_buf))
+		msm_gem_share_get(obj);
+
+	return dma_buf;
 }
 
 int msm_gem_prime_pin(struct drm_gem_object *obj)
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

