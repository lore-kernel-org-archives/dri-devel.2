Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 930C6606A32E
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 01:41:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ctMGHETM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F323910ED30;
	Mon, 30 Nov 2026 01:41:30 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010058.outbound.protection.outlook.com
 [52.101.193.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 790F310E267
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 01:40:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p/pueA2JdPXSMZrHHmYVrWpo/eZzEn7fDDgoX4bo+046afeqTmOqrAr+YdkLK3/TPjYRPb/etISeGnmfbzoAnJ/DHSIdnIYYTeypWckib+nL3HLCYxz1raZJOz46aDbi71lUqwDT0B27M2fkU4slY2E7t0D/dCCm1T2k6m7rfAEz/hIZGPpImfDQRn9jiIUEZPnW/xBpVZ6GyCew+jlBXSSUmGd1Coz3qjlK7A3gLOOEvFtq5uSj/55Nbh0O+GometCk5KLbyJ2I+Zh3tvG/l+cu5cSioNWqg83BNDuvz/aWgwyqfNDzDFm78wLdYOSopZOdx17AhY/tnjX2AC8p0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4LvdNyTL5fyUBw4sVF9ym3NmbZN8dg98VJpxFoSyYvg=;
 b=dDqJDE6GrHBRe7RCTZ+g8U4yf9VUFN+IL8ZcPaUO758eMhJT7+Xz5Ds35xJl13AuUOUgRroHaYTQOmyVTdNKGEOcfE+ILimom3dRGMamlgUdUiAYfaFeXuuoYl4fbehBQdiVy9cpEMj/ncLidhn2w199b2AflyXsrp5pdO6RHxqIr640JEcFgGHEh9porYk2xYv5Q0kn//j7byKcNa4u+MtvMYjusDu9hWSLrxaELCPMD98vJeY6Ggxtx6HD4Q12TZozyz3jHEicIat4aJOvnsa20Bb3U4jbIOT4kuDDdLOI085iU6NrTLVlHQxYakaewCe2FmPH3TPUyMwOAXTwTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=quicinc.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4LvdNyTL5fyUBw4sVF9ym3NmbZN8dg98VJpxFoSyYvg=;
 b=ctMGHETMb9oxnG/yvh1u76gNF87Wjn9cEJVsXfqXpPBiTwI8+LoTYjlaCAIZ+ql0hKUdilYlYuDb9sgpTq0xKagq1k81PpNWfBNlsL2TCUS5oJ6agek1UtYEUAlQkwonHlTkv9HlPGh/vCFeZrfULJD07KSlaUCbeBusOwpmnrY=
Received: from SJ0PR03CA0229.namprd03.prod.outlook.com (2603:10b6:a03:39f::24)
 by SA1PR12MB9547.namprd12.prod.outlook.com (2603:10b6:806:45a::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 01:40:49 +0000
Received: from MW1PEPF00018893.namprd03.prod.outlook.com
 (2603:10b6:a03:39f:cafe::f) by SJ0PR03CA0229.outlook.office365.com
 (2603:10b6:a03:39f::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 01:40:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 MW1PEPF00018893.mail.protection.outlook.com (10.167.249.170) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 01:40:48 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 19:40:47 -0600
Received: from xsjdavidzha51.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via
 Frontend Transport; Sun, 29 Nov 2026 19:40:46 -0600
From: David Zhang <yidong.zhang@amd.com>
To: <quic_jhugo@quicinc.com>, <karol.wachowski@linux.intel.com>,
 <max.zhen@amd.com>, <lizhi.hou@amd.com>, <ogabbay@kernel.org>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
CC: David Zhang <yidong.zhang@amd.com>, <sonal.santan@amd.com>,
 <mario.limonciello@amd.com>
Subject: [PATCH V1 0/4] accel/amdxdna: Add AIE4 async events and TDR
Date: Sun, 29 Nov 2026 17:40:34 -0800
Message-ID: <20261130014038.712239-1-yidong.zhang@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <yidong.zhang@amd.com>
References: <yidong.zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW1PEPF00018893:EE_|SA1PR12MB9547:EE_
X-MS-Office365-Filtering-Correlation-Id: a5d11f1b-e35d-47c3-f6be-08df4e82f597
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|5023799004|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: DhQBU6eBDZGUmUEUH9KEVoQnALn++tPolDAorjVOU/lPMcAkq3P7WDBdSe/F3v2OnZcORwfNzcNH7f4pZVKO69Bx3bTvtaIYp5/cjVLQh88xw7Ir4iGw2y9OER7ZcIGcNAfjc/3+doLgoFuVirDuVwV7rDEBkqohxvTQaC+3G0qAScYnWl7GEpeTwkh2TqLOz15PHTN1hDhGfNiVme0FHiVcNyS79YbyWJPFZAg4H7vQwnmt72KKti4UmUR8X5BNij3uqEoIcAaTIXWlwSEwIKAv/Eb3okAoLPqIHYgLhDc2TkCfhSx7+Y0N9oRlh2Z10CYU4UhHhuEJNQhXDTDGdY1DxdX4r4FsNJdI2uWpRsozoqh5Ma3yrNsoWv8eR+8IAq4jb/SM9O0XI2awSg5GdWlMH1mu0n7V0TBxrqnIe+G4nrn5ctR6F63ehps3GFqnsVth28o9L3SR98MnMRr+k3/v/k/C157P17h39TAwAlBf3UBt8zut7Xo3sMVHmoG/dMcetstmwunUKHjFRJoewbcHw+YWEfy7Gupb2NCp1ETwEUWcD7KTs4ZIm97YrXT+x8h6fu1atzlJDV3GcodQDg54fasK5dKdNR9/1AgUBKVyXIlRgHrzrPZg/Qw7z8ncYpQsOfhzzpo4KWr1ZBqardzOmpzJ09rqpiwIMQS2C+cPMghquFfzT4uF1Pf5jdhRkrTcPJLiw890kxz/xGlmQg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(5023799004)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021123027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 46mwH4n0twewG31/H0mNvFPnOGxf/Xz9k4/5igahX/zM6SHnKLAhDfSHdYhYNM7ErKBs6mZSPFtLEd16jfurmNYP5DyVm4wVU1/Qxkzlj/mgJTeLbe7yzwYIvpg1Mc3kUArWM9omL6BttMPipuCgCDRFYwm+uxV7wIl3P0E/ku7Yy++tmXv5lEpCWDpY9vjDCY2Q1MNAlhQ+/A8zTV9Ss5VUgYBZzSdsv6plyGWYQnMz9ijEI+qxGE6MYc0b04WF6UDsM8VCDCuZJda1lKCNC845RBCOCi7gWHkDfHZTwvC25nGHUzoO8ee9iwEeV48CH1V6KPOLweNYYeXgN2kXgsh2X9IQ1RV5Ly+z5INDE1QBpSThryTJWOg0pdNLFGeLq1CamxVeTipIhBs4KpcjabM/fbsdax5T2EjtyIe3/ldRIhQxuLTzEzSNTRfck81p
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 01:40:48.1554 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a5d11f1b-e35d-47c3-f6be-08df4e82f597
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW1PEPF00018893.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB9547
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
- Reset an AIE4 context on a context error reported by firmware, and
  keep the last one for the last async error query.
- Handle AIE4 firmware notifications, which report the context errors
  that have no async event buffer, including all errors on a VF.
- Recover hung AIE4 contexts, detected the way AIE2 detects TDR;
  raise the job timeout to 10s.

This series applies on top of drm-misc-next.

David Zhang (3):
  accel/amdxdna: Add AIE4 async event buffers
  accel/amdxdna: Add AIE4 context recovery
  accel/amdxdna: Recover hung AIE4 contexts

Nishad Saraf (1):
  accel/amdxdna: Handle AIE4 firmware notifications

 drivers/accel/amdxdna/Makefile          |   1 +
 drivers/accel/amdxdna/aie4_ctx.c        | 310 ++++++++++---
 drivers/accel/amdxdna/aie4_error.c      | 558 ++++++++++++++++++++++++
 drivers/accel/amdxdna/aie4_message.c    |  59 ++-
 drivers/accel/amdxdna/aie4_msg_priv.h   | 111 +++++
 drivers/accel/amdxdna/aie4_pci.c        | 162 ++++---
 drivers/accel/amdxdna/aie4_pci.h        |  69 ++-
 drivers/accel/amdxdna/amdxdna_ctx.h     |   1 +
 drivers/accel/amdxdna/amdxdna_error.h   |  10 +
 drivers/accel/amdxdna/amdxdna_mailbox.c |  18 +
 drivers/accel/amdxdna/amdxdna_mailbox.h |  17 +
 11 files changed, 1179 insertions(+), 137 deletions(-)
 create mode 100644 drivers/accel/amdxdna/aie4_error.c


base-commit: 5ce32a0c94a827ff44ee60898c28060714dcff75
-- 
2.34.1

