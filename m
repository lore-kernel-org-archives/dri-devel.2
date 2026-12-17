Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B261606A32D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:47:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=X2y7V0sd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E527610E5E9;
	Thu, 17 Dec 2026 18:47:04 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011057.outbound.protection.outlook.com [40.107.208.57])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B8D1C10E5E9
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:46:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vQheqZEe3qh2LyNP4qmljq7Md4zV6UFHpd71z17ZcWkdWsMi70cdt6jgbvCxnM3ycSO3rRDMxKdttthevziHaOm0Uk5pB2FN6wEJ8QV1RyRUGxuuzo1RNFdzAQtjMOu2PPJiR0lbidaAxXbZPOJiei7U6vZZr4vMWoawREMW1Tw4FP9UlkkoYz6CmgmImhfnKdax397hDfo4DMl+0EU2q+9vntcOZ0wdhQZC+KVgTup2owhgHHi0AxnrfPiHp7ySIw3OKp45MY2OyZNqu6hb+8e0/1Gk1CugF6rFxQoEsL//PtW+LEXdjL0Jd7WMo0PJeGvdyswa8CW2Dfb3tLhSuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DHwsq37NZIu//5zHeKjDVxjUp66hlhJ0suFdg/si4n8=;
 b=R2y2zvjMXnZ7EMnEZdlqp2uORL6/PD3f6JeAe78Zf7UG9ftWozQm+RqeXsDVnMYoLqe8nvXBHYuw6prpBXnQAzLwFMdGmCyW+U5JdoQCQCFBuGH3IuQ2seCZ2Wtzcr7iJQMNMNJ2hGYu36gt2K+SmQxzFvptVnBoKv1sC3lp+Our+/G7NW8Y+7pVY6/NhvCVBg0xYDYeZ8tL3x0ZRcmobco5s8HhDX39QwLDniHMZgEVLLFDl0D9I1SyXzDU31wWVMvPxjI+y+W8UYK5SKbQR5wO8HurtK3wJOuEqibLZRIata1QYx3EnkMtyvguviJQ7rabPrXh3A0HWpBeFx7x+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DHwsq37NZIu//5zHeKjDVxjUp66hlhJ0suFdg/si4n8=;
 b=X2y7V0sdbAHdP+2hVr+1sPDQ1nAe1UbCE8w3WW+Qa4vDFLIga7q2KLzFUo7NVhaJO8bOoDY94vTvrqgO1ZMujDecjbJKfAyvplb8oODO9A8GYArNML4cO6sVXKqmaZxbasUy35SontUGwueH2lGKPUZ/uHbVOx/mPP0/FkCTkdegfiUq0RcP526wDDl4ior+xs+HuXVie+hWOMoYrISpX5gNxBDF4sfVK/KGg+W7s9bWO97rxW2gSn8rf/sRH94cAgQx1a12kpZp6PojqhSy/NMb10mKPShw6WJ2IcICMi7rSZ1DJdhTOzrZklhMq5OQGUmwBinZbvpdBphP3LZmew==
Received: from PH7P221CA0038.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:33c::7)
 by PH7PR12MB6659.namprd12.prod.outlook.com (2603:10b6:510:210::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 18:46:41 +0000
Received: from CY8PEPF0000005D.namprd21.prod.outlook.com
 (2603:10b6:510:33c:cafe::6e) by PH7P221CA0038.outlook.office365.com
 (2603:10b6:510:33c::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 18:46:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CY8PEPF0000005D.mail.protection.outlook.com (10.167.247.27) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Thu, 17 Dec 2026 18:46:41 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 10:46:16 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 10:46:02 -0800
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
Subject: [PATCH v8 03/32] gpu: nova-core: gpu: add a channel ID pool for vGPU
Date: Fri, 18 Dec 2026 00:14:11 +0530
Message-ID: <3bcdde428d857441e6304c9236f2a7bae117f34b.1797530386.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CY8PEPF0000005D:EE_|PH7PR12MB6659:EE_
X-MS-Office365-Filtering-Correlation-Id: 0b2eeb15-21a1-4f6f-1d75-08df5c6e1712
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|376014|7416014|1800799024|11063799006|56012099006|261009223027099003|22082099003|18002099003|261028144727099003|261026140227099003|261102123227099003|261022105027099003|261026121527099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: oPuiR4b34LtYkhIUhl0G6rfSv4wBb1yKzm25zPpNrjmKKV3mJVW+FZ93LdJ1GbmIdZmeojibgVKZ17Pm/wEV3n/mI7O09oDGNqM8tCu7j0IBd0oaUMau49q81ZZ2TXN1pobolLONymHW3x9ENB6CB8894X3E2/StlEH4kEMZrXDiXTyIjNFlsBoU4VGaZ8oF2ZMHUbeJ4K3/i9hdfhtRi5K36mVMTqbugIAOeyen2djwoa1smoqPgnP0UWKrSdZ3M2OOVXerZOI80stt4EsHM5l0z3ASn6hpMKdLhPWX2XGMOk0j1DdEDxGhYDa43zlL9Le2hKLdrCL8M7MkA4vCiXQBaYpzv8dMdZ/SKgaWmW+bmhNRUGc9TnIhOJ83BEUS2PWw2z+eIk8CfHBKdzokFyR8U74bAbnVccKnYot16Uz6FK2mJ8UlDy9tS5Oz3OYUSKHPOra2x7YS5uVeH1iIvnO5M46IpVC92Ime2QjmN44ZALQ9evj9Xa6WJ2sQ1uguNPOIjfN0afO3ppyl9pk99Ri1ciWqCDyetH56MLp+blzCarotPdMj5+5esoDWvXqBFxCT9kfvgbyD0170q0E2Fbje/qoSsdsmJiVo91/aqEshkgYu803wC83axrXvq+Shz+gJqrOEPR94x0/BKAKnVexB8ZzfZloDEsdjEFhjyaYYh4MezY6yv8SkeblsVZyQto2F8aQTNXssxcFBP+QBDQ==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(376014)(7416014)(1800799024)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261102123227099003)(261022105027099003)(261026121527099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: R4AZ9+qohqapc4FAW6kD+jSzQikP2VV4OOzmxSFwSFpkBB1TibwFNM9YGGMmrggtc3mYmnNgawiNJ+IbcY2xmbEXgITOR1g2JnlB7x9r6Vu13b6x3WTcW5WBBeQzO+6yM+KM5iR+gZlsA6HMBXRb4iI5Kmo+0t1D4sfzusT5pgJq63hUxCAYq9l3Y+SbL6vpB9xWJrl1WPvufS7xYttnPD5g2T5XArxw92b3JyCKrPH7JDn2uALzH2+mc55i6qrsRwWlJmrlxxjN7Xa8uRjJCVbOOncq6Sh1XP5Oobrori76IuimDB3k3Wrlp6Lvr1SKTDurRXjCMz63lYqe7YBN615Sk2vk2dnpne6wxu9YkwgH9yKEFq335ndvqMU81E9yvX6n3WECmNhY/BB6fVuOHDJrOjw76t9MpIPiWGL6tnAN/tqEI3yuPlCOMNfETxoH
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:46:41.2443 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b2eeb15-21a1-4f6f-1d75-08df5c6e1712
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: CY8PEPF0000005D.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6659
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
