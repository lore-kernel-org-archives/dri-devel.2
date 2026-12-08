Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EB18606A33A
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 18:43:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V9FzJxuT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8488810E7A6;
	Tue,  8 Dec 2026 18:43:42 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5868510E7A6;
 Tue,  8 Dec 2026 18:43:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 62C726273E;
 Tue,  8 Dec 2026 18:43:35 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796755415;
 b=fvG09HzmfDNek5+Y+IBozD38KdfABZPuk/s8/X0GTGdWs/ae0PlYVi7mHACeNYevlHuB
 3ROwFLHrTiKQRC8RVeXGAosqBEFhcevuNmOSqFuU1kUqxA8izXafRfExi2MP2Zov6E7Th
 yiUpozIOwhND8Qd7BQxasg+lETyucDvM12im0WPRV2fOGxrQ1Eju2XFU7A1ZKWWFj0p63
 CyiDeTmjQjPVmxvXktvOnQYzu8JATx2qHJ1IfawG6/p6YAPDGRgO4OV5U5wOn65cLVWAV
 JsonLdNfM6eU8QCNYZ9aiRnKRH+jfFX5wIlD881E0+DrxxP4n0l9n/HAyhsNKNbvmww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796755415;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=oe1jG60P+mm4xDAOEm07I3f+UupfxjA5URMQx44rTf4=;
 b=Nn8xgrPYngd0V7yUsbF6FP8mwgK3odCJ1B3O9sjOZF9ZXVhFwgs83oKHqt2nm/KtOhlE
 2cpwg+TLjgRO76KO/HkoDdofjRbIWyPHfQmA7pSHjGtEJH9XMSb+nO+h6XXF6PeKF2UEu
 eC2WrnCoEWZs+Jwyhmrny0Miun7ltc9a+IACbq6xSVDa1lQJfEyqGvI1AGsW7LB1kWU8u
 NCzUY9AXJbbYab2h0eBPU45wkJ8PX04c4CAi3OKBENWqEI7kAqHe9D0KYKdmSqcVc+C3W
 nK3isA6kahHHkDHwWy4gZKsHB1cg/nHcwRRNFlglwYMxczdomQ7DDWbp8UF7nOb/GcQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 44FBC1F00A13;
 Tue,  8 Dec 2026 18:43:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796755415;
 bh=oe1jG60P+mm4xDAOEm07I3f+UupfxjA5URMQx44rTf4=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=V9FzJxuTve3NldEO0N7BqlxekMdgzDbYPB6nji9Rb6PPAG6SEPixF1MrTbjGeiaMT
 7tX1VnUpbur89lE+XT7QlWwzmjUtIR2qhLuGZ18ReO3fguU/WvnEg81lZe0m+XjXn7
 dD6CdIN3Vr7Giu/Pi5Dk2X3aZPGj7zhyNws3g1Lz2F8Tt9yHKIAFrUo79qMJlN415b
 3fXN8bzZX4KC29+hVs01KzCYOqOJxMjljdBemc+iRFtPzOVV4EK4ejNuaKZ6zsOtGx
 OS57Xh89YSzfLP6n6/fUfv2mu8mWuBSokqtpYEEGg9WDJkRbJGlLlDUHIJgZRW8pK8
 Z7Dx0shGHD3DA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C403551485;
 Tue,  8 Dec 2026 18:43:33 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Tue, 08 Dec 2026 19:43:33 +0100
Subject: [PATCH v2] drm/msm: drop unused GPU vdd/vddcx regulator lookups
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-msm-gpu-defer-v2-1-1795f788ff68@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNyw6CMBBFf4XM2jF0VCys/A/DgscANSlt2kI0p
 P9uwbXLk5x77gaenWIPVbaB41V5ZeYEdMqgm5p5ZFR9YqCcCkG5RO01jnbBngd2WFIh5W3oL9f
 8DmljHQ/qffSe9Y/90r64C3tkNyblg3Gf43AVu/evvQoUWEhqJZdErWge1plg5rNmqGOMXzqpf
 O+8AAAA
X-Change-ID: 20261208-msm-gpu-defer-926885fd3407
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796755413; l=5046;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=fl3oDEGFr55xlNbchK3V2qxhP5BorlbZdblJ9b6i7Y0=;
 b=Ra2BtKKuJpcoqd1Pk2TCp7UPqReo3O5ZJtjl5qFhRbUnD9gcjt/UnFJL1IDa+HDfZq6Kklgil
 IdwUhXvhns2AzJSHo9Nx8ZqHXvF/VNTGPVcVxbyhZDpsfTWbFrDbOwx
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Content-Transfer-Encoding: 7bit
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
Reply-To: devopenm@proton.me
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Devon Openheim <devopenm@proton.me>

gpu_reg ("vdd") and gpu_cx ("vddcx") are legacy regulator lookups from
before power supplies were modelled with genpd. Neither supply is
described by the GPU binding, and no qcom,adreno node under arch/arm/ or
arch/arm64/ declares them.

On genpd-based platforms such as MSM8937 the lookups only produce
"supply vdd not found, using dummy regulator" messages (and the same for
vddcx) during probe. Drop the lookups along with the enable/disable
helpers that were their only users, and the now unused regulator include.

Removing that include leaves msm_gem_shrinker.c without the <linux/swap.h>
declarations it relied on indirectly, so include the header there
directly.

Suggested-by: Rob Clark <robin.clark@oss.qualcomm.com>
Signed-off-by: Devon Openheim <devopenm@proton.me>
---
The MSM GPU driver still looks up "vdd" and "vddcx" regulators for the GPU
device. These predate genpd, when power supplies were modelled as
regulators, and neither supply is described by the GPU binding. No
qcom,adreno node under arch/arm/ or arch/arm64/ declares them either, so
the lookups only trigger dummy-regulator probe warnings on genpd-based
platforms such as MSM8937.

v1 converted the lookups to devm_regulator_get_optional(). Following Rob's
review, drop the regulator handling entirely instead.
---
Changes in v2:
- Drop the unused vdd/vddcx regulator lookups and their enable/disable
  helpers instead of converting them to devm_regulator_get_optional(),
  after verifying that no upstream qcom,adreno node uses either supply.
- Link to v1: https://patch.msgid.link/20261208-msm-gpu-defer-v1-1-682b8e922b1a@proton.me
---
 drivers/gpu/drm/msm/msm_gem_shrinker.c |  1 +
 drivers/gpu/drm/msm/msm_gpu.c          | 52 ----------------------------------
 drivers/gpu/drm/msm/msm_gpu.h          |  2 --
 3 files changed, 1 insertion(+), 54 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_shrinker.c b/drivers/gpu/drm/msm/msm_gem_shrinker.c
index 52a8f5fae..e4a91fb68 100644
--- a/drivers/gpu/drm/msm/msm_gem_shrinker.c
+++ b/drivers/gpu/drm/msm/msm_gem_shrinker.c
@@ -6,6 +6,7 @@
 
 #include <linux/vmalloc.h>
 #include <linux/sched/mm.h>
+#include <linux/swap.h>
 
 #include "msm_drv.h"
 #include "msm_gem.h"
diff --git a/drivers/gpu/drm/msm/msm_gpu.c b/drivers/gpu/drm/msm/msm_gpu.c
index 831911904..b1ed71662 100644
--- a/drivers/gpu/drm/msm/msm_gpu.c
+++ b/drivers/gpu/drm/msm/msm_gpu.c
@@ -23,39 +23,6 @@
  * Power Management:
  */
 
-static int enable_pwrrail(struct msm_gpu *gpu)
-{
-	struct drm_device *dev = gpu->dev;
-	int ret = 0;
-
-	if (gpu->gpu_reg) {
-		ret = regulator_enable(gpu->gpu_reg);
-		if (ret) {
-			DRM_DEV_ERROR(dev->dev, "failed to enable 'gpu_reg': %d\n", ret);
-			return ret;
-		}
-	}
-
-	if (gpu->gpu_cx) {
-		ret = regulator_enable(gpu->gpu_cx);
-		if (ret) {
-			DRM_DEV_ERROR(dev->dev, "failed to enable 'gpu_cx': %d\n", ret);
-			return ret;
-		}
-	}
-
-	return 0;
-}
-
-static int disable_pwrrail(struct msm_gpu *gpu)
-{
-	if (gpu->gpu_cx)
-		regulator_disable(gpu->gpu_cx);
-	if (gpu->gpu_reg)
-		regulator_disable(gpu->gpu_reg);
-	return 0;
-}
-
 static int enable_clk(struct msm_gpu *gpu)
 {
 	if (gpu->core_clk && gpu->fast_rate)
@@ -104,10 +71,6 @@ int msm_gpu_pm_resume(struct msm_gpu *gpu)
 	DBG("%s", gpu->name);
 	trace_msm_gpu_resume(0);
 
-	ret = enable_pwrrail(gpu);
-	if (ret)
-		return ret;
-
 	ret = enable_clk(gpu);
 	if (ret)
 		return ret;
@@ -140,10 +103,6 @@ int msm_gpu_pm_suspend(struct msm_gpu *gpu)
 	if (ret)
 		return ret;
 
-	ret = disable_pwrrail(gpu);
-	if (ret)
-		return ret;
-
 	gpu->suspend_count++;
 
 	return 0;
@@ -955,17 +914,6 @@ int msm_gpu_init(struct drm_device *drm, struct platform_device *pdev,
 	if (IS_ERR(gpu->ebi1_clk))
 		gpu->ebi1_clk = NULL;
 
-	/* Acquire regulators: */
-	gpu->gpu_reg = devm_regulator_get(&pdev->dev, "vdd");
-	DBG("gpu_reg: %p", gpu->gpu_reg);
-	if (IS_ERR(gpu->gpu_reg))
-		gpu->gpu_reg = NULL;
-
-	gpu->gpu_cx = devm_regulator_get(&pdev->dev, "vddcx");
-	DBG("gpu_cx: %p", gpu->gpu_cx);
-	if (IS_ERR(gpu->gpu_cx))
-		gpu->gpu_cx = NULL;
-
 	platform_set_drvdata(pdev, &gpu->adreno_smmu);
 
 	msm_devfreq_init(gpu);
diff --git a/drivers/gpu/drm/msm/msm_gpu.h b/drivers/gpu/drm/msm/msm_gpu.h
index bc5b31eb1..eef122d3b 100644
--- a/drivers/gpu/drm/msm/msm_gpu.h
+++ b/drivers/gpu/drm/msm/msm_gpu.h
@@ -12,7 +12,6 @@
 #include <linux/devfreq.h>
 #include <linux/interconnect.h>
 #include <linux/pm_opp.h>
-#include <linux/regulator/consumer.h>
 
 #include "msm_drv.h"
 #include "msm_fence.h"
@@ -224,7 +223,6 @@ struct msm_gpu {
 	struct drm_gpuvm *vm;
 
 	/* Power Control: */
-	struct regulator *gpu_reg, *gpu_cx;
 	struct clk_bulk_data *grp_clks;
 	int nr_clocks;
 	struct clk *ebi1_clk, *core_clk, *rbbmtimer_clk;

---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261208-msm-gpu-defer-926885fd3407

Best regards,
--  
Devon Openheim <devopenm@proton.me>


