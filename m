Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09C5B606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=svdZ74xB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6509310FF04;
	Wed,  2 Dec 2026 08:33:31 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012030.outbound.protection.outlook.com [52.101.53.30])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C469C10FF08
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 08:33:24 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zVluN/VY2H/Oua7uBbMFYc/mrEuEYU/Sw4rLNIfXCHTDqXB/Iw6KaBrVYJh1edZdKA8/Wda6C94uMzpj3RgEjQjmPhz2hPytirgJmTU4j1tK/k9k5Z1WF5UDpaM/hF9SOf3o0hAvcvFdAcA8s/9wBOEu62oSMjow7Q93nU2rCYHkb/wQ+EGEOuAxmA4YEQTW/UgO2w5iK0UNu+Gb4PXijrFTAuT0bbX/IhllrdfLUxj4qYUkHeoImrC71IREoUxUT2RcJQiVx5570fQ8H12UXkRrYJVbT5HsMG9DBJpYlzEds3t6/KazaLl1fEa1uhXF/2wJxrIZhcRnUW1+PFjcxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TLCx3mTNHs75jBqlNmgjQGtr9HS3YvWNDS5buJwUkVY=;
 b=KNYOSqroEUE8jsp8EwXC1qzSKoG9bv+zrc1X3xoDxA4RVlEp1rbMDiNGK5gi+D7/I3jpyLuiu5utncC9Qo+u8expjPbj2u9qdbqf44gmM+sCJW+ftMROVHuxVUvpBNGcVjmLbbR5QqfcM3SZUdmk9LjquWlaEhm7BsV70x0OIsOGgopmNrKHVFwXlGGNzwU2h6WFi024hnWQCPhgKrpOcpSmM9iPfOaHvx/emwjTXMLKTx0Tdcm6kVSltzyxF4hg8HpiqWq+c6or8jYq9ltAuBSqogEuggxY3XSkpZn/xmStiniPdZT0UYUNxGC571ZB6YoBzJevpPeiQ1pwjJEOxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TLCx3mTNHs75jBqlNmgjQGtr9HS3YvWNDS5buJwUkVY=;
 b=svdZ74xBtrgdRrIiq68CmG9YEQ/XjZTy8JAdRiM4JbBnf1lgyIEjwAEIbjxAM8EEeKxgfKAJvUOSwuWJCzYo8VD/S5KW9m9NEAEA6l1F3bOaOL61iRRMTHhJoCFJrZDvxMxNl+wi8wA861rQ3eFLOLKqvfBtgt64PAoV96Uee8PyioboZ+WV4rE65+lNOqS+pQrKbPirQIqy0AHSAvimb5FDuhIbrUDr7VU69sxIull1embC8h2QQTSOKjJipN/M5wR7sv4kApJN4wOSB35EC6JqVvOwCyRXUtWQ56yJM3FjoFXqTQfqipY2oHZCE+lOnyFUz6NZVXWIEp59IyB5mQ==
Received: from BN9PR03CA0884.namprd03.prod.outlook.com (2603:10b6:408:13c::19)
 by CH2PR12MB4200.namprd12.prod.outlook.com (2603:10b6:610:ac::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 08:33:15 +0000
Received: from BN2PEPF0000A98D.namprd04.prod.outlook.com
 (2603:10b6:408:13c:cafe::4f) by BN9PR03CA0884.outlook.office365.com
 (2603:10b6:408:13c::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 08:33:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BN2PEPF0000A98D.mail.protection.outlook.com (10.167.248.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 08:33:15 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 00:32:58 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 00:32:44 -0800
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
Subject: [PATCH v6 03/34] gpu: nova-core: vgpu: decouple boot state from the
 manager
Date: Wed, 2 Dec 2026 13:58:27 +0530
Message-ID: <e9a0dc259b6b9efdc6753713afe9772550bf4d19.1796191007.git.alkumar@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796191007.git.alkumar@nvidia.com>
References: <cover.1796191007.git.alkumar@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A98D:EE_|CH2PR12MB4200:EE_
X-MS-Office365-Filtering-Correlation-Id: a8f9b7f5-345a-4229-1788-08df504ee8e3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|1800799024|7416014|376014|11063799006|261009223027099003|18002099003|22082099003|3023799007|56012099006|10067099003|261102123227099003|261022105027099003|261026121527099003|261022113327099003|261028144727099003|261021123027099003|261026140227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: QQijqeoLjXZ/nIz8Rpc7brR7euGbk46NQd7NV3ptccyVc7fXYc80Uxu3zud6Ob6pBGWA6raIL0NedEJaM+H1IPOugoo47hOTY+jQZIc2Y6+HG3tz60Susexcy33U5FOQtUojpgTL0zi/xqaxFg+yXdpgwInT6QOJ7gHhTI4mf9ePyYEbTLf3wZzDQG81dfzThtcR5szbm7yQfGPJGgC8V+hKfliVDpseBEr5MF3+WfNE+rxreGEIRGbRTaRe0DbSMEuTbEZnycJFI0EStobpYDvcSADEICckKuM16BMdlGwDLEY+ahvQ5BtvRB1/8pJPJyljMJEp5HEO0kaniqoR2a05uB/2wSJ95uQAF4JGuxReOhxmoUdAeUzabOg5sPZ9St1CmPS9ipKeNj11fdUk/PoZetQFcADvZCAxzdG3sfE9kjEiJ6j2o1Ge0cJzo3moOS+PhJ5aMTW41n7kNWiGiwLCMZJRW8ooh3jDaT+BCWos5MObzVKcwVjoFo6/FfPuBEC9kxGHjyrz+7t9mtPH6f/BGpdUn3kCOkQsAdfiNvwUsTK/SDgYEbLNhIAykKNA8snzKDEZ7mbfRByuNCXpIv6d4GzcMZdesKT/paJbqoKsN4zD339XBbDDBJ/a3iYVciew17MuUsNXhtuRdVqpHZFIQqjLU7/jMBwXRDdDIFCuoHe2LPzi47iQGoiEtrlRQiUmsYOjTIBfzKCw1Xre8A==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(7416014)(376014)(11063799006)(261009223027099003)(18002099003)(22082099003)(3023799007)(56012099006)(10067099003)(261102123227099003)(261022105027099003)(261026121527099003)(261022113327099003)(261028144727099003)(261021123027099003)(261026140227099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: BypKIU8LJpw2ZcBEiuoeVw3Ov/s6Rt2N9YTYWDzL9xbgN/Lf7RF1aru0WJEO7fW2rVOkwNzZ8uUDT34fdndxGz1t6ZMPDS240IQfaMyqN38pCC/1qqMdTLcXUNZP9Vzvef1pOt+32Oi8EZqCvzemAsXM6DysMshA/dDhi/0LPFJhyYVZz9GGYUCoim6Un+etHxuzRyIOTftuu/KHPSs3TxWaBGcurcBM5TtaylAlVZ8/flnvDxG1uQaumo82ihLdH0rPjyD9Cf+tKkekt6rPg872n9EnhylRmF2jersYJdqdgfQYo0akxGRJGY1xP0jiRLI+ThuyNZcSBn2JYNNW9lUaNDyVzIlPZT9afS/KJDF6QsW/3vh0z1rUCA8EpppUk/S2ZS+2CH0ScgljEeIx3aOl2KBlrsSTriL30coLvNL3d+3Q/PkK5y1KX44S5W7G
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:33:15.3395 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a8f9b7f5-345a-4229-1788-08df504ee8e3
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A98D.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4200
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/fb.rs              |  2 +-
 drivers/gpu/nova-core/gpu.rs             | 11 +++++-----
 drivers/gpu/nova-core/gsp.rs             |  4 ++--
 drivers/gpu/nova-core/gsp/fw/commands.rs |  4 ++--
 drivers/gpu/nova-core/vgpu.rs            | 26 ++++++++----------------
 5 files changed, 19 insertions(+), 28 deletions(-)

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
index e4db5ce47316..debfc8089b2e 100644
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
@@ -335,8 +335,7 @@ struct GspResources<'gpu> {
     fsp: Option<Fsp<'gpu>>,
     /// Timer state - contains system timer offset
     timer: TimerState,
-    /// vGPU state detected before GSP boot.
-    vgpu: VgpuManager,
+    vgpu_state: VgpuState,
     /// GSP runtime data.
     #[pin]
     gsp: Gsp<'gpu>,
@@ -436,7 +435,7 @@ fn drop(self: Pin<&mut Self>) {
                     gsp_falcon: &*this.gsp_falcon,
                     sec2_falcon: &*this.sec2_falcon,
                     fsp: this.fsp.as_mut(),
-                    vgpu: &*this.vgpu,
+                    vgpu_state: *this.vgpu_state,
                 },
                 bundle,
             )
@@ -495,7 +494,7 @@ pub(crate) fn new<'a>(
 
                 timer: Timer::setup(dev, bar, spec.chipset, fsp.as_ref())?,
 
-                vgpu: VgpuManager::new(pdev, spec.chipset, fsp.as_mut()),
+                vgpu_state: VgpuState::detect(pdev, spec.chipset, fsp.as_mut()),
 
                 gsp <- Gsp::new(pdev, bar),
 
@@ -509,7 +508,7 @@ pub(crate) fn new<'a>(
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
index 6b7e045acea8..c59e7d2f933c 100644
--- a/drivers/gpu/nova-core/vgpu.rs
+++ b/drivers/gpu/nova-core/vgpu.rs
@@ -1,4 +1,5 @@
 // SPDX-License-Identifier: GPL-2.0
+// SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
 
 use core::num::NonZero;
 
@@ -30,19 +31,16 @@ pub(crate) enum VgpuState {
     },
 }
 
-/// vGPU state manager.
-pub(crate) struct VgpuManager {
-    state: VgpuState,
-}
-
-impl VgpuManager {
-    /// Creates a vGPU manager by querying SR-IOV and the FSP PRC vGPU knob.
-    pub(crate) fn new(
+impl VgpuState {
+    /// Detects the boot mode, falling back to disabled if querying the device fails.
+    ///
+    /// Call after creating the FSP and before allocating GSP firmware resources.
+    pub(crate) fn detect(
         pdev: &pci::Device<device::Core<'_>>,
         chipset: Chipset,
         fsp: Option<&mut Fsp<'_>>,
     ) -> Self {
-        let state = Self::detect_state(pdev, chipset, fsp).unwrap_or_else(|e| {
+        let state = Self::query_state(pdev, chipset, fsp).unwrap_or_else(|e| {
             dev_warn!(
                 pdev,
                 "vGPU state detection failed: {:?}; disabling vGPU\n",
@@ -51,12 +49,11 @@ pub(crate) fn new(
             VgpuState::Disabled
         });
         dev_dbg!(pdev, "vGPU state: {:?}\n", state);
-
-        Self { state }
+        state
     }
 
     /// Detects the vGPU state from the chipset, SR-IOV capability and FSP PRC knob.
-    fn detect_state(
+    fn query_state(
         pdev: &pci::Device<device::Core<'_>>,
         chipset: Chipset,
         fsp: Option<&mut Fsp<'_>>,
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
