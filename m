Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D2A0606A33E
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:40:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=j1r01CYc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5FE2D10FF57;
	Wed,  2 Dec 2026 08:40:42 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010059.outbound.protection.outlook.com [52.101.46.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D7BC810FF57
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 08:40:36 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IRVNn2T78ic0QaoDGOs+RQ5InMvF1tFvtBoYH61fC7CP5/ebOeYS+4OXx+JA66i0wYSkU3mEdLD3718X6EtwuERHGtkWOrC5UTCPAORarEvxKXG4xgJcpKmiAzsz/0hThXot1ce56Tz2exnauUpoFHek2eXHQz7J0P74wG8Fqc5HvWDVai2l5RsM6a7XeEGMnSrWZpU1uHQVxiauebxGDlviDQJNC9b78a/NIpIc4fqQ4aDROUUxWsyfazVPWBs+jmjv7gLa5cRELBX2DYyKXTNKbxVlfO8uSzMajSa7U+lU6z3GknW2RX/N67mJ4hURHz9yPyNDDXhDZgtLtNV22w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KA5ESxVw0H4boOLdFa+JG4zfLoXnIdscH5794BbuP9A=;
 b=o5aQE0gZP/QB/E4RckrFgMICoU8pAuCZ1/5vjBlAswTexdv/A9smG+Vp268lZJCeJfa8qtCJSyV8B006RTBMwjqGlHHaGGyUZIQj9esJPR6m5QdjzR82POEPcpg2mmVKljV/fT3ZJH04ci0dgfZZz5jmuySxLwtv3A/hVjq3Dina4hAYvChOMIUte/gN0mQ7MncYyp2A9jXyzyz/0rNuo1B56cJ426Duo6JeP9hLBexnyS4o7FjKX0hNM7fc9VMVybybxWa7aLC2UQF2tMI7DJkcdCd0tzbpSHfkNiIDpQtoMYTuIJyrwxRpROyTHsYjBnXUB6JRH+nVrkLYZEIAgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KA5ESxVw0H4boOLdFa+JG4zfLoXnIdscH5794BbuP9A=;
 b=j1r01CYcZKytmTZL8Y1oGP48Gdhx2S8cT/uv3zwKS0RIPmuy2Iucio5mdIvuiCkyQ15WOk8DJWwLFxWBE7YLUFnli5pZJPdIu+WkwwTCFdz4yf2Ylj4XP9ClL+CMVEwypMjnOaFfWJNxVZiA9rTNsUFH3YpdxsxK8zmdHQUdR8L06krjJd/9UuObpMwc4f3ZXq0G/p0Q69psp7grMvdf1dHVx0je2h9PEuOGIO1ytF8A8lTfUc7JLdc4HZD75CH4mxHSJmIw5U3ztLD9GLw9JU7JFFwF02a0hPJPfMNgRasuaLkmF5r8Afqxx33G8g2w4VG7/2to7G0Eo2RJUGyO5A==
Received: from PH0PR07CA0034.namprd07.prod.outlook.com (2603:10b6:510:e::9) by
 SA1PR12MB8120.namprd12.prod.outlook.com (2603:10b6:806:331::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 08:40:27 +0000
Received: from SJ5PEPF000001D6.namprd05.prod.outlook.com
 (2603:10b6:510:e:cafe::d) by PH0PR07CA0034.outlook.office365.com
 (2603:10b6:510:e::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 08:40:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ5PEPF000001D6.mail.protection.outlook.com (10.167.242.58) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 08:40:27 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 00:40:13 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 00:39:58 -0800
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
Subject: [PATCH v6 34/34] gpu: nova-core: mm: keep BAR1 self-test page tables
 alive
Date: Wed, 2 Dec 2026 13:58:58 +0530
Message-ID: <9386dc0bd7b777272e001b830892ce1a3fa90aa1.1796191008.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001D6:EE_|SA1PR12MB8120:EE_
X-MS-Office365-Filtering-Correlation-Id: b541410b-6efe-424b-5a8b-08df504fea57
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|7416014|23010399003|36860700016|1800799024|11063799006|261009223027099003|22082099003|18002099003|56012099006|10067099003|261021123027099003|261021121427099003|261102123227099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: Xb4INUKg2R5pZgAMZkEQUf2fweHmM72pR4bQwcwtSbjy7ngiOrNiudvCye6NCjmHlkiEaKyW8lym71XadKNZSzlt4rt0hrhDhU4Zv9vDBhmFSk+NPPr65i5r6qWLvsPDh0YjbnlbksgOwplxntDZU9EDZfc8lTxv/FB1p0jHwbdGmXYmV9ZLH2M5zll2wJnpgt7XxAEn5rNA+J8m6cCNVnBqx0nqEbhsKOnC7VWUPihsl1O8LXqx9MGNclccLEdF8133oOXCEfyHrpxmnQvtzqFg/6wi4mJO/6VffYxk+m8tOK9AJc9BZh6drwtjpIKfOLNQQkuqX9QwaHl97WYSKHplD8GYt+N1hha5dqKlFr3oUQvrUEkZk1Rh3CjS+PxPanx4KAgaIXpoLKQfj66HoP4PSfcCnRq3yupU3RA31nanyFcYPVFxc21UNH04VmPKJwUnoN9MXjq1+ilTlsKJjh8kda17OeHpHwyEo6xQ65deLHB6LnnP8laSbdYJUl7MLR51bLIs+M+YLDUjt/VHQAXhSWdpvYSpGKy4r2EI6vVohkHJEwxgIPtgawwBj/9E95f4YHCUOWizI9Kjgu2UccaVSUxSox10rvzH0OODo6indTVlPnyKITRF+8EZSn2mt/wts/tS1Abq51KH5WM44wqsje5OX6PebyvWpwdCMz7h/a3p/LHB18q0ENCt6fDdOVRM3pj/eFHMSEq1AVkpiw==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(7416014)(23010399003)(36860700016)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6n+cmSVpeds0ITmRgLgo2yaJo4r6nP2gwSCUc4tp5O86Ywo4wocoos+hNHAQq/kpTL/8oR0miBwadRqgQvloQnsl6HWUfbif6Apj/puOI/2JYxpcyZ+4AAw/lRRYbqormN8RcgMjfQwjuz2z+IwE3DVnsbhG39PMHLBImXwbhkxsfIBy1Ak9f4e1kzUEfVX6PkxYHd/dgk89kgnugpHK5Qt2PEQdEjFIe4/dHvDLifoI7QZiSe9idb7NZcmfgWrLO6cfxJF04XENnWo75OHBMsjTPAT4mKWAjpKQJxCuhZ1ZGqq26bIEe9eRkxAp7p75rmoI3ZxndqDtlntHYBqfH3ij3e7Z8JziJGKjwCHfQnj/9yArO2zWHNDC21tdgHzYh2npMJ+GTxluH3NginDqyQawobtPWZ/dFZ/631SuGBFkjnS7dD1+2ZaPQwMG4BpO
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:40:27.3691 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b541410b-6efe-424b-5a8b-08df504fea57
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001D6.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8120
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
index 64802ccec37b..7bf5f71b51fb 100644
--- a/drivers/gpu/nova-core/mm/bar_user.rs
+++ b/drivers/gpu/nova-core/mm/bar_user.rs
@@ -329,8 +329,8 @@ pub(super) fn run_self_test(
     let test_vram = VramAddress::from_raw(test_vram_offset);
     let test_pfn = Pfn::from(test_vram);
 
-    // Create a VMM of size 64K to track virtual memory mappings.
-    let mut vmm = Vmm::new(pdb_addr, chipset.mmu_version(), SZ_64K.into_safe_cast())?;
+    // Page tables installed in the live BAR1 PDB must keep their owner until GPU teardown.
+    let mut vmm = bar_user.vmm.lock();
 
     // Create a test mapping.
     let mapped = vmm.map_pages(mm, &[test_pfn], None, true)?;
@@ -490,7 +490,7 @@ pub(super) fn run_self_test(
         test3_passed = false;
     }
 
-    // Release Tests 1-3's Vmm before Test 4 uses the GPU's BarUser on the same PDB.
+    // Release the lock before `BarUser::map()` acquires it again.
     drop(vmm);
 
     // Test 4: Exercise `BarUser::map()` end-to-end.
