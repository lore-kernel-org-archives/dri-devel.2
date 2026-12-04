Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 393B0606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 06:35:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fy9g4ZjC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D5F3112910;
	Fri,  4 Dec 2026 06:35:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 94EE2112938
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 06:35:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7172243A05;
 Fri,  4 Dec 2026 06:35:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796366106;
 b=j8XcU31lXZaglOQf7Bl2zu3AkYdQqcJZlZcfu/utD7P2eeuhqSuHOaqhEliUkUNDHud/
 pmiICwN6Rb5qW88nVT9p0vmXgIUGs7pyLb62mwyHNe5OzN1LbBdKH/Xdz4n4CMwuR2PJ3
 vgul76vDU2VWKtamExo4O4U/N5+CxHIllGSAgaYEuDqhO+Y+mTiPo24d5WYUrA3jl8SKm
 8e3Hz8TA025fa2wPV1XTQoErQEhdJuPMHMZPZjlJ0gtVKkUgQ7Yc4ukzs5D3KbkhEyA6z
 +HqGjTFPbv08+EYaUrwoI0djGhtDkQG5ATqyBTg+7zFHnUbTjbssAtSFeWQci5QlPqQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796366106;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=AmKgPy6YwzPf2JHGLSikVd01x69uqd26rLigtXf6RDY=;
 b=jyJ7s8UrR0K1MQ7eDyP2ZmU3BCRcNTEhe+x47EEc8+sK6v6RGtvZHwLdo+SdSGU8AEp+
 QVInXu7kvWOyAq1umLcSy9jdq8Kbgyf/MQqqlvO+Ric7mQRURJhiPTswxbM1MP05fB3zE
 QvVmkHNHUfs4jNxWXM1+4XgIuGXf8EYtth5i7vPzvvXARzDAomw7GzyiB10Wn5YKLe/2N
 1WY0uiql2RDQU+u+F5h9UER+ypR3yKfGe9T8ML0PyGtzzVJo5y79O367ByYB9QsxjHkyN
 mHfJRBebq+pNxJEbXwlqwXOG7zSfnaa05VCC0PbgIhCj2YT2ihhxOMkkigkPnpxk60A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 929B51F00935;
 Fri,  4 Dec 2026 06:35:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796366106;
 bh=AmKgPy6YwzPf2JHGLSikVd01x69uqd26rLigtXf6RDY=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=fy9g4ZjCT1YBRKyvqzTsSJVrEu+cRxCoMkQJ/XPKrhbqtgbmzKANKcnRvh6pL0dXl
 HxUqEej68+pLBlSxxbZkPuJdKVmQEZPW9o5uA5OPzrEiLUskgrglc9MxJnt9gVJCQY
 C0DOunk4wGIKOZaz8geth5uLpwXIokMtrHiY/o3zVm/mqlWY3gcKkNXDgAZEUI7mKn
 z78YD7j4KhzKFw0EwtdmWxDLIj8r6HNNM9vqLAYwsVP/tK99ShjfQxohjEuukzPBI2
 2CVx5CV8pzJ8nd7IVklp614Os/Z3HQCzYckux7OSchuDdveaLMGKzBoS8Yisnj19d+
 7jg1i5ZTZdKSg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 1DC984D973;
 Fri,  4 Dec 2026 06:35:05 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 06:35:07 +0000
Subject: [PATCH v2 4/4] accel/rocket: Reset the core at unbind
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-rocket-fixes-v2-4-e9f9bb6f1304@gmail.com>
References: <20261204-rocket-fixes-v2-0-e9f9bb6f1304@gmail.com>
In-Reply-To: <20261204-rocket-fixes-v2-0-e9f9bb6f1304@gmail.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Midgy BALON <midgy971@gmail.com>, 
 Jiaxing Hu <gahing@gahingwoo.com>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 stable@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796366104; l=2340;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=Llwnpz7lemGq3AKXsu1LSt8XvlhCvCFXNmpRcx0n730=;
 b=o6T14GfuL8zDdfZEm/UbHL74hTRfxyGwxhDSCvjTpOqbVznb4JL2VcLVTSDSWnDt6Lhu2B8Uz
 RyLZA5V2+jlD/2uxOyHMwmsd7Cm9AXyzYsSBZbq6BUbSCGIQRgFRZxZ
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
do not start jobs after that.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/accel/rocket/rocket_core.h |  2 ++
 drivers/accel/rocket/rocket_job.c  | 13 +++++++++++++
 2 files changed, 15 insertions(+)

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
index 8bc0b80d9190..2d636f983ced 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -334,6 +334,9 @@ static struct dma_fence *rocket_job_run(struct drm_sched_job *sched_job)
 	if (unlikely(job->base.s_fence->finished.error))
 		return NULL;
 
+	if (READ_ONCE(core->removing))
+		return ERR_PTR(-ENODEV);
+
 	/*
 	 * Nothing to execute: can happen if the job has finished while
 	 * we were resetting the NPU.
@@ -515,6 +518,7 @@ int rocket_job_init(struct rocket_core *core)
 	int ret;
 
 	INIT_WORK(&core->reset.work, rocket_reset_work);
+	core->removing = false;
 	spin_lock_init(&core->fence_lock);
 	mutex_init(&core->job_lock);
 
@@ -554,6 +558,15 @@ int rocket_job_init(struct rocket_core *core)
 
 void rocket_job_fini(struct rocket_core *core)
 {
+	/*
+	 * drm_sched_fini() leaves the job on the NPU. Reset the core on the
+	 * timeout queue, serialised with timeouts; that cancels pending jobs.
+	 */
+	WRITE_ONCE(core->removing, true);
+	atomic_set(&core->reset.pending, 1);
+	queue_work(core->reset.wq, &core->reset.work);
+	flush_work(&core->reset.work);
+
 	drm_sched_fini(&core->sched);
 
 	cancel_work_sync(&core->reset.work);

-- 
2.55.0


