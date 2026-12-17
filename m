Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6381D606A33A
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:51:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HjuTMf45
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BEF7F11333C;
	Thu, 17 Dec 2026 18:51:31 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013027.outbound.protection.outlook.com
 [40.107.201.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 16F0211333C
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:51:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hA6MYfnwcMfOJ/+PHKRcDQY1crAfT2MHaMP23+ySC0NZxkFDT843PiRbSF/aSNmiuD/QYW3sZawHHGJ2WqJ0SYVRgoqjjbznbnA6FOPlGmc1Lx03gmxCx3Y/LyeeW0Y9QAPoAxLkP/b9mFEagiozRIUGSla6NCi/O/oN3Mk1fi0uCcWA7uFADTbjsYJP4y6SZTTFuQbaHVGKG9GKjAQBG4XnzUUTN0N45Jv0aI6IYu2a2+usjjzZ1wWTyVY9x8pGpiGETsbHA17Dq2IUI6V1Iwjxeb4/t9La3gzt2nyNNr7kPU2g7zslMEhSuO3NYafR2aAdAlf8MC3XwNufsCI1GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CE9NusamI3rVlUwJMI0zOFewyCj4bJ49OnaKUtoGCFc=;
 b=XNI+GMutGW96LqSl+Z0gv/S710WY2ooFUjWeba5KpAPVudhfrdQV9+n1bxPXi4GAg/0ZrvUYH47tBJTlwjZCIx4wQzwDphAoLZiHwHfkBpldbK8YRHE3/Vghu+1M061ZhEmXFQ95WF5ETjAovC4GlwNSZaHJrothG0E9KBqZEnFE9YlPZqxjmlSWNrwUzB81ya5pDHbYtfYB+mGXRFCeLm3LugpYc6ExCqihlXPjMXLKgRkB+Vc4KnpnbvtYyJXsP9kf/l4FG8hNKFhHBstHpmedaCzhV3/kOHcitpYY3Zsk7QER1ZLQW3pSCI8rZvft21JKezU7BuYOlqCVSaIJCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CE9NusamI3rVlUwJMI0zOFewyCj4bJ49OnaKUtoGCFc=;
 b=HjuTMf45upTXKwNWMjede6MFoJKAt+ct3LftMbnce2znSbCxBrFHKp4cDRkHBA83O6TsJLisgvDXxoglwhnSggk0n8QXIqmQY0AVoZCQOx1xzHpicylXdvvdngwQ+7sOcgPDqTe0JYQYUbPmRPZGE2aRfA7iIfBmxNnRJYj9XIQfAtQQud0l90EIxEG6+/lR+YDIrLrY2LzMWrfZ4vznDhlPPjZwZCpmG+UMq4qEQy1YI7ngQTrJIjq30PA3goalpimaH1fnIPyEYz/bG1RpOpwtir7W3rqxrSjyd8IKrLeWdjdjxKjsJUO7226hi32c3f5NmBcRa/1ha/H5h9VIGg==
Received: from CH0PR04CA0109.namprd04.prod.outlook.com (2603:10b6:610:75::24)
 by IA1PR12MB6092.namprd12.prod.outlook.com (2603:10b6:208:3ec::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 18:51:18 +0000
Received: from CH2PEPF00016D4A.namprd02.prod.outlook.com
 (2603:10b6:610:75:cafe::3b) by CH0PR04CA0109.outlook.office365.com
 (2603:10b6:610:75::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 18:51:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 CH2PEPF00016D4A.mail.protection.outlook.com (10.167.244.119) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 18:51:18 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 10:50:56 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 10:50:41 -0800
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
Subject: [PATCH v8 22/32] gpu: nova-core: vgpu: add GSP plugin communication
 buffer
Date: Fri, 18 Dec 2026 00:14:30 +0530
Message-ID: <346c69efb6052f9262cb1c4fcb42f1f07087acb5.1797530386.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4A:EE_|IA1PR12MB6092:EE_
X-MS-Office365-Filtering-Correlation-Id: 9611b8db-17d1-4f12-aaf8-08df5c6ebc82
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|7416014|23010399003|82310400026|30052699003|1800799024|18002099003|22082099003|261021121427099003|10067099003|56012099006|261021123027099003|261028144727099003|261022113327099003|261102123227099003|261026140227099003|261021135927099003|261022105027099003|261026121527099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: /lXjXYRsip/krLKaS0NhKgy//ntDFAtt+3xBQNZvzePIY6ODKnZdaNLDnaNbTOaoW9bDw4doUU/UMnSuV/xHhpzWL+LVxjc/TaUINPhnGuePgOBSk42SeyJ7HuuYC9fBpHZ9jWCKjXh8h+JA3c/JsKnt8NKqXYcqXof87ANktP/5MLxtiLXNO5TN0MVyPhi2Ki407njHG2fWJENQTBmNDQdcg0cz+7NykaEg42niwRa7BN2eUvCKaFDOkDFpWAP9BqcZGtX+zN5EZxsXqBB6BxNagD9KyN6oFq1mL49+umTt1djjnppBqJfc8zycu0DzxOU5XXftBcjfVAmzLMbN4wQK8E3fmr02WxetQ5GZ1SoqoQgcHFDPtrQSMgz//sHEkkxWxDpqPCF24iIasm9lJZ6XbLOQ2n6R8Cr2v4ZoApsuO6RoGO/1uKq91mq+TP3EhmWHfveieyQZmxgANwq0AQMdSXzTPwqBDLsc8nOY2jx0APxpad6J3A6tRPLqYFtrw3FCHG54w6cyWbim4SVQx9g2kQSC3dWjuJFlU0MQWTCMSMZZ2slKqK+c0Mvr19bPYA1+lGZ9OyLji5Etol5wPt/OinAjwZ5ybXHscJF4lF9uOQW9c860uqpbiUJ+DcYAooV85wdTMv/RU6c5hApV8U1rxS9HPBQNqI3N2OXnTxaZ6wu8HPQ2Qh9HLvZGNfinXvCOrJCUzteCoeYCBmx6ZA==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(7416014)(23010399003)(82310400026)(30052699003)(1800799024)(18002099003)(22082099003)(261021121427099003)(10067099003)(56012099006)(261021123027099003)(261028144727099003)(261022113327099003)(261102123227099003)(261026140227099003)(261021135927099003)(261022105027099003)(261026121527099003)(261009223027099003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: oo/nOyKdd8atNxSF1Xj3N/r6ybPSozoSm/X3r8+/n1Seiaw5EvytZeH4O70p/SjP1naW4GHNYiX5amCSPRgi0uw9YKUeHMaPeTBl7/hA3DCezSO10Pc5shS2PJnwyD9Dkc1lMaETRA74qVlSoTZB9To4R4lqD2iOcFrsc1LAgWdnuydTw8jgf3bC6RYQGDtHH4TG9zvop8H69parOo6iU5oOKkA80VRuszwJWe58q+2IvRzlmXdnlW5mgVjsVQc+tV8PwcHohvpcwxKpT6dqzowYXh0spGnxy2JVJtNBQ3kHplFRzTwpGOmFoUFRGWqHaT7zwBpt+0LX7BsNYl8su4BOTbCaZzYNkmPQSi3coR68TZ2StiGSTJ0wlpHjxlyEs5Jm5Ry1n9pAgi8LAa4u/RlfsbgxLLINKUTvTiEflqmyWorgwj8yZKU1eY+NXCgO
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:51:18.7592 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9611b8db-17d1-4f12-aaf8-08df5c6ebc82
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF00016D4A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6092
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
 drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs | 250 ++++++++++++++++++
 6 files changed, 272 insertions(+), 2 deletions(-)
 create mode 100644 drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs

diff --git a/drivers/gpu/nova-core/mm.rs b/drivers/gpu/nova-core/mm.rs
index 9592078efd65..430286cb31aa 100644
--- a/drivers/gpu/nova-core/mm.rs
+++ b/drivers/gpu/nova-core/mm.rs
@@ -90,7 +90,6 @@ macro_rules! impl_pfn_bounded {
 mod regs;
 pub(super) mod tlb;
 pub(super) mod vmm;
-#[expect(dead_code)]
 pub(crate) mod vram;
 
 /// GPU Memory Manager - owns all core MM components.
diff --git a/drivers/gpu/nova-core/mm/bar_user.rs b/drivers/gpu/nova-core/mm/bar_user.rs
index 619ba6393a65..3a441b20d74a 100644
--- a/drivers/gpu/nova-core/mm/bar_user.rs
+++ b/drivers/gpu/nova-core/mm/bar_user.rs
@@ -219,7 +219,6 @@ pub(crate) struct FailedBarUnmap<'res, 'reg> {
     error: Error,
 }
 
-#[expect(dead_code)]
 impl<'reg> FailedBarUnmap<'_, 'reg> {
     pub(crate) fn error(&self) -> Error {
         self.error
diff --git a/drivers/gpu/nova-core/mm/vram.rs b/drivers/gpu/nova-core/mm/vram.rs
index 7148ecef40dc..5cc8c9f0f4c8 100644
--- a/drivers/gpu/nova-core/mm/vram.rs
+++ b/drivers/gpu/nova-core/mm/vram.rs
@@ -118,6 +118,7 @@ pub(crate) struct VramRegion<'a> {
     range: Range<u64>,
 }
 
+#[expect(dead_code)]
 impl VramRegion<'_> {
     /// Returns the range covered by this region.
     pub(crate) const fn range(&self) -> &Range<u64> {
diff --git a/drivers/gpu/nova-core/vgpu.rs b/drivers/gpu/nova-core/vgpu.rs
index f66d87206eb3..1196514c7edf 100644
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
index 000000000000..da4ff0e8ce59
--- /dev/null
+++ b/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs
@@ -0,0 +1,250 @@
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
+    GpuMm, //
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
+        mm: &'res GpuMm<'res>,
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
+        // Complete the posted BAR1 writes before starting the first RPC.
+        let _ = io_read!(control, .version);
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
