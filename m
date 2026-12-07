Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A639E606A33F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PiQyCImk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 148EE10F55E;
	Mon,  7 Dec 2026 18:05:11 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013032.outbound.protection.outlook.com
 [40.93.201.32])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B6C1410F55E
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:05:04 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gDS8vBFEN7goDFs0z3owcPjE7pcHMYc0KlcE6MpcfxtqpFMzILtTu/ONTasuYrXqKLgw0w40mQUmr330n1ntxUwuunPhcytziKv2rgyof7qMXghWDV35eIoXV8NZD4UDnJwZUmbkv5ipKjUtLyTO2aNQXCZoKTCbyxiHyN1R/RXaMlagvjDhwmzurEWok94BROPqS8KKxYuGtzNntG+I0y+CMFo+y+RKoywB7pvcjn6B8kgmADT2Dv58GQ7+IRR/zlK2hBeN6v7mGK9DJWgN43gs49xuVF3XN5a2HCZeyqkXNkBBMpfdPy9ujTZ7w5Aly4Tv95sZma+tr1ksJJWTSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V+7VFLw2JZyu3GdFHwYOum5BgZRvN1bTODiO+f69GPs=;
 b=uCPwJYLRwHyoEMvwlS3JG+akfEsy5jG4FtOaYZsFECKXMEap2NnkGuv9VxiCA3Ji34cPGuJjVxQB2f81nMDyfZhEdLVLzYrKfj79paxKXubB2NCZHDJtcU+vvnejMPhL4ma/n5T7QI1YbNvFTl8vUeQEZWl93dZ7rtNrR3ouDJjKNIfu4DSF6THacPc+zm2kGbZULXezn7sjtNrl69aeyKwFvfFj8O8ddWNDnt9x6suvGHckF5YNg5a4txJdv8I1IKEcyyhIti+9y+d+b4sNldK7PQjR7hrT10nju4kobC9Nnry0BILBh62sHZ296TMpNlB4esD0O1GOBY2M5rgMCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V+7VFLw2JZyu3GdFHwYOum5BgZRvN1bTODiO+f69GPs=;
 b=PiQyCImkapBdTq6qjHgWiQ18qW0CvmVrlhmZ/alfIvFtv++isMay5mGtyWspHn36mJJtdTou27dy8H8vNrWAi2OqcahLtxrASd8EBVrV5ZtARIwy1iCvhoOSsmYIuB7N4eZZ5skmiuUYNHvoEc1TElLsP4WlIo/0TMZ4Z8Z9J5eSX/ulSCZzHbZieMJQUwigo/VfMmV0mvBXFreHaF3JiEw+Dij9ppitAW7On+/aHanykLIiz5Wq++Sd6nFs5xI2DIdZ8jG8KPtMryS5RsAcf1/NqVUmcol2wctayHgO79u+LF3QC4N6v0Sph+lbJsQ8LPztla4tI47c7m6K9jXrzQ==
Received: from CH3P221CA0007.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1e7::9)
 by CY3PR12MB9605.namprd12.prod.outlook.com (2603:10b6:930:103::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:04:54 +0000
Received: from DS4PEPF000001C5.namprd21.prod.outlook.com
 (2603:10b6:610:1e7:cafe::88) by CH3P221CA0007.outlook.office365.com
 (2603:10b6:610:1e7::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 18:04:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 DS4PEPF000001C5.mail.protection.outlook.com (10.167.23.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Mon, 7 Dec 2026 18:04:51 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:04:20 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:04:06 -0800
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
Subject: [PATCH v7 11/34] gpu: nova-core: mm: add VramBlock
Date: Mon, 7 Dec 2026 23:30:50 +0530
Message-ID: <ba3081453e4378d915135444e905d305323c4739.1796642647.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: DS4PEPF000001C5:EE_|CY3PR12MB9605:EE_
X-MS-Office365-Filtering-Correlation-Id: e244ac4b-32df-449c-a467-08df548c96f7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|7416014|376014|1800799024|23010399003|11063799006|6133799003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261022105027099003|261022113327099003|261026140227099003|261021121427099003|261026121527099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: pXcziW0QQzMYtrZS01gSIsxH5N+gjN1QfVfjFyJi5IbwXJzfF+EQ3+EDE8vgKGwZ/elltKZLteZkP4a/JfBlowweLewY5673+jgPVH5YCpBW9Kj0osyqJTKOVlXHTdJtBpuW/qGVZZ+1CvjjBh6svEd1L5DAlMFIhRPtMBuwU5kjwryafyDzqEyYzw4J6tvNLAQMC0bHbMQ7cd5z4hpc+jRIaUIy7CGqDE5EGHEWrLR+Sd1tnCRgWJqz3ZFIVNcKTak6sBuJcsM5qUZhJlA1jyckWaw1vl06jaV18zEjlRP7/bObGy3zqfJLQJXrQ/BCWtJkhR23//VQYC1C40OSArFNR5cRiksOaUVAjXClco6wyjFbHZy6UuTlXJ3n+tBqZk5eNjMRe5B8H5ehAXYZ08BWxbeWi2eTrwN7tx/BMaP8hN2qNCOJQH7wxlE0IGpkGfmV3sjbHHtZvP28mQobbGW1xKWaCdEgRzpcIg8QRFvzdqn5R6Zh5dRZC3xlv8M/IhJ/SMzOPAnbpHsKZKNrVvzwatMbmaxWSjFUts6ba8T1JFyoh11q89t6wu/+YH09LoA2JuLvubYpHBowUv6S/YsNyRvAWzZvkOt2nLj+nLb85Bbyy6zuUhpOQMxVp+Dwf5BgE82/awnHR65PYTDLcv+/sK3K/PtsL6tukyFeN5UcGGzi6PnyOvptcsTIWo8P/13yJYWpXor8pZDd3yHFZA==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(7416014)(376014)(1800799024)(23010399003)(11063799006)(6133799003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261022113327099003)(261026140227099003)(261021121427099003)(261026121527099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: QolWPogmOdMzXq0qfHAfrw+B2wfBZEwFp0YISKJjAUuaSdIVqexj7GcUf5ro6TC/S2Xjqt2TE0/a70iHA48yda4d61uxIvB3BnRCHNmTLDqILCRhY4v8bmR0f9Ce6u1o54BTvrED8Urb6ELOWr6/oCRKNFPKf/ytxguW5hIt3R8Efua8KN+ZshPKrpRFP/18dgL70jUmWYlSpQV7J2qpxsqa0KNeSAr3xSE/qBt9fU/QoD6iUkphdlhtmxQRuxOc9mehUUsyUNQ2417knSvSUMBTmPgZPQOFXXeUGYvaEDKT/YkPIS0Y9qfmP1YoXsSEOdjIbSSteZrg6cXOW0Yxu0NYoNoyQ78X14HycQv3JGPDu0CvlQIY5eqQul/zakw1lLOiTHoSWR2iQurtdvWvvV6QCDcc7S1o1JOu/cXJioWe/YvSPvdJQIUu0SaU4BIy
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:04:51.3863 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e244ac4b-32df-449c-a467-08df548c96f7
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: DS4PEPF000001C5.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY3PR12MB9605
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

vGPU memory slots need allocations at fixed offsets within usable VRAM.
Add GpuMm::alloc_vram_range and VramBlock to own these exact allocations
and return their storage to the buddy allocator on drop.

Embed AllocatedBlocks directly as a pinned field of VramBlock and return
a pinned initializer from alloc_vram_range. This lets a caller embed the
reservation in its owning object without a separate allocation for the
AllocatedBlocks wrapper.

Use the buddy allocator's range validation and retain the checks for
absolute physical address overflow and alignment.

Cc: Alistair Popple <apopple@nvidia.com>
Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/mm.rs      | 11 +++++
 drivers/gpu/nova-core/mm/vram.rs | 82 ++++++++++++++++++++++++++++++++
 2 files changed, 93 insertions(+)
 create mode 100644 drivers/gpu/nova-core/mm/vram.rs

diff --git a/drivers/gpu/nova-core/mm.rs b/drivers/gpu/nova-core/mm.rs
index f53886f9ed91..7183bdf8bbdf 100644
--- a/drivers/gpu/nova-core/mm.rs
+++ b/drivers/gpu/nova-core/mm.rs
@@ -67,6 +67,8 @@ macro_rules! impl_pfn_bounded {
 mod regs;
 pub(super) mod tlb;
 pub(super) mod vmm;
+#[expect(dead_code)]
+pub(crate) mod vram;
 
 /// GPU Memory Manager - owns all core MM components.
 ///
@@ -99,6 +101,15 @@ pub(crate) fn new(
         })
     }
 
+    /// Creates an initializer for an exact byte range relative to the buddy allocator's base.
+    pub(crate) fn alloc_vram_range(
+        &self,
+        range: ops::Range<u64>,
+        align: Alignment,
+    ) -> impl PinInit<vram::VramBlock, Error> {
+        vram::VramBlock::new(self.buddy(), range, align)
+    }
+
     /// Access the [`GpuBuddy`] allocator.
     pub(crate) fn buddy(&self) -> &GpuBuddy {
         &self.buddy
diff --git a/drivers/gpu/nova-core/mm/vram.rs b/drivers/gpu/nova-core/mm/vram.rs
new file mode 100644
index 000000000000..70d2eea21817
--- /dev/null
+++ b/drivers/gpu/nova-core/mm/vram.rs
@@ -0,0 +1,82 @@
+// SPDX-License-Identifier: GPL-2.0
+// SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
+
+//! VRAM allocation.
+
+use core::ops::Range;
+
+use kernel::{
+    gpu::buddy::{
+        AllocatedBlocks,
+        GpuBuddy,
+        GpuBuddyAllocFlags,
+        GpuBuddyAllocMode, //
+    },
+    num::casts::FromSafeCast,
+    prelude::*,
+    ptr::Alignment, //
+};
+
+use super::PAGE_SIZE;
+
+/// A physically contiguous VRAM allocation.
+///
+/// # Invariants
+///
+/// `range.start <= range.end`.
+#[pin_data]
+pub(crate) struct VramBlock {
+    #[pin]
+    _blocks: AllocatedBlocks,
+    range: Range<u64>,
+}
+
+impl VramBlock {
+    /// Creates an initializer for an exact byte range relative to the buddy allocator's base.
+    ///
+    /// Range and alignment validation run when the initializer executes, before reserving VRAM.
+    pub(crate) fn new(
+        buddy: &GpuBuddy,
+        range: Range<u64>,
+        align: Alignment,
+    ) -> impl PinInit<Self, Error> {
+        const PAGE_SIZE_ALIGN: Alignment = Alignment::new::<PAGE_SIZE>();
+
+        let align = if align > PAGE_SIZE_ALIGN {
+            align
+        } else {
+            PAGE_SIZE_ALIGN
+        };
+        let base = buddy.base_offset();
+        // Preparing this initializer retains the allocator without reserving VRAM. Inverted
+        // ranges use a zero size here and are rejected before the initializer can run.
+        let blocks = buddy.alloc_blocks(
+            GpuBuddyAllocMode::Range(range.clone()),
+            range.end.saturating_sub(range.start),
+            align,
+            GpuBuddyAllocFlags::default(),
+        );
+
+        pin_init::pin_init_scope(move || {
+            if range.start > range.end {
+                return Err(EINVAL);
+            }
+            let start = base.checked_add(range.start).ok_or(EOVERFLOW)?;
+            let end = base.checked_add(range.end).ok_or(EOVERFLOW)?;
+            if !start.is_multiple_of(u64::from_safe_cast(align.as_usize())) {
+                return Err(EINVAL);
+            }
+
+            Ok(try_pin_init!(Self {
+                _blocks <- blocks,
+                // INVARIANT: `range.start <= range.end` was checked above.
+                range: start..end,
+            }))
+        })
+    }
+
+    /// Returns the range covered by this VRAM block.
+    pub(crate) const fn range(&self) -> &Range<u64> {
+        &self.range
+    }
+}
