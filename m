Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C512606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bMucfapD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D6FA810F593;
	Mon, 21 Dec 2026 11:57:38 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0750310F58D
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:57:10 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bd85564de9so32940765e9.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 03:57:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797854228; x=1798459028; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mV702rhBhUHTjtuKmTh2QgeeMqUIrFX1yT7d2qrYObU=;
 b=bMucfapD4GSnQNFDuQCYdv9bWOR7GSo7/6zgE82fgizE6bEcupEOJ/CyEm5VB47WEx
 8iioSShDaVA4Fg1mqEYdrgcrGlMXFQk3YD1594VyYR/nJSuY+l7QKTUf+3vP0A71Iz5V
 f9G8FErEePvP4BpXk8Eu9SnazUuGZYQgqPcfIS+IvRJR+0CeBB3mc/U23SVeyPIPVyov
 Jtxq+UTUVUgR+8rEP+pT7l4PFOlwvAwSzcSA9QEOqYpyTcTfzwb9JvY8m0EGAEV/cn9T
 PSEks1xdztKO3YesHvNHu0zfUl1N8NnnHaBTDwxC6LgjJqq27cEZ/i7UYZhYMg+NVym+
 KxUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797854228; x=1798459028;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=mV702rhBhUHTjtuKmTh2QgeeMqUIrFX1yT7d2qrYObU=;
 b=YjhxkDwxbNz5G/z6qiSBM981SdBkTyLVZ4ISoGZn7tR/ODiMs7PFWulL79yjEYn904
 0mgvqOrJe3hav5AKVE05W5+vAxtXysc3F7h9LB6vGwBQ0pMBIGLozGnrTRcPmwJIcrVj
 of658XAnle3GYpjYMgE3HdoMN5O94gJfZs1nljAZkjUIYA8GxNf+yj3/OVpD5J3x/g8K
 iQ6GTW3ZgAX4wDp48lHpWVoBMgVCI/hWRO4wMlG2VXITK88BN3N+CHekI7p8YdCmT1pf
 s1vTQQGBhMHm05VSNsN6tzSQ3o3Qj9/vRioQ3dBluugdEU3L+Eok6oe9aEfiFwBM9jBW
 1Etg==
X-Forwarded-Encrypted: i=1;
 AL+hErHF+ltRyQxvTFC2eIJBQr1Jz9Ij0JUtpEt5dG4ScYyx2sBGzVB4A5N8D9R6QHaazS65U+r/jGJpxic=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGyJ/duV5v+1Sq3UScs83NAzv1M2wVTrL4TYgB7j5cA++Sq4S8l
 xnEPW0QwZ+cLfLq248QbClHb5MaRl0moDCMdhvgItl7VCZFxhCKSgCv5
X-Gm-Gg: AZFdTZeFRjF1i1F6jL4kbDqFGQUVnHkvAF/yDCt4clHdJ2Vr65iSLI3IeaokBbChVDV
 BSRtU6aoHUJFA80C1eqKeSVZ1n7JlUntaRNqCdUUSnpuHJzagHWUNcQiafjzvjZgncH2/3b+5Lb
 1V7GLNcleZ5muLCFLsJ5xFcDuyEEITEKTtoPluw2xqnfDMaiG9qGeNHeKqkA9EBFxcTcnsDyxUy
 7DjnhgTUk39HEMY0CnoHNriZqwrDbul6xuwSFhQZ1qM6MOa63AWWqSVc/8FXZ+vQDE/Efg5WBpI
 0ZHc/T8o9KONkWYuqCmQtzAbzOJ2qEsq7SPbQ68UqslGbtAwCjIv0OaWbVad51EEl9fpQUF4JDy
 aLMT+3ZfdzRSxsK/sUFft9eUhm95ZIanCGUrBpfgeErunVyffdCSdLA9pLGc1uGlpuSCOxoEjTH
 y/Ho+WaCN3gdnpmuWEo0BPRSIWPRBF6OzjP9oajHKZc4Y+ITmQOwl0AkFjCF9PdXKncG9mJyHIq
 U8OCF+qFkGEB8UDAkHtUF0+2sZ+Da8/WS70yha5mGBTVjPErGKratjlyJH4yflov3vbrtglum8N
 KCUCzMypevW6Mz7LRVLGUiGibF4XO2XYXBbyJU6AWZfyjGKqCNUBUlPzCSPKWMA57FbKdxN1uFk
 S+9MMK6Mn7hAlHm5mII2l
X-Received: by 2002:a05:600c:198c:b0:4bd:828c:22f3 with SMTP id
 5b1f17b1804b1-4bdb2568cd6mr121486335e9.22.1797854228285; 
 Mon, 21 Dec 2026 03:57:08 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb101cc59sm181775315e9.4.2026.12.21.03.57.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 03:57:06 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Sidong Yang <sidong.yang@furiosa.ai>,
 Midgy BALON <midgy971@gmail.com>, Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH v11 05/09] accel: rocket: Keep the IOMMU domain attached
Date: Mon, 21 Dec 2026 12:56:58 +0100
Message-Id: <20261221115702.99742-6-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115702.99742-1-midgy971@gmail.com>
References: <20261221115702.99742-1-midgy971@gmail.com>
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
after every detach via rocket_core_detach_vm() (domain switch, job
timeout reset, and core teardown), clearing the cached pointer at
the same time so a failed re-attach cannot leave a stale entry.

rocket_core_detach_vm() additionally waits for any in-progress
runtime resume of the core (which runs rk_iommu_resume() ->
rk_iommu_enable() on the attached domain through the device link)
before detaching, so the domain cannot be freed while the IOMMU is
still reading it.

All accesses to core->attached_vm (job run, reset, core fini,
postclose) are serialized with a new per-core vm_lock, so concurrent
fd close and job submission cannot double-put the VM.
rocket_postclose() detaches the closing fd's VM from any core still
holding it -- unless a job is in flight on that core, in which case
the detach is deferred (the next job or reset switches VMs anyway), so
we never detach mid-DMA.  The postclose loop holds the device
reset_lock (so the detach cannot race a core reset), iterates over
max_cores, and never uses continue inside a scoped_guard (it would
bind to the guard's own loop and reach the detach).

Tear down in the opposite order in rocket_core_fini(): stop the
scheduler first, then take a runtime PM reference (which also resumes
the IOMMU through the device link), mask and clear the NPU interrupts
and synchronize the IRQ, quiesce the AXI master with a core reset
under the reset lock, then detach under the VM lock, and put the PM
reference synchronously so the clocks are really off before
pm_runtime_disable().  (No disable_irq(): the IRQ line is shared
between cores, and disabling it here would unbalance the disable
count for the next user.)

Fix (v11, Sidong Yang review): pm_runtime_get_sync() returns 1 when the
device was already active while still taking a reference, so the put was
skipped and the usage count leaked on every job; use
pm_runtime_resume_and_get()
which returns 0 on success so the reference is always released.

Signed-off-by: Midgy BALON <midgy971@gmail.com>

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588, on the v8
version of this patch
---
 drivers/accel/rocket/rocket_core.c | 66 +++++++++++++++++++++++++++++-
 drivers/accel/rocket/rocket_core.h | 12 ++++++
 drivers/accel/rocket/rocket_drv.c  | 31 ++++++++++++++
 drivers/accel/rocket/rocket_drv.h  |  6 +++
 drivers/accel/rocket/rocket_job.c  | 32 ++++++++++++---
 5 files changed, 141 insertions(+), 6 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index 1d96db868..42ce3fe29 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -6,12 +6,14 @@
 #include <linux/dev_printk.h>
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
+#include <linux/interrupt.h>
 #include <linux/iommu.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/reset.h>
 
 #include "rocket_core.h"
+#include "rocket_drv.h"
 #include "rocket_job.h"
 
 int rocket_core_init(struct rocket_core *core)
@@ -98,13 +100,75 @@ int rocket_core_init(struct rocket_core *core)
 	return 0;
 }
 
+/* Caller must hold core->vm_lock. */
+void rocket_core_detach_vm(struct rocket_core *core)
+{
+	struct rocket_vm *vm = core->attached_vm;
+	bool pm_held = false;
+
+	if (!vm)
+		return;
+
+	/*
+	 * Serialize with rk_iommu_resume()/rk_iommu_enable(), which run as
+	 * part of core->dev's runtime resume chain and dereference the
+	 * attached domain: wait for any in-progress resume to finish before
+	 * detaching and dropping the VM reference, or the domain could be
+	 * freed while the IOMMU is still reading it.
+	 */
+	pm_held = pm_runtime_enabled(core->dev) &&
+		  pm_runtime_resume_and_get(core->dev) == 0;
+
+	iommu_detach_group(NULL, core->iommu_group);
+
+	if (pm_held)
+		pm_runtime_put_autosuspend(core->dev);
+
+	rocket_vm_put(vm);
+	core->attached_vm = NULL;
+}
+
 void rocket_core_fini(struct rocket_core *core)
 {
+	bool pm_held;
+
+	/*
+	 * Stop the scheduler before tearing down the IOMMU so an in-flight
+	 * job can no longer touch the (about to be detached) domain.
+	 */
+	rocket_job_fini(core);
+
+	/*
+	 * Quiesce the core under the reset lock so no BO map/unmap can race
+	 * the reset, then detach under the VM lock.  Take a runtime PM
+	 * reference first (which also resumes the IOMMU through the device
+	 * link), synchronize the IRQ, and put the reference synchronously so
+	 * the clocks are really off before pm_runtime_disable().  The IRQ is
+	 * not disabled here: the line is shared between cores and that would
+	 * unbalance the disable count for the next user.
+	 */
+	pm_held = pm_runtime_enabled(core->dev) &&
+		  pm_runtime_resume_and_get(core->dev) == 0;
+
+	/* Mask and clear the NPU interrupts so no IRQ fires mid-teardown. */
+	scoped_guard(mutex, &core->job_lock) {
+		rocket_pc_writel(core, INTERRUPT_MASK, 0x0);
+		rocket_pc_writel(core, INTERRUPT_CLEAR, 0x1ffff);
+	}
+	synchronize_irq(core->irq);
+	scoped_guard(mutex, &core->rdev->reset_lock) {
+		rocket_core_reset(core);
+	}
+	scoped_guard(mutex, &core->vm_lock) {
+		rocket_core_detach_vm(core);
+	}
+	if (pm_held)
+		pm_runtime_put_sync(core->dev);
+
 	pm_runtime_dont_use_autosuspend(core->dev);
 	pm_runtime_disable(core->dev);
 	iommu_group_put(core->iommu_group);
 	core->iommu_group = NULL;
-	rocket_job_fini(core);
 }
 
 void rocket_core_reset(struct rocket_core *core)
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 2fd114adb..6ab62b08d 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -12,6 +12,8 @@
 
 #include "rocket_registers.h"
 
+struct rocket_vm;
+
 /**
  * struct rocket_soc_data - per-SoC configuration data
  * @num_cores: Number of NPU cores in this SoC.
@@ -63,10 +65,19 @@ struct rocket_core {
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
 
+	/* Serializes accesses to @attached_vm. */
+	struct mutex vm_lock;
+
 	spinlock_t fence_lock;
 
 	struct {
@@ -83,5 +94,6 @@ struct rocket_core {
 int rocket_core_init(struct rocket_core *core);
 void rocket_core_fini(struct rocket_core *core);
 void rocket_core_reset(struct rocket_core *core);
+void rocket_core_detach_vm(struct rocket_core *core);
 
 #endif
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index ac38dcde7..39c5f43d8 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -121,8 +121,39 @@ static void
 rocket_postclose(struct drm_device *dev, struct drm_file *file)
 {
 	struct rocket_file_priv *rocket_priv = file->driver_priv;
+	struct rocket_device *rdev = to_rocket_device(dev);
+	unsigned int i;
 
 	rocket_job_close(rocket_priv);
+
+	/*
+	 * Detach the closing fd's VM from any core still holding it, so the
+	 * domain's page tables are not pinned until the next job on that
+	 * core.  Skip cores with an in-flight job: detaching mid-DMA would
+	 * fault the walker; the next job or reset switches VMs anyway.
+	 * Take the reset lock around the detach so it cannot race a core
+	 * reset, and loop over max_cores so a partially unbound multi-core
+	 * device cannot skip live cores.  (No continue inside the scoped
+	 * guards: it would bind to the guard's own loop and reach
+	 * to the detach.)
+	 */
+	scoped_guard(mutex, &rdev->reset_lock) {
+		for (i = 0; i < rdev->max_cores; i++) {
+			struct rocket_core *core = &rdev->cores[i];
+			bool detach = false;
+
+			scoped_guard(mutex, &core->vm_lock) {
+				if (core->attached_vm == rocket_priv->vm) {
+					scoped_guard(mutex, &core->job_lock) {
+						detach = !core->in_flight_job;
+					}
+					if (detach)
+						rocket_core_detach_vm(core);
+				}
+			}
+		}
+	}
+
 	rocket_vm_put(rocket_priv->vm);
 	kfree(rocket_priv);
 	module_put(THIS_MODULE);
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
index 21d0094d6..83b74aff2 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -11,6 +11,7 @@
 #include <linux/interrupt.h>
 #include <linux/overflow.h>
 #include <linux/iommu.h>
+#include <linux/kref.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 
@@ -349,9 +350,24 @@ static struct dma_fence *rocket_job_run(struct drm_sched_job *sched_job)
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
+	scoped_guard(mutex, &core->vm_lock) {
+		if (core->attached_vm != job->vm) {
+			rocket_core_detach_vm(core);
+
+			ret = iommu_attach_group(job->vm->domain, core->iommu_group);
+			if (ret < 0)
+				goto err_put_pm;
+
+			rocket_vm_hold(job->vm);
+			core->attached_vm = job->vm;
+		}
+	}
 
 	scoped_guard(mutex, &core->job_lock) {
 		core->in_flight_job = job;
@@ -388,7 +404,6 @@ static void rocket_job_handle_irq(struct rocket_core *core)
 				return;
 			}
 
-			iommu_detach_group(NULL, core->iommu_group);
 			dma_fence_signal(core->in_flight_job->done_fence);
 			pm_runtime_put_autosuspend(core->dev);
 			core->in_flight_job = NULL;
@@ -440,7 +455,14 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 		if (pm_active)
 			pm_runtime_put_autosuspend(core->dev);
 
-		iommu_detach_group(NULL, core->iommu_group);
+		/*
+		 * The reset wipes the IOMMU page-table base, so drop the
+		 * attached VM to force the next job to re-attach and
+		 * reprogram it.
+		 */
+		scoped_guard(mutex, &core->vm_lock) {
+			rocket_core_detach_vm(core);
+		}
 	}
 
 	if (put_job_ref)
-- 
2.39.5

