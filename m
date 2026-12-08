Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12EC7606A333
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:46:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qQ14U4X7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6898410FC37;
	Tue,  8 Dec 2026 15:44:20 +0000 (UTC)
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com
 [209.85.214.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2746E10E555
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 09:56:42 +0000 (UTC)
Received: by mail-pl1-f180.google.com with SMTP id
 d9443c01a7336-2f1713db53aso5812165ad.1
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 01:56:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796723802; x=1797328602; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jBFGZtMCX2+aff2E8ElQHhKYFpBCSewl7OMy+S0+Xn4=;
 b=qQ14U4X7m/yrFiH5+xkHEcwbWF6UV3wlqqH6rfeua/LIILCRCON/kFk00A4ORu4JrI
 qr06kNGrTPjJ/4KTqZVD9qPurZRxyiGF6gXHvBxkuvoQY8v8SJAGB+tBxiqm6ACql3o7
 aWI0vOq01V6YlPgQnPnzj7oE2OOHDcXAtXwI9k+Dh99vwXZ+L2FhmA2rrhMND1JUJpbi
 KE4G3oJKdMY3vb7agUudTl+XztZHp1uXwgCcEA+Kgvb3NP42sje2nTqTLOKtNl1xZS8I
 IxTq/kuPjgxvoeMCCvAsdJBft15V55vfKaxeFxG31891rtrvtVVVMAHAUfqr7vVqXUW1
 ABAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796723802; x=1797328602;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=jBFGZtMCX2+aff2E8ElQHhKYFpBCSewl7OMy+S0+Xn4=;
 b=Z3Y0if+KzeD+9hb/0gOTGXlJOkIPPydxwA+oXDDp/03cVYFLys8SF6NOE6fG0SUxI/
 gEU7nNDdBfIC4rPVESpvMjg6fL4ujVuSVv1gig7gStMG5qi/oFfMCJUc2thd4owGgJSy
 6zqXduHx7/TjDaogJVYY06gGwsl91RXPWUqWjR6teiq+V9XUDPRJ4CRMxjkqI/uCV5cZ
 VRROc0YjNc2Xc3taFn47W4IRk6eqF+QnyFWznNa80WURx1fmNOLWkX5nGCdVlssBr/hv
 Rzn+GcUwDsXZVBVk0F6bAs8L6elEQk7oRyXUJcLZ2rGKqVNZUddJoLDwf/hTPVLQXsN3
 +3NQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE6bXHmxkKjX1X5aAHVNfiBECDc/eLlbYzI7ff26Ajr/g8DpcD4yZ7I6Ksa2qse9jTDt7id1Hbx0Eg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH34JbJ3LItBYDKZlFwhTh1ZdUrYy/oP9m7+iFJP/4xQmdTFdcW
 p0YpyzwVoA5h7VQW5/3u2ZZxqM+sfxqXOXanfrucp6jrSyVEbZ3tEssE
X-Gm-Gg: AZFdTZf+f8xmNMBOoFgamn+gCUYSddQbdJ23hUdA0FtB5gK9PjvSxiJXhGbQeWt+zem
 Gr5FJX39i/q/dDgB7Ik2F4D2nYN+OI9kLBwSsbdVDRP0U3WRWyHfk5XEwMdLbIdNdKqOXTLcuBn
 fn1Be164nOnrS55CRvWmXDF1z2t+vM5ZDzlaz7XlDL8gu2gxQNQVWgOupvAP1kq/xUT2mFtetmR
 IUhbtcf2+fv0beXpaw/CDGHdnE0mmFP0yDyP7cLu+hrIVRCo+UCBS7FueOoXDD2UjMctiEdTyAV
 Qn89vgm6fYC3YWof7mwCuv9oh/+5HTGH7QkIfbqGiM2Yqbai44pHI3RcGT18qtMcmTdJ6NpP22f
 nL70HTLjxvyyi1St4iTuoLzyR97BIovsdpI5ZpOaIXPHa8HwHr/verARVf6PA0L1RGL2AAgc42P
 UkdyYmGmcLzxVh+FiQkeBrUqAk7PkCWoF7KyE3cYZoUccS7Bl5lDpJQwVM7Bzp3G5pVEpYTWZqd
 NA9LrZPJHx7MWHSzACgUPZ8ZN3FYe8y3q7FzpIwrZ5w/PWw/q8Sv1CTO3Z7ovk3wxwwNo9MbZPe
 8ZsU4I8ut18clg7/SBQ7yZyZtA==
X-Received: by 2002:a17:903:2acd:b0:2ef:d8ce:83e6 with SMTP id
 d9443c01a7336-2f1e7fa89famr163194285ad.0.1796723801699; 
 Tue, 08 Dec 2026 01:56:41 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b793fe6dsm66356265ad.44.2026.12.08.01.56.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 01:56:41 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Qiang Yu <yuq825@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 lima@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Li Sheng <wirsbf@gmail.com>
Subject: [PATCH v2 1/2] drm/lima: fix NULL entity dereference in error task
 dump
Date: Tue,  8 Dec 2026 17:56:32 +0800
Message-ID: <20261208095633.2973963-2-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208095633.2973963-1-wirsbf@gmail.com>
References: <20261208085104.2881023-1-wirsbf@gmail.com>
 <20261208095633.2973963-1-wirsbf@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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

lima_sched_build_error_task_list() obtains struct lima_ctx via
container_of() on task->base.entity. However, drm_sched_entity_pop_job()
clears sched_job->entity to NULL before dispatching the job, since
commit 96c7c2f4d5bd ("drm/scheduler: set entity to NULL in
drm_sched_entity_pop_job()"), making ctx an invalid negative offset from
NULL and causing a kernel oops whenever error task dumping is enabled and
a job times out. On older kernels where entity is not cleared, ctx can
already be freed while the job is running because lima_ioctl_gem_submit()
drops its reference right after queuing.

Copy pname and pid from lima_ctx into lima_sched_task at submission time
and read them from task in lima_sched_build_error_task_list().

Fixes: b78edd46f6a9 ("drm/lima: save task info dump when task fail")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
 drivers/gpu/drm/lima/lima_drv.c   |  3 +++
 drivers/gpu/drm/lima/lima_sched.c | 18 +++++++-----------
 drivers/gpu/drm/lima/lima_sched.h |  5 +++++
 3 files changed, 15 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/lima/lima_drv.c b/drivers/gpu/drm/lima/lima_drv.c
index 9a0eb1092..ad6536707 100644
--- a/drivers/gpu/drm/lima/lima_drv.c
+++ b/drivers/gpu/drm/lima/lima_drv.c
@@ -154,6 +154,9 @@ static int lima_ioctl_gem_submit(struct drm_device *dev, void *data, struct drm_
 		goto out1;
 	}
 
+	strscpy(task->pname, ctx->pname, sizeof(task->pname));
+	task->pid = ctx->pid;
+
 	submit.pipe = args->pipe;
 	submit.bos = bos;
 	submit.lbos = (void *)bos + size;
diff --git a/drivers/gpu/drm/lima/lima_sched.c b/drivers/gpu/drm/lima/lima_sched.c
index 9a1e6b9ec..17c39ff7c 100644
--- a/drivers/gpu/drm/lima/lima_sched.c
+++ b/drivers/gpu/drm/lima/lima_sched.c
@@ -277,11 +277,6 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
 	struct lima_ip *ip = pipe->processor[0];
 	int pipe_id = ip->id == lima_ip_gp ? lima_pipe_gp : lima_pipe_pp;
 	struct lima_device *dev = ip->dev;
-	struct lima_sched_context *sched_ctx =
-		container_of(task->base.entity,
-			     struct lima_sched_context, base);
-	struct lima_ctx *ctx =
-		container_of(sched_ctx, struct lima_ctx, context[pipe_id]);
 	struct lima_dump_task *dt;
 	struct lima_dump_chunk *chunk;
 	struct lima_dump_chunk_pid *pid_chunk;
@@ -294,15 +289,16 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
 	mutex_lock(&dev->error_task_list_lock);
 
 	if (dev->dump.num_tasks >= lima_max_error_tasks) {
-		dev_info(dev->dev, "fail to save task state from %s pid %d: "
-			 "error task list is full\n", ctx->pname, ctx->pid);
+		dev_info(dev->dev,
+			 "fail to save task state from %s pid %d: error task list is full\n",
+			 task->pname, task->pid);
 		goto out;
 	}
 
 	/* frame chunk */
 	size = sizeof(struct lima_dump_chunk) + pipe->frame_size;
 	/* process name chunk */
-	size += sizeof(struct lima_dump_chunk) + sizeof(ctx->pname);
+	size += sizeof(struct lima_dump_chunk) + sizeof(task->pname);
 	/* pid chunk */
 	size += sizeof(struct lima_dump_chunk);
 	/* buffer chunks */
@@ -340,14 +336,14 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
 	chunk = (void *)(chunk + 1) + chunk->size;
 	memset(chunk, 0, sizeof(*chunk));
 	chunk->id = LIMA_DUMP_CHUNK_PROCESS_NAME;
-	chunk->size = sizeof(ctx->pname);
-	memcpy(chunk + 1, ctx->pname, sizeof(ctx->pname));
+	chunk->size = sizeof(task->pname);
+	memcpy(chunk + 1, task->pname, sizeof(task->pname));
 	dt->num_chunks++;
 
 	pid_chunk = (void *)(chunk + 1) + chunk->size;
 	memset(pid_chunk, 0, sizeof(*pid_chunk));
 	pid_chunk->id = LIMA_DUMP_CHUNK_PROCESS_ID;
-	pid_chunk->pid = ctx->pid;
+	pid_chunk->pid = task->pid;
 	dt->num_chunks++;
 
 	buffer_chunk = (void *)(pid_chunk + 1) + pid_chunk->size;
diff --git a/drivers/gpu/drm/lima/lima_sched.h b/drivers/gpu/drm/lima/lima_sched.h
index 1a08faf8a..b6ee5294f 100644
--- a/drivers/gpu/drm/lima/lima_sched.h
+++ b/drivers/gpu/drm/lima/lima_sched.h
@@ -6,6 +6,7 @@
 
 #include <drm/gpu_scheduler.h>
 #include <linux/list.h>
+#include <linux/sched.h>
 #include <linux/xarray.h>
 
 struct lima_device;
@@ -31,6 +32,10 @@ struct lima_sched_task {
 
 	/* pipe fence */
 	struct dma_fence *fence;
+
+	/* debug info */
+	char pname[TASK_COMM_LEN];
+	pid_t pid;
 };
 
 struct lima_sched_context {
-- 
2.56.1

