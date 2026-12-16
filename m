Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FCAC606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:54:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYXUfSMk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B9983112693;
	Wed, 16 Dec 2026 09:54:26 +0000 (UTC)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF8A0112693
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:53:50 +0000 (UTC)
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso10982515e9.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 01:53:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797414829; x=1798019629; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=qUuTTdbt6v7AoJO/OuRnTc9emB/FSUy0x2SrhixuOCg=;
 b=SYXUfSMk0MYAb/xTeZjU/g9whJcADLYB6XffUwQRuSX78bqkRYth1LSYYCu8GeM9Hi
 8rhxxSkkU2qi6ZaT9cIRFoR4QDGB9wLKxVvj6yWbTN4AEi+zAc+/HE6WjduOrEI2ynXl
 lh9doqFAX0l0VG8kqmymKyr/4hoQJz15NlLIw9XDgCtJqEYpP1KupP/tQUyozVphOyLB
 6RUcDpXswOvsTpntKiI6trR8AUmX3rdVtLautKUN9zDI5GICKTqQoINPFFRG6UgHnCXy
 Ci9T/J8WoAhlK0K4ESG5YaRKFvDFrWqvQ7qjTl5e9huqhOYgVjZIa9kILgw1UfK8dRvt
 VA0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797414829; x=1798019629;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qUuTTdbt6v7AoJO/OuRnTc9emB/FSUy0x2SrhixuOCg=;
 b=jhBlmzzQrI3HBcHrg5HpWSfRPEenpbO+JutQ04EMFMwvee3tvaGrb3d85NG4Pw0SeP
 q4zHRT7M4qNU0DpGc33KtRXmbhtXwABh7shzbXPj45TKLSqFpmLWeIOQQ84iXzklNPQr
 WslwW4jFkD2QNOxe+gSQHc5Hvs+hYtmtRth5Mvu6nwNfqbHcF5yv0ACJ8pLm07K3DlEB
 e7IbnYk3ZmDcbMonh8bpwI8SiQykg/rs0OUBrhJ1fOOlj4UShQn9G9lq5Nmubo+pIQN4
 2XE3/eNJqku2R70ywQJKqVMjeq1PfZg5y8O/JoZi1q3a72zOOh3YzctiRZ4ktZHwJgYg
 XNEA==
X-Forwarded-Encrypted: i=1;
 AL+hErGrGFdapCXTXlc2V6cSNHwd2t3nNtC0S3NLyAaHPm0+7j0hSZK88JQScNHSjuNUguWRbjjI1bbRFho=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEhg4bGKlblJgPn8WfDQFQyNNLAgETh7fwJDrneBVIjIv3IoOGg
 ZqaaoMuayQ8d0NpDbnhEHboKUKcJnZ4JSjqruW4Y+0etaQuQ1Sc999z5
X-Gm-Gg: AZFdTZf9yFoE7rWvPL6aKRKKQnra56tIJtoPKExilp7UNv2YxDrtZJ1eLOhEnZfzwL/
 F2Ft3ADveY3+VIM9W+Kq76NGFDrXqZrUsEBxf8OiQoAAR85nqEJSfuWFIpmsAzl31TuprwZTo9w
 a+qWVaWAQdYCYhD3CZ7pnBKPFmVALxwZDGWfi07l5Z6kovXZY7doUCCaqtFKrcugi0yEISoxAp5
 UaMt0rYdGtcgacvWt8SEzVLmOZwjBGGdNb5OvRqyVM0KT5f8rql4L95VOJ3beglSfpfUNbDzjc2
 J8lv3BtK6THAfuppJPf9QiCi2mPmBF3VNqwEE6vc8DwjG0vLUj/33hmxjgAz/HOOmKOuGPjGEf6
 T4FD36qjdZvCnjlsY7j3FC5nqLC+O0H2uRrsNPkTL5HdVL2hPNUeZLQqyupPR97kjiK8nLr0NY5
 Yd2lENFo1CyzD47/FLNEgVv2hwp6PZTYQJ7+CEuhEq+x8+itHnsR/16/iYnV6k1GeGsLNFagwbt
 m4Zrw3TX7SlkpMNgl/gGCKlbXVodOVkxO/ucBfRo1NAAGHaYfbzqDPILKuOiuXR1lkSDc1PGehi
 t0zr286D539CxaTsouzl0p7rVD1z9E4AiLz6AbPrHn0izxeMkE0W8rRr23o2aIpeDR1XaEDdgAl
 wzzGX67UYqr2NY8mkNEgIglA/XU3GZkQUVX8MPU3jGA==
X-Received: by 2002:a05:600c:4e14:b0:4bd:83a7:2ff4 with SMTP id
 5b1f17b1804b1-4bd92cfd228mr38891585e9.11.1797414829232; 
 Wed, 16 Dec 2026 01:53:49 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 01:53:48 -0800 (PST)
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
Subject: [PATCH 08/13] accel: rocket: Reset the NPU before detaching the IOMMU
 on timeout
Date: Wed, 16 Dec 2026 10:53:38 +0100
Message-Id: <20261216095343.2504526-9-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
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
clocks while the reset lines are asserted, and make
rocket_ioctl_create_bo() fail with -EAGAIN while a reset is pending on
any core, so a concurrent iommu_map_sgtable() cannot issue IOMMU MMIO
while the AHB/AXI reset is asserted.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Reviewed-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_gem.c | 14 ++++++++++++++
 drivers/accel/rocket/rocket_job.c | 17 +++++++++++++----
 2 files changed, 27 insertions(+), 4 deletions(-)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 8f802df3e..7ce991771 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -65,7 +65,9 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	struct rocket_gem_object *rkt_obj;
 	struct drm_gem_object *gem_obj;
 	struct rocket_vm *vm;
+	struct rocket_device *rdev = to_rocket_device(dev);
 	struct sg_table *sgt;
+	unsigned int i;
 	int ret;
 
 	shmem_obj = drm_gem_shmem_create(dev, args->size);
@@ -94,6 +96,18 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (ret)
 		goto err;
 
+	/*
+	 * Don't program the IOMMU while a reset is pending on any core:
+	 * rocket_core_reset() asserts the AHB/AXI lines and concurrent IOMMU
+	 * MMIO can be lost.  Fail with -EAGAIN so userspace retries.
+	 */
+	for (i = 0; i < rdev->num_cores; i++) {
+		if (atomic_read(&rdev->cores[i].reset.pending)) {
+			ret = -EAGAIN;
+			goto err_remove_node;
+		}
+	}
+
 	ret = iommu_map_sgtable(vm->domain,
 				rkt_obj->mm.start,
 				shmem_obj->sgt,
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

