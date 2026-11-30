Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31126606A325
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 22:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1Gu/3/75
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7E19910F533;
	Mon, 30 Nov 2026 22:59:36 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012046.outbound.protection.outlook.com
 [40.93.195.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3922F10F533
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 22:59:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c+toGISMjDwMMndDNBrHu0DrSmz3+3YoLujypmnHwpK24KFhqUhfS5F2uGLIvXdQv5OxYTFmduh+6bJ/oPbYqmHsGQoPkVpgMmQY/C1eWUxEu+ayujbHM7qvTsowaqA11DTWqc9eBBn8bpWQm3jNwY8dSHteZW+s1K/ehEXy/cgR92+XYyGb/lnOKaCcPmI1URHCaL/RFRELbB5blIdhl6TV1nIbpZM+9s+Pt8h+LcsJzQ7l48HTOx3gRvD2953KQ5dyyUWXOJ0rL2KkPU8ywu8oPDFnFo8g2xa0lIm9rAkchSdmjnJw92bVCXm53V53HnaLk/fNf9sMnr3z3iqeiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hiBL08Paef1eWQ1p1QlHydcnqyW4q8BXn76hkriu1gs=;
 b=QVm1ErzUFmt6yWUT30Ush7f73IKnd/UljnUCXxMHhgEaPKN0zk8x7VfOW53uj7tz17/vKVZH/sURqiebr9HktIPg7e17yVikCuCdlwYthjoMYwIEk9bqjvUyGPoyFtaSOK5xrNevvFnybGxXRkQenmltaHvLt9wr6eY3yZ+TWsAQfJcMNr1SZifWpLkEN7mG5im2RSXXhAl24fJCCHtbeRhErL7hqOEKFW4dPNtFwuL/nwYSyet/fZUSgozvTEXpfx1dXn3QJBVHk/RxoZ4gPlMX/AwkZg+EnVnnlW3kIkMli2kLoL8srPW4copF5mDdEIGo9iLxJDQkDZ3OxF0ijg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=quicinc.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hiBL08Paef1eWQ1p1QlHydcnqyW4q8BXn76hkriu1gs=;
 b=1Gu/3/75BYlTVrvPk6X/QBfb1PVU/Ymr/tecWsQUdqK4U752OryFfUf/izaIN9r3IhkGVz+yMXldulMcFCxymn9tCKkV+rXA978mbL8LF5Q9PhR2e9J4fWEI5HbToOIx1+qYGj0BEfOmWT2qBQb6SvOVwVSLv/TDCkEMGqxdT+c=
Received: from BN9PR03CA0565.namprd03.prod.outlook.com (2603:10b6:408:138::30)
 by DM4PR12MB7743.namprd12.prod.outlook.com (2603:10b6:8:101::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 22:59:17 +0000
Received: from MN1PEPF000793FA.namprd05.prod.outlook.com
 (2603:10b6:408:138:cafe::1b) by BN9PR03CA0565.outlook.office365.com
 (2603:10b6:408:138::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 22:59:17 +0000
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
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 22:59:17 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 16:59:10 -0600
Received: from xsjdavidzha51.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via
 Frontend Transport; Mon, 30 Nov 2026 16:59:09 -0600
From: David Zhang <yidong.zhang@amd.com>
To: <quic_jhugo@quicinc.com>, <karol.wachowski@linux.intel.com>,
 <max.zhen@amd.com>, <lizhi.hou@amd.com>, <ogabbay@kernel.org>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
CC: Nishad Saraf <nishad.saraf@amd.com>, <sonal.santan@amd.com>,
 <mario.limonciello@amd.com>, David Zhang <yidong.zhang@amd.com>
Subject: [PATCH V2 4/5] accel/amdxdna: Handle AIE4 firmware notifications
Date: Mon, 30 Nov 2026 14:59:03 -0800
Message-ID: <20261130225904.1103363-5-yidong.zhang@amd.com>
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
X-MS-TrafficTypeDiagnostic: MN1PEPF000793FA:EE_|DM4PR12MB7743:EE_
X-MS-Office365-Filtering-Correlation-Id: 4a3af09d-2855-4243-3e97-08df4f358fe9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021121427099003|261022105027099003|261009223027099003|22082099003|18002099003|4143699003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info: UaoYUvtKyInDGYRQb4W21DU52VD4H5Dbe/9LGuJ2rlaO+IqlhdkP2pKyugtnWGX2zbK0XkK0h/rp3j0346oZLSau0G31OurY7cz845jTdHnUj0RVZBdxYUsCqsxh7vUohdvPPtppnXt0ytGIz+ddI8z5mY59hE1qSKrbIv+GgDAqj7WDrcr9nQW3DiTJhCcsxQBYMtfxzm9X7IvJh/vBV5UCNBwWn7lHt+krTjBCYsC83J5uK1wA+3nmdsehhMZXexxBoyN1gPDJhpEGbqnFBi3H3stAfiuUUkhsSswlky2IfaQKEM1sS/MH9kg/vM/2pdDdjqqE4AvHgHwQ8R+2Y7jkvRVYCJa+K+6x00G6hjkbqDx0IBtHBfsoP5EUdFqJk7mvBHOKZLQHKjDFCvaB61lpuWilgX6b7YgiURp0qy5Zw2DRcxzOLyoaVJqqUpa0Y/Y8sNkFqg8EzEza4/76psMcU54Ckfwpe6jjkzo+OY6q4ruGWQEv+lIhL9qanqvFWJJ6AMr2stY/ERxbrIVr6+ShyYsdd6AHBvMpQ18ma20WV8e/K0oThREmSexgoDM7Mhtbx5ywtcu2skbxN/VujueELWzT+9bTQk66O8zEwKAMvc4L60xxvXWnQUt3EcBu5zVFIPxw9t9sy2cuc36JqLCa1W229wYv8Bdn+bMEiZYKd0TCXaL7ceTVpzP443KWU2jzAHcWQL+NbZkj3gykYg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022105027099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: CwT8CE4W4zbDGlO1738kuHmz6FA4lzIVIoeTSc7DKNEe4ivxd5cGBHT3e6h2I+JdjCKPKkClvN0qub2KwD5xCcjmWRm//U0/dm1BJ5z57/dReVqFpGJ9JOIpkRQVK0cC3AcKMeplYWCYWyBQXQEM++4EVMtbAH9oiiUWbZuTFFgASV61+emRfffafIRj6z3qD2gvlOU1Ho67lkqW6adxyTDTxgFm2kY3WJ9Qk09Hz2PvG77JRpgQfaXbGPdPUMYaGjhsFrXj4L3k2BCSAmogL20pDbieYkLoRyauW4zmjrylTjytTpCgBCLNrXyK/bBOlIH+MqZe77HKld3uw0FCwwFXVBcYm56UbkqKw8Z2p4QPFaG2WffmWdydd2iwVWzLAOCeB1LnGgeA4gYy3tNBOP3lfCW6vi+wskcsWxkVfLr044ZTHHIfwAIPngtE0OW7
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 22:59:17.5843 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4a3af09d-2855-4243-3e97-08df4f358fe9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MN1PEPF000793FA.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7743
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

From: Nishad Saraf <nishad.saraf@amd.com>

Firmware sends notifications, such as context errors, as messages with
ID 0. Add an optional mailbox handler for ID 0 messages, and use it on
the AIE4 management channel to reset the context on a context error.

Signed-off-by: Nishad Saraf <nishad.saraf@amd.com>
Signed-off-by: David Zhang <yidong.zhang@amd.com>
---
 drivers/accel/amdxdna/aie4_error.c      | 104 ++++++++++++++++++++++++
 drivers/accel/amdxdna/aie4_msg_priv.h   |  31 +++++++
 drivers/accel/amdxdna/aie4_pci.c        |   2 +
 drivers/accel/amdxdna/aie4_pci.h        |   1 +
 drivers/accel/amdxdna/amdxdna_mailbox.c |  18 ++++
 drivers/accel/amdxdna/amdxdna_mailbox.h |  17 ++++
 6 files changed, 173 insertions(+)

diff --git a/drivers/accel/amdxdna/aie4_error.c b/drivers/accel/amdxdna/aie4_error.c
index a56bf5891bf1..9ca99af3e2c1 100644
--- a/drivers/accel/amdxdna/aie4_error.c
+++ b/drivers/accel/amdxdna/aie4_error.c
@@ -407,3 +407,107 @@ void aie4_async_events_stop(struct amdxdna_dev_hdl *ndev)
 	if (events)
 		WRITE_ONCE(events->gen, events->gen + 1);
 }
+
+/*
+ * struct aie4_async_note - context error notification from firmware
+ * @work: worker that resets the context
+ * @ndev: device handle
+ * @events: pool owning the workqueue
+ * @gen: @events gen when the notification arrived
+ * @ctx_gen: device context generation when the notification arrived
+ * @ctx_id: firmware context ID
+ */
+struct aie4_async_note {
+	struct work_struct		work;
+	struct amdxdna_dev_hdl		*ndev;
+	struct aie4_async_events	*events;
+	u32				gen;
+	u64				ctx_gen;
+	u32				ctx_id;
+};
+
+static void aie4_async_note_worker(struct work_struct *work)
+{
+	struct aie4_async_note *note = container_of(work, struct aie4_async_note, work);
+	struct amdxdna_dev_hdl *ndev = note->ndev;
+	struct amdxdna_dev *xdna = ndev->aie.xdna;
+
+	mutex_lock(&xdna->dev_lock);
+	/* Skip a notification left over from a previous channel. */
+	if (note->gen != note->events->gen)
+		goto unlock;
+
+	/* There is no report, so record it like a job timeout. */
+	aie4_record_async_error(ndev, AMDXDNA_ERROR_NUM_KDS_EXEC, 0, note->ctx_id);
+	aie4_reset_hwctx_by_id(ndev, note->ctx_id, note->ctx_gen, NULL);
+
+unlock:
+	mutex_unlock(&xdna->dev_lock);
+	kfree(note);
+}
+
+/*
+ * Called from the mailbox receive worker for each message firmware sends on
+ * its own, so defer the context reset to the async event workqueue.
+ */
+int aie4_async_note_cb(void *handle, u32 opcode, void __iomem *data, size_t size)
+{
+	struct amdxdna_dev_hdl *ndev = handle;
+	struct aie4_async_events *events = ndev->async_events;
+	struct amdxdna_dev *xdna = ndev->aie.xdna;
+	struct aie4_async_note *note;
+	u32 event_id, type, ctx_id;
+
+	if (opcode != AIE4_MSG_OP_ASYNC_EVENT_NOTE ||
+	    size < sizeof(struct aie4_msg_async_note))
+		return -EINVAL;
+
+	event_id = readl(data + offsetof(struct aie4_msg_async_note, event_id));
+	switch (event_id) {
+	case AIE4_ASYNC_NOTE_CONTEXT_ERROR:
+		ctx_id = readl(data + offsetof(struct aie4_msg_async_note,
+					       context_error.ctx_id));
+		XDNA_ERR(xdna, "Firmware reported context %u error", ctx_id);
+		break;
+	case AIE4_ASYNC_NOTE_REPORT_DROPPED:
+		type = readl(data + offsetof(struct aie4_msg_async_note,
+					     report_dropped.async_event_type));
+		ctx_id = readl(data + offsetof(struct aie4_msg_async_note,
+					       report_dropped.ctx_id));
+		/* An AIE error also sends CONTEXT_ERROR; reset only for this one. */
+		if (type != AIE4_ASYNC_EVENT_TYPE_CTX_ERROR) {
+			XDNA_ERR(xdna, "Firmware had no async event buffer, type %u context %u",
+				 type, ctx_id);
+			return 0;
+		}
+		XDNA_ERR(xdna,
+			 "TDR or uC error on context %u without a report",
+			 ctx_id);
+		break;
+	case AIE4_ASYNC_NOTE_POWER_ERROR:
+		XDNA_ERR(xdna, "Firmware reported a power sequencing error");
+		return 0;
+	default:
+		XDNA_DBG(xdna, "Firmware notification %u ignored", event_id);
+		return 0;
+	}
+
+	/* The PF runs no contexts. */
+	if (!events)
+		return 0;
+
+	/* Called from the mailbox receive worker, which must not block. */
+	note = kzalloc_obj(*note, GFP_NOWAIT);
+	if (!note)
+		return -ENOMEM;
+
+	note->ndev = ndev;
+	note->events = events;
+	note->gen = READ_ONCE(events->gen);
+	/* Contexts created after this notification are not the one it reports. */
+	note->ctx_gen = READ_ONCE(ndev->ctx_gen);
+	note->ctx_id = ctx_id;
+	INIT_WORK(&note->work, aie4_async_note_worker);
+	queue_work(events->wq, &note->work);
+	return 0;
+}
diff --git a/drivers/accel/amdxdna/aie4_msg_priv.h b/drivers/accel/amdxdna/aie4_msg_priv.h
index f8c94cf316fd..7a0f89150bff 100644
--- a/drivers/accel/amdxdna/aie4_msg_priv.h
+++ b/drivers/accel/amdxdna/aie4_msg_priv.h
@@ -16,6 +16,8 @@ enum aie4_msg_opcode {
 	AIE4_MSG_OP_ASYNC_EVENT_REPORT               = 0x10004,
 	AIE4_MSG_OP_SET_RUNTIME_CONFIG               = 0x10007,
 	AIE4_MSG_OP_QUERY_CERT_FIRMWARE_VERSION      = 0x1000F,
+	/* Sent by firmware with message ID 0; no response is expected. */
+	AIE4_MSG_OP_ASYNC_EVENT_NOTE                 = 0x10012,
 
 	AIE4_MSG_OP_CREATE_VFS                       = 0x20001,
 	AIE4_MSG_OP_DESTROY_VFS                      = 0x20002,
@@ -402,4 +404,33 @@ struct aie4_async_ctx_error {
 	struct aie4_msg_app_health_report app_health_report;
 };
 
+/* Events reported with AIE4_MSG_OP_ASYNC_EVENT_NOTE. */
+enum aie4_msg_async_note_id {
+	AIE4_ASYNC_NOTE_FW_LOG_WATERMARK,
+	AIE4_ASYNC_NOTE_FW_TRACE_WATERMARK,
+	AIE4_ASYNC_NOTE_DEBUG_MODE_ACTIVATED,
+	AIE4_ASYNC_NOTE_CONTEXT_ERROR,
+	AIE4_ASYNC_NOTE_REPORT_DROPPED,
+	AIE4_ASYNC_NOTE_POWER_ERROR,
+};
+
+/*
+ * AIE4_MSG_OP_ASYNC_EVENT_NOTE: an event small enough to fit in the message.
+ * @event_id selects the union member.
+ */
+struct aie4_msg_async_note {
+	__u32 event_id;
+	union {
+		__u32 reserved[4];
+		struct {
+			__u32 ctx_id;
+		} context_error;
+		/* A report that firmware had no async event buffer for. */
+		struct {
+			__u32 async_event_type;
+			__u32 ctx_id;
+		} report_dropped;
+	};
+} __packed;
+
 #endif /* _AIE4_MSG_PRIV_H_ */
diff --git a/drivers/accel/amdxdna/aie4_pci.c b/drivers/accel/amdxdna/aie4_pci.c
index a45c6bb21aaf..78a739573ad3 100644
--- a/drivers/accel/amdxdna/aie4_pci.c
+++ b/drivers/accel/amdxdna/aie4_pci.c
@@ -250,6 +250,7 @@ static int aie4_mailbox_start(struct amdxdna_dev *xdna,
 		XDNA_ERR(xdna, "failed to alloc mailbox channel");
 		return -ENODEV;
 	}
+	xdna_mailbox_set_async_cb(ndev->aie.mgmt_chann, ndev, aie4_async_note_cb);
 
 	mgmt_mb_irq = pci_irq_vector(pdev, ndev->aie.mgmt_chan_idx);
 	if (mgmt_mb_irq < 0) {
@@ -491,6 +492,7 @@ static int aie4_vf_hw_start(struct amdxdna_dev_hdl *ndev)
 	/*
 	 * A VF registers no async event buffers, so firmware keeps none of
 	 * its memory across a VF reset or driver reload.
+	 * Firmware reports VF context errors with notifications instead.
 	 */
 
 	ret = aie4_restore_power_mode(ndev);
diff --git a/drivers/accel/amdxdna/aie4_pci.h b/drivers/accel/amdxdna/aie4_pci.h
index b24865c9ebc8..6da2810c3fb4 100644
--- a/drivers/accel/amdxdna/aie4_pci.h
+++ b/drivers/accel/amdxdna/aie4_pci.h
@@ -161,6 +161,7 @@ int aie4_async_events_alloc(struct amdxdna_dev_hdl *ndev, u32 num_events);
 void aie4_async_events_free(struct amdxdna_dev_hdl *ndev);
 int aie4_async_events_register(struct amdxdna_dev_hdl *ndev, u32 num_events);
 void aie4_async_events_stop(struct amdxdna_dev_hdl *ndev);
+int aie4_async_note_cb(void *handle, u32 opcode, void __iomem *data, size_t size);
 
 /* aie4_message.c */
 int aie4_query_aie_metadata(struct amdxdna_dev_hdl *ndev,
diff --git a/drivers/accel/amdxdna/amdxdna_mailbox.c b/drivers/accel/amdxdna/amdxdna_mailbox.c
index 967f6f1eb764..2d6cce06ecf6 100644
--- a/drivers/accel/amdxdna/amdxdna_mailbox.c
+++ b/drivers/accel/amdxdna/amdxdna_mailbox.c
@@ -66,6 +66,8 @@ struct mailbox_channel {
 	struct work_struct		rx_work;
 	u32				i2x_head;
 	bool				bad_state;
+	void				*async_handle;
+	xdna_mailbox_async_cb_t		async_cb;
 
 	/* Pre-allocated message buffer pool */
 	void				*msg_buf;
@@ -302,6 +304,15 @@ mailbox_get_resp(struct mailbox_channel *mb_chann, struct xdna_msg_header *heade
 	u32 slot;
 
 	msg_id = header->id;
+	if (!msg_id && mb_chann->async_cb) {
+		ret = mb_chann->async_cb(mb_chann->async_handle, header->opcode,
+					 data, header->total_size);
+		if (ret)
+			MB_ERR(mb_chann, "Async handler for opcode 0x%x ret %d",
+			       header->opcode, ret);
+		return 0;
+	}
+
 	if (!mailbox_validate_msgid(msg_id)) {
 		MB_ERR(mb_chann, "Bad message ID 0x%x", msg_id);
 		return -EINVAL;
@@ -549,6 +560,13 @@ struct mailbox_channel *xdna_mailbox_alloc_channel(struct mailbox *mb)
 	return NULL;
 }
 
+void xdna_mailbox_set_async_cb(struct mailbox_channel *mb_chann, void *async_handle,
+			       xdna_mailbox_async_cb_t async_cb)
+{
+	mb_chann->async_handle = async_handle;
+	mb_chann->async_cb = async_cb;
+}
+
 void xdna_mailbox_free_channel(struct mailbox_channel *mb_chann)
 {
 	if (!mb_chann)
diff --git a/drivers/accel/amdxdna/amdxdna_mailbox.h b/drivers/accel/amdxdna/amdxdna_mailbox.h
index 7f4a40b4230b..cf06bc8c6c09 100644
--- a/drivers/accel/amdxdna/amdxdna_mailbox.h
+++ b/drivers/accel/amdxdna/amdxdna_mailbox.h
@@ -9,6 +9,10 @@
 struct mailbox;
 struct mailbox_channel;
 
+/* Handler for a message firmware sends on its own, with message ID 0. */
+typedef int (*xdna_mailbox_async_cb_t)(void *handle, u32 opcode,
+				       void __iomem *data, size_t size);
+
 /*
  * xdna_mailbox_msg - message struct
  *
@@ -102,6 +106,19 @@ xdna_mailbox_start_channel(struct mailbox_channel *mb_chann,
 			   u32 xdna_mailbox_intr_reg,
 			   int mb_irq, u32 n_msg);
 
+/*
+ * xdna_mailbox_set_async_cb() -- set the handler for firmware notifications
+ *
+ * @mb_chann: the handle return from xdna_mailbox_alloc_channel()
+ * @async_handle: handle passed to @async_cb
+ * @async_cb: called from the receive worker for each message with ID 0;
+ *            must not block. Its return value is only logged.
+ *
+ * Call before xdna_mailbox_start_channel().
+ */
+void xdna_mailbox_set_async_cb(struct mailbox_channel *mb_chann, void *async_handle,
+			       xdna_mailbox_async_cb_t async_cb);
+
 /*
  * xdna_mailbox_free_channel() -- free mailbox channel
  *
-- 
2.34.1

