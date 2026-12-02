Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AE69606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kpAZJo8T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D08FF10FF47;
	Wed,  2 Dec 2026 08:39:24 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012031.outbound.protection.outlook.com [52.101.48.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A733410FF4A
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 08:39:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SaRaQ802KpvEyMaLkvL1iR2cJL+BKtyoIoPdq2CHbrbIQ93ZoNg4Hi9l6C1aPnOx7dcuzur6JSI/SC0/yeqYm/vHzOfXcWUcm7yEPgnHb3nC+o3HaZ0huWJNWxX1+L4UbntDRcXCBEynNlg3Dp/89qwUCrfHTasp2vbvifAsYQ+quJVuDYk9bbLe8K61hTY4rZnq/9KuMUbGvwk31+zoiKUVoDtFtM1yT1IxpVSSbItw0r+tLqW6ClS3b4TcSNmWWB+Lpex++ZF28BUFnJrD5A02+OvKvytk+Yl2JF98FMaBbHzMAxQqQykjYeD0339V/DM3d20fA9vy9U58WCkjOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6uO3/EBwaYFfURXuepB06s/xUkGn59vjfllMxt1Lk34=;
 b=kgNiS/4cV0awPVi7AjN084QhLJXyKL4+hZ28dJzwVcuJ2/MCfUBo0nvqNFsj8FzCCOFLXiEJ9WGDZ7xouxGYy8ZMkd0nTGDdz5l5bAuiNjH3f4S29iS405RyFxx7XZQOpFuMgc0sqZvZZ/MtVOHrWqSnvwwr80xXfP0HT6O5/VFTlw+/cxnL8jPEg3JaZN7hxL5u/9dF1CpVv/a/hrnGb0TA4CY/KFnpU/kHDDHlFr1kf0YlxyP/vtw8Tzniu2roi7vz0TL8fAqY4PpHm0FBLmWBlT0klN3/4xP9FWgvzjjN2IE40hlDu7k/O995ucpeQOSoCLvbKnV3ZAJCzpP82g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6uO3/EBwaYFfURXuepB06s/xUkGn59vjfllMxt1Lk34=;
 b=kpAZJo8Tx5CMu4q2tkd60I1hKddqtdZERYhUZmGWr8lWlSYjDSQi1okuxLH61qfkpER8XnaPUw7k9SjQ1YKTcDNYUt6FuRk92KaweQXZQ8GQFg78oLrJIc8sVGMeWTezZ2bpMwdztmw2C4AOp0dbz1EU1Y2oMcf4Wc69nDiqWaNbBxXoRy/wDPUSOH+O6uvfbqINLGHhD6TZAJKfL854I8o9yuHrIKPytkMp25a7QJNNbf1NrWhykTzos5jbNcmRRDsPtcd2AXCf3nDyODouHvG3eed8ktMKjPeTla2kWIBNyOrM8Rww6W6KmGbJBcCsZy9+K60ehfRcNv5Xeh/2MQ==
Received: from SJ0PR03CA0073.namprd03.prod.outlook.com (2603:10b6:a03:331::18)
 by PH7PR12MB6718.namprd12.prod.outlook.com (2603:10b6:510:1b1::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 08:39:07 +0000
Received: from SJ5PEPF000001D0.namprd05.prod.outlook.com
 (2603:10b6:a03:331:cafe::12) by SJ0PR03CA0073.outlook.office365.com
 (2603:10b6:a03:331::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.592.10 via Frontend Transport; Wed, 2
 Dec 2026 08:39:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ5PEPF000001D0.mail.protection.outlook.com (10.167.242.52) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 08:39:07 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 00:38:48 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 00:38:34 -0800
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
Subject: [PATCH v6 28/34] gpu: nova-core: vgpu: negotiate the GSP plugin RPC
 version
Date: Wed, 2 Dec 2026 13:58:52 +0530
Message-ID: <9e875570376c780d009ebb77955632d26ee2057c.1796191008.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001D0:EE_|PH7PR12MB6718:EE_
X-MS-Office365-Filtering-Correlation-Id: 2efc41d0-166a-4ab4-f28f-08df504fba7c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|7416014|36860700016|23010399003|82310400026|22082099003|10067099003|56012099006|261021121427099003|261028144727099003|261021123027099003|261026121527099003|261102123227099003|261022105027099003|261026140227099003|261022075727099003|261009223027099003|11063799006|18002099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: Frl7kPxTuCpY15BDt1xLLtG04czkfBOERF9+6OhyAGMi/oMsgE32yVkmfwyGjgme8XKu/TA7NP88kN78CrM+ee0d00TRZjFZnVXqX9jywjEQv6FphZs4a9UmjEbVD+z9SL16NAV3vYT2gtNhPeTwVU6K95eZCGsT0CQ7MxPYn98Oq1UfbtZ+bYSRTO4BkidqNQB64+0ypv+tzXh8YKqWVMHHaTH370FY4hWNpZRnAFQt5h2jRTyT/fU1uET3h4/4mZJ5UKxv1M58VyLaLxP+vqO4j88Eno7sh7nX9eO6cgj7zOCSjicWDHQjfFuBQ/7UMXzjhm02B20C4+Kq2UrKVGFI1LmRWF9RgzcUDl1glpDqqZBzKkWfv8etCwhJ/nUvrR4kvWw8jCd61pvk2CTI1BnWax614K+W7FKb+/h/GlXnYB1+s11+N0PrkhvVYaIGXxBV+6e54bFvyT5Nky7zVIEcwH/crs3yp+ZJDaLVlxUu6T0GRSat7UbuMMTdqCnxo/0kX9F7POknE2OPjKuCA0hDe6Ks1zBQVTH21HzCzI8uKsO0JmRfjQAvLIFnplbjfmyFjl7s6zF23d62jl6PDKEHXuLL4Rp5rCbHWjwOukLDVcjAPi2eYQ6pxGM0QhlxKv3ioKgj5ip5SYXtQgCw2R4SSRQ3r2q3w+FBa0v7zToNAt7YywomDQkE/ttstpMD5lF7wzatSYlvnH+twRqwFg==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(7416014)(36860700016)(23010399003)(82310400026)(22082099003)(10067099003)(56012099006)(261021121427099003)(261028144727099003)(261021123027099003)(261026121527099003)(261102123227099003)(261022105027099003)(261026140227099003)(261022075727099003)(261009223027099003)(11063799006)(18002099003)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 9r//EyinIftomdsa4ZrI5XbnO7+XyGNbeoe591bTzjkDkzQYgCS0+O7OtSWvixqu1dQQm0IgAncc5sKvm+Zz32ld9MYVLFJMI4PsMwgGf+/No9doP9/0Wo2odry9JasEzZSxdSVBPqZrg6fPzg/T2rzwr+RSBrJ0VjSiNcjVZvageUmhyMHzct7NbgAIDEjeNsdiY4jM2TtcVj9kcefNJJCxjmk8r/yLFTzF0jU/qt4EnThL5+2Pcp3INkExSmzo9CByjzu85dfFRXOW0IV64Y3aAo4NBMq3W+58MqZmgJdrqPmdFGW+1FxNMP3nhFpe/NXTICATfPEdc9elrUaOwbq2PZS0JwvOIuT59vyMibs/M4hZ10t8cDdX9uewNxvG4Lv5ePyCtsKdXFlhKg8wAcHd6HHobuhHFrZOiASgq2We7PmBqmPuEj9Ylk03zei6
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:39:07.1039 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2efc41d0-166a-4ab4-f28f-08df504fba7c
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001D0.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6718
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

The host must negotiate the RPC protocol with the booted GSP plugin
before sending instance configuration.

After observing the plugin's ready marker, initialize the shared RPC
buffers and submit the existing typed version-negotiation request
through the instance's PluginRpc channel.

Co-developed-by: Eliot Courtney <ecourtney@nvidia.com>
Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/vgpu/commands.rs       | 20 ++++++++++++++++----
 drivers/gpu/nova-core/vgpu/fw/commands.rs    |  1 -
 drivers/gpu/nova-core/vgpu/gsp_plugin_rpc.rs |  2 --
 drivers/gpu/nova-core/vgpu/instance.rs       |  3 +++
 4 files changed, 19 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/nova-core/vgpu/commands.rs b/drivers/gpu/nova-core/vgpu/commands.rs
index d0fd7ab2593b..660df399330e 100644
--- a/drivers/gpu/nova-core/vgpu/commands.rs
+++ b/drivers/gpu/nova-core/vgpu/commands.rs
@@ -38,11 +38,15 @@
     },
     sbuffer::SBufferIter,
     vgpu::{
-        fw::commands::{
-            AssignedVfVgpuType,
-            VgpuProperties,
-            VgpuPropertiesSchema, //
+        fw::{
+            commands::{
+                AssignedVfVgpuType,
+                VgpuProperties,
+                VgpuPropertiesSchema, //
+            },
+            RpcMessage,
         },
+        gsp_plugin_rpc::PluginRpc,
         instance::Gfid,
         Dbdf,
     },
@@ -223,3 +227,11 @@ pub(super) fn send_cleanup(dev: &device::Device, cmdq: &Cmdq<'_>, gfid: Gfid) ->
     dev_dbg!(dev, "cleanup: gfid={} done\n", gfid.get());
     Ok(())
 }
+
+/// Negotiate the host protocol with a bootloaded GSP plugin.
+pub(super) fn negotiate_plugin_version(
+    dev: &device::Device,
+    rpc: &mut PluginRpc<'_, '_, '_>,
+) -> Result {
+    rpc.rpc_call(dev, RpcMessage::VersionNegotiation, &[])
+}
diff --git a/drivers/gpu/nova-core/vgpu/fw/commands.rs b/drivers/gpu/nova-core/vgpu/fw/commands.rs
index d900075a96b0..e912c8255702 100644
--- a/drivers/gpu/nova-core/vgpu/fw/commands.rs
+++ b/drivers/gpu/nova-core/vgpu/fw/commands.rs
@@ -31,7 +31,6 @@
 use super::bindings;
 
 /// Message types supported by the nova-core plugin RPC channel.
-#[expect(dead_code)]
 #[derive(Clone, Copy)]
 #[repr(u32)]
 pub(crate) enum RpcMessage {
diff --git a/drivers/gpu/nova-core/vgpu/gsp_plugin_rpc.rs b/drivers/gpu/nova-core/vgpu/gsp_plugin_rpc.rs
index e63f4c660c0a..c22f35b43f0c 100644
--- a/drivers/gpu/nova-core/vgpu/gsp_plugin_rpc.rs
+++ b/drivers/gpu/nova-core/vgpu/gsp_plugin_rpc.rs
@@ -69,7 +69,6 @@ pub(super) fn comm(&self) -> &CommBufferRegion<'pool, 'map, 'gpu> {
     }
 
     /// Initialize the control and response buffers for the first RPC.
-    #[expect(dead_code)]
     pub(super) fn init_rpc(&mut self) -> Result {
         self.comm.initialize()?;
         self.message_sequence = 0;
@@ -86,7 +85,6 @@ fn next_sequence(&self) -> u32 {
     }
 
     /// Write one RPC message, ring the VF doorbell, and wait for its response.
-    #[expect(dead_code)]
     pub(super) fn rpc_call(
         &mut self,
         dev: &device::Device,
diff --git a/drivers/gpu/nova-core/vgpu/instance.rs b/drivers/gpu/nova-core/vgpu/instance.rs
index 062cf963e7f7..18aa4d4c7e90 100644
--- a/drivers/gpu/nova-core/vgpu/instance.rs
+++ b/drivers/gpu/nova-core/vgpu/instance.rs
@@ -31,6 +31,7 @@
 
 use super::{
     commands::{
+        negotiate_plugin_version,
         send_bootload,
         send_cleanup,
         send_shutdown, //
@@ -161,6 +162,8 @@ impl<'gpu> VgpuInstance<'_, 'gpu> {
     fn activate(&mut self, vgpu: &VgpuManagerInner<'gpu>) -> Result {
         let dev = vgpu.dev;
         self.bootload(dev, vgpu.cmdq, &vgpu.fifo_engine_list)?;
+        self.plugin_rpc.init_rpc()?;
+        negotiate_plugin_version(dev, &mut self.plugin_rpc)?;
 
         Ok(())
     }
