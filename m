Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E0F9606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 04:44:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ik5tcdXh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B72710E2D9;
	Mon, 21 Dec 2026 04:44:23 +0000 (UTC)
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com
 [74.125.82.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB0B210E157
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 04:44:16 +0000 (UTC)
Received: by mail-dy1-f169.google.com with SMTP id
 5a478bee46e88-3875618ad88so291647eec.3
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 20:44:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797828256; x=1798433056; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7g6SrpYK5MTwvSvMr6JTIYCpmoup24aLswtYlSWnEp0=;
 b=ik5tcdXh62ghEGDbz5VrUfjkL0840iMmBRmmwXKdoEIAG/lYC3juw6U8bbyxYZ4P49
 jeYr0NGz5K2kPghUKQbWFAv272HByOzcJJkLpu63FNyhq8aWMTwSz6np0NPOsMY3y0hl
 ibBDUZj9DpNE2CnIg2T//OTUYkntiyMCC1EIAIf1/B0Mqi8IQr+fUpmrC6cr1JqYs3Gi
 XNlt9kQ/MZav9gUVDPU74P9uQ1ftbuXWTZqO7chVMxMoKto9xAmetn1z14s8Tdvrf0AK
 p/ZabOf9GpqpVDCe4IybVv/hmNNjoFrm0GOzJcyWcb2R2DNZeQdJ3dDn9aBYSpLZF0cA
 qKLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797828256; x=1798433056;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7g6SrpYK5MTwvSvMr6JTIYCpmoup24aLswtYlSWnEp0=;
 b=wBnbSgqZA3YxP3oreTxDEmuvWaL5nO8UhT1+NF5HMMRUzPNnoDrxsbFbbeZxG+PCKY
 nhxeXAjU+GqlqUZp8c9C4N/oCvJvENt/PU0fpPFt41JcazWmKSRsjdH9KUIWejJwxEmq
 cNVklEsxUQFnAyl73IyeLOOJ8z1JGKVzExmoXBAEZuxekHNCozkVZv321Wzr8NilSTAU
 +OTbXq+btJT4gkc9P29xSeXfvdKJRhI6a+kc5H+NZm8zgsdb8zDi6TKETMAswUWbV6ho
 tE+CB6MyVzwFMqetOlelQS5DhREB0rPy3YF7F8C23Fz5lTgu0ShCaKYQ3Grx8RFczyIJ
 +k1A==
X-Forwarded-Encrypted: i=1;
 AL+hErFlg9j11a25fehPJTUQTiPURjSwPrBGimMVoaobLzqS6WHxPQ+7pJR4Zs+vssyP0PQExB2f9iWUZQA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFdSaZQ1fDi1/hBO1f3GJ6j/GVsfUiHoRC3ZO5DI0llCXlIQ3Be
 5PO6sOoH5GWkUpFpxAlQvvwAhIa+00Z5xE9l8hPIKdyVFGpVEvU9QNy8
X-Gm-Gg: AZFdTZf2Cq0LeZ8oz7OJSvODScP9+xws8030nyPQzunCNs8OdY4mM0bhoxLkRGuRcug
 x3yL9x1xgPheXD7/qK0dIaFYKhzIuzJ//dG7405HrxMGPQ1e/dd4E1B9jj+TQMKkPqWqHrtmt98
 9MgL2cz/X2Yra7s54bhTKbixpN+ugEineWR+5ujHi0K9d7z68aC2J98x8lfBq4zVNiwWQabEYUu
 h/HIpoj73sZUHhpcgnLm7F3HBYfzE+MTJVxp6EM+0KhObbnpeVbrvr1oWMfmM9IlHI85gbI2nPu
 J5FZne6BbWEK3mNk9c8Z5123CifjdzIUc9ILOAJkj5sxBmMUU1ZP4gLK9TYEzkOKbMrGXooPyoT
 FfHVzwTfjw/PPNhgSTdoo7JwFfrMrLRDCE7uL3wuHOhWjMHQAtdfSfb4flUZ4MmZW302htVM3c8
 l1MFiGWcaI7I1XfgOJnsWTg7C3eOjYb+vQIcaAqwgE/fI+33EUhxv1/VOhdxCs4sdm65EqOeAxk
 q4smKK54lSTqHIA92he9JszOC3Ny5h34Uu004eBeplbAmkJMd5CQUDkPow9TvvSqYdOmOJqHMZP
 PbRcv0+FIUPVyuQoas/pAFgtCD7oHFR7DbjE5FgF1/HwAA==
X-Received: by 2002:a05:7301:78d:b0:38a:b527:8597 with SMTP id
 5a478bee46e88-38ab5278725mr3848677eec.2.1797828255837; 
 Sun, 20 Dec 2026 20:44:15 -0800 (PST)
Received: from [127.0.0.1] ([204.152.208.132])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a30051csm20673152eec.5.2026.12.20.20.44.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 20:44:15 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Qiang Yu <yuq825@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 lima@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/2] drm/lima: fix NULL entity dereference in error task
 dump
Date: Mon, 21 Dec 2026 12:44:05 +0800
Message-ID: <20261221044404.1858030-2-wirsbf@gmail.com>
In-Reply-To: <20261221044404.1858030-1-wirsbf@gmail.com>
References: <20261221044404.1858030-1-wirsbf@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

lima_sched_build_error_task_list() derives the lima_ctx from
task->base.entity, but since commit 96c7c2f4d5bd ("drm/scheduler: set
entity to NULL in drm_sched_entity_pop_job()") the entity is cleared
before the job runs, so a timed-out job oopses when error task dumping
is enabled. Before that commit the ctx could already be freed, as
lima_ioctl_gem_submit() drops its reference right after queuing.

Move the pname and pid debug info from lima_ctx to lima_vm, which is
already referenced for the lifetime of each task, and read them from
task->vm in lima_sched_build_error_task_list(). This avoids any
per-task submission overhead and initializes the fields before the VM
is exposed to userspace.

Fixes: b78edd46f6a9 ("drm/lima: save task info dump when task fail")
Cc: stable@vger.kernel.org
Suggested-by: Qiang Yu <yuq825@gmail.com>
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
v3 -> v4:
- Move pname and pid from lima_ctx to lima_vm (and initialize in
  lima_vm_create()) instead of copying them into lima_sched_task on
  submit, as suggested by Qiang Yu. This also fixes the data race on
  lima_ctx_create() initialization reported by Sashiko.

 drivers/gpu/drm/lima/lima_ctx.c   |  4 ----
 drivers/gpu/drm/lima/lima_ctx.h   |  5 -----
 drivers/gpu/drm/lima/lima_sched.c | 18 +++++++-----------
 drivers/gpu/drm/lima/lima_vm.c    |  4 ++++
 drivers/gpu/drm/lima/lima_vm.h    |  5 +++++
 5 files changed, 16 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/drm/lima/lima_ctx.c b/drivers/gpu/drm/lima/lima_ctx.c
index 68ede7a72..c3f993378 100644
--- a/drivers/gpu/drm/lima/lima_ctx.c
+++ b/drivers/gpu/drm/lima/lima_ctx.c
@@ -1,7 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0 OR MIT
 /* Copyright 2018-2019 Qiang Yu <yuq825@gmail.com> */
 
-#include <linux/pid.h>
 #include <linux/slab.h>
 
 #include "lima_device.h"
@@ -28,9 +27,6 @@ int lima_ctx_create(struct lima_device *dev, struct lima_ctx_mgr *mgr, u32 *id)
 	if (err < 0)
 		goto err_out0;
 
-	ctx->pid = task_pid_nr(current);
-	get_task_comm(ctx->pname, current);
-
 	return 0;
 
 err_out0:
diff --git a/drivers/gpu/drm/lima/lima_ctx.h b/drivers/gpu/drm/lima/lima_ctx.h
index 5b1063ce9..95cdb305f 100644
--- a/drivers/gpu/drm/lima/lima_ctx.h
+++ b/drivers/gpu/drm/lima/lima_ctx.h
@@ -5,7 +5,6 @@
 #define __LIMA_CTX_H__
 
 #include <linux/xarray.h>
-#include <linux/sched.h>
 
 #include "lima_device.h"
 
@@ -13,10 +12,6 @@ struct lima_ctx {
 	struct kref refcnt;
 	struct lima_device *dev;
 	struct lima_sched_context context[lima_pipe_num];
-
-	/* debug info */
-	char pname[TASK_COMM_LEN];
-	pid_t pid;
 };
 
 struct lima_ctx_mgr {
diff --git a/drivers/gpu/drm/lima/lima_sched.c b/drivers/gpu/drm/lima/lima_sched.c
index 9a1e6b9ec..2457286f1 100644
--- a/drivers/gpu/drm/lima/lima_sched.c
+++ b/drivers/gpu/drm/lima/lima_sched.c
@@ -277,11 +277,7 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
 	struct lima_ip *ip = pipe->processor[0];
 	int pipe_id = ip->id == lima_ip_gp ? lima_pipe_gp : lima_pipe_pp;
 	struct lima_device *dev = ip->dev;
-	struct lima_sched_context *sched_ctx =
-		container_of(task->base.entity,
-			     struct lima_sched_context, base);
-	struct lima_ctx *ctx =
-		container_of(sched_ctx, struct lima_ctx, context[pipe_id]);
+	struct lima_vm *vm = task->vm;
 	struct lima_dump_task *dt;
 	struct lima_dump_chunk *chunk;
 	struct lima_dump_chunk_pid *pid_chunk;
@@ -294,15 +290,15 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
 	mutex_lock(&dev->error_task_list_lock);
 
 	if (dev->dump.num_tasks >= lima_max_error_tasks) {
-		dev_info(dev->dev, "fail to save task state from %s pid %d: "
-			 "error task list is full\n", ctx->pname, ctx->pid);
+		dev_info(dev->dev, "fail to save task state from %s pid %d: error task list is full\n",
+			 vm->pname, vm->pid);
 		goto out;
 	}
 
 	/* frame chunk */
 	size = sizeof(struct lima_dump_chunk) + pipe->frame_size;
 	/* process name chunk */
-	size += sizeof(struct lima_dump_chunk) + sizeof(ctx->pname);
+	size += sizeof(struct lima_dump_chunk) + sizeof(vm->pname);
 	/* pid chunk */
 	size += sizeof(struct lima_dump_chunk);
 	/* buffer chunks */
@@ -340,14 +336,14 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
 	chunk = (void *)(chunk + 1) + chunk->size;
 	memset(chunk, 0, sizeof(*chunk));
 	chunk->id = LIMA_DUMP_CHUNK_PROCESS_NAME;
-	chunk->size = sizeof(ctx->pname);
-	memcpy(chunk + 1, ctx->pname, sizeof(ctx->pname));
+	chunk->size = sizeof(vm->pname);
+	memcpy(chunk + 1, vm->pname, sizeof(vm->pname));
 	dt->num_chunks++;
 
 	pid_chunk = (void *)(chunk + 1) + chunk->size;
 	memset(pid_chunk, 0, sizeof(*pid_chunk));
 	pid_chunk->id = LIMA_DUMP_CHUNK_PROCESS_ID;
-	pid_chunk->pid = ctx->pid;
+	pid_chunk->pid = vm->pid;
 	dt->num_chunks++;
 
 	buffer_chunk = (void *)(pid_chunk + 1) + pid_chunk->size;
diff --git a/drivers/gpu/drm/lima/lima_vm.c b/drivers/gpu/drm/lima/lima_vm.c
index c1b75b15c..c6058ba32 100644
--- a/drivers/gpu/drm/lima/lima_vm.c
+++ b/drivers/gpu/drm/lima/lima_vm.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0 OR MIT
 /* Copyright 2017-2019 Qiang Yu <yuq825@gmail.com> */
 
+#include <linux/pid.h>
 #include <linux/slab.h>
 #include <linux/dma-mapping.h>
 
@@ -223,6 +224,9 @@ struct lima_vm *lima_vm_create(struct lima_device *dev)
 
 	drm_mm_init(&vm->mm, dev->va_start, dev->va_end - dev->va_start);
 
+	vm->pid = task_pid_nr(current);
+	get_task_comm(vm->pname, current);
+
 	return vm;
 
 err_out1:
diff --git a/drivers/gpu/drm/lima/lima_vm.h b/drivers/gpu/drm/lima/lima_vm.h
index 3a7c74822..e0d237022 100644
--- a/drivers/gpu/drm/lima/lima_vm.h
+++ b/drivers/gpu/drm/lima/lima_vm.h
@@ -6,6 +6,7 @@
 
 #include <drm/drm_mm.h>
 #include <linux/kref.h>
+#include <linux/sched.h>
 
 #define LIMA_PAGE_SIZE    4096
 #define LIMA_PAGE_MASK    (LIMA_PAGE_SIZE - 1)
@@ -36,6 +37,10 @@ struct lima_vm {
 
 	struct lima_vm_page pd;
 	struct lima_vm_page bts[LIMA_VM_NUM_BT];
+
+	/* debug info */
+	char pname[TASK_COMM_LEN];
+	pid_t pid;
 };
 
 int lima_vm_bo_add(struct lima_vm *vm, struct lima_bo *bo, bool create);
-- 
2.56.1
