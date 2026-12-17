Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A9560A3828
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bw25mc/M
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1EC0311331B;
	Thu, 17 Dec 2026 18:49:18 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012052.outbound.protection.outlook.com [40.107.209.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF6E411331B
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:49:11 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ax3WB6M3pRTAI+rHaHjufVfHRXlDr0F4N58Ut7tqOBLW+1+hcE59YRkeR0IVqTE0kV8V+zR5tpjFJr06wS32R6B5DNXUNfHXOXVR+g5FH5sLMd1LVjRbhfIKRpC2ZfdFVnSduvSCsIoQVjREOj7z/jOyrdKUFaaF1+l8Fh7CLQfjDJdNsNUpUOmMew3upvtFDFDpbBcH5HmAikIu5itY6/yiKK/RTB7KGoON5KJfQPJyI0rm7ojZJlcV449RLdnHrLvrVe+C2xs4iu/ofDuOs6fD6oWTlppqK40NPPOi9UtrSRMBu6juZIonu6030Hrqe3s9XtMqgRzAqlE9MyGBWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZLmUwcMpuzqTroIJdK1g8yYCEOlkAcv6r6k31LUhP1k=;
 b=YL3EMEwuis6hEOnCGTsxKo21S4dUbbCIXrMqk3nna+Z73/x8vFD1J1Q3LFuFH6aOHoBf7II+tOt3vAJCJ/pnJhTJW5D1ZpNGp4qjfZQg+rLgSyQO7sIv5Q9DS+Rk/+EX8nmCL7zJct9CQU1qRuB9AlvoGq8HROuiJ7R8ljaySpeR9EpHMNeYYA+6qKpqKYZtwBIlTosUaTlGYn5hVrQLQqmdQVj0DTq7ly0i178ovk4BAmXY+/Gb5ajETjWDPjf8WGsfM7KEy4fdX22r/Fn+u6FLRyDsAdZma0cbi0T/C10rfIF1ESOX0VMBe9JIQHhhq77swTL6VgVKicXt88kDIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZLmUwcMpuzqTroIJdK1g8yYCEOlkAcv6r6k31LUhP1k=;
 b=bw25mc/MA6WdyzISC3PbDtqKS20EzuM427k1uwng9/2szeB8zf60uIhl7mQQn7zOGSElLO2jcDOmOTYbTm+qQ5FpTQfAtvws8BgZcpNzp+a3DF0EBL0He3SEHAP3PKcvmA5jZSVZ+eGjlyPNyXST7L6f621IlEG96dxON6jUQaFwPbaAKCUON4qq5A2hXuIQ19uEx3eDvRiN54cU7/NCw8t5qw7WkzPQBx8b73CoL5qpgtJjjbqtUg/KVFM6hfZOQOIMf06RSLwvQOQIgJcDUfnRGjUxMsjs3cg8vaVmabep4zd6My1v1wdcYr6MARTd3ras+sv+ElUNkxJ8N3iQlg==
Received: from PH8PR07CA0044.namprd07.prod.outlook.com (2603:10b6:510:2cf::12)
 by LV0PR12MB351767.namprd12.prod.outlook.com (2603:10b6:408:3fc::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 18:49:06 +0000
Received: from SJ1PEPF000037B9.namprd05.prod.outlook.com
 (2603:10b6:510:2cf::4) by PH8PR07CA0044.outlook.office365.com
 (2603:10b6:510:2cf::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 18:49:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 SJ1PEPF000037B9.mail.protection.outlook.com (10.167.244.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 18:49:06 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 10:48:42 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 10:48:28 -0800
From: Alok Kumar <alkumar@nvidia.com>
To: <dakr@kernel.org>, <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>
CC: <alex@shazbot.org>, <jgg@nvidia.com>, <yishaih@nvidia.com>,
 <skolothumtho@nvidia.com>, <kevin.tian@intel.com>, <airlied@gmail.com>,
 <simona@ffwll.ch>, <ojeda@kernel.org>, <alex.gaynor@gmail.com>,
 <boqun.feng@gmail.com>, <gary@garyguo.net>, <bjorn3_gh@protonmail.com>,
 <lossin@kernel.org>, <a.hindborg@kernel.org>, <aliceryhl@google.com>,
 <tmgross@umich.edu>, <markus.probst@posteo.de>, <jhubbard@nvidia.com>,
 <apopple@nvidia.com>, <joelagnelf@nvidia.com>, <ecourtney@nvidia.com>,
 <cjia@nvidia.com>, <smitra@nvidia.com>, <kjaju@nvidia.com>,
 <alkumar@nvidia.com>, <ankita@nvidia.com>, <aniketa@nvidia.com>,
 <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
 <boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <peter@colberg.org>, <xinmengs@nvidia.com>
Subject: [PATCH v8 13/32] gpu: nova-core: gsp: add the vGPU commands to
 GmcCommandId
Date: Fri, 18 Dec 2026 00:14:21 +0530
Message-ID: <15ea652f1b21e549f6664db70c8377c537dc2420.1797530386.git.alkumar@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797530386.git.alkumar@nvidia.com>
References: <cover.1797530386.git.alkumar@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B9:EE_|LV0PR12MB351767:EE_
X-MS-Office365-Filtering-Correlation-Id: fbde868a-376c-4b92-a458-08df5c6e6dad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|7416014|23010399003|376014|82310400026|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261026121527099003|261022075727099003|261022105027099003|261026140227099003|6133799003|11063799006|261021123027099003|261022113327099003|3023799007|261021121427099003;
X-Microsoft-Antispam-Message-Info: G3V1dTAkBE63O36SRdlLF5VLpeS6mMkQDu0gVi9sxmGgQszASaQM1ABOwoaYLUUspIi5G1vo4nqB80r3FL1OYlmwKIFTMcz94+ejeAOXfpa7izhcqE854BR2vEKxdbgr13kVRyhclfZRgZcspjRbAk+gOYQqIaatYg2js8mlH8x2k0j3dxbjrvKRmizELwlEbu5StTnIfbA0sxopF0BvmXYVioFJFDKOi7b0n4DAm3gTgVoQev+RRyxRze386W9w+tvUnHwP6APHNDCZUdErgpC9p5VqYj6f4sE13aSGZHrer0uglKWKByEgJwac/sL6/98xH6pXMQiZwvN7fH8A6SKSae1S0csWkvmoBWkp/Jy+Rg0TZuuoBbtT5Xmwz5keLmqrxLX7WEp7ejjqqGX+F1yTaUVtkjBLe4vYDIUs+aqSixr/itcGBO944j5Fnq+r63a2J1E8b4wMYIlTbrGdburZR70Ot0WVzZ4hB393TFatpAlTnYPPPk0n7jXmWBown6UmOEf2crGFAgLVc0pGqp1cCGsayqJf/VHfjQFlWmbNuBOc+HgtLWiXED/cKkr88jbM2OQ/6HSB5h6iVq+Kxm701LZ8VcPannaBFoIoZOvuLI9c6xGOVT9rphh829KqxCpYCs/MOaf5D0RCEcm+g2YWfpJGwXhUcO/7M4Wne2Szh6bAwei3tJIevSSSYd3amAMMhavJN3KFaaLjevwq7w==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(7416014)(23010399003)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(6133799003)(11063799006)(261021123027099003)(261022113327099003)(3023799007)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ZmHDZsUN70Jky3VlO6KfqzOrERWj1pngPfD9oNJbXmK+drQEar/+t13j2keYUV4VcZJr/alfXeomZLvu8e+Wu5+LuIiC1kjPf1bsDezV3nd8QkmzNIdvCEQNNlanO/QfenSdstEeUtecH3VNTpzmBal85KLCsC7vhnv/miHrsLW62jhBfbsHOmz/+fsHkKI/jpgv9s6y7pG+fxivI42o/rWb0sgHmI+LOuyUMiAhkfQMdpyElL0UlbPFXDz/ZoIF72/QlO5t1AM24Zc0qLYZaE6DJLNWRSYMVNUrVs8gHh0rXXYiZ0K4RnPa/R/C2nMoxALpnddnRCDNB9yrjjGRS747pZANdTL4HUZ0JN9uLETPTrEb2WIbFrbJh5AaleeF39nv7xQ3NvwziYsvlpiUQLc9S8dS1I/BytvpDvYDDu5h74bhRd27XsIRcaMJeRMm
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:49:06.5879 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fbde868a-376c-4b92-a458-08df5c6e6dad
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B9.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB351767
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexandre Courbot <acourbot@nvidia.com>

The vGPU manager sends GMC commands and receives GMC events that
`GmcCommandId` does not list, so they cannot be recognized.

Add them, and make the `gmc` module visible to the rest of the crate so
the vGPU code can implement its commands.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/gsp/cmdq.rs |  2 +-
 drivers/gpu/nova-core/gsp/fw.rs   | 14 ++++++++++++++
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/nova-core/gsp/cmdq.rs b/drivers/gpu/nova-core/gsp/cmdq.rs
index 1d648c7d0965..e210dc760a34 100644
--- a/drivers/gpu/nova-core/gsp/cmdq.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq.rs
@@ -1,7 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 // SPDX-FileCopyrightText: Copyright (c) 2025-2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
 
-pub(super) mod gmc;
+pub(crate) mod gmc;
 #[expect(dead_code)]
 pub(super) mod rpc;
 
diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index 2f074a35572a..32fe9fea94b5 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -714,6 +714,20 @@ pub(crate) enum GmcCommandId with TryFrom<Bounded<u32, 24>> {
         ExecGenericBootloader = bindings::GMCAPI_COMMANDS_GMCAPI_CMD_EXEC_GENERIC_BOOTLOADER,
         ExecHsBinary = bindings::GMCAPI_COMMANDS_GMCAPI_CMD_EXEC_HS_BINARY,
         GspSuspend = bindings::GMCAPI_COMMANDS_GMCAPI_CMD_GSP_SUSPEND,
+        QueryVgpuProperties = bindings::GMCAPI_COMMANDS_GMCAPI_CMD_QUERY_VGPU_PROPERTIES,
+        QueryAssignedVfVgpuType = bindings::GMCAPI_COMMANDS_GMCAPI_CMD_QUERY_ASSIGNED_VF_VGPU_TYPE,
+        BootloadGspVgpuPluginTask =
+            bindings::GMCAPI_COMMANDS_GMCAPI_CMD_BOOTLOAD_GSP_VGPU_PLUGIN_TASK,
+        ShutdownGspVgpuPluginTask =
+            bindings::GMCAPI_COMMANDS_GMCAPI_CMD_SHUTDOWN_GSP_VGPU_PLUGIN_TASK,
+        ShutdownGspVgpuPluginTaskComplete =
+            bindings::GMCAPI_COMMANDS_GMCAPI_CMD_SHUTDOWN_GSP_VGPU_PLUGIN_TASK_COMPLETE,
+        CleanupGspVgpuPluginResources =
+            bindings::GMCAPI_COMMANDS_GMCAPI_CMD_CLEANUP_GSP_VGPU_PLUGIN_RESOURCES,
+        VgpuPluginTriggeredEvent = bindings::GMCAPI_COMMANDS_GMCAPI_CMD_VGPU_PLUGIN_TRIGGERED_EVENT,
+        VgpuMgrScrubGuestFb = bindings::GMCAPI_COMMANDS_GMCAPI_CMD_VGPU_MGR_SCRUB_GUEST_FB,
+        VgpuMgrAllocGspCeutils = bindings::GMCAPI_COMMANDS_GMCAPI_CMD_VGPU_MGR_ALLOC_GSP_CEUTILS,
+        VgpuMgrFreeGspCeutils = bindings::GMCAPI_COMMANDS_GMCAPI_CMD_VGPU_MGR_FREE_GSP_CEUTILS,
         MmuFaultQueued = bindings::GMCAPI_COMMANDS_GMCAPI_CMD_MMU_FAULT_QUEUED,
     }
 }
