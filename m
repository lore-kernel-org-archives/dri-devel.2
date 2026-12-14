Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16682606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 06:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm2 header.b=Mme1w4pm;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=LrFkbxiq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6CCC610E40C;
	Mon, 14 Dec 2026 06:46:33 +0000 (UTC)
Received: from fout-b8-smtp.messagingengine.com
 (fout-b8-smtp.messagingengine.com [202.12.124.151])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A7FF710E40C
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 06:46:21 +0000 (UTC)
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
 by mailfout.stl.internal (Postfix) with ESMTP id 18B991D0008A
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 01:46:21 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 01:46:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
 h=cc:cc:content-transfer-encoding:content-type:date:date:from
 :from:in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to; s=fm2; t=1797230779; x=
 1797317179; bh=0dV6OkTrjluPGAjys9OLQb0YHtjfPdvVACuX0v+Qg5w=; b=M
 me1w4pmVfoqco5urZWmXvOXI7FuYfGtfmFs7NbyIqFP3g48QdDopXdciEdAQMaj3
 J6+GsJEttBCdZ8oVqieInylc78mPEQx9VnBQ1JiqQ6JpuihMshxTtkWFSPlEX2SQ
 vyiHB0OhWfhPrsQOM6l9+gKhP8l5UUbQmBRjqD8bpFN1Udqv4QQgbwZUlSuQdRxH
 n8pOEqxLhfDUE3a2r8c6JIj1B0zzdx57NECS2oGvfbRQQimQp+5hOQqWsYtYCs69
 9zdNT9loG2zvyy6F0OC/6dDZ+SW2CPOjFo87WLiHNRxXNWD42nVMplDcM3UsEOah
 004KtUemMDODZmujzWFrQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:date:date:feedback-id:feedback-id:from:from
 :in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
 :x-me-sender:x-sasl-enc; s=fm1; t=1797230779; x=1797317179; bh=0
 dV6OkTrjluPGAjys9OLQb0YHtjfPdvVACuX0v+Qg5w=; b=LrFkbxiqsGpMs3Jhd
 +GAXprKsD/5oll1x6SlfiKMbxSExNA7OPf4GSXVj4Y8pZ3VvgzD7VD4ETfxxpEGW
 w/OSfJTZ6AAuQwx655IBtvh3lrypvQ77lYwDgyvgMaqkXl24KGfhe/sr0Hmefjje
 0ahDY8sG5a22e6pDl6YraHzHhG/7AApk5dhDci3/ZZSyhmahMEPcq8RLDdWiU037
 L2qmHqrKUnmKXp4nywfngJhd2yATipkeRmcGleRKG6VVQ3QcB5iTNWmwMVtWiH5m
 2f6GhyaMC3DjMTjPkF7HV4WDAQDTDKysdHsaBzUv4Yy4MqjlyjgECyHK21+gF+Vm
 4XvHw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797230779; d=gahingwoo.com;
 mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm2:rsa-sha256:Cmnb2zsS9DBOfcirAK03t5oYznjDX6PYuuL83LrnPaRE7Jg
 LcMFADHlV6wEngVG7n1GJEhYV/VHD5V+417+6QmW9Ny8DtQGUcg+kThEx++OY2/2
 HgOjRiK7ejk/RHpP+83ruaOwkn++VB9FV/xLRtw9TeeoNH7JDdV7mSa9aASK0yNF
 JJSOjbbVZuioKiQaKJstZov/xAghuvza9mFvd2ZUWXADkq9PzsuQOqZaW+GjMElq
 iUdVilawwXLvn3aLkTbk/iYQnO7GpC66ZPL3I6u2M5IFiOLqenf1nuWoN/AWVmIr
 fei7wAp7iO+/T3wqmXX7doEzAg937TExjPrMMEA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=11;
 hn=cc,content-transfer-encoding,date,feedback-id,from,
 in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:7OIdlEI/rAmP97sVBtun2Env8QxQxuk9EHVl+GGGqs8=:XZaIYadXcRJ1g6CC083UQ443FZ4VPkUSE7wNAI5QRtQ=;
X-ME-Sender: <xms:u5Afa3j7qa5HO5vUeLZAc3zF-RiPdOJfFBQDA4nq5pXv9SOVBwPb0A>
 <xme:u5Afa-D_1m3SyOdYosqbvdpj1QNdBp6XqzIjC0_E2NslssQnQg5At8HRXSh8ZqA3o
 lpBZn-f9HAgH1OLTm50YcwzEeGSeEbiD9msh94mQ0IAtEj7Ijb8d1AG>
X-ME-Received: <xmr:u5Afa9vALDnkZNGlizZEN0qwJxwVNDetjnPLjrHE_TAhs88bog9pHlJrs6fF3l2PCQJtjwkWwcE3BsxUONxZ9XHCJs27UwYKE_fcc-4hGg>
X-ME-Proxy-Cause: dmFkZTFtpC2thSJxNpK+tmlCQdF4cJ8Z7IZ0O1tDmPJYlRrRS80YkqEGtq3VDOVVKn8HIT
 cRntFBBXIdpYthUELIiebT2XjtcCpuf5pw015djIrWV7NoYurpZbotLppiELzBuIqJCc4v
 X40uALJlF8vL9kZc7Cjbf/tFij4eV2EDIUYpiMZDdVjOZzrS2E/WfpZkDAg7MACTbPWZJF
 glIqiIa/Bf96YptVxrsndRXY9RDJdzjMPa48j8Tr66tDKSu0/o09u+9TvN7kp+Jpg8nwjJ
 synA7p5bDugs7n+1/0FnF2VAij+/0rc2QSUkP0v5ExRTLpZczBRUFIdJFQA3/AXTt8AkdU
 PGU14DTIWmPkGjs6JnVVrKEPw7NnnRwxW+hqIeXCylt5UKeFzKLDNva7jlPtLBrjHjJwsL
 m8ivy1KhJAZHJWo75lTLsM8DYMGMdIUJLq4ADpSjCIsPY2BHu4/HptmdI9r8eSmO6Gu8w6
 9pExMsqJbR/iegT0EfqlygKJOGbxBMc6wk7R9u36fJhePnSwAGhJ4OmYIV3Pv185SR9rPe
 GN0g+QgzHBv4jCql2BiQDFRFVEgJnnDAtuGdhtHDjHt+iTf7XVsY8EH6cJgwY8XypxNUb+
 JRTEE3RPfz+DTDlHL1Ym3qZa54rFJr6UzuN6jubptGdY17TDiLRRsmeeeWIA
X-ME-Proxy: <xmx:u5Afayfd7iF9Vm399lvns9FdK_b70dLS1rjBdAGMiZQTXhykQ2JW2Q>
 <xmx:u5Afay-EHEIC7EI4TgmuIbebRNATrPC7jEPMjHoc6nQShYVwwkWEQQ>
 <xmx:u5Afa1Ri7pShP4nh_O0dbNdVyT8BNsZbDPpa5-0WVi8WZSxWks6FkQ>
 <xmx:u5Afa7oqZZqMgReIEdEaIlz1nxo7Wi1Of3lmGdHX7uz9HJKg4gG24w>
 <xmx:u5Afa4ZOetCnzvPl2zfyuluqsbA1jVmv7HQL1Y0XB50oNQyIaQhrqbPj>
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 01:46:16 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: Midgy BALON <midgy971@gmail.com>
Cc: Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 linux-rockchip@lists.infradead.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>,
 Simon Xue <xxm@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>,
 dri-devel@lists.freedesktop.org
Subject: [RFC PATCH 1/2] accel: rocket: Count the RK3568 command stream in
 single entries
Date: Mon, 14 Dec 2026 19:45:53 +1300
Message-ID: <20261214064554.3678160-1-gahing@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214064506.reply-rk356x-amount@gahingwoo.com>
References: <20261214064506.reply-rk356x-amount@gahingwoo.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PC_REGISTER_AMOUNTS tells the PC how much of the command stream to
fetch. On RK3588 and RK3576 it counts in pairs of 64-bit register
commands, hence the (n + 1) / 2 - 1. The RK3568 counts single entries:
the vendor driver has pc_data_amount_scale = 1 for rk356x and 2 for
every other SoC, and the vendor compiler's rk3566 streams chain with a
next-task amount of 0x48 for a 73-entry task.

With the pair count the PC on RK3568 fetches only the first half of a
task. A convolution then never reaches its CMAC, DPU and RDMA setup or
the final op_en, so the CNA never fetches weights and the job times
out. That is the "CNA never fetches weights" stall reported against the
RK3568 support.

Make the scale part of the per-SoC data, 1 on RK3568 and 2 on RK3588
and RK3576, which keeps the existing SoCs unchanged.

Tested on a TaishanPi 1M (RK3566): the vendor compiler's rk3566 1x1
convolution completes with the correct output; with the pair count it
times out with no weight read.

Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
---
 drivers/accel/rocket/rocket_core.h | 5 +++++
 drivers/accel/rocket/rocket_drv.c  | 3 +++
 drivers/accel/rocket/rocket_job.c  | 6 ++++--
 3 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index e66e27902..fd29043bf 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -37,6 +37,11 @@ struct rocket_soc_data {
 	bool multi_power_domain;	/* device spans more than one PM domain */
 	bool task_con_16bit;		/* PC_TASK_CON uses the 16-bit task number */
 	unsigned int dma_bits;		/* address width of the NPU's AXI master */
+	/*
+	 * PC_DATA_AMOUNT counts the command stream in units of this many
+	 * 64-bit register commands: 2 on RK3588/RK3576, 1 on RK3568.
+	 */
+	unsigned int pc_data_amount_scale;
 	/*
 	 * Optional callback to bring up the NPU before it is reachable.
 	 * Used on RK3568 to start the PVTPLL compute clock via SCMI.
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 06f00665b..49f991160 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -334,6 +334,7 @@ static const struct rocket_soc_data rk3568_soc_data = {
 	.multi_power_domain = false,
 	.task_con_16bit = false,
 	.dma_bits = 32,
+	.pc_data_amount_scale = 1,
 	.noc_init = rk3568_noc_init,
 };
 
@@ -343,6 +344,7 @@ static const struct rocket_soc_data rk3588_soc_data = {
 	.multi_power_domain = false,
 	.task_con_16bit = false,
 	.dma_bits = 40,
+	.pc_data_amount_scale = 2,
 };
 
 static const struct rocket_soc_data rk3576_soc_data = {
@@ -351,6 +353,7 @@ static const struct rocket_soc_data rk3576_soc_data = {
 	.multi_power_domain = true,
 	.task_con_16bit = true,
 	.dma_bits = 40,
+	.pc_data_amount_scale = 2,
 };
 
 const struct of_device_id rocket_dt_match[] = {
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 382ea8fe7..57d3a435b 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -136,7 +136,7 @@ fail:
 static void rocket_job_hw_submit(struct rocket_core *core, struct rocket_job *job)
 {
 	struct rocket_task *task;
-	unsigned int extra_bit;
+	unsigned int extra_bit, scale;
 
 	/* Don't queue the job if a reset is in progress */
 	if (atomic_read(&core->reset.pending))
@@ -162,8 +162,10 @@ static void rocket_job_hw_submit(struct rocket_core *core, struct rocket_job *jo
 					    extra_bit);
 
 	rocket_pc_writel(core, BASE_ADDRESS, task->regcmd);
+	scale = core->soc->pc_data_amount_scale;
 	rocket_pc_writel(core, REGISTER_AMOUNTS,
-			 PC_REGISTER_AMOUNTS_PC_DATA_AMOUNT((task->regcmd_count + 1) / 2 - 1));
+			 PC_REGISTER_AMOUNTS_PC_DATA_AMOUNT((task->regcmd_count + scale - 1) /
+							    scale - 1));
 
 	rocket_pc_writel(core, INTERRUPT_MASK, PC_INTERRUPT_MASK_DPU_0 | PC_INTERRUPT_MASK_DPU_1);
 	rocket_pc_writel(core, INTERRUPT_CLEAR, PC_INTERRUPT_CLEAR_DPU_0 | PC_INTERRUPT_CLEAR_DPU_1);
-- 
2.43.0

