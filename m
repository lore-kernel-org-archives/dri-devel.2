Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC9BB606A68B
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:03:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rcpFHP9J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 115F010F54E;
	Mon,  7 Dec 2026 18:03:54 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010063.outbound.protection.outlook.com [52.101.61.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A4B810F555
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:03:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gqE2iNgL7ZPYiTnyjYZ9WQjefnYjJbLCmbcouq4LT9dxe6+d/H5XdJOlLoR618aS6mTNvSp6GGWOkZC1oNIotU0Xbl1xOT06xyOaq7OD0j3U3mG9DcVKEN4mHWN0thJ0hLOCYv6MpaV9BNj1dt11YxU5SDCysc9kz5VhCx0q/4KTmWTFVOWIMpLte1t4rXI4AqO97EtMBFYyqt/i9wYEv4x5P6LOnOhNLJsQtHriT2offX/4KuDai2IyBFmS3DAZfGFwkizZ7aicQHRIdMXKkB/Ntv6AMSyMTY4e6oAjUc5NE7l9xd5u4xkiVrck3OhO5xL8G7E1n5NrGhfnyq5F/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZJGbYLOLIL0PQDYgTdGFFg3RpLzlRBlGZehKPHMf8S4=;
 b=Hc6aVaT07dXFGOBaUb5mB8SRQtt+XOFApuKPsdOXI/sGLxRJUzz4Ug4dOC37jqq/yS94PUrGHv9Cr7KgfZpXd5xmrF3w9fbxxCmufjF0gFsSQDDJGxOdzUywSu0Bn4RzrBKXExXcaOdhCvRO0J3YqYXQz+ypS7VbrLLj3OTtrLvIwaBzj3HvjNa3vlFyxQmhDfdhQBzBPFRkPCVDpKraX3stLzvVP2m0vKP50ulwHtAk6oxsY7dHA2+TRgf9FxUPPNa5s/UTwjDL4PLpPy7KRIv4IrEnl99jmZjcRWoE44NIF+/grSXr3X6nNO7ZbI2aUT6tGFnDVKsJo3pBM93daA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZJGbYLOLIL0PQDYgTdGFFg3RpLzlRBlGZehKPHMf8S4=;
 b=rcpFHP9JIJ9+Iv5sEv873YkC5bCXj1rLGvNqWiiMF9G+9q7YjdzhullJ7+Ox3mRhnUUDSHF0I3vx9k4YtwE5dySWUoEGXwoP5tPZ9ar3dukqSiIUejAHacLFnl6QxGRFhDz//LrgZV1Qb/F31e5KLYe0UAUq1OFf2u+mzSwdAEWL6sMD0SV11j/nXE7qSE1vq/gxcZY6oT942chWBOkohE7Wmky1pB2lY7apg+XcpIF6ICZIMA+cVd760kiYTyP/PTGCzkluyQ9GuUOnpB47SueKIRezO/iHfpva7Dxz2yUN8iSWFbXLEtOqL3CZTvEgi4qmrnvEdQZSUQglfx+MRw==
Received: from SJ0PR05CA0082.namprd05.prod.outlook.com (2603:10b6:a03:332::27)
 by LV0PR12MB657608.namprd12.prod.outlook.com (2603:10b6:408:609::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:03:40 +0000
Received: from SJ5PEPF000001EF.namprd05.prod.outlook.com
 (2603:10b6:a03:332:cafe::a1) by SJ0PR05CA0082.outlook.office365.com
 (2603:10b6:a03:332::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.4 via Frontend Transport; Mon, 7
 Dec 2026 18:03:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ5PEPF000001EF.mail.protection.outlook.com (10.167.242.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 18:03:40 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:03:11 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:02:57 -0800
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
Subject: [PATCH v7 06/34] gpu: nova-core: vgpu: initialize runtime parameters
 after GSP boot
Date: Mon, 7 Dec 2026 23:30:45 +0530
Message-ID: <e74008f0d4e2bbec594e5a55f0fc5c93face69d4.1796642647.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EF:EE_|LV0PR12MB657608:EE_
X-MS-Office365-Filtering-Correlation-Id: 8cabc1f8-6f7f-4902-d138-08df548c6cbf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|376014|7416014|23010399003|18002099003|22082099003|10067099003|261102123227099003|56012099006|261026140227099003|261022075727099003|261022105027099003|261028144727099003|261009223027099003|261021121427099003|261021123027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: j9qjv4DKTwzSH5Xu4LJDMvZJ9yI+eapIC/7d3LxvifM30sE6axjNRdkBV0ptC/Qf6Xqe6PYR2IfL707EB1o71u3WurER3K9jLLxv4hRCx5KPbOI7w1HpB787y59ixZXPjnQkBpKvKcECWXKdC3BlRddMexVyZ0CtgEw3otn7D3ki9MWX00f2d4tB/MMm2P7sCwI9/vXXKSMzunP9KSkD/USHlUKuB9BMA5nRB79zFq6F3eq5VAhqn2+vCWJlJOLds4YyDhxLOTg4q7KmdWVC+rBDlLpoV/ich1SX9rjTgBgp2sCxbs9cn0mfg8jv10cI6XlAShbwxV0EY3u79d+MgR1FyScfwsvawfViiSuPs9z/r2ZRm6Hy0xSTJD/3JuPATnfk4X1XTIDmdfBarEKgmqS5xgZSjqXZ7q0fBP3UK8CfC6fKd/0Ow7gtBDI9wxrfFv4T2sbYDXfNy+UiKcRNZF1SSLaRW1LRB5BEILqoe8w8RKsCptNHndIynd6CVfFWHHagpVVbfoQOU8eI3Pb4udBw0l3WaQqtzHyL7Wz6bdPuFRLDTli/SS10jHSupLOCTjLHHQgWNinHkfJ3z2l2yMmWBX5VKrupWlbsUsBfjZ9L4sk8KrNyqWIEa8oq0Frh/XNZpb+FTgNZSQfdwu8Nh+UT7MHUWEDeHFdDLuxi5mMAv7VPTnIPu9db0BpmpPVSlQSrH+rVXCIso0Pkl3IK3g==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(7416014)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261009223027099003)(261021121427099003)(261021123027099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: xgYUU7CLdjQfrlgE3wjxhy86Xyjj9fFnYZ2f9DivwJpoevCGAZyEnxrGY3p+RpUMcNrjPI0yV1sOFd2UORObqhgMTwEUeNI3cp18V2Jy3vHGHrA/MnoN1ixMRvmYsrRpL6Mqsjpra4QPKNzKuE3uk1nqNLoYNTy5Z5lz1fKt3/2J8ug+5CYWgnDK2//6COebIL6S0kXRmJTtcaHh+OI2sbHTFhtPBOkGWyURiZWjMSGeEjeoQH7lGfQVBkKKo+/bzx2sGOxju0K2epA+hx0vvjWg+3x74PhVXxa/pNGTs+HrgY6yR7o/hhZ4W74ju1FV0xE+g2qsx14L7qVFbhw098WXfi9iDPXPdnTQ4Lety5EYybhu6rGx4VWkm5PTFCqXxgZ6kU7iVwlUwcwTN0M9wQ8tx+XTeBmB66k5F56tolC8CoLQG4uiaA7sSsXQ5Zij
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:03:40.6327 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8cabc1f8-6f7f-4902-d138-08df548c6cbf
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EF.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB657608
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

The vGPU manager needs the VMMU segment size and FIFO engine topology
returned by a successful GSP boot to divide instance resources.

Construct VgpuManager only for a vGPU-enabled boot. Retain the GPU-owned
channel pool, the ordered host-driven engine
list and the VMMU segment size. Expose the existing decoded VMMU value
from GspStaticInfo at its first consumer, preserving zero when firmware
omits the key.

Keep the runtime values in the manager for its instance module, and drop
the manager before the pool and memory resources it borrows.

Cc: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/gpu.rs              | 23 ++++++++++++--
 drivers/gpu/nova-core/gsp/commands.rs     |  5 +--
 drivers/gpu/nova-core/gsp/commands/gmc.rs |  1 +
 drivers/gpu/nova-core/gsp/fw/commands.rs  |  2 +-
 drivers/gpu/nova-core/vgpu.rs             | 37 ++++++++++++++++++++++-
 5 files changed, 62 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/nova-core/gpu.rs b/drivers/gpu/nova-core/gpu.rs
index 4dd843dae01d..ae16b0eb424b 100644
--- a/drivers/gpu/nova-core/gpu.rs
+++ b/drivers/gpu/nova-core/gpu.rs
@@ -57,11 +57,14 @@
         Timer,
         TimerState, //
     },
-    vgpu::VgpuState,
+    vgpu::{
+        VgpuManager,
+        VgpuState, //
+    },
 };
 
 #[cfg_attr(not(CONFIG_KUNIT = "y"), expect(dead_code))]
-mod channel;
+pub(crate) mod channel;
 mod hal;
 mod regs;
 
@@ -388,6 +391,8 @@ unsafe fn new(
 #[pin_data]
 pub(crate) struct Gpu<'gpu> {
     pub(crate) spec: Spec,
+    #[uses('gsp_resources)]
+    vgpu: Option<VgpuManager<'chid_pool>>,
     /// GSP event interrupt registration, and the enable of its subtree.
     ///
     /// Must be kept declared *before* `gsp_resources`, so that the handler is unregistered, and
@@ -596,6 +601,20 @@ pub(crate) fn new<'a>(
                     bar1,
                 )
             },
+
+            vgpu: {
+                let info = &gsp_resources.get_ref().boot_result.static_info;
+                match gsp_resources.vgpu_state {
+                    VgpuState::Disabled => None,
+                    VgpuState::Enabled { .. } => Some(VgpuManager::new(
+                        chid_pool.get_ref(),
+                        info.fifo_engine_list(),
+                        info.vmmu_segment_size,
+                        cv!(TOTAL_CHANNELS.get()),
+                    )),
+                }
+            },
+
         })
     }
 
diff --git a/drivers/gpu/nova-core/gsp/commands.rs b/drivers/gpu/nova-core/gsp/commands.rs
index 64ccb50b0cc0..1789077de439 100644
--- a/drivers/gpu/nova-core/gsp/commands.rs
+++ b/drivers/gpu/nova-core/gsp/commands.rs
@@ -11,7 +11,7 @@
 
 use kernel::prelude::*;
 
-use super::fw::commands::FifoEngineList;
+pub(crate) use super::fw::commands::FifoEngineList;
 
 /// The static GPU configuration, which GSP-RM reports in reply to [`GspInit`](gmc::GspInit).
 pub struct GspStaticInfo {
@@ -25,6 +25,8 @@ pub struct GspStaticInfo {
     pub(crate) usable_fb_regions: KVec<Range<u64>>,
     /// Exclusive end of the FB physical address space.
     pub(crate) total_fb_end: u64,
+    /// VMMU segment size in bytes, or zero if GSP-RM omitted it.
+    pub(crate) vmmu_segment_size: u64,
     /// Host-driven engines in firmware FIFO order.
     fifo_engine_list: FifoEngineList,
 }
@@ -68,7 +70,6 @@ pub fn gpu_short_name(&self) -> Result<&str, GpuNameError> {
     }
 
     /// Returns the host-driven engines in their firmware FIFO order.
-    #[expect(dead_code)]
     pub(crate) fn fifo_engine_list(&self) -> &FifoEngineList {
         &self.fifo_engine_list
     }
diff --git a/drivers/gpu/nova-core/gsp/commands/gmc.rs b/drivers/gpu/nova-core/gsp/commands/gmc.rs
index 83020dc4c2cb..1382052a07e6 100644
--- a/drivers/gpu/nova-core/gsp/commands/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/commands/gmc.rs
@@ -185,6 +185,7 @@ fn read(payload: &mut SBufferIter<core::array::IntoIter<&[u8], 2>>) -> Result<Se
             usable_fb_regions,
             total_fb_end: reply.total_fb_end().ok_or(EINVAL)?,
             fifo_engine_list: reply.fifo_engine_list()?,
+            vmmu_segment_size: reply.vmmu_segment_size,
         })
     }
 }
diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index d67a79869eef..320caee75213 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -390,7 +390,7 @@ pub(crate) struct GspInitResponse {
     gpu_gid: ArrayVec<u8, { GspStaticInfo::GID_LEN }>,
     fb_regions: KVVec<FbRegion>,
     bar1_pde_base: u64,
-    vmmu_segment_size: u64,
+    pub(crate) vmmu_segment_size: u64,
     fifo_engine_count: FifoEngineCount,
     fifo_engine_gmc_ids: [u32; MAX_FIFO_ENGINES],
     fifo_engine_flags: [u32; MAX_FIFO_ENGINES],
diff --git a/drivers/gpu/nova-core/vgpu.rs b/drivers/gpu/nova-core/vgpu.rs
index 344ad2311466..c445a6ae4cf1 100644
--- a/drivers/gpu/nova-core/vgpu.rs
+++ b/drivers/gpu/nova-core/vgpu.rs
@@ -14,7 +14,11 @@
         Fsp,
         VgpuMode, //
     },
-    gpu::Chipset, //
+    gpu::{
+        channel::ChannelIdPool,
+        Chipset, //
+    },
+    gsp::commands::FifoEngineList, //
 };
 
 mod hal;
@@ -81,3 +85,34 @@ fn detect_state(
         }
     }
 }
+
+/// Runtime resources for an enabled vGPU boot.
+pub(crate) struct VgpuManager<'gpu> {
+    #[expect(dead_code)]
+    chid_pool: &'gpu ChannelIdPool,
+    /// VMMU segment size in bytes, or zero if GSP-RM omitted it.
+    #[expect(dead_code)]
+    vmmu_segment_size: u64,
+    #[expect(dead_code)]
+    total_channels: u32,
+    #[expect(dead_code)]
+    /// Host-driven engine IDs owned by the GSP static configuration.
+    fifo_engine_list: &'gpu FifoEngineList,
+}
+
+impl<'gpu> VgpuManager<'gpu> {
+    /// Retains runtime parameters from a completed vGPU-enabled GSP boot.
+    pub(crate) fn new(
+        chid_pool: &'gpu ChannelIdPool,
+        fifo_engine_list: &'gpu FifoEngineList,
+        vmmu_segment_size: u64,
+        total_channels: u32,
+    ) -> Self {
+        Self {
+            chid_pool,
+            vmmu_segment_size,
+            total_channels,
+            fifo_engine_list,
+        }
+    }
+}
