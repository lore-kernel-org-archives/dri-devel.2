Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B36606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Mk8TrOZ/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B60B4113935;
	Fri, 18 Dec 2026 18:03:03 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012061.outbound.protection.outlook.com [52.101.48.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 91D8E10F241
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:02:39 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xhj3YRWiPk2xodvrZGZWTXW9wKUDTDGlanpwueCwGXtmbolUfyIMKv1BtNwVt1BiBzI4ywYZEcqvCI20UW1aE0i5AW2lrbPBZgpWvVfhMNpqf53Ik11tqSQ88rvV+9BfOyunGMKQagZ8nCCrCPIWTem015J9YmQuYuYXfsVwx09WJjtSW0WtBCdvzzJprqm/5xxKEgUsi04mFtoWk1FjFZAlqbypTmjlwzStyshDk1vw7urnicetBdcWHq3tFqeEt1sdJu9TbYtbDCiJbizQLLut2yH7q3OceWlGwpW0GYUx0Js47o8yC6pY22x3W0Pk9nWpJKVBqElZaNwIg6v1KA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kmbRlzutLSZvg2G4pImz9/5yigfLP8qU7l/3m1iYy/o=;
 b=MCM2tbzM/21t3luKTRtdkMoKRpAHvYEz5PybIDa3j0NhUwt7SX5CsfJsq2iZc8NVKMnBJMjBlT6S/19RsoZUHd9tk3gc15LhsQXtmOGVBoRjoN/7Ne58UVGYSCg9wx9UMMT9zBNqKydfLxeQNDNyR4j5OLALpJznj+pBqx5vS+KUVHiAKm7G2pO7Ym7rddRoHL1NYpeCJvfJoHppndoT7tUEn5+2WSVHG8LDHIIy9KrcbmxAnsnh+jzqDg6EzAypm8hIQCNqQNNq7FFLSOiK5P/1bLoIskZlN3q/Ww4eyG/Cs34iHdbo+sArEreAnh1eTg4zVFbbIxJ3ISrkTbBoXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kmbRlzutLSZvg2G4pImz9/5yigfLP8qU7l/3m1iYy/o=;
 b=Mk8TrOZ/oytQLRLfvn5/tMxbC2CbRn5pFx2AByuyIQ/jOZ3+jMg0rCJStJRSDPgPAHCEOTiXvt40Ymwunn48tnXgL7xy0QLXvfYFemvqXaCtg12JLxzEUG7pxsPNF1kuPW5WpbeRX6V9lmsIqj8cqZF3g22IWW3a0n2rNctZT/qoUGhYT4ud7p5/L6kYuEBqGAMqRxm2Z+ZNUZJHkqZIN7oi3lQ8JCau/vDMWhY0O8Leg8lZB14mR6My8b2rUOOqrRkg4a/zvuMuzbq9yWtYa8IggTLEa9v+WZ9BfwHQ9sF8O1crUZR0Mb2NPiNQfJqxZ7SijPiYDe9qDblp4BT0Dw==
Received: from DS1P221CA0003.NAMP221.PROD.OUTLOOK.COM (2603:10b6:8:451::12) by
 PH7PR12MB5831.namprd12.prod.outlook.com (2603:10b6:510:1d6::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 18:02:33 +0000
Received: from DS2PEPF00006E22.namprd05.prod.outlook.com
 (2603:10b6:8:451:cafe::a7) by DS1P221CA0003.outlook.office365.com
 (2603:10b6:8:451::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 18:02:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 DS2PEPF00006E22.mail.protection.outlook.com (10.167.23.215) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 18:02:31 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 18 Dec
 2026 10:02:02 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 10:02:00 -0800
From: Simon Song <xinmengs@nvidia.com>
To: <dakr@kernel.org>, <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>
CC: Zhi Wang <zhiw@nvidia.com>, <alex@shazbot.org>, <jgg@nvidia.com>,
 <yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
 <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
 <alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
 <ecourtney@nvidia.com>, <cjia@nvidia.com>, <smitra@nvidia.com>,
 <kjaju@nvidia.com>, <alkumar@nvidia.com>, <ankita@nvidia.com>,
 <aniketa@nvidia.com>, <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <boqun@kernel.org>,
 <daniel.almeida@collabora.com>, <tamird@kernel.org>, <work@onurozkan.dev>,
 <jgg@ziepe.ca>, <bhelgaas@google.com>, <kwilczynski@kernel.org>,
 <dri-devel@lists.freedesktop.org>, <peter@colberg.org>,
 <xinmengs@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
 <linux-mm@kvack.org>, Lorenzo Stoakes <ljs@kernel.org>
Subject: [PATCH v6 3/4] gpu: nova-core: publish typed SR-IOV PF APIs
Date: Fri, 18 Dec 2026 10:01:34 -0800
Message-ID: <20261218180138.3970518-4-xinmengs@nvidia.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261218180138.3970518-1-xinmengs@nvidia.com>
References: <20261218180138.3970518-1-xinmengs@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail201.nvidia.com (10.129.68.8) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E22:EE_|PH7PR12MB5831:EE_
X-MS-Office365-Filtering-Correlation-Id: 952ba7f3-68cc-433d-1a6e-08df5d311644
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|7416014|1800799024|23010399003|36860700016|11063799006|56012099006|6133799003|18002099003|22082099003|261021121427099003|261022113327099003|261026121527099003|261022105027099003|261026140227099003|261021123027099003|261028144727099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: D5mJLF9Lk4HivE9Y+yYfbh4JFBkPiNU1Ncu2vvk0RyBKnuAwKVhUtRs/ouG/w1/hNnxQdDQHup2DnP41AP1/jdyCSKbGXXVQEgFgvQ+hTfkgspGiKuMmOivh9vtxsfN6A7Ea0dXhGWDcF4HIqF9xhlt1PzEGEMgyrvL/8vEDzWMkeH0CgOFlXykv5RHf0mPPDwfGFjFNIyi6vx8paNalZ2x/iK6V5gC3l55ng3e3Az8f3m/l/8+FV3nb2Qvdny9liG+zHD67fS186GuUa7/aNmrTfC+hKhpIR57LgBIwmUqmuvluGDbWkB6bLz/386FwR3VPnjQW7+GRCoy/byB6zEBcTqJc3oFR2No27Csvj5yKqKlKNFqvuCvc8N17opGVeIdjcboH0HpXmHEWhaDThA+F5Wpfp5jXUy5NIfxpeMg9HK0HbzuYqzMWfB0XBKB/gYttLQvtRCxUkAjkB9UxQJKoNGchfug6l+jApSOVCFNpRwp0riij2konszs9JAdwIuFkMdth4GGXp7eJKBh/oDr20c8gMUqIl/Baq/a1PANzTlMZadf1xkQMo7PC6fazGfAmvnF42aR22o5F2SNOR/AUrzILQysKe1JTdxHL7ZRwc0Kq4vTKWjGkFC3mGutMLppCb83ohOA7wN5iHI5nsAQFcTCwetj/AQxICFLe7oI3NJ72TlitkFEe8z8S8VEAZkCfqxx00fTxhjMrO0XfbQ==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(7416014)(1800799024)(23010399003)(36860700016)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261021121427099003)(261022113327099003)(261026121527099003)(261022105027099003)(261026140227099003)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: PkSFqU6y0pdJYoFTlwyey1D88IucpVQ9kWg75VngwhIqxf1IyyHKqgZLuV5KcFMcePqdBbCR8/l/o1Z50Yeli1ffWR6z47PL8HOgPR4Y51icjeLa/x9w/tza5T+6nCUTvOtX1F8HYC3HktnBcsyxbHOZfcrAIJSeL9Om2EQ5LgXhR4cS4yDIGEEtRVyj6rMO+oIjbtyYxeRVHE6fyWF4FlmQ1Jple9538wQ+Ip/nde2bh6ol9Gpe2JM6zGeEWiqJBvfycWTvG3D/4Fl9V1XacA2CdvN6CLNKM6yeZ2sHDC2BPbP32/tmSWUipKmizpnr3CWfn8C/zNC5D039U69ZmEpXg7jX1OU2XT+lteIUjC/lYpSptylJPZRZYNFLTgqxY/9Ux8fTrdRyOyKPXWCTITad/hUYfSgHriXXS6orLguZ9rl10nG/IdzB/rhTWWdb
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 18:02:31.7255 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 952ba7f3-68cc-433d-1a6e-08df5d311644
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00006E22.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5831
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zhi Wang <zhiw@nvidia.com>

A VF driver cannot create, reset or close the vGPU of its VF itself,
because only nova-core, the driver of the PF, owns the firmware
interface.

Publish these operations to VF drivers as typed SR-IOV PF data, and
enable and disable the VFs through the SR-IOV callbacks. Refuse to
enable VFs when the PF booted without vGPU mode, because the firmware
has not set them up.

Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Simon Song <xinmengs@nvidia.com>
---
 drivers/gpu/nova-core/driver.rs        | 38 +++++++++++-
 drivers/gpu/nova-core/nova_core.rs     |  3 +-
 drivers/gpu/nova-core/vgpu.rs          |  1 -
 drivers/gpu/nova-core/vgpu/vgpu_api.rs | 83 +++++++++++++++++++++++++-
 4 files changed, 119 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/nova-core/driver.rs b/drivers/gpu/nova-core/driver.rs
index bc32f7c48fd6..c17e76192f1c 100644
--- a/drivers/gpu/nova-core/driver.rs
+++ b/drivers/gpu/nova-core/driver.rs
@@ -21,7 +21,8 @@
 
 use crate::{
     api::NovaCoreApi,
-    gpu::Gpu, //
+    gpu::Gpu,
+    vgpu::vgpu_api::NovaCoreVfApi, //
 };
 
 /// Counter for generating unique auxiliary device IDs.
@@ -32,6 +33,10 @@ pub(crate) struct NovaCore<'bound> {
     #[allow(clippy::type_complexity)]
     #[uses('gpu: invariant)]
     _reg: auxiliary::Registration<'gpu, ForLt!(NovaCoreApi<'_>)>,
+    #[allow(clippy::type_complexity)]
+    #[pin]
+    #[uses('gpu: invariant)]
+    _vf_registration: pci::VfRegistration<'gpu, ForLt!(NovaCoreVfApi<'_>)>,
     #[pin]
     #[uses('bar1)]
     pub(crate) gpu: Gpu<'bar>,
@@ -130,6 +135,10 @@ fn probe<'bound>(
             },
 
             _: {
+                if pdev.is_virtfn() {
+                    return Err(ENODEV);
+                }
+
                 pdev.enable_device_mem()?;
                 pdev.set_master();
             },
@@ -164,6 +173,12 @@ fn probe<'bound>(
                 Ok(())
             }),
 
+            // SAFETY: The registration is stored in `NovaCore`, this driver's bus device
+            // private data.
+            _vf_registration <- unsafe {
+                pci::VfRegistration::new(pdev, NovaCoreVfApi::new(pdev, gpu))
+            },
+
             // SAFETY: `NovaCore` is dropped when the device is unbound; i.e. `mem::forget()` is
             // never called on it.
             _reg: unsafe {
@@ -180,4 +195,25 @@ fn probe<'bound>(
             },
         })
     }
+
+    fn sriov_enable<'a>(
+        _dev: &'a pci::Device<Core<'_>>,
+        this: Pin<&Self::Data<'a>>,
+        token: pci::SriovEnable<'a>,
+    ) -> Result<pci::SriovEnabled<'a>> {
+        // Without vGPU mode, the firmware has not set up the VFs.
+        if this.gpu().vgpu_manager().is_none() {
+            return Err(ENODEV);
+        }
+        token.enable_all()
+    }
+
+    fn sriov_disable<'a>(
+        _dev: &'a pci::Device<Core<'_>>,
+        _this: Pin<&Self::Data<'a>>,
+        token: pci::SriovDisable<'a>,
+    ) -> Result {
+        token.disable();
+        Ok(())
+    }
 }
diff --git a/drivers/gpu/nova-core/nova_core.rs b/drivers/gpu/nova-core/nova_core.rs
index 4c82eb86aa9f..b8bcea468f1d 100644
--- a/drivers/gpu/nova-core/nova_core.rs
+++ b/drivers/gpu/nova-core/nova_core.rs
@@ -35,9 +35,10 @@
 
 use debugfs::DebugfsData;
 
-#[cfg(CONFIG_PCI_IOV)]
 pub use vgpu::vgpu_api::{
     NovaCoreVfApi,
+    NovaCoreVfApiHandle,
+    VgpuInstance,
     VgpuTypeInfo, //
 };
 
diff --git a/drivers/gpu/nova-core/vgpu.rs b/drivers/gpu/nova-core/vgpu.rs
index 21f218299f98..da02c93a8142 100644
--- a/drivers/gpu/nova-core/vgpu.rs
+++ b/drivers/gpu/nova-core/vgpu.rs
@@ -42,7 +42,6 @@
 mod hal;
 mod instance;
 mod scrubber;
-#[cfg_attr(not(CONFIG_PCI_IOV), expect(dead_code, unreachable_pub))]
 pub(crate) mod vgpu_api;
 mod vram;
 
diff --git a/drivers/gpu/nova-core/vgpu/vgpu_api.rs b/drivers/gpu/nova-core/vgpu/vgpu_api.rs
index af88407178fa..c0ac264f899f 100644
--- a/drivers/gpu/nova-core/vgpu/vgpu_api.rs
+++ b/drivers/gpu/nova-core/vgpu/vgpu_api.rs
@@ -8,7 +8,8 @@
 use kernel::{
     device,
     pci,
-    prelude::*, //
+    prelude::*,
+    types::ForLt, //
 };
 
 use crate::{
@@ -59,8 +60,12 @@ pub struct NovaCoreVfApi<'gpu> {
 }
 
 impl<'gpu> NovaCoreVfApi<'gpu> {
-    #[expect(dead_code)]
-    pub(crate) fn new(gpu: &'gpu Gpu<'gpu>, pdev: &'gpu pci::Device<device::Bound>) -> Self {
+    /// Creates the PF services that VF drivers access through the VF registration.
+    pub(crate) fn new<'res: 'gpu>(
+        pdev: &'gpu pci::Device<device::Bound>,
+        gpu: Pin<&'gpu Gpu<'res>>,
+    ) -> Self {
+        let gpu = gpu.get_ref();
         Self {
             pdev,
             cmdq: gpu.cmdq(),
@@ -81,6 +86,19 @@ fn gfid(&self, gfid: u32) -> Result<Gfid> {
 }
 
 impl NovaCoreVfApi<'_> {
+    /// Obtains the enabled PF services for a bound VF.
+    pub fn handle(vf: &pci::Device<device::Bound>) -> Result<NovaCoreVfApiHandle<'_>> {
+        let handle = NovaCoreVfApiHandle { vf };
+        handle.with(|api| {
+            if api.is_available() {
+                Ok(())
+            } else {
+                Err(ENODEV)
+            }
+        })?;
+        Ok(handle)
+    }
+
     /// Creates and boots an instance for a one-based VF ID.
     ///
     /// `sbdf` encodes the VF address as `(segment << 16) | (bus << 8) | devfn`.
@@ -151,3 +169,62 @@ pub fn reset_instance(&self, gfid: u32) -> Result {
         Ok(())
     }
 }
+
+/// Access to PF services for the lifetime of a VF driver binding.
+///
+/// The PF's registration keeps these services available until VF removal
+/// completes and is dropped before the GPU resources they borrow.
+pub struct NovaCoreVfApiHandle<'vf> {
+    vf: &'vf pci::Device<device::Bound>,
+}
+
+impl<'vf> NovaCoreVfApiHandle<'vf> {
+    /// Borrows the typed PF services for a single operation.
+    fn with<R>(
+        &self,
+        f: impl for<'borrow, 'data> FnOnce(Pin<&'borrow NovaCoreVfApi<'data>>) -> Result<R>,
+    ) -> Result<R> {
+        self.vf
+            .vf_registration_data_with::<ForLt!(NovaCoreVfApi<'_>), _>(f)?
+    }
+
+    /// Creates and boots an instance that closes when dropped.
+    ///
+    /// The arguments have the same meaning as in [`NovaCoreVfApi::open_instance`].
+    pub fn open(&self, gfid: u32, dbdf: u32, vm_pid: u32) -> Result<VgpuInstance<'vf>> {
+        let type_info = self.with(|api| api.open_instance(gfid, dbdf, vm_pid))?;
+        Ok(VgpuInstance {
+            api: Self { vf: self.vf },
+            gfid,
+            type_info,
+        })
+    }
+
+    /// Resets an active instance and scrubs its guest VRAM.
+    pub fn reset(&self, gfid: u32) -> Result {
+        self.with(|api| api.reset_instance(gfid))
+    }
+}
+
+/// An active instance whose teardown runs while its VF driver remains bound.
+///
+/// Dropping this guard may sleep while firmware teardown completes.
+pub struct VgpuInstance<'vf> {
+    api: NovaCoreVfApiHandle<'vf>,
+    gfid: u32,
+    type_info: VgpuTypeInfo,
+}
+
+impl VgpuInstance<'_> {
+    /// Returns the assigned PCI IDs and BAR1 aperture size.
+    #[inline]
+    pub fn type_info(&self) -> &VgpuTypeInfo {
+        &self.type_info
+    }
+}
+
+impl Drop for VgpuInstance<'_> {
+    fn drop(&mut self) {
+        let _ = self.api.with(|api| api.close_instance(self.gfid));
+    }
+}
-- 
2.43.7

