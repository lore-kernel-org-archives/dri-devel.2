Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45E4B606A686
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:44:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l8QJSC/G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9644610EFE1;
	Tue, 22 Dec 2026 13:44:48 +0000 (UTC)
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com
 [209.85.221.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C5C6410EFE1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 13:44:38 +0000 (UTC)
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4eeeb4fbd5aso476386f8f.0
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 05:44:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797947077; x=1798551877; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KlPgxNLkAFASx6rqOAsrwcMgmY2ejChZ8J3yCeFF/lE=;
 b=l8QJSC/GhtiwVMar3iXKHqFAesqjO02lqcuhmObgZ+i1IddqQASNvrD0cViwfQ2gJv
 d54jg5oKMZJNphD7hhGURzW/2wySc2P4wG+qhMFaCE7g3y+DNSzOm9gj6Eq/Zsej1FII
 rqU+QQkl0XA60mYR+cs0bdfU/RUFRxPiBG09l7qhSEyfUYHNVHqQquziWr7ULx6LN5S0
 WK8c2+5rjfqgMbiYZ52Rpm4tGIl/fbykvKzi2i8Wh3EVwYKwoaLI36ioS/24fmnYrRlo
 K0gI/VNVT5QDqlqjOnd6VnALohh7bf7vOsj/eeZnKo6wFHjnf1Q0ptGtuPkgIQVjQFmy
 fWDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797947077; x=1798551877;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=KlPgxNLkAFASx6rqOAsrwcMgmY2ejChZ8J3yCeFF/lE=;
 b=xOW9j2HN3yYE5LwJNEy+heKl570gaT1Mluw/l4ALPrr7Zapxgnyzhis6vL1Jz58hZw
 GS7wKDR+vrzKCleAA68EyoZ/ILiHU81NpKOqSX9Sw4Zfpzf9vMkttcAfuMKEMCpjov6O
 SOD3nzWDjNhUtg5GdmUYfjfjCOiOOV3op/+pZh34MTK3BWKmhKbawAqnv50bEPRJnz/2
 pxWKuYqTln8GAdb9ozeISz8y21vv2fzFc4BjpmRzaCvCvCiDooHe/1TYtYccCED80kJb
 lnJSy2sHRo/umc1JZtQZLsXLwpaqNeQ/azjObHHBrkeEpnsHlyrT9kJ483eoJQ0zEhHp
 070w==
X-Forwarded-Encrypted: i=1;
 AL+hErEQQfZM67ISliwdp7Fb4Gmcel4oSreHInhmJtiNCyVjPnLO6kuJnEbqcW08CarOIi9GojaL02LlM5A=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEs/se8U5CyMnhwBbHRYJN1dmHUEyMto67nC61fbt1ac5SguilU
 TtfHtBapEUDmB8iiMS4rHJ1w2Lj78gI1XzlUkcC8nVPqPu/z5tpI+6m2
X-Gm-Gg: AZFdTZfC2wHJsFiE6tZowt/bLTPmZVOZxJFiO8HVOrzEJbjZ+7xo59OXDNOoTGlSTVF
 uPyYDyR86NIZ27fnyUHsH9Aso317kWG3MYxVwEKhzdxs+m+pmMyzGU+oPKtAjUZMlYeA4rvtMHQ
 pRdDfSRJcnoCkNmzHekWcbHgSRFVyPF4H4ZnYn16u+9DANfqOF1CRoe8Z5elBTBS11FMPmBH3iz
 lxKupEPORq13loLUfgik8vwwFdWeVMlP3+YYcg1FD6dXIzkZem9WolgzWiZvaEwf4jity6UVmEn
 dy4V64TeXYXxUkuEhQCcwCMVLrgJvpG2BfgDVAE/G3/m7C4IIbVAIkKHCAvapcqHqQZPBGHOZGk
 QVPE1td84gLBXfrtWUZ8tgCrkkZZ/ECnblGdLogAP/5m6D3tFIISikYxx+oB2Edddy1lvx/1JLC
 XcszFegMnvh6i2Ek4I3ZPF6uhw+T0iXedin3eTIlbpZPg02MbHjD/Nm72nD7mQ6AzKZbyPCQQTa
 j52NwxKNjxBuzfuBx5n13JJXJJH9BLPlQL8PbeSxr2YN7eut0fRRTuAI3iefFOHJdauD9b10q3a
 3aKbefnc3gEgspsDtSQtxYJTTAOBwDjt6mJny/zSBNOtmZTIu2FSubupvix0LQYJclOKLW2LiG7
 Toqsek5kDChBk5Y/wWwph
X-Received: by 2002:a5d:5d0b:0:b0:4a2:edb3:5d45 with SMTP id
 ffacd0b85a97d-4effe8b8e27mr3880001f8f.41.1797947077031; 
 Tue, 22 Dec 2026 05:44:37 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4effa7a9f11sm4957654f8f.15.2026.12.22.05.44.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 05:44:36 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Sidong Yang <sidong.yang@furiosa.ai>,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v13 03/08] accel: rocket: Add RK3568 SoC support
Date: Tue, 22 Dec 2026 14:44:28 +0100
Message-Id: <20261222134433.120031-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222134433.120031-1-midgy971@gmail.com>
References: <20261222134433.120031-1-midgy971@gmail.com>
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RK3568 has a single core of the same NVDLA-derived NPU IP as the
RK3588, with a 32-bit AXI master.  Add rk3568_soc_data and its
compatible.

pc_data_amount_scale is introduced here together with the
ROCKET_MAX_REGCMDS(scale) formula, so both SoC data entries get their
scale in this commit (2 on RK3588/RK3576, 1 on RK3568); leaving the
RK3588 value at 0 would reject every RK3588 task with -EINVAL at this
intermediate commit and break bisect.

Unlike the RK3588, the RK3568 NPU's compute clock is a PVTPLL managed by
TF-A via SCMI.  platform_probe() runs of_clk_set_defaults() before the
PM domain is attached, so assigned-clocks cannot set it safely while
PD_NPU may still be off; the driver therefore programs 200 MHz in its
runtime resume callback (genpd has powered the domain on by then) via
the new npu_clk_hz soc_data field, and the device tree only assigns the
CRU clock.  The NPU works correctly at 200 MHz, with the power domain
doing the power-up and NoC de-idle, so no driver-side PMU poking is
needed.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.h | 20 +++++++++
 drivers/accel/rocket/rocket_drv.c  | 65 +++++++++++++++++++++++++++---
 drivers/accel/rocket/rocket_job.c  | 22 ++++++----
 3 files changed, 95 insertions(+), 12 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 2fd114adb..fbfe7c267 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -12,14 +12,24 @@
 
 #include "rocket_registers.h"
 
+struct rocket_vm;
+
 /**
  * struct rocket_soc_data - per-SoC configuration data
  * @num_cores: Number of NPU cores in this SoC.
  * @dma_bits: Physical address width reachable by the NPU's AXI master.
+ * @pc_data_amount_scale: Number of 64-bit register commands per PC_DATA_AMOUNT
+ *                       unit: 2 on RK3588/RK3576, 1 on RK3568.
+ * @npu_clk_hz: Compute clock rate to program when the core is powered on,
+ *              or 0 to leave the clock to the device tree (assigned-clocks).
+ *              Needed on RK3568, where the PVTPLL is SCMI/TF-A managed and
+ *              must only be touched while PD_NPU is powered on.
  */
 struct rocket_soc_data {
 	unsigned int num_cores;
 	unsigned int dma_bits;
+	unsigned int pc_data_amount_scale;
+	unsigned int npu_clk_hz;
 };
 
 #define rocket_pc_readl(core, reg) \
@@ -63,10 +73,19 @@ struct rocket_core {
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
@@ -83,5 +102,6 @@ struct rocket_core {
 int rocket_core_init(struct rocket_core *core);
 void rocket_core_fini(struct rocket_core *core);
 void rocket_core_reset(struct rocket_core *core);
+void rocket_core_detach_vm(struct rocket_core *core);
 
 #endif
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index c2de13f6f..60801c3e1 100644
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
@@ -216,20 +247,24 @@ static int rocket_probe(struct platform_device *pdev)
 	rdev->cores[core].index = index;
 	rdev->cores[core].soc_data = soc_data;
 
-	rdev->num_cores++;
-
+	/*
+	 * Publish num_cores only once the core (and its locks) is fully
+	 * initialized, so the create_bo/postclose loops never see a
+	 * half-initialized core.
+	 */
 	ret = rocket_core_init(&rdev->cores[core]);
 	if (ret) {
-		rdev->num_cores--;
-
 		if (rdev->num_cores == 0) {
 			rocket_device_fini(rdev);
 			rdev = NULL;
 			devres_release_group(&drm_dev->dev, rdev_group);
 		}
+		return ret;
 	}
 
-	return ret;
+	rdev->num_cores++;
+
+	return 0;
 }
 
 static int find_core_for_dev(struct device *dev);
@@ -253,12 +288,21 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
+static const struct rocket_soc_data rk3568_soc_data = {
+	.num_cores = 1,
+	.dma_bits = 32,
+	.pc_data_amount_scale = 1,
+	.npu_clk_hz = 200000000,
+};
+
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
+	.pc_data_amount_scale = 2,
 };
 
 static const struct of_device_id dt_match[] = {
+	{ .compatible = "rockchip,rk3568-rknn-core", .data = &rk3568_soc_data },
 	{ .compatible = "rockchip,rk3588-rknn-core", .data = &rk3588_soc_data },
 	{}
 };
@@ -291,6 +335,17 @@ static int rocket_device_runtime_resume(struct device *dev)
 		return err;
 	}
 
+	/*
+	 * The compute clock is SCMI/TF-A managed on RK3568 and must only be
+	 * programmed while PD_NPU is powered on, which genpd guarantees here
+	 * (the domain is resumed before this callback).  of_clk_set_defaults()
+	 * runs before the PM domain is attached at probe, so the device tree
+	 * cannot set this rate safely.
+	 */
+	if (rdev->cores[core].soc_data->npu_clk_hz)
+		clk_set_rate(rdev->cores[core].clks[ROCKET_CLK_NPU].clk,
+			     rdev->cores[core].soc_data->npu_clk_hz);
+
 	return 0;
 }
 
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 454d465a3..f77b484a4 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -23,10 +23,13 @@
 #define JOB_TIMEOUT_MS 500
 
 /*
- * The PC unit fetches two 64-bit register commands per pc_data_amount unit,
- * and the field holds (regcmd_count + 1) / 2 - 1.
+ * The PC unit fetches pc_data_amount_scale 64-bit register commands per
+ * PC_DATA_AMOUNT unit, and the field holds
+ * (regcmd_count + scale - 1) / scale - 1, so regcmd_count may be at most
+ * (PC_DATA_AMOUNT field size) * scale.
  */
-#define ROCKET_MAX_REGCMDS	((PC_REGISTER_AMOUNTS_PC_DATA_AMOUNT__MASK + 1) * 2U)
+#define ROCKET_MAX_REGCMDS(scale) \
+	((PC_REGISTER_AMOUNTS_PC_DATA_AMOUNT__MASK + 1) * (scale))
 
 /* Bits 3:0 of PC_BASE_ADDRESS hold the mode selection bit and reserved bits */
 #define ROCKET_REGCMD_ALIGN	16
@@ -72,6 +75,8 @@ rocket_copy_tasks(struct drm_device *dev,
 		  struct drm_rocket_job *job,
 		  struct rocket_job *rjob)
 {
+	const struct rocket_soc_data *soc_data = to_rocket_device(dev)->soc_data;
+	unsigned int max_regcmds;
 	int ret = 0;
 
 	if (job->task_struct_size < sizeof(struct drm_rocket_task))
@@ -105,9 +110,10 @@ rocket_copy_tasks(struct drm_device *dev,
 			goto fail;
 		}
 
-		if (task.regcmd_count > ROCKET_MAX_REGCMDS) {
+		max_regcmds = ROCKET_MAX_REGCMDS(soc_data->pc_data_amount_scale);
+		if (task.regcmd_count > max_regcmds) {
 			drm_dbg(dev, "regcmd_count field in drm_rocket_task should be <= %u.\n",
-				ROCKET_MAX_REGCMDS);
+				max_regcmds);
 			ret = -EINVAL;
 			goto fail;
 		}
@@ -134,7 +140,7 @@ rocket_copy_tasks(struct drm_device *dev,
 static void rocket_job_hw_submit(struct rocket_core *core, struct rocket_job *job)
 {
 	struct rocket_task *task;
-	unsigned int extra_bit;
+	unsigned int extra_bit, scale;
 
 	/* Don't queue the job if a reset is in progress */
 	if (atomic_read(&core->reset.pending))
@@ -160,8 +166,10 @@ static void rocket_job_hw_submit(struct rocket_core *core, struct rocket_job *jo
 					    extra_bit);
 
 	rocket_pc_writel(core, BASE_ADDRESS, task->regcmd);
+	scale = core->soc_data->pc_data_amount_scale;
 	rocket_pc_writel(core, REGISTER_AMOUNTS,
-			 PC_REGISTER_AMOUNTS_PC_DATA_AMOUNT((task->regcmd_count + 1) / 2 - 1));
+			 PC_REGISTER_AMOUNTS_PC_DATA_AMOUNT((task->regcmd_count + scale - 1) /
+							    scale - 1));
 
 	rocket_pc_writel(core, INTERRUPT_MASK, PC_INTERRUPT_MASK_DPU_0 | PC_INTERRUPT_MASK_DPU_1);
 	rocket_pc_writel(core, INTERRUPT_CLEAR, PC_INTERRUPT_CLEAR_DPU_0 | PC_INTERRUPT_CLEAR_DPU_1);
-- 
2.39.5

