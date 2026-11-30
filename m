Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD089606A337
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 22:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tSI1u5cs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 469C810F529;
	Mon, 30 Nov 2026 22:59:21 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012035.outbound.protection.outlook.com [40.107.209.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7100210F52D
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 22:59:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ITPxUrOYmmWcSQ9a53mYfCqm4Kuc8vhz5fizAo9b85RdaFXFXJ2X+dgscazgoJG4rTiJemXTH5KNx2/4ntHv9IYGFTHHFvnhYiWJs3XGEpdhRL6MqgRLKgdj7Tc2D+DOv5Oh+ctkSisvz/9ZkjjYN0Wh6Ld9RRHLSXwQ3zByceAnjPklt0NNCS46Yp4f/el7cWwKYluFhZ7rcURvunVyurePwPxW55mX5iTqHrILrHzUaPnll/IXu7OFLLVakpveqAjv+ZpHlfxuu9sIyWeHryKafifWLxM7/Z+h6WRl1Ac4Ai9X5F9W/Pya+MN+tFg504glR1jEsJJONHjwwaAeTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6764k2BUqIGtll70/H2a5ZSq/7VwDCvCnNz6IuobTVg=;
 b=U90REPYNmIFiAnfuPzf3JcA2EAxfX3zIEw9NZgTYNbRSc0bdtCXnx6RQ5MOS+Rj9IEKmDlu+BQ4JaVOkKc8c57dFlfcP6JDMiNmjpCBNF0xfP74C09sOkY2GPoYca4rdKB17Ot0Sm8YkOMDfCsHw3xuhpHiMr+I/8WkAgW0DHzSGIjs6rCKaIga8Y6KcapHrMsxuSytZbwQLuj3wZwj5SaFBSVy3hMBqHuvvfBwM8GQ3A/Rp6YtWgOtUi6NPjIEr1elmiGcq7PRsMGfc+oQiQiVTELe6UU+HFxtBIWPaJfgO3VLU5VYZLJjRVECNX+FNig3JzbauPsJ1Bt8OpukMKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=quicinc.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6764k2BUqIGtll70/H2a5ZSq/7VwDCvCnNz6IuobTVg=;
 b=tSI1u5cssqvSx1M4FaOrkV99c7JR/Ua6p10ljIGxXjuvJPe1UeQiCv/LUiDo2nJsmI25WgbFwuprq/kXvvWMML1Gg7fFCT37WSkAyKzWhWL42quUt2azB5mHfYkML/8y4a1X6A0cnxDbInskRBurp781+DC5qW5Sq7NFWRK9mNM=
Received: from MW4P223CA0014.NAMP223.PROD.OUTLOOK.COM (2603:10b6:303:80::19)
 by MN2PR12MB4255.namprd12.prod.outlook.com (2603:10b6:208:198::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 22:59:11 +0000
Received: from MWH0EPF000D894F.namprd05.prod.outlook.com
 (2603:10b6:303:80:cafe::a) by MW4P223CA0014.outlook.office365.com
 (2603:10b6:303:80::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 22:59:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 MWH0EPF000D894F.mail.protection.outlook.com (10.167.249.215) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 22:59:10 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 16:59:07 -0600
Received: from xsjdavidzha51.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via
 Frontend Transport; Mon, 30 Nov 2026 16:59:06 -0600
From: David Zhang <yidong.zhang@amd.com>
To: <quic_jhugo@quicinc.com>, <karol.wachowski@linux.intel.com>,
 <max.zhen@amd.com>, <lizhi.hou@amd.com>, <ogabbay@kernel.org>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
CC: David Zhang <yidong.zhang@amd.com>, <sonal.santan@amd.com>,
 <mario.limonciello@amd.com>
Subject: [PATCH V2 0/5] accel/amdxdna: Add AIE4 async events and TDR
Date: Mon, 30 Nov 2026 14:58:59 -0800
Message-ID: <20261130225904.1103363-1-yidong.zhang@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <yidong.zhang@amd.com>
References: <yidong.zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000D894F:EE_|MN2PR12MB4255:EE_
X-MS-Office365-Filtering-Correlation-Id: 952fd7e4-3e41-447b-3746-08df4f358ba3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|23010399003|1800799024|82310400026|56012099006|5023799004|11063799006|10067099003|261009223027099003|261021123027099003|261026140227099003|261021121427099003|261028144727099003|261102123227099003|261022105027099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: AkJ9s6iz3PF1/TVPzPVZe1jhpQX7KYecUv68N19BLqudd9zxitps4KNtbtdu4LltrjcQTaMLT0rG3XDxfp0AkfzEoaUh3M3+wAWGyIimtoiE8jW9gZOjWo842s0EGTkdpGtV6DhGzJoixtbwxaUsXPd0f509H8yC+8TgQI+Mdvx0VgyFe0MgUCDhQRVvZqtGJSsr6SoB2ICawpDnNCV6D0AYOjgFnVag0USXvAJE0P5ucUDTyiXdfHGUdtKWJcYu2rsKKkizUWuSO1v/ROnNZqzqZOn/Z+z2tDqar5GgtBtn6u6I3Tn+leZ9ae3mMJWwDHXcjf/86SdmOMY4vD0CHGqtaDY7xPFOKw5Rs9rbWCXMRDqoj/cv23L61vqpyH80JE+OlDph6e30n/sX/+DAj/4gqpC+L9cXVXIJI7G0+DaModJX6P4T2Z8vF2mYLDhb4idWZwQcfx7QWz/T5G26QbNeZZomc4YIjoRTHDsHdrkBcdPTPsBvaABnIeU0ooaU8OIzWeKA2XwpoAR6EorUSKJKOsAjG0q0A9SOA/3SppeOwXJohARu9YzBWYtus3xsvv1+aZzfT8O0y4JGzeWOFkVnDQqNBGag6rAE+A2NxgTda95RfopW+Ozd2/9tWAVIMnmPG90X7IA9BZCrsE7jOrY7jg2Dft/ok+4bCojB8FwW6Z+iswsnThwOInxaLr89G+dsS9sMB7es7pzfOW93xA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(23010399003)(1800799024)(82310400026)(56012099006)(5023799004)(11063799006)(10067099003)(261009223027099003)(261021123027099003)(261026140227099003)(261021121427099003)(261028144727099003)(261102123227099003)(261022105027099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: aHGfN6A6JMK5SI8zdx6YYyqMD7wDjCg3sTpKSwydV5ywht6QdGVVZIOrssbSafotuWxt7zUHewb4Tegldlf5FdmbuAjOJGYvPH7QdPpzKnZSDRgSGsgcaKbNRbVgjptVrV0k4WGT7KDtsQtVNbuiyZMKJOROZSISDSEHb/aqqCElMAcvM+NcakSxby5RtmrK2Qlo5dSjshEMLoZm9P8uDiAjQPlM7Ukbz2pfQxAwa5tGI9MGSPNDovA2vQuDBf5/cCyW+r5bJlnOti6kCV1c3B4Q36GhJSEyPZemkGYcmBxTmHeiJLHk+o7NpKjMyiUlXr6Pw/CeS41adnqefhDA1NmW02PEKy8RQrBHVjZuN56GMp2PW6pX2Ph0UF4PcnlA20ytM7VzMZw8WqRtAEjIhYn3Y/TYtS8hKhbOQYP4hQf1vuN4MyzOMwZ/3P/Qkefw
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 22:59:10.3136 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 952fd7e4-3e41-447b-3746-08df4f358ba3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000D894F.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4255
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds AIE4 async event handling and timeout detection and
recovery (TDR) for AIE4 hardware contexts.

- Register AIE4 async event buffers with firmware.
- Check mailbox message overflow.
- Reset an AIE4 context on a context error reported by firmware, and
  keep the last one for the last async error query.
- Handle AIE4 firmware notifications, which report the context errors
  that have no async event buffer, including all errors on a VF.
- Recover hung AIE4 contexts, detected the way AIE2 detects TDR;
  raise the job timeout to 10s.

Changes in V2:
- Add patch 3 to check mailbox message overflow.
- Rebase on drm-misc-next.

This series applies on top of drm-misc-next.

David Zhang (4):
  accel/amdxdna: Add AIE4 async event buffers
  accel/amdxdna: Add AIE4 context recovery
  accel/amdxdna: Check mailbox message overflow
  accel/amdxdna: Recover hung AIE4 contexts

Nishad Saraf (1):
  accel/amdxdna: Handle AIE4 firmware notifications

 drivers/accel/amdxdna/Makefile          |   1 +
 drivers/accel/amdxdna/aie4_ctx.c        | 310 ++++++++++---
 drivers/accel/amdxdna/aie4_error.c      | 560 ++++++++++++++++++++++++
 drivers/accel/amdxdna/aie4_message.c    |  59 ++-
 drivers/accel/amdxdna/aie4_msg_priv.h   | 111 +++++
 drivers/accel/amdxdna/aie4_pci.c        | 162 ++++---
 drivers/accel/amdxdna/aie4_pci.h        |  69 ++-
 drivers/accel/amdxdna/amdxdna_ctx.h     |   1 +
 drivers/accel/amdxdna/amdxdna_error.h   |  10 +
 drivers/accel/amdxdna/amdxdna_mailbox.c |  22 +-
 drivers/accel/amdxdna/amdxdna_mailbox.h |  17 +
 11 files changed, 1183 insertions(+), 139 deletions(-)
 create mode 100644 drivers/accel/amdxdna/aie4_error.c


base-commit: 89e6c97edc99949b51aad91072caf61b07bfde66
-- 
2.34.1

