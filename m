Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECC4E606A695
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:47:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hKpLG5lK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4B4E710F042;
	Thu, 17 Dec 2026 18:47:42 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010045.outbound.protection.outlook.com
 [40.93.198.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5050310F040
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:47:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZSeMOgRNKITo/dVh4WisjYAFFM77Ol5B2vUL8zCEolNf4XYUyCwjrWh2WSXdPP6gaP6U69W2OfrOKh1QZXmoM3ZfRKYCGYAdusn1v5q0wSDtLQH2yuo+gotgXkBJ36LFhyaqLGrcwSaxAUTJEH6rnfMD7pNwM6FG2UguO+JaFmApGoRerTjLkDumkAX0hKr8K+ML/Si3Zcsm5vXpLi/p75eLZDhkhNcTUhAA6CF75j1GYMR0eZiYWIKiIxC7/lF18zz2tPdqKR+tpmskdrzCp63TP2BKAR1RMe1aDejXUtdbj6G11KmFBvL7Elk0OhOMRIBcVpGJOrN/sj/Nlwh1BQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8VwUQgwlMcf+P3kqcljlBNBDlTj+p8H3kLRwYZ+0pv8=;
 b=OFbVCH19gGKiqKOdBrbkEfMDJiBDsbMaiM9QOukJvjgOfBAVhn26SOUfFvcMoC3XZ51xttgrJQNIOxHy1EymgTeM/jFAbxLcHrooKOiPcM+Kg2SyoTWKooyHCIK6VxcxCb6ukYPX1XkHkJ/k2QLPOfVUpEDffOHCsy7dN+N9zKNIBFUUOaiqPGhsq2t7Z47ikD3/Q3CNkvDAXNCxvHmk0yz/y9ear3RhgRdJoLWk/fR4+0mx3b2wkuBr2a72jwDdw0ebAk/UAdAcPZt8sfRK3vJh1pyxOOOpWgHGZxO3+YVLbmZZCZVrYxEDwogjsLSsU0sA5rLKFupsfxqnJcp5zQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8VwUQgwlMcf+P3kqcljlBNBDlTj+p8H3kLRwYZ+0pv8=;
 b=hKpLG5lKHjmLeUVCZKOQwbWZ8akX0e9IATGyyPw8aUYaRPmZn6Ntpsz8qxYxN+tzrUvADGcxs0hOS0krTbvzEWWCFl0TAlTWVtpGnls0Sd7RYXmbOnRphOj0OwDfOc2SMQhiu9LvNSW06sD8iN1nCjE9OgTYs560xWOrn0xSv5SZc8aicymVHQU65OS83DGgJHqksaw4fjuar4D/L7I2bkZ984mdINHXZ4jsAv8q5QyKHkcYg9VQo9LuI3F/XaFLX1om9qbU3Ot7rYoQ2A+u1jB010aJ+kHdiN8TmiATzb0lDjRzHoW89sE3T2ohFpvxjPH8N92JH6d5GdJoMANXCw==
Received: from BYAPR06CA0023.namprd06.prod.outlook.com (2603:10b6:a03:14b::45)
 by IA0PR12MB8647.namprd12.prod.outlook.com (2603:10b6:208:480::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 18:47:16 +0000
Received: from SJ1PEPF000037B5.namprd05.prod.outlook.com
 (2603:10b6:a03:14b:cafe::7) by BYAPR06CA0023.outlook.office365.com
 (2603:10b6:a03:14b::45) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Thu, 17
 Dec 2026 18:47:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 SJ1PEPF000037B5.mail.protection.outlook.com (10.167.244.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 18:47:14 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 10:46:45 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 10:46:31 -0800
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
Subject: [PATCH v8 05/32] gpu: nova-core: vgpu: initialize runtime parameters
 after GSP boot
Date: Fri, 18 Dec 2026 00:14:13 +0530
Message-ID: <abdb7c58de7e5d33a6bada0d68bcf1beabac185c.1797530386.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B5:EE_|IA0PR12MB8647:EE_
X-MS-Office365-Filtering-Correlation-Id: f0075431-da58-43ce-a0f5-08df5c6e2b20
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|1800799024|36860700016|23010399003|82310400026|22082099003|18002099003|261026140227099003|10067099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261028144727099003|261022075727099003|261022105027099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: R00eeCPGpyI56iAwVSOPDnHaO+llK/wWS/CQ5oVAiEwHE8DP0VyFtiZjx2FxWpP3qlgvYkxqguavbPMNWsgx72zj7l+UvoXTprJCXt/d6e4OUjCeos9ORm0z11m82/XMaZ1gciGZC/iSLDE24wd88vMgSwYilTg0TZB2e5WXKSOT3NcROvh4wLHWYT84HiufVnckrM9zwPg1D3OEAMi/Lhgp11DOhJncEdP3myAgcmhV389ZkzFppfRtOZAKfyRAPqneVYgH5Xd86ZVZh5VTqnVtB93MyIgwpmwPyOaXpRpFKX/JglUGVZGgm5IcfFG9HAwN3ITdeVXuEaSQN9Frw35tUg3Z/KhUajAK+Ao6yf9U6gGUDRt2IrDNYvEYu1JyUq9xy30CjP6MBtbJXgFQX4Vpnw+clPos2cTh5mANDatT4l52Q3nD7RAVgGb04WTASEWBhwQ94QDehucRHDbxokW0AjMDK7DJpODSGnGO40TmRYrmDcQbxq9qpvE/yrqxAqGkSB4b6cxyB0Mn96Ctn2xP7G6IcGROl6Z20fC+MDYbwuNvm6oo5h7KRHlPVXKFifdexRSheWUDHH7kpkSR9Y6Ol14cr9eVwZSwBbHmPiu287ym+fPKtHrOjo61M9Ih4mvC4jsykGGqV6b7JLDVX22bZI6g+BOssyS6M7R0uqbhN3ZlPXZKAbZ98IgXbx8a/byGXAQR2Af53yhLtCOdUw==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(18002099003)(261026140227099003)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261028144727099003)(261022075727099003)(261022105027099003)(6133799003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 9igxEkn8NrCzCgHsMlf6sQpjXH71iMkUe3PIcbsaVu4a7Zxqoy7InKNxqqmXykBNwkrtoM4AOuVIzHVIeJ1n9u2HyEQ9GixhyJp5kBpHVeXwU8QiFOjUDVjsTwes5KRllD47+YUny4t9mh0/MjNRdYYQJKA6emOZINYa979OfIpVSxlVduFFnOQO29wte4BbaH80o51fWX9kvDK+aKwhWbNwL/aievhHJgMBLRqc5Q1PodQPlJYOZ+jNNANJPsD3KoSXgHzFOPKDpFSbaY/t9+o3ST4GOKAattiTkL+PauuBMQWZUsoqXG/WX4TuTCGnPlJBNx6w0hcBSWsuYAWAiRZzI9Xq/Xt1hgfPmRixX/qiip0vKJdcD1J54pfwcCxY7rk5ldqK9mnZQAB19ajvX5ZuALU4ogF31UgRlRcBcBpjqUuMKri3HJAFiVj9ULWK
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:47:14.9318 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f0075431-da58-43ce-a0f5-08df5c6e2b20
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B5.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8647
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

The vGPU manager needs the VMMU segment size and FIFO engine topology
returned by a successful GSP boot to divide instance resources.

Construct VgpuManager only for a vGPU-enabled boot. Retain the GPU-owned
channel pool, the ordered host-driven engine list and the VMMU segment
size. Expose the existing decoded VMMU value from GspStaticInfo at its
first consumer, preserving zero when firmware omits the key.

Keep the runtime values in the manager for its instance module, and drop
the manager before the channel ID pool and the GSP resources that own
the FIFO engine list.

Cc: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/gpu.rs              | 23 ++++++++++++--
 drivers/gpu/nova-core/gsp/commands.rs     |  5 +--
 drivers/gpu/nova-core/gsp/commands/gmc.rs |  1 +
 drivers/gpu/nova-core/gsp/fw/commands.rs  |  5 +++
 drivers/gpu/nova-core/vgpu.rs             | 37 ++++++++++++++++++++++-
 5 files changed, 66 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/nova-core/gpu.rs b/drivers/gpu/nova-core/gpu.rs
index be409c43a81c..020b1f96fcfe 100644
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
 
@@ -389,6 +392,8 @@ unsafe fn new(
 #[pin_data]
 pub(crate) struct Gpu<'gpu> {
     pub(crate) spec: Spec,
+    #[uses('chid_pool)]
+    vgpu: Option<VgpuManager<'gsp_resources>>,
     /// GSP event interrupt registration, and the enable of its subtree.
     ///
     /// Must be kept declared *before* `gsp_resources`, so that the handler is unregistered, and
@@ -600,6 +605,20 @@ pub(crate) fn new<'a>(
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
index ea71710c94ec..cca8722e0b4f 100644
--- a/drivers/gpu/nova-core/gsp/commands.rs
+++ b/drivers/gpu/nova-core/gsp/commands.rs
@@ -11,7 +11,7 @@
 
 use kernel::prelude::*;
 
-use super::fw::commands::FifoEngineList;
+pub(crate) use super::fw::commands::FifoEngineList;
 pub(crate) use crate::gsp::fw::commands::PowerStateLevel;
 
 /// The static GPU configuration, which GSP-RM reports in reply to [`GspInit`](gmc::GspInit).
@@ -26,6 +26,8 @@ pub struct GspStaticInfo {
     pub(crate) usable_fb_regions: KVec<Range<u64>>,
     /// Exclusive end of the FB physical address space.
     pub(crate) total_fb_end: u64,
+    /// VMMU segment size in bytes, or zero if GSP-RM omitted it.
+    pub(crate) vmmu_segment_size: u64,
     /// Host-driven engines in firmware FIFO order.
     fifo_engine_list: FifoEngineList,
 }
@@ -69,7 +71,6 @@ pub fn gpu_short_name(&self) -> Result<&str, GpuNameError> {
     }
 
     /// Returns the host-driven engines in their firmware FIFO order.
-    #[expect(dead_code)]
     pub(crate) fn fifo_engine_list(&self) -> &FifoEngineList {
         &self.fifo_engine_list
     }
diff --git a/drivers/gpu/nova-core/gsp/commands/gmc.rs b/drivers/gpu/nova-core/gsp/commands/gmc.rs
index bf790962bf55..44a51c3ef9e8 100644
--- a/drivers/gpu/nova-core/gsp/commands/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/commands/gmc.rs
@@ -160,6 +160,7 @@ fn read(payload: &mut SBufferIter<core::array::IntoIter<&[u8], 2>>) -> Result<Se
             usable_fb_regions,
             total_fb_end: reply.total_fb_end().ok_or(EINVAL)?,
             fifo_engine_list: reply.fifo_engine_list()?,
+            vmmu_segment_size: reply.vmmu_segment_size(),
         })
     }
 }
diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index 482cb14c1474..e58db7389f78 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -536,6 +536,11 @@ pub(crate) fn fifo_engine_list(&self) -> Result<FifoEngineList> {
     pub(crate) fn bar1_pde_base(&self) -> u64 {
         self.bar1_pde_base
     }
+
+    /// Returns the VMMU segment size in bytes, or zero if omitted by firmware.
+    pub(crate) fn vmmu_segment_size(&self) -> u64 {
+        self.vmmu_segment_size
+    }
 }
 
 nvkv_decode! {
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
