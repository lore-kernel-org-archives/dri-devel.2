Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A1E606A699
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 14:02:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ijUPM5ak
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D422210E3C2;
	Tue, 29 Dec 2026 14:02:02 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012045.outbound.protection.outlook.com [52.101.48.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 66FB410F2F2
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 14:01:56 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MVO4UmSIMYnD/6q6wX99PNHDnSaQ1JG31tJzs1dRjWLVeqEa5Wfdn/ytmOsAsLGwPVo2srpPoJzuxPYEmFfGrXmxjFbQR+oYTqb0LLQqmc5VFzsRkZw/fhSiMzIvvmSyURi190iH3/P0BOLdgUWPpZwFSlhAcy6p6un/W8q2cr/n+g+5TfrRLwy+KjH+knQqpwIcJ2aVd3PXqM0MwRb+iblzXBnLNWXeOA+Fna3vTC6bJrSWWJmVxOviV3UWlfxB1XI2n/BWwCd0MkcQ0kbNuctyNmQclxwwilYzyXhYjtxrEIZOv0/y0J0/3gs1kLjjMqqaW1Cdlf890PElOaer5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EzQ0g/cyikQnHfcq9cMxoR8D9aBDdETXbzI41Sfv0Xs=;
 b=HAewOoTIWsIC8ok1zZAdQw3u0PbSGLstOUcQNiYy9fnpYF99nKor6Ca1xXktXxElh8WdCv6TNM/bYHpNXsMg/E3C346hWYQBKC/7RiYR8n8pU3Q2iw2lUQJzo+yNiBDPC/lGvyFKJkUOsnohNKT7UnYOgV4/MdpE4CorBDldHOBCHiXu2OB9B2olnpPd8hO0Ciiaz/fgCr8rDcYkaprBP/d49BmLIcga8ZZl0YitzX+pYci+ZZRMbknfgtZU2ixe/OdEtkP4XIPVwdokkJL6xoA6C5bSG3ApOTk+kNJiMKtjwrkQd9REHvMlEWYpEwF0+2qsaMWhAkPn8ggCu40rIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EzQ0g/cyikQnHfcq9cMxoR8D9aBDdETXbzI41Sfv0Xs=;
 b=ijUPM5akeU4DnrDkmQHISQ0tsiqqu2GeP4N71HpdC+EglFdphT6sNNCpOY/CGEksiTEm1DAN4jfgUY7u276xOxIAVsUyyMdy6u8IBq6oC57f9faYKitgVTFQdrs06rMjnMlWyZLZ6YzGNbE2OwOg4aYVy5rQ5Enq8anRt38aP+gH6J5HufAjpW/QBzPiol5KugJgCJmwpdcS+b/AEfKRafy4XPgtGGvvsQstZ/RYe69jEYePsKPoMONDlXda/mWzBvXjiwyIuP48eLr9yjX9VofVwmUiW5N4WOStbfWwtwaTCevHv29fsk7g5Gn9UjYHVoIBMnBH6TUn9t6K64hmSQ==
Received: from SJ0P220CA0023.NAMP220.PROD.OUTLOOK.COM (2603:10b6:a03:41b::21)
 by SJ2PR12MB8782.namprd12.prod.outlook.com (2603:10b6:a03:4d0::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 14:01:46 +0000
Received: from BY1PEPF0002696B.namprd05.prod.outlook.com
 (2603:10b6:a03:41b:cafe::3e) by SJ0P220CA0023.outlook.office365.com
 (2603:10b6:a03:41b::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 29 Dec 2026 14:01:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BY1PEPF0002696B.mail.protection.outlook.com (10.167.244.155) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 14:01:46 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 06:01:23 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 06:01:07 -0800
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
Subject: [PATCH v9 25/29] gpu: nova-core: vgpu: update the GSP plugin BME state
Date: Tue, 29 Dec 2026 19:24:18 +0530
Message-ID: <9d9dd8e7c1208816f886895706884a27821af3cc.1798550026.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF0002696B:EE_|SJ2PR12MB8782:EE_
X-MS-Office365-Filtering-Correlation-Id: 187e34bd-8d9a-4dbe-1463-08df65b446de
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|82310400026|261223233116899003|36860700016|1800799024|23010399003|11063799006|56012099006|6133799003|3023799007|22082099003|18002099003|261026121527099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 7He9dKuh0gjQDukpBScOS8AJue3odzHL4hfMaD4/u/HFOpa6m7RnQ2TqA9jm8i9mfLgO149wab3qFOuNPgTY+4YfvZ1MCS9Md/G/R+VdcOgwqkktnfa0y6xpuH6pFUqF1s0FWTZx+z9CjiuJDZGmQqa9j6NToga1n5kM7X1DpwZkQ07+Syx1gnL/+sXYC3226zTsDZw8dukADZjpAd/P9lky6xJS484xM3J5yjXHBTTIyZ2vf8lG02/Facwqqk6eiMfHZxjnDtNVrOAvKtn/LqtB48wI40keVzt/2hYRXGul880iTLUq3Vt+9Ct01GnhzlZAgd/dcrncQEFjkBNs+cyGDFor5CSUG6YUwYAdORD+5AoQ+nDlUI+aWgfUluTzIxDAVFC07yIuxL1WZzDUnNmS8lXWT9eDEhieQtzSfV/FtbwEUpgM+ek2jEJtNf/4IufwAXgeO8k3asnI/N5huaRu72gMTGX/lvtNyRF180uMQGKwNX15ccbBvclNi0J/+VKG/9/drPU/g723/h2bpXgeGTqkScVwfD7BO3/ACXWMEsUo9arKxjnb/R7bB08TwK4+Hi9VatiMHZNtIXNdCeSbbykLxr2InIcoGr6Q834PkQWJ2YiHJCoi3MZnzHN58PYe2DEJXul28T6SxzvoQqQ9iXGq54Uj6EiwdizUkWMqVE0wWBeS6ElPMutYclRJEoZM+mkHW+k5UskD6rokWQ==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(82310400026)(261223233116899003)(36860700016)(1800799024)(23010399003)(11063799006)(56012099006)(6133799003)(3023799007)(22082099003)(18002099003)(261026121527099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6BRgVZTb8KuozbPMkb353NUi9U5vHfgY4vuhyJHXH9DWNFzqkmYO0ucE4KGW0TgBP/HUpFlaQlEIMMVDGMJS6MEhQhz40pvtoUc9rJ/7yMvbQZ4Mnywreq1kFv1qYKzZjd4SFfF122oFV/tWWXiThM8JIl8Zp+7iqXJUD6XqzUjYEiDLZMjFB+0SkMxB4TJjsMC2GVThh0bVuninj5AhwS1qohcTWn9ayIPk5UnPQZG9BPBLS7lIE5+CzGvyUfx45iUh5gEodGh0CysUgN7JKRO9LNL6YYVYD+JJi0ubdSX+USuNpitPYuK+ByVa0Rx8GZwmJg4v6c9P0N36adYsdfHBknX29EV7BOXpKzCMK39GPoWxgpv0Hy4olK+3B9aaqu3gpIsGWjQQlsIRiQmCKfWskEso16V34MPH2tr0wDg+VXvTy9nVIvzff1ackAcK
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 14:01:46.7116 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 187e34bd-8d9a-4dbe-1463-08df65b446de
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF0002696B.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8782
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

The vGPU manager reports the enabled bus-mastering state to the GSP plugin
after its initial configuration. The guest can then use the vGPU from now
on.

Add the BME state request and NVKV encoder, and send the enabled state
after configuration succeeds.

Co-developed-by: Eliot Courtney <ecourtney@nvidia.com>
Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/vgpu/commands.rs    | 11 +++++++++++
 drivers/gpu/nova-core/vgpu/fw/commands.rs | 18 ++++++++++++++++++
 drivers/gpu/nova-core/vgpu/instance.rs    |  2 ++
 3 files changed, 31 insertions(+)

diff --git a/drivers/gpu/nova-core/vgpu/commands.rs b/drivers/gpu/nova-core/vgpu/commands.rs
index 1dddaee1facd..0b76416b58a5 100644
--- a/drivers/gpu/nova-core/vgpu/commands.rs
+++ b/drivers/gpu/nova-core/vgpu/commands.rs
@@ -41,6 +41,7 @@
     vgpu::{
         fw::{
             commands::{
+                encode_plugin_set_bme,
                 AssignedVfVgpuType,
                 VgpuProperties,
                 VgpuPropertiesSchema, //
@@ -292,3 +293,13 @@ pub(super) fn send_plugin_config(
 ) -> Result {
     rpc.rpc_call_nvkv(dev, RpcMessage::SetupConfigParamsAndInit, config)
 }
+
+/// Update the bus-mastering state reported to the GSP plugin.
+pub(super) fn set_plugin_bme(
+    dev: &device::Device,
+    rpc: &mut PluginRpc<'_, '_>,
+    enable: bool,
+) -> Result {
+    let bme = encode_plugin_set_bme(enable)?;
+    rpc.rpc_call_nvkv(dev, RpcMessage::UpdateBmeState, &bme)
+}
diff --git a/drivers/gpu/nova-core/vgpu/fw/commands.rs b/drivers/gpu/nova-core/vgpu/fw/commands.rs
index b8fe0ac0e865..476b3c8b09df 100644
--- a/drivers/gpu/nova-core/vgpu/fw/commands.rs
+++ b/drivers/gpu/nova-core/vgpu/fw/commands.rs
@@ -40,6 +40,7 @@
 pub(crate) enum RpcMessage {
     VersionNegotiation = bindings::MESSAGE_NV_VGPU_CPU_RPC_MSG_VERSION_NEGOTIATION,
     SetupConfigParamsAndInit = bindings::MESSAGE_NV_VGPU_CPU_RPC_MSG_SETUP_CONFIG_PARAMS_AND_INIT,
+    UpdateBmeState = bindings::MESSAGE_NV_VGPU_CPU_RPC_MSG_UPDATE_BME_STATE,
 }
 
 #[derive(Clone, Copy)]
@@ -322,6 +323,23 @@ pub(crate) fn encode_plugin_config_params(
     Ok(encoder.finish())
 }
 
+nvkv_encode! {
+    struct PluginSetBmeRequest {
+        bme_enable: Key<bool, 0x0100, u32>,
+    }
+}
+
+/// Encodes a plugin BME state update using the typed NVKV schema.
+pub(crate) fn encode_plugin_set_bme(enable: bool) -> Result<KVVec<u64>> {
+    let request = PluginSetBmeRequest {
+        bme_enable: enable.into(),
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
diff --git a/drivers/gpu/nova-core/vgpu/instance.rs b/drivers/gpu/nova-core/vgpu/instance.rs
index cde66231aa05..58bc0a7f1252 100644
--- a/drivers/gpu/nova-core/vgpu/instance.rs
+++ b/drivers/gpu/nova-core/vgpu/instance.rs
@@ -36,6 +36,7 @@
         send_cleanup,
         send_plugin_config,
         send_shutdown,
+        set_plugin_bme,
         BootloadError, //
     },
     fw::commands::{
@@ -167,6 +168,7 @@ fn activate(&mut self, vgpu: &VgpuManagerInner<'res>) -> Result {
         self.plugin_rpc.init_rpc()?;
         negotiate_plugin_version(dev, &mut self.plugin_rpc)?;
         self.configure_plugin(dev)?;
+        set_plugin_bme(dev, &mut self.plugin_rpc, true)?;
 
         Ok(())
     }
