Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81CF1606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:15:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmpqz67P
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A279D10F180;
	Mon, 30 Nov 2026 15:15:30 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0615510E358
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 00:09:49 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4a32576da88so5323298f8f.3
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 16:09:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795910988; x=1796515788; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=tXCJsGC4FpiLfqbzqDmexK+aSRO3JPPo7mJfxZf5234=;
 b=nmpqz67PJpYZGAOHEBzZBbh91AVYuQEB6SC5nw12RS6tgtJxGnKJ7Yno4hjkIXGBbi
 K6oh0ggE1gKQ0S6zrNWFNqycWlEOOU/likk/kOprl9LJn2JCs9qPnO4qkrZ8wiZFy2Ge
 4BdpUduo5v1UBh7x53FlLveEXTwCIqYdethrXzC7pEUQY6aK/dnF7WNBhN6fQXwcmap2
 KM9pmDV+dI6Ql0ZraDe5KHHibi/VQ6l4R41nUI9zmXbQLfNHQvlcNz+JM6o6U6WYxc8m
 DXbURWYe9vrYfl7wlQH3epmJtokn4StpHMHNN6wbYHYHHlIZZRiB+BQOaPi4rP5cn29e
 7+Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795910988; x=1796515788;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tXCJsGC4FpiLfqbzqDmexK+aSRO3JPPo7mJfxZf5234=;
 b=E7XiugvPJJwE4/GFSsF1OEoj8s/N/icfK6JCA5BeGiq4CTHZlfucYbryB+CBF17lr4
 FyB9KQz723wH4I7v9iCC/wLzhIGJdrWEN75VpP+MksWP20FXYuWEtnLjDfYD4N5r7jyD
 tqk6dLr2zK88R7nhaYjcU0A9DRV3Ai/v0vVrxGhTAqaCFneJ/h7Ipe7nMCsxZ4KGVM1f
 BEhhjJPmtB0nPqOJT/JkvOSUqNJPM7Rwt7VkREKFqbggn1JVhuMVAvY8v3qOm59GhYIU
 IzP6oMGsOksiHK8TLkaJ32vfhf+0iiv+PUspcsqgPAq3tshLMPCV3yc5sVjabFgOlu9L
 tKJA==
X-Forwarded-Encrypted: i=1;
 AL+hErEuovQhrbYZ7cHKUZmI0RV8Gp7plk2oHImsWzru70kXk4N+0FZLlyUlHLn+D2I/EAJ0gwIEGRMKWP4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9tibKP//UrmBDzJeviQdluxwHXU/0bLkyhaCYaR4YcXfEdpDsE
 54wPzTylmckVGMip1IbkJoisYRyo0S5gE4rSk4qZSx04PHM0ucyvvt6/
X-Gm-Gg: AZFdTZfTbpZkHbAP/13OrpW1/iU+3zS+2uG/uQ1Sn6DfAM2SkActbvliDLBuuqBEzPJ
 OfIfuHLqgMEJOA9pJnAAFsB5F8ylpozVxR6YOE2+uGJ3QcTWG5Moqd+WFquRhimTHKhwtFbbeQv
 Ydk8aOAVrIBngjv7wSrMI+jB3BNZKQbJMh9TzMeH3TR91tV8JRrsI1qxLYBXtqIFM0W6Xhxbxie
 /8bmDEHJSTyH+N99Jnqe8b9Zzv0lbEvp1nuQvRZu4etHnLisCSKOxvedZdcoBFSD6OeSC5WToGB
 L2VixAYA2X0BeTHXvhf1t1zpa/6WEcPCDOwG9eaQBfH40U3bu6S9AOcT0KgEg+dLUufQ7zx5dZS
 II/5w+sGS3MAB9HaKDxP/y2v59LawtTytFBjJiR9Bdcrueye5nP8QrvcLomzP0GEn7ttUDvKxmB
 Sg9zhSXhcONBjNfg+mt/gQwKvitIa/p/rlnbtcE6Mmj8AbWTZBDz9VMsKvN5oJVmpE2gvQi/V0I
 I3pLSY9H5dI7daJHojZfK2F/TGYa+m9g3tJ0nYwNe9M9nHtJWA5K1mKlnH50Xo6Toq1CqGkZIAL
 7hjOYic7zVltFauJR7tTKEcrbl7C3mXSoCrq7xQ49sSjDSZs6hGwoC1O5M1e5+XiIY8e0WpGLjE
 =
X-Received: by 2002:a5d:5c05:0:b0:4b7:760c:71ac with SMTP id
 ffacd0b85a97d-4b7760c729emr33823961f8f.24.1795910988389; 
 Sat, 28 Nov 2026 16:09:48 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de.
 [188.245.103.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b34e9c3ffesm40677127f8f.19.2026.11.28.16.09.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 16:09:47 -0800 (PST)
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
Subject: [PATCH] drm/msm/gem: defer shared GPU VM teardown until last VMA user
Date: Sun, 29 Nov 2026 03:09:44 +0300
Message-ID: <20261129000944.986285-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-13.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FROM_LOCAL_NOVOWEL,HEADER_FROM_DIFFERENT_DOMAINS,
	HK_RANDOM_FROM,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After the conversion to drm_gpuvm, msm_gem_close() tears down the
object's VMAs in ctx->vm whenever a userspace GEM handle is closed.

On GPUs without per-process pagetables (a2xx..a5xx, or when private VM
creation falls back to the global GPU VM), every context shares
priv->gpu->vm. When a buffer is shared between processes (e.g. an
application and a compositor via dma-buf), closing the handle in one
process unmaps the buffer from the shared GPU VM while the other process
is still using it, causing continuous GPU IOMMU faults and display
corruption.

Skip tearing down ctx->vm in msm_gem_close() when ctx->vm ==
priv->gpu->vm, and instead tear down the global GPU VM mapping in
msm_gem_vma_put() once vma_ref drops to zero (the same mechanism already
used for the shared kms->vm). Otherwise the drm_gpuvm_bo keeps a
reference on the GEM object and every GPU-mapped buffer leaks.

Check has_vma() under the object's reservation lock first so GPUs with
per-process pagetables (where user objects are not mapped in
priv->gpu->vm) avoid waiting on fences or taking the global GPU VM lock.

Tested on MSM8916 / Adreno 306 (Samsung Galaxy A3, SM-A300F): eliminates
GPU IOMMU faults without leaking GEM objects.

Fixes: 111fdd2198e6 ("drm/msm: drm_gpuvm conversion")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 drivers/gpu/drm/msm/msm_gem.c | 45 ++++++++++++++++++++++++++++++++++-
 1 file changed, 44 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/msm_gem.c b/drivers/gpu/drm/msm/msm_gem.c
index 6ee0e7d14..88a46ec3c 100644
--- a/drivers/gpu/drm/msm/msm_gem.c
+++ b/drivers/gpu/drm/msm/msm_gem.c
@@ -56,6 +56,7 @@ static void put_iova_spaces(struct drm_gem_object *obj, struct drm_gpuvm *vm,
 static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
 {
 	struct msm_context *ctx = file->driver_priv;
+	struct msm_drm_private *priv = obj->dev->dev_private;
 	struct drm_exec exec;
 
 	update_ctx_mem(file, -obj->size);
@@ -77,6 +78,17 @@ static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
 	if (msm_context_is_vmbind(ctx))
 		return;
 
+	/*
+	 * GPUs without per-process pagetables (a2xx..a5xx, or when private VM
+	 * creation falls back to the global GPU VM) hand every context
+	 * priv->gpu->vm.  Tearing down VMAs there on handle close unmaps
+	 * buffers that other processes still use (e.g. a dma-buf shared with
+	 * the compositor), which then fault on their stale iova.
+	 * msm_gem_vma_put() above tears them down after the last user.
+	 */
+	if (priv->gpu && ctx->vm == priv->gpu->vm)
+		return;
+
 	/*
 	 * TODO we might need to kick this to a queue to avoid blocking
 	 * in CLOSE ioctl
@@ -89,8 +101,22 @@ static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *file)
 	drm_exec_fini(&exec);     /* drop locks */
 }
 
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
 /*
- * Get/put for kms->vm VMA
+ * Get/put for shared (kms->vm and global gpu->vm) VMAs
  */
 
 void msm_gem_vma_get(struct drm_gem_object *obj)
@@ -105,6 +131,23 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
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
+		dma_resv_wait_timeout(obj->resv, DMA_RESV_USAGE_BOOKKEEP, false,
+				      MAX_SCHEDULE_TIMEOUT);
+		msm_gem_lock_vm_and_obj(&exec, obj, priv->gpu->vm);
+		put_iova_spaces(obj, priv->gpu->vm, true, "vma_put");
+		drm_exec_fini(&exec);     /* drop locks */
+	}
+
 	if (!priv->kms)
 		return;
 

base-commit: dca2f1b25860f8caa0406f858e76a3a21671a012
-- 
2.43.0

