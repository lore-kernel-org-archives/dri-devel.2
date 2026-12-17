Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CE49606A68D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:48:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=B+di/e5V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 905A210F044;
	Thu, 17 Dec 2026 18:48:21 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010014.outbound.protection.outlook.com
 [40.93.198.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F1FC113247
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:48:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OEYd+AYFIBDZRim5PWmxV4GxUVMpwNH8QbsS21RglxwfXorc0ReqckbUh3seurQTXdvniENDJ3m8Xr0PAZVNPM0QHc70fQ5MHZfaIodZn5VsunBHWl+3lWDkR8zYBpq0TESsaR2UViwKGV/TlkDhJx57FMZnjIvB4L9u1aUc00GWCna6tyVrSfzU1v54KMz8OJ/wXMtCLvFumHnRW7BlNSL3UR/TsufCo44LWqJzuQbibIjvUOgZfUQQ1xG5bE5aPjsLWehD7MI2UXhndekVUj3TMMrCCfBYvV14XcKTFkAKsFX+TdXpQxhFzcemlnZfzrILN7pCl0tgVLpdAoEB+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aZTWE5r1AmK3mSSrsYZXXUqZsVoSHcnWnO2xGTJkVqA=;
 b=UiJcFfrDwL8ezCUjpcBt8uKaCGIk1n+oP0EFKLHxMI1MrHFziRcGuCXeMzRfQPSAXm0Ryh3MZvpGC1cFufQHsx6V0/j9Wyt7s+XPm9afUcGU5yXVrjysZSppSQ4lQPwhT7DcHJiXbylemqR9JlwMwJpu1Thfn1r15WXmTCkzdDdhzVI3Pws+EMO0Qo3EQXzSrnmhwwPmiG5OnhEK+B+92/JH/6qQg+q+PUpvqwpvt4K0RGBe0ee/n8wgVw9bpUkePTujq2mL1PP/4SFhF3npCocHWJ2aPU/KqEyIItrFNzWTMhpjw1Wa/JuFpIml1yePTyJB12sGTBJm6/5tuulB2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aZTWE5r1AmK3mSSrsYZXXUqZsVoSHcnWnO2xGTJkVqA=;
 b=B+di/e5VzSzdWtSlABaJFBchxlA64nh5Tm3irNnFRIZ6FkKXexNY39atE0A1kyKV0AtobqBmrrP+vBIvG1rJ/UkeOJ5yS3DppRqOfMrJBf74lK1+J0vWlhfN1tUMNDyiZ4yIcfT3fh9YYw0foOI3G+pG1zPnbt/VjExq8rfg6I3QKSdZsHBV8YzucWHnaQz7qUzRwiqAxkuWPDlee/IdAWIxi2wf1Dy35+Qsy+xBS0nj1JywSzk4sFKKNHRuHo77flowzG1F9mIg4rhk5G1EKL9KsFUlbgUrRKXFBjKeRijj9aCl/Cva6igH09HpwZgZ3TW/RnN+QFF37QknopwY+A==
Received: from PH8PR07CA0030.namprd07.prod.outlook.com (2603:10b6:510:2cf::16)
 by PH7PR12MB9126.namprd12.prod.outlook.com (2603:10b6:510:2f0::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 18:48:08 +0000
Received: from SJ1PEPF000037B9.namprd05.prod.outlook.com
 (2603:10b6:510:2cf:cafe::a6) by PH8PR07CA0030.outlook.office365.com
 (2603:10b6:510:2cf::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 18:48:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 SJ1PEPF000037B9.mail.protection.outlook.com (10.167.244.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 18:48:08 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 10:47:44 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 10:47:29 -0800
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
Subject: [PATCH v8 09/32] gpu: nova-core: mm: add VramBlock
Date: Fri, 18 Dec 2026 00:14:17 +0530
Message-ID: <44ef56fd4c65b751b33738c9e0b04db7d61f9173.1797530386.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B9:EE_|PH7PR12MB9126:EE_
X-MS-Office365-Filtering-Correlation-Id: a1a4c536-ce44-4338-6b96-08df5c6e4b0f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|376014|7416014|1800799024|22082099003|18002099003|10067099003|261028144727099003|261102123227099003|261009223027099003|261026121527099003|261022113327099003|261022105027099003|261021121427099003|261026140227099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: nUpXPnriJhC542sjcvrFTAdnIXmRxJ9w6pbATEh8zc/vMn/h9vVVfW+ltYYmcbi6D3IDNE+7Ip51SjgCmcbEmvGH9TEN++aeG0DQxS+Wa/fYOBqIZFFv7RkGAW9jqNDsdBkuOZWI4yWi0wsNWvAlVySlMpT01wyL3H7ZK1ie3Opt+D4zj0C1kf5S0DMejAwLDnkmjs2Awz2GdezJyzQZR6/bPEOP3AKO/3StAM/363YovIlg+5YB1W2bsERORXnDsfB+96aI7RgjQsu3t3fKA4ejQ/FsL/jzoSACxMSTHJML4+ukoZq/FpTa1nqlTW3Ho6yGNAHMSqRcJUoFuT5tR3JgrGRL2eXAGv7fKWsWh9VCD1KL0I/ERs/b4gDr1ntpR4F3c/HQfu+40E8F8Dy1yMxIqYJnTwHEr0mcRPJutcsTVv0GIhwiG2tFihibo8FaTF2c+94Ggtfquf0HKthqkF+utZM5/yZ7s+MAv2tSdMq3vHmsZKtIzTNU5zj9oCnUsRPd8ENXsLg4GB2yZbe//iwfI0Jg8fSVEEODFJ3aC1ZaiooN0opF4G7XMn1+miwBLzkgfgiDrIllp1y3MwNhVYURnor7P/w/l7RC+sDUqhHJbTbPi0DkL2szf/2yM0wJV3nKJktyprQ2xWlwYgHdEghXlM6dCmb4lwlC9M6siX1cxBmg92GTGjVs2XaQyIzXXgfem/3U1SvGcV7pUwFSXA==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(376014)(7416014)(1800799024)(22082099003)(18002099003)(10067099003)(261028144727099003)(261102123227099003)(261009223027099003)(261026121527099003)(261022113327099003)(261022105027099003)(261021121427099003)(261026140227099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: cmzDgKZn1Z7rCq3wVYqdeCW9YhPZtoI5yHovDA5FA/TdyLlGAunuloAkpqYjI5b0lSPIO4zkRlzL5pM07ENJ5DP1rAvx0PuoAZd+IFAK+Ihq69U/LvGxbOvtB0PKBExMzFBJJI0em74nBg1E8s45bobImfFiASVu314p8qzNKTWd5XDoNWY0tPAhc5Zw2b7BlprpB3uC5WxA2nsYkM5+MA7uH71tPunHe6jTkUjZpw0DfSZTvFFjL841mZpMSpqAyZr04R4J7T8Ys85j/xaubVtwh0lXX/+aAqDPqR8p7eVeeYIJXOyxy2yd+vB5zs3EzJv+TkMzE3TAMfSMRUpr90mPxitNa2UyMge77l1oINbjJI1/JWExwTCHgQuXaPUJe/kcX1vxXRNK/AsoKHSCLbcT0QzWZcQfBAqfOYj3lHk5hXJf58xQgO7xJoM29Hzs
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:48:08.5080 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a1a4c536-ce44-4338-6b96-08df5c6e4b0f
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B9.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB9126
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
