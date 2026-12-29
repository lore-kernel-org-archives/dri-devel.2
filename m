Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBBD5606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 14:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oHC4N+AS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 578BE10F501;
	Tue, 29 Dec 2026 14:02:59 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012034.outbound.protection.outlook.com
 [40.107.200.34])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB2F110F501
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 14:02:52 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G4U/+TQ6C/U2osUMMv05dIsYJK9Hr1IeOTJaf943gkjvU+1gdfwXgj4ZXp4hwiCFseVmjkTl+ycjJtpkL6mDnXo7+1fFj+oHLC5Mu9GV4Xp596Fqy2jBkYzmEGbSudU4sR8wgLeZUut07p6wfeqz76lBtkZwOymV7hlOyvDdiUheGsLQxIXfAl01o0cPIXxPig63AINrHe0jizusDEDi1xU85j1iqTrgLuRXPFdH5rPohGtpqG55/B/1CON3yqalk990hUO2seBKfVW1gahRvwRyPppRo7Qp/OS4cKRBbaU8S94dTxr8eMk3gKgwTagV1qCC4fw1axRGG//8FysZow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pG/BrmJYVvo+/76aHsJmHoy0Uhat60PJnkRivG0i/pU=;
 b=yjG0ggskL/WNZ2tJAfzceCiynl+5ZeZJvUYkiVG3soSXgugkcUg/O0aD2M2ua6EyZiP0pHjvGXhuONG3Q+buR0eq2mOH+lWDSWapSpulsiMULQnEicyolSEdHcj0uWaIgzTnnUgozjZP3Eu8h6icw0ELe5+61GnfRbnZG1TnhDkXu9YATGNBNWGwyjFvuk4iAhpwSyWAF47YdSuZkXVVQauNARmJEddEZCQ0f7nVc+E8ylUDWpFuii4al/cIrahJjpbIyCqHNQZBOlDh4P+bPKT6EhxWq8DCRrc3USyI3s1eGf5eNo3YHEJ0zSAErMprghOu2L/3bIZ8O3VR1otyCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pG/BrmJYVvo+/76aHsJmHoy0Uhat60PJnkRivG0i/pU=;
 b=oHC4N+AS0tZvW9BnfLxc0MtnwQ60cOln/7X81OUJHU/qJxkW4KSPU2wnHHa11RN/57LwWBZj4nONj0HAE53PPxefM+B8qr9ATPt2/FopSK3Gc+3hm9i/s4Qrv/bPtBg0B0Y4SMTOgE+inUdLeTXMyOPiBQ+ns8+yTudke+ZJXgSXCpaw39crf75hrgHDNcx/GKj2OD3EZ3jUvWRQu3bvHitGP9fnn5IUIpFQOQaGDeiJUa1ckFqTZ+dLsX34AeRBh+F5jz/G7wMiJoFwPVgS44FN9YVbifuLAXFT2e2tP4BAK6m5KTC2w/9uea7k6AB324hinlz1Gq+T89ixwzdTnQ==
Received: from MW4PR03CA0035.namprd03.prod.outlook.com (2603:10b6:303:8e::10)
 by SA3PR12MB7783.namprd12.prod.outlook.com (2603:10b6:806:314::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Tue, 29 Dec
 2026 14:02:43 +0000
Received: from BY1PEPF00026965.namprd05.prod.outlook.com
 (2603:10b6:303:8e:cafe::50) by MW4PR03CA0035.outlook.office365.com
 (2603:10b6:303:8e::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Tue, 29
 Dec 2026 14:02:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BY1PEPF00026965.mail.protection.outlook.com (10.167.244.149) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 14:02:43 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 06:02:25 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 06:02:09 -0800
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
Subject: [PATCH v9 29/29] gpu: nova-core: mm: keep BAR1 self-test page tables
 alive
Date: Tue, 29 Dec 2026 19:24:22 +0530
Message-ID: <3c948eb65bd7e0a5aeaf6bb90a3e16a30924100d.1798550026.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF00026965:EE_|SA3PR12MB7783:EE_
X-MS-Office365-Filtering-Correlation-Id: 3dd2b610-409f-45df-18ee-08df65b4688e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|261223233116899003|36860700016|82310400026|23010399003|22082099003|18002099003|10067099003|261009223027099003|261028144727099003|261102123227099003|261021123027099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 5WHQnhrOPOwFGtOzeIqn9rqP3KJo5vhs0mNqNPbTAGLWc97MVpuUFAwB3XHSi8/5jF9EUAvMCTg89Mugh8l8J2Ra+lANKbeTNv7AmhKfrLMFBaK9TS+KYycrL3j8oKS5aYCJgqMryKhNtD9//kCcq1Taxw0R3JRRIM2OumqtGC8MM8G4nM0W6khmUCepWHMXgjJhxC3pwt54F0jFkIFfVF1ymGMmau9NSSpC2BAxfGgYZwyfd0RfNR/v66lkXgdXyVn5pB/uCC8wOZ3h8yT5vzR/i7PzhbFiOr3FurZFO6XKYz6Wu9BswudEE8y1L0OvqF9eKPCf1AeHmsQoO4+Ieu0TEZj2/iRDN07cTWVWBqqsSoydqpYBtaale/zGWK69hkbhBi90msuTOFufGzy5Vzv1ntptoFAfcDWPomMykjm0rzAoyDexnuqbuXaXTIZi81FQ8wAymPRxnwL4Ldb0FkPDPq33Tzkk8AJwfvmW80RCay7CamdbKqRwyU1EmjGzpz+eRLp74PsQHSnJQgIcHPZXqGHl9jJxaFdvhh7EauEPAjqETCtJgw9MSBoJKm2yUQeZ17YYuiYiQKCylFRKc7P0a2mpVPw8gAC3AAC+X92zPKLCeYpLdr0OPp4xPJzg73KejTtefQW49kHMWdV5Z/TBgxPY/NVjv7xR9tu0FF8zSOqRpU6uw+fim+eEN5222WAn1E3JSkzcaxLeFctxPQ==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(261223233116899003)(36860700016)(82310400026)(23010399003)(22082099003)(18002099003)(10067099003)(261009223027099003)(261028144727099003)(261102123227099003)(261021123027099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: DFy7S4OBrMBUijrh76axPMNTE1on76lBi41gFxwDKnmGWI6uhzGDPbdPjSLETfMQTO0OdS+I0b7sRSyNzVFokzJAI1bWCzMFI/NziEJNCaA/DmUyDPqvl1VCkMryo9Q2TZhD5zBvJQCQHUmoQRA+b0rSHurvyZgjpZ8UpkzkASZ0UBjL0nrD2DaKHJT0htt9s1lvRQzPwuYpPdjhrMKEN5LQmIx2D3k5+Z7QTix9yg0AIGgAO+J4omI6kraDj+vmFvgX9Fos9tC6k7PmviRwGjSfPLnhvu3wCFXR6gYBefq1oqEKakOVbMuLEgdxDHUWGA2U+NaeMvc+3ma/wmsRbR0eCSc219IpHzQlDcV+BllS1wqmcgPnNNXq/86dEgHGWhIuUezIO+jPl/5EGfx2F9aA2TSm3wqfawQIs0S07LNkIfyxSPWZmsrGxOskRQfQ
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 14:02:43.2253 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3dd2b610-409f-45df-18ee-08df65b4688e
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF00026965.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7783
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

Tests 1-3 of the BAR1 self-test create a temporary Vmm on the live BAR1
page directory. Dropping it releases its page-table pages while parent
PDEs still point to those pages. Reusing a freed page for another leaf
table can make disjoint BAR mappings alias: unmapping one vGPU then
invalidates its sibling's mapping.

Use the supplied persistent BarUser's Vmm for Tests 1-3 so the installed
page tables remain owned until GPU teardown. Test 4 already uses the
supplied BarUser.

Fixes: d669686f8170 ("gpu: nova-core: mm: Add BAR1 memory management self-tests")
Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/mm/bar_user.rs | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/nova-core/mm/bar_user.rs b/drivers/gpu/nova-core/mm/bar_user.rs
index e72318b15b99..f1ab14cdfcc9 100644
--- a/drivers/gpu/nova-core/mm/bar_user.rs
+++ b/drivers/gpu/nova-core/mm/bar_user.rs
@@ -379,8 +379,8 @@ pub(crate) fn run_self_test(
     let test_vram = VramAddress::from_raw(test_vram_offset);
     let test_pfn = Pfn::from(test_vram);
 
-    // Create a VMM of size 64K to track virtual memory mappings.
-    let mut vmm = Vmm::new(pdb_addr, chipset.mmu_version(), SZ_64K.into_safe_cast())?;
+    // Page tables installed in the live BAR1 PDB must keep their owner until GPU teardown.
+    let mut vmm = bar_user.vmm.lock();
 
     // Create a test mapping.
     let mapped = vmm.map_pages(mm, &[test_pfn], None, true)?;
@@ -543,7 +543,7 @@ pub(crate) fn run_self_test(
         test3_passed = false;
     }
 
-    // Release Tests 1-3's Vmm before Test 4 uses the GPU's BarUser on the same PDB.
+    // Release the lock before `BarUser::map()` acquires it again.
     drop(vmm);
 
     // Test 4: Exercise `BarUser::map()` end-to-end.
