Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 500DE606A32C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 01:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jHyVh50k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 547A110ED16;
	Mon, 30 Nov 2026 01:41:09 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010057.outbound.protection.outlook.com
 [52.101.193.57])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E4BA110ED16
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 01:40:58 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z67/cORzY5PzYWa6ei8HxRQamBtuf4LaQCyoW6WSCmhpbveDleEKDlF42QwU1eRa670oRfJN/YH+MFSa8/B5GEDcJJ2yS7rhvN+HoxTjuNjsdMVulRByizeGmOU/vs3HGrO/npBxEvps3mhZcef0JubQamZdFbdLryvjCrv/1OQqbLkDbbq6D0zTHw75BhxeVD7s9Zuy/F4POwXn2uThG7eUQL++NWckYb+MQs29W+E40mAWOoxGye8D7gboYR3MAjbwY1H9eWPxpn6xfWUqNlrVolvMk/S+YTAbvfSZzcoMGOp5/almpV0M3Or//BAQZxV81qAaMemt5eZIBx7lgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uyr3VYLliqG/Svrw8eMdyHLy9X7lvfB3ugDt34M5n9Y=;
 b=p7Bqp4cuL4GKhLuvG/HEAEOOwjpd6ZNCmtQPg149mA6M3ta5sUk0y2vVFkSO1CeuSLf3XFkKFcoib12gcnpW64GkhsrHCihAqrK4jOb9J4tIvGPaXCOOZfB4So/OO/TVgIUkZMw6xrxL83QysFM1IOdDJ9zj2klOfEhfSw+t8dV8enLLRjp9FRDRKml66bOpzJuUl+FAhdRziG3NBm6WWq3kSiMM1hRitBYdSw1ITIOFNJpejxk9DwscLZPdmYI6EESA1qH73nZYdOHNVUh7uk+W4IuOCl2SU1Cee8ekYHEtEUUkEyhJXqH1GUrNSd7nbDKM/sd1PrZ+YUZkbLaj/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=quicinc.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uyr3VYLliqG/Svrw8eMdyHLy9X7lvfB3ugDt34M5n9Y=;
 b=jHyVh50k5CEhhXBssjX58oHqSghgOk92CoI2NiPdDQt/U0hUQH6+eKIr7L0xY8xZQKQ025aMbuvbt9cQupn2BNaTi0hazbefNdVthRD5a/kht7gUscNRYDm8U6WpWgrbzssPeIrmFt3i5vNwH7f5Txv0jovJ3N8asxUkcAibKdA=
Received: from CYXPR03CA0002.namprd03.prod.outlook.com (2603:10b6:930:d0::8)
 by SA1PR12MB7317.namprd12.prod.outlook.com (2603:10b6:806:2ba::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 01:40:52 +0000
Received: from MWH0EPF000DD311.namprd05.prod.outlook.com
 (2603:10b6:930:d0:cafe::6a) by CYXPR03CA0002.outlook.office365.com
 (2603:10b6:930:d0::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 01:40:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MWH0EPF000DD311.mail.protection.outlook.com (10.167.249.9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 01:40:52 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 19:40:51 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 19:40:51 -0600
Received: from xsjdavidzha51.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via
 Frontend Transport; Sun, 29 Nov 2026 19:40:50 -0600
From: David Zhang <yidong.zhang@amd.com>
To: <quic_jhugo@quicinc.com>, <karol.wachowski@linux.intel.com>,
 <max.zhen@amd.com>, <lizhi.hou@amd.com>, <ogabbay@kernel.org>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
CC: David Zhang <yidong.zhang@amd.com>, <sonal.santan@amd.com>,
 <mario.limonciello@amd.com>
Subject: [PATCH V1 4/4] accel/amdxdna: Recover hung AIE4 contexts
Date: Sun, 29 Nov 2026 17:40:38 -0800
Message-ID: <20261130014038.712239-5-yidong.zhang@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130014038.712239-1-yidong.zhang@amd.com>
References: <yidong.zhang@amd.com>
 <20261130014038.712239-1-yidong.zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD311:EE_|SA1PR12MB7317:EE_
X-MS-Office365-Filtering-Correlation-Id: e8c291f1-9797-4ccc-2a17-08df4e82f7e7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|4143699003|18002099003|22082099003|10067099003|11063799006|56012099006|261102123227099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: 5NXWWKKgEJgRE/F0iaGg4UOXcTtt5ZnTRMhm50bke5pwPpRc+I3Fks8tgAA7YRErzzlF48faWsL95ea2xcfSWTMCiIDd4OAroAlbac7BcTIdSbxh0IsnmR9BLewUnzAAq22CaHFFwnEDVTnKJLvlWCKSRSi7R4SMC6wwdyZVxzdCZGSPpu/aWVI71LLZEQwBYLl37EZ414E5haKtHRRbggYHU9Gtw6OuYWDXoge6obB+Ks5LVgAkQ7b69ru3Cw+/5uC0Y3bMmmBFEAHIDcc2OpZbKgFw7MOgjpKt+XHxE/dQhspcsJw9sFP9Ug1b5R6xK74/4F6UgLTOwjCfjcq62dJ9r/vy48ePAm+dQIW5ZF1duHlGj5739kj45drT09Ksxm5iNilVoVxmzRTYZqyDLJWuH7mX36JlhDaxYBvci+8QggXyogOIvinvCPbb4GYVIygL3hAlY1ZfETTrGg/xNftjr1bRi3vZoGsj05N5bc7AMccWBrBSjyf/vRINsu9J2CAhfIovQQ2UeearXkv+Ueykj5e2qJAtEjvxcEVV1NwzFQ9cfYJFwfY938iTEUeaskDPOyU00nzItoXfgrY2iFdwlcEk/dTBS4Q5QtmHfENd+Hkb1jz7AZhgVc9Q1Gx+20esNAyuMB4Pz01hMhPA47HTzBccM2YU4JIBzqmN+OTOJWaOoprrRi+5upIAVckQw7/mMbmoL1Tq81UZESFFkA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(4143699003)(18002099003)(22082099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: gWFLyAhPkYbrJ7yow3I77esCPRoIwFz+YDNt9C/ApATw+si6I0YgRl52gYDuYGVzDwN6PmqAkfwg6tZmgfvankyhIkg2B2kv6VE4bGPS03XsJMyuY8xbRxvWdFLeOnVrU6JIUTXJf7w3soMpyoxDEbrpwm6qRmrO5B4KK8a96LGCjmomy6enBBA4CxVvFkX1hQwvXmGScK+UOQ/weIiKXf5s51gTu1iL8mrWaUA9d+IJzkFTLTNAh8HURG4ivHzvPcbVKTl8gSGzwKs0TAcOwg2eEMTSiO1zA7YtMP1sApzGHw80cPBrv6NnlrUIsJkckYVcnq/8hRjiW6YZM0pWWRT0GB7iX12un8deZ5ep3z6uRcSNH4w0FzDK6eMU0VdzlXu45xUwRjnfttBulkUzJdUSHvE7rowRbfVueV2AIWTqMh+NjOvck2PeSjAyFf06
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 01:40:52.0372 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e8c291f1-9797-4ccc-2a17-08df4e82f7e7
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000DD311.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7317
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
 drivers/accel/amdxdna/aie4_ctx.c   | 20 +++++++++---
 drivers/accel/amdxdna/aie4_error.c | 52 ++++++++++++++++++++++++++++--
 drivers/accel/amdxdna/aie4_pci.c   |  2 ++
 drivers/accel/amdxdna/aie4_pci.h   |  6 ++++
 4 files changed, 73 insertions(+), 7 deletions(-)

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
index 09ab6a17e978..8ee59d87e85f 100644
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
@@ -510,3 +516,43 @@ int aie4_async_note_cb(void *handle, u32 opcode, void __iomem *data, size_t size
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
+	tw = kzalloc_obj(*tw);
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

