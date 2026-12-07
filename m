Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1038606A33A
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sQaU3vhy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 09A4410F563;
	Mon,  7 Dec 2026 18:05:45 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011059.outbound.protection.outlook.com
 [40.93.194.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1F66C10F566
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:05:39 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KCXH8AzO2rVOph9ry/hT7ITMRqSDNd797Y14R3rLOUTbm4UtT/hZn00rU1ghZ37rE1D5ardul42YeUPoMrYx2oEgd06TKWGitJwxb3WdW0w9NjFKGUIJhakteQ0+7AfUdZRlWG0GconqqZYl34Hi9y1ZQbbpPkb+1ylN/9U7zpWARNNJgrY8pwB5njJpadnsFoK+aCfEyM5ozgJFh8+3anbquyc6Js//QH0bRCzIVofeHp+Xaa43wXJf+62tHsHd2+/TFSXV78eMB+i9fvsHSc5H2j7UJM5rPKQkliNLr5eM8YDJ9dt38p244+0cI3qGsxa24ZwsC41ZgqqTlWROJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iPdvBXPK8MuWjbnop2edx3S4S1kzGqfpvl3KDcohLPc=;
 b=RsOtTC8cYHIz+/OJYt+AZERZu3NXwGC/SFgnydRBXLsH8B+ORVijmTXiP5b0TuocDyE/Wv7i+M1KFz1kWS/9y8+xiNtkMfHWTpZfUDRiAHIvkUVUjHmDoIxzxjo2K/cYu40C52+TUrd1unUuMf7uN1bjO9HeIQ5ecYaK6g9WQFRW41JmOiiDXdRL5hi4Bjfn8Bt4sWRSdiric2d231wBQRmRWJ7JUW/Ezr3RA/h3k0ZlNPTyfYE0fG6nv2BljZfR0jth9OY5C+Lli/OEiWAnbuRbWY4whZDo80FBk9JeLstefgSceRiGovY21cQa4flhSamUmI95VBzxXW48A7EIKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iPdvBXPK8MuWjbnop2edx3S4S1kzGqfpvl3KDcohLPc=;
 b=sQaU3vhy/hMbF858Na/y2gqIVgW0RDdMP0Kc3adTthiaC3S7gLbPvfO9aFhOM3cPk29mM1vBrMUmUGKExcCVsDoxwXZsigSfEeZINu6WbydZ4YOpZ0hMutytVjq2lTDnTcQ/rB3B/KCU/ojjOcdOVv4e2YiURXvijfLAWQoZunJRNSLxSAmxSVwCfoXEBwmNLnjNHmD+SFRtecmOqavD9EQBLdi5wAUjTIrvuB/nhFS89LOpWLI8DIavFf6PS93gdGhUNxq46XNanA+WZ1oRPbU7GwWLs6UYCRcPNBP5Q7wqcWGptmG76wR11qhpRsFA2iEUxJTTTkO+VIx17UK4cA==
Received: from CH5P221CA0010.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1f2::28)
 by SN7PR12MB7953.namprd12.prod.outlook.com (2603:10b6:806:345::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:05:32 +0000
Received: from DS4PEPF000001C2.namprd21.prod.outlook.com
 (2603:10b6:610:1f2:cafe::50) by CH5P221CA0010.outlook.office365.com
 (2603:10b6:610:1f2::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 18:05:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 DS4PEPF000001C2.mail.protection.outlook.com (10.167.23.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.0 via Frontend Transport; Mon, 7 Dec 2026 18:05:31 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:05:01 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:04:48 -0800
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
Subject: [PATCH v7 14/34] gpu: nova-core: mm: add SharedGpuMm
Date: Mon, 7 Dec 2026 23:30:53 +0530
Message-ID: <7163e0b8f8fe10158742f7c217fc3609f5e4b62d.1796642647.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: DS4PEPF000001C2:EE_|SN7PR12MB7953:EE_
X-MS-Office365-Filtering-Correlation-Id: cd036b2b-cb11-4a76-b5d8-08df548caf0b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|7416014|376014|82310400026|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: Yj7ZSff2sDR9wDdnyKqJBde/Mk3mm0uxp78KuBnQMUZMK/A8leaVtEvDXVDD4p49XT4ZP2aHMdukBAl0ERx5e9zYmSFK3+sHmCG3NZMmDzVZBgZo0V7Ik/pUGVVD9Te6KmXw5a5qsFba5fopmw0V3+nkbjQzrW7NWi7LYEFm4YckzTYYMviQDuBhtP1TUF9xc5jt6y9nnt7aJQyPb1MAjJS3KZk9VDUTMK6ML9Y1N9GtnBqSnbp7WsUaKpCoEhHaqrSQH7oIGDn3OY6YRAa+e8zDOB+gDFDZMnttcJqXpAQiYqB1ZeW2o4xEHqUYhnz0+tCMT5o+17dbiQbTxM6mmgtFTrxZuegU4dkx2FQYMkBm4NhwVIH67/B6ffjwyb0qm6M2CaLVE1d//pM2mb/3dtAxTl1OFHIE2bFFUKIyd/T6jAzNmMZbBRTG3Ojr76mXZWEazo5slz/DZS2QX+CH93132f8+2oVrujkMWikJdoGoBqAcGuXBOVsx2c0pjMx1WY/4WQcSHe/tdnraOmLne2iUZxjkxMCsgzaoFBsLGcFoV12cu9pQEB3HOim63VaDf24ZZy3CWO8e0hzqsZ/e4/nGxbXXbFiggARgDOisifQKAG66Ob9idyRIwkL5OjobxyYXUbR+TU5vu90tHckXT86rdhw+y5f6xefY9kRdwBRJX+iuU2j27GlYfVKJJZTaumwRN8UkYodREBTNIVgJUg==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(7416014)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: eZVi7s3lcs94EExRliS/5quUndUXuSXq+vDdmwswi6yLOvbw/xF8gzsKWocHN5HABEPoLDabBGiQZPsbMfnhsqSXphIENgOzAmMP1ZQzGTZpb9w0b3JDud4cQepczqSUBChRtBcPVSt6s4d/NyQAgker5v7kvoLhzb22/yrfnOfOUbmDRf8ZPJ5CT7jszNhoqWkpttmkVS5Set5E+zOV5RFLbUoVcaaRT4s0Hhc+vvqzBeACkOdrHR3ShNzc1jIyNqOBughzm8KqQRL7dehILianH5E87sS7iCsJ4/G+4/5j7K/rEoVYjCFUedF7d0LUuPGQS4NVakXIJ3lnFQ1maAT9Vvkcp/uazq8a3D8V3gh4GM/6/2zJiPHU/yWXRmR+EQq20WNSwmVttJpa/FHlYmreM2pGJnfw90RX+80gaphpG5OE4R5IerSMpCD9AMl9
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:05:31.7873 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cd036b2b-cb11-4a76-b5d8-08df548caf0b
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: DS4PEPF000001C2.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7953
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

From: Alexandre Courbot <acourbot@nvidia.com>

Share the memory manager through `SharedGpuMm`, which hides the mutex's
invariant resource lifetime behind an existential lifetime so that it
and its users remain covariant, like `Cmdq` does.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/mm.rs          | 31 +++++++++++++++++++++++++++-
 drivers/gpu/nova-core/mm/bar_user.rs | 11 +++++-----
 2 files changed, 36 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/nova-core/mm.rs b/drivers/gpu/nova-core/mm.rs
index 7183bdf8bbdf..680f3d9321d9 100644
--- a/drivers/gpu/nova-core/mm.rs
+++ b/drivers/gpu/nova-core/mm.rs
@@ -44,13 +44,15 @@ macro_rules! impl_pfn_bounded {
         GpuBuddy,
         GpuBuddyParams, //
     },
+    new_mutex,
     num::Bounded,
     prelude::*,
     ptr::{
         Alignable,
         Alignment, //
     },
-    sizes::SZ_4K, //
+    sizes::SZ_4K,
+    sync::Mutex, //
 };
 
 use crate::{
@@ -126,6 +128,33 @@ pub(crate) fn tlb(&self) -> &Tlb<'gpu> {
     }
 }
 
+/// A [`GpuMm`] shared between several users, serialized by a mutex.
+#[pin_data]
+pub(crate) struct SharedGpuMm<'gpu>
+where
+    // Hide the mutex's invariant resource lifetime so `SharedGpuMm` remains covariant.
+    exists<'res>: 'gpu,
+{
+    #[pin]
+    #[uses('res: invariant)]
+    inner: Mutex<GpuMm<'res>>,
+}
+
+impl<'gpu> SharedGpuMm<'gpu> {
+    /// Creates a pin-initializer sharing `mm`.
+    #[expect(dead_code)]
+    pub(crate) fn new(mm: GpuMm<'gpu>) -> impl PinInit<Self> + 'gpu {
+        pin_init!(Self {
+            inner <- new_mutex!(mm, "nova-core::gpu-mm"),
+        })
+    }
+
+    /// Runs `f` with the memory manager locked.
+    pub(crate) fn with_locked<R>(&self, f: impl FnOnce(&mut GpuMm<'_>) -> R) -> R {
+        self.with_inner(|inner| f(&mut inner.lock()))
+    }
+}
+
 /// Page size in bytes (4 KiB).
 pub(crate) const PAGE_SIZE: usize = SZ_4K;
 
diff --git a/drivers/gpu/nova-core/mm/bar_user.rs b/drivers/gpu/nova-core/mm/bar_user.rs
index 8f665fb674e1..4b5b8a6bee3a 100644
--- a/drivers/gpu/nova-core/mm/bar_user.rs
+++ b/drivers/gpu/nova-core/mm/bar_user.rs
@@ -27,6 +27,7 @@
         vram::VramRegion,
         GpuMm,
         Pfn,
+        SharedGpuMm,
         Vfn,
         VirtualAddress,
         VramAddress,
@@ -177,7 +178,7 @@ fn drop(&mut self) {
 /// Resources required to access and tear down one BAR1 mapping.
 struct BarMappingResources<'res, 'reg> {
     access: BarUserAccess<'res>,
-    mm: &'res Mutex<GpuMm<'res>>,
+    mm: &'res SharedGpuMm<'res>,
     region: VramRegion<'reg>,
 }
 
@@ -216,7 +217,7 @@ impl<'res, 'reg> BarMapping<'res, 'reg> {
     /// Maps `region`, which must start and end on a page boundary.
     pub(crate) fn new(
         bar_user: &'res BarUser<'res>,
-        mm: &'res Mutex<GpuMm<'res>>,
+        mm: &'res SharedGpuMm<'res>,
         region: VramRegion<'reg>,
         writable: bool,
     ) -> Result<Self> {
@@ -237,7 +238,7 @@ pub(crate) fn new(
             pfns.push(Pfn::from(VramAddress::from_raw(address)), GFP_KERNEL)?;
         }
 
-        let access = bar_user.map(&mut mm.lock(), &pfns, writable)?;
+        let access = mm.with_locked(|mm| bar_user.map(mm, &pfns, writable))?;
 
         Ok(Self {
             inner: ScopeGuard::new_with_data(
@@ -265,14 +266,14 @@ pub(crate) fn view<T>(&self) -> Result<Mmio<'_, T>> {
     /// and prevents automatic cleanup from retrying the operation.
     pub(crate) fn unmap(self) -> Result<VramRegion<'reg>, FailedBarUnmap<'res, 'reg>> {
         let mut resources = self.inner.dismiss();
-        match resources.access.unmap(&mut resources.mm.lock()) {
+        match resources.mm.with_locked(|mm| resources.access.unmap(mm)) {
             Ok(()) => Ok(resources.region),
             Err(error) => Err(FailedBarUnmap { resources, error }),
         }
     }
 
     fn unmap_on_drop(mut resources: BarMappingResources<'res, 'reg>) {
-        if let Err(error) = resources.access.unmap(&mut resources.mm.lock()) {
+        if let Err(error) = resources.mm.with_locked(|mm| resources.access.unmap(mm)) {
             kernel::pr_err!("failed to unmap BAR1 region: {:?}\n", error);
         }
     }
