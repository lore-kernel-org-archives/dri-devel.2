Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB3C606A325
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 16:36:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1iC4VDN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7018410EA90;
	Sat, 12 Dec 2026 16:36:26 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A18FE10EABC
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 16:36:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 61045442A7;
 Sat, 12 Dec 2026 16:36:20 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797093380;
 b=qzERFE+r6GYxsox3+yOkN86rMWLvaBBOhIC8zrM2f/bOQXG2u2eyNHfzkFqKBIA8bmJI
 sGsmlri7q2KSWSbKuUrakqqLUP1d0Qjqv/Nm0WXO8JgyoeqZXdVBpvT1uySfD64riQEo9
 0SvBHT3Tok+DtHSiUnjZ4M4nF9g8ThywqgUjy+o+kGYNv0gbRFSCeR7XnPMUQ3G3blxZL
 cqs+9n+Culb/QfIib/u72v42Tte/MJH4D5Oy/2+Gvm87yH4ADxs0lXXNZSJgetAaa8c29
 hqhp061S2XxLVLhTTS26nt11weti5y6FpMbJLM5XunNzGy/gFAQirnjjwwMP7+rNI1g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797093380;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=lg4qqs50vPqhDio48cKhQyJeFkahcUFnUFSa9ePOXb4=;
 b=qtSMZDj3hknSPgsUTeDISQHA7pEHxBaNVVscTk58ZfI+q6IGWa5+hNSDDPFacJHgy+2k
 auvHppbLbeoaCj7BbwOgMMQvtLLC6xEo1hgu40T3CWVAPROecEyUqwotN6YxsQLk9io6B
 p5q9bKOcIu2m8E/hZ+wKEoc6U5FmemsP0tgz2aC3Vuz0siEFEJLLMply9oMzqDq4GFrBl
 FIsKV3dE1Ie8qxkBEZo8ctj3VwZ/X9YbdPhZpYz1WRo/YRMTWyQ24bdt9kN3FIqhTyr8D
 ZFP27NYfx6HcuSXbrC8pybBB6jNJVnYJ4ewoy9M+JYYJu17GY0RyQNe51C4+5FCpcDg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 988251F01564;
 Sat, 12 Dec 2026 16:36:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797093380;
 bh=lg4qqs50vPqhDio48cKhQyJeFkahcUFnUFSa9ePOXb4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=P1iC4VDNhGrSBz9dpBARmdKfRVjIwBvvelNb0QMwF3lKWSVZUTWuVX85Qdbgj0n7N
 uDXVZpe2+RbiZ56jXVRNJnbRTOUcYh2FiK6Icbvr5Gi/e7SEB7ZZmfJ9TXiElhb2E9
 rw0ptL0uZOMtjbMXRJYXeka0ZWwiHczryMUXBB/vuvaZVmiA47dBp/qcRoqlOyjkZX
 KupKEHMYk5/wXo0EQI3ssskJWThbbgU5QN7AsJU/ypKhVVR8tmygHPXM5iPaDwom1l
 Ka9Mq2QTzUHX2MY/RL21Um/nontXfLE8U5lX5Ds1inw0dXwHFIJlft6JVW4VCgxwvj
 60E44S8WDw11w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 2557E52F98;
 Sat, 12 Dec 2026 16:36:19 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sat, 12 Dec 2026 16:27:46 +0000
Subject: [PATCH 6.12.y 2/2] drm/v3d: Serialize the scheduler timeout handlers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261212-v3d-612-v1-2-7c9ae84142aa@certik.com>
References: <20261212-v3d-612-v1-0-7c9ae84142aa@certik.com>
In-Reply-To: <20261212-v3d-612-v1-0-7c9ae84142aa@certik.com>
To: stable@vger.kernel.org
Cc: mcanal@igalia.com, mwen@igalia.com, itoral@igalia.com, 
 dri-devel@lists.freedesktop.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797092864; l=5388;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=hDcdFN21DLT2kWaAqlRq90Ig+PDMGJAkWPh54exZVZE=;
 b=wR6HNfXcpPREM+JZ9lx2lkUQLFbbGC74kZWap8H0CNRmNaUx8/etyW4A9wTFN3fvVC/PvYc1s
 FkaTCldjwR6AiUoJ48kVYtwZz4R5/95qQj4bqpl6mHcRV7Zmj+qjdfe
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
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
Reply-To: dickson.wu@certik.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Maíra Canal <mcanal@igalia.com>

commit 4da94744707b27a3ae1197bdd7127da4505dc5b1 upstream.

V3D exposes several independent hardware queues (BIN, RENDER, TFU and
CSD) but has only a single, global reset. A timeout on any one queue
therefore has to stop, reset and restart the schedulers of every other
queue as well. That makes concurrent timeout handlers unsafe.

`reset_lock` was never able to make them safe, as a driver-side lock can
only cover the driver's &drm_sched_backend_ops.timedout_job callback.
The scheduler handles the timed out job and its pending list around that
callback, outside of the driver's control, so a global reset triggered
by one queue can still interfere with another queue that is in the
middle of handling a timeout of its own.

Consequently, if a reset happens in the CSD queue while a CL-intensive
application is running, the global reset stops and restarts the CL
queue's scheduler while that queue is handling a timeout of its own. As
drm_sched_stop() and drm_sched_start() subtract and add the credits of
every job sitting on the pending list of the scheduler they are called
on, and as the CL queue's handler concurrently takes its job off that
same list and puts it back, the stop and the start no longer see the
same set of jobs. The CL queue is left with more credits in flight than
its limit:

[  327.302739] ------------[ cut here ]------------
[  327.302744] WARNING: CPU: 2 PID: 43 at drivers/gpu/drm/scheduler/sched_main.c:102 drm_sched_run_job_work+0x238/0x4d0 [gpu_sched]
[  327.302884] CPU: 2 UID: 0 PID: 43 Comm: kworker/u16:1 Not tainted 6.18.39-v8-16k+ #3 PREEMPT
[  327.302889] Hardware name: Raspberry Pi 5 Model B Rev 1.0 (DT)
[  327.302893] Workqueue: v3d_bin drm_sched_run_job_work [gpu_sched]
[  327.302984] Call trace:
[  327.302987]  drm_sched_run_job_work+0x238/0x4d0 [gpu_sched] (P)
[  327.302997]  process_scheduled_works+0x180/0x3d0
[  327.303010]  worker_thread+0x268/0x3e8
[  327.303016]  kthread+0x140/0x250
[  327.303022]  ret_from_fork+0x10/0x20
[  327.303031] ---[ end trace 0000000000000000 ]---

From that point on, the credit count of the CL queue is broken, causing
a complete GPU hang and UI freeze.

The DRM scheduler already provides a mechanism to serialize the timeout
handlers of different schedulers: an ordered workqueue passed as
drm_sched_init()'s @timeout_wq parameter. By default, each scheduler
queues its timeout work on the system workqueue, which runs the handlers
concurrently. Give all of the queues a shared ordered workqueue instead,
as recommended by the DRM scheduler documentation for hardware that has
distinct queues but resets globally.

Cc: stable@vger.kernel.org # 6.15
Reviewed-by: Iago Toral Quiroga <itoral@igalia.com>
Link: https://patch.msgid.link/20260728-v3d-order-global-reset-v1-1-e47be838158d@igalia.com
Signed-off-by: Maíra Canal <mcanal@igalia.com>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Upstream tagged this for 6.15, where 35e4079bf1a2 ("drm/v3d: Add job
to pending list if the reset was skipped") brought in the race. 6.12.y
has had that change since 6.12.29 as a5f162727b91, so it is affected
too. Applies cleanly.

Tested on v6.12.121: allmodconfig W=1 build (COMPILE_TEST, DRM_V3D=m)
of drivers/gpu/drm/v3d, base vs patched, no new warnings. Boots under
QEMU/KVM; the guest has no V3D device, so the timeout path itself is
build-only.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 drivers/gpu/drm/v3d/v3d_drv.h   | 6 ++++++
 drivers/gpu/drm/v3d/v3d_sched.c | 9 ++++++++-
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/v3d/v3d_drv.h b/drivers/gpu/drm/v3d/v3d_drv.h
index a15a17a4dbc6e..cf2b8f24b96cc 100644
--- a/drivers/gpu/drm/v3d/v3d_drv.h
+++ b/drivers/gpu/drm/v3d/v3d_drv.h
@@ -167,6 +167,12 @@ struct v3d_dev {
 	 */
 	struct mutex reset_lock;
 
+	/* Ordered workqueue shared by every queue's scheduler timeout work.
+	 * V3D reset is global to all queues, so the timeout handlers must not
+	 * run concurrently.
+	 */
+	struct workqueue_struct *reset_wq;
+
 	/* Lock taken when creating and pushing the GPU scheduler
 	 * jobs, to keep the sched-fence seqnos in order.
 	 */
diff --git a/drivers/gpu/drm/v3d/v3d_sched.c b/drivers/gpu/drm/v3d/v3d_sched.c
index 2dd678fd86071..d5e48ad63f159 100644
--- a/drivers/gpu/drm/v3d/v3d_sched.c
+++ b/drivers/gpu/drm/v3d/v3d_sched.c
@@ -875,6 +875,7 @@ v3d_queue_sched_init(struct v3d_dev *v3d, const struct drm_sched_backend_ops *op
 		.num_rqs = DRM_SCHED_PRIORITY_COUNT,
 		.credit_limit = 1,
 		.timeout = msecs_to_jiffies(500),
+		.timeout_wq = v3d->reset_wq,
 		.dev = v3d->drm.dev,
 	};
 
@@ -889,9 +890,13 @@ v3d_sched_init(struct v3d_dev *v3d)
 {
 	int ret;
 
+	v3d->reset_wq = alloc_ordered_workqueue("v3d_reset", 0);
+	if (!v3d->reset_wq)
+		return -ENOMEM;
+
 	ret = v3d_queue_sched_init(v3d, &v3d_bin_sched_ops, V3D_BIN, "v3d_bin");
 	if (ret)
-		return ret;
+		goto fail;
 
 	ret = v3d_queue_sched_init(v3d, &v3d_render_sched_ops, V3D_RENDER,
 				   "v3d_render");
@@ -934,4 +939,6 @@ v3d_sched_fini(struct v3d_dev *v3d)
 		if (v3d->queue[q].sched.ready)
 			drm_sched_fini(&v3d->queue[q].sched);
 	}
+
+	destroy_workqueue(v3d->reset_wq);
 }

-- 
2.43.0


