Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FFA6606A336
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:34:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z5RgvnO6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 045E110EFC3;
	Tue, 22 Dec 2026 12:34:18 +0000 (UTC)
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com
 [209.85.221.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 69F7710E552
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 12:33:48 +0000 (UTC)
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4ed8035ab61so498034f8f.1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 04:33:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797942827; x=1798547627; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Z6qsfX93I46RF+CyDz9mEhRyDq0jFFDsHI2XV/tfhpM=;
 b=z5RgvnO6MXC4RaOgpTy/unTA2ajQwAL4lyFWFEfPx3Y5dzoDKWioGIz4UBZYFKQz3e
 ChkD1J+8cvu2tzThqidYUhGIUzFCbIgbvQ1SpyURSzRJ4aIeuAdzPGQSTbMAYKEJ/SvX
 Oc4sBbwUt3o39cj9X93vDaIA7q6Cv5QgyQ4TVscBa7Q0dKawMbLE7ELWTjAcXiBJrQN2
 a8B2rgMyFmF0TOPE0b8wee532Fi05aECfNxqQ93Ge4LHLJoy8YhAS9Id9EAzgLo5HFEN
 XWllXrsehqfdamatimjFu5Vf+M80LeztfypZbwkcuq4R1yl7A7Zmi8Xs2XM2L17t473S
 V6fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797942827; x=1798547627;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Z6qsfX93I46RF+CyDz9mEhRyDq0jFFDsHI2XV/tfhpM=;
 b=U1Y6wDVq6cUEuDD1imTiRR+A4yJ/TLjVnfV4V5O/5we2kkEQ9oG9CCXXL1inj75vgc
 0SGLv9y0P0aEOBQkaB0QTwf5ARcq1MoGDSXk8pUB5ncZfrvHtb5AKgc2ykWfzzZAZjol
 p8DwhGrzS9Dyw3GTCdSYhkspwvWrC29eylpTxSIFPqMKUOMXBOgZIuHzF5MFeM6eWRVa
 DvgPf6DLIx1byZWL05qhweJo8M5/rJMyGNnTlHKHXJR8KoVHbYziYGYMGvHSg5bsczm6
 CFe7NRncLLleSgkL/ZP3VNWhKAhDRPbQOcTw2ZAplg6e1vRZwBGBAUhYsciizbLefe2U
 zkkQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGMhN7vFmPI5oWM0nJsV0Lnpq3BIRDfU3n/r+WOKs5Wbte81dDHnFhWGVMtQTrICq/PRTkZWFcHOyM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGss1CfzmxUBnKHa777U9f+9ldLY/ALJCjIdmKd0+7m6x+mXhXA
 3Jo+/57I9xLWjlPWRadE8EW2Vsk7YaZmKL0XTNmvnh2wBe64echzYC9C
X-Gm-Gg: AZFdTZfvP2eKTpH+dd9Mgyo3zuWPlLtNV96lB6iiRZLaCRt+7iaMJkC0XBCMS5WZjA3
 Y0evJgo4m1CpBzjxl0zvewqZrCK1wzUX1e0aedI5d2bAMJjE/3Z3ZevQPhtAdXFE/j6PQImCyTd
 q82i1nKUq6KVVnbbl21AKtj1Ux8iOAEWEc6xkIxm8UQ2881WPljTW9t2ajJTgRWZifWf6WVYXS1
 u4VZSekYSmDDKnvndSCaMcmsL/Dzh+N3OXSoCBh8UA8Bpw/WyI1D+AKTU95wpDvJ5YlzqTCvHx4
 iojiaoK1p03bgWUl17Go1+yK6qhl/Fl9MiXmAIfAAFWz29yKqxztgSO4Vx5CmG3syakfkD0b5df
 NSfZfHAXzwg0ySuNKr3JBqK86AQqe6uRiOOuhgauijBflbNWiqBDfqKCokn/wwnGDmjcxSU7qr1
 1F71pszcq+BmFqn8KP6PzsX37+aMk/JJUdU4pO4xPST7BBNL6xpSkIqfoDnamNf0HcSQPla11vE
 COut6fg55aTkyfV7rjmz1XEiiBa3snl+K4yAoeWVa2ilZ5cvDEImesI6mqCaQyiiOnB4BquxHzy
 e41PE4FaT1VXqW3aZLITpTFpIfRhHJcUNEuKJpwekD2rtxaI4KiFCl2+PQ0b7fcokW9I7umbv5z
 W25BeVsjSu7WMb37/B5xo
X-Received: by 2002:a05:6000:29d5:b0:4e9:e0df:4262 with SMTP id
 ffacd0b85a97d-4eff7a30a8dmr4192122f8f.16.1797942826608; 
 Tue, 22 Dec 2026 04:33:46 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efa786d8b7sm18859168f8f.12.2026.12.22.04.33.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 04:33:46 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Sidong Yang <sidong.yang@furiosa.ai>,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v12 04/09] accel: rocket: Reset the NPU before detaching the
 IOMMU on timeout
Date: Tue, 22 Dec 2026 13:33:36 +0100
Message-Id: <20261222123341.89205-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123341.89205-1-midgy971@gmail.com>
References: <20261222123341.89205-1-midgy971@gmail.com>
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

On a job timeout the NPU AXI master can be left wedged with
outstanding transactions. rocket_reset() detached the IOMMU group
before resetting the hardware, so iommu_detach_group() ->
__iommu_group_set_core_domain() asked the rk_iommu to stall and wait
for the in-flight transactions to drain. They never did, the stall
request timed out (-ETIMEDOUT) and the IOMMU core WARNed:

  WARNING: drivers/iommu/iommu.c:157 __iommu_group_set_core_domain
    iommu_detach_group
    rocket_reset
    rocket_job_timedout

Assert the core reset first: it quiesces the AXI master so the
following IOMMU detach completes cleanly. Move the detach after
rocket_core_reset() and out of the job_lock (it does not touch
in_flight_job).

While at it, close two races around the reset: hold a runtime PM
reference across rocket_core_reset() so autosuspend cannot gate the
clocks while the reset lines are asserted, and serialize the reset
and the detach against BO map/unmap with a new per-device reset_lock,
held by rocket_reset() around the reset+detach and by
rocket_ioctl_create_bo() / rocket_gem_bo_free_object() around the
pending check plus iommu_map_sgtable()/iommu_unmap(), so no IOMMU MMIO
can be issued while the AHB/AXI reset lines are asserted.  create_bo
fails with -EAGAIN while a reset is pending on any core (checked
before allocating the shmem pages, and again under the lock together
with the map), so userspace retries.  The pending check loops over
max_cores, not num_cores, so a partially unbound multi-core device
cannot skip live cores.

The device mutexes are initialized with drmm_mutex_init() so their
lifetime follows the DRM device (open fds/GEM BOs can outlive the
platform devres group of the last unbound core).

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Reviewed-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_device.c | 15 ++++++--
 drivers/accel/rocket/rocket_device.h |  1 +
 drivers/accel/rocket/rocket_gem.c    | 51 ++++++++++++++++++++++++----
 drivers/accel/rocket/rocket_job.c    | 47 +++++++++++++++++++------
 4 files changed, 94 insertions(+), 20 deletions(-)

diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/rocket_device.c
index 6753faca9..376a4ebe7 100644
--- a/drivers/accel/rocket/rocket_device.c
+++ b/drivers/accel/rocket/rocket_device.c
@@ -2,6 +2,7 @@
 /* Copyright 2024-2025 Tomeu Vizoso <tomeu@tomeuvizoso.net> */
 
 #include <drm/drm_drv.h>
+#include <drm/drm_managed.h>
 #include <linux/array_size.h>
 #include <linux/clk.h>
 #include <linux/dma-mapping.h>
@@ -28,7 +29,8 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 	rdev->soc_data = soc_data;
 	rdev->max_cores = soc_data->num_cores;
 
-	rdev->cores = devm_kzalloc_objs(dev, *rdev->cores, soc_data->num_cores);
+	rdev->cores = drmm_kzalloc(ddev, array_size(soc_data->num_cores,
+					 sizeof(*rdev->cores)), GFP_KERNEL);
 	if (!rdev->cores)
 		return ERR_PTR(-ENOMEM);
 
@@ -38,7 +40,16 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 	if (err)
 		return ERR_PTR(err);
 
-	err = devm_mutex_init(dev, &rdev->sched_lock);
+	/*
+	 * Tie the mutex lifetimes to the DRM device, not the platform
+	 * device: the devres group is released when the last core unbinds,
+	 * while GEM BOs of still-open fds can outlive it.
+	 */
+	err = drmm_mutex_init(ddev, &rdev->sched_lock);
+	if (err)
+		return ERR_PTR(-ENOMEM);
+
+	err = drmm_mutex_init(ddev, &rdev->reset_lock);
 	if (err)
 		return ERR_PTR(-ENOMEM);
 
diff --git a/drivers/accel/rocket/rocket_device.h b/drivers/accel/rocket/rocket_device.h
index 922d667cb..5a60bfdfe 100644
--- a/drivers/accel/rocket/rocket_device.h
+++ b/drivers/accel/rocket/rocket_device.h
@@ -16,6 +16,7 @@ struct rocket_device {
 	struct drm_device ddev;
 
 	struct mutex sched_lock;
+	struct mutex reset_lock;
 
 	const struct rocket_soc_data *soc_data;
 	struct rocket_core *cores;
diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 8f802df3e..995807250 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -14,12 +14,16 @@
 static void rocket_gem_bo_free(struct drm_gem_object *obj)
 {
 	struct rocket_gem_object *bo = to_rocket_bo(obj);
+	struct rocket_device *rdev = to_rocket_device(obj->dev);
 	struct rocket_vm *vm = bo->vm;
 	size_t unmapped;
 
 	drm_WARN_ON(obj->dev, refcount_read(&bo->base.pages_use_count) > 1);
 
-	unmapped = iommu_unmap(vm->domain, bo->mm.start, bo->size);
+	/* Don't unmap while a core reset is asserting the AHB/AXI lines. */
+	scoped_guard(mutex, &rdev->reset_lock) {
+		unmapped = iommu_unmap(vm->domain, bo->mm.start, bo->size);
+	}
 	drm_WARN_ON(obj->dev, unmapped != bo->size);
 
 	mutex_lock(&vm->lock);
@@ -65,9 +69,24 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	struct rocket_gem_object *rkt_obj;
 	struct drm_gem_object *gem_obj;
 	struct rocket_vm *vm;
+	struct rocket_device *rdev = to_rocket_device(dev);
 	struct sg_table *sgt;
+	unsigned int i;
 	int ret;
 
+	/*
+	 * Fail fast while a reset is pending on any core, before allocating
+	 * and faulting in the shmem pages (they would be discarded on the
+	 * -EAGAIN retry anyway).  The definitive check is below, under the
+	 * reset lock together with the map.
+	 */
+	scoped_guard(mutex, &rdev->reset_lock) {
+		for (i = 0; i < rdev->max_cores; i++) {
+			if (atomic_read(&rdev->cores[i].reset.pending))
+				return -EAGAIN;
+		}
+	}
+
 	shmem_obj = drm_gem_shmem_create(dev, args->size);
 	if (IS_ERR(shmem_obj))
 		return PTR_ERR(shmem_obj);
@@ -94,10 +113,26 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (ret)
 		goto err;
 
-	ret = iommu_map_sgtable(vm->domain,
-				rkt_obj->mm.start,
-				shmem_obj->sgt,
-				IOMMU_READ | IOMMU_WRITE);
+	/*
+	 * Don't program the IOMMU while a core reset is in progress:
+	 * rocket_core_reset() asserts the AHB/AXI lines and concurrent IOMMU
+	 * MMIO can be lost.  Hold the reset lock across the check and the map
+	 * so the reset cannot start in between; fail with -EAGAIN so
+	 * userspace retries.
+	 */
+	scoped_guard(mutex, &rdev->reset_lock) {
+		for (i = 0; i < rdev->max_cores; i++) {
+			if (atomic_read(&rdev->cores[i].reset.pending)) {
+				ret = -EAGAIN;
+				goto err_remove_node;
+			}
+		}
+
+		ret = iommu_map_sgtable(vm->domain,
+					rkt_obj->mm.start,
+					shmem_obj->sgt,
+					IOMMU_READ | IOMMU_WRITE);
+	}
 	if (ret < 0 || ret < args->size) {
 		drm_err(dev, "failed to map buffer: size=%d request_size=%u\n",
 			ret, args->size);
@@ -119,8 +154,10 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	return 0;
 
 err_unmap:
-	iommu_unmap(vm->domain,
-		    rkt_obj->mm.start, rkt_obj->size);
+	scoped_guard(mutex, &rdev->reset_lock) {
+		iommu_unmap(vm->domain,
+			    rkt_obj->mm.start, rkt_obj->size);
+	}
 
 err_remove_node:
 	mutex_lock(&vm->lock);
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index f77b484a4..3192356d8 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -383,10 +383,12 @@ static void rocket_job_handle_irq(struct rocket_core *core)
 
 	scoped_guard(mutex, &core->job_lock) {
 		/*
-		 * Stopping the block belongs under the lock. hw_submit() writes
-		 * OPERATION_ENABLE too, and outside the lock this zero can land
-		 * after that one and stop a task that has only just started.
+		 * Mask and stop the block under the lock. hw_submit() writes
+		 * OPERATION_ENABLE too, and outside the lock these writes can
+		 * land after that one and stop a task that has only just
+		 * started.
 		 */
+		rocket_pc_writel(core, INTERRUPT_MASK, 0x0);
 		rocket_pc_writel(core, OPERATION_ENABLE, 0x0);
 		rocket_pc_writel(core, INTERRUPT_CLEAR, 0x1ffff);
 
@@ -407,7 +409,7 @@ static void rocket_job_handle_irq(struct rocket_core *core)
 static void
 rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 {
-	bool put_job_ref;
+	bool put_job_ref, pm_active;
 
 	if (!atomic_read(&core->reset.pending))
 		return;
@@ -432,13 +434,24 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 	scoped_guard(mutex, &core->job_lock) {
 		put_job_ref = core->in_flight_job;
 
-		iommu_detach_group(NULL, core->iommu_group);
-
 		core->in_flight_job = NULL;
 	}
 
-	/* Proceed with reset now. */
-	rocket_core_reset(core);
+	/*
+	 * Reset first: a wedged AXI master would make the IOMMU detach stall
+	 * time out.  Hold a runtime PM reference while asserting the reset
+	 * lines so autosuspend cannot gate the clocks mid-reset.  The reset
+	 * also wipes the page-table base, so the domain is detached below to
+	 * force re-attach.
+	 */
+	scoped_guard(mutex, &core->rdev->reset_lock) {
+		pm_active = pm_runtime_get_if_active(core->dev) > 0;
+		rocket_core_reset(core);
+		if (pm_active)
+			pm_runtime_put_autosuspend(core->dev);
+
+		iommu_detach_group(NULL, core->iommu_group);
+	}
 
 	if (put_job_ref)
 		pm_runtime_put_autosuspend(core->dev);
@@ -490,7 +503,21 @@ static irqreturn_t rocket_job_irq_handler_thread(int irq, void *data)
 static irqreturn_t rocket_job_irq_handler(int irq, void *data)
 {
 	struct rocket_core *core = data;
-	u32 raw_status = rocket_pc_readl(core, INTERRUPT_RAW_STATUS);
+	u32 raw_status;
+
+	/*
+	 * No MMIO access from hardirq while the core is off or resetting:
+	 * the PC register window is power-gated with the core, and a pending
+	 * interrupt can fire from idle while the core is runtime-suspended
+	 * (reading INTERRUPT_RAW_STATUS then aborts with an external abort).
+	 */
+	if (atomic_read(&core->reset.pending))
+		return IRQ_NONE;
+
+	if (!pm_runtime_active(core->dev))
+		return IRQ_NONE;
+
+	raw_status = rocket_pc_readl(core, INTERRUPT_RAW_STATUS);
 
 	WARN_ON(raw_status & PC_INTERRUPT_RAW_STATUS_DMA_READ_ERROR);
 	WARN_ON(raw_status & PC_INTERRUPT_RAW_STATUS_DMA_WRITE_ERROR);
@@ -499,8 +526,6 @@ static irqreturn_t rocket_job_irq_handler(int irq, void *data)
 	      raw_status & PC_INTERRUPT_RAW_STATUS_DPU_1))
 		return IRQ_NONE;
 
-	rocket_pc_writel(core, INTERRUPT_MASK, 0x0);
-
 	return IRQ_WAKE_THREAD;
 }
 
-- 
2.39.5

