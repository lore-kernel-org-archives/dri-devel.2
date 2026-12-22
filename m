Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C02606A68F
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:34:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yNiyTxqN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C8BB310E00E;
	Tue, 22 Dec 2026 12:33:56 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA36710E513
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 12:33:47 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4efcbe2087dso418451f8f.3
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 04:33:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797942826; x=1798547626; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=m3yHSX9aS+51ARYtxKLbsHetlhWTmIYN/S2Cdv0EQMc=;
 b=yNiyTxqNhqim/IqWCKIlledWWR/Q8kYfvbAj4OXV7cdjo2neE8Z4m6LwHobMv9FLM6
 Pjz4LMWYjbJ98OnWLkdjjSxvwPL8ZbTud+sN8r/tTfpfKs7vmZJE1u/Fc+wPCzdkDE1O
 VNuqBJCEiSWiBYARETqgUbrqqr/H60yNr6VDfyFVkjjKtHNGHcjVzj6a7/kUHyaBfC0K
 uxBuEny/8z3AkxtisRcwEbwIj2ZrdmUkmxtnLQtJY+rMv5TNyNJ5S4HQhAJU7xx0+2b8
 riynBRDP3XHjdAQyyZ5wnnBnmSET10KQ0RhgFeJ7CGokybG2o/O72lUYQ4WrdlRV3D+h
 me4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797942826; x=1798547626;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=m3yHSX9aS+51ARYtxKLbsHetlhWTmIYN/S2Cdv0EQMc=;
 b=DbwT3WwXJgjuOR2GiZ33m1/eo3CLHSyxUGgPOQSaixx1eN84Wtk7lx6jkSH29amk90
 MCwwfY9qAX3g4h/YIxPFtN0ys+ZNYWGHI3BGrNI+WUhGr0VJgU5auxm6HNxKFBJMtpNH
 h//WncoHmCbXNECScvQqtzSV4vlu46/NHljpRpMiCCNvBfzzoD/II5hW7tHkphFOAXuR
 KPNQe2obZHiasUkcCfsy3izyDSvobBA0HyoNHg1TWG4K3mO11t4rqCkgOWKDhO8c8uJF
 7BVaFIIDxXjfpRYiIo2HGYXAkFlqHnWsQU3hgO7kUPsuuSMwBZJT3lN65Y5YS9ausSOZ
 3uRg==
X-Forwarded-Encrypted: i=1;
 AL+hErFuIEvBfThlwX/BENbQJ8W/qzdfACQHnDwAcd8Yel5z72fKk4a/Z+sTgz4oU/YToB/+KZ+e4xvtoKU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH/04g0bD6egZwNvDLTXDjussaM9u6zKVN3XmBFsv7bN8GRa/LA
 VJOzRmdhT4bxJPctja1pBpRx75UZZrjT+b8ExJOcxqfwDxRGsfuLH21T
X-Gm-Gg: AZFdTZf+kSfTuHRECL3JXTdLeHm74q4Fbrp02MCjIHavQ4iZEGbep+gqBPgU1ykh3yM
 sOjHMGbVwR2eOUjXlHJwGMUWNibFvjz/4P7PzyscCzOwCW8OdhSiC2lXx9PyvgQ4g8vhexJ2vks
 U8le8xZrtRY4nehbqTgxLUAoj9KUU6Ig77BJRlDyD+R3g8EPFffofafTMUeb0k4sWL80OKw95/6
 kc9hl4Qff7wjcLZQ6YExarFDyrGxQduMaqCGln/4B5qI/CgGuQYtPlU40wHGWvW35ZXpyN/4fm3
 ZrIPQoH9jDny7loBMx2W8iCt/GHNLVfDHRpvXMz/a9hvyMRIEYYM5WO/JlIFB0iHpCggNN4285Z
 NLY+I8WlhPJ09BKS7Guxr1KE9WMoOqbx0cKZjOGIhHbb+vzsk9k9anrIzjN6mV6tKyS2+10F37B
 Fqi4PQEomMfFYrK73nIIvyBkI6/XN8jVOODQXUDCWiLvEZmSTFz0tJmT6graguNwXZ+rKcFc61v
 l3ZfwhQZG/8td/OrTyS8k9uv+TVMhGnF6uaW3LA5KeJE0rdHuOj3CoCzjlWYPlof7QiDRg4ss26
 QklhT6HQfGUV9ACWIMeqV53cypInGrh/e3lwAwmDGTyL4CgzlwFgTfq4B0CzXQ5EprhJ0SQmW9U
 D9uhG8Lbi2Yb104gUyz3syBeph+o=
X-Received: by 2002:a05:600c:800e:b0:4bc:3ac9:31f1 with SMTP id
 5b1f17b1804b1-4bdcf8ecfb2mr31983125e9.33.1797942825774; 
 Tue, 22 Dec 2026 04:33:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efa786d8b7sm18859168f8f.12.2026.12.22.04.33.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 04:33:45 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Sidong Yang <sidong.yang@furiosa.ai>,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v12 03/09] accel: rocket: Add RK3568 SoC support
Date: Tue, 22 Dec 2026 13:33:35 +0100
Message-Id: <20261222123341.89205-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123341.89205-1-midgy971@gmail.com>
References: <20261222123341.89205-1-midgy971@gmail.com>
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

The RK3568 has a single core of the same NVDLA-derived NPU IP as the
RK3588, with a 32-bit AXI master.  Add rk3568_soc_data and its
compatible.

Unlike the RK3588, the RK3568 NPU's compute clock is a PVTPLL managed by
TF-A via SCMI; leave its rate to the device tree (assigned-clocks) and
later to devfreq with an OPP table, as on the other SoCs, instead of
changing it at probe time.  The NPU works correctly at the 200 MHz
assigned in the device tree, with the power domain doing the power-up
and NoC de-idle, so no driver-side clock kick is needed.

Powering on and de-idling the NPU NoC are left to the power domain
(genpd), which performs them when the IOMMU supplier is resumed, so the
driver does not poke the PMU directly.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.h |  3 +++
 drivers/accel/rocket/rocket_drv.c  |  7 +++++++
 drivers/accel/rocket/rocket_job.c  | 22 +++++++++++++++-------
 3 files changed, 25 insertions(+), 7 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 2fd114adb..be83e6774 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -16,10 +16,13 @@
  * struct rocket_soc_data - per-SoC configuration data
  * @num_cores: Number of NPU cores in this SoC.
  * @dma_bits: Physical address width reachable by the NPU's AXI master.
+ * @pc_data_amount_scale: Number of 64-bit register commands per PC_DATA_AMOUNT
+ *                       unit: 2 on RK3588/RK3576, 1 on RK3568.
  */
 struct rocket_soc_data {
 	unsigned int num_cores;
 	unsigned int dma_bits;
+	unsigned int pc_data_amount_scale;
 };
 
 #define rocket_pc_readl(core, reg) \
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index c2de13f6f..9915e6db8 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -253,12 +253,19 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
+static const struct rocket_soc_data rk3568_soc_data = {
+	.num_cores = 1,
+	.dma_bits = 32,
+	.pc_data_amount_scale = 1,
+};
+
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
 };
 
 static const struct of_device_id dt_match[] = {
+	{ .compatible = "rockchip,rk3568-rknn-core", .data = &rk3568_soc_data },
 	{ .compatible = "rockchip,rk3588-rknn-core", .data = &rk3588_soc_data },
 	{}
 };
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

