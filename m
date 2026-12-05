Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 616DD606A33D
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 06:51:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DOq1L/iM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6FCE110E733;
	Sat,  5 Dec 2026 06:51:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D02A010E767
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 06:51:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3A9DD61CCA;
 Sat,  5 Dec 2026 06:51:09 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796453469;
 b=LzgDxq1FCb97PTJSkDatnXZyOhgL45hgxIfiq8fbP81hOsIJZza+Dei1lmJ4gHGXfu13
 NbK//CsGNobvIGISO0hzVwpbDOF9jDIN9r7ZiPNcvw88JKkMFemkMgFw518n5bNKA5Bc3
 Xc/rK8TcVQ/mwo/fJBZD8C9E02tHY3NL5mUM6i+zQxxFniQmORUtsUNAyCl3TBOMB/9Lz
 XNW1Sb8ds3IWXskptufv+aeeYG/3/0/49ONw/qhmJ7k76rXr/d9q48smYwde1T00bK4Yb
 Fj2z14a/ZfT9O7d4416/aXL5tQJz+8W0LNt+DSbMzPuRcP/Kxx9qJlD5QwcorDhztsg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796453469;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=ozZRugbDnypruBhfr1ZnZMKDXPG+m9w6GIw39Q5V3hM=;
 b=J9fbXjVIlYNXjhyum7dJCVYIsWBSowBfcDeHs0gVdBYj40JA/VKrDCuSkNJpPnsQrFuC
 nWIZnzKtiMxXWq3HjCN8PepskzkKK3x9ANXdn0k0E4NqlU9JGk1IIokwI7RrbF7fccfrI
 C77K0/Si2JFsH1Vzhw9obGeB2yXK4cXZ/wmCoVkmr4pbF3cXDrUie9ivIVHyW5+g9nV2W
 ZbDAcSzu8KbSgPxwv39JRFs4fEs4WQpX6aa/KcV0bVYAFvtsFHicDTuvG+WvrFl8s7aRh
 xYEiXdCALqi2jj1ZAAhY9Bo/6lnLnls89V+ly1nRmu6Jtqtb1ZqJw3gB2YsMm3X9wpw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 37E311F00A18;
 Sat,  5 Dec 2026 06:51:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796453469;
 bh=ozZRugbDnypruBhfr1ZnZMKDXPG+m9w6GIw39Q5V3hM=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=DOq1L/iM7QjfG3JtcWCvd8yoWY1ignumdHOwQ9zrMpXyQOJpKEpXJWsG9zmDxwR3g
 dswE90WyCWcoS3kFvbn36i5+FkK/4bBkn8lCr1fhSRO/Gx9cwNAg0RWGeLS6N25ZCn
 GZi9fAqo1ENSUfvgG1+xjoeZLyDt1tIgX0tMPSbhPB0RDZLcdif1OVgorSu7C8+uq2
 cln9eatFeE29TeXOyu5Hy+Hfi02BXjxvc+EWBUAKwsM/84CPfmcgABzsY8PIVtM77I
 XUnFXQdPP/zKQelVP7y0MbP1zqiA5bmbEqCDEKCPiLuL07U3QW1P/NLVH+chFtnPrj
 avLvilkDitq7g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id E61E2501E5;
 Sat,  5 Dec 2026 06:51:06 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 06:51:11 +0000
Subject: [PATCH v3 7/7] accel/rocket: Move open files off a core at unbind
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261205-rocket-fixes-v3-7-e5032fa408a3@gmail.com>
References: <20261205-rocket-fixes-v3-0-e5032fa408a3@gmail.com>
In-Reply-To: <20261205-rocket-fixes-v3-0-e5032fa408a3@gmail.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Igor Paunovic <royalnet026@gmail.com>, Midgy BALON <midgy971@gmail.com>, 
 Jiaxing Hu <gahing@gahingwoo.com>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 stable@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796453465; l=9215;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=Ur81oPIibUhI6n4TpNi4nye6b20LaeU2zjbJu9yKDZY=;
 b=KEXjCpyEgnL43CFAo2A3s24SZG1NGjbOktmo/a2HrASDQqPO51UqPV3QaDRtgC4/MuXwXW7O7
 z7vgcK7dw+VAeR14CphJ7AmMFkw+KH4202GgWYLEtx4rrM5b3f/VKnB
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: aiyengar1990@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arun Iyengar <aiyengar1990@gmail.com>

A file's scheduler entity can stay on the run queue of a core that is
unbound. drm_sched_fini() frees that run queue, and the next submit or
the file's close then uses it. Jobs queued on that core never run.

At unbind and bind, destroy each open file's entity, which waits until
its queued jobs have started (those for the unbound core fail with
-ENODEV), and build it again on the cores that are up. Wait for the
file's last job before the rebuild: close waits only for that one, and
the new entity could run another job next to it.
Jobs submitted on a file left with no core are dropped (-ENODEV inside;
rocket_ioctl_submit() returns it only with commit 3185975d75f8
("accel/rocket: Propagate job submission errors")).

Keep sched_lock and the core array until the DRM device is released,
as files closed after the last core is unbound still use them.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/accel/rocket/rocket_core.c   |   2 +
 drivers/accel/rocket/rocket_device.c |   7 ++-
 drivers/accel/rocket/rocket_device.h |   2 +
 drivers/accel/rocket/rocket_drv.h    |   6 ++
 drivers/accel/rocket/rocket_job.c    | 106 +++++++++++++++++++++++++++++------
 drivers/accel/rocket/rocket_job.h    |   1 +
 6 files changed, 105 insertions(+), 19 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index e51b64845a8b..f49efc18a66e 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -95,6 +95,8 @@ int rocket_core_init(struct rocket_core *core)
 
 	dev_info(dev, "Rockchip NPU core %d version: %d\n", core->index, version);
 
+	rocket_job_reinit_entities(core->rdev);
+
 	return 0;
 }
 
diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/rocket_device.c
index efd004194c1a..26a65e1b8a24 100644
--- a/drivers/accel/rocket/rocket_device.c
+++ b/drivers/accel/rocket/rocket_device.c
@@ -2,6 +2,7 @@
 /* Copyright 2024-2025 Tomeu Vizoso <tomeu@tomeuvizoso.net> */
 
 #include <drm/drm_drv.h>
+#include <drm/drm_managed.h>
 #include <linux/array_size.h>
 #include <linux/clk.h>
 #include <linux/dma-mapping.h>
@@ -33,7 +34,7 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 
 	rdev->max_cores = num_cores;
 
-	rdev->cores = devm_kcalloc(dev, num_cores, sizeof(*rdev->cores), GFP_KERNEL);
+	rdev->cores = drmm_kcalloc(ddev, num_cores, sizeof(*rdev->cores), GFP_KERNEL);
 	if (!rdev->cores)
 		return ERR_PTR(-ENOMEM);
 
@@ -43,10 +44,12 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 	if (err)
 		return ERR_PTR(err);
 
-	err = devm_mutex_init(dev, &rdev->sched_lock);
+	err = drmm_mutex_init(ddev, &rdev->sched_lock);
 	if (err)
 		return ERR_PTR(-ENOMEM);
 
+	INIT_LIST_HEAD(&rdev->files);
+
 	err = drm_dev_register(ddev, 0);
 	if (err)
 		return ERR_PTR(err);
diff --git a/drivers/accel/rocket/rocket_device.h b/drivers/accel/rocket/rocket_device.h
index c62d56701069..4ee8935def26 100644
--- a/drivers/accel/rocket/rocket_device.h
+++ b/drivers/accel/rocket/rocket_device.h
@@ -16,6 +16,8 @@ struct rocket_device {
 	struct drm_device ddev;
 
 	struct mutex sched_lock;
+	/* Open files, under @sched_lock */
+	struct list_head files;
 
 	struct rocket_core *cores;
 	unsigned int num_cores;
diff --git a/drivers/accel/rocket/rocket_drv.h b/drivers/accel/rocket/rocket_drv.h
index f7a77ea98467..cfd76b2428e8 100644
--- a/drivers/accel/rocket/rocket_drv.h
+++ b/drivers/accel/rocket/rocket_drv.h
@@ -24,8 +24,14 @@ struct rocket_file_priv {
 
 	struct rocket_vm *vm;
 
+	struct list_head node;
+
 	struct drm_gpu_scheduler **scheds;
+	unsigned int num_scheds;
 	struct drm_sched_entity sched_entity;
+	/* Serialises @sched_entity changes at close, core unbind and bind */
+	struct mutex entity_lock;
+	bool closed;
 
 	struct dma_fence *last_job_fence;
 };
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 53f0751d7a1e..7ad593984d3a 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -232,6 +232,11 @@ static int rocket_job_push(struct rocket_job *job)
 		goto err;
 
 	scoped_guard(mutex, &rdev->sched_lock) {
+		if (!job->file_priv->num_scheds) {
+			ret = -ENODEV;
+			goto err_unlock;
+		}
+
 		drm_sched_job_arm(&job->base);
 
 		job->inference_done_fence = dma_fence_get(&job->base.s_fence->finished);
@@ -520,6 +525,62 @@ static irqreturn_t rocket_job_irq_handler(int irq, void *data)
 	return IRQ_WAKE_THREAD;
 }
 
+/* Build the entity on the cores that are up. Called with sched_lock held. */
+static int rocket_job_entity_init(struct rocket_file_priv *rocket_priv)
+{
+	struct rocket_device *rdev = rocket_priv->rdev;
+	unsigned int core, n = 0;
+	int ret;
+
+	for (core = 0; core < rdev->max_cores; core++) {
+		struct rocket_core *c = &rdev->cores[core];
+
+		if (!READ_ONCE(c->removing) && drm_sched_wqueue_ready(&c->sched))
+			rocket_priv->scheds[n++] = &c->sched;
+	}
+
+	if (!n)
+		return -ENODEV;
+
+	ret = drm_sched_entity_init(&rocket_priv->sched_entity,
+				    DRM_SCHED_PRIORITY_NORMAL,
+				    rocket_priv->scheds, n, NULL);
+	if (!ret)
+		rocket_priv->num_scheds = n;
+
+	return ret;
+}
+
+/*
+ * Rebuild every open file's entity on the cores that are up. The flush in
+ * drm_sched_entity_destroy() runs the queued jobs; those for a removing
+ * core fail.
+ */
+void rocket_job_reinit_entities(struct rocket_device *rdev)
+{
+	struct rocket_file_priv *rocket_priv;
+
+	guard(mutex)(&rdev->sched_lock);
+
+	list_for_each_entry(rocket_priv, &rdev->files, node) {
+		guard(mutex)(&rocket_priv->entity_lock);
+
+		if (rocket_priv->closed)
+			continue;
+
+		if (rocket_priv->num_scheds) {
+			drm_sched_entity_destroy(&rocket_priv->sched_entity);
+			rocket_priv->num_scheds = 0;
+
+			/* Close waits only for last_job_fence: no second job on the NPU */
+			if (rocket_priv->last_job_fence)
+				dma_fence_wait(rocket_priv->last_job_fence, false);
+		}
+
+		rocket_job_entity_init(rocket_priv);
+	}
+}
+
 int rocket_job_init(struct rocket_core *core)
 {
 	struct drm_sched_init_args args = {
@@ -581,6 +642,9 @@ void rocket_job_fini(struct rocket_core *core)
 	queue_work(core->reset.wq, &core->reset.work);
 	flush_work(&core->reset.work);
 
+	/* drm_sched_fini() frees the run queues the entities are on */
+	rocket_job_reinit_entities(core->rdev);
+
 	drm_sched_fini(&core->sched);
 
 	cancel_work_sync(&core->reset.work);
@@ -590,40 +654,48 @@ void rocket_job_fini(struct rocket_core *core)
 int rocket_job_open(struct rocket_file_priv *rocket_priv)
 {
 	struct rocket_device *rdev = rocket_priv->rdev;
-	struct drm_gpu_scheduler **scheds = kmalloc_objs(*scheds,
-							 rdev->num_cores);
-	unsigned int core;
 	int ret;
 
-	if (!scheds)
+	rocket_priv->scheds = kmalloc_objs(*rocket_priv->scheds, rdev->max_cores);
+	if (!rocket_priv->scheds)
 		return -ENOMEM;
 
-	for (core = 0; core < rdev->num_cores; core++)
-		scheds[core] = &rdev->cores[core].sched;
+	mutex_init(&rocket_priv->entity_lock);
 
-	ret = drm_sched_entity_init(&rocket_priv->sched_entity,
-				    DRM_SCHED_PRIORITY_NORMAL,
-				    scheds,
-				    rdev->num_cores, NULL);
-	if (ret)
-		kfree(scheds);
-	else
-		rocket_priv->scheds = scheds;
+	guard(mutex)(&rdev->sched_lock);
 
-	return ret;
+	ret = rocket_job_entity_init(rocket_priv);
+	if (ret) {
+		mutex_destroy(&rocket_priv->entity_lock);
+		kfree(rocket_priv->scheds);
+		return ret;
+	}
+
+	list_add(&rocket_priv->node, &rdev->files);
+
+	return 0;
 }
 
 void rocket_job_close(struct rocket_file_priv *rocket_priv)
 {
-	struct drm_sched_entity *entity = &rocket_priv->sched_entity;
+	struct rocket_device *rdev = rocket_priv->rdev;
+
+	scoped_guard(mutex, &rocket_priv->entity_lock) {
+		if (rocket_priv->num_scheds)
+			drm_sched_entity_destroy(&rocket_priv->sched_entity);
+		rocket_priv->num_scheds = 0;
+		rocket_priv->closed = true;
+	}
 
-	drm_sched_entity_destroy(entity);
+	scoped_guard(mutex, &rdev->sched_lock)
+		list_del(&rocket_priv->node);
 
 	if (rocket_priv->last_job_fence) {
 		dma_fence_wait(rocket_priv->last_job_fence, false);
 		dma_fence_put(rocket_priv->last_job_fence);
 	}
 
+	mutex_destroy(&rocket_priv->entity_lock);
 	kfree(rocket_priv->scheds);
 }
 
diff --git a/drivers/accel/rocket/rocket_job.h b/drivers/accel/rocket/rocket_job.h
index 27db6f861250..ff9756cf09cb 100644
--- a/drivers/accel/rocket/rocket_job.h
+++ b/drivers/accel/rocket/rocket_job.h
@@ -48,6 +48,7 @@ int rocket_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
 
 int rocket_job_init(struct rocket_core *core);
 void rocket_job_fini(struct rocket_core *core);
+void rocket_job_reinit_entities(struct rocket_device *rdev);
 int rocket_job_open(struct rocket_file_priv *rocket_priv);
 void rocket_job_close(struct rocket_file_priv *rocket_priv);
 int rocket_job_is_idle(struct rocket_core *core);

-- 
2.55.0


