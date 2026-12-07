Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B44606A32D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gC6FcSZx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D09DF10F564;
	Mon,  7 Dec 2026 18:05:38 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012027.outbound.protection.outlook.com [52.101.53.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4239310F564
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:05:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oM8fTYNBhEL+NRt/vVhE0Py3yOh7HXPI1gMhIDsO0QivGnmJ+uIiZ0KF2NrLT+vNBZEEynV900zAx4K6tvD76PQsYXZEyoJ6moiM8+fgEky+NdxCJPpkdWGOP17cMPemleyTSDnCVoNm1oPK8XjBn54nlAdSHlT/gvWbp8CjfkyQe71QhTYYSp8o752+8mqPs6NFXTGdEyEpiRHFNsIojqWRJ22M8bH4fi0qSAjv1eFqR/ybE4YO01dvHYTCLuC03fW6mlXhrypg7bcFejbAII06OCU2vdW5A20jIlqjAGp8ubrSKovSSS89TfMrBCbRrmy9omwjJymARt38LhhYyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iSrlLKRiPICw7QsYIgs7wGTFmJJbpeEDPWbYovXMVOM=;
 b=cYFYJNhk07A0yf+eAOZvOsJD2ae6yW3l84XC7NFPuQyhQzyzQCRP4yYR4AHU1MkRiv3iKXjEW9tblBqvMNhrxs8f42U6T33PYS6RNXTPpClzCtRtSvEF1Y0WhTsX9RLwX1MgMgahvp9i0Vgutdhqsn8Y4kpYOF5IgbV3iZYHTfYkwY+GmMwgH0/YzzWwK5fxYs/yaR3GpoC98mEuC1Mfghf6bR6rB67APWwwGS7O78ZeoOv5uu1pxw3pNNmfoxadeEqWoSZggMvcMaYB0FsxyQbWNkuqJ6vIL2AThuxTiv+xD3xfCWrJhl70Bwa82TWPbDTC4Ff/kEwxXWkC+qYQnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iSrlLKRiPICw7QsYIgs7wGTFmJJbpeEDPWbYovXMVOM=;
 b=gC6FcSZxbHtKrK9QauU9O8lAH4KICNJPgryIMskEsu/MMDrzl6ke8oRVMUb4XY0tVNiw8BeO5l50RTnTjkbNaB03DRM/I+VV1ge3F4OmEngvVRep1H6/tXe4V030jEvA/DW1eC6Fn501p2r//pTxDST6t5kzR5zaC474l+zBnA9b6gMWj2+0S/Gn8v/5Vmc6gBwn7TD74INAB50nfFmmIaJC0a+0JqI7yFfh3rZqML1wCEjj2wTj3LDKi9FZAsTslh4sTgNrFSggT8wIXQ0MXZaiQB0ZgZjd/R43SbcE7ChmhYZ1duPsTPvB9vx0B5yjbFbLyAP08AZp1pCd6MxmPQ==
Received: from MW4PR03CA0199.namprd03.prod.outlook.com (2603:10b6:303:b8::24)
 by MW4PR12MB7262.namprd12.prod.outlook.com (2603:10b6:303:228::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:05:14 +0000
Received: from SJ1PEPF000037B4.namprd05.prod.outlook.com
 (2603:10b6:303:b8:cafe::46) by MW4PR03CA0199.outlook.office365.com
 (2603:10b6:303:b8::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 18:05:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 SJ1PEPF000037B4.mail.protection.outlook.com (10.167.244.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 18:05:13 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:04:48 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:04:34 -0800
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
Subject: [PATCH v7 13/34] gpu: nova-core: mm: add BarMapping
Date: Mon, 7 Dec 2026 23:30:52 +0530
Message-ID: <09cf888237fe98b092e1fe690f588fcc315afd4b.1796642647.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B4:EE_|MW4PR12MB7262:EE_
X-MS-Office365-Filtering-Correlation-Id: a125e21d-69ed-458c-a9d5-08df548ca459
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|7416014|82310400026|18002099003|22082099003|10067099003|261021135927099003|261021123027099003|56012099006|261028144727099003|261022075727099003|261021121427099003|261026121527099003|261022105027099003|261026140227099003|261009223027099003|261102123227099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: eQjiMm2r7FLrO36WBKEzh+8qDht4OZl0nFmGYbui3cCsbjwphIRo7/Sh36AuC3c5jFvX6VXZHuHr/4d4mgGdF9e43aU0m+qqimaw5wkOCrTZJf5wrcmGYJ9i2KRBPW0kRRBjp9C+UiBYDv3gTm4Tnbx6z3DlFvJns8ABmibUoQipwmEQZXJPJ+N7+sBetDNVVNd/CI9iEOzATAEqxaFAsDnlTpyq+8p1H7IFN4LVsdjq144Fh4tS5+ow/sBZKclj/r3HGTO010H6PhPNucR5d1TjT3R6LkFzulidYdpHUcM8ktpMVzB7xWvOPqxGQX7Wzfbo/uyJW0+YiQs1qc39UXdWo2KE03D2IT+Zm+wS9Y32L8jkBGW3zXZE8nyP1GC889yi4AkDZLZIZrfcI5JcKuARMbagVtUkDZrDqai5aVA2oBZr8LtljuE5A3DQByJfSrpQmM17PkUPT/P6vlnQZ88KgAcloHAzF4SD7WnK+Yh0b6zcwJxe3H1HoEgX1y8MHlrYLkNXV/acMocHBRH8zxkYc2q8R2IMC8dss1nq/ArsX1arDdQuna56YgwiUsgLgHpJlazuVNuqQm47ZJAlb8txhx16QF5XK87ue3bR6HT4RA6MgthBw9BFRlySwjcIyWgAHi6YNovvSpvClm07pH4BLzNNOoLIZP3WN8Fatx0rAoYuw5RhUL/mZR/xVfy86VBpUOVIkCle2VfLiTzayg==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(7416014)(82310400026)(18002099003)(22082099003)(10067099003)(261021135927099003)(261021123027099003)(56012099006)(261028144727099003)(261022075727099003)(261021121427099003)(261026121527099003)(261022105027099003)(261026140227099003)(261009223027099003)(261102123227099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: fFp/OzqJvr7cEYMJvl1s8bM3hmpSooMIziWy5eYMCFNBygJFwZNdwzsgFOe6BtVEzSgm976XCvC5PgpJ9871UcLbJlgNlPIYkJDxehnzdIr+ZTwv+XW9rPPMUzNzkZGm09/fAPVSRdf3JKwCO6xw9yT7eGDxOJ6w14XP6OgpadwhWNMOo9mqb1FUl/B49urHjYG7P5Ivft9EZ9loEMUSVtlDMjTaqsBFXfu7bvtnx7+ldDhivA9pbemXC+UiE0bZ4Tv7VGLomOK+ZWXlKcNEcdQmjSJy1+dMxRT0/QlXT3s8KPGAxOnt+R8ywhwoqsdRLQzTDfKVgwYvoeTnx49WDmtnS3mbk7z1x4a008T5VRJrHcP347mwBsxrz0XcgqyzElQ0J9AHOVxyUKifsbqZR/NIkwn5GkhEkNl0QV+NZLvrEHsDBgQarmS7M6X7xFpr
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:05:13.9108 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a125e21d-69ed-458c-a9d5-08df548ca459
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B4.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7262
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

vGPU communication buffers need CPU access to regions within their
VramBlocks. Add BarMapping to map these regions through BAR1.

Store a VramRegion view that borrows its backing allocation, and carry
that borrow through the mapping's lifetime. Borrow BarUser and the MM
mutex for mapping operations, and unmap on drop using the retained MM
dependency. The mapping does not acquire shared ownership of VramBlock.

Provide an explicit unmap operation so owners can observe errors before
releasing resources. Keep the mapping and borrowed region on failure,
remember the first error and reject subsequent accesses. Owners must
retain failed mappings and their backing allocation until device teardown;
drop does not retry an unmap that already failed.

Cc: Alistair Popple <apopple@nvidia.com>
Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/mm/bar_user.rs | 109 ++++++++++++++++++++++++++-
 1 file changed, 108 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/nova-core/mm/bar_user.rs b/drivers/gpu/nova-core/mm/bar_user.rs
index d87a887ce0c4..8f665fb674e1 100644
--- a/drivers/gpu/nova-core/mm/bar_user.rs
+++ b/drivers/gpu/nova-core/mm/bar_user.rs
@@ -10,8 +10,10 @@
         Mmio, //
     },
     new_mutex,
+    num::casts::FromSafeCast,
     prelude::*,
-    sync::Mutex, //
+    sync::Mutex,
+    types::ScopeGuard, //
 };
 
 use crate::{
@@ -22,6 +24,7 @@
             MappedRange,
             Vmm, //
         },
+        vram::VramRegion,
         GpuMm,
         Pfn,
         Vfn,
@@ -171,6 +174,110 @@ fn drop(&mut self) {
     }
 }
 
+/// Resources required to access and tear down one BAR1 mapping.
+struct BarMappingResources<'res, 'reg> {
+    access: BarUserAccess<'res>,
+    mm: &'res Mutex<GpuMm<'res>>,
+    region: VramRegion<'reg>,
+}
+
+/// A live BAR mapping that borrows its backing VRAM allocation.
+///
+/// The resource borrow and the backing allocation's borrow are independent. Dropping a live
+/// mapping attempts to unmap it and may sleep. Use [`Self::unmap`] to handle errors explicitly.
+#[must_use]
+pub(crate) struct BarMapping<'res, 'reg> {
+    inner: ScopeGuard<BarMappingResources<'res, 'reg>, fn(BarMappingResources<'res, 'reg>)>,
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
+        mm: &'res Mutex<GpuMm<'res>>,
+        region: VramRegion<'reg>,
+        writable: bool,
+    ) -> Result<Self> {
+        const U64_PAGE_SIZE: u64 = cv!(PAGE_SIZE);
+
+        let range = region.range();
+        if !range.start.is_multiple_of(U64_PAGE_SIZE) || !range.end.is_multiple_of(U64_PAGE_SIZE) {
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
+        let access = bar_user.map(&mut mm.lock(), &pfns, writable)?;
+
+        Ok(Self {
+            inner: ScopeGuard::new_with_data(
+                BarMappingResources { access, mm, region },
+                Self::unmap_on_drop,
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
+        match resources.access.unmap(&mut resources.mm.lock()) {
+            Ok(()) => Ok(resources.region),
+            Err(error) => Err(FailedBarUnmap { resources, error }),
+        }
+    }
+
+    fn unmap_on_drop(mut resources: BarMappingResources<'res, 'reg>) {
+        if let Err(error) = resources.access.unmap(&mut resources.mm.lock()) {
+            kernel::pr_err!("failed to unmap BAR1 region: {:?}\n", error);
+        }
+    }
+}
+
 /// Run MM subsystem self-tests during probe.
 ///
 /// Tests page table infrastructure and `BAR1` MMIO access using the `BAR1`
