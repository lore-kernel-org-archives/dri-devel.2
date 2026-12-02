Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD271606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:35:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ONHa9747
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3982E10FF16;
	Wed,  2 Dec 2026 08:35:06 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011015.outbound.protection.outlook.com [52.101.52.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6FA9410FF16
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 08:35:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D9FUbenwSdx4I2cXdBKJG6i9KSNID8x15cATTXVJp56aghv2PQMpT6LaH8BHQ2jt9Xd9ZPALYQ9w9FwnDlG/upx6zawwHEiJlrYhjq9HdpbrtghkvwoEGImtc7qHXCqagOC0whzXm/rsWdwZu9f93VRdyreGKPzMBtBkvvon11T68QVkarB2AgQLo+ve5X6RfJgAY+JhkOftToAVQe7l4A4H64pOzmVJlkWhcsScZpPUu+uxC5d+pYWHEVNMfBwv54JjE8DYFoOZOPCmZoagwHPulQGQz0IkoMCZwRJPbIOktBB6BgaP1PVBuPV285Tj+lV34/27CYMUCW+i5zRdHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s72rM/vh7/deD7k0Abp1RjcrLQJlFjpEP/kOc3Jp924=;
 b=R0LfAEmekqUNcaG/yztNSrQhv+HU0OCiZRspsl8brDZNLuMyS4d5BgljVmqkK7QTVs0MmrHsrKYQRPbTostpVknxfVo4BpsqviTfBobDj77jq1q9d8BX21U6wO0ODx+EubNdGvCixP/nGgAYAm9Kemi4ricr3uNCKjoTardpGWXm9JWrMDYqtutZer5sVxiGzEghIbGJPx10pIXP9qtpuL9RVKQQ78oRnXlW7Y0APjy5bvy+MyliiOUzxmBRZSFh1X2wLKZFcTbsQMbVpJBHEZ5U4ByBtD3WmGIHV/yxJu6vNBYPJv192/qbCdrccuSPMHPKyePWxWZAi4c1s7sA6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=s72rM/vh7/deD7k0Abp1RjcrLQJlFjpEP/kOc3Jp924=;
 b=ONHa9747le0FqiSBrNhC7zlY/ApojdTcKaCYDJxcPtQsLiW4TmyC8Hh0v+GFQL5SrJK+okv7LjxzgHLshvVSl92yLRHWuSvFCYpYF5ed2ePqysGpXHFmOn/MfisGK+0x+xtyEl5kHAq7MvjpIZ0y/bw3+J5i5oZUey6Zj8GHWmLJXlfe+Rlk78Zzjs7hgimNv2A0wBH5Wb5B46D/6fHFAOyyyGLf7yKoL08WnR+TFGi8ePt1H9aokUYPIguW/aM29o2CIW25ydbpR7fJF820gLYpRyvCMZ/nj1vOXSklcZTb6QqT1j17XR/IV3ApNmcVQqdXAewEB/xJgqIHQm+/ig==
Received: from BN1PR13CA0011.namprd13.prod.outlook.com (2603:10b6:408:e2::16)
 by IA0PPFACF832414.namprd12.prod.outlook.com
 (2603:10b6:20f:fc04::bdf) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 08:34:52 +0000
Received: from LV8PEPF0000005B.namprd02.prod.outlook.com
 (2603:10b6:408:e2:cafe::d) by BN1PR13CA0011.outlook.office365.com
 (2603:10b6:408:e2::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.4 via Frontend Transport; Wed, 2
 Dec 2026 08:34:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 LV8PEPF0000005B.mail.protection.outlook.com (10.167.245.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 08:34:52 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 00:34:36 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 00:34:22 -0800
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
Subject: [PATCH v6 10/34] gpu: nova-core: mm: borrow BarUser for temporary
 BAR1 access
Date: Wed, 2 Dec 2026 13:58:34 +0530
Message-ID: <2f385cfe3a2188184c2a5434677258aec394ca36.1796191007.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005B:EE_|IA0PPFACF832414:EE_
X-MS-Office365-Filtering-Correlation-Id: 6efc1729-5ecf-47b2-668c-08df504f229a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|1800799024|7416014|36860700016|376014|18002099003|22082099003|56012099006|10067099003|11063799006|261102123227099003|261028144727099003|261021123027099003|261026121527099003|261021121427099003|261022105027099003|261026140227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: eYTXp8IItSMSfq2RRodSpHiJYAOI0RnZVMYUmoZ386ju/+azkr5+XWLGxIeWq/4lL7ZHsVdtV6iMoVgGzJLCxZV/nn0caZi2lSJAabSFRcWDQu6Uw/gI0liPLo2JByXJct+XhNipvNqx2irWslA4VtgdbHN/DB4pDC74OnkjpyI/Gpkdvo1mCmDZq7U/wKm7mOWivVGYMMDpXUJGGkDkW8548TBaCkPzOciCxp3wdNIQgDm59UKmsFaKoKXssShfdN9v61SXpTNlTwsBK5yBNblrkeDGKyWuJhAs7vQsH6Do1dQv31gJwuaGcyHcHvAU0MlLefe2gPj2d3kKeiO26+6RxhJm2inVz7sRGloFWh6F3a4AeLMxzd2Apnq3LIT768UYHgdM/TDJHdPOwXicVpXGPXjEhB+eJFhu82TOCk7rjmnIwqZ7t4zBsNkyCX79pzjqbvcByuKwGm3WfNoAqGHPH3EzkB4oytuSFp19mupJDz1msju7Q46xGyQeybl5isKSvh06Zar/57kVAIVjX2ox3lOcxP/Yp8D+IjbgZEWnAdJOlrQYbxHDZ+gh/6huhoQ0sD48D4RWhExDH3GRmCeR/oT2ioo5Cj78CMHEezwH93m4dig25Ul/4291om/qmMhx7JujOzqPFI7HtIr7kN33trWEncAhs/23bHOqHH1pz5XSaKuzth5ScrNBUn4qpePcGJKoOtrTM9zxBn8Kgw==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(1800799024)(7416014)(36860700016)(376014)(18002099003)(22082099003)(56012099006)(10067099003)(11063799006)(261102123227099003)(261028144727099003)(261021123027099003)(261026121527099003)(261021121427099003)(261022105027099003)(261026140227099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: h+wwCqqnD3MxZqBbGchUQL7uKO8dQxjGt1WHykgv3Nas8cro7cJ0nMUYc2KITCpxPSWKo36+JSN3fvsT1slpJe2YySxmIACuP6NgdSjLSrJxO8H4i7nAUe5Nm9JFqNzhorU1Qtgix+n5wNod9dZLu+Ybm3YrQL3Mx0miPslDf9vOnM339NpqJldZHuPXRddo0veITkdEzHn59i1ewdnCoFdjs+nVPOdcEhTcm4Gojaini/xjT9gSOCp9UpxFHieT2P4GG9zzYP7YOloFzftxbxjCJB1jsY4RKoFUfRDatPaPBo42qeFKQo5fVSRLK8HFKbND+j9CCw9VuZUzfz17EUZOTTwVh6iL5kAxCkmjbbZ1Py+c0h0Gn81qlufPs3I4qKPQUmAnZBEPv36UFt9SRb0PRaxvJy/jO1zOM46uSOzRZyY2ETCF3L10DCTxTEPJ
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:34:52.1712 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6efc1729-5ecf-47b2-668c-08df504f229a
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF0000005B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPFACF832414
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

Temporary BAR1 access needs a borrow of the GPU-owned BarUser. Store
BarUser inline in Gpu and borrow it in BarUserAccess, avoiding a separate
allocation and reference counting for these accesses. Update the existing
self-test entry points to accept the borrowed interface.

No functional change is intended.

Cc: Alistair Popple <apopple@nvidia.com>
Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/gpu.rs         |  2 +-
 drivers/gpu/nova-core/mm/bar_user.rs | 16 ++++++++--------
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/nova-core/gpu.rs b/drivers/gpu/nova-core/gpu.rs
index 5ad7e90dad5e..549a0a90d244 100644
--- a/drivers/gpu/nova-core/gpu.rs
+++ b/drivers/gpu/nova-core/gpu.rs
@@ -649,7 +649,7 @@ pub(crate) fn run_selftests(self: Pin<&mut Self>, pdev: &pci::Device<device::Bou
             dev,
             this.mm,
             &info.usable_fb_regions,
-            &this.bar_user,
+            this.bar_user.as_ref().get_ref(),
             info.bar1_pde_base,
             this.spec.chipset,
         ) {
diff --git a/drivers/gpu/nova-core/mm/bar_user.rs b/drivers/gpu/nova-core/mm/bar_user.rs
index 5a8770782d14..ff1d0e443281 100644
--- a/drivers/gpu/nova-core/mm/bar_user.rs
+++ b/drivers/gpu/nova-core/mm/bar_user.rs
@@ -63,12 +63,12 @@ pub(crate) fn new(
     }
 
     /// Map physical pages to a contiguous BAR1 virtual range.
-    pub(crate) fn map(
-        &self,
+    pub(crate) fn map<'access>(
+        &'access self,
         mm: &mut GpuMm<'_>,
         pfns: &[Pfn],
         writable: bool,
-    ) -> Result<BarUserAccess<'_>> {
+    ) -> Result<BarUserAccess<'access, 'a>> {
         if pfns.is_empty() {
             return Err(EINVAL);
         }
@@ -85,14 +85,14 @@ pub(crate) fn map(
 /// Access object for a mapped BAR1 region.
 ///
 /// Borrows the [`BarUser`] managing the mapping for the lifetime of the access object.
-pub(crate) struct BarUserAccess<'a> {
-    bar_user: &'a BarUser<'a>,
+pub(crate) struct BarUserAccess<'access, 'gpu> {
+    bar_user: &'access BarUser<'gpu>,
     /// Cleared only after PTE invalidation and its TLB flush succeed.
     mapped: Option<MappedRange>,
 }
 
 #[expect(dead_code)]
-impl BarUserAccess<'_> {
+impl BarUserAccess<'_, '_> {
     /// Tear down the BAR1 mapping.
     pub(crate) fn release(mut self, mm: &mut GpuMm<'_>) -> Result {
         self.unmap(mm)
@@ -159,7 +159,7 @@ pub(crate) fn view<T>(&self, offset: usize) -> Result<Mmio<'_, T>> {
     }
 }
 
-impl Drop for BarUserAccess<'_> {
+impl Drop for BarUserAccess<'_, '_> {
     fn drop(&mut self) {
         if self.mapped.is_some() {
             kernel::pr_warn!(
@@ -177,7 +177,7 @@ fn drop(&mut self) {
 /// address space. Uses the `GpuMm`'s buddy allocator to allocate page tables
 /// and test pages as needed.
 #[cfg(CONFIG_NOVA_CORE_SELFTESTS)]
-pub(crate) fn run_self_test(
+pub(super) fn run_self_test(
     dev: &device::Device<device::Bound>,
     mm: &mut GpuMm<'_>,
     bar_user: &BarUser<'_>,
