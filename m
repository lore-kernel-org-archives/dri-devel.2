Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16017606A698
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=A1PWYFV7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7F33610F56F;
	Mon,  7 Dec 2026 18:07:52 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012048.outbound.protection.outlook.com [40.107.209.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C28210F571
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:07:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A+Fr4Pm7iPpYq6vACCLCh8Ev2QQq8uoAh07iUrAyXTkoJTt8vwYsety1VBn9YQwyHgwjR+swe+YZsZ1bidtzUTgSKu3nYJ7vlu72rzUG1iRobz05wnQTeI4OnDMpvBFkGD80QES57Mxck33GIlT52dlqRmxmoPEFoIdyNhvepZrvYuCz1yDlArSIanv6lsihSv32ZmuFe3KHBW2TTtE8NvChnT/ChLmBC1ydyN02Nkm71CLEipUKyLu4SL+K3uVHCIac9uV9XZjgI6aHoullABgttVmqHTnFqkOa4FA11iGKY7+O3qj0mbcQp+mdOGvqNJUNCGlt/e8DR5KDF9YMcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nZlInpp1CKphgQ4oRrAd3RIZ2tGzCBtIzFKF8F5J1II=;
 b=wSRCzOJwLlreIV08265TJAVuBv9jghSiZsbotHuPmrwBJznMkOSU5946/YABOzsIlJKpO0PlCg64PQCSmFMTXoI2OHIhFKBuNOY8GMSWcNe2o3EtlLBRwR/DXXekYXEXmQiuJPRJJNfz9uhxtbCAl3RxqrSqaUljGjodiZ95yff/2AAUuEoSuIPC9CO8qpEjThklyPQucGMwFdpZSrM7167w3JWbRhVugfUxCx7yqW24zXq6hnqPi7xtB05gdLPbzcg7Jy/mWVsU1Jb8IHdMVEALr6ifJ6k8Pz/36H4634VyJ7pOiTVZtninNbsCSSoJLTKyBLQrV/f8Lfm9w6ubxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nZlInpp1CKphgQ4oRrAd3RIZ2tGzCBtIzFKF8F5J1II=;
 b=A1PWYFV7x8oaDsaal8B+YetevqvhU6qg4Q9L5tz/etorE7QP0rBkVwmS/Js5ooO/KzbJNiW4KHmUllHcon5aE8vUiVKzi7F0M1OfeEf6oRhkEgj5sbZyKeUko6c0o3I4Tx76ulyWtgLBN0bBg54gbarT537/ABwgbXs5o6FcF5w1r9ZU92XKbG4LZmRzqj/cl+XNoI2TH0qzG1yirH+/70cVwpa4G05fAQAr9/lBQfm/NQwDJmWW4+66RPWoL7laWLRS4JRBgT/L0asuKgMNMAEc6A/JCoeDp4W056cSi5LxVh1fSE19Op3Uz37A3bCPnHa1IJyLxeYPymg0E3HInA==
Received: from BL1PR13CA0003.namprd13.prod.outlook.com (2603:10b6:208:256::8)
 by BL3PR12MB6474.namprd12.prod.outlook.com (2603:10b6:208:3ba::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:07:39 +0000
Received: from BN1PEPF00018073.namprd04.prod.outlook.com
 (2603:10b6:208:256:cafe::7e) by BL1PR13CA0003.outlook.office365.com
 (2603:10b6:208:256::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.9 via Frontend Transport; Mon, 7
 Dec 2026 18:07:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN1PEPF00018073.mail.protection.outlook.com (10.167.245.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 18:07:39 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:07:06 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:06:52 -0800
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
Subject: [PATCH v7 23/34] gpu: nova-core: vgpu: encode vGPU boot requests
Date: Mon, 7 Dec 2026 23:31:02 +0530
Message-ID: <329a0926f3e7a4704a6dc73c25d7c610e5ebce42.1796642647.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN1PEPF00018073:EE_|BL3PR12MB6474:EE_
X-MS-Office365-Filtering-Correlation-Id: 8500f124-9b42-4998-03a8-08df548cfae8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|7416014|82310400026|22082099003|18002099003|261102123227099003|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: ez17c8SBWYsVp8AAo5+9Xev4ipgfklYZ71xjA/XmeHHwNETusqX/1MCl7VHohYUuvXNBxgPKlgtpDVt61c+NrXXJMai8tNdRHg1ZrqyQv+2IzEiMwzid6JSSpLxikPVV6O+zGEZ7byqGeMv9GQK43/4c2so3HKH7ekK/Rncm5E4CvigH4dT9++HYrGMZnoH2gCetU0KZ06aGyJvVHeqlVLR8OBRpLUGfUEXswwi2UUjq0wd6yl5KOXlJ1dhzH9F10RWYWpCE/DvAjd4x/5YmTVAp+gZIEUEe3cSwQzCJbknFD1+AOOZrud2Z2fg/bdmeGoeEgciidsuHP52xwx7pWWWNoZHobzPkDuisIzg9oiaPvMglhpSIVLQ6bhpC7XTkWtSj9y5GebsxO47onpJ3A+x0ETH9AAsCXSgl6FIFZuFun9IUAZJWOiWlCRhqxE5WhvK+3vhDZX03uPvFSNuwK/BpVkFP1C1N0wEod9VZMqEHf84Bi+y8cK2APYvfgeiocACKxUGQcQfW7LagLsTCORZyFNsf1iEGVzS7xY5voi0mmpXhFRwVs+rFbeBc8zO/75YUN7XlCxy8YvaGvGyTe/vCD3aU7R+5BnVUSFZNbpmd6Nl7m8PwUXwFUFVSG0X/rC36jTMvostuzvYLaPaisDQFr+knBPYb8w/l7W1ehcFcVa2pAlKuuPx7WC+yIUaB9xvq6BBIYcA508pbGEzhIg==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(7416014)(82310400026)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ASBbG4a0CScqRL5rIwkzi5lyz3U6pAnV1JYgXvnhWPjqQd4Sx9t8NeDPKYy+B/VA+pU1GpkW/tGknzECvb8tzDagk1KUx2p+mwrKcSfRgUplrHDvnw6dXkttyZzRSoJ/mLNW/rEZjSowK0fBeha/a7nFYSRW0+e4Dmfv1h5QtcE0lgES0iHC8XbN6T/tH249aZUtpDc4kykZ2sV1FtiJugQSTjJvALWlYnZ7vemAREaIQ/qLO/hfe/ywMlF9lb2jb7gNPK9BHwqvX8HGymIOqKLyiDif7Hl8/iB/Ro0uTW/W7POztjHBXHrFaOB79EZ7g+b1A6hiLrRgbq96s/6+3UgfZfvx1TX9Xx+YZDBCsKUz+oa8MQeEb3nErLI24PNzR1Bwl2ipxwYF9q89t38Jwfm7k1qiyQnVZjFp76CvkkY+Qs1rdQG3mPdEZ0kHCvDe
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:07:39.0106 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8500f124-9b42-4998-03a8-08df548cfae8
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BN1PEPF00018073.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6474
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
