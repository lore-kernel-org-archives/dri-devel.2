Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 580D2606A333
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EzJ4LeNN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF77610F55B;
	Mon,  7 Dec 2026 18:04:22 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013052.outbound.protection.outlook.com
 [40.93.201.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 24CF110F55B
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:04:16 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N0YSPhsep4vBPdhUNq+moivTMxPVwuCXWcq43o0KPF5hcDLuc7F7XZzIynOEdxi56ASHo85/6Edry/EbTwO2QRbrJ3Aztn75DQev3rxEG+N9RHZkviP0ikUXHFOOR9JfE6PHXNaS7k1diVnfLdrKxOeRs4yG05lYKVJDUKAxW5D9ullYPMuZ/7Z0giAMi7e+Cm4nujliRS+ASNwgT1CGU0HwUzdDP7J7wtSg6OYvBJ4V6oXPnAxGohW2DuVOJ1id3kXp47yIVJrz1prT8Jx1RcLWef7JijNxU5BBw3KZYJttyvJ61AjEpjW81QLK3SZEKaldfOrJRcQ2mznLN8YdjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aSf7e3qakYJOlxSon3QNi+wnY471Fm8MJe/gyw544EY=;
 b=tCZHAOq1z6NtN6frL5RjfVk2D434EaQsL/+6sWp9wCWsBao76H2CWTOfGcxxGZl3y+e4uPp6GXA9eXAkjiamB/u84VbwN2yumFfeGqYzRyPRIrRWhUZCfLgBD3Q209+7jKxBGA8gOQtDw+eRCwk1pjvxNy6zR64RpJbOtSao2KqvHtcP7GkcEGq12DKosJBS3zAa1o76ef+yVPIIvi9bdEAJuAx46Sk8eQAIqOu5eu/SzYVQAvOOleyj+ljvh4TDKIzVc78xS/PDvHtgF6TN7JFR+ILXLedErluVcpgJO37ZyNDObXBrZMmDEe2WC7bLBKTb2i0aPsLsJcUISTRWHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aSf7e3qakYJOlxSon3QNi+wnY471Fm8MJe/gyw544EY=;
 b=EzJ4LeNN2Nt02PaFMOX6gPprbtfgwZTZuTTqDOU9SVXWMng6cbbOLJAej/ReGmHTDaLZUPZcB0GYxdOPFneablbX15n3JoQmvQxFB5l/Wrq9cUnRY6G/hJECSBwoiD4A+s7lPV+1Gn2CM2CSajekXq2m+sdQxmsWf9dT6j+Wnm8mVoXOZZZI7kLl4haavIMNPzRDy8wkmv1v59pb5bNFD9Zv5XnqjD0IygeY3EhlbauOMaG+Cih7pY1e7gm0tcWCgzEsEotVzuH+AduhEhIf8Mp9TY0+pLYWBoKL6hDjNaKgpOy4975hRT2eDpfnwK4MDU/4S4jNW1WUnOJkM+OA5Q==
Received: from PH7P222CA0023.NAMP222.PROD.OUTLOOK.COM (2603:10b6:510:33a::30)
 by SJ2PR12MB8135.namprd12.prod.outlook.com (2603:10b6:a03:4f3::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 18:04:08 +0000
Received: from SJ5PEPF000001E9.namprd05.prod.outlook.com
 (2603:10b6:510:33a:cafe::4) by PH7P222CA0023.outlook.office365.com
 (2603:10b6:510:33a::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 18:04:08 +0000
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
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 18:04:08 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:03:39 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:03:25 -0800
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
Subject: [PATCH v7 08/34] gpu: nova-core: mm: replace BarUserAccess accessors
 with typed MMIO view
Date: Mon, 7 Dec 2026 23:30:47 +0530
Message-ID: <d66142f9490422fdb22b6fe76ea946d930bf924c.1796642647.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001E9:EE_|SJ2PR12MB8135:EE_
X-MS-Office365-Filtering-Correlation-Id: 511a7743-8dd8-48de-4177-08df548c7d3b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|36860700016|7416014|82310400026|22082099003|18002099003|6133799003|56012099006|11063799006|10067099003|261009223027099003|261102123227099003|261028144727099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: gpiA4GgKojspbRPkEaRKMU/4enAyGn2E5yiPn8SlihGcYsPQ58WXYijGgrRslCZZW2ButYgEFvED0rpm5Yor7p1mGtN9D8HeJhXkuezLDvEGmPhalRIo5CB/2CDW9DSlnLbb7DktsXaPld/1boIQvMfKHlXfW85BSjjyVpNIPrfKS6xB/zao6kStTNYTh8pxt57lj/uHnqZPI6jeZi9fOGri8oDxm/+v8I+G+JyRk/VH7az1LNKg64WLFp9z6ComJ+bmL0fBgb66kG3whL1wEBflAnZrDMAfX0wzp3OLQH+LiF1fux/nD9GufzolBd2coF+Hquf8I1PfpLkB8erkNhvCEMmRdm+QNEmyWLe8s+gfiVtxZ/EViQ+mNLD+NBVLD5Jb3l6qmDc9keLxvudvLEdQz/P6ylQZ23m+ol8rdNqwVwNQhqf2ZAYoC/zbnrLSt4ZC+/TRVIZbD6bR+L370UvIkr9yjq6jC8utlMm9Vl1F6Ni1FacUTkOT9dHgcaGBOx8lX2QrEYIHLoGYFJJ7m20nS3WZS9j4jga8bLgjx6CLl1yr8S1rF1QssifzV2Msk1Bhcm9ngihMr0CkjB3uH1zyPnoz4j73KGI7hrnaVWRdPQj3Wkid300M2276gQbbNXWwO3zWsqToTfsTqrLYjDAI43Eg5V0CF+Gej4tsdN8KlaAzqWcYyLqTil3lKgaN1i1o+SCTMcJkGiyNwFlmcA==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(36860700016)(7416014)(82310400026)(22082099003)(18002099003)(6133799003)(56012099006)(11063799006)(10067099003)(261009223027099003)(261102123227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: QObEy9gyi1Er1LJCNDzNdAGfVtwysC5I2rVfy+CYNJrMt/wSrB7Q+3/DYARu5gAe3uhp2+xpLdH3kX7/jAoJTKpFD1XHGteaDHIQaN7L4rQEapnepWUQ4E74eNCQ7rIhMGZiMvjkjaXQlTnIb+vsA730EzguAXd/FrMhBqw69Xpq2S3ydH5l/SC0WZ28wtJ33AxeYPMO92Jx6iem+lymCBRPMXEwkkeSwulGzl19KynNOR6yo/RVXsRdeeMF8a8XaHT15s6nbCNmi0rvhEFzJPNpLity349cXpN5FjiHgY+64yTEsxGn5/yONQDHaeud7SbVJ3Oj6S7rDNLl7tm14Zn+oHwqPUyfFvHY+Pkyh96fWKtgu8RLPxjTboDCMizbhM1OgD2VEFDMSsmlrEiFW+69rKjzTZ9yijFlXAiDEB2x+JuH/wT6NQgkGu3VvzMi
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:04:08.2766 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 511a7743-8dd8-48de-4177-08df548c7d3b
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001E9.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8135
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
