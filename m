Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2848606A339
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:02:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=s48bVISn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 10FB710E5FD;
	Mon,  7 Dec 2026 18:02:51 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011061.outbound.protection.outlook.com
 [40.93.194.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C2D7110E5FD
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:02:44 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tiysemSADFDPJmcujQg/IVnXI+SWRc+dudFOXDCmcTAtJhqlMVvgVrkjKQ/u8BffRdKPNLAEx0wqKo+ElLTMI3c7cXPvMNeoPO91xgvuWFI1kFVIRCQXclHXsN5xz6PYI4o3oW4qV3TLQOzEfFmjwCulEMnAzblnHXjXzzRvRjypZ5YYR9MtDefvMTYUOmPVD8SbUn1iA6XMceC1bh8q8OR0hgCgz+zUQ/xyspOzHtGkVDN3vH+lmzojmt4A3AKgctcijo6Mz3Q2j+qrBTlJ3HtmY7VF2EWXzeio2RrjD6SXv78PvC1jJ/n2pCqxkdt1Pu0/vAYBL6AyifmKp/fj7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UTzFWW9YMoZcjS0+eAPQvysAOY1Phq6Y5bHMwrJVjis=;
 b=eLOSM99mek9oFjhdzzs4eMZ8dOqb7y5+KQPOvgGM04QhB40kReigNMVm732nZg1aIISXfPCMoaJI7ky5KNkvhVpXmxB+DMBcWMcEK6r/6GAsM4Xek/Czh9rY3qcr8NiMO8LIy0AJgMMdfzlBlNxsJHUfV2Eqk7okmxQy+mQYC3UL2UHRY6xLbA4Nwg5bXQhe+O1938/ynj2RbaYdVTY2k6Hy+pAG59AyCwsvoXLALaM3hWdu+EWQST6v2vtEsLORQmqN00T34Agq78CrHGaRrfLQCbwRdypb1JD5vblSkqe3TzyCUU1Z89JxAdN5LqYhOuQI5CuMngWLAfUAS/qMmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UTzFWW9YMoZcjS0+eAPQvysAOY1Phq6Y5bHMwrJVjis=;
 b=s48bVISniy234TrNKtrgat//s2yq+Zat5UhmSkX8r+rkPocsGRe10EYk3pCGhA/LJNyVA2Lo3AtcwngeX5o9sRGn8TsZ8KyNZ3y69MVSuee2ZqMOQGQIxVcw1s41+JovKCOy2qh3M/9J9xSmzMOOcc4zFsl/hGN3+ybE+rrj3+yM/wOGn7e9qyVmxFGMIjGk86QjakowcOh4v8ZhQ/EXq8LkWRr20O/IuDQ9IuvGYc+Y6Nb2g3shhF30Il4tVySpgUC9Psq/U9kHUaknf96f5w9g/BPrfZetAwWzAOOn80orktB8O3Ijj2vNizxiobjbR3qIGSHTzY2oBtZiiRwjfQ==
Received: from MW4PR03CA0311.namprd03.prod.outlook.com (2603:10b6:303:dd::16)
 by DS0PR12MB999287.namprd12.prod.outlook.com (2603:10b6:8:424::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:02:36 +0000
Received: from SJ5PEPF000001EB.namprd05.prod.outlook.com
 (2603:10b6:303:dd:cafe::9a) by MW4PR03CA0311.outlook.office365.com
 (2603:10b6:303:dd::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 18:02:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ5PEPF000001EB.mail.protection.outlook.com (10.167.242.199) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 18:02:35 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:02:02 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:01:48 -0800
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
Subject: [PATCH v7 01/34] gpu: nova-core: populate VF information in GSP_INIT
Date: Mon, 7 Dec 2026 23:30:40 +0530
Message-ID: <d8218646f43ae8ad09c575827db4202c24b79e5c.1796642647.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EB:EE_|DS0PR12MB999287:EE_
X-MS-Office365-Filtering-Correlation-Id: 0a704d29-a496-464f-2638-08df548c45e8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|7416014|82310400026|18002099003|22082099003|10067099003|56012099006|261102123227099003|261022105027099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261021123027099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 9IhQXn5sKwj/6DpqHJkzV61rK0pAets9kCwk0DEwoRLQJ3W9uJSzhRVwuE6jNk5tiJQkbRfiAYdimfVyKELw2sgFbG3Mi9gjpTBLyyT5BNNQmOHcuIBl141mWvwFYim7US8VSj7p2tln0var5zhgk2vaz05pkuJFAMl5Znb0WiyzYeTsPEkQ3VqPGXsRZW0rOp2VLjrouWA0H4uUkqhDeMbtiV8EE5MAMmTuPmrwgQqxralTuJrEP058ZnS3leCw8e/GFJVIuX5piOSz/5vnr+Fs1bTHuu6buwdwoIGTZbgmmJyv58+mJvIIpMq9xlUUraeVjc8G9Bom5sZ8F8ynlTqebtkIVMcLd4E9cflSLOZ9ozgSIQWth13prN6CcDDkCX+h7FZRWvKq2xZ5sYc6bPdH1oXFV82bo7k3ux+0rOGXMaA3orCU45Rm22eKWv9WIGCdI1QMTHFO2wgEOKxjO+S56GaKD+GSbwlMVZRntw15kno5nzAlDHotfgemgSKoPs5Eqbns4TUciVsLyuZ9195xGnteF/SZ40VpjEOLBiV6onoYSurnPBDbSTnapE0Y1ulZMzZwiuA07QGrjwkrb3sRNF7Q8n57WQn86Fa1ki5Jp8Jfaa5lYwjmQsbc71wahp7LDIN69l9Dtu54Cpy+wy8y5eeuFspAdIdvYMVEqg0nIe68dK99uJuX4VwECPQHvhf5Z8gh4NS+6omTrAuE1w==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(7416014)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021123027099003)(261009223027099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: MiCjlBGSr2rxphJ0ErBI8H4aLRpMYnkI6WoJmULAbUKa0U/crniWvmtZd2cq/Vf/kjOnihT8msug4LfW4utv/i7rJIum+zZssdXYZXJF7+QMcjvpCjdn9/xlVW0+bQXBwTnUe1HXZlg2L0nhQsGtVFxkjj44RMUj4zm/IjqOAe/ugngJH9EwZtTTX6KkRXOkjUN1HLsEH5XLWhEl7ygE9vB4ykcofqy/gZgbhkL/x+yTj2DZtY+MO5BmGWHPdF1ZWbelRj51K4kbhZ3eLC7mSuQhlfvARxI2jGTieXGVBtJBuDTlUEOP5C0Fg1WiNTwTkv1xT+k/yNbGfErEjiQrgooNJCwoEoZoxttKh1O5jRteDghfphXbN7QWlmPnY8Es+eB3QqDBhcw0EwZAsu/WOqhNpYq9oM/fC5MybsEdQmRQSDpARuCCtI+dsC31tJ7A
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:02:35.4636 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0a704d29-a496-464f-2638-08df548c45e8
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EB.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB999287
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

GSP firmware requires the VF BAR layout to route interrupts and doorbell
events to individual virtual functions.

When vGPU mode is enabled, read the VF topology from the typed PCI SR-IOV
extended capability and populate the existing NVKV VF information schema
in GSP_INIT.

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/fw/commands.rs | 49 +++++++++++++++++++++++-
 1 file changed, 47 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index 1ed839f0eb15..6cfd6c48eac4 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -171,12 +171,24 @@ fn encode(&self, encoder: &mut Encoder) -> Result {
     }
 }
 
+bitfield! {
+    /// VF BAR address-width flags sent to GSP-RM.
+    struct VfInfoFlags(u64) {
+        /// VF BAR0 uses a 64-bit address.
+        0:0 bar0_is_64bit => bool;
+        /// VF BAR1 uses a 64-bit address.
+        1:1 bar1_is_64bit => bool;
+        /// VF BAR2 uses a 64-bit address.
+        2:2 bar2_is_64bit => bool;
+    }
+}
+
 nvkv_encode! {
     /// SR-IOV virtual function information.
     struct VfInfo {
         total_vfs: Key<u32, 0x0080>,
         first_vf_offset: Key<u32, 0x0081>,
-        flags: Key<u64, 0x1003>,
+        flags: Key<VfInfoFlags, 0x1003, u64>,
         first_bar0_address: Key<u64, 0x1050>,
         first_bar1_address: Key<u64, 0x1051>,
         first_bar2_address: Key<u64, 0x1052>,
@@ -238,6 +250,39 @@ fn new(dev: &pci::Device<device::Bound>) -> Self {
 ];
 
 impl GspInitRequest {
+    fn build_vf_info(
+        dev: &pci::Device<device::Bound>,
+        vgpu_state: VgpuState,
+    ) -> Result<Option<VfInfo>> {
+        let total_vfs = match vgpu_state {
+            VgpuState::Disabled => return Ok(None),
+            VgpuState::Enabled { total_vfs } => total_vfs,
+        };
+
+        let sriov = dev
+            .config_space_extended()?
+            .find_ext_capability::<pci::ExtSriovRegs>()?
+            .ok_or(ENODEV)?;
+
+        let mut vf_bars = sriov.vf_bars()?;
+        let bar0 = vf_bars.next().ok_or(EINVAL)?;
+        let bar1 = vf_bars.next().ok_or(EINVAL)?;
+        let bar2 = vf_bars.next().ok_or(EINVAL)?;
+        let flags = VfInfoFlags::zeroed()
+            .with_bar0_is_64bit(bar0.is_64bit)
+            .with_bar1_is_64bit(bar1.is_64bit)
+            .with_bar2_is_64bit(bar2.is_64bit);
+
+        Ok(Some(VfInfo {
+            total_vfs: u32::from(total_vfs.get()).into(),
+            first_vf_offset: u32::from(sriov.first_vf_offset()).into(),
+            flags: flags.into(),
+            first_bar0_address: bar0.address.into(),
+            first_bar1_address: bar1.address.into(),
+            first_bar2_address: bar2.address.into(),
+        }))
+    }
+
     /// Creates the request for `dev`.
     ///
     /// The registry keys are [`REGISTRY_ENTRIES`], plus `RMSetSriovMode` when `vgpu_state` reports
@@ -273,7 +318,7 @@ pub(crate) fn new(
             host_arch: HostArch::host().into(),
             bus_device_func: u64::from(DomainBusDevice::new(dev)).into(),
             regkeys,
-            vf_info: None,
+            vf_info: Self::build_vf_info(dev, vgpu_state)?,
         })
     }
 }
