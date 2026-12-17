Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4137C606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZoU/mhsm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 94E91113165;
	Thu, 17 Dec 2026 18:46:32 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010032.outbound.protection.outlook.com [52.101.201.32])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A64A8113165
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:46:24 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V4RDA9rSXyfAEU6hOzjtSDWCUqWa3tktQOlPAoLjfB0IJllP7SJr7xv+ujNPhjWcJpqIbZidAbBKIkWteHPHQtzPnIkNM460//d6r9nF5TgFGx/wEbj2sQeKQ0KbB94vElz67H6NWjet3rMrQDCda5klWzulnQaADzYvu9eaMEk3AXkJswByqfutPwL++ixZtuc4JlxYvCXXO9Xd5kacPpUB2HLHU9l2mDp5zacAaSkOQDJoXa6/mTzUFrGqtlyJ/Y7EBNwkA/nDjmTPWs+EsbAUGEwYn6D5ht9T8edcGfdluiW1odW28PY0JEkQmnw/QodQrj2kyx//gFraNbq5MA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8TNbosIlek74icoB2Tn+7gz1PBs6wpPt5F2pHKugVI4=;
 b=lOTthSqEEya78KOcQHx78P1dEWQ70I0YW5sqqDHydK2yy7YDjNfjC/Ab3/ebwcPb11KPKeAjvbX0F17sSMyh2HSQCe3i8KCIO6y3Qg17ZXh3W8w9XC51zFa0fvObCc4T6cig8yNtROtLSn9Vd8WM6oOMwgvfsLbkaqpoGu2HsqE1rWHu6u+xfRq6Q2Iy7fw1Drx+1VNhccKApr7jGFkLm7ytfMUBRqvl25HXuau9PbcV4PjLg2L2GTED8zZStqDuVX+jDYZBBP9WX76fOy2sw1dbJ2w9H9+Obl/0Ngr28fCUYT1wHjkxcgLxzCWjDOpD3dqJfliWiVxwyQkJCo1OCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8TNbosIlek74icoB2Tn+7gz1PBs6wpPt5F2pHKugVI4=;
 b=ZoU/mhsm2zogpAYb987BRx5VODgvGriIgiyzHVtZJu/vs/gTdKHKRbcBYUaONVWkPN8TVSb2GlRm6/8SpB91L+iFjVQYj6/5Jv9lOyvgUWOinBzXv320PjhIvv0U43S7VXYxL0xLhbQOTdWFTkWy8awEAp3QeYFe5neBACiKX6beT9JB5XxhHzDH7k2itR1C9zbw8fquOABPn4e6a6B+lnPiqd3EOrNiHj1x1Q1Dvv+RwjwupCC9bM3yjA3A58z3a9MmSzZot06v0mGcc69W8BPSVOR1/ZEIA5T5u37jYAg3lAYYwfFP6mOONgMY3h43CXkkzLtKt4hJtZSyg2KjJA==
Received: from PH0PR07CA0078.namprd07.prod.outlook.com (2603:10b6:510:f::23)
 by PH7PR12MB7211.namprd12.prod.outlook.com (2603:10b6:510:206::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Thu, 17 Dec
 2026 18:46:14 +0000
Received: from SJ1PEPF000037B8.namprd05.prod.outlook.com
 (2603:10b6:510:f:cafe::23) by PH0PR07CA0078.outlook.office365.com
 (2603:10b6:510:f::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 18:46:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 SJ1PEPF000037B8.mail.protection.outlook.com (10.167.244.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 18:46:14 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 10:45:47 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 10:45:32 -0800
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
Subject: [PATCH v8 01/32] gpu: nova-core: gsp: pass boot context through setup
 helpers
Date: Fri, 18 Dec 2026 00:14:09 +0530
Message-ID: <030bd79bd013505057c3a4a4cec27c8ebcb04af5.1797530386.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B8:EE_|PH7PR12MB7211:EE_
X-MS-Office365-Filtering-Correlation-Id: 5c974ef7-50a6-4bf3-78f6-08df5c6e0713
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|7416014|376014|82310400026|1800799024|18002099003|22082099003|261028144727099003|261021123027099003|261022115727099003|261022075727099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261022105027099003|261026140227099003|261102123227099003|261026121527099003|261021121427099003|56012099006|6133799003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: U9bt7QNXC5BbQk3TLp4mBp6V7TM/Kcb/yOSB5JT9TGXaPHy/nt0ubIXoHnzUUHoHc/1al2kBgQl+qlF8II8l7sxwNHnpA29XFpnk4DgyByK/efzTR/j8kEpF7jYvssBPYk8o4RmYVgl4bK0jyHakhQe9hoEYaas3scsoN9HnWlNnfz0zBYwWVn1yG2/mxgWrMnxTbkiBxkwLVad2J2T23deWVsvy0SQ9l4oX1+F8QCNsewplEiDh3BHNLqs6NpPDOY1BblpYIT4NV6SDoluSTKQHB7u6DQTOHj27SVw0/4Mi3xxsHUhQk3Ofl+LlxaaHL/KnuVtDDWzbZPUOfR3U4p9JqabNKASztULWiAemQhFoVj9aGGPWMNj/Ta4xJqtsIxd7SAPMU7ExlFkxs7+LMqWMF52CjlmXxSeSk6esokcZUqvEXtjNSlT2jbFBF8/IOM2ipLbdhg1EnWyAGaYrRbIuvltuWtdvpIOrX1PLKLSpK3ZQ9JNjbQoCxiFq2AIaApYbgSFjlVuM+cEx1ANGiErlSK14DUBABA3C4OzFiK4bUzXwf0T7BsOqFqosbj7zcftYmPR1LLy4hqTx0TPrRo/ntfmu9BT/UQyguC1H0zagg3oiZ7wt2dtGUmCTujheodxOd23PgctE2HTp9dSvJHjkK4yptaZCs7yICYcmznpQqIYGzLPVw/SbicskLlAERWn00cityI1HUWjEkrsIFw==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(7416014)(376014)(82310400026)(1800799024)(18002099003)(22082099003)(261028144727099003)(261021123027099003)(261022115727099003)(261022075727099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261022105027099003)(261026140227099003)(261102123227099003)(261026121527099003)(261021121427099003)(56012099006)(6133799003)(261009223027099003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: YFtZG1izjmAJlTqBUekfHV9Dbf+yqn8AYaUGDGwgsLs7j+eOCAy30HTc+r1Z02/wA3MgrH0WgH4RDYhYfxchsqfjmu8WPZa2P025LfgZSqo/fjB8zdw/i1pvpL/lsIqQPl9SKfJiQmw+dtgnNTqkVP6XlmKhk8JhcAQomcyDUTyc+bQKHdiIcuPfBfmBjW/WbmHMbfEidg/HxuRiogtAB0A7xu2UU25OzkCsVzseAW6KHnEDnnPHsNk6+c4xBN+yAJu99K55L+GdE02OerrdIN+B8EpMhrYBtiFarLAVVLUAFjHLs9B6MXeoN1CaIrzgeexvmhQDQufbq6IsnhDQ9i0Eu79HFtOoJYtOOIv/jKNg9vMpTeTDp+WH0PMZfbdJwAqw6LCoXlgSKztXvU0Bue/qwb0WFWmoGpd3TZFwH2+Bx9QNqxE4U3ntHWHAzzC2
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:46:14.4513 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c974ef7-50a6-4bf3-78f6-08df5c6e0713
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B8.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7211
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

The GSP boot paths pass the device, chipset, BAR and vGPU state to the
VRAM layout and GSP_INIT helpers as separate arguments. These values
are already available in GspBootContext, and some are forwarded again
to the WPR2 heap and VF topology helpers.

Pass the boot context through these helpers so each can read the fields
it needs. This simplifies the helper signatures and their call sites.

No functional change is intended.

Cc: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/fb.rs               | 26 ++++++++++-------------
 drivers/gpu/nova-core/gsp/boot.rs         | 22 ++++++-------------
 drivers/gpu/nova-core/gsp/commands/gmc.rs | 22 +++++++------------
 drivers/gpu/nova-core/gsp/fw/commands.rs  | 20 ++++++++---------
 drivers/gpu/nova-core/gsp/hal/gh100.rs    |  2 +-
 drivers/gpu/nova-core/gsp/hal/tu102.rs    |  2 +-
 6 files changed, 37 insertions(+), 57 deletions(-)

diff --git a/drivers/gpu/nova-core/fb.rs b/drivers/gpu/nova-core/fb.rs
index d8ccac9e4ecb..af9486572004 100644
--- a/drivers/gpu/nova-core/fb.rs
+++ b/drivers/gpu/nova-core/fb.rs
@@ -174,13 +174,9 @@ pub(crate) struct FbRanges {
 
 impl FbRanges {
     /// Computes concrete framebuffer ranges required on non-FSP booting architectures.
-    pub(crate) fn new(
-        chipset: Chipset,
-        bar: Bar0<'_>,
-        gsp_fw: &GspFirmware<'_>,
-        vgpu_state: VgpuState,
-    ) -> Result<Self> {
-        let hal = hal::fb_hal(chipset);
+    pub(crate) fn new(ctx: &gsp::GspBootContext<'_, '_>, gsp_fw: &GspFirmware<'_>) -> Result<Self> {
+        let bar = ctx.bar;
+        let hal = hal::fb_hal(ctx.chipset);
 
         let fb = {
             let fb_size = hal.vidmem_size(bar);
@@ -242,7 +238,7 @@ pub(crate) fn new(
             FbRange(fw_image_addr..fw_image_addr + fw_image_size)
         };
 
-        let (vf_partition_count, wpr2_heap_size) = wpr2_heap_params(chipset, vgpu_state, fb.end)?;
+        let (vf_partition_count, wpr2_heap_size) = wpr2_heap_params(ctx, fb.end)?;
 
         let wpr2_heap = {
             const WPR2_HEAP_DOWN_ALIGN: Alignment = Alignment::SZ_1M;
@@ -298,11 +294,11 @@ pub(crate) fn wpr2_range(bar: Bar0<'_>) -> Option<Range<u64>> {
 }
 
 /// Computes the number of VF partitions and the WPR2 heap size from the vGPU state.
-fn wpr2_heap_params(chipset: Chipset, vgpu_state: VgpuState, fb_size: u64) -> Result<(u8, u64)> {
-    Ok(match vgpu_state {
+fn wpr2_heap_params(ctx: &gsp::GspBootContext<'_, '_>, fb_size: u64) -> Result<(u8, u64)> {
+    Ok(match ctx.vgpu.state() {
         VgpuState::Disabled => (
             0,
-            gsp::LibosParams::from_chipset(chipset).wpr_heap_size(chipset, fb_size)?,
+            gsp::LibosParams::from_chipset(ctx.chipset).wpr_heap_size(ctx.chipset, fb_size)?,
         ),
         VgpuState::Enabled { total_vfs } => (
             u8::try_from(total_vfs.get()).map_err(|_| EINVAL)?,
@@ -331,10 +327,10 @@ impl FbSizes {
     pub(crate) const VGA_WORKSPACE_SIZE: u64 = u64::SZ_128K;
 
     /// Computes the framebuffer region sizes for GSP-FMC boot.
-    pub(crate) fn new(chipset: Chipset, bar: Bar0<'_>, vgpu_state: VgpuState) -> Result<Self> {
-        let hal = hal::fb_hal(chipset);
-        let fb_size = hal.vidmem_size(bar);
-        let (vf_partition_count, wpr2_heap_size) = wpr2_heap_params(chipset, vgpu_state, fb_size)?;
+    pub(crate) fn new(ctx: &gsp::GspBootContext<'_, '_>) -> Result<Self> {
+        let hal = hal::fb_hal(ctx.chipset);
+        let fb_size = hal.vidmem_size(ctx.bar);
+        let (vf_partition_count, wpr2_heap_size) = wpr2_heap_params(ctx, fb_size)?;
 
         Ok(Self {
             frts_size: hal.frts_size(),
diff --git a/drivers/gpu/nova-core/gsp/boot.rs b/drivers/gpu/nova-core/gsp/boot.rs
index b148e2215774..214aebb6b063 100644
--- a/drivers/gpu/nova-core/gsp/boot.rs
+++ b/drivers/gpu/nova-core/gsp/boot.rs
@@ -91,21 +91,13 @@ pub(crate) fn boot(
         let bootloader_app_version = gsp_fw.bootloader.app_version;
         let static_info = self
             .cmdq
-            .send_gmc_command(
-                GspInit::new(
-                    pdev,
-                    chipset,
-                    ctx.timer.sys_timer_offset_ns,
-                    ctx.vgpu.state(),
-                )?,
-                |event| {
-                    ctx.try_handle_load_exec_event(libos_dma_address, bootloader_app_version, event)
-                        .unwrap_or_else(|| {
-                            event.log(dev);
-                            Ok(())
-                        })
-                },
-            )?
+            .send_gmc_command(GspInit::new(ctx)?, |event| {
+                ctx.try_handle_load_exec_event(libos_dma_address, bootloader_app_version, event)
+                    .unwrap_or_else(|| {
+                        event.log(dev);
+                        Ok(())
+                    })
+            })?
             .map_err(|status| {
                 dev_err!(dev, "GSP_INIT failed with status {:#x}\n", status);
                 EIO
diff --git a/drivers/gpu/nova-core/gsp/commands/gmc.rs b/drivers/gpu/nova-core/gsp/commands/gmc.rs
index 3f9518230079..110353bee94e 100644
--- a/drivers/gpu/nova-core/gsp/commands/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/commands/gmc.rs
@@ -6,14 +6,11 @@
 use core::convert::Infallible;
 
 use kernel::{
-    device,
-    pci,
     prelude::*,
     time::Delta, //
 };
 
 use crate::{
-    gpu::Chipset,
     gsp::{
         cmdq::{
             gmc::{
@@ -42,9 +39,9 @@
             Schema,
             UnknownKeyPolicy, //
         },
+        GspBootContext, //
     },
-    sbuffer::SBufferIter,
-    vgpu::VgpuState, //
+    sbuffer::SBufferIter, //
 };
 
 /// The `GSP_INIT` command, which carries the system information and registry keys to GSP-RM.
@@ -56,20 +53,17 @@ pub(crate) struct GspInit {
 }
 
 impl GspInit {
-    /// Builds the request for `pdev`.
+    /// Builds the request using the device, chipset and vGPU state from `ctx`.
     ///
     /// # Errors
     ///
     /// - `ENOMEM` if the request or the encoder buffer cannot be allocated.
-    pub(crate) fn new(
-        pdev: &pci::Device<device::Bound>,
-        chipset: Chipset,
-        sys_timer_offset_ns: u64,
-        vgpu_state: VgpuState,
-    ) -> Result<Self> {
+    /// - `ENODEV` if vGPU is enabled but the SR-IOV extended capability is absent.
+    /// - `EINVAL` if vGPU is enabled and extended PCI configuration space is unavailable, the
+    ///   SR-IOV register layout is invalid, or the required VF BARs cannot be decoded.
+    pub(crate) fn new(ctx: &GspBootContext<'_, '_>) -> Result<Self> {
         let mut encoder = Encoder::new();
-        GspInitRequest::new(pdev, chipset, sys_timer_offset_ns, vgpu_state)?
-            .encode(&mut encoder)?;
+        GspInitRequest::new(ctx)?.encode(&mut encoder)?;
 
         Ok(Self {
             payload: encoder.finish(),
diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index 63b297b782a5..1bdc0c669309 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -17,7 +17,6 @@
 
 use crate::{
     driver::GpuBar,
-    gpu::Chipset,
     gsp::{
         commands::GspStaticInfo,
         nvkv::{
@@ -30,6 +29,7 @@
             Required,
             TruncatingArray, //
         },
+        GspBootContext, //
     },
     vgpu::VgpuState, //
 };
@@ -306,10 +306,10 @@ fn build_vf_info(dev: &pci::Device<device::Bound>, total_vfs: NonZero<u16>) -> R
         })
     }
 
-    /// Creates the request for `dev`.
+    /// Creates the request using the device, chipset and vGPU state from `ctx`.
     ///
-    /// The registry keys are [`REGISTRY_ENTRIES`], plus `RMSetSriovMode` when `vgpu_state` reports
-    /// that vGPU is enabled.
+    /// The registry keys are [`REGISTRY_ENTRIES`], plus `RMSetSriovMode` when the boot context
+    /// reports that vGPU is enabled.
     ///
     /// # Errors
     ///
@@ -318,12 +318,10 @@ fn build_vf_info(dev: &pci::Device<device::Bound>, total_vfs: NonZero<u16>) -> R
     /// - `EINVAL` if a PCI BAR resource cannot be queried.
     /// - `EINVAL` if vGPU is enabled and the extended configuration space, SR-IOV capability, or
     ///   VF BAR layout is invalid.
-    pub(crate) fn new(
-        dev: &pci::Device<device::Bound>,
-        chipset: Chipset,
-        sys_timer_offset_ns: u64,
-        vgpu_state: VgpuState,
-    ) -> Result<Self> {
+    pub(crate) fn new(ctx: &GspBootContext<'_, '_>) -> Result<Self> {
+        let dev = ctx.pdev;
+        let chipset = ctx.chipset;
+        let vgpu_state = ctx.vgpu.state();
         let mut regkeys = KVVec::new();
         for entry in REGISTRY_ENTRIES {
             regkeys.push(entry, GFP_KERNEL)?;
@@ -364,7 +362,7 @@ pub(crate) fn new(
             bus_device_func: u64::from(DomainBusDevice::new(dev)).into(),
             // TODO: use `TASK_SIZE_MAX` on x64, `TASK_SIZE_64` on ARM.
             max_user_va: ((1u64 << 47) - 4096).into(),
-            sys_timer_offset_ns: sys_timer_offset_ns.into(),
+            sys_timer_offset_ns: ctx.timer.sys_timer_offset_ns.into(),
             regkeys,
             vf_info,
         })
diff --git a/drivers/gpu/nova-core/gsp/hal/gh100.rs b/drivers/gpu/nova-core/gsp/hal/gh100.rs
index 91201b51030e..f91cdd061706 100644
--- a/drivers/gpu/nova-core/gsp/hal/gh100.rs
+++ b/drivers/gpu/nova-core/gsp/hal/gh100.rs
@@ -151,7 +151,7 @@ fn boot<'gpu>(
         let chipset = ctx.chipset;
         let gsp_falcon = ctx.gsp_falcon;
 
-        let fb_sizes = FbSizes::new(chipset, ctx.bar, ctx.vgpu.state())?;
+        let fb_sizes = FbSizes::new(ctx)?;
         dev_dbg!(dev, "{:#x?}\n", fb_sizes);
 
         let wpr_meta =
diff --git a/drivers/gpu/nova-core/gsp/hal/tu102.rs b/drivers/gpu/nova-core/gsp/hal/tu102.rs
index 8742910aa623..e790cf7ab270 100644
--- a/drivers/gpu/nova-core/gsp/hal/tu102.rs
+++ b/drivers/gpu/nova-core/gsp/hal/tu102.rs
@@ -258,7 +258,7 @@ fn boot<'gpu>(
         let gsp_falcon = ctx.gsp_falcon;
         let sec2_falcon = ctx.sec2_falcon;
 
-        let fb_ranges = FbRanges::new(chipset, bar, gsp_fw, ctx.vgpu.state())?;
+        let fb_ranges = FbRanges::new(ctx, gsp_fw)?;
         dev_dbg!(dev, "{:#x?}\n", fb_ranges);
 
         // Declared before the unload guard so that if Booter fails while running, SEC2 is reset
