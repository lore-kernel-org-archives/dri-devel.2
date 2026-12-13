Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7154A606A329
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 12:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bYyzOqOP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C211B10E6B3;
	Sun, 13 Dec 2026 12:32:06 +0000 (UTC)
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com
 [209.85.210.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6726510E6A5
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 12:31:58 +0000 (UTC)
Received: by mail-pf1-f179.google.com with SMTP id
 d2e1a72fcca58-8e42d1a7eccso408085b3a.3
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 04:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797165118; x=1797769918; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rOM2bbR7VCf9AABgjmD9rT5M35LzMnVjneizg1OJJ/s=;
 b=bYyzOqOP9eTtb9GCjKKuWw7GAjj/O38PaXAjwvRqEkkwAKVrZJXNb2Xw0B3wodyl6N
 Iak07uN/jnUmQXC9wI8KGneasL8izghBoTMmaxRsH2qEqoY1USXCgpqWc4gB5QQcBSSd
 fBvNMGWIhD2stTNHeOLT998FAoAtAL0IpGo+5Wz+cqh0QXdQmWdi3C2GfOYZ7NKQSASW
 u30MoDKDUZe2u1n7XWyNsZ3ug59RuqxpOXjTlOViFq45QjPdtDZtGDnSfL3GPMlzLAgk
 Rvei29Z4F1fcKpm5dFBL+5VrTyvPornAfSo9AgUzNEaPvlcBZaoiDpjmBK2C457CwT2N
 P/0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797165118; x=1797769918;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rOM2bbR7VCf9AABgjmD9rT5M35LzMnVjneizg1OJJ/s=;
 b=L208LlkjaWFS6kRVs8aWhd+G+cG4PB45MELw4ZvQ70Wlc29XrGjRv9MUhHpn3Ecs2Y
 JbpTLBVVo1yR68yE0aQZyTl3sSymo7GlkbsByWLwrYd8nPwwmQV6rzD/S8lNsXHpC4f1
 b5FyFveBojsnVrIBeftIJJuwbzcpveOuYko8FUAZoE8jz6WCUn9PebhJzCpoFYA6N6N0
 P0J9NwAUuSHB0KfrEdIRAJ587OGj/fO4bWh4QDh/CIbl4voXR/ntABmYVSd4DZlEdpEj
 jmm6Ap/lPnAq35/7MGtN5/YWXaI1hls7ngm8xZpoyMrtTyD1hvrm+/j8PGdMHzZ2W6Qe
 DmzA==
X-Forwarded-Encrypted: i=1;
 AL+hErGVZV4ywtmt6SEoTQqb7Za4C9lOdBP/KAk7zk7FXuj5aAQQMqXxx63BzRAT7ai6XrgWCphTegBbxYs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGGsPYcwYCMaxZsNAW/FpKXcgVR3+VUwLHxzSnUB1Y/ZaY7Tv+N
 FKJmEOPvH0VL2t3O8YA97v1mhQvMocsktXAJVwkco+IfsbZFUKZKD/Ts
X-Gm-Gg: AZFdTZddsRc4D4P7eI0dFzdHdzcPaXePdc3f6N/jrjPr2kshhRzoVM5xDlYp5pPHEct
 nST9FN6eQHSnFDTOLxaVJbMdXWc2+8dFjgqxkiizTD5BEWX6r1bzc2ND+D4blAYO5696UvQpWvf
 kVNMuGZ4unX2cF3xdSdi7qCj3PWqvQvJLeyzkuTyPCxL0NgWPd0Qu14n241m3aPxe3GxMmOhLBd
 ga7dolxkNbYjuAEcgCjz704kbNh6uorT/yUspmM5OJPznaEzWy7jq/NNQOtQtlzLtMOJjSePnea
 V7xbIkXtZAJKPFT/ySX1btmdm7xYFpATMrC0jPnUjts425bsEfiRzGczLthK7FGMd6arOX55SLh
 6PXWhXZ7uPmkRznE3FWzEp+JtYEB6Bc4LGRVLH0Mm+Wg9YAYTqCWcCGYS5WzzY/k9VTya/ha+Ki
 +4NRYewnPGhpg4xhL/YTWJU4cHsIM1QcyI/srlh2v+qo5EDCZO5nKd+vNc+pJ8TxK6e7YkIMXvs
 4gDrxInaT22r6unGEgIu1+1m7y/ei3rrUmG15Fp32QHiXPVpE1vpfCQZ4/F1OspHc7d5/PKRGNn
 ApJN+s1P6Zo6t3WAY7Ex79PbXiz9zLWzxlXYsUpHRD+9HktwlOyCwAT3Abf10BqCmAxWI601qcb
 N+K0=
X-Received: by 2002:a17:90b:2e52:b0:3b8:adae:e1d2 with SMTP id
 98e67ed59e1d1-3b8dd48a59emr5251502a91.4.1797165117781; 
 Sun, 13 Dec 2026 04:31:57 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ea4536098esm1385671b3a.43.2026.12.13.04.31.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 04:31:57 -0800 (PST)
From: Jiwoo Kim <arpe1618@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Anna Maniscalco <anna.maniscalco2000@gmail.com>,
 Julius Bairaktaris <julius@bairaktaris.de>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH v9 4/7] drm/msm: Create the VM_BIND fence fd after pushing the
 job
Date: Sun, 13 Dec 2026 21:31:27 +0900
Message-ID: <20261213123131.1149-5-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213123131.1149-1-arpe1618@gmail.com>
References: <20261213123131.1149-1-arpe1618@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

When userspace asks for a fence fd, msm_ioctl_vm_bind() creates the
sync_file after vm_bind_job_prepare() and drm_sched_job_arm(). If that
fails, the ioctl frees the job without pushing it, although an armed job
must be pushed, and without applying the pgtable updates that
vm_bind_job_prepare() has queued, although it has already changed the
VMAs of the VM. The VM stays usable, and the pages of the VMAs that the
job unmaps stay mapped, while the ops that hold references to their
objects are freed without dropping them. sync_file_create() fails not
only when memory runs out, but also once the system-wide file limit is
reached.

Create the sync_file only once the job is pushed, as etnaviv does, so
that the ioctl cannot fail anymore once vm_bind_job_prepare() has
succeeded. If it fails then, the ioctl still returns -ENOMEM, but the
job runs.

The patch and its changelog were drafted with an AI coding assistant.
The issue has not been reproduced, and the change has only been
compile-tested.

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-265481@kernel.org
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
---
New in v9, for the first issue in Sashiko's review of v8 patch 4.

The scheduler may free the job as soon as it is pushed, so for a pushed
job, the error path skips vm_bind_job_unpin_objects() and
vm_bind_job_free(), and nothing looks at the job anymore. When
sync_file_create() fails there, the out-syncobjs already have the job's
fence and the in-syncobjs have been reset, as for an ioctl that
succeeds, and only the fence fd is missing.

msm_ioctl_gem_submit() also creates its sync_file between
drm_sched_job_arm() and drm_sched_entity_push_job(). This leaves the
submit path alone, as a submit that fails there has not changed a VM.

This applies on top of a2c546e13376 ("drm/msm: Wait for VM_BIND jobs in
msm_gem_vm_close()") in msm-next, as it creates the sync_file after the
update of vm->last_fence that that commit added. Trees without it need
an adapted backport.

 drivers/gpu/drm/msm/msm_gem_vma.c | 28 +++++++++++++++-------------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index c1f8a112d479..fbf35a30313a 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -1573,6 +1573,7 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *data, struct drm_file *file)
 	struct sync_file *sync_file = NULL;
 	struct dma_fence *fence, *last_fence;
 	int out_fence_fd = -1;
+	bool pushed = false;
 	int ret, nr_bos = 0;
 	unsigned i;
 
@@ -1692,15 +1693,6 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *data, struct drm_file *file)
 
 	job->fence = dma_fence_get(&job->base.s_fence->finished);
 
-	if (args->flags & MSM_VM_BIND_FENCE_FD_OUT) {
-		sync_file = sync_file_create(job->fence);
-		if (!sync_file)
-			ret = -ENOMEM;
-	}
-
-	if (ret)
-		goto out;
-
 	vm_bind_job_attach_fences(job);
 
 	/*
@@ -1710,6 +1702,7 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *data, struct drm_file *file)
 	fence = dma_fence_get(job->fence);
 
 	drm_sched_entity_push_job(&job->base);
+	pushed = true;
 
 	msm_syncobj_reset(syncobjs_to_reset, args->nr_in_syncobjs);
 	msm_syncobj_process_post_deps(post_deps, args->nr_out_syncobjs, fence);
@@ -1725,10 +1718,21 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *data, struct drm_file *file)
 		to_msm_vm(vm)->last_fence = last_fence;
 	}
 
+	/*
+	 * Only once the job is pushed, as an armed job must be pushed, and
+	 * vm_bind_job_prepare() has changed the VM already.  So if this fails,
+	 * the job runs nevertheless.
+	 */
+	if (args->flags & MSM_VM_BIND_FENCE_FD_OUT) {
+		sync_file = sync_file_create(fence);
+		if (!sync_file)
+			ret = -ENOMEM;
+	}
+
 	dma_fence_put(fence);
 
 out:
-	if (ret)
+	if (ret && !pushed)
 		vm_bind_job_unpin_objects(job);
 
 	drm_exec_fini(&exec);
@@ -1738,8 +1742,6 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *data, struct drm_file *file)
 	if (ret) {
 		if (out_fence_fd >= 0)
 			put_unused_fd(out_fence_fd);
-		if (sync_file)
-			fput(sync_file->file);
 	} else if (sync_file) {
 		fd_install(out_fence_fd, sync_file->file);
 		args->fence_fd = out_fence_fd;
@@ -1751,7 +1753,7 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *data, struct drm_file *file)
 		 * previous jobs of the queue may not have completed, so its
 		 * queued updates must not be applied here.
 		 */
-		if (ret)
+		if (ret && !pushed)
 			vm_bind_job_free(job);
 	} else {
 		/*
-- 
2.43.0

