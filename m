Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F1E606A330
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:08:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=urk1qhbb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6919410F577;
	Mon,  7 Dec 2026 18:08:06 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012041.outbound.protection.outlook.com [52.101.53.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B70010F573
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:08:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CBhpyxATQVSP4ybRHaNXeI67D7E0/R4zSmPyxDO1XB7QjedgTDsSqWy5DlwTMf/bol+OGPoVm4wDQncja1LeAfbBzjcum2vqHEeuoRwRfQhBjBwpXFbvLvFt1y4SJzUp/I/I75R59NLYMUEMQhcmtpuhtG5bDTrbrhTpLiMrF23dBAnXPEhd2XZQW2bjaXpcmeU/DiQy1/ATf2hZwSJa8iPkCK53BUYNcxMhDiL+lF7Wl6Y6Ja1eBbl4u5o2jIRwCzjCuN7bS9WhQqk8MVcETdwLssK3PPbL3KhYBSOFQ+/CXW/+8H9+jI2/xZjA3ZlKbbQUx242Z+hI0vKdBvAIKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=55UOXnNSKHNxw+L3AwPSIApL9VHD1zkkOCqd94NRtGE=;
 b=I8Xxney3q41cY5HSFG20SWfw/tt5Lkj5uL3wT6KbBjCq79c3iNjfOTutyaLFyQsLclPAUZQyO1PLffQAeuaTs+COHZErO7zw/mcTDeaVdsUuqHYfdiVjdbiZdCi4gMRhktjzeMdU2lT/l0BQy4Hldh+9dZtQUuGBRVimUHJ1fdr7CYPWq1a5idWKtd9yby63uqb8XfoQbCe+AiAXR1wd7aOtN7FC+D4vi3km1Sjh6QqcNDl/WBGG29u+ry/cyhevQErRAUhRrsoM7qZVcdZ9v5s9DpxMQZ5ZtYA29ViReRBlq0ZojO6CeGragGgMSB1eH6fK+Y2tmNXE7VlJGTwOkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=55UOXnNSKHNxw+L3AwPSIApL9VHD1zkkOCqd94NRtGE=;
 b=urk1qhbba1QT0/xH+613dDlh5f7egi5F47w+mdY0+3VCldQLFOVjlRY58kUxNT0UaAHdoLjk5wwRNpX2UR7ofPQU7kad6+XCw59c9jIEMUsF1NQy5zEJ6N9rDlt/6Kzx7Xy+N9SI+y/zMHJD/hccNPcC49Vj4V9jMeFsikxrqNjbD3JohgmavLu9xfqK/pks06/ksE9xU2NUTQFX8qOK03yU6lG9iWGpzj9tEVo4QI6Ec/av3pfXQ/fXXSbw22w/Z5OS1HvkNPoHlbPxgjG8rAWYaSeQQ3u3sZOPHNxR901UuWpxHSI/Hu8tx2N6hbHAOCm2LRwfChr8mK/zBgz7uw==
Received: from CH5P221CA0017.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1f2::17)
 by IA1PR12MB310634.namprd12.prod.outlook.com (2603:10b6:208:5a2::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:07:51 +0000
Received: from DS4PEPF000001C2.namprd21.prod.outlook.com
 (2603:10b6:610:1f2:cafe::26) by CH5P221CA0017.outlook.office365.com
 (2603:10b6:610:1f2::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 18:07:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 DS4PEPF000001C2.mail.protection.outlook.com (10.167.23.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.0 via Frontend Transport; Mon, 7 Dec 2026 18:07:50 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:07:20 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:07:06 -0800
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
Subject: [PATCH v7 24/34] gpu: nova-core: vgpu: add GSP plugin communication
 buffer
Date: Mon, 7 Dec 2026 23:31:03 +0530
Message-ID: <ed9770a31c2ac35e6d71a8e1f02529b468e4a3ef.1796642647.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: DS4PEPF000001C2:EE_|IA1PR12MB310634:EE_
X-MS-Office365-Filtering-Correlation-Id: e6fa71ee-092a-4a05-02df-08df548d01fb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|82310400026|36860700016|23010399003|1800799024|11063799006|261009223027099003|3023799007|22082099003|18002099003|56012099006|261022105027099003|261022113327099003|261021123027099003|261102123227099003|261021135927099003|261026121527099003|261026140227099003|261021121427099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: sEYdDuzVZ7VTl+ZgvkORO81aoOgX4uApiOFaZbaj9K/5jtXRmGjrTKnKl0CojkRtDs76fAsofSrYa9VC+kAE0Gyx2WlSNo/RTLZySjwyVmwxT7KAk8UGbkByvlfB3Pl1YE9r052B22X8+rakFmgv+bzVQcQ27/Wf+39VrziWIEoaPA2s1ST+oHHiIDPOC1q0fIHPy1VitUNj/Pd1TpZSipj8kjwJMbwiHsF7xRn5zF0WA/sUsnE0qNGP5h1G1NjmSCyk+WLBDgoeOpy9+Rw/+NYonRBUDzV7nkMbOL6Tk7pwOPVT+r8WQgyUmIgmqskVUuKswx1MJ1iPtCv5S2rU8YRQV/R5mXQszTd7lWtNN15Hw8UvnXNjTICbu1BDH+V9oZC5gASZOYk04CT6rVFrHpsLLY+7KfO7Xnfv9JCev9U6x79BXt/1BU1/OrXuUx/rCCZnZFrZSr4YaElbPHCuRA/qx+z152Mfwp7UNkrFbfts7GeQdd0AW2IYLbrImAV23l8h8xasM+mHvxl7H2cfMAnQh6+FxvkErs9pbz36MSFoNYyr67rrJMLu/GD1e3KmjJjbeHZdM+mZXw6XYY01A6bAkQtIo8wz7KPBDNMY8L+1Ky6thOop/TNX8UY/cLVWh1mwUgFwp0i3CWcMG4OeCicSo8wfu5AxIH+H5i0KaND/Ag7YEgClN0ZPNAXhA2QbrssJ1RBH52j3LvRmkIpggA==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(3023799007)(22082099003)(18002099003)(56012099006)(261022105027099003)(261022113327099003)(261021123027099003)(261102123227099003)(261021135927099003)(261026121527099003)(261026140227099003)(261021121427099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: PzNBCXMBA0imEX3dcG7lGcLFN7aGxwVj7nfgE3tsPV+P2qiHIs8J47U/IJNodLweB8PEq7Yk+Ix7y7S43EwyuPnfYfNY8nXuNT3V1Fc0+njSATSWiBzAwimT4tCDbAEbUZb+QWY+NLnTV8V4kCtf8PChFZI9SkhdTrsEoXHBLdTWXFaawvSIDMETxcBRVHeD9kA1MUQTMNBFmTeveUYJFC664nlxqoj16BOBqhiJNJBzmcS90TXnD6gyeb0h6PeVfSEhhFktmlWU7knbjx7EHvFoasAiJRP+TeB73Ni3ICkeWM2yz9U2d4UTXeM0ZzNmkyyK4sYLPCSTyv3SrhLYOYqOWYPbBaxNYzDZb9guyDza3RCkGYbP+00EH3tqZNK2uRyDOMtrc8M7dL9qWiKxZgHfN/Qy+OzzEP89JCzmjkToH5CqjRW95F5PmmWP9gBN
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:07:50.9202 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e6fa71ee-092a-4a05-02df-08df548d01fb
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: DS4PEPF000001C2.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB310634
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

From: Zhi Wang <zhiw@nvidia.com>

Each vGPU instance shares a communication buffer with its GSP plugin,
located at the start of the instance's management heap. It contains the
control and response regions used for plugin RPCs, the message and
migration buffers, and the plugin logs.

Describe its layout with a `CommBuffer` type, and add `CommBufferRegion`
which maps the buffer through BAR1 and provides the operations needed
before the first RPC: checking the plugin's boot-ready marker, obtaining
the VRAM regions of the logs, and initializing the control and response
regions.

The ready marker is stored in the control region's sequence number
field, so the regions must only be initialized after the plugin has
reported itself ready.

Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/mm.rs                   |   1 -
 drivers/gpu/nova-core/mm/bar_user.rs          |   1 -
 drivers/gpu/nova-core/mm/vram.rs              |   1 +
 drivers/gpu/nova-core/vgpu.rs                 |   1 +
 drivers/gpu/nova-core/vgpu/fw.rs              |  20 ++
 drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs | 247 ++++++++++++++++++
 6 files changed, 269 insertions(+), 2 deletions(-)
 create mode 100644 drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs

diff --git a/drivers/gpu/nova-core/mm.rs b/drivers/gpu/nova-core/mm.rs
index ee9c7d188842..f6766133ce7c 100644
--- a/drivers/gpu/nova-core/mm.rs
+++ b/drivers/gpu/nova-core/mm.rs
@@ -69,7 +69,6 @@ macro_rules! impl_pfn_bounded {
 mod regs;
 pub(super) mod tlb;
 pub(super) mod vmm;
-#[expect(dead_code)]
 pub(crate) mod vram;
 
 /// GPU Memory Manager - owns all core MM components.
diff --git a/drivers/gpu/nova-core/mm/bar_user.rs b/drivers/gpu/nova-core/mm/bar_user.rs
index 4b5b8a6bee3a..579f88e6fc05 100644
--- a/drivers/gpu/nova-core/mm/bar_user.rs
+++ b/drivers/gpu/nova-core/mm/bar_user.rs
@@ -201,7 +201,6 @@ pub(crate) struct FailedBarUnmap<'res, 'reg> {
     error: Error,
 }
 
-#[expect(dead_code)]
 impl<'reg> FailedBarUnmap<'_, 'reg> {
     pub(crate) fn error(&self) -> Error {
         self.error
diff --git a/drivers/gpu/nova-core/mm/vram.rs b/drivers/gpu/nova-core/mm/vram.rs
index 45b3b323cc62..b1262d3340c9 100644
--- a/drivers/gpu/nova-core/mm/vram.rs
+++ b/drivers/gpu/nova-core/mm/vram.rs
@@ -116,6 +116,7 @@ pub(crate) struct VramRegion<'a> {
     range: Range<u64>,
 }
 
+#[expect(dead_code)]
 impl VramRegion<'_> {
     /// Returns the range covered by this region.
     pub(crate) const fn range(&self) -> &Range<u64> {
diff --git a/drivers/gpu/nova-core/vgpu.rs b/drivers/gpu/nova-core/vgpu.rs
index 90a8539eb480..66a44dff9f13 100644
--- a/drivers/gpu/nova-core/vgpu.rs
+++ b/drivers/gpu/nova-core/vgpu.rs
@@ -29,6 +29,7 @@
 
 mod commands;
 mod fw;
+mod gsp_plugin_comm;
 mod hal;
 mod instance;
 mod vram;
diff --git a/drivers/gpu/nova-core/vgpu/fw.rs b/drivers/gpu/nova-core/vgpu/fw.rs
index 2d32e196a771..84a89c32a77b 100644
--- a/drivers/gpu/nova-core/vgpu/fw.rs
+++ b/drivers/gpu/nova-core/vgpu/fw.rs
@@ -8,3 +8,23 @@
 
 pub(super) mod commands;
 mod r000_00;
+
+// Alias to avoid repeating the version number with every use.
+use r000_00 as bindings;
+
+pub(super) use bindings::{
+    GSP_PLUGIN_BOOTLOADED,
+    VGPU_CPU_GSP_COMMUNICATION_BUFF_TOTAL_SIZE,
+    VGPU_CPU_GSP_CTRL_BUFF_REGION as RawControlRegion,
+    VGPU_CPU_GSP_CTRL_BUFF_REGION_SIZE,
+    VGPU_CPU_GSP_CTRL_BUFF_VERSION,
+    VGPU_CPU_GSP_ERROR_BUFF_REGION_SIZE,
+    VGPU_CPU_GSP_GUEST_RPC_TRACE_BUFF_REGION_SIZE,
+    VGPU_CPU_GSP_INIT_TASK_LOG_BUFF_REGION_SIZE,
+    VGPU_CPU_GSP_KERNEL_TASK_LOG_BUFF_REGION_SIZE,
+    VGPU_CPU_GSP_MESSAGE_BUFF_REGION_SIZE,
+    VGPU_CPU_GSP_MIGRATION_BUFF_REGION_SIZE,
+    VGPU_CPU_GSP_RESPONSE_BUFF_REGION as RawResponseRegion,
+    VGPU_CPU_GSP_RESPONSE_BUFF_REGION_SIZE,
+    VGPU_CPU_GSP_VGPU_TASK_LOG_BUFF_REGION_SIZE, //
+};
diff --git a/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs b/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs
new file mode 100644
index 000000000000..5aa98fdaf7b9
--- /dev/null
+++ b/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs
@@ -0,0 +1,247 @@
+// SPDX-License-Identifier: GPL-2.0
+// SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
+
+//! GSP plugin communication buffer mappings and access.
+
+use core::mem::offset_of;
+
+use kernel::{
+    io::{
+        io_project,
+        io_read,
+        io_write,
+        Mmio, //
+    },
+    num::casts::FromSafeCast,
+    prelude::*, //
+};
+
+use crate::mm::{
+    bar_user::{
+        BarMapping,
+        BarUser,
+        FailedBarUnmap, //
+    },
+    vram::VramRegion,
+    SharedGpuMm, //
+};
+
+use super::fw::{
+    self,
+    RawControlRegion,
+    RawResponseRegion, //
+};
+
+/// Layout of the plugin communication region, located at the start of the management heap.
+///
+/// This type is never instantiated; it only describes the layout of the region for I/O
+/// projections.
+///
+/// r000 layout, with byte offsets from the management heap (not to scale):
+///
+/// ```text
+/// 0x000000 +----------------------------------------+
+///          | Control (boot-ready marker)      4 KiB |
+/// 0x001000 +----------------------------------------+
+///          | Response                         4 KiB |
+/// 0x002000 +----------------------------------------+
+///          | Message                          4 KiB |
+/// 0x003000 +----------------------------------------+
+///          | Migration                        2 MiB |
+/// 0x203000 +----------------------------------------+
+///          | Error                            4 KiB |
+/// 0x204000 +----------------------------------------+
+///          | Init task log                  128 KiB |
+/// 0x224000 +----------------------------------------+
+///          | vGPU task log                  256 KiB |
+/// 0x264000 +----------------------------------------+
+///          | Kernel task log                 64 KiB |
+/// 0x274000 +----------------------------------------+
+///          | Guest RPC trace                 64 KiB |
+/// 0x284000 +----------------------------------------+
+/// ```
+#[repr(C)]
+struct CommBuffer {
+    control: RawControlRegion,
+    response: RawResponseRegion,
+    message: [u8; cv!(fw::VGPU_CPU_GSP_MESSAGE_BUFF_REGION_SIZE)],
+    migration: [u8; cv!(fw::VGPU_CPU_GSP_MIGRATION_BUFF_REGION_SIZE)],
+    error: [u8; cv!(fw::VGPU_CPU_GSP_ERROR_BUFF_REGION_SIZE)],
+    init_log: [u8; cv!(fw::VGPU_CPU_GSP_INIT_TASK_LOG_BUFF_REGION_SIZE)],
+    vgpu_log: [u8; cv!(fw::VGPU_CPU_GSP_VGPU_TASK_LOG_BUFF_REGION_SIZE)],
+    kernel_log: [u8; cv!(fw::VGPU_CPU_GSP_KERNEL_TASK_LOG_BUFF_REGION_SIZE)],
+    guest_trace: [u8; cv!(fw::VGPU_CPU_GSP_GUEST_RPC_TRACE_BUFF_REGION_SIZE)],
+}
+
+static_assert!(size_of::<CommBuffer>() == cv!(fw::VGPU_CPU_GSP_COMMUNICATION_BUFF_TOTAL_SIZE));
+static_assert!(size_of::<RawControlRegion>() == cv!(fw::VGPU_CPU_GSP_CTRL_BUFF_REGION_SIZE));
+static_assert!(size_of::<RawResponseRegion>() == cv!(fw::VGPU_CPU_GSP_RESPONSE_BUFF_REGION_SIZE));
+
+/// Physical VRAM regions containing the vGPU plugin logs.
+#[expect(dead_code)]
+pub(super) struct PluginLogRegions<'pool> {
+    pub(super) init: VramRegion<'pool>,
+    pub(super) vgpu: VramRegion<'pool>,
+    pub(super) kernel: VramRegion<'pool>,
+}
+
+/// Ownership state of the communication buffer's BAR1 mapping.
+enum CommMapping<'res, 'reg> {
+    Mapped(BarMapping<'res, 'reg>),
+    Unmapped(VramRegion<'reg>),
+    Failed(FailedBarUnmap<'res, 'reg>),
+}
+
+impl<'reg> CommMapping<'_, 'reg> {
+    fn region(&self) -> &VramRegion<'reg> {
+        match self {
+            Self::Mapped(mapping) => mapping.region(),
+            Self::Unmapped(region) => region,
+            Self::Failed(failure) => failure.region(),
+        }
+    }
+}
+
+/// BAR1 mapping of the plugin communication region in its management heap.
+///
+/// See [`CommBuffer`] for the layout of the region.
+pub(super) struct CommBufferRegion<'pool, 'res> {
+    map: CommMapping<'res, 'pool>,
+}
+
+#[expect(dead_code)]
+impl<'pool, 'res> CommBufferRegion<'pool, 'res> {
+    /// Map the communication portion of a plugin management heap.
+    pub(super) fn new(
+        bar_user: &'res BarUser<'res>,
+        mm: &'res SharedGpuMm<'res>,
+        management_heap: &VramRegion<'pool>,
+    ) -> Result<Self> {
+        let region = management_heap.subregion(0..u64::from_safe_cast(size_of::<CommBuffer>()))?;
+
+        Ok(Self {
+            map: CommMapping::Mapped(BarMapping::new(bar_user, mm, region, true)?),
+        })
+    }
+
+    /// Returns the MMIO view of the communication region.
+    ///
+    /// Fails if the region has been unmapped or a previous unmap attempt failed.
+    fn view(&self) -> Result<Mmio<'_, CommBuffer>> {
+        match &self.map {
+            CommMapping::Mapped(mapping) => mapping.view(),
+            CommMapping::Unmapped(_) => Err(ENODEV),
+            CommMapping::Failed(failure) => Err(failure.error()),
+        }
+    }
+
+    /// Return the physical regions occupied by the three plugin logs.
+    pub(super) fn plugin_logs(&self) -> Result<PluginLogRegions<'pool>> {
+        let log_region = |offset, size| {
+            let start = u64::from_safe_cast(offset);
+
+            self.map.region().subregion(start..start + u64::from(size))
+        };
+
+        Ok(PluginLogRegions {
+            init: log_region(
+                offset_of!(CommBuffer, init_log),
+                fw::VGPU_CPU_GSP_INIT_TASK_LOG_BUFF_REGION_SIZE,
+            )?,
+            vgpu: log_region(
+                offset_of!(CommBuffer, vgpu_log),
+                fw::VGPU_CPU_GSP_VGPU_TASK_LOG_BUFF_REGION_SIZE,
+            )?,
+            kernel: log_region(
+                offset_of!(CommBuffer, kernel_log),
+                fw::VGPU_CPU_GSP_KERNEL_TASK_LOG_BUFF_REGION_SIZE,
+            )?,
+        })
+    }
+
+    /// Return whether firmware has published the plugin boot marker.
+    pub(super) fn is_plugin_ready(&self) -> Result<bool> {
+        let value = io_read!(self.view()?, .control.__bindgen_anon_1.message_seq_num);
+
+        Ok(value == fw::GSP_PLUGIN_BOOTLOADED)
+    }
+
+    /// Initialize the shared control and response buffers for plugin RPC.
+    #[expect(dead_code)]
+    pub(super) fn initialize(&self) -> Result {
+        let comm = self.view()?;
+        let control = io_project!(comm, .control.__bindgen_anon_1);
+        let response = io_project!(comm, .response.__bindgen_anon_1);
+
+        io_write!(
+            control,
+            .response_buff_offset,
+            u64::from_safe_cast(offset_of!(CommBuffer, response))
+        );
+        io_write!(
+            control,
+            .message_buff_offset,
+            u64::from_safe_cast(offset_of!(CommBuffer, message))
+        );
+        io_write!(
+            control,
+            .migration_buff_offset,
+            u64::from_safe_cast(offset_of!(CommBuffer, migration))
+        );
+        io_write!(
+            control,
+            .error_buff_offset,
+            u64::from_safe_cast(offset_of!(CommBuffer, error))
+        );
+        io_write!(
+            control,
+            .guest_rpc_trace_buff_offset,
+            u64::from_safe_cast(offset_of!(CommBuffer, guest_trace))
+        );
+        io_write!(control, .migration_buf_cpu_access_offset, 0);
+        io_write!(control, .is_migration_in_progress, 0);
+        io_write!(control, .error_buff_cpu_get_idx, 0);
+        io_write!(control, .guest_rpc_trace_buff_cpu_get_idx, 0);
+        io_write!(control, .attached_vgpu_count, 1);
+        io_write!(control, .is_gr_init_done, 0);
+
+        io_write!(control, .message_type, 0);
+        // Replace the boot-ready marker with the initial RPC sequence.
+        io_write!(control, .message_seq_num, 0);
+        io_write!(response, .message_seq_num_processed, 0);
+        io_write!(response, .result_code, 0);
+        io_write!(control, .version, fw::VGPU_CPU_GSP_CTRL_BUFF_VERSION);
+
+        Ok(())
+    }
+
+    /// Invalidate the PTEs and release the communication mapping.
+    ///
+    /// Failed unmaps retain their resources and original error without retrying the operation.
+    #[expect(dead_code)]
+    pub(super) fn unmap(&mut self) -> Result {
+        match &self.map {
+            CommMapping::Unmapped(_) => return Ok(()),
+            CommMapping::Failed(failure) => return Err(failure.error()),
+            CommMapping::Mapped(_) => {}
+        }
+
+        // Keep the backing borrow while transferring the live mapping into its unmap operation.
+        let region = self.map.region().clone();
+        let mapping = core::mem::replace(&mut self.map, CommMapping::Unmapped(region));
+        let CommMapping::Mapped(mapping) = mapping else {
+            unreachable!();
+        };
+        match mapping.unmap() {
+            Ok(region) => {
+                self.map = CommMapping::Unmapped(region);
+                Ok(())
+            }
+            Err(failure) => {
+                let error = failure.error();
+                self.map = CommMapping::Failed(failure);
+                Err(error)
+            }
+        }
+    }
+}
