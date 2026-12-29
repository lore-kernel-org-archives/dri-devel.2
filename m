Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E00E3606A335
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 13:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=M5tHoomz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C1F110F5EF;
	Tue, 29 Dec 2026 13:55:44 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012015.outbound.protection.outlook.com
 [40.93.195.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 801C010F5EF
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 13:55:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NAEx6xESwt2yviWD6PpjXnZqjQJM02x5H40tVeOdBUow/m0qsmBhqo37wfmlY4RF7gd5kuGcHemzjjMpOOzZ6S9EmPxC/9otMsZU+cbAo9d/LQ6HjPinu/YSSskMQGA59mDk558DkwENd6ba8b8bh+4me50I1kLhMjgcSaUnzO9MB/jm88H50HwDs2vTp9EBVTmvGrbWq56lR7ungXbNdKsH7XUew6jUdxVRhRpA5BM86+Ry25jE3M+DG9CcpnC8rWUNR8ca3TPVdDBT9sUtIJSJL5n+2xbcG+YcXqEGqUevM++31bRhtm9z3kPg0blTlb2H1rwvrJPSbeJiMpsppg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DHwsq37NZIu//5zHeKjDVxjUp66hlhJ0suFdg/si4n8=;
 b=it7gf4TM1zTHYuWupIzsETGkJCrCKz9JHGLAoLPmcf6eYCXG/l9Y0nl95Rr7uCGo9MY8wf5/EOTE0GRtPjq1CksA9f1ZqOPAUoOZuKkOuXjTzDsil+OwniphRSX73VAcFQOfIytab3pLuQEsw76Mud5i0HvPBTnkVaOoHbzxngoCBsaswaHbeaHvneGRgiofySOoi7e6Smgfh1QLLoL2049t3sa0b+/3mDpib5IuxEW40niSoRxZdUF1PzDJ4lmLRWBxz0o38nbPsSEFTZ3bwNqttCTZeVNsO2P0u/M+uwU5qXbHCEcC++9ij+Jp2alG6nyyAU6HxQBwjZuuiZl8hA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DHwsq37NZIu//5zHeKjDVxjUp66hlhJ0suFdg/si4n8=;
 b=M5tHoomzPaeomv8kRUOxlHfiZ+4boXh/8DdUOaa2MXmTMPqIOLdh3q7Pjb82pp0B0frg3yPW+v0L9Q4scKJmI2ayv32hvF3NdfK+ruJTOlKbn7aCXxzfjyFTcaMVkHuV7rbCzSZ9jEcbywkjgQ+pnpLsRfsRVuZHJuIC1yMY2HB1Xx7aRA9G7MskwuUb5TWD2IQjOeyq0uB72YIgIgWs3gqnVoB5xbTYW+sKox0veI4mi/ddudHQFq84hpXO1mPw678SkTeF7Rh2ndf7cQY4ArZyChWSbMaPp5wtdclUYrsHi5Q4Nm4txb3Al0ITmkPNQHq7vcHLKg17OjZnT+ayxw==
Received: from BN9PR03CA0495.namprd03.prod.outlook.com (2603:10b6:408:130::20)
 by PH8PR12MB7350.namprd12.prod.outlook.com (2603:10b6:510:216::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Tue, 29 Dec
 2026 13:55:29 +0000
Received: from BN5PEPF0004698C.namprd02.prod.outlook.com
 (2603:10b6:408:130:cafe::57) by BN9PR03CA0495.outlook.office365.com
 (2603:10b6:408:130::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend Transport; Tue, 29
 Dec 2026 13:55:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN5PEPF0004698C.mail.protection.outlook.com (10.167.245.41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 13:55:28 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 05:55:12 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 05:54:57 -0800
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
Subject: [PATCH v9 01/29] gpu: nova-core: gpu: add a channel ID pool for vGPU
Date: Tue, 29 Dec 2026 19:23:54 +0530
Message-ID: <4aaeed0a9c2994c7903caf1943343f366b89a418.1798550026.git.alkumar@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798550026.git.alkumar@nvidia.com>
References: <cover.1798550026.git.alkumar@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN5PEPF0004698C:EE_|PH8PR12MB7350:EE_
X-MS-Office365-Filtering-Correlation-Id: 512d1418-f74a-4561-7aa9-08df65b365a5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|7416014|82310400026|261223233116899003|18002099003|22082099003|10067099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|261028144727099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: FwdmleuO6dcH2UuWePZt49OskPt3EitsFnzJugl5+5I1xiVhptxqADEFaTIKiuqWiC/Sl7DDPlrRfGv0E1YrOnuhkHN88Sjk9WP+0nKQMPYmH4BJOlYqcR7ol1A1nDKmABSjTlLgkNQ2Voj5qnWKBO+EVFRDxnBAyObIesa/yZVnTy7cbZWEZ2FUhoIcu0TuMIjiwW1MC5rQ9B1gBqvHvydgUqQtSGzn16KJsW6k6inqRA/BlP2GRejNds4bAUXkAUEI+ykrEHCCYTtDeYh+UskP967QwVjQzv6lzMTq0zJYJkziTDWm/OtYLd881P+1RReyttWEIDzcvzN8/ZORybrBEBzwdbjuIS6AqKDUS44yyjHVoCvmhc7YCRBn2DoW89haoOn9QE91Vc6iah+bkkVGyMc4z25YISebto+cfg4Mtnp8eG3rT0e8uHC6QTRSfozstyrsEounDWicxaS/uxodmJeUW4Jrjvs0DmoRLT91ZIfdFXeJrOR7nCT4hTIiP6T3u9yTIHxVJyndFi6D86lQy8gXmlKJZhUu7K4BPGVGXCr+s2qVOzW0eS9j/uGfevkPex+lm0IvCaB8Iv+LwG2Mu1s7xtNhI2cfNhv3Do8r/C7zjqFYMKZmhFW1pXuN4SUvhN4emaY4tptIST+/DmRgb8sBrgD0bjEiH5s7kdqvHrkuX7GE5h6uuqxdtv8TT/Mn+32Z8c1LqSVQyhkB+w==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(7416014)(82310400026)(261223233116899003)(18002099003)(22082099003)(10067099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(261028144727099003)(261102123227099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: LYrhTbYHjV5PHMxFpBt96VNFfYSNC8/9ajILSeAc/lyQRRTNJgqFpPT7jjqiLwobSQjIDNVKF0c3PxXyVY6oFQ3yo83szNdHHEBGFH9v5ovEh56hkg0bhO1XQgJ/cF7INkuFYIh9eDg532d+8L2MaTavR5nQU1uJyX3b69UD2bIltdFTtDuKYRSNvnQDzqFqp6fMFZ6OnjcPOsBUup7BMZbu3lMELinozzoRTVuQbO3m6m7MMTMeDH2dwfjT1+wRFdfTlXQjAAHwGNNJIbrlcsqWZHW9NOnoJZOwtnQVPh/x4yWPz3rR5f1m71vGjBOijy+BBTDRUaYWlT2ZYCerf3EP3wVWE4rvoNFd4Zz85RXKByVaFknk/KZAIvzRygfyO4Ma39fH4Tb2Hlc0gJlsX6G1+EwaNK1dIQ4MmC9u9nLdN4+gJ/IWEfX8Q7/gpOw8
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 13:55:28.7417 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 512d1418-f74a-4561-7aa9-08df65b365a5
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BN5PEPF0004698C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7350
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zhi Wang <zhiw@nvidia.com>

Channel ID reservations need a GPU-owned pool shared by vGPU instances.

The pool must remain at a stable address while its reservations exist.
Its storage also needs to remain available throughout GPU cleanup.

Create a private pinned ChannelIdPool with a single 2048-channel
capacity constant.

Cc: Alexandre Courbot <acourbot@nvidia.com>
Suggested-by: Eliot Courtney <ecourtney@nvidia.com>
Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/gpu.rs         | 8 ++++++++
 drivers/gpu/nova-core/gpu/channel.rs | 4 ++++
 2 files changed, 12 insertions(+)

diff --git a/drivers/gpu/nova-core/gpu.rs b/drivers/gpu/nova-core/gpu.rs
index 74367db00230..be409c43a81c 100644
--- a/drivers/gpu/nova-core/gpu.rs
+++ b/drivers/gpu/nova-core/gpu.rs
@@ -29,6 +29,10 @@
     },
     fb::SysmemFlush,
     fsp::Fsp,
+    gpu::channel::{
+        ChannelIdPool,
+        TOTAL_CHANNELS, //
+    },
     gsp::{
         self,
         cmdq::Cmdq,
@@ -405,6 +409,8 @@ pub(crate) struct Gpu<'gpu> {
     /// GSP and its resources.
     #[pin]
     gsp_resources: GspResources<'gpu>,
+    #[pin]
+    chid_pool: ChannelIdPool,
     /// System memory page required for flushing all pending GPU-side memory writes done through
     /// PCIE into system memory, via sysmembar (A GPU-initiated HW memory-barrier operation).
     ///
@@ -483,6 +489,8 @@ pub(crate) fn new<'a>(
             // Initialize this early because `gsp_resources` depends on it.
             sysmem_flush: SysmemFlush::register(dev, bar, spec.chipset)?,
 
+            chid_pool <- ChannelIdPool::new(TOTAL_CHANNELS),
+
             gsp_resources <- try_pin_init!(GspResources {
                 device: pdev,
 
diff --git a/drivers/gpu/nova-core/gpu/channel.rs b/drivers/gpu/nova-core/gpu/channel.rs
index 7263bb4227d8..ae7d719a67b8 100644
--- a/drivers/gpu/nova-core/gpu/channel.rs
+++ b/drivers/gpu/nova-core/gpu/channel.rs
@@ -21,6 +21,10 @@
     }, //
 };
 
+// TODO: Query the channel capacity through GMCAPI once an equivalent of
+// NV2080_CTRL_CMD_INTERNAL_FIFO_GET_NUM_CHANNELS is available.
+pub(super) const TOTAL_CHANNELS: NonZero<usize> = cv!(2048);
+
 /// Pool for tracking reservations of channel IDs.
 #[pin_data]
 pub(crate) struct ChannelIdPool {
