Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 199C2606A339
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:03:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=eCy6e8Nz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6977F10F554;
	Mon,  7 Dec 2026 18:03:35 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011051.outbound.protection.outlook.com
 [40.93.194.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2161910F554
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:03:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tmYFijwAEl265UpxbxIDTauw5Hxmi3vfPwUNy0opPRdVS8vCNmbOHg6OUQXvWxAtFJdVkKgttPgkCw+0Ujm20o3gKB/ZGXmQiFKi/OEVXXQSqbKofyT9nA7flBL9gltOK4IbHy8zRn2RTFa8NX4Fui+ZtAN/KJU51aUuF68HAGLSJTE4bbRzF1XDLL4jsk2dJEqdVCBLFJjIve8gFHQVygVqm5WvJ8XQPJlGoU2joiHmcPEi2S73fTEscUL4jE98QcWbqHydwbm6L52hoGvESvAXjgQTfIYBuMEetedaCG4N/EJVq9SG/BVHJLBVS2aB85CX9sSp7/wAjq4WhiQXEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p38QUwIL7WKhwPfc2rcL7mPsA2jkCOhWMn4P+HiFAm8=;
 b=DlRH76EeKL8ta3eVNo90nXHRWbsfsDg/P/FvnW8OTominDXioehuTQEXdsG2nne8Sie8mPZMbv/R32nwZDC0dlNMwxvczNdkUwEw9s1HCqMhXr0B8mu0kvqHLTZxv7eUiyWtqgQy+i6kON+5/OddCZSblp0qSCj8SixqgcwGBQP09gUkgKHEjt54vW1k7mHPgIFJDmjXj2JDMyl+cSe0m6f9AvSvEpp7iQxsINSRa+X3U6aPjytf5lLaQWv0oLipxddUrPfQIMzO6Oh6V/cYgUQG1Vt1URpfHZzv/DJqBybWZRZsaSZI50aa2r3RKuC7PkqwOUVZIYSJ7kdGuVSRlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p38QUwIL7WKhwPfc2rcL7mPsA2jkCOhWMn4P+HiFAm8=;
 b=eCy6e8NzFJCZM+1F2evX/xgCsXs4ESSQCNRdG0p37JzuCtZCMYdF68J4cq6GahIiu3sc0bIHyTtkQqqOoca6u5TU8owWmsDopNOIsp2JnAu9QP47Fqi+L9F+6W2IZyzGh2dvZVgLnQrAeijtwKunP1+i1wnyu/kE0uBifiysQZjKcgwIz9wojA/he+OhxfxvH9RXfNiy0iOUxX2oM27W64mzcxXxGakh6aQZ8GzdRtE2lN8gQt/+X9ol8UOXm6jNzvJ0FjOLZ2BqdINEuRFXnG3orwaGnKzFmLeDOoOkxyseN+0F4JMYMRs+dbrCimz9fre7XbbTRYLtqjzkEXfV5w==
Received: from MW4PR03CA0102.namprd03.prod.outlook.com (2603:10b6:303:b7::17)
 by SA5PPF06C91DA0C.namprd12.prod.outlook.com
 (2603:10b6:80f:fc04::8c4) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.615.8; Mon, 7 Dec 2026
 18:03:17 +0000
Received: from SJ5PEPF000001EA.namprd05.prod.outlook.com
 (2603:10b6:303:b7:cafe::32) by MW4PR03CA0102.outlook.office365.com
 (2603:10b6:303:b7::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 18:03:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ5PEPF000001EA.mail.protection.outlook.com (10.167.242.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 18:03:17 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:02:44 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:02:30 -0800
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
Subject: [PATCH v7 04/34] gpu: nova-core: gpu: add a channel ID pool for vGPU
Date: Mon, 7 Dec 2026 23:30:43 +0530
Message-ID: <c45abd951510e4710e27bdde61ead9edc9dd899a.1796642647.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EA:EE_|SA5PPF06C91DA0C:EE_
X-MS-Office365-Filtering-Correlation-Id: 88cc795c-7f8f-4de5-3265-08df548c5eeb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|23010399003|7416014|1800799024|376014|18002099003|22082099003|261009223027099003|261021121427099003|11063799006|261026140227099003|261022105027099003|261028144727099003|261102123227099003|261026121527099003|10067099003|56012099006;
X-Microsoft-Antispam-Message-Info: DjD9tibaHWrJ/WgnLBIlDpa7Dst9Vsas86ys9+G80GQWnZpENSJMWkNvWybv0TrJTcNa2gGDS5wGyfQjdjpGtd7wsTF8p2cCalBqddgb0bGYUTvEqXRCGXa/4qthUbDBJPArUrixpXLvGm9HHLrO9+Ce+djdmXrJfHRtRvUT3kyewm5uvtsLOmw2mqR/QnrnDjCfHJHXK9KxykIKYf9ABcCSsW0nplWmM/dEKRc7WHsrdKH4ukUEMijjVs1zBynsuqgovJ2Kxa0bwWq1kkjU5I/d/QghJKMbUMwIlRXkwDPBC7zjW+TO+uNPzHt5wcn28ynetpQSqnDZgJczqXroxEeY+x5NGN31XAmueUBiWbSNJztBPjLzZwgRb6ZhdXyU5MNZB9y1gnv9rHU6Pwspe/xxglqvf8Xy25rBjUjYJvj1BiOsKbvv0eAaUC8kz/HOIBeyahflypm13PsKgn6aNYlW/Q8HcY4p3Z6Wksv7BCUp3CMOWbxm/IoHtZMX71R49m+4gxAKPXry2bdAj+5jTEQLKKb2cNS7ZSmXGnDqPbbMQBh326cJabvs3p7Xt4q5yJwVtfLtx8jqqq7ySP04gsTrnDKf0dGAl6V9Qj6qCYxW5JaAbTQMAPepZjLq8imXJWS8Kemg+QkzANxDU/go6HkKNSlrurcNMhOmdj5dAGk71ATh//ld2B1h0/yOTWFkhqFuW4HKrxFiCCHkZAdX+w==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(23010399003)(7416014)(1800799024)(376014)(18002099003)(22082099003)(261009223027099003)(261021121427099003)(11063799006)(261026140227099003)(261022105027099003)(261028144727099003)(261102123227099003)(261026121527099003)(10067099003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: uvqPwE6FVIHAshGdB64CDJo/o9SkdG7gdyJ/jjzPVrCA+naaEO62m26JIWf+EilhOe79K6BO5hgGFMzY1GjcVJr7HeYeA5Ar5Niu0x/IDKRf+fuPJtEj0D8vcfwS+DBXX+Ld2z4YnDtZUWmEobXMbHHsXeJ6jCLLc50UM8wi00JZRZZlTZiFEI2pBmn8HAoZvBfyPIK4cVV4yB+9HT6u1nAs+UWFbuSL8KjT0HeBtK9sjVHSLeZzFLgwZquxO+TOv6Un/O06qS9X/x2RuKd/u4xrXoY8TWWwNdbclRorUE79qoOr0jpPSjBwEFX/WsXmbSz4pDGKbBFVpQZWHGPOMUWEnu68Zb4VL+gwjt5m22fAJaoYx9DzVFkapawaLZR8VTKDoOfg6/AUxAtRcmEql/upvC1TvaiFJKjQdNPa8zWjJrFI1sEz1Xz2VS/1iLjx
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:03:17.4277 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 88cc795c-7f8f-4de5-3265-08df548c5eeb
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EA.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PPF06C91DA0C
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
index 27ac63d3eb59..4dd843dae01d 100644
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
@@ -403,6 +407,8 @@ pub(crate) struct Gpu<'gpu> {
     /// GSP and its resources.
     #[pin]
     gsp_resources: GspResources<'gpu>,
+    #[pin]
+    chid_pool: ChannelIdPool,
     /// System memory page required for flushing all pending GPU-side memory writes done through
     /// PCIE into system memory, via sysmembar (A GPU-initiated HW memory-barrier operation).
     ///
@@ -480,6 +486,8 @@ pub(crate) fn new<'a>(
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
