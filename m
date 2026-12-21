Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E06B4606F678
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xqkCnhzX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3919310F9A0;
	Mon, 21 Dec 2026 18:48:21 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012015.outbound.protection.outlook.com [52.101.48.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 44D5F10F98F
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 18:48:09 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kSrzABlgwARZdh+yXhcRe71Ix9M8VJserNVRvNrhyZych8XvtiC/ZQqE6fJpeiFGI0wFXtyTKPOaZ+q23yRfzoYpJ1DiaCKEi9e3mu5ScrX6HdH9sHbu91MAjtlha58K7iOpZOW+b8l6X4qPWxW9V808EIhbhAhGlr8DLQJZZVTPcW3nVycmiJ+pAMHKoOgHFkS8F2sM0tfdk94WqZlWqo3TpVWXp1zh/LT3RD5CZ79Q7HPkAIg6OJxC20xlvn7FTNzmX3Rc42al+DjZNmqkl9IykwGJ8yiIzyLzeD1ltNXhMyiljhcqp7A8dpJOvcOXi3zjiKKHk6WC1o6ihFtTUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qKf3iadqdB21PMv58Z1hZDcGmtY1H9qef3iUXm4N+vs=;
 b=ye1emmlIutEd51MH2X69bbH6q7TQwhaV8E2Ri/1q8ovb3DQI5r1mEhBQGN/tU/4nwvi+z9WfbarAaYii8E/ZlPqqw1gLfoMWJ8JeEgpH8AndqHOtZ9/tuojrnBzXn6XemI3jNtFTxaiuoRUEfp0hJvqNemI/8SPNYclRCLjWlhZ4pSwxI4SbizkfDt3qHADBnmaKSk0HACgkRqeNCD44TnLr2zcku/tYN/gQx+jG7eKyLqcFzsKSoLJ7ZcmGEkpclmMufPI1RP5+b40XcqtWJ1+tG4ehrdf7gaWC8R9Ri6ebRr1kTr+MzzoZYyojvZ67kt9N9N6rxfG+yj5OiNQm1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=quicinc.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qKf3iadqdB21PMv58Z1hZDcGmtY1H9qef3iUXm4N+vs=;
 b=xqkCnhzXpAQIIdzvP91UwBralXAnApsTmFpPemEBX4cpGdgmNlisZgu7KLGfFcthDUvJspl9+Vc7kCxRevkzwa2L0dsgCOMLriT7VqbUD7AnQXZ4tQABYlrh/JPPndQWaOzFHB4l1vHfpupYyhb4MP247SjiGR40KAQLoG3jxe0=
Received: from CY5PR22CA0018.namprd22.prod.outlook.com (2603:10b6:930:16::30)
 by SA1PR12MB8917.namprd12.prod.outlook.com (2603:10b6:806:386::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 18:48:03 +0000
Received: from MWH0EPF000DD30B.namprd05.prod.outlook.com
 (2603:10b6:930:16:cafe::62) by CY5PR22CA0018.outlook.office365.com
 (2603:10b6:930:16::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 18:48:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MWH0EPF000DD30B.mail.protection.outlook.com (10.167.249.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 18:48:02 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 12:48:01 -0600
Received: from xsjdavidzha51.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via
 Frontend Transport; Mon, 21 Dec 2026 12:48:01 -0600
From: David Zhang <yidong.zhang@amd.com>
To: <quic_jhugo@quicinc.com>, <karol.wachowski@linux.intel.com>,
 <max.zhen@amd.com>, <lizhi.hou@amd.com>, <ogabbay@kernel.org>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
CC: Nishad Saraf <nishad.saraf@amd.com>, <sonal.santan@amd.com>,
 <mario.limonciello@amd.com>, <soham.donwalkar@amd.com>, David Zhang
 <yidong.zhang@amd.com>
Subject: [PATCH] accel/amdxdna: Use correct dpm_clk_tbl layout on AIE4
Date: Mon, 21 Dec 2026 10:47:34 -0800
Message-ID: <20261221184744.38017-2-yidong.zhang@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221184744.38017-1-yidong.zhang@amd.com>
References: <yidong.zhang@amd.com>
 <20261221184744.38017-1-yidong.zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD30B:EE_|SA1PR12MB8917:EE_
X-MS-Office365-Filtering-Correlation-Id: 684f34ec-d9fc-420a-b900-08df5f92f149
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|23010399003|1800799024|36860700016|10067099003|261009223027099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261021123027099003|261028144727099003|261021121427099003|260925021911599003|260925021311599003|260925022911599003|4143699003|11063799006|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: /pbxUh7vi3bBbpZQt2xc2EEdweEN1dR3CJdWpfkdV6veefFpSM2nxiNHn8SHcWPLoYWf5wXPGEMDS4ZTdlMhWO1MtJk5B5tiGqxerJksi0g/xdvPy3azfC5J2M5la4dn/wdowjTQnMyfqB2QM4CMKBzRQaknnVsyGEQhZRZPQQwjHsJaN/sXOTc5bEAI5jmfJ4bHo/NzKTOAbTkKxOIZ6J2q/ZU9ezpG2VwUUGI6sHoPkn/QkiyLRMr8Av6CHVey5ydglANr4ILBHqiurpl4Oz1saTgTWjrM2gU6AisAqQmxCjWlYhzrW/fGPdkMAz4RRk/FjNoiR4TDFvxNkVuii4pE29E4RtXQBjiua9V7PLh5TUO4y4C9KH93wvMciJRfuI/73lmm5gLkm/TVZG9vIqQhS2R+3dFlQ7ytdiGavnyxGX2PSr1uJo2yzgkCMIxfsX1YVl5lzqM7zwDoyLdbavtZcWEUQhvVnxa8N00yOTiJkxZI5HACMNtBidJcjxCrKQ8mWNq2DkdoYVd3yhqTtVVLahb9YGrYmWAnAZjNwNxOp38wXfVaKSBssbSVx42SF1zdM3lHI62BCiGXCGdERRlLYojPoG3ix6g+yYVLUMbYHUB6MADcmdP5i5D61qO8L1xovkYL4I+tFLn0/qoNTXZd8WXoLnVq7Cg8geSf9XM1JEfx3XBpvz5WlHSD56S2fPnBAjRdgxkJTPM6X+aJSA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(23010399003)(1800799024)(36860700016)(10067099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261028144727099003)(261021121427099003)(260925021911599003)(260925021311599003)(260925022911599003)(4143699003)(11063799006)(56012099006)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: mWKse2zSFoMoNR275RT8d0Ywyn4eFLMrqOpysoDmnRe/t6PfzU8utZKskVNGpfIAqf+aCfodEsuDm9MBu33zcMs707T6oiRFsiLHZov2C+93ql3mY1zYFslATeOVwMa35jto+APRLNaS8CJOTuDPmQltS2HELI50quxhT7CcYozrNXC1Ov/vNDygfJIWBhug6KxS8/w0W06qn/TnuFoInc1jKrZnLBfmyY6KJ9q0KGZVeCBETFuqan6neuQdxOfPKvXiIOgTdEIkvpHS2luYRyvOEKH7Llhx3r1KJDqw8PLno8ZDIBWTC+HwT45z9PClF5SlqXmM1J7arpSL4zw5gchL7tWiJotz+IlpWDcTLCiLvRhXYPlDfjCBMD9kRPt5Ed/x4bR4BGojxqFUguNJaGTJVTek/Xf9f1FQbmP585TcYZ7zcCllsFTw9YIIUYOn
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 18:48:02.7084 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 684f34ec-d9fc-420a-b900-08df5f92f149
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000DD30B.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8917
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
 drivers/accel/amdxdna/aie4_message.c |  4 ++--
 drivers/accel/amdxdna/aie4_pci.c     |  6 +++---
 drivers/accel/amdxdna/npu3_regs.c    | 18 +++++++++---------
 3 files changed, 14 insertions(+), 14 deletions(-)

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
index 3222cc8b9255..ddf21a68af64 100644
--- a/drivers/accel/amdxdna/aie4_pci.c
+++ b/drivers/accel/amdxdna/aie4_pci.c
@@ -889,9 +889,9 @@ static int aie4_query_clock_metadata(struct amdxdna_client *client,
 
 	aie_update_counters(ndev);
 	snprintf(clock->mp_npu_clock.name, sizeof(clock->mp_npu_clock.name),
-		 "MP-NPU Clock");
+		 "NPU H Clock");
 	clock->mp_npu_clock.freq_mhz = ndev->aie.npuclk_freq;
-	snprintf(clock->h_clock.name, sizeof(clock->h_clock.name), "H Clock");
+	snprintf(clock->h_clock.name, sizeof(clock->h_clock.name), "AIE Clock");
 	clock->h_clock.freq_mhz = ndev->aie.hclk_freq;
 
 	buf_sz = min_t(u32, args->buffer_size, sizeof(*clock));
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

base-commit: 1223ebe9604b2eca5d8f56c15a239b03ae332a83
-- 
2.53.0

