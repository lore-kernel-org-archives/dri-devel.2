Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 735D7606A329
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iDgZ9Lgs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D15C510F645;
	Tue, 15 Dec 2026 10:44:07 +0000 (UTC)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com
 [209.85.221.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5119710FD72
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:43:42 +0000 (UTC)
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4acb44dcd7bso458789f8f.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:43:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797331421; x=1797936221; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QcvEVYzRgpz3bd6gA0+mIfJgDBj45351KZNem5akkIc=;
 b=iDgZ9LgsI6kT48etPLFpmWn/SrDrm22s7h165SfsCXVY1bP7NYOwXm1S1Ixj8X+HhL
 ab2EVb0psNixOqyG9r4zWIpWRURutyHDvyiGmv2IjoljPrg7jaL7nlN4AjApMKeYMDmB
 Nk4qwGnMFja1gnaU9VhVgQxI2riPaIuYLr+Fc48ElsvuTaEMvCW3djqWYSmcXCAMJaU9
 P+WoJtCpPsazWBy9OoQR/3vR+M6lUp7ODE2US3Eq94UH638vrqbgLGnkWM0+7BQbRS7Q
 41jK50OyxkkcK28zhXx0s1QzPohho1nWi0qW7M9Bad7zO3/bqP2p4JgF0Atw5niJGqOI
 893A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797331421; x=1797936221;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=QcvEVYzRgpz3bd6gA0+mIfJgDBj45351KZNem5akkIc=;
 b=ST8sttn3DDzIAYUUzS4+Mc6L0z1DIsgZ9mZFbfYbF2o9pqissy9gPkjDnCnwuigDtK
 NraZw1j/s10Uz52VbIdwZWW6rLe2cyIU7MiGJoafynpEKTc8/FVZtKUOJIXaaVmviwkI
 gGEcBFD9v+WsRObR0WI4hvOalf1hTmCGggtu4F+Cx19MhXbGtGOxaNd/1NR6fGMyjQTp
 eHD62AKTUlNteMLH5MfQBw/hxID97NEj5Y7S3GONLg8AN5RnoxET0cI2iRNm8nNl+mc9
 8PCDQyGQcMr37GnVaXZSAmWIIFnaP6fdhGEOiHQzU5BrtItxeEqVzL//yd0hJ6IpGVQD
 LlMg==
X-Forwarded-Encrypted: i=1;
 AL+hErHmK7t5XN93wMQpcltQJokLoApMXcLFy5fSQn4UVOr6BEqLHY0b80EmA6sDZQDjV1rV3MdlZA7UG0o=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE74YMIfr/4f9CZm0l4PZdqnjMG09hGHRw97JAAt3SpAA4vprZT
 DyqY4S4bbJJvmSB7D+xlV5yqxLodsz4JMIS46DaS4MixdxDyikjtYO7v737ic+V+
X-Gm-Gg: AZFdTZcOiuKXWcGWWGO4NgA/v2YVkIUWNIjrmInb4JfKr9cZmlw2kxV2pCrm6wEQz6q
 xzIjdJpVKhyBpqmFQOFdCh7IRMsUOepII0xnjqr0o69RXjHNHhPS5N4g7ez8YjRQrZWXtSPJ9wO
 +o4/LfiG2YpemyIKseeLOMFqtixWaW9RuBEIjjSKGR46uDLT6gGGG10B+GRswV3f/ea4hvcj7X+
 BwPzzkNxUrAbENJBk0bPGfq34j4OeHW0nfRLOc/2EvFgECTXSDaoD/rARuPjvroxT1d2//sTfKr
 tvWWZSBardd//wvhCfgSPzZtnXDoAjlUrZy+pNuTRDFIKRamoQ/PJf4Ey3gJBPvOnypr9BUQvBG
 dqbZbsU3BEVZ3YlM2iSDc7u2LM7RlFSH/O4+VLw2YqDksTUkwNdNkIUeY8EI7jbM1qgQObuPYhB
 dVRiedl5MkVopqewAdQk37Vke8hYAnmvx3T4rM3K0kp3QA/Y8cNCagJgKEQ0NTN1RpO+9oKumF1
 CN0YCwRM8OnNl1xTp1pcbrl3F1v6FI/I+aN/3N+sJzzfjoTnBn/pu9Pe8G3bSnnZiml4expXRAn
 n0A2MzYVQ6UFQVxAKr1fc3SdbnqL3cLcGeJipjCKqx/VHn1y4ZwmQhJCkZUbZjUd18Vxu7NvAk0
 =
X-Received: by 2002:a5d:5f95:0:b0:49f:eb4b:faa3 with SMTP id
 ffacd0b85a97d-4e5582403d7mr17875493f8f.9.1797331420684; 
 Tue, 15 Dec 2026 02:43:40 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 02:43:40 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org,
 joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 Midgy BALON <midgy971@gmail.com>, Jiaxing Hu <gahing@gahingwoo.com>
Subject: [PATCH 09/15] accel: rocket: Count the RK3568 command stream in
 single entries
Date: Tue, 15 Dec 2026 11:43:26 +0100
Message-Id: <20261215104332.1959585-10-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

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
which keeps the existing SoCs unchanged.

Tested on a Radxa ROCK 3B (RK3568) and a TaishanPi 1M (RK3566): with
the single-entry count a convolution completes with output matching
the CPU reference within 1 LSB (MobileNetV1 int8, 99.2% exact);
with the pair count it times out with no weight read.

Originally-by: Jiaxing Hu <gahing@gahingwoo.com>
Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.h | 5 +++++
 drivers/accel/rocket/rocket_drv.c  | 2 ++
 drivers/accel/rocket/rocket_job.c  | 6 ++++--
 3 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 5a600bec2..f3062ae0a 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -25,6 +25,11 @@ struct rocket_soc_data {
 	unsigned int num_cores;
 	unsigned int dma_bits;
 	int (*noc_init)(struct rocket_core *core);
+	/*
+	 * PC_DATA_AMOUNT counts the command stream in units of this many
+	 * 64-bit register commands: 2 on RK3588/RK3576, 1 on RK3568.
+	 */
+	unsigned int pc_data_amount_scale;
 };
 
 #define rocket_pc_readl(core, reg) \
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index cb1e16bc9..9f567082c 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -279,11 +279,13 @@ static const struct rocket_soc_data rk3568_soc_data = {
 	.num_cores = 1,
 	.dma_bits = 32,
 	.noc_init = rk3568_noc_init,
+	.pc_data_amount_scale = 1,
 };
 
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
+	.pc_data_amount_scale = 2,
 };
 
 static const struct of_device_id dt_match[] = {
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index ccd46ad59..8c4d04880 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -135,7 +135,7 @@ rocket_copy_tasks(struct drm_device *dev,
 static void rocket_job_hw_submit(struct rocket_core *core, struct rocket_job *job)
 {
 	struct rocket_task *task;
-	unsigned int extra_bit;
+	unsigned int extra_bit, scale;
 
 	/* Don't queue the job if a reset is in progress */
 	if (atomic_read(&core->reset.pending))
@@ -161,8 +161,10 @@ static void rocket_job_hw_submit(struct rocket_core *core, struct rocket_job *jo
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

