Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0350E606A32D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Stwj1ISU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5F5B710F55F;
	Mon,  7 Dec 2026 18:05:23 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011049.outbound.protection.outlook.com [52.101.57.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A574010F55F
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:05:17 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h4EE77C8SOIEIfOfAK1xTB9LBSIkg2OeVpzpLAsYOID8pl8Q36J/2oZQ9B1vUWVmE6rYf59W0SsuZMx8GnJtvPG18FweED2aDeVbk8juz5B77jnayXSVzW0GMlayAzpg+lEbKAOPmITpPeg/otXDKltEh3XAk6bAbUK22sV0vUl1Buao0Gt25IRpKXJt2Et+ZDYgjnJJXmMNrV1KKjFiYSh5ExuntT5zu1sNgyCgQ/ExWPqh+ELG20sww3ZtxneR0oP0pU4Fu/ogqxWFDDXgpSLsHndCoYbweAT0OUuwLu6Zn8o/veiyn6RzdBU4h+LIXpdKqWWaX7tdf3MfohaPtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lpFQJLytSbAxMSRfVEa2HeTKbQeeYVdBk0vP49MN0Wk=;
 b=klRqW0zjy36ZLVmw7+9x50BkX3qSStOF/EC01XrHLGCBMqSjFzf5IR2CGHipaBwzjHGNP06UGppMtPo3/BrF2BxZa+4rg9C6ifeJnxoJeyEAGRPDdzJ7ab7th2y/1XqM6veuGm5cX9naPK2dcwCWntjLtgbA7e9heIVP2I9yPpRlP8ZDpMVAt4ArE8zi8Fodb5zmMeJ72/9mor9yWJMDzYp991VGh3WDt8nA9SWcQ4DD4u9PVQQxIGOegYU4U/+/jUsSYmyxM3r229FO32l4BJxJ0MoYRtyswB7oBfiGt5lOc9gUcsMK9Lj2itipNw9OBWChMW8tb1JJo4QwckPtNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lpFQJLytSbAxMSRfVEa2HeTKbQeeYVdBk0vP49MN0Wk=;
 b=Stwj1ISUit+gPuvhy6rGB0Ii1QpijGvVUKtFWB802bCD/WgcD2ynwKwi8ogYVqvqtptQc0M/NnkSL0SakL0ydfeiFFAIzx/cfHxChOa/mXBNUmK73Al9Xh15DGzobGX1vVJF8Gr+yyl5rtgIZV+MTZrJvtYurzk2bG6fkQHtCPIaYYgpPHF/a6wGggvCSKIjsiZ+YH8ZcLch2/E9swJjnOOR0iXrt+wU8LJmCcFnVxfWTNsLfFXiwHaj6hLf6+h3vmzYMjtGbiUxEFVo8AzTwqGd/uWR9vvQt6sYPHkGlVMXFjUoLEz5Tl6xcnPilKUZlGgF3LC+GK+Ih/5Pc0ZFMw==
Received: from PH7P222CA0008.NAMP222.PROD.OUTLOOK.COM (2603:10b6:510:33a::35)
 by DSVPR12MB803185.namprd12.prod.outlook.com (2603:10b6:8:3ea::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:05:07 +0000
Received: from SJ5PEPF000001E9.namprd05.prod.outlook.com
 (2603:10b6:510:33a:cafe::47) by PH7P222CA0008.outlook.office365.com
 (2603:10b6:510:33a::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 18:05:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ5PEPF000001E9.mail.protection.outlook.com (10.167.242.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 18:05:05 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:04:34 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:04:20 -0800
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
Subject: [PATCH v7 12/34] gpu: nova-core: mm: add VramRegion
Date: Mon, 7 Dec 2026 23:30:51 +0530
Message-ID: <749c9e649d193ab786627c3cc1ae6d0de4c1295f.1796642647.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001E9:EE_|DSVPR12MB803185:EE_
X-MS-Office365-Filtering-Correlation-Id: 0d4f7e26-3af2-479a-a93a-08df548c9f9f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|376014|7416014|23010399003|18002099003|22082099003|10067099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021135927099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: BimgPOenJLKKUFk4yQdKzHL/fYgJ5GNWeI/DhCFzm0mnDWSUjSlFuKhQROOmGlKLGtnnJPMcPlgjrP0+AysNz6xKUc817P5y7z9RmUJpE4R9N6dgRzU0xdtYK0c7UJActGyTMhxiqjHnAamWCJFQq0WoJRIjnfU8Sk6dVE6sLvhXNVCe8mCOO4CU9NAd2axir3Uatqf3HAzUBQ7oq2H+hY1ieu7tdo3RyRb/xVnqHbdtRYoLz7tyZ9QRdWgPuCpbKVepF4A7I+s0FWCoFpH391XkhH5GpOeQPTgTlNHg08XshjAXVnjF9HPiNQFzvUEGZyIYT2sjV24N4Frk1wwHCZfeCVLuR+eWaxWsYxFCrjNQGTbCGfEnl9r0A/VI3BYdgqjsJw+ghxFfSwtM8rLb5viYcS2w6CZc7CCnC2lINN4Q4s85gRc00gZUH4KoXSQDLy02VFJPXEC0sL07ZGxYNsbKqDsOi+xkxWShOZ28eGZIFz3SbRufCNMmohp+ffjOxYohynH+2IfvBnkEy1HXMsLJYL52Q4w8mhHsfFL4nIsbNOzFveA7Q1PZT5h0520qvnr3tDuIKV1S15kn0ilvrnfEmtzyqA33bR0QZdJhIu7Tdss4HAj2CSuIsZv7s8oKClL3eTTA9Qihyw4p1gllIOgkzUM83BANYfKrmOMHNExjoUq6dPAs219Y4Btrt1QYZJh7DHgA+b2HNe4iKEvQzg==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(7416014)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021135927099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: CW7Ja5aKKGtbqkZ56t0dEhsNB2xB/ZedzRgZxUxjGG5k2F/a1k6Exb3iX/8ljrEwnBcWoA89Oi+ZYu0kJ/vIAEBZrz908ILk7t92nwB2N056iewvnZSSWnpJgcDJh6/lqNbrN67rc0b//7BtM3WXOdz86kLtxwzIEy+ASPUlVUmFAbXmapBDe5TRWLKHNIj9UIymZPrOTN3IjduvxN1AUxGAIFcvKlSmGZHRXPg6uN5hSrPGlWQCESBanN7RXSa/m4Wt2+L93YS0G0mH9OAR2j12FF2IVruXNIllWXde+77Cpg0ubS7k53GPO1pRXanDb/M+BcVEO954+DvLQCGHgG0ZxSl7Qo2lqFlRmNE+QWXuM+s4NqWLOw54Eioe2RGCgYHgchEP/zUICNrGfh/pBw3GQZENw5Icwh8Wne+WpvE6fO2oxrZHayXL+UZqfI+r
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:05:05.9837 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d4f7e26-3af2-479a-a93a-08df548c9f9f
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001E9.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR12MB803185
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
index 70d2eea21817..45b3b323cc62 100644
--- a/drivers/gpu/nova-core/mm/vram.rs
+++ b/drivers/gpu/nova-core/mm/vram.rs
@@ -19,6 +19,21 @@
 
 use super::PAGE_SIZE;
 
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
@@ -79,4 +94,45 @@ pub(crate) fn new(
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
+pub(crate) struct VramRegion<'a> {
+    backing: &'a VramBlock,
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
+        self.range.end - self.range.start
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
