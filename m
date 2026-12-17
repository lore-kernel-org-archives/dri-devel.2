Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7623D606BBBA
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MzG9UOqZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE6F4113343;
	Thu, 17 Dec 2026 18:53:17 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013060.outbound.protection.outlook.com
 [40.107.201.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F1CC7113343
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:53:11 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KTFYRaE2GMkyLNFUel5W4GScZT299GQ4VkLM1l5904gGETgM6F3yfR2ccRzr+Rl3R0c2JFmnhX0S0lWcKXBba5dZDjDCGv0gDs3c40FX1jsT6XqMnpwg1/ZtFos1DIXyQ5RLbEVj3MTfw7kp+06Ukh2ka24gm31WTQi5RdngG6J7i3GxFZHvSCs1Q2W63E9ej6rTlSmn+TP6kxBXk/WsJu4hfua+TX1D52KXoUZTRZYP/yLpiVbAVZu1ZO+FBNAZHeOJFel09Sx7tSNP9l3hS75wQTeke6zK/swRbpCGJ73P4jh2t317eRiCVHydCPXL+G+Q2ichDqwSLQet0DFvyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EzQ0g/cyikQnHfcq9cMxoR8D9aBDdETXbzI41Sfv0Xs=;
 b=fLaZIlDALsZlBnFd3E1tw1KXpMdKIfN12OtiSoJ13DvDJjuBZtdc55Nc5tjYKGFW5Y5tYMrSO7qTB3WUSRV2V69wnYnBUnI14L5y1FFp9kS2BzR2g56hEzuNZEd+CHh1978Z4YF3R/nmnvKgC1LD4AYYTUppVqr9smYCBtbbyiJmzoejU7XgJ+bGbJRaB0ElGKnkJDA3phbHS95wyai8nWBX2ZhX+RTy2iuIg/pWWGAriDW8u6MXlq6lpR3A7+0fJ10VL7H7Nha49ElNA008bBaaHeZkWRZlpiDFadxsp/87wo5xkNpa6dHoGMD1pMlf57KzVlV+TFr8TJQLhcqMgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EzQ0g/cyikQnHfcq9cMxoR8D9aBDdETXbzI41Sfv0Xs=;
 b=MzG9UOqZccziV4uXT3ukbNI5wneq9YjbaE2wHLqwwx3RtpLl7IJ47SO1/hxloWoFVjl+JuUJnSbDkARJ7nnebggofdQH06ZVETd9J6LNUwHcFc05jjs9VeMnfeDSyhOfUVSlO+AYZdfcHxD8Jr+9Y2BkOZ5B7BrXs4wN+7MWrEi8X9/Ek/+BfKcEPCy4vullNparDa/Bro7jiFej305fQzjb3OIv9NDaiPc0MX0CZgYHAsgOT4Eh4b8mO+czE38LIsi08VjsySmsQm523HbvFiNrqYK8/BSNvG+1VhPy8fv0hZOaU7wHKF/WLeHotJmA4CznAGVqDF9wWBjkcDUOCg==
Received: from CH0PR04CA0097.namprd04.prod.outlook.com (2603:10b6:610:75::12)
 by CY8PR12MB8316.namprd12.prod.outlook.com (2603:10b6:930:7a::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 18:53:08 +0000
Received: from CH2PEPF00016D4A.namprd02.prod.outlook.com
 (2603:10b6:610:75:cafe::2e) by CH0PR04CA0097.outlook.office365.com
 (2603:10b6:610:75::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 18:53:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 CH2PEPF00016D4A.mail.protection.outlook.com (10.167.244.119) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 18:53:07 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 10:52:26 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 10:52:11 -0800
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
Subject: [PATCH v8 28/32] gpu: nova-core: vgpu: update the GSP plugin BME state
Date: Fri, 18 Dec 2026 00:14:36 +0530
Message-ID: <eb2f1effdaef9bfb3a471470170c9ec783a96eb8.1797530386.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4A:EE_|CY8PR12MB8316:EE_
X-MS-Office365-Filtering-Correlation-Id: 672bf93d-ddf1-4b39-9333-08df5c6efd9a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|7416014|1800799024|36860700016|11063799006|56012099006|6133799003|3023799007|18002099003|22082099003|261022075727099003|261026121527099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: RcUvdLyP0iCifsxZJYG00TVLze14agzofTeoorlFKceZ2YXEiUpCh9BcVykG7RmbLNAIA45n3k6YCrjOuUYTCH47B1yDLd4VrYCNPheRBUbK+7dqhXsdOKWAlvGBIvHnKi97dQn7vfbA2Ddlx0uQJo6OLDfI9zw9po+nQiotyM9onImTodOg/Z1qHq447CJl7k23aH2G5tT/84z3pI2h30Dm5HTT+hlwyhFznrkx8RChV+7b8w9C/UKeQL7S3HucQ80v/cT06ZrAbvx2PRMX+3stZFaJIZSgVmatiHsWeigdzpFHhKonSrAzZABnURc2lWYetz4/fSR6NSqvKQPVA1iknLTrKmlrgfSQO/sSM/5QYBVi509yoSzm2Tv/2RiXuJwjtUnRgA8a3UCtPfeUDpndWy/8kIJQ46Rqgs56Lap7031w+u4AaMIVF113mEbV+VJzquGJNypgmnhAqLc0tc6GyS/fOe4/Pfpn/f+MP9RYkA7uHfRYqf8vm1KM1KGs3nOOSmQDu/QpoJLQYrbbGHVqQByh7pGkrGMNdXe+XmYIHSYE8FTWCu7QoVjrURLmZ9CZneCPVHA3Hf/ijdW9py7fa9Jhu/2YSnIsP0Z4KfoyfPdghkrahn/8Tf3GNYMVx7Eyqgpf2Gjq7sLLiEgXPKjpvVxyEVymWsKJ0lLr8vzsJAD7XhRfU4OF+jOGkT5yiO6tne7BTqcLuT2kwxgu9g==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(7416014)(1800799024)(36860700016)(11063799006)(56012099006)(6133799003)(3023799007)(18002099003)(22082099003)(261022075727099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: o+69EOafRaTxZuFbv2aRsqgzUViMxTsLfXXmGz9F/ZqZGv8KuHh4ME1m20k2imxwQYC75lTE0Xf6cXeRa/Mdeqaiu+FptldjMRCQ1YLHDf5ekBSR8awUzYDwNrU1i2V7No3GTEAgVH5fLAcwBP6JSw5ghX4AJ+ksSQnqbx4OpFNmQFXKr8InNEZHNa/8VCZLKlivoLwpknGTVQejm8FsCbAD3d12fYrWIaa5qBq7H6R/IJ/sKG7fRHt90W58ekKpJnKCm4gOJn9qfe8muhdMV/bkNYkZDehtx+FZ1HaRafGOu1OJdANaQKv+fHxMeOCI+RlJPiaRaYJuPCSSSD6v/EvzKM0EfwgUY8CYxZIGOHalglVBR3+yCjQwY2hKkIH/e61Z9yp5rowaj04IHlKfk34q9WudwtZOsiVrj5gBWisjtAnjFoAr/awENruh10BE
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:53:07.7680 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 672bf93d-ddf1-4b39-9333-08df5c6efd9a
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF00016D4A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8316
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
