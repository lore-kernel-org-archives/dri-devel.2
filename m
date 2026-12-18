Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9700606A6A9
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:45:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=c0br7jAV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C082710F149;
	Fri, 18 Dec 2026 12:45:19 +0000 (UTC)
X-Greylist: delayed 422 seconds by postgrey-1.36 at gabe;
 Fri, 18 Dec 2026 12:45:13 UTC
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8821310F149
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:45:13 +0000 (UTC)
Received: from localhost.localdomain ([87.6.138.161])
 by Aruba SMTP with ESMTPSA
 id eXDrxiFkMV5J9eXDsxBBLI; Fri, 18 Dec 2026 13:38:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797597489; bh=9MRTB6A0sAoIpOw1FkqyXREzhghKFOuZtFVfHHtVzcI=;
 h=From:To:Subject:Date:MIME-Version;
 b=c0br7jAVe8oB2YGmyGL/d+h2fFjoSSZAr/M2ntHfTF2UO7zCxzTCpNeLG78gZgAjk
 0TkNn7VyLuJYaYRy2lZoHo1oQVwe/YnTHKKQ3mfbZ+SxYT9mN8j39Osh602bfh/ehv
 jBrYh+naMkCACTcyz2txer8UZJopQ5ZNVshr4Ez9qNilc5W+hvfCs91dKnSN05sIUq
 /8GJbNjLiN/BvRz+yoBSWL4Igv9BSdRL0xXbEkHuyy9DMxDQsEfeipgzvyW/MA/mkW
 Ks+Y2T/9eHChzEoKAnZh6+3/XhBiIqnjVfq9EmFX9LroJnWCt4TrcQd66PH58YwiRa
 bhPHxu4X+Iujw==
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
Subject: [PATCH v2] drm/panfrost: keep the GPU at its lowest OPP while runtime
 suspended on PX30
Date: Fri, 18 Dec 2026 13:38:07 +0100
Message-ID: <20261218123807.1359684-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMAE-Envelope: MS4xfAlIYFaSR9d2viwjhkk/++t8jjO6wHilGGfk8ylKxk4d8fSp/htQ7/KcKCivdQD//MCrCpDgdcmJ1rvsete7vOD6keXiHdfEdCFtc7NBMi0ds7KYGSWg
 0Q6o1AeDNKfjVKag/mtujWtBiJQHUz+YkHzg0lDlcFArCgBMjyUFjtXJ+S/CK9a8AUX6P9a7SMyAeAPa28PISdMJB4rqkqydfPMXBmf4Z9RIJ1bFJwSRJneQ
 RH0f0JtL0O1yhXeiaZYn6yGzxSj0V/ZVcdYiS4ANYboyEYn3dLG/d61qIXiLt/kqnHPk6dMubnijKUep/jxx6a57KDpKLTU5X8d5TmmhT+nCK/XD0k1NE2zr
 DRMH0Rx1QzCn0KUyz9wSxJ5NNWNpe9iMwoG/mqhAfFQ/uXJ9ecD6TV9P+C0lwGhvsRcQwpDydpJLcmTIUFk4lKoNOTulGLF4jq6BH9jAFKLMFsj+RQVJQ8/u
 FmwerayTn+Oqobyllm6G0+6yWIPKlyqDis5PZ8rJkNUS94EhDhQwiY9sJ5VO9It1zkqRvFmriwjtoy3tMynbgt/H1QW/YbHMUN/bgalVbm7cgWn3ICqBEhqX
 c006t5WXF11uD/N+lwVsxEy586kKXnSy99FktceXkxKQ6VRxCegUTBSg1Vw5N9p1aqpQPCllH7mVF+Gc29k3PIbEC1W6b+TdTUiKXaurSWwxpaUJ3d6eSI79
 8TGTW7DssSo=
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

Tested on a Rockchip PX30 EVB (Mali-G31) with glmark2-es2-drm and the
GPU clock pinned at 480 MHz with the userspace governor: without this
patch the board panics at the first runtime resume, with it glmark2
runs repeatedly.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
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
 drivers/gpu/drm/panfrost/panfrost_devfreq.c | 67 ++++++++++++++++++++-
 drivers/gpu/drm/panfrost/panfrost_devfreq.h | 11 ++++
 drivers/gpu/drm/panfrost/panfrost_device.c  | 19 ++++++
 drivers/gpu/drm/panfrost/panfrost_device.h  |  6 +-
 drivers/gpu/drm/panfrost/panfrost_drv.c     |  8 +++
 5 files changed, 107 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/panfrost/panfrost_devfreq.c b/drivers/gpu/drm/panfrost/panfrost_devfreq.c
index 0fe81d259274..9b88b2243be2 100644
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
@@ -255,6 +264,58 @@ void panfrost_devfreq_suspend(struct panfrost_device *pfdev)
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

