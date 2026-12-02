Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21BEA606A325
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mQxKeitn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 75C1F10FF38;
	Wed,  2 Dec 2026 08:38:06 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010021.outbound.protection.outlook.com [52.101.201.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C628210FF38
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 08:37:59 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DjWYt2XWSNFXVLRBytxazEznL13ZyUOXR7HvLUi76dhI8Pv7dXZo9GYmlwRhG8uJGWs4ki4GcrJcvmHyw5GiFXJnPtzApauKUxU+n24LVEdO+Co9OfOOL1zXJLl+BE1gDjzArokJIjPc5Xunii4XmgMG81RfH3iGLvKKEUxNGDKeK6szakeHAPhV/8al1jZQ2cOC/iUqUteRBG7G6EMhSDDSSg1KnKIJHoe7VlKELcXzPPWHFCqlbfW2xFObPERfA5xubr0JJ+tzt5PLPtQDNUJMqHg7lzV59nWp5fT8FGBLomSL6foDKngWgVuPsGlnED4OyrprD7Qnw2zoUfuj2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nZlInpp1CKphgQ4oRrAd3RIZ2tGzCBtIzFKF8F5J1II=;
 b=EAmCOTjv0odC8lUv3D/6rZIkI1C7KjV8Hy/ruFVYsMgo0gYV5E9JqgNYZgnw0q9IQWinsTXzfM77Yhs+cAwgV5i7hlUZgkdixhuln9ey3GB1LzwiaDCPoss6GwDjV0etu5kj3af4GWIlB3jHf3VyS5vdsh7eU9jsJLOVOmssiuQGwYlyvDAbFQPrChNUwGdLVQ5KWxldJoARdA2SJ8sWOgJANaKSlKRhwDnVI2ysf5G3NVqVfAnuEzuCPktzLGQfUx8hip6Jd9M7k/q6ZPpehPCZfDRJ+XZAfWImCsEuryLOoxDdCPYb7bObFKCzZesHU0HdNcze3+PFana6kzjTnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nZlInpp1CKphgQ4oRrAd3RIZ2tGzCBtIzFKF8F5J1II=;
 b=mQxKeitnmjPy0ODnZvXeEFiftFkWMI9IuyIG0Krmr3rYG/u8i3MXDtfvmMS3Rl8hNcCx4pxPQzrm3t328AJlp6ULgRz4dBpfhogdKmBET6RDftTpXp+UbYCujLBtCTOSGm/fOjLQ362z2jR8ZLp7ns7baMGhPb5+PrMUlIB63qJB2gLkWe9/06vTsRd6HLP+E6KeVugAZWf6j/M7oMnAnqM5+TJsH2d0dNHzueYA3heDNTt50o1nQPesvsinxEoS+mxr829rqRIUVptsJO0l4oDWqOUR81WwlIniQnLC1vN8rtuZrS9hBV8aPCeQg4DxKwpw+OnJfneSa18zsJ75bA==
Received: from PH7PR10CA0006.namprd10.prod.outlook.com (2603:10b6:510:23d::25)
 by MN0PR12MB6224.namprd12.prod.outlook.com (2603:10b6:208:3c0::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 08:37:52 +0000
Received: from BY1PEPF0001AE18.namprd04.prod.outlook.com
 (2603:10b6:510:23d:cafe::37) by PH7PR10CA0006.outlook.office365.com
 (2603:10b6:510:23d::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 08:37:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BY1PEPF0001AE18.mail.protection.outlook.com (10.167.242.100) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 08:37:52 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 00:37:38 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 00:37:24 -0800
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
Subject: [PATCH v6 23/34] gpu: nova-core: vgpu: encode vGPU boot requests
Date: Wed, 2 Dec 2026 13:58:47 +0530
Message-ID: <c1fbcfda8c1fc0f6c30abc2013c93b42ba05e12c.1796191008.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE18:EE_|MN0PR12MB6224:EE_
X-MS-Office365-Filtering-Correlation-Id: 26bff17a-58c6-411e-0fd7-08df504f8dcb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|7416014|36860700016|1800799024|6133799003|22082099003|18002099003|3023799007|10067099003|11063799006|56012099006|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: uAeEgBmFy/JzTgfIC7xIbjlewbe1t0S8fAMF6povsh3igg4G8IacNmjU7L0p1ZveyToZomQvRhhG1xZqXKNrjIELp4E5qMXrB/XhmWx1mb62D7VTkjHhJremINNESctOeQcsNMput4V0uSuFPSiKNVPjItF0qZb0eFgQdDisN7zX+GRrYapPhCOo+R36ioU/DNomOTDcx+aWsFCemoQHIiuYqc828AUT8mFAiWv376ddDTGdEEinzwuFfwwr2Ol2PDl51LZ5VWSAPhxi3zW6jUEOYbJ6OOkiBZs2feQGzygGEZHhc8Fv1ZYppS3FuNF/AjVkQSvIIkhp7LR2qyWynL48OKnrWXDXFH25Z1ndKpicXqu2hIHr8wzFyBWvDFRBKInhaWeh7zN/8NCe6yTKY12dU62j9MsNXjMhft3OTAK1hnM0B6yPD3377mabtdu1LPRbIP6yHqSWcjJEtdmAzSNsmzPhb225NGCHiTv152kyYmZcxS4l98q3fs8XCp/UPvytfst33kiy36jIjrEin8R3AdaHyLFrcKla3nx9EqDDRr/UsAS/R3SMnCZhupvm8luzMDwxzBJOyJ0o5lZ0ARNeroG658DHIskrhgK7w+qDbU2xRJhV5Wu3+arbyX/zk2bu+Tyr9WSjQkmEbXl1I8EZXS6wZFXt6IVxhGjUJHqTxS5K00uQaKKSiTyY89Vp3/CMr8lilPmf9Sh5spCUDQ==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(7416014)(36860700016)(1800799024)(6133799003)(22082099003)(18002099003)(3023799007)(10067099003)(11063799006)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 5HWZBCIRzYL/Jj5ZoMYolvsV3iP5aaTwLRWu5ud5ffSQ4017CXkzm4HW1+DnIOuxJ/uzsUxgzTrOfuZhMyUW0IqY2Iss4UaD0RAStcgt4tvUhQ595kXGFkGHqhHjKEksDq8XG+tIuayNstCN7sBos2bm5RtNMTF9wPP+I3NkLcfs4TNdZC788qsISPL+y7Z7MeevC1obI+WlUnzIqwVWWmi9fdMhdYHcKGMVVcQSAHO5flSBfBvadmhBv8aDDGSezU4jlpIQANeerlsindCqNn+dZiWNyGogTjLAbu75cedMqs8CAkTOTcaY/6XsvwNYmGo8F2g0PqAk1b0aq5TMOVrQGRsg5B2WwPu8lWp8O8O8gv0FJiK7iil4lgULOtsDY3PD0pr3MVfG5Ne/XXJEKAZF2hbPYkzkkPD+j/d3EgCe3s8frM/TSp+vy5JJ/JwI
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:37:52.1170 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 26bff17a-58c6-411e-0fd7-08df504f8dcb
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF0001AE18.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6224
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

From: Zhi Wang <zhiw@nvidia.com>

The boot request describes a vGPU's identity, channel map, VRAM,
plugin heap and log buffers to GSP-RM.

Add the NVKV schema and encode it from a named boot description. Pass
VRAM region views so each physical address stays paired with its length
until encoding, and retain the control offset relative to the plugin
heap. Represent channel-map engine and index fields in their 16-bit wire
domains.

Describe one guest VRAM segment and the current whole-GPU,
non-SMIG resource layout. Keep separate MIG-RM heap fields zero for that
supported firmware path.

Co-developed-by: Eliot Courtney <ecourtney@nvidia.com>
Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/gsp/nvkv.rs         |  11 ++
 drivers/gpu/nova-core/gsp/nvkv/encode.rs  |  12 ++
 drivers/gpu/nova-core/vgpu/fw/commands.rs | 143 +++++++++++++++++++++-
 3 files changed, 164 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/nvkv.rs b/drivers/gpu/nova-core/gsp/nvkv.rs
index 5887a61af02a..0e8e14f98059 100644
--- a/drivers/gpu/nova-core/gsp/nvkv.rs
+++ b/drivers/gpu/nova-core/gsp/nvkv.rs
@@ -131,6 +131,17 @@ pub(crate) struct Array<T, const N: usize, const KEY_ID: KeyId> {
     vec: ArrayVec<T, N>,
 }
 
+impl<T: Default + Copy, const N: usize, const KEY_ID: KeyId> Array<T, N, KEY_ID> {
+    /// Creates an array filled from `values`.
+    ///
+    /// Fails with `EINVAL` if `values` is longer than `N`.
+    pub(crate) fn new(values: &[T]) -> Result<Self> {
+        let mut vec = ArrayVec::default();
+        vec.extend_from_slice(values)?;
+        Ok(Self { vec })
+    }
+}
+
 bitfield! {
     /// The op word that starts each NVKV operation.
     struct Op(u64) {
diff --git a/drivers/gpu/nova-core/gsp/nvkv/encode.rs b/drivers/gpu/nova-core/gsp/nvkv/encode.rs
index c6891c0441ff..c4578e3ecef9 100644
--- a/drivers/gpu/nova-core/gsp/nvkv/encode.rs
+++ b/drivers/gpu/nova-core/gsp/nvkv/encode.rs
@@ -7,6 +7,7 @@
 use zerocopy::Immutable;
 
 use super::{
+    Array,
     Index,
     IndexedKey,
     Key,
@@ -130,6 +131,17 @@ fn encode(&self, encoder: &mut Encoder) -> Result {
     }
 }
 
+impl<T, const N: usize, const KEY_ID: KeyId> Encodable for Array<T, N, KEY_ID>
+where
+    T: Default + Copy,
+    for<'a> IndexedKey<&'a [T], KEY_ID>: Encodable,
+{
+    #[inline(always)]
+    fn encode(&self, encoder: &mut Encoder) -> Result {
+        IndexedKey::<&[T], KEY_ID>::new(Index::new::<0>(), self.vec.as_slice()).encode(encoder)
+    }
+}
+
 impl<T: Encodable> Encodable for Option<T> {
     fn encode(&self, encoder: &mut Encoder) -> Result {
         if let Some(value) = self {
diff --git a/drivers/gpu/nova-core/vgpu/fw/commands.rs b/drivers/gpu/nova-core/vgpu/fw/commands.rs
index d1864d7ab530..286f9c1233a7 100644
--- a/drivers/gpu/nova-core/vgpu/fw/commands.rs
+++ b/drivers/gpu/nova-core/vgpu/fw/commands.rs
@@ -8,18 +8,157 @@
 
 use kernel::{
     alloc::ArrayVec,
+    bitfield,
     prelude::*, //
 };
 
 use crate::{
     gsp::nvkv::{
         nvkv_decode,
+        nvkv_encode,
         Array,
+        Encodable,
+        Encoder,
+        Index, //
         Key,
-        Required, //
-    }, //
+        KeyId,
+        Required,
+    },
+    mm::vram::VramRegion,
+    vgpu::Dbdf, //
 };
 
+#[derive(Clone, Copy)]
+struct SwizzId(u32);
+
+impl SwizzId {
+    const WHOLE_GPU: Self = Self(0xFFFF_FFFF);
+}
+
+impl From<SwizzId> for u32 {
+    fn from(value: SwizzId) -> Self {
+        value.0
+    }
+}
+
+bitfield! {
+    pub(crate) struct ChannelMapEntry(u64) {
+        15:0 engine_type;
+        31:16 index;
+        63:32 chid_offset;
+    }
+}
+
+impl ChannelMapEntry {
+    const KEY: KeyId = 0x1001;
+
+    #[expect(dead_code)]
+    pub(crate) fn new(engine_type: u16, index: u16, chid_offset: u32) -> Self {
+        Self::zeroed()
+            .with_engine_type(engine_type)
+            .with_index(index)
+            .with_chid_offset(chid_offset)
+    }
+}
+
+impl Encodable for KVVec<ChannelMapEntry> {
+    fn encode(&self, encoder: &mut Encoder) -> Result {
+        // SAFETY: `ChannelMapEntry` is a `bitfield!` over `u64`, i.e.
+        // `#[repr(transparent)]` around a `u64`, so the entries are
+        // layout-compatible with `u64` and can be viewed as a `u64` slice.
+        let slice = unsafe { core::slice::from_raw_parts(self.as_ptr().cast::<u64>(), self.len()) };
+        encoder.encode_array64(ChannelMapEntry::KEY, Index::new::<0>(), slice)
+    }
+}
+
+bitfield! {
+    struct VgpuBootloadOptions(u64) {
+    }
+}
+
+nvkv_encode! {
+    struct VgpuBootloadRequest {
+        dbdf: Key<Dbdf, 0x0001, u32>,
+        gfid: Key<u32, 0x0002>,
+        vgpu_type: Key<u32, 0x0003>,
+        vm_pid: Key<u32, 0x0004>,
+        swizz_id: Key<SwizzId, 0x0005, u32>,
+        num_channels: Key<u32, 0x0006>,
+        num_plugin_channels: Key<u32, 0x0007>,
+        guest_fb_segment_count: Key<u32, 0x0008>,
+        options: Key<VgpuBootloadOptions, 0x1000, u64>,
+        channel_mapping: KVVec<ChannelMapEntry>,
+        guest_fb_segment_phys_addr: Array<u64, 8, 0x1002>,
+        guest_fb_segment_length: Array<u64, 8, 0x1003>,
+        plugin_heap_phys_addr: Key<u64, 0x1004>,
+        plugin_heap_length: Key<u64, 0x1005>,
+        ctrl_buff_offset: Key<u64, 0x1006>,
+        init_task_log_offset: Key<u64, 0x1007>,
+        init_task_log_size: Key<u64, 0x1008>,
+        vgpu_task_log_offset: Key<u64, 0x1009>,
+        vgpu_task_log_size: Key<u64, 0x100A>,
+        kernel_log_offset: Key<u64, 0x100B>,
+        kernel_log_size: Key<u64, 0x100C>,
+        mig_rm_heap_phys_addr: Key<u64, 0x100D>,
+        mig_rm_heap_length: Key<u64, 0x100E>,
+    }
+}
+
+/// Identity, channel mapping and VRAM regions passed to a GSP plugin at boot.
+///
+/// Region addresses are physical VRAM addresses, including the log fields whose wire
+/// names contain `offset`. The control-buffer offset is relative to the plugin heap.
+pub(crate) struct BootloadInfo<'a, 'pool> {
+    pub(crate) dbdf: Dbdf,
+    pub(crate) gfid: u32,
+    pub(crate) vgpu_type: u32,
+    pub(crate) vm_pid: u32,
+    pub(crate) num_channels: u32,
+    pub(crate) num_plugin_channels: u32,
+    pub(crate) channel_mapping: KVVec<ChannelMapEntry>,
+    pub(crate) guest_fb: &'a VramRegion<'pool>,
+    pub(crate) plugin_heap: &'a VramRegion<'pool>,
+    pub(crate) ctrl_buffer_offset: u64,
+    pub(crate) init_log: &'a VramRegion<'pool>,
+    pub(crate) vgpu_log: &'a VramRegion<'pool>,
+    pub(crate) kernel_log: &'a VramRegion<'pool>,
+}
+
+/// Encodes a `VGPU_BOOTLOAD` request using the typed NVKV schema.
+#[expect(dead_code)]
+pub(crate) fn encode_vgpu_bootload(info: BootloadInfo<'_, '_>) -> Result<KVVec<u64>> {
+    let request = VgpuBootloadRequest {
+        dbdf: info.dbdf.into(),
+        gfid: info.gfid.into(),
+        vgpu_type: info.vgpu_type.into(),
+        vm_pid: info.vm_pid.into(),
+        swizz_id: SwizzId::WHOLE_GPU.into(),
+        num_channels: info.num_channels.into(),
+        num_plugin_channels: info.num_plugin_channels.into(),
+        guest_fb_segment_count: 1.into(),
+        options: VgpuBootloadOptions::zeroed().into(),
+        channel_mapping: info.channel_mapping,
+        guest_fb_segment_phys_addr: Array::new(&[info.guest_fb.range().start])?,
+        guest_fb_segment_length: Array::new(&[info.guest_fb.len()])?,
+        plugin_heap_phys_addr: info.plugin_heap.range().start.into(),
+        plugin_heap_length: info.plugin_heap.len().into(),
+        ctrl_buff_offset: info.ctrl_buffer_offset.into(),
+        init_task_log_offset: info.init_log.range().start.into(),
+        init_task_log_size: info.init_log.len().into(),
+        vgpu_task_log_offset: info.vgpu_log.range().start.into(),
+        vgpu_task_log_size: info.vgpu_log.len().into(),
+        kernel_log_offset: info.kernel_log.range().start.into(),
+        kernel_log_size: info.kernel_log.len().into(),
+        // The current non-SMIG firmware path does not map a separate MIG-RM heap.
+        mig_rm_heap_phys_addr: 0.into(),
+        mig_rm_heap_length: 0.into(),
+    };
+
+    let mut encoder = Encoder::new();
+    request.encode(&mut encoder)?;
+    Ok(encoder.finish())
+}
+
 nvkv_decode! {
     pub(crate) struct VgpuPropertiesSchema => VgpuProperties {
         // TODO: `name`/`class` required?
