Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5056606A33A
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:47:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=eCuz5yDb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 017E810F03A;
	Thu, 17 Dec 2026 18:47:17 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012031.outbound.protection.outlook.com [40.107.209.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4997E10F040
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:47:10 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Hi3ooi7I5a7cDocJ/9jC07n5IUjyaRuIogrxEOFXrAvAIWDbSmQhJUxwhEXkdfcUfmxFaf4RaBnIsPlZCYZIKvpAEoAIqTghLJGti4ErEsQJRYG4fC+sQT9WOBrsawj/8Bub7JSbzE8k5PNgzv/4d+nzzloC1tc794lU5ktf3kBa1WvbNwm+gFRRbAhjZEQLOuQS/jznZvtU8Kzt8r23W+76PuVA3/TD8KZNQSWuEj3/MVoIqG6+nyccmQRjBB/lNoKBX/scOMFN1+E3f9hnwEeMVw9ECOBmsu7qmSoeAoEVvW+/8eXQKxuhvYkqXaMubR5HFdF/Jn4Jab/WcHobmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nUEodF86Qz3mDTiMCqkvoa7+OGCas5iBrk6ggbROySI=;
 b=ASE9yxL/nPm84zObWbQqSM+EaPza+POQNml4mdFq/IVE774NrBaRZS+zioOA53/BN3QlcdEFyIRu25+m8briUm4kD852+liZJMtLsktJv4O8rpSUxcsUEAf1GIrIC4OnxmSIP2V5p7sJm2Td3In1iUp7ZxyQAu8iu+JIQjDtsIVOMEoecuoq3XxK7VFXEWH7aJgVRt5iZiCSSUqnPHsECFNDm0m039xMsIduHNPHRfimjOoUBs/YFk71mj8KvZ+34yZAImN572Vpsz6MzcQ2OH61x6IPXeHRzQnC7YJX2VyARY1EnhiWw3qhgIEbpfZejZIqiBrLujiHh4AjwrHzHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nUEodF86Qz3mDTiMCqkvoa7+OGCas5iBrk6ggbROySI=;
 b=eCuz5yDb2PhyJr10fMMFeegU0Lyt+RbwuyV4+85n6zsmcLOLOe6arwGOFaATKT5MTlxsC42NXBLs5ZYzV5CvN4x5AAPyPDNP8UXINqlr9NGPGijpq74Ahb0upfy1hltl8JrgErVpofXsnqtQb+FtKPHdKB9b6qOmh/6Ln3tw/U4c2OeTJyX9R0heC0VAiVyCEb8w0nSCE5i9ThvHxShStdFf7/w9mseaeyi83t4UHTh8emMzu3mMjuHwe/4n/vmZUe7X3HF0AgfyEt75UQ+gWJMkOt84Txb1FlgvGrBxT1VfOQoE9pEzC2qByiUprHpaLuK2/wS3suE/9IyjUEnFuQ==
Received: from CY5PR22CA0069.namprd22.prod.outlook.com (2603:10b6:930:80::15)
 by SA0PR12MB4462.namprd12.prod.outlook.com (2603:10b6:806:95::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 18:47:01 +0000
Received: from CY8PEPF0000005B.namprd21.prod.outlook.com
 (2603:10b6:930:80:cafe::19) by CY5PR22CA0069.outlook.office365.com
 (2603:10b6:930:80::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 18:47:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CY8PEPF0000005B.mail.protection.outlook.com (10.167.247.25) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Thu, 17 Dec 2026 18:47:01 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 10:46:31 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 10:46:16 -0800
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
Subject: [PATCH v8 04/32] gpu: nova-core: gsp: decode the FIFO engine table
Date: Fri, 18 Dec 2026 00:14:12 +0530
Message-ID: <e5067fa07bec046f9373fe2cd7c652cf3e9f1f91.1797530386.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CY8PEPF0000005B:EE_|SA0PR12MB4462:EE_
X-MS-Office365-Filtering-Correlation-Id: 556c6fbc-e717-4685-39a7-08df5c6e231a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|7416014|376014|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: iYaTjmR8Yx1wsEEEPJM3JaRKiFuwdFdgW14vvZfpHuY7GZNK7I721ohlhAx3hVH7d4j6q6bLR+Tzpscj2KnlIDzhmaG3LpGRQI4mKiYpHn+2/ofzVD19ySIrIR99iGi4GXiojccgnfMOWV1yypAAapoHrDscSYyOPGneWBtHddD5rTppHl+a089JRK9mD09xZsVx8jVh7lxFWZ3e08quJKeHUHumXeImHS6v+57G0ZQbKdHjmzOidQlwrectXFCUjWUVUOulRIlW7/obWxHO99cTAygcOUjbqWyWB7hVOkcjAKlOTNzR+I50gE8/vnqfQcZnf0mlmZ4VmL9o9YGzydLMJjUav+bDGJAOXgIs7k5KB/FnDVMI+1+wiXxE4YW67L/cFCfQlc4hPqkf1LDZdfcgJDWW6n/wWdxgrlVoHbjh+Ng/lorvKFOdxhdIGRvrLrxgV+zR/CpXIgqP7WjBh68gdnlQgaR4qP2v23nDOaJv94F0vz86hMX72rcOPc+qM0oAJCMlLjpVTuoXYMxlzNEDrjuAuA5yRRHdaZ098qcF6NVgnL2erT+po0QC9gC0GcEZCl+mwol1UzWeKMLk0vGPyLP+edCA+hjiHO/+KUrBlANEcmh/7WT1xlcXiL6ce/HIqVawXG84xdV7VotgHD1xq9MhmqPNd+8+lYCXFihb5Hlgs7SBy6tBfWIL8Nfy9w+RzjmIfI+8S8CYdNWSdQ==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(6133799003)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: pv8EbDTDH8siJO9vgO+iOzcHhb+2rjDRP5A/nRi1Gi0felwXyn1n1GxvRDfER9l2JlXWspBWEf0GGXMAfzWXAWNA7AQNSuaF0MbfnS3NyU8NnKk21ow7rBbvl39+erVLY4MKAR3X5RnvNwphuMO84uOfsNHj9heFdiHHGpHQkJmBp26MBj0ZH/mR3r4bYU6nfjo+RSdfaXGRxEw89SQXLFBp2dP7U4hPYSdEN0b69eW4WQ9h+Gvj/PszXaQNn7qoCe2IR7bFCaAUCprXIAQmcd0dBLRAY9fqBRaHzZC8AxFjzB9CJ/HNXy09J5exk/w/xs+KmO4IA2tKkd3T3A8BHamEd0y/z/85s3xkq4VWoAqc1BaNsq3FIZZe6S4ePa1xYjDIG7IBKkZ4hvw3/ACgf1RuEEMpX3He6Vh/XX5r1VwdA4ppPqHPQtQbh2OoU/ns
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:47:01.4283 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 556c6fbc-e717-4685-39a7-08df5c6e231a
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: CY8PEPF0000005B.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB4462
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
 drivers/gpu/nova-core/gsp/fw/commands.rs  | 70 +++++++++++++++++++++++
 3 files changed, 83 insertions(+), 2 deletions(-)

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
index 110353bee94e..bf790962bf55 100644
--- a/drivers/gpu/nova-core/gsp/commands/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/commands/gmc.rs
@@ -137,8 +137,9 @@ impl MessageFromGsp for GspStaticInfo {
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
 
@@ -158,6 +159,7 @@ fn read(payload: &mut SBufferIter<core::array::IntoIter<&[u8], 2>>) -> Result<Se
             bar1_pde_base: reply.bar1_pde_base(),
             usable_fb_regions,
             total_fb_end: reply.total_fb_end().ok_or(EINVAL)?,
+            fifo_engine_list: reply.fifo_engine_list()?,
         })
     }
 }
diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index 8dda7f98df15..482cb14c1474 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -23,8 +23,10 @@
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
@@ -371,6 +373,49 @@ pub(crate) fn new(ctx: &GspBootContext<'_, '_>) -> Result<Self> {
 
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
+        let count = kernel::num::casts::u32_as_usize(u32::try_from(value)?);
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
@@ -381,6 +426,9 @@ pub(crate) struct GspInitResponseSchema => GspInitResponse {
         fb_regions: Accumulated<FbRegionSchema>,
         bar1_pde_base: Required<Key<u64, 0x1020>>,
         vmmu_segment_size: Key<u64, 0x1050>,
+        fifo_engine_count: Key<FifoEngineCount, 0x0500>,
+        fifo_engine_gmc_ids: Indexed<u32, MAX_FIFO_ENGINES, 0x0501>,
+        fifo_engine_flags: Indexed<u32, MAX_FIFO_ENGINES, 0x0502>,
     }
 }
 
@@ -392,6 +440,9 @@ pub(crate) struct GspInitResponse {
     fb_regions: KVVec<FbRegion>,
     bar1_pde_base: u64,
     vmmu_segment_size: u64,
+    fifo_engine_count: FifoEngineCount,
+    fifo_engine_gmc_ids: [u32; MAX_FIFO_ENGINES],
+    fifo_engine_flags: [u32; MAX_FIFO_ENGINES],
 }
 
 /// Copies `src` to the start of a zero-initialized array.
@@ -462,6 +513,25 @@ pub(crate) fn total_fb_end(&self) -> Option<u64> {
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
