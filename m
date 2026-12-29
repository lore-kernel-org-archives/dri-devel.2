Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40774606A685
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 14:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CwHLmBLC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A525C10F622;
	Tue, 29 Dec 2026 14:01:46 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010019.outbound.protection.outlook.com [52.101.46.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2280D10F620
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 14:01:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zD9CXFd5nBd119JA8y2j1jrANSL3YPVa/TxAECji/5wBE1g4Wt4TSLKcDxIxu7uGHJ4v1+ZaQ/X914doI7woL2yTm0+yRd1UDUJzBao7hivQu3O3vV4muoC2tvKs9L65HpT1anU0mTfvzCUUIzhcI5pcn+3WCfElcFegvn0TDCgNf9zUfcG2oQBk27K60rtRrrmLJ1LOS66ZVBjstM6vVJrpdxVKmartm5/O8EI5aXkSfNwhof5FRbVBFJFSLzGww5oPmBkriETEDUtO7/Ni70lWCGgQtdu4+pAw5D9mh9QP8NvfiJudpZKAuswbd6kLX7JEHDboOrF6H+2HxkoLGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6XrLm9KK2ctmut6rUWGvD3S4+EGv2awdmdpEIXmHVeI=;
 b=xy2KprXcj/L80qQ+6rmFdX+Q+g3Crz3SnK5+scAWJkjeVGhnSv6sFR4sgQce75oeMPktxC9oGPaZauphzXzoUwZf5n46K6MCAHMoxlS9LGzYcTkIVXFozk19RzNXMfKTV0+j5bzgE8QMDxiyYG78VAb6nZVL7q4mbD9Xma385wOiuDjmKuJGIA7tPxkO4xNHoNhEp3UpJKXfyILflGaFOK1t6ZxmkKJLnrq99gEMLeqQWOLc8xR27/T/8R0o0N+aTBGIsNj86OYOucpQ5GmReMgvszjdCptzDbAaeNZr+LysC+X74AEWR7Yh08pqk3TLjHtgNOLQhfphLYvdV7dUnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6XrLm9KK2ctmut6rUWGvD3S4+EGv2awdmdpEIXmHVeI=;
 b=CwHLmBLCbRYwpMp8jYmUysdBpXgLJxAFFmx2BfiUnnvszfBrmJKkmCnYM1J1ATEqi4NMEAeVh/o//9BOaPRb7IEC1Z5GVohAXZr5KTb31woE+ms71EF9LeCWCbZg9Rf40sILr52i60EJye8DN2Hzd+gSPbK+u+agXBLvKwojoE9THkGwrK+DEwThZjgDhtU+YPgfMNh5wSnMt4dhtwNOINwjQFRX9z3YSHmYqK29qACFYtl3VQa8UOq7F7mFqsHwLpqBfuuYHIoij6UiatIhYu2XW3ExyxXJiJLRFkWi1KWZ1vugh7iMpBnvWj41H2k5TfNlvdiYyPoE+RQ2SYJFcg==
Received: from MW4PR03CA0320.namprd03.prod.outlook.com (2603:10b6:303:dd::25)
 by DS7PR12MB6237.namprd12.prod.outlook.com (2603:10b6:8:97::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 14:01:30 +0000
Received: from BY1PEPF00026967.namprd05.prod.outlook.com
 (2603:10b6:303:dd:cafe::3c) by MW4PR03CA0320.outlook.office365.com
 (2603:10b6:303:dd::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend Transport; Tue, 29
 Dec 2026 14:01:30 +0000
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
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 14:01:29 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 06:01:07 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 06:00:52 -0800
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
Subject: [PATCH v9 24/29] gpu: nova-core: vgpu: send GSP plugin configuration
 parameters
Date: Tue, 29 Dec 2026 19:24:17 +0530
Message-ID: <ca6425cf99f3053bee06b3246bc375fb367b80c7.1798550026.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF00026967:EE_|DS7PR12MB6237:EE_
X-MS-Office365-Filtering-Correlation-Id: d1ce54f9-2b0b-4acd-2c1f-08df65b43cdd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|7416014|376014|23010399003|261223233116899003|1800799024|36860700016|11063799006|56012099006|6133799003|3023799007|18002099003|22082099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261021135927099003|261102123227099003|261022105027099003|261022075727099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: ++q5UvNjH5utYX37TarOzLjh/7eK1oT3G5wP2p7Y5ZM+p1mWDlpahM4B63DQzAQi0c4aRMcaVzo3F3FM89KxchYXTYNENBIZscffSdunU/SSQGwh+B/V7Mt9+oPT3trMKRkUmAtAGcCn26RuFXtU4Y5XioeeT9kcZWfvAGFtXHCxbkSSBQWybUjYE9TGhwz/dyv893r4KVW0ptKpEvNC0Ybly7hpWnE5fYGB7GPtnwPxEMvgea1bgistsz7GS/CZ5t5Izh4Jjeh7vyqMAYv+vzOCtM/3dkqh4wf6Z7ttPsDM5cvk9oW68Ya/x1/qiPfHw6k2IkJWt86eArp93aGSNS6gzjX5US5iaGTRXUL6M5DcCrm9Xo4Sp9EGbAoasEqRk0O7DYwGd3rfjeABe1FDD96xYHOyqL95OogWtNCJr3SFKyePdStlz8J6njIRa2YoxVdgJg6f1qfjmThm/928Xv/qk4T4VfuBakDPdIzT12yewm/Dr+aXOPsJjPxAi2CPFhz5ScGhyIeybXwEEK6Pmet+Pg02i1UgTgHQ3L5zeonAWtkgFH5Qu0YKQG7noA6ioGwdwclvbWpRo52e/PaSS02sjtU5n+tgJfEgnDF6ZFv3j5UeWdod06Y+oCy79aH8wUD3LWuZGYUMldjfhPoynvr1hwMRZkfxdTc/PajsryxWmsR5iPTCGszI8W4vo7FqtXMv4h1KATZjCWz+VgGgFQ==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(82310400026)(7416014)(376014)(23010399003)(261223233116899003)(1800799024)(36860700016)(11063799006)(56012099006)(6133799003)(3023799007)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261021135927099003)(261102123227099003)(261022105027099003)(261022075727099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 2kGzZSd6OnFbhePMSSqUn2uBCnNSg/l+8G5R3oiufXB24jKlImkYpv/pZTwD1WlWmdM45MGIPz8gQQcRSIdwypziCjaAKoOILQdC8VGJJdhPBJvHUYczM/hLAuUgo1u+25U7//fjaKe2tEP3IiWXg2JLCJjjWAsDVu6KlTgoiulL97hXH2O5b0Sb3qA3YbwfWfPAez22Jn9Yf6HGFYtX8Zo2uhN1nHscXxjedzpyDjM/qqHQg3rfR5iYGwx3oP/WAJJ+Qz7kRIFyQ5imnZrwWx8sWkCbKBaRryFjUIGB0CEnxvpzGIJh1KI2g37zAaKihw5aRdrPSbNX45MtcYoofCSGpQdAMTeJYgjWxvq8Ev1mtfZRNZJc28e0YRn7IE462FJpUhaJzS/H5kThTGultJrKp/8+s9ZnNT3HqhCVbEWWvKHG2RwkGmYYk2S2qwVT
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 14:01:29.9247 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d1ce54f9-2b0b-4acd-2c1f-08df65b43cdd
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF00026967.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6237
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

The GSP plugin needs instance identity, channel allocation and host
parameters before it can serve guest requests.

Encode the configuration as an NVKV stream, prefix it with its word
count and send SETUP_CONFIG_PARAMS_AND_INIT after protocol negotiation
through the instance's PluginRpc channel.

Derive the host's opaque device identity from the VF DBDF within the
supported 16-bit PCI segment namespace. This identifies the local device
without imposing a migration-persistent identity.

Describe the supported whole-GPU configuration and distinguish the
optional VMM capability bitmap from the separately reported migration
features. Encode the host page size with the kernel's infallible
conversion.

Co-developed-by: Eliot Courtney <ecourtney@nvidia.com>
Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/vgpu/commands.rs       |   9 ++
 drivers/gpu/nova-core/vgpu/fw/commands.rs    | 118 +++++++++++++++++++
 drivers/gpu/nova-core/vgpu/gsp_plugin_rpc.rs |  17 +++
 drivers/gpu/nova-core/vgpu/instance.rs       |  16 +++
 4 files changed, 160 insertions(+)

diff --git a/drivers/gpu/nova-core/vgpu/commands.rs b/drivers/gpu/nova-core/vgpu/commands.rs
index fa41f6943c2d..1dddaee1facd 100644
--- a/drivers/gpu/nova-core/vgpu/commands.rs
+++ b/drivers/gpu/nova-core/vgpu/commands.rs
@@ -283,3 +283,12 @@ pub(super) fn negotiate_plugin_version(
 ) -> Result {
     rpc.rpc_call(dev, RpcMessage::VersionNegotiation, &[])
 }
+
+/// Send an instance's encoded configuration to the GSP plugin.
+pub(super) fn send_plugin_config(
+    dev: &device::Device,
+    rpc: &mut PluginRpc<'_, '_>,
+    config: &[u64],
+) -> Result {
+    rpc.rpc_call_nvkv(dev, RpcMessage::SetupConfigParamsAndInit, config)
+}
diff --git a/drivers/gpu/nova-core/vgpu/fw/commands.rs b/drivers/gpu/nova-core/vgpu/fw/commands.rs
index 48acc54a467b..b8fe0ac0e865 100644
--- a/drivers/gpu/nova-core/vgpu/fw/commands.rs
+++ b/drivers/gpu/nova-core/vgpu/fw/commands.rs
@@ -9,6 +9,7 @@
 use kernel::{
     alloc::ArrayVec,
     bitfield,
+    num::casts::usize_as_u64,
     prelude::*, //
 };
 
@@ -38,6 +39,7 @@
 #[repr(u32)]
 pub(crate) enum RpcMessage {
     VersionNegotiation = bindings::MESSAGE_NV_VGPU_CPU_RPC_MSG_VERSION_NEGOTIATION,
+    SetupConfigParamsAndInit = bindings::MESSAGE_NV_VGPU_CPU_RPC_MSG_SETUP_CONFIG_PARAMS_AND_INIT,
 }
 
 #[derive(Clone, Copy)]
@@ -204,6 +206,122 @@ impl VgpuProperties {
     const STRING_LEN: usize = 64;
 }
 
+#[derive(Clone, Copy)]
+#[repr(u32)]
+enum HypervisorType {
+    Unknown = 4,
+}
+
+impl From<HypervisorType> for u32 {
+    fn from(value: HypervisorType) -> Self {
+        // CAST: `HypervisorType` uses the wire field's `u32` representation.
+        value as u32
+    }
+}
+
+#[derive(Clone, Copy)]
+#[repr(u32)]
+enum CpuArch {
+    Aarch64 = 1,
+    X86_64 = 2,
+}
+
+impl CpuArch {
+    fn host() -> Result<Self> {
+        if cfg!(target_arch = "x86_64") {
+            Ok(Self::X86_64)
+        } else if cfg!(target_arch = "aarch64") {
+            Ok(Self::Aarch64)
+        } else {
+            Err(EOPNOTSUPP)
+        }
+    }
+}
+
+impl From<CpuArch> for u32 {
+    fn from(value: CpuArch) -> Self {
+        // CAST: `CpuArch` uses the wire field's `u32` representation.
+        value as u32
+    }
+}
+
+#[derive(Clone, Copy)]
+struct MigrationFeature(u32);
+
+impl MigrationFeature {
+    const NONE: Self = Self(0);
+}
+
+impl From<MigrationFeature> for u32 {
+    fn from(value: MigrationFeature) -> Self {
+        value.0
+    }
+}
+
+bitfield! {
+    struct FeatureFlags(u64) {
+        3:3 enable_uvm => bool;
+        5:5 vmm_migration => bool;
+    }
+}
+
+nvkv_encode! {
+    struct PluginConfigParamsRequest {
+        uuid: Key<[u8; 16], 0x0001>,
+        dbdf: Key<Dbdf, 0x0002, u32>,
+        device_instance_id: Key<u32, 0x0004>,
+        vgpu_type: Key<u32, 0x0005>,
+        vm_pid: Key<u32, 0x0006>,
+        swizz_id: Key<SwizzId, 0x0010, u32>,
+        num_channels: Key<u32, 0x0011>,
+        num_plugin_channels: Key<u32, 0x0012>,
+        vmm_cap: Key<u32, 0x0020>,
+        migration_feature: Key<MigrationFeature, 0x0021, u32>,
+        hypervisor_type: Key<HypervisorType, 0x0022, u32>,
+        cpu_arch: Key<CpuArch, 0x0023, u32>,
+        page_size: Key<u64, 0x0024>,
+        feature_flags: Key<FeatureFlags, 0x0030, u64>,
+    }
+}
+
+/// Encodes plugin configuration parameters using the typed NVKV schema.
+pub(crate) fn encode_plugin_config_params(
+    uuid: [u8; 16],
+    dbdf: Dbdf,
+    vgpu_type: u32,
+    vm_pid: u32,
+    num_channels: u32,
+    num_plugin_channels: u32,
+) -> Result<KVVec<u64>> {
+    let request = PluginConfigParamsRequest {
+        uuid: uuid.into(),
+        dbdf: dbdf.into(),
+        // The full host PCI address distinguishes VFs within a VM, including VFs
+        // from different PFs. This opaque identity lasts for the host device lifetime.
+        device_instance_id: dbdf.into_raw().into(),
+        vgpu_type: vgpu_type.into(),
+        vm_pid: vm_pid.into(),
+        swizz_id: SwizzId::WHOLE_GPU.into(),
+        num_channels: num_channels.into(),
+        num_plugin_channels: num_plugin_channels.into(),
+        // Advertise no optional VMM capabilities (vmioplugin.h VMM_CAP_*),
+        // independently of the plugin feature_flags and migration_feature below.
+        vmm_cap: 0.into(),
+        migration_feature: MigrationFeature::NONE.into(),
+        hypervisor_type: HypervisorType::Unknown.into(),
+        cpu_arch: CpuArch::host()?.into(),
+        page_size: usize_as_u64(kernel::page::PAGE_SIZE).into(),
+        feature_flags: FeatureFlags::zeroed()
+            .with_enable_uvm(false)
+            .with_vmm_migration(false)
+            .into(),
+    };
+
+    let mut encoder = Encoder::new();
+    request.encode(&mut encoder)?;
+    Ok(encoder.finish())
+}
+
 // TODO: extract from bindings
 #[repr(C)]
 #[derive(FromBytes, IntoBytes)]
diff --git a/drivers/gpu/nova-core/vgpu/gsp_plugin_rpc.rs b/drivers/gpu/nova-core/vgpu/gsp_plugin_rpc.rs
index 92cb21aac96f..1e97de7a2775 100644
--- a/drivers/gpu/nova-core/vgpu/gsp_plugin_rpc.rs
+++ b/drivers/gpu/nova-core/vgpu/gsp_plugin_rpc.rs
@@ -20,12 +20,14 @@
 use kernel::{
     device,
     io::poll::read_poll_timeout,
+    num::casts::usize_as_u64,
     prelude::*,
     time::{
         Delta,
         Instant,
         Monotonic, //
     },
+    transmute::AsBytes, //
 };
 
 use crate::{
@@ -105,6 +107,21 @@ pub(super) fn rpc_call(
         self.wait_response(dev, sequence)
     }
 
+    /// Send an NVKV stream prefixed by its word count.
+    pub(super) fn rpc_call_nvkv(
+        &mut self,
+        dev: &device::Device,
+        message_type: RpcMessage,
+        encoded: &[u64],
+    ) -> Result {
+        let word_count = usize_as_u64(encoded.len());
+        let mut payload = KVec::new();
+        payload.extend_from_slice(&word_count.to_le_bytes(), GFP_KERNEL)?;
+        payload.extend_from_slice(AsBytes::as_bytes(encoded), GFP_KERNEL)?;
+
+        self.rpc_call(dev, message_type, &payload)
+    }
+
     fn wait_response(&self, dev: &device::Device, expected_sequence: u32) -> Result {
         let start = Instant::<Monotonic>::now();
         let mut last_sequence = None;
diff --git a/drivers/gpu/nova-core/vgpu/instance.rs b/drivers/gpu/nova-core/vgpu/instance.rs
index 6ddd7ebb2b60..cde66231aa05 100644
--- a/drivers/gpu/nova-core/vgpu/instance.rs
+++ b/drivers/gpu/nova-core/vgpu/instance.rs
@@ -34,10 +34,12 @@
         negotiate_plugin_version,
         send_bootload,
         send_cleanup,
+        send_plugin_config,
         send_shutdown,
         BootloadError, //
     },
     fw::commands::{
+        encode_plugin_config_params,
         encode_vgpu_bootload,
         BootloadInfo,
         ChannelMapEntry,
@@ -164,6 +166,7 @@ fn activate(&mut self, vgpu: &VgpuManagerInner<'res>) -> Result {
         self.bootload(dev, vgpu.cmdq, vgpu.fifo_engine_list)?;
         self.plugin_rpc.init_rpc()?;
         negotiate_plugin_version(dev, &mut self.plugin_rpc)?;
+        self.configure_plugin(dev)?;
 
         Ok(())
     }
@@ -236,6 +239,19 @@ fn bootload(
         Ok(())
     }
 
+    fn configure_plugin(&mut self, dev: &device::Device) -> Result {
+        let config = encode_plugin_config_params(
+            [0; 16],
+            self.dbdf,
+            self.vgpu_type.vgpu_type_id,
+            self.vm_pid,
+            u32::try_from(self.chids.len()).map_err(|_| EOVERFLOW)?,
+            self.num_plugin_channels,
+        )?;
+
+        send_plugin_config(dev, &mut self.plugin_rpc, &config)
+    }
+
     /// Stop the plugin when firmware may own instance resources.
     fn shutdown(&mut self, dev: &device::Device, cmdq: &Cmdq<'_>) -> Result {
         if self.needs_teardown {
