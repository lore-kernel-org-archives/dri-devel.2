Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B50606A335
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 13:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lM0umRFb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3456910F609;
	Tue, 29 Dec 2026 13:59:37 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013047.outbound.protection.outlook.com
 [40.107.201.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A292110F609
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 13:59:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nswZDUp5o8P/J5FcAN23npZqMuetPPpu6IDiC6KpkYGX9R5vnW16tYXRA1lctVEJvRVR44EmouvP1ZaRYuZtKRsAmGAKsTs9B9/OlnsLrA7kn9joYizO7Cm4Sv65vSAyH4VCOuJ2I9+5ymIayd/Qk3Jw3IqA52YkvPS+TkSOk86tRBP0z8vh5qZOo6gnpJJwgqN31eE7wwV9MrJccNN/AAdYdPh6YUO1c1251wuHSA/omFMhJQqYHEbB9BZ3vT3Wkr0VacQYPTd6uq4yIBwCB1WY866PlJDB+QY/puJgsAjAMh7KJ9lhv4Z5EaXUzdIG+pJcyPfDHlB6Sv+UJPvdeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a+bktO8RAipQ/pRJ75CMNAVVJ4OfjY2fx8dQ4ChArKU=;
 b=ejthFAaT6/LckNyVsLIIMSrW0344xS/VuztESrn8n0TyGrLOgS2thcB1sxOp70yqXl49cGBhUgAguhfPdJsIBq0bxHnwrE6i4Lgd6DnpqVXiB6/tmpBaJFLycHEG37cVKVCI2RFTQ79bx04FOrz+OXVdH2qNoWNBt0stal1mmganZ5xqygYzKpcz2CvjEGfYdSZZxElA0S0L2jRgr3jKnljnvsSTUxfg2bpqX8NNy7l44CzdVmEzZgtijwuIio9EzHotq7CImnMxKVaWNY3VAxKbBl99yAHEYh/Y8vC1EEcxDWRc1KJUo/vWtN+KfWpMLXrKzZwJ0UPQR0Kpg+xQTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=a+bktO8RAipQ/pRJ75CMNAVVJ4OfjY2fx8dQ4ChArKU=;
 b=lM0umRFbyJRz8vAlPcmkI4d2CXssfS8XQwHDSo6Og7GL2jWREvZ0koBzh7S7lCxNxDzzUQ6mvWTPWhF50XGMs/Guc1qb1BmdVS3yAecWVUGd8tTpQuhOyVIBPlFBVi9wL3VxlwGg6WTeWBJykPsPW3MqwEzBiKzVOcIQcMVViOuACLWDTf4A2EmMWCNbPZm81CrDO7lFbuXvVjyW3feNM2UsHPQfbkqIZDMrjl2zFtETIhBSq3xAxKx4n0hyvc7RN5FKgxfEec+hFQ5ciD53u7MesDR3dkI49JqWRGKB/brGE6Uic+QVmHFwkqAAB7qoYLcRLAf1Yi0DVK1ICLQtrg==
Received: from CH0PR03CA0017.namprd03.prod.outlook.com (2603:10b6:610:b0::22)
 by MW4PR12MB5668.namprd12.prod.outlook.com (2603:10b6:303:16b::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 29 Dec
 2026 13:59:21 +0000
Received: from BN5PEPF0004698E.namprd02.prod.outlook.com
 (2603:10b6:610:b0:cafe::5f) by CH0PR03CA0017.outlook.office365.com
 (2603:10b6:610:b0::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Tue, 29
 Dec 2026 13:59:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN5PEPF0004698E.mail.protection.outlook.com (10.167.245.43) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 13:59:21 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 05:59:03 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 05:58:48 -0800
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
Subject: [PATCH v9 16/29] gpu: nova-core: vgpu: query VF assignments and
 properties
Date: Tue, 29 Dec 2026 19:24:09 +0530
Message-ID: <ecc2df468ab2c64b238b349291ffe6d79e2f2513.1798550026.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN5PEPF0004698E:EE_|MW4PR12MB5668:EE_
X-MS-Office365-Filtering-Correlation-Id: 27905feb-1bd5-4a70-d3cf-08df65b3f01f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|82310400026|7416014|36860700016|23010399003|1800799024|11063799006|56012099006|6133799003|3023799007|22082099003|18002099003|261021121427099003|261021135927099003|261102123227099003|261009223027099003|261022105027099003|261028144727099003|261022113327099003|261022075727099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: OdBDZYfHHtBbqGlUOiycsn3ObMwbLonZY5D2e+eLQjcf4j6rHwBsfXej6GUlRZb2wdGo0gP6Uykkjt9zTRw6yqD4vwd7W+WPSIVPbJDivBEazuqrwVnKZwXs/AHDvA4Egb/xgo2HJ+MctbQ7GdOSWWdjdb5N40+/w6QjNZNFTz4QFbx/Q5qDzlxABh01WFT7narOJ7sM0qVBwtY50ghZYtUYALgwYxYN4gX5LjjxayIqWmrsqMvMQ62wJiErd05G6yxI5zaqjXFawPFVQGJefPncYTbp2TWLxlxr2zHu5fGFAALuz1K4bDfbOeM70e4IwpYBpXfCAdb9jrnkKmlX/2fx/2NuHVTtevijWgmpgKASGkOl6ndC1l04GRwUqtq9C7g5KOnQHFRbooP6rQNhgv4/6fk0GxOQ0GmvdnAGPMEQetuzhav4dvtox/cKub8GSTMs48xWYhlzNkr0vaX0k8mlA6Cjk+x+1wipHULJ8ifQiKxwqfTK9m92IjzTe2gm5mQ9wrdzqy4ZJNdwcOjhFKKpfiM4b5bPizJYpFnqZ4O+zEoNjcaicbeE3GYMJ3aRRJzyJaZvwMGGdUd0FgNHE1SrkVijGE9JoezjedQgr41sji01o7rQjiAB40+tQXQpsg/By3q7LsBvawc32jpnJ2kRC3eVkQHfBcnlEAq/ZUiO+Pt4WOA9ywsOpuxFnl5z2oJDPU/suC6ORgtphRGkrg==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(82310400026)(7416014)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(6133799003)(3023799007)(22082099003)(18002099003)(261021121427099003)(261021135927099003)(261102123227099003)(261009223027099003)(261022105027099003)(261028144727099003)(261022113327099003)(261022075727099003)(261026121527099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: EkddVnHX6hxpJiE1NqQsxPyzhBXzMnygTFFVRUBxHElz+hFYvHev6rYlb8eSHBM6C7IT6dhw6m5IonjqhFKxNJAufQEeh/9g/aBbfTwBdoxdaKGCqqqIBZ6EX3FLC2zJUBonUq1vnStreE7RuuqDuUiR5pr3sF9N+rrfAqCzdx+VvQ18250V1hA9UFkMpeIzlnJBNqW6BhhkzZWPOpW0pPVH1iZLW6CbB4pH5bB1jjAsZ2aXCmohyWyj7f4ROD+d9RLNMyz15XMBc1pb13yZoTD4EVFieV7fIDpqp+4wzTl0j6A3EGomCByIKRVBNeqBEGhLdD/Ub2d/VrmBGtpXw+qAhMcUkXBvWDBLiNwzCvfDVW1aU7sQT8Jly2tPdSH9Lm/JbMFiXRpSIHtvD5PiOF/tEx9ZYkskElyBRukYc4A67X14UtMtvrxo2V/bW3/w
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 13:59:21.0694 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 27905feb-1bd5-4a70-d3cf-08df65b3f01f
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BN5PEPF0004698E.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB5668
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
index 33adadf04b22..5071f92807fb 100644
--- a/drivers/gpu/nova-core/gsp.rs
+++ b/drivers/gpu/nova-core/gsp.rs
@@ -30,6 +30,7 @@
 pub(crate) use logbuffer::RetainedLogs;
 
 pub(crate) use fw::{
+    GmcCommandId,
     GspFmcBootParams,
     GspFwHeapParams,
     GspFwWprMeta,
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
