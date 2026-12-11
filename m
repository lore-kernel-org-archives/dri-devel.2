Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 702B1606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 12:25:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=hSEr3Eix
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C820810E3A7;
	Fri, 11 Dec 2026 12:25:41 +0000 (UTC)
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com
 [45.254.49.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3F8B110E3A7
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 12:25:34 +0000 (UTC)
Received: from AAStation.lan (unknown [58.206.232.49])
 by smtp.qiye.163.com (Hmail) with ESMTP id 709bc1fa5;
 Fri, 11 Dec 2026 20:25:30 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Melissa Wen <mwen@igalia.com>,
 =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
 dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH v2] drm/v3d: initialize the core count before the IRQs are
 armed
Date: Fri, 11 Dec 2026 20:25:26 +0800
Message-ID: <20261211122527.1170941-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-263053@kernel.org>
References: <sashiko-outbox-263053@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26510d08a03a1kunm63f64abadbd70
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHUNJVkgdSUtIHkxDTEtIGFYeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
 VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
 b=hSEr3EixQuIXNn0hZUSmL6/9OhL5PM2WL53vKWXaB4LKgFMvhUyWtLT8lXxTomvfoHMkC4X2RFhDkQsouFt5Qd9TzQlQZ1BV4F1szNUgEMJerdUQ7GiW2aEpAav6uu2vCj9ZBwVo+ul2HOSbtS85/Uhh3PlyjQRFSiSnDX+bPJM=;
 s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1; 
 bh=ImZcpng6QEzZXERXrggQOrpZjNUqUweBLuxIfkjWtcs=;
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

v3d_platform_drm_probe() registers the interrupt handlers before the
device is powered, so a shared interrupt delivered while the GPU is
still off runs the handler on unpowered hardware.  Moving the request
after pm_runtime_resume_and_get() is not enough: the first
v3d_irq_enable(), executed from v3d_power_resume(), runs with
v3d->cores still zero because the field is only assigned from
V3D_HUB_IDENT1 later in the probe.  Core interrupts are therefore
neither cleared nor enabled, and a latched core interrupt can reach
v3d_irq() and dereference queue->active_job once the handler is
registered.  Under CONFIG_PM=n the error paths also leave the
manually resumed GPU powered while the MMU page tables are freed.

The crash seen when the interrupt arrives during the window:

 BUG: KASAN: null-ptr-deref in v3d_irq+0x22e/0x670 [v3d]
 Read of size 8 at addr 0000000000000128 by task insmod/79
 Call Trace:
  <IRQ>
  v3d_irq+0x22e/0x670 [v3d]
  __handle_irq_event_percpu+0x115/0x430
  handle_irq_event+0x59/0xc0

Read the identification registers before arming the IRQs, run
v3d_irq_enable() again with the real core count, and suspend the GPU
on the error path when runtime PM is disabled.

Fixes: ffd7371ed417 ("drm/v3d: Allocate all resources before enabling the clock")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/gpu/drm/v3d/v3d_drv.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

V1 -> V2: Read V3D_HUB_IDENT1 and set v3d->cores before the IRQs are
    armed, run v3d_irq_enable() again so the core interrupts are cleared
    and enabled with the real core count, suspend the GPU on the error
    path when CONFIG_PM is disabled, and point Fixes: at the commit
    that moved v3d_irq_init() in front of the power-up.  Suggested by
    the sashiko review of v1.

Link: https://lore.kernel.org/r/20261211091933.557855-1-yuanfuxie@stu.pku.edu.cn

The v2 module was built out of tree against 7.4.0-rc6
(292ac9b693fa) with the DRM scheduler module from that tree and a
tree-out drm_exec module; the only modpost warnings are the four
drm_exec symbols resolved by that module, and a W=1 build is otherwise
clean.  The same forged v3d platform device was re-used: core0 INT_STS
is pre-seeded with V3D_INT_FLDONE, v3d_irq_enable() clears the modeled
status, and one interrupt is injected after v3d_irq_init() returns
(window held for 1 s).  With this patch the injection reads
intsts=00000000, the handler returns IRQ_NONE, the driver reports
"Initialized v3d 1.0.0", and the guest powers off cleanly with no
warning.  Reproducer available on request.

diff --git a/drivers/gpu/drm/v3d/v3d_drv.c b/drivers/gpu/drm/v3d/v3d_drv.c
index 8d914dbc3315..728414ad5f23 100644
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
@@ -436,6 +432,12 @@ static int v3d_platform_drm_probe(struct platform_device *pdev)
 	ident3 = V3D_READ(V3D_HUB_IDENT3);
 	v3d->rev = V3D_GET_FIELD(ident3, V3D_HUB_IDENT3_IPREV);
 
+	v3d_irq_enable(v3d);
+
+	ret = v3d_irq_init(v3d);
+	if (ret)
+		goto runtime_pm_put;
+
 	pm_runtime_set_autosuspend_delay(dev, 50);
 	pm_runtime_use_autosuspend(dev);
 
@@ -456,6 +458,8 @@ static int v3d_platform_drm_probe(struct platform_device *pdev)
 	drm_dev_unregister(drm);
 runtime_pm_put:
 	pm_runtime_put_sync_suspend(dev);
+	if (!IS_ENABLED(CONFIG_PM))
+		v3d_power_suspend(dev);
 gem_destroy:
 	v3d_gem_destroy(drm);
 dma_free:
-- 
2.43.0

