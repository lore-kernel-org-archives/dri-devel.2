Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A00F606A683
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 13:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZNrVblSB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04F8B10F5CC;
	Tue, 29 Dec 2026 13:57:01 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013034.outbound.protection.outlook.com
 [40.107.201.34])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB66B10EEF8
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 13:56:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JoF24aORfzjtQkYr9ZtynwE+sPS2J72J15R9P4Mb/omP7n0eamIfhdzcyOYNXVvePKoVyocvbgJHLuzCC4K2GKzL9pwjKZu2EfAgq03KaXR+d/Z1d3VkcOyNic6/vjBfbrdLFa7QZ5aGsOcLVaaS9wRUA59B/IMWMhQeK5GHKzWrGg9OctcadnXWLmkbV79B+WfP7twZ3rqgur80E9jyU/+oaqjuASZMnU5W4EUlFbr0dCdRL7egp+ccoxL+ZWkGD6FEUHfjJb4s3kTANTcEqTyzbX9jbJ4tzYSHKl6d+4vwdW8mKNmoZ+hocw1NHXSWSGBxwrq9A+T7DKnb4LQkmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aZTWE5r1AmK3mSSrsYZXXUqZsVoSHcnWnO2xGTJkVqA=;
 b=amdmuHM+eOg8yekmOcn+qsPQOjHK7Fqs1jjy/hfwjk9WIBYdcP/4Xl1SzLDEo6a32FEM5F/IUSXcXs94cuNs+gd6LNvPeGBiI7szTnNab/QLDjRLaOr2PkjugDZZe+r5iQ+7jkjqk/KXFO1sK79ZDWiG6/NCT42xBrS9vBFNkFOaRtIKMSwhmwAF1KkCibgu6MsQdzReZfUfsFZlrClUzpOwGDfCjoo0Lc7cvFcTZeKECALJeun7hD/ybA7ysjo8UDGR8sE+GPcxEPBm/q9N9njVSi+K9Ab/ldABKpNmFXnjWDM37KRVxXBoOqjx7HK0JX71WwuZ1ykVyq6NtS1KQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aZTWE5r1AmK3mSSrsYZXXUqZsVoSHcnWnO2xGTJkVqA=;
 b=ZNrVblSBXIUz2V/KDRYlzIHzN0uXbhVUfZ6zeuxLbcQAw9GpvQyUXtimwKs5rHjcrv2O9fEHOHX7meHrc8yb4OYiCBH+mhTTuKC12sBfq17JbgFk2gpfZpY8E515Ru38jpcwxJnMhFOvnYNARex/k1JPOnJaKCykkSq4um00srsxpsFrqT5bbvAiDzGJO0PlrGdXeYjWyd4pg6IBsl+n1ZgJ4kWX5g6JRZncHvxChp9a2DEml9bfHJT5busF/CTbHUUBeiBCJDjPu7NzMO5RW+CmQ3QBCUHa1d+Dm9MBFJQV8nVYrAxJ3zXRLzmkZn3lhoSOiFj3zYJHMgPYMrVaQg==
Received: from DS7P220CA0082.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:259::16) by
 PH7PR12MB6489.namprd12.prod.outlook.com (2603:10b6:510:1f7::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 13:56:45 +0000
Received: from EA8PEPF0000000A.namprd05.prod.outlook.com
 (2603:10b6:8:259:cafe::88) by DS7P220CA0082.outlook.office365.com
 (2603:10b6:8:259::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Tue, 29
 Dec 2026 13:56:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 EA8PEPF0000000A.mail.protection.outlook.com (10.167.249.233) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 13:56:45 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 05:56:29 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 05:56:14 -0800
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
Subject: [PATCH v9 06/29] gpu: nova-core: mm: add VramBlock
Date: Tue, 29 Dec 2026 19:23:59 +0530
Message-ID: <7e134b39c378742eb1aab51c4b5393447ea3d7f0.1798550026.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: EA8PEPF0000000A:EE_|PH7PR12MB6489:EE_
X-MS-Office365-Filtering-Correlation-Id: be9b1c37-2a34-4de9-0647-08df65b39322
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|7416014|376014|261223233116899003|36860700016|1800799024|23010399003|11063799006|56012099006|6133799003|18002099003|22082099003|261028144727099003|261022113327099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: GKEWOOs0avLFucF0lBd8AwBJdmQxj3tmHe/Niiu1qAuLVg63LWL+Wd3xAABXx+IcffPzUc/ai/K4Eci19QZVE/ywlERIRpgDK206bSdmZQX9B/GhE6YXTRBstBXk4pF51s1FsMAXpEgigDAdxmSvfCSrw+7y9gnEtzq1myr8Os78CkektBF3gt3yNHh9RimXU8KucsibzAMLReAq16fdcZu9sC6rdc4Yi+ZW3e+MU9zCfbdU4Jj5BhKgUsF6JH0KK2VPoScR/TjJZMWATngFT6Fdyy7PSCh2K1di7OauOrTa+nD14CWEaPi9zArOdLZndEX83T4VgydrVvUIvFpR2qTBotTtTuOyR2zmxThbtGxL+Hu4fp5uDtKxZQN9h+qWNPW5i1+/9GnJx9/HgeurjkZv6MHbe9/uj++822SYg8171kNSnca+/vpApml+QQOhwu33T0v2saf8ii06rLfvhxPZvdb/Oz+uMUUTLrj7+4/PhWc3yP0FjTVRYOU3b/1T80DIhSXWvGhMCBkn60SqyVfZPnPY+I+QMGzPDECQSjoAEiDU66P5BT1BLbyz011u1mq+TNZZN5xS5Faem8MONw/zA6w8NgsMrkEaZdzQvoDMQvh9cZd0L7GFy2JIH9ZNAtb8USkXNlddZhPGykeIfU9BKyIpfjLNfb7gqYNYAMyvRRVDY75/Skd0FqRXgImkTZS/R0cX8G04yz2j7uTtmA==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(82310400026)(7416014)(376014)(261223233116899003)(36860700016)(1800799024)(23010399003)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261028144727099003)(261022113327099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: yVoCxXliZ6U/32Su98OrZKpi59X177neZa9TjI2PqukdN5vEC3a0/T+ZYGx3ePeRH0BGHKUHelrE1GmqH6nqjWTduV/Y03HeXCaHszlj+aHbqprjhw6JQUujwJbdUV+lTYDAhMRGFfatWbSUWd05yYq9C19IpskzQSwfDnt+WRzQ9e+0F6kEEGPWYJeNsOzsX/tjrqgIVr2hTNrNuYifzkwXt+/ze1OwuLzWOqwra7uGkxh2jBoNzkiT/k6M45MHdyK/yraB7d08wwHuVsw65nirU4Gh7EbPXH+vbg1k/nSK7q/67c3h4agYg9du6ZnLcTV02Mu3hfQ3ejMGL4W/teqbhAAOeTSVezp6HvFp1BB9OUseOgYrGBNaa68IBn64G7yOIQ0xMu4JEvIWd0utZtbI9nqa1/eAWPxz1GR+Qhv6GDLleVRi88hnF5dkVNp6
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 13:56:45.1273 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: be9b1c37-2a34-4de9-0647-08df65b39322
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: EA8PEPF0000000A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6489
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
 drivers/gpu/nova-core/mm.rs      | 12 +++++
 drivers/gpu/nova-core/mm/vram.rs | 84 ++++++++++++++++++++++++++++++++
 2 files changed, 96 insertions(+)
 create mode 100644 drivers/gpu/nova-core/mm/vram.rs

diff --git a/drivers/gpu/nova-core/mm.rs b/drivers/gpu/nova-core/mm.rs
index 0818358ab12c..d0b88bc916d9 100644
--- a/drivers/gpu/nova-core/mm.rs
+++ b/drivers/gpu/nova-core/mm.rs
@@ -90,6 +90,8 @@ macro_rules! impl_pfn_bounded {
 mod regs;
 pub(super) mod tlb;
 pub(super) mod vmm;
+#[expect(dead_code)]
+pub(crate) mod vram;
 
 /// GPU Memory Manager - owns all core MM components.
 ///
@@ -130,6 +132,16 @@ pub(crate) fn new(
         })
     }
 
+    /// Creates an initializer for an exact byte range relative to the buddy allocator's base.
+    #[expect(dead_code)]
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
index 000000000000..948ef0c2cfcd
--- /dev/null
+++ b/drivers/gpu/nova-core/mm/vram.rs
@@ -0,0 +1,84 @@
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
+    prelude::*,
+    ptr::{
+        Alignable,
+        Alignment, //
+    }, //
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
+            if start.align_down(align) != start {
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
+    /// Returns the absolute physical VRAM byte range, including the buddy allocator's base offset.
+    pub(crate) const fn range(&self) -> &Range<u64> {
+        &self.range
+    }
+}
