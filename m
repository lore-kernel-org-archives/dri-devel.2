Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55230606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:46:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gWk66VK1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F99D113314;
	Thu, 17 Dec 2026 18:46:39 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010071.outbound.protection.outlook.com
 [40.93.198.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C69611324B
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:46:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H7SgV91nRhYcsuFP83lzeTxvjxlv/wNfcjP9ZR+1VxlKo4932XIRZTJoAAyXZSVQCfi6RCx7KuEWGUOZ8CHbX9ihHtUqwxKa9guLFX/Xs/KYXfFU2qllfo4jVm0eK7eF5pUCXcOHpR2dvKW4APKKH99nLcfQLKf3itHwWn7XiLN8FKButcHihou1/l6dS3Ed2jFW9inTXzSsGgwolA8KCsgzO691Abzd1GFm96APGMP2Z/sIT4x201mziRfBPDN9JdA2dgSRM1HyCrjgxa7ETijaeefgHRX8jSa1fz2xx2JjO5GMLYsM9SN4HO8jQlye+1i8e+B1cCypth3LcHZpYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2nfTLC/4qRks6shAHSWCbXniAb2gldNI2tfn7rmkd+s=;
 b=AOhaUXDHVibKJCTZWMR26uYxUpcfEashS6qQQGtvlc7gpUi8rxBOPK3Q2BAKfbf2hlduJNU9tY9MG3HiKCCGXAwpJX3buy6RXvqrGOMhkpplSYSQ2tYNkHGDvrOdq4G9menpBtAVZjAD5ilg1K4Ob0OoeJGqYj/hHbKp7tIGeUtMJs3zYVmsdQfBzdNb5KAuSXVhfhVZKowitwzAs0wQo1+exFM9VN5+2MoVRXp/QbOK7AnRXPZPO2PjGmf97iPRXJGysdqh3x/jr4FnOW7CPR/07QBjM7HmVP+6dmrD6iZgmOgtBw0UD09f2iEuTI4hb4MtRJWqYKGxlni+bw3tUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2nfTLC/4qRks6shAHSWCbXniAb2gldNI2tfn7rmkd+s=;
 b=gWk66VK15rKMIHQNinb6CAs5E0Zgio06DRSYlmxD97j16xvSfhH62sYRh5h50G2keKl22f3L91bmWdyiTcA6zeBUOCLrk7UXmL+MjN/OhUuZdN2J38axaIye4+btBqWEv04FLZm2PUjoeurbMu7hZXtGtR87t6Q8eG61kjGvkN+1QsoMjW6JMwF+cZeWkTKyRtWo4z1spH7X0UHvKbxISlKgkwcC75phRY3i5GHZBRz/ueWYFokjL9H4MMGaxjE+mMN+EFYtuGbkGjTxJSf9zQNpc/Nrxk2PAVTysKjFpVR1SG3+RZAqdWkXabegcIdfjeqoH5zIbmcX+Lx3zWSmZw==
Received: from PH0PR07CA0088.namprd07.prod.outlook.com (2603:10b6:510:f::33)
 by DS4PR12MB910612.namprd12.prod.outlook.com (2603:10b6:8:506::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 18:46:26 +0000
Received: from SJ1PEPF000037B8.namprd05.prod.outlook.com
 (2603:10b6:510:f:cafe::73) by PH0PR07CA0088.outlook.office365.com
 (2603:10b6:510:f::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 18:46:25 +0000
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
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 18:46:25 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 10:46:02 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 10:45:47 -0800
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
Subject: [PATCH v8 02/32] gpu: nova-core: vgpu: decouple boot state from the
 manager
Date: Fri, 18 Dec 2026 00:14:10 +0530
Message-ID: <96a94fc7aedc35bfd097409ed5d80b49f235e2d9.1797530386.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B8:EE_|DS4PR12MB910612:EE_
X-MS-Office365-Filtering-Correlation-Id: ed9c6636-dfea-4794-88b8-08df5c6e0db5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|1800799024|36860700016|23010399003|7416014|22082099003|18002099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261021123027099003|261028144727099003|261022113327099003|261021121427099003|261009223027099003|261026140227099003|261022105027099003|261026121527099003|261102123227099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: 3lvJFJpaiPh7glM4kicwfd4r50xS/rxAG/RcO6MvYddf1ssQL2daOlMGFFbVWn7WAYDYlVR+Xli1FKl6gXtDUQ/yDcs49Dm/5Dn3NFsAhQuSUoi9Kmp2wUV6kHsm3CzL7C+eWw1xy2Ian/9jKzF5XRB1Ls8kGpJM246UP/dhgmb2ZeEo9UmZL1y+EFTQMBmnXrsKFzJ5goZqaIO5BNUla4HAMTeNJKcoyyoGbE0uZMHPdIO98Qv8nC4NWhUYeLMDxM99bIHdbOFO+UgIuKLwTAJfRwfeFgsRRxUlvlLkW7kc6ljUFGB2bykKeLhWj4B+n219Gb0cyxyFb1e8gCc1SmRPBSOV0Ks7bAR1XaPKgUt0l0G+C4QxuAvv2DyN5/zUGdcCru/Zp7lwWy9zeSbuaOYHiXhriIfNbTV/qC8r4DBMMVNiQlJRK5NYyDkFVg2wN56dC0yqqaWzFlv/rhcWCl4iWOpyUMcDhO6bnrdyC1q4l8lI+1MX6QE+hYJUtWP/yZ51XRl/iMwckUUOFMrc6vbwVo12suTMO2hT50OKHSjQRLJx7WUUKWElGdXWSmz8ePWj6by7otj0dvq/sf66meUpkV3OAQfNmIn3g6RcxoDHYnQndvZDiFE7oQfzU5XvTqp0h98IH0QroYH0bZJi+tqKtLWHWzs4czbYQnR9qYXlqKHx2+EbRgSi1hIeNMXwi6A8DzUuvELEs++1f1MGmA==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(1800799024)(36860700016)(23010399003)(7416014)(22082099003)(18002099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261021123027099003)(261028144727099003)(261022113327099003)(261021121427099003)(261009223027099003)(261026140227099003)(261022105027099003)(261026121527099003)(261102123227099003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ojbSi7Riyl2Yc26c5fDQYE2GaP+SaYCsJSkh6JFSiFPO9H2BRXGNX6f5Jyn5CUy36zlWJE9VN3BLLrAnuoa6+C5mW3gC2S+8KqkqOI+pSNRU1rc1Xh3FLd4XWkf+cFuCN3xISdl5LEXIUYieq2Q4EVKqGwPMUIOXxJxmOAJzHP9SBAWB102L+gLZXWgNYQuIyWnTNCWS/Heo0kh2V2YDywX5nTvE3ouNzaq7AFfr9tOZmXo+DJuAvkYJ5xrld/l4SLW4k7BKM+0mAkrwCWbqEvlv0SpDctOdR2fw51TSazSCE2zytTYL/AaMSkM70r1GALEZ5LZD40Ocy1TwQiDiADjEqABkoft6uIciRgRKZz+lgCJ3Q9wAAb/aefK4vcM7xTfOT9perCFTRVgW7hFXxk6hyJZWDNkNnJLd4vHgTPboQMxi3ke3ZbDlBlhjdNSf
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:46:25.5770 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ed9c6636-dfea-4794-88b8-08df5c6e0db5
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B8.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB910612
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

GSP boot uses the detected vGPU mode to size firmware resources and
populate GSP_INIT. The mode must be available before resource allocation,
even when vGPU is disabled, but neither boot nor unload needs the runtime
manager.

Move state detection into VgpuState and store the result in GspResources.
Copy the state into GspBootContext, removing its dependency on VgpuManager
and keeping the state available throughout the firmware lifecycle.

No functional change is intended.

Cc: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/fb.rs              |  2 +-
 drivers/gpu/nova-core/gpu.rs             | 10 +++++-----
 drivers/gpu/nova-core/gsp.rs             |  4 ++--
 drivers/gpu/nova-core/gsp/fw/commands.rs |  2 +-
 drivers/gpu/nova-core/vgpu.rs            | 20 ++++++--------------
 5 files changed, 15 insertions(+), 23 deletions(-)

diff --git a/drivers/gpu/nova-core/fb.rs b/drivers/gpu/nova-core/fb.rs
index af9486572004..7efb22fa6568 100644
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
index 19bcb58dd0f8..74367db00230 100644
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
@@ -337,7 +337,7 @@ struct GspResources<'gpu> {
     /// Timer state - contains system timer offset
     timer: TimerState,
     /// vGPU state detected before GSP boot.
-    vgpu: VgpuManager,
+    vgpu_state: VgpuState,
     /// GSP runtime data.
     #[pin]
     gsp: Gsp<'gpu>,
@@ -439,7 +439,7 @@ fn drop(self: Pin<&mut Self>) {
                     sec2_falcon: &*this.sec2_falcon,
                     fsp: this.fsp.as_mut(),
                     timer: &*this.timer,
-                    vgpu: &*this.vgpu,
+                    vgpu_state: *this.vgpu_state,
                 },
                 bundle,
             )
@@ -498,7 +498,7 @@ pub(crate) fn new<'a>(
 
                 timer: Timer::setup(dev, bar, spec.chipset, fsp.as_ref())?,
 
-                vgpu: VgpuManager::new(pdev, spec.chipset, fsp.as_mut()),
+                vgpu_state: VgpuState::new(pdev, spec.chipset, fsp.as_mut()),
 
                 gsp <- Gsp::new(pdev, bar),
 
@@ -513,7 +513,7 @@ pub(crate) fn new<'a>(
                     sec2_falcon,
                     fsp: fsp.as_mut(),
                     timer,
-                    vgpu,
+                    vgpu_state: *vgpu_state,
                 })?,
             }),
 
diff --git a/drivers/gpu/nova-core/gsp.rs b/drivers/gpu/nova-core/gsp.rs
index e3cf675d013c..038316fa58a8 100644
--- a/drivers/gpu/nova-core/gsp.rs
+++ b/drivers/gpu/nova-core/gsp.rs
@@ -51,7 +51,7 @@
         fw::GspArgumentsPadded, //
     },
     timer::TimerState,
-    vgpu::VgpuManager, //
+    vgpu::VgpuState, //
 };
 
 pub(crate) const GSP_PAGE_SHIFT: usize = 12;
@@ -71,7 +71,7 @@ pub(crate) struct GspBootContext<'ctx, 'gpu> {
     pub(crate) sec2_falcon: &'ctx Falcon<'gpu, Sec2Falcon>,
     pub(crate) fsp: Option<&'ctx mut Fsp<'gpu>>,
     pub(crate) timer: &'ctx TimerState,
-    pub(crate) vgpu: &'ctx VgpuManager,
+    pub(crate) vgpu_state: VgpuState,
 }
 
 impl<'ctx, 'gpu> GspBootContext<'ctx, 'gpu> {
diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index 1bdc0c669309..8dda7f98df15 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -321,7 +321,7 @@ fn build_vf_info(dev: &pci::Device<device::Bound>, total_vfs: NonZero<u16>) -> R
     pub(crate) fn new(ctx: &GspBootContext<'_, '_>) -> Result<Self> {
         let dev = ctx.pdev;
         let chipset = ctx.chipset;
-        let vgpu_state = ctx.vgpu.state();
+        let vgpu_state = ctx.vgpu_state;
         let mut regkeys = KVVec::new();
         for entry in REGISTRY_ENTRIES {
             regkeys.push(entry, GFP_KERNEL)?;
diff --git a/drivers/gpu/nova-core/vgpu.rs b/drivers/gpu/nova-core/vgpu.rs
index 6b7e045acea8..344ad2311466 100644
--- a/drivers/gpu/nova-core/vgpu.rs
+++ b/drivers/gpu/nova-core/vgpu.rs
@@ -1,4 +1,5 @@
 // SPDX-License-Identifier: GPL-2.0
+// SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
 
 use core::num::NonZero;
 
@@ -30,13 +31,10 @@ pub(crate) enum VgpuState {
     },
 }
 
-/// vGPU state manager.
-pub(crate) struct VgpuManager {
-    state: VgpuState,
-}
-
-impl VgpuManager {
-    /// Creates a vGPU manager by querying SR-IOV and the FSP PRC vGPU knob.
+impl VgpuState {
+    /// Detects the boot mode, falling back to disabled if querying the device fails.
+    ///
+    /// Call after creating the FSP and before allocating GSP firmware resources.
     pub(crate) fn new(
         pdev: &pci::Device<device::Core<'_>>,
         chipset: Chipset,
@@ -51,8 +49,7 @@ pub(crate) fn new(
             VgpuState::Disabled
         });
         dev_dbg!(pdev, "vGPU state: {:?}\n", state);
-
-        Self { state }
+        state
     }
 
     /// Detects the vGPU state from the chipset, SR-IOV capability and FSP PRC knob.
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
