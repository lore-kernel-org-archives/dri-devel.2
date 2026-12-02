Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4CB0606A330
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JuuUDrtd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5607710FF1C;
	Wed,  2 Dec 2026 08:35:35 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013038.outbound.protection.outlook.com
 [40.107.201.38])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2EDB710FF26
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 08:35:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OIs/7XGqdY0AjlmAImiaG34q8aAmGrYh+e7OJ3XDSRgbckrfKSGZd7erXoP0CEI8qc46whbfbNjdW0DFTJAlrV9LgoUhw9Ygg40qddbjyG5IyfFPIKYNWt8KxjRvB2GvKUYLAegYK8FiUnjvTk2KPYmi7rMy/ZY7EhjjZN6/o6+eHRf6/yoP/IU/RIok3IqVWTFUIGrpig8thKvvCvX7RZO3RlLyQfm88E7bx6GkIFvcoOASjW4xiJ0NbXYmJF1gFCYMo6kyMtrC/8Dh0vm5KADjpJmxQdJqQZyP2mEb5yL8Bb4CiYo69C3aBNoGYCNFJXb+NWZKBEtUHsv+mvi+uQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VJB1bPkShzbIQk/qA7CNCPMSORKnuhGTJnN6/yC9qZE=;
 b=rky7y24vJyj58f8LoeQQy3YqbKn5wZOfjauI7mQ0ew2PhMLoj4cU10qSLyf0DOfoVrPDmd9i9iWuWaeT0zkLy6JHEbwiTUZTltS6thXIVghVCSIGJdUsVAPqGHRnHE/o/EnPSlGC36v3gpO0kZlHlWZhnZBggh08VRJJikjcmVl4LjOSuwjEZ2syH7Z+t/hOMX/r8IL+n4K6cXEcL5FV+FxzB5fE90RxsOYwHMEJBwK/t9TzgOrCeyHLf/XK2rUX76wtpcZ+GwXgCQ6C+7ozvIUy5cAR5lmZ17zngTgkoWtIRHjR7obNAooA7L0Ou5wGYRFmiq3B8jKpqkV/i6TY3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VJB1bPkShzbIQk/qA7CNCPMSORKnuhGTJnN6/yC9qZE=;
 b=JuuUDrtdbM6EAJmimLEm7mavHLKzcHq3XInjj8EjYhl+Eh19fG0z66hFVUctGYNJrSx7sizppyrPscPeb/C84E8md7QJm/8bb7rGOfcxh0Tlt2AyRWde4ra9qX99ELqWtRuxFmTNS1ggwSqCz4fB7pxbn3vpldETil6z0yJ/8vpVb7fBrC7Ru+mGR1RWPGsQwtwuYqIvGAZgxYod4+MuzyUGLg2z+o8penIXXM+8gYZJyyaqEp46Mg54oepIW/eASaXChGPUta8F8a4vuDWynWoGB95W8sd7SYagpYh9tYeFNS8JoLUGNPz+naa8VIyU2hl9QoUQv3OJtOOQnBaF2w==
Received: from PH8PR02CA0022.namprd02.prod.outlook.com (2603:10b6:510:2d0::12)
 by DS7PR12MB5933.namprd12.prod.outlook.com (2603:10b6:8:7c::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 08:35:19 +0000
Received: from BY1PEPF0001AE17.namprd04.prod.outlook.com
 (2603:10b6:510:2d0:cafe::7e) by PH8PR02CA0022.outlook.office365.com
 (2603:10b6:510:2d0::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 08:35:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BY1PEPF0001AE17.mail.protection.outlook.com (10.167.242.107) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 08:35:18 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 00:35:04 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 00:34:50 -0800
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
Subject: [PATCH v6 12/34] gpu: nova-core: mm: add VramRegion
Date: Wed, 2 Dec 2026 13:58:36 +0530
Message-ID: <d7914835fe2fc1582b8239cc09f1e7ad7a3b09ba.1796191007.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE17:EE_|DS7PR12MB5933:EE_
X-MS-Office365-Filtering-Correlation-Id: 8ba4c8c4-f263-4fc9-df5e-08df504f3260
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|82310400026|36860700016|1800799024|23010399003|11063799006|261009223027099003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261022105027099003|261021121427099003|261021135927099003|261028144727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: jb63uPlaT7xVO2wTBa02bRMm9wg6buLdso1bnJCgLypL0pRimwPOR/p3iqt993OAyJusCgj9w3tmv8f1nDHhSNc64lcwHw1tzNAhGo05aToeQhOFr5zXgSDOg1yjsRq/7hPDVj5aSn3kMW6gHVmebjZ87TyvLZTDS6frFv6TQORaX7sMbXuVgAxdY6VSSK2Khc0F5N8TRExPoVNfdkWQf4O3hYHJnOSaLPGGkRhO9Bdkw3+PJoNtGdCUdiZNoJU8U5OlIovGtPlbKCoes79xUhN1Q2kvZSUyOkEo9rgH1k7CvPtgtpwJ/vlh3ZM8atPX+lqajtHiGatkegmAe/IOxPxzP1FOLd6xfdMfZ+ypDNuvfiXTKZBU9l242GvRwe1lu7+eEnUDhz9NVA35EQXhGIX7ui+8+84brWGkWtfU60Z+FEMYvPygZs87PQwyusA+bo+JQVh4p7WqaEkWE4/ezh7K1M/Bp9acDdyFqPBQq53uEZg3vvk80XMgH5a+hpCUJ1HpiO2ioXXwDRcJ2e1xvEgvyD9tSxDQ1Rp9GMR0l7mAGNDm1h1m3yKNDGdzIJkW6ORQouPdasKYXTQKXUajM7W8uYwMoyDuddyPrCXEa7JMSTz68Zkxy+AFpdoFkihlDOro/XHOV6jhahX3n2FPc46TNboL6EmqJvHwUfVYnblBgdR/1cObYcrUejNqgHDOVj8VGqtKAOVqL/p9ep2nVg==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261022105027099003)(261021121427099003)(261021135927099003)(261028144727099003)(261026121527099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: dnAC3YS/6J21+oz1Lic7Jc6CY7HlcuP2/HiiVl/M/1HD6nR/dNkxysu840QUuYNNH1LN0tis7StqmRNQgbFsTBSK8iJtGE/tQkeDIQleIJBhISOb/23/dDySRwYdPjlGt7J9gHj9P+pkO60bGLFxkaSJzgU57Br26GMYr3JhsNQNqMIidTOhDd4B+0xFXGYaYLRH67R6/u9Y4q0IBLVTffpKveEGrtUjvuTMEFc/0LG0LpKtsb6dPaK3GYb5E6Sbf9lUcHSlGoOGRp55Y6BN5QO0qn91kDFqNcZHM5WD+JuxmKcRZr9i43cQStMroLxrZnULrSlZw5bF4aogjZ2XK1CMSkcJ6jLnQ6bxLwOvkzONDGMI5F/qNIEL8OxMc+pUc3wofKgVst03ZgnS2xTzuCInQkEeOy60ODkcpmwKXMlBXWo14OXL7kUcxRiPS1fA
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:35:18.7415 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8ba4c8c4-f263-4fc9-df5e-08df504f3260
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF0001AE17.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5933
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

BAR mappings do not necessarily cover an entire VRAM block. A region
view lets a mapping select a byte range within an existing allocation.

For vGPU, communication buffers occupy only part of the management heap
and need a BAR mapping of that range.

Add VramRegion as a bounds-checked view that borrows its backing
VramBlock. Carry the backing borrow through subregions so Rust prevents
these views from outliving the allocation. Creating or cloning a view
does not acquire shared ownership of the reservation.

The owner remains responsible for ending device accesses before dropping
the backing allocation.

Cc: Alistair Popple <apopple@nvidia.com>
Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/mm/vram.rs | 56 ++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/drivers/gpu/nova-core/mm/vram.rs b/drivers/gpu/nova-core/mm/vram.rs
index 63bc0ce93663..be3076d065c6 100644
--- a/drivers/gpu/nova-core/mm/vram.rs
+++ b/drivers/gpu/nova-core/mm/vram.rs
@@ -21,6 +21,21 @@
     PAGE_SIZE, //
 };
 
+/// Rebases the nonempty range `rel`, relative to the start of `base`, onto `base`.
+///
+/// Returns `EINVAL` if `rel` is empty or does not fit within `base`.
+fn rebase(base: &Range<u64>, rel: Range<u64>) -> Result<Range<u64>> {
+    let start = base.start.checked_add(rel.start).ok_or(EINVAL)?;
+    let end = base.start.checked_add(rel.end).ok_or(EINVAL)?;
+
+    // Check that the rebased range on not empty and fits within `base`.
+    if start >= end || end > base.end {
+        return Err(EINVAL);
+    }
+
+    Ok(start..end)
+}
+
 /// A physically contiguous VRAM allocation.
 ///
 /// # Invariants
@@ -38,6 +53,47 @@ impl VramBlock {
     pub(crate) const fn range(&self) -> &Range<u64> {
         &self.range
     }
+
+    /// Creates a byte range relative to this allocation, borrowing its backing storage.
+    pub(crate) fn region(&self, range: Range<u64>) -> Result<VramRegion<'_>> {
+        Ok(VramRegion {
+            backing: self,
+            // INVARIANT: `rebase` returns a nonempty range.
+            range: rebase(&self.range, range)?,
+        })
+    }
+}
+
+/// A byte range borrowing its backing VRAM allocation.
+///
+/// # Invariants
+///
+/// `range.start < range.end`, and `range` lies within the range of `backing`.
+#[derive(Clone)]
+pub(crate) struct VramRegion<'pool> {
+    backing: &'pool VramBlock,
+    range: Range<u64>,
+}
+
+impl VramRegion<'_> {
+    /// Returns the range covered by this region.
+    pub(crate) const fn range(&self) -> &Range<u64> {
+        &self.range
+    }
+
+    /// Returns the length of this region in bytes.
+    pub(crate) const fn len(&self) -> u64 {
+        self.range.end.saturating_sub(self.range.start)
+    }
+
+    /// Creates a nonempty subregion relative to this view's start.
+    pub(crate) fn subregion(&self, range: Range<u64>) -> Result<Self> {
+        Ok(Self {
+            backing: self.backing,
+            // INVARIANT: `rebase` returns a nonempty range.
+            range: rebase(&self.range, range)?,
+        })
+    }
 }
 
 impl GpuMm<'_> {
