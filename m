Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA36606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mOD938FC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 338A010F569;
	Mon,  7 Dec 2026 18:06:10 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012018.outbound.protection.outlook.com
 [40.107.200.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5EC2C10F56A
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:06:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LB+lyZkRCIxtpmjes2d0/m4jrIniciGRv2D+3wmp1NF0cL34pStbTfohchJUfvv3P2d3mnWjXP+wzOqLfLH7p622/ZEvbl/ngrU/zXL6MKhmg6/jdw5NFINe9X1NKXFGINookDr8DuJRuKkBd+WTAFl0280LeITsr2p+hRsQYNVYYlc8ClLwp5f43oACRPxca7TfKEPC8EGrdFFR7rXZqd8mvEB2ld9nql2G7xTxDZibR5UlLziYhMTHEEQmeGlUA92K8PGSS2aU1Gy1/HReXxZswZxaJNvYiVXnC1u4MTZ8XmeWPTAkHBuJGWJ40gedCgDLjqROLW5l6w98mjOHnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RRVXEZc6bvV4cRdEMdPsEzXPNyrkHgtAmZJWyn6YFGo=;
 b=MRCtMibouwrWpRv5D3eWXjp2pMvu4z6biJtuWmiqdHtl1vaunqv+tz0GSGX9otTitItNlb+sV7ZIie+PSdXPkdAbePyXhtTqXf+juafQrmbdyg/AfbW8EMkZOlWEKc7BEljpqMXF/8qc++LWBjGF8KgahIODXT2HhcdaqdNQe5+Y9+16ABr3uiBC/77rgtCquBdiq94ktrZlOQs93WeDC6Ykiz4FV1e+xzqro29hIOo4TkGCHqghCNC+oAAWjZwWAzHc9Fr1rMeIwZ0qonSaXRgWNZFkR7mqpkPFkzHjWbLc5SPUxcLY97cbfG4gEZ2q2b+wi93rS2qttzBxKAWcbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RRVXEZc6bvV4cRdEMdPsEzXPNyrkHgtAmZJWyn6YFGo=;
 b=mOD938FCu947Haqj0V7Xu9pBf7KQXMSfEdNIUWWc+b0dxu4pG3kO/qVy45vsa5OscP9OX6URydkYuhg6MSjcry2L9gsNV8llNfQiJa3Mur9QXsKyRkmk/OfFxNUpUkQvmnjFEKG47evsVSFnltoJGQPCOKXDZ/JMCZs2kPypcMzaqeZsF+q9J+smQu4HVBy8KkCSM52qHuxs1ENr13r8cOBTWRNX3f7nmOgz/0uZRqmvwwaV4DakMkSpGQmLg22C8emILS+K0h6mpBMl9M3IQItAY0pLdYKr2kaTKbVIGfCJZuJV32VsWLZ3NxZULKttfgdy0D/7nRZaoCz/shsgHA==
Received: from DM6PR03CA0133.namprd03.prod.outlook.com (2603:10b6:5:100::34)
 by IA3PR12MB246477.namprd12.prod.outlook.com (2603:10b6:208:70e::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:05:57 +0000
Received: from DS4PEPF000001BF.namprd21.prod.outlook.com
 (2603:10b6:5:100:cafe::8b) by DM6PR03CA0133.outlook.office365.com
 (2603:10b6:5:100::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 18:05:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 DS4PEPF000001BF.mail.protection.outlook.com (10.167.23.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Mon, 7 Dec 2026 18:05:56 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:05:29 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:05:15 -0800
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
Subject: [PATCH v7 16/34] gpu: nova-core: gsp: add the vGPU commands to
 GmcCommandId
Date: Mon, 7 Dec 2026 23:30:55 +0530
Message-ID: <9c9fdc0c49945d4d8cc893e580b184a3a60d7f31.1796642647.git.alkumar@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796642647.git.alkumar@nvidia.com>
References: <cover.1796642647.git.alkumar@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PEPF000001BF:EE_|IA3PR12MB246477:EE_
X-MS-Office365-Filtering-Correlation-Id: 0c4bf8be-e830-419a-1c31-08df548cbe04
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|7416014|376014|23010399003|18002099003|22082099003|10067099003|261102123227099003|56012099006|261026140227099003|261022113327099003|261026121527099003|261028144727099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: jOSKfVxkuShyzmkTzEp5uI+bDislceeEkK5OZxIfq+oc44hiPLpFylvwpM2WyXqq6xKCp9w1MSrf0K0oqv20qIvo1iJ1iYMLUxmHdo17Q7H8kFlb81KruetqUFeNgB8QR2bKsOU30G0whHe+T0P6LHEhA+ZuaRRy5lWwYWbn+hTyMFw3pERxGPhLG8X98hWe2Fz6YYWuEnaTKSDlf5HjCcXhHiifxzDY2WVSG7XZ8TTnFrNPOxX8PKPb7TTZmocjgQ5UCAMCLLs+yO3voQgLgAMcbTC5mLTULcQN7NQaGiGxk5HPtNRZ8aIkKp1C+UbQCf9drMxxw8YvuPieufpjavjVq0zCTUO/DUPTmR8tTf6tRka+KGtkgBSw23CTe0nAWghPobxTjS4ZCtutBsaY1GY/OpLmdN8BD/lZ5/6itIHLvh2AHSK00gDDCkJbRlY5eKvalXzPP3zNxH6uIFvG+cJX1UGv1OFVYIW1NoZQIyf5Ux/4i5VC3gHt/0nD4xV5fsHwaFg1ZJM5j/9u4cOBIJsD0RFn6Z1siFiMh07EgT+AW2oxE9YzYNwfbjy1ftM9imlb91BuVmL5av7YnehS++Y55NWjfsZlyALSMz7c/sT1rxViwqosmaT2AGycaJF26jFTP9E344b00LB7B9QaqQUc3TcWLrQEypzRzqBppe8oFvRAru3v80jNfv4gMdtJZzNfVR7YmqX5mFL405Bygg==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(7416014)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261022113327099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: KeVrzB6lqLdAOjAdUEYe5WE/siIqTv1zfG5qB6vd128q4RarJ4Jr7YbUpftxufC7To3MtBBDU6TTP1SDDCzyWQioweKGdjNSzUIaEO5FISnStAz5GLqOTX7joL7/iKE38ipOStDXBhtgvDqOakrSMaDBkU52lE2ogS/CVklg0Bjz51V7Zjlgv2zQgZZLmrIMwsZASTATmiUxcxMqet4b4BSA/l/ZSks7LWHKWTnwyKg+2nuAjETikPnaDdvwkdlaWxe96aEQ33UWczOs8C9Chlg7pbP2jRfuwS/BAAkwwW8nRUvdmob0q4B+0MUM2ckMkWiLe1rerlIBNEQYyLBVdbMyvgltir5pvMw4fwi2ZshnsNucmhMR32f/GvkUukbJPhNzkw7v3p9OfOXiZcnw9bugYj02WDqivPCr/2LulxWDYDii/LjB4nTFK5k5a35B
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:05:56.8986 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c4bf8be-e830-419a-1c31-08df548cbe04
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: DS4PEPF000001BF.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB246477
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 44365958f87b..706754cf178b 100644
--- a/drivers/gpu/nova-core/gsp/cmdq.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq.rs
@@ -1,7 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 // SPDX-FileCopyrightText: Copyright (c) 2025-2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
 
-pub(super) mod gmc;
+pub(crate) mod gmc;
 // No caller sends an RPC command: GSP_INIT and GSP_SUSPEND replaced the RPC commands that the
 // driver used during boot and shutdown. The r000 GSP-RM still accepts RPC commands once it is up,
 // so the RPC send and reply paths stay, and are built as dead code.
diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index fa2600b0ebeb..7a2a45192c9a 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -716,6 +716,20 @@ pub(crate) enum GmcCommandId with TryFrom<Bounded<u32, 24>> {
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
