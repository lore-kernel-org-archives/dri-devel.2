Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DD33606A334
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:06:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rJMAP1e3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E36A810F567;
	Mon,  7 Dec 2026 18:06:06 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011068.outbound.protection.outlook.com [52.101.57.68])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5FFF110F567
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:06:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nV7uDYmddp5JXkghlIgTEY/n42qT760ezCUqKNG94YOwXDcxAdiWm0vmzrGXfgnBbZekE7QG333UO0SNxaNSDw9NJx/TJsOpNogfIj3wr11LDiLKDI5mO3FXlybobHc5wEIwDz4yTpV35gKtvNafn7hVz0KBT6DuiVJnN2mwmNR3eyPujxwepsneb0YcAD2qQos3o2pyFRZc7juG/G/z3Bo4CeJ2mVNapGgZN1ZqLwuR1d3/BKC1yDumfZotFd0gLZ+38LSPdMwF1wWHygl+GncQ/EnTmxVTMLvSnd/dopQXDpqgup4A0jq36a9BPByDJVqY48Z/s16YXX4wOS31Pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M4uRr5HkYnFUmHW8n+uI1L/eYq4OD5WHlyAz88bvqgk=;
 b=l7IUb4udzVoeYkcVM4SR0M5tW07PHQCaD5gnJxnNvihBRU8XTRKxKNDAyx3wWc2/dgNvL8828T+DTjTc2GIPTZCZHJpjfQcf4M9JV0fog2rcIAp3aqJzZg/Z1agdDYW/BxGiqDUlL1Zh8YRK37fSiHyJRKOzoduD51YtkDty7agLSWDSfSmqblM5UMAqRhgIA00A93IyD4TSgx1/Hv3Uz8rTpEA63NADEVURVcaendFU05xErAFdGV3uK8NpJe8f6jACD45Y6JLpVspPdilmduCj8wEqOehyR4AVw9tFLfJQvIjMI0cz/J7msCXoBax8wUN3ChEvWpM4WtLEaFkXsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M4uRr5HkYnFUmHW8n+uI1L/eYq4OD5WHlyAz88bvqgk=;
 b=rJMAP1e3f8MGMcmpr3Lqw+xwro84rXfQYEj8rgYo3Q7pReSMIGhKiTCCdg/jDJZzJNmEQ3l51EE6O0MsqUHZRTg9dAm8AV8f/lLc1ckpK8G4WfWqrHhwNwnsPUymN2I3230XgVFhGc2ZqZ7uvrLHJryI2DVUa1GaWGtJGymJeiT5enMF9rpecg3ZKG/VkhDbsAQEuC1B2soV7Qdj3XShMSex0vN5iLkTcY+0Tkkse/KalUZo4h2yIww9iAMNi9oyTqrm5wCC2fKZODJ/ifFMNh0hghbLVx29NGun+52pvfBevK2obzxiNDO2wOdXmPSpVFP6mXmdkhg387BastE6sQ==
Received: from SJ0PR03CA0245.namprd03.prod.outlook.com (2603:10b6:a03:3a0::10)
 by DS0PR12MB9346.namprd12.prod.outlook.com (2603:10b6:8:1be::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:04:34 +0000
Received: from SJ1PEPF000037B9.namprd05.prod.outlook.com
 (2603:10b6:a03:3a0:cafe::1c) by SJ0PR03CA0245.outlook.office365.com
 (2603:10b6:a03:3a0::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 18:04:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 SJ1PEPF000037B9.mail.protection.outlook.com (10.167.244.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 18:04:33 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:04:06 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:03:53 -0800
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
Subject: [PATCH v7 10/34] gpu: nova-core: mm: borrow BarUser for temporary
 BAR1 access
Date: Mon, 7 Dec 2026 23:30:49 +0530
Message-ID: <53752d867c9cc1a18b624569807ebd91ab38e10c.1796642647.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B9:EE_|DS0PR12MB9346:EE_
X-MS-Office365-Filtering-Correlation-Id: bf8740c6-d3fd-47a3-3a63-08df548c8c6f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|7416014|376014|1800799024|23010399003|82310400026|18002099003|22082099003|10067099003|56012099006|261021121427099003|261022105027099003|261026140227099003|261021123027099003|261028144727099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: KbiaQfC2rXNfS+VwOC2ML1YVbwTUAF1Mgumi/C8d/EStk0faFp3ZXv0OUXOuza+qeJ5wSzZVIXC6tJGxXDXlE3w3EmzI1Yk55tRAyAqdhcN5VYufIKWNlfV6RONGdLwKMApdgCZBH3TwW8WWr6Ou6hTkoY6d6tk5ZF0e2vGJVwIx3DgrZPg+9l0NpBips5ZfvTKTBrFBmgdtY/iY2zrcnsJzC3DdslU7hlKGCvQQZyGzH4Q8Us6pZfinSO/kXCvc96MdJfH369cL21e5uC0HVs4IOwsL+bLQrJsEtLsE59jaJkZtdm72lCon4JhbPs5Rpt5EuflHncLuKQaOJiEhrO6nOMqQdoMSOJ8YVpxgAdkdpIh/fDvkt6kWFBpszxfnbcpY8dW0Q1cMm/5LJvq1IBPMBbAGyJq8clPC/wnylh9HE+cMuZSNORRyIMGHVPxZIpc0DHlN9H6yITLUZrUzmfrQM7mC01msEYEoxil6QWWBZO8p8jUg4H48uqTHKTyJmCsGg78+xQlM4u9sQweZu23DCD2pxo/vfgibS8MGuWJc/swiSa+X2Oz5qOyM5AX02X8APoT1fueG2Da0E+9jY6avFE6+nXnI5e1egWhZN9+zWwyPvA4Lko6FNOyjp6f0CEuCD53+Tr0F43caME9MWSYGhIaprtRVeQhk+XEVA4P6XsIXAsXTNn28K3hhlvgxbPnpOBCPYvkcQQKydQwXhA==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(36860700016)(7416014)(376014)(1800799024)(23010399003)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261021121427099003)(261022105027099003)(261026140227099003)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: I0Dh7lfDcIy4oQfmYwhbBY7qpTtFHjLXd2d2BFjZuM+IlLxN+Q2ZQZQjbI5Q9rg9YgfHuf4Nqwf7T6MNCUHJJn3eooqtgcjgfZJzsG+nXC+Q3y0enjemxC2QZPKVsX9M4nC1MSzpxoSLKrMy+m+sU/J4BAFweYbhFSLTVZ44N34YuRZXIpobNGTStnfH8B82FEwuJkMeuMcEyjCASyIyvMBFEWQ45TP94ueHUqu6TyAhTCrPowl94bQXKnnlEWJNFWKaNwlrXHhAWUO65Mjdh2yLvrseYQm2s5XnJhuNk5tOLy6ZskfOSJs+cxkaBoPtbXeeOF9piUx8uZTFpCH0zxIjNGIVHSb9rljick2joEgdoo5ZuyD5eWEsEmyzJHR3XgHXSBGMLcjZtMAOwBovJELzJNBt2iczx/SdpTcDVjr6GHZx7EcGcVhrbDh7k4hj
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:04:33.7913 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bf8740c6-d3fd-47a3-3a63-08df548c8c6f
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B9.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB9346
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

Temporary BAR1 access needs a borrow of the GPU-owned BarUser. Store
BarUser inline in Gpu and borrow it in BarUserAccess, avoiding a separate
allocation and reference counting for these accesses. Update the existing
self-test entry points to accept the borrowed interface.

No functional change is intended.

Cc: Alistair Popple <apopple@nvidia.com>
Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/gpu.rs         | 2 +-
 drivers/gpu/nova-core/mm/bar_user.rs | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/nova-core/gpu.rs b/drivers/gpu/nova-core/gpu.rs
index ae16b0eb424b..87a88ada9e9f 100644
--- a/drivers/gpu/nova-core/gpu.rs
+++ b/drivers/gpu/nova-core/gpu.rs
@@ -651,7 +651,7 @@ pub(crate) fn run_selftests(self: Pin<&mut Self>, pdev: &pci::Device<device::Bou
             dev,
             this.mm,
             &info.usable_fb_regions,
-            &this.bar_user,
+            this.bar_user.as_ref().get_ref(),
             info.bar1_pde_base,
             this.spec.chipset,
         ) {
diff --git a/drivers/gpu/nova-core/mm/bar_user.rs b/drivers/gpu/nova-core/mm/bar_user.rs
index 5a8770782d14..d87a887ce0c4 100644
--- a/drivers/gpu/nova-core/mm/bar_user.rs
+++ b/drivers/gpu/nova-core/mm/bar_user.rs
@@ -177,7 +177,7 @@ fn drop(&mut self) {
 /// address space. Uses the `GpuMm`'s buddy allocator to allocate page tables
 /// and test pages as needed.
 #[cfg(CONFIG_NOVA_CORE_SELFTESTS)]
-pub(crate) fn run_self_test(
+pub(super) fn run_self_test(
     dev: &device::Device<device::Bound>,
     mm: &mut GpuMm<'_>,
     bar_user: &BarUser<'_>,
