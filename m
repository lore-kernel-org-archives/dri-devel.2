Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17639606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:47:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Z/eBovaQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4330E11323F;
	Thu, 17 Dec 2026 18:47:48 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013038.outbound.protection.outlook.com
 [40.107.201.38])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 30B5C10F041
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:47:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xZIqVl9Da6fJa0ggiLa4BQIqU3CYzQbkMbxasLO8Yfxe6EH+BpQwX10oOcMm+oFQJnL+z1fxQR3HlXjgBSG3R26AJLCdtoda6vjFN20x3DQP2EUfRjy+U579vGgxFfTxieZ7bVUPHmGwiJMzoY4BLMDI33MYP5e7Qik91sLG3sKD1TDxXgoD0cEcltBPaWsjqY7Eyn+EGlMITu8GSUnGvNDk3npY1H5M9V2tXtbnZW46D6U4+awJpcgvR81xWrD0FzX5TXefsv4paw146iMmRJS4K8yAlZd1Tbxj95w3abYm/4HJh41dddp+a3cehGmqorJp9/LtNLjijVZHPMI4tQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/00r1Pz6tu9GNpfAhhsU/UNuKtfAVWwQDbwkEeEcOwY=;
 b=Y5+o+YqwpJtgj2snKOuTVn7cRYqYmfKyrISFwsAc6cJq7IYEgZlLYkVVdjlvT4c7zBfq3JVrxUWjh92TnE6yTrul9fEq2+H0yQ4lHLopvJ165pmwkonHV2vAGZArH6Nea4wpcrK9NqPx6vxPlhkCUYjnO1nIvZIdghGogypB7mAl74agIsxeHMUmdhYny59nu6VQ2BnvfNP0RViMM3NZoDlAdz1jvNsF8uQ3T/AaCQ0XKhaRE05+cuxJwTGwwg6htvGNUoHPTDijmV2v2tq4ZVg4p+gDnLbJPronUPIHbR8lrAhHKnRSE3ah0+gHS4TLoxidam53PU8sXBJQDtZ71A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/00r1Pz6tu9GNpfAhhsU/UNuKtfAVWwQDbwkEeEcOwY=;
 b=Z/eBovaQw0qe+9lstzrCPg+aE5wM9ECn34ML32im+Lg3wRCNUmE+vSJmb8UpK0MYgg2vieKIlXa8vO2JEi2X+aiBv61ebcL3HJupc3rk6IygpvCo2sN9ORMttpd3091uuQpgyiPTuTS/xNYj9W7gDcJt/h9A2SYuIQ7QBwpv9jtIBr4RYdcNROhlXUQXA/bLv5+Y9XJeNMBuKlKY86UTzE8XW++XcDFl/WR0y0X2UfFflVFabLRNeXlBTfDgiNRFfQwlWUNY2FJ7JnsMDp+1MDmWa0PNwza2heZldjxY0o4AzqEqLUXgNSeAtAS9A4E7ydKnDO3fZZpabv+zxEGvZg==
Received: from BYAPR06CA0010.namprd06.prod.outlook.com (2603:10b6:a03:14b::24)
 by DS2PR12MB941259.namprd12.prod.outlook.com (2603:10b6:8:3c2::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 18:47:29 +0000
Received: from SJ1PEPF000037B5.namprd05.prod.outlook.com
 (2603:10b6:a03:14b:cafe::33) by BYAPR06CA0010.outlook.office365.com
 (2603:10b6:a03:14b::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Thu, 17
 Dec 2026 18:47:29 +0000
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
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 18:47:29 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 10:47:00 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 10:46:45 -0800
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
Subject: [PATCH v8 06/32] gpu: nova-core: vgpu: reserve the 48-VM WPR2 heap
Date: Fri, 18 Dec 2026 00:14:14 +0530
Message-ID: <d3ecbc6a6fc1b71ffc54703f11031d02880e0fcf.1797530386.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B5:EE_|DS2PR12MB941259:EE_
X-MS-Office365-Filtering-Correlation-Id: f8921478-158c-4e7d-7604-08df5c6e3394
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|7416014|82310400026|23010399003|36860700016|22082099003|18002099003|10067099003|261021121427099003|260925021911599003|260925022911599003|261021123027099003|260925021311599003|261022075727099003|261026140227099003|261102123227099003|261022105027099003|261028144727099003|261009223027099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: D1jXr0QfMXCpQY4o/V5zzP8GxXJ9C+P7jL2HlvMAinsm/IGGFeWqUc29RIz6hU7XaoVjvuopYBImUjnHSKsEfpyp9yOLWHGUCntMq0w8j0KCQ5vB974HsFMZF6RIpr+SdX6b2hJOXEqR74VjOsFsTkaG6gt08LyG/D0/sNNPBg3k8lS88FxHRcwT6js8ETVtNkLy/mJIjnzU9Qq2WLj+PZR6kamIDEtkzMAwj0fggxbCa1AZlD1RHp6mIYfPztud1WavU1rY2gmdmMdhbZ8AzKhRwO5M105dkzaHvGVEY/G/LyUfF+uzdLPKHI+IukJa5VL1Q794h9KGJWTELPIoPb+rHho5XK834k4wmivI4URvU49vVM3o+tExuy5sDtjL+wvWf+UqMOx2QZyh63phmjOwBE24XEZfv2c5qu/FGgu3ceJHtJ/HuSq7gouTtUnuyl136eLBuuTiexWND3O12cNQhDJzzgLkTtK55NV1ZdP2I1hcGG3RYke87SrBn0pmqmlQ8CH3xd1K1sjKtbqXK67qeUaf/zjdB1h0FKaXc3PgSBPLzofTYfnb+BBxy4yomiPl6aYoQ5jkro67scLv1IDSkIjmoHTRYQfbwux5GT13vOZ6Weyv0+/lvJ90tl3QE/ufDa0wgqBJkT6JpWxruqCGjngAwL1fvybeOR5peUiW4S+Urx4YfdZwb8/ete3Z
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(7416014)(82310400026)(23010399003)(36860700016)(22082099003)(18002099003)(10067099003)(261021121427099003)(260925021911599003)(260925022911599003)(261021123027099003)(260925021311599003)(261022075727099003)(261026140227099003)(261102123227099003)(261022105027099003)(261028144727099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: qptzIsv5Si2V4Q2ctlZmldgg3JQ4b2ohUL+Gokfv7+9osInQKFWnS3pDvs38ZkIfqXjrk7hTg5mekVol1vNFetEW94ODbyhrr0Uhq0T7WsoUc+eMrlUKqApmHgLLJxSen2HqwkwKNcfrGiKJV8uAEWhjiv6JjOXnN4w04vjQAAI0JUVH6Dlg29zaMWAFmX0DP36FbxawG6ElU1kDaAcpTFkZl7GrVG3ZP7k7GbdCyqVfEvKNqx6ov5Y5YdjKUL1Hz8ioofr1uTbqh824tsgkzwjt3CAbsNWFDJ46YZEGUCmNkprz/vMFvIukb01GwupdLHMk1HU7Yshf6OcO+tRL8ervPmzytCvx3L73yydV3K6W0/FJq3WpUyfQN1XG+A+/jPtgEO1HIw8m00VLjicPNLMGo+l98zm41sCSsUcdiACPuRFlDBAbgj54PF51nIbA
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:47:29.1167 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f8921478-158c-4e7d-7604-08df5c6e3394
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B5.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB941259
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

GSP-RM needs the larger r000 vGPU WPR2 heap on devices that
advertise more than 32 VFs. The default heap is too small for the 48-VF
GB202 configuration and GSP-RM fails to start.

Select the firmware-defined 48-VM size from the detected VF count while
retaining the default size for configurations with 2 through 32 VFs.

Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/fb.rs                      | 2 +-
 drivers/gpu/nova-core/gsp/fw.rs                  | 7 +++++--
 drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs | 1 +
 3 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/nova-core/fb.rs b/drivers/gpu/nova-core/fb.rs
index 7efb22fa6568..c271f45cb884 100644
--- a/drivers/gpu/nova-core/fb.rs
+++ b/drivers/gpu/nova-core/fb.rs
@@ -302,7 +302,7 @@ fn wpr2_heap_params(ctx: &gsp::GspBootContext<'_, '_>, fb_size: u64) -> Result<(
         ),
         VgpuState::Enabled { total_vfs } => (
             u8::try_from(total_vfs.get()).map_err(|_| EINVAL)?,
-            gsp::LibosParams::vgpu_wpr_heap_size(),
+            gsp::LibosParams::vgpu_wpr_heap_size(total_vfs.get()),
         ),
     })
 }
diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index 0b1b5b2db424..2f074a35572a 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -144,8 +144,11 @@ pub(crate) fn from_chipset(chipset: Chipset) -> &'static LibosParams {
     }
 
     /// Returns the WPR heap size to reserve when vGPU is enabled.
-    pub(crate) fn vgpu_wpr_heap_size() -> u64 {
-        u64::from(bindings::GSP_FW_HEAP_SIZE_VGPU_DEFAULT)
+    pub(crate) fn vgpu_wpr_heap_size(total_vfs: u16) -> u64 {
+        u64::from(match total_vfs {
+            2..=32 => bindings::GSP_FW_HEAP_SIZE_VGPU_DEFAULT,
+            _ => bindings::GSP_FW_HEAP_SIZE_VGPU_48VMS,
+        })
     }
 
     /// Returns the amount of memory (in bytes) to allocate for the WPR heap for a framebuffer size
diff --git a/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs b/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs
index 2d25cc39b323..b557c6959970 100644
--- a/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs
+++ b/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs
@@ -84,6 +84,7 @@ impl<T> ::core::cmp::Eq for __BindgenUnionField<T> {}
 pub const GSP_FW_HEAP_PARAM_SIZE_PER_GB: u32 = 98304;
 pub const GSP_FW_HEAP_PARAM_CLIENT_ALLOC_SIZE: u32 = 100663296;
 pub const GSP_FW_HEAP_SIZE_VGPU_DEFAULT: u32 = 609222656;
+pub const GSP_FW_HEAP_SIZE_VGPU_48VMS: u32 = 1436549120;
 pub const GSP_FW_HEAP_SIZE_OVERRIDE_LIBOS2_MIN_MB: u32 = 64;
 pub const GSP_FW_HEAP_SIZE_OVERRIDE_LIBOS2_MAX_MB: u32 = 256;
 pub const GSP_FW_HEAP_SIZE_OVERRIDE_LIBOS3_BAREMETAL_MIN_MB: u32 = 88;
