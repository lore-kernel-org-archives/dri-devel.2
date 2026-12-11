Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F298D606A331
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 19:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=HCspstJc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D31D10EE8F;
	Fri, 11 Dec 2026 19:20:03 +0000 (UTC)
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com
 [45.254.49.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3D86310EE8F
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 19:19:55 +0000 (UTC)
Received: from AAStation.lan (unknown [58.206.232.49])
 by smtp.qiye.163.com (Hmail) with ESMTP id 70a2bc10c;
 Sat, 12 Dec 2026 03:19:52 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Boris Brezillon <boris.brezillon@collabora.com>,
 Rob Herring <robh@kernel.org>, Steven Price <steven.price@arm.com>,
 =?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
 dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, linux-kernel@vger.kernel.org
Subject: [PATCH] drm/panfrost: request the GPU irq after perfcnt is set up
Date: Sat, 12 Dec 2026 03:19:49 +0800
Message-ID: <20261211191950.2235879-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2668c2e3603a1kunm4bd9663eec6f0
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGUtJVh1NGU0YTh5LH0pKS1YeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
 NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
 b=HCspstJcMP36KfNJ25bjuQelRWUhRFcXNJgSXnLHscHQHP8mcagtvn4v6w/YfowaMQ0kyKzTzoSRfdb0posVwl/QOEo0OA+4L+lDI6qiB3qYsZpc4Ls2Dfv4UwxQ1Za8FFBaFyzrpyI6B1wtZ1c1G1Ob+kQqiJt+99VLeqOz7Sg=;
 s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1; 
 bh=tbMpm4csUgK3M8rbFQDvYd2VUe5wkTLzsHfnfBsqoMY=;
 h=date:mime-version:subject:message-id:from;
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

panfrost_device_init() calls panfrost_gpu_init() at
drivers/gpu/drm/panfrost/panfrost_device.c:312 and
panfrost_perfcnt_init() at :324.  panfrost_gpu_init() ends by
registering panfrost_gpu_irq_handler() with
devm_request_irq(..., IRQF_SHARED, ...) at panfrost_gpu.c:543, and it
leaves the perfcnt and clean-cache interrupts unmasked
(panfrost_gpu.c:91-94).  pfdev->perfcnt is only assigned in
panfrost_perfcnt_init() at panfrost_perfcnt.c:412, so between :543 and
:324 the handler can run with pfdev->perfcnt == NULL.

The last gate before the perfcnt code is the if (!state) test at
panfrost_gpu.c:34, and state is a read of GPU_INT_STAT, not a
driver-owned flag, so a set GPU_IRQ_CLEAN_CACHES_COMPLETED bit reaches
panfrost_perfcnt_clean_cache_done() (panfrost_perfcnt.c:62), which
calls complete(&pfdev->perfcnt->dump_comp) through a NULL pointer.
complete() takes the lock embedded in the completion, so the fault
happens in interrupt context on a low address and takes the IRQ stack
down with it; a log excerpt is below the --- line.

Split the IRQ request out of panfrost_gpu_init() into
panfrost_gpu_init_irq() and call it after panfrost_perfcnt_init().
The soft reset, the feature probing and the power-on stay in
panfrost_gpu_init(), so the features that panfrost_perfcnt_init()
sizes its buffer from are still set up before it runs.  A failure in
panfrost_gpu_init_irq() unwinds through the existing out_perfcnt
label, and none of the earlier failure points has requested an IRQ,
so no path calls free_irq() on a line that was never requested.

Fixes: 7786fd108777 ("drm/panfrost: Expose performance counters through unstable ioctls")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Log excerpt (11-unpatched-final.log), with the register dump, the "?"
frames, the <TASK> part after </IRQ> and the other lines between these
frames omitted:

 Oops: general protection fault, probably for non-canonical address 0xdffffc000000001a: 0000 [#1] SMP KASAN NOPTI
 KASAN: null-ptr-deref in range [0x00000000000000d0-0x00000000000000d7]
 CPU: 1 UID: 0 PID: 86 Comm: insmod Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
 Call Trace:
  <IRQ>
  __kasan_check_byte+0x14/0x50
  lock_acquire+0x106/0x2f0
  _raw_spin_lock_irqsave+0x40/0x60
  complete+0x22/0xe0
  panfrost_gpu_irq_handler+0x16b/0x190 [panfrost]
  __handle_irq_event_percpu+0x115/0x430
  handle_irq_event+0x59/0xc0
  handle_simple_irq+0xdf/0x100
  resend_irqs+0xac/0xe0
  tasklet_action_common+0x187/0x200
  handle_softirqs+0x133/0x5f0
  </IRQ>
 Kernel panic - not syncing: Fatal exception in interrupt

Tested on 7.4-rc6 with KASAN, lockdep and DEBUG_SPINLOCK, using the
unmodified panfrost driver built out of tree and bound to a stub platform
device that provides a Mali DT node, a fixed clock, three named pseudo IRQs
and a 64K RAM window as its register file.  The stub kept GPU_INT_STAT bit
17 set and a kretprobe held the probe thread for 4 s right after the IRQ
request, so a GPU interrupt arrived inside the window: 3/3 runs hit the
same signature, and the excerpt above is one of them.  With this change
the same harness gave no report in 2/2 runs and the device finished
probing ([drm] Initialized panfrost 1.7.0).
The RAM window and the set bit 17 are test scaffolding, so the runs show
the consequence of the ordering, not a natural hardware event.  The change
also builds as a module against 7.4-rc6 with W=1 and with default options
without new warnings, and applies to master b3b75d4f18c4.

The reproducer is available privately on request.

 drivers/gpu/drm/panfrost/panfrost_device.c |  4 ++++
 drivers/gpu/drm/panfrost/panfrost_gpu.c    | 11 +++++++++--
 drivers/gpu/drm/panfrost/panfrost_gpu.h    |  1 +
 3 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/panfrost/panfrost_device.c b/drivers/gpu/drm/panfrost/panfrost_device.c
index 40eda3612f84..f727b6b3faf8 100644
--- a/drivers/gpu/drm/panfrost/panfrost_device.c
+++ b/drivers/gpu/drm/panfrost/panfrost_device.c
@@ -325,6 +325,10 @@ int panfrost_device_init(struct panfrost_device *pfdev)
 	if (err)
 		goto out_job;
 
+	err = panfrost_gpu_init_irq(pfdev);
+	if (err)
+		goto out_perfcnt;
+
 	err = panfrost_gem_init(pfdev);
 	if (err)
 		goto out_perfcnt;
diff --git a/drivers/gpu/drm/panfrost/panfrost_gpu.c b/drivers/gpu/drm/panfrost/panfrost_gpu.c
index 5c3fee65c9e3..abfb8b96b7fb 100644
--- a/drivers/gpu/drm/panfrost/panfrost_gpu.c
+++ b/drivers/gpu/drm/panfrost/panfrost_gpu.c
@@ -536,6 +536,15 @@ int panfrost_gpu_init(struct panfrost_device *pfdev)
 
 	dma_set_max_seg_size(pfdev->base.dev, UINT_MAX);
 
+	panfrost_gpu_power_on(pfdev);
+
+	return 0;
+}
+
+int panfrost_gpu_init_irq(struct panfrost_device *pfdev)
+{
+	int err;
+
 	pfdev->gpu_irq = platform_get_irq_byname(to_platform_device(pfdev->base.dev), "gpu");
 	if (pfdev->gpu_irq < 0)
 		return pfdev->gpu_irq;
@@ -547,8 +556,6 @@ int panfrost_gpu_init(struct panfrost_device *pfdev)
 		return err;
 	}
 
-	panfrost_gpu_power_on(pfdev);
-
 	return 0;
 }
 
diff --git a/drivers/gpu/drm/panfrost/panfrost_gpu.h b/drivers/gpu/drm/panfrost/panfrost_gpu.h
index b4fef11211d5..86e2f7bc8270 100644
--- a/drivers/gpu/drm/panfrost/panfrost_gpu.h
+++ b/drivers/gpu/drm/panfrost/panfrost_gpu.h
@@ -8,6 +8,7 @@
 struct panfrost_device;
 
 int panfrost_gpu_init(struct panfrost_device *pfdev);
+int panfrost_gpu_init_irq(struct panfrost_device *pfdev);
 void panfrost_gpu_fini(struct panfrost_device *pfdev);
 
 u32 panfrost_gpu_get_latest_flush_id(struct panfrost_device *pfdev);
