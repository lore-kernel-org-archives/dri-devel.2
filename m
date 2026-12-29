Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB4B3606A682
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 13:58:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OL0Cb2Yu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 12A5810F608;
	Tue, 29 Dec 2026 13:58:36 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013033.outbound.protection.outlook.com
 [40.107.201.33])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D9F4B10F608
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 13:58:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ginPNrFgzYzLLu5jHzUtQRBWlnnKbN20RrwrZ3kjJZyMbgP4PFs3mjquCLbSQv+HFydKjkih0+A6Gw++8X6jGno2tcEKTBdRJvoGC6Lifg+pulJiN5TPJQ+kEsnQHr5dRdoN+/NqLtsNyGO99r45Gu7vYnBazxU+zMBFkn8h7wshApXjkagqN2t9P3FfL8BDcsVwvxKKhHVQObWwPdwfEDUVm8sE2YcMWFvIcq9YGrZhuKXy7lNWoQb9ADTKa2hTEzCg0CsNJGqIunxqtHIPchvCrT72aTq3dtEltnQp5CbtrjHjeFOfG/dmm4gbl+npvRIPIhGgXA5va2WzXIkhqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TptSBlcCRHxnLJG7P0vN8W5soyfiDHVgqmFUh55FPIE=;
 b=E8quQ5m6pyZpizz49t1BgkfkiVTSPOsGSy48JfyOaZSjtx3osIKNON9kpOOVRRMgcC3dijs0jU/aUgcvWQiD9fN++h5XYW8XC03tulsDrcyjQNs0GTfxQemEI/N5t59y/HHM5WAwQHs+gdDcexFn6zNYFj5ma9By/4I7lG0Y1EpP1Wj3rQIEtVe4rfJM07S7HhJBB1HampuweaoUI8ZnBQFs3bouI+7q+S1sgZgwtPqKS6HfN3iQ8XkqBN7gL+tVNLkdAJcfZtpd1vS7JYC3YiuQMopuu0h/LMOZaQHdXmVgfFUGOl7A9yMCvseeJnMhVeoBpN5/3/FxXZqCdBLKAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TptSBlcCRHxnLJG7P0vN8W5soyfiDHVgqmFUh55FPIE=;
 b=OL0Cb2Yu+Sy7VM0TPNmHfmTiWXbOWi+k3d2uHC2LouD+0nY7h5rCPGngr+Yz1zGDZfZh/Mlbaz1SCoTTE/bgJX81c5TLx9UtYoA4cMj9j3yMe6MbzoIDBVYwB0vwRbzLTkCHQesVUxP/YDv3xG9Rwe9GSVEbnj6RudKkUQisXtth8nutibkoz05XKGEIAeUtz4YVHQvS5m3B6h/pBIDrkGYAS7JOr1OXnuG8gtMuC6XoQApjWeMNpSxyEkKMt0AA+h1nvvG2VUuzkunlOwLGyNKQa4jLm7oliLpoFUSDQeclveDbMX6ED7letoVnqMz/4xqse0dzxyqXSgWiD/DYdQ==
Received: from CH3P220CA0050.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:13b::27)
 by IA1PR12MB6578.namprd12.prod.outlook.com (2603:10b6:208:3a2::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 13:56:15 +0000
Received: from BN5PEPF0004698A.namprd02.prod.outlook.com
 (2603:10b6:610:13b:cafe::d) by CH3P220CA0050.outlook.office365.com
 (2603:10b6:610:13b::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Tue, 29
 Dec 2026 13:56:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN5PEPF0004698A.mail.protection.outlook.com (10.167.245.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 13:56:15 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 05:55:58 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 05:55:43 -0800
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
Subject: [PATCH v9 04/29] gpu: nova-core: mm: replace BarUserAccess accessors
 with typed MMIO view
Date: Tue, 29 Dec 2026 19:23:57 +0530
Message-ID: <a168aec2c060517c6585763c24567c650eb1a318.1798550026.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN5PEPF0004698A:EE_|IA1PR12MB6578:EE_
X-MS-Office365-Filtering-Correlation-Id: 219a169b-8770-47ca-8446-08df65b38141
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|261223233116899003|23010399003|1800799024|82310400026|7416014|376014|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: jrqcM92rQCaHPYVx4etg2BP10Tux1IqMXlOxKsbON0Qcb4IffWhGRbS8Id3qMdQGvoq6wOEjVwueD0XL4wL7+5tPvD2hG5RuUfpZgeKHp4cbtPmnvwofHr+KF0EccSArx4ApEKxS0bEA3Vw9qrtFuZlnqiOQT1f1bRzEyprnYAkZpDR5W1sUhL5ZpXW0ZXxt4KODr5ghharooOo3Ni57CbJynGaUpBoQj2mUpMYes+7eqaoYolvaDOpmSPGyp1yH56zfOaqosglOsHl/bW3OQhuQ83vgJvUoHAE2oYdCWXRsPiCt0WbWuAQycKC7xNHm8OPjh0qKnKUbVACH61D7nknanfy4ulJxUu4szT3Y/LGlVq9N4EapCPqk2IsVCB8ODpDqxXxBUufyEKlCewILbAShVPwt/oRPT4uK8QID3eX4wFxNK2Qti2GQGI0IVeSaB5XtkEIPVdrCFH/Bxra/JDZ/P0TrDnfBrc5mcAC1v+ukpOsxut5eIhiRwFfiNUNH6TdapLYJ8MR26Ca8/Bg4rXeyY4X7Pref1aMkpAIqb23/jEaxy3cIB+Fvi86bsBaAJOtMjQIG7BOjXddQV2YxvFDYTvbv45FG8N5iwT4eU2l7zCc8FTo6LnqwqlTRO+Y7Y2PLhnnALZS56zdUiy4uJ7iW8izUiY8ZpSEl8egZG7ODfQIFK5dKISvBMnSeTPUR4axIL/atlIYE9TbE8GTSpw==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(36860700016)(261223233116899003)(23010399003)(1800799024)(82310400026)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ILg16zTbXMOQtoOVyQY+c8zUsDsBkZ4JrJRp+wwm+AJ9xCkyHU3PUF9fNb/3VEGRSU7ol/7va6fWp9fo04mELtd75KBkSA0xX5bpY7UxvTxWB/NzVJQxMcXLj17R0+4W8wsOMsJrvlDmldKDW+wwgtU/PX0xrocg5STal+c70TGvTMPwwK63kc0LDh3+4LpnysADPiyZydDAUL/XtMOGd+lBsomewZANo4dq3DrI7FKurYFyHIBPJybkU6rpeNy8huxJWBPqQtE8EBcngyqpJMjqPegz90ZVt52rpRshv2HQvN8lBzGu6nwDHDiyGRjJBUrTTPrY2hLUxrxYZm03i8TdvjerLk5puMy5KhmedL5GVb9kZNBfg5hZ9F47hi7LQf6je5kJ9vigoinKw+gZ5HKF3W4Nxq4uhzvLZOFzmae2OW3DsjYTpDNNGQZrHiOl
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 13:56:15.0634 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 219a169b-8770-47ca-8446-08df65b38141
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BN5PEPF0004698A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6578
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
