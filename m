Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C59606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 00:18:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RTa9XvX0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE6F110EE2A;
	Thu, 17 Dec 2026 00:18:30 +0000 (UTC)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com
 [209.85.221.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1807D10EA75
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 00:17:47 +0000 (UTC)
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4ec2a0d4014so692f8f.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:17:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797466665; x=1798071465; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kI4kLR4dkW0HmgvWEFUCQW6K3SXcZ7JSHpChgh8Lvb0=;
 b=RTa9XvX0y+NLJ0cmW0JoIz9IyuwYvPSJOGfzJkfOLMvx9zm5Fi+8dsQtvdVVLFt80l
 VdSXzXp2TGtu7JvgongDLNWCWNey1OhR1/iGWIqrWj9Cn9Lfbgv3FfS4gWCO1Zm1G9mm
 6pOzwV121WbVOo6pD+7AqxQeraHQ2NZ2THtJWOq8Y9J3bUxSNK05cXFKpEC/uVrt7A11
 Tk7TLm4PJK4MylzDNCQW5AManI02thG6+xsNNlmP747R6OJaNCgdx2EA9xoIgB+D+QL2
 dQ69aqLpLHgd3wZPLoyuR/arW9mlbPG0cCGu3YLaXoZ7sGj7fQsbpwoVTAYQ3pBbD9n4
 3qdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797466665; x=1798071465;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kI4kLR4dkW0HmgvWEFUCQW6K3SXcZ7JSHpChgh8Lvb0=;
 b=rBDIbDi36ev8coRpZOwyi1Mm20cHt89xl7Vw/OAcDpHPMTSl2vEHswDnNOlZAPLvT6
 /AF2LO3bs6PuoxhmrNUutsvcNDktLJRaJvfj+TQU8j0jZCQR1UvU9ZMhYEVZb6sXiq2b
 L9ucNnMJBMlhb8Z65CMkJiE1j4/lw259IxKhU+WTL3ICHM8ukEP+jZLtWPUU7G/49m08
 4tt3yHFMk3XWsPIuTfNhTiNHJ5DSlnJnQmrEJoSgnPv2jwWcyE3JXi21aBI6EMB6geuD
 pbOjqjCjYHg86PucE8q88yzMYvXDRBpFjDvcAp/uqoPI2pGk7xZLesru6P3iKIOgLdhe
 mGYA==
X-Forwarded-Encrypted: i=1;
 AL+hErH0l2QlfjrhUBk9ua1i70BGXN//+fAHS2R0HMh8Vhe6U+aLNIE1ZCyk4shdPxHclaxWaOKvHVSMM3I=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uELG+o8SjpHzHrSYp9t0HjVeaN0pXpJu7j9LMHmg+49k+Hbx9C5
 mtljKWaolQQjVZS3VvAOryh3Z8SY2HoUEcjS9911U9ooYTx3DXFIXOYF
X-Gm-Gg: AZFdTZc4Xh3Doyma8SiISQQf3nyqWUHpom179RyPYcRiFmCiK3nEoEGMTNVc8H0k+2W
 o0UcYfMrMo8tENGSv0qEmDvvp22tW+w9cBvyMhpVQIaWUjTIqsMTXSZq0gfbVY/Rcvn6+kIuWlz
 EznT8z9R44Wh+8S3pkjHht6BI9Na72GVPfj7FUv11FTKlmtKywBolNLXA4lQND8y5oLuk5q4+uT
 R3lyo5S636amoxhyJVnEvUO1Rh7MY/jra0nZJYOGngvCu/ppaUfPXzgCEpPnNeYNT7iv3ukL/Vx
 RTl7+GLwlAk3LfeVk/IRoWzuGps3VmYtbb9Q4geY39VQRgs5odgC3QtmrcTPT7+uVUXGtUgjaB1
 b2qc7+GuKODEcFaVVvLMdwlSZ5Bme0tNEWlx62nE4WQg29shFl2XoDh3B72tbvG5tXisCZ4i+WD
 Hj4xq5Szmg7d1Oa5Ew6hmXh46K/ThR5GLS+XIqmI8xQUkHoN1nqnxNMzCLv0OL8wpatQvzlL+fW
 NOU6IFsDQWPTbYGumrzBCVFi/zRGf2DwAqBl+oIdWgjKpbTOBZ+VYekkgPIAv5N5CD7iRThPc4z
 W7iZXuFnQnunNlZ2OcLIXqI8Yf6hO88b5aFz34NBgO2D7XLM0D7RtxpQgyKAV491lrD689D/1zy
 uot48drwHCsj09WVl/EqytU+f
X-Received: by 2002:a05:6000:240f:b0:4a6:4862:28f5 with SMTP id
 ffacd0b85a97d-4ec1b21a25amr244499f8f.3.1797466665375; 
 Wed, 16 Dec 2026 16:17:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net
 ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 16:17:44 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v8 08/13] accel: rocket: Reset the NPU before detaching the
 IOMMU on timeout
Date: Thu, 17 Dec 2026 01:17:30 +0100
Message-Id: <20261217001735.3242899-9-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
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
against BO map/unmap with a new per-device reset_lock, held by
rocket_reset() around the reset and by rocket_ioctl_create_bo() /
rocket_gem_free_object() around the pending check plus
iommu_map_sgtable()/iommu_unmap(), so no IOMMU MMIO can be issued while
the AHB/AXI reset lines are asserted.  create_bo fails with -EAGAIN
while a reset is pending on any core, so userspace retries.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Reviewed-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_device.c |  4 ++++
 drivers/accel/rocket/rocket_device.h |  1 +
 drivers/accel/rocket/rocket_gem.c    | 32 +++++++++++++++++++++++-----
 drivers/accel/rocket/rocket_job.c    | 17 +++++++++++----
 4 files changed, 45 insertions(+), 9 deletions(-)

diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/rocket_device.c
index 6753faca9..82e796ea3 100644
--- a/drivers/accel/rocket/rocket_device.c
+++ b/drivers/accel/rocket/rocket_device.c
@@ -42,6 +42,10 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 	if (err)
 		return ERR_PTR(-ENOMEM);
 
+	err = devm_mutex_init(dev, &rdev->reset_lock);
+	if (err)
+		return ERR_PTR(-ENOMEM);
+
 	err = drm_dev_register(ddev, 0);
 	if (err)
 		return ERR_PTR(err);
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
index 8f802df3e..5443e4c16 100644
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
@@ -65,7 +69,9 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	struct rocket_gem_object *rkt_obj;
 	struct drm_gem_object *gem_obj;
 	struct rocket_vm *vm;
+	struct rocket_device *rdev = to_rocket_device(dev);
 	struct sg_table *sgt;
+	unsigned int i;
 	int ret;
 
 	shmem_obj = drm_gem_shmem_create(dev, args->size);
@@ -94,10 +100,26 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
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
+		for (i = 0; i < rdev->num_cores; i++) {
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
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 454d465a3..288bd6452 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -399,7 +399,7 @@ static void rocket_job_handle_irq(struct rocket_core *core)
 static void
 rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 {
-	bool put_job_ref;
+	bool put_job_ref, pm_active;
 
 	if (!atomic_read(&core->reset.pending))
 		return;
@@ -424,13 +424,22 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 	scoped_guard(mutex, &core->job_lock) {
 		put_job_ref = core->in_flight_job;
 
-		iommu_detach_group(NULL, core->iommu_group);
-
 		core->in_flight_job = NULL;
 	}
 
-	/* Proceed with reset now. */
+	/*
+	 * Reset first: a wedged AXI master would make the IOMMU detach stall
+	 * time out.  Hold a runtime PM reference while asserting the reset
+	 * lines so autosuspend cannot gate the clocks mid-reset.  The reset
+	 * also wipes the page-table base, so the domain is detached below to
+	 * force re-attach.
+	 */
+	pm_active = pm_runtime_get_if_active(core->dev) > 0;
 	rocket_core_reset(core);
+	if (pm_active)
+		pm_runtime_put_autosuspend(core->dev);
+
+	iommu_detach_group(NULL, core->iommu_group);
 
 	if (put_job_ref)
 		pm_runtime_put_autosuspend(core->dev);
-- 
2.39.5

