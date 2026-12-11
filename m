Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3EB6606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:19:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=BjLPQb1G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2EC7E11326F;
	Fri, 11 Dec 2026 09:19:45 +0000 (UTC)
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com
 [101.71.155.101])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C5E9011326F
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:19:38 +0000 (UTC)
Received: from AAStation.lan (unknown [58.206.232.49])
 by smtp.qiye.163.com (Hmail) with ESMTP id 7096542ff;
 Fri, 11 Dec 2026 17:19:34 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Melissa Wen <mwen@igalia.com>,
 =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
 dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH] drm/v3d: request the IRQ after the runtime PM resume
Date: Fri, 11 Dec 2026 17:19:32 +0800
Message-ID: <20261211091933.557855-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2646696e203a1kunmcdbb3e50cf8d5
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSENOVh8dHUkfGRhNT04aQlYeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
 NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
 b=BjLPQb1GFsUSMop9L7HwdFFmfoF/Ob7EvTUgjilRXQ3SNe7/BXlU/xZriGPt0A2rOTRcW+I+r1NwA9C7S/5AVesT4Bs85E4w1cYFZlQ7lJeXUwJ77srHHRG/xPgT8ZzJ8yy89kN33yrhnKJquZRhlIF4dBCFOh4ZursNatkE9D8=;
 s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1; 
 bh=bUWvZKOWI1pIjV6eor+aSWN9c3TzY/7876KqkVzgkAw=;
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

v3d_platform_drm_probe() registers the v3d_irq() handler with IRQF_SHARED
through v3d_irq_init() before devm_pm_runtime_enable() and
pm_runtime_resume_and_get() have powered the GPU.  A shared interrupt
delivered in that window runs the handler on unpowered hardware: the
status register access itself can fault on ARM64, and when the status
read reports V3D_INT_FLDONE, v3d_irq_signal_fence() dereferences
queue->active_job == NULL.

Request the interrupt after the runtime PM resume that powers the GPU and
runs v3d_irq_enable(), so pending interrupts are cleared before the
handler can be invoked.  Failures after the resume go through
runtime_pm_put() to undo the pm_runtime_resume_and_get().

The crash seen when the interrupt arrives during the window:

 BUG: KASAN: null-ptr-deref in v3d_irq+0x22e/0x670 [v3d]
 Read of size 8 at addr 0000000000000128 by task insmod/79
 Call Trace:
  <IRQ>
  v3d_irq+0x22e/0x670 [v3d]
  __handle_irq_event_percpu+0x115/0x430
  handle_irq_event+0x59/0xc0
  handle_simple_irq+0xdf/0x100
  b244_timer_fn+0x3a/0x50 [b244_forge]
  __hrtimer_run_queues+0xf0/0x4e0
  </IRQ>

Fixes: 458f2a712ab42b7d3615208862922dc35fe90ef9 ("drm/v3d: Introduce Runtime Power Management")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/gpu/drm/v3d/v3d_drv.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

Tested on the v7.3 forensic kernel (c03c1a14507d, KASAN+LOCKDEP) with the
unmodified v3d driver reached through a stub platform device that models the
unpowered register state and injects one interrupt right after
v3d_irq_init() returns: without this patch v3d_irq() dereferences a NULL
queue->active_job (BUG: KASAN: null-ptr-deref in v3d_irq, 3/3 runs); with
this patch the same injection reads a cleared status, the handler returns
IRQ_NONE and the probe completes (1/1).  v3d.o compiles with zero warnings
in both W=1 and default builds; checkpatch --strict is clean.

diff --git a/drivers/gpu/drm/v3d/v3d_drv.c b/drivers/gpu/drm/v3d/v3d_drv.c
index 8d914dbc3315..8ca394c2e321 100644
--- a/drivers/gpu/drm/v3d/v3d_drv.c
+++ b/drivers/gpu/drm/v3d/v3d_drv.c
@@ -368,10 +368,6 @@ static int v3d_platform_drm_probe(struct platform_device *pdev)
 	if (IS_ERR(v3d->clk))
 		return dev_err_probe(dev, PTR_ERR(v3d->clk), "Failed to get V3D clock\n");
 
-	ret = v3d_irq_init(v3d);
-	if (ret)
-		return ret;
-
 	v3d_perfmon_init(v3d);
 
 	v3d->mmu_scratch = dma_alloc_wc(dev, 4096, &v3d->mmu_scratch_paddr,
@@ -400,6 +396,10 @@ static int v3d_platform_drm_probe(struct platform_device *pdev)
 			goto gem_destroy;
 	}
 
+	ret = v3d_irq_init(v3d);
+	if (ret)
+		goto runtime_pm_put;
+
 	mmu_debug = V3D_READ(V3D_MMU_DEBUG_INFO);
 	mask = DMA_BIT_MASK(30 + V3D_GET_FIELD(mmu_debug, V3D_MMU_PA_WIDTH));
 	ret = dma_set_mask_and_coherent(dev, mask);
-- 
2.43.0

