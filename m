Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3E1E606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:54:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nK94ckGh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3EB0710E3D5;
	Tue, 22 Dec 2026 00:54:47 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010008.outbound.protection.outlook.com [52.101.56.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 754BD10E3D5
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 00:54:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PwoorGOQXGHVZWxnHXZBMTtX7rYafeACm6VtWSf3Mffym5Wdh8vuur4+qmRHaJ/JvxeQDSZdbJqTxgP/ZPtmfp1J248AGglt2tBgD99J1iZqV6D+vmD2kH8HZWWLueT/cZQAZlB1MpURutdwfGQoma6dX0uyC4kb26I5HCDBhtutKowXWcxKVu5VwU/oVbOZXZEuF1txtDTrYM2O6cYKtAl/mZwnZPIN7o3fZ272VZbHArEULYh2D3SHieOyxKLYCn1+DJ+wBsE/bxrA1lbbbIO58v1noh/1UW+Yjt9oS3S0rD4OwqymxNizq1btgDhlR7Cm8wFPjqQClREo4MVb6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UXPAwUYET7HXdfm9DdWa0qO920dOenSd+76FV6qY0f4=;
 b=ZhAyrrvJFfrXRoDvvOuoaYN8Bx9YT7cf5+Zcy/g/vuK9yXsNio0GQ2CVY3z8gU+Cq3L/mSuIwNSGSC0P59G6ls39irUl2tJ8U6mlvkVq3HL217+PPOaoE9+6qsUm2hQv2VmxvaQWVL0DcxzWzwXVc2NJHkUpq+CWBHXVnGeAqgEmuhAD/jzbb4oGaoUo8mxIIu9W9PT8hISAZKgULZXiBRLIJghjbJ5WPcMF95rRXA4ag2BZtCj8L9yi/6Kx4DnuGCvgF/Sk0sx519yTHP1TW4+VoutlV03ISgQucCI4o9pxBU4EYs0AMVI07djm3TP8yZNfv6DUU0msTPYygvmXKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=quicinc.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UXPAwUYET7HXdfm9DdWa0qO920dOenSd+76FV6qY0f4=;
 b=nK94ckGhd2qYFJ34vRmEFf8KItCo8vKJQGsv2Dk0M/lGx2b2/DY/fRKFr3t3a0ZApDhDT8viiAiASZfpgKEViirVCD4HZJ6wYDBiaCEmSCTu9GRm+kWZjpqpoeq8Ka5NzcUOCMgS8xcb+Qv+F+kIPA0MmufeqS6ux/EhEohO56M=
Received: from BN9PR03CA0545.namprd03.prod.outlook.com (2603:10b6:408:138::10)
 by DS0PR12MB503760.namprd12.prod.outlook.com (2603:10b6:8:4ec::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 00:54:35 +0000
Received: from BN6PEPF00000076.namprd03.prod.outlook.com
 (2603:10b6:408:138:cafe::14) by BN9PR03CA0545.outlook.office365.com
 (2603:10b6:408:138::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 22 Dec 2026 00:54:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN6PEPF00000076.mail.protection.outlook.com (10.167.248.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 22 Dec 2026 00:54:35 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 18:54:32 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 16:54:32 -0800
Received: from xsjdavidzha51.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via
 Frontend Transport; Mon, 21 Dec 2026 18:54:31 -0600
From: David Zhang <yidong.zhang@amd.com>
To: <quic_jhugo@quicinc.com>, <karol.wachowski@linux.intel.com>,
 <max.zhen@amd.com>, <lizhi.hou@amd.com>, <ogabbay@kernel.org>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
CC: Nishad Saraf <nishad.saraf@amd.com>, <sonal.santan@amd.com>,
 <mario.limonciello@amd.com>, <soham.donwalkar@amd.com>, David Zhang
 <yidong.zhang@amd.com>
Subject: [PATCH v2] accel/amdxdna: Use correct dpm_clk_tbl layout on AIE4
Date: Mon, 21 Dec 2026 16:54:21 -0800
Message-ID: <20261222005430.83754-1-yidong.zhang@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <yidong.zhang@amd.com>
References: <yidong.zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN6PEPF00000076:EE_|DS0PR12MB503760:EE_
X-MS-Office365-Filtering-Correlation-Id: 3f495f29-1c09-41d1-b055-08df5fc625cf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|22082099003|18002099003|10067099003|260925022911599003|260925021311599003|260925021911599003|261021123027099003|261021121427099003|261009223027099003|261022105027099003|261028144727099003|261102123227099003|261026121527099003|261026140227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: DwffYCwVHUGApnPqWMuFcZp7/H6Ly+rXDjUL0Ol6pGvtKZ9IETqHAMo2TOGr1R6czHOPR6ndhiXzxWnlRn1gZzjX3yrvgPPHQXhsMhpjz72Hp6Oke7h+X4mTDuah5uZ+6Fs7eg00XkNfIggPTXu9n4PhpC3koujE0YhvAfIaxXISd4uKeVJllZRqm5U7FtkH0m25lBG/IKVW5nkVPzP556V4aHiT2nw+4OZZTyyMXuNBUfrxNT9uVFTIL0zopg910b15jCzxCS4OzEbC5KgRBhgjPxlL/2Z3NJ0CGIL+KbDJBtG5EYOLYta1o1RzxtTjX9v0TWNc5Ek70i68BAm0KCikydqDauBev70Gdql8h+L0+ZjFfTxufNospa8V1YohK0kZFSyyPX2XUZuX6MYST85oFond11GOCldy0nnIyWpsx1z6HUJqrHYq81bq1yqQg9G1JxNFmWe8oRXKbaIAIhf7sgZq6pjUmAIjbffnIi5EQaT/duHpRoT3ZcvEmQ0pZag+ck5RYAzlE0GlLsPSV9sZyqdOlX1wtxC6wuUGJRYFbutCuLA9I7rBH0NT/BFS8WRppUbJ1RxdQ4WTJJyNDWU78TpSMznHCIZLjt+licFlKRdcf5+AS+9WsWdmow20AXTStVefVS4QijUVH0wpEZVnbSW6NzQChnhGaefa8LP64aX12ZNBrncnNd1MqWSfuXd8Lf07xzGW2K25o6JVKg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(18002099003)(10067099003)(260925022911599003)(260925021311599003)(260925021911599003)(261021123027099003)(261021121427099003)(261009223027099003)(261022105027099003)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: s4zc8KEiX6t3AYY6t/eby/QJ/zkeLmJZp1Y0aG5AmU3xdbNs/qBji9kyx2ok1FKs3+z0HKAD+VwDIptDWDHoCukjKd68spG6fk1m5aG1HexQgrS6k+AGob8CqjeEvjD6jFOm/UV6BrWgbAtMu8frTn4VuZ7THsWFsJTGkcoEEvJrTnPX1yKR8ySb/VY28YRjsc+daLqqjd3CX966YwzvfAN5TVzdB2vF+XVaOCnJYrs7cunv24nOImGUHrDQ/cyECxT9dqurxv+uRHLKEq7DcKOR7kD451HCE5qE8GCGhayUdJxc6dUmcS1t4k9ndVYgTKWLY3PuSHr43zrRj4IfiXp+ykHkGf+SjCcc6L/u7WWtn+gUVyKzwTvTnRC/jvitFB66c4vkpTjnwSQEjyn0hPKwf65qBqYhpV3s2am9aO9kCF1nKynbVO0pTJgtxXai
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 00:54:35.1999 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f495f29-1c09-41d1-b055-08df5fc625cf
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN6PEPF00000076.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB503760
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Nishad Saraf <nishad.saraf@amd.com>

Use dpm_clk_tbl[] on AIE4 as on AIE2:

          .hclk        .npuclk
  AIE2    AIE clock    MP-NPU clock
  AIE4    AIE clock    MP-NPU clock

Fixes: 0cd98e7c8fa0 ("accel/amdxdna: Add clock, DPM frequency, and resource info queries for AIE4")
Signed-off-by: Nishad Saraf <nishad.saraf@amd.com>
Signed-off-by: David Zhang <yidong.zhang@amd.com>
---
v2:
- Drop the clock name rename in aie4_query_clock_metadata(); keep the
  userspace-visible names consistent with AIE2 and the UAPI doc.

 drivers/accel/amdxdna/aie4_message.c |  4 ++--
 drivers/accel/amdxdna/aie4_pci.c     |  2 +-
 drivers/accel/amdxdna/npu3_regs.c    | 18 +++++++++---------
 3 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/accel/amdxdna/aie4_message.c b/drivers/accel/amdxdna/aie4_message.c
index cb3135789398..1cecd8a7b6f3 100644
--- a/drivers/accel/amdxdna/aie4_message.c
+++ b/drivers/accel/amdxdna/aie4_message.c
@@ -213,10 +213,10 @@ int aie4_init_dpm_freq_table(struct amdxdna_dev_hdl *ndev)
 
 	memset(ndev->dpm_clk_tbl, 0, sizeof(ndev->dpm_clk_tbl));
 	for (i = 0; i < aie_levels; i++)
-		ndev->dpm_clk_tbl[i].npuclk = resp.aieclk_table.values[i];
+		ndev->dpm_clk_tbl[i].hclk = resp.aieclk_table.values[i];
 
 	for (i = 0; i < npu_levels; i++)
-		ndev->dpm_clk_tbl[i].hclk = resp.npuhclk_table.values[i];
+		ndev->dpm_clk_tbl[i].npuclk = resp.npuhclk_table.values[i];
 
 	ndev->max_aieclk_level = aie_levels - 1;
 	ndev->max_npuhclk_level = npu_levels - 1;
diff --git a/drivers/accel/amdxdna/aie4_pci.c b/drivers/accel/amdxdna/aie4_pci.c
index 3222cc8b9255..571d2ba5f0f5 100644
--- a/drivers/accel/amdxdna/aie4_pci.c
+++ b/drivers/accel/amdxdna/aie4_pci.c
@@ -914,7 +914,7 @@ static int aie4_query_resource_info(struct amdxdna_client *client,
 	ndev = xdna->dev_handle;
 
 	aie_update_counters(ndev);
-	res_info.npu_clk_max = ndev->dpm_clk_tbl[ndev->max_npuhclk_level].hclk;
+	res_info.npu_clk_max = ndev->dpm_clk_tbl[ndev->max_aieclk_level].hclk;
 	res_info.npu_tops_max = ndev->aie.max_tops;
 	res_info.npu_tops_curr = ndev->aie.curr_tops;
 	/* Context accounting is populated in later patches in the series. */
diff --git a/drivers/accel/amdxdna/npu3_regs.c b/drivers/accel/amdxdna/npu3_regs.c
index 4d38aeaea6d0..0cae94b25db8 100644
--- a/drivers/accel/amdxdna/npu3_regs.c
+++ b/drivers/accel/amdxdna/npu3_regs.c
@@ -51,9 +51,9 @@ static const struct amdxdna_fw_feature_tbl npu3_cert_feature_table[] = {
 
 static const struct dpm_clk_freq npu3_dpm_clk_table[] = {
 	{  400,  400 },
-	{  960,  576 },
-	{ 1108,  576 },
-	{ 1200,  847 },
+	{  576,  960 },
+	{  576, 1108 },
+	{  847, 1200 },
 	{ 1200, 1200 },
 	{ 1200, 1200 },
 	{ 1200, 1200 },
@@ -75,9 +75,9 @@ static int npu3_set_dpm(struct aie_device *aie, u32 dpm_level)
 	aie_lvl = min(dpm_level, ndev->max_aieclk_level);
 	npu_lvl = min(dpm_level, ndev->max_npuhclk_level);
 
-	aie->npuclk_freq = ndev->dpm_clk_tbl[aie_lvl].npuclk;
-	aie->hclk_freq = ndev->dpm_clk_tbl[npu_lvl].hclk;
-	aie->max_tops = NPU3_DPM_TOPS(ndev, ndev->dpm_clk_tbl[ndev->max_npuhclk_level].hclk);
+	aie->npuclk_freq = ndev->dpm_clk_tbl[npu_lvl].npuclk;
+	aie->hclk_freq = ndev->dpm_clk_tbl[aie_lvl].hclk;
+	aie->max_tops = NPU3_DPM_TOPS(ndev, ndev->dpm_clk_tbl[ndev->max_aieclk_level].hclk);
 	aie->curr_tops = NPU3_DPM_TOPS(ndev, aie->hclk_freq);
 
 	XDNA_DBG(aie->xdna, "MP-NPU clock %d, H clock %d\n",
@@ -107,10 +107,10 @@ static int npu3_update_counters(struct aie_device *aie)
 		return -EINVAL;
 	}
 
-	aie->npuclk_freq = ndev->dpm_clk_tbl[aieclk_level].npuclk;
-	aie->hclk_freq = ndev->dpm_clk_tbl[npuhclk_level].hclk;
+	aie->npuclk_freq = ndev->dpm_clk_tbl[npuhclk_level].npuclk;
+	aie->hclk_freq = ndev->dpm_clk_tbl[aieclk_level].hclk;
 	aie->max_tops = NPU3_DPM_TOPS(ndev,
-				      ndev->dpm_clk_tbl[ndev->max_npuhclk_level].hclk);
+				      ndev->dpm_clk_tbl[ndev->max_aieclk_level].hclk);
 	aie->curr_tops = NPU3_DPM_TOPS(ndev, aie->hclk_freq);
 
 	return 0;
-- 
2.53.0

