Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF586606F678
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=j8TY+FIU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 21BFE10F98D;
	Mon, 21 Dec 2026 18:48:15 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011020.outbound.protection.outlook.com [40.107.208.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9733C10EE72
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 18:48:08 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YJSMiM3FD428G/0o8nAwwHq9obF+vqRGB71GisXCtUsMni7TVjXCtUmOwE8WWn9g4UEApHfuLkZ1cU1+71CuYahgRbaxIwEZKGL3fLj8gcfQvaVoweT4paQqCxsVKgX/WcAblCUS0Rrjkky5rHemMom5Aokqv3roWvdtxLRzOChiiOpvV6DJzr5ULS9tf0BWGmnfoc9/kXIcwoyWU1w10oeEYI0O5x22umIQYg0xwm2IovQrXYw9TcX4+UNBkuSXv8vwGaSWTY8bX0Km1HIk3pSn+Lw9CkdcMu8WweLCl/8I+NlLeCKTEJYjMIa4ER+2XHP0xxsxbhIjf0yFqohrNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=34WN/BppikPboh8/6R/q7etUbSBIgLQzWe34xlv9SSI=;
 b=LareD8/iCNRDlp1t5w3fi3NaN7DYiyqb/Nx7HBk6ncMbPINdwbjK/rHxtZ7kFKQ8euCfDdRj5ux5pGLIlg7wz76ck2fQ7qSN7X+Schvo1ueCmf9N2TMsjhxrqL9BSHytO0/15z4nRJJz1MW235WAS2wVXAyXBkoqPaR22bGRpqY1BBvN47V0+OdY+O0n+POinDo4M2+Nrw9+L0DaP5YqrMZ3cPS3D57Zv3JOEcUK0dAaW6c0fYt2t+ySobtzqmnHc3VF29Pva0aXxT/D8jkvD0ofvkS1EFb5W67deiaDySnZ/WPeDHnGpKpbtiKEeGBePiULySZ6mW4gZFcL74JKBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=quicinc.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=34WN/BppikPboh8/6R/q7etUbSBIgLQzWe34xlv9SSI=;
 b=j8TY+FIU7T934P+WcacaTYzP0utRZmf2oZgxlfYrblukRhOXMzeWpt3GlmdUMjsSl7he0wxK4GMz+I0eQVcPePARajWS2jgt3uEBU1nBWV7YDIPUhXfxqEsTJ3wK1UX2z+7EjEYC3GBsPIqIqbbb5ftxDtrvME3JlzEYkNusids=
Received: from CY5PR22CA0004.namprd22.prod.outlook.com (2603:10b6:930:16::29)
 by MW4PR12MB7336.namprd12.prod.outlook.com (2603:10b6:303:21a::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 18:48:00 +0000
Received: from MWH0EPF000DD30B.namprd05.prod.outlook.com
 (2603:10b6:930:16:cafe::5c) by CY5PR22CA0004.outlook.office365.com
 (2603:10b6:930:16::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 18:48:00 +0000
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
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 18:47:59 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 12:47:59 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Mon, 21 Dec
 2026 10:47:59 -0800
Received: from xsjdavidzha51.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via
 Frontend Transport; Mon, 21 Dec 2026 12:47:58 -0600
From: David Zhang <yidong.zhang@amd.com>
To: <quic_jhugo@quicinc.com>, <karol.wachowski@linux.intel.com>,
 <max.zhen@amd.com>, <lizhi.hou@amd.com>, <ogabbay@kernel.org>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
CC: "Sv. Lockal" <lockalsash@gmail.com>, <sonal.santan@amd.com>,
 <mario.limonciello@amd.com>, David Zhang <yidong.zhang@amd.com>
Subject: [PATCH] accel/amdxdna: Drop dev_lock around pm_runtime_forbid() in pm
 fini
Date: Mon, 21 Dec 2026 10:47:33 -0800
Message-ID: <20261221184744.38017-1-yidong.zhang@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <yidong.zhang@amd.com>
References: <yidong.zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD30B:EE_|MW4PR12MB7336:EE_
X-MS-Office365-Filtering-Correlation-Id: 615e7540-4030-40bb-5048-08df5f92efac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|82310400026|36860700016|376014|23010399003|11063799006|56012099006|22082099003|18002099003|260925022911599003|260925021311599003|260925021911599003|10067099003|261022105027099003|261009223027099003|261009223327099003|261021121427099003|261009221727099003|261009221227099003|261028144727099003|261009220027099003|261026140227099003|261102123227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: b8cUYjeUAIkEq22wSAuVQZsdqArHTfev/p5Y4ZhyGSCjyzDsSVxhVVsimMOZj/SAu5Fik0/4FvmzFCWQZnPm0Pcbs889hypGGdkZvwRw6e0g6yLY5oNsVGSk2Z56L/R5PHU9U535DFTwaQaYykCqeakU9uKzSXX4/LjmI0GDg8o5/WALE7HjTYnrt3IPU/cP8Wbhgt/YaMBYQ49fHCbNpSn8XsIe8UuA3ebiw3tPZ9g3coV0YE1ZTwc0CF3l5rC//7ghNkG7rxTArf1L/uf9T6dLKAURLQ96CMSEG5r68wFL8uqeU4O0wdpqLUDZUaEJReHMkjWosbCo+9OUqWEg+0Jr9f4GnBktlkl0DM6R1LJ9YpWVbFPIv0Ahwm8q0cFbk5zRKLyujJBcHMtszlTQqaUe33HfN8v0bLxvSr/kRg7jlWh9MicWEIobpxDoxtoI/k323fMXI8phqMQ1HASH6NaZFvPNUAZYGuNjXK+tgDglT+/qpd0rjk2fOEXpZt8HDG3EffHEWAJDP430RCUlZTxspwB+blgoWJljF8m9E2cPW2XItnPq6bsKZMRUXFcrM/v5m6DnOSTmwuwlqjiOesZ7BG5MY8sRX+3TqQ7o876pjsuZqatWrcp1TXxfmTrXTpftqwNUaXzCibLmxK01/c/GhOJC9ZeF0eQMZwUoed3Irtrpejb/rVU97YHqGZv3iEkyn9kqXp/D0sh//63YyQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(82310400026)(36860700016)(376014)(23010399003)(11063799006)(56012099006)(22082099003)(18002099003)(260925022911599003)(260925021311599003)(260925021911599003)(10067099003)(261022105027099003)(261009223027099003)(261009223327099003)(261021121427099003)(261009221727099003)(261009221227099003)(261028144727099003)(261009220027099003)(261026140227099003)(261102123227099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: jgO2eO5tak0+8dIsPXyZi1wWymZ/BFHFGv1d0fBmag4FgbQmM2ZijdfXF3GygnO0k0QUgc5uF2C9juipBfJEAoNxaRYVl7J7u3vaWsAiQ8eJZW4mUh8Uvn0mn+n23shSbSmnfEDM2wLopXn1T0cifS2f67MeF9XUsuCEFOHAHmqeBZ+a429ACNsRafWWqiLU7SYILgmWxKL8PRXyKSz9Rmfb01mKNmCEWwG2Hx/pJJz8/JZln7SgIV7VEFryzsvoNL/THrO4XcCoNwsRAu4DkNFi/TlwgLcUQGlOG8BZJhz+XTtDvRfL9hMs6xvujrsdLZ8qLH6SPNZ3rbC10e/HIEySt/CMNYYCTurtoZzrkjjVq2XBXUdIMo4e+2c6+XKMlpGgz9bEOMLy/dSMAn3hwUckySnaBadVjAzfmUKQ1Lia/kQRczYNUI7A4ovq97RM
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 18:47:59.9463 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 615e7540-4030-40bb-5048-08df5f92efac
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000DD30B.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7336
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Sv. Lockal" <lockalsash@gmail.com>

ops->fini() calls amdxdna_pm_fini() with dev_lock held. On a suspended
device, pm_runtime_forbid() runs the resume callback, which also takes
dev_lock, so rmmod hangs:

  amdxdna_pm_runtime_resume+0x1f/0xc0 [amdxdna]
  rpm_resume+0x4fc/0x730
  pm_runtime_forbid+0x42/0x50
  aie2_fini+0x1a/0x40 [amdxdna]
  amdxdna_remove+0x8b/0xb0 [amdxdna]
  pci_device_remove+0x4a/0xb0

Drop dev_lock around the forbid.

Fixes: 063db451832b ("accel/amdxdna: Enhance runtime power management")
Suggested-by: Max Zhen <max.zhen@amd.com>
Signed-off-by: Sv. Lockal <lockalsash@gmail.com>
Signed-off-by: David Zhang <yidong.zhang@amd.com>
---
 drivers/accel/amdxdna/amdxdna_pm.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/accel/amdxdna/amdxdna_pm.c b/drivers/accel/amdxdna/amdxdna_pm.c
index 9503693102dc..22c10d20dc0b 100644
--- a/drivers/accel/amdxdna/amdxdna_pm.c
+++ b/drivers/accel/amdxdna/amdxdna_pm.c
@@ -95,10 +95,16 @@ void amdxdna_pm_init(struct amdxdna_dev *xdna)
 	pm_runtime_put_autosuspend(dev);
 }
 
+/* The resume callback takes dev_lock, so drop it around the forbid. */
 void amdxdna_pm_fini(struct amdxdna_dev *xdna)
 {
 	struct device *dev = xdna->ddev.dev;
 
+	drm_WARN_ON(&xdna->ddev, !mutex_is_locked(&xdna->dev_lock));
+
 	pm_runtime_get_noresume(dev);
+
+	mutex_unlock(&xdna->dev_lock);
 	pm_runtime_forbid(dev);
+	mutex_lock(&xdna->dev_lock);
 }

base-commit: 1223ebe9604b2eca5d8f56c15a239b03ae332a83
-- 
2.53.0

