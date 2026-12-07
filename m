Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E68C6606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:07:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Vwi4TUeh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 44BDB10E5D9;
	Mon,  7 Dec 2026 18:07:11 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012009.outbound.protection.outlook.com
 [40.107.200.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB78A10E5D9
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:07:04 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ceIVK7bZDDnVaixyaMY/rzQEEm+sq5/qGSFJdT/dSxxotH+auTZIW2WdCllqIRm1AiWKpE22edpFIIiQNoXc0ZXK70GnxERhSmyvpwJ8lxDacZcBydHVHPc8nUJ5eFTX9ft6YF3/zuI939rhsdEnzMewz/qXNuxrnLc0poIWf0JYXpKQHHI1LhZr6qIHBb2uR1UPTAOg5qQ2sIXZEbKVJ/isZsZaCXDbgf1CuU/1pMVt03F7fSv6HPm3lUjDI5wHJGS74fylbRL7Z1/UCHwehxaJ4F5z505OJUEMjeTWIHTdliPM/stXLCBS2BjDEsRTmTCnL4CgvgvODEUDpIbOiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0isu16rl7Os0rYYDRME+24rGceBGGBR67skA57GYYKY=;
 b=w5WKfGbiZgXtVMMNdBFDKUSu1ox7Tn9n674Y5MKSkEumyMKVDNQlQHScja845IotJhVxVv3u37sRdCQJ4Iyx9oJEhAO0pS13nEpnc0dL1xCqqNe+Age7wZqrCIlTIoCS4EvN5D+7cIum+Akk/uPhl+sPHZaDaTmqbnrB3wIo1AdvcPFw5FBpzVCgx/R65mPQgrrk9GDu03AqQGvZh9aiKgV+jP+1Z1jM7vZPSfTZGdXdMq1FFsN/AFG1zIkCaI+K2qGl8rdzOOVyeYHZxLzTTc+2nxqv/nsCUtm6YIUBEvlmiWtFmsXJQvzAzHwTQ2f8sOKBC+QuKlh8BPwZEf3jpw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0isu16rl7Os0rYYDRME+24rGceBGGBR67skA57GYYKY=;
 b=Vwi4TUehpp9dWhsLYFXOtHXYqYxlCXM1RxvrlIs38y01eqi/ETyNEXmKQzKA3toNKpPCuQxeWfFlr7lTg+0ZydVrpCy2druXI+ZC5qn5vTS6I0xim/LDnZLpxSJUWJsabWxdZRP4mLUN/VyS+P3Jjydy2p8LiygQpFRsvS+AXl1d9TDIj951WQtkiyDG69cVnJ7KODfK6dbcVEumB0he6+WI+W3rPgSlEYOA33Nb88rwg1eITw+krfk1ikX09Mvpl25jHLpdxt+IixYnGq5+Pl+zYu7xp5G8TeuZ0FoHsPyQMlHnMT0Qr+cM+3/H6ezq7vz6mrsxeuZE9a0jBLczRQ==
Received: from DM6PR03CA0119.namprd03.prod.outlook.com (2603:10b6:5:100::37)
 by SA1PR12MB7412.namprd12.prod.outlook.com (2603:10b6:806:2b2::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:06:52 +0000
Received: from DS4PEPF000001BF.namprd21.prod.outlook.com
 (2603:10b6:5:100:cafe::30) by DM6PR03CA0119.outlook.office365.com
 (2603:10b6:5:100::37) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 18:06:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 DS4PEPF000001BF.mail.protection.outlook.com (10.167.23.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Mon, 7 Dec 2026 18:06:50 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:06:24 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:06:10 -0800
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
Subject: [PATCH v7 20/34] gpu: nova-core: vgpu: add VRAM slot pool
Date: Mon, 7 Dec 2026 23:30:59 +0530
Message-ID: <56c2e7ca611d327f0bca17927da5218c30d5face.1796642647.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: DS4PEPF000001BF:EE_|SA1PR12MB7412:EE_
X-MS-Office365-Filtering-Correlation-Id: 82071fc1-09ec-4df8-70e4-08df548cddf5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|82310400026|376014|23010399003|1800799024|36860700016|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261026121527099003|261102123227099003|261028144727099003|261026140227099003|261022113327099003|261021121427099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: WrTOm+qX1VA17x840bbwTyULobrs3psYNXVx0IEcqt2ja0B7IyAm5kbhygnqcFLxX+A+M8KgnzsFs8TmqwhSq21/i66Z6pRRQ7W4t5m0u7mHe3Oo90Iau2rp46LCaTg7HHdMFuWryc8/B1Bis4bWo0BPSrKlvyQQ/gtJzslsT3Vuzgta8DVAnryijxxcvCa87fsNqSccNU7NJOFvCSaIhShEjoj4+ufF/P0icd9IHMv1xafWrzY+iqhCPFUuQ5mS7WMfW8mywIKmgllxVBAIPzHsatpXCR06pU0najQ1i1THyU8lQQ1qeIc+aXc3atPTPJVXMj38WPmNvgrTHb7MkaPJnxfsOsLWlBGrklhBneeTmNPoF6bZ3euUxtCPdHN8Oz+HcEj4j2U1W3ckZtbpsxQpJFxVKjgl+HSZh5O1iJ0FMzZdyxtlT8LwTXtHJkZt4M8ixRqbuC1fJgkcz2C2NFloNv8Q/7V8gChih4Ks9cJscvGE1r2BhPgSqZovCe3T25wRmJBN9xEQkwcmyW/sncqDcUOLlqnrEFYH0ixqEkVBjmkWAaSNTkH5JQlYPDmJFLq9zjsCwk4SQXVvIP+VBQcmreri4S3fVsWqLGhxOC8xsC42KcIywFRmC5lfgtkyD4ZGHPZgdf2pbgbdAPDR/xdDWlK8Fkjw1VWLzrv35ARO7BxDDVomWfj2UW6FOV6Cx6cqFR4+C0vsX8bMKqzHyg==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(7416014)(82310400026)(376014)(23010399003)(1800799024)(36860700016)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261028144727099003)(261026140227099003)(261022113327099003)(261021121427099003)(261022075727099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: mO/KGKUjZD2v/TBmJI5WBFiafuTVVoxU8huQ+G2EKbKOpQgWPTQEO6EiDuvkrGWQjRK3aUv0VDA94QIV8NBCmgTJQSQzzCyb708DGcUlLGd4F/A5SVUXYhDWxuYkcpe8NqUk7M3tVtbHDGnc33aGSzV1vj1SfQTrupwLLN3QTRbMoIqo8s4yK6boCsDAQsNga5G2YiDQnHsuRXFHcbjS1Bw8ZK7FVDZTV68DfEnrSsY9cL021N7gLPA6YiCOIDZVhzAJMV7EGsw7fyYK7a1/7T3hIweOWrg2a67yLPf7Viy2m5dlNlHj7I5RWTnw5638VyNok4cRS4dFNZtEbfXY0+lxkOdv0v7qHAAcYpLRj0c1POusQcg8fRlE1ZmcxAwIS2lXFzzIGorYEvpfqK/QhBinPxgUHPvSA6hPPW0YINdh2UY5OuQuX9waKE4sP5A9
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:06:50.4899 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 82071fc1-09ec-4df8-70e4-08df548cddf5
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: DS4PEPF000001BF.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7412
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
 drivers/gpu/nova-core/vgpu.rs      |   1 +
 drivers/gpu/nova-core/vgpu/vram.rs | 169 +++++++++++++++++++++++++++++
 2 files changed, 170 insertions(+)
 create mode 100644 drivers/gpu/nova-core/vgpu/vram.rs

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
index 000000000000..c5f0c25c2e7c
--- /dev/null
+++ b/drivers/gpu/nova-core/vgpu/vram.rs
@@ -0,0 +1,169 @@
+// SPDX-License-Identifier: GPL-2.0
+// SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
+
+//! VRAM slot allocation for vGPU instances.
+
+use kernel::{
+    prelude::*,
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
+const VRAM_SLOT_MIN_ALIGN: u64 = u64::SZ_4K;
+// `VRAM_SLOT_MIN_ALIGN` is used for alignment.
+static_assert!(VRAM_SLOT_MIN_ALIGN.is_power_of_two());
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
+    fb_align: u64,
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
+        let fb_align = core::cmp::max(fb_align, VRAM_SLOT_MIN_ALIGN);
+
+        if !fb_align.is_power_of_two()
+            || !fb_size.is_multiple_of(fb_align)
+            || !heap_size.is_multiple_of(VRAM_SLOT_MIN_ALIGN)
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
+        let backing = mm.alloc_vram_range(0..pool_size, cv!(VRAM_SLOT_MIN_ALIGN));
+        pin_init::pin_init_scope(move || {
+            let (fb_region_size, _) = sizes.ok_or(EINVAL)?;
+            let fb_align = layout.fb_align;
+
+            Ok(try_pin_init!(Self {
+                backing <- backing,
+                layout,
+                fb_region_size,
+                _: {
+                    if !backing.range().start.is_multiple_of(fb_align) {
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
