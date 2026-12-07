Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAD1A606A32D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:10:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hwnpgxRB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A71710F586;
	Mon,  7 Dec 2026 18:10:27 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012035.outbound.protection.outlook.com [40.107.209.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A8D7610F586
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:10:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yA/NeAdq9wWGGVRwWUxDYpUSSnD8O8CW85dyd6CEfjPrQg1K71TbHkCqMsHYP8+7frmk5MA5+ywbljz7qLuELahu92ivu/hWw1nZWVJQ0XE1YJL2YQD4/uuXXBD2YcsPAwu/IJx13HLpfHq6c+JF7VSDEwpAXPBphaWWRgH9Si5ZeLd/v8u4hHVeNCs4w+nfSK+64YcP4RXE8seMScq4wXqi6cDUXxzXJcJpcM2JyjZ3lh+robZqMZHYSbxvy9BcULGABkd3H9VyRVQuhon9c54h+Zgo+feyQlm9qXuSdv42PsAwAakzrXrNOuFKDFNfU9yyrOv1qR7uN6rQdlab2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+BKKC6u6ovl10k0U6EbXg5lMQKnCF4uo91mQ8GnEHB4=;
 b=AdyECdUP+qF8YcKDhod7tLPq7TmvNw6AHj4NoeHV34hiUBiQQ4CHoYqKE/J3LvDu16y6iaekFncqleQ9sCYn3TogRyDizSp0wWVUiTcgfTgnLIzDxHZ3HZ8cC9JiPhA7NcfXv/lnY9JzpKzDTCdUuUKvmNGqqI3JgpZ1f4MzA3l/Fyn4H0FJHJezBzYC+gd+wYnoel7uxcIBB4g3V9qSTzbRiLUs5OrTObaxd7MSToC2zyPwe8rATtE5zqPyQ11xcw3TvCIBLmUUsgVXL5mbZUnNHsWcrIl9KURKHX9MnST/YC5Ecx0nUkiuwXk1mMmySsCd+KwlWHZ/1wcQnZGklQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+BKKC6u6ovl10k0U6EbXg5lMQKnCF4uo91mQ8GnEHB4=;
 b=hwnpgxRBDGTye3bJ8BzWaG5rykYibgRfeD9ErVpwLXdMcz3hXOT+VaG2k6UAjj0ND4HYF8oUI3oI3QxZmfB3fUc0TqnfMtZer+dxGtsKK68D8GRK80RfnhJZ8e+s4OH5PmReFXefp3otGhpbScHpN/3J6wjg++xMbKH9+SZpIA4QAvH8nAx6mtWtluthfPEKf2ZWVIRv0zGikFTY7obCj3CM1NvfKMAFOUhmXeOm1vpUx7jAHxsXypDbrfZ4HMkwypbQJRZQRvHGETrB8TRlF7HWGDk7vnjXPGXn932CQsPDF5uZ/l4II8ei6CspIVNDS9u7XKI+TWGmUOfA7Szjdg==
Received: from BN9P221CA0029.NAMP221.PROD.OUTLOOK.COM (2603:10b6:408:10a::27)
 by CY5PR12MB6549.namprd12.prod.outlook.com (2603:10b6:930:43::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:10:06 +0000
Received: from BN1PEPF00018074.namprd04.prod.outlook.com
 (2603:10b6:408:10a:cafe::83) by BN9P221CA0029.outlook.office365.com
 (2603:10b6:408:10a::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 18:10:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN1PEPF00018074.mail.protection.outlook.com (10.167.245.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 18:10:06 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:09:37 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:09:23 -0800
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
Subject: [PATCH v7 34/34] gpu: nova-core: mm: keep BAR1 self-test page tables
 alive
Date: Mon, 7 Dec 2026 23:31:13 +0530
Message-ID: <7f4417619c424dc70b56af326815d933ad327f3d.1796642647.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN1PEPF00018074:EE_|CY5PR12MB6549:EE_
X-MS-Office365-Filtering-Correlation-Id: 305cc7c3-3e6e-443d-d3cc-08df548d5288
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|7416014|376014|82310400026|22082099003|18002099003|10067099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: qG6Q8JTgMy9DOMHYXELTRB+DcudP2GNEM/wX0vdE2Ncy3T2EXMgwWa4mQoG9svm92o1gJR+jBTCREtCItHdhzH5wIDAOgJFz5KKtRlLExFx7AraqbhIO1v1FeE8yjLssrCMScF7u/Hie+RuUiUJYPnr5DqMDwRQVfKQT3xwhHsikPZS8qLlWqhCBaVCeXY1eBVAQ0hzbJ240xSYX1ak5ZrUrYJ+qHKlGp1fUtYkxHW1VnNUfQDpaQn6DlV6Fxq0Oj3l6o0Zw74sJZwUXGjWOajILZ6kt1e0ZSKf/2Rzreh6Iis5K19UAezM5daAOVUsoRSp9XJsdZlAR4IsyNWP6dEARS54X0HE7WwprWeZN+ZaBi3CUI/63VOGIOeXOi3Hc5ex64NKQEVD06yLwAJRi0OQbWnz+SIYv/fPLkbRmR62tji0NiLeyLbVIA1tI8i2tMHUq9NWknVFjL7lhZAtBuxvzCebZyOVkG8jYOnSqDT7zVLrw1+KmqLETBEoxuncRSydsdcZIVs8BzNVFEuqQup18CT1vgfcsWKWqLpPFfoaXFltPr0rxhaX399T+APUSzmNpB/IV53bmeB/HZDZC8MT+A5SQJKefSWBdzGtsB5aZaSO1eDsPwWqeFhL5o+Dn1jyYBS/83zBy2RS+RQvqNHQRdYajfH3psN1IfvX6FoYTPER0CXl8LaQ56sWRoclLSuKk+mzi4MZzsA+TndI8Gg==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(7416014)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: EeV4U2mRncEhHA/2dRfAzMSJkkXmqTAZfzGJGUURQGb2qxrl+bA0R3+Ws8Gq/KeO22ydRV3oIgXzALpyeQbM2MhhzbzbiX03pfMhwCk6xccag2gnhbJbmooZxET5d40/ilSIAcR3m0XTIHina9t9ia2Npfyy9jaBMuHlB78ABapR79U1+yX/37vGA6jwoqc5PZSm1Maj+63gGm/DegVq/0JJ3b0rDH8ZI/LvfnBmIVIXDhe3+ug8I9aY4uC1zbNHlt41i6XylwYIsvYC5fbVj465I8HFGGj/GrDAdAbtUXko8JR6iy6rw36NeT4ClVd/NK6jGKv9N+Jqnx5mhTWYuXlcbnEWqVII+7DCoTRsG3YYYs/nahWnl6B0rnlzEzQXjINEwTpw61uC28Fo1KKnJ0EcyUQy43hKy3SiWe0J5/bOBNgu1PDKXhKWmK+GfX61
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:10:06.0289 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 305cc7c3-3e6e-443d-d3cc-08df548d5288
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BN1PEPF00018074.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6549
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

The BAR1 self-test creates temporary Vmm and BarUser instances on the
live BAR1 page directory. Dropping them releases their page-table pages
while parent PDEs still point to those pages. Reusing a freed page for
another leaf table can make disjoint BAR mappings alias: unmapping one
vGPU then invalidates its sibling's mapping.

Use the supplied persistent BarUser for all tests so the installed page
tables remain owned until GPU teardown. Borrow its Vmm for the direct
mapping tests and release the mutex guard before testing BarUser::map().

Fixes: d669686f8170 ("gpu: nova-core: mm: Add BAR1 memory management self-tests")
Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/mm/bar_user.rs | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/nova-core/mm/bar_user.rs b/drivers/gpu/nova-core/mm/bar_user.rs
index 5ef18f964552..5823a27645fe 100644
--- a/drivers/gpu/nova-core/mm/bar_user.rs
+++ b/drivers/gpu/nova-core/mm/bar_user.rs
@@ -335,8 +335,8 @@ pub(super) fn run_self_test(
     let test_vram = VramAddress::from_raw(test_vram_offset);
     let test_pfn = Pfn::from(test_vram);
 
-    // Create a VMM of size 64K to track virtual memory mappings.
-    let mut vmm = Vmm::new(pdb_addr, chipset.mmu_version(), SZ_64K.into_safe_cast())?;
+    // Page tables installed in the live BAR1 PDB must keep their owner until GPU teardown.
+    let mut vmm = bar_user.vmm.lock();
 
     // Create a test mapping.
     let mapped = vmm.map_pages(mm, &[test_pfn], None, true)?;
@@ -496,7 +496,7 @@ pub(super) fn run_self_test(
         test3_passed = false;
     }
 
-    // Release Tests 1-3's Vmm before Test 4 uses the GPU's BarUser on the same PDB.
+    // Release the lock before `BarUser::map()` acquires it again.
     drop(vmm);
 
     // Test 4: Exercise `BarUser::map()` end-to-end.
