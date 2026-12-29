Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76387606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 13:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WfDwluoe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DCD0110F5F7;
	Tue, 29 Dec 2026 13:56:47 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012027.outbound.protection.outlook.com
 [40.93.195.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA4D210F5F7
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 13:56:41 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m9N46rOhpy6R0UhbvCvxJZqTm+Wr/zgCKigPwous0QMDVcxAnPWc/rpN5c8Sh1eoS6lNnr7P31VFMW/COkij34ICFeetnl67Xdy4Y6q2N15OWbXGiRrxoJbiM08i4RYD9hysVe60lidaD33PWP+icsrYMSBNLEsY9iljuaPSXbW1e1uX/Q1F40NJwU2PiKW4l1daLx/LwvUl2/Ap55beceErrYo0aKHKN7yb2/5t0Tiky5xw7mXsjsjfDovqAiTXZqLDR3qXg0n/MdKGYmJjO+VF2aVL5kpr/Xy5OD4dxBiq7/VcugODl0BKcbQjsWhjzUJpogsV+K+ZgRM673YLkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KQT4JhT4u4pTUc/sraVG8RZwz8UJfjn+PYMoXfPfm54=;
 b=ph0CfYzTxFL1nat4wXS6fHc3wxopn+yvjU0um62I2nfSVVgQAKdh3+UEZ8ST2pE7+yiMgeA+3ol2n8g2tvmYrK+JJa8kr93S9xyPSUGBwNZ3MOESU4sDgIxdzUY+FqOgLS2syD+1RSzZmEe1BsBwQG6sp2HTdx1FqNq25boYPc0oi94yAEbwKrhTsY6US+msqq3UtoTBY9z5gINrfSDUdPpREXm+DV1tQukZ9a6gzaWt2dbmyoMNvoD7uqIkohuz9we47EFU+Mp7Oa2gnyTvsqgVxPPrfpCz+2xbIktpE8HibGZ75XooqxMJfYgFvIyrobDPDoAPswyqkECx+5EnJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KQT4JhT4u4pTUc/sraVG8RZwz8UJfjn+PYMoXfPfm54=;
 b=WfDwluoe/JvTzNTp6Mt8AzIlKdbKYzawB9GPUpfHjxVNtv5ccF3dVcphXz9Li9Ic9afEPA9nsCxlkJ5ITJ00Vtkccbkd5M5gnEfLVeTZJTcldZKHgYY9sK18YG61Ju5du7HDufSUpZPJNTTmIJ2OIxpOgUWJ4CX/FV1xHISswVTeFlOTBzGZIak6ETBXx4B29bAaRLLrfnpazLWZI13Z2W0UodO5tS6CnpUv3zH40T7wWZihqcvbixhd44x4rsxmJx0btJAJHnNnmA/e2/8F4JFgLw29sWftgilTcXRmMh9B/TeB1tpt+wXiAehvIN1YWSOiE36FnqARF8j44v8ALw==
Received: from CY5P221CA0122.NAMP221.PROD.OUTLOOK.COM (2603:10b6:930:1f::33)
 by LVUPR12MB999137.namprd12.prod.outlook.com (2603:10b6:408:39e::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Tue, 29 Dec
 2026 13:56:35 +0000
Received: from EA8PEPF00000005.namprd05.prod.outlook.com
 (2603:10b6:930:1f:cafe::74) by CY5P221CA0122.outlook.office365.com
 (2603:10b6:930:1f::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend Transport; Tue, 29
 Dec 2026 13:56:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 EA8PEPF00000005.mail.protection.outlook.com (10.167.249.228) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 13:56:34 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 05:56:14 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 05:55:58 -0800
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
Subject: [PATCH v9 05/29] gpu: nova-core: mm: retain BAR1 reservations after
 unmap failure
Date: Tue, 29 Dec 2026 19:23:58 +0530
Message-ID: <6a807093e7537f4f1793df3045b334693ec65fb5.1798550026.git.alkumar@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798550026.git.alkumar@nvidia.com>
References: <cover.1798550026.git.alkumar@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF00000005:EE_|LVUPR12MB999137:EE_
X-MS-Office365-Filtering-Correlation-Id: 18f608dd-f24d-40b2-dd93-08df65b38d02
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|7416014|82310400026|261223233116899003|22082099003|18002099003|10067099003|261021135927099003|261021123027099003|261021121427099003|261022113327099003|261022105027099003|261022075727099003|261009223027099003|261028144727099003|261026140227099003|261026121527099003|261102123227099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 44kF7o5moxkTuN9oBREtLlaeCHGADfiKm0Fqaqpx3fsn9sykfnQtzHVG2rjHD8XnEmbMYfjdgNcdEY5SiWWLBeO7xEku6xTV4IpZesf8fgL82OFhXAxlOqeUbGk3LhXf2FIEHsRjJ+OpOSSiPVIngwpATdojFl5Vo10UEyu/Z/f3OlSL/VfTZOppEKU+DjnCXZJYqT5y8oijg541gKoHVDx8JQiK8g6wmEMnLEC6vXrZwoh2/wxVjo44qM/vCaIvvZl3fViITsg6JPwHGYqVFhk034iX1vKhEv/dBpO9VTLnkqdHxJmz5S9cEk/pZU5z5zcg7W70AIEAOYa/YtHu7M+8YOLJVFtbAJzZ6JdGD5bAXRGAWpsycHWoVdNgekmGOVYU8m2YI+wBGvZg9jIfevFcvAdLOxUWUipkYnQhz6eMhoLt1Ks+fQou+bqCps4ZViq2v43Lr+cfh0eJZM7KwjbffKFBeMEAIZZgMouJRp521P0P0VD2za/d1Tt30ZVyOHaSJTkahSa9LCn9XZUP5vkVySWlqzdFwV5wmAuUzbFCf6Ubn1u8hyoGOO0SyacGBsJu6hLwxFJtDm2Yogwbx0vl3OyHM8/YXXJhrUcPGfQFkUXUp/arLgFgjj4vvw+KGKQomXJwrtfyjzg6FBmBHvEeKuVUZtlPSfDxkFhUtK5k0X52brEeQp3ACEoA6UrXOcL6ohO36mcQwxMJd8zSsg==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(7416014)(82310400026)(261223233116899003)(22082099003)(18002099003)(10067099003)(261021135927099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022105027099003)(261022075727099003)(261009223027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: CTt4+rXNQWjL89sXgYbn786pp2EM2QTJA645pYokywyQK4KZrpqaKBwHOgUgax8VKhL/NagPcif033unLeSH1/nm8Fidcf+BavRk2tdW2dj9K+w00+Uqh+w4hLz/NrBLut/GXcQvg1RkBV2X1eAoU8zb29u9zaiw59eu163JW8UyiYlWiOWyMSRtZgzYuwv/CYiWexAHInK+fgvJm7gM2vQqzjsqUIgm39RQlsTwW9kE8qVnwC6yNW7x+hYiuAG+hzEskCSBv9A2XhqakCtJA48/F3UvAj/rAVRz5wVCSEijuyQA86n+hH9zMAS2lbFlLKzgWE9uJIV4oT7D3jBD2oPJWcbgHQAAYXTQMZZkHEV8a5Mw0vjUPdcAjQNGEwwh1268UYGn+k5WNrpick/8H0KmZVYRhS16/VXzT4i3gNppYKOqMyAQe8HrWJIcg/1t
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 13:56:34.8564 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 18f608dd-f24d-40b2-dd93-08df65b38d02
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: EA8PEPF00000005.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVUPR12MB999137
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

Vmm::unmap_pages currently returns a virtual address range to its pool
even when PTE invalidation or its TLB flush fails. Hardware can still
use that mapping, so reusing the range can alias a live mapping.

Borrow MappedRange during unmap and release its VA reservation only
after invalidation succeeds. Disarm its drop guard at that point and
reject a second unmap of a range whose guard is already disarmed.

Keep BarUserAccess's mapped state until unmap succeeds, and update its
callers to pass a borrowed range. A failed unmap leaves the VA reserved;
callers must retain the backing storage while hardware may still access
it.

Extend the MM self-test to unmap an old range after its virtual address
has been reused. Require the stale token to fail without invalidating
the new mapping.

Fixes: 4e4182282d4e ("gpu: nova-core: mm: Add multi-page mapping API to VMM")
Fixes: 159427b21352 ("gpu: nova-core: mm: Add BAR1 user interface")
Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/mm/bar_user.rs | 35 +++++++++++++++++++---------
 drivers/gpu/nova-core/mm/vmm.rs      | 22 ++++++++++-------
 2 files changed, 37 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/nova-core/mm/bar_user.rs b/drivers/gpu/nova-core/mm/bar_user.rs
index e06a88180321..1ac03d0ede5d 100644
--- a/drivers/gpu/nova-core/mm/bar_user.rs
+++ b/drivers/gpu/nova-core/mm/bar_user.rs
@@ -102,8 +102,7 @@ pub(crate) fn map(
 /// Borrows the [`BarUser`] managing the mapping for the lifetime of the access object.
 pub(crate) struct BarUserAccess<'a> {
     bar_user: &'a BarUser<'a>,
-    /// [`BarUserAccess::release`] [`Option::take`]s this; `Some` at
-    /// drop time means `release()` was never called.
+    /// Cleared only after PTE invalidation and its TLB flush succeed.
     mapped: Option<MappedRange>,
 }
 
@@ -111,16 +110,22 @@ pub(crate) struct BarUserAccess<'a> {
 impl BarUserAccess<'_> {
     /// Tear down the BAR1 mapping.
     pub(crate) fn release(mut self, mm: &GpuMm<'_>) -> Result {
-        let mapped = self.mapped.take().ok_or(EINVAL)?;
+        self.unmap(mm)
+    }
+
+    fn unmap(&mut self, mm: &GpuMm<'_>) -> Result {
+        let Some(mapped) = self.mapped.as_ref() else {
+            return Ok(());
+        };
         let mut vmm = self.bar_user.vmm.lock();
         vmm.unmap_pages(mm, mapped)?;
+        self.mapped = None;
         Ok(())
     }
 
     /// Returns the active mapping.
     fn mapped(&self) -> &MappedRange {
-        // `mapped` is only `None` after `take()` in `release`; hence unwrap()
-        // cannot panic here.
+        // `release` consumes the access, so no accessor can run after successful release.
         self.mapped.as_ref().unwrap()
     }
 
@@ -171,7 +176,7 @@ impl Drop for BarUserAccess<'_> {
     fn drop(&mut self) {
         if self.mapped.is_some() {
             kernel::pr_warn!(
-                "BarUserAccess dropped without calling release(). BarUser address space will leak.\n"
+                "BarUserAccess dropped with a live mapping; BAR1 VA remains reserved.\n"
             );
         }
         // The inner `MappedRange`'s own `MustUnmapGuard` will also fire,
@@ -280,19 +285,27 @@ pub(crate) fn run_self_test(
     };
 
     // Cleanup - invalidate PTE.
-    vmm.unmap_pages(mm, mapped)?;
+    vmm.unmap_pages(mm, &mapped)?;
 
     // Test 2: Two-phase prepare/execute API.
     let prepared = vmm.prepare_map(mm, 1, None)?;
     let mapped2 = vmm.execute_map(mm, prepared, &[test_pfn], true)?;
+    // An old token must not invalidate a new mapping that reused its address.
+    let repeated_unmap = vmm.unmap_pages(mm, &mapped);
     let readback = vmm.read_mapping(mm, mapped2.vfn_start)?;
-    let test2_passed = if readback == Some(test_pfn) {
+    let test2_passed = if mapped2.vfn_start == test_vfn
+        && repeated_unmap == Err(EINVAL)
+        && readback == Some(test_pfn)
+    {
         true
     } else {
-        dev_err!(dev, "MM: Test 2 FAILED - Two-phase map readback mismatch\n");
+        dev_err!(
+            dev,
+            "MM: Test 2 FAILED - Remapped page or stale-token rejection mismatch\n"
+        );
         false
     };
-    vmm.unmap_pages(mm, mapped2)?;
+    vmm.unmap_pages(mm, &mapped2)?;
 
     // Test 3: Range-constrained allocation with a hole — exercises block.size()-driven
     // BAR1 mapping. A 4K hole is punched at base+16K, then a single 32K allocation
@@ -384,7 +397,7 @@ pub(crate) fn run_self_test(
             }
         }
 
-        vmm.unmap_pages(mm, mapped)?;
+        vmm.unmap_pages(mm, &mapped)?;
     }
 
     // Verify aggregate: all returned block sizes must sum to allocation size.
diff --git a/drivers/gpu/nova-core/mm/vmm.rs b/drivers/gpu/nova-core/mm/vmm.rs
index 16f4ee54f3a3..cbc0b0d35fa4 100644
--- a/drivers/gpu/nova-core/mm/vmm.rs
+++ b/drivers/gpu/nova-core/mm/vmm.rs
@@ -116,7 +116,9 @@ fn disarm(&self) {
 impl Drop for MustUnmapGuard {
     fn drop(&mut self) {
         if self.armed.get() {
-            kernel::pr_warn!("MappedRange dropped without calling unmap_pages()\n");
+            kernel::pr_warn!(
+                "MappedRange dropped without successful unmapping; VA reservation remains retained.\n"
+            );
         }
     }
 }
@@ -325,23 +327,25 @@ pub(crate) fn map_pages(
     }
 
     /// Unmap all pages in a [`MappedRange`] with a single TLB flush.
-    pub(crate) fn unmap_pages(&mut self, mm: &GpuMm<'_>, range: MappedRange) -> Result {
-        let result = self
-            .pt_map
-            .invalidate_ptes(mm, range.vfn_start, range.num_pages);
+    ///
+    /// A failed invalidation retains the VA reservation. The caller must keep
+    /// the mapped storage alive while hardware may still access it.
+    pub(crate) fn unmap_pages(&mut self, mm: &GpuMm<'_>, range: &MappedRange) -> Result {
+        if !range._drop_guard.armed.get() {
+            return Err(EINVAL);
+        }
+        self.pt_map
+            .invalidate_ptes(mm, range.vfn_start, range.num_pages)?;
 
         // TODO: Internal page table pages (PDE, PTE pages) are still kept around.
         // This is by design as repeated maps/unmaps will be fast. As a future TODO,
         // we can add a reclaimer here to reclaim if VRAM is short. For now, the PT
         // pages are dropped once the `Vmm` is dropped.
 
-        // Free the VA range regardless of PTE invalidation success, so that the VA
-        // range is recovered even on failure (PTEs may be stale, but that is better
-        // than leaking both PTEs and VA range).
         self.free_vfn(range.vfn_start);
 
         // Unmap complete, safe to drop `MappedRange`.
         range._drop_guard.disarm();
-        result
+        Ok(())
     }
 }
