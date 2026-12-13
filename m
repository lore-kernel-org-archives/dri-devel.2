Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 923D760A5BCD
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 08:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KF9Zdcdk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E9BF010E36F;
	Sun, 13 Dec 2026 08:35:08 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8AA4B10E2AE
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 08:34:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6C8704054D;
 Sun, 13 Dec 2026 08:34:56 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797150896;
 b=JKu04/ylXu4bHIImvNA5hQM+8YoeNYaUQGU31DEWL2RaSai93gGb4nhuNVtHD6W2/bz4
 /WuUgqxBUpqPoCUO7UeUE3+lBFl+8Rx0mJmUQ+DRGF84bvKNtVQIDBFG9gWO7ffz4Gk6s
 rU65ZZb+OSCHTgBNkUjD5VtZJnp4kcdcaPfX9cPzcDFgYECSlb24dsQB+wFf6dCJB7oHL
 QKMITxTKmZkVcz5SxskpIsiTX9HovmZXKFnB6b+e/NGiDLSC4tjG7tuA0j5BixDXFdziv
 6PIpQCTu83XJJMFSfqpdQIl4McVLjCUS0kN20BOJXJIwOzn7SYSlnU8pkiwkLzlMDIg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797150896;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=6BWcetSl2x/gMZX+83UuTOASbQ9vpCbUwpiZJm0GgN8=;
 b=vbc8l7Gbz97qnWzk32VamkpNWEwDpfISd2e+KJuYTprEFuUXV6T37sh8vABpRtqsHmHN
 h6HM/4PPXoRDd3ucustCO69bBVHvH4Hs4el3dLRiVAGbkoNJ/h+IBnqDWzZrE0x1z6TvH
 fzQfnhyH94zv/ViwBBYF8E+qLCYVhgQ+Za0SwaLVqmiF7d40Jo7MJdGeHs+PTJHMngZKC
 lQMCFIy0asAn/XQHayvNJ6VRf6NV21mcQS8OB6lRPCpp5ryqwiWmra024QLmARD8jqeUL
 wSwugAaAPEfaOicv02JsWUsMhNMG23ZaSy7GTjrmybOMcDsTeHAznTjdecbQ+mSSCMw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id AFFFE1F01816;
 Sun, 13 Dec 2026 08:34:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797150896;
 bh=6BWcetSl2x/gMZX+83UuTOASbQ9vpCbUwpiZJm0GgN8=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=KF9Zdcdk4zlYnS9QcEvDo7VE9cjOz/Vtook9qy4al8DPH+01zxH3VAWongAFPk1fs
 2Lrx20GofDrVNkN36hc6/qC+6OyxUNOjjcsRO9AIYUef4EryfFJJr00KdDaEVhJ80L
 WRK8PF3ZpDkkkn8lsMyJLlZetri/79ptrBLHljTabLhfcSlUHazDFmR6wQRlFwVY6x
 p/tWIz8xXs2/FRYGnKK2ACtNGFD6qzjqxkLdwkApYEOud2Qah+gSwEU1GeO8fKb7ud
 DNXOg+zMBye3iw4ELvaHiJ7Ps9uJUrxe5vq9HHKhVlrlVwjEqpp0SvNpoMjmtC1f1k
 jvoNNyG5Ye2nQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id BDE4E53399;
 Sun, 13 Dec 2026 08:34:40 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay
 <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:43 +0530
Subject: [PATCH 6/6] pmdomain: mediatek: mtk-mfg: Add MT6983
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-gpu-v1-6-dce6149d3a96@yahoo.com>
References: <20261213-aries-gpu-v1-0-dce6149d3a96@yahoo.com>
In-Reply-To: <20261213-aries-gpu-v1-0-dce6149d3a96@yahoo.com>
To: Daniel Almeida <daniel.almeida@collabora.com>, 
 Alice Ryhl <aliceryhl@google.com>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>, 
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>, 
 Lukas Zapolskas <lukas.zapolskas@arm.com>, 
 Chris Diamand <chris.diamand@arm.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jassi Brar <jassisinghbrar@gmail.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-pm@vger.kernel.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150878; l=12326;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=28kMQJzbhs4K7v6Op8jY3OF4sJsQ/wL6gDjGYEAL1nk=;
 b=sjrJgSoTUD1+QsV5puqo74u9supZM7rLGEnpJ6y9lklxkaDquNeEjftcwcqfLpq4m4ZtF45nC
 3GBSi5O+QVoBDlHzz2JuwafHPodRM1QU7QHmNN+qicZvJtrBrKFyTaz
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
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
Reply-To: venkat.yadlapati@yahoo.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FORGED_MSGID_YAHOO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Add the GPU power domain of the MT6983 (Dimensity 9000), with the older
GPUEB firmware ABI of that SoC: the firmware only gives the number of
OPPs in the shared memory, and the frequencies are queried one at a
time. Only the shader stack OPPs are exposed, as the firmware scales the
GPU top clock with them.

The GPUEB is always on and has no power sequence or clock of its own.
It keeps its OPP across GPU power cycles, and sending the same OPP again
at every power on sometimes gets no reply, which stalls the GPU: only
send it when it changed while the GPU was off. It can also take seconds
to answer an OPP change: wait for replies up to 10 seconds, as the vendor
driver does.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c | 250 ++++++++++++++++++++++++++-
 1 file changed, 245 insertions(+), 5 deletions(-)

diff --git a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
index 8607da69caf4..528db6463c50 100644
--- a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
+++ b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
@@ -125,6 +125,18 @@
 #define GF_REG_LIMIT_TABLE		0x1d54
 #define GF_REG_GPM3_TABLE		0x223C
 
+/*
+ * Older GPUEB firmware (MT6983) uses a smaller status area at the start of the
+ * shared memory, followed by a debug area. It holds no OPP tables; those are
+ * queried one entry at a time over IPI.
+ */
+#define GF1_STATUS_SIZE			0x400
+#define GF1_REG_GPU_OPP_NUM		0x0008
+#define GF1_REG_STK_OPP_NUM		0x000c
+#define GF1_REG_FREQ_CUR_GPU		0x0010
+#define GF1_REG_FREQ_CUR_STK		0x0014
+#define GF1_REG_SHADER_PRESENT		0x0068
+
 #define MFG_MT8196_E2_ID		0x101
 #define GPUEB_SLEEP_MAGIC		0x55667788UL
 #define GPUEB_MEM_MAGIC			0xBABADADAUL
@@ -163,6 +175,39 @@ enum mtk_mfg_ipi_cmd {
 	CMD_NUM				= 19,
 };
 
+/* IPI commands of the older (MT6983) GPUEB firmware ABI. */
+enum mtk_mfg_ipi_cmd_v1 {
+	CMD_V1_INIT_SHARED_MEM		= 0,
+	CMD_V1_GET_FREQ_BY_IDX		= 1,
+	CMD_V1_POWER_CONTROL		= 6,
+	CMD_V1_COMMIT			= 7,
+};
+
+/* Targets of the older (MT6983) GPUEB firmware ABI */
+#define GF1_TARGET_STACK		2
+
+/*
+ * IPI message of the older (MT6983) GPUEB firmware. Like the one below, this
+ * is part of the firmware ABI. It has no magic, and the union is 8-byte
+ * aligned in the downstream definition.
+ */
+struct __packed mtk_mfg_ipi_msg_v1 {
+	__le32 cmd;
+	__le32 target;
+	union {
+		s32 __bitwise oppidx;
+		s32 __bitwise return_value;
+		__le32 freq;
+		__le32 power_state;
+		struct {
+			__le64 status_base;
+			__le64 debug_base;
+			__le32 status_size;
+			__le32 debug_size;
+		} shared_mem;
+	} u;
+};
+
 /*
  * This struct is part of the ABI of the GPUEB firmware. Changing it, or
  * reordering fields in it, will break things, so don't do it. Thank you.
@@ -268,6 +313,8 @@ struct mtk_mfg {
 	unsigned int shared_mem_size;
 	u16 ghpm_en_reg;
 	u32 ipi_magic;
+	/* OPP index GPUEB last accepted, -1 if unknown */
+	int committed_opp;
 	unsigned short num_gpu_opps;
 	unsigned short num_stack_opps;
 	struct dev_pm_opp_data *gpu_opps;
@@ -284,6 +331,8 @@ struct mtk_mfg_variant {
 	unsigned int num_regulators;
 	/** @turbo_below: opp indices below this value are considered turbo */
 	unsigned int turbo_below;
+	/** @eb_always_on: EB has no GHPM sequence and is never put to sleep */
+	bool eb_always_on;
 	/** @ipi_timeout_ms: how long to wait for a GPUEB reply */
 	unsigned int ipi_timeout_ms;
 	/** @reg_freq_gpu: shared memory offset of current GPU freq in kHz */
@@ -358,6 +407,9 @@ static int mtk_mfg_eb_on(struct mtk_mfg *mfg)
 	u32 val;
 	int ret;
 
+	if (mfg->variant->eb_always_on)
+		return 0;
+
 	/*
 	 * If MFG is already on from e.g. the bootloader, skip doing the
 	 * power-on sequence, as it wouldn't work without powering it off first.
@@ -414,6 +466,9 @@ static int mtk_mfg_eb_off(struct mtk_mfg *mfg)
 	u32 val;
 	int ret;
 
+	if (mfg->variant->eb_always_on)
+		return 0;
+
 	ret = mbox_send_message(mfg->slp_mbox->ch, &msg);
 	if (ret < 0) {
 		dev_err(dev, "Cannot send sleep command: %pe\n", ERR_PTR(ret));
@@ -667,6 +722,171 @@ static const struct mtk_mfg_variant mtk_mfg_mt8196_variant = {
 	.set_oppidx = mtk_mfg_set_oppidx,
 };
 
+/**
+ * mtk_mfg_send_ipi_v1 - send an IPI in the older (MT6983) firmware ABI
+ * @mfg: pointer to this driver instance's private &struct mtk_mfg
+ * @msg: message to send
+ * @reply: if not NULL, filled with the u32 value of the reply's union
+ *
+ * Returns 0 on success, negative errno on failure.
+ */
+static int mtk_mfg_send_ipi_v1(struct mtk_mfg *mfg, struct mtk_mfg_ipi_msg_v1 *msg,
+			       u32 *reply)
+{
+	struct mtk_mfg_ipi_msg_v1 *rx;
+	int ret, tries;
+
+	ret = mtk_mfg_ipi_xfer(mfg, msg);
+	if (ret)
+		return ret;
+
+	rx = mfg->gf_mbox->rx_data;
+
+	/*
+	 * The late reply to a request that timed out can still be in flight:
+	 * drop replies to other commands and wait for the one to this one.
+	 */
+	for (tries = 0; le32_to_cpu(rx->cmd) != le32_to_cpu(msg->cmd); tries++) {
+		dev_warn(&mfg->pdev->dev, "Dropping IPI reply for command %u, expected %u\n",
+			 le32_to_cpu(rx->cmd), le32_to_cpu(msg->cmd));
+		if (tries == 2)
+			return -EPROTO;
+		reinit_completion(&mfg->gf_mbox->rx_done);
+		if (!wait_for_completion_timeout(&mfg->gf_mbox->rx_done,
+						 msecs_to_jiffies(mfg->variant->ipi_timeout_ms)))
+			return -ETIMEDOUT;
+	}
+
+	if (reply)
+		*reply = le32_to_cpu((__force __le32)rx->u.return_value);
+	else if ((__force s32)rx->u.return_value < 0)
+		return -EPROTO;
+
+	return 0;
+}
+
+static int mtk_mfg_v1_init_shared_mem(struct mtk_mfg *mfg)
+{
+	struct device *dev = &mfg->pdev->dev;
+	struct mtk_mfg_ipi_msg_v1 msg = {};
+	int ret;
+
+	if (mfg->shared_mem_size <= GF1_STATUS_SIZE)
+		return dev_err_probe(dev, -EINVAL, "GPUEB shared memory too small\n");
+
+	memset_io(mfg->shared_mem, 0, mfg->shared_mem_size);
+
+	msg.cmd = cpu_to_le32(CMD_V1_INIT_SHARED_MEM);
+	msg.u.shared_mem.status_base = cpu_to_le64(mfg->shared_mem_phys);
+	msg.u.shared_mem.status_size = cpu_to_le32(GF1_STATUS_SIZE);
+	msg.u.shared_mem.debug_base = cpu_to_le64(mfg->shared_mem_phys + GF1_STATUS_SIZE);
+	msg.u.shared_mem.debug_size = cpu_to_le32(mfg->shared_mem_size - GF1_STATUS_SIZE);
+
+	ret = mtk_mfg_send_ipi_v1(mfg, &msg, NULL);
+	if (ret)
+		return ret;
+
+	if (!readl(mfg->shared_mem + GF1_REG_STK_OPP_NUM)) {
+		dev_err(dev, "EB did not initialise shared memory correctly\n");
+		return -EIO;
+	}
+
+	return 0;
+}
+
+static int mtk_mfg_v1_read_opp_tables(struct mtk_mfg *mfg)
+{
+	struct device *dev = &mfg->pdev->dev;
+	struct mtk_mfg_ipi_msg_v1 msg = {};
+	unsigned int i, num;
+	u32 freq_khz;
+	int ret;
+
+	/*
+	 * The shader stack clock is what scales with load; the GPU top clock
+	 * follows it in firmware. Expose the stack OPPs only.
+	 */
+	num = readl(mfg->shared_mem + GF1_REG_STK_OPP_NUM);
+	if (num > MAX_OPP_NUM || num == 0) {
+		dev_err(dev, "Stack OPP count (%u) out of range %u >= count > 0\n",
+			num, MAX_OPP_NUM);
+		return -EINVAL;
+	}
+
+	mfg->gpu_opps = devm_kzalloc_objs(dev, struct dev_pm_opp_data, num);
+	if (!mfg->gpu_opps)
+		return -ENOMEM;
+
+	for (i = 0; i < num; i++) {
+		msg.cmd = cpu_to_le32(CMD_V1_GET_FREQ_BY_IDX);
+		msg.target = cpu_to_le32(GF1_TARGET_STACK);
+		msg.u.oppidx = (__force s32 __bitwise)cpu_to_le32(i);
+
+		ret = mtk_mfg_send_ipi_v1(mfg, &msg, &freq_khz);
+		if (ret)
+			return ret;
+
+		if (!freq_khz) {
+			dev_err(dev, "ran into an empty Stack OPP at index %u\n", i);
+			return -EINVAL;
+		}
+
+		mfg->gpu_opps[i].freq = (unsigned long)freq_khz * HZ_PER_KHZ;
+		mfg->gpu_opps[i].level = i;
+		if (i < mfg->variant->turbo_below)
+			mfg->gpu_opps[i].turbo = true;
+	}
+
+	mfg->num_gpu_opps = num;
+	mfg->num_stack_opps = 0;
+
+	return 0;
+}
+
+static int mtk_mfg_v1_power_control(struct mtk_mfg *mfg, bool enabled)
+{
+	struct mtk_mfg_ipi_msg_v1 msg = {};
+
+	msg.cmd = cpu_to_le32(CMD_V1_POWER_CONTROL);
+	msg.u.power_state = cpu_to_le32(enabled ? 1 : 0);
+
+	return mtk_mfg_send_ipi_v1(mfg, &msg, NULL);
+}
+
+static int mtk_mfg_v1_set_oppidx(struct mtk_mfg *mfg, unsigned int opp_idx)
+{
+	struct mtk_mfg_ipi_msg_v1 msg = {};
+	int ret;
+
+	if (opp_idx >= mfg->num_gpu_opps)
+		return -EINVAL;
+
+	msg.cmd = cpu_to_le32(CMD_V1_COMMIT);
+	msg.target = cpu_to_le32(GF1_TARGET_STACK);
+	msg.u.oppidx = (__force s32 __bitwise)cpu_to_le32(opp_idx);
+
+	ret = mtk_mfg_send_ipi_v1(mfg, &msg, NULL);
+	if (ret)
+		dev_err(&mfg->pdev->dev, "Failed to set OPP %u: %pe\n",
+			opp_idx, ERR_PTR(ret));
+
+	return ret;
+}
+
+static const struct mtk_mfg_variant mtk_mfg_mt6983_variant = {
+	.turbo_below = 0,
+	.eb_always_on = true,
+	/* GPUEB can take seconds to answer an OPP change: the vendor driver waits 10 s */
+	.ipi_timeout_ms = 10000,
+	.reg_freq_gpu = GF1_REG_FREQ_CUR_GPU,
+	.reg_freq_stack = GF1_REG_FREQ_CUR_STK,
+	.reg_shader_present = GF1_REG_SHADER_PRESENT,
+	.init_shared_mem = mtk_mfg_v1_init_shared_mem,
+	.read_opp_tables = mtk_mfg_v1_read_opp_tables,
+	.power_control = mtk_mfg_v1_power_control,
+	.set_oppidx = mtk_mfg_v1_set_oppidx,
+};
+
 static void mtk_mfg_mbox_rx_callback(struct mbox_client *cl, void *mssg)
 {
 	struct mtk_mfg_mbox *mb = container_of(cl, struct mtk_mfg_mbox, cl);
@@ -722,6 +942,16 @@ static void mtk_mfg_detach_dev(struct generic_pm_domain *pd, struct device *dev)
 	dev_pm_opp_remove_all_dynamic(dev);
 }
 
+static int mtk_mfg_commit_opp(struct mtk_mfg *mfg, unsigned int state)
+{
+	int ret;
+
+	ret = mfg->variant->set_oppidx(mfg, state);
+	mfg->committed_opp = ret ? -1 : state;
+
+	return ret;
+}
+
 static int mtk_mfg_set_performance(struct generic_pm_domain *pd,
 				   unsigned int state)
 {
@@ -737,7 +967,7 @@ static int mtk_mfg_set_performance(struct generic_pm_domain *pd,
 	if (mfg->pd.status != GENPD_STATE_ON)
 		return 0;
 
-	return mtk_mfg_set_oppidx(mfg, state);
+	return mtk_mfg_commit_opp(mfg, state);
 }
 
 static int mtk_mfg_power_on(struct generic_pm_domain *pd)
@@ -762,16 +992,24 @@ static int mtk_mfg_power_on(struct generic_pm_domain *pd)
 	if (ret)
 		goto err_disable_clks;
 
-	mfg->ipi_magic = readl(mfg->gpr + GPR_IPI_MAGIC);
+	if (!mfg->variant->eb_always_on)
+		mfg->ipi_magic = readl(mfg->gpr + GPR_IPI_MAGIC);
 
 	ret = mfg->variant->power_control(mfg, true);
 	if (ret)
 		goto err_eb_off;
 
 	/* Don't try to set a OPP in probe before OPPs have been read from EB */
-	if (mfg->gpu_opps) {
+	/*
+	 * An always-on GPUEB keeps its OPP across GPU power cycles, and the
+	 * vendor driver doesn't commit one at power-on: only do it when the
+	 * requested OPP changed while the GPU was off. Sending it on every
+	 * power-on sometimes gets no reply at all, stalling the GPU.
+	 */
+	if (mfg->gpu_opps && !(mfg->variant->eb_always_on &&
+			       mfg->committed_opp == (int)pd->performance_state)) {
 		/* The aforementioned deferred setting of pmdomain's state */
-		ret = mtk_mfg_set_oppidx(mfg, pd->performance_state);
+		ret = mtk_mfg_commit_opp(mfg, pd->performance_state);
 		if (ret)
 			dev_warn(&mfg->pdev->dev, "Failed to set oppidx in %s\n", __func__);
 	}
@@ -962,6 +1200,7 @@ static int mtk_mfg_probe(struct platform_device *pdev)
 	mfg = devm_kzalloc_obj(dev, *mfg);
 	if (!mfg)
 		return -ENOMEM;
+	mfg->committed_opp = -1;
 
 	mfg->pdev = pdev;
 	mfg->variant = data;
@@ -978,7 +1217,7 @@ static int mtk_mfg_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(mfg->rpc),
 				     "Couldn't retrieve RPC MMIO registers\n");
 
-	mfg->clk_eb = devm_clk_get(dev, "eb");
+	mfg->clk_eb = devm_clk_get_optional(dev, "eb");
 	if (IS_ERR(mfg->clk_eb))
 		return dev_err_probe(dev, PTR_ERR(mfg->clk_eb),
 				     "Couldn't get 'eb' clock\n");
@@ -1088,6 +1327,7 @@ static int mtk_mfg_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id mtk_mfg_of_match[] = {
+	{ .compatible = "mediatek,mt6983-gpufreq", .data = &mtk_mfg_mt6983_variant },
 	{ .compatible = "mediatek,mt8196-gpufreq", .data = &mtk_mfg_mt8196_variant },
 	{}
 };

-- 
2.56.1


