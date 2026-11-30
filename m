Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E118C606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 23:00:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4SJfQqBU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2709010F53E;
	Mon, 30 Nov 2026 22:59:57 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010027.outbound.protection.outlook.com
 [40.93.198.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A114B10F534
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 22:59:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ROoY50EjFtIoLLD1925du6l74zy8Yc5jUINfQGsgOQTNyxePTqCWOaxVrYw5uXLnMHvgqmuw51ot3RzzgiNKPbQ80FkwPzWDFnN+w+56Qqbd3khsslstYST9Cm8TLULJQjsJJk/6J2Tgd00EAEndOgErqul96X7qOi0L9ybCk/r02Wj1/cb8vxeEpanRkPymJ2bU0Rn0e7lL3Y/6WtUc4WqO8B+95tKMqiJRffIGx6p7QattKEz+YkuUlMGyOTRi34t1JreRAWnSegUMIh9yNwR6E1/uCJC0xOjQuD3VCEe+z3mWBlt6EgHpDiscsjiZgCPbnNIVaj4Wr5JeanvEsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=i+luUauKywm1IAKqrNMGTGvBJpiv1ea40RB7H+1mBKA=;
 b=W9qd6pYDysIi/tdAE1Dvq5MaZhIX8ja7vWAmcEkFPsFyZ+9tMrN2IpnQ9DDlOEGm+BIxAEq5HuV4M+Ldqa5SD07/yM2Oas+vU36bX3mAemZ3HUrfSYJsR3YbtgSKOp+Y2ftggLY0dJa1DNyIPEr0/lB/GmZntTGuTHJIpsXMhFVj71Iq3DLR3t3303ZyVpIf+5p+oJyNbByZHTazXaCh+3hRaVblB7qocLfBM4uG6fp2DQbJpIRaXoE6v1Hs3HqA8REam02mwoIvj03/e/KVRkfaLTltbyfxjdjPvI9SpYWIOrjK2UzouO4u3ocyBk1Gu3DsnekFUGP+cOiRZ5rmtg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=quicinc.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=i+luUauKywm1IAKqrNMGTGvBJpiv1ea40RB7H+1mBKA=;
 b=4SJfQqBUh3anjf/QraQ7kTAgE/JllpQw4AB4AM6sx60T2tRHZ5bf1BGTY9VPrr0afPrSx+jvQaCqVwwvcoMhC+CO+obTb6GgaXnUUo2v+ojTBN6WcowLk1rKfoeKYu1Wk3yKkrChF3X/5oKBGp28VrYxAt6aTMA8jrqypWbrVvI=
Received: from BN9PR03CA0564.namprd03.prod.outlook.com (2603:10b6:408:138::29)
 by DM4PR12MB7576.namprd12.prod.outlook.com (2603:10b6:8:10c::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 22:59:18 +0000
Received: from MN1PEPF000793FA.namprd05.prod.outlook.com
 (2603:10b6:408:138:cafe::af) by BN9PR03CA0564.outlook.office365.com
 (2603:10b6:408:138::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 22:59:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MN1PEPF000793FA.mail.protection.outlook.com (10.167.249.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 22:59:18 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 16:59:11 -0600
Received: from xsjdavidzha51.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via
 Frontend Transport; Mon, 30 Nov 2026 16:59:10 -0600
From: David Zhang <yidong.zhang@amd.com>
To: <quic_jhugo@quicinc.com>, <karol.wachowski@linux.intel.com>,
 <max.zhen@amd.com>, <lizhi.hou@amd.com>, <ogabbay@kernel.org>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
CC: David Zhang <yidong.zhang@amd.com>, <sonal.santan@amd.com>,
 <mario.limonciello@amd.com>
Subject: [PATCH V2 5/5] accel/amdxdna: Recover hung AIE4 contexts
Date: Mon, 30 Nov 2026 14:59:04 -0800
Message-ID: <20261130225904.1103363-6-yidong.zhang@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130225904.1103363-1-yidong.zhang@amd.com>
References: <yidong.zhang@amd.com>
 <20261130225904.1103363-1-yidong.zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN1PEPF000793FA:EE_|DM4PR12MB7576:EE_
X-MS-Office365-Filtering-Correlation-Id: cd5af8cd-7e33-425e-b194-08df4f359050
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|4143699003|261009223027099003|22082099003|18002099003|261022105027099003|10067099003|11063799006|56012099006|261102123227099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: 9FBr1dTfxX3GWaE4LgLIQQtewEFUO9hCTAzRr6AETiV9ya0Jp/tcPjfMfWYTYKNBzw4gAH/EJXeiJ7Gjns6uNBeKPrJtI6lXLRbQmnyvGW3XnHC3Pqt/PHwczXiLSIinlPFZTF03YlZB/BVnMOVpjOkl+UcBjxHB1fA8BxGiL37Jl1yk/5L5gSYr67KthWEvdFOM+b220BXhm7i+UvF/DWdQAZUlZ2hrpfX1y4+7XNTbZkiL87Y2p04HTuY6jFZ7soAp3GPB2dPmXRwBBGduhGS1uxATl/ZGTbNULwhpSuBvoYD44ZwnjKU8h+X5j1oFEkEc0EX+zsoWoltQODr/+dl1Sy1pJzwSsNyonu1ECnJSZ0ALSV/hOsd22kd2o/LPKyHSaJDoTlyuj4WZifRStnoidVgtjCehkErM9ZRw6abusHfdKhZrEcAgXjfJ6/bvkhx1sYbQm4d49QbGogYShO/whWspgJCENfQ76cy0nq4zx2jtN3MfcbTb0XcXRie/+G2RxxHQGe941wK0LFw7IXF6b2NYMz7YivgzztwA2ZMwV47zBmubNZ8GR5mvySMgnmwc+jn2fQOZmHvgtZdi6HStMVrco8NZj76i7raYWlGamSUEfhdH0QPYTxCDXoxwH/NONfg1WGN0y5DGo+O8gIeeXyMW/YEq0IK3N5d/qVhTZNp6NKnbYtQOu3uiVcjWlWdqsTFzEzoUSgPeAY0PcQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(4143699003)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 8Xrd89bzIbJWOIQ6IsvI2anZCNyzNMb03YRFQMw9Wl9AeA6fs6dwiaVyo53NzBTqmeGMdSDDdX1tvbTS6D2AyAb4Obk6lY+DSLGwQesHUy2TGNuW23YL+069Rs+br+o8nJPoaV30fwANLYMfq1Mgk5UYwLSgBM518OrGhUPuUAZV2y6qqgMoJ84oRwSVvVTo7K8OCuLXM+Vgku6slHDeR2Lzb3/I5n/utr1UvXtbKW4LZslyZ4LTYcosBt3uDkC81iTrUaqzSSZwu1qm4GKW3pbNtBxY8CoSKfFEGTG5oHtOD+jVjCkChtPDygqUlcN+FbR9ICRkKrDkkasHhpNXb4hJsdpLi8QsILbXBO8XDTplNcQu9nUM/VQq/Qx4VtANtn9De9puVmauj2rO6Eb32EzhZOFov+Ti93r2NifGdkBXNR3DlmrihiCy9g8zLyv7
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 22:59:18.2623 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cd5af8cd-7e33-425e-b194-08df4f359050
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MN1PEPF000793FA.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7576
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver checks for a context job hung in firmware, so that the job
does not hang inside firmware. Detect the hang the same way as the
passive TDR detection in AIE2.

Signed-off-by: David Zhang <yidong.zhang@amd.com>
---
 drivers/accel/amdxdna/aie4_ctx.c   | 20 ++++++++---
 drivers/accel/amdxdna/aie4_error.c | 53 ++++++++++++++++++++++++++++--
 drivers/accel/amdxdna/aie4_pci.c   |  2 ++
 drivers/accel/amdxdna/aie4_pci.h   |  6 ++++
 4 files changed, 74 insertions(+), 7 deletions(-)

diff --git a/drivers/accel/amdxdna/aie4_ctx.c b/drivers/accel/amdxdna/aie4_ctx.c
index 9f61fcd6e518..25c801a89488 100644
--- a/drivers/accel/amdxdna/aie4_ctx.c
+++ b/drivers/accel/amdxdna/aie4_ctx.c
@@ -27,7 +27,7 @@
 
 #define CTX_INVALID_ID			(~0U)
 #define CTX_INVALID_DOORBELL		AMDXDNA_INVALID_DOORBELL_OFFSET
-#define AIE4_JOB_TIMEOUT_MS		2000
+#define AIE4_JOB_TIMEOUT_MS		10000
 
 static void job_worker(struct work_struct *work);
 
@@ -960,6 +960,7 @@ static void job_done(struct amdxdna_sched_job *job)
 
 static void job_complete(struct amdxdna_sched_job *job)
 {
+	AIE4_UPDATE_LAST_ACTIVE_TS(job->hwctx->client->xdna->dev_handle);
 	job_done(job);
 }
 
@@ -1090,8 +1091,16 @@ static bool aie4_hwctx_take_fault(struct amdxdna_hwctx *hwctx,
 	return fault;
 }
 
+bool aie4_hwctx_job_hung(struct amdxdna_hwctx *hwctx, u64 seq)
+{
+	unsigned long last = READ_ONCE(hwctx->client->xdna->dev_handle->last_signal_ts);
+
+	return AIE4_HWCTX_CONNECTED(hwctx) && get_read_index(hwctx) <= seq &&
+	       time_after_eq(jiffies, last + msecs_to_jiffies(AIE4_JOB_TIMEOUT_MS));
+}
+
 /*
- * Stop a context whose running job timed out, so the NPU no longer
+ * Reset a context whose running job timed out, so the NPU no longer
  * accesses the job BOs before the worker aborts the jobs and signals
  * their fences. Paths holding dev_lock flush this worker, so do not
  * block on dev_lock; if it is busy, wait for another timeout period.
@@ -1104,9 +1113,9 @@ static void job_timeout(struct amdxdna_hwctx *hwctx, struct amdxdna_sched_job *j
 		return;
 
 	/* The job may have completed or the context disconnected meanwhile. */
-	if (AIE4_HWCTX_CONNECTED(hwctx) && get_read_index(hwctx) <= job->seq) {
+	if (aie4_hwctx_job_hung(hwctx, job->seq)) {
 		XDNA_ERR(xdna, "hwctx %s job %llu timed out", hwctx->name, job->seq);
-		aie4_hwctx_stop(hwctx);
+		aie4_ctx_hung_queue(hwctx, job->seq);
 	}
 	mutex_unlock(&xdna->dev_lock);
 }
@@ -1214,6 +1223,9 @@ void aie4_hwctx_reset(struct amdxdna_hwctx *hwctx,
 		XDNA_ERR(xdna, "Failed to create hwctx %s after reset, ret %d",
 			 hwctx->name, ret);
 
+	/* Give every context a full timeout after the reset. */
+	AIE4_UPDATE_LAST_ACTIVE_TS(xdna->dev_handle);
+
 	mutex_lock(&priv->io_lock);
 	priv->reset_fault = false;
 	WRITE_ONCE(priv->resetting, false);
diff --git a/drivers/accel/amdxdna/aie4_error.c b/drivers/accel/amdxdna/aie4_error.c
index 9ca99af3e2c1..56132fc14d46 100644
--- a/drivers/accel/amdxdna/aie4_error.c
+++ b/drivers/accel/amdxdna/aie4_error.c
@@ -148,7 +148,8 @@ static void aie4_record_async_error(struct amdxdna_dev_hdl *ndev,
 
 /* Reset the context with firmware ID ctx_id that existed at generation gen. */
 static void aie4_reset_hwctx_by_id(struct amdxdna_dev_hdl *ndev, u32 ctx_id,
-				   u64 gen, const struct aie4_async_ctx_error *ctx_err)
+				   u64 gen, bool timeout, u64 seq,
+				   const struct aie4_async_ctx_error *ctx_err)
 {
 	struct amdxdna_dev *xdna = ndev->aie.xdna;
 	bool found = false;
@@ -166,6 +167,11 @@ static void aie4_reset_hwctx_by_id(struct amdxdna_dev_hdl *ndev, u32 ctx_id,
 			    hwctx->priv->gen > gen)
 				continue;
 			found = true;
+			if (timeout && !aie4_hwctx_job_hung(hwctx, seq))
+				break;
+			if (timeout)
+				aie4_record_async_error(ndev, AMDXDNA_ERROR_NUM_KDS_EXEC,
+							0, ctx_id);
 			aie4_hwctx_reset(hwctx, ctx_err);
 			break;
 		}
@@ -230,7 +236,7 @@ static void aie4_async_ctx_error(struct aie4_async_event *e)
 	aie4_record_async_error(ndev, aie4_ctx_error_num(ctx_err->error_type),
 				ctx_status, ctx_id);
 
-	aie4_reset_hwctx_by_id(ndev, ctx_id, e->resp_ctx_gen, ctx_err);
+	aie4_reset_hwctx_by_id(ndev, ctx_id, e->resp_ctx_gen, false, 0, ctx_err);
 }
 
 static void aie4_async_event_report(struct aie4_async_event *e)
@@ -439,7 +445,7 @@ static void aie4_async_note_worker(struct work_struct *work)
 
 	/* There is no report, so record it like a job timeout. */
 	aie4_record_async_error(ndev, AMDXDNA_ERROR_NUM_KDS_EXEC, 0, note->ctx_id);
-	aie4_reset_hwctx_by_id(ndev, note->ctx_id, note->ctx_gen, NULL);
+	aie4_reset_hwctx_by_id(ndev, note->ctx_id, note->ctx_gen, false, 0, NULL);
 
 unlock:
 	mutex_unlock(&xdna->dev_lock);
@@ -511,3 +517,44 @@ int aie4_async_note_cb(void *handle, u32 opcode, void __iomem *data, size_t size
 	queue_work(events->wq, &note->work);
 	return 0;
 }
+
+struct aie4_ctx_hung_work {
+	struct work_struct	work;
+	struct amdxdna_dev_hdl	*ndev;
+	u32			ctx_id;
+	u64			ctx_gen;
+	u64			seq;
+};
+
+static void aie4_ctx_hung_worker(struct work_struct *work)
+{
+	struct aie4_ctx_hung_work *tw = container_of(work, struct aie4_ctx_hung_work, work);
+	struct amdxdna_dev *xdna = tw->ndev->aie.xdna;
+
+	mutex_lock(&xdna->dev_lock);
+	aie4_reset_hwctx_by_id(tw->ndev, tw->ctx_id, tw->ctx_gen, true, tw->seq, NULL);
+	mutex_unlock(&xdna->dev_lock);
+
+	kfree(tw);
+}
+
+void aie4_ctx_hung_queue(struct amdxdna_hwctx *hwctx, u64 seq)
+{
+	struct amdxdna_dev_hdl *ndev = hwctx->client->xdna->dev_handle;
+	struct aie4_ctx_hung_work *tw;
+
+	if (!ndev->async_events)
+		return;
+
+	/* Runs on the fence-signalling path under dev_lock; do not reclaim. */
+	tw = kzalloc_obj(*tw, GFP_NOWAIT);
+	if (!tw)
+		return;
+
+	tw->ndev = ndev;
+	tw->ctx_id = READ_ONCE(hwctx->priv->hw_ctx_id);
+	tw->ctx_gen = READ_ONCE(hwctx->priv->gen);
+	tw->seq = seq;
+	INIT_WORK(&tw->work, aie4_ctx_hung_worker);
+	queue_work(ndev->async_events->wq, &tw->work);
+}
diff --git a/drivers/accel/amdxdna/aie4_pci.c b/drivers/accel/amdxdna/aie4_pci.c
index 78a739573ad3..ebb87afa6afb 100644
--- a/drivers/accel/amdxdna/aie4_pci.c
+++ b/drivers/accel/amdxdna/aie4_pci.c
@@ -499,6 +499,7 @@ static int aie4_vf_hw_start(struct amdxdna_dev_hdl *ndev)
 	if (ret)
 		goto partition_fini;
 
+	AIE4_UPDATE_LAST_ACTIVE_TS(ndev);
 	return 0;
 
 partition_fini:
@@ -551,6 +552,7 @@ static int aie4_classic_hw_start(struct amdxdna_dev_hdl *ndev)
 	if (ret)
 		goto partition_fini;
 
+	AIE4_UPDATE_LAST_ACTIVE_TS(ndev);
 	return 0;
 
 partition_fini:
diff --git a/drivers/accel/amdxdna/aie4_pci.h b/drivers/accel/amdxdna/aie4_pci.h
index 6da2810c3fb4..6d572c6f9ad2 100644
--- a/drivers/accel/amdxdna/aie4_pci.h
+++ b/drivers/accel/amdxdna/aie4_pci.h
@@ -87,6 +87,8 @@ struct amdxdna_hwctx_priv {
 #define AIE4_HWCTX_CONNECTED(hwctx)	(!!READ_ONCE((hwctx)->priv->cert_comp))
 /* Set while a reset runs, and kept if the reset left the context dead. */
 #define AIE4_HWCTX_HAS_RESET(hwctx)	READ_ONCE((hwctx)->priv->has_reset)
+/* Update the time stamp of the last device activity. */
+#define AIE4_UPDATE_LAST_ACTIVE_TS(ndev)	WRITE_ONCE((ndev)->last_signal_ts, jiffies)
 
 struct amdxdna_dev_priv {
 	const char              *npufw_path;
@@ -143,6 +145,8 @@ struct amdxdna_dev_hdl {
 	/* Context switch hysteresis timeout in microseconds. */
 	u32				ctx_switch_hysteresis_us;
 
+	/* jiffies of the last device activity: job completion, start or reset */
+	unsigned long			last_signal_ts;
 	/* Bumped on each firmware context creation, under dev_lock. */
 	u64				ctx_gen;
 	/* Last context error reported by firmware, under dev_lock. */
@@ -161,6 +165,7 @@ int aie4_async_events_alloc(struct amdxdna_dev_hdl *ndev, u32 num_events);
 void aie4_async_events_free(struct amdxdna_dev_hdl *ndev);
 int aie4_async_events_register(struct amdxdna_dev_hdl *ndev, u32 num_events);
 void aie4_async_events_stop(struct amdxdna_dev_hdl *ndev);
+void aie4_ctx_hung_queue(struct amdxdna_hwctx *hwctx, u64 seq);
 int aie4_async_note_cb(void *handle, u32 opcode, void __iomem *data, size_t size);
 
 /* aie4_message.c */
@@ -214,6 +219,7 @@ int aie4_hwctx_config(struct amdxdna_hwctx *hwctx, u32 type, u64 value,
 int aie4_hwctx_sync_debug_bo(struct amdxdna_hwctx *hwctx, u32 debug_bo_hdl);
 void aie4_hwctx_reset(struct amdxdna_hwctx *hwctx,
 		      const struct aie4_async_ctx_error *ctx_err);
+bool aie4_hwctx_job_hung(struct amdxdna_hwctx *hwctx, u64 seq);
 
 /* aie4_pci.c */
 void aie4_hwctx_suspend_all(struct amdxdna_dev_hdl *ndev, int clean_jobs);
-- 
2.34.1

