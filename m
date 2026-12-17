Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19BF8606F3C0
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=M8caLcQk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6FCB1113352;
	Thu, 17 Dec 2026 18:54:41 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013061.outbound.protection.outlook.com
 [40.107.201.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 928B611334B
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:53:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P54P6CKkLNzMTLIGfEWRM1F+x12TmccHXj1gFgeDRVuSVZ1KOGuPVkmc3CnsM5hOt/by2b8iRWcPXsiLj7Eu0BTexFgCcvSJls+lxKzqim6s3EhvJAhHCKGJ3wDlkE9MlqpXuHGSuAXZzC/wzRMf67XBcx2ZIGBaASCrg16rAvQw3K32xjdleBD0Coi2Agt6Tk00zSc9EMFCZEPCKtnpKK+zQaEEr4Pms4OftyDa4au2/k9sB4arTdnE/wGxYekyGg1g2NBe94ANZQ4w1YixQ0OorjTUW1J7RTL+t+Pw07JMlUkOnt4rgGvwk/bA3fhsqyt36i+n2Zvi73AovxfDQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FdLEEJXT5uhTNyicNRal+nLOhrroNaMOWoETJhPYCQk=;
 b=MbxrEQ+UCkgxbqmOT5RgrUyuP2eTjUMQ6ITcN5d88/7OWVEtVuwrOe8kuHezUJb/DKYGkAf3SjDhLNggKLRWY0rDE0+sQkaPAGkNWixghWQ0wmPz8VsnzyhZlb00pcVboqv0bs9WCDz2fbV6M2jMvTZEn5vnWHBRJlsXkvFkVV6MG7Pp6iKeAAbBjJ/q/0MjcYuFwUS9c3G1LgbMd3OF0YkC7NolmZ65QDda+JHdI9tI9tC8lodCBgKpZaJOE4xeMe30OtWZPdej4ZfnW6Rj5vPxyvWqinNX43Z9vD1NzE0pXaw/BFSgCTIzkJHNsTaM/rjdeN8/4fK+76G0Mzqf0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FdLEEJXT5uhTNyicNRal+nLOhrroNaMOWoETJhPYCQk=;
 b=M8caLcQkGIiAYqL5RxAF7v9IDeDtokyT8N03KvAH4KVwi1GT+J0TY8FvDSHQKjZa3dDkq47jDbUiSMP4TjGwrou69fcK/tQtI771sd4+D8yLcUiR+YokmMcykbJ2ub646L0mPDuzNaBkhvirx+bSOm5R4CMtE1Cl6ETeZ8CfV7rtQ00kh3AQB9Vmlo/Lkvu/ETy4maF3mwwPnlDcZR28M3vqdGKq4PJDP0giGJY7HKEJ52qWjWUbr9AC4KSDTQe3ilKx10GKsxK98KJv6H2qKFv6cAUecF+TynDMuz4VuQ1+dp5VVCiNl/6mnnrPWsduvkYMU5zjlsL9YytQkl5vog==
Received: from CH0PR03CA0107.namprd03.prod.outlook.com (2603:10b6:610:cd::22)
 by SA5PPF9D25F0C6D.namprd12.prod.outlook.com
 (2603:10b6:80f:fc04::8d9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Thu, 17 Dec
 2026 18:53:32 +0000
Received: from CH2PEPF00016D47.namprd02.prod.outlook.com
 (2603:10b6:610:cd:cafe::c) by CH0PR03CA0107.outlook.office365.com
 (2603:10b6:610:cd::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 18:53:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 CH2PEPF00016D47.mail.protection.outlook.com (10.167.244.116) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 18:53:32 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 10:52:56 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 10:52:41 -0800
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
Subject: [PATCH v8 30/32] gpu: nova-core: vgpu: scrub guest VRAM with CeUtils
Date: Fri, 18 Dec 2026 00:14:38 +0530
Message-ID: <5d0a4db5f61eb6e422bd918e937f1cffb8eecf7c.1797530386.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D47:EE_|SA5PPF9D25F0C6D:EE_
X-MS-Office365-Filtering-Correlation-Id: 55d4a9c5-10a3-4acf-a70c-08df5c6f0bf2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|376014|7416014|82310400026|23010399003|5023799004|11063799006|56012099006|261009223027099003|6133799003|3023799007|22082099003|18002099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021135927099003|261022115727099003|261021121427099003|261022113327099003|261102123227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 3ueZVutlWL8JJ6KeXMli0emNoxpCAOaUE/OqxWCFfMBON17Zt7+pVCT9iQOEQlDsMdBHIXmLrp6kqrcr32n8EpXYgp0K0pUmHBBZobh7GSjLLMlT0HzRzLJef6E0V3pdgi0Ry5gTgES4MLZdsQsV4FjNhTGX48Jv0t9T3sVrKpREBed9qLobI1nOV88RJo0HANV48rbdlNWE+2D7vgIJ95/TTziMfWClIqKS/u5ARXmCw59yMv6vECWrha/19rSVwl5Z2yiK211Q7/9gpAg9VaM+OsgYJBZLF3yJrF4y/HOVbyk8dNFfKg9Bof6mBffaCrt3aD5gSGCP04UZGlo2X7xkNqgdh/n6Lg5xCI+cFFTEXWgi9ZbjGs8xln2uwq5IEvqZ3Rycl3UesVo4LTSMqNl+P1a5ZWhZoETsytvAMqIqpLvXfb5XssRNNgDRvJgK+zkdeCw/xy/OTseuP6mcP48MuLlun23rhEe0NUyBkkZvSDjKEUBN/9ATbDpYbya+XNhB7R5icebjGKunWcWX9OjoysuTFceDgYJAScS5lzay+2QLb2/2+8cYgRd/7lFNH5nNWDL2yPtvE+YuzEdQ5365MkEiPdknzskPIGx1luIJwrfrH4WVeaolzeM4qnjwnplkgrhLfLzetmMbdirWtWEm4O5txqtttkpKYOg1aGRIVEkXrluLbc//OKuBIwE3C/eG/D3QdP3dy0veKm3oDQ==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(376014)(7416014)(82310400026)(23010399003)(5023799004)(11063799006)(56012099006)(261009223027099003)(6133799003)(3023799007)(22082099003)(18002099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021135927099003)(261022115727099003)(261021121427099003)(261022113327099003)(261102123227099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: JGJe9/rFURyUA48XorX6ItGau7TqUqWDgR09GALCkWGanFNHq/gkxPf4rmHoXmARG+CHV/sNpw4hVdtK+fQxvtb7DXW2qWLKC8NXROKBasWpZvRTo7Ew/s6kbxvDjME06tvGP0OsZYGRbrlVmlQ9usy8LYrdGspn45qblktWXuRmiy4hJ1Lp5X0JDUpZ57RT6bHspyWM3REtpfDEdW7OXq5InZVryGYvUMo8AGC22vDqpNIYQmHVbAOX9ckzTwT1mOqUbkOtNE/Zw50mMI3ik9tr1qsXvdCqNMH51BTm5lZ6lQKrrHFzR6fgaK/t6bV1WiR4vsJ21rJkmksaOGy1x9JVkm2DhrUwqnFGDhJnVK3cgrbeYvXXQnLjhUXmb8PeHm0rMlfyfq29FmnlI7lHhT9cS2PSRRUqQfVDST+eV3Y4de4DvL3W7wZ50cxvxwoX
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:53:32.0368 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 55d4a9c5-10a3-4acf-a70c-08df5c6f0bf2
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF00016D47.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PPF9D25F0C6D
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

Scrub guest VRAM before plugin boot and after plugin shutdown, before its
slot can be reused. Reserve the last channel ID in each instance range
for CeUtils and give the remaining channels to the plugin.

Submit scrubs in chunks and wait for completion through a temporary BAR1
mapping of the CeUtils semaphore. Release the mapping on both success and
failure, preserving a polling error if unmapping also fails.

Keep allocation, scrubbing and release within the instance lifecycle.
Use the BAR1 mapping and command submission stages to distinguish an
initial scrub failure that permits rollback from one that may leave a
scrub running or a semaphore mapping live. When BOOTLOAD has yet to
start, free CeUtils without a second scrub. Retain resources when
hardware access is uncertain or teardown fails.

Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/mm/bar_user.rs   |  14 +-
 drivers/gpu/nova-core/mm/vmm.rs        |  34 ++++-
 drivers/gpu/nova-core/vgpu.rs          |   1 +
 drivers/gpu/nova-core/vgpu/commands.rs |  33 +++--
 drivers/gpu/nova-core/vgpu/instance.rs |  71 +++++++++-
 drivers/gpu/nova-core/vgpu/scrubber.rs | 175 +++++++++++++++++++++++++
 6 files changed, 308 insertions(+), 20 deletions(-)
 create mode 100644 drivers/gpu/nova-core/vgpu/scrubber.rs

diff --git a/drivers/gpu/nova-core/mm/bar_user.rs b/drivers/gpu/nova-core/mm/bar_user.rs
index 3a441b20d74a..9ae0299f8b71 100644
--- a/drivers/gpu/nova-core/mm/bar_user.rs
+++ b/drivers/gpu/nova-core/mm/bar_user.rs
@@ -28,6 +28,7 @@
     gpu::Chipset,
     mm::{
         vmm::{
+            MapPagesError,
             MappedRange,
             Vmm, //
         },
@@ -93,8 +94,19 @@ pub(crate) fn map(
         pfns: &[Pfn],
         writable: bool,
     ) -> Result<BarUserAccess<'_>> {
+        self.map_with_error_stage(mm, pfns, writable)
+            .map_err(Error::from)
+    }
+
+    /// Map physical pages and report whether mapping execution was attempted on failure.
+    pub(crate) fn map_with_error_stage(
+        &self,
+        mm: &GpuMm<'_>,
+        pfns: &[Pfn],
+        writable: bool,
+    ) -> Result<BarUserAccess<'_>, MapPagesError> {
         if pfns.is_empty() {
-            return Err(EINVAL);
+            return Err(MapPagesError::PrepareFailed(EINVAL));
         }
         let mut vmm = self.vmm.lock();
         let mapped = vmm.map_pages(mm, pfns, None, writable)?;
diff --git a/drivers/gpu/nova-core/mm/vmm.rs b/drivers/gpu/nova-core/mm/vmm.rs
index cbc0b0d35fa4..9a9cad638e0e 100644
--- a/drivers/gpu/nova-core/mm/vmm.rs
+++ b/drivers/gpu/nova-core/mm/vmm.rs
@@ -56,6 +56,22 @@ pub(crate) struct PreparedMapping {
     _drop_guard: MustExecuteGuard,
 }
 
+/// The stage at which a page mapping failed.
+pub(crate) enum MapPagesError {
+    /// Preparation failed before installing any live entries.
+    PrepareFailed(Error),
+    /// Execution may have installed entries before failing.
+    ExecuteFailed(Error),
+}
+
+impl From<MapPagesError> for Error {
+    fn from(error: MapPagesError) -> Self {
+        match error {
+            MapPagesError::PrepareFailed(error) | MapPagesError::ExecuteFailed(error) => error,
+        }
+    }
+}
+
 /// Result of a mapping operation -- tracks the active mapped range.
 ///
 /// Returned by [`Vmm::execute_map()`] and [`Vmm::map_pages()`].
@@ -304,9 +320,9 @@ pub(crate) fn map_pages(
         pfns: &[Pfn],
         va_range: Option<Range<u64>>,
         writable: bool,
-    ) -> Result<MappedRange> {
+    ) -> Result<MappedRange, MapPagesError> {
         if pfns.is_empty() {
-            return Err(EINVAL);
+            return Err(MapPagesError::PrepareFailed(EINVAL));
         }
 
         // Check if provided VA range is sufficient (if provided).
@@ -314,16 +330,22 @@ pub(crate) fn map_pages(
             let required: u64 = pfns
                 .len()
                 .checked_mul(PAGE_SIZE)
-                .ok_or(EOVERFLOW)?
+                .ok_or(MapPagesError::PrepareFailed(EOVERFLOW))?
                 .into_safe_cast();
-            let available = range.end.checked_sub(range.start).ok_or(EINVAL)?;
+            let available = range
+                .end
+                .checked_sub(range.start)
+                .ok_or(MapPagesError::PrepareFailed(EINVAL))?;
             if available < required {
-                return Err(EINVAL);
+                return Err(MapPagesError::PrepareFailed(EINVAL));
             }
         }
 
-        let prepared = self.prepare_map(mm, pfns.len(), va_range)?;
+        let prepared = self
+            .prepare_map(mm, pfns.len(), va_range)
+            .map_err(MapPagesError::PrepareFailed)?;
         self.execute_map(mm, prepared, pfns, writable)
+            .map_err(MapPagesError::ExecuteFailed)
     }
 
     /// Unmap all pages in a [`MappedRange`] with a single TLB flush.
diff --git a/drivers/gpu/nova-core/vgpu.rs b/drivers/gpu/nova-core/vgpu.rs
index 225903244e7a..bed3adb99f31 100644
--- a/drivers/gpu/nova-core/vgpu.rs
+++ b/drivers/gpu/nova-core/vgpu.rs
@@ -41,6 +41,7 @@
 mod gsp_plugin_rpc;
 mod hal;
 mod instance;
+mod scrubber;
 mod vram;
 
 bitfield! {
diff --git a/drivers/gpu/nova-core/vgpu/commands.rs b/drivers/gpu/nova-core/vgpu/commands.rs
index 08698b4581a7..48bd191b61d8 100644
--- a/drivers/gpu/nova-core/vgpu/commands.rs
+++ b/drivers/gpu/nova-core/vgpu/commands.rs
@@ -370,7 +370,6 @@ fn read(payload: &mut MessagePayload<'_>) -> Result<Self, Self::InitError> {
 }
 
 /// Whether a failed allocation may still have transferred CHID ownership to firmware.
-#[expect(dead_code)]
 pub(super) enum CeUtilsAllocError {
     /// The request failed before publication or firmware explicitly rejected it.
     NotOwned(Error),
@@ -379,7 +378,6 @@ pub(super) enum CeUtilsAllocError {
 }
 
 /// Allocate a CeUtils channel and validate its semaphore description.
-#[expect(dead_code)]
 pub(super) fn alloc_ceutils(
     dev: &device::Device,
     cmdq: &Cmdq<'_>,
@@ -425,7 +423,6 @@ pub(super) fn alloc_ceutils(
 }
 
 /// Release a CeUtils allocation, including one whose allocation reply was lost.
-#[expect(dead_code)]
 pub(super) fn free_ceutils(dev: &device::Device, cmdq: &Cmdq<'_>, gfid: Gfid) -> Result {
     dev_dbg!(dev, "free CeUtils: gfid={}\n", gfid.get());
 
@@ -433,15 +430,30 @@ pub(super) fn free_ceutils(dev: &device::Device, cmdq: &Cmdq<'_>, gfid: Gfid) ->
         .map_err(|_| EIO)
 }
 
+/// Whether an initial scrub failure permits rolling back the instance.
+pub(super) enum CeUtilsScrubError {
+    /// No scrub is outstanding and the semaphore mapping can be released.
+    SafeToRelease(Error),
+    /// A scrub may be outstanding or the semaphore mapping may still be live.
+    MustRetain(Error),
+}
+
+impl From<CeUtilsScrubError> for Error {
+    fn from(error: CeUtilsScrubError) -> Self {
+        match error {
+            CeUtilsScrubError::SafeToRelease(error) | CeUtilsScrubError::MustRetain(error) => error,
+        }
+    }
+}
+
 /// Submit an asynchronous guest FB scrub and return its work identifier.
-#[expect(dead_code)]
 pub(super) fn submit_ceutils_scrub(
     dev: &device::Device,
     cmdq: &Cmdq<'_>,
     gfid: Gfid,
     fb_offset: u64,
     fb_size: u64,
-) -> Result<u32> {
+) -> Result<u32, CeUtilsScrubError> {
     let request = ScrubGuestFbRequest {
         gfid: u32::from(gfid.get()).to_le(),
         reserved: 0,
@@ -458,8 +470,13 @@ pub(super) fn submit_ceutils_scrub(
     );
 
     let response = cmdq
-        .send_gmc_command(request, |_| Ok(()))?
-        .map_err(|_| EIO)?;
+        .send_gmc_command_with_error_stage(request, |_| Ok(()))
+        .map_err(|error| match error {
+            GmcSendError::NotSent(error) => CeUtilsScrubError::SafeToRelease(error),
+            GmcSendError::ReplyFailed(error) => CeUtilsScrubError::MustRetain(error),
+        })?
+        .map_err(|_| CeUtilsScrubError::MustRetain(EIO))?;
 
-    u32::try_from(u64::from_le(response.work_id)).map_err(|_| EOVERFLOW)
+    u32::try_from(u64::from_le(response.work_id))
+        .map_err(|_| CeUtilsScrubError::MustRetain(EOVERFLOW))
 }
diff --git a/drivers/gpu/nova-core/vgpu/instance.rs b/drivers/gpu/nova-core/vgpu/instance.rs
index 58bc0a7f1252..aef61f6e40ac 100644
--- a/drivers/gpu/nova-core/vgpu/instance.rs
+++ b/drivers/gpu/nova-core/vgpu/instance.rs
@@ -31,13 +31,16 @@
 
 use super::{
     commands::{
+        free_ceutils,
         negotiate_plugin_version,
         send_bootload,
         send_cleanup,
         send_plugin_config,
         send_shutdown,
         set_plugin_bme,
-        BootloadError, //
+        BootloadError,
+        CeUtilsAllocError,
+        CeUtilsScrubError, //
     },
     fw::commands::{
         encode_plugin_config_params,
@@ -48,6 +51,7 @@
     },
     gsp_plugin_comm::CommBufferRegion,
     gsp_plugin_rpc::PluginRpc,
+    scrubber::CeUtils,
     vram::{
         VgpuVramLayout,
         VgpuVramSlot,
@@ -156,12 +160,44 @@ struct VgpuInstance<'block, 'res> {
     // Unmap the communication region before returning its slot and channel IDs.
     vram_slot: VgpuVramSlot<'block>,
     chids: ChannelIdReservation<'res>,
+    ceutils: Option<CeUtils>,
     needs_teardown: bool,
     /// An uncertain or failed operation retains resources until device removal.
     failure: Option<Error>,
 }
 
 impl<'res> VgpuInstance<'_, 'res> {
+    fn initialize(&mut self, vgpu: &VgpuManagerInner<'res>) -> Result {
+        let ceutils_chid =
+            u32::try_from(self.chids.end.checked_sub(1).ok_or(EINVAL)?).map_err(|_| EOVERFLOW)?;
+        let ceutils = match CeUtils::allocate(vgpu.dev, vgpu.cmdq, self.gfid, ceutils_chid) {
+            Ok(ceutils) => ceutils,
+            Err(CeUtilsAllocError::NotOwned(error)) => return Err(error),
+            Err(CeUtilsAllocError::MayOwn(error)) => {
+                self.failure = Some(error);
+                dev_err!(vgpu.dev, "CeUtils allocation failed: {:?}\n", error);
+                return Err(error);
+            }
+        };
+
+        let result = ceutils.scrub_guest_fb(
+            vgpu.dev,
+            vgpu.cmdq,
+            vgpu.bar_user,
+            vgpu.mm,
+            &self.vram_slot.fbmem,
+        );
+        self.ceutils = Some(ceutils);
+        match result {
+            Ok(()) => Ok(()),
+            Err(CeUtilsScrubError::SafeToRelease(error)) => Err(error),
+            Err(CeUtilsScrubError::MustRetain(error)) => {
+                self.failure = Some(error);
+                Err(error)
+            }
+        }
+    }
+
     fn activate(&mut self, vgpu: &VgpuManagerInner<'res>) -> Result {
         let dev = vgpu.dev;
         self.bootload(dev, vgpu.cmdq, vgpu.fifo_engine_list)?;
@@ -180,7 +216,20 @@ fn teardown(&mut self, vgpu: &VgpuManagerInner<'res>) -> Result {
         }
         let result = (|| {
             self.shutdown(vgpu.dev, vgpu.cmdq)?;
-
+            if let Some(ceutils) = self.ceutils.as_ref() {
+                // Scrub on teardown if the plugin may have used the framebuffer.
+                if self.needs_teardown {
+                    ceutils.scrub_guest_fb(
+                        vgpu.dev,
+                        vgpu.cmdq,
+                        vgpu.bar_user,
+                        vgpu.mm,
+                        &self.vram_slot.fbmem,
+                    )?;
+                }
+                free_ceutils(vgpu.dev, vgpu.cmdq, self.gfid)?;
+                self.ceutils = None;
+            }
             if self.needs_teardown {
                 send_cleanup(vgpu.dev, vgpu.cmdq, self.gfid)?;
                 self.needs_teardown = false;
@@ -193,6 +242,12 @@ fn teardown(&mut self, vgpu: &VgpuManagerInner<'res>) -> Result {
         result
     }
 
+    /// Returns the channel count available to the vGPU, excluding the CeUtils ID.
+    fn guest_channel_count(&self) -> Result<u32> {
+        let count = self.chids.len().checked_sub(1).ok_or(EINVAL)?;
+        u32::try_from(count).map_err(|_| EOVERFLOW)
+    }
+
     /// Bootload the GSP vGPU plugin and wait for its BAR1 ready indication.
     fn bootload(
         &mut self,
@@ -209,7 +264,7 @@ fn bootload(
             gfid: u32::from(self.gfid.get()),
             vgpu_type: self.vgpu_type.vgpu_type_id,
             vm_pid: self.vm_pid,
-            num_channels: u32::try_from(self.chids.len()).map_err(|_| EOVERFLOW)?,
+            num_channels: self.guest_channel_count()?,
             num_plugin_channels: self.num_plugin_channels,
             channel_mapping: &channel_mapping(
                 fifo_engine_list,
@@ -247,7 +302,7 @@ fn configure_plugin(&mut self, dev: &device::Device) -> Result {
             self.dbdf,
             self.vgpu_type.vgpu_type_id,
             self.vm_pid,
-            u32::try_from(self.chids.len()).map_err(|_| EOVERFLOW)?,
+            self.guest_channel_count()?,
             self.num_plugin_channels,
         )?;
 
@@ -420,6 +475,9 @@ fn allocate_instance(
             .map(usize::from_safe_cast)
             .and_then(NonZeroUsize::new)
             .ok_or(EINVAL)?;
+        if channels_per_instance <= cv!(1) {
+            return Err(EINVAL);
+        }
         let chids = vgpu
             .chid_pool
             .reserve_ids(channels_per_instance, Alignment::SZ_1)?;
@@ -436,6 +494,7 @@ fn allocate_instance(
             plugin_rpc: PluginRpc::new(comm, vgpu.bar, gfid),
             vram_slot,
             chids,
+            ceutils: None,
             needs_teardown: false,
             failure: None,
         })
@@ -485,7 +544,9 @@ fn create_instance(&mut self, vgpu: &VgpuManagerInner<'res>, info: InstanceInfo)
         self.instances.reserve(1, GFP_KERNEL)?;
 
         let mut instance = self.allocate_instance(vgpu, info)?;
-        let result = instance.activate(vgpu);
+        let result = instance
+            .initialize(vgpu)
+            .and_then(|()| instance.activate(vgpu));
 
         if result.is_err() {
             match instance.teardown(vgpu) {
diff --git a/drivers/gpu/nova-core/vgpu/scrubber.rs b/drivers/gpu/nova-core/vgpu/scrubber.rs
new file mode 100644
index 000000000000..12964c1ce008
--- /dev/null
+++ b/drivers/gpu/nova-core/vgpu/scrubber.rs
@@ -0,0 +1,175 @@
+// SPDX-License-Identifier: GPL-2.0
+// SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
+
+//! Per-VM CeUtils guest VRAM scrubbing.
+
+use kernel::{
+    device,
+    io::{
+        io_read,
+        Mmio, //
+    },
+    prelude::*,
+    time::{
+        delay::fsleep,
+        Delta,
+        Instant,
+        Monotonic, //
+    }, //
+};
+
+use crate::{
+    gsp::cmdq::Cmdq,
+    mm::{
+        bar_user::BarUser,
+        vmm::MapPagesError,
+        vram::VramRegion,
+        GpuMm,
+        Pfn,
+        VramAddress, //
+    },
+    vgpu::instance::Gfid, //
+};
+
+use super::commands::{
+    self,
+    CeUtilsAllocError,
+    CeUtilsScrubError, //
+};
+
+// Semaphore layout from OpenRM `channel_utils.h`.
+const NV_CEUTILS_SEMA_PAGE_MAGIC: u32 = 0xce5e_5ea0;
+
+#[repr(C)]
+struct CeUtilsSemaphoreHeader {
+    magic: u32,
+    payload: u32,
+}
+
+static_assert!(size_of::<CeUtilsSemaphoreHeader>() == 8);
+
+const SCRUB_REQUEST_SIZE: u64 = 4 * 1024 * 1024 * 1024;
+
+// Host timeout policy; not a firmware ABI value.
+const SCRUB_TIMEOUT: Delta = Delta::from_secs(5);
+
+/// A firmware-owned per-VM CeUtils allocation.
+///
+/// Submitted scrubs must complete before releasing this allocation or its VRAM.
+pub(super) struct CeUtils {
+    gfid: Gfid,
+    semaphore_address: u64,
+}
+
+impl CeUtils {
+    pub(super) fn allocate(
+        dev: &device::Device<device::Bound>,
+        cmdq: &Cmdq<'_>,
+        gfid: Gfid,
+        chid: u32,
+    ) -> core::result::Result<Self, CeUtilsAllocError> {
+        let semaphore_address = commands::alloc_ceutils(dev, cmdq, gfid, chid)?;
+        Ok(Self {
+            gfid,
+            semaphore_address,
+        })
+    }
+
+    /// Scrub the complete guest VRAM and wait for semaphore completion.
+    pub(super) fn scrub_guest_fb(
+        &self,
+        dev: &device::Device<device::Bound>,
+        cmdq: &Cmdq<'_>,
+        bar_user: &BarUser<'_>,
+        mm: &GpuMm<'_>,
+        fb: &VramRegion<'_>,
+    ) -> Result<(), CeUtilsScrubError> {
+        // Set up the completion check before any scrub can be in flight.
+        let pfn = Pfn::from(VramAddress::from_raw(self.semaphore_address));
+        let semaphore_map = bar_user
+            .map_with_error_stage(mm, &[pfn], false)
+            .map_err(|error| match error {
+                MapPagesError::PrepareFailed(error) => CeUtilsScrubError::SafeToRelease(error),
+                MapPagesError::ExecuteFailed(error) => CeUtilsScrubError::MustRetain(error),
+            })?;
+
+        let result = (|| {
+            let semaphore = semaphore_map
+                .view::<CeUtilsSemaphoreHeader>(0)
+                .map_err(CeUtilsScrubError::SafeToRelease)?;
+
+            let magic = io_read!(semaphore, .magic);
+            if magic != NV_CEUTILS_SEMA_PAGE_MAGIC {
+                dev_warn!(
+                    dev,
+                    "bad CeUtils semaphore magic {:#x}, expected {:#x}\n",
+                    magic,
+                    NV_CEUTILS_SEMA_PAGE_MAGIC,
+                );
+                return Err(CeUtilsScrubError::SafeToRelease(EIO));
+            }
+
+            let mut offset = fb.range().start;
+            let end = fb.range().end;
+            while offset < end {
+                let size = core::cmp::min(SCRUB_REQUEST_SIZE, end - offset);
+                let work_id = commands::submit_ceutils_scrub(dev, cmdq, self.gfid, offset, size)?;
+                wait_scrub_complete(dev, semaphore, work_id)
+                    .map_err(CeUtilsScrubError::MustRetain)?;
+                offset = offset
+                    .checked_add(size)
+                    .ok_or(CeUtilsScrubError::SafeToRelease(EOVERFLOW))?;
+            }
+            Ok(())
+        })();
+
+        let cleanup = semaphore_map.release(mm);
+        match (result, cleanup) {
+            (result, Ok(())) => result,
+            (Ok(()), Err(error)) => Err(CeUtilsScrubError::MustRetain(error)),
+            (Err(error), Err(cleanup_error)) => {
+                let error = Error::from(error);
+                dev_err!(
+                    dev,
+                    "failed to release semaphore BAR1 mapping after error {:?}: {:?}\n",
+                    error,
+                    cleanup_error,
+                );
+                Err(CeUtilsScrubError::MustRetain(error))
+            }
+        }
+    }
+}
+
+/// Wait for a submitted scrub using an already mapped CeUtils semaphore.
+fn wait_scrub_complete(
+    dev: &device::Device<device::Bound>,
+    semaphore: Mmio<'_, CeUtilsSemaphoreHeader>,
+    work_id: u32,
+) -> Result {
+    let start = Instant::<Monotonic>::now();
+    loop {
+        let value = io_read!(semaphore, .payload);
+        if value.wrapping_sub(work_id) < 0x8000_0000 {
+            dev_dbg!(
+                dev,
+                "scrub completed after {:?}: semaphore={:#x}, target={:#x}\n",
+                start.elapsed(),
+                value,
+                work_id,
+            );
+            return Ok(());
+        }
+
+        if start.elapsed() >= SCRUB_TIMEOUT {
+            dev_warn!(
+                dev,
+                "scrub timed out: semaphore={:#x}, target={:#x}\n",
+                value,
+                work_id,
+            );
+            return Err(ETIMEDOUT);
+        }
+        fsleep(Delta::from_millis(1));
+    }
+}
