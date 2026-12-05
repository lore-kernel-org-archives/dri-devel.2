Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D0CA606A330
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 06:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AKtDNn2h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E46B110E5E3;
	Sat,  5 Dec 2026 06:51:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A74CA10E5E3
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 06:51:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7266745E7D;
 Sat,  5 Dec 2026 06:51:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796453468;
 b=bFl/zT5PbUeGBwhW7RJmQpnE99ZS/0hKUdIDAdL+uTxK6hdJoG7WIMIem+u+l2xHjLr0
 3fGBlcuVXGbuTsaUzKNewMDNyXrqA6yWkFNQdv8bILronzXYkcRhTLaRgFZCkEillRyYd
 warIZ8iQxOtJf6R1n9USzjb6XO6s2uyrsfSTOmdq4VXhPqkoG6h4kYq4QeDmwVSFhM5nm
 y4d3ZqjaKvBD3hSlQMINihvopo4GrP2kn9SNPVkbrw2tZvpd43+Xl5wNzrtrloRBVfDEy
 YsY/VAhjehDnZULfzmlUeMLViweSuWwZky/TYVPmU9QqA87xfZhYsGWaepSSzHyr9Bg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796453468;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=LBNlOnyj+ds1VsvmsrZTwxGoq8+x6ANtoupaXEJgf/w=;
 b=gUTJQKRwmwPQ9jZwHxB6bZeKw0ZY6qPG3nBP6tVhGKMhCelRnO23l7KhlV2K0vrJBcW6
 YB/0OPc1bOj7fTSEDAmN23TvYisEqt9deOJj3Ge8X6NdRBNGubbcRA+ACaTuThO2DyH4D
 mjnnq/jD6YeI0UzgovtWj3CaGPWKXaWy4sEwjf5ibYIDyv8+VyGCQrn8Q9gGUyFely0ue
 zU6+hQLTzHcW1QgjKPq8hCoqGkZ/GgpMNwke5HVgUDB6TZzFxIUulbV1H0Sj/5krF4rNR
 RvKDSYbNFFzMI0PGQsU6iUgJW0D5h/xBWJr8Z19yhqVnxuP4mRyPg7qcwgI8mp2LMcg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id A6F161F0092B;
 Sat,  5 Dec 2026 06:51:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796453468;
 bh=LBNlOnyj+ds1VsvmsrZTwxGoq8+x6ANtoupaXEJgf/w=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=AKtDNn2h24NO2++RhG+0/TNFfA95mi3DZi79eo/eTgNEGVlGKeiIUvFYlbP1h98dO
 DV4l+aBs98vWmL2oZArIIO4xSljH/UyqCku22r+L4L0Q/tb4j6Q7lBDpm86B6gbUH2
 X4kSLpJvKGO7tBMAmSvfjEpJkciUZ4yyX2tTI0KW64F3qRBTSJ7/SAa4G6aQosijwe
 KdxUQcoS0vv+GTgEBd1bj7P+GVI5+0LmTgcsdeVc4gsL7EwjHhgcCUxpN6kpkwSiq/
 X/G1mWCf4NMZpqv2mYjakjq+8L6KZ7xw/1tovTksG5zqqj6ehfsVr85GsAGkEvF8fk
 QBwfWacVyRRUQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 9A4EC501DD;
 Sat,  5 Dec 2026 06:51:06 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 06:51:09 +0000
Subject: [PATCH v3 5/7] accel/rocket: Reset the core at unbind
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261205-rocket-fixes-v3-5-e5032fa408a3@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796453465; l=3110;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=gGPGAXvcHdZGCVDGnFTs/b73ZyqcJhBpqURt4NX1v5E=;
 b=97szEs4gO6dYDPym/8bFcvVmzwFrkfw8pt4/y76n0JXkI1eOlo97Vm8WcqQK5p4eLra4/f4xJ
 6t/xKNx8ZOyA47jyn4/LBbOFaiVYjCFntxJO9+6/SttY45hN+AxQXD+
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

drm_sched_fini() leaves the job on the NPU running. If it completes
before devres frees the interrupt, rocket_job_handle_irq() detaches
a NULL IOMMU group. If it hangs, its fence never signals and a file
close waiting for it blocks forever.

Reset the core before stopping the scheduler, as on a timeout, and
do not start jobs after that. Timeouts from then on leave the core to
that reset, so none restarts the scheduler during drm_sched_fini().

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/accel/rocket/rocket_core.h |  2 ++
 drivers/accel/rocket/rocket_job.c  | 17 +++++++++++++++++
 2 files changed, 19 insertions(+)

diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 0b7e82ae7ef2..6bbdba221e9e 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -64,6 +64,8 @@ struct rocket_core {
 		atomic_t pending;
 	} reset;
 
+	bool removing;
+
 	struct drm_gpu_scheduler sched;
 	u64 fence_context;
 	u64 emit_seqno;
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index d83306eaeb86..b44101800f85 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -330,6 +330,9 @@ static struct dma_fence *rocket_job_run(struct drm_sched_job *sched_job)
 	if (unlikely(job->base.s_fence->finished.error))
 		return NULL;
 
+	if (READ_ONCE(core->removing))
+		return ERR_PTR(-ENODEV);
+
 	/*
 	 * Nothing to execute: can happen if the job has finished while
 	 * we were resetting the NPU.
@@ -453,6 +456,10 @@ static enum drm_gpu_sched_stat rocket_job_timedout(struct drm_sched_job *sched_j
 	struct rocket_device *rdev = job->rdev;
 	struct rocket_core *core = sched_to_core(rdev, sched_job->sched);
 
+	/* The reset work queued by rocket_job_fini() resets the core */
+	if (READ_ONCE(core->removing))
+		return DRM_GPU_SCHED_STAT_NO_HANG;
+
 	dev_err(core->dev, "NPU job timed out");
 
 	atomic_set(&core->reset.pending, 1);
@@ -466,6 +473,7 @@ static void rocket_reset_work(struct work_struct *work)
 	struct rocket_core *core;
 
 	core = container_of(work, struct rocket_core, reset.work);
+	atomic_set(&core->reset.pending, 1);
 	rocket_reset(core, NULL);
 }
 
@@ -514,6 +522,7 @@ int rocket_job_init(struct rocket_core *core)
 	int ret;
 
 	INIT_WORK(&core->reset.work, rocket_reset_work);
+	core->removing = false;
 	spin_lock_init(&core->fence_lock);
 	mutex_init(&core->job_lock);
 
@@ -553,6 +562,14 @@ int rocket_job_init(struct rocket_core *core)
 
 void rocket_job_fini(struct rocket_core *core)
 {
+	/*
+	 * drm_sched_fini() leaves the job on the NPU. Reset the core on the
+	 * timeout queue, after any running timeout; that cancels pending jobs.
+	 */
+	WRITE_ONCE(core->removing, true);
+	queue_work(core->reset.wq, &core->reset.work);
+	flush_work(&core->reset.work);
+
 	drm_sched_fini(&core->sched);
 
 	cancel_work_sync(&core->reset.work);

-- 
2.55.0


