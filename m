Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD03606A336
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RJ2fsqBk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C5CE10F571;
	Mon,  7 Dec 2026 18:07:59 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012049.outbound.protection.outlook.com [52.101.43.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6622F10F571
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:07:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uyafUlauKiOPW4vogONyqTqiKhvCuRq73yaB5zdrapdV6ueEIPkP6vj3qAtCRbd1Fytl6zruerUvL0lQ4AoutdBMcHjI8XhPWu7RsgChgcYX0pSSBlXlxdz1oOeWp7KpvqmidjW6izVqWMmUcf42hCAKk+QG3MoU8Yjwqowfuotq2WfqkcdzTdyrdbyOUKRhouvUpwviPCXthyJ4pHEhvK9iMcpV+qF0NLjGRHoxTXZE0wIsjZJJNhr926JxHsxsGq03byH2RvpFTZQgnRIz+MFdyeGce69VNlATXCJvll4kQmZBSFNpXnJBXaQZQzNkotahsVFuke30i1lLIk94AQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8bjvF3O48Y/JshYH+3sFjR2lJnU1t2yeWghgOlsSSck=;
 b=axVohi3ZVprsz7t/+P+JG8LRyILJwm7emHcHiBmxg/YjonCW/0GvkfyEJV9ZWQYpTVvq2WjlTCUataEoJvskYUFHR/hMMZ57BHi9Vv2nsrwW38EbZ6W4ZqWC0ilT+Jes3+1Ar5t0GMbkphzMb37yQD8xHMQ8LD8jqK6oUc6ys0xSKLT9xQxPstXFUroGKpMAgNwrW5lECSCJI7kwRbN/EPFRyG5eAOzV+VeXCXr0gkrdcXLQSwGdRaV7jdfvU3K0P4V07vEkzgVVSCHTvUM8X/J1JE5aij1YzpP5LpJnKyl1BzK4me2X9laYwbIqNM3iBquFC0JFQE/Erz9lzam9wQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8bjvF3O48Y/JshYH+3sFjR2lJnU1t2yeWghgOlsSSck=;
 b=RJ2fsqBkJ5oUfdHfNxb85R90gnu597W/cHzFG6yaEh52DycijIk9eCzfleXWv7vru5C0YizYwV9gDGjfadJl1S8TksDvjyr3GrU4rKodgzjHFwEPelZ2ea1R6wcZHdqV9yA2W+YeEvA+rxs0qnugYUIKPiPr1WVZVcPdnwQ0NIonPtidDJDYo5CYJUkATeGKjBe2AgskrxXqKUgEg9dyUKvZw0gV1urst8BgWBLM1YLD7ysUGkJeAMYaW+iuy+wRWbEwoYZhQW+EbaETwLH/nF77QfEHs4lI8SEb5wmEhgaMDiYygdlwP6ylBglqxMz2YCzmCujPWv2XiAc7StuMxw==
Received: from BN1PR10CA0017.namprd10.prod.outlook.com (2603:10b6:408:e0::22)
 by CH3PR12MB8509.namprd12.prod.outlook.com (2603:10b6:610:157::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:07:26 +0000
Received: from BN1PEPF0001806E.namprd04.prod.outlook.com
 (2603:10b6:408:e0:cafe::48) by BN1PR10CA0017.outlook.office365.com
 (2603:10b6:408:e0::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 18:07:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN1PEPF0001806E.mail.protection.outlook.com (10.167.245.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 18:07:24 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:06:52 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:06:38 -0800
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
Subject: [PATCH v7 22/34] gpu: nova-core: vgpu: add instance create/destroy
Date: Mon, 7 Dec 2026 23:31:01 +0530
Message-ID: <3b2ede9618be9da90495a7455e93738fa2ff13ef.1796642647.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN1PEPF0001806E:EE_|CH3PR12MB8509:EE_
X-MS-Office365-Filtering-Correlation-Id: 7ab9da8b-3eb1-4645-c86b-08df548cf258
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|82310400026|376014|23010399003|1800799024|36860700016|11063799006|6133799003|261009223027099003|3023799007|18002099003|22082099003|261026121527099003|56012099006|261026140227099003|261102123227099003|10067099003|261028144727099003|261022113327099003|261021123027099003|261022075727099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: YSCr3x7XSCQ2dXi31xbSV+WA83vi7nYV4lZAm3GAAeCUQ9TB1ZFZqJdJs1SfO161/LSikIeanQa7/l6j7MZicQLdBb2L4MKHBk/S8p7o9571grZeys03WfMgyjDHWBwaqjQXWDwaQXLxcMh4nIu2/Y1jAS7zu+8eNqj9hzen/bs0WdCmdL37jAOP4a0QxrQzAJ3OPTJObAoO3STGsb6Yah93gg+pkd4Fdtrrib9ITaWRdXA+WJTE9jyj7ZcnEvd/b5XqKXpRy21o2sJ2hKMUnH90uIDWkOT4rbo3BIWhVckNnaizFO8lsVJTkfg018CRyEKPptX9R+SvoeOtUlhjzkXVjlUr8Zm9qwHanjJhN/exb3jF5UxsvVUwEh6uwkCEY85dMHzBRQ5jBwPJuj437d4Ysj63a5LT6yK9CrqbgpF+gsqfc0jwBVpkeCw9qNldROy921fO35uAz0pnCSbiNZiXAOC88tsQjq+jrmuri93cZDWiV5cR+FmR2LOjGxsUv30UH8/RkUFBattwR6RmgTryFZLCZetI1Ny/P4s9nNC1BsUlmSv8Heu0dT+peThJmksmGrlUU6o5RN4JFUhfKVO48yzMxG2G9bGhgZQ7J8b/z+NctZG4IdiQ3rLUAcpkfD8zkk238PCrJioXPi1ZTLJuq3gQ4BFoqkaMAn4g/gNtLmE5iP+dbOtDxZ+CZrub9IU7G9QANQj8ktZ5Tlsprg==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(7416014)(82310400026)(376014)(23010399003)(1800799024)(36860700016)(11063799006)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(261026121527099003)(56012099006)(261026140227099003)(261102123227099003)(10067099003)(261028144727099003)(261022113327099003)(261021123027099003)(261022075727099003)(261021121427099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: SXkcOCcRMtvlWZnV4Lp3f64HU+v7/mFqjql/GlKdBrFOs3dvgJtoHjOyoLaT82hviJCAmf33+5RSQISsE+AUoU/K3ah5F9tAGz99nxSSkXRDzv2t28+9mtYiZfuyuiKOOjBoGiohU6kzSZNZVwwWSCd+/+jjbX/c3FbzCZYHBBzeht1ZWNIYfkEZoj+Avobm1JaxyOeh7NqrfjNLyI5luuuJ4MdxMNVwqsWEMsnYdNjydlSRY0eodsTft9/UWzomRvuKgslP0jVilZ13/pceJYxhJalmpU0diFWap5zyIq0KuKAT44lyeWIvsBNaIfDKR16Mn+/LsMNYHfUc5ngT+T4aG9s75kk8nQNZ8uLrOq7m/2wuIXYtiICge3LlBlQyqhyL/q6gyqErnsnKORjYCO/uLTvWIAlEasuId27Z85VryksGsgqybOceYOvCH+Bd
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:07:24.6504 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ab9da8b-3eb1-4645-c86b-08df548cf258
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BN1PEPF0001806E.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8509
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

A vGPU instance needs channel IDs and framebuffer and management-heap
regions determined by its assigned type. Let instances own their channel
reservations and borrow their VRAM regions from a manager-owned pool.

Keep the pinned pool and its instance registry together. The registry
borrows the pool through a pin-init self-reference and drops its instances
before the pool's backing VramBlock is released. Keep those borrows inside
the owning object through scoped projections.

Reject duplicate GFID or DBDF entries and enforce the profile's instance
limit. Reserve registry capacity before acquiring instance resources.

Removing an instance releases its channel reservation and makes its VRAM
slot available for reuse. Keep the pool cached when the last instance is
removed. Replace it for a different layout only when no instances remain,
releasing the old backing allocation before reserving the new one.

Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/gpu.rs           |  51 +++--
 drivers/gpu/nova-core/mm.rs            |   1 -
 drivers/gpu/nova-core/vgpu.rs          |  55 +++--
 drivers/gpu/nova-core/vgpu/instance.rs | 292 +++++++++++++++++++++++++
 drivers/gpu/nova-core/vgpu/vram.rs     |   1 -
 5 files changed, 363 insertions(+), 37 deletions(-)
 create mode 100644 drivers/gpu/nova-core/vgpu/instance.rs

diff --git a/drivers/gpu/nova-core/gpu.rs b/drivers/gpu/nova-core/gpu.rs
index 87a88ada9e9f..ec8c4581007c 100644
--- a/drivers/gpu/nova-core/gpu.rs
+++ b/drivers/gpu/nova-core/gpu.rs
@@ -51,6 +51,7 @@
         bar_user::BarUser,
         pagetable::MmuVersion,
         GpuMm,
+        SharedGpuMm,
         VramAddress, //
     },
     timer::{
@@ -63,7 +64,6 @@
     },
 };
 
-#[cfg_attr(not(CONFIG_KUNIT = "y"), expect(dead_code))]
 pub(crate) mod channel;
 mod hal;
 mod regs;
@@ -391,8 +391,9 @@ unsafe fn new(
 #[pin_data]
 pub(crate) struct Gpu<'gpu> {
     pub(crate) spec: Spec,
-    #[uses('gsp_resources)]
-    vgpu: Option<VgpuManager<'chid_pool>>,
+    /// Drops before the MM, BAR1 mappings and GSP needed for instance teardown.
+    #[uses('bar_user, 'gsp_resources, 'chid_pool)]
+    vgpu: Option<Pin<KBox<VgpuManager<'mm>>>>,
     /// GSP event interrupt registration, and the enable of its subtree.
     ///
     /// Must be kept declared *before* `gsp_resources`, so that the handler is unregistered, and
@@ -405,7 +406,8 @@ pub(crate) struct Gpu<'gpu> {
     ///
     /// Must be kept declared *before* `gsp_resources`, so that its components are dropped while
     /// the GSP is still operational.
-    mm: GpuMm<'gpu>,
+    #[pin]
+    mm: SharedGpuMm<'gpu>,
     /// BAR1 user interface for CPU access to GPU virtual memory.
     #[pin]
     bar_user: BarUser<'gpu>,
@@ -570,7 +572,7 @@ pub(crate) fn new<'a>(
             },
 
             // Create GPU memory manager owning memory management resources.
-            mm: {
+            mm <- {
                 let info = &gsp_resources.boot_result.static_info;
                 let usable_vram = info.usable_fb_regions.first().ok_or(ENODEV)?;
                 let buddy_params = GpuBuddyParams {
@@ -579,12 +581,12 @@ pub(crate) fn new<'a>(
                     chunk_size: Alignment::SZ_4K,
                 };
 
-                GpuMm::new(
+                SharedGpuMm::new(GpuMm::new(
                     bar,
                     gsp_resources.spec.chipset,
                     buddy_params,
                     VramAddress::from_raw(info.total_fb_end),
-                )?
+                )?)
             },
 
             // Create BAR1 user interface for CPU access to GPU virtual memory.
@@ -606,15 +608,18 @@ pub(crate) fn new<'a>(
                 let info = &gsp_resources.get_ref().boot_result.static_info;
                 match gsp_resources.vgpu_state {
                     VgpuState::Disabled => None,
-                    VgpuState::Enabled { .. } => Some(VgpuManager::new(
-                        chid_pool.get_ref(),
-                        info.fifo_engine_list(),
-                        info.vmmu_segment_size,
-                        cv!(TOTAL_CHANNELS.get()),
-                    )),
+                    VgpuState::Enabled { .. } => Some(KBox::pin_init(
+                        VgpuManager::new(
+                            mm.get_ref(),
+                            chid_pool.get_ref(),
+                            info.fifo_engine_list(),
+                            info.vmmu_segment_size,
+                            cv!(TOTAL_CHANNELS.get()),
+                        ),
+                        GFP_KERNEL,
+                    )?),
                 }
             },
-
         })
     }
 
@@ -647,14 +652,16 @@ pub(crate) fn run_selftests(self: Pin<&mut Self>, pdev: &pci::Device<device::Bou
         let dev = pdev.as_ref();
         let info = &this.gsp_resources.boot_result.static_info;
 
-        if let Err(err) = crate::mm::selftest::run(
-            dev,
-            this.mm,
-            &info.usable_fb_regions,
-            this.bar_user.as_ref().get_ref(),
-            info.bar1_pde_base,
-            this.spec.chipset,
-        ) {
+        if let Err(err) = this.mm.with_locked(|mm| {
+            crate::mm::selftest::run(
+                dev,
+                mm,
+                &info.usable_fb_regions,
+                this.bar_user.get_ref(),
+                info.bar1_pde_base,
+                this.spec.chipset,
+            )
+        }) {
             dev_err!(dev, "self-tests failed: {:?}\n", err);
         }
     }
diff --git a/drivers/gpu/nova-core/mm.rs b/drivers/gpu/nova-core/mm.rs
index 680f3d9321d9..ee9c7d188842 100644
--- a/drivers/gpu/nova-core/mm.rs
+++ b/drivers/gpu/nova-core/mm.rs
@@ -142,7 +142,6 @@ pub(crate) struct SharedGpuMm<'gpu>
 
 impl<'gpu> SharedGpuMm<'gpu> {
     /// Creates a pin-initializer sharing `mm`.
-    #[expect(dead_code)]
     pub(crate) fn new(mm: GpuMm<'gpu>) -> impl PinInit<Self> + 'gpu {
         pin_init!(Self {
             inner <- new_mutex!(mm, "nova-core::gpu-mm"),
diff --git a/drivers/gpu/nova-core/vgpu.rs b/drivers/gpu/nova-core/vgpu.rs
index 0e1389cc6ac1..90a8539eb480 100644
--- a/drivers/gpu/nova-core/vgpu.rs
+++ b/drivers/gpu/nova-core/vgpu.rs
@@ -6,8 +6,10 @@
 use kernel::{
     bitfield,
     device,
+    new_mutex,
     pci,
-    prelude::*, //
+    prelude::*,
+    sync::Mutex, //
 };
 
 use crate::{
@@ -20,11 +22,15 @@
         Chipset, //
     },
     gsp::commands::FifoEngineList, //
+    mm::{
+        SharedGpuMm, //
+    }, //
 };
 
 mod commands;
 mod fw;
 mod hal;
+mod instance;
 mod vram;
 
 bitfield! {
@@ -99,16 +105,34 @@ fn detect_state(
     }
 }
 
+use self::instance::VgpuInstances;
+
 /// Runtime resources for an enabled vGPU boot.
-pub(crate) struct VgpuManager<'gpu> {
-    #[expect(dead_code)]
+#[pin_data]
+pub(crate) struct VgpuManager<'gpu>
+where
+    // Hide the invariant resource lifetime of the instance registry so `VgpuManager` remains
+    // covariant.
+    exists<'res>: 'gpu,
+{
+    #[pin]
+    #[uses('res: invariant)]
+    inner: VgpuManagerInner<'res>,
+}
+
+/// Inner state of [`VgpuManager`].
+///
+/// The instances kept in the registry borrow the GPU resources below, which makes this type
+/// invariant over `'gpu`.
+#[pin_data]
+struct VgpuManagerInner<'gpu> {
+    #[pin]
+    instances: Mutex<VgpuInstances<'gpu>>,
+    mm: &'gpu SharedGpuMm<'gpu>,
     chid_pool: &'gpu ChannelIdPool,
     /// VMMU segment size in bytes, or zero if GSP-RM omitted it.
-    #[expect(dead_code)]
     vmmu_segment_size: u64,
-    #[expect(dead_code)]
     total_channels: u32,
-    #[expect(dead_code)]
     /// Host-driven engine IDs owned by the GSP static configuration.
     fifo_engine_list: &'gpu FifoEngineList,
 }
@@ -116,16 +140,21 @@ pub(crate) struct VgpuManager<'gpu> {
 impl<'gpu> VgpuManager<'gpu> {
     /// Retains runtime parameters from a completed vGPU-enabled GSP boot.
     pub(crate) fn new(
+        mm: &'gpu SharedGpuMm<'gpu>,
         chid_pool: &'gpu ChannelIdPool,
         fifo_engine_list: &'gpu FifoEngineList,
         vmmu_segment_size: u64,
         total_channels: u32,
-    ) -> Self {
-        Self {
-            chid_pool,
-            vmmu_segment_size,
-            total_channels,
-            fifo_engine_list,
-        }
+    ) -> impl PinInit<Self> + use<'gpu> {
+        pin_init!(Self {
+            inner <- pin_init!(VgpuManagerInner {
+                instances <- new_mutex!(VgpuInstances::new(), "nova-core::vgpu-instances"),
+                mm,
+                chid_pool,
+                vmmu_segment_size,
+                total_channels,
+                fifo_engine_list,
+            }),
+        })
     }
 }
diff --git a/drivers/gpu/nova-core/vgpu/instance.rs b/drivers/gpu/nova-core/vgpu/instance.rs
new file mode 100644
index 000000000000..06a952676cf9
--- /dev/null
+++ b/drivers/gpu/nova-core/vgpu/instance.rs
@@ -0,0 +1,292 @@
+// SPDX-License-Identifier: GPL-2.0
+// SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
+
+use core::num::{
+    NonZero,
+    NonZeroUsize, //
+};
+
+use kernel::{
+    prelude::*,
+    ptr::Alignment,
+    sizes::SizeConstants, //
+};
+
+use crate::{
+    gpu::channel::ChannelIdReservation,
+    mm::GpuMm, //
+    num::FromSafeCast,
+};
+
+use super::{
+    fw::commands::VgpuProperties,
+    vram::{
+        VgpuVramLayout,
+        VgpuVramSlot,
+        VgpuVramSlotPool, //
+    },
+    Dbdf,
+    VgpuManagerInner, //
+};
+
+/// Guest Function ID validated against one device's total number of VFs.
+///
+/// GFID 0 is reserved for the PF; VFs start at 1. Keeping the nonzero `u16`
+/// preserves the PCI SR-IOV range when forming a plugin doorbell handle.
+#[repr(transparent)]
+#[derive(Clone, Copy, PartialEq, Eq)]
+pub(super) struct Gfid(NonZero<u16>);
+
+impl Gfid {
+    /// Validates an external GFID for a device supporting `total_vfs` VFs.
+    #[expect(dead_code)]
+    pub(super) fn new(gfid: u32, total_vfs: NonZero<u16>) -> Result<Self> {
+        let gfid = u16::try_from(gfid).map_err(|_| EINVAL)?;
+        let gfid = NonZero::new(gfid).ok_or(EINVAL)?;
+
+        if gfid > total_vfs {
+            Err(EINVAL)
+        } else {
+            Ok(Self(gfid))
+        }
+    }
+
+    #[expect(dead_code)]
+    pub(super) const fn get(self) -> u16 {
+        self.0.get()
+    }
+}
+
+/// Resource requirements for one vGPU type.
+struct VgpuType {
+    vgpu_type_id: u32,
+    max_instance: u32,
+    fb_length: u64,
+    gsp_heap_size: u64,
+}
+
+impl From<&VgpuProperties> for VgpuType {
+    fn from(properties: &VgpuProperties) -> Self {
+        Self {
+            vgpu_type_id: properties.type_id,
+            max_instance: properties.max_instance,
+            fb_length: properties.fb_length,
+            gsp_heap_size: properties.gsp_heap_size,
+        }
+    }
+}
+
+/// A vGPU instance and the resources reserved for it.
+#[expect(dead_code)]
+struct VgpuInstance<'block, 'res> {
+    gfid: Gfid,
+    dbdf: Dbdf,
+    vgpu_type: VgpuType,
+    vm_pid: u32,
+    chids: ChannelIdReservation<'res>,
+    vram_slot: VgpuVramSlot<'block>,
+}
+
+/// Identity and firmware profile used to allocate an instance.
+pub(super) struct InstanceInfo {
+    gfid: Gfid,
+    dbdf: Dbdf,
+    vgpu_type: VgpuType,
+    vm_pid: u32,
+}
+
+#[expect(dead_code)]
+impl InstanceInfo {
+    pub(super) fn new(gfid: Gfid, dbdf: Dbdf, properties: &VgpuProperties, vm_pid: u32) -> Self {
+        Self {
+            gfid,
+            dbdf,
+            vgpu_type: VgpuType::from(properties),
+            vm_pid,
+        }
+    }
+}
+
+/// Instance registry and cached VRAM pool for one physical GPU.
+pub(super) struct VgpuInstances<'a> {
+    pool: Option<Pin<KBox<VgpuInstancePool<'a>>>>,
+}
+
+/// Instances borrow the pool, and are destroyed before its backing allocation.
+#[pin_data]
+struct VgpuInstancePool<'a> {
+    // Preserve the pool lifetime when inserting new borrowed regions into the registry.
+    #[uses('pool: invariant)]
+    registry: InstanceRegistry<'pool, 'a>,
+    #[pin]
+    pool: VgpuVramSlotPool,
+}
+
+impl<'a> VgpuInstancePool<'a> {
+    fn new(mm: &GpuMm<'_>, layout: VgpuVramLayout) -> impl PinInit<Self, Error> {
+        let pool = VgpuVramSlotPool::new(mm, layout);
+        try_pin_init!(Self {
+            pool <- pool,
+            registry: InstanceRegistry {
+                instances: KVec::new(),
+                pool: pool.get_ref(),
+            },
+        })
+    }
+}
+
+#[expect(dead_code)]
+impl<'a> VgpuInstances<'a> {
+    pub(super) const fn new() -> Self {
+        Self { pool: None }
+    }
+
+    fn create_instance(&mut self, vgpu: &VgpuManagerInner<'a>, info: InstanceInfo) -> Result {
+        let layout = VgpuVramLayout::new(
+            info.vgpu_type.vgpu_type_id,
+            info.vgpu_type.max_instance,
+            info.vgpu_type.fb_length,
+            info.vgpu_type.gsp_heap_size,
+            vgpu.vmmu_segment_size,
+        )?;
+        let replace = match self.pool.as_ref() {
+            Some(pool) => pool.as_ref().with_project_ref(|this| {
+                if this.pool.matches_layout(&layout) {
+                    Ok(false)
+                } else if this.registry.instances.is_empty() {
+                    Ok(true)
+                } else {
+                    Err(EBUSY)
+                }
+            })?,
+            None => true,
+        };
+        if replace {
+            // Release the old reservation only after all its borrowers are gone.
+            self.pool = None;
+            self.pool =
+                Some(vgpu.mm.with_locked(|mm| {
+                    KBox::pin_init(VgpuInstancePool::new(mm, layout), GFP_KERNEL)
+                })?);
+        }
+        self.pool
+            .as_mut()
+            .ok_or(EIO)?
+            .as_mut()
+            .with_project(|this| this.registry.create_instance(vgpu, info))
+    }
+
+    fn destroy_instance(&mut self, gfid: Gfid) -> Result {
+        self.pool
+            .as_mut()
+            .ok_or(ENOENT)?
+            .as_mut()
+            .with_project(|this| this.registry.destroy_instance(gfid))
+    }
+}
+
+/// Registry of instances borrowing one layout's pool.
+struct InstanceRegistry<'pool, 'res> {
+    instances: KVec<VgpuInstance<'pool, 'res>>,
+    pool: &'pool VgpuVramSlotPool,
+}
+
+impl<'pool, 'res> InstanceRegistry<'pool, 'res> {
+    fn alloc_vram_slot(&self) -> Result<VgpuVramSlot<'pool>> {
+        let index = (0..self.pool.max_slots())
+            .find(|i| !self.instances.iter().any(|inst| inst.vram_slot.index == *i))
+            .ok_or(ENOSPC)?;
+        self.pool.slot(index)
+    }
+
+    /// Creates and returns a [`VgpuInstance`].
+    fn allocate_instance(
+        &mut self,
+        vgpu: &VgpuManagerInner<'res>,
+        info: InstanceInfo,
+    ) -> Result<VgpuInstance<'pool, 'res>> {
+        let InstanceInfo {
+            gfid,
+            dbdf,
+            vgpu_type,
+            vm_pid,
+        } = info;
+
+        let instance_exists = self
+            .instances
+            .iter()
+            .any(|instance| instance.gfid == gfid || instance.dbdf == dbdf);
+        if instance_exists {
+            return Err(EEXIST);
+        }
+
+        let type_id = vgpu_type.vgpu_type_id;
+        let num_type_instances = self
+            .instances
+            .iter()
+            .filter(|instance| instance.vgpu_type.vgpu_type_id == type_id)
+            .count();
+        if num_type_instances >= usize::from_safe_cast(vgpu_type.max_instance) {
+            return Err(ENOSPC);
+        }
+
+        let channels_per_instance = vgpu
+            .total_channels
+            .checked_div(vgpu_type.max_instance)
+            .map(usize::from_safe_cast)
+            .and_then(NonZeroUsize::new)
+            .ok_or(EINVAL)?;
+        let chids = vgpu
+            .chid_pool
+            .reserve_ids(channels_per_instance, Alignment::SZ_1)?;
+
+        let vram_slot = self.alloc_vram_slot()?;
+
+        Ok(VgpuInstance {
+            gfid,
+            dbdf,
+            vgpu_type,
+            vm_pid,
+            chids,
+            vram_slot,
+        })
+    }
+
+    /// Remove an instance and release its channel and VRAM reservations.
+    fn destroy_instance(&mut self, gfid: Gfid) -> Result {
+        let instance_index = self
+            .instances
+            .iter()
+            .position(|instance| instance.gfid == gfid)
+            .ok_or(ENOENT)?;
+        let instance = self.instances.remove(instance_index).map_err(|_| EIO)?;
+        drop(instance);
+        Ok(())
+    }
+
+    /// Allocate, register, and activate a vGPU instance.
+    ///
+    /// Keep the registry locked through creation or rollback so duplicate checks and
+    /// type limits remain stable. MM and BAR-user locks are acquired only within
+    /// individual memory operations, in that order.
+    fn create_instance(&mut self, vgpu: &VgpuManagerInner<'res>, info: InstanceInfo) -> Result {
+        // Reserve capacity before acquiring resources so registration cannot allocate.
+        self.instances.reserve(1, GFP_KERNEL)?;
+
+        let instance = self.allocate_instance(vgpu, info)?;
+
+        // Register live instances, and failed ones whose resources firmware may still own.
+        self.instances
+            .push_within_capacity(instance)
+            .map_err(|_| EIO)?;
+
+        Ok(())
+    }
+}
+
+impl VgpuManagerInner<'_> {
+    #[expect(dead_code)]
+    fn create_instance(&self, info: InstanceInfo) -> Result {
+        self.instances.lock().create_instance(self, info)
+    }
+}
diff --git a/drivers/gpu/nova-core/vgpu/vram.rs b/drivers/gpu/nova-core/vgpu/vram.rs
index c5f0c25c2e7c..c4ceb74d3e06 100644
--- a/drivers/gpu/nova-core/vgpu/vram.rs
+++ b/drivers/gpu/nova-core/vgpu/vram.rs
@@ -94,7 +94,6 @@ pub(super) struct VgpuVramSlotPool {
     fb_region_size: u64,
 }
 
-#[expect(dead_code)]
 impl VgpuVramSlotPool {
     /// Reserve the VRAM for all possible slots of `layout`, and returns a [`VgpuVramSlotPool`] that
     /// can provide these slots.
