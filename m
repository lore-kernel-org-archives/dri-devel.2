Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3015606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nxksmxDG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F1AD210EA9D;
	Sun, 27 Dec 2026 17:20:15 +0000 (UTC)
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com
 [209.85.219.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D2DAB10E3FA
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 00:42:07 +0000 (UTC)
Received: by mail-qv1-f46.google.com with SMTP id
 6a1803df08f44-924a08243a5so28261576d6.1
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 16:42:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798332127; x=1798936927; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:content-language:cc:to
 :subject:user-agent:mime-version:date:message-id:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=YuNyaO9VoJg76NkzKWPf9HO66jD1rGEsLT7DKpDWLtA=;
 b=nxksmxDGOpbH1LFCBuuYGILBUUqomScz7SSHRmMOket/d8q01ybakNwgdlJ9M66oLO
 WGoqO9jy1dDvKe1rwZB5ll0IojfgUBJCjABz+xhzHpNId/+Wp0qZ+FW0ESuVWi+klk0k
 7nLwz07EEwfWAEExo64xwL8QTWwGsaZwv6cm0BKQBHTCj+a1YqVr37ZHT9hU+3lfs3xQ
 DdtZ6C+rTkN/xCyrGB+jPtYtuYJinJSTkTjFSMnk9iBNdLgJI3jNQUMAzlzbabwMPoxd
 35dJ2ZlAwWMSFWrAGd8Ugcoc1paxSH42+HVbnLxPoGrvPOIA+jK4ZLrG+8JS9helHcTN
 +xmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798332127; x=1798936927;
 h=content-transfer-encoding:content-type:content-language:cc:to
 :subject:user-agent:mime-version:date:message-id:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YuNyaO9VoJg76NkzKWPf9HO66jD1rGEsLT7DKpDWLtA=;
 b=j6VDFLFRC9N4PjVYVv4Gjlq0Roi5Wr5xQ0zPnHDCs9BzzLC4EGds+gjYFEf/3axOlo
 tNm+5HiNLD9lwTXol2tUMjxDK2Wj3dzujTnhtrThKg/T25IoEslFIf5KDVwRGzHUY8uP
 j01YUQxz3BLX1R84Y+DVGDRWlkqO+12nWeGQ6D27cvxqsRWB8p7JNzUNASqbo6UBwuV9
 zzveU8VCmHZd5CtQPWOPTSjG7c5aGcZ7yI7jsNGw/iuIGhLWwaeIgbQ8ixJXUmcbQF5e
 VwCqgN1Wu4MDwnEQGGBQc8JJs6XqNpqE2JyD8MO1r+macQoIPbn715sr34j+GRkDtjQX
 QtxQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFsFWV6ve4pJKRJhT93bt8/0/5L0xCn5Y3xNIBjXZ0vYpoaC5qfXJ/CILLAxJM8EUCydeIXjpQ8Se8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGXOrD0jqZeSvqBB/anzWAx7GnDdtDzq8RgBhy+Ce3aVg8ULbss
 cI8XK5pLE1lscqRAtrh+mcXnKOMmVSJbpdh6PjFKdFNIAPhlZhN8Nxt6
X-Gm-Gg: AZFdTZfxLKoo0etRr3HAESdFLpp2f5CVRJvfNULXSHYoNKMHGXoMrrU4V5h1f2aPzFp
 2z86dRYK0dJdr3JaRtcqGkzmGJCXviHAkoUuNNBvZpm42bKE3x0WQyHQw4TZmbDyNk4TyfUYjvW
 WtnYEZ3DDKFoXWCE3Zw11PmD5+m06SOJkxXjF+r4le5TW+E+VQYI/OAL6tinyqtRMjRoIoBQsdy
 7eB1f/NYgK/CMC9peF/yl3JFAV1JaZfJg3irbNtjOQFWmfliH9I575c/53dZ9HRB6Z7VlwQz5gn
 gR0VgTlIsK3NRshVyAIrXHDOrIUx3O/h+z7tgRWAb7YFVqwg6rLoq633IxRy3AmWi9L5ipmWMwF
 sJSYEoecnZ2FF5DDle9wToa14eppw5isXoii9xs8g1lISgP1jYQfXIFoWHAD3ntmS1Oiap9FoFn
 mGYo6w9nrcvtvdpkq30eANWhNh0+HxC4fY0MP3NmL/Hj4RBSvejEz+sQakfeNhoX1iIJeJOlqG7
 OZTrdsrOQ9DNHJ9Cf8LlfEJxWtHZU5586iXsnO1aw0brn+1x6H9PwqbnLbKysOp1HKelRIz7y2/
 f/heZf+S6drE/d9VFYA2239BOPYmPWdGppOtyHHz+LOJVzMHR+CmiKJL9VuUuO8Th8OWiSPnY5e
 q7sAb3o56JiU1LfzLYhhgQq+qxCINeLaNZnHVWlUTmdsUceHHH5nFkOA9/vVH6C4ofpu/cwgk4c
 XKL679NZ7U4Z+1aRD0vY3ei3nExJUbOnv3RyX7W0pidfaq/tVgYGu1
X-Received: by 2002:a05:6214:87c1:10b0:924:a083:830f with SMTP id
 6a1803df08f44-924a083837emr191233436d6.37.1798332126611; 
 Sat, 26 Dec 2026 16:42:06 -0800 (PST)
Received: from [192.168.0.30] (modemcable047.139-175-137.mc.videotron.ca.
 [137.175.139.47]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-926608ba563sm63958206d6.11.2026.12.26.16.42.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 26 Dec 2026 16:42:06 -0800 (PST)
From: Olivier Pinard <olivierpinard92@gmail.com>
X-Google-Original-From: Olivier Pinard <OlivierPinard92@gmail.com>
Message-ID: <cf4cb481-f091-4696-b265-9fe3c63f799b@gmail.com>
Date: Sat, 26 Dec 2026 19:42:04 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [PATCH] drm/msm/gem: Don't unmap shared buffers from a shared GPU VM
 on close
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
Content-Language: en-US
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

When the VM is shared, leave the mapping alone while any handle or
dma-buf still refers to the buffer, and remove it when vma_ref drops to
zero, as is already done for kms->vm. The teardown has to be done there
and not in the last close, because the last reference can be a dma-buf,
and the VMA would then keep the object alive forever.

GPUs with per-process address spaces are not affected.

Fixes: 111fdd2198e6 ("drm/msm: drm_gpuvm conversion")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Olivier Pinard <OlivierPinard92@gmail.com>
---
Tested on an Adreno 330 only (Samsung Galaxy S5, MSM8974 Pro), on 7.3.10
with GPU runtime PM disabled: before, the GPU locked up within 3 rounds of
opening and closing glmark2 windows; after, 9 of 9 rounds and 40 more
windows without a fault. This version, on msm-next, is build-tested only
(arm and arm64, W=1).

One case is not covered: if create_private_vm() fails on a6xx or later,
msm_gpu_create_private_vm() falls back to gpu->vm, and the old behaviour
stays. Comparing ctx->vm with gpu->vm would catch that in
msm_gem_close(), but msm_gem_vma_put() would then have to do the teardown
on those GPUs as well. I can add that if you prefer it.

 drivers/gpu/drm/msm/msm_gem.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_gem.c b/drivers/gpu/drm/msm/msm_gem.c
index 6ee0e7d146..a91b985309 100644
--- a/drivers/gpu/drm/msm/msm_gem.c
+++ b/drivers/gpu/drm/msm/msm_gem.c
@@ -53,8 +53,11 @@ static int msm_gem_open(struct drm_gem_object *obj, struct drm_file *file)
 static void put_iova_spaces(struct drm_gem_object *obj, struct drm_gpuvm *vm,
 			    bool close, const char *reason);
 
+static struct drm_gpuvm *msm_gem_shared_gpu_vm(struct msm_drm_private *priv);
+
 static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
 {
+	struct msm_drm_private *priv = obj->dev->dev_private;
 	struct msm_context *ctx = file->driver_priv;
 	struct drm_exec exec;
 
@@ -77,6 +80,10 @@ static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
 	if (msm_context_is_vmbind(ctx))
 		return;
 
+	/* The shared VM is torn down by the last msm_gem_vma_put() instead */
+	if (msm_gem_shared_gpu_vm(priv) == ctx->vm)
+		return;
+
 	/*
 	 * TODO we might need to kick this to a queue to avoid blocking
 	 * in CLOSE ioctl
@@ -98,13 +105,41 @@ void msm_gem_vma_get(struct drm_gem_object *obj)
 	atomic_inc(&to_msm_bo(obj)->vma_ref);
 }
 
+/*
+ * Without per-process address spaces (a2xx..a5xx) all contexts use gpu->vm, and
+ * userspace of any of them may have cached the iova of a shared buffer.  So one
+ * context closing its handle must not unmap the buffer for the others.
+ */
+static struct drm_gpuvm *msm_gem_shared_gpu_vm(struct msm_drm_private *priv)
+{
+	struct msm_gpu *gpu = priv->gpu;
+
+	if (!gpu || gpu->funcs->create_private_vm)
+		return NULL;
+
+	return gpu->vm;
+}
+
 void msm_gem_vma_put(struct drm_gem_object *obj)
 {
 	struct msm_drm_private *priv = obj->dev->dev_private;
+	struct drm_gpuvm *vm;
 
 	if (atomic_dec_return(&to_msm_bo(obj)->vma_ref))
 		return;
 
+	vm = msm_gem_shared_gpu_vm(priv);
+	if (vm) {
+		struct drm_exec exec;
+
+		dma_resv_wait_timeout(obj->resv, DMA_RESV_USAGE_BOOKKEEP, false,
+				      MAX_SCHEDULE_TIMEOUT);
+
+		msm_gem_lock_vm_and_obj(&exec, obj, vm);
+		put_iova_spaces(obj, vm, true, "vma_put");
+		drm_exec_fini(&exec);     /* drop locks */
+	}
+
 	if (!priv->kms)
 		return;
 

base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
-- 
2.98.0

