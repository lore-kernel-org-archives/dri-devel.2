Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 652D2606A68C
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:34:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tM79lkPD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C0F2D10FF0C;
	Wed,  2 Dec 2026 08:34:21 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010026.outbound.protection.outlook.com [52.101.201.26])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E3E6710FF0E
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 08:34:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=flMvgBSmDpvdZjiDjBTIoVvfz3hARGKQ1WTwWHGhMhL3I+HS+zexAa6NQ3S/KiOXQpb5sBmQO8UyXHmAX6e7ThVJkyn4kbq2/acKXAD5EFPJ4BCNFC6yhV5lTl5KnZLxJNqkvXqADAi2dz2ryndKN0PzihpwdHi9k5WQ3QsG9naolMEmjoMASsAY11jgW763F3/YmiUJyq+FnTauDVVjGbDQSVMWAAxjNn611GQxNx2shQM3YZlXGwXfGk2jnZdnDDujj/CAdGAcLpn+C5TTnSsakVH5Mcvs/INQ1DUvO7vX9CuuL357oinbMNn71Cn1oNWZVCaLCjhC6Ja5hLz5lQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r70NT4x2nOG4CoDs8IXe73gesSvEiRRE9S+evA3omjs=;
 b=kVWmcYOc3eFI68158AhuE6TTbg3TmGb3VRfBmGmB36crE0+H6to8OO+i62eTnhIwXALeAgU4IYz+/GZsA1oDW2LuaxxnxsN2NGesVw8Bwr4MtwQAYR5+TyuSAkrWUVtQfIopy+g03OXBI6I80qmDOwxlDfPm1qd0UbThk8ckkaafXzCcCxLT4AzhrXj8ehDa3gP8LT0JNN9L4BzXUFHux1pO3pkeRp1z2vYHw7H+UenaQfihhY1FxG2EYDnStj+Y78/42Weiy9xOoGLIPa+RHQmwX4zCS3I7LmfzyrNqqh6JwSDqKU8Pj5wL81VBK9BCmH81xy8VSwxoYWSxXFgcUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r70NT4x2nOG4CoDs8IXe73gesSvEiRRE9S+evA3omjs=;
 b=tM79lkPDdyc/Jza7A2lY92VGTXIBwsYu0pJlLFCDuaVfLrS7aYrNFQCh0yGEfUAnXdm42TbOeboa/tOhTlyj5+2lHiqrjnhnBeBhOAUYVsed7fBgre0SP0uzdmG3RHQiUbi7twFRUIG4XD0zNQZ5vmi8XSVEd7x817K/A2phK4kY7s8pr5JviGiwf/Ef3F42SWkDwKKpIsIAMmGjllYtKCxknZ6DWoB5by6zzd0HT4lhoo5eni6PZsv1eyaT1cZEvSfi6tsUi+s+5VqKN1eWty5ktgMiLC0IL9v/Mi5H4cnjJrUen8gbDgHfbJZTN5ax695z6eG7IkHxtID3uAUYyA==
Received: from BN9PR03CA0735.namprd03.prod.outlook.com (2603:10b6:408:110::20)
 by SN7PR12MB8769.namprd12.prod.outlook.com (2603:10b6:806:34b::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 08:34:09 +0000
Received: from LV8PEPF00000059.namprd02.prod.outlook.com
 (2603:10b6:408:110:cafe::e) by BN9PR03CA0735.outlook.office365.com
 (2603:10b6:408:110::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Wed, 2
 Dec 2026 08:34:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 LV8PEPF00000059.mail.protection.outlook.com (10.167.245.133) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 08:34:08 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 00:33:54 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 00:33:40 -0800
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
Subject: [PATCH v6 07/34] gpu: nova-core: vgpu: reserve the 48-VM WPR2 heap
Date: Wed, 2 Dec 2026 13:58:31 +0530
Message-ID: <587d8e85e7c233bb5cee6e58a856c8b11c3b1e60.1796191007.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF00000059:EE_|SN7PR12MB8769:EE_
X-MS-Office365-Filtering-Correlation-Id: 56a9d43d-6b1a-4f19-77d7-08df504f08d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|7416014|376014|22082099003|18002099003|10067099003|56012099006|260925021311599003|260925021911599003|260925022911599003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261022075727099003|261026140227099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 8hqTG5pdMfHt8KCUabRw86zR+2HmE/URNztMs2rPjZnaW32Ef3BvS2bsMBPfEN0sw+msF2zsDPObp4iY30IDIMS7WyoJxu5L+7gAfCjv9Et7kNkmDHOzRUzwxBmdqc/+BE7cpAG6Pib7z/Lcn+DX8vCLlIjyo51gFRCvGjTztLCj8e8kn1OqVak3cY7GQsMvqI20HUPiiOMvOcKyi600DEPq6Nyex/r1rTLKOaB6J56h6Zz/xK6j2kI/FNk1jj9Cha1gQu7ctI8zaVWeWqzXBXV1I/43HQXZsMEl+y9mBAW7PZcvP6C4x/VlSjU7UZ43aoz3RM7P7aofmAE0UTUVy4ZMMeNcKzuErGmlzt4EJQCszJ30CRLCOB5ctkTIvHMaFvvFq+nlqznh0Ui0mf1e5UyRQnqp4B6UY59izPHcHlK5svDORcVTHG/DaY5BDQXuHPm7xaHBlTpTu9wwJNPJiC3nXZTlY1FDlf4KjDcE38QKwYPvIxJnfPYhnp8lu3qwlm8xLr4vYKpHwDog2y+z2n/CC5sgiv4ovgDwMimNojisYdgISUnDVToE4lsbfElyywf3upOMxPHFbcJppzcyQhsAAoTuAaDRZhveGF2rY81Rb1bR7PcrYeAynBWDVLiPTKfi0V5m2PpW9rgyV9DXubj22Nf7Baueyr7ryalDqAzGX7LSOBCzZsbpxKtMq03KpaSdm5nNTFXPH4tASNZRnA==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(260925021311599003)(260925021911599003)(260925022911599003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022075727099003)(261026140227099003)(261009223027099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: LggYB5oIcLuTE+aCqok1VF/oE+2tZ2RTzUsZdhQ+fxmKUJo5kSR8YPEs6GFlgHEu3cXa6Wn7QtJNuImgFLhhf/XP4ox9DAX4u6TuqJynpCxQMIVDGdYMSBwWC2qglJSvGcIzT7xTHMlCQVcyRfWAoJia5sQFIHe5EhBFgHJk+6CVSIwGaLo/SmDF+1f+Kkv61FcQ3AVJ45VzCR9KLhAFpTnLJwZ2WQU06hWx6XrCR7qa9VA6aonLrNLr3SijEk9ZthUGXtkE6DviyAVYvlGlnUQkOacBul5Mhi2CpfXKrOu1CR58AvPNoqSin1o5plBeCTjst16o2p6qGnQr3qTlBQdOvpU+pMbmS/J+FPuPLC5iiu9/Mv8jzUN5nHTV4amH8AiIKDv8I/F3sOa/EujaX6W6p4uhG4kbDzMzCgI4dq0UJm4/gitkJo3MbYbkIORw
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:34:08.9374 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 56a9d43d-6b1a-4f19-77d7-08df504f08d5
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF00000059.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8769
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
index fa7f285c44b8..5d3d2a67df54 100644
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
index 39cbb740b8af..fa2600b0ebeb 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -145,8 +145,11 @@ pub(crate) fn from_chipset(chipset: Chipset) -> &'static LibosParams {
     }
 
     /// Returns the WPR heap size to reserve when vGPU is enabled.
-    pub(crate) fn vgpu_wpr_heap_size() -> u64 {
-        u64::from(bindings::GSP_FW_HEAP_SIZE_VGPU_DEFAULT)
+    pub(crate) fn vgpu_wpr_heap_size(total_vfs: u16) -> u64 {
+        u64::from(match total_vfs {
+            2..=32 => bindings::GSP_FW_HEAP_SIZE_VGPU_DEFAULT,
+            _ => r000_00::GSP_FW_HEAP_SIZE_VGPU_48VMS,
+        })
     }
 
     /// Returns the amount of memory (in bytes) to allocate for the WPR heap for a framebuffer size
diff --git a/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs b/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs
index 454d0ea9360f..fa17d3e2edf6 100644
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
