Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A7AB606A335
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 10:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LS+Fow/Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D49F10E124;
	Mon, 21 Dec 2026 10:17:02 +0000 (UTC)
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com
 [209.85.216.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 532DD10F4D8
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 10:16:56 +0000 (UTC)
Received: by mail-pj1-f54.google.com with SMTP id
 98e67ed59e1d1-3bb68461a86so165189a91.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 02:16:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797848216; x=1798453016; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=6xgvRPNgQqjFYliGc54F7qskEhJuMRyNKpgqa/esfYE=;
 b=LS+Fow/QVLoH5Z8EEOmznoMuJ8KtLxIXjCE9BQDUNLDFWXLb+frDCIkO3lNManW6kW
 1wgXOZSgYM0gXDYPFs3g2gD2NOYgBALNdHlKdBkANQSJl7xeRpBga6kqR6f8V+r7NKVs
 5kagykcsPUraCfD/2MDKSpAZ088ieYiMrD8Z3Y7g02ce2RyOTluhVEXe6fdi2e7uVY+s
 m1JKPWYKfY+H/JMjqu0x4vMweryk/p/GjPNFA77SaFUoWUPYwr3dOcxzDLkSH3D6GEb8
 hIAo1yWlEdQGb6p+0pnAT+a+PnJGCeETJJU4HdYUjdR9/83ggeeXceb4G18oziaUXZY8
 PFRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797848216; x=1798453016;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6xgvRPNgQqjFYliGc54F7qskEhJuMRyNKpgqa/esfYE=;
 b=mZkEvJJTwwK6OWxaOE/9vwm/809Znwcu4Kehvm0grNWDxply2cx6hci7kFNYRCyJEU
 mHspSjhRmXk6d+2RDiZJ4R+GVeiMr0vsgWDG+it/UsWY+aX84DllNbFKMMgxg/YQfDIV
 l6Rj7Z9o5PJxEj3R3wgTiTzSASciZwFLKk/R2U20qbSw6XryNUJVmEwOqRJUbxUVr3Yw
 W9AVa4nfgMpOvDtGG6FY1YlqAMnrn4qamKS/YxloH2q+kMLl0FkZpoxn86zRQMuHIGtQ
 3IicII8qvNtMY/spOSrfst5h2Sqpg9GcvKi4TzIquuz4DcWXC/HoOLyP1snvfqH11vS+
 ZsdQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH6iH9sSKd1M54fRXdh62DgYw8Ww70BDIi2K8KRKTIJK4k6rqRN7d/nDEvbm1TNwalkKUkIACsLrYE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHGrKdiEZviTzhtS6aFfeUXrcEcsLNQUWgQqR10OgqIAICTgs4K
 vxBZJH7q5NASMN0qJFUkSImPO/4SENCnBqjxbEzNr2oYlHonHvkLkPaw
X-Gm-Gg: AZFdTZcUdG7FgKfVZ0uOmzJp+ynApVFdGl5vL0XgSK4TZOAxi2nmzyjfpScr8f6YaID
 GVkPHvZnucHzkCWPx51Nu4LevTWR8KsF1tQyCWJu2kA48xXZviFuc47d31awSu4fo4p2i+EDXmo
 SKzib78U0tagJdWPUwDjEfpX6I0jxN6eTYZTPorosDYRKM1MJ1AWOnmhfdsKdrfJQ2LBYbdJAHT
 4lUCJQe+MAfkMAxyd90Wd0MSNgFMv9rQWU7xxtFeTnwZ/Jzr/qYF1WaErP5mAgqWJURIbOxIofW
 +S6tXk6aW3Ps/TYQCE5w0jOG2Bgp47+ecXT8zmiaEjog8e9p/Ny39JN7HY82LBaF+3onoyXzWUn
 ksbqROBopSpWapNxnKdOi3oncTKIXsOgS8GHF2sYdofCB+Ck79nf49xDRFbFumMTBnfBBN8vxXa
 Uf4dV05GeR2AioqO2bBbOdIsY2U9ek1rk7JWf4QB7I67Idh20bae6dF1LezC4y+PsRELc1vv6la
 ZmdEA7YadzUzvg9O6STxRKWpNWowaKOvuyUQ51YgLvGRCcYluEd5dlyBYlKqOTP/CzrNh+XO8FX
 Agr/ydf4IMIhK7j00y6zqBZgmO9lcmH29VumNYNs9rm+Nw==
X-Received: by 2002:a17:90b:5805:b0:3b8:adae:e1d2 with SMTP id
 98e67ed59e1d1-3b9b3ef1c1bmr8245898a91.4.1797848215686; 
 Mon, 21 Dec 2026 02:16:55 -0800 (PST)
Received: from [127.0.0.1] ([204.152.208.132])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce41d361551sm5542198a12.30.2026.12.21.02.16.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 02:16:55 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Qiang Yu <yuq825@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, lima@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v5 1/2] drm/lima: fix NULL entity dereference in error task
 dump
Date: Mon, 21 Dec 2026 18:16:37 +0800
Message-ID: <20261221101637.2175315-2-wirsbf@gmail.com>
In-Reply-To: <20261221101637.2175315-1-wirsbf@gmail.com>
References: <20261221101637.2175315-1-wirsbf@gmail.com>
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
already referenced for the lifetime of each task, initialize them in
lima_drm_driver_open() before exposing the VM to userspace, and read
them from task->vm in lima_sched_build_error_task_list(). This avoids
per-task submission overhead and leaves the driver-load empty_vm
untouched.

Fixes: b78edd46f6a9 ("drm/lima: save task info dump when task fail")
Cc: stable@vger.kernel.org
Suggested-by: Qiang Yu <yuq825@gmail.com>
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
v4 -> v5:
- Move vm->pid and vm->pname initialization from lima_vm_create() to
  lima_drm_driver_open() so it does not run for empty_vm at driver load
  time (Qiang Yu).

v3 -> v4:
- Move pname and pid from lima_ctx to lima_vm (and initialize in
  lima_vm_create()) instead of copying them into lima_sched_task on
  submit, as suggested by Qiang Yu. This also fixes the data race on
  lima_ctx_create() initialization reported by Sashiko.

 drivers/gpu/drm/lima/lima_ctx.c   |  4 ----
 drivers/gpu/drm/lima/lima_ctx.h   |  5 -----
 drivers/gpu/drm/lima/lima_drv.c   |  4 ++++
 drivers/gpu/drm/lima/lima_sched.c | 18 +++++++-----------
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
diff --git a/drivers/gpu/drm/lima/lima_drv.c b/drivers/gpu/drm/lima/lima_drv.c
index 9a0eb1092..99f533fd8 100644
--- a/drivers/gpu/drm/lima/lima_drv.c
+++ b/drivers/gpu/drm/lima/lima_drv.c
@@ -3,6 +3,7 @@
 
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/pid.h>
 #include <linux/platform_device.h>
 #include <linux/uaccess.h>
 #include <linux/slab.h>
@@ -225,6 +226,9 @@ static int lima_drm_driver_open(struct drm_device *dev, struct drm_file *file)
 		goto err_out0;
 	}
 
+	priv->vm->pid = task_pid_nr(current);
+	get_task_comm(priv->vm->pname, current);
+
 	lima_ctx_mgr_init(&priv->ctx_mgr);
 
 	file->driver_priv = priv;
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
