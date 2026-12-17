Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 321DC606A684
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:51:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=I2qSCpDx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8235011333B;
	Thu, 17 Dec 2026 18:51:03 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013046.outbound.protection.outlook.com
 [40.93.196.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D61ED11333B
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:50:56 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tpYU4tA7d9vs3In8/uliFavCiZe/bfSr2VK/VaYBLwcsHPCsZwDfhqJ/zdj5ArjwEWiuIS9sbqYmm4BX3hhdfD6TdV4dZAGfEiRYkgxDGI81vTeVE2Wf691NKePkgBkAZRYeApr0pfYEa+d76iXqZ2p9VakVmfGFSSLKJd/+b5tOodOX6CLiSzOAlvPiSnDT+AU7sc0bMl554wJMERgRX8hWD/RQlML8BnzKmOoxmyp7eq98fRbIY853FbqaJIY6aLcihzJmupULigRmBc7yIZpAxaMqQ0SDBsoKjcfFUOTgIKVgteEYHqsf8zUtyw2GkXkHxyQWBka7EilwQCpRhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QMO1y1ZygN6tmCNcOwS0ik1cdpPvcU6VjD8eNmPifxY=;
 b=y1X8QPR2OmPs5vQ82g8juj5yTwdD3WnFgUwuIyQRmbCLvyLQxVn0YPfgs6FfliePt+9y0crwlPzl6GFDMU6Qfk5zWpmWDrmvwM1nwl7o/ELr9DUtnDoe+qpl8P2T7S3dhgZBpF/OQhHXJ+JFMBqssmW69AG6ZtdHGwXl1CcXwJtqPVB3Yq218RoknYTc9ISx/XLgrmD6VTQtByQG8ZcP8z71HOk1QhICrLQpMe4Pljl+pQVsqZCI/SV9KWZcTDpwn3Q84bm1GpMVQURMU4TfJpqP4z1xet0O9mpZ8Fg5dsX0uPMo7lKVmGLdOVJMDMd/4oBCxPdBd63IMjuLZNbOhQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QMO1y1ZygN6tmCNcOwS0ik1cdpPvcU6VjD8eNmPifxY=;
 b=I2qSCpDxw4M7TBbs11v6nvaiW3cGPJAJ32f9vt20OPfGde/Gls7GDkYh+f7eUkOdpFsauk1VvTqxiUVB1HEp1wx2DlLGz7rsdgr7HxS5So0Uike+EPV4ZNFYswxNQqzEW8swfBgKNXC0QqOUV/ivUf2Bt3j7rkWFVeYQbAdfuCMLhslZsRQkWJwDwcZZetwyTkVgAgz8Q/P1yZEbAjqlLgYzDNPKOsHiE2mnhhmGL8uKU0ENEAoloomX6Kd2FAyPcrgA2XsW226aSXe53FLhv38NN+Di9zVAJExCMh5BGdVI0PktMzpejO8SP/Tv5zOXTYbBbLL93m5PzpCWrQdJDQ==
Received: from CH0PR13CA0001.namprd13.prod.outlook.com (2603:10b6:610:b1::6)
 by CHXPR12MB999246.namprd12.prod.outlook.com (2603:10b6:610:2fc::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 18:50:46 +0000
Received: from CH2PEPF00016D49.namprd02.prod.outlook.com
 (2603:10b6:610:b1:cafe::92) by CH0PR13CA0001.outlook.office365.com
 (2603:10b6:610:b1::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Thu, 17
 Dec 2026 18:50:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 CH2PEPF00016D49.mail.protection.outlook.com (10.167.244.118) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 18:50:46 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 10:50:26 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 10:50:12 -0800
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
Subject: [PATCH v8 20/32] gpu: nova-core: vgpu: add instance create/destroy
Date: Fri, 18 Dec 2026 00:14:28 +0530
Message-ID: <db8d35abe8d6395864ae0e05f6272bf098bf006d.1797530386.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D49:EE_|CHXPR12MB999246:EE_
X-MS-Office365-Filtering-Correlation-Id: 8749dd39-9da0-4193-8d64-08df5c6ea918
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|23010399003|82310400026|7416014|376014|22082099003|18002099003|10067099003|261022113327099003|261022105027099003|261021121427099003|261022075727099003|261021123027099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: vubZXkOfBSVWqAQNYO57VqHKUOytFVzNOjn7bgaBl6ZFdi5yKBJaql79VJGimirkkE6zkYEN8WV6yXI37q4PghvaKrBSiUpb3cH0x8TG/6jrUKO5GrHWkcQO7GDOMdw7s/upxbD61bv+21jO2Ck2IocLdcM/pMTGvP/HhtUFNTwfaBdCJusO8Be3lQeVOwR0AhxjsuvjemEI/zElv8kMWYb9tb0G1c5O58ceH22cskfwVx8v+FT1YPgp/YULTi9JMyX9e8ynlgPlyqUK48inQ9rM6i137tQFYJjsmPQN9CQEW86B2rRoXgUC6Sb3EBrBmOwzovbIF+NaL9MAYfue9xSGfIv+Oe7P36J4ERsokEerb/DaajGAbr0//dCCGesNW10EPx9SesaLiO2dpRCq8zbhiheuicjkB53KL3msP5sqJxDT1ynwBGX4Lmgew1L8OEIlZ0fdGEwyeBbr9DiSZzBl4C4TQjDxNnrqVPunRlg/lGT8661P/iHibPrHunxLWc4QP7tvjp6gBT/H3ou35rfQjN0cviSfpCm2HAdR3XymDrTS2DuSmAcQhd8ya2gk8+bn05FjOh8DxKo3BwlpTaedwR/Tzt/RzrO7CxIS+8J9R0/uhTNWN7CIjsS6o41qHitbI9Bes7/XvnjiVAMcwSoLvGh/yXKb5X3m5GITwRMj+5vEO3JKk2U04iwTdCMwkITtslQKRrHBDkJ7DUDzWg==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(23010399003)(82310400026)(7416014)(376014)(22082099003)(18002099003)(10067099003)(261022113327099003)(261022105027099003)(261021121427099003)(261022075727099003)(261021123027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 0Z1le1cAXDb0BAm/mxTOwIeL31a4aAOQyMjYHCQbjVJvmtS444K2wI1hR+O9JIxQ71H8Ny6epAZ6u05/ga+NIDC2v+CETXoqqT5pjKNSUeoH7KfeoiefJXTe85Z+AO1Xrva0UfFOuUyTTh19qunb58x2OOmYsHFQR8r7PjGLTXIuKKM3352hVK3xMlWqgTx24lNnwTeK6iV141VniLppIElsC3bXuaqLdi9QLqPw+pcZfPYNTYtbdPCzesOegXvQm+suRiWcrh2zbYnIf/3lCexAQ5Yz9mbBO0x2OV+Q2OHWgTXYcaA4vXrfCGac9r5cSt4ATwW8JTvChDZ4MoNzk8+TJntYBRURbCXxW2s4/dlTTtRMdmxa0PV9L6wq5LQTHC6nyZVlA2of1mojkeISZCTH8oNDfNnFuO92s60+hu6H7KHGMTWRbTYHIolvW1u7
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:50:46.1974 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8749dd39-9da0-4193-8d64-08df5c6ea918
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF00016D49.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHXPR12MB999246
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
 drivers/gpu/nova-core/gpu.rs           |  23 +-
 drivers/gpu/nova-core/vgpu.rs          |  55 +++--
 drivers/gpu/nova-core/vgpu/instance.rs | 292 +++++++++++++++++++++++++
 drivers/gpu/nova-core/vgpu/vram.rs     |   1 -
 4 files changed, 347 insertions(+), 24 deletions(-)
 create mode 100644 drivers/gpu/nova-core/vgpu/instance.rs

diff --git a/drivers/gpu/nova-core/gpu.rs b/drivers/gpu/nova-core/gpu.rs
index 020b1f96fcfe..999cbfd36611 100644
--- a/drivers/gpu/nova-core/gpu.rs
+++ b/drivers/gpu/nova-core/gpu.rs
@@ -63,7 +63,6 @@
     },
 };
 
-#[cfg_attr(not(CONFIG_KUNIT = "y"), expect(dead_code))]
 pub(crate) mod channel;
 mod hal;
 mod regs;
@@ -392,8 +391,9 @@ unsafe fn new(
 #[pin_data]
 pub(crate) struct Gpu<'gpu> {
     pub(crate) spec: Spec,
-    #[uses('chid_pool)]
-    vgpu: Option<VgpuManager<'gsp_resources>>,
+    /// Drops before the MM, BAR1 mappings and GSP needed for instance teardown.
+    #[uses('bar_user, 'gsp_resources, 'chid_pool)]
+    vgpu: Option<Pin<KBox<VgpuManager<'mm>>>>,
     /// GSP event interrupt registration, and the enable of its subtree.
     ///
     /// Must be kept declared *before* `gsp_resources`, so that the handler is unregistered, and
@@ -610,15 +610,18 @@ pub(crate) fn new<'a>(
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
 
diff --git a/drivers/gpu/nova-core/vgpu.rs b/drivers/gpu/nova-core/vgpu.rs
index 0e1389cc6ac1..f66d87206eb3 100644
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
+        GpuMm, //
+    },   //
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
+    mm: &'gpu GpuMm<'gpu>,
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
+        mm: &'gpu GpuMm<'gpu>,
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
index 000000000000..c2dfef834047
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
+    num::casts::FromSafeCast,
+    prelude::*,
+    ptr::Alignment,
+    sizes::SizeConstants, //
+};
+
+use crate::{
+    gpu::channel::ChannelIdReservation,
+    mm::GpuMm, //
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
+            self.pool = Some(KBox::pin_init(
+                VgpuInstancePool::new(vgpu.mm, layout),
+                GFP_KERNEL,
+            )?);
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
index 85a7c48c040e..11368c7aebd2 100644
--- a/drivers/gpu/nova-core/vgpu/vram.rs
+++ b/drivers/gpu/nova-core/vgpu/vram.rs
@@ -102,7 +102,6 @@ pub(super) struct VgpuVramSlotPool {
     fb_region_size: u64,
 }
 
-#[expect(dead_code)]
 impl VgpuVramSlotPool {
     /// Reserve the VRAM for all possible slots of `layout`, and returns a [`VgpuVramSlotPool`] that
     /// can provide these slots.
