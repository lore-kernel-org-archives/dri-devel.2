Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E2B8606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 10:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=PK8IIMcN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 76F5110EF11;
	Sat, 19 Dec 2026 10:18:48 +0000 (UTC)
X-Greylist: delayed 422 seconds by postgrey-1.36 at gabe;
 Sat, 19 Dec 2026 10:18:42 UTC
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 81FA210E173
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 10:18:42 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id erPbxsX9IW4WderPcxMoF1; Sat, 19 Dec 2026 11:11:36 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797675096; bh=BsUjge22J/awt6pLpHcBbEpsLnQpw8a5c54LUxhS/1c=;
 h=From:To:Subject:Date:MIME-Version;
 b=PK8IIMcNkuUICWrpX+6C+Kyghe9N1f2yvB5QgZYQ+GHilq363NBQwz9CmA7e4EjOh
 pCIvdiPpSACEyF0zNjMmz5jlzsAVMTzO6nHri80L81bn38OLGTF+2QCrWLDzzmMcZI
 06Oe4mwQ0RD8afZKVpKBTiTxsSBdxmuAhMM/J4QLHWIu4+bMjrRv/CY/LrGgyJtjqK
 QpXWHqLPlygaFGOGtIM1E4yi7vglxc5sqDmY9FMUQFbpDquWjwqZqhOurioaPVRxf0
 Ufz5mYdpp7a39v1QzmRIcUJSNWS6Q24T182UD7/Xq+xngCmT5Mw78yZ+JiRFrL5BI9
 8WFaDBvxVJZYA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Boris Brezillon <boris.brezillon@collabora.com>,
 Rob Herring <robh@kernel.org>, Steven Price <steven.price@arm.com>,
 =?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Heiko Stuebner <heiko@sntech.de>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3] drm/panfrost: keep the GPU at its lowest OPP while runtime
 suspended on PX30
Date: Sat, 19 Dec 2026 11:11:35 +0100
Message-ID: <20261219101135.348019-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMAE-Envelope: MS4xfFqknIq2QWAoZIVUgE1adW+LH/D0iV7PaEqjlqBxGtmAVPEwgpLzwQMKR6/8E3GtgAPxn5duOTtdBLKTAEBl9GffnO66lnDOOIHwISlVU0jftQjfAg2y
 Kx/Trw9A1drhNsn/pS7U4E0ZrJ8fJcvaV7Qpn0cfeswfOLTRz0Am4P3CT+YYVkpm8usHrOS99f07eYGbWhigOuJtjOWTGBFlxSQJyoFQjjqAR/kNLBHYt20v
 qboazdj3FbDHAFXcIZUnzBj4C4NA6/G/RsTcX3uUWxcXa6ZP9zCw5H71lSdBc1mUUEpSVCVk2lxooWzt8RaR/mKlWf5kHa6ZFz42+TJoYdvIscQPFM9Vc7Xa
 4V36t5qnDyKX1XZUvBoSRsesT+QHP++B1e9oPFicCcj4c2QY45vl9SF09obKRtb6cIcWY09EzGkFwICZh6e2JFKeXHSf0DNe0EIvFVX91tTIsMU1JZIS9EDC
 WCdARR/ZKuj2mAPIUiMEYvsJxIW+H3LHyPiYVTqadlvD0sRdJAsKDQ/hbv7OcsRXEWs1OrlutB3+/zyY603N8nSZbK29R+0GzI+1Hx7oyiPYm2DX++vQmVHa
 ZwzWx8BbE9YQaB9I+oR/2s/jkXzfUiwiC84ZwwtmWvcBOQlkJM6VS7o32x7bLbe+IwsSdWlxgagwen5BLka4R7i30sMGjW0J1e7d7R4TRMtmbKEE8UfU6zbO
 GtXfgfPoqm8=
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The power domain of the GPU is switched off and on by the generic power
domain core around the runtime PM callbacks of panfrost, with the GPU
clock at its last rate. On the Rockchip PX30, when devfreq keeps the
clock at the highest operating point (480 MHz, as with the userspace or
performance governors), powering the domain up fails:

  rockchip-pm-domain ff000000.power-management:power-controller: failed to get ack on domain 'gpu', val=0x41244124

and the next GPU register access ends with an SError and a kernel panic.
At 200 MHz the domain powers up fine.

So add a GPU_PM_RT_LOW_OPP power management feature, enabled for the
PX30: put the GPU at its lowest operating point through the OPP core in
runtime suspend, only record the rate devfreq asks for while the GPU is
suspended, and set it at runtime resume, once the power domain is on and
the clocks are enabled.

Do the same when the driver is unbound or fails to probe, since the
power domain is switched off then too, and on again at the next bind.

Tested on a Rockchip PX30 EVB (Mali-G31) with glmark2-es2-drm and the
GPU clock pinned at 480 MHz with the userspace governor: without this
patch the board panics at the first runtime resume, with it glmark2
runs repeatedly. Unbinding and binding the driver again at 480 MHz works
too.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
V2->V3, addressing the review by sashiko-bot on V2:
https://lore.kernel.org/all/20261218123807.1359684-1-giulio.benetti@benettiengineering.com/

* also put the GPU at its lowest OPP in panfrost_devfreq_fini(): at
  unbind panfrost_device_fini() runtime resumes the GPU, raising the
  rate again, and the power domain is then switched off at the high
  rate, so that it fails to power up at the next bind. The probe error
  path, through panfrost_devfreq_fini() too, had the same problem
* tested unbind and bind at 480 MHz on the PX30 EVB

V1->V2, addressing the review by sashiko-bot and the kernel test robot
reports on V1:
https://lore.kernel.org/all/20261217215543.3502753-1-giulio.benetti@benettiengineering.com/

* only for the PX30, through a new GPU_PM_RT_LOW_OPP pm_features flag
  with its own compatible data, so other SoCs are not affected
* use the OPP core (dev_pm_opp_set_opp()/dev_pm_opp_set_rate()) instead
  of clk_set_rate(), so the OPP state and the regulator stay consistent
  and the voltage is lowered too
* don't read dev->power.runtime_status, that broke CONFIG_PM=n builds
  (reported by the kernel test robot on s390 with clang and on alpha
  with gcc) and was racy: track the runtime suspended state under a new
  mutex, also taken by panfrost_devfreq_target(), that only records the
  rate while suspended
* propagate errors from runtime suspend and resume
* set the rate at runtime resume after the GPU_PM_RT reset and clock
  enable, and undo them if that fails
* tested again on the PX30 EVB as described above
---
 drivers/gpu/drm/panfrost/panfrost_devfreq.c | 79 ++++++++++++++++++++-
 drivers/gpu/drm/panfrost/panfrost_devfreq.h | 11 +++
 drivers/gpu/drm/panfrost/panfrost_device.c  | 19 +++++
 drivers/gpu/drm/panfrost/panfrost_device.h  |  6 +-
 drivers/gpu/drm/panfrost/panfrost_drv.c     |  8 +++
 5 files changed, 119 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/panfrost/panfrost_devfreq.c b/drivers/gpu/drm/panfrost/panfrost_devfreq.c
index 0fe81d259274..ef4db0fd5c08 100644
--- a/drivers/gpu/drm/panfrost/panfrost_devfreq.c
+++ b/drivers/gpu/drm/panfrost/panfrost_devfreq.c
@@ -32,17 +32,22 @@ static int panfrost_devfreq_target(struct device *dev, unsigned long *freq,
 				   u32 flags)
 {
 	struct panfrost_device *pfdev = dev_get_drvdata(dev);
+	struct panfrost_devfreq *pfdevfreq = &pfdev->pfdevfreq;
 	struct dev_pm_opp *opp;
-	int err;
+	int err = 0;
 
 	opp = devfreq_recommended_opp(dev, freq, flags);
 	if (IS_ERR(opp))
 		return PTR_ERR(opp);
 	dev_pm_opp_put(opp);
 
-	err = dev_pm_opp_set_rate(dev, *freq);
+	mutex_lock(&pfdevfreq->rt_lock);
+	/* At the lowest OPP while runtime suspended: set at runtime resume */
+	if (!pfdevfreq->rt_low_opp)
+		err = dev_pm_opp_set_rate(dev, *freq);
 	if (!err)
-		pfdev->pfdevfreq.current_frequency = *freq;
+		pfdevfreq->current_frequency = *freq;
+	mutex_unlock(&pfdevfreq->rt_lock);
 
 	return err;
 }
@@ -127,6 +132,10 @@ int panfrost_devfreq_init(struct panfrost_device *pfdev)
 	struct panfrost_devfreq *pfdevfreq = &pfdev->pfdevfreq;
 	unsigned long freq = ULONG_MAX;
 
+	ret = devm_mutex_init(dev, &pfdevfreq->rt_lock);
+	if (ret)
+		return ret;
+
 	if (pfdev->comp->num_supplies > 1) {
 		/*
 		 * GPUs with more than 1 supply require platform-specific handling:
@@ -226,11 +235,23 @@ int panfrost_devfreq_init(struct panfrost_device *pfdev)
 void panfrost_devfreq_fini(struct panfrost_device *pfdev)
 {
 	struct panfrost_devfreq *pfdevfreq = &pfdev->pfdevfreq;
+	int ret;
 
 	if (pfdevfreq->cooling) {
 		devfreq_cooling_unregister(pfdevfreq->cooling);
 		pfdevfreq->cooling = NULL;
 	}
+
+	/*
+	 * The power domain is switched off after the driver is unbound or
+	 * fails to probe, and switched on again at the next bind: leave the
+	 * GPU at its lowest operating point for that too, devfreq only
+	 * records the rate it asks for from now on.
+	 */
+	ret = panfrost_devfreq_runtime_suspend(pfdev);
+	if (ret)
+		DRM_DEV_ERROR(pfdev->base.dev,
+			      "Couldn't set the lowest OPP: %d\n", ret);
 }
 
 void panfrost_devfreq_resume(struct panfrost_device *pfdev)
@@ -255,6 +276,58 @@ void panfrost_devfreq_suspend(struct panfrost_device *pfdev)
 	devfreq_suspend_device(pfdevfreq->devfreq);
 }
 
+/*
+ * The power domain of the GPU is switched off and on around the runtime PM
+ * callbacks, with the GPU clock at its current rate, and some SoCs fail to
+ * power the domain up when that rate is high: the Rockchip PX30 reports
+ * "failed to get ack on domain 'gpu'" and the next GPU register access ends
+ * with an SError. On them, put the GPU at its lowest operating point while it
+ * is runtime suspended.
+ */
+int panfrost_devfreq_runtime_suspend(struct panfrost_device *pfdev)
+{
+	struct panfrost_devfreq *pfdevfreq = &pfdev->pfdevfreq;
+	struct device *dev = pfdev->base.dev;
+	unsigned long freq = 0;
+	struct dev_pm_opp *opp;
+	int ret;
+
+	if (!pfdevfreq->devfreq ||
+	    !(pfdev->comp->pm_features & BIT(GPU_PM_RT_LOW_OPP)))
+		return 0;
+
+	opp = dev_pm_opp_find_freq_ceil(dev, &freq);
+	if (IS_ERR(opp))
+		return PTR_ERR(opp);
+
+	mutex_lock(&pfdevfreq->rt_lock);
+	ret = dev_pm_opp_set_opp(dev, opp);
+	if (!ret)
+		pfdevfreq->rt_low_opp = true;
+	mutex_unlock(&pfdevfreq->rt_lock);
+
+	dev_pm_opp_put(opp);
+
+	return ret;
+}
+
+int panfrost_devfreq_runtime_resume(struct panfrost_device *pfdev)
+{
+	struct panfrost_devfreq *pfdevfreq = &pfdev->pfdevfreq;
+	int ret = 0;
+
+	mutex_lock(&pfdevfreq->rt_lock);
+	if (pfdevfreq->rt_low_opp) {
+		ret = dev_pm_opp_set_rate(pfdev->base.dev,
+					  pfdevfreq->current_frequency);
+		if (!ret)
+			pfdevfreq->rt_low_opp = false;
+	}
+	mutex_unlock(&pfdevfreq->rt_lock);
+
+	return ret;
+}
+
 void panfrost_devfreq_record_busy(struct panfrost_devfreq *pfdevfreq)
 {
 	unsigned long irqflags;
diff --git a/drivers/gpu/drm/panfrost/panfrost_devfreq.h b/drivers/gpu/drm/panfrost/panfrost_devfreq.h
index 48dbe185f206..a4ccb553657d 100644
--- a/drivers/gpu/drm/panfrost/panfrost_devfreq.h
+++ b/drivers/gpu/drm/panfrost/panfrost_devfreq.h
@@ -5,6 +5,7 @@
 #define __PANFROST_DEVFREQ_H__
 
 #include <linux/devfreq.h>
+#include <linux/mutex.h>
 #include <linux/spinlock.h>
 #include <linux/ktime.h>
 
@@ -22,6 +23,14 @@ struct panfrost_devfreq {
 	unsigned long current_frequency;
 	unsigned long fast_rate;
 
+	/*
+	 * Protect current_frequency and rt_low_opp: while the GPU is runtime
+	 * suspended at its lowest operating point (rt_low_opp), the rate
+	 * requested by devfreq is only recorded, and set at runtime resume.
+	 */
+	struct mutex rt_lock;
+	bool rt_low_opp;
+
 	ktime_t busy_time;
 	ktime_t idle_time;
 	ktime_t time_last_update;
@@ -38,6 +47,8 @@ void panfrost_devfreq_fini(struct panfrost_device *pfdev);
 
 void panfrost_devfreq_resume(struct panfrost_device *pfdev);
 void panfrost_devfreq_suspend(struct panfrost_device *pfdev);
+int panfrost_devfreq_runtime_suspend(struct panfrost_device *pfdev);
+int panfrost_devfreq_runtime_resume(struct panfrost_device *pfdev);
 
 void panfrost_devfreq_record_busy(struct panfrost_devfreq *devfreq);
 void panfrost_devfreq_record_idle(struct panfrost_devfreq *devfreq);
diff --git a/drivers/gpu/drm/panfrost/panfrost_device.c b/drivers/gpu/drm/panfrost/panfrost_device.c
index 40eda3612f84..99906c8a4f49 100644
--- a/drivers/gpu/drm/panfrost/panfrost_device.c
+++ b/drivers/gpu/drm/panfrost/panfrost_device.c
@@ -540,6 +540,16 @@ static int panfrost_device_runtime_resume(struct device *dev)
 		}
 	}
 
+	ret = panfrost_devfreq_runtime_resume(pfdev);
+	if (ret) {
+		dev_err(dev, "Failed to restore the GPU operating point: %d\n", ret);
+		if (pfdev->comp->pm_features & BIT(GPU_PM_RT)) {
+			panfrost_clks_disable(pfdev, true);
+			reset_control_assert(pfdev->rstc);
+		}
+		return ret;
+	}
+
 	panfrost_device_reset(pfdev, true);
 	panfrost_devfreq_resume(pfdev);
 
@@ -549,11 +559,20 @@ static int panfrost_device_runtime_resume(struct device *dev)
 static int panfrost_device_runtime_suspend(struct device *dev)
 {
 	struct panfrost_device *pfdev = dev_get_drvdata(dev);
+	int ret;
 
 	if (!panfrost_jm_is_idle(pfdev))
 		return -EBUSY;
 
 	panfrost_devfreq_suspend(pfdev);
+
+	ret = panfrost_devfreq_runtime_suspend(pfdev);
+	if (ret) {
+		dev_err(dev, "Failed to set the GPU suspend operating point: %d\n", ret);
+		panfrost_devfreq_resume(pfdev);
+		return ret;
+	}
+
 	panfrost_jm_suspend_irq(pfdev);
 	panfrost_mmu_suspend_irq(pfdev);
 	panfrost_gpu_suspend_irq(pfdev);
diff --git a/drivers/gpu/drm/panfrost/panfrost_device.h b/drivers/gpu/drm/panfrost/panfrost_device.h
index 63452febb1cf..54209804241d 100644
--- a/drivers/gpu/drm/panfrost/panfrost_device.h
+++ b/drivers/gpu/drm/panfrost/panfrost_device.h
@@ -43,11 +43,15 @@ enum panfrost_drv_comp_bits {
  * @GPU_PM_VREG_OFF: Allow turning off regulators during system suspend
  * @GPU_PM_RT: Allow disabling clocks and asserting the reset control during
  *  system runtime suspend
+ * @GPU_PM_RT_LOW_OPP: Keep the GPU at its lowest operating point while it is
+ *  runtime suspended, for SoCs that fail to power the GPU domain up when the
+ *  GPU clock is at a higher one
  */
 enum panfrost_gpu_pm {
 	GPU_PM_CLK_DIS,
 	GPU_PM_VREG_OFF,
-	GPU_PM_RT
+	GPU_PM_RT,
+	GPU_PM_RT_LOW_OPP
 };
 
 /**
diff --git a/drivers/gpu/drm/panfrost/panfrost_drv.c b/drivers/gpu/drm/panfrost/panfrost_drv.c
index 91acfa13ef42..3a5dccab5c64 100644
--- a/drivers/gpu/drm/panfrost/panfrost_drv.c
+++ b/drivers/gpu/drm/panfrost/panfrost_drv.c
@@ -908,6 +908,13 @@ static const struct panfrost_compatible default_pm_rt_data = {
 	.pm_features = BIT(GPU_PM_RT),
 };
 
+static const struct panfrost_compatible rockchip_px30_data = {
+	.num_supplies = ARRAY_SIZE(default_supplies) - 1,
+	.supply_names = default_supplies,
+	.num_pm_domains = 1,
+	.pm_features = BIT(GPU_PM_RT_LOW_OPP),
+};
+
 static const struct panfrost_compatible amlogic_data = {
 	.num_supplies = ARRAY_SIZE(default_supplies) - 1,
 	.supply_names = default_supplies,
@@ -983,6 +990,7 @@ static const struct of_device_id dt_match[] = {
 	  .data = &amlogic_data, },
 	{ .compatible = "renesas,r9a08g046-mali", .data = &default_pm_rt_data },
 	{ .compatible = "renesas,r9a09g047-mali", .data = &default_pm_rt_data },
+	{ .compatible = "rockchip,px30-mali", .data = &rockchip_px30_data },
 	{ .compatible = "rockchip,rk3399-mali", .data = &default_pm_rt_data },
 	{ .compatible = "arm,mali-t604", .data = &default_data, },
 	{ .compatible = "arm,mali-t624", .data = &default_data, },

base-commit: a6ac56fcde885c92659d3d5061b3eecb5d284af8
-- 
2.47.3

