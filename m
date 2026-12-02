Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86939606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:36:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bIJEopRA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E502610FF2A;
	Wed,  2 Dec 2026 08:36:26 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012059.outbound.protection.outlook.com [52.101.43.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 88FE110FF2A
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 08:36:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ogSfNnDEtwCvy0cIpHGfndgrbnEjobnGIDZuJFONYs9SVJgMVGtUxOU4QC+jDX3zJGx5wMdVwUrDUdQi/rVu2XOszF0MY87zIYkrm/WqV/tN7CZyIo2Tb58cMhGzVRfmv9KFsu5TizgxXMX8gPwjWnr6ACLGlseBYLCEcJpmDFi7jcU1reLGoPSs+OhPlaKvRxf3ol7MH6cHsF76h07ZAR/QB3v3JpzKa9ivZZiMGOdPGlsVNv8GoIDU91a1yLrl7gtEkMpwenseNvN6sdmOuqBKkkLPuH99i0FX+fgK6SFGsvuIBNVgh7ihZwpgxjPjZEKGrmdqnXtp+fkeZSg6aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RRVXEZc6bvV4cRdEMdPsEzXPNyrkHgtAmZJWyn6YFGo=;
 b=xFEtJQlfELo4XgRfrmpViqwh4uddl5qCDpHANV1/LBTWzrTo6hynmlBXX3lG4K9BAg220ig1R1nQZfnnAJH0+9pjoaS8zjuvUFIm9SQ5YeZ3PmpGoyadEttWqt3gg0UUjz0w9AcxWOSEV/eMZ6WtZlyuHXircd4LDzQIGgiRJ9pQes56/PbxoesmpDDldfdVpdyjGY7a0V76MvqoFKjU4b3xPdLfBDuaqmvlLJ955LAOf7ifuBhIJ0Ld8XyilGcQlgmKd8ni9umikOG1tYvE4sUIPIhKaRks7MGxlbIjm8DIQYANv6aYqwWUbyyYa6L79lui/gR/yeHN/XRRH1G3NA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RRVXEZc6bvV4cRdEMdPsEzXPNyrkHgtAmZJWyn6YFGo=;
 b=bIJEopRA/xqe28K0tzes5rX7IfQWbnZSs4WJY5mXea5KJe1vwdFghK2NnveBS/Efdbh24Yxzd1xgzCH4XHsI/wPHv/pPiO+i+K1ISRzca2N3h4bxdxr/Ij8mANb52+yrtx8UgCUHxiCho0Ym6QlPjZFdH81BkKWiRGRf3Y7MPfom6gq+G/z24u4SO6RV2Wglex506RHrJ2oEExcfGNPMipPp2ZuTlbxk0sqerOmW+HUp+enhtksoV+q1LaMm3AbXvddobwZ/U+OwGcUu9A20/oEEHU0otzdWSpyBAYyKbHq+O29v6gMLeqMWbKFCHk5oBtEO00N98T5akLwAouWsbQ==
Received: from SJ0PR13CA0085.namprd13.prod.outlook.com (2603:10b6:a03:2c4::30)
 by SA0PR12MB4400.namprd12.prod.outlook.com (2603:10b6:806:95::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 08:36:15 +0000
Received: from BY1PEPF0001AE1C.namprd04.prod.outlook.com
 (2603:10b6:a03:2c4:cafe::6a) by SJ0PR13CA0085.outlook.office365.com
 (2603:10b6:a03:2c4::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.5 via Frontend Transport; Wed, 2
 Dec 2026 08:36:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BY1PEPF0001AE1C.mail.protection.outlook.com (10.167.242.105) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 08:36:15 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 00:36:00 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 00:35:46 -0800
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
Subject: [PATCH v6 16/34] gpu: nova-core: gsp: add the vGPU commands to
 GmcCommandId
Date: Wed, 2 Dec 2026 13:58:40 +0530
Message-ID: <617cccef5b6c56c4aa630762a3aae6cd301c5a69.1796191007.git.alkumar@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796191007.git.alkumar@nvidia.com>
References: <cover.1796191007.git.alkumar@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE1C:EE_|SA0PR12MB4400:EE_
X-MS-Office365-Filtering-Correlation-Id: 2ec533f3-3871-4b14-09bd-08df504f540b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|7416014|376014|82310400026|36860700016|23010399003|11063799006|6133799003|261009223027099003|18002099003|22082099003|3023799007|10067099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261026121527099003|261021121427099003|261022113327099003|261022105027099003|261022075727099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: 6Bhv02ZPbW5cULGinfjD4wHqzLcmJUcBXzg3bM4klu8jDfCNLRPOuc27vu9giNIuPnTVZ1Cw9c2fIQe9AE4Z/bLQY8BRwZns6d5tr6H3jA6qNrYY/4Kk/l8RGCwEiUmYS/nFC40FyJRsFQZ2Aanivsy719CVOkhup4fgeV594m3KceQscCYl0M4EUrvnYdbP6Pz20KMMSmts0+AKMaWiVD5piajly9iOdVvQj5FA89n/ZOOOzOGPKAXHs4yiqXr36/ScNqA4xijaEuRwvUcd/CY68LpSAEuOjgeCUgnW5l3a8SaEM5ZegqQ2+P1xVWe7rZxJBWMV+cUCZKZG3IkwMVf+y5Wpw1W/LIZSlWeervljWZEqBVhn55vsrnW/5u7CMAm0zfRXPoagmd60JXu3JJLFT3FHz48qc4b4A4aW5Ll5i6KZFYS8/sOyKl7YetXL5lbYN5ujedi8zh+Vi8fkrKVe7Og1TFDO0lXhK4H8pVvtjk1mUAESTz+6kzbQLBcgz6Q/vw3baTUUgKfXRoLl0lKZPPfm3vdBa78HrzBL7YlpOfQL62E+0rfMwId1YhrLmyqSfbXqHWVz/K90PjtFhC/kcMBKyiX+Mt85IPKl2mrE8YzZwe7k+KmRNb7804rcxkfGnuIHlHqcUY7VadRbgwGC1T83iZApzwKM3MZrqHwJi9rWAGF1MPdpq5AEebqE/Y9LALqABZX4utcka4ADpg==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(1800799024)(7416014)(376014)(82310400026)(36860700016)(23010399003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: fnVmnowyoG7I9BFUO9QxgRPyJikibrTj52jKCyHoIK6uU3nsj9IojzuQHdYloYNEqDgWFnudJBx0H9Wo4ZXfeulUdoMOLai6/jkFKpX00s1NCS/2NubCcpQBu2Fqutz25FTzEOqf02PNRRyhNokGS/O5QxB8ezL6LO+UmO7iBA46Nh/ShGGrMTfnJ85OcXp6yygipYvEwsxWiAo5EF9butfWt6lvBC1RSr+QClGcVE3VpgQauUFczbEjbem0jz/Hh079txoPFKv2k7eF2xNdEqkgtQVuMvnh2PXHX/DDaflmLEZRuJ6DbOaEEWX0uvDnFs24z8iaNTqM2O6mciRiltTFnf51g49oveEx3XfSrrUe66mWdkYRU+V2cLsRLn9P2rY/8Y/BQQxoRlFKLJyR3BHH0c9ct1ht7TJIYmDrtG5VgGe6eUme6jAcN/ayHL2V
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:36:15.2296 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ec533f3-3871-4b14-09bd-08df504f540b
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF0001AE1C.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB4400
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
