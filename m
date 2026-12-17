Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C7A606A68A
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=aUmrhmk3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED52E113322;
	Thu, 17 Dec 2026 18:48:09 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013057.outbound.protection.outlook.com
 [40.93.196.57])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E5DB810F044
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:48:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LjXEIFQphOuqM+wBdapeL3vVt+ta8t8GgYL5XDC5OSVe9Y8h8o1uQIG/IFNx2WC/4oBxQRE07dkfKhDvjenPitZ+0VdNIUvbvpeKOPLKuH2mox7ENJCwJsGV/cW5y8b9Su28y1zotkGwc8nJ8kVp6jS6ZECpjXK8xWiry8m2PgjIE99p3FiLUs6aAzzjfNx702SU4Q8Hbftxvvwy4+9VkL6OS4VrSVfBpLbxAQYR1kwhEZUg2B2tdK8hvP755PcWTV4queCjVs9hWG4cUqnr5zkb7VnK+KTn6fR0YjgXtltOFjGjT1Hi2IDkUrou8z3i+zhlRYYwI5Qs0yYNPvY2Jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KQT4JhT4u4pTUc/sraVG8RZwz8UJfjn+PYMoXfPfm54=;
 b=j8sBQ3R5PXA1d05XgyG50Mo/Nekwav1w7OHRvaKUwdWRfrs7CKI8okbhLeryyCeZ2uQssoC6qGsx+ZNrjNIU5V2ViZHmaVK+IO9IPct/mACMZlUU0FY7Cgwh8Lwb2HO5BET6yKMs3YmT6FWnZ5UgjTlQZ32de2SNRkma0iO3VaJ4EiPhlAWrXKPwl7Fq5Mp90UcKTGg5IYpUyK8/YP0Z/QGXncI9yZYUPE3s5xJdoiBzqaJKQlfOlVHtvkMcFgJXFrDHGfnUNXBg9gzN6gMnQBf7NpdznIZ3XOlvjEIyJ8S47MfSQBJsW0/rES+QGiQeQvr0Y2dSkKbnCeetGX3Ffw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KQT4JhT4u4pTUc/sraVG8RZwz8UJfjn+PYMoXfPfm54=;
 b=aUmrhmk3GkhIgssnoZ2V8KMNQan7HdNbGIKzHRaWxmB1Or+zlp9YQs6fqb3DZh87GN3cpoQxVZWzTOu2Z0UgnerRKTIb1C+EdBlNiwl+DpfuY3m8Q3mmvzU2EN9XZy2u/xay/gHrNRn4aWK7Ea1YsPyA6CYERCmdgII8dmyzr8sTI8xIS55xzZi22vbAmWL+00+mUbBD+2eEHTd1/Ug5JVgUvVVyy02nvmnqXNARrf/xqLjurSXetN+YRNWMvA5AvQGSyAaSe8NCE9Glt+hj4WvrriUmyDgodu4Kb5LI1FvN6VHn94aCagRVEoqsK2Fo7e5KxX6igu0jXHIqjSHJUw==
Received: from BY3PR05CA0037.namprd05.prod.outlook.com (2603:10b6:a03:39b::12)
 by DS5PPFEAC589ED8.namprd12.prod.outlook.com (2603:10b6:f:fc00::667)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 18:47:56 +0000
Received: from SJ1PEPF000037B4.namprd05.prod.outlook.com
 (2603:10b6:a03:39b:cafe::a8) by BY3PR05CA0037.outlook.office365.com
 (2603:10b6:a03:39b::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Thu, 17
 Dec 2026 18:47:56 +0000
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
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 18:47:56 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 10:47:29 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 10:47:15 -0800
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
Subject: [PATCH v8 08/32] gpu: nova-core: mm: retain BAR1 reservations after
 unmap failure
Date: Fri, 18 Dec 2026 00:14:16 +0530
Message-ID: <ab8108a5721791f58a84fb0f9656ad6a84635ca4.1797530386.git.alkumar@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797530386.git.alkumar@nvidia.com>
References: <cover.1797530386.git.alkumar@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B4:EE_|DS5PPFEAC589ED8:EE_
X-MS-Office365-Filtering-Correlation-Id: 3499e7b5-70f4-471c-d4bf-08df5c6e43ca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|82310400026|36860700016|23010399003|1800799024|11063799006|56012099006|6133799003|22082099003|18002099003|261028144727099003|261022105027099003|261022075727099003|261026121527099003|261022113327099003|261021121427099003|261021123027099003|261021135927099003|261102123227099003|261009223027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: zERY/P83DzIOkWQltRX+RFaqIk8ugXvX8BhGYlcKtM7xRP31lyKq7bSxWULVRgzF01bsi3y9i/umm4atRnqr5eo31j/FHxCv5+xXOKlc6FKl4kUwwQCgSLBL9Se9rSpmmOacfVCJki+5qyvPerJr/t9Tic1Xm0bjRxGwHaLcGu5lBRUbTPDPrnFZBbdMiHbWS+5XD4t1tpIySfwVK1TdnepQo12leqVoYkMQlzPHHviD/WU65kAJ07i3h7H43EO3CZthwVZs9Ui8k0u+11FyfnU3ulrKpveNQlGF1F9Tzt/zcEbfOfR9fv8j7Dv7XtixPbHxQyjPTQZhTXFHCjfCqerlZ9Fvv2BTbWNToD3bXI6js5DZ0uu4ZNk6hjXHerJw+Wu995lq9zB1NKKjXs8oFRoM5nZGFkyAsNoBh64kkk37q5MhUWUMOpQMhduocbgN1XBt+YQiICZqsHPs8W+w/L/WdE+eJGBxLiXWHqUlH+kse+27voUGzpcBAhsVAQfoDVkmdUta57edlOjy2BAMa7NAzUrKfgTZV3dXnxhzWzPpj98YN/wT1shBNN0xqfTS7b6GebXty1eRWsSc6DHS25OOJcSAjpj1l5Qi8XJHEqXzYcZDO//FrVKqNgvrs3ovAZ3xUeMa2t3zhDHryFoNxrtJfJlLeJZ0+PZ8eSFAml40y6UJisSC3JqOVHxx6CYYyuIC1UiKVODKAKZnf6ZD+A==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026121527099003)(261022113327099003)(261021121427099003)(261021123027099003)(261021135927099003)(261102123227099003)(261009223027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: EoOnkVbfXGN1kSUbkhcFToCA9L43LFaW6XyE2lk8hRZgOBuay+A33uvYUiOHR0PWr5ii53Vm2lQNS22PasLgTQay+Cb7kL/hVgxOz9qPjIPopBO4hexY4b9CklTuk3v7F6zQao2qof4DaY39W5rgP1y2by4TAYpulLxw/PY9MyIb08aOZ9jMniJ50wpMh+Zbsu5/pXfKX0Gxi17aB8ZgT/U4HnFFk404lHgs3nTuULcH6etHraDfb5+jPGeGqU6Eub4Zb9xBsnw2q4Gz5XkrRoZ9azYsfHN4E1gCAX987z+AcitsAJ+0heLpO2cF77RUtwN/1cXxqtEKg2bTI1iAWqr63AqPYJJ+UmxP00kbjC/UqInEz0rMroga75F8MztpV9BSDvSF5HMmQR+n6mfdlykhv3SUHB3PM9yru7Q0kRs5P5RaXryw5Lw0c6qldd/M
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:47:56.3129 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3499e7b5-70f4-471c-d4bf-08df5c6e43ca
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B4.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PPFEAC589ED8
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
