Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F5E6606A682
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=P9zqzxPE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE54010F56C;
	Mon,  7 Dec 2026 18:07:33 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013036.outbound.protection.outlook.com
 [40.93.196.36])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B0C9110F56C
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:07:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CBsjNtA1bemCFEW7LU78YPXDvvhXwhwf8YFrKpZf895TSDexfgkcjKIS7Rh1HosUNVvpI2jNf2H3jjWHA0vPCWpAjUxq6P1m7+jAJKDMTFkaO3JIegw6mehJkfyBdTn5M+V+9qTvOOlHfTk+i2Yy31kOicwKuF3dMqaC/pAjXWMAphOwmBqwZztPuktuQEgqmIMzxrgD0adVA+x70Je5l2elB+8Xv9SrbcNFpgurT5Kp/7HGHrO8FiRDp5/CvNmzRLfXCWZJu0zoWn3eWZKYqnl3rg2qv4zaH5D2HMNdIJvQBo/4Peuq6RfSRsMg3pMR6XNAGNhBdjNZzi/WsEZogQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kC1IQa+z/8ptRGjPVmWJoJnTQgtPp34sR1+aat5H6aY=;
 b=xm4JD+FE7ErRBebG//fqt6sc4rbVrv+eGXiXy67n7/mU3D4P1Ot/GWeccohsDRFZPFtKbhRcEuDnyHxHhVNw8oUsfcgq0ppFKm4cVc5SjUH9uabu/y/5QR4L+2pTH3gy6IVLrQj9TOclSPHxfjTY2MO9TjRftsu1KGHZgKr5LJWIPF9e/muykcXQFMQm+o25uZ10uAHZL3ggp7wzDZe7iyRvZ1z8h8VYo2gsptKPIRvvorrOPnoSgmkAYMZMrrsQe/Q/IrNswzgSkrhIlNJ1s8neTrwa/Q78dffSKHEW9KuuHaDHM8LwMXATKs5bbQ0R76jlLMFncwKo6yXRCIKJxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kC1IQa+z/8ptRGjPVmWJoJnTQgtPp34sR1+aat5H6aY=;
 b=P9zqzxPEAAr1RFHhsqaR0GjXh7lyADyAaU+cg7oPA1CnHoDHotVmBoqDkbqmWkEG8kLh0ghGFG96WRZvtH/0nVzlYRONWr1OoIbmkXM5G+VBuRvIODUxny8vx0NJBDd7KGH/Jad5WWJxsAA0FSafCaDw1mbLttt11Ix4JYsvaOcu3DwpKUCqJhm2483Hz7RT0oi9fLlJNxOipqsjY00TcUWR7J2VbbIfHv23HQTzHFtaDTjaV32froLCf8I0tATQ/3/rRiMGKrEJRubpAN4ddcmXc8XFZChC73CMlPM5tSyfNq1ln4LMg2WYOnV87BUMtc3bMbSkczvfx0m7XYpm8A==
Received: from BN9PR03CA0047.namprd03.prod.outlook.com (2603:10b6:408:fb::22)
 by DM4PR12MB7669.namprd12.prod.outlook.com (2603:10b6:8:106::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:07:12 +0000
Received: from BN1PEPF00018075.namprd04.prod.outlook.com
 (2603:10b6:408:fb:cafe::6e) by BN9PR03CA0047.outlook.office365.com
 (2603:10b6:408:fb::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 18:07:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN1PEPF00018075.mail.protection.outlook.com (10.167.245.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 18:07:12 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:06:38 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:06:24 -0800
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
Subject: [PATCH v7 21/34] gpu: nova-core: vgpu: query VF assignments and
 properties
Date: Mon, 7 Dec 2026 23:31:00 +0530
Message-ID: <680d00238288b8929c924c267bf8cbc45b025b50.1796642647.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN1PEPF00018075:EE_|DM4PR12MB7669:EE_
X-MS-Office365-Filtering-Correlation-Id: 357c74e5-0a05-419f-0981-08df548ceb29
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|376014|7416014|23010399003|22082099003|18002099003|261028144727099003|56012099006|10067099003|261026121527099003|261021123027099003|261026140227099003|261102123227099003|261021121427099003|261021135927099003|261022075727099003|261022105027099003|261022113327099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: Flhj0Q83R/7nb7OGoRBGB++EkKuL+V9pJta5zQJc9o/2Necylh/UcHUMq/LoKSMg1qnaBukcPJAcZ8XEmpLIyt/2ZY/I66W2njOt1Zft4ZtDE1YNa6g4CpaejxhQH0qj6d6+9Cq6NW0Z+aAKa3m0BQ83e1ytpagskIK+ByAS8IDBkQINh0X3ujaTrMuMZsb03QN27SyvUPqxLQEsHk8syk6GwFiN8FmLrvLuBapaEzz7ZuyXsjQfAOefaIznmgxS2QqqiCiwRbQnYL5UL4fre0SoCyyWvL39xN/m2u4Y3EbfNkJeZiUzqZjXZsxIvgbcueINVAxKiX9+2hYqt0UtEkxCr2ulH1nB0CtLrLsUwZlDAfC5Al5IidvLnmBBwhxsU2uS4cFn5+PUQduemdeikbeCUVQyYjEXRnyY5Su6K6yCnMKFLvKQw6qIi+dGzMwlKEQUnpC5B5Mqe7lAuBoHMnReioZyocDZJGCEm48ycxZCTvPMEjhylx8R/5JhMWc7k3ZUgRhvL6bTY+GwHGBK1odB4STxRNvs1RqXpp3hn6YxOeJNdMlPCvgKg314MOm4rDP2wwMZAEaKioJceEix9q1gL11NLpblI/nDBJtuy29XL68EGUBNrP9qTQmD2NjM/AzhsSwc7XV240DwBDI/7IRis7NGoOEFQRGuUG+QhXZ/CKL5zRpdPh9tqzS2EX3otAvIHGx1920NKNxp0bTyOg==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(7416014)(23010399003)(22082099003)(18002099003)(261028144727099003)(56012099006)(10067099003)(261026121527099003)(261021123027099003)(261026140227099003)(261102123227099003)(261021121427099003)(261021135927099003)(261022075727099003)(261022105027099003)(261022113327099003)(261009223027099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6EHgtPK6CyAPsS+nPgTJ+9rhZ8e1h48yaRWOouLaYiZ6/AOiX6nr7d8J6cnZ1QDiWQuZIEK4giyXH1lXvTtvBu+01DNqaTut09QRsnSKshnovS8BidwEvH/oJPzxArg7l1W1g5epXWMKyRGVqs8z2LiXiVuucYlBI48oldGEst2YYvME51p+JfFti7Lkji/mT+oA+J1LCQJpEucVz6cGKu5Guv++YnrCVKMrdhOFuljGXlRGq+PzVkhwnWWccRgTxxJjCKYpChTauGeP11dHNgf/Py44CoIEg5xDjRc+5dNsEUPWmZFxFnAWgEextcphQ+s/RrAO5+HYY/KfO/x3Nsw/yayQBR5mUXCNE2daA06kgeHYODtIO48EH8DoxfGkHwJdAbkNCkaEhb2cDKyKmrkkZDZ8Vs9VRWWJ1sXCvEViZlCEtTXcsuJQ4zjWWkxC
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:07:12.5947 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 357c74e5-0a05-419f-0981-08df548ceb29
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BN1PEPF00018075.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7669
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
 drivers/gpu/nova-core/gsp/fw.rs           |   2 +-
 drivers/gpu/nova-core/sbuffer.rs          |   7 ++
 drivers/gpu/nova-core/vgpu.rs             |  11 ++
 drivers/gpu/nova-core/vgpu/commands.rs    | 124 ++++++++++++++++++++++
 drivers/gpu/nova-core/vgpu/fw.rs          |   6 ++
 drivers/gpu/nova-core/vgpu/fw/commands.rs |  75 +++++++++++++
 7 files changed, 225 insertions(+), 1 deletion(-)
 create mode 100644 drivers/gpu/nova-core/vgpu/commands.rs
 create mode 100644 drivers/gpu/nova-core/vgpu/fw/commands.rs

diff --git a/drivers/gpu/nova-core/gsp.rs b/drivers/gpu/nova-core/gsp.rs
index 84a76c1c39cd..66e08cbb75a8 100644
--- a/drivers/gpu/nova-core/gsp.rs
+++ b/drivers/gpu/nova-core/gsp.rs
@@ -29,6 +29,7 @@
 pub(crate) use logbuffer::RetainedLogs;
 
 pub(crate) use fw::{
+    GmcCommandId,
     GspFmcBootParams,
     GspFwWprMeta,
     LibosMemoryRegionInitArgument,
diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index 7a2a45192c9a..0ea27cb547b4 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -2,7 +2,7 @@
 // SPDX-FileCopyrightText: Copyright (c) 2025-2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
 
 pub(crate) mod commands;
-mod r000_00;
+pub(crate) mod r000_00;
 
 // Alias to avoid repeating the version number with every use.
 use r000_00 as bindings;
diff --git a/drivers/gpu/nova-core/sbuffer.rs b/drivers/gpu/nova-core/sbuffer.rs
index b8c01104c255..fd410aef2a1f 100644
--- a/drivers/gpu/nova-core/sbuffer.rs
+++ b/drivers/gpu/nova-core/sbuffer.rs
@@ -161,6 +161,13 @@ pub(crate) fn read_exact(&mut self, mut dst: &mut [u8]) -> Result {
         Ok(())
     }
 
+    pub(crate) fn read<T: FromBytes + IntoBytes>(&mut self) -> Result<T> {
+        let mut ret = T::new_zeroed();
+        self.read_exact(ret.as_mut_bytes())?;
+
+        Ok(ret)
+    }
+
     /// Read all the remaining data into a [`KVec`].
     ///
     /// `self` will be empty after this operation.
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
index 000000000000..f554f8248546
--- /dev/null
+++ b/drivers/gpu/nova-core/vgpu/commands.rs
@@ -0,0 +1,124 @@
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
+        let bytes = payload.flush_into_kvec(GFP_KERNEL)?;
+        let words = nvkv_words(&bytes, &[])?;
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
