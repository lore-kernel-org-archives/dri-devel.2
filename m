Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A42606A682
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 13:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mfVQKD1q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E8CBF10F601;
	Tue, 29 Dec 2026 13:58:01 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011039.outbound.protection.outlook.com
 [40.93.194.39])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 75CAB10F601
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 13:57:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rYUtlLwHKR5yDMchxToDUgr1DaXDzi1ZaVuRfTiA8YJPltJLdhjRcOBbLFVqpRyCm6gFbbA6niS6beI/qCgPfKdyM5kzZ5Thuz5MrrAFU+TJ0LBbVXBJIfJ6ldyI4yEbJDp6umeuIe1Zks4WIzvnho06QsM+DaSh1H5ZCcfNnVxUceAv3hBOy4EujFO1NFgXIlajKg2xzaPAlyctDQXf7CJmysxxT1n71LlsKuPEJ8Th2QNm+z+Oq/SJl4mVTHVn++5sG3N+YMIdpnZuIgxGpKuF21wrbUPhh87OKd7w0stDzbu4JMHsEXsxlii3v2RsH7iNqYzHqi4AnKJdaGIArQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LeiKRHuqLBvrec38RwbDh/fNarmoqZhNIGE7j77j7T8=;
 b=YF0FY25tbtKE3lTmSSlTB44PVxZKQaSO1PUrIbUUL+vuQ3dLyWvRabF0w5PzsCwKtxEv+OOcYgRAh39WtTLKzKxzrLMXN4TKm/oGDUP3i0+jxHZHAkdht7yGyBelh9L1TeaM4xadVxStVPXudfdxOBwYGByjx11j5JSPO4anqtcscNuaPd+9jqRgBGbEfKeHuFx8SsRyNJidqc3M/CAG4sPuMXJoHYLPeKw4cvp8RNh4nXhz41vd73ua/UoAkGgl8hEkrAudyCerxz10kl9aGpBShHE0IupJ6aJT3HjGa5AYVfpJKJYZFR+3cUyGOfzbErRxpGyBz5miDM7CYXiawA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LeiKRHuqLBvrec38RwbDh/fNarmoqZhNIGE7j77j7T8=;
 b=mfVQKD1q5iPhvkOse4fwdJOIAF7WtYV4a7pln6rQDxxQxZdkCh+s4CzNGbzAETb57hznulvb5iIUftcSQKp1WOpvk5f0RJC8Ij00L6jJ8nOCPYzRasug2FH2PzOMw74A0O/CbkypY9H29jLZuEcs1VoCmvWzSBXWEIZO0n4zBDpC//fohEXAiLj4lYRp6IpRWkPOjGsZ/MDC3H5HDr+uBb9Q1JOSBah0JuMRsfOmpHoMvdkFxZ9qHJB5XhN3DsEAz5ZTD6R7Hzo0deX6FwAP4NRa10p5Jh8jDM17USTn3i5WfBPtvap+tu8x2DLYnYLL8Jrt/gf2p3PJRkKMvjQLzQ==
Received: from CY5PR19CA0068.namprd19.prod.outlook.com (2603:10b6:930:69::8)
 by MN6PR12MB8589.namprd12.prod.outlook.com (2603:10b6:208:47d::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 13:57:45 +0000
Received: from EA8PEPF0000000C.namprd05.prod.outlook.com
 (2603:10b6:930:69:cafe::21) by CY5PR19CA0068.outlook.office365.com
 (2603:10b6:930:69::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Tue, 29
 Dec 2026 13:57:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 EA8PEPF0000000C.mail.protection.outlook.com (10.167.249.235) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 13:57:45 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 05:57:31 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 05:57:15 -0800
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
Subject: [PATCH v9 10/29] gpu: nova-core: gsp: add the vGPU commands to
 GmcCommandId
Date: Tue, 29 Dec 2026 19:24:03 +0530
Message-ID: <7d83859065e55af7489837322857a6cfa82409b1.1798550026.git.alkumar@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798550026.git.alkumar@nvidia.com>
References: <cover.1798550026.git.alkumar@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF0000000C:EE_|MN6PR12MB8589:EE_
X-MS-Office365-Filtering-Correlation-Id: 704e2798-9396-4e82-6e0d-08df65b3b6de
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|261223233116899003|376014|82310400026|7416014|18002099003|22082099003|261102123227099003|10067099003|261026140227099003|261022075727099003|261022105027099003|261022113327099003|261026121527099003|261021121427099003|261021123027099003|261028144727099003|261009223027099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: Y+FzHPHiSREX5SgNc9tyTNLXLiI/di44q/4ar+FfLDUUQniF2yHEiEr39F9G+4uEiIe4gqAO8U8f/NY2SYAU9s7wMLiqBt2+898TYEsI4Il6Q6xhZoqqyt6hQG+BeWM5uIuWqJgOyAUyQijE1ltFqypcb19e1Up0IXTLY4rqi8DaD6A5eUQ8+x2LmzWzc1+Y7IvKqK/oHZI8jvJelETUQnGcy+jRAfmmCmXcR8wBxUyauSFCNlVJHwmVCUBaMJpr3Mdx0u4ePJz3HVohJHS0u0Xzfr1OUTLKygntyuVQHvwZwxfq9brUQiC8goio5qllFiGvhmsa+JcrBRcYorHgorZ18Lok6GmyHaVcYKtDO4WCu6+xJ9RhFZUMYvJZPp1mW1WcaUM188xjsH7fPmo8xRPJrV5oWzmGFgIKMbMZOvwNbwTvrlTsWYh9hdKTDpcMtv9CRIJHPUaZcnP5kEQBHImAZl6YTzqe3tVzhhUiK/9jm0SvIPr8c10x5PDJkcSMbBgqI7g8MOAvtNjliELDdLy9vHmZEGt5Q5LRUQk9YI/Mmk9wcue7vXuJZjEAPZlMTe0iPu0IXrgfPeEs3wREFlKS9ZA5F76kHTQuCbgde4ZOFSod4e05wnHv19twu5QEAUYHXQ2TqwQS/GrWlln+nyz8HpbW8ZW8p0oxNibCJiDujUrn4w/3yWDdMRrBKbKK/b8JpJAU11oYCIQF+Cv7GQ==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(261223233116899003)(376014)(82310400026)(7416014)(18002099003)(22082099003)(261102123227099003)(10067099003)(261026140227099003)(261022075727099003)(261022105027099003)(261022113327099003)(261026121527099003)(261021121427099003)(261021123027099003)(261028144727099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: rTgqDCJEAMfpw6WSn3i9FB6idJ1yaWS7eEwb1pWtLS/e8Sp8phzKlDOapHhla3hL4uT++WplFm+Bs6Ly9RcZ0BmEK8ugqWcRdxQNswyTXi3Z5CB/5Jas5gwslwS3FOOIeEZbss6Z83PdtwWpkgf6hrM8V/gASxk4M09bMA9k8TiwWss0NYeBYcGnfpFgbUs6rGmI5oyd7YR4ljZJ6s1w0rsqDIf/GHQhKANBRXwkJjVeKNGZ59SJuCV6Cuelf549jX/IefN5LjfkJz1GW7hc6rfhwR+a9WbMtI+tuWEB9MN3VdwUP0ZUdvxa+c0Um7zos5acJhaejJ79pQfOB/e0m7ayEZH2KLauu1D0MYDiwlt1UIgS36sSEH4cJbXxmjI4AwqVl/aY8Prpq1YmQmrftvghSULooHc12Hzr0jb3d/Jd35wPGLQHaqdagpbocfwq
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 13:57:45.0811 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 704e2798-9396-4e82-6e0d-08df65b3b6de
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: EA8PEPF0000000C.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR12MB8589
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index e730353a06b7..cf77570e10ab 100644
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
index d712d86092d3..c811f0e91be0 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -658,6 +658,20 @@ pub(crate) enum GmcCommandId with TryFrom<Bounded<u32, 24>> {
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
