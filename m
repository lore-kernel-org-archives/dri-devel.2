Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C14DB606A32C
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:13:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q0qm17hw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA4B41124E8;
	Wed, 16 Dec 2026 08:12:54 +0000 (UTC)
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com
 [209.85.218.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B57B10FC8E
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:12:05 +0000 (UTC)
Received: by mail-ej1-f49.google.com with SMTP id
 a640c23a62f3a-c4d28f75d62so244980966b.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797408724; x=1798013524; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MR1yFAvI/mBKF+rmAlbvbfqzccZZfoPN7xTGC8q60NE=;
 b=q0qm17hwF22Xvq/y3qqo1XiJBHadxTD6aPffNQDq3MA6gLoel+zpUQL2baguFn5kjO
 ZTvGtjLKdAl/adancsr1dKCsJRts4kckpYeaGImHC2hLfaviJmOA54PjNP61gBm3ubCB
 Hf1xXActGV1GS0k6M1bs0ufC4EbjcxgDVCcoD0JHZ3BPZD3qLusGjjcaWzBFTKWCrIJR
 NMMwBxmQZEfMLk0wzSdJ4nM1kYKT+hf5MnPIrV73FfCgKHVa+56eFS5exQOm4bzfWzhK
 5m36OOiwe87eNtWUORcpcQ55ROUpYYXP5c1oN6JIdxMYcQFPl2wEFVpZcJ5+rQXf7w4r
 O7HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797408724; x=1798013524;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=MR1yFAvI/mBKF+rmAlbvbfqzccZZfoPN7xTGC8q60NE=;
 b=vv/WtPhzORbXqUXz0SMS8P/MbS9gBzKcK1qZOWB4TN32vx+VOpVwxfKWiN9AWz1LQA
 P9GFyi6TT+EMv2WcU0HplTQMo3LON9U7utm3i61EvVZIcuaVLk+2W7wAW5e9es3ErGqb
 m3ZEYSOfETyYQ8764SzKBi+cNYm/H7QxjdL9TIQXswF81XbyON7NMPInAXuoAtMxhoOh
 U2DQ/FTEDiksQpkQKxjVmhsfrfqAytUGMpPRPSzHhGknuhC4mz08rVXD9fAZTC0Q1F1g
 O1v1g32Hh4DfpEQ1QrQoqYj/U4oFwamWJf45nOF/1oXYygz4BfhWwPXdEwxNyOQ0ckr8
 2vKQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFodudvaUJPdxPTrqt85dhKKgY4by3JZKzdJ1zdTWOCdv0gW0WLRMeqU6qbXAqfTP2DcmDtp7HzOw0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF0p9F40+p3BjbpCdIn/q9VGEhFc5WXKSukPRbjNF7ZVyOUUxfk
 Tucy9a8SjWhT5muDkH+DqJ8J33dWdRDpVs3escRHtD0AWn5P5t3IZrsQrAlIraCS
X-Gm-Gg: AZFdTZeAwt6PsJ7hcwTO1RiNBOXCpkH+FDoHtmxPYhNkLrTHMQOiBc0vSin4PvLu+Sb
 5b0O97YzhQwgiXQe2dby43llOtsHPsAGenlmQcFv/zIn9qflLPRY2T2kmkvyhXtEz39+/5hLKz4
 1KWa3vo+cKHRNw2zKGPcWrDvgyjMMZfVJDyW1rxfuYj5jhTRYqXQQHHtYuT3x7g+FdRKTe9Puz+
 F4YzTzn9EBLu9ahPbyMBv6H+b3vY8J+uBMn4IJa8Tzi4MnDLriKFuzqyprE6TAi3jGsZ+jghYPi
 KCS/ZXGpXGJc3dUpigVgMz2ipCeXMwnOoOSOCfQEv4HV5l80FPEc59X1mtltt+oNfgnat/IruiU
 9J51AcFgyj7UZ+94aw1WDO0UdcbfCHsn83106pK+v+Nmc9K3CKMIwwSEPr9f/EI3TklWWHrN+7k
 xPo3VDsNw+vqKtYqCR+yDbP4BJZpAlvZZAx4ddw4dUzEasTVAcw4Fanf6G+Ei2teew/f9m31tFt
 Fu6EX5qJ+rypMaA+XTjURoagmBCMCuSO/uPnugeibroC1jI5KrVtuKgZ9fvMlqPw/o+amrJQdXj
 pYf+WIYnhg//fOrTJ3pYey+WAE+02Pqv3XB7NgJnW+FKldCNsMxU3XTpJ5XUGuRf9Om9TiSL0Pa
 DJU8xQPbPt2m8QPo9YCj6
X-Received: by 2002:a05:6000:2403:b0:4ce:f18a:4888 with SMTP id
 ffacd0b85a97d-4ea7f760effmr2375206f8f.40.1797408712469; 
 Wed, 16 Dec 2026 00:11:52 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 00:11:52 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org,
 joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 chaoyi.chen@rock-chips.com, xxm@rock-chips.com, gahing@gahingwoo.com,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 09/13] accel: rocket: Keep the IOMMU domain attached across
 jobs
Date: Wed, 16 Dec 2026 09:11:39 +0100
Message-Id: <20261216081143.2332759-11-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

Re-attaching the IOMMU domain on every job toggles the rk_iommu
stall/reset handshake on an idle NPU MMU, which is slow and noisy, so
attach the job's domain only when it differs from the one already
attached, and keep it attached across jobs.

Caching the raw struct iommu_domain pointer is not safe, though: the
domain is freed by rocket_vm_destroy() when the last reference on the
VM goes away (typically when the client closes its DRM fd), which can
happen while the core still has the domain attached, leaving a
dangling pointer in the core and in the rk_iommu (use-after-free on
the next attach/detach, plus the WARN_ON in rk_iommu_domain_free()).

So cache the struct rocket_vm pointer instead and hold a kref
reference on it for as long as its domain is attached: take the
reference after a successful iommu_attach_group() and drop it right
after every iommu_detach_group() (domain switch, job timeout reset,
and core teardown), clearing the cached pointer at the same time
so a failed re-attach cannot leave a stale entry.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c | 14 +++++++++++-
 drivers/accel/rocket/rocket_core.h |  8 +++++++
 drivers/accel/rocket/rocket_drv.h  |  6 +++++
 drivers/accel/rocket/rocket_job.c  | 35 +++++++++++++++++++++++++-----
 4 files changed, 57 insertions(+), 6 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index 1d96db868..229f13d29 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -12,6 +12,7 @@
 #include <linux/reset.h>
 
 #include "rocket_core.h"
+#include "rocket_drv.h"
 #include "rocket_job.h"
 
 int rocket_core_init(struct rocket_core *core)
@@ -102,9 +103,20 @@ void rocket_core_fini(struct rocket_core *core)
 {
 	pm_runtime_dont_use_autosuspend(core->dev);
 	pm_runtime_disable(core->dev);
+
+	/*
+	 * Stop the scheduler before tearing down the IOMMU so an in-flight
+	 * job can no longer touch the (about to be detached) domain.
+	 */
+	rocket_job_fini(core);
+
+	if (core->attached_vm) {
+		iommu_detach_group(NULL, core->iommu_group);
+		rocket_vm_put(core->attached_vm);
+		core->attached_vm = NULL;
+	}
 	iommu_group_put(core->iommu_group);
 	core->iommu_group = NULL;
-	rocket_job_fini(core);
 }
 
 void rocket_core_reset(struct rocket_core *core)
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 2fd114adb..f950af2e6 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -12,6 +12,8 @@
 
 #include "rocket_registers.h"
 
+struct rocket_vm;
+
 /**
  * struct rocket_soc_data - per-SoC configuration data
  * @num_cores: Number of NPU cores in this SoC.
@@ -63,6 +65,12 @@ struct rocket_core {
 	struct reset_control_bulk_data resets[2];
 
 	struct iommu_group *iommu_group;
+	/*
+	 * VM whose IOMMU domain is currently attached to this core.  A
+	 * reference on the VM is held for as long as its domain is attached,
+	 * so the domain cannot be freed under us when a client closes its fd.
+	 */
+	struct rocket_vm *attached_vm;
 
 	struct mutex job_lock;
 	struct rocket_job *in_flight_job;
diff --git a/drivers/accel/rocket/rocket_drv.h b/drivers/accel/rocket/rocket_drv.h
index 7069ececf..9dc11227b 100644
--- a/drivers/accel/rocket/rocket_drv.h
+++ b/drivers/accel/rocket/rocket_drv.h
@@ -6,6 +6,7 @@
 
 #include <drm/drm_mm.h>
 #include <drm/gpu_scheduler.h>
+#include <linux/kref.h>
 
 #include "rocket_device.h"
 
@@ -31,4 +32,9 @@ struct rocket_file_priv {
 struct rocket_vm *rocket_vm_get(struct rocket_file_priv *rocket_priv);
 void rocket_vm_put(struct rocket_vm *vm);
 
+static inline void rocket_vm_hold(struct rocket_vm *vm)
+{
+	kref_get(&vm->kref);
+}
+
 #endif
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 9bc66dbdc..41c4065c4 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -11,6 +11,7 @@
 #include <linux/interrupt.h>
 #include <linux/overflow.h>
 #include <linux/iommu.h>
+#include <linux/kref.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 
@@ -349,9 +350,26 @@ static struct dma_fence *rocket_job_run(struct drm_sched_job *sched_job)
 	if (ret < 0)
 		goto err_put_fences;
 
-	ret = iommu_attach_group(job->vm->domain, core->iommu_group);
-	if (ret < 0)
-		goto err_put_pm;
+	/*
+	 * Keep the domain attached across jobs; re-attach only on change,
+	 * to avoid the rk_iommu stall handshake on every job.  Hold a VM
+	 * reference while attached so fd close cannot free the domain
+	 * underneath us.
+	 */
+	if (core->attached_vm != job->vm) {
+		if (core->attached_vm) {
+			iommu_detach_group(NULL, core->iommu_group);
+			rocket_vm_put(core->attached_vm);
+			core->attached_vm = NULL;
+		}
+
+		ret = iommu_attach_group(job->vm->domain, core->iommu_group);
+		if (ret < 0)
+			goto err_put_pm;
+
+		rocket_vm_hold(job->vm);
+		core->attached_vm = job->vm;
+	}
 
 	scoped_guard(mutex, &core->job_lock) {
 		core->in_flight_job = job;
@@ -388,7 +406,6 @@ static void rocket_job_handle_irq(struct rocket_core *core)
 				return;
 			}
 
-			iommu_detach_group(NULL, core->iommu_group);
 			dma_fence_signal(core->in_flight_job->done_fence);
 			pm_runtime_put_autosuspend(core->dev);
 			core->in_flight_job = NULL;
@@ -434,7 +451,15 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 	 */
 	rocket_core_reset(core);
 
-	iommu_detach_group(NULL, core->iommu_group);
+	/*
+	 * The reset wipes the IOMMU page-table base, so drop the attached
+	 * domain to force the next job to re-attach and reprogram it.
+	 */
+	if (core->attached_vm) {
+		iommu_detach_group(NULL, core->iommu_group);
+		rocket_vm_put(core->attached_vm);
+		core->attached_vm = NULL;
+	}
 
 	if (put_job_ref)
 		pm_runtime_put_autosuspend(core->dev);
-- 
2.39.5

