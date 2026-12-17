Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C14260A3803
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pBJ7pEMN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5656610F050;
	Thu, 17 Dec 2026 18:48:52 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012030.outbound.protection.outlook.com [40.107.209.30])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E3C5A10F04F
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:48:45 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pG2HJ/KUWLhpQnK/IynPmyqColChogSu9XxkKOyh93w9PVO9GOmpnzT//RAWTs/3Zptnub/asCFFkcDPU/4Pt2JeUoaoIv+RMvd/YtIwf/yrIHy5t/ZilDsZ1oCCbklTwydYMUQExDiHUh7E9G0OXusJZ6Vubc0N8p5o8iVwCdGLW5SFKhu8H3+lhrEH3So0btQyle+y4u4oSSXEh9jnlYg5z/ndTesOUPzkNWV9GZLSB27rlMPi/CagXOgkf2882k7Vd2kJBxCq1lZs+74dDnaLYy9gj7O3wz+M+Y6jTakA3irRbazzNhw33iHpavLcXuFbFpdBW/PgzOGcccUmUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N8d7Hijh1caMf9MnnZ7Towmr1Yy+o/5sMG8BKwggp/o=;
 b=Rl7a2sKfqTwJ/GJZRPa8RzAtini6nnpn2uHYikrNPwXDNhSOljlcg3JJiRAtoQj+fCJcg1akTrlHgFPVcZJPhqaC02/rG0KvD5VN4WE8rKlBW5qRx+lo7hWIdlLh4D6QN7b6+9YdtMTlb6lp7X57Q4zrl8wSankrDTtC1R2u/lJG4j90asvM8cl4ZXd8fbps6v6UBKgLnhlTosyD4XyQJeF0xY6kQqNDuuK90K9HZC2c5crk3VYH0b+Gd5S+5qnpYZfchxflV2Yxp3Emyh/3Loq/d/Asph/g9dJsQCv1+7UkkqFqb80j44l774nV5IC8WYnutqcxmxXLlhij7IPcEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N8d7Hijh1caMf9MnnZ7Towmr1Yy+o/5sMG8BKwggp/o=;
 b=pBJ7pEMNJ43ku6T6SIL5FeZMQehH0F+xacK1NWQzad5yH0/izGGCSce4Eu89scWGT8SNiRACSwBeSm7OyNNTIMbuGIEZ3KmC79ZcawotCo8oZ1lZVSFHtJzntgj+TxnWdjzL+UzGB6hfqtxfb5TXGas2OlUCVQZb9qmn8vl6HjQww0N9jAL+9Ya7PzEG2mKy6+AMZGORDQHsB9HC8kX2MbhSKn2fsJumViz6x/IhB11ulmofMdPCgW+E2jTVdjXf4r9N92PSomfHNMpzECf7xjJe04XKetWD+a7b/PAjY5qoo1618G99phvj/muQcsgr2vd/k47b6LQjWN1BKpnH0A==
Received: from SJ0PR03CA0239.namprd03.prod.outlook.com (2603:10b6:a03:39f::34)
 by SN7PR12MB6863.namprd12.prod.outlook.com (2603:10b6:806:264::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 18:48:39 +0000
Received: from SJ1PEPF000037B6.namprd05.prod.outlook.com
 (2603:10b6:a03:39f:cafe::1f) by SJ0PR03CA0239.outlook.office365.com
 (2603:10b6:a03:39f::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 18:48:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 SJ1PEPF000037B6.mail.protection.outlook.com (10.167.244.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 18:48:39 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 10:48:13 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 10:47:58 -0800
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
Subject: [PATCH v8 11/32] gpu: nova-core: mm: add BarMapping
Date: Fri, 18 Dec 2026 00:14:19 +0530
Message-ID: <512bafebd29d91835f7bb4d0507b96950ddebdf2.1797530386.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B6:EE_|SN7PR12MB6863:EE_
X-MS-Office365-Filtering-Correlation-Id: cd1f5e4d-5bf1-4064-bf62-08df5c6e5d83
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|82310400026|36860700016|23010399003|1800799024|11063799006|56012099006|6133799003|22082099003|18002099003|261028144727099003|261022105027099003|261022075727099003|261026121527099003|261021121427099003|261021123027099003|261021135927099003|261102123227099003|261009223027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: T3PJ0vYmBcpRrbJhUGjk64avDfo4ZSUyaIMEQl01GXq9AX8Ppm8bGjlXojhzNkj2dlLSn3La2NHrjmaieZN0Rs6IF8g1G2+Bsc7CVejW+KIIRndTH7tz8qJKlQVIFslOGLtP9pEDffOEaeqw6pD+yeakIU3uea4SR3mj4MsOG8AXvfT5ZlxOOJnEQX8pMRp45Au6I9VTWeGO+fQpnuX2b7k25/RvjADlWII86VJwJNOrwcYBGl2DUwnZmeR5hUgEzBvtpxBNJsik+VTifMUsOtwl/bSpBvgwZZT2Olwm8QysKgRGIf3ISHYiEcGpaeIRYXyj4R1uT2pO87zNNKiThRX09vK/vSjnsFF08zOZ662+Wb/uq+g3I14+xxkpQyAcoI+BujBu8oCGHPr95TJHlSzOKRi7GFhPJV3kIYw0riOVD0RvUz9/EuqUUlQXlB9qqUV7knGR1i5dbE+1bCp4uBJVy2nXgiei4AY2iKsgT2SG8faxIvHmyUKC2bXufn3bghtn4x4ZX6CFcBzQ+CJ9c1rkN70Cg7SKLLQawROcjBzD7bV2HViAglYBQ66A1xVuzbRd6d4lRh5mSPmysALm/Dg2LHwmjPIOoT5ifNJ8Na0+aQzde/4zO0qo7k+bGbgBjTNsWDqmDPgM76HC0iGHMnFsQrqcy0qE/QNh15cHcI2pX6C0QJ5FRWPtZ2bn6t7y9I0FzGtpf4WeiyMTvoFoDw==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261021135927099003)(261102123227099003)(261009223027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Ps6v3NpRtuFoPVDA1mNFtzPn6ZyNfn8fFWSONvD8U7rupic5d9Q93NkAOdrXm/z9rpvoeTsV8u+DQQz19AgPy0wz+KEyhu2r8fND0/oSv/uYacbeZiFMhp2XSbDElk+JXihdWLOht6MhF3XyGVt/tBfbvM/WXkpHUJxL91RsxjmuA8M2yNy621t05YM0iCnJ/0viJEOTBJeSC7nWgDmdIoMfyh6A62QeQK/At1hTuf2GMGhgtmsWDfUBgduaELL8CVzrbRtU9YIysy3ESxXkS4GI0z8J6huNTpLXpK/h8IvcbaogRXl91zhIlE84p7+SG9H0buC98SzKijRdFGNwZZhYF5GbyCN4IKEY9t8UOZdoNL76B0ugPd+nRZhQuObSLtfqNGI6FO0LdfNCn+1/5DM+V805JwaqMqdfG6Is2WfPZbuegoFwOv7RVcdI/Ygf
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:48:39.4688 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cd1f5e4d-5bf1-4064-bf62-08df5c6e5d83
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B6.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6863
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
