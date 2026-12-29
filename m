Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C92D606A335
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 13:57:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Q/0MjYUU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ABD8210F139;
	Tue, 29 Dec 2026 13:57:30 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012008.outbound.protection.outlook.com [52.101.53.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ABADD10EB18
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 13:57:22 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fzSjILdmNjrPnExTqXqF9pPwJ4w3NnR7cWcK2Bu+F5yofj2LE8KoTXXFcEFdcGaMSDC6OCyHT1dYI+O9o1JfeWUA8gvvQ/Lh4Yps1tzYJf7FnnDiuV0+JHdiTK/63fy10b5XpGQ1bIe0OxZfetIiuekuxLlvubGa3Uz01VmoekNj7S2FENJBIDfXZPpOn89JdE3Nlx60mnRo9NakXzR6skEBPXlxQUtTBNsGc8iyUZOwoHKPxn0qv38bdlz2ZEZdaj3KHD5Kne7Bm8aN7/iH7RUxFuw9XMS+dUhHWUHHsEn4XR7CuJOD+9VQGh7cccV/oRlgflBcnrgX2RTh3zkM0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N8d7Hijh1caMf9MnnZ7Towmr1Yy+o/5sMG8BKwggp/o=;
 b=lkRNH65cktjgLxOcWk+fuZ4UB120kWqUP2HuTgFHukEr1pHRtM5CvbH0Ziy3+vdYJeoV+SCXlwmzFPiSqAk7tcaAoPju7iiSpFjqTt+W1Xc3hW8vOw+w5haIQ+k/7ZZkgcrBxO1QNxzac6vcYHfjoJTbJSvHPB/j1UevqqQFfn1RcZCotgwrOy7yAWt5SkJwadEVU4h/LYXoTF1Qchc/IELQ4bGV9LQo3Gc3pU3B1zU1TRSNtoeSCpnDy+KzuYjA6lOGPNS1pfbLPLP+yfV3b5SychKY5YhxUS6eaKZTH5DzmXBgflNLl8Zz4/IR/z2VvyrLYlRVl6Suojv/qOfaRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N8d7Hijh1caMf9MnnZ7Towmr1Yy+o/5sMG8BKwggp/o=;
 b=Q/0MjYUU0u7CsDk0M4531grjvVEhMIw7XNKs31ZqHg7JLyDwBzYQOTKKCDriYfnu7ESjbYjlwRx8Qqpa1C7bK+AEdk/eu90z6Bc12pz2mJO6oQTzBHmTBq0CFA+WoAT5Zg4ELHQ1C2/zqwZCmMTZQST+68+Roy+xFYEzZnG3wSMBoqvrPEjPGucpS7sCCSL4QO3YRPcxulVmuyqPP0yzGXz/NnubhugaUQVEwwQnGdbd4ZOsWIhd841f214kd1N3L7c8JX/QAHlNL8COhC7zAoVRrQwtqIZIRn3hjI8Je5i4o42yjQj1+YCiLCv0v/YDfaqPCng2FnwmX5F7GwQK+g==
Received: from CH0PR03CA0344.namprd03.prod.outlook.com (2603:10b6:610:11a::35)
 by SJ2PR12MB9006.namprd12.prod.outlook.com (2603:10b6:a03:540::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 13:57:14 +0000
Received: from BN5PEPF0004698D.namprd02.prod.outlook.com
 (2603:10b6:610:11a:cafe::7a) by CH0PR03CA0344.outlook.office365.com
 (2603:10b6:610:11a::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Tue, 29
 Dec 2026 13:57:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN5PEPF0004698D.mail.protection.outlook.com (10.167.245.42) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 13:57:13 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 05:57:00 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 05:56:45 -0800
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
Subject: [PATCH v9 08/29] gpu: nova-core: mm: add BarMapping
Date: Tue, 29 Dec 2026 19:24:01 +0530
Message-ID: <e3e924f663ab02373f4e67c48762cad555b2325f.1798550026.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN5PEPF0004698D:EE_|SJ2PR12MB9006:EE_
X-MS-Office365-Filtering-Correlation-Id: 1e016b9d-e6a9-44fb-9813-08df65b3a45d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|261223233116899003|36860700016|23010399003|7416014|376014|1800799024|11063799006|56012099006|261009223027099003|6133799003|18002099003|22082099003|261102123227099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|261021135927099003|261021123027099003|261022105027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 9A8mYhdH2jrq1n/1Ao+XhAB+HrFu06BlKAm/stw5Ngl+gL8HJFCA1rbXxbWHLKShCEcYN6+tFUhI5IakcLYC/9dhFH2P8xW4U+EX9agQmAxYTSqUAMyzO0ilE4NeRa0R4LVCb2G5D8uahPp+6Fnugqeva71QwfLQ9asuuGcf1HAnUq4SgQCNE/OO7VSxDIkz6tRZbSpbv4NTtdNp2OYAQZpVEIO6HiRpyW9nyIA+0Bxm/aQC5hROGPoliCQCxJarwsBE2LyWzf5//Unzr+NjER9VzdSWzLj84WIsSY65n10CfTTpBjDTqSnb+HTPxhsjj4FgcUDMkqi8LNSQ6C+0JWiJHHZ7A3sxnG37Shq0QDZDw0jutzqzq3qzF6nXkQ1EkdK0E6mZLmhqD0uxcycH4cov57D0xhkK2hMR6EuF0dqYCGTGnIn+B5EX/07HO/+1oHpGmhPP3q0t5YFO6dInmKJHIaMp8kYuDZCMU8A5fnGIlyngnRu2dyaBQJxGX7khPioWZauntU8+Vuc+/5OHcgJDQ9nSJ/g6lBSf7Kr/bhLnOl9ifnPgkjeF7mCZOFLPKjwDNA4cvRlXTB9w2eiFk+XB9lUhGng1okzxk92XQL39pYSCKV4w1xD/CbQCglKSPcRrre2+c1ZpJZs7OIUDvZbcOy0NJ/JNZZQ9T67ED8uf0GByKDhyzGBYbqIc2rcFmmZm5bwUy4pRJ5ze8FzDGA==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(82310400026)(261223233116899003)(36860700016)(23010399003)(7416014)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261102123227099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021135927099003)(261021123027099003)(261022105027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 2fLLbVex7rA6p8P8yn+4MUxmE3mFwHnav0deQc21pYt3h8YsCyPdhXNQZZI1LWu8guwmRPn3CSjroIYu1eM68f1nCRWYEkT9S0cOz20/peGv7td1KXYe+hurmvh2dq6P2FvpnRP2JOCypoLi5+5/MCtPLZt1FV/Au6kTCHMJcjcxxi7bcqG9emb3F1mmE9y7Hf5fTugD10Aprybj53/+MK0+9gnRl9J6EfSLjNONSUJMCsWHdf3gxS+T/wYIKBMcotergwcP1xCsvyhsHTLXBbOg+/zy+HWAUt7fehFpinKp2PRtg2z2TWcej6B4ZYk7k7qSh06ymjTuu3ZCdkU8OeupzqhMIeNB0dhrJ9AQ0nSeAh/QhrP2enqEzkxrsXzM7+iawYjZm2A3TnEdtJ4T+agdcp+5zIt/Ts7FnFMb3SEweDMx4umCwiNnfptCDRt8
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 13:57:13.9686 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1e016b9d-e6a9-44fb-9813-08df65b3a45d
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BN5PEPF0004698D.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9006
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

vGPU communication buffers need CPU access to regions within their
VramBlocks. Add BarMapping to map these regions through BAR1.

Store a VramRegion view that borrows its backing allocation, and carry
that borrow through the mapping's lifetime. Borrow BarUser and GpuMm
for mapping operations and unmap on drop. Use a higher-ranked cleanup
callback to keep the resource and backing lifetimes covariant.

Provide an explicit unmap operation that consumes BarMapping and returns
the borrowed VramRegion on success. On failure, return FailedBarUnmap
with the error and mapping resources. The failed object exposes only
error() and region(), so the type system prevents further MMIO access
and unmap retries.

Dismiss the automatic unmap callback before the explicit attempt. The
owner must retain the failed object and its backing allocation until
device teardown.

Cc: Alistair Popple <apopple@nvidia.com>
Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/mm/bar_user.rs | 121 ++++++++++++++++++++++++++-
 1 file changed, 119 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/nova-core/mm/bar_user.rs b/drivers/gpu/nova-core/mm/bar_user.rs
index 1ac03d0ede5d..619ba6393a65 100644
--- a/drivers/gpu/nova-core/mm/bar_user.rs
+++ b/drivers/gpu/nova-core/mm/bar_user.rs
@@ -10,9 +10,17 @@
         Mmio, //
     },
     new_mutex,
-    num::casts::arch::IntoSafeCastArch,
+    num::casts::{
+        arch::IntoSafeCastArch,
+        FromSafeCast, //
+    },
     prelude::*,
-    sync::Mutex, //
+    ptr::{
+        Alignable,
+        Alignment, //
+    },
+    sync::Mutex,
+    types::ScopeGuard, //
 };
 
 use crate::{
@@ -23,6 +31,7 @@
             MappedRange,
             Vmm, //
         },
+        vram::VramRegion,
         GpuMm,
         Pfn,
         Vfn,
@@ -184,6 +193,114 @@ fn drop(&mut self) {
     }
 }
 
+/// Resources required to access and tear down one BAR1 mapping.
+struct BarMappingResources<'res, 'reg> {
+    access: BarUserAccess<'res>,
+    mm: &'res GpuMm<'res>,
+    region: VramRegion<'reg>,
+}
+
+/// A live BAR mapping that borrows its backing VRAM allocation.
+///
+/// The resource borrow and the backing allocation's borrow are independent. Dropping a live
+/// mapping attempts to unmap it and may sleep. Use [`Self::unmap`] to handle errors explicitly.
+#[must_use]
+pub(crate) struct BarMapping<'res, 'reg> {
+    inner: ScopeGuard<BarMappingResources<'res, 'reg>, for<'a, 'b> fn(BarMappingResources<'a, 'b>)>,
+}
+
+/// Resources retained after a failed BAR1 unmap, with no further MMIO access or unmap attempts.
+///
+/// The owner must retain this object, and its backing allocation, until device teardown makes
+/// the stale mapping harmless. Dropping this object does not retry the failed operation.
+#[must_use]
+pub(crate) struct FailedBarUnmap<'res, 'reg> {
+    resources: BarMappingResources<'res, 'reg>,
+    error: Error,
+}
+
+#[expect(dead_code)]
+impl<'reg> FailedBarUnmap<'_, 'reg> {
+    pub(crate) fn error(&self) -> Error {
+        self.error
+    }
+
+    pub(crate) fn region(&self) -> &VramRegion<'reg> {
+        &self.resources.region
+    }
+}
+
+#[expect(dead_code)]
+impl<'res, 'reg> BarMapping<'res, 'reg> {
+    /// Maps `region`, which must start and end on a page boundary.
+    pub(crate) fn new(
+        bar_user: &'res BarUser<'res>,
+        mm: &'res GpuMm<'res>,
+        region: VramRegion<'reg>,
+        writable: bool,
+    ) -> Result<Self> {
+        const PAGE_SIZE_ALIGN: Alignment = Alignment::new::<PAGE_SIZE>();
+        const U64_PAGE_SIZE: u64 = cv!(PAGE_SIZE);
+
+        let range = region.range();
+        if range.start.align_down(PAGE_SIZE_ALIGN) != range.start
+            || range.end.align_down(PAGE_SIZE_ALIGN) != range.end
+        {
+            return Err(EINVAL);
+        }
+
+        let num_pages = usize::try_from(region.len() / U64_PAGE_SIZE).map_err(|_| EOVERFLOW)?;
+        let mut pfns = KVec::with_capacity(num_pages, GFP_KERNEL)?;
+        for page in 0..num_pages {
+            let address = u64::from_safe_cast(page)
+                .checked_mul(U64_PAGE_SIZE)
+                .and_then(|byte_offset| byte_offset.checked_add(range.start))
+                .ok_or(EOVERFLOW)?;
+            pfns.push(Pfn::from(VramAddress::from_raw(address)), GFP_KERNEL)?;
+        }
+
+        let access = bar_user.map(mm, &pfns, writable)?;
+
+        Ok(Self {
+            inner: ScopeGuard::new_with_data(
+                BarMappingResources { access, mm, region },
+                unmap_on_drop,
+            ),
+        })
+    }
+
+    pub(crate) fn region(&self) -> &VramRegion<'reg> {
+        &self.inner.region
+    }
+
+    /// Returns a typed MMIO view of a `T` located at the start of the mapped region.
+    ///
+    /// Returns an error if a `T` does not fit within the region or is not properly aligned.
+    pub(crate) fn view<T>(&self) -> Result<Mmio<'_, T>> {
+        // The mapping covers exactly the region, so this also checks that the `T` fits within it.
+        self.inner.access.view(0)
+    }
+
+    /// Consumes the live mapping, returning its region only after unmapping succeeds.
+    ///
+    /// On failure the returned object retains the resources, prohibits further MMIO access,
+    /// and prevents automatic cleanup from retrying the operation.
+    pub(crate) fn unmap(self) -> Result<VramRegion<'reg>, FailedBarUnmap<'res, 'reg>> {
+        let mut resources = self.inner.dismiss();
+        match resources.access.unmap(resources.mm) {
+            Ok(()) => Ok(resources.region),
+            Err(error) => Err(FailedBarUnmap { resources, error }),
+        }
+    }
+}
+
+// Independent callback lifetimes keep BarMapping covariant.
+fn unmap_on_drop(mut resources: BarMappingResources<'_, '_>) {
+    if let Err(error) = resources.access.unmap(resources.mm) {
+        kernel::pr_err!("failed to unmap BAR1 region: {:?}\n", error);
+    }
+}
+
 /// Run MM subsystem self-tests during probe.
 ///
 /// Tests page table infrastructure and `BAR1` MMIO access using the `BAR1`
