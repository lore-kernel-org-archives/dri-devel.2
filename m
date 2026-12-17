Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA03606B969
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fZNXUBPT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AFD4F11333A;
	Thu, 17 Dec 2026 18:50:45 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011022.outbound.protection.outlook.com [52.101.52.22])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 57EB811333A
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:50:39 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Dn8uq3q1QaiPJApLdIQpXH/3R3ujiJAnRJHdosq51htQ62xs+3WoBu1QiosrBsSt9tAB3tXilHMRXN2ODAheMWYl/rfJDTOeKZbim17BPiQb2EaZXFkyu2yi4akaFaT0vkw3PUPXEpzR0kWTDtWeImpfzshZ+jK08XEcINo5K+XPFLWB4CYJCXGr7GL5SHeG8fzdwBkH3VdHcewij3xFRIdnNkcDN8I8cbpXcpLHtsZi04JIq2GVTacM54mZq0rtrenTzgurM30+bThqaHAiRrJ0kteFWpnixbEDcky5InlIkhdXESoop+0v0AmQ5MbT4rKfschfMaVV/uSUrSfh8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pYFJOXkpL+DzaO24e9BWVGOYFjqA0NGnu/fkeMa6O6k=;
 b=TYTy4ePZPXI4TmE9qcm/M9PzDaPKGbB1PFsFFqPgUn44S41PTSJfjnoxOO/jyQlsAxsS3NogcC0Ov2q+52dRJfsgdfGexH8mW6uAeddfnUAKgCfd9yKVpoM1FP+8e50N8c4U1l4nwY+lbmv97wC+oYBqBXAb8N1OFJtQ3H1U9YE0qkFahNGRFT7idL0QKJlB+OeIQ5TRvWIDfDOesYjPquGObWjgoFZA0xrY+eRowHBnw44JZ3d3kxvPMhIHHD8Q3J+tlZ4gtY6TGFrr/U+nCQxF61+MjKs8/ShuXkwLpc4D63MqX02YPUl3lTHhSn6QqhMrwCbxqt2MDlzL3Z9Pug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pYFJOXkpL+DzaO24e9BWVGOYFjqA0NGnu/fkeMa6O6k=;
 b=fZNXUBPTUB+YiAhP1HDlzSVq0uO53GcUxMJB4CYcB6u7hxqXWGT3FHk6/NuyMw9Ee3KstVDk4fim5GKHRyo2BwN7at8r0utVliP8m3nnoc7EQrRi/2h8kLT4pz540zaCI/XrqNvnptVsojthQ1ETub3iKO7Hru6Z5JY1++guQOTd+WQl0UlYQDkrv9F67xwr4wBWC9mGA6pcB/j09/u22uoWQOG1P8oI0+lcb6cdHOS41Uh6zhfj3RRzQ+0jxRIv7mc7wTf6o4DaafYOK1OFglCMq+pYfPp2n3qZJyzfA9naOjTRhP49xUOaNKyjJOPAoYC283FPhwu5Y2E8lTBG8A==
Received: from CH5PR05CA0013.namprd05.prod.outlook.com (2603:10b6:610:1f0::26)
 by SN7PR12MB6789.namprd12.prod.outlook.com (2603:10b6:806:26b::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 18:50:29 +0000
Received: from CH2PEPF00016D4C.namprd02.prod.outlook.com
 (2603:10b6:610:1f0:cafe::39) by CH5PR05CA0013.outlook.office365.com
 (2603:10b6:610:1f0::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Thu, 17
 Dec 2026 18:50:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 CH2PEPF00016D4C.mail.protection.outlook.com (10.167.244.121) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 18:50:29 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 10:50:12 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 10:49:57 -0800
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
Subject: [PATCH v8 19/32] gpu: nova-core: vgpu: query VF assignments and
 properties
Date: Fri, 18 Dec 2026 00:14:27 +0530
Message-ID: <dd3b86ebc120bad468a8795345808744aebe8498.1797530386.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4C:EE_|SN7PR12MB6789:EE_
X-MS-Office365-Filtering-Correlation-Id: c79940f5-4dc9-4c48-a2da-08df5c6e9ef7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|1800799024|36860700016|23010399003|7416014|22082099003|18002099003|261021135927099003|10067099003|261028144727099003|261022113327099003|261021121427099003|261009223027099003|261022075727099003|261026140227099003|261022105027099003|261026121527099003|261102123227099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: HSEm5c9Z5yzEAppjAaee2htlx9+I/okoJqhZyh8BqNN61R8+Cwa2+R24/I/A2D0bvzsBMeesDQXoYe1VrnJMjwJgrG8UIv1Xqrf3EuIbigjVaWVcHXnx3yna+M7OLLLmoqVSIrvGBstYZV8tT5BSIaTeGZg0ifaDKFeSpUprBwWqk06KXWuZuvauPSDalFDMHhlGspK6ZcaJgAdGjFXQvW3zGqGJkrMhkkQ3R5oiYHGJPL0D9IAcjA+sE6aiSfTJGh19+Y9kW2Xji4V6YQu/YKbHnc510cpPrxdzQooKpH3gSw+JN/V7gYfbRTqWFRECcrSDm6GCyRJ9pAPbvZwFfQgGf1TdNcdh5cm+C4bpsiEFhqYxv2zmUQoWuqqGsXgIpo+vk3YQ/mbkfyNqOo0KyxxzMtyrvvP5ibBVH9VdVkIlT+ZfToihmh1jqi36CPBZFW1n+4ityQxR4QuEGdNz2BQfXycwsluUe0/B9fxmauJDg77gLJI74R1wFeHX/PNpjABW5+aTjTvERv9EkPnhblgW5h2suWU5Iif5hT4bQqwd2yQ2f8H2mmanFLawpmTHlpkAYtkks/oA/TSklvhjCRpwEjNo3hk/piEn5AbLZV3U5La7MmOnxLxG4jbIb4bn8V54WegREjOvT7wx+qPY4mA4OMgPmQCkG/yg4XgDIkteie7XSD8O0k05n8MAUZ2/bLrnQ9b/fLupN1gdjOOg1w==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(1800799024)(36860700016)(23010399003)(7416014)(22082099003)(18002099003)(261021135927099003)(10067099003)(261028144727099003)(261022113327099003)(261021121427099003)(261009223027099003)(261022075727099003)(261026140227099003)(261022105027099003)(261026121527099003)(261102123227099003)(6133799003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: UYou0A+wlHK/CvRt1y0RdjVnHpH7fT+35ewEMoC2SoAD850n31uJaZHthz06gSAQHgAyu0/6HzWKq/UaqFx6CmTdICoFRBCNqRaVmUjmCyfXEULJ/8rH3G+pKNavzCbYZQB8yB+x56LcquvP7k+z3B9um6fCmwy2QjV2xiy59JP/leDR/EIFEhMHnoLOzHa91d3bTx7BHif2qQ+c46Pf1E0Nc+jZaBqpgf/dL+XJ8TsFvF6I8IDCb0lNjNjIpbkWuPDCw4HQi2Sn+8zx1T2x3bRejxuuCPfKP8j2EoW2XIVY/8DXnMd5cPfQBLZDgglk044M12ZQ/Ow4ACBwGVly+Isy6Ofi6LSoOFPnHHcdYO2O/4yh8zaPlJMNFKMNhC0+hdd4dDFbiTZT1KrpovW/kiZGjZVkXYtBXcCE64bOP+xA/XZn5RpWrG51qhGXh0Hl
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:50:29.1998 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c79940f5-4dc9-4c48-a2da-08df5c6e9ef7
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF00016D4C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6789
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

Creating an instance requires its VF assignment and the corresponding
vGPU properties before reserving resources.

Decode the VF assignment and NVKV property replies at their query entry
points. Validate the returned type ID and nonzero instance limit, and
initialize the decoded properties on the heap.

Co-developed-by: Eliot Courtney <ecourtney@nvidia.com>
Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/gsp.rs              |   1 +
 drivers/gpu/nova-core/sbuffer.rs          |   7 ++
 drivers/gpu/nova-core/vgpu.rs             |  11 ++
 drivers/gpu/nova-core/vgpu/commands.rs    | 123 ++++++++++++++++++++++
 drivers/gpu/nova-core/vgpu/fw.rs          |   6 ++
 drivers/gpu/nova-core/vgpu/fw/commands.rs |  75 +++++++++++++
 6 files changed, 223 insertions(+)
 create mode 100644 drivers/gpu/nova-core/vgpu/commands.rs
 create mode 100644 drivers/gpu/nova-core/vgpu/fw/commands.rs

diff --git a/drivers/gpu/nova-core/gsp.rs b/drivers/gpu/nova-core/gsp.rs
index 94a47f09932b..5521869cffaf 100644
--- a/drivers/gpu/nova-core/gsp.rs
+++ b/drivers/gpu/nova-core/gsp.rs
@@ -30,6 +30,7 @@
 pub(crate) use logbuffer::RetainedLogs;
 
 pub(crate) use fw::{
+    GmcCommandId,
     GspFmcBootParams,
     GspFwWprMeta,
     LibosMemoryRegionInitArgument,
diff --git a/drivers/gpu/nova-core/sbuffer.rs b/drivers/gpu/nova-core/sbuffer.rs
index 6fe6d548005f..cdd90e682078 100644
--- a/drivers/gpu/nova-core/sbuffer.rs
+++ b/drivers/gpu/nova-core/sbuffer.rs
@@ -160,6 +160,13 @@ pub(crate) fn read_exact(&mut self, mut dst: &mut [u8]) -> Result {
 
         Ok(())
     }
+
+    pub(crate) fn read<T: FromBytes + IntoBytes>(&mut self) -> Result<T> {
+        let mut ret = T::new_zeroed();
+        self.read_exact(ret.as_mut_bytes())?;
+
+        Ok(ret)
+    }
 }
 
 impl<'a, I> SBufferIter<I>
diff --git a/drivers/gpu/nova-core/vgpu.rs b/drivers/gpu/nova-core/vgpu.rs
index 5a94ce63d184..0e1389cc6ac1 100644
--- a/drivers/gpu/nova-core/vgpu.rs
+++ b/drivers/gpu/nova-core/vgpu.rs
@@ -4,6 +4,7 @@
 use core::num::NonZero;
 
 use kernel::{
+    bitfield,
     device,
     pci,
     prelude::*, //
@@ -21,10 +22,20 @@
     gsp::commands::FifoEngineList, //
 };
 
+mod commands;
 mod fw;
 mod hal;
 mod vram;
 
+bitfield! {
+    struct Dbdf(u32) {
+        2:0 function;
+        7:3 device;
+        15:8 bus;
+        31:16 domain;
+    }
+}
+
 /// vGPU state detected during GPU construction.
 #[derive(Debug, Clone, Copy)]
 pub(crate) enum VgpuState {
diff --git a/drivers/gpu/nova-core/vgpu/commands.rs b/drivers/gpu/nova-core/vgpu/commands.rs
new file mode 100644
index 000000000000..d2c09281f104
--- /dev/null
+++ b/drivers/gpu/nova-core/vgpu/commands.rs
@@ -0,0 +1,123 @@
+// SPDX-License-Identifier: GPL-2.0
+// SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
+
+//! vGPU firmware command operations.
+//!
+//! Sends requests, checks responses and coordinates the firmware command
+//! sequences used by instance lifecycle operations.
+
+use core::convert::Infallible;
+
+use kernel::prelude::*;
+
+use crate::{
+    gsp::{
+        cmdq::{
+            gmc::{
+                CommandToGsp,
+                MessageFromGsp,
+                MessagePayload, //
+            },
+            Cmdq,
+        },
+        nvkv::{
+            nvkv_words,
+            Decoder,
+            Schema,
+            UnknownKeyPolicy, //
+        },
+        GmcCommandId,
+        GSP_PAGE_SIZE, //
+    },
+    vgpu::{
+        fw::commands::{
+            AssignedVfVgpuType,
+            VgpuProperties,
+            VgpuPropertiesSchema, //
+        },
+        Dbdf,
+    },
+};
+
+/// Query the vGPU type assigned to a VF by its DBDF.
+pub(super) struct QueryAssignedVfVgpuType(Dbdf);
+
+#[expect(dead_code)]
+impl QueryAssignedVfVgpuType {
+    pub(super) fn new(dbdf: Dbdf) -> Self {
+        Self(dbdf)
+    }
+
+    pub(super) fn send(self, cmdq: &Cmdq<'_>) -> Result<u32> {
+        let reply = cmdq.send_gmc_command(self, |_| Ok(()))?.map_err(|_| EIO)?;
+
+        Ok(reply.vgpu_type_id)
+    }
+}
+
+impl CommandToGsp for QueryAssignedVfVgpuType {
+    const COMMAND: GmcCommandId = GmcCommandId::QueryAssignedVfVgpuType;
+    type Command = u64;
+    type Reply = AssignedVfVgpuType;
+    const MAX_REPLY_SIZE: u32 = cv!(size_of::<AssignedVfVgpuType>());
+    type InitError = Infallible;
+
+    fn init(&self) -> impl Init<Self::Command, Self::InitError> {
+        u64::from(self.0.into_raw()).to_le()
+    }
+}
+
+impl MessageFromGsp for AssignedVfVgpuType {
+    type InitError = Error;
+
+    fn read(payload: &mut MessagePayload<'_>) -> Result<Self, Self::InitError> {
+        payload.read()
+    }
+}
+
+/// Query and decode the firmware properties of one vGPU type.
+pub(super) struct QueryVgpuProperties(u32);
+
+#[expect(dead_code)]
+impl QueryVgpuProperties {
+    pub(super) fn new(type_id: u32) -> Self {
+        Self(type_id)
+    }
+
+    pub(super) fn send(self, cmdq: &Cmdq<'_>) -> Result<KBox<VgpuProperties>> {
+        let type_id = self.0;
+        let properties = cmdq.send_gmc_command(self, |_| Ok(()))?.map_err(|_| EIO)?;
+
+        if properties.type_id != type_id || properties.max_instance == 0 {
+            Err(EINVAL)
+        } else {
+            Ok(properties)
+        }
+    }
+}
+
+impl CommandToGsp for QueryVgpuProperties {
+    const COMMAND: GmcCommandId = GmcCommandId::QueryVgpuProperties;
+    type Command = u32;
+    type Reply = KBox<VgpuProperties>;
+    /// The reply is NVKV-encoded and varies in length.
+    const MAX_REPLY_SIZE: u32 = cv!(GSP_PAGE_SIZE);
+    type InitError = Infallible;
+
+    fn init(&self) -> impl Init<Self::Command, Self::InitError> {
+        self.0.to_le()
+    }
+}
+
+impl MessageFromGsp for KBox<VgpuProperties> {
+    type InitError = Error;
+
+    fn read(payload: &mut MessagePayload<'_>) -> Result<Self, Self::InitError> {
+        let words = nvkv_words(payload)?;
+        let decoder = Decoder::new(&words, UnknownKeyPolicy::Ignore);
+        let mut schema = KBox::init(VgpuPropertiesSchema::init(), GFP_KERNEL)?;
+        let properties = KBox::try_init(decoder.decode(&mut *schema)?, GFP_KERNEL)?;
+
+        Ok(properties)
+    }
+}
diff --git a/drivers/gpu/nova-core/vgpu/fw.rs b/drivers/gpu/nova-core/vgpu/fw.rs
index e4571cfe11a3..2d32e196a771 100644
--- a/drivers/gpu/nova-core/vgpu/fw.rs
+++ b/drivers/gpu/nova-core/vgpu/fw.rs
@@ -1,4 +1,10 @@
 // SPDX-License-Identifier: GPL-2.0
 // SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
 
+//! vGPU firmware interface.
+//!
+//! Exposes command constants and communication buffer layout types from
+//! raw firmware bindings.
+
+pub(super) mod commands;
 mod r000_00;
diff --git a/drivers/gpu/nova-core/vgpu/fw/commands.rs b/drivers/gpu/nova-core/vgpu/fw/commands.rs
new file mode 100644
index 000000000000..d1864d7ab530
--- /dev/null
+++ b/drivers/gpu/nova-core/vgpu/fw/commands.rs
@@ -0,0 +1,75 @@
+// SPDX-License-Identifier: GPL-2.0
+// SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
+
+//! Wire types and codecs for vGPU commands.
+//!
+//! Defines request encoders and response schemas independently of command
+//! submission and instance lifecycle operations.
+
+use kernel::{
+    alloc::ArrayVec,
+    prelude::*, //
+};
+
+use crate::{
+    gsp::nvkv::{
+        nvkv_decode,
+        Array,
+        Key,
+        Required, //
+    }, //
+};
+
+nvkv_decode! {
+    pub(crate) struct VgpuPropertiesSchema => VgpuProperties {
+        // TODO: `name`/`class` required?
+        name: Array<u8, { VgpuProperties::STRING_LEN }, 0x3100>,
+        class: Array<u8, { VgpuProperties::STRING_LEN }, 0x3101>,
+        type_id: Required<Key<u32, 0x3102>>,
+        bar1_length: Required<Key<u64, 0x3103>>,
+        max_instance: Required<Key<u32, 0x3104>>,
+        ecc: Key<u32, 0x3105>,
+        profile_size: Required<Key<u64, 0x3106>>,
+        max_fps: Key<u32, 0x3107>,
+        num_heads: Key<u32, 0x3108>,
+        max_res_x: Key<u32, 0x3109>,
+        max_res_y: Key<u32, 0x310A>,
+        dev_id: Required<Key<u32, 0x310B>>,
+        subsystem_id: Required<Key<u32, 0x310C>>,
+        fb_length: Required<Key<u64, 0x310D>>,
+        gsp_heap_size: Required<Key<u64, 0x310E>>,
+        fb_reservation: Required<Key<u64, 0x310F>>,
+    }
+}
+
+pub(crate) struct VgpuProperties {
+    name: ArrayVec<u8, { Self::STRING_LEN }>,
+    class: ArrayVec<u8, { Self::STRING_LEN }>,
+    pub(crate) type_id: u32,
+    pub(crate) bar1_length: u64,
+    pub(crate) max_instance: u32,
+    ecc: u32,
+    profile_size: u64,
+    max_fps: u32,
+    num_heads: u32,
+    max_res_x: u32,
+    max_res_y: u32,
+    pub(crate) dev_id: u32,
+    pub(crate) subsystem_id: u32,
+    pub(crate) fb_length: u64,
+    pub(crate) gsp_heap_size: u64,
+    fb_reservation: u64,
+}
+
+impl VgpuProperties {
+    const STRING_LEN: usize = 64;
+}
+
+// TODO: extract from bindings
+#[repr(C)]
+#[derive(FromBytes, IntoBytes)]
+pub(crate) struct AssignedVfVgpuType {
+    pub(crate) vgpu_type_id: u32,
+    _swizz_id: u32,
+    _placement_id: u32,
+}
