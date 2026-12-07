Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B14F606A330
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:03:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DJzCXYup
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 662D110F556;
	Mon,  7 Dec 2026 18:03:47 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010030.outbound.protection.outlook.com [52.101.85.30])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C89D10F54E
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:03:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nlS1c5OK2sAnCrG8uBepNc8gx0klA+wMDW2GiChoRhawr4yTbzCO9/wBh4TrMjlju3CTDoQmSfT/57IA4fsAo4Ht1NOkS2OORnEl197Y/kxYyyVcadXYpJwgxGxjRvULE6OiwtUE0CQSqjQWVfcWUZ0g8C2PFxJS6G/yCS+g+wnAedBG3wHGOROuA3TDD6Yb9CXKUgUJGXMxgwkRi6Ljp0kuJXLB+5pgGFeCcKJwXIPvSpP1AMpoh/8yiNFzsElkhoXDq3fQVTBBPlBABSkYX7nSHu2+my/LDq8uXy5AeSRYkXUEymRjfMiUYuH9ewgzz5pJtDPUb29ChrhTEQphRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CP9tekESdlxqiVZZFrX/gNgb8AbwliVQZ4gi351yVb4=;
 b=Sy08+Oo+gDk3zceuxqnGP1thKL8uytyiFHFuo3BCvI6Pjs3XFMc+6gDW/pafthqaOEKrHRCrfCKYWJKbI96PtytpZr/0BVgzKeaqpJhyd0/7X7LIIa0ClXNuHNBhZLgLoovcSMSUnXsq2nYqZPjMsVEC9Sk3H2xELX1R9y/vgXsuXF5k/FYc6pyfQE0MRrYRDJysLaangPt98xhSYRKkT8DTJP5cWwcnhrK55XiyBeP10IhukCafTtkLsQRmBmOcxm61bfZKSKWoUYGz2QIlXCyZWZeul8HBdw9R8o3TCz/Z5HErqKNBqsgxgsyoLOJQFvpwBUgYyaupEACZ0/GkiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CP9tekESdlxqiVZZFrX/gNgb8AbwliVQZ4gi351yVb4=;
 b=DJzCXYupeyDQy0+SFG+4xgYWTQAGi94BthPnXO4VCNTZUKxDHzqwI7/pLX6RLgQgQrBa/YWjO5+mEgjV+xY2JsczgaqYxRqSNZI+xbNt20zS1I0Q8IJmIw/eHzuOEq4zX9xZUKI0R12ug3vmb+UCYHwOTwl26/mAae/7ORdnrzNPgiIX2NMRdgliS5pGHf6MVPdvBbNN/P1NexGImRLlWPjyFNHW6mKXq65VWdHWS1fjaB2oKGTOf/KD1m+PfhxHheFiDO9Qwd4LXzKsB4OmCZFywLRy/nOdQDMKk3w1+Jq05N8R064/fLMw8IFr2GPXqJz017GBSe0Bc7ja52Xt5Q==
Received: from PH7P220CA0111.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:32d::35)
 by SN7PR12MB7909.namprd12.prod.outlook.com (2603:10b6:806:340::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:03:32 +0000
Received: from SJ5PEPF000001EC.namprd05.prod.outlook.com
 (2603:10b6:510:32d:cafe::14) by PH7P220CA0111.outlook.office365.com
 (2603:10b6:510:32d::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 18:03:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ5PEPF000001EC.mail.protection.outlook.com (10.167.242.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 18:03:29 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:02:57 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:02:43 -0800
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
Subject: [PATCH v7 05/34] gpu: nova-core: gsp: decode the FIFO engine table
Date: Mon, 7 Dec 2026 23:30:44 +0530
Message-ID: <4e0539d02d90c901b3d2913a2f203653e2772f42.1796642647.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EC:EE_|SN7PR12MB7909:EE_
X-MS-Office365-Filtering-Correlation-Id: 121aea18-b300-47cf-d7a8-08df548c665b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|82310400026|36860700016|23010399003|1800799024|11063799006|6133799003|261009223027099003|3023799007|22082099003|18002099003|56012099006|261102123227099003|261022075727099003|261021123027099003|261022105027099003|261028144727099003|261026140227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: aIRaQpEEdEDazWVVcKmqz1xIT+tdHlwGHR+NJfZ6QZnBb7cphYtjknf39Li3C7Yv86UR1913Ozi5Vk0awg6KCSiEYC8/FYseiQI39wkKA37ALTh1Q2YA6YDhCOjYw454KKQn5wTV9OE8hwJomHpM2H7v5QAOphv7D9SJwbRonlFxNg+zqQHwq1d9XH5IyHdhP8G0WCAYx1afZmZpHzz7eT5cf+GlACoQDBlI24YEICt8jz6FWWbFkbhG58dfGDybMvdvYMEye7GUj7pjSI2Wvqa8ENzbD26M6BJmLoCK65EwS8neBaBuuWAPHRBgm/zR61DJuA6hpJ8SFPL7wVrwoIy9ScmV+F5u+djP9iU+g877sVFcd8gJm4ZeJhBDUMzQDjwsM4MbLCR6pakKyINfG4nNaQn92UES6gFg56xKkL5uxqD6GbXeMZTmmD32VoKo90nK+OdYt6SejgI16ClNllB83hiSUPeE3ZYgvNDoUt8smV0VZNLw56Rrqc4qHQ9+PyLbDfIHk/PG8KX+eji33SrlX6UcQLzXRlBbggzNlx8W4I6i/nlm6GG2KsnOQmBpQiGv6nEhlIlcwfm59bJIgtm82JZYeo7PsyUxoe7IfNZeosOslvISKB9OfyylNp1RH47dcXA9Qp2FWjotYHyGPMVvMtH/+kgTadXAt655AKfNSmyY+HqqeRPuP/rAL0u4Dsnq0Q39Vzd+5h2535+vcA==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(3023799007)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022075727099003)(261021123027099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 3VRUCy4bWJqbRXlpF4QI6N4lYBPk0EBt1T1+3FUFD1/b6TR7/yaqDtYk4BTZbzKhN8uybJIrmzgcahLpGIrERRUphk0UomukQXic3FJe9LZ3h0Hl/9Sa6RzY0S6sM0sCoj1nVUrqq2H6uN6ikT5pkBbUvMCJnTwY7wUQan4LyDHJsiK04mWbMaaNhF8xO83SETmdljmaPdQqTpKqrC8HfxDp7Sitpr6/YGkdRNpMub2utiO+BkjkTfap5gCE8sZa6uKGAeIl/+Qx6L/c/IR6J4o0+vPuPTBMBPgR2LU7/C4YIZmcP7GKHWSCFuwhLpNnCJcrru5oMEtSFwKt8GhfraxCXQLlJsc2IYHHJz8TF+V1/X5mKGmcI7wkT7oL60x6pMsEzy6PqN5zaAujkZe9gctuFagUwPfgu8UWv9dStR1fbhm2N1QrFjh5bQMwyej8
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:03:29.9077 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 121aea18-b300-47cf-d7a8-08df548c665b
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EC.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7909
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
 drivers/gpu/nova-core/gsp/commands.rs     | 10 ++++
 drivers/gpu/nova-core/gsp/commands/gmc.rs |  6 +-
 drivers/gpu/nova-core/gsp/fw/commands.rs  | 70 +++++++++++++++++++++++
 3 files changed, 84 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/commands.rs b/drivers/gpu/nova-core/gsp/commands.rs
index 985cfc2a958e..64ccb50b0cc0 100644
--- a/drivers/gpu/nova-core/gsp/commands.rs
+++ b/drivers/gpu/nova-core/gsp/commands.rs
@@ -11,6 +11,8 @@
 
 use kernel::prelude::*;
 
+use super::fw::commands::FifoEngineList;
+
 /// The static GPU configuration, which GSP-RM reports in reply to [`GspInit`](gmc::GspInit).
 pub struct GspStaticInfo {
     gpu_name: [u8; Self::MAX_GPU_NAME_LEN],
@@ -23,6 +25,8 @@ pub struct GspStaticInfo {
     pub(crate) usable_fb_regions: KVec<Range<u64>>,
     /// Exclusive end of the FB physical address space.
     pub(crate) total_fb_end: u64,
+    /// Host-driven engines in firmware FIFO order.
+    fifo_engine_list: FifoEngineList,
 }
 
 /// Error type for [`GspStaticInfo::gpu_name`].
@@ -63,6 +67,12 @@ pub fn gpu_short_name(&self) -> Result<&str, GpuNameError> {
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
index 27bd67fbe93e..83020dc4c2cb 100644
--- a/drivers/gpu/nova-core/gsp/commands/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/commands/gmc.rs
@@ -144,8 +144,9 @@ impl MessageFromGsp for GspStaticInfo {
     /// # Errors
     ///
     /// - `EINVAL` if the payload is not a whole number of NVKV words, if the stream is malformed
-    ///   or omits a required key, or if GSP-RM reported no framebuffer region.
-    /// - `ENOMEM` if the words or the decoded regions cannot be allocated.
+    ///   or omits a required key, if GSP-RM reported no framebuffer region, or if the FIFO engine
+    ///   count or indexed entries exceed the supported table capacity.
+    /// - `ENOMEM` if the words, decoded regions, or FIFO engine IDs cannot be allocated.
     fn read(payload: &mut SBufferIter<core::array::IntoIter<&[u8], 2>>) -> Result<Self> {
         let bytes = payload.flush_into_kvec(GFP_KERNEL)?;
 
@@ -183,6 +184,7 @@ fn read(payload: &mut SBufferIter<core::array::IntoIter<&[u8], 2>>) -> Result<Se
             bar1_pde_base: reply.bar1_pde_base(),
             usable_fb_regions,
             total_fb_end: reply.total_fb_end().ok_or(EINVAL)?,
+            fifo_engine_list: reply.fifo_engine_list()?,
         })
     }
 }
diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index 06dccfbaa4a5..d67a79869eef 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -22,8 +22,10 @@
             nvkv_decode,
             nvkv_encode,
             Accumulated,
+            DecoderValue,
             Encodable,
             Encoder,
+            Indexed,
             Key,
             Required,
             TruncatingArray, //
@@ -322,6 +324,49 @@ pub(crate) fn new(ctx: &GspBootContext<'_, '_>) -> Result<Self> {
 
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
+impl TryFrom<DecoderValue<'_>> for FifoEngineCount {
+    type Error = Error;
+
+    fn try_from(value: DecoderValue<'_>) -> Result<Self> {
+        let count = crate::num::u32_as_usize(u32::try_from(value)?);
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
@@ -332,6 +377,9 @@ pub(crate) struct GspInitResponseSchema => GspInitResponse {
         fb_regions: Accumulated<FbRegionSchema>,
         bar1_pde_base: Required<Key<u64, 0x1020>>,
         vmmu_segment_size: Key<u64, 0x1050>,
+        fifo_engine_count: Key<FifoEngineCount, 0x0500>,
+        fifo_engine_gmc_ids: Indexed<u32, MAX_FIFO_ENGINES, 0x0501>,
+        fifo_engine_flags: Indexed<u32, MAX_FIFO_ENGINES, 0x0502>,
     }
 }
 
@@ -343,6 +391,9 @@ pub(crate) struct GspInitResponse {
     fb_regions: KVVec<FbRegion>,
     bar1_pde_base: u64,
     vmmu_segment_size: u64,
+    fifo_engine_count: FifoEngineCount,
+    fifo_engine_gmc_ids: [u32; MAX_FIFO_ENGINES],
+    fifo_engine_flags: [u32; MAX_FIFO_ENGINES],
 }
 
 impl GspInitResponse {
@@ -396,6 +447,25 @@ pub(crate) fn total_fb_end(&self) -> Option<u64> {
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
