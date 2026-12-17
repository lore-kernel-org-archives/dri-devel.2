Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0422B606A69D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:48:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=a08HDaHk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A9FD10F041;
	Thu, 17 Dec 2026 18:48:02 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012035.outbound.protection.outlook.com [52.101.43.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3782810F041
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:47:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rOo/cI4DJlqdvKYpgpW0iyJR42zPK9F2c6NPKmL7R64ODA7ItVbsB+a/3E3uwutmPwg5XEiAI32maK3+6hlWNinmiAhgsBWKiM2eMo2ZzfzMZWs0Vf9OYCcokA/ha7W9nsDSt4loEMEGUq2MkrBnhJZQZDs7R/7jX3v4BT+UxSYEvQXIHVlcS1wUaT6LA6dhSoXY0Qu9eNp/Gue5IDzKxD4U8JvqhKQUJhOjDHb1WbM0GfcgvfF4ALVXEqg+uLvaHNGSv5EDlnAfZs9nEi1D6O8q7/+uGHt5lrRYSy4JhMy5Hb8Z7wI/mKfmqJMaB+uIX95YQX8L7hCC/Hi+glz//w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TptSBlcCRHxnLJG7P0vN8W5soyfiDHVgqmFUh55FPIE=;
 b=JHdnz128BEFqcSCyrtw1AmhdLofXwxqi5mdDnWlPM9vO22xVGQaE+ZGJyEP+7kS7fD5NUSBsdfkA7n5tmcwovJ4AkzHbWMkuF6p8rynWi2Ctd2EUqKwB0Tbr3QLKhCFRdoCHW9x0/g2Es6aO5B/7u4XKCi7bdbpzIohjg69rVMfWZrRF8nfhA/fuGYgIiIASGBJExGWbIWX1LNd/MuMKitJJbTr6jxB1wJNp+KBf51t4O7z/kq+UETtEy0MF/cs0qbNd5Xb3aUAKaFiDErcMiUgn7gEHLbh4d2+g8SjuvM/+Idu4aJdPlXqXtqAIoBZ7mpPyxm1OHLiuZJ8Tbv6b2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TptSBlcCRHxnLJG7P0vN8W5soyfiDHVgqmFUh55FPIE=;
 b=a08HDaHkX42CKCerwMDNvyd5xuBratE2kLJKD8rOZwVoGjn0seVZ66iaBGvuaNe6RmOHJHxJC3qKLjkFtJCiKxeBIH2Xn9D1eDB/lNukpldmOqwhhZ5YbvapeXf1RxZLJAF+xAPDxlc4lTc1wYWK/f1qGcSAh7u8m3qCpxsgyLD8rsAMRxGupf/jXd1dZ+fLP0FtsvoHZF+F3Mn5+NjtUklA4pXV57Gr2S92SX4nmjraO9R1DxwXPC953vU+6RlwWlUC3nOBng1FS4N3SZysiPPdsDG5Z0/oRzyWT7yq++exZYANutxlrxqPfmI2nn5GS2fUZWImTLkCky2ArxbZww==
Received: from BY3PR05CA0054.namprd05.prod.outlook.com (2603:10b6:a03:39b::29)
 by PH0PR12MB8029.namprd12.prod.outlook.com (2603:10b6:510:26c::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 18:47:46 +0000
Received: from SJ1PEPF000037B4.namprd05.prod.outlook.com
 (2603:10b6:a03:39b:cafe::56) by BY3PR05CA0054.outlook.office365.com
 (2603:10b6:a03:39b::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Thu, 17
 Dec 2026 18:47:46 +0000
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
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 18:47:46 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 10:47:15 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 10:47:00 -0800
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
 <peter@colberg.org>, <xinmengs@nvidia.com>, Alexandre Courbot
 <gnurou@gmail.com>
Subject: [PATCH v8 07/32] gpu: nova-core: mm: replace BarUserAccess accessors
 with typed MMIO view
Date: Fri, 18 Dec 2026 00:14:15 +0530
Message-ID: <dd4069486ce27e07735513234a6dee19f2fd4a3c.1797530386.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B4:EE_|PH0PR12MB8029:EE_
X-MS-Office365-Filtering-Correlation-Id: ead9362f-cd4a-420b-4ba2-08df5c6e3daa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|7416014|376014|82310400026|36860700016|1800799024|11063799006|56012099006|6133799003|18002099003|22082099003|261022105027099003|261026140227099003|261021121427099003|261021123027099003|261102123227099003|261028144727099003|261009223027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: XVnBAYlei8XznL1y8ty008ZBc/RE7TDjwFHeIMWLP5j2962KpeNYKVCgCxO/FYOItsK7r0zE9X/GGKBENKN6Wc+A8SKw24lCicyg9qRsB3X8g+gFNOXjcQGLnGqIZ55wLpKPmk9kHtlaLDHHNQuiag/matTI3zdPyXVCCoioFoudf0SvBdaZqP7KbAwb2G4w8upY2JiCUzpvHOq+0MFThfz8dXYcL9Lvlirc1Bd8Py/MkIN119SBLzLNIRHI7pO6cV/ABHTVZ1nYndci/J/nN9csP/GDBMBQZCp0qa8INOAOqt2XupDUv0wGaIOVEllfgUROPaiWefebSA/fGnV21hsE+2Zcx+wzLdpgZuOITSLI0G4zE7dg4PsBI9mOv9b0XL1O8fzZD/tQaudVRmbwyJYiDSply6lhj75vcC6ttM2tMZ9NblWlh9ukZk0cVTdK+rYu2TNPd4V+N7ldC5ghKeNYRC6qUAoyx3yoPenpcNw9FZ3/iJeO/UdnnjX+83GpgoiQcjnIbRsFxYiL9bBZ0Z0GN9ilvM/SHuGIC9Tn3zpnSw0e7pmU4GUIGdItgygVythRPWlUHJUHQAztCbfp9PAEWdQYUxUjFkugFN2qytM1zKPbmvnODwiTpWOKUvPN+lD7p5RVWxJoygzF5YTUvFS8YumQeaVstTZiublC9bZcQbeTPyMI5JtG0GDp24gnzwYcewXTCyCKiFQ61HBpEQ==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(23010399003)(7416014)(376014)(82310400026)(36860700016)(1800799024)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261022105027099003)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(261028144727099003)(261009223027099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: DqXIojHGa76Td1s0icrDQtXTOskezI2U5rpm2usDk7p3Hrk8ye1C9eBrQKgksNbHHgxyCBzvwCMQ2QvEJzCrBho7MaUuLVJPUPkEbvDXPD8F9EOtE/4FgBETTf2x+n/0LpHlcPVfm8Tz/eXcxSfJ4Yu/g9EJy7qxgtzpoYH/lsFiMwHlycdEULmkzzw+wW+7wbUJUCAe/w9QzE0o6ehCTAWtE2Ul6Gf4lFDaaaVy80RTtmxPeC8CT20W5aN0YxR0HXTGlzQKQO5Gqm4CN+1PwP8WLXB3Z7BehKdAIM3KzqTftadsmzhk1ToZjolihNb5OIrVJt3fKGz0Es1Emz4IJSjqOFzGbQk8u/fqD1NTWREXbviHJ0JSuFwr+/seaPe+T4woAmkYmA9XBY60HZAUJcfY16KVP/WGGvhFzY6zOJM9KWfPUev1ZZR6J114Dgd2
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:47:46.0360 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ead9362f-cd4a-420b-4ba2-08df5c6e3daa
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B4.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB8029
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

From: Alexandre Courbot <gnurou@gmail.com>

`BarUserAccess` exposes one fallible accessor per access width, each
translating its offset into BAR1 before doing the access.

Replace them with a single `view()` method returning a `Mmio<T>` of the
requested type at a given offset of the mapping.

This lets callers describe the layout of a mapping with a type instead
of offsets, and to use the regular I/O API.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/mm/bar_user.rs | 65 ++++++++++++++--------------
 1 file changed, 32 insertions(+), 33 deletions(-)

diff --git a/drivers/gpu/nova-core/mm/bar_user.rs b/drivers/gpu/nova-core/mm/bar_user.rs
index ce3b95fb406c..e06a88180321 100644
--- a/drivers/gpu/nova-core/mm/bar_user.rs
+++ b/drivers/gpu/nova-core/mm/bar_user.rs
@@ -4,7 +4,11 @@
 //! for GPU work submission, and applications to access GPU buffers via mmap().
 
 use kernel::{
-    io::Io,
+    io::{
+        io_project,
+        IoLoc,
+        Mmio, //
+    },
     new_mutex,
     num::casts::arch::IntoSafeCastArch,
     prelude::*,
@@ -37,6 +41,15 @@
     }, //
 };
 
+/// Byte offset for a BAR1 projection known at runtime.
+struct RuntimeOffset(usize);
+
+impl<Base: ?Sized, T> IoLoc<Base, T> for RuntimeOffset {
+    fn offset(self) -> usize {
+        self.0
+    }
+}
+
 /// BAR1 user interface for virtual memory mappings.
 ///
 /// Owns the [`Vmm`] for the BAR1 address space.
@@ -131,41 +144,26 @@ pub(crate) fn num_pages(&self) -> usize {
         self.mapped().num_pages
     }
 
-    /// Translate an offset within this mapping to a BAR1 aperture offset.
-    fn bar_offset(&self, offset: usize) -> Result<usize> {
-        if offset >= self.size() {
+    /// Returns a typed MMIO view of a `T` located at `offset` within this mapping.
+    ///
+    /// Returns an error if a `T` at `offset` does not fit within the mapping
+    /// or is not properly aligned.
+    pub(crate) fn view<T>(&self, offset: usize) -> Result<Mmio<'_, T>> {
+        // The I/O layer only knows about the bounds of BAR1, not the ones of this mapping.
+        let end = offset.checked_add(size_of::<T>()).ok_or(EOVERFLOW)?;
+        if end > self.size() {
             return Err(EINVAL);
         }
 
-        let base_vfn: usize = self.mapped().vfn_start.raw().into_safe_cast_arch();
-        let base = base_vfn.checked_mul(PAGE_SIZE).ok_or(EOVERFLOW)?;
-        base.checked_add(offset).ok_or(EOVERFLOW)
-    }
-
-    // Fallible accessors with runtime bounds checking.
-
-    /// Read a 32-bit value at the given offset.
-    pub(crate) fn try_read32(&self, offset: usize) -> Result<u32> {
-        let off = self.bar_offset(offset)?;
-        self.bar_user.bar1.try_read32(off)
-    }
-
-    /// Write a 32-bit value at the given offset.
-    pub(crate) fn try_write32(&self, value: u32, offset: usize) -> Result {
-        let off = self.bar_offset(offset)?;
-        self.bar_user.bar1.try_write32(value, off)
-    }
-
-    /// Read a 64-bit value at the given offset.
-    pub(crate) fn try_read64(&self, offset: usize) -> Result<u64> {
-        let off = self.bar_offset(offset)?;
-        self.bar_user.bar1.try_read64(off)
-    }
+        // Offset of the `T` within BAR1.
+        let base_vfn: usize = self.vfn_start().raw().into_safe_cast_arch();
+        let bar_offset = base_vfn
+            .checked_mul(PAGE_SIZE)
+            .and_then(|base| base.checked_add(offset))
+            .ok_or(EOVERFLOW)?;
 
-    /// Write a 64-bit value at the given offset.
-    pub(crate) fn try_write64(&self, value: u64, offset: usize) -> Result {
-        let off = self.bar_offset(offset)?;
-        self.bar_user.bar1.try_write64(value, off)
+        // This also checks that the `T` is within BAR1 and properly aligned.
+        Ok(io_project!(self.bar_user.bar1, try: RuntimeOffset(bar_offset)))
     }
 }
 
@@ -199,6 +197,7 @@ pub(crate) fn run_self_test(
             GpuBuddyAllocFlags,
             GpuBuddyAllocMode, //
         },
+        io::Io,
         ptr::Alignment,
         sizes::{
             SizeConstants,
@@ -414,7 +413,7 @@ pub(crate) fn run_self_test(
         Ok(())
     })?;
 
-    let readback = access.try_read32(0)?;
+    let readback = access.view::<u32>(0)?.read_val();
     let test4_passed = if readback == PATTERN_BAR1 {
         true
     } else {
