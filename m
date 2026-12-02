Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A1B606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gpLBQdjw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7A47910FF08;
	Wed,  2 Dec 2026 08:33:49 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012038.outbound.protection.outlook.com [52.101.53.38])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 26DC110FF08
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 08:33:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WU9f3gLSkR4d61Nvyro9yk8+tqJGHd1YTWHi6QQwZH5hi9td72BlF1eCBXSJIifC1cgWpG4WQHTK2+QOArsWDRUczlMlv0cK8iJfeG21YY7sjVYSrj7j4h1Glp2P/DdFb5SQ/TLZbQtrqTyVu34KX4GvLJV0jd8oxggDa86Zaxl2FG9/nyhDNKdq84q/AITOIy58OxSqcCEwtHtLYDyBcPq5+EgcawMTbhvwyUA2uBe8ew9Kftf+au0yeO7W4gYGO+b8j+aqmOJAcLT0jWQ3sj2LideHB1HaL4HKyVR3E8Vr6ofrpgROgEQEapZxoQfLCAZdN2hLgmorWthV1ivjpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+Wjmutwm7umwzEnVBUZcFUHxScdIrYBexo7dryc9qGY=;
 b=Q7H9FTn1VbY86PzQV4OAMmmXHiKstAqXMcBr1xeQOCtgyFC/DBgp2FWi7xxZDjI/mhnQmPOmLuFVGxHJD+QXcBfVzC/oHyjQjhuu4vkULubKLgF7Emvt27HxfYPc+6kkRz13cx4TJ3/Zp1ol+h0zPedNZiuSmbxxLFqBL2GNZDTYlTUhrxB/m/NoeDdteOeL6xOVRarUw/fcXGXJXjRUws8waDqL8GoJe/ifAiZgsSAndyOGVGzjpwrTR/76aOq2byCJCiwuKT4FQ2ZQ+SQ4saVyAiN2Vlrm+Tw/QETU7E6jhsbXZeQxpvo/tyMlPjYF1HMM/gOqyd0kSrmDZQwu4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+Wjmutwm7umwzEnVBUZcFUHxScdIrYBexo7dryc9qGY=;
 b=gpLBQdjwhQ/8iiWBGTm+rRT0clm4id/PEfD53EqPLeO2yw2xYpi9gq3DpJKLmWu34Q38yPX6xaVj1lQ13k112pfvHfSiFIyYcPDgAIBd8+nA7t0ttIzqWXj2Xm3wQMCRFLDIK1bn/OEMVyFf7SttV2m8v6vkmrZxKjRSBi4ze5Ndmp0DsCwxkYEB5/zyzNPSMWPZ+SwzxIDyEI5rallBo4ru47y244isMRbB4KXQOGkdL9ZArIML1BDktcd0EMIf9ZlnMCnJg+t4OiLTnDMbh346jcD41TTVa46na9V7a9wpn9SLHvWivvzLUU7ZlCBe9HjsJpxzIfv631rhQld4yw==
Received: from BN0PR04CA0149.namprd04.prod.outlook.com (2603:10b6:408:ed::34)
 by DM4PR12MB7573.namprd12.prod.outlook.com (2603:10b6:8:10f::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 08:33:31 +0000
Received: from BN2PEPF0000A990.namprd04.prod.outlook.com
 (2603:10b6:408:ed:cafe::45) by BN0PR04CA0149.outlook.office365.com
 (2603:10b6:408:ed::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 08:33:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BN2PEPF0000A990.mail.protection.outlook.com (10.167.248.137) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 08:33:31 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 00:33:12 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 00:32:58 -0800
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
Subject: [PATCH v6 04/34] gpu: nova-core: gpu: add a channel ID pool for vGPU
Date: Wed, 2 Dec 2026 13:58:28 +0530
Message-ID: <6f642af8aae42d3b5aeb0d71d1bac64609d77a03.1796191007.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A990:EE_|DM4PR12MB7573:EE_
X-MS-Office365-Filtering-Correlation-Id: af429e4e-4799-473a-ddac-08df504ef248
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|36860700016|376014|7416014|23010399003|18002099003|22082099003|10067099003|56012099006|11063799006|261028144727099003|261022105027099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: j0bHvddEA4Q5WSovUfOEOmulwf9i2uri0fFH9GXzGZShDpxlup/GxLU+FofNKgp1QgK/Peew7xol+Gd9t0G3qXO2MXBBHosotv8PKKTx/N1aE7tVwjXw7VopjYjWjq6ZSpNeY3KV7ImA5Kg+5P4XXgvqxmny8+a+wgsTEEvb6h7Bor6/qJHcA8ehXWCnEU0P847hEVn3J7m+0TOpz3WguwaQTf1u0Iws3DR1vFtQKFvP/hYW51y9leg0xmbxzbVVCpXjbYEgxXs3hH9BVP95vUUHBb8tBqGjs2hpXzN/P5FFT1+lZ3l1qwdpXq/fkzo64/NRWfLOOJS7MZY+d1b4R6Z15XwhWztEDtnEBkVx+au6jyCCNz0KWFQ3okV5rjN4RQfFzPZfAlhM8xTWa0SiPqLh5XIi40ZAxe3lvuKMrUDvMTuRMH8Qf4wXpJk6DlbI6goArOi51n5Y8jwFgJP2Kd83ZKhO3KdMKGdKG6gnCc1hTtq/dIX8yP9ebqxLHeab6uc5flqALJAsmAP1Iy/ILOH2MO9gNXDx5GMdB5lZJauwD6pYczBV3k9Vb+8hJEZElNPcP1DwKD5KoS1Vr3Tkz3HG0n0CZ3gMXJuvWwCHujP79HQw1/oF8nYgf2PHarRuy8Jk+fNUQAiqCJ6R6wzb/eD4v+ngnCEBmav8gh9R6b2mntKYLQbiVZ9JDo1DhAJAvbeFzXnxy/6yM9B1kXHVfA==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(36860700016)(376014)(7416014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(11063799006)(261028144727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: L7hHlORUc04N12oazFEgfAwmMmrG7Hfn7SOQH1WlmD493UQDLzo5m5myuAuitF6C0YOmgYTsIkznjF8SlBs1/vV7OM4xzWUG3wNATA4r5oNxrq2tYsOXNc2q1PwXfutDHYJOvGyj97cyloCUSpKJ83CFvbHvZFgR3uwbHnMfOIwJnTM+0KeUcGx4EdzFYkYfpUX9JC3wLG2hxTAgpcPfndt+c3flOML/RuO1of1yJ0XesytDKEuNxq1nf6t48Pe04oU1ea3Sa6DgGqZ7ikjalleV0RzlZ/IE/ZA+BLxivuN1e3EKqnn51Ec4Bq4bcVQ9jnLnfMBFJP8VrRq6gw8Pdj/UPXJJ1V0O+XlvIaOxbehlCl/rx0JV9eUkhv5LJUvRu0KyZtg5DzEh3a+Ny6+ZkgUXS318NAZmhFr2rSvLNwch3RVkCz/X5NborcDzRpH5
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:33:31.1051 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: af429e4e-4799-473a-ddac-08df504ef248
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A990.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7573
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
index debfc8089b2e..829ef9cea00b 100644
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
@@ -402,6 +406,8 @@ pub(crate) struct Gpu<'gpu> {
     /// GSP and its resources.
     #[pin]
     gsp_resources: GspResources<'gpu>,
+    #[pin]
+    chid_pool: ChannelIdPool,
     /// System memory page required for flushing all pending GPU-side memory writes done through
     /// PCIE into system memory, via sysmembar (A GPU-initiated HW memory-barrier operation).
     ///
@@ -479,6 +485,8 @@ pub(crate) fn new<'a>(
             // Initialize this early because `gsp_resources` depends on it.
             sysmem_flush: SysmemFlush::register(dev, bar, spec.chipset)?,
 
+            chid_pool <- ChannelIdPool::new(cv!(TOTAL_CHANNELS)),
+
             gsp_resources <- try_pin_init!(GspResources {
                 device: pdev,
 
diff --git a/drivers/gpu/nova-core/gpu/channel.rs b/drivers/gpu/nova-core/gpu/channel.rs
index 7263bb4227d8..790d9be7c26c 100644
--- a/drivers/gpu/nova-core/gpu/channel.rs
+++ b/drivers/gpu/nova-core/gpu/channel.rs
@@ -21,6 +21,10 @@
     }, //
 };
 
+// TODO: Query the channel capacity through GMCAPI once an equivalent of
+// NV2080_CTRL_CMD_INTERNAL_FIFO_GET_NUM_CHANNELS is available.
+pub(super) const TOTAL_CHANNELS: u32 = 2048;
+
 /// Pool for tracking reservations of channel IDs.
 #[pin_data]
 pub(crate) struct ChannelIdPool {
