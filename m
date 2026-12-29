Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC58B606A682
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 14:01:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ARBn53Yz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 191E410F61C;
	Tue, 29 Dec 2026 14:01:07 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010018.outbound.protection.outlook.com
 [40.93.198.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E087A10F61C
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 14:01:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NZhAZ5MHL7cdtblxqDOfie64029lvsHI3FHUGlb56MHxc9lNYXDiXXNcXPkKiNQJQkAZd+qeLLwUwsYF4e2gdiJj9H8iOw3GOxL706uQtkWnS4XJJEYpP5bmO/xv1bdEqwr+7YtICtu7cxkm2CRsoakdHIVl31ve9+yAG7cRwIw/wIqcXrXOm9pBiUEiB/vKy/7ffMWFAnTVZ5luDdLSyYeFXyAlECf3J4fwO9h+yqrluqkGWD8eHJbM4LCwTx1XwcTfTkNvBQCkzoJnbDqhuZNpLBYklI50/2UwvhSg4oaNg6jPJMF1W1qhSvUYPDxDtAwVm4mdOPT+edzkie8zhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UegQCUf36WyQ/rc4Z3xJWixW93qX9PeT7siXuHIlgss=;
 b=f6dr8sI5zuhv1IUW9CC5Fumxb8mSEXSQpXQJuZgwSDyxweWmUbHFSe3hz3nPz6iIA1qYiYVmmNoWhMb2KwBo0PeKoUXg4bSXXngj+6oJOEhWX/h2RMYMNe8SApNhm9g3ijjEKpAcoKoT6oCsGK7zykYjroFuFQ53iIqt+W30Ahm0aEvrP+PQf7jqzW6v4qxyhhArXwp9CfZm+a8OxCI4Px1dcCFccc8T0LnQ6y2KfATj6F1JPXs3ReVzMLRNa/Br+p/5BbawPovdARM0ZEj3j+COLhVAyuG9eYqTv5FUhRo4Gy/BxN4or18qSvKeN0hcCrnOesontbT9/P5IJvud8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UegQCUf36WyQ/rc4Z3xJWixW93qX9PeT7siXuHIlgss=;
 b=ARBn53YzPOI9iv7SIePpjEhVwEbLzQPP9Y43jTW+ZKTrD1vW46YsnKvtKduS7/S2+NJv8n0gb9CsmcDZeasmV4pXVyMxs/1zg2vFww8Nk13mQWMyxQWBNas1/I09PRgNhrXITGKUPNVyMBjAaMKMmFSARsSPiQuNAIuE/vZ781MZluitOo4fApcja099pGnaCf/IwwdUcfgRXo09/Ve+SQCqzSkHiaONf3ZXDyotprErPeeFJfDjUUFY7wxQoboTUfmD43vKqs53MBN3uev7WaJTaercj0tVPYQfmK1z/Qp78X9D0yKSg2iwCCVMGEXW3yOQivE2eM8NrFJGRDhthw==
Received: from PH0PR13CA0012.namprd13.prod.outlook.com (2603:10b6:510:343::38)
 by SA1PR12MB999227.namprd12.prod.outlook.com (2603:10b6:806:4de::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Tue, 29 Dec
 2026 14:00:56 +0000
Received: from BY1PEPF00026969.namprd05.prod.outlook.com
 (2603:10b6:510:343:cafe::6f) by PH0PR13CA0012.outlook.office365.com
 (2603:10b6:510:343::38) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Tue, 29
 Dec 2026 14:00:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BY1PEPF00026969.mail.protection.outlook.com (10.167.244.153) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 14:00:56 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 06:00:36 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 06:00:21 -0800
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
Subject: [PATCH v9 22/29] gpu: nova-core: vgpu: add GSP plugin RPC transactions
Date: Tue, 29 Dec 2026 19:24:15 +0530
Message-ID: <30d9373fbf9563b62534fcc318843309246f8f38.1798550026.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF00026969:EE_|SA1PR12MB999227:EE_
X-MS-Office365-Filtering-Correlation-Id: 955b8659-9533-4326-d9a0-08df65b428eb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|82310400026|261223233116899003|36860700016|1800799024|23010399003|11063799006|56012099006|6133799003|3023799007|22082099003|18002099003|261028144727099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261021135927099003|261021123027099003|261022113327099003|261102123227099003|261009223027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 0CRqwE9DrqIkLrti7kZppvrU1vvj2CzUq9NQH4vHcN71yie4mT0vTVS+mRdu0lGTzmqa+JVx5NBBKYpbUIIIBj5PFA8EDICnMShGel9ow/uCNfPScj/PZeq3tNc0SK4poktRgMlY1ImE05/pAOF9hik4HezapfftR8idSIjnWrLkG6HLrvgRRDnDDQCCIYkxMw8m3qUoe1g03oJpNZj7Nx5ol5FFJ+ZHgpmVjYWb0EonV0W35z0CW7DkyKze5MUVYo+VsxRny4bC1MIspYyf2rZ8qY0z1X2qCsUeiHRGB1lCmHu0JQJ1QCiy241ur0lcnvmnNlgBRAqg64mk6qby8BOLZ1tcxVBRTpJDv47CLmOY4x5GqBFX00kwRDBTw90D6GgPRKZbzgYsp0ycCBKHBu6ZfLgLMoBGyNmTqZVDL22PjWpvtE5iU0575ne9wmT02LHiw6Dmr37FhlJOeZQtBfraP0d8lJUvmjdshpBRm+Y+k9Skbyjfuvb7p3NE4nMnx9wqOVJrVFIfXhdGYgYPFmQedtQEAXUOdeTVP0eUp/6ETFhyxnmKHEHONnpc13oUvy2R3NXe/T/fQKmUmiUcMSF3EitQq3YWkUT9UlaaiD9PlLO5Ymx7Q3/3IQ0s1349cu9lxJiLbcfmlwPp0ZiTzuyGLhJBviPksa5ShdvhMYKE6o1fgzr2cOH1LaDeS4AcqwzA9GhVQolb16bJrCh35Q==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(82310400026)(261223233116899003)(36860700016)(1800799024)(23010399003)(11063799006)(56012099006)(6133799003)(3023799007)(22082099003)(18002099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021135927099003)(261021123027099003)(261022113327099003)(261102123227099003)(261009223027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Fqs9aNUP+l2tJbUZB6gVuu7DatpXlyEN0DtJnRfw2wWoSHuKDE+joadNrveYNccyB+gmKS3zNd3BSS64BWz5RBfNGbhrENb91RDbdfaRbGLDd5vQCmD3oIL9FAsA7VJUeBzvFvRG0AFKjJ3b8mKm2e9P1caBieLjhe4wTrO4vIUifgK5q+4D+/a9LVtDb8xX47jBtm3TkRRN2vwuOAfXJ112tASGd1nboxWPY9nkauBDbw8SlpqhgjkOnrEaQ/3OKhCWXFD+wbv88ts/uPIm8u0Tt/UAXWhgaahv1zQxokGMRiE+pf79ndSuBRHUsYnicj9/0LJZcc5gD+pgg1YaN6HS67i6Lur7qltHSVFX9Tg//bg1l4ZGORRqTteb6hNySt0lpOmiv/Yy2My0ifgWaHKO2UfA4ASuWsHM7ZNBy8bex3zv2EL+v6vR7OY7MXXu
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 14:00:56.4680 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 955b8659-9533-4326-d9a0-08df65b428eb
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF00026969.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB999227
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

A GSP plugin consumes a shared-buffer request after its VF doorbell is
rung and publishes completion in the response region.

Add PluginRpc to own the communication mapping together with the
instance's stable BAR0 and validated GFID. Accept typed RPC message IDs,
copy the payload before publishing its sequence, advance the local
sequence, ring and read back the doorbell, then wait for a matching
completion and check its firmware status.

Keep one sequence identity for each published request, including a
request whose doorbell or wait later fails, and bound completion polling
with the RPC timeout. Delegate explicit unmap to the owned communication
region so teardown errors retain its owner; ordinary drop releases the
mapping through BarMapping.

Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/gpu.rs                  |   1 +
 drivers/gpu/nova-core/regs.rs                 |  29 +++-
 drivers/gpu/nova-core/vgpu.rs                 |   6 +
 drivers/gpu/nova-core/vgpu/fw.rs              |  13 ++
 drivers/gpu/nova-core/vgpu/fw/commands.rs     |  10 ++
 drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs |  40 ++++-
 drivers/gpu/nova-core/vgpu/gsp_plugin_rpc.rs  | 164 ++++++++++++++++++
 drivers/gpu/nova-core/vgpu/instance.rs        |  13 +-
 8 files changed, 267 insertions(+), 9 deletions(-)
 create mode 100644 drivers/gpu/nova-core/vgpu/gsp_plugin_rpc.rs

diff --git a/drivers/gpu/nova-core/gpu.rs b/drivers/gpu/nova-core/gpu.rs
index 5fc7125fc381..b751cea44c55 100644
--- a/drivers/gpu/nova-core/gpu.rs
+++ b/drivers/gpu/nova-core/gpu.rs
@@ -612,6 +612,7 @@ pub(crate) fn new<'a>(
                     VgpuState::Enabled { .. } => Some(KBox::pin_init(
                         VgpuManager::new(
                             dev,
+                            bar,
                             &gsp_resources.get_ref().gsp.cmdq,
                             bar_user.get_ref(),
                             mm.get_ref(),
diff --git a/drivers/gpu/nova-core/regs.rs b/drivers/gpu/nova-core/regs.rs
index 050054a2b23d..f9d9f56a2999 100644
--- a/drivers/gpu/nova-core/regs.rs
+++ b/drivers/gpu/nova-core/regs.rs
@@ -13,7 +13,10 @@
 use pin_init::Zeroable;
 
 use crate::{
-    driver::NovaRegisters,
+    driver::{
+        Bar0,
+        NovaRegisters, //
+    },
     falcon::{
         DmaTrfCmdSize,
         FalconCoreRev,
@@ -39,6 +42,30 @@
     pub(crate) NV_PBUS_SW_SCRATCH(u32)[64] @ 0x00001400 {}
 }
 
+// VIRTUAL_FUNCTION
+
+register! {
+    base: NovaRegisters;
+
+    // PF BAR0 exposes the virtual-function register window at 0x00b8_0000.
+    pub(crate) NV_VIRTUAL_FUNCTION_PRIV_DOORBELL(u32) @ 0x00b8_2200 {
+        31:0 handle;
+    }
+}
+
+impl NV_VIRTUAL_FUNCTION_PRIV_DOORBELL {
+    const DOORBELL_STRIDE: u32 = 32;
+    const DOORBELL_VECTOR: u32 = 17;
+
+    /// Notify the GSP plugin for the given guest function and read back the doorbell.
+    pub(crate) fn ring_gsp_plugin(bar0: Bar0<'_>, gfid: u16) {
+        // A `u16` GFID produces a handle of at most 0x1f_fff1, which fits in `u32`.
+        let value = u32::from(gfid) * Self::DOORBELL_STRIDE + Self::DOORBELL_VECTOR;
+        bar0.write_reg(Self::zeroed().with_handle(value));
+        let _ = bar0.read(NV_VIRTUAL_FUNCTION_PRIV_DOORBELL);
+    }
+}
+
 // PGC6 register space.
 //
 // `GC6` is a GPU low-power state where VRAM is in self-refresh and the GPU is powered down (except
diff --git a/drivers/gpu/nova-core/vgpu.rs b/drivers/gpu/nova-core/vgpu.rs
index 73fb24f77dcf..225903244e7a 100644
--- a/drivers/gpu/nova-core/vgpu.rs
+++ b/drivers/gpu/nova-core/vgpu.rs
@@ -13,6 +13,7 @@
 };
 
 use crate::{
+    driver::Bar0,
     fsp::{
         Fsp,
         VgpuMode, //
@@ -37,6 +38,7 @@
 mod commands;
 mod fw;
 mod gsp_plugin_comm;
+mod gsp_plugin_rpc;
 mod hal;
 mod instance;
 mod vram;
@@ -137,6 +139,7 @@ struct VgpuManagerInner<'gpu> {
     #[pin]
     instances: Mutex<VgpuInstances<'gpu>>,
     dev: &'gpu device::Device<device::Bound>,
+    bar: Bar0<'gpu>,
     cmdq: &'gpu Cmdq<'gpu>,
     bar_user: &'gpu BarUser<'gpu>,
     mm: &'gpu GpuMm<'gpu>,
@@ -150,8 +153,10 @@ struct VgpuManagerInner<'gpu> {
 
 impl<'gpu> VgpuManager<'gpu> {
     /// Retains runtime parameters from a completed vGPU-enabled GSP boot.
+    #[expect(clippy::too_many_arguments)]
     pub(crate) fn new(
         dev: &'gpu device::Device<device::Bound>,
+        bar: Bar0<'gpu>,
         cmdq: &'gpu Cmdq<'gpu>,
         bar_user: &'gpu BarUser<'gpu>,
         mm: &'gpu GpuMm<'gpu>,
@@ -165,6 +170,7 @@ pub(crate) fn new(
             inner <- pin_init!(VgpuManagerInner {
                 instances <- new_mutex!(VgpuInstances::new(), "nova-core::vgpu-instances"),
                 dev,
+                bar,
                 cmdq,
                 bar_user,
                 mm,
diff --git a/drivers/gpu/nova-core/vgpu/fw.rs b/drivers/gpu/nova-core/vgpu/fw.rs
index 84a89c32a77b..76bd2b7e4e52 100644
--- a/drivers/gpu/nova-core/vgpu/fw.rs
+++ b/drivers/gpu/nova-core/vgpu/fw.rs
@@ -12,6 +12,8 @@
 // Alias to avoid repeating the version number with every use.
 use r000_00 as bindings;
 
+pub(super) use commands::RpcMessage;
+
 pub(super) use bindings::{
     GSP_PLUGIN_BOOTLOADED,
     VGPU_CPU_GSP_COMMUNICATION_BUFF_TOTAL_SIZE,
@@ -28,3 +30,14 @@
     VGPU_CPU_GSP_RESPONSE_BUFF_REGION_SIZE,
     VGPU_CPU_GSP_VGPU_TASK_LOG_BUFF_REGION_SIZE, //
 };
+
+/// State observed in the response buffer for an expected RPC sequence.
+pub(super) enum RpcResponse {
+    Pending {
+        /// Last sequence completed by firmware.
+        sequence: u32,
+    },
+    Complete {
+        status: u32,
+    },
+}
diff --git a/drivers/gpu/nova-core/vgpu/fw/commands.rs b/drivers/gpu/nova-core/vgpu/fw/commands.rs
index 464dbb874530..d8aab1419696 100644
--- a/drivers/gpu/nova-core/vgpu/fw/commands.rs
+++ b/drivers/gpu/nova-core/vgpu/fw/commands.rs
@@ -31,6 +31,16 @@
     vgpu::Dbdf, //
 };
 
+use super::bindings;
+
+/// Message types supported by the nova-core plugin RPC channel.
+#[expect(dead_code)]
+#[derive(Clone, Copy)]
+#[repr(u32)]
+pub(crate) enum RpcMessage {
+    VersionNegotiation = bindings::MESSAGE_NV_VGPU_CPU_RPC_MSG_VERSION_NEGOTIATION,
+}
+
 #[derive(Clone, Copy)]
 struct SwizzId(u32);
 
diff --git a/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs b/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs
index aa71245d8a46..cd6088be292d 100644
--- a/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs
+++ b/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs
@@ -30,7 +30,9 @@
 use super::fw::{
     self,
     RawControlRegion,
-    RawResponseRegion, //
+    RawResponseRegion,
+    RpcMessage,
+    RpcResponse, //
 };
 
 /// Layout of the plugin communication region, located at the start of the management heap.
@@ -186,7 +188,6 @@ pub(super) fn is_plugin_ready(&self) -> Result<bool> {
     }
 
     /// Initialize the shared control and response buffers for plugin RPC.
-    #[expect(dead_code)]
     pub(super) fn initialize(&self) -> Result {
         let comm = self.view()?;
         let control = io_project!(comm, .control.__bindgen_anon_1);
@@ -237,6 +238,41 @@ pub(super) fn initialize(&self) -> Result {
         Ok(())
     }
 
+    /// Copy and publish one RPC request to firmware.
+    pub(super) fn submit(&self, message: RpcMessage, sequence: u32, data: &[u8]) -> Result {
+        let comm = self.view()?;
+        let control = io_project!(comm, .control.__bindgen_anon_1);
+        let buffer = io_project!(comm, .message);
+
+        if data.len() > buffer.size() {
+            return Err(E2BIG);
+        }
+        io_project!(buffer, [try: ..data.len()]).copy_from_slice(data);
+
+        // CAST: `RpcMessage` has a `u32` representation.
+        io_write!(control, .message_type, message as u32);
+        io_write!(control, .message_seq_num, sequence);
+
+        // Complete the posted BAR1 writes before ringing the BAR0 doorbell.
+        let _ = io_read!(control, .message_seq_num);
+
+        Ok(())
+    }
+
+    /// Read firmware's response for an expected RPC sequence.
+    pub(super) fn response(&self, expected_sequence: u32) -> Result<RpcResponse> {
+        let response = io_project!(self.view()?, .response.__bindgen_anon_1);
+
+        let sequence = io_read!(response, .message_seq_num_processed);
+        if sequence != expected_sequence {
+            return Ok(RpcResponse::Pending { sequence });
+        }
+
+        Ok(RpcResponse::Complete {
+            status: io_read!(response, .result_code),
+        })
+    }
+
     /// Invalidate the PTEs and release the communication mapping.
     ///
     /// Failed unmaps retain their resources and original error without retrying the operation.
diff --git a/drivers/gpu/nova-core/vgpu/gsp_plugin_rpc.rs b/drivers/gpu/nova-core/vgpu/gsp_plugin_rpc.rs
new file mode 100644
index 000000000000..13e18bf77f9a
--- /dev/null
+++ b/drivers/gpu/nova-core/vgpu/gsp_plugin_rpc.rs
@@ -0,0 +1,164 @@
+// SPDX-License-Identifier: GPL-2.0
+// SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
+
+//! GSP plugin RPC.
+//!
+//! ```text
+//! Host (PluginRpc)       Shared RPC buffer (VRAM)       GSP plugin
+//!       |                           |                       |
+//!       |-- BAR1: payload --------->| Message               |
+//!       |-- BAR1: type, sequence -->| Control               |
+//!       |                           |                       |
+//!       |-- BAR0: VF doorbell ----------------------------->|
+//!       |                           |<-- read request ------|
+//!       |                           |                       | process RPC
+//!       |                           |<-- completion --------|
+//!       |-- poll processed seq ---->| Response              |
+//!       |<-- matching seq, status --|                       |
+//! ```
+
+use kernel::{
+    device,
+    io::poll::read_poll_timeout,
+    prelude::*,
+    time::{
+        Delta,
+        Instant,
+        Monotonic, //
+    },
+};
+
+use crate::{
+    driver::Bar0,
+    regs::NV_VIRTUAL_FUNCTION_PRIV_DOORBELL, //
+};
+
+use super::{
+    fw::{
+        RpcMessage,
+        RpcResponse, //
+    },
+    gsp_plugin_comm::CommBufferRegion,
+    instance::Gfid, //
+};
+
+/// BAR1-backed channel used to communicate with one GSP plugin.
+pub(super) struct PluginRpc<'pool, 'gpu> {
+    comm: CommBufferRegion<'pool, 'gpu>,
+    bar0: Bar0<'gpu>,
+    gfid: Gfid,
+    message_sequence: u32,
+}
+
+impl<'pool, 'gpu> PluginRpc<'pool, 'gpu> {
+    pub(super) fn new(comm: CommBufferRegion<'pool, 'gpu>, bar0: Bar0<'gpu>, gfid: Gfid) -> Self {
+        Self {
+            comm,
+            bar0,
+            gfid,
+            message_sequence: 0,
+        }
+    }
+
+    pub(super) fn comm(&self) -> &CommBufferRegion<'pool, 'gpu> {
+        &self.comm
+    }
+
+    /// Initialize the control and response buffers for the first RPC.
+    #[expect(dead_code)]
+    pub(super) fn init_rpc(&mut self) -> Result {
+        self.comm.initialize()?;
+        self.message_sequence = 0;
+        Ok(())
+    }
+
+    fn next_sequence(&self) -> u32 {
+        let sequence = self.message_sequence.wrapping_add(1);
+        if sequence == 0 {
+            1
+        } else {
+            sequence
+        }
+    }
+
+    /// Write one RPC message, ring the VF doorbell, and wait for its response.
+    #[expect(dead_code)]
+    pub(super) fn rpc_call(
+        &mut self,
+        dev: &device::Device,
+        message_type: RpcMessage,
+        data: &[u8],
+    ) -> Result {
+        let sequence = self.next_sequence();
+        self.comm.submit(message_type, sequence, data)?;
+        self.message_sequence = sequence;
+
+        dev_dbg!(
+            dev,
+            "vGPU RPC: gfid={} type={} bytes={} sequence={}\n",
+            self.gfid.get(),
+            // CAST: `RpcMessage` has a `u32` representation.
+            message_type as u32,
+            data.len(),
+            sequence,
+        );
+
+        NV_VIRTUAL_FUNCTION_PRIV_DOORBELL::ring_gsp_plugin(self.bar0, self.gfid.get());
+        self.wait_response(dev, sequence)
+    }
+
+    fn wait_response(&self, dev: &device::Device, expected_sequence: u32) -> Result {
+        let start = Instant::<Monotonic>::now();
+        let mut last_sequence = None;
+
+        let response = read_poll_timeout(
+            || self.comm.response(expected_sequence),
+            |response| match *response {
+                RpcResponse::Complete { .. } => true,
+                RpcResponse::Pending { sequence } => {
+                    last_sequence = Some(sequence);
+                    false
+                }
+            },
+            Delta::from_millis(1),
+            Delta::from_secs(120),
+        )
+        .inspect_err(|error| {
+            if let Some(sequence) = last_sequence.filter(|_| *error == ETIMEDOUT) {
+                dev_dbg!(
+                    dev,
+                    "vGPU RPC: sequence {} timed out; last response was {}\n",
+                    expected_sequence,
+                    sequence,
+                );
+            }
+        })?;
+
+        let RpcResponse::Complete { status } = response else {
+            unreachable!();
+        };
+
+        if status != 0 {
+            dev_dbg!(
+                dev,
+                "vGPU RPC: sequence {} failed with status {}\n",
+                expected_sequence,
+                status,
+            );
+            return Err(EIO);
+        }
+
+        dev_dbg!(
+            dev,
+            "vGPU RPC: sequence {} completed after {:?}\n",
+            expected_sequence,
+            start.elapsed(),
+        );
+        Ok(())
+    }
+
+    /// Release the BAR1 mapping.
+    pub(super) fn unmap(&mut self) -> Result {
+        self.comm.unmap()
+    }
+}
diff --git a/drivers/gpu/nova-core/vgpu/instance.rs b/drivers/gpu/nova-core/vgpu/instance.rs
index d35cd189698f..f360e8329833 100644
--- a/drivers/gpu/nova-core/vgpu/instance.rs
+++ b/drivers/gpu/nova-core/vgpu/instance.rs
@@ -43,6 +43,7 @@
         VgpuProperties, //
     },
     gsp_plugin_comm::CommBufferRegion,
+    gsp_plugin_rpc::PluginRpc,
     vram::{
         VgpuVramLayout,
         VgpuVramSlot,
@@ -147,7 +148,7 @@ struct VgpuInstance<'block, 'res> {
     vgpu_type: VgpuType,
     vm_pid: u32,
     num_plugin_channels: u32,
-    comm: CommBufferRegion<'block, 'res>,
+    plugin_rpc: PluginRpc<'block, 'res>,
     // Unmap the communication region before returning its slot and channel IDs.
     vram_slot: VgpuVramSlot<'block>,
     chids: ChannelIdReservation<'res>,
@@ -176,7 +177,7 @@ fn teardown(&mut self, vgpu: &VgpuManagerInner<'res>) -> Result {
                 send_cleanup(vgpu.dev, vgpu.cmdq, self.gfid)?;
                 self.needs_teardown = false;
             }
-            self.comm.unmap()
+            self.plugin_rpc.unmap()
         })();
         if let Err(error) = result {
             self.failure = Some(error);
@@ -193,7 +194,7 @@ fn bootload(
     ) -> Result {
         let fb = &self.vram_slot.fbmem;
         let mgmt = &self.vram_slot.mgmt_heap;
-        let logs = self.comm.plugin_logs()?;
+        let logs = self.plugin_rpc.comm().plugin_logs()?;
 
         let payload = encode_vgpu_bootload(BootloadInfo {
             dbdf: self.dbdf,
@@ -221,12 +222,12 @@ fn bootload(
             payload.len() * size_of::<u64>(),
         );
 
-        self.comm.clear_plugin_ready()?;
+        self.plugin_rpc.comm().clear_plugin_ready()?;
         let result = send_bootload(dev, cmdq, &payload);
         self.needs_teardown = !matches!(&result, Err(BootloadError::NotOwned(_)));
         result.map_err(BootloadError::into_error)?;
 
-        wait_plugin_ready(dev, &self.comm)?;
+        wait_plugin_ready(dev, self.plugin_rpc.comm())?;
 
         dev_dbg!(dev, "bootload: gfid={} plugin ready\n", self.gfid.get());
         Ok(())
@@ -411,7 +412,7 @@ fn allocate_instance(
             vgpu_type,
             vm_pid,
             num_plugin_channels: PLUGIN_CHANNELS_PER_ENGINE,
-            comm,
+            plugin_rpc: PluginRpc::new(comm, vgpu.bar, gfid),
             vram_slot,
             chids,
             needs_teardown: false,
