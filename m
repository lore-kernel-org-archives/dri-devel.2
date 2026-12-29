Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5B74606A69C
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 14:02:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nfkFhtme
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2AA4710F319;
	Tue, 29 Dec 2026 14:02:36 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012059.outbound.protection.outlook.com
 [40.107.200.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4379410F319
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 14:02:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UPB1P/ghizxB5NO/68ObNhsxXEwPzQbl4czs6fs+diUfKQkGUcHhU3zS543rZ1y9KTD6BDLMVuKLdy5+HYjjuBaKO4qCEW4HzZeAF2vudgwvoclCuP8/2C0CuLuS43UDeMrK2IKjjuxPu0cKBRNlr1xYlN1o8AtnbAYbpuriY/D3Hg9ftWi6OJQb1Q5X/R7PeBNZxEoEyEuwhjGUrNurhfkkJfUGSRg498N+L8mPkiFSU7PCYsWXNshEt8FSqLvEt4qt1+vCiy9A3HJRGOejHhzyBR85p+0+sj3FwmxyU//hr/o0jrbXSj0BQFd7gqk5fOwjUB8EKdSreBA4NJda4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KDUAOyDoaUFnB48mE++9qHLNaH5QpE/xWuuUSfWToyE=;
 b=p1DxA4JSkEUe05bwOQqpL4xh/5ana4bn5oAjSuCFnaOxV/8n2WtbyYmSQZWByXN3W/RT99iDdOUaRJNKJT1kvHFMTBk+/RjDJkZt5r/vrCpfTFXVDe6CFhakgZ6xQOPJC1Yc36o0lQHXYESvVbUj4QPcgVQTzcjTRFkk75v9PYSllyWIPpboI1rYriXwbXymhYcQ7splSC89vIpwyUKy42SV92evhBT0yous8Zsg14qoEx51EMvkFkE/0bVgSaDeOVH63Lv0KqAoSdfaRzHuoy7VwhzyskKsTHtUcUlvEWb6hclnaJHqMZl0EkTg3vGv3sVOmOYcBr/87pu1Ask9VQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KDUAOyDoaUFnB48mE++9qHLNaH5QpE/xWuuUSfWToyE=;
 b=nfkFhtme6/ozvX/xc0UKaoiIrPtokEIM0zD5TFOOUMdc3YmPiFJYlTmH+NJpjnQVGhZxbzVCYkduLo9ZYLNHVw1kvVZ1BXzN3cc88ZnxhTacCg6DJd4QeoI5CgKXrGbOwkXncZ4VXwBIQvGZCjisBZDp2aoj+LJxj8cMWFZdcdRu29VkbyH2rMUdhikNfrfgA558h3eALUfDs3GPkOxT8QwSeOgS2H9tWG+Mk6rZZuozwr2FWKYGbPeAUD06sMVGVhrAzf/IELn3oQbPaMPwBNwOjVmVu9KP5dbU83iJpKOwFPtfBPBNOci9DGmzW/MaJb1czcy95DppuVMzJ2Nk1A==
Received: from MW4P220CA0007.NAMP220.PROD.OUTLOOK.COM (2603:10b6:303:115::12)
 by PH7PR12MB8038.namprd12.prod.outlook.com (2603:10b6:510:27c::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 14:02:12 +0000
Received: from BY1PEPF00026966.namprd05.prod.outlook.com
 (2603:10b6:303:115:cafe::77) by MW4P220CA0007.outlook.office365.com
 (2603:10b6:303:115::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Tue, 29
 Dec 2026 14:02:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BY1PEPF00026966.mail.protection.outlook.com (10.167.244.150) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 14:02:11 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 06:01:54 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 06:01:38 -0800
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
Subject: [PATCH v9 27/29] gpu: nova-core: vgpu: scrub guest VRAM with CeUtils
Date: Tue, 29 Dec 2026 19:24:20 +0530
Message-ID: <5b437cb243be31b87b51238655bae87661b8c5c8.1798550026.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF00026966:EE_|PH7PR12MB8038:EE_
X-MS-Office365-Filtering-Correlation-Id: 6e055f14-4837-42e0-9c42-08df65b4559c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|7416014|82310400026|261223233116899003|18002099003|22082099003|10067099003|261021135927099003|261021123027099003|261021121427099003|261022115727099003|261022105027099003|261022113327099003|261009223027099003|261022075727099003|261026140227099003|261028144727099003|261026121527099003|261102123227099003|6133799003|56012099006|5023799004|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: xD6dnqSWhbnGSG/OALprXaBbs+YAXOrm/e4QR6n6Rts4tq7Y4LM4oR3LThZ9lry5nrIFnEueCKrhoO7dmzLhkk49WME9xeIzJcop4hbbQ8hH6JkcMXcCQhtnfNZOOZZXmIH9XeUGv7xIViA9Pg/U0fSo9xIIUghv+bBzB7y4ZvVTIBppoDT+aD8vUGFLo3Tvefqe1bleUJQcDWPDkoqc+D3SO/lefthaOWcj4GJH/WqqJPeuNnnYwxWR7+qoUvkLgSp8Er+3wePDyeLIGiP80A0lz7yOiaFiCWIXu6oDbdvEmxALBt2ZfWvHSB6wL6op6YmUAi8jrkFs45J5pODfwJFY89D6FNSpQKlJjJY7OzA1glu8RG25P4b9dzLpgVG81GgjWkjsfOCJH1o+v2Ct61+BAPtS2SBkxghNmNqwJFBghEnMtCwzrSH0ze94tHtz2F1ohV0PdC8dBKTRFPsrx7yXcXUsT+mw8wjtR6+YTlLY6aIJX7QTCVKuKe2kURgM9Vl96xKiiL51ehC6EC1QGX5JiSHXMgtA15Gn/Htl1zUatrTvEQ0f587qgEDtvEuOx7IbVM4loZKnD1xJ0b5Qi2mJDgvN6l5esROHaiLmmPBfwIimh1hFR4sxpJ3YZw5f/FgnxTYz1nfzQAfN2ree3TNoIgEZF5SkweJkEEG4T7LtupJt3xBIYWqYatIxFcqoRAQuqs5D6uf5FyfvoaQvbw==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(7416014)(82310400026)(261223233116899003)(18002099003)(22082099003)(10067099003)(261021135927099003)(261021123027099003)(261021121427099003)(261022115727099003)(261022105027099003)(261022113327099003)(261009223027099003)(261022075727099003)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(6133799003)(56012099006)(5023799004)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: chA4ZfuZlFQygyyfIip12oi2cedgJpXeDpLErGmzyTcReK49bbaxdB6Y+oO9sl0cNZCmTFZHV7GbL48Yoy/+aHomv/6gczE55D/FZbFelxAXN0FUkVH8wCW3obJGZ5bZYMXMprO89bLD5f6ed4G/MnZ6z4rxXlUQv9jnr1Kv6liDbHf0iS5WGEpZIepvfw7hsDVu/LW/toggQdhpirddTBbbLi18tqpJV1l32RujkNKWWtZnLfq0LgCBQ7rAfZsEcV6onLGJiGZIys/hSpYRivfKyjuDyiVByF25cTPVGIVbQqrUpqQtBc48WyIXCtILjYKi5aTZPjIXyxCFqowiTRsOlLoj4potq//0v1fvqkrZnLOZkQJOk6mEDyG87BDJ1Vp3RQqRhG+hItc0ZRo1/IohBXHi2hvbNN52OPIBYBCvxictfk+pr8t/Wjjdy4dU
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 14:02:11.4456 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e055f14-4837-42e0-9c42-08df65b4559c
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF00026966.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB8038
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

Scrub guest VRAM before plugin boot and after plugin shutdown, before its
slot can be reused. Reserve the last channel ID in each instance range
for CeUtils and give the remaining channels to the plugin.

Submit scrubs in chunks and wait for completion through a temporary BAR1
mapping of the CeUtils semaphore. Release the mapping on both success and
failure, preserving a polling error if unmapping also fails.

Keep allocation, scrubbing and release within the instance lifecycle.
Use the BAR1 mapping and command submission stages to distinguish an
initial scrub failure that permits rollback from one that may leave a
scrub running or a semaphore mapping live. When BOOTLOAD has yet to
start, free CeUtils without a second scrub. Retain resources when
hardware access is uncertain or teardown fails.

Roll back any PTEs a failed BAR1 map may have written before releasing
its address range. If invalidation or the TLB flush fails, keep the
range reserved. Retain the instance slot when its communication map
cannot be rolled back, and skip firmware setup for that instance.

Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/mm/bar_user.rs          |  53 +++--
 drivers/gpu/nova-core/mm/vmm.rs               |  66 +++++--
 drivers/gpu/nova-core/vgpu.rs                 |   1 +
 drivers/gpu/nova-core/vgpu/commands.rs        |  33 +++-
 drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs |  28 ++-
 drivers/gpu/nova-core/vgpu/instance.rs        |  80 +++++++-
 drivers/gpu/nova-core/vgpu/scrubber.rs        | 182 ++++++++++++++++++
 7 files changed, 387 insertions(+), 56 deletions(-)
 create mode 100644 drivers/gpu/nova-core/vgpu/scrubber.rs

diff --git a/drivers/gpu/nova-core/mm/bar_user.rs b/drivers/gpu/nova-core/mm/bar_user.rs
index 4652da800dd5..e72318b15b99 100644
--- a/drivers/gpu/nova-core/mm/bar_user.rs
+++ b/drivers/gpu/nova-core/mm/bar_user.rs
@@ -28,6 +28,7 @@
     gpu::Chipset,
     mm::{
         vmm::{
+            MapPagesError,
             MappedRange,
             Vmm, //
         },
@@ -93,8 +94,19 @@ pub(crate) fn map(
         pfns: &[Pfn],
         writable: bool,
     ) -> Result<BarUserAccess<'_>> {
+        self.map_with_error_stage(mm, pfns, writable)
+            .map_err(Error::from)
+    }
+
+    /// Map physical pages and report whether the backing storage must be retained on failure.
+    pub(crate) fn map_with_error_stage(
+        &self,
+        mm: &GpuMm<'_>,
+        pfns: &[Pfn],
+        writable: bool,
+    ) -> Result<BarUserAccess<'_>, MapPagesError> {
         if pfns.is_empty() {
-            return Err(EINVAL);
+            return Err(MapPagesError::PrepareFailed(EINVAL));
         }
         let mut vmm = self.vmm.lock();
         let mapped = vmm.map_pages(mm, pfns, None, writable)?;
@@ -231,33 +243,38 @@ pub(crate) fn region(&self) -> &VramRegion<'reg> {
 
 impl<'res, 'reg> BarMapping<'res, 'reg> {
     /// Maps `region`, which must start and end on a page boundary.
+    /// The caller must retain its backing storage on [`MapPagesError::ExecuteFailed`].
     pub(crate) fn new(
         bar_user: &'res BarUser<'res>,
         mm: &'res GpuMm<'res>,
         region: VramRegion<'reg>,
         writable: bool,
-    ) -> Result<Self> {
+    ) -> Result<Self, MapPagesError> {
         const PAGE_SIZE_ALIGN: Alignment = Alignment::new::<PAGE_SIZE>();
         const U64_PAGE_SIZE: u64 = cv!(PAGE_SIZE);
 
-        let range = region.range();
-        if range.start.align_down(PAGE_SIZE_ALIGN) != range.start
-            || range.end.align_down(PAGE_SIZE_ALIGN) != range.end
-        {
-            return Err(EINVAL);
-        }
+        let pfns = (|| {
+            let range = region.range();
+            if range.start.align_down(PAGE_SIZE_ALIGN) != range.start
+                || range.end.align_down(PAGE_SIZE_ALIGN) != range.end
+            {
+                return Err(EINVAL);
+            }
 
-        let num_pages = usize::try_from(region.len() / U64_PAGE_SIZE).map_err(|_| EOVERFLOW)?;
-        let mut pfns = KVec::with_capacity(num_pages, GFP_KERNEL)?;
-        for page in 0..num_pages {
-            let address = u64::from_safe_cast(page)
-                .checked_mul(U64_PAGE_SIZE)
-                .and_then(|byte_offset| byte_offset.checked_add(range.start))
-                .ok_or(EOVERFLOW)?;
-            pfns.push(Pfn::from(VramAddress::from_raw(address)), GFP_KERNEL)?;
-        }
+            let num_pages = usize::try_from(region.len() / U64_PAGE_SIZE).map_err(|_| EOVERFLOW)?;
+            let mut pfns = KVec::with_capacity(num_pages, GFP_KERNEL)?;
+            for page in 0..num_pages {
+                let address = u64::from_safe_cast(page)
+                    .checked_mul(U64_PAGE_SIZE)
+                    .and_then(|byte_offset| byte_offset.checked_add(range.start))
+                    .ok_or(EOVERFLOW)?;
+                pfns.push(Pfn::from(VramAddress::from_raw(address)), GFP_KERNEL)?;
+            }
+            Ok(pfns)
+        })()
+        .map_err(MapPagesError::PrepareFailed)?;
 
-        let access = bar_user.map(mm, &pfns, writable)?;
+        let access = bar_user.map_with_error_stage(mm, &pfns, writable)?;
 
         Ok(Self {
             inner: ScopeGuard::new_with_data(
diff --git a/drivers/gpu/nova-core/mm/vmm.rs b/drivers/gpu/nova-core/mm/vmm.rs
index cbc0b0d35fa4..e858c7941f8a 100644
--- a/drivers/gpu/nova-core/mm/vmm.rs
+++ b/drivers/gpu/nova-core/mm/vmm.rs
@@ -45,7 +45,7 @@
 ///
 /// Produced by [`Vmm::prepare_map()`], consumed by [`Vmm::execute_map()`].
 /// The VA space allocation is tracked in the [`Vmm`]'s maple tree and freed
-/// on error or via [`Vmm::unmap_pages()`].
+/// after confirmed rollback or via [`Vmm::unmap_pages()`].
 ///
 /// Dropping without calling [`Vmm::execute_map()`] logs a warning and leaks
 /// the VA range in the maple tree.
@@ -56,6 +56,26 @@ pub(crate) struct PreparedMapping {
     _drop_guard: MustExecuteGuard,
 }
 
+/// The stage at which a page mapping failed.
+pub(crate) enum MapPagesError {
+    /// Preparation failed before installing any live entries.
+    PrepareFailed(Error),
+    /// Execution failed, but invalidation and the TLB flush succeeded.
+    RolledBack(Error),
+    /// Execution failed and the mapping may remain live. The VA range stays reserved.
+    ExecuteFailed(Error),
+}
+
+impl From<MapPagesError> for Error {
+    fn from(error: MapPagesError) -> Self {
+        match error {
+            MapPagesError::PrepareFailed(error)
+            | MapPagesError::RolledBack(error)
+            | MapPagesError::ExecuteFailed(error) => error,
+        }
+    }
+}
+
 /// Result of a mapping operation -- tracks the active mapped range.
 ///
 /// Returned by [`Vmm::execute_map()`] and [`Vmm::map_pages()`].
@@ -254,19 +274,15 @@ pub(crate) fn prepare_map(
 
     /// Execute a prepared multi-page mapping.
     ///
-    /// Installs all prepared PDEs and writes PTEs into the page table, then flushes TLB.
+    /// Installs all prepared PDEs and writes PTEs into the page table, then flushes the TLB.
+    /// On [`MapPagesError::ExecuteFailed`], the caller must retain the backing storage.
     pub(crate) fn execute_map(
         &mut self,
         mm: &GpuMm<'_>,
         prepared: PreparedMapping,
         pfns: &[Pfn],
         writable: bool,
-    ) -> Result<MappedRange> {
-        if pfns.len() != prepared.num_pages {
-            self.free_vfn(prepared.vfn_start);
-            return Err(EINVAL);
-        }
-
+    ) -> Result<MappedRange, MapPagesError> {
         let PreparedMapping {
             vfn_start,
             num_pages,
@@ -274,7 +290,12 @@ pub(crate) fn execute_map(
         } = prepared;
         _drop_guard.disarm();
 
-        if let Err(e) = self.pt_map.install_mappings(
+        if pfns.len() != num_pages {
+            self.free_vfn(vfn_start);
+            return Err(MapPagesError::PrepareFailed(EINVAL));
+        }
+
+        if let Err(error) = self.pt_map.install_mappings(
             mm,
             &mut self.pt_pages,
             &mut self.page_table_allocs,
@@ -282,8 +303,16 @@ pub(crate) fn execute_map(
             pfns,
             writable,
         ) {
+            // Installation can fail after writing PTEs. Do not reuse the range until
+            // invalidation and its TLB flush have both completed.
+            if let Err(rollback_error) = self.pt_map.invalidate_ptes(mm, vfn_start, num_pages) {
+                kernel::pr_err!(
+                    "VMM: failed to roll back mapping at {vfn_start:?}: {rollback_error:?}\n"
+                );
+                return Err(MapPagesError::ExecuteFailed(error));
+            }
             self.free_vfn(vfn_start);
-            return Err(e);
+            return Err(MapPagesError::RolledBack(error));
         }
 
         Ok(MappedRange {
@@ -304,9 +333,9 @@ pub(crate) fn map_pages(
         pfns: &[Pfn],
         va_range: Option<Range<u64>>,
         writable: bool,
-    ) -> Result<MappedRange> {
+    ) -> Result<MappedRange, MapPagesError> {
         if pfns.is_empty() {
-            return Err(EINVAL);
+            return Err(MapPagesError::PrepareFailed(EINVAL));
         }
 
         // Check if provided VA range is sufficient (if provided).
@@ -314,15 +343,20 @@ pub(crate) fn map_pages(
             let required: u64 = pfns
                 .len()
                 .checked_mul(PAGE_SIZE)
-                .ok_or(EOVERFLOW)?
+                .ok_or(MapPagesError::PrepareFailed(EOVERFLOW))?
                 .into_safe_cast();
-            let available = range.end.checked_sub(range.start).ok_or(EINVAL)?;
+            let available = range
+                .end
+                .checked_sub(range.start)
+                .ok_or(MapPagesError::PrepareFailed(EINVAL))?;
             if available < required {
-                return Err(EINVAL);
+                return Err(MapPagesError::PrepareFailed(EINVAL));
             }
         }
 
-        let prepared = self.prepare_map(mm, pfns.len(), va_range)?;
+        let prepared = self
+            .prepare_map(mm, pfns.len(), va_range)
+            .map_err(MapPagesError::PrepareFailed)?;
         self.execute_map(mm, prepared, pfns, writable)
     }
 
diff --git a/drivers/gpu/nova-core/vgpu.rs b/drivers/gpu/nova-core/vgpu.rs
index 225903244e7a..bed3adb99f31 100644
--- a/drivers/gpu/nova-core/vgpu.rs
+++ b/drivers/gpu/nova-core/vgpu.rs
@@ -41,6 +41,7 @@
 mod gsp_plugin_rpc;
 mod hal;
 mod instance;
+mod scrubber;
 mod vram;
 
 bitfield! {
diff --git a/drivers/gpu/nova-core/vgpu/commands.rs b/drivers/gpu/nova-core/vgpu/commands.rs
index 08698b4581a7..48bd191b61d8 100644
--- a/drivers/gpu/nova-core/vgpu/commands.rs
+++ b/drivers/gpu/nova-core/vgpu/commands.rs
@@ -370,7 +370,6 @@ fn read(payload: &mut MessagePayload<'_>) -> Result<Self, Self::InitError> {
 }
 
 /// Whether a failed allocation may still have transferred CHID ownership to firmware.
-#[expect(dead_code)]
 pub(super) enum CeUtilsAllocError {
     /// The request failed before publication or firmware explicitly rejected it.
     NotOwned(Error),
@@ -379,7 +378,6 @@ pub(super) enum CeUtilsAllocError {
 }
 
 /// Allocate a CeUtils channel and validate its semaphore description.
-#[expect(dead_code)]
 pub(super) fn alloc_ceutils(
     dev: &device::Device,
     cmdq: &Cmdq<'_>,
@@ -425,7 +423,6 @@ pub(super) fn alloc_ceutils(
 }
 
 /// Release a CeUtils allocation, including one whose allocation reply was lost.
-#[expect(dead_code)]
 pub(super) fn free_ceutils(dev: &device::Device, cmdq: &Cmdq<'_>, gfid: Gfid) -> Result {
     dev_dbg!(dev, "free CeUtils: gfid={}\n", gfid.get());
 
@@ -433,15 +430,30 @@ pub(super) fn free_ceutils(dev: &device::Device, cmdq: &Cmdq<'_>, gfid: Gfid) ->
         .map_err(|_| EIO)
 }
 
+/// Whether an initial scrub failure permits rolling back the instance.
+pub(super) enum CeUtilsScrubError {
+    /// No scrub is outstanding and the semaphore mapping can be released.
+    SafeToRelease(Error),
+    /// A scrub may be outstanding or the semaphore mapping may still be live.
+    MustRetain(Error),
+}
+
+impl From<CeUtilsScrubError> for Error {
+    fn from(error: CeUtilsScrubError) -> Self {
+        match error {
+            CeUtilsScrubError::SafeToRelease(error) | CeUtilsScrubError::MustRetain(error) => error,
+        }
+    }
+}
+
 /// Submit an asynchronous guest FB scrub and return its work identifier.
-#[expect(dead_code)]
 pub(super) fn submit_ceutils_scrub(
     dev: &device::Device,
     cmdq: &Cmdq<'_>,
     gfid: Gfid,
     fb_offset: u64,
     fb_size: u64,
-) -> Result<u32> {
+) -> Result<u32, CeUtilsScrubError> {
     let request = ScrubGuestFbRequest {
         gfid: u32::from(gfid.get()).to_le(),
         reserved: 0,
@@ -458,8 +470,13 @@ pub(super) fn submit_ceutils_scrub(
     );
 
     let response = cmdq
-        .send_gmc_command(request, |_| Ok(()))?
-        .map_err(|_| EIO)?;
+        .send_gmc_command_with_error_stage(request, |_| Ok(()))
+        .map_err(|error| match error {
+            GmcSendError::NotSent(error) => CeUtilsScrubError::SafeToRelease(error),
+            GmcSendError::ReplyFailed(error) => CeUtilsScrubError::MustRetain(error),
+        })?
+        .map_err(|_| CeUtilsScrubError::MustRetain(EIO))?;
 
-    u32::try_from(u64::from_le(response.work_id)).map_err(|_| EOVERFLOW)
+    u32::try_from(u64::from_le(response.work_id))
+        .map_err(|_| CeUtilsScrubError::MustRetain(EOVERFLOW))
 }
diff --git a/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs b/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs
index cd6088be292d..ac2a5bc0137c 100644
--- a/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs
+++ b/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs
@@ -23,6 +23,7 @@
         BarUser,
         FailedBarUnmap, //
     },
+    vmm::MapPagesError,
     vram::VramRegion,
     GpuMm, //
 };
@@ -92,13 +93,17 @@ enum CommMapping<'res, 'reg> {
     Mapped(BarMapping<'res, 'reg>),
     Unmapped(VramRegion<'reg>),
     Failed(FailedBarUnmap<'res, 'reg>),
+    MapFailed {
+        region: VramRegion<'reg>,
+        error: Error,
+    },
 }
 
 impl<'reg> CommMapping<'_, 'reg> {
     fn region(&self) -> &VramRegion<'reg> {
         match self {
             Self::Mapped(mapping) => mapping.region(),
-            Self::Unmapped(region) => region,
+            Self::Unmapped(region) | Self::MapFailed { region, .. } => region,
             Self::Failed(failure) => failure.region(),
         }
     }
@@ -113,26 +118,34 @@ pub(super) struct CommBufferRegion<'pool, 'res> {
 
 impl<'pool, 'res> CommBufferRegion<'pool, 'res> {
     /// Map the communication portion of a plugin management heap.
+    ///
+    /// If this returns a region and an error, the instance must keep the slot reserved.
     pub(super) fn new(
         bar_user: &'res BarUser<'res>,
         mm: &'res GpuMm<'res>,
         management_heap: &VramRegion<'pool>,
-    ) -> Result<Self> {
+    ) -> Result<(Self, Option<Error>)> {
         let region = management_heap.subregion(0..u64::from_safe_cast(size_of::<CommBuffer>()))?;
+        let (map, failure) = match BarMapping::new(bar_user, mm, region.clone(), true) {
+            Ok(mapping) => (CommMapping::Mapped(mapping), None),
+            Err(MapPagesError::ExecuteFailed(error)) => {
+                (CommMapping::MapFailed { region, error }, Some(error))
+            }
+            Err(error) => return Err(error.into()),
+        };
 
-        Ok(Self {
-            map: CommMapping::Mapped(BarMapping::new(bar_user, mm, region, true)?),
-        })
+        Ok((Self { map }, failure))
     }
 
     /// Returns the MMIO view of the communication region.
     ///
-    /// Fails if the region has been unmapped or a previous unmap attempt failed.
+    /// Fails if the region has been unmapped or a map or unmap attempt failed.
     fn view(&self) -> Result<Mmio<'_, CommBuffer>> {
         match &self.map {
             CommMapping::Mapped(mapping) => mapping.view(),
             CommMapping::Unmapped(_) => Err(ENODEV),
             CommMapping::Failed(failure) => Err(failure.error()),
+            CommMapping::MapFailed { error, .. } => Err(*error),
         }
     }
 
@@ -275,11 +288,12 @@ pub(super) fn response(&self, expected_sequence: u32) -> Result<RpcResponse> {
 
     /// Invalidate the PTEs and release the communication mapping.
     ///
-    /// Failed unmaps retain their resources and original error without retrying the operation.
+    /// Failed mappings and unmaps retain their resources and return the original error.
     pub(super) fn unmap(&mut self) -> Result {
         match &self.map {
             CommMapping::Unmapped(_) => return Ok(()),
             CommMapping::Failed(failure) => return Err(failure.error()),
+            CommMapping::MapFailed { error, .. } => return Err(*error),
             CommMapping::Mapped(_) => {}
         }
 
diff --git a/drivers/gpu/nova-core/vgpu/instance.rs b/drivers/gpu/nova-core/vgpu/instance.rs
index 58bc0a7f1252..430d6b340637 100644
--- a/drivers/gpu/nova-core/vgpu/instance.rs
+++ b/drivers/gpu/nova-core/vgpu/instance.rs
@@ -31,13 +31,16 @@
 
 use super::{
     commands::{
+        free_ceutils,
         negotiate_plugin_version,
         send_bootload,
         send_cleanup,
         send_plugin_config,
         send_shutdown,
         set_plugin_bme,
-        BootloadError, //
+        BootloadError,
+        CeUtilsAllocError,
+        CeUtilsScrubError, //
     },
     fw::commands::{
         encode_plugin_config_params,
@@ -48,6 +51,7 @@
     },
     gsp_plugin_comm::CommBufferRegion,
     gsp_plugin_rpc::PluginRpc,
+    scrubber::CeUtils,
     vram::{
         VgpuVramLayout,
         VgpuVramSlot,
@@ -156,12 +160,49 @@ struct VgpuInstance<'block, 'res> {
     // Unmap the communication region before returning its slot and channel IDs.
     vram_slot: VgpuVramSlot<'block>,
     chids: ChannelIdReservation<'res>,
+    ceutils: Option<CeUtils>,
     needs_teardown: bool,
     /// An uncertain or failed operation retains resources until device removal.
     failure: Option<Error>,
 }
 
 impl<'res> VgpuInstance<'_, 'res> {
+    fn initialize(&mut self, vgpu: &VgpuManagerInner<'res>) -> Result {
+        // A failed communication mapping can keep this slot reserved without starting the VF.
+        if let Some(error) = self.failure {
+            return Err(error);
+        }
+
+        let ceutils_chid =
+            u32::try_from(self.chids.end.checked_sub(1).ok_or(EINVAL)?).map_err(|_| EOVERFLOW)?;
+        let ceutils = match CeUtils::allocate(vgpu.dev, vgpu.cmdq, self.gfid, ceutils_chid) {
+            Ok(ceutils) => ceutils,
+            Err(CeUtilsAllocError::NotOwned(error)) => return Err(error),
+            Err(CeUtilsAllocError::MayOwn(error)) => {
+                self.failure = Some(error);
+                dev_err!(vgpu.dev, "CeUtils allocation failed: {:?}\n", error);
+                return Err(error);
+            }
+        };
+
+        let result = ceutils.scrub_guest_fb(
+            vgpu.dev,
+            vgpu.cmdq,
+            vgpu.bar_user,
+            vgpu.mm,
+            &self.vram_slot.fbmem,
+        );
+        self.ceutils = Some(ceutils);
+        match result {
+            Ok(()) => Ok(()),
+            Err(CeUtilsScrubError::SafeToRelease(error)) => Err(error),
+            Err(CeUtilsScrubError::MustRetain(error)) => {
+                self.failure = Some(error);
+                Err(error)
+            }
+        }
+    }
+
     fn activate(&mut self, vgpu: &VgpuManagerInner<'res>) -> Result {
         let dev = vgpu.dev;
         self.bootload(dev, vgpu.cmdq, vgpu.fifo_engine_list)?;
@@ -180,7 +221,20 @@ fn teardown(&mut self, vgpu: &VgpuManagerInner<'res>) -> Result {
         }
         let result = (|| {
             self.shutdown(vgpu.dev, vgpu.cmdq)?;
-
+            if let Some(ceutils) = self.ceutils.as_ref() {
+                // Scrub on teardown if the plugin may have used the framebuffer.
+                if self.needs_teardown {
+                    ceutils.scrub_guest_fb(
+                        vgpu.dev,
+                        vgpu.cmdq,
+                        vgpu.bar_user,
+                        vgpu.mm,
+                        &self.vram_slot.fbmem,
+                    )?;
+                }
+                free_ceutils(vgpu.dev, vgpu.cmdq, self.gfid)?;
+                self.ceutils = None;
+            }
             if self.needs_teardown {
                 send_cleanup(vgpu.dev, vgpu.cmdq, self.gfid)?;
                 self.needs_teardown = false;
@@ -193,6 +247,12 @@ fn teardown(&mut self, vgpu: &VgpuManagerInner<'res>) -> Result {
         result
     }
 
+    /// Returns the channel count available to the vGPU, excluding the CeUtils ID.
+    fn guest_channel_count(&self) -> Result<u32> {
+        let count = self.chids.len().checked_sub(1).ok_or(EINVAL)?;
+        u32::try_from(count).map_err(|_| EOVERFLOW)
+    }
+
     /// Bootload the GSP vGPU plugin and wait for its BAR1 ready indication.
     fn bootload(
         &mut self,
@@ -209,7 +269,7 @@ fn bootload(
             gfid: u32::from(self.gfid.get()),
             vgpu_type: self.vgpu_type.vgpu_type_id,
             vm_pid: self.vm_pid,
-            num_channels: u32::try_from(self.chids.len()).map_err(|_| EOVERFLOW)?,
+            num_channels: self.guest_channel_count()?,
             num_plugin_channels: self.num_plugin_channels,
             channel_mapping: &channel_mapping(
                 fifo_engine_list,
@@ -247,7 +307,7 @@ fn configure_plugin(&mut self, dev: &device::Device) -> Result {
             self.dbdf,
             self.vgpu_type.vgpu_type_id,
             self.vm_pid,
-            u32::try_from(self.chids.len()).map_err(|_| EOVERFLOW)?,
+            self.guest_channel_count()?,
             self.num_plugin_channels,
         )?;
 
@@ -420,12 +480,15 @@ fn allocate_instance(
             .map(usize::from_safe_cast)
             .and_then(NonZeroUsize::new)
             .ok_or(EINVAL)?;
+        if channels_per_instance <= cv!(1) {
+            return Err(EINVAL);
+        }
         let chids = vgpu
             .chid_pool
             .reserve_ids(channels_per_instance, Alignment::SZ_1)?;
 
         let vram_slot = self.alloc_vram_slot()?;
-        let comm = CommBufferRegion::new(vgpu.bar_user, vgpu.mm, &vram_slot.mgmt_heap)?;
+        let (comm, failure) = CommBufferRegion::new(vgpu.bar_user, vgpu.mm, &vram_slot.mgmt_heap)?;
 
         Ok(VgpuInstance {
             gfid,
@@ -436,8 +499,9 @@ fn allocate_instance(
             plugin_rpc: PluginRpc::new(comm, vgpu.bar, gfid),
             vram_slot,
             chids,
+            ceutils: None,
             needs_teardown: false,
-            failure: None,
+            failure,
         })
     }
 
@@ -485,7 +549,9 @@ fn create_instance(&mut self, vgpu: &VgpuManagerInner<'res>, info: InstanceInfo)
         self.instances.reserve(1, GFP_KERNEL)?;
 
         let mut instance = self.allocate_instance(vgpu, info)?;
-        let result = instance.activate(vgpu);
+        let result = instance
+            .initialize(vgpu)
+            .and_then(|()| instance.activate(vgpu));
 
         if result.is_err() {
             match instance.teardown(vgpu) {
diff --git a/drivers/gpu/nova-core/vgpu/scrubber.rs b/drivers/gpu/nova-core/vgpu/scrubber.rs
new file mode 100644
index 000000000000..e72f34e14ff7
--- /dev/null
+++ b/drivers/gpu/nova-core/vgpu/scrubber.rs
@@ -0,0 +1,182 @@
+// SPDX-License-Identifier: GPL-2.0
+// SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
+
+//! Per-VM CeUtils guest VRAM scrubbing.
+
+use kernel::{
+    device,
+    io::{
+        io_read,
+        poll::read_poll_timeout,
+        Mmio, //
+    },
+    prelude::*,
+    time::{
+        Delta,
+        Instant,
+        Monotonic, //
+    }, //
+};
+
+use crate::{
+    gsp::cmdq::Cmdq,
+    mm::{
+        bar_user::BarUser,
+        vmm::MapPagesError,
+        vram::VramRegion,
+        GpuMm,
+        Pfn,
+        VramAddress, //
+    },
+    vgpu::instance::Gfid, //
+};
+
+use super::commands::{
+    self,
+    CeUtilsAllocError,
+    CeUtilsScrubError, //
+};
+
+// Semaphore layout from OpenRM `channel_utils.h`.
+const NV_CEUTILS_SEMA_PAGE_MAGIC: u32 = 0xce5e_5ea0;
+
+#[repr(C)]
+struct CeUtilsSemaphoreHeader {
+    magic: u32,
+    payload: u32,
+}
+
+static_assert!(size_of::<CeUtilsSemaphoreHeader>() == 8);
+
+const SCRUB_REQUEST_SIZE: u64 = 4 * 1024 * 1024 * 1024;
+
+// Host timeout policy; not a firmware ABI value.
+const SCRUB_TIMEOUT: Delta = Delta::from_secs(5);
+
+/// A firmware-owned per-VM CeUtils allocation.
+///
+/// Submitted scrubs must complete before releasing this allocation or its VRAM.
+pub(super) struct CeUtils {
+    gfid: Gfid,
+    semaphore_address: u64,
+}
+
+impl CeUtils {
+    pub(super) fn allocate(
+        dev: &device::Device<device::Bound>,
+        cmdq: &Cmdq<'_>,
+        gfid: Gfid,
+        chid: u32,
+    ) -> core::result::Result<Self, CeUtilsAllocError> {
+        let semaphore_address = commands::alloc_ceutils(dev, cmdq, gfid, chid)?;
+        Ok(Self {
+            gfid,
+            semaphore_address,
+        })
+    }
+
+    /// Scrub the complete guest VRAM and wait for semaphore completion.
+    pub(super) fn scrub_guest_fb(
+        &self,
+        dev: &device::Device<device::Bound>,
+        cmdq: &Cmdq<'_>,
+        bar_user: &BarUser<'_>,
+        mm: &GpuMm<'_>,
+        fb: &VramRegion<'_>,
+    ) -> Result<(), CeUtilsScrubError> {
+        // Set up the completion check before any scrub can be in flight.
+        let pfn = Pfn::from(VramAddress::from_raw(self.semaphore_address));
+        let semaphore_map = bar_user
+            .map_with_error_stage(mm, &[pfn], false)
+            .map_err(|error| match error {
+                MapPagesError::PrepareFailed(error) | MapPagesError::RolledBack(error) => {
+                    CeUtilsScrubError::SafeToRelease(error)
+                }
+                MapPagesError::ExecuteFailed(error) => CeUtilsScrubError::MustRetain(error),
+            })?;
+
+        let result = (|| {
+            let semaphore = semaphore_map
+                .view::<CeUtilsSemaphoreHeader>(0)
+                .map_err(CeUtilsScrubError::SafeToRelease)?;
+
+            let magic = io_read!(semaphore, .magic);
+            if magic != NV_CEUTILS_SEMA_PAGE_MAGIC {
+                dev_warn!(
+                    dev,
+                    "bad CeUtils semaphore magic {:#x}, expected {:#x}\n",
+                    magic,
+                    NV_CEUTILS_SEMA_PAGE_MAGIC,
+                );
+                return Err(CeUtilsScrubError::SafeToRelease(EIO));
+            }
+
+            let mut offset = fb.range().start;
+            let end = fb.range().end;
+            while offset < end {
+                let size = core::cmp::min(SCRUB_REQUEST_SIZE, end - offset);
+                let work_id = commands::submit_ceutils_scrub(dev, cmdq, self.gfid, offset, size)?;
+                wait_scrub_complete(dev, semaphore, work_id)
+                    .map_err(CeUtilsScrubError::MustRetain)?;
+                offset = offset
+                    .checked_add(size)
+                    .ok_or(CeUtilsScrubError::SafeToRelease(EOVERFLOW))?;
+            }
+            Ok(())
+        })();
+
+        let cleanup = semaphore_map.release(mm);
+        match (result, cleanup) {
+            (result, Ok(())) => result,
+            (Ok(()), Err(error)) => Err(CeUtilsScrubError::MustRetain(error)),
+            (Err(error), Err(cleanup_error)) => {
+                let error = Error::from(error);
+                dev_err!(
+                    dev,
+                    "failed to release semaphore BAR1 mapping after error {:?}: {:?}\n",
+                    error,
+                    cleanup_error,
+                );
+                Err(CeUtilsScrubError::MustRetain(error))
+            }
+        }
+    }
+}
+
+/// Wait for a submitted scrub using an already mapped CeUtils semaphore.
+fn wait_scrub_complete(
+    dev: &device::Device<device::Bound>,
+    semaphore: Mmio<'_, CeUtilsSemaphoreHeader>,
+    work_id: u32,
+) -> Result {
+    let start = Instant::<Monotonic>::now();
+    let mut last_value = 0;
+    let value = read_poll_timeout(
+        || Ok(io_read!(semaphore, .payload)),
+        |&value| {
+            last_value = value;
+            value.wrapping_sub(work_id) < 0x8000_0000
+        },
+        Delta::from_millis(1),
+        SCRUB_TIMEOUT,
+    )
+    .inspect_err(|error| {
+        if *error == ETIMEDOUT {
+            dev_warn!(
+                dev,
+                "scrub timed out: semaphore={:#x}, target={:#x}\n",
+                last_value,
+                work_id,
+            );
+        }
+    })?;
+
+    dev_dbg!(
+        dev,
+        "scrub completed after {:?}: semaphore={:#x}, target={:#x}\n",
+        start.elapsed(),
+        value,
+        work_id,
+    );
+    Ok(())
+}
