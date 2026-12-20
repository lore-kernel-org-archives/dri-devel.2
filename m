Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24BDB606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 10:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nTK82gck
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7478010E07C;
	Sun, 20 Dec 2026 10:21:46 +0000 (UTC)
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com
 [209.85.214.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6488910E0F8
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 10:21:37 +0000 (UTC)
Received: by mail-pl1-f172.google.com with SMTP id
 d9443c01a7336-2f59b2ae0f8so473045ad.2
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 02:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797762097; x=1798366897; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=t38fEUc0XLLdUh/sGVfnau76AVnXO5zjspXew+ic1xc=;
 b=nTK82gckDDmGtiK5pIovtnQYOtyEV022uoAUFcy5O7oCQ6XFUwEP0kpzPiEHHmag3d
 12unkffgKctXlOKril1Dszp+2DS/ALXgOXNxI3KTJOeZ+FzLCkZgmfcTpOziQDgHW5di
 h/Pv2+QvXGGinsRsuSfrOnPCXmg8598QB1zWkjJ5gdc7UVhEAYjkjNuoGYJ/wR20pgoU
 1VcZ+FRhkczkWo0MtWG062nLRuKXFXLKfHhVNBnrNJKmSP4MV+rHewOhPYj2b00Nd4AF
 pSEGnx3BZLQZGgOtRf8rdpl4NH1UnYuv8luFeBC3pri8cLFWfP82oGJbWy5KuJ4eBjMn
 x7zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797762097; x=1798366897;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=t38fEUc0XLLdUh/sGVfnau76AVnXO5zjspXew+ic1xc=;
 b=uzYoCe2DivycXvLQwqv8/B3SZmBe1Mx0D5Je1yXUQH2pPy7klFq7wyAlF3NJ0BgiAm
 sW1DJu0g+RXc51y+/FtF9TqH/Hali1x1ZhFn336TnPwQngmUHYSdEjQZczqiP84ouB1z
 1C72mLVoQ/kkpxAnuUtsEzKFGjt396vIvcBfkdT/3o6RCJOZdAQSvny5XnSQH3AMvIaL
 h4zf1bGPVHuA3JErIFIJXh29kPIwMJlPQECn97meWORwYjgh6+/M8RQb2N5+mQkPfCuP
 KwCaUbqs93LWAIjg5mRDCqu9ffnFDjBbNXxPLsm9tFfv7PIMyLC2zZc73ECg9RuxInaE
 EgMQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHNUOBMHNudFIAQxbEydLFeFLyqz4+krKMAszMlx2DRt4MJnapMWwMLotErBJMLDrGiuKnXi/ANXnU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGBXZk7H6KjFmZKjj0XfG+ggDpkrvIAMsaEJLV98UHDocY1zObI
 BKCmbO4pJX3yHHv9zzciak0hM3hztJrw5QvrDGz2P0XUuHjbMvKiVB3g
X-Gm-Gg: AZFdTZdsoUXRRCc0yWKAGH4+iU7PJb650UTbAOZv60cAyhGiZ/chjMKQuQYY7KK2d6p
 +NlbSgJ2jXvKKI8n2RZX0vkuZ6KHLhZoEcUvspWZJ/P+RZ4KYMKH4dEBGkxpjqhROGAqCZsKbGg
 0QpgW1bMmSkY29IUMhZfAY1gWzTBL7Z2RDSnqbYp+pzqu0ucgsm08b61wrVhKgaAuzyI2EBwaUK
 N3TeSwXzH1RWQzvB1RpeTJmOxmq4+RW6Vf9crothtcQmuOxjh3UKARvBf4vO0V0s+4ETBuAlHpM
 XLRmhH990j6YmKX+jj/Iy2nv67YTCCay9QAYIiImJMCz6henWLxsFmKyML2udwzY3x7RashANnz
 nztgpFzHNX47GIXdWOF8g+iQyrrzd3CH5lv0M1KzXmVrMdZ0/It6JIx2HlVjcXMlSW4IuH7+2in
 h2ffXw6/0aqKJgIlQiORszeLaD3VHWEHoLLCcHyv/WslzxU+82mv6xFiINv0789ql8Mo/lFffpY
 PA+HV/t96RSjsjnYBH44TYRwi/0CIE2OCk0EslKSvMNN/EyyhuKsevxKQs3VlDHyCgp7wTAD740
 9sxgF2KvoUx21sRHZkenTGZuhWJZY21emk6aYyxULJrW5co=
X-Received: by 2002:a17:90a:1009:b0:3ba:7d5c:bd40 with SMTP id
 98e67ed59e1d1-3ba7d5cc914mr2112493a91.6.1797762096827; 
 Sun, 20 Dec 2026 02:21:36 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9ae221f3esm6485706a91.0.2026.12.20.02.21.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 02:21:36 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Qiang Yu <yuq825@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 lima@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/2] drm/lima: fix NULL entity dereference in error task
 dump
Date: Sun, 20 Dec 2026 18:21:27 +0800
Message-ID: <20261220102128.1492541-2-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220102128.1492541-1-wirsbf@gmail.com>
References: <20261220102128.1492541-1-wirsbf@gmail.com>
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

lima_sched_build_error_task_list() derives the lima_ctx from
task->base.entity, but since commit 96c7c2f4d5bd ("drm/scheduler: set
entity to NULL in drm_sched_entity_pop_job()") the entity is cleared
before the job runs, so a timed-out job oopses when error task dumping
is enabled. Before that commit the ctx could already be freed, as
lima_ioctl_gem_submit() drops its reference right after queuing.

Record pname and pid in lima_sched_task at submit time and use them
instead.

Fixes: b78edd46f6a9 ("drm/lima: save task info dump when task fail")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
 drivers/gpu/drm/lima/lima_drv.c   |  3 +++
 drivers/gpu/drm/lima/lima_sched.c | 17 ++++++-----------
 drivers/gpu/drm/lima/lima_sched.h |  5 +++++
 3 files changed, 14 insertions(+), 11 deletions(-)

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
index 9a1e6b9ec..5e418ed39 100644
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
@@ -294,15 +289,15 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
 	mutex_lock(&dev->error_task_list_lock);
 
 	if (dev->dump.num_tasks >= lima_max_error_tasks) {
-		dev_info(dev->dev, "fail to save task state from %s pid %d: "
-			 "error task list is full\n", ctx->pname, ctx->pid);
+		dev_info(dev->dev, "fail to save task state from %s pid %d: error task list is full\n",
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
@@ -340,14 +335,14 @@ static void lima_sched_build_error_task_list(struct lima_sched_task *task)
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

