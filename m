Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B03B1606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:03:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ofkQHYt+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1B47A10F54B;
	Mon,  7 Dec 2026 18:03:18 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010032.outbound.protection.outlook.com [52.101.85.32])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5545810F54B
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:03:12 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WIy4SZWkCqLV6P3Ve41R4/CQsQgsVSEyGWSAezkwLimSoFAohKnAE48tQC4uSPPGz0mrDLQ3Wr20yaE1avs2lLi+nP1u/FiPAy0lF1rS5SFz/JMg4mwQ4jQlKg6uvZzM4AhsvGmRdbhSM7loGCoqmyNhd6MGlIF8Ub/QKks/+g6FoXVuv0VNtVxDyVnKza126kAoQdPI3dsisxsd9OK6ng94LtR81TO9dJK4lT3zJvNt7tG3lT9ItLrI2Sdxm9OldXK9N5S1Nsk+7LbLRRSgxjXgL0NLs0SFMz0fQYIYKvAOyaIVVxFwGmwRD26jYjZ5W9K7D1YzMrW4OwE+wbY0lA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Bh0rEd+vlMR1DKQyGyp8BM5CWAb3Yf/TEFk8VxIQ8rg=;
 b=MZ37miMMfdWJg+kKJOHGShdph8ylGE58ptEn/4y2r9fpQ6rTKab4lafOA5aXDlsRwwajwihBtPqFIR5yNJsI0CgfQlV+KbSV7WXqxYLBLyvzfQZU6AcuIykW3a9IV6pkMAc1i7yGVpfY+JbnxFOo8mdnEIUuhlwFPy3AznhnlHVuTFdjkDePQIPbuO6Pe05rMY3pmkcmF9TuV51bQptlw+wLCNh6erP3YYMmbsHU7Q2Qrd8+i3WRN5N9MdemxIFTduxpPecJp/MtxqrSxEYR+Ha+p09sjODR6SQNsKkZ7yVEjX1Yvl414Wde3r/Dv1eLu9FCHF6zT2K4DbkxUy42Tg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Bh0rEd+vlMR1DKQyGyp8BM5CWAb3Yf/TEFk8VxIQ8rg=;
 b=ofkQHYt+hvtlTzYYzSu7XqDWe2qPBkKLrw/0VIKAMcYdmjHQu4rs/Vh4Phmm1qwH2Xu9ruP5EUvnyBanN5K8WKAFDfVPJaVxLuNgwtbBuWJR5uQjGtqdFyvvMIMsbG8MiUVNfW1wzobk1x/PvZ+hJP53/l1hEmCRGME6ERlWftptTzNGd4gnXoG16Bl0h1oNST2lKLv1fQWpIZx6m8aps3QeFyUCNuiD17LOTXetbrnEW2PgmRdkq9/GZdtUFXQStoYu1jvcb6RQ8r2qxgD/QPhPZdTt4wF0+yiM3A0Rw3DUnWYB/ESczfZQYsOFLxLGh9buL7KlOb+u57nMKh6Eqg==
Received: from PH7P222CA0017.NAMP222.PROD.OUTLOOK.COM (2603:10b6:510:33a::20)
 by DS0PR12MB8813.namprd12.prod.outlook.com (2603:10b6:8:14e::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:03:03 +0000
Received: from SJ5PEPF000001E9.namprd05.prod.outlook.com
 (2603:10b6:510:33a:cafe::39) by PH7P222CA0017.outlook.office365.com
 (2603:10b6:510:33a::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 18:03:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ5PEPF000001E9.mail.protection.outlook.com (10.167.242.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 18:03:03 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:02:30 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:02:16 -0800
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
Subject: [PATCH v7 03/34] gpu: nova-core: vgpu: decouple boot state from the
 manager
Date: Mon, 7 Dec 2026 23:30:42 +0530
Message-ID: <4ae89034c0f92efadc2236da62735e989c1818a1.1796642647.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001E9:EE_|DS0PR12MB8813:EE_
X-MS-Office365-Filtering-Correlation-Id: 9171c917-09c6-438b-af44-08df548c5686
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|7416014|1800799024|36860700016|11063799006|261009223027099003|261021123027099003|261021121427099003|3023799007|22082099003|18002099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261022113327099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: qprc2nyKXAKCNPPiL+EqytZoK8hGVyPTYoPakt+hPVz6TZ6GZVdwMVAnbjrg8PiGnpFk8njJ2dCYn5ktiBEfk6LtmR2b3iSV4E8phIsyVG4z/KJ63jZU+Ysh8t+toCCnhj2xe4QS9q2DXrEFlA7Hbg7DClu9q24nDIunwh4JJ9obZhGtgYg45dcULkSRR+Ut7bCjw7gfKiCL/fkzzfP0npW+5UcQx4GCeTTUThSxq6jmFaB2B/ORwJxLkx5Xr6e4sEfzRrY5DdPb4ABdXzwfPKjL+74KxWOGfewd4c+nj8kuXurLhzHT7Rmgf+d+Vqy5IycqFQA5YPjpMtlb63wBjkVUgN9QI21s2moSnmRcNpwdeO7/qkfoYHwVelH90dkXFc+9nAoQcX+UC2K1VgiVy5Fq4Rl9B4o/U/QyOtZXcm6kGZBpV36aXKQcGsCHd+Ng0YKCRfg39EjLetIOxf8+Lh5sD2Z7Evxbq/IATGsj036cpXdvVX6lMsQnXGWM2oUv/bLPzGkWJvmMA0YraHd/X+590r2M2b/fuRRy1L9qTEvruQLaL7zsi7Uml/HuP4DB010YzrjSA2GwBuh+Awfz7Ssc2WJn+R7zLAUPxylN6LKVy7/eQ+1Yiojb3oty6PzD1Obe/Crm57xuxrgCGDOM46cZLtMHKeIAfe9uHRGnAbhr9hOXpqYOQdMoCisYZn0RUMhfW1DMiJbS131yavAQvw==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(7416014)(1800799024)(36860700016)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(3023799007)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261022113327099003)(261028144727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: dNWXDOVASSlb024/+OKaw1TPowFw1MSCRkYCvNEhmXf8xt/u+pVLpKH5EMFgpRHIRJ08Jcwy01vHQXQSYvEMxFqPl2J6RYcySePZBzxIHP56xuGmtBnFjhWjI7abYdFJ5F1dyDmOnlB0z9tijLeiiQZIC2HpsJGx/VLWJo4BBHyHagOkKVfy1etcJXjXPuPrDEaKeojhbE5ty7Q5suSY6lTT5FDhyNfRF/wgCwv+g4hjBEdFNWL6D5s19Wtqhnlk6oE17gtTpbMmXShk9yJVXn9+FTK1dTYDeFvFy7HWjukSxR9RGOzqr9s4lZ+mi6H44Y82piY6wYutxNpoDybcR0sD1MAcAbK/kiwAi9nEts+ige8QIZxX7mP0pqBY6zdmNY6Pd9tFwTIk8w+MtsEOFeBKSgbXr3Zboh2/KWGW2iSpvR6J+pzahw+xuQxA1ab5
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:03:03.3413 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9171c917-09c6-438b-af44-08df548c5686
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001E9.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8813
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

GSP boot uses the detected vGPU mode to size firmware resources and
populate GSP_INIT. The mode must be available before resource allocation,
even when vGPU is disabled, but neither boot nor unload needs the runtime
manager.

Move state detection into VgpuState and store the result in GspResources.
Copy the state into GspBootContext, removing its dependency on VgpuManager
and keeping the state available throughout the firmware lifecycle.

No functional change is intended.

Cc: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/fb.rs              |  2 +-
 drivers/gpu/nova-core/gpu.rs             | 10 +++++-----
 drivers/gpu/nova-core/gsp.rs             |  4 ++--
 drivers/gpu/nova-core/gsp/fw/commands.rs |  4 ++--
 drivers/gpu/nova-core/vgpu.rs            | 20 ++++++--------------
 5 files changed, 16 insertions(+), 24 deletions(-)

diff --git a/drivers/gpu/nova-core/fb.rs b/drivers/gpu/nova-core/fb.rs
index e4ff5c4d35ff..fa7f285c44b8 100644
--- a/drivers/gpu/nova-core/fb.rs
+++ b/drivers/gpu/nova-core/fb.rs
@@ -295,7 +295,7 @@ pub(crate) fn wpr2_range(bar: Bar0<'_>) -> Option<Range<u64>> {
 
 /// Computes the number of VF partitions and the WPR2 heap size from the vGPU state.
 fn wpr2_heap_params(ctx: &gsp::GspBootContext<'_, '_>, fb_size: u64) -> Result<(u8, u64)> {
-    Ok(match ctx.vgpu.state() {
+    Ok(match ctx.vgpu_state {
         VgpuState::Disabled => (
             0,
             gsp::LibosParams::from_chipset(ctx.chipset).wpr_heap_size(ctx.chipset, fb_size)?,
diff --git a/drivers/gpu/nova-core/gpu.rs b/drivers/gpu/nova-core/gpu.rs
index e4db5ce47316..27ac63d3eb59 100644
--- a/drivers/gpu/nova-core/gpu.rs
+++ b/drivers/gpu/nova-core/gpu.rs
@@ -53,7 +53,7 @@
         Timer,
         TimerState, //
     },
-    vgpu::VgpuManager, //
+    vgpu::VgpuState,
 };
 
 #[cfg_attr(not(CONFIG_KUNIT = "y"), expect(dead_code))]
@@ -336,7 +336,7 @@ struct GspResources<'gpu> {
     /// Timer state - contains system timer offset
     timer: TimerState,
     /// vGPU state detected before GSP boot.
-    vgpu: VgpuManager,
+    vgpu_state: VgpuState,
     /// GSP runtime data.
     #[pin]
     gsp: Gsp<'gpu>,
@@ -436,7 +436,7 @@ fn drop(self: Pin<&mut Self>) {
                     gsp_falcon: &*this.gsp_falcon,
                     sec2_falcon: &*this.sec2_falcon,
                     fsp: this.fsp.as_mut(),
-                    vgpu: &*this.vgpu,
+                    vgpu_state: *this.vgpu_state,
                 },
                 bundle,
             )
@@ -495,7 +495,7 @@ pub(crate) fn new<'a>(
 
                 timer: Timer::setup(dev, bar, spec.chipset, fsp.as_ref())?,
 
-                vgpu: VgpuManager::new(pdev, spec.chipset, fsp.as_mut()),
+                vgpu_state: VgpuState::new(pdev, spec.chipset, fsp.as_mut()),
 
                 gsp <- Gsp::new(pdev, bar),
 
@@ -509,7 +509,7 @@ pub(crate) fn new<'a>(
                     gsp_falcon,
                     sec2_falcon,
                     fsp: fsp.as_mut(),
-                    vgpu,
+                    vgpu_state: *vgpu_state,
                 })?,
             }),
 
diff --git a/drivers/gpu/nova-core/gsp.rs b/drivers/gpu/nova-core/gsp.rs
index 47bafd2688f5..687f455a17fa 100644
--- a/drivers/gpu/nova-core/gsp.rs
+++ b/drivers/gpu/nova-core/gsp.rs
@@ -50,7 +50,7 @@
         fw::GspArgumentsPadded, //
     },
     num,
-    vgpu::VgpuManager, //
+    vgpu::VgpuState, //
 };
 
 pub(crate) const GSP_PAGE_SHIFT: usize = 12;
@@ -69,7 +69,7 @@ pub(crate) struct GspBootContext<'ctx, 'gpu> {
     pub(crate) gsp_falcon: &'ctx Falcon<'gpu, GspFalcon>,
     pub(crate) sec2_falcon: &'ctx Falcon<'gpu, Sec2Falcon>,
     pub(crate) fsp: Option<&'ctx mut Fsp<'gpu>>,
-    pub(crate) vgpu: &'ctx VgpuManager,
+    pub(crate) vgpu_state: VgpuState,
 }
 
 impl<'ctx, 'gpu> GspBootContext<'ctx, 'gpu> {
diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index 7f880bf708ee..06dccfbaa4a5 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -251,7 +251,7 @@ fn new(dev: &pci::Device<device::Bound>) -> Self {
 
 impl GspInitRequest {
     fn build_vf_info(ctx: &GspBootContext<'_, '_>) -> Result<Option<VfInfo>> {
-        let total_vfs = match ctx.vgpu.state() {
+        let total_vfs = match ctx.vgpu_state {
             VgpuState::Disabled => return Ok(None),
             VgpuState::Enabled { total_vfs } => total_vfs,
         };
@@ -292,7 +292,7 @@ fn build_vf_info(ctx: &GspBootContext<'_, '_>) -> Result<Option<VfInfo>> {
     pub(crate) fn new(ctx: &GspBootContext<'_, '_>) -> Result<Self> {
         let dev = ctx.pdev;
         let chipset = ctx.chipset;
-        let vgpu_state = ctx.vgpu.state();
+        let vgpu_state = ctx.vgpu_state;
         let mut regkeys = KVVec::new();
         for &(name, value) in REGISTRY_ENTRIES {
             regkeys.push(RegKey::new(name, value), GFP_KERNEL)?;
diff --git a/drivers/gpu/nova-core/vgpu.rs b/drivers/gpu/nova-core/vgpu.rs
index 6b7e045acea8..344ad2311466 100644
--- a/drivers/gpu/nova-core/vgpu.rs
+++ b/drivers/gpu/nova-core/vgpu.rs
@@ -1,4 +1,5 @@
 // SPDX-License-Identifier: GPL-2.0
+// SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
 
 use core::num::NonZero;
 
@@ -30,13 +31,10 @@ pub(crate) enum VgpuState {
     },
 }
 
-/// vGPU state manager.
-pub(crate) struct VgpuManager {
-    state: VgpuState,
-}
-
-impl VgpuManager {
-    /// Creates a vGPU manager by querying SR-IOV and the FSP PRC vGPU knob.
+impl VgpuState {
+    /// Detects the boot mode, falling back to disabled if querying the device fails.
+    ///
+    /// Call after creating the FSP and before allocating GSP firmware resources.
     pub(crate) fn new(
         pdev: &pci::Device<device::Core<'_>>,
         chipset: Chipset,
@@ -51,8 +49,7 @@ pub(crate) fn new(
             VgpuState::Disabled
         });
         dev_dbg!(pdev, "vGPU state: {:?}\n", state);
-
-        Self { state }
+        state
     }
 
     /// Detects the vGPU state from the chipset, SR-IOV capability and FSP PRC knob.
@@ -83,9 +80,4 @@ fn detect_state(
             VgpuMode::Disabled => Ok(VgpuState::Disabled),
         }
     }
-
-    /// Returns the detected vGPU state for this boot.
-    pub(crate) fn state(&self) -> VgpuState {
-        self.state
-    }
 }
