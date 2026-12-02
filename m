Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9B07606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=k739Gec5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 381C110FF43;
	Wed,  2 Dec 2026 08:38:45 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013004.outbound.protection.outlook.com
 [40.93.196.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E55B410FF3C
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 08:38:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TW/bwmrLrYAq33WYy7gQgrkF8FOAgvqgIce8lS2BfrfcWc1k37eyySV8glh+m4lsdpf7Ayd8V8kOUdgVmkt5Da2MykoO6Zamo2C+xZY6nPGN3kgi3U5oc0jrwAEZ7T97MCxohiyNvAEFqZ+2wGPnwzza9u8WMudlf5s2pXwN0TQkjtHDKf6ec/n2WcBp+t5MRa3MwCQHzQQSipw5W5NriOtPCGrtMT+qfICCbiDNvD2xvYXD+ZnRJRTptWpADOzOP8fEgMrc+TCLeJwGU5YE+Q/ObWg5ypYDZqxvjAmw5w3l/jjUWeQJ07hi2TRpwLJk7v0BdF13/IQ8UeVTBMvbcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iWvljfDoxiMMy/E8vWWcwZWhWZ9ybx2AHMcBegcJITI=;
 b=oq03oyIJKIFOEWGfs75yxlgLzE6VnttvswWh9EGW3oX9USgOwzoGobPacdR2wAX+y/vy0ESJuVsJHAHfg+4Z7evZfcxdKgLMVQ6zTcN38UDiH00RlZAh5nYsZBr5RmGTRuY6d1+aVubSv+k5+E4uZ7VdbqKT6VnIE2RDSyYtQZlIdjiXgSawejeZfMD05OXlKOH5tKrUi+56iaohyR3louciBx5UkrSStnlhsc62XxizBxJFBH5Nrm9g5WylkC9s5xbm/pkrbamj/FcJtlDzt26I/lqBuk0CsHZoKI5ecHDlKboWHnnp+8758/L0nMzO+mPRNWADcRt81LAUMjsawA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iWvljfDoxiMMy/E8vWWcwZWhWZ9ybx2AHMcBegcJITI=;
 b=k739Gec55ZxxFzIvHae585uyQ0x/p38LZzXYP19GwgE9IXTRY0tc5jLvcVEM4UgOHc4H3xXZLic0yHSlz3hS/+rChgqYpzispRK+52gRuTOXkl6rdorVnoVGUcqMpokyDj2E9g+eoyzADwK1z2cN27JQaamZRBAJWPwOGnjT21DI8xehankwUDio/0yne+nb630dzP38Wmm2PU+4QHYWVziSzQHoUywif1rT1MhZ26/gADvV4H/Wyyk6jCZWNUExJeTRMQAj2SVom5jb5WdZRdV4bZSuORBcs+chD3s0dQxJ2vlXfXHIDk6ExG4Ili9iSPO0XO2S5HD5U6j2fkU/Ew==
Received: from BN9PR03CA0491.namprd03.prod.outlook.com (2603:10b6:408:130::16)
 by DS0PR12MB7631.namprd12.prod.outlook.com (2603:10b6:8:11e::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 08:38:26 +0000
Received: from LV8PEPF0000005A.namprd02.prod.outlook.com
 (2603:10b6:408:130:cafe::3e) by BN9PR03CA0491.outlook.office365.com
 (2603:10b6:408:130::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 08:38:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 LV8PEPF0000005A.mail.protection.outlook.com (10.167.245.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 08:38:25 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 00:38:06 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 00:37:52 -0800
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
Subject: [PATCH v6 25/34] gpu: nova-core: vgpu: add instance boot
Date: Wed, 2 Dec 2026 13:58:49 +0530
Message-ID: <ba8df02c8a9a468955770ab332421bc263ac8d58.1796191008.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005A:EE_|DS0PR12MB7631:EE_
X-MS-Office365-Filtering-Correlation-Id: df8f41d7-b5af-4d4a-20ab-08df504fa1ef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|7416014|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261022105027099003|261021135927099003|261021121427099003|261021123027099003|11063799006|56012099006|10067099003|261009223027099003|22082099003|18002099003|3023799007;
X-Microsoft-Antispam-Message-Info: SHVyoIM4cYtldd+6s8fNnNsp1ZdxXMPevpJTUiJpYER+qP1pSBNIR5cksz8Gx3c30Xmyq1j0kp3OpHlKWnDR36lOn7RTKr99sECEOiphX9lLsMCZo/SiZG3nkGcYs67TAJxEn2zfGYCtUPFYQ1PU7zoYKH6Mue3BInc99QsxyiEu8KmREiFddljwvouosuarqyA5lCx8Ta7d6LcI6UVSG38UPdWxcIJQYDto/25zkELRV1sRCPgtbxLwH/FbCDSE3yNvRz1Z8jkxJFC4M5ahvM68i3IjhqDNxKOkoanjBsw8XjS3oByxoyOfnLAgW60S9tzUzQe0UXYiwY6XEmwHYvXGdxBeayQ5PaFF+U8IFPABjYHCAc1VkMJqm99nSq44RB85qYbhTaO/OEhqUVUanqfAX3+up3JvjSgYlBkNak8KMQ42Lky6H1Fkrk/QahY8WMGuZRySAggd4V23ZZ/ihLqGrF/KzXD7X6z6f92NNj7qyEDnP7gFIDLr7mqOGc/VsvC/ZaqdBKJvAU8hzP+UalwBDrJnBMVqfWxdG3JxuDYlAiw1N+UrNrmU0iM+9gdmySjyhgvSJng7M66vWbRlJHYvZ2wRE8Eti2JPtqiu2L3Emr5zRn38m79ljXWCewLjDc78gmW7NTvZeYKkk6KryqpNXvwQCSNvtKF+qF69/KQvShK8xRnxLRK6UjI9KWN1BnjKgdi9NBNQ+G2aIoKwUQ==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(7416014)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021135927099003)(261021121427099003)(261021123027099003)(11063799006)(56012099006)(10067099003)(261009223027099003)(22082099003)(18002099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 9TpK3boO83WbWOyinEIIwQb8unXrMeuod8nha9SsvFfJJwvWxohr13il9CVx+YYmlGKMHOv1cmT3t6SG5AhRHRY0UTrJ5OMEJoKBk8ZX9+nz0JmwucI+XEFVw0cA2rFs3Ebt6jF3Xi8oiGPj2BvyKh4QhL0ODgLhrNEeLnDlG9NZHJjaLOHKwrnVVyLwi+37d/nyXy2TXuXWW8nFwcGr1NYJiYkAchZHCj4meciEWDJa0p44YL7GIKRr1KjdOwzn9753oadDYc2+3QiYaqkZZjElJREzjehZFz+1bKn0vqbZyaaFCoI5DyVJLl5sHORD012KVLcfuZMXptaEBkdyP2U2OGT4Z+qYqy2XZTB+1prnVNLks8l0DPFBKY+bLuDpjfnc7K85znCEKw/S7t5C2o/0FQ+C+DsbAn+B982Z0i/W81oupypzj93IPO868wsm
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:38:25.7885 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: df8f41d7-b5af-4d4a-20ab-08df504fa1ef
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF0000005A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7631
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

Start an allocated instance's GSP plugin with its channel map, VRAM,
plugin heap and log regions. Clear the old ready marker before BOOTLOAD
and wait for firmware to publish a new one.

Retain the command queue and memory dependencies needed by the instance,
and map its communication buffers before boot.

Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Co-developed-by: Alok Kumar <alkumar@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gpu.rs                  |  11 +-
 drivers/gpu/nova-core/gsp/fw/commands.rs      |   1 -
 drivers/gpu/nova-core/vgpu.rs                 |  24 ++-
 drivers/gpu/nova-core/vgpu/commands.rs        |  35 ++++-
 drivers/gpu/nova-core/vgpu/fw/commands.rs     |   2 -
 drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs |  12 ++
 drivers/gpu/nova-core/vgpu/instance.rs        | 138 +++++++++++++++++-
 drivers/gpu/nova-core/vgpu/vram.rs            |   1 -
 8 files changed, 202 insertions(+), 22 deletions(-)

diff --git a/drivers/gpu/nova-core/gpu.rs b/drivers/gpu/nova-core/gpu.rs
index 40cc326b5cf2..935b31e9f047 100644
--- a/drivers/gpu/nova-core/gpu.rs
+++ b/drivers/gpu/nova-core/gpu.rs
@@ -390,8 +390,8 @@ unsafe fn new(
 #[pin_data]
 pub(crate) struct Gpu<'gpu> {
     pub(crate) spec: Spec,
-    /// Drops before the MM and BAR1 mappings needed for instance teardown.
-    #[uses('bar_user, 'chid_pool)]
+    /// Drops before the MM, BAR1 mappings and GSP needed for instance teardown.
+    #[uses('bar_user, 'gsp_resources, 'chid_pool)]
     vgpu: Option<Pin<KBox<VgpuManager<'mm>>>>,
     /// GSP event interrupt registration, and the enable of its subtree.
     ///
@@ -604,15 +604,16 @@ pub(crate) fn new<'a>(
             },
 
             vgpu: {
-                let info = &gsp_resources.boot_result.static_info;
                 match gsp_resources.vgpu_state {
                     VgpuState::Disabled => None,
                     VgpuState::Enabled { .. } => Some(KBox::pin_init(
                         VgpuManager::new(
+                            dev,
+                            &gsp_resources.get_ref().gsp.cmdq,
+                            bar_user.get_ref(),
                             mm.get_ref(),
                             chid_pool.get_ref(),
-                            &info.fifo_engine_list(),
-                            info.vmmu_segment_size,
+                            &gsp_resources.boot_result.static_info,
                             TOTAL_CHANNELS,
                         ),
                         GFP_KERNEL,
diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index 55ea78ab6cc3..77491b380f56 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -341,7 +341,6 @@ pub(crate) struct FifoEngineList {
 }
 
 impl FifoEngineList {
-    #[expect(dead_code)]
     pub(crate) fn gmc_ids(&self) -> &[u32] {
         // PANIC: The type invariant bounds `count` by the array capacity.
         &self.gmc_ids[..self.count]
diff --git a/drivers/gpu/nova-core/vgpu.rs b/drivers/gpu/nova-core/vgpu.rs
index f0aee87456aa..af257d0f8bc5 100644
--- a/drivers/gpu/nova-core/vgpu.rs
+++ b/drivers/gpu/nova-core/vgpu.rs
@@ -21,8 +21,15 @@
         channel::ChannelIdPool,
         Chipset, //
     },
-    gsp::commands::FifoEngineList, //
+    gsp::{
+        cmdq::Cmdq,
+        commands::{
+            FifoEngineList,
+            GspStaticInfo, //
+        },
+    },
     mm::{
+        bar_user::BarUser,
         SharedGpuMm, //
     }, //
 };
@@ -129,6 +136,9 @@ pub(crate) struct VgpuManager<'gpu>
 struct VgpuManagerInner<'gpu> {
     #[pin]
     instances: Mutex<VgpuInstances<'gpu>>,
+    dev: &'gpu device::Device<device::Bound>,
+    cmdq: &'gpu Cmdq<'gpu>,
+    bar_user: &'gpu BarUser<'gpu>,
     mm: &'gpu SharedGpuMm<'gpu>,
     chid_pool: &'gpu ChannelIdPool,
     /// VMMU segment size in bytes, or zero if GSP-RM omitted it.
@@ -140,16 +150,22 @@ struct VgpuManagerInner<'gpu> {
 impl<'gpu> VgpuManager<'gpu> {
     /// Retains runtime parameters from a completed vGPU-enabled GSP boot.
     pub(crate) fn new(
+        dev: &'gpu device::Device<device::Bound>,
+        cmdq: &'gpu Cmdq<'gpu>,
+        bar_user: &'gpu BarUser<'gpu>,
         mm: &'gpu SharedGpuMm<'gpu>,
         chid_pool: &'gpu ChannelIdPool,
-        fifo_engine_list: &FifoEngineList,
-        vmmu_segment_size: u64,
+        info: &GspStaticInfo,
         total_channels: u32,
     ) -> impl PinInit<Self> + use<'gpu> {
-        let fifo_engine_list = *fifo_engine_list;
+        let fifo_engine_list = info.fifo_engine_list();
+        let vmmu_segment_size = info.vmmu_segment_size;
         pin_init!(Self {
             inner <- pin_init!(VgpuManagerInner {
                 instances <- new_mutex!(VgpuInstances::new(), "nova-core::vgpu-instances"),
+                dev,
+                cmdq,
+                bar_user,
                 mm,
                 chid_pool,
                 vmmu_segment_size,
diff --git a/drivers/gpu/nova-core/vgpu/commands.rs b/drivers/gpu/nova-core/vgpu/commands.rs
index 66669948230a..b384c190a66a 100644
--- a/drivers/gpu/nova-core/vgpu/commands.rs
+++ b/drivers/gpu/nova-core/vgpu/commands.rs
@@ -10,13 +10,16 @@
 
 use kernel::{
     device,
-    prelude::*, //
+    prelude::*,
+    time::Delta,
+    transmute::AsBytes, //
 };
 
 use crate::{
     gsp::{
         cmdq::{
             gmc::{
+                CommandPayload,
                 CommandToGsp,
                 MessageFromGsp,
                 MessagePayload, //
@@ -124,3 +127,33 @@ pub(super) fn query_vgpu_properties(
         Ok(properties)
     }
 }
+
+/// The `BOOTLOAD_GSP_VGPU_PLUGIN_TASK` command, which carries NVKV-encoded parameters.
+struct BootloadPluginTask<'a>(&'a [u64]);
+
+impl CommandToGsp for BootloadPluginTask<'_> {
+    const COMMAND: GmcCommandId = GmcCommandId::BootloadGspVgpuPluginTask;
+    type Command = ();
+    type Reply = ();
+    const MAX_REPLY_SIZE: u32 = 0;
+    const COMPLETION_TIMEOUT: Delta = Delta::from_secs(10);
+    type InitError = Infallible;
+
+    fn init(&self) -> impl Init<Self::Command, Self::InitError> {
+        pin_init::init_zeroed()
+    }
+
+    fn variable_payload_len(&self) -> usize {
+        size_of_val(self.0)
+    }
+
+    fn init_variable_payload(&self, dst: &mut CommandPayload<'_>) -> Result {
+        dst.write_all(AsBytes::as_bytes(self.0))
+    }
+}
+
+/// Send BOOTLOAD and check its firmware status.
+pub(super) fn send_bootload(_dev: &device::Device, cmdq: &Cmdq<'_>, payload: &[u64]) -> Result {
+    cmdq.send_gmc_command(BootloadPluginTask(payload), |_| Ok(()))?
+        .map_err(|_| EIO)
+}
diff --git a/drivers/gpu/nova-core/vgpu/fw/commands.rs b/drivers/gpu/nova-core/vgpu/fw/commands.rs
index 286f9c1233a7..5af0790ce3cf 100644
--- a/drivers/gpu/nova-core/vgpu/fw/commands.rs
+++ b/drivers/gpu/nova-core/vgpu/fw/commands.rs
@@ -52,7 +52,6 @@ pub(crate) struct ChannelMapEntry(u64) {
 impl ChannelMapEntry {
     const KEY: KeyId = 0x1001;
 
-    #[expect(dead_code)]
     pub(crate) fn new(engine_type: u16, index: u16, chid_offset: u32) -> Self {
         Self::zeroed()
             .with_engine_type(engine_type)
@@ -125,7 +124,6 @@ pub(crate) struct BootloadInfo<'a, 'pool> {
 }
 
 /// Encodes a `VGPU_BOOTLOAD` request using the typed NVKV schema.
-#[expect(dead_code)]
 pub(crate) fn encode_vgpu_bootload(info: BootloadInfo<'_, '_>) -> Result<KVVec<u64>> {
     let request = VgpuBootloadRequest {
         dbdf: info.dbdf.into(),
diff --git a/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs b/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs
index e543555a0e94..ec435c026b64 100644
--- a/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs
+++ b/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs
@@ -10,6 +10,7 @@
         io_project,
         io_read,
         io_write,
+        Io,
         Mmio, //
     },
     num::casts::FromSafeCast,
@@ -137,6 +138,17 @@ pub(super) fn plugin_logs(&self) -> Result<PluginLogRegions<'pool>> {
         })
     }
 
+    /// Clear a previous boot marker before starting the plugin.
+    pub(super) fn clear_plugin_ready(&self) -> Result {
+        let seq_num = io_project!(self.view()?, .control.__bindgen_anon_1.message_seq_num);
+
+        seq_num.write_val(0);
+        // Complete the posted clear before firmware can publish its new marker.
+        seq_num.read_val();
+
+        Ok(())
+    }
+
     /// Return whether firmware has published the plugin boot marker.
     pub(super) fn is_plugin_ready(&self) -> Result<bool> {
         let value = io_read!(self.view()?, .control.__bindgen_anon_1.message_seq_num);
diff --git a/drivers/gpu/nova-core/vgpu/instance.rs b/drivers/gpu/nova-core/vgpu/instance.rs
index 40f32da359d5..7a3f29251c4e 100644
--- a/drivers/gpu/nova-core/vgpu/instance.rs
+++ b/drivers/gpu/nova-core/vgpu/instance.rs
@@ -7,19 +7,37 @@
 };
 
 use kernel::{
+    device,
     prelude::*,
     ptr::Alignment,
-    sizes::SizeConstants, //
+    sizes::SizeConstants,
+    time::{
+        delay::fsleep,
+        Delta,
+        Instant,
+        Monotonic, //
+    }, //
 };
 
 use crate::{
     gpu::channel::ChannelIdReservation,
+    gsp::{
+        cmdq::Cmdq,
+        commands::FifoEngineList, //
+    },
     mm::GpuMm, //
     num::FromSafeCast,
 };
 
 use super::{
-    fw::commands::VgpuProperties,
+    commands::send_bootload,
+    fw::commands::{
+        encode_vgpu_bootload,
+        BootloadInfo,
+        ChannelMapEntry,
+        VgpuProperties, //
+    },
+    gsp_plugin_comm::CommBufferRegion,
     vram::{
         VgpuVramLayout,
         VgpuVramSlot,
@@ -29,6 +47,49 @@
     VgpuManagerInner, //
 };
 
+/// Ready limit used by `vmiopd_negotiate_cpu_gsp_version()` for the same marker.
+const PLUGIN_READY_TIMEOUT: Delta = Delta::from_secs(10);
+
+/// Per-engine channel budget reserved by the full SR-IOV plugin.
+///
+/// The supported GB20x path keeps firmware's non-heavy default, which uses
+/// `PLUGIN_ALLOCATED_CHANNELS_PER_ENGINE` rather than the heavy-mode budget.
+const PLUGIN_CHANNELS_PER_ENGINE: u32 = 3;
+
+/// Build the typed channel mapping from the GSP FIFO engine list.
+fn channel_mapping(
+    fifo_engine_list: &FifoEngineList,
+    chid_offset: u32,
+) -> Result<KVVec<ChannelMapEntry>> {
+    let mut mapping = KVVec::new();
+    for &gmc_id in fifo_engine_list.gmc_ids() {
+        // CAST: The mask leaves only the low 16 bits of the GMC engine ID.
+        let engine_type = (gmc_id & u32::from(u16::MAX)) as u16;
+        // CAST: Shifting a `u32` by 16 leaves at most 16 bits.
+        let index = (gmc_id >> u16::BITS) as u16;
+        mapping.push(
+            ChannelMapEntry::new(engine_type, index, chid_offset),
+            GFP_KERNEL,
+        )?;
+    }
+    Ok(mapping)
+}
+
+fn wait_plugin_ready(dev: &device::Device, comm: &CommBufferRegion<'_, '_, '_>) -> Result {
+    let start = Instant::<Monotonic>::now();
+
+    loop {
+        if comm.is_plugin_ready()? {
+            dev_dbg!(dev, "vGPU plugin ready after {:?}\n", start.elapsed());
+            return Ok(());
+        }
+        if start.elapsed() >= PLUGIN_READY_TIMEOUT {
+            return Err(ETIMEDOUT);
+        }
+        fsleep(Delta::from_millis(1));
+    }
+}
+
 /// Guest Function ID validated against one device's total number of VFs.
 ///
 /// GFID 0 is reserved for the PF; VFs start at 1. Keeping the nonzero `u16`
@@ -51,7 +112,6 @@ pub(super) fn new(gfid: u32, total_vfs: NonZero<u16>) -> Result<Self> {
         }
     }
 
-    #[expect(dead_code)]
     pub(super) const fn get(self) -> u16 {
         self.0.get()
     }
@@ -77,14 +137,72 @@ fn from(properties: &VgpuProperties) -> Self {
 }
 
 /// A vGPU instance and the resources reserved for it.
-#[expect(dead_code)]
 struct VgpuInstance<'pool, 'gpu> {
     gfid: Gfid,
     dbdf: Dbdf,
     vgpu_type: VgpuType,
     vm_pid: u32,
-    chids: ChannelIdReservation<'gpu>,
+    num_plugin_channels: u32,
+    comm: CommBufferRegion<'pool, 'gpu, 'gpu>,
+    // Unmap the communication region before returning its slot and channel IDs.
     vram_slot: VgpuVramSlot<'pool>,
+    chids: ChannelIdReservation<'gpu>,
+}
+
+impl<'gpu> VgpuInstance<'_, 'gpu> {
+    #[expect(dead_code)]
+    fn activate(&mut self, vgpu: &VgpuManagerInner<'gpu>) -> Result {
+        let dev = vgpu.dev;
+        self.bootload(dev, vgpu.cmdq, &vgpu.fifo_engine_list)?;
+
+        Ok(())
+    }
+
+    /// Bootload the GSP vGPU plugin and wait for its BAR1 ready indication.
+    fn bootload(
+        &mut self,
+        dev: &device::Device,
+        cmdq: &Cmdq<'_>,
+        fifo_engine_list: &FifoEngineList,
+    ) -> Result {
+        let fb = &self.vram_slot.fbmem;
+        let mgmt = &self.vram_slot.mgmt_heap;
+        let logs = self.comm.plugin_logs()?;
+
+        let payload = encode_vgpu_bootload(BootloadInfo {
+            dbdf: self.dbdf,
+            gfid: u32::from(self.gfid.get()),
+            vgpu_type: self.vgpu_type.vgpu_type_id,
+            vm_pid: self.vm_pid,
+            num_channels: u32::try_from(self.chids.len()).map_err(|_| EOVERFLOW)?,
+            num_plugin_channels: self.num_plugin_channels,
+            channel_mapping: channel_mapping(
+                fifo_engine_list,
+                u32::try_from(self.chids.start).map_err(|_| EOVERFLOW)?,
+            )?,
+            guest_fb: fb,
+            plugin_heap: mgmt,
+            ctrl_buffer_offset: 0,
+            init_log: &logs.init,
+            vgpu_log: &logs.vgpu,
+            kernel_log: &logs.kernel,
+        })?;
+
+        dev_dbg!(
+            dev,
+            "bootload: gfid={} sending {} typed NVKV bytes\n",
+            self.gfid.get(),
+            payload.len() * size_of::<u64>(),
+        );
+
+        self.comm.clear_plugin_ready()?;
+        send_bootload(dev, cmdq, &payload)?;
+
+        wait_plugin_ready(dev, &self.comm)?;
+
+        dev_dbg!(dev, "bootload: gfid={} plugin ready\n", self.gfid.get());
+        Ok(())
+    }
 }
 
 /// Identity and firmware profile used to allocate an instance.
@@ -240,14 +358,17 @@ fn allocate_instance(
             .reserve_ids(channels_per_instance, Alignment::SZ_1)?;
 
         let vram_slot = self.alloc_vram_slot()?;
+        let comm = CommBufferRegion::new(vgpu.bar_user, vgpu.mm, &vram_slot.mgmt_heap)?;
 
         Ok(VgpuInstance {
             gfid,
             dbdf,
             vgpu_type,
             vm_pid,
-            chids,
+            num_plugin_channels: PLUGIN_CHANNELS_PER_ENGINE,
+            comm,
             vram_slot,
+            chids,
         })
     }
 
@@ -272,14 +393,15 @@ fn create_instance(&mut self, vgpu: &VgpuManagerInner<'gpu>, info: InstanceInfo)
         // Reserve capacity before acquiring resources so registration cannot allocate.
         self.instances.reserve(1, GFP_KERNEL)?;
 
-        let instance = self.allocate_instance(vgpu, info)?;
+        let mut instance = self.allocate_instance(vgpu, info)?;
+        let result = instance.activate(vgpu);
 
         // Register live instances, and failed ones whose resources firmware may still own.
         self.instances
             .push_within_capacity(instance)
             .map_err(|_| EIO)?;
 
-        Ok(())
+        result
     }
 }
 
diff --git a/drivers/gpu/nova-core/vgpu/vram.rs b/drivers/gpu/nova-core/vgpu/vram.rs
index a6d3f02341da..8668d22b3a88 100644
--- a/drivers/gpu/nova-core/vgpu/vram.rs
+++ b/drivers/gpu/nova-core/vgpu/vram.rs
@@ -75,7 +75,6 @@ pub(super) fn max_slots(&self) -> u32 {
 ///
 /// All device accesses and mappings of its regions must end before dropping the slot.
 #[must_use]
-#[expect(dead_code)]
 pub(super) struct VgpuVramSlot<'pool> {
     /// Framebuffer VRAM region.
     pub(super) fbmem: VramRegion<'pool>,
