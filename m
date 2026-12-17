Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7EFF60A5BC4
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:48:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DeJo1nxW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 333CC10F04D;
	Thu, 17 Dec 2026 18:48:38 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012035.outbound.protection.outlook.com
 [40.107.200.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 254A110F04D
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:48:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N35gNEAD5XEq3cl+qD9LKdsKHA4u7hE4VsVZrRmyJ/jyCnMBTqo1KMWPn8wI6DjdRiC8ODQvpPAabUvu8lLAAhioMxS7KX0MYWxz91D+XmxJQcT2BFUiQPGMDhUbe3eiMcB6fQAtT4DzPDBb3OLKBHkZIAsm/Ug5gc8L3UAAezCRyrKKdXrfo9iql0myrjaj6k6pXUazAWiplv884LCnfVsH7hlPY9lqhbpwqYXSb00hgwPvIGujJLpBeOr4Mltfk+XtRUuOGtpQ2f/18MlHS/rlXVYzLz/IN8PgYNAXZ4prPJ6cooeXYRYZRN7CkPShjT99wbxVTXSzXUSl/lCYGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b8uYYC0OTzBgHemhBIBE9IWBvFFHYoewH+un96JOkjk=;
 b=gmvEHkE9Pj13W/McLisPBH6qpuRZ/MbPxB9r2Ux2zedGo2Q+r2q8JK1PJJ7HpUa2+NG5WCnGjECQzfmZ31X6IxPY9glkAyuPZCTfjzQBFfoa1PYEYtX/oCaNxrebuFvsU0jziJJu933XEHI8JNJJya6W8BAPlVuhQNbvDagpUynyFx4cMQQ0Mn3gGwanGjiD/uZlOn3NPi+u8OEu94EYzITXD87bMSZtXl9UzpwMl8EJ7WTksSXjwKSJUhZIXJdqZmHCTEM6G0QX0fW4SkNNaGYGHxfUDmZWMXKEB47rPLvpUdc9q3q4gcBN5wXexPppsdDwg6rC84hdHpMwWWF7oA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b8uYYC0OTzBgHemhBIBE9IWBvFFHYoewH+un96JOkjk=;
 b=DeJo1nxWqeGu625ZgP5k4m1Z9H6RH9O2D09DGt5GymA8F89nF1UkeL230pXZlTvARhvyQzNRsKyyZ99QG3uJu9zceZPU2o1L09OTM/j6AQgW9QbBjMuFw9+qSKSncnzq42qDYnqRofMACofn+cKFsCBWXNhysg7iPF0djfX1kczjftsIhbj1qjwvChe2nzYhh68nBbgSkUpd4OEn2OCGVMjYC2LrS6GzFnGoZzFoetbPykL+TBKC9EQsQdUIWOkpVQ64ZJv1o9JRJAeaMgzUhLC0QT6GKWbPPkHS8Wj8i3bu20yxx0PFZ9Cm9xmvkCo282yZTOEIm6E4RIZBxxQO4Q==
Received: from MW4P220CA0025.NAMP220.PROD.OUTLOOK.COM (2603:10b6:303:115::30)
 by SA1PR12MB8095.namprd12.prod.outlook.com (2603:10b6:806:33f::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 18:48:24 +0000
Received: from SJ1PEPF000037BA.namprd05.prod.outlook.com
 (2603:10b6:303:115:cafe::b) by MW4P220CA0025.outlook.office365.com
 (2603:10b6:303:115::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 18:48:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 SJ1PEPF000037BA.mail.protection.outlook.com (10.167.244.199) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 18:48:22 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 10:47:58 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 10:47:44 -0800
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
Subject: [PATCH v8 10/32] gpu: nova-core: mm: add VramRegion
Date: Fri, 18 Dec 2026 00:14:18 +0530
Message-ID: <8328bfe5b3f4e485f9366cb95cc66c58ffae7df0.1797530386.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037BA:EE_|SA1PR12MB8095:EE_
X-MS-Office365-Filtering-Correlation-Id: ef049ab4-7895-480d-b943-08df5c6e5397
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|82310400026|23010399003|36860700016|7416014|376014|18002099003|22082099003|10067099003|261026140227099003|261021121427099003|261026121527099003|261022105027099003|261021135927099003|261028144727099003|261102123227099003|11063799006|56012099006|261009223027099003;
X-Microsoft-Antispam-Message-Info: Gp13AJoHjdyhnWdZbbAgaICPSWaDIiwCzZDJCxcuIk8N5eqzctNGdFzSI5xB7GBoKziileYxURF/4hRiz/y4dVK779Nm72my9altNW0LyoEJDlE1UlEX+VNZiCg1sfE3JOkp6agGT/CECjfPj+XW2Gpjfwx3D7Z+oAMT1FMAMliWAZKk7ARegFnKx87JKyIUIJ998UJGn+OpPL2w3npUaC+lQzOBLjTzxwPyqGZJKHNCHI8kFVnuT40I76vyuBYK9CZauj9RhEXq2xRRPXHw6zhN1PxPtFjkj4Pob4rdR6LO6AwlZDsP+HBCUxViQGNrc5iyR7uB/mN4QcyC+uMM8E77FgX0/HXN6vLDQgKVfMpU3xYcxOvik+8P23K7pfSMOXMvP7TMYr9MjgeRru7BlbuBSeOtG8GxXrwLZBciqRZYbZ/B19OKoaWykE2V6CZupl0LwEsZqVL8DGF1bjbmPd3zlpOP/9fcZRU01HGgYltNZWasV0BSlPzm7q3K7PsZlBsFtHZHkpF93DRWoMbrOX8OsSGjauofxgrxyYM91Er+MXW2LTR6bOOEz2PkA7u72uDoxm42sYUiIXOPbv2Vmfi3t/XhrPMx9+khvQR/YYyWaheTBh25pRuS/r0VuuQTIkWfAiRE/BRyHO+Gs2PzJVPZonw7UQUIj5YJ4L1Py94cEywyC6Ngd71Rm1fFLdO5OVU+/Jfji2DEAylsvtZg/Q==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(1800799024)(82310400026)(23010399003)(36860700016)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261026140227099003)(261021121427099003)(261026121527099003)(261022105027099003)(261021135927099003)(261028144727099003)(261102123227099003)(11063799006)(56012099006)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: o7WNsDplyCmr5R5rkWzaH707COnN7rRReFMySFQnYXCa+UYI7edWg8G4HD9cbX+VQAo7qQNfRJ0yx2Q4DkNJPeHRNQl2qvm56G+Qt6FHda/+1SEibiaBOngBnwIYLjt+uWSgT2EFC3X9f625MT0QZ2X5rvGLi8GWu/dIQGubO9Be7+NT/14ajYGU8OVOsFFKsYxwVkw06i8jQBO2quVHByuMqKsXQCg7Wvp/RrF2+3dWLbULNAXCwSLflsE6LVM8AL+hj/9xlf3fXC9WxRaPNJwAYvvTSxzZOCyZrJMBgfw57a+RpYz7gEEFoGEFYB+n0+eUJCfuVEfQVnXHY1gvqlVahzGHGIbi9G+ThVJT2YJra5GNvtCmdxFz6QA0IO6ls/0Ytmw8gMyTHKF9o3XcNbm8gtQ/4gtWzOwtKhn82KkyLX3aLiwn6LbQliJ75wYk
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:48:22.8196 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ef049ab4-7895-480d-b943-08df5c6e5397
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037BA.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8095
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
index 948ef0c2cfcd..7148ecef40dc 100644
--- a/drivers/gpu/nova-core/mm/vram.rs
+++ b/drivers/gpu/nova-core/mm/vram.rs
@@ -21,6 +21,21 @@
 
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
@@ -81,4 +96,45 @@ pub(crate) fn new(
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
