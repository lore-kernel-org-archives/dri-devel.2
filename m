Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96697606A333
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:10:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=X9AYoVXg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F0AF710F584;
	Mon,  7 Dec 2026 18:10:08 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012048.outbound.protection.outlook.com
 [40.107.200.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 41B7710F583
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:10:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gR2yhuqu7NLno0wlWlKuQAVvQ+qdT6pLIdZvfoZyYKzeqTdj8gr2PSX9ZdyYu0meLlpkD0VicaIoklnxK7ulIz15n12SVmR4MkcyixUjuFcolMtEiUjlwHwgrXOboAEDEIzfuBVIpJdmKGkTt5v79njeUMaCXrsv/0JoLxMkJ4ePDSNawNJVIlRnU0HKX3GP84oRt939RQCQuJHEq/Rw1/V3rbMXFylq3n7b3YxHnZy/GrPOj0vaAmexfofW5GkEHudOZnINo/O1/ImIpIfEtUqwAYrz6mxwkvZpY++PNnqJXdwdta77Iv20pT3G7Q3Qij+JJlKtvXlYqopkEZwV0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dzDIAg6Fij/8Bc463tzUQ/fDGi+L7wRggmlxFLMbSGA=;
 b=o357cRQXf18ELIKDGCyBaEAkuxpD6SvLZWzXMEUNvBEFPlU76EGuH2STfZlursE9k+HtFojWJeu19EfxEWjlpS0OcKvCBEhAMyLI2IK8TikmshaGtaXfNab0x8XV4fYaQWeCMECyHGesVkKn5v6LjIqNrzOIOsdOVqopDUi9F1zysnVwEvjd+C6UazqU9aSlyeQdzMvt1o7kAu9vCOOiU0dh2q0JKM1gsp5CcLw3rmYfmp58f2K3Mvp/MEvh9gDHRI+uIEAI3Iquf/zQOyBFVoadHlLdmUinCYghUtBpENfeqPxA+zsFycWDKa8yut2LuYNTOAfuzoQhyASEGJWShg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dzDIAg6Fij/8Bc463tzUQ/fDGi+L7wRggmlxFLMbSGA=;
 b=X9AYoVXggfaIRbpDbt8nosSaptj46PGmWN3EDlkZBjdoQNvjz1erxmqiluCgp7HYPio04jfLj9vzNkwTvwUm4/aKbVTOhCz+Z5Ua6XY5kEehePlurUhSdAMab7zbG+Zpp9jQ8VWsVp2RZqtrBsLHVMnwSmJs9zLwLRIyffQ8IRTCjg2sDJU+80glec9QohOULgBHoePl975KfmB0HuSt9eyA97/Az9eb6/93byWZOyoRBegdm0fZTbDNXffheo01AxsJxvIGk9qXk5D6kV4GFmTBbAE8TSVVqkN+lOSQV06UzonwAdcugyOE5mJ44xF0nE75HHpxX8xn6uBHHsgZhQ==
Received: from SJ0PR05CA0171.namprd05.prod.outlook.com (2603:10b6:a03:339::26)
 by LY0PR12MB727857.namprd12.prod.outlook.com (2603:10b6:408:3ba::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 18:09:53 +0000
Received: from BY1PEPF00026956.namprd05.prod.outlook.com
 (2603:10b6:a03:339:cafe::a7) by SJ0PR05CA0171.outlook.office365.com
 (2603:10b6:a03:339::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.6 via Frontend Transport; Mon, 7
 Dec 2026 18:09:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BY1PEPF00026956.mail.protection.outlook.com (10.167.244.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 18:09:53 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:09:23 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:09:09 -0800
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
Subject: [PATCH v7 33/34] gpu: nova-core: vgpu: introduce SR-IOV PF APIs
Date: Mon, 7 Dec 2026 23:31:12 +0530
Message-ID: <4f5f9de551a750c034d094ddeaee40dde69aaeb5.1796642647.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF00026956:EE_|LY0PR12MB727857:EE_
X-MS-Office365-Filtering-Correlation-Id: 75727287-c534-456b-d426-08df548d4ac5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|7416014|376014|82310400026|18002099003|22082099003|10067099003|56012099006|260925021911599003|260925022911599003|260925021311599003|261021135927099003|261102123227099003|261021123027099003|261021121427099003|261022113327099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|261026121527099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: dBxoYsjtiHoAqA/jGRCxges92M1RPbkWhyc+wF3EfGFHJzNcYrdQR32pNQlB9Um+SoHAzMP6rmK3nR2vyhDVOYFVVz+igqTpxbEAwkhVmCF91PCq3jaUNuxon+aL4IbuGyvv5IAezPlB6WLVAQ+D+Mq41qabwe+NMJo76US9DY4x968lBB9LoIG3xNACifkjYCxnfG9Htw/LGgcqbOk/WlhIDz709cbM0gMTih2pCOtkqkDEH+Tkutdr/fdH5IGKxvNuEMWQtRfQxTAgtMJyPe7GSJthZyKdcg3iGk0Mf+y3pDZFRYTCOZMFfhG6hjSI79XGnL/TvFp7Az2W+zKtk4WGhOFfivYEAQiI1XByxVmtN5ErnwV4HxHNmD75wJyvM4+ktY+Vtec6iFJePjMO6LJ+gh7wf8UCSuSF3CjONhlm0y75BTKQydpoo98Ur1puEVKvqWubjSS/MR2YH5b2FNhNMLXcZDquKOAURbQsrEkm0SZybBf9dj6Xz2kuiW36IPXyEtWJWSxjlkUGVCCcV+Q40K/qU0OkFGEve7BIrf0CwlL3AD9ks7qPo9FxllNRunnXbTZklatCAIBC7WbBmCmdZn7nmGfUEpItD7cJj2TEqrBAldlSDxc/GNO7LcfzoTIdWm7Wtpq9nVPndBXTlIHGHzHoiufvF7ce1jwnM2UfabdQ5QXUV4qCqoYJ0dVkpyLz7HeG4tildSb258fHvQ==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(7416014)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(260925021911599003)(260925022911599003)(260925021311599003)(261021135927099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261026121527099003)(261009223027099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: PucAvuQe6xdjLIrcqzCOzu1sLoKcm50v4Y56ZoOD320lylF4uZCa+3P7aUcQ7d1T8SNWL+yJgR6fAmpwHIbo+efRPzOxEJGpu5jy1IwRKV8yHPC88bpbevETsWIqcmei1t/4nqgF4ZdyugUQjc6fbXS8xmIhedwU8MhIbZbKRMlYvh4dv1lK9wHlS5LWp/jIUYIkpvJ0KHweodj09c9OUKV0OO5lwhhkYup2XhFAVFKREExkGi6zRX4jatZb8LdlVfUv2eeEaqaUKMDKyUVT1uA9FtvEiz86Jd2ijdIrGWsUmm8XBPU1q2Q9QVLEBAQ/tnIUdevFxHh11FAJqPUWCD03orskhx7Ff43TSEVdnLNvoJmDVL0RZsmKeEoTVqqxeyHIaoYLvhSpU6MXotszK0YiRe8qWbfaZrIpn05Q02s3WFjJnIsoSH01lO301hDO
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:09:53.1205 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 75727287-c534-456b-d426-08df548d4ac5
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF00026956.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB727857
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

Provide PF operations for querying vGPU availability and creating,
closing and resetting VF instances.

Validate VF identifiers against the PF's VF count and route lifecycle
operations through the manager. Retain the GPU context needed to create
plugin RPC channels and return guest PCI properties after activation.

Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/gpu.rs                  |  20 ++-
 drivers/gpu/nova-core/mm/bar_user.rs          |   1 -
 drivers/gpu/nova-core/mm/vram.rs              |   1 -
 drivers/gpu/nova-core/nova_core.rs            |   6 +
 drivers/gpu/nova-core/vgpu.rs                 |   2 +
 drivers/gpu/nova-core/vgpu/commands.rs        |  10 +-
 drivers/gpu/nova-core/vgpu/fw/commands.rs     |   1 +
 drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs |   2 -
 drivers/gpu/nova-core/vgpu/instance.rs        |  68 +++++++-
 drivers/gpu/nova-core/vgpu/vgpu_api.rs        | 153 ++++++++++++++++++
 drivers/gpu/nova-core/vgpu/vram.rs            |   1 -
 11 files changed, 253 insertions(+), 12 deletions(-)
 create mode 100644 drivers/gpu/nova-core/vgpu/vgpu_api.rs

diff --git a/drivers/gpu/nova-core/gpu.rs b/drivers/gpu/nova-core/gpu.rs
index 8812514255cf..c84bc0cf1f4f 100644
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
@@ -458,6 +461,21 @@ fn drop(self: Pin<&mut Self>) {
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
index 579f88e6fc05..5ef18f964552 100644
--- a/drivers/gpu/nova-core/mm/bar_user.rs
+++ b/drivers/gpu/nova-core/mm/bar_user.rs
@@ -211,7 +211,6 @@ pub(crate) fn region(&self) -> &VramRegion<'reg> {
     }
 }
 
-#[expect(dead_code)]
 impl<'res, 'reg> BarMapping<'res, 'reg> {
     /// Maps `region`, which must start and end on a page boundary.
     pub(crate) fn new(
diff --git a/drivers/gpu/nova-core/mm/vram.rs b/drivers/gpu/nova-core/mm/vram.rs
index b1262d3340c9..45b3b323cc62 100644
--- a/drivers/gpu/nova-core/mm/vram.rs
+++ b/drivers/gpu/nova-core/mm/vram.rs
@@ -116,7 +116,6 @@ pub(crate) struct VramRegion<'a> {
     range: Range<u64>,
 }
 
-#[expect(dead_code)]
 impl VramRegion<'_> {
     /// Returns the range covered by this region.
     pub(crate) const fn range(&self) -> &Range<u64> {
diff --git a/drivers/gpu/nova-core/nova_core.rs b/drivers/gpu/nova-core/nova_core.rs
index 84f777844592..418571724543 100644
--- a/drivers/gpu/nova-core/nova_core.rs
+++ b/drivers/gpu/nova-core/nova_core.rs
@@ -34,6 +34,12 @@
 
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
index 0e1dd78743a9..2d0a6d2c5e65 100644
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
diff --git a/drivers/gpu/nova-core/vgpu/commands.rs b/drivers/gpu/nova-core/vgpu/commands.rs
index 9ba6bc8e7ea8..a1a2ab137980 100644
--- a/drivers/gpu/nova-core/vgpu/commands.rs
+++ b/drivers/gpu/nova-core/vgpu/commands.rs
@@ -63,7 +63,6 @@
 /// Query the vGPU type assigned to a VF by its DBDF.
 pub(super) struct QueryAssignedVfVgpuType(Dbdf);
 
-#[expect(dead_code)]
 impl QueryAssignedVfVgpuType {
     pub(super) fn new(dbdf: Dbdf) -> Self {
         Self(dbdf)
@@ -99,7 +98,6 @@ fn read(payload: &mut MessagePayload<'_>) -> Result<Self, Self::InitError> {
 /// Query and decode the firmware properties of one vGPU type.
 pub(super) struct QueryVgpuProperties(u32);
 
-#[expect(dead_code)]
 impl QueryVgpuProperties {
     pub(super) fn new(type_id: u32) -> Self {
         Self(type_id)
@@ -264,6 +262,14 @@ pub(super) fn set_plugin_bme(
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
index 9164e28123f6..65e87e17a984 100644
--- a/drivers/gpu/nova-core/vgpu/fw/commands.rs
+++ b/drivers/gpu/nova-core/vgpu/fw/commands.rs
@@ -37,6 +37,7 @@
 pub(crate) enum RpcMessage {
     VersionNegotiation = bindings::MESSAGE_NV_VGPU_CPU_RPC_MSG_VERSION_NEGOTIATION,
     SetupConfigParamsAndInit = bindings::MESSAGE_NV_VGPU_CPU_RPC_MSG_SETUP_CONFIG_PARAMS_AND_INIT,
+    Reset = bindings::MESSAGE_NV_VGPU_CPU_RPC_MSG_RESET,
     UpdateBmeState = bindings::MESSAGE_NV_VGPU_CPU_RPC_MSG_UPDATE_BME_STATE,
 }
 
diff --git a/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs b/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs
index 70e09450f784..5ee1f01287f8 100644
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
index 986beac40964..0750763b055a 100644
--- a/drivers/gpu/nova-core/vgpu/instance.rs
+++ b/drivers/gpu/nova-core/vgpu/instance.rs
@@ -33,6 +33,7 @@
     commands::{
         free_ceutils,
         negotiate_plugin_version,
+        reset_plugin,
         send_bootload,
         send_cleanup,
         send_plugin_config,
@@ -56,6 +57,7 @@
         VgpuVramSlotPool, //
     },
     Dbdf,
+    VgpuManager,
     VgpuManagerInner, //
 };
 
@@ -112,7 +114,6 @@ fn wait_plugin_ready(dev: &device::Device, comm: &CommBufferRegion<'_, '_>) -> R
 
 impl Gfid {
     /// Validates an external GFID for a device supporting `total_vfs` VFs.
-    #[expect(dead_code)]
     pub(super) fn new(gfid: u32, total_vfs: NonZero<u16>) -> Result<Self> {
         let gfid = u16::try_from(gfid).map_err(|_| EINVAL)?;
         let gfid = NonZero::new(gfid).ok_or(EINVAL)?;
@@ -160,6 +161,7 @@ struct VgpuInstance<'block, 'res> {
     vram_slot: VgpuVramSlot<'block>,
     chids: ChannelIdReservation<'res>,
     ceutils: Option<CeUtils>,
+    active: bool,
     needs_teardown: bool,
     /// An uncertain or failed operation retains resources until device removal.
     failure: Option<Error>,
@@ -202,6 +204,7 @@ fn activate(&mut self, vgpu: &VgpuManagerInner<'res>) -> Result {
         self.configure_plugin(dev)?;
         set_plugin_bme(dev, &mut self.plugin_rpc, true)?;
 
+        self.active = true;
         Ok(())
     }
 
@@ -301,6 +304,7 @@ fn shutdown(&mut self, dev: &device::Device, cmdq: &Cmdq<'_>) -> Result {
             send_shutdown(dev, cmdq, self.gfid)?;
             dev_dbg!(dev, "shutdown: gfid={} stopped\n", self.gfid.get());
         }
+        self.active = false;
         Ok(())
     }
 }
@@ -313,7 +317,6 @@ pub(super) struct InstanceInfo {
     vm_pid: u32,
 }
 
-#[expect(dead_code)]
 impl InstanceInfo {
     pub(super) fn new(gfid: Gfid, dbdf: Dbdf, properties: &VgpuProperties, vm_pid: u32) -> Self {
         Self {
@@ -353,7 +356,6 @@ fn new(mm: &GpuMm<'_>, layout: VgpuVramLayout) -> impl PinInit<Self, Error> {
     }
 }
 
-#[expect(dead_code)]
 impl<'a> VgpuInstances<'a> {
     pub(super) const fn new() -> Self {
         Self { pool: None }
@@ -402,6 +404,14 @@ fn destroy_instance(&mut self, vgpu: &VgpuManagerInner<'a>, gfid: Gfid) -> Resul
             .with_project(|this| this.registry.destroy_instance(vgpu, gfid))
     }
 
+    fn reset_instance(&mut self, vgpu: &VgpuManagerInner<'a>, gfid: Gfid) -> Result {
+        self.pool
+            .as_mut()
+            .ok_or(ENOENT)?
+            .as_mut()
+            .with_project(|this| this.registry.reset_instance(vgpu, gfid))
+    }
+
     pub(super) fn release_all(&mut self, vgpu: &VgpuManagerInner<'a>) {
         if let Some(pool) = self.pool.as_mut() {
             pool.as_mut()
@@ -481,6 +491,7 @@ fn allocate_instance(
             vram_slot,
             chids,
             ceutils: None,
+            active: false,
             needs_teardown: false,
             failure: None,
         })
@@ -554,11 +565,60 @@ fn create_instance(&mut self, vgpu: &VgpuManagerInner<'res>, info: InstanceInfo)
 
         result
     }
+
+    fn reset_instance(&mut self, vgpu: &VgpuManagerInner<'res>, gfid: Gfid) -> Result {
+        let instance = self
+            .instances
+            .iter_mut()
+            .find(|instance| instance.gfid == gfid)
+            .ok_or(ENOENT)?;
+        if instance.failure.is_some() || !instance.active {
+            return Err(EBUSY);
+        }
+
+        let result = (|| {
+            reset_plugin(vgpu.dev, &mut instance.plugin_rpc)?;
+            instance.ceutils.as_ref().ok_or(EINVAL)?.scrub_guest_fb(
+                vgpu.dev,
+                vgpu.cmdq,
+                vgpu.bar_user,
+                vgpu.mm,
+                &instance.vram_slot.fbmem,
+            )
+        })();
+        if let Err(error) = result {
+            instance.failure = Some(error);
+            instance.active = false;
+        }
+        result
+    }
+}
+
+impl VgpuManager<'_> {
+    /// Allocate, register, and activate a vGPU instance.
+    pub(super) fn create_instance(&self, info: InstanceInfo) -> Result {
+        self.with_inner(|inner| inner.create_instance(info))
+    }
+
+    pub(super) fn close_instance(&self, gfid: Gfid) -> Result {
+        self.with_inner(|inner| inner.close_instance(gfid))
+    }
+
+    pub(super) fn reset_instance(&self, gfid: Gfid) -> Result {
+        self.with_inner(|inner| inner.reset_instance(gfid))
+    }
 }
 
 impl VgpuManagerInner<'_> {
-    #[expect(dead_code)]
     fn create_instance(&self, info: InstanceInfo) -> Result {
         self.instances.lock().create_instance(self, info)
     }
+
+    fn close_instance(&self, gfid: Gfid) -> Result {
+        self.instances.lock().destroy_instance(self, gfid)
+    }
+
+    fn reset_instance(&self, gfid: Gfid) -> Result {
+        self.instances.lock().reset_instance(self, gfid)
+    }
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
index 7cffcb8eac19..842238563c00 100644
--- a/drivers/gpu/nova-core/vgpu/vram.rs
+++ b/drivers/gpu/nova-core/vgpu/vram.rs
@@ -35,7 +35,6 @@ pub(super) struct VgpuVramLayout {
     fb_align: u64,
 }
 
-#[expect(dead_code)]
 impl VgpuVramLayout {
     pub(super) fn new(
         type_id: u32,
