Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E8B3606A333
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RX0vl7p7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6A02110F59C;
	Mon, 21 Dec 2026 11:57:38 +0000 (UTC)
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com
 [209.85.128.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C0FB410F593
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:57:10 +0000 (UTC)
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bd92ae9808so31613505e9.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 03:57:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797854229; x=1798459029; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5ay8f3jcny4VBQNuEebSZIi8FOnDUb4YAsdFI2tElWs=;
 b=RX0vl7p7L8lKoc2qS0qQu/cemTemHALTZQHPCkY0ttnKpxdLwImtFsdFUOqAYRH9wE
 FXrwfcZZMpirNTX+yWL299+ZkprbBYrC3RA8QZPsAu+yFU3/Cv5vV5UmwYXk3Fylhzis
 QFFIrD1OCRRN0CjCYgpAZjkGscHsVF76Xs98Z5HclWal+dmWb+UfV+djsS0URcQnUBEO
 0dNf9jZQSdVW4rzo865rpOHEd8g/KR9em9QUzzh+JpB5fhe/Q+f/IJEo8hIuv0x6hwjM
 ciHCKTZL+napxuVYYgzKW7zQFAJwnh2b66mAEPgsF95A59y9yZI3ZgLMEXSRgOb4X4Qp
 R3Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797854229; x=1798459029;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5ay8f3jcny4VBQNuEebSZIi8FOnDUb4YAsdFI2tElWs=;
 b=EIMOdBBACVKvNqHXQKUfu9bXwgWCQ/lrUFcItOc5IhNun6wio2zEsjMeE6w9meBjlz
 XKvS3seqYO20/MYr7+WByeCtA33ByPuVmLcrCQRy39bafibrKdy/iSaH5jz38u3oQXt6
 GbP60KzTur6ogdt/m57o8490anc9YdBiA/wB9v3DFT2KWrkf/ynx29JLh+cAVUjsGt2t
 pUnLsbuU+xRvrvs84T9rbzoRSWp/mokDQhbIyjPOPy22N7QZL9L8dtm74j7VtX+R52CC
 zIzj6u3r2ag4Re4JhwguSsTKccCJysKn7yBBxrNcmQqvyLlxLNqdnOCVdPE8HjTlPH/x
 UZAA==
X-Forwarded-Encrypted: i=1;
 AL+hErEgaPs7dI6vkaaMcwhBKkllPNye35OtzB2JSQnVf3CiYsHrD/NsrRx0Q7XtBDdTUTbp4mmeK2WRu1s=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHHct/CnrvTfas83CyjhmZ1MV2vadubMe6MZDgcYMCn4DE+/tAi
 S5xGDPEcuN9MSFbK8dVOlhZdCCQXxTHMiRGiyCL+fn7Ol33x1rMDjtcj
X-Gm-Gg: AZFdTZdR5HfTZMjTqnnZzc6MQJeGlkRY2QLFOm3u5oLMnpcvj+SHA2g69siUJfbBoMj
 +DDwe7LS/LVvEoo2azL/G8wN7sCfXqsJn5NT5J46WNJ7KG6yzsXBx1wTvp/0kM8nOaDC+9Vsm/T
 i6YWSGZ8zSzdOUHl/IXtNaFIHqLItE97HAzYJDUN1bW7YaNwDEb/QDvIRNn06b64qlEuqLnUUS3
 4Nl/n+K9jxkBui0NMPEOqzUQnJvTBfAlcy/FbXc6gyb0EFqn9hm5Zb/aC01hdz9NnieiXnSj23i
 2LCAvvbFJS9Pb41EqJpHdW00PI6FM0ld0EwYb1yZNTZmkbwlafaQQ/StijqgRxQLjZ+3tiND6TB
 rSOtgRWjRYNxDp9YXnyj7oTHL/WooHsMTZd2gCr5PxE5Nvr3eRXLl4E2oMVqj0x9ngpjPza4+a2
 k49HPwzRN2N61sKi7dkq/PqFL7VEYZFCZIsvtpfQtokbZFk9zie8k4nlE8wf87dVdT6AKSU+Qif
 rDEl6sPoNz8p/hQ7EVeaPwj+tQpVVIFKQg4IHCXuRnuZ7NLZLycQXiIXr7FP8YGOTBW3drIPnis
 SAQ8zHv2tfUZqGMzoiiguVMCHe1AmlRoVZFtZwrC5URIlQX/IlE7FBvWyccXmLUf2zWA3UiKdgS
 4yUM3tnoXLxjp3aofJ2pn4H5hdoir14lmI2/dn5a5lg==
X-Received: by 2002:a05:600c:4e52:b0:4bc:39f8:eae4 with SMTP id
 5b1f17b1804b1-4bdb28ccf43mr110729575e9.30.1797854229094; 
 Mon, 21 Dec 2026 03:57:09 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb101cc59sm181775315e9.4.2026.12.21.03.57.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 03:57:08 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Sidong Yang <sidong.yang@furiosa.ai>,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v11 06/09] accel: rocket: Count the RK3568 command stream in
 single entries
Date: Mon, 21 Dec 2026 12:56:59 +0100
Message-Id: <20261221115702.99742-7-midgy971@gmail.com>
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

PC_REGISTER_AMOUNTS tells the PC how much of the command stream to
fetch. On RK3588 and RK3576 it counts in pairs of 64-bit register
commands, hence the (n + 1) / 2 - 1. The RK3568 counts single entries:
the vendor driver has pc_data_amount_scale = 1 for rk356x and 2 for
every other SoC.

With the pair count the PC on RK3568 fetches only the first half of a
task. A convolution then never reaches its CMAC, DPU and RDMA setup or
the final op_en, so the CNA never fetches weights and the job times
out.

Make the scale part of the per-SoC data, 1 on RK3568 and 2 on RK3588,
which keeps the existing SoCs unchanged, and use it for the regcmd_count
sanity check as well: the PC_DATA_AMOUNT field holds
(regcmd_count + scale - 1) / scale - 1, so on RK3568 (scale 1) the
count is limited to 16 bits rather than 17.

Tested on a Radxa ROCK 3B (RK3568) and a TaishanPi 1M (RK3566): with
the single-entry count a convolution completes with output matching
the CPU reference within 1 LSB (MobileNetV1 int8, 99.2% exact);
with the pair count it times out with no weight read.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.h |  3 +++
 drivers/accel/rocket/rocket_drv.c  |  2 ++
 drivers/accel/rocket/rocket_job.c  | 22 +++++++++++++++-------
 3 files changed, 20 insertions(+), 7 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 6ab62b08d..c0ac7afc6 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -18,10 +18,13 @@ struct rocket_vm;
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
index 39c5f43d8..64efd74a5 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -287,11 +287,13 @@ static void rocket_remove(struct platform_device *pdev)
 static const struct rocket_soc_data rk3568_soc_data = {
 	.num_cores = 1,
 	.dma_bits = 32,
+	.pc_data_amount_scale = 1,
 };
 
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
+	.pc_data_amount_scale = 2,
 };
 
 static const struct of_device_id dt_match[] = {
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 83b74aff2..851166af4 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -24,10 +24,13 @@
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
@@ -73,6 +76,8 @@ rocket_copy_tasks(struct drm_device *dev,
 		  struct drm_rocket_job *job,
 		  struct rocket_job *rjob)
 {
+	const struct rocket_soc_data *soc_data = to_rocket_device(dev)->soc_data;
+	unsigned int max_regcmds;
 	int ret = 0;
 
 	if (job->task_struct_size < sizeof(struct drm_rocket_task))
@@ -106,9 +111,10 @@ rocket_copy_tasks(struct drm_device *dev,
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
@@ -135,7 +141,7 @@ rocket_copy_tasks(struct drm_device *dev,
 static void rocket_job_hw_submit(struct rocket_core *core, struct rocket_job *job)
 {
 	struct rocket_task *task;
-	unsigned int extra_bit;
+	unsigned int extra_bit, scale;
 
 	/* Don't queue the job if a reset is in progress */
 	if (atomic_read(&core->reset.pending))
@@ -161,8 +167,10 @@ static void rocket_job_hw_submit(struct rocket_core *core, struct rocket_job *jo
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

