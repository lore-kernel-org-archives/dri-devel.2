Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 317A4606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 14:00:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=E0Q0ZGba
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 85B0110F60B;
	Tue, 29 Dec 2026 14:00:07 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010044.outbound.protection.outlook.com [52.101.61.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB4AA10F60B
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 14:00:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=axl3NRavgPxUjiG8lXCI4LUI7r0jBPcbluGMqdGhyF5vxgh21d+DVLnt5qBFZfNceTtAWjEzxqapIkgBUfEyzWxkh0djqBtxB4M1XI0VOSkOkjJdN7YBzp6MShwzvrTptwAT8HtYLPB+J0VALZaiLo+H7XrQrXMt9fg0Ar1jUkB0srquP9GfAK5s7QiamQkJ66kP8hoYDNkEno5wMfgJvFgqBb/UH/7iG+ZcG/OINh/nfM3YnifXb6Fi5PHoLmrwV7Gm1moyZXOgA/DKGHE8xQ1nZzIq2ELI0loRpWe8QFjRF+QLSgDgWyxfdLND+gsQeOmhazZIeMpKoFpxEx2zeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5XyezrSyoQOhbzYCODu29MKt32Rw1p7Uax7emSoLt3w=;
 b=Bb+FIVYekWcrGDZdLhUBz/1kdmL0J+mtid2/YMDLOHOUdvGAvbM7WXYdjrTcuHN2z9HKQaRGu87Z/A74+Cf07nbst0PGJ5pw8Yr2mqbcsKbfa7WF97+5ZpJ/dzOwOD5VV5e/rKRa2KvKf1MILWJkFytuB251o03RJbDxUqSN86Aw0lQc9n3spoAW25Q5RQpCia7yX80uVdpDGyK3BR2tNSRikWHintMnOsB8pn0prlXLD7HQgkb4I35v6d5RMS8kI171JJ7vZ9xRIeIihEpUTYoQO5pl/vrx+8c2r7uuvmGvgqgQ2sG7ZpzeIK1lJJ/pnNtq3kzWf/NLOxS1tD+Htg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5XyezrSyoQOhbzYCODu29MKt32Rw1p7Uax7emSoLt3w=;
 b=E0Q0ZGbaWFAXLGJlWsiZ2ynEq50flUyK+wE1oD2u9BbOumlz3mkcXq8MbMSD/TacAV2rSroWRhgCRp5Ra7FUJJ8DT34/mDRtS6hQoCVu7hEm4b+jEPfeAfhCAeoAKHW3AB+Txi/XzApOQAVBG8qSlqO/C0kZZ8OgaFO8ixpL5yRc2QoM+pnfHhHeoCUPESiq/u+IXjgoMPfh8CGbrxPnDn/v9n/w8A1rR9rjqRRz/RpkbLMaqaQqvveXrjJ5MIw9v3utoTN+tyEp1Z7fmZbGPZwdNcDAxnmkU4nykA7BMo2moJtgmzpXyvZAQYo0C9EXS/MUtDMpQ1KleFCE8nWUhA==
Received: from MW4PR03CA0315.namprd03.prod.outlook.com (2603:10b6:303:dd::20)
 by SA1PR12MB8143.namprd12.prod.outlook.com (2603:10b6:806:333::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Tue, 29 Dec
 2026 13:59:52 +0000
Received: from BY1PEPF00026967.namprd05.prod.outlook.com
 (2603:10b6:303:dd:cafe::f) by MW4PR03CA0315.outlook.office365.com
 (2603:10b6:303:dd::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Tue, 29
 Dec 2026 13:59:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BY1PEPF00026967.mail.protection.outlook.com (10.167.244.151) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 13:59:51 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 05:59:34 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 05:59:19 -0800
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
Subject: [PATCH v9 18/29] gpu: nova-core: vgpu: encode vGPU boot requests
Date: Tue, 29 Dec 2026 19:24:11 +0530
Message-ID: <e800fe47cabb2f843ce93bf325f1e7ed55e24a74.1798550026.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF00026967:EE_|SA1PR12MB8143:EE_
X-MS-Office365-Filtering-Correlation-Id: f04d2bc0-44a6-4de6-39d2-08df65b4026a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|261223233116899003|1800799024|23010399003|82310400026|376014|7416014|18002099003|22082099003|10067099003|261009223027099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: gbDx04TwxkdlGiBrXR9fF1xCq9TiprdkDFB1IfgEmINtu+aRauD1kaCzaOJKyAXqpX5eVu5MhUVrlN/NXCAPK1Wa3t6UtMmJ5uM7I2ROZ7jUTFtKp03ClKowPrOzpFjWJhvVg9DdUVgDWofHfOR70eCxN5wl+yxaeqH/KDRBrFLUp5p03fDIt58XPoLKAqw/yu3an8ciP4RgYXv+q1GpXJsmhm6111de9Zekdj6OL+q/lvvf27RhILPGv4tnc+b4FrcWSIWnYAjxK+wCz2MoLRxfAQCyqQV8/t17dRtnY0HH6+3VIwHRRyVpZYMWxfOFsTlaYX1VNAV6BRdXxQeDrlcvOBiy6KeYpSzGFHVCTbtABArfTMiH0wm22DE/7zQP7Oc9JfOLUdc+u8xHyGv9VYBBbYAVrZKVh8kflebWwxPMPq13UTV6hD6kOqqG6J3Le3iNazewIzjY5GC0FjUYAecXw4/SwfLHPcgIa+DOzwO9XYPLLhzY5wbrwYtpdedc4X9twTVv2WmsdAciTS4qcP/wpecL5v0y+Tm6QlsWZlLWRRSDjl8Y3MtV4xmdsbSwqo0q0G3oFaVTV55+NxmBXfzQH24z/1I5GML0mgI/RiiwhYQMjr4T5lyBjAokj+oEpisAy5YE7Hdl0zQmUMyuhv2totG8C3g7x/8h0CRcMuLzvwEYsOFG1DUMZ8c3GjCNIr3paDq2kcXgMTj5ojOADA==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(36860700016)(261223233116899003)(1800799024)(23010399003)(82310400026)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261009223027099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: kmFn+IjD9qlbQk4zASHCSQfPp9J/G0poZQ4CNpXFPOxsJaxGshRv+eB270pi0/zoShEj7yB3N5dFBOuraX3L2uQ0zW1lu03Ew1n9ootAGcaOrMWnOZiq0RWgOhOTraAaP3wzgh4O17voPstYPpBNyYQEh0O0slEn4ukRk5JX4WlX/ebLqOgaxtT5YfEYCIUqSrETKiMQk/xi0ExsiUOhaUjT70UVcb9J4xTNuRAl/st31ZhrOw4oDwT2phnZNZFdfwMz5H1XJDQn2kWixQ8nL3wDUReSBTZVLyHywhO4cRABaEqm0Hpgpv+UF9ZeTHv9kZ+wkgZQ/L+rtcyc+7/m/0091gBz8Ov4PTrxr5pUSCCI4msGEKu4WlYofxIh/2TCjGO+F+CUpVa4RKq3gKYolQqaBL6T0IfK7atL+d99rA09jDIWq+Crf+K4oVw+Xku/
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 13:59:51.8691 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f04d2bc0-44a6-4de6-39d2-08df65b4026a
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF00026967.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8143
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
 drivers/gpu/nova-core/gsp/nvkv/encode.rs  |  11 ++
 drivers/gpu/nova-core/vgpu/fw/commands.rs | 134 +++++++++++++++++++++-
 3 files changed, 155 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/nova-core/gsp/nvkv.rs b/drivers/gpu/nova-core/gsp/nvkv.rs
index a2cafdecad9d..f9651f16fe55 100644
--- a/drivers/gpu/nova-core/gsp/nvkv.rs
+++ b/drivers/gpu/nova-core/gsp/nvkv.rs
@@ -120,6 +120,17 @@ pub(crate) struct Array<T, const N: usize, const KEY_ID: KeyId> {
     vec: ArrayVec<T, N>,
 }
 
+impl<T: Clone, const N: usize, const KEY_ID: KeyId> Array<T, N, KEY_ID> {
+    /// Creates an array filled from `values`.
+    ///
+    /// Fails with `EINVAL` if `values` is longer than `N`.
+    pub(crate) fn new(values: &[T]) -> Result<Self> {
+        let mut vec = ArrayVec::new();
+        vec.extend_from_slice(values)?;
+        Ok(Self { vec })
+    }
+}
+
 bitfield! {
     /// The op word that starts each NVKV operation.
     struct Op(u64) {
diff --git a/drivers/gpu/nova-core/gsp/nvkv/encode.rs b/drivers/gpu/nova-core/gsp/nvkv/encode.rs
index fa9e0421af79..63fee05fc1f3 100644
--- a/drivers/gpu/nova-core/gsp/nvkv/encode.rs
+++ b/drivers/gpu/nova-core/gsp/nvkv/encode.rs
@@ -9,6 +9,7 @@
 use zerocopy::Immutable;
 
 use super::{
+    Array,
     Index,
     IndexedKey,
     Key,
@@ -132,6 +133,16 @@ fn encode(&self, encoder: &mut Encoder) -> Result {
     }
 }
 
+impl<T, const N: usize, const KEY_ID: KeyId> Encodable for Array<T, N, KEY_ID>
+where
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
index d1864d7ab530..05e7b2f383f4 100644
--- a/drivers/gpu/nova-core/vgpu/fw/commands.rs
+++ b/drivers/gpu/nova-core/vgpu/fw/commands.rs
@@ -8,18 +8,150 @@
 
 use kernel::{
     alloc::ArrayVec,
+    bitfield,
     prelude::*, //
 };
 
+use zerocopy_derive::{
+    Immutable,
+    KnownLayout, //
+};
+
 use crate::{
     gsp::nvkv::{
         nvkv_decode,
+        nvkv_encode,
         Array,
+        Encodable,
+        Encoder,
         Key,
         Required, //
-    }, //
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
+    #[derive(IntoBytes, Immutable, KnownLayout)]
+    pub(crate) struct ChannelMapEntry(u64) {
+        15:0 engine_type;
+        31:16 index;
+        63:32 chid_offset;
+    }
+}
+
+impl ChannelMapEntry {
+    #[expect(dead_code)]
+    pub(crate) fn new(engine_type: u16, index: u16, chid_offset: u32) -> Self {
+        Self::zeroed()
+            .with_engine_type(engine_type)
+            .with_index(index)
+            .with_chid_offset(chid_offset)
+    }
+}
+
+bitfield! {
+    struct VgpuBootloadOptions(u64) {
+    }
+}
+
+nvkv_encode! {
+    struct VgpuBootloadRequest<'a> {
+        dbdf: Key<Dbdf, 0x0001, u32>,
+        gfid: Key<u32, 0x0002>,
+        vgpu_type: Key<u32, 0x0003>,
+        vm_pid: Key<u32, 0x0004>,
+        swizz_id: Key<SwizzId, 0x0005, u32>,
+        num_channels: Key<u32, 0x0006>,
+        num_plugin_channels: Key<u32, 0x0007>,
+        guest_fb_segment_count: Key<u32, 0x0008>,
+        options: Key<VgpuBootloadOptions, 0x1000, u64>,
+        channel_mapping: Key<&'a [u64], 0x1001>,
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
+    pub(crate) channel_mapping: &'a [ChannelMapEntry],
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
+    let mapping: &[u64] = zerocopy::transmute_ref!(info.channel_mapping);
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
+        channel_mapping: mapping.into(),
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
