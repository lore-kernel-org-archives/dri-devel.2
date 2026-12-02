Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E0A606A688
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:34:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ubtBCzKh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E860110FF19;
	Wed,  2 Dec 2026 08:34:39 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011038.outbound.protection.outlook.com [52.101.57.38])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3CB8E10FF16
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 08:34:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j2Lq/lAhPHUKrW8ROUw4VLwShmLrxi92+BXiJMgvqobOoL7b1BEZDE17Kmjkg5e6wTqhIc8sZXqJn8BWKwlE2kF3SSuQcLUI4ghMw7WPm9EWZnAkNirqdOURPtwcaCDcSJE/K2KnIDCI4AKApP2JYcVVECph2UU9ON0/xDeFsRCaoR0u1qKsrP6o2R3ogOdxNTooAVVYZS8hj4rSH7utDHyiFNEJ3tMxNuAUet3NW0g1S5QebTVwGpUJe50woKFwWMQoviMGXQ0j3J4VWBidYaCF8E8wVJ8UqVWNt0GrtX/jWAklYcu9C3Z/yr0pCtPcq9fxJH+6WwI/FFOz/1mgWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aSf7e3qakYJOlxSon3QNi+wnY471Fm8MJe/gyw544EY=;
 b=e7UEzSilhgJ0iHOv0/KCmrDOZKwD+aGGNl2oxkGk36+G5FfqKMvoFiQ54HU0TlKFQGf3gUH6dhaWu35fwYsutnDMCdDno+MVBtCjMqfLap6Lqr0DIFDFtVFFKACQi8Jt8Odb6GcP3C/Z2sCLD/tJ5zBPmUZgTr/kIpJv3UILtH/WUg7u+TzzfVrqlitSlvEzAaBJh3mtFCBanNYYt98rDkYkEc7RnBXlZ3dymbWzzJtw7XFUlrVpE5va3cqPHBVOtZCZaXONQXOu5rfIrhQFhmHDJ+om1Fvbks+/+46cv2ty0a2MMgnLPg4lQTQVNISVdDG88EArQCBu6L/i2U2yrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aSf7e3qakYJOlxSon3QNi+wnY471Fm8MJe/gyw544EY=;
 b=ubtBCzKhwh0/s2vq6HlL+2BMBPkbDc4xCkx+71ZrDdbKeD6KM2TqzC0WwrDagGZAQuLGGPLLg6nlwNbbORnSjikpTy39Mw1ky9IJKPpzk/xUJC6a0znMe1xBdDz1FafhuL17JI1iZ/cK/8xO/SEq5BMdb4+fSt2tulB9LZN+h0dtVNsdhSPmmdJQJVHjXBmyqc6zBOMfSpkWn7zfPNSW8gcnLuQwgmhoa3B9Cg/ftxYGIIFJlMFedOLAPk5Ihjf6pPtE4mqn+yDQ64yolaa/2IpxbYRXTj62Z3XOFxvfuk5FF30fWaAyb73mmNkhsvkhkHMrVdIqDYX5h8Wib2mLRg==
Received: from BN3PR12CA0023.namprd12.prod.outlook.com (2603:10b6:408:2af::24)
 by IA0PR12MB8227.namprd12.prod.outlook.com (2603:10b6:208:406::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 08:34:26 +0000
Received: from LV8PEPF0000005D.namprd02.prod.outlook.com
 (2603:10b6:408:2af:cafe::4a) by BN3PR12CA0023.outlook.office365.com
 (2603:10b6:408:2af::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 08:34:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 LV8PEPF0000005D.mail.protection.outlook.com (10.167.245.134) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 08:34:25 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 00:34:08 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 00:33:54 -0800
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
Subject: [PATCH v6 08/34] gpu: nova-core: mm: replace BarUserAccess accessors
 with typed MMIO view
Date: Wed, 2 Dec 2026 13:58:32 +0530
Message-ID: <33baa43565934c25971d4c39f4961c8ad831d82f.1796191007.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005D:EE_|IA0PR12MB8227:EE_
X-MS-Office365-Filtering-Correlation-Id: 11ee3a36-0a3c-4a53-57fb-08df504f12a3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|261021123027099003|261022105027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: DMJ/WV1M7en4oi7zW6kqnhGY48LRj9CCuiB346V9uE4Tf7BEUBy6QH0ylta4rDtd+/TVVbe/LdJXuggToItU7YYsOTGrFqz4gYhj0aMj9YAfKsNLyDnbiWVScySTzTiXWQ/gNMXX0IZMZMxiWPJHAck2ckLsxvxNbscjACBHs4JOXJ2jdJd1lM+aRkmncZxQ+I5NqLdk9WPOcUAw84Shu0YhiDAnczrjFUDH4OIXvD37aLwYjjOT3my3YFOh2T6q5mLD6hyF2OU8zctnp4upNWuSfWGSXcq+wwJjN8m8dnON+J1jEhoZA6uFBHCzKKqoekr+xQUktNmThnTJq39IKDedFpXrvR3Y0NSu8F3fY9QaZA+SXFTtf/BtpL8P/+0aWzj+TKyErQyH2tWnKwx08bV7b2zE+qaZhir/XinjIyUzuoQVnAUahc8Q1S33KBA7uKDaOGiy0THtlwr+OyaYrLHovxDXeVnkGAa3Ak7H3ZHFYQqEuaV8c+9rK4/uUSA7f4Dyxir8BBVcn5PUNeq0ZTPdGW/l0g2mbClg7oc3N9wjOT9uksdTeNnoFXatce+SMuLEW129RnUi5ORzFV29gf5wZXwcfQvBdNSLISn4h+iJIObLztPF0Fb0X7VCXcxQT+vZD+tBuDKmcVYeuZc/1AtTvg4tlqpAmKSnHfUNsYOkGf3UYE4qXajgMM4NHkuqwlRIObxQC1K4RAwB0aev+A==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(7416014)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261021123027099003)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: fQb8cCqUWVx9xy7bT6xa8Aiicx6pgg8vlAH9UQx9Bm4KkvUaJwkYLn6/sSC2nrbS176OvE/MPM/qWHn0Bz9ZPIAdA/sNOrjWQWSPeZiuWiTqcK/2OMwMWkB38cr8bEs2sOwFxOHkka7lXY+okSiP71CUX6EXxffrbA1dwL5HQhDFYhvu1CYRABXBeLowF8ZoSesQ1OEGMCVkR4MRrIv1+UpfAtCaUAHIICmK3h90ePoe8iOFNrO0/Y8agvNdOf+gWWA2XhvWEovK23ghi3fcVNt+7oHaQ9JdMaKsOPkknvZDES27RFduxMGZAEdCn4x14fFNp3zRBsfSgF9YNcPUqILfN4kvrx1YKIWBgFBlah4CxxW1J57YlOHlPly6hb+kOZgpAJcmKXvIjnjYRQIAQJIHYsdxvtuHQLWmwTuBBrlwSnACwJ72n0p8xngE/oV+
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:34:25.3868 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 11ee3a36-0a3c-4a53-57fb-08df504f12a3
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF0000005D.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8227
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
 drivers/gpu/nova-core/mm/bar_user.rs | 58 ++++++++++++----------------
 1 file changed, 25 insertions(+), 33 deletions(-)

diff --git a/drivers/gpu/nova-core/mm/bar_user.rs b/drivers/gpu/nova-core/mm/bar_user.rs
index 2e8bd2a8ed91..f82372ccab6e 100644
--- a/drivers/gpu/nova-core/mm/bar_user.rs
+++ b/drivers/gpu/nova-core/mm/bar_user.rs
@@ -4,7 +4,11 @@
 //! for GPU work submission, and applications to access GPU buffers via mmap().
 
 use kernel::{
-    io::Io,
+    io::{
+        io_project,
+        register::OffsetLoc,
+        Mmio, //
+    },
     new_mutex,
     prelude::*,
     sync::Mutex, //
@@ -125,41 +129,28 @@ pub(crate) fn num_pages(&self) -> usize {
         self.mapped().num_pages
     }
 
-    /// Translate an offset within this mapping to a BAR1 aperture offset.
-    fn bar_offset(&self, offset: usize) -> Result<usize> {
-        if offset >= self.size() {
+    /// Returns a typed MMIO view of a `T` located at `offset` within this mapping.
+    ///
+    /// Returns an error if the mapping has been torn down, if a `T` at `offset` does not fit
+    /// within the mapping, or if `offset` is not properly aligned for `T`.
+    pub(crate) fn view<T>(&self, offset: usize) -> Result<Mmio<'_, T>> {
+        let mapped = self.mapped.as_ref().ok_or(ENODEV)?;
+
+        // The I/O layer only knows about the bounds of BAR1, not the ones of this mapping.
+        let end = offset.checked_add(size_of::<T>()).ok_or(EOVERFLOW)?;
+        if end > mapped.num_pages * PAGE_SIZE {
             return Err(EINVAL);
         }
 
-        let base_vfn: usize = self.mapped().vfn_start.raw().into_safe_cast();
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
+        let base_vfn: usize = mapped.vfn_start.raw().into_safe_cast();
+        let bar_offset = base_vfn
+            .checked_mul(PAGE_SIZE)
+            .and_then(|base| base.checked_add(offset))
+            .ok_or(EOVERFLOW)?;
 
-    /// Write a 64-bit value at the given offset.
-    pub(crate) fn try_write64(&self, value: u64, offset: usize) -> Result {
-        let off = self.bar_offset(offset)?;
-        self.bar_user.bar1.try_write64(value, off)
+        // This also checks that the `T` is within BAR1 and properly aligned.
+        Ok(io_project!(self.bar_user.bar1, try: OffsetLoc::new(bar_offset)))
     }
 }
 
@@ -193,6 +184,7 @@ pub(crate) fn run_self_test(
             GpuBuddyAllocFlags,
             GpuBuddyAllocMode, //
         },
+        io::Io,
         ptr::Alignment,
         sizes::{
             SizeConstants,
@@ -397,7 +389,7 @@ pub(crate) fn run_self_test(
         .view()
         .write_val(PATTERN_BAR1);
 
-    let readback = access.try_read32(0)?;
+    let readback = access.view::<u32>(0)?.read_val();
     let test4_passed = if readback == PATTERN_BAR1 {
         true
     } else {
