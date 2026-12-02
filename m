Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE787606A327
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:36:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GbDMLxNG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 14B3710FF26;
	Wed,  2 Dec 2026 08:35:59 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011024.outbound.protection.outlook.com [52.101.52.24])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4164610FF23
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 08:35:52 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=udqB6tGUhWR7C/IFvN1ndXvW/A4wYHo6hrYWrDeOFCQ+BikH616FnbmLPzpUPwE5cEu9qUemXIUQJWxwYsZC21Mm2xLMHGdsbkGE/bLmI/iHFaaSmpncNAn05rzUQqJeUp/6wM/0jgcastGG3/7HM+EwOsJWcvqFjJhsKUbQwo8YPds36tKlJkOPPbRKKRntB+ydhz4xHjry3fOOkWzEDtOlpdPOxne+umVC1+/GgwrqHugq6jT/Jc0j+uOczbeYhuTd3bZ+6hkNDZSgNE7K029l92+/96HnEfnFR4UVtiCacHz1Ib4gNl3yf4lTyy7LHgxyxLvr//+emLsbhfcrXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sam5330Ez5a8NmTC9zulEV7nHqnY2mYFSU9DHjRcJaA=;
 b=jUFos3aWUiF+SQu7/0O9bKzJzgMfbZZwzpKXG/x4bJEQ3aVZLwsZSfJczsD6l/ZfqJBlsfIPO2sgPNIEn/mH3GcAa+3K5/HgaGGJbc7l1y5l0AwqX71MJ6/qCoEuOipfWp2p+v+n7eLD7IiBHi0AW07DIzy98/Yg1452J4TeUEHUHkPxerIwu4gW9Zx+9GH8SbokZ2d1XniyPpAtuVM8XjIz1d4qKTWy2zc5vvL1S/CJwz3CAfbLg7zrY6WDMjqFy6dy2jl6Wr8pLVHcDRvrhj2h3d0eAcMrh4JvnOL6V7c5sflFcxG2847tjc/232J1JTZwk8faHbW6U5kwnzU6Hw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sam5330Ez5a8NmTC9zulEV7nHqnY2mYFSU9DHjRcJaA=;
 b=GbDMLxNGfruRXc5x/qtYmgdSSVNYZWigGh85nNrHXEXxqHqfwDvJQ4Ru7DCtLaG9py8vur6AKkBJTsK+lexXVyTNkHOkQsIc63YMQfhkRHk/gPnl/rm7yfe52NyCPbme9YC29MS3bW7zNeV1iq4wzwRTvCQhuk5+YLJn93mcvn72g5mdo12d+88r3+nJvDohgUsiQAfi1JIJv0hfbVSo1CMhnHWsJ4kHp/vhrBRqzTDiaqixLdd38UeSu7tmGxpZcpGt8SJUZfjZ0rvDOxKCCEZpJJxy3vwaqKTUvqPVr0+x0Pur8x58dsZXycqSu13axGblgkB7jlBzLDaV+LYpWw==
Received: from SJ0PR05CA0086.namprd05.prod.outlook.com (2603:10b6:a03:332::31)
 by DS2PR12MB517653.namprd12.prod.outlook.com (2603:10b6:8:70a::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 08:35:46 +0000
Received: from BY1PEPF0001AE19.namprd04.prod.outlook.com
 (2603:10b6:a03:332:cafe::4c) by SJ0PR05CA0086.outlook.office365.com
 (2603:10b6:a03:332::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.4 via Frontend Transport; Wed, 2
 Dec 2026 08:35:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BY1PEPF0001AE19.mail.protection.outlook.com (10.167.242.101) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 08:35:46 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 00:35:32 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 00:35:18 -0800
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
Subject: [PATCH v6 14/34] gpu: nova-core: mm: add SharedGpuMm
Date: Wed, 2 Dec 2026 13:58:38 +0530
Message-ID: <d0fb0f3963b9987c8634b2ada210a8413ff1d824.1796191007.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE19:EE_|DS2PR12MB517653:EE_
X-MS-Office365-Filtering-Correlation-Id: 411100be-086b-4739-d021-08df504f42d7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|7416014|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261022105027099003|261021123027099003|261102123227099003|261021121427099003|261026121527099003|261026140227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: FSjS0k4r8cx52Ar13kJUtBqlkLP9goc8QfXVYCP/t7sprh3dw3roYlAPqGJ8CSz5RgMZ2tHT0jGeP3JizMyEuk/the0BlsG0VzkzvbZ+0ZhcjJXaiDxD9V6Y/OjSwg4yjX8U6jI6N1lQesvEMrKNdQCcTevG53TZfaHJ1/X9EaACqLIdvq6TKl24i1WeZ6uO7BjcTDaRF7tGPeVcRBn+ok1g/4b4qr5qz5Nx5a1fKJu6lwJzBESiPAsbRzRw4T8ejFjl9wcTlk2DIQ+LGxLGyg7g3unfF53XiTJBzDvSyx6VOjKhhBTTtzMZAqkOUc8mDVLdl7U7oI41P8yvU2A45CBE2HszwqwsCDxXXhF9f6f3j//B5BeroG1a/yLRAaPws59dA0lh7Deoe0y1IFlqir9ox2I5Wh0SoJYw4uKYxJT66DCqfVWk73xIYncbWbQ/1MFBb7ZyGv/9n7k22XlaBDFhDTFbKU2bNf2d3u6cO5fHfq/xhL92ksU7BCg7aX9hGHZwzUirNtBB5IUNFvVquSTCD53WfllX5GAGHKpTd4enP19mscTm+gnR0QYLVwS7DkUUVLAendDmYxkpf4sXPlFDxuHIzjhQP+fvC1AZ0E3tYl8jrWqrRYSo+dL4JGnCxxijTjb5SUe6nkrFQAYdKQVNFTQt6iYdbZ4tNc179F/1IcnkV8h3pdoVwD7pGyB1wCZS2TlLV4N5BmOhPzY73Q==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261021123027099003)(261102123227099003)(261021121427099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /Ux/M5D+nXY/AuuEhdiAhUgea1VcIm2LOep9w0cMfACxB/Hv6LsR6pV5Y0+6780x7Y8EvENIzKZlsFGHQ6xVaH9kPWcerihSpZDzP4+04Q5gRa+i53T0sjkTvTxCTIlxcNxpoQZ/UWep9VDQZHLF1OqHtYDWAS5lS5OH0+Y9KTsDJrEJAeroF/TjK5ArlZ8XQkcbEQhDzBrc4GiPJkcW/6xfcuDq4VqFWkivcfi7M2DXU1lytk+r6soZkayXejDCyn100TYn3LOdWkad0gEcUq1x43e3Doy7sOmNh6RmqspAN1RpPvOD0DtdqErm6Wt0ofWCpvypKjyS390HfE+9pwaoTf8C0ZWLrnh6Gjq4Q1mxSDJAg9l+yJ/G0IWJ74v5Fke43f9BY4J14Xxmgc71S4CfEnx0uOqu+uUdt6vGYiZke8pPe/LFulsRPmSQ9idF
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:35:46.3739 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 411100be-086b-4739-d021-08df504f42d7
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF0001AE19.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB517653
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

From: Alexandre Courbot <acourbot@nvidia.com>

Share the memory manager through `SharedGpuMm`, which hides the mutex's
invariant resource lifetime behind an existential lifetime so that it
and its users remain covariant, like `Cmdq` does.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/mm.rs          | 31 +++++++++++++++++++++++++++-
 drivers/gpu/nova-core/mm/bar_user.rs |  9 ++++----
 2 files changed, 35 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/nova-core/mm.rs b/drivers/gpu/nova-core/mm.rs
index a0aeb96bfa36..d4cba022ccad 100644
--- a/drivers/gpu/nova-core/mm.rs
+++ b/drivers/gpu/nova-core/mm.rs
@@ -44,13 +44,15 @@ macro_rules! impl_pfn_bounded {
         GpuBuddy,
         GpuBuddyParams, //
     },
+    new_mutex,
     num::Bounded,
     prelude::*,
     ptr::{
         Alignable,
         Alignment, //
     },
-    sizes::SZ_4K, //
+    sizes::SZ_4K,
+    sync::Mutex, //
 };
 
 use crate::{
@@ -117,6 +119,33 @@ pub(crate) fn tlb(&self) -> &Tlb<'gpu> {
     }
 }
 
+/// A [`GpuMm`] shared between several users, serialized by a mutex.
+#[pin_data]
+pub(crate) struct SharedGpuMm<'gpu>
+where
+    // Hide the mutex's invariant resource lifetime so `SharedGpuMm` remains covariant.
+    exists<'res>: 'gpu,
+{
+    #[pin]
+    #[uses('res: invariant)]
+    inner: Mutex<GpuMm<'res>>,
+}
+
+impl<'gpu> SharedGpuMm<'gpu> {
+    /// Creates a pin-initializer sharing `mm`.
+    #[expect(dead_code)]
+    pub(crate) fn new(mm: GpuMm<'gpu>) -> impl PinInit<Self> + 'gpu {
+        pin_init!(Self {
+            inner <- new_mutex!(mm, "nova-core::gpu-mm"),
+        })
+    }
+
+    /// Runs `f` with the memory manager locked.
+    pub(crate) fn with_locked<R>(&self, f: impl FnOnce(&mut GpuMm<'_>) -> R) -> R {
+        self.with_inner(|inner| f(&mut inner.lock()))
+    }
+}
+
 /// Page size in bytes (4 KiB).
 pub(crate) const PAGE_SIZE: usize = SZ_4K;
 
diff --git a/drivers/gpu/nova-core/mm/bar_user.rs b/drivers/gpu/nova-core/mm/bar_user.rs
index 64c63cf2e977..b0d073b4f074 100644
--- a/drivers/gpu/nova-core/mm/bar_user.rs
+++ b/drivers/gpu/nova-core/mm/bar_user.rs
@@ -26,6 +26,7 @@
         vram::VramRegion,
         GpuMm,
         Pfn,
+        SharedGpuMm,
         Vfn,
         VirtualAddress,
         VramAddress,
@@ -178,7 +179,7 @@ fn drop(&mut self) {
 pub(crate) struct BarMapping<'pool, 'map, 'gpu> {
     /// Mapping of `region`.
     access: BarUserAccess<'map, 'gpu>,
-    mm: &'map Mutex<GpuMm<'gpu>>,
+    mm: &'map SharedGpuMm<'gpu>,
     /// The VRAM region that is mapped.
     region: VramRegion<'pool>,
     unmap_error: Option<Error>,
@@ -189,7 +190,7 @@ impl<'pool, 'map, 'gpu> BarMapping<'pool, 'map, 'gpu> {
     /// Maps `region`, which must start and end on a page boundary.
     pub(crate) fn new(
         bar_user: &'map BarUser<'gpu>,
-        mm: &'map Mutex<GpuMm<'gpu>>,
+        mm: &'map SharedGpuMm<'gpu>,
         region: VramRegion<'pool>,
         writable: bool,
     ) -> Result<Self> {
@@ -210,7 +211,7 @@ pub(crate) fn new(
             pfns.push(Pfn::from(VramAddress::from_raw(address)), GFP_KERNEL)?;
         }
 
-        let access = bar_user.map(&mut mm.lock(), &pfns, writable)?;
+        let access = mm.with_locked(|mm| bar_user.map(mm, &pfns, writable))?;
 
         Ok(Self {
             access,
@@ -250,7 +251,7 @@ pub(crate) fn unmap(&mut self) -> Result {
         if let Some(error) = self.unmap_error {
             return Err(error);
         }
-        let result = self.access.unmap(&mut self.mm.lock());
+        let result = self.mm.with_locked(|mm| self.access.unmap(mm));
         if let Err(error) = result {
             self.unmap_error = Some(error);
         }
