Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93341606A331
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:54:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=R6xseebU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04FCC11334E;
	Thu, 17 Dec 2026 18:54:12 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013045.outbound.protection.outlook.com
 [40.93.196.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CBA5411334F
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:54:05 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f4l7IXPK6C2DgPJ1avqcDl04fBLBTtgm/7b18JHmIvqArnFUeKngPCEjpIdi31ILbm4RVKSnkT2z5cNR61/xdx1ZF/0KhltywCE6uLmGDgyToBf8haiOUGwSv+Kwqn6/HrxJUC8fy5ao6FCNPwtISe+ZYZXOQcZo6hi9buNPjwYCzXZrkbD3NzgWFWaY1QvUiJh1slRFeOBvydyRhPTldGARmkLVr9Uz0ZgyXQ7XVnu+x2eDV3rvAb0IGuxasbXHNfklUt5xsESnhqkDe4P3dxQjoMP2hvVVchbDcHP8iuMeCcgO+iQsiJnkyF6QK+J7o6hXTEAjfO9KzjvFZZDl8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+mCMksT1HOgcQ67ivGKu83y/bQpCU8YSxAKFf9wOOrI=;
 b=rx961NY/SxNcO8pNMK/R6OqEJxjshOxIApRP21crWNva2z0j3gsZmaaslmJxBVT4hdw38Yojk5q5dFUaMjKP84LklVRrzNN/YMvOjzS5nUP7rxphMjpK+c0GFqOjBLyre6h5m0S505HBNdsKevPzQdlr5t9GboEW9IKXrqg6+Kd5suAaytI1z0i7Tm8KWF/dDFBJDti6pe4n6AgFwsIrTTL8r4RBNpeWHXJoR13ArtFEBHnnE9xQ2IMYME41BlHCN9IqXL+lbbztlAEvmqdXurNcjiQDlmUdCKtw1EG6KoOQhkDojgJO0YxCJn1VBXnctvpSRCzg7EXjASs3af8xRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+mCMksT1HOgcQ67ivGKu83y/bQpCU8YSxAKFf9wOOrI=;
 b=R6xseebUt2t7kqLxAS+xb8TsBVc32Lr6Pxb/MNQCvSsP6v5dkbbKwGzzUBgWbSK+MJQKPc9EmOqlH7Dj/LosP37y6I2/5R47EI8NVYu74JqctKk3HgKcx609CVacCLOf5O4xXBDmiUeNp72hB7NqWuycNKIgAe99DWZ3tO8pLVAVOusXDANTttCRXSCAdIS3trAebiidAuETH3WASHCHeoxpZtYD1xmqvPlTPht7ukdYBKMMpcurgPdASc6WkkeM4xZ1L5zuQthM7cvilcZuRcPQI7PoQd+Fq+km1TE3Dmqsu13xPI1G7VEyBLHy9hRvXf7fbdzpJbyGlG+IxyXuDQ==
Received: from CH0PR03CA0391.namprd03.prod.outlook.com (2603:10b6:610:11b::10)
 by CH9PR12MB388294.namprd12.prod.outlook.com (2603:10b6:610:313::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 18:53:56 +0000
Received: from CH2PEPF00016D4E.namprd02.prod.outlook.com
 (2603:10b6:610:11b:cafe::30) by CH0PR03CA0391.outlook.office365.com
 (2603:10b6:610:11b::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 18:53:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 CH2PEPF00016D4E.mail.protection.outlook.com (10.167.244.123) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 18:53:55 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 10:53:25 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 10:53:10 -0800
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
Subject: [PATCH v8 32/32] gpu: nova-core: mm: keep BAR1 self-test page tables
 alive
Date: Fri, 18 Dec 2026 00:14:40 +0530
Message-ID: <dfa13f7b6acc81ec2088c3beded4ee2ea9bd0536.1797530386.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4E:EE_|CH9PR12MB388294:EE_
X-MS-Office365-Filtering-Correlation-Id: 65ff14a5-9a05-446a-18a2-08df5c6f1a21
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|82310400026|23010399003|1800799024|36860700016|22082099003|18002099003|261021121427099003|10067099003|261102123227099003|261009223027099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261021123027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: NzO5jXcBhQXTtxKJHK4YjrLEHYgbnV3B5Z1in9ZH7jIc1Jwz2kTtQ45WOWDOyXa6o5N+CnCuwVaG3AT8sxlrDW+gzQdd2P/3VKGuqxgzZYPvd28EAo0ESddbtri2UDn6+lvfV2qhFKq4bBcmFWU1WrihezsTHJuXZVt6KeR97F2LEOo8cXuvriOPJvBtZmzKYWHligAIhv22xl7AJ1tNqOwQLJD+GQNtE5sn2iuubaNxaDBZ7h42DJLAyZL9YCYf56xsGGfoj0BYQZDEertcs4OX6K/aDqxXHR9NSDbL7WFhO2dE5iw8FrRGD23Rz7fuaE+x4qYjvMV39v8M/zuyBay83+N0dsSpoTwD6F2hiZ+tHt37avhGE4g7uRgO3Lp7T5v8so5QgbgJZU7vT2OjFfvAzSuv1MmQ+uMvvYGAJvr7Ki5tHkEbp99yWPFhwldI074eDk5eXfInRb3rdAXk1GbWxs5QyExm8cOFPGVYjGdBDYOV2WKt1RHsyCGkiq2m2KCO8J9t+Lq0Fq650Sm2UNqcrbZArGSuw/Rh1OBxuSgZjj9XCrY8HDxT9MFcK6Gzk7bhFIRuDQ9xXslb4M8TNBoO3i75kN3efPkF8LTpa5GmVMtxx1p7AaAZD9rnkcYHG8VGjZnEZYM1JDvrcopVMoho5MWS9TlUGUwxm37yb74R69mEhQj2nVjcwwkrEBfVIgy4aP26n6tikEs+L7CmJg==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(82310400026)(23010399003)(1800799024)(36860700016)(22082099003)(18002099003)(261021121427099003)(10067099003)(261102123227099003)(261009223027099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021123027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: sNhgWVSTFBwrTbKHu/jeMEfxaKrNN+vKOvFqahussw7Axam6XzmRXb3+mSxiKe7EazfZd7lMIMTy6Caf5NzxpYQ4zWtVRLPW+ZJDFVo2zXk6JjAclVvrW+q+lc0IoAVoRlarN2RR6bI0ujjrxtYyAdhSZEgUxbI3qU10GQij47kPkpf4gLdrXjn3rpTsuhT0plsLmmEV4BCWmFrQZ3UVPC+0qf9bhD42yM1Up44X9LtLZcP+ZopmZWFFLogw+Xl0BJXRiUfv6lR0x9KjwVdMZUPzvdt0ixWH6aFfQLJe555cMEwWLJim7Et3PKC0hLAslXe72t5vXTPvs6Le18emNEmxhD6nn9Psal/E9y0kj0HnEWZt89//IoXcIK4NemGCY+FurNdXFVAzgQypMOcMUAlJk/7Y+663/en26EOfWRXILtQl7QAqGLSzzvzrU89d
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:53:55.8320 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 65ff14a5-9a05-446a-18a2-08df5c6f1a21
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF00016D4E.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH9PR12MB388294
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
index f4d857ed5832..ac849442d950 100644
--- a/drivers/gpu/nova-core/mm/bar_user.rs
+++ b/drivers/gpu/nova-core/mm/bar_user.rs
@@ -374,8 +374,8 @@ pub(crate) fn run_self_test(
     let test_vram = VramAddress::from_raw(test_vram_offset);
     let test_pfn = Pfn::from(test_vram);
 
-    // Create a VMM of size 64K to track virtual memory mappings.
-    let mut vmm = Vmm::new(pdb_addr, chipset.mmu_version(), SZ_64K.into_safe_cast())?;
+    // Page tables installed in the live BAR1 PDB must keep their owner until GPU teardown.
+    let mut vmm = bar_user.vmm.lock();
 
     // Create a test mapping.
     let mapped = vmm.map_pages(mm, &[test_pfn], None, true)?;
@@ -538,7 +538,7 @@ pub(crate) fn run_self_test(
         test3_passed = false;
     }
 
-    // Release Tests 1-3's Vmm before Test 4 uses the GPU's BarUser on the same PDB.
+    // Release the lock before `BarUser::map()` acquires it again.
     drop(vmm);
 
     // Test 4: Exercise `BarUser::map()` end-to-end.
