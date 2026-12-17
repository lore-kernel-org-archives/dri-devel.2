Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F005606C98C
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:50:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HfL0aP4S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0AD10113337;
	Thu, 17 Dec 2026 18:50:22 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010017.outbound.protection.outlook.com [52.101.201.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B97D113337
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:50:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=abiqDGp9q/Ngw2NaezIiboilggXhCa8PES1vvixt/qJDumOBhgEpVHpCqoVJBSiivYu38HTcU16kfntU1suERA1L9OMU2Pi0K3e1KeKCfO7e54XTCQfa6Y8aJo0KCueBlwbkBrIMOwrbk6u742QmK0OL3OFjDNaTO9FEXmTySQ6ZUGYXlxwAeutd2DxlyeGEtXCrk3X83uGEjCvL7d00rqCMfxsBzGTx4CiHXG2dcqFtEk6y3OnjHAub6yXgYZngeCtVap/qMktQlqALpMChbClgp1FgpzGk6u0An/WpTzeKw/5ey4cnIRL4JtZnQdI1pBigS8wfNxWG+6pp+8oMng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xxsoR0k6vl9tzvOy0Tqn5OVbWpK5UfVH4ohFvK4Mzl0=;
 b=eOLKAKKCHqWsKG1+UowxGtKDFexCPrhTVA3MD7rTdAc/MZNGREZ0mj+kVc8WhUWiQUxve5BSaFSAGPNorMC3+QqgJsngqP1C7/IOfObn4YBM9mNjYscACKoH5LRMnJTvfuBi59n3u35t0RLpvCmfuBrLjub78N2unUwia7rE/gDEz0OW6mneNrOtl/n6316QuRdV/GIE738haNF9Tvo5XRUg5nrEGKrmw0S1yzFOy7XsZAVKZH0fMyTrs2wwwNRsSGnjm7ZTUSv2hK+0X9mpKV7dYJ5npG57yv4/sioXE1xsnmJuyPE7bYJQqpll07oGY9xIqj1mDz+jpZO7OAbr2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xxsoR0k6vl9tzvOy0Tqn5OVbWpK5UfVH4ohFvK4Mzl0=;
 b=HfL0aP4SGo5v1Ti6k6orh8o2OBb6OJrNbmnY6oGx14CsSk+fJnw0J7HOxV6OhnH58Ke2d/15I7Us18DybUEzYZwWzarAB0mJg8MWYtU5sSQZciWe2am6p+Wp7Geakcpu/1UnfvkaLFDRFtmRcNpBkncXId4oj0/3VN0Jix9A345v4Euiz+wIYxJdYH/IzZpnMAIshvJjjNvbkK1TC/YbFRLaI0Fabt5p/MWWE+miwMiOZeI6GbE2nE5RWtMO8pwfTXj8MxL6MDlv6p5jDXIX5V/2E4upEyqSmHvOIuPoIqAipPhmUcHdqZDibSK7NeaXr+VcoBQHGZHMikStsNnL+w==
Received: from PH0P220CA0005.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:d3::25)
 by BL1PR12MB5994.namprd12.prod.outlook.com (2603:10b6:208:39a::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 18:50:01 +0000
Received: from CY8PEPF0000005E.namprd21.prod.outlook.com
 (2603:10b6:510:d3:cafe::82) by PH0P220CA0005.outlook.office365.com
 (2603:10b6:510:d3::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 18:50:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CY8PEPF0000005E.mail.protection.outlook.com (10.167.247.24) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Thu, 17 Dec 2026 18:50:01 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 10:49:42 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 10:49:27 -0800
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
Subject: [PATCH v8 17/32] gpu: nova-core: mm: allocate page-table pages
 top-down
Date: Fri, 18 Dec 2026 00:14:25 +0530
Message-ID: <4890056cc9bd66c534034910d9cfbff033bcaeda.1797530386.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CY8PEPF0000005E:EE_|BL1PR12MB5994:EE_
X-MS-Office365-Filtering-Correlation-Id: 224a7b4f-6aab-4400-e790-08df5c6e8e63
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|7416014|36860700016|82310400026|376014|11063799006|56012099006|261009223027099003|22082099003|18002099003|261022105027099003|261102123227099003|261026121527099003|261021123027099003|261028144727099003|261026140227099003|261022075727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: TF4dDtGAnAc2MvBZGhl1LNM/btOu6CrPN8OBdgEVwZ7k/enb8gOsvKtBI5Ilt/ZRdQVnoT8ziScYKlnEvSrIfbfDGLlnnqJ8doEaDR9RawkH1gA0pehFW0OT+5W/kBdVn8mWXycOUnV1tFbhPZiGPRwNpOMmcBvCA8ztuhMamxes/gnQ3lT0UnkizWxrCj8PhE4IKDw6X2vMm0lr7ncCeX2Ch4yo4c/HQAmYQrcMH4CDCm0lQXHRScUOc3dnLNIADQWKFdaOEF1Pt+ms6dF9gvBfctU95K0vzW+ik9ei+oOFhbSdWvA+1joYxgccNwK+1ikRDxyEBNAFbQ7N0xxIPMpGFJZD8bM+80cx/+iLxj2z3PFaqpPhc+3S/Eaw5tK3Ce5gNFN55sGzTGd06YRahrktH+NWjXWFE2PfQHI32p6azoezKSFkjYFEaT11PV7Q2CqliRE2oM6ocdAp8HrZ5k0z3ObGt7CrAhtJkbclRoyeLG73onEk8R8HL45pqc+5vlxAKYthKbcznJp3xi3ZOtVhvyjoSa3PnPUFk/sR8ZGAJQc1fB1yf8ylcCDXwk5cvSu4bgouEh7y+uX19Z+zthBSJxhca81W0rTc/L1vmTDSJ/LlVKTnoAJ3JbCBwz++c/8UtD2BOHVaAj0zmfLJ27qEPx7lDRPLUqAX99YIQtNkYWTJbq0yPKgCUC5SJfAxMBcn906LhFNTcWX+0EcDzQ==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(7416014)(36860700016)(82310400026)(376014)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(261102123227099003)(261026121527099003)(261021123027099003)(261028144727099003)(261026140227099003)(261022075727099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: uVTW/N31VlSNRCmMgbIeb3J0a6CCdXgLUWtsAxHMkWXi95TO8Vr4J+Oxz75eyCG6MtBr+Gm3rw5X1JMas9sgy7g0t6HCKHYTmHJgQDYo+i8EMxL2N5/DFNinAFZ0OCWxwyPE8RtaqMk310cgsSBU8xFp4Y39lIDxf85BYsj6BqXhhK6xFJpYImRuqTOkhMJFDGhlVoiUqYORu81npDzYDHj5raSAQFrcMp6JXcp3HiCO0HeHWbuq12KUSGgqSXM6s1XictZ6fV5AyuhDsorEIn0LC639iPauSsLVgjTVxzGDcz5MSuje2QeJd1NdtmqIw4+7hZVouEVhJ+/4Ijx+1iWVxFVSdz/Q1aXpdPpA06T9uo1zi9BdMqjtL8djLz6F8MntAb7IFHon3WFbZHYq8kdQY05dAHolmK5W/rsAGULOktxzyS8ny41+/kBs0T65
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:50:01.4498 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 224a7b4f-6aab-4400-e790-08df5c6e8e63
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: CY8PEPF0000005E.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5994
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

vGPU slot pools reserve a fixed VRAM range at the buddy allocator's
base. Page-table pages that remain allocated after unmap can occupy
space beyond the current pool and block a switch to a larger layout.

Allocate page-table pages top-down to prefer higher VRAM addresses and
reduce conflicts with these reservations. The allocation policy applies
to all callers of the page-table allocator, including when vGPU is
disabled.

Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/mm/pagetable/map.rs | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/nova-core/mm/pagetable/map.rs b/drivers/gpu/nova-core/mm/pagetable/map.rs
index 3a2a96ab40b8..cc5f75e4d135 100644
--- a/drivers/gpu/nova-core/mm/pagetable/map.rs
+++ b/drivers/gpu/nova-core/mm/pagetable/map.rs
@@ -79,9 +79,10 @@ pub(super) fn new(pdb_addr: VramAddress) -> Self {
 
     /// Allocate and zero a physical page table page.
     fn alloc_and_zero_page(mm: &GpuMm<'_>, level: PageTableLevel) -> Result<PreparedPtPage> {
+        // Prefer high VRAM to reduce conflicts with vGPU slot pools at the buddy base.
         let blocks = KBox::pin_init(
             mm.buddy().alloc_blocks(
-                GpuBuddyAllocMode::Simple,
+                GpuBuddyAllocMode::TopDown,
                 SZ_4K.into_safe_cast(),
                 Alignment::SZ_4K,
                 GpuBuddyAllocFlags::default(),
