Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DE93606A683
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 14:01:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LsWu6cEL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DCDA010F61D;
	Tue, 29 Dec 2026 14:01:29 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010032.outbound.protection.outlook.com [52.101.85.32])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9FACD10F61E
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 14:01:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RodSH5KXH7wlT91JcSWhzX0dmqkDDsYlN25gPpmjw1UiyyjZuBgw7DlArwQsMtB1G+wZYqZvahDBWhldLW0aCbFPLeBDhC4zZ83oPjABM5ZX3qWIdGh27GHL5GpLIZhCA4Xt2t5TO9EPWse2JMHWc9zUd73CO7OLFt3aa/Qdg14i9A74LFD/eAEhdSMtofUJhnoDJAFrrb8tVtVGjTvPT1+eqB4hlAL212AwoIq3gwIwEc2lO8mtbxq3i7ThpBOz2IRsY9yuUWiSunb4d+VA9ex8lNwzDsOF46zrWZuv8udNvL6sUO4fZMrGtKVAMKbYJlfwbFExPQcPMltHDft5Qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hgG5StQcJuCNBdGPwJ7wtd7uvZDW4EGOL7HWfFSmt/0=;
 b=n4jDu6nXVBwxEc3IXmbFvjWQ6XCmow6VFP4h7UY38V36Pl+nxuPbumAcWtf45UDL1GxzGCsAYuIjyKVZZ4rZZGdLgxpnvORhsXHLTRsV+wSIZsNJUpC10qXAaLreWr0pzvVkWGEVrYbhshnlmX8NtC/73y9CYcqlSAPA6vmnN7D4/JB2NSPIaJ41A+vGDbayqbuKZ+Ru3+fZ+qP8iSN/n9bwApoAATjQdCO06krmaD3uCMOl9GDAgcoD6CRulDWyK8F67jvmZ4OzD21I338pB+uPWBjsObyTLydxf62qJQv60900KOe+hCmQxt1oaBdZexTUq2nfQqoplAc/nSsixQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hgG5StQcJuCNBdGPwJ7wtd7uvZDW4EGOL7HWfFSmt/0=;
 b=LsWu6cELpJoMJru8gLLm2JUKZ5P4JpQdQZfdjV0LDxuV0tvfKCMoOGkyiznVUwjFItpIB2anUkvL7b9V+L/tjXCWhxx48Qxe4IrYrs3STVAkILua8eXzwSi+QQCGcgx1l6OHd2ol0onMIMJPFTrb1KLZjT3Kd1GESkhAFuHxl280zM4e+X0ndu3DNUaHA9D2zFkm12q4BVSaerRC+x8wfabfNneSdxu2dsiC6nBiSzMUjWBhdvSk2qLpq9lxIKYmRuPijihVF2iW1/3F29D4Yc13KInX1q8Fydk6zzFzfYiLPP/hRy/CmzA927fC6gz3VIwJvieByGmlKXmQ9AwRrQ==
Received: from CH0PR04CA0087.namprd04.prod.outlook.com (2603:10b6:610:74::32)
 by DS7PR12MB9473.namprd12.prod.outlook.com (2603:10b6:8:252::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 14:01:15 +0000
Received: from BN5PEPF0004698E.namprd02.prod.outlook.com
 (2603:10b6:610:74:cafe::83) by CH0PR04CA0087.outlook.office365.com
 (2603:10b6:610:74::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend Transport; Tue, 29
 Dec 2026 14:01:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN5PEPF0004698E.mail.protection.outlook.com (10.167.245.43) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 14:01:14 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 06:00:52 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 06:00:36 -0800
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
Subject: [PATCH v9 23/29] gpu: nova-core: vgpu: negotiate the GSP plugin RPC
 version
Date: Tue, 29 Dec 2026 19:24:16 +0530
Message-ID: <4989c5e051152c54f6f1876c0840570216028b92.1798550026.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN5PEPF0004698E:EE_|DS7PR12MB9473:EE_
X-MS-Office365-Filtering-Correlation-Id: 0df51aa2-dbc8-4b15-ca51-08df65b433f3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|7416014|82310400026|36860700016|23010399003|1800799024|11063799006|56012099006|261009223027099003|6133799003|3023799007|18002099003|22082099003|261022075727099003|261022105027099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: VMSigbstgU0rs6CTbd3epjZftiK2CEcErf9KBF5bBeSHdGh+gMd81rG92qFyi72RPMor9d6GC3tfcRByCmkFluFum3NaVoP/MT5ZDz13RnxKpOHOsN1s2TkuBnCROZtC9w1134CdMsV8bbuBNCoE1IjG5LDxyEEau85qMpvEYl6xqaVYxW/tKQKhA3Y80D4t49PtnYDp4/3FNtFMFGuVP+m9e5gKbgHp3rFrTNZJPdtxV7YrBWPm1PkZ8HzsCcRKv2KQb6KNfz13fr358Nag9YaWVMAXnYQgl2eRh0DjojuklSP1oAKS/RpXnv6VU1p4M7z75vpLpYLQY5sruEHtCA8ROfjLOx34LxUe0jXTfvES/wJbMfJz6dZhBatXsXhxYa3W8ZA7FtBroyA73eAwX1qzigiyvGKyr5yCSDmQu3kecXf7JenYC5KzSAPpxzhJhoYN6ZlIE5nmWHE9GxrvL6zGuIqf187Jl7leobjozwpD/CN6U3FO46XfM9eRh8dMwWsWgY7v+gngyNSgUGmJhxFYFp5fz88XwZltK2ZJrk75vex1LKcUY26zzitISJU1WTM2Q977lsMFefTO8GllbaHSrQPa+K9DLLELtD+gmLkzMqefHejbt0q95mzlQMO2GLYAK0ruc5emWkn7n44o4RVFl9l9LRpb1wl/wyCUmDMpQcqdnxAAheFP9waaentZjjnF9RF9g2EzUzHSw8OB0w==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(7416014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261022075727099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: b6CMg8DupLRCnF57e/fQEjXCj64mWk7UE+zywRJHGGQaRllVVzJIM0SxpZVCg6XB/PhuM3yGhJqC1PON/2Oa2g4E6e3YUCF6xIZ0OVybSakOQFbwtKmv+poIygHQES3r+6GTIlJI+KadH9NKEErNLc5JXeiNhlFgXEEMceJuz5x8xo3C54rudF9KZbLyTnSZDhEeHxfXlXs9nau0w0aMYk7TCj8QtJMTUTd5+dtStCrGMtX4A/ET4n5XQtI3p8v6yCnAUCI/4XO+ZygDLvh4nNOZc4WfeplyiYsbVRZb9MbafpDEhxoKInHnKVs8nmrHzOxeinvMZyxAa3iPLuxW13x4uw0bXjeBaOwYmFOrtd21mwnzPIucN0io70tyFUyDn4M3uupfjzNSOv5z3taQtIbdCSncxm0ok5YvP4gc4l4mwlZ1d/7VVoHcafiAkg5C
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 14:01:14.8649 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0df51aa2-dbc8-4b15-ca51-08df65b433f3
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BN5PEPF0004698E.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB9473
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
index 54285cace160..fa41f6943c2d 100644
--- a/drivers/gpu/nova-core/vgpu/commands.rs
+++ b/drivers/gpu/nova-core/vgpu/commands.rs
@@ -39,11 +39,15 @@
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
@@ -271,3 +275,11 @@ pub(super) fn send_cleanup(dev: &device::Device, cmdq: &Cmdq<'_>, gfid: Gfid) ->
     dev_dbg!(dev, "cleanup: gfid={} done\n", gfid.get());
     Ok(())
 }
+
+/// Negotiate the host protocol with a bootloaded GSP plugin.
+pub(super) fn negotiate_plugin_version(
+    dev: &device::Device,
+    rpc: &mut PluginRpc<'_, '_>,
+) -> Result {
+    rpc.rpc_call(dev, RpcMessage::VersionNegotiation, &[])
+}
diff --git a/drivers/gpu/nova-core/vgpu/fw/commands.rs b/drivers/gpu/nova-core/vgpu/fw/commands.rs
index d8aab1419696..48acc54a467b 100644
--- a/drivers/gpu/nova-core/vgpu/fw/commands.rs
+++ b/drivers/gpu/nova-core/vgpu/fw/commands.rs
@@ -34,7 +34,6 @@
 use super::bindings;
 
 /// Message types supported by the nova-core plugin RPC channel.
-#[expect(dead_code)]
 #[derive(Clone, Copy)]
 #[repr(u32)]
 pub(crate) enum RpcMessage {
diff --git a/drivers/gpu/nova-core/vgpu/gsp_plugin_rpc.rs b/drivers/gpu/nova-core/vgpu/gsp_plugin_rpc.rs
index 13e18bf77f9a..92cb21aac96f 100644
--- a/drivers/gpu/nova-core/vgpu/gsp_plugin_rpc.rs
+++ b/drivers/gpu/nova-core/vgpu/gsp_plugin_rpc.rs
@@ -65,7 +65,6 @@ pub(super) fn comm(&self) -> &CommBufferRegion<'pool, 'gpu> {
     }
 
     /// Initialize the control and response buffers for the first RPC.
-    #[expect(dead_code)]
     pub(super) fn init_rpc(&mut self) -> Result {
         self.comm.initialize()?;
         self.message_sequence = 0;
@@ -82,7 +81,6 @@ fn next_sequence(&self) -> u32 {
     }
 
     /// Write one RPC message, ring the VF doorbell, and wait for its response.
-    #[expect(dead_code)]
     pub(super) fn rpc_call(
         &mut self,
         dev: &device::Device,
diff --git a/drivers/gpu/nova-core/vgpu/instance.rs b/drivers/gpu/nova-core/vgpu/instance.rs
index f360e8329833..6ddd7ebb2b60 100644
--- a/drivers/gpu/nova-core/vgpu/instance.rs
+++ b/drivers/gpu/nova-core/vgpu/instance.rs
@@ -31,6 +31,7 @@
 
 use super::{
     commands::{
+        negotiate_plugin_version,
         send_bootload,
         send_cleanup,
         send_shutdown,
@@ -161,6 +162,8 @@ impl<'res> VgpuInstance<'_, 'res> {
     fn activate(&mut self, vgpu: &VgpuManagerInner<'res>) -> Result {
         let dev = vgpu.dev;
         self.bootload(dev, vgpu.cmdq, vgpu.fifo_engine_list)?;
+        self.plugin_rpc.init_rpc()?;
+        negotiate_plugin_version(dev, &mut self.plugin_rpc)?;
 
         Ok(())
     }
