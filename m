Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81AE1606A335
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 13:56:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qy0dTaFp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E244E10F5F0;
	Tue, 29 Dec 2026 13:56:02 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012069.outbound.protection.outlook.com [40.107.209.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A8FB610F5F0
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 13:55:56 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qN4RBVaDAgQWoIICBtf4OTga8Nur4xSW96LUvvnpR/EGFWxhBdWMM8MKtazwR0psww/8eagBvqeD9SozEaDd+i6M91z0h12hvWFgKv8dq0a7T6959AQxj1FPKM2Rdf64Ovdxa/EGUIDG4i9pq3AWTzeUbanPK5u2BeRhPcSFccyorZAHC7GwbVqmw8/JrW7AoX47ftwOr7KQeOaIM6HzCcLbp4hNR6v+7RUF0Z8h5nSH/9GG+ckjVlo4WdnxXGEVV7HHDfMoY3SEV5WuEDH3k492BGWxcng8C6brJdjTaWf3NOwVXAGy0OWfLdrhSlLyyrIinBAmq5n9HDFiHNMVaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+v+EyNVLKgrmDj5jsEYKp6KFm1e7m5f/AUaKofFMzSE=;
 b=eQUdE1QzrgQLFg+m1KKNReNMK8xZGtmmkmbcneNoQ8ZCbHGGmWywA0ZYNObDG7FnBy+ABxLCE89DVcafyHKlRujN0pCxZ/oXaJY0njL1shOO0wHEkDEoyhluOpyiZxbwTZEKR+9sKMDqBKwpIThglDl4bFWrwaIKEsq6NJdUqgKWr2B4RBEuPnqnI7CziKYSlZzF0+4+/QQwJFGkkmv7yHud7VCzMAANeY/IQeorLUDND1la7N+ekPDbyDU5mYAI9qtuDdIGd5mLTZxqg7hA2elqgq3qDdIp7ldBGGXJK9HBOEqA2k9Lew555rW5C+Z/uLaLrMqmdXZmpSjT4velrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+v+EyNVLKgrmDj5jsEYKp6KFm1e7m5f/AUaKofFMzSE=;
 b=qy0dTaFpZdJ91/nV8yJxQP8XnDHTGkLoW5rzDQh1rGLx4/ASQOYJAp6COeJc+3P+Yg7J6KxNfz5y7frEq40r3gHUkqg369Tq5ZiS83AxTDv2yBYHvLYgX/FEOgV8+vseVm6ZIKqCCykJm94OWKjW6AxZ+I47gm1Q6FMrpIUhhlBZTPZSgOIJGt6r7n84FttZ+yBWftJWSXNEleUr2gHA5fds7rQhfjyApcKWTBsVDDilREDq50KsOWjAspCKwzphwr/xFRb8/bb4/4Ed6UYL74W0Mc7rgJ5cWfF3g9KLi+mv1DEtOcyk8UHu/YZCTiILPFqg16uN9AQHOEoJmxABYA==
Received: from CYZPR12CA0023.namprd12.prod.outlook.com (2603:10b6:930:8b::19)
 by IA0PR12MB7750.namprd12.prod.outlook.com (2603:10b6:208:431::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 13:55:48 +0000
Received: from EA8PEPF00000008.namprd05.prod.outlook.com
 (2603:10b6:930:8b:cafe::6d) by CYZPR12CA0023.outlook.office365.com
 (2603:10b6:930:8b::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend Transport; Tue, 29
 Dec 2026 13:55:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 EA8PEPF00000008.mail.protection.outlook.com (10.167.249.231) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 13:55:47 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 05:55:28 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 05:55:12 -0800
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
Subject: [PATCH v9 02/29] gpu: nova-core: gsp: decode the FIFO engine table
Date: Tue, 29 Dec 2026 19:23:55 +0530
Message-ID: <08ba7f1631cbaf8b7d3e0637ced98004187b7d79.1798550026.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: EA8PEPF00000008:EE_|IA0PR12MB7750:EE_
X-MS-Office365-Filtering-Correlation-Id: 0e24ef7f-788f-478a-e693-08df65b37113
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|7416014|261223233116899003|82310400026|22082099003|18002099003|10067099003|261026140227099003|261021123027099003|261022075727099003|261022105027099003|261021121427099003|261102123227099003|261028144727099003|261009223027099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: Qky9gfdeCGaUCNBvxw7mgbADmvAhivZPSbnljNlVvqeKdOMyv4TXfjjXgHKsEng77GsHq5b2575Guh0BwV7PKeyPiMx29saxuWmQAEVFHJO/QgLZzBNmjJEM1QtiJv45lCoG2Fk9yTVKbmd1yd8+sVnBqbNpv8p0i+GFDJagf2tBTqCXs1a4YiMkBpCYBWPktDLFeusBXdxF4oA5WzNuCmv7FCjBPKP/ave4XtwpEsB5f2C2w4bocE14+nzplRwNzkhX4c+/YtWrDEPylrnpDssvdk/tyC2REtkZmWwq+fhcLfmQNhPriQuIrs5sztXQ1Oen1teQTFeMVeRtf+bDpLhMxTOBJPLlpAmcBkHntOy3dekahJOyTa01Y6iTEqFrERcBQL0jnjH9HVkedwR5dpXbyfnjKKL5OvS7CqvXw6JHa3Xe15YukYIy3rNFlN1nzycGz3wWEBuxhlz9PArPNO39WFDfSfAg/8g+vAZl2g5ZJTJUKeZD3geSqf+OtJE0JD3xuNKvB3glOlxZpStrtUBGHLRd7rjOadv6zAeNZ29dz55GzECRxCytFC1+SmPvcvEEqNCXUhKPfGF7ZUcFlv0cQkegAuIp8u0qKVLIvmtSr8TpoF9NUpWn+rRCkrov/b0Z1T9kGQh8FO7qtG4gKOcYDNzFeNRTBPSi/KKD3vv0yfzoPJfzGrJVpycao51+9Dap/QJTKwytZ8rWBf/olA==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(7416014)(261223233116899003)(82310400026)(22082099003)(18002099003)(10067099003)(261026140227099003)(261021123027099003)(261022075727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: YNcRwUTs0isb3X0ZS+mgXKtNj7koed/RosI8MglHE6RWx2qBrzqrQZH5A5K2sWdpFH3p/bARFgaoHl8YpcX6YhWIhf6on8Ohv60LjTiFZW/4GopoDnm1Hf6h8WL6lrj7F9QCyMi7SOYdYxEtAAWFgrH7UNCLfHTBmR4GMy6xFQl8fwPDl+f7xpSx1l8qdmncMSyuG3iLyGqZicGINYjR/ZVPF7dvppN30Hjc7TcO33btfoh8mUvN+uhYrwdjV5lLZdvivUIbbKmv3TDuBcMDsFrnlmNabsyZci2YovoeI++mxJz8uP/Yd2oUWJ8md6O1u/Vl6o5G7F2n4AMLgfp4sVGPjJoNf+ko9YVo66/cowTB0t4qnc8kAz3eYJQG+5umYgnVlOuSdXwGOrVmuvWqAcfzJ+/V8iDY3ZMn0Czh30TgnYvVx9/erwoO8tcy5PKu
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 13:55:47.9903 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0e24ef7f-788f-478a-e693-08df65b37113
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: EA8PEPF00000008.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7750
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

GSP_INIT reports the FIFO engine topology used to build the channel map
for vGPU instances.

Decode the count, GMC IDs and flags into GspStaticInfo and expose
host-driven engines in firmware FIFO order, retaining repeated IDs.
Reject counts and indexed entries beyond the driver's 256-entry table
capacity rather than silently accepting a prefix. An omitted count
remains zero.

Cc: Alexandre Courbot <acourbot@nvidia.com>
Co-developed-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/gsp/commands.rs     |  9 +++
 drivers/gpu/nova-core/gsp/commands/gmc.rs |  6 +-
 drivers/gpu/nova-core/gsp/fw/commands.rs  | 69 +++++++++++++++++++++++
 3 files changed, 82 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/commands.rs b/drivers/gpu/nova-core/gsp/commands.rs
index cf522a90eae4..ea71710c94ec 100644
--- a/drivers/gpu/nova-core/gsp/commands.rs
+++ b/drivers/gpu/nova-core/gsp/commands.rs
@@ -11,6 +11,7 @@
 
 use kernel::prelude::*;
 
+use super::fw::commands::FifoEngineList;
 pub(crate) use crate::gsp::fw::commands::PowerStateLevel;
 
 /// The static GPU configuration, which GSP-RM reports in reply to [`GspInit`](gmc::GspInit).
@@ -25,6 +26,8 @@ pub struct GspStaticInfo {
     pub(crate) usable_fb_regions: KVec<Range<u64>>,
     /// Exclusive end of the FB physical address space.
     pub(crate) total_fb_end: u64,
+    /// Host-driven engines in firmware FIFO order.
+    fifo_engine_list: FifoEngineList,
 }
 
 /// Error type for [`GspStaticInfo::gpu_name`].
@@ -65,6 +68,12 @@ pub fn gpu_short_name(&self) -> Result<&str, GpuNameError> {
             .map_err(GpuNameError::InvalidUtf8)
     }
 
+    /// Returns the host-driven engines in their firmware FIFO order.
+    #[expect(dead_code)]
+    pub(crate) fn fifo_engine_list(&self) -> &FifoEngineList {
+        &self.fifo_engine_list
+    }
+
     /// Returns the total usable VRAM size in bytes, i.e. the summed lengths of all usable FB
     /// regions.
     pub fn vram_size(&self) -> u64 {
diff --git a/drivers/gpu/nova-core/gsp/commands/gmc.rs b/drivers/gpu/nova-core/gsp/commands/gmc.rs
index 4e916ce2b112..a8dfa2e3a71d 100644
--- a/drivers/gpu/nova-core/gsp/commands/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/commands/gmc.rs
@@ -136,8 +136,9 @@ impl MessageFromGsp for GspStaticInfo {
     /// # Errors
     ///
     /// - `EINVAL` if the payload is not a whole number of NVKV words, if the stream is malformed
-    ///   or omits a required key, or if GSP-RM reported no framebuffer region.
-    /// - `ENOMEM` if the words or the decoded regions cannot be allocated.
+    ///   or omits a required key, if GSP-RM reported no framebuffer region, or if the FIFO engine
+    ///   count or indexed entries exceed the supported table capacity.
+    /// - `ENOMEM` if the words, decoded regions, or FIFO engine IDs cannot be allocated.
     fn read(payload: &mut SBufferIter<core::array::IntoIter<&[u8], 2>>) -> Result<Self> {
         let words = payload.flush_into_kvvec::<u64>(GFP_KERNEL)?;
 
@@ -157,6 +158,7 @@ fn read(payload: &mut SBufferIter<core::array::IntoIter<&[u8], 2>>) -> Result<Se
             bar1_pde_base: reply.bar1_pde_base(),
             usable_fb_regions,
             total_fb_end: reply.total_fb_end().ok_or(EINVAL)?,
+            fifo_engine_list: reply.fifo_engine_list()?,
         })
     }
 }
diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index 9226aa43a998..a44910c3c369 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -25,6 +25,7 @@
             Accumulated,
             Encodable,
             Encoder,
+            Indexed,
             Key,
             Required,
             TruncatingArray, //
@@ -370,6 +371,49 @@ pub(crate) fn new(ctx: &GspBootContext<'_, '_>) -> Result<Self> {
 
 // Decode:
 
+const MAX_FIFO_ENGINES: usize = 256;
+
+/// Bit mask for `NVGMC_SC_ENGINE_FLAGS_IS_HOST_DRIVEN`.
+const ENGINE_FLAGS_IS_HOST_DRIVEN: u32 = 1 << 0;
+
+/// Host-driven GMC engine IDs in hardware FIFO order, including any repeated IDs.
+///
+/// # Invariants
+///
+/// The list contains at most [`MAX_FIFO_ENGINES`] IDs.
+pub(crate) struct FifoEngineList {
+    gmc_ids: KVec<u32>,
+}
+
+impl FifoEngineList {
+    #[expect(dead_code)]
+    pub(crate) fn gmc_ids(&self) -> &[u32] {
+        self.gmc_ids.as_slice()
+    }
+}
+
+/// A FIFO engine count that fits the supported tables.
+///
+/// # Invariants
+///
+/// The count is at most [`MAX_FIFO_ENGINES`].
+#[derive(Default)]
+struct FifoEngineCount(usize);
+
+impl TryFrom<u32> for FifoEngineCount {
+    type Error = Error;
+
+    fn try_from(value: u32) -> Result<Self> {
+        let count = kernel::num::casts::u32_as_usize(value);
+        if count > MAX_FIFO_ENGINES {
+            Err(EINVAL)
+        } else {
+            // INVARIANT: The count was checked against the table capacity above.
+            Ok(Self(count))
+        }
+    }
+}
+
 // Should decode with UnknownKeyPolicy::Ignore.
 nvkv_decode! {
     /// Schema for the `GSP_INIT` response.
@@ -380,6 +424,9 @@ pub(crate) struct GspInitResponseSchema => GspInitResponse {
         fb_regions: Accumulated<FbRegionSchema>,
         bar1_pde_base: Required<Key<u64, 0x1020>>,
         vmmu_segment_size: Key<u64, 0x1050>,
+        fifo_engine_count: Key<FifoEngineCount, 0x0500, u32>,
+        fifo_engine_gmc_ids: Indexed<u32, MAX_FIFO_ENGINES, 0x0501>,
+        fifo_engine_flags: Indexed<u32, MAX_FIFO_ENGINES, 0x0502>,
     }
 }
 
@@ -391,6 +438,9 @@ pub(crate) struct GspInitResponse {
     fb_regions: KVVec<FbRegion>,
     bar1_pde_base: u64,
     vmmu_segment_size: u64,
+    fifo_engine_count: FifoEngineCount,
+    fifo_engine_gmc_ids: [u32; MAX_FIFO_ENGINES],
+    fifo_engine_flags: [u32; MAX_FIFO_ENGINES],
 }
 
 /// Copies `src` to the start of a zero-initialized array.
@@ -461,6 +511,25 @@ pub(crate) fn total_fb_end(&self) -> Option<u64> {
             .checked_add(1)
     }
 
+    /// Collects the host-driven engines in firmware FIFO order into a heap-backed list.
+    ///
+    /// Returns `ENOMEM` if the engine ID storage cannot be allocated.
+    pub(crate) fn fifo_engine_list(&self) -> Result<FifoEngineList> {
+        let mut gmc_ids = KVec::with_capacity(self.fifo_engine_count.0, GFP_KERNEL)?;
+        for (&gmc_id, &flags) in self
+            .fifo_engine_gmc_ids
+            .iter()
+            .zip(&self.fifo_engine_flags)
+            .take(self.fifo_engine_count.0)
+        {
+            if flags & ENGINE_FLAGS_IS_HOST_DRIVEN != 0 {
+                gmc_ids.push(gmc_id, GFP_KERNEL)?;
+            }
+        }
+        // INVARIANT: At most one ID is retained per input slot, and the input count is bounded.
+        Ok(FifoEngineList { gmc_ids })
+    }
+
     /// Returns the BAR1 page directory entry base address.
     pub(crate) fn bar1_pde_base(&self) -> u64 {
         self.bar1_pde_base
