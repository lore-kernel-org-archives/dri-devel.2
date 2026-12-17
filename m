Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D86606A331
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=uNvXOreS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A17DD10F056;
	Thu, 17 Dec 2026 18:53:58 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012033.outbound.protection.outlook.com [52.101.48.33])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1338A11334B
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:53:52 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RU3vCWaqwFDW8CyH/dYT7twefrhmqUNtsZusTHv1EuitdQs7ZtnneKoLYLLncx3sqjjSw0mAEAlGhfskMdTH2sCg6aIe8yAPtWAlIrpeGE24qi5xQUFKrl1A15UQ3sedNOlONzobsjxnjCw8ybESD+f0jnTWhCxXI962oapvWStcWUbxPWA5imlGyb+ImPOKxtcBPa+FA1DIw+dpHyIfJ5VAkVknDPKHxYqS2cJnhCeijxOshQZpEsNCjEFnfrTRP72HVpQ7VClHnzQUsinO3/wkKNDUiCk6IRKwrp5J0MKZgo17tnd3tDesNyVt0aYuhb1QBAzbYNjTvYbfIVx/Mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g0GfTieOnityMVsCDGiQNh0gzSLpR86cO020a7KeLYo=;
 b=oahunjqHsgxFfz4dw54eDsOjdeFP2NtFyHalo7W7ySmknO9dtfzo9+4D11CVelkx2cHB9fN3SnAM2NgW5KqRQm5z3+QuZGkUeqX1Qyj9aR8QqoHcGPtcrlDmK28JYmTg+3l0he2oTSrRY9bJHUE34nJgZj+j/U1jaC2k2PrbCENPPNexkc7UyhssjzYvQpmAFfbf0PAX8BXaHAqXnPKHpI2/T58Yh0SGGBCFoPZ6Z5/CT/S0aCT7X1Qxp+NgkNE8PzH8kV+Anz1mhEXFcD9x5JcLn1uEM+Kia2bOiDYJ0dK3YbX3nNCD8Uhu7mpUKHFn9jzLXup/Wf3ahXmXurVsxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g0GfTieOnityMVsCDGiQNh0gzSLpR86cO020a7KeLYo=;
 b=uNvXOreSEZeodDcFVfFkHUMjRNDVNvF0nT+6mBUkoZYskqd9LX6AVMR6hEnWa/c6fZI9YmhLjim91sxcVeN2iElKUxQE+1jI6y1wd2UVFTo3aosGXyaG5Bg6X8P7OpS8rqTY9/f+OXPwDpck4VtKLsX2OT3cCCJSZF97xNTzI0Rfo1/UO2Id3fz2GjGnSjBNOenKxqcj777puP3inoVLJKzI7xz1ZOiY6EphNvw/qVqmTThChPOIIJ7SJFYl4nyPNtQ3pTAXNh7WVD0OyvIVvOxOrI+XqOP01X2086stzfH9jTbxUtWqrWCx0+ugPhdqGdBiDfLoFNuHbmtjjn+QMA==
Received: from CH5P222CA0022.NAMP222.PROD.OUTLOOK.COM (2603:10b6:610:1ee::18)
 by LVXPR12MB999195.namprd12.prod.outlook.com (2603:10b6:408:3dc::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 18:53:43 +0000
Received: from CH2PEPF00016D4D.namprd02.prod.outlook.com
 (2603:10b6:610:1ee:cafe::86) by CH5P222CA0022.outlook.office365.com
 (2603:10b6:610:1ee::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 18:53:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 CH2PEPF00016D4D.mail.protection.outlook.com (10.167.244.122) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 18:53:43 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 10:53:11 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 10:52:55 -0800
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
Subject: [PATCH v8 31/32] gpu: nova-core: vgpu: introduce SR-IOV PF APIs
Date: Fri, 18 Dec 2026 00:14:39 +0530
Message-ID: <beacc4785cb356ed0e091e4b0b6d81184c50dd31.1797530386.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4D:EE_|LVXPR12MB999195:EE_
X-MS-Office365-Filtering-Correlation-Id: a8757d36-33d7-41fb-d8f0-08df5c6f128e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|7416014|82310400026|36860700016|23010399003|11063799006|5023799004|56012099006|6133799003|3023799007|22082099003|18002099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261021135927099003|261021123027099003|261022113327099003|261102123227099003|261022105027099003|261009223027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: V1vwO5wU34B+gCuOsP5y2InpzBEeDN41zBjobSA41RJIl5NtCVQK7oLQD+FYrHoI9fHxF8Yg0GcuSWBFT0qLPstxsfaQoHtU4J/3Ml4U1BBpzaRnqKKb3gvJ6KaNTIkvhLlbg4xngvZf1UfBluZ22zNlG7JpzJTm8sKqW+HDIpGHWlNpBBCtO6o/zABkRFcjSXl5Y/wqn3oWUueRQN+CC00woALE3nGOGsaMtvUtFTswiPJjWzy5R29ogNShhq1wyR/ulY/FbrkRys/hw1zX9uhf5GprcwB0IPCgFOyMY/Cyxw5zyn5eq6JduX1SonsoWqOe+XEz1toM6zU9OU6vnfA1V0ZHimA9EccKVeJlQHOW3ITYJr09AKETTrKCMICHCQ2d94eZwZMRfXVYktaQbpAlFoex7hWsWceqIB51bNFqI3nfiiOmyeikObmlQzw9TZcohdAXeNV4GB8iwJkdmKFF1aBIMzlM6N0UMydBqS5/GBxsfo9WlG4TbqkVE8SR7ZrjwdF/5598CHHBD9zXTHmh5kTa6b2zmQvpj14C9CPjMqGBezZt9rZZdTuiN4vYCdL8FCXFgSL5v8YY6AbE8dBxYUmV9ShZkcPQ7wcueYOmO8RwdkOta2S5aW59o+4fOvxFj0iOm9mYE6jNYZF1lOhK0MRHpkmFNqHd1kNSC+FMp1TO42JvHtyR3nkzjs8NcM37zEMYicOKEMoOQt3N6Q==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(7416014)(82310400026)(36860700016)(23010399003)(11063799006)(5023799004)(56012099006)(6133799003)(3023799007)(22082099003)(18002099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021135927099003)(261021123027099003)(261022113327099003)(261102123227099003)(261022105027099003)(261009223027099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 65VSh60HH+RpZWCFrni3Bjo5+LoL1qqG9pzAJwxqNSjFSVrfT0ZbTGWS9drgcVh16pBrU0Aq94QJ6efQDyVh+siBWZ38bA2I5seRvwynL6YsigvamZKlIJ9JWr6QmLPu12Q2B81k1PdvGxUzAzaXevZprd26IfrW7SYroj0n3vXZ3fHKSgEi7y65D5tQtypUX/oN2gZwYmHxZBxULvFdv/wodSU/xRV1RjQWvJspcpV0Z/HygkXNxzUFeOTTO4UcsMjKaTW4QXEavlyj1WWNjYoD2/TV9xlXpo4L32C7g5EnRFtqQWqCgFn1eyrEKCxOI0WDSkcZJuMzZhnkkS5o35iR7O/B4Th++RMlfDR4+dfPeZVCZ+Z7unnSs6nRsF+/kbi/ellQYc8/NukU76PCesZ7zXmoqVbKau9zwlJvAy/o+otxqU5XHot/Gzs4LVYf
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:53:43.1276 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a8757d36-33d7-41fb-d8f0-08df5c6f128e
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF00016D4D.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVXPR12MB999195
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

Provide PF operations for querying vGPU availability and creating,
closing and resetting VF instances.

Validate VF identifiers against the PF's VF count and route lifecycle
operations through the manager. Retain the GPU context needed to create
plugin RPC channels and return guest PCI properties after activation.

Use a per-VF mutex across firmware waits and VRAM scrubbing so sibling
VFs can continue using the registry while one VF waits. Hold the shared
locks only to select the VRAM pool and manage registry entries and
reservations.

Keep the pinned pool and instance alive during each operation. Publish
reservations before starting firmware work and retain them if teardown
fails.

Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/gpu.rs                  |  20 +-
 drivers/gpu/nova-core/mm/bar_user.rs          |   1 -
 drivers/gpu/nova-core/mm/vram.rs              |   1 -
 drivers/gpu/nova-core/nova_core.rs            |   6 +
 drivers/gpu/nova-core/vgpu.rs                 |   4 +-
 drivers/gpu/nova-core/vgpu/commands.rs        |  10 +-
 drivers/gpu/nova-core/vgpu/fw/commands.rs     |   1 +
 drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs |   2 -
 drivers/gpu/nova-core/vgpu/instance.rs        | 405 ++++++++++++------
 drivers/gpu/nova-core/vgpu/vgpu_api.rs        | 153 +++++++
 drivers/gpu/nova-core/vgpu/vram.rs            |   1 -
 11 files changed, 462 insertions(+), 142 deletions(-)
 create mode 100644 drivers/gpu/nova-core/vgpu/vgpu_api.rs

diff --git a/drivers/gpu/nova-core/gpu.rs b/drivers/gpu/nova-core/gpu.rs
index b751cea44c55..fef98793127f 100644
--- a/drivers/gpu/nova-core/gpu.rs
+++ b/drivers/gpu/nova-core/gpu.rs
@@ -1,6 +1,9 @@
 // SPDX-License-Identifier: GPL-2.0
 
-use core::ops::Range;
+use core::{
+    num::NonZero,
+    ops::Range, //
+};
 
 use kernel::{
     device,
@@ -459,6 +462,21 @@ fn drop(self: Pin<&mut Self>) {
 }
 
 impl<'gpu> Gpu<'gpu> {
+    pub(crate) fn cmdq(&self) -> &Cmdq<'gpu> {
+        &self.gsp_resources.gsp.cmdq
+    }
+
+    pub(crate) fn vgpu_manager(&self) -> Option<&VgpuManager<'_>> {
+        self.vgpu().as_ref().map(|vgpu| vgpu.as_ref().get_ref())
+    }
+
+    pub(crate) fn vgpu_total_vfs(&self) -> Option<NonZero<u16>> {
+        match self.gsp_resources.vgpu_state {
+            VgpuState::Disabled => None,
+            VgpuState::Enabled { total_vfs } => Some(total_vfs),
+        }
+    }
+
     pub(crate) fn new<'a>(
         pdev: &'gpu pci::Device<device::Core<'a>>,
         bar: Bar0<'gpu>,
diff --git a/drivers/gpu/nova-core/mm/bar_user.rs b/drivers/gpu/nova-core/mm/bar_user.rs
index 9ae0299f8b71..f4d857ed5832 100644
--- a/drivers/gpu/nova-core/mm/bar_user.rs
+++ b/drivers/gpu/nova-core/mm/bar_user.rs
@@ -241,7 +241,6 @@ pub(crate) fn region(&self) -> &VramRegion<'reg> {
     }
 }
 
-#[expect(dead_code)]
 impl<'res, 'reg> BarMapping<'res, 'reg> {
     /// Maps `region`, which must start and end on a page boundary.
     pub(crate) fn new(
diff --git a/drivers/gpu/nova-core/mm/vram.rs b/drivers/gpu/nova-core/mm/vram.rs
index 5cc8c9f0f4c8..7148ecef40dc 100644
--- a/drivers/gpu/nova-core/mm/vram.rs
+++ b/drivers/gpu/nova-core/mm/vram.rs
@@ -118,7 +118,6 @@ pub(crate) struct VramRegion<'a> {
     range: Range<u64>,
 }
 
-#[expect(dead_code)]
 impl VramRegion<'_> {
     /// Returns the range covered by this region.
     pub(crate) const fn range(&self) -> &Range<u64> {
diff --git a/drivers/gpu/nova-core/nova_core.rs b/drivers/gpu/nova-core/nova_core.rs
index 360ed6f26cf5..4c82eb86aa9f 100644
--- a/drivers/gpu/nova-core/nova_core.rs
+++ b/drivers/gpu/nova-core/nova_core.rs
@@ -35,6 +35,12 @@
 
 use debugfs::DebugfsData;
 
+#[cfg(CONFIG_PCI_IOV)]
+pub use vgpu::vgpu_api::{
+    NovaCoreVfApi,
+    VgpuTypeInfo, //
+};
+
 pub(crate) const MODULE_NAME: &core::ffi::CStr = <LocalModule as kernel::ModuleMetadata>::NAME;
 
 /// Pointer to the [`DebugfsData`] of the module.
diff --git a/drivers/gpu/nova-core/vgpu.rs b/drivers/gpu/nova-core/vgpu.rs
index bed3adb99f31..21f218299f98 100644
--- a/drivers/gpu/nova-core/vgpu.rs
+++ b/drivers/gpu/nova-core/vgpu.rs
@@ -42,6 +42,8 @@
 mod hal;
 mod instance;
 mod scrubber;
+#[cfg_attr(not(CONFIG_PCI_IOV), expect(dead_code, unreachable_pub))]
+pub(crate) mod vgpu_api;
 mod vram;
 
 bitfield! {
@@ -187,6 +189,6 @@ pub(crate) fn new(
 #[pinned_drop]
 impl PinnedDrop for VgpuManagerInner<'_> {
     fn drop(self: Pin<&mut Self>) {
-        self.instances.lock().release_all(&self);
+        self.release_instances();
     }
 }
diff --git a/drivers/gpu/nova-core/vgpu/commands.rs b/drivers/gpu/nova-core/vgpu/commands.rs
index 48bd191b61d8..913ce68e86da 100644
--- a/drivers/gpu/nova-core/vgpu/commands.rs
+++ b/drivers/gpu/nova-core/vgpu/commands.rs
@@ -67,7 +67,6 @@
 /// Query the vGPU type assigned to a VF by its DBDF.
 pub(super) struct QueryAssignedVfVgpuType(Dbdf);
 
-#[expect(dead_code)]
 impl QueryAssignedVfVgpuType {
     pub(super) fn new(dbdf: Dbdf) -> Self {
         Self(dbdf)
@@ -103,7 +102,6 @@ fn read(payload: &mut MessagePayload<'_>) -> Result<Self, Self::InitError> {
 /// Query and decode the firmware properties of one vGPU type.
 pub(super) struct QueryVgpuProperties(u32);
 
-#[expect(dead_code)]
 impl QueryVgpuProperties {
     pub(super) fn new(type_id: u32) -> Self {
         Self(type_id)
@@ -314,6 +312,14 @@ pub(super) fn set_plugin_bme(
     rpc.rpc_call_nvkv(dev, RpcMessage::UpdateBmeState, &bme)
 }
 
+/// Reset an active GSP plugin.
+pub(super) fn reset_plugin(
+    dev: &device::Device<device::Bound>,
+    rpc: &mut PluginRpc<'_, '_>,
+) -> Result {
+    rpc.rpc_call(dev, RpcMessage::Reset, &[])
+}
+
 impl CommandToGsp for AllocCeutilsRequest {
     const COMMAND: GmcCommandId = GmcCommandId::VgpuMgrAllocGspCeutils;
     type Command = Self;
diff --git a/drivers/gpu/nova-core/vgpu/fw/commands.rs b/drivers/gpu/nova-core/vgpu/fw/commands.rs
index 8894b61d245d..da17cb774729 100644
--- a/drivers/gpu/nova-core/vgpu/fw/commands.rs
+++ b/drivers/gpu/nova-core/vgpu/fw/commands.rs
@@ -40,6 +40,7 @@
 pub(crate) enum RpcMessage {
     VersionNegotiation = bindings::MESSAGE_NV_VGPU_CPU_RPC_MSG_VERSION_NEGOTIATION,
     SetupConfigParamsAndInit = bindings::MESSAGE_NV_VGPU_CPU_RPC_MSG_SETUP_CONFIG_PARAMS_AND_INIT,
+    Reset = bindings::MESSAGE_NV_VGPU_CPU_RPC_MSG_RESET,
     UpdateBmeState = bindings::MESSAGE_NV_VGPU_CPU_RPC_MSG_UPDATE_BME_STATE,
 }
 
diff --git a/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs b/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs
index 06ee9bc6d450..cd6088be292d 100644
--- a/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs
+++ b/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs
@@ -81,7 +81,6 @@ struct CommBuffer {
 static_assert!(size_of::<RawResponseRegion>() == cv!(fw::VGPU_CPU_GSP_RESPONSE_BUFF_REGION_SIZE));
 
 /// Physical VRAM regions containing the vGPU plugin logs.
-#[expect(dead_code)]
 pub(super) struct PluginLogRegions<'pool> {
     pub(super) init: VramRegion<'pool>,
     pub(super) vgpu: VramRegion<'pool>,
@@ -112,7 +111,6 @@ pub(super) struct CommBufferRegion<'pool, 'res> {
     map: CommMapping<'res, 'pool>,
 }
 
-#[expect(dead_code)]
 impl<'pool, 'res> CommBufferRegion<'pool, 'res> {
     /// Map the communication portion of a plugin management heap.
     pub(super) fn new(
diff --git a/drivers/gpu/nova-core/vgpu/instance.rs b/drivers/gpu/nova-core/vgpu/instance.rs
index aef61f6e40ac..7e74c28e06d5 100644
--- a/drivers/gpu/nova-core/vgpu/instance.rs
+++ b/drivers/gpu/nova-core/vgpu/instance.rs
@@ -9,15 +9,21 @@
 use kernel::{
     device,
     io::poll::read_poll_timeout,
+    new_mutex,
     num::casts::FromSafeCast,
     prelude::*,
     ptr::Alignment,
     sizes::SizeConstants,
+    sync::{
+        Arc,
+        Mutex, //
+    },
     time::{
         Delta,
         Instant,
         Monotonic, //
-    }, //
+    },
+    types::ScopeGuard, //
 };
 
 use crate::{
@@ -33,6 +39,7 @@
     commands::{
         free_ceutils,
         negotiate_plugin_version,
+        reset_plugin,
         send_bootload,
         send_cleanup,
         send_plugin_config,
@@ -58,6 +65,7 @@
         VgpuVramSlotPool, //
     },
     Dbdf,
+    VgpuManager,
     VgpuManagerInner, //
 };
 
@@ -113,7 +121,6 @@ fn wait_plugin_ready(dev: &device::Device, comm: &CommBufferRegion<'_, '_>) -> R
 
 impl Gfid {
     /// Validates an external GFID for a device supporting `total_vfs` VFs.
-    #[expect(dead_code)]
     pub(super) fn new(gfid: u32, total_vfs: NonZero<u16>) -> Result<Self> {
         let gfid = u16::try_from(gfid).map_err(|_| EINVAL)?;
         let gfid = NonZero::new(gfid).ok_or(EINVAL)?;
@@ -161,6 +168,7 @@ struct VgpuInstance<'block, 'res> {
     vram_slot: VgpuVramSlot<'block>,
     chids: ChannelIdReservation<'res>,
     ceutils: Option<CeUtils>,
+    active: bool,
     needs_teardown: bool,
     /// An uncertain or failed operation retains resources until device removal.
     failure: Option<Error>,
@@ -206,6 +214,7 @@ fn activate(&mut self, vgpu: &VgpuManagerInner<'res>) -> Result {
         self.configure_plugin(dev)?;
         set_plugin_bme(dev, &mut self.plugin_rpc, true)?;
 
+        self.active = true;
         Ok(())
     }
 
@@ -242,6 +251,29 @@ fn teardown(&mut self, vgpu: &VgpuManagerInner<'res>) -> Result {
         result
     }
 
+    fn reset(&mut self, vgpu: &VgpuManagerInner<'res>) -> Result {
+        if self.failure.is_some() || !self.active {
+            return Err(EBUSY);
+        }
+
+        let result = (|| {
+            reset_plugin(vgpu.dev, &mut self.plugin_rpc)?;
+            self.ceutils.as_ref().ok_or(EINVAL)?.scrub_guest_fb(
+                vgpu.dev,
+                vgpu.cmdq,
+                vgpu.bar_user,
+                vgpu.mm,
+                &self.vram_slot.fbmem,
+            )?;
+            Ok(())
+        })();
+        if let Err(error) = result {
+            self.failure = Some(error);
+            self.active = false;
+        }
+        result
+    }
+
     /// Returns the channel count available to the vGPU, excluding the CeUtils ID.
     fn guest_channel_count(&self) -> Result<u32> {
         let count = self.chids.len().checked_sub(1).ok_or(EINVAL)?;
@@ -315,6 +347,7 @@ fn shutdown(&mut self, dev: &device::Device, cmdq: &Cmdq<'_>) -> Result {
             send_shutdown(dev, cmdq, self.gfid)?;
             dev_dbg!(dev, "shutdown: gfid={} stopped\n", self.gfid.get());
         }
+        self.active = false;
         Ok(())
     }
 }
@@ -327,7 +360,6 @@ pub(super) struct InstanceInfo {
     vm_pid: u32,
 }
 
-#[expect(dead_code)]
 impl InstanceInfo {
     pub(super) fn new(gfid: Gfid, dbdf: Dbdf, properties: &VgpuProperties, vm_pid: u32) -> Self {
         Self {
@@ -339,17 +371,18 @@ pub(super) fn new(gfid: Gfid, dbdf: Dbdf, properties: &VgpuProperties, vm_pid: u
     }
 }
 
-/// Instance registry and cached VRAM pool for one physical GPU.
+/// Cached VRAM pool and count of lifecycle calls using it on one physical GPU.
 pub(super) struct VgpuInstances<'a> {
-    pool: Option<Pin<KBox<VgpuInstancePool<'a>>>>,
+    pool: Option<Arc<VgpuInstancePool<'a>>>,
+    in_flight: usize,
 }
 
 /// Instances borrow the pool, and are destroyed before its backing allocation.
 #[pin_data]
 struct VgpuInstancePool<'a> {
-    // Preserve the pool lifetime when inserting new borrowed regions into the registry.
+    #[pin]
     #[uses('pool: invariant)]
-    registry: InstanceRegistry<'pool, 'a>,
+    registry: Mutex<InstanceRegistry<'pool, 'a>>,
     #[pin]
     pool: VgpuVramSlotPool,
 }
@@ -359,167 +392,202 @@ fn new(mm: &GpuMm<'_>, layout: VgpuVramLayout) -> impl PinInit<Self, Error> {
         let pool = VgpuVramSlotPool::new(mm, layout);
         try_pin_init!(Self {
             pool <- pool,
-            registry: InstanceRegistry {
-                instances: KVec::new(),
-                pool: pool.get_ref(),
-            },
+            registry <- new_mutex!(
+                InstanceRegistry {
+                    instances: KVec::new(),
+                    pool: pool.get_ref(),
+                },
+                "nova-core::vgpu-registry",
+            ),
         })
     }
+
+    fn with_registry_ref<R>(
+        this: &Arc<Self>,
+        f: impl for<'pool> FnOnce(&Mutex<InstanceRegistry<'pool, 'a>>) -> R,
+    ) -> R {
+        // SAFETY: The allocation owned by a kernel `Arc` is always pinned.
+        let this = unsafe { Pin::new_unchecked(&**this) };
+        this.with_project_ref(|this| f(this.registry.get_ref()))
+    }
 }
 
-#[expect(dead_code)]
 impl<'a> VgpuInstances<'a> {
     pub(super) const fn new() -> Self {
-        Self { pool: None }
+        Self {
+            pool: None,
+            in_flight: 0,
+        }
     }
 
-    fn create_instance(&mut self, vgpu: &VgpuManagerInner<'a>, info: InstanceInfo) -> Result {
-        let layout = VgpuVramLayout::new(
-            info.vgpu_type.vgpu_type_id,
-            info.vgpu_type.max_instance,
-            info.vgpu_type.fb_length,
-            info.vgpu_type.gsp_heap_size,
-            vgpu.vmmu_segment_size,
-        )?;
-        let replace = match self.pool.as_ref() {
-            Some(pool) => pool.as_ref().with_project_ref(|this| {
-                if this.pool.matches_layout(&layout) {
-                    Ok(false)
-                } else if this.registry.instances.is_empty() {
-                    Ok(true)
-                } else {
-                    Err(EBUSY)
-                }
-            })?,
-            None => true,
-        };
-        if replace {
-            // Release the old reservation only after all its borrowers are gone.
-            self.pool = None;
-            self.pool = Some(KBox::pin_init(
-                VgpuInstancePool::new(vgpu.mm, layout),
-                GFP_KERNEL,
-            )?);
+    fn select_pool(&mut self, vgpu: &VgpuManagerInner<'a>, layout: VgpuVramLayout) -> Result {
+        if let Some(pool) = self.pool.as_ref() {
+            if pool.pool.matches_layout(&layout) {
+                return Ok(());
+            }
+            if self.in_flight != 0
+                || VgpuInstancePool::with_registry_ref(pool, |registry| {
+                    !registry.lock().instances.is_empty()
+                })
+            {
+                return Err(EBUSY);
+            }
         }
-        self.pool
-            .as_mut()
-            .ok_or(EIO)?
-            .as_mut()
-            .with_project(|this| this.registry.create_instance(vgpu, info))
-    }
 
-    fn destroy_instance(&mut self, vgpu: &VgpuManagerInner<'a>, gfid: Gfid) -> Result {
-        self.pool
-            .as_mut()
-            .ok_or(ENOENT)?
-            .as_mut()
-            .with_project(|this| this.registry.destroy_instance(vgpu, gfid))
+        // Release the old fixed-range reservation before allocating a different layout.
+        self.pool = None;
+        self.pool = Some(Arc::pin_init(
+            VgpuInstancePool::new(vgpu.mm, layout),
+            GFP_KERNEL,
+        )?);
+        Ok(())
     }
+}
 
-    pub(super) fn release_all(&mut self, vgpu: &VgpuManagerInner<'a>) {
-        if let Some(pool) = self.pool.as_mut() {
-            pool.as_mut()
-                .with_project(|this| this.registry.release_all(vgpu));
-        }
+/// Resources claimed under the registry lock before beginning hardware setup.
+struct ReservedInstance<'pool, 'res> {
+    info: InstanceInfo,
+    vram_slot: VgpuVramSlot<'pool>,
+    chids: ChannelIdReservation<'res>,
+}
+
+impl<'pool, 'res> ReservedInstance<'pool, 'res> {
+    fn map(self, vgpu: &VgpuManagerInner<'res>) -> Result<VgpuInstance<'pool, 'res>> {
+        let Self {
+            info,
+            vram_slot,
+            chids,
+        } = self;
+        let comm = CommBufferRegion::new(vgpu.bar_user, vgpu.mm, &vram_slot.mgmt_heap)?;
+
+        Ok(VgpuInstance {
+            gfid: info.gfid,
+            dbdf: info.dbdf,
+            vgpu_type: info.vgpu_type,
+            vm_pid: info.vm_pid,
+            num_plugin_channels: PLUGIN_CHANNELS_PER_ENGINE,
+            plugin_rpc: PluginRpc::new(comm, vgpu.bar, info.gfid),
+            vram_slot,
+            chids,
+            ceutils: None,
+            active: false,
+            needs_teardown: false,
+            failure: None,
+        })
     }
 }
 
+type InstanceHandle<'pool, 'res> = Arc<Mutex<Option<VgpuInstance<'pool, 'res>>>>;
+
+/// Keys and reservations visible while the VF is busy with a lifecycle operation.
+struct InstanceEntry<'pool, 'res> {
+    gfid: Gfid,
+    dbdf: Dbdf,
+    type_id: u32,
+    slot_index: u32,
+    handle: InstanceHandle<'pool, 'res>,
+}
+
 /// Registry of instances borrowing one layout's pool.
 struct InstanceRegistry<'pool, 'res> {
-    instances: KVec<VgpuInstance<'pool, 'res>>,
+    instances: KVec<InstanceEntry<'pool, 'res>>,
     pool: &'pool VgpuVramSlotPool,
 }
 
 impl<'pool, 'res> InstanceRegistry<'pool, 'res> {
     fn alloc_vram_slot(&self) -> Result<VgpuVramSlot<'pool>> {
         let index = (0..self.pool.max_slots())
-            .find(|i| !self.instances.iter().any(|inst| inst.vram_slot.index == *i))
+            .find(|i| !self.instances.iter().any(|entry| entry.slot_index == *i))
             .ok_or(ENOSPC)?;
         self.pool.slot(index)
     }
 
-    /// Creates and returns a [`VgpuInstance`].
-    fn allocate_instance(
+    fn reserve_instance(
         &mut self,
         vgpu: &VgpuManagerInner<'res>,
         info: InstanceInfo,
-    ) -> Result<VgpuInstance<'pool, 'res>> {
-        let InstanceInfo {
-            gfid,
-            dbdf,
-            vgpu_type,
-            vm_pid,
-        } = info;
-
+        handle: InstanceHandle<'pool, 'res>,
+    ) -> Result<ReservedInstance<'pool, 'res>> {
+        let gfid = info.gfid;
+        let dbdf = info.dbdf;
+        let type_id = info.vgpu_type.vgpu_type_id;
+        let max_instance = info.vgpu_type.max_instance;
         let instance_exists = self
             .instances
             .iter()
-            .any(|instance| instance.gfid == gfid || instance.dbdf == dbdf);
+            .any(|entry| entry.gfid == gfid || entry.dbdf == dbdf);
         if instance_exists {
             return Err(EEXIST);
         }
 
-        let type_id = vgpu_type.vgpu_type_id;
         let num_type_instances = self
             .instances
             .iter()
-            .filter(|instance| instance.vgpu_type.vgpu_type_id == type_id)
+            .filter(|entry| entry.type_id == type_id)
             .count();
-        if num_type_instances >= usize::from_safe_cast(vgpu_type.max_instance) {
+        if num_type_instances >= usize::from_safe_cast(max_instance) {
             return Err(ENOSPC);
         }
 
         let channels_per_instance = vgpu
             .total_channels
-            .checked_div(vgpu_type.max_instance)
+            .checked_div(max_instance)
             .map(usize::from_safe_cast)
             .and_then(NonZeroUsize::new)
             .ok_or(EINVAL)?;
         if channels_per_instance <= cv!(1) {
             return Err(EINVAL);
         }
+
         let chids = vgpu
             .chid_pool
             .reserve_ids(channels_per_instance, Alignment::SZ_1)?;
-
         let vram_slot = self.alloc_vram_slot()?;
-        let comm = CommBufferRegion::new(vgpu.bar_user, vgpu.mm, &vram_slot.mgmt_heap)?;
+        self.instances.push(
+            InstanceEntry {
+                gfid,
+                dbdf,
+                type_id,
+                slot_index: vram_slot.index,
+                handle,
+            },
+            GFP_KERNEL,
+        )?;
 
-        Ok(VgpuInstance {
-            gfid,
-            dbdf,
-            vgpu_type,
-            vm_pid,
-            num_plugin_channels: PLUGIN_CHANNELS_PER_ENGINE,
-            plugin_rpc: PluginRpc::new(comm, vgpu.bar, gfid),
+        Ok(ReservedInstance {
+            info,
             vram_slot,
             chids,
-            ceutils: None,
-            needs_teardown: false,
-            failure: None,
         })
     }
 
-    /// Remove an instance only after firmware and mapping teardown have succeeded.
-    fn destroy_instance(&mut self, vgpu: &VgpuManagerInner<'res>, gfid: Gfid) -> Result {
-        let instance_index = self
+    fn lookup(&self, gfid: Gfid) -> Result<InstanceHandle<'pool, 'res>> {
+        self.instances
+            .iter()
+            .find(|entry| entry.gfid == gfid)
+            .map(|entry| entry.handle.clone())
+            .ok_or(ENOENT)
+    }
+
+    fn remove(&mut self, gfid: Gfid) -> Result {
+        let index = self
             .instances
             .iter()
-            .position(|instance| instance.gfid == gfid)
+            .position(|entry| entry.gfid == gfid)
             .ok_or(ENOENT)?;
-        let instance = self.instances.get_mut(instance_index).ok_or(EIO)?;
-        instance.teardown(vgpu)?;
-
-        let instance = self.instances.remove(instance_index).map_err(|_| EIO)?;
-        drop(instance);
+        self.instances.remove(index).map_err(|_| EIO)?;
         Ok(())
     }
 
     /// Release the registry while the manager's MM and firmware dependencies remain available.
-    pub(super) fn release_all(&mut self, vgpu: &VgpuManagerInner<'res>) {
-        for instance in &mut self.instances {
-            // Failed operations retain their resources until this final device removal.
-            // Do not resubmit commands whose firmware outcome was uncertain.
+    fn release_all(registry: &Mutex<Self>, vgpu: &VgpuManagerInner<'res>) {
+        let mut instances = core::mem::take(&mut registry.lock().instances);
+        for entry in &instances {
+            let mut state = entry.handle.lock();
+            let Some(instance) = Option::as_mut(&mut state) else {
+                continue;
+            };
+            // Failed operations may still own hardware resources. Do not retry them.
             if instance.failure.is_none() {
                 if let Err(error) = instance.teardown(vgpu) {
                     dev_err!(
@@ -531,48 +599,119 @@ pub(super) fn release_all(&mut self, vgpu: &VgpuManagerInner<'res>) {
                 }
             }
         }
-        self.instances.clear();
+        instances.clear();
     }
+}
 
+impl VgpuManager<'_> {
     /// Allocate, register, and activate a vGPU instance.
-    ///
-    /// Keep the registry locked through creation or rollback so duplicate checks and
-    /// type limits remain stable. MM and BAR-user locks are acquired only within
-    /// individual memory operations, in that order.
-    fn create_instance(&mut self, vgpu: &VgpuManagerInner<'res>, info: InstanceInfo) -> Result {
-        // Reserve capacity before acquiring resources so registration cannot allocate.
-        self.instances.reserve(1, GFP_KERNEL)?;
-
-        let mut instance = self.allocate_instance(vgpu, info)?;
-        let result = instance
-            .initialize(vgpu)
-            .and_then(|()| instance.activate(vgpu));
-
-        if result.is_err() {
-            match instance.teardown(vgpu) {
-                // Firmware owns nothing anymore; drop the instance to release its resources.
-                Ok(()) => return result,
-                Err(error) => dev_err!(
-                    vgpu.dev,
-                    "vGPU creation could not release gfid={}: {:?}; resources retained\n",
-                    instance.gfid.get(),
-                    error,
-                ),
-            }
-        }
+    pub(super) fn create_instance(&self, info: InstanceInfo) -> Result {
+        self.with_inner(|inner| inner.create_instance(info))
+    }
 
-        // Register live instances, and failed ones whose resources firmware may still own.
-        self.instances
-            .push_within_capacity(instance)
-            .map_err(|_| EIO)?;
+    pub(super) fn close_instance(&self, gfid: Gfid) -> Result {
+        self.with_inner(|inner| inner.close_instance(gfid))
+    }
 
-        result
+    pub(super) fn reset_instance(&self, gfid: Gfid) -> Result {
+        self.with_inner(|inner| inner.reset_instance(gfid))
     }
 }
 
-impl VgpuManagerInner<'_> {
-    #[expect(dead_code)]
+impl<'res> VgpuManagerInner<'res> {
+    fn with_instance_registry(
+        &self,
+        layout: Option<VgpuVramLayout>,
+        f: impl for<'pool> FnOnce(&Mutex<InstanceRegistry<'pool, 'res>>) -> Result,
+    ) -> Result {
+        let pool = {
+            let mut instances = self.instances.lock();
+            if let Some(layout) = layout {
+                instances.select_pool(self, layout)?;
+            }
+            let pool = instances.pool.as_ref().ok_or(ENOENT)?.clone();
+            instances.in_flight += 1;
+            ScopeGuard::new_with_data(pool, |pool| {
+                // Drop this reference before allowing the cache to replace the pool.
+                drop(pool);
+                self.instances.lock().in_flight -= 1;
+            })
+        };
+        VgpuInstancePool::with_registry_ref(&pool, f)
+    }
+
     fn create_instance(&self, info: InstanceInfo) -> Result {
-        self.instances.lock().create_instance(self, info)
+        let layout = VgpuVramLayout::new(
+            info.vgpu_type.vgpu_type_id,
+            info.vgpu_type.max_instance,
+            info.vgpu_type.fb_length,
+            info.vgpu_type.gsp_heap_size,
+            self.vmmu_segment_size,
+        )?;
+        self.with_instance_registry(Some(layout), |registry| {
+            let gfid = info.gfid;
+            let handle = Arc::pin_init(new_mutex!(None, "nova-core::vgpu-instance"), GFP_KERNEL)?;
+            // Lock before publishing the entry, so same-VF requests wait for creation to finish.
+            let mut state = handle.lock();
+            let reservation = registry
+                .lock()
+                .reserve_instance(self, info, handle.clone())?;
+            let result = reservation.map(self).and_then(|mut instance| {
+                let result = instance
+                    .initialize(self)
+                    .and_then(|()| instance.activate(self));
+
+                if result.is_err() {
+                    match instance.teardown(self) {
+                        Ok(()) => return result,
+                        Err(error) => dev_err!(
+                            self.dev,
+                            "vGPU creation could not release gfid={}: {:?}; resources retained\n",
+                            gfid.get(),
+                            error,
+                        ),
+                    }
+                }
+
+                *state = Some(instance);
+                result
+            });
+
+            // Keep the entry empty for any caller holding a cloned handle after rollback.
+            if state.is_none() {
+                drop(state);
+                registry.lock().remove(gfid)?;
+            }
+            result
+        })
+    }
+
+    fn close_instance(&self, gfid: Gfid) -> Result {
+        self.with_instance_registry(None, |registry| {
+            let handle = registry.lock().lookup(gfid)?;
+            let mut state = handle.lock();
+            Option::as_mut(&mut state).ok_or(ENOENT)?.teardown(self)?;
+            *state = None;
+            drop(state);
+            registry.lock().remove(gfid)
+        })
+    }
+
+    fn reset_instance(&self, gfid: Gfid) -> Result {
+        self.with_instance_registry(None, |registry| {
+            let handle = registry.lock().lookup(gfid)?;
+            let mut state = handle.lock();
+            Option::as_mut(&mut state).ok_or(ENOENT)?.reset(self)
+        })
+    }
+
+    pub(super) fn release_instances(&self) {
+        // VF callbacks borrow the manager and have finished by the time its destructor runs.
+        let pool = self.instances.lock().pool.take();
+        if let Some(pool) = pool {
+            VgpuInstancePool::with_registry_ref(&pool, |registry| {
+                InstanceRegistry::release_all(registry, self);
+            });
+        }
     }
 }
diff --git a/drivers/gpu/nova-core/vgpu/vgpu_api.rs b/drivers/gpu/nova-core/vgpu/vgpu_api.rs
new file mode 100644
index 000000000000..af88407178fa
--- /dev/null
+++ b/drivers/gpu/nova-core/vgpu/vgpu_api.rs
@@ -0,0 +1,153 @@
+// SPDX-License-Identifier: GPL-2.0
+// SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
+
+//! PF-owned lifecycle operations for Nova VF drivers.
+
+use core::num::NonZero;
+
+use kernel::{
+    device,
+    pci,
+    prelude::*, //
+};
+
+use crate::{
+    gpu::Gpu,
+    gsp::cmdq::Cmdq,
+    vgpu::{
+        commands::QueryVgpuProperties,
+        fw::commands::VgpuProperties,
+        instance::{
+            Gfid,
+            InstanceInfo, //
+        },
+    },
+};
+
+use super::{
+    commands::QueryAssignedVfVgpuType,
+    Dbdf,
+    VgpuManager, //
+};
+
+/// Guest PCI properties of an activated vGPU instance.
+pub struct VgpuTypeInfo {
+    /// PCI device ID to present to the guest.
+    pub pci_dev_id: u32,
+    /// PCI subsystem ID to present to the guest.
+    pub pci_subsys_id: u32,
+    /// BAR1 aperture size in MiB.
+    pub bar1_length: u64,
+}
+
+impl From<&VgpuProperties> for VgpuTypeInfo {
+    fn from(vgpu_properties: &VgpuProperties) -> Self {
+        Self {
+            pci_dev_id: vgpu_properties.dev_id,
+            pci_subsys_id: vgpu_properties.subsystem_id,
+            bar1_length: vgpu_properties.bar1_length,
+        }
+    }
+}
+
+/// PF-owned operations available while a VF driver is bound.
+pub struct NovaCoreVfApi<'gpu> {
+    pdev: &'gpu pci::Device<device::Bound>,
+    cmdq: &'gpu Cmdq<'gpu>,
+    vgpu: Option<&'gpu VgpuManager<'gpu>>,
+    total_vfs: Option<NonZero<u16>>,
+}
+
+impl<'gpu> NovaCoreVfApi<'gpu> {
+    #[expect(dead_code)]
+    pub(crate) fn new(gpu: &'gpu Gpu<'gpu>, pdev: &'gpu pci::Device<device::Bound>) -> Self {
+        Self {
+            pdev,
+            cmdq: gpu.cmdq(),
+            vgpu: gpu.vgpu_manager(),
+            total_vfs: gpu.vgpu_total_vfs(),
+        }
+    }
+
+    /// Returns whether the PF booted with vGPU support enabled.
+    pub fn is_available(&self) -> bool {
+        self.vgpu.is_some()
+    }
+
+    fn gfid(&self, gfid: u32) -> Result<Gfid> {
+        let total_vfs = self.total_vfs.ok_or(ENODEV)?;
+        Gfid::new(gfid, total_vfs)
+    }
+}
+
+impl NovaCoreVfApi<'_> {
+    /// Creates and boots an instance for a one-based VF ID.
+    ///
+    /// `sbdf` encodes the VF address as `(segment << 16) | (bus << 8) | devfn`.
+    /// `vm_pid` identifies the VM process's thread group. This call may sleep.
+    pub fn open_instance(&self, gfid: u32, sbdf: u32, vm_pid: u32) -> Result<VgpuTypeInfo> {
+        let dev = self.pdev.as_ref();
+        let gfid = self.gfid(gfid)?;
+        let dbdf = Dbdf::from_raw(sbdf);
+
+        dev_dbg!(
+            dev,
+            "vgpu_open: gfid={} sbdf={:#x}\n",
+            gfid.get(),
+            dbdf.into_raw()
+        );
+
+        let cmdq = self.cmdq;
+        let vgpu = self.vgpu.ok_or(ENODEV)?;
+
+        let type_id = QueryAssignedVfVgpuType::new(dbdf).send(cmdq)?;
+        dev_dbg!(
+            dev,
+            "vgpu_open: gfid={} assigned type_id={}\n",
+            gfid.get(),
+            type_id
+        );
+
+        let vgpu_properties = QueryVgpuProperties::new(type_id).send(cmdq)?;
+        dev_dbg!(
+            dev,
+            "vgpu_open: gfid={} vgpu_type={} fb_length={:#x}\n",
+            gfid.get(),
+            vgpu_properties.type_id,
+            vgpu_properties.fb_length
+        );
+
+        vgpu.create_instance(InstanceInfo::new(gfid, dbdf, &vgpu_properties, vm_pid))?;
+
+        Ok(VgpuTypeInfo::from(&*vgpu_properties))
+    }
+
+    /// Tears down an instance, retaining resources if firmware cleanup fails.
+    ///
+    /// This call may sleep.
+    pub fn close_instance(&self, gfid: u32) -> Result {
+        let dev = self.pdev.as_ref();
+        let gfid = self.gfid(gfid)?;
+
+        dev_dbg!(dev, "vgpu_close: gfid={}\n", gfid.get());
+
+        let result = self.vgpu.ok_or(ENODEV)?.close_instance(gfid);
+        if let Err(error) = result {
+            dev_err!(dev, "vgpu_close: gfid={} failed: {:?}\n", gfid.get(), error);
+        }
+        result
+    }
+
+    /// Resets an instance and scrubs its guest VRAM. This call may sleep.
+    pub fn reset_instance(&self, gfid: u32) -> Result {
+        let dev = self.pdev.as_ref();
+        let gfid = self.gfid(gfid)?;
+
+        dev_dbg!(dev, "vgpu_reset: gfid={}\n", gfid.get());
+
+        self.vgpu.ok_or(ENODEV)?.reset_instance(gfid)?;
+
+        dev_dbg!(dev, "vgpu_reset: gfid={} done\n", gfid.get());
+        Ok(())
+    }
+}
diff --git a/drivers/gpu/nova-core/vgpu/vram.rs b/drivers/gpu/nova-core/vgpu/vram.rs
index d4c5406dcfda..897640c56e11 100644
--- a/drivers/gpu/nova-core/vgpu/vram.rs
+++ b/drivers/gpu/nova-core/vgpu/vram.rs
@@ -37,7 +37,6 @@ pub(super) struct VgpuVramLayout {
     fb_align: Alignment,
 }
 
-#[expect(dead_code)]
 impl VgpuVramLayout {
     pub(super) fn new(
         type_id: u32,
