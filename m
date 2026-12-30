Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7693606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 09:32:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sganJ4vA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2A84F10EA73;
	Wed, 30 Dec 2026 09:32:04 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013020.outbound.protection.outlook.com
 [40.93.201.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6B71710E11A
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 09:31:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ptn9mMkhe/kxw7TKZEYqkkNoJ3S8Zl6Zr5uHh35DOovuEM4TNS1wFsSnBNia+ha+Ia0O+lfUmYMgWW54ft+PBf1yaOq3+uWsqgY1D3+PdgOCgfwbXsMv8mjP/GBrvRtC9H6pNbjjwYUtpgv5o7TZTIV6C3mtYFhchACWnI1EQBgbobAH6cqwiQTT7QiH9G7+bdTfUTAZJ89BnJLsdd9r8OW3Po9eAeqRFN067CyrkfFyAhTyZZpzNmtqlbaX1Ig73iDxWbw+V1XeY5TR5chMt42SAjQCA3Yv1o3+6a3ESHEssUDgNjNHkqpKIiUytiEIF9Ss4UARGMntHj62/IxqcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y/STDOiNIYKF2pkLVZ4kBEQ9hMKVybgLfPvW8UxJPt8=;
 b=wcSsSBkA12G1VjDkQ6jin9KHgDeMKdkyvwB90o4fIbs7wqObfwLpfKL43xgU85bbwixiE/fVAS6zu1dsUClrcWQSQLZYXWDShfJLSAVQA19HqrvU5nwdLDWX+elR+QLempZlLGIH7GIVbsMtQyNYoSyPtEH36TUjdyi9L0wFRwlpNU0GRZ6ZIQS8J/DRcx/awkkIGpga5tu2abLPmft5JYkesnEHxohoPb8EYjEAP6zUhNxt09bJtjr6Y2zdF3FoKy50ksRVNkHCRyi94vd3PdJeUjqkPv6HxyQQ6HIIK5bKKDbO7Yp7H1IPVyE7JWLiDkvXUUj+nhRL2z7NVRYFrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y/STDOiNIYKF2pkLVZ4kBEQ9hMKVybgLfPvW8UxJPt8=;
 b=sganJ4vABe0NMlg+VHR7gO3sHt6YIhb5rgQSYMe3dSeb3AIm5TSu2Hq8GzRJKI0VD3s59KpeA3IAB5iQA+nGptDxCWg7QuoPHU0274/pT67Jc1/14qhZD6T87SlMpx8lA5hsrUmuGHr2pzW0JEUbelTD0OYid7Fs2U3JKBvkSCcuvV31KixXPkbyhkwYLuy4yB1i2Up3js2PQCEiKcv7yIambui/y92vCa/myJczCUkpBsx375xbGF2NnNJJenNcF+/MLdo8CcrmERWnhUBlPooteG+Z4wT7T/VZOINshvZogys+dROlith5W7ngqdSHMXNkEo6Rd9CFQEL3qIsk7A==
Received: from BN0PR07CA0006.namprd07.prod.outlook.com (2603:10b6:408:141::23)
 by MW3PR12MB4474.namprd12.prod.outlook.com (2603:10b6:303:2e::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Wed, 30 Dec
 2026 09:31:51 +0000
Received: from BN1PEPF0001854B.namprd05.prod.outlook.com
 (2603:10b6:408:141:cafe::43) by BN0PR07CA0006.outlook.office365.com
 (2603:10b6:408:141::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Wed, 30
 Dec 2026 09:31:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN1PEPF0001854B.mail.protection.outlook.com (10.167.248.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 09:31:50 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 01:31:35 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 01:31:23 -0800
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
Subject: [PATCH v6 1/1] gpu: nova-core: add fwctl driver for firmware control
 interface
Date: Wed, 30 Dec 2026 15:00:56 +0530
Message-ID: <22165a091f415e1a5dca886687af767060f05465.1798620169.git.alkumar@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798620169.git.alkumar@nvidia.com>
References: <cover.1798620169.git.alkumar@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN1PEPF0001854B:EE_|MW3PR12MB4474:EE_
X-MS-Office365-Filtering-Correlation-Id: a438d582-a1b6-47de-7fe0-08df6657bbb6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|82310400026|36860700016|261223233116899003|1800799024|23010399003|11063799006|56012099006|6133799003|3023799007|13003099007|22082099003|18002099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|261022113327099003|10067099003;
X-Microsoft-Antispam-Message-Info: vlzBaVWpk0qRh6WvLDppNiiGJcfwXygxEnMVgwbv/AbTV0tgPoG1YBcK5ubuwGlvKU7A9F0+gbDe7lv+lsIse6c5VzdIU5eX+cnQErW94AZbWtxe+Hs5BauSvvRnxi8Qh/zhYF1bT9JAqyCDFTGtehfR1t8DXG3EIEEag28N9Gy22M+/gwlzyRnylKAsLlAnKO6GJiu9aSB415xi4WQEx2pwwxJI6WDZzWEe9ocLYEcZ1Y+UND5cLiiteBYbqIGYg8yv3QiPPYz4wbUvfIN2yseqahUBXqAluSQ/nvvsZhHQDB6G3ip6V8damByaBLmAdEdNaHANp2x2V/LX8q9C2mLcw2sOl7WPtKIbvKIjDXSE7W56ImKcBxak2GW52iiG3cvoaa9PwImQlz2JLUvul3qyo7WlXasLHVsw3DNiofG+4JkHmdiKoFLnx9pBm9SDppyZbtsWUTJTrG5HR0NAuHcvkFhcEIDt3y7j/BJepUS+ygr3oz+6wMswSL//sEXnXDy8lJ9bAeABqFi6Sqx2vEB+ThraAk2Vrumr8yex9pqdFhrlmC8mwdPzUzW1EKLcrJsfHkHiOkKqVjwefO87AtbtqasP2Hlas12G9So7yDb2hi0QZaSGiNQqpoDJh895ilf6ipLpOg2+wHc5/cEGZwSICxXFujr03lMf1Uf8tnCc5mPBVcRf+sG1XshBb0IFgQNKD5Lw1fvX1jDFSIFZ9A==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(261223233116899003)(1800799024)(23010399003)(11063799006)(56012099006)(6133799003)(3023799007)(13003099007)(22082099003)(18002099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022113327099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: tXMg3qMQ//+VOLsl4oRlExAqEwh9OxO1nOM72hCRL/kbGT49rdZh2a2WzTxE143dBHgRm4coblxF35dnYX+xJ6ukWCy27mw9EzkP3TTGwf7vbLFS8baN46fQEx3j/0qYxqqWjEA5H1RGy0Q0B4za97SJdgr/TyUB5YZsPUzNVUEme30cRpy53RGAzmCtR9RGeYXRuMqYj1FrbxrOiQBrcYUbLA0WpLY3+B/nigHfiupuQW9eiL+kgPpolkDdmIw7nSlK4JZ7YgBaSoMpm8Swd8sf/oYJzANvmkPuXuV9U3V8qh+ngMfW4di01FBvoUmll/AOyr28nbJyItGOtdawOa0gzv8DtU8mOHSQfYoPr7giX+WA/NrfMpkdNwqVvm7TRCRpZOrOIgFBfcnXgnxvO8Dbvm/+eL7ZnwfUeUVCzKlubphs+QoeOmAQK9sh2W1k
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 09:31:50.6025 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a438d582-a1b6-47de-7fe0-08df6657bbb6
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BN1PEPF0001854B.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4474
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zhi Wang <zhiw@nvidia.com>

Add a fwctl driver that provides an interface for userspace to issue
GMC API commands to the GSP. Userspace supplies the command ID and
payload while the transport headers remain internal to the kernel.

Allow the seven vGPU management commands in the configuration scope.
Reject all other commands and scopes.

Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 MAINTAINERS                        |   1 +
 drivers/gpu/nova-core/Kconfig      |  12 ++
 drivers/gpu/nova-core/driver.rs    |  28 +++++
 drivers/gpu/nova-core/fwctl.rs     | 181 +++++++++++++++++++++++++++++
 drivers/gpu/nova-core/gsp/fw.rs    |   5 +
 drivers/gpu/nova-core/nova_core.rs |   3 +
 include/uapi/fwctl/fwctl.h         |   1 +
 include/uapi/fwctl/nova-core.h     |  36 ++++++
 rust/kernel/fwctl.rs               |   2 +
 rust/uapi/uapi_helper.h            |   2 +
 10 files changed, 271 insertions(+)
 create mode 100644 drivers/gpu/nova-core/fwctl.rs
 create mode 100644 include/uapi/fwctl/nova-core.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 49b3d2d26e97..84bfc3ef2ae0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -8583,6 +8583,7 @@ C:	irc://irc.oftc.net/nouveau
 T:	git https://gitlab.freedesktop.org/drm/rust/kernel.git drm-rust-next
 F:	Documentation/gpu/nova/
 F:	drivers/gpu/nova-core/
+F:	include/uapi/fwctl/nova-core.h
 
 DRM DRIVER FOR NVIDIA GPUS [RUST]
 M:	Danilo Krummrich <dakr@kernel.org>
diff --git a/drivers/gpu/nova-core/Kconfig b/drivers/gpu/nova-core/Kconfig
index 2e11e46c99c7..457e0213bd05 100644
--- a/drivers/gpu/nova-core/Kconfig
+++ b/drivers/gpu/nova-core/Kconfig
@@ -17,6 +17,18 @@ config NOVA_CORE
 
 	  If M is selected, the module will be called nova-core.
 
+config NOVA_CORE_FWCTL
+	bool "Firmware control for Nova Core"
+	depends on NOVA_CORE && FWCTL=y
+	select RUST_FWCTL_ABSTRACTIONS
+	default y
+	help
+	  Enable a firmware control device for each Nova GPU. Userspace tools
+	  can use it to query supported vGPU types and manage their assignments.
+	  The FWCTL framework must be built into the kernel.
+
+	  Say N to omit the firmware control endpoint.
+
 config NOVA_CORE_SELFTESTS
 	bool "Nova Core driver self-tests"
 	depends on NOVA_CORE
diff --git a/drivers/gpu/nova-core/driver.rs b/drivers/gpu/nova-core/driver.rs
index bc32f7c48fd6..3100407cc1c9 100644
--- a/drivers/gpu/nova-core/driver.rs
+++ b/drivers/gpu/nova-core/driver.rs
@@ -19,6 +19,14 @@
     types::ForLt,
 };
 
+#[cfg(CONFIG_NOVA_CORE_FWCTL)]
+use kernel::fwctl;
+
+#[cfg(CONFIG_NOVA_CORE_FWCTL)]
+use crate::fwctl::{
+    NovaCoreFwCtl,
+    NovaCoreFwCtlData, //
+};
 use crate::{
     api::NovaCoreApi,
     gpu::Gpu, //
@@ -32,6 +40,10 @@ pub(crate) struct NovaCore<'bound> {
     #[allow(clippy::type_complexity)]
     #[uses('gpu: invariant)]
     _reg: auxiliary::Registration<'gpu, ForLt!(NovaCoreApi<'_>)>,
+    /// Unregisters fwctl and drains its callbacks before GPU resources are dropped.
+    #[cfg(CONFIG_NOVA_CORE_FWCTL)]
+    #[uses('gpu: invariant)]
+    _fwctl: fwctl::Registration<'gpu, NovaCoreFwCtl>,
     #[pin]
     #[uses('bar1)]
     pub(crate) gpu: Gpu<'bar>,
@@ -178,6 +190,22 @@ fn probe<'bound>(
                     NovaCoreApi::new(pdev, gpu),
                 )?
             },
+
+            #[cfg(CONFIG_NOVA_CORE_FWCTL)]
+            _fwctl: {
+                let fwctl_dev = fwctl::Device::<NovaCoreFwCtl>::new(pdev.as_ref())?;
+
+                // SAFETY: The device is newly allocated, unregistered, and parented to `pdev`.
+                // The self-referential borrow keeps `gpu` alive until fwctl is unregistered
+                // and its callbacks are drained. `NovaCore` is dropped before `pdev` unbinds.
+                unsafe {
+                    fwctl::Registration::new(
+                        pdev.as_ref(),
+                        &fwctl_dev,
+                        NovaCoreFwCtlData::new(gpu.get_ref().cmdq()),
+                    )?
+                }
+            },
         })
     }
 }
diff --git a/drivers/gpu/nova-core/fwctl.rs b/drivers/gpu/nova-core/fwctl.rs
new file mode 100644
index 000000000000..ebb64915e6a1
--- /dev/null
+++ b/drivers/gpu/nova-core/fwctl.rs
@@ -0,0 +1,181 @@
+// SPDX-License-Identifier: GPL-2.0
+
+//! fwctl driver for nova-core GMC API pass-through.
+
+use core::convert::Infallible;
+
+use kernel::{
+    fwctl::{
+        self,
+        DeviceType,
+        FwRpcResponse,
+        RpcScope, //
+    },
+    prelude::*,
+    transmute::{
+        AsBytes,
+        FromBytes, //
+    },
+    uapi, //
+};
+
+use crate::gsp::{
+    cmdq::{
+        gmc::{
+            CommandPayload,
+            CommandToGsp,
+            MessageFromGsp,
+            MessagePayload, //
+        },
+        Cmdq,
+    },
+    GmcCommandId,
+};
+
+/// Resources used by fwctl callbacks while the GPU is bound.
+#[pin_data]
+pub(crate) struct NovaCoreFwCtlData<'a> {
+    cmdq: &'a Cmdq<'a>,
+}
+
+impl<'a> NovaCoreFwCtlData<'a> {
+    pub(crate) fn new(cmdq: &'a Cmdq<'a>) -> impl PinInit<Self, Error> {
+        try_pin_init!(Self { cmdq })
+    }
+}
+
+/// Per-file fwctl context for nova-core.
+#[pin_data]
+pub(crate) struct NovaCoreFwCtl {}
+
+impl fwctl::Operations for NovaCoreFwCtl {
+    type RegistrationData<'a> = NovaCoreFwCtlData<'a>;
+
+    const DEVICE_TYPE: DeviceType = DeviceType::NovaCore;
+
+    fn open<'a>(
+        _device: &fwctl::Device<Self>,
+        _reg_data: &Self::RegistrationData<'a>,
+    ) -> impl PinInit<Self, Error> {
+        try_pin_init!(Self {})
+    }
+
+    fn fw_rpc<'a>(
+        _this: Pin<&Self>,
+        _device: &fwctl::Device<Self>,
+        reg_data: &Self::RegistrationData<'a>,
+        scope: RpcScope,
+        rpc_buf: &mut [u8],
+        _max_output_len: usize,
+    ) -> Result<FwRpcResponse, Error> {
+        let (mut header, payload) = RpcHeader::from_bytes_copy_prefix(rpc_buf).ok_or(EINVAL)?;
+        let command_id = header.0.command_id;
+
+        if header.0.status != 0 {
+            return Err(EINVAL);
+        }
+        if !matches!(scope, RpcScope::Configuration) {
+            return Err(EPERM);
+        }
+
+        let header_len = size_of::<RpcHeader>();
+        match send_command(reg_data.cmdq, command_id, payload)? {
+            Ok(Response(mut out)) => {
+                out[..header_len].copy_from_slice(header.as_bytes());
+                Ok(FwRpcResponse::NewBuffer(out))
+            }
+            Err(status) => {
+                header.0.status = status;
+                rpc_buf[..header_len].copy_from_slice(header.as_bytes());
+                Ok(FwRpcResponse::InPlace(header_len))
+            }
+        }
+    }
+}
+
+/// UAPI request/response header copied independently of the input buffer's alignment.
+#[repr(transparent)]
+struct RpcHeader(uapi::fwctl_rpc_nova_core);
+
+// SAFETY: The UAPI structure only contains two `u32` fields, so all bit patterns are valid
+// and it has no interior mutability.
+unsafe impl FromBytes for RpcHeader {}
+
+// SAFETY: The UAPI structure is `repr(C)` with two consecutive `u32` fields and no padding.
+// The wrapper is transparent and contains no kernel pointers or interior mutability.
+unsafe impl AsBytes for RpcHeader {}
+
+const GSP_GMC_MAX_RESPONSE_SIZE: usize = 16_384;
+
+/// FWCTL output buffer with space for the header followed by the firmware reply.
+struct Response(KVVec<u8>);
+
+impl MessageFromGsp for Response {
+    type InitError = Error;
+
+    fn read(payload: &mut MessagePayload<'_>) -> Result<Self> {
+        let reply_len = payload.len();
+        if reply_len > GSP_GMC_MAX_RESPONSE_SIZE {
+            return Err(EMSGSIZE);
+        }
+
+        let header_len = size_of::<RpcHeader>();
+        let mut out = KVVec::zeroed(header_len + reply_len, GFP_KERNEL)?;
+        payload.read_exact(&mut out[header_len..])?;
+        Ok(Self(out))
+    }
+}
+
+// Define typed requests and the exact command allowlist together.
+macro_rules! fwctl_commands {
+    ($($command:ident),+ $(,)?) => {
+        $(
+            struct $command<'a>(&'a [u8]);
+
+            impl CommandToGsp for $command<'_> {
+                const COMMAND: GmcCommandId = GmcCommandId::$command;
+                type Command = ();
+                type Reply = Response;
+                const MAX_REPLY_SIZE: u32 = cv!(GSP_GMC_MAX_RESPONSE_SIZE);
+                type InitError = Infallible;
+
+                fn init(&self) -> impl Init<Self::Command, Self::InitError> {
+                    pin_init::init_zeroed()
+                }
+
+                fn variable_payload_len(&self) -> usize {
+                    self.0.len()
+                }
+
+                fn init_variable_payload(&self, dst: &mut CommandPayload<'_>) -> Result {
+                    dst.write_all(self.0)
+                }
+            }
+        )+
+
+        fn send_command(
+            cmdq: &Cmdq<'_>,
+            command_id: u32,
+            payload: &[u8],
+        ) -> Result<Result<Response, u32>> {
+            // CAST: `GmcCommandId` is `repr(u32)`, so these casts are lossless.
+            match command_id {
+                $(
+                    id if id == GmcCommandId::$command as u32 => cmdq
+                        .send_gmc_command($command(payload), |_| Ok(())),
+                )+
+                _ => Err(EPERM),
+            }
+        }
+    };
+}
+
+fwctl_commands! {
+    AddVgpuType,
+    QuerySupportedVgpuTypes,
+    QueryCreatableVgpuTypes,
+    AssignVgpuType,
+    DeassignVgpuType,
+    QueryVgpuProperties,
+    QueryAssignedVfVgpuType,
+}
diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index c811f0e91be0..0130309e3f29 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -658,6 +658,11 @@ pub(crate) enum GmcCommandId with TryFrom<Bounded<u32, 24>> {
         ExecGenericBootloader = bindings::GMCAPI_COMMANDS_GMCAPI_CMD_EXEC_GENERIC_BOOTLOADER,
         ExecHsBinary = bindings::GMCAPI_COMMANDS_GMCAPI_CMD_EXEC_HS_BINARY,
         GspSuspend = bindings::GMCAPI_COMMANDS_GMCAPI_CMD_GSP_SUSPEND,
+        AddVgpuType = bindings::GMCAPI_COMMANDS_GMCAPI_CMD_ADD_VGPU_TYPE,
+        QuerySupportedVgpuTypes = bindings::GMCAPI_COMMANDS_GMCAPI_CMD_QUERY_SUPPORTED_VGPU_TYPES,
+        QueryCreatableVgpuTypes = bindings::GMCAPI_COMMANDS_GMCAPI_CMD_QUERY_CREATABLE_VGPU_TYPES,
+        AssignVgpuType = bindings::GMCAPI_COMMANDS_GMCAPI_CMD_ASSIGN_VGPU_TYPE,
+        DeassignVgpuType = bindings::GMCAPI_COMMANDS_GMCAPI_CMD_DEASSIGN_VGPU_TYPE,
         QueryVgpuProperties = bindings::GMCAPI_COMMANDS_GMCAPI_CMD_QUERY_VGPU_PROPERTIES,
         QueryAssignedVfVgpuType = bindings::GMCAPI_COMMANDS_GMCAPI_CMD_QUERY_ASSIGNED_VF_VGPU_TYPE,
         BootloadGspVgpuPluginTask =
diff --git a/drivers/gpu/nova-core/nova_core.rs b/drivers/gpu/nova-core/nova_core.rs
index 4c82eb86aa9f..bcc0f8f523be 100644
--- a/drivers/gpu/nova-core/nova_core.rs
+++ b/drivers/gpu/nova-core/nova_core.rs
@@ -18,6 +18,8 @@
 mod fb;
 mod firmware;
 mod fsp;
+#[cfg(CONFIG_NOVA_CORE_FWCTL)]
+mod fwctl;
 mod gpu;
 mod gsp;
 mod irq;
@@ -120,6 +122,7 @@ fn init(module: &'static kernel::ThisModule) -> impl PinInit<Self, Error> {
     description: "Nova Core GPU driver",
     license: "GPL v2",
     firmware: [],
+    imports_ns: ["FWCTL"],
     params: {
         gsp_keep_logs: bool {
             default: false,
diff --git a/include/uapi/fwctl/fwctl.h b/include/uapi/fwctl/fwctl.h
index 2d6d4049c205..c14ec722a8a3 100644
--- a/include/uapi/fwctl/fwctl.h
+++ b/include/uapi/fwctl/fwctl.h
@@ -46,6 +46,7 @@ enum fwctl_device_type {
 	FWCTL_DEVICE_TYPE_CXL = 2,
 	FWCTL_DEVICE_TYPE_BNXT = 3,
 	FWCTL_DEVICE_TYPE_PDS = 4,
+	FWCTL_DEVICE_TYPE_NOVA_CORE = 5,
 };
 
 /**
diff --git a/include/uapi/fwctl/nova-core.h b/include/uapi/fwctl/nova-core.h
new file mode 100644
index 000000000000..4cddbc995c46
--- /dev/null
+++ b/include/uapi/fwctl/nova-core.h
@@ -0,0 +1,36 @@
+/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
+/*
+ * Copyright (c) 2025-2026, NVIDIA CORPORATION & AFFILIATES
+ *
+ * NVIDIA nova-core fwctl interface. All fwctl traffic uses the GMC API
+ * transport. User-space supplies a command_id and optional payload; the
+ * kernel constructs the GMC transport headers, validates the command_id
+ * against the permitted set for the requested scope, and returns the
+ * firmware status and any response payload.
+ *
+ * The device_type for this file is FWCTL_DEVICE_TYPE_NOVA_CORE.
+ */
+#ifndef _UAPI_FWCTL_NOVA_CORE_H
+#define _UAPI_FWCTL_NOVA_CORE_H
+
+#include <linux/types.h>
+
+/**
+ * struct fwctl_rpc_nova_core - ioctl(FWCTL_RPC) in/out buffer format
+ * @command_id: GMC API command identifier (from GMCAPI_COMMANDS).
+ * @status: Must be zero on input. On output, the firmware NV_STATUS
+ *          (zero on success).
+ *
+ * The request buffer passed to FWCTL_RPC begins with this header,
+ * followed by the command-specific payload bytes (if any).
+ *
+ * The response buffer returned by FWCTL_RPC begins with this header,
+ * echoing the command_id. If status is zero, the response payload (if any)
+ * follows the header. A nonzero status returns the header alone.
+ */
+struct fwctl_rpc_nova_core {
+	__u32 command_id;
+	__u32 status;
+};
+
+#endif
diff --git a/rust/kernel/fwctl.rs b/rust/kernel/fwctl.rs
index b7778e4d5ee0..92e1cdf6da2d 100644
--- a/rust/kernel/fwctl.rs
+++ b/rust/kernel/fwctl.rs
@@ -44,6 +44,8 @@ pub enum DeviceType {
     Pds = bindings::fwctl_device_type_FWCTL_DEVICE_TYPE_PDS,
     /// Broadcom NetXtreme (bnxt) device.
     Bnxt = bindings::fwctl_device_type_FWCTL_DEVICE_TYPE_BNXT,
+    /// NVIDIA nova-core GPU device.
+    NovaCore = bindings::fwctl_device_type_FWCTL_DEVICE_TYPE_NOVA_CORE,
 }
 
 /// Scope of access for an RPC request.
diff --git a/rust/uapi/uapi_helper.h b/rust/uapi/uapi_helper.h
index 44fb6203c0ad..428a756a9b5c 100644
--- a/rust/uapi/uapi_helper.h
+++ b/rust/uapi/uapi_helper.h
@@ -11,6 +11,8 @@
 #include <uapi/drm/drm.h>
 #include <uapi/drm/nova_drm.h>
 #include <uapi/drm/panthor_drm.h>
+#include <uapi/fwctl/fwctl.h>
+#include <uapi/fwctl/nova-core.h>
 #include <uapi/linux/android/binder.h>
 #include <uapi/linux/android/binder_netlink.h>
 #include <uapi/linux/ioctl.h>
