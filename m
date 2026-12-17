Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63B59606C9B0
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=J7UAemcV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A7AB9113339;
	Thu, 17 Dec 2026 18:50:28 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012049.outbound.protection.outlook.com [40.107.209.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 493AD113338
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:50:17 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uiHOklaCFBMC0eSZXlQ6SVMP9ZQl6qYogCun2utoUbZ1B3eWisXmvWxKK0jeDS2xVOWntZTRe2ClJRxayXZEePuLAJiX74Vit1nfkq4DPnjqIPpGQtQs/VctI7Q6O+MtYb8MFGfwpVhKHXNImRTeqlRIXWn1IwyGKrUHNrUckCH/kGdMFI/G2KejUq306eJdHntauLh9iG5MBFoaVr30ZvS24Zrf0ftUxzlrWT8Zku5rAstXgvSwRTiLC1Yz9/FLAoDdx1GSm6chlH2T63mLT089LsYOPIo/crbGxiAya9BHYmXnjSr/GGn/z91E2csmvQcxVlXd+bpNbjcAni3xaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V8lYilyvtjooRkqclCcD2ambdtzCQXK9z4vZQFJo6+M=;
 b=Zeh89GYzQsCS3VyUTtnpv5QNRNTfc4Q4wrY64uKBZ5w/bSP+OyYN/jO7yEHz1EyttOsVirTrpKeK0v9/b5MqVxwZraQ65D3t+DZlABKd73Y5YwIzP81gfN1zPon0RiF0dSvpINGHoSXkmuw2atNCx6hdjQBJGbLl0fGnpnn4NhTFzdsaTyzwmt3C3a8IlV4jVHqXdchMeFT5KvpvbIZSakA0pCeLW1+HgbZhl4TlnkchA6s9mv+gWD+jaaJ+RRrwZUFETBC7kxD+/NCkdDX5MEs8uc1ml310YPZSqTbTHaJWlyfaMQniaoIL9YuaFkOA55D2TkV6vQvyVu9m7tRdfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V8lYilyvtjooRkqclCcD2ambdtzCQXK9z4vZQFJo6+M=;
 b=J7UAemcVqgI9YZxfVyS56xDCZEYOppPR/zwpYovFNipFXyTdJm8YbU/+F+iQZWIP1glRowSmkgk2DP3wyD4Rou04hm1WqQ8JBhkSARD4QUkBFfcNiZNR5QvuyJt58J14C7a1gq/tnkp2beDAwmPiwXUA/+vtNXN5+TnXUDd8oej9DPL0GM6JmNYZH8ODYaFTDiZOv1BqQqdqHtj9q+5h+Ad5yZQeIIf6wnKtSQs8dO+LK9TlDDCM/q3v/5qG7Yjg34tgqSn9CuyMj0+Byge6WyT5lH2+wYvhi7TsQGUOGMZwt91w6wvm4yL0w+FZjoX8Xkh+eVgxnVg4DQZ9zQ2tAQ==
Received: from CH0PR03CA0410.namprd03.prod.outlook.com (2603:10b6:610:11b::22)
 by LV5PR12MB9778.namprd12.prod.outlook.com (2603:10b6:408:300::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Thu, 17 Dec
 2026 18:50:11 +0000
Received: from CH2PEPF00016D4E.namprd02.prod.outlook.com
 (2603:10b6:610:11b:cafe::78) by CH0PR03CA0410.outlook.office365.com
 (2603:10b6:610:11b::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 18:50:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 CH2PEPF00016D4E.mail.protection.outlook.com (10.167.244.123) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 18:50:11 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 10:49:57 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 10:49:42 -0800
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
Subject: [PATCH v8 18/32] gpu: nova-core: vgpu: add VRAM slot pool
Date: Fri, 18 Dec 2026 00:14:26 +0530
Message-ID: <4d5579e32cbed46c53c61d4546797187efd44bee.1797530386.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4E:EE_|LV5PR12MB9778:EE_
X-MS-Office365-Filtering-Correlation-Id: 3b492794-79b1-4ff9-75b9-08df5c6e9434
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|1800799024|23010399003|7416014|376014|56012099006|11063799006|22082099003|18002099003|261021121427099003|261026121527099003|261022113327099003|261022105027099003|261026140227099003|261009223027099003|261022075727099003|261021123027099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: yBCdri2g2LtG1s21CJBw4ENuge8iBCPMQ6L4e+cvoZdLCYPPtVPkrzmjDpG4of4LcHrjSlc3ob1H1hpO3AB1fwoTPHz6kz779DVhj07aL2CwtfpatZRvRw7B1epS9xrvMCeEVbrwOenMpeFx5MMoNsF3AhCliM4n34TQaPOzz8m8zBnmYExXE60XohitIDQt8x6hq2yGkrUAV6/8eJfa8Qiv/tX5IjzwBHascpwUIHPHv2rp8EbBure3mojGQsNbuXTU08iyDmbB8RZO1Jj1x+LpEq4p7qYVV1jJPIJKa62Iy9jWBa9Uj/yV12kWzohMdAus71xitQKNSX5UZJ93uS5aHGf+jj60rxYG2lSAoYjWaTR+52WfMd6qxbzQJ+HHs+LaHFLg0q8IiDmu8EJQ2Zh5G//w3bEb31RgRPqMWaqwwTGMQwpEoiqJFeebFKcDWihWhryjf5Ln71qFQQFVIS0h5P6iA/O/JiW2RPNKX52DUgNYMigD32Ikh3w83b8iwSqkjWSZKq8KkPqdejiWzvKuI7tydljwyESDTAITFlbBb/rrONMe6oZ9oFtHzrMv34p7E++PAJ6paSk0mb3UTaXd40fFjY/cIPth4vR+VLYPZ9uo4Mgb5fFtAMV+XVIhNFTIcUAweoHBRa7gvZNj6or/xFVkutykAjH2LqdpYpppes7yXf7Q/siVGo5zwwBmIdxPfVA/uXk/F5t1rb57Mg==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(7416014)(376014)(56012099006)(11063799006)(22082099003)(18002099003)(261021121427099003)(261026121527099003)(261022113327099003)(261022105027099003)(261026140227099003)(261009223027099003)(261022075727099003)(261021123027099003)(261028144727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: cGgD+2Xw3izUJGyVhCkFvHcf7Noc7ePrtBtUSyPkBQ6MhlgvidEZ0hPFNfGrX9Ajh1q5utFelMBDUmXlJpKuJ3STqkCo4VQhN/TMiEjIICdFwCOed5igIBgNuHvdaEi4QJQsSn7P5MSFpR23E7RzVhZXeNSvSbd3JQmHMnwDp0ux7y77UB0yf9p5zeVqGlXMchRBPpYE4cHsSuMG/xRcCSs82n0bcIuf18/ez+TSB7e5SERWL9/9du/7xUInhEp90k3fSEzFHDJO4121rFMPRmPEe85En58va63pl5kia4fbrtWmu+LdOK9i47tOcglhhHH9HWtRDvFUqV9QbwDouHuA0aNImamzNAsi8wOrJzf5sOvvKj5SaoVIwO8+Cv6VOd0HpjaaY7dKuU9wtC+YnsDVyHR5TRe4sgeKN6Eb8NDJGCYea7ccC+YoVd27uLXx
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:50:11.1437 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3b492794-79b1-4ff9-75b9-08df5c6e9434
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF00016D4E.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV5PR12MB9778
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

A vGPU type specifies the guest VRAM and GSP plugin management-heap
sizes for each instance. Allocating these regions independently
fragments VRAM and does not preserve a stable layout for the vGPU type.

Add a standalone pinned slot pool that reserves one exact VRAM range for
all slots of one layout. Embed its VramBlock directly in the pool and
provide borrowed framebuffer and management-heap regions for each slot.

Carry the pool borrow in VgpuVramSlot so a slot cannot outlive its backing
allocation. Dropping the pool drops its block and returns the reservation
to the buddy allocator after all borrowers and device accesses have ended.

Co-developed-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/mm.rs        |   1 -
 drivers/gpu/nova-core/vgpu.rs      |   1 +
 drivers/gpu/nova-core/vgpu/vram.rs | 178 +++++++++++++++++++++++++++++
 3 files changed, 179 insertions(+), 1 deletion(-)
 create mode 100644 drivers/gpu/nova-core/vgpu/vram.rs

diff --git a/drivers/gpu/nova-core/mm.rs b/drivers/gpu/nova-core/mm.rs
index d0b88bc916d9..9592078efd65 100644
--- a/drivers/gpu/nova-core/mm.rs
+++ b/drivers/gpu/nova-core/mm.rs
@@ -133,7 +133,6 @@ pub(crate) fn new(
     }
 
     /// Creates an initializer for an exact byte range relative to the buddy allocator's base.
-    #[expect(dead_code)]
     pub(crate) fn alloc_vram_range(
         &self,
         range: ops::Range<u64>,
diff --git a/drivers/gpu/nova-core/vgpu.rs b/drivers/gpu/nova-core/vgpu.rs
index 7f73d8be1142..5a94ce63d184 100644
--- a/drivers/gpu/nova-core/vgpu.rs
+++ b/drivers/gpu/nova-core/vgpu.rs
@@ -23,6 +23,7 @@
 
 mod fw;
 mod hal;
+mod vram;
 
 /// vGPU state detected during GPU construction.
 #[derive(Debug, Clone, Copy)]
diff --git a/drivers/gpu/nova-core/vgpu/vram.rs b/drivers/gpu/nova-core/vgpu/vram.rs
new file mode 100644
index 000000000000..85a7c48c040e
--- /dev/null
+++ b/drivers/gpu/nova-core/vgpu/vram.rs
@@ -0,0 +1,178 @@
+// SPDX-License-Identifier: GPL-2.0
+// SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
+
+//! VRAM slot allocation for vGPU instances.
+
+use kernel::{
+    prelude::*,
+    ptr::{
+        Alignable,
+        Alignment, //
+    },
+    sizes::SizeConstants, //
+};
+
+use crate::mm::{
+    vram::{
+        VramBlock,
+        VramRegion, //
+    },
+    GpuMm, //
+};
+
+const VRAM_SLOT_MIN_ALIGN: Alignment = Alignment::SZ_4K;
+
+/// Describes the VRAM layout used by vGPU instances.
+#[derive(PartialEq)]
+pub(super) struct VgpuVramLayout {
+    // Firmware ID of the vGPU type this layout was built for.
+    type_id: u32,
+    // Maximum number of slots with this layout.
+    max_slots: u32,
+    // Size of the framebuffer for a vGPU instance.
+    fb_size: u64,
+    // Size of heap for a vGPU instance.
+    heap_size: u64,
+    // Alignment of the framebuffer for vGPU instances.
+    fb_align: Alignment,
+}
+
+#[expect(dead_code)]
+impl VgpuVramLayout {
+    pub(super) fn new(
+        type_id: u32,
+        max_slots: u32,
+        fb_size: u64,
+        heap_size: u64,
+        fb_align: u64,
+    ) -> Result<Self> {
+        if max_slots == 0 || fb_size == 0 || heap_size == 0 {
+            return Err(EINVAL);
+        }
+
+        let fb_align = usize::try_from(fb_align).map_err(|_| EINVAL)?;
+        let fb_align = if fb_align == 0 {
+            VRAM_SLOT_MIN_ALIGN
+        } else {
+            Alignment::new_checked(fb_align)
+                .ok_or(EINVAL)?
+                .max(VRAM_SLOT_MIN_ALIGN)
+        };
+
+        if fb_size.align_down(fb_align) != fb_size
+            || heap_size.align_down(VRAM_SLOT_MIN_ALIGN) != heap_size
+        {
+            return Err(EINVAL);
+        }
+
+        Ok(Self {
+            type_id,
+            max_slots,
+            fb_size,
+            heap_size,
+            fb_align,
+        })
+    }
+
+    pub(super) fn max_slots(&self) -> u32 {
+        self.max_slots
+    }
+}
+
+/// A description of a VRAM slot.
+///
+/// All device accesses and mappings of its regions must end before dropping the slot.
+#[must_use]
+#[expect(dead_code)]
+pub(super) struct VgpuVramSlot<'pool> {
+    /// Framebuffer VRAM region.
+    pub(super) fbmem: VramRegion<'pool>,
+    /// Management heap VRAM region.
+    pub(super) mgmt_heap: VramRegion<'pool>,
+    /// Index of this slot.
+    pub(super) index: u32,
+}
+
+/// A pool of VRAM slots, split according to a [`VgpuVramLayout`].
+#[pin_data]
+pub(super) struct VgpuVramSlotPool {
+    #[pin]
+    backing: VramBlock,
+    layout: VgpuVramLayout,
+    fb_region_size: u64,
+}
+
+#[expect(dead_code)]
+impl VgpuVramSlotPool {
+    /// Reserve the VRAM for all possible slots of `layout`, and returns a [`VgpuVramSlotPool`] that
+    /// can provide these slots.
+    pub(super) fn new(mm: &GpuMm<'_>, layout: VgpuVramLayout) -> impl PinInit<Self, Error> {
+        let max_slots = u64::from(layout.max_slots);
+        // Keep guest VRAM slots contiguous so each starts at `fb_align`;
+        // interleaving page-aligned heaps could misalign later slots.
+        let sizes = layout
+            .fb_size
+            .checked_mul(max_slots)
+            .zip(layout.heap_size.checked_mul(max_slots))
+            .and_then(|(fb, heap)| fb.checked_add(heap).map(|total| (fb, total)));
+
+        // Retain the allocator without borrowing `mm` or reserving VRAM. Overflow uses an empty
+        // placeholder; the initializer reports the error before attempting the allocation.
+        let pool_size = sizes.map_or(0, |(_, total)| total);
+        let backing = mm.alloc_vram_range(0..pool_size, VRAM_SLOT_MIN_ALIGN);
+        pin_init::pin_init_scope(move || {
+            let (fb_region_size, _) = sizes.ok_or(EINVAL)?;
+            let fb_align = layout.fb_align;
+
+            Ok(try_pin_init!(Self {
+                backing <- backing,
+                layout,
+                fb_region_size,
+                _: {
+                    let start = backing.range().start;
+                    if start.align_down(fb_align) != start {
+                        Err::<(), Error>(EINVAL)?;
+                    }
+                },
+            }))
+        })
+    }
+
+    pub(super) fn max_slots(&self) -> u32 {
+        self.layout.max_slots()
+    }
+
+    /// Returns `true` if `layout` is identical to the layout used by this pool.
+    pub(super) fn matches_layout(&self, layout: &VgpuVramLayout) -> bool {
+        &self.layout == layout
+    }
+
+    /// Returns the VRAM slot corresponding to `index`, or `EINVAL` if `index` is not a valid slot
+    /// index for the pool's layout.
+    pub(super) fn slot(&self, index: u32) -> Result<VgpuVramSlot<'_>> {
+        if index >= self.layout.max_slots {
+            return Err(EINVAL);
+        }
+
+        let fb_size = self.layout.fb_size;
+        let fb_offset = fb_size.checked_mul(index.into()).ok_or(EINVAL)?;
+        let fb_end = fb_offset.checked_add(fb_size).ok_or(EINVAL)?;
+
+        let heap_size = self.layout.heap_size;
+        let heap_slot_offset = heap_size.checked_mul(index.into()).ok_or(EINVAL)?;
+        let heap_offset = self
+            .fb_region_size
+            .checked_add(heap_slot_offset)
+            .ok_or(EINVAL)?;
+        let heap_end = heap_offset.checked_add(heap_size).ok_or(EINVAL)?;
+
+        let fbmem = self.backing.region(fb_offset..fb_end)?;
+        let mgmt_heap = self.backing.region(heap_offset..heap_end)?;
+
+        Ok(VgpuVramSlot {
+            fbmem,
+            mgmt_heap,
+            index,
+        })
+    }
+}
