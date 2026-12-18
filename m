Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF249606A331
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 07:24:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WWPESHwE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4315910E101;
	Fri, 18 Dec 2026 07:24:51 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013070.outbound.protection.outlook.com
 [40.107.201.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B62B710E3B5
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 07:24:44 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AiwdjPzUo2XDqGLLEaEyifhlYEM+O7LM7VLh+Gg1CTJjLTCH+4Iy/QNmujH1nJAplduKtyPGBFfOGYYSL+PDII4mWzBD/Z6dsbCH5o0uIrf84bYQRF+b0K+lfJpmlDSaG/6tNcMAYiNjOMPx8WdvFX466Svpsd8AY4R6giAOVXD1m84300O9pFHqF+N4EDLrZp3pVHGToXxZIBtuu8nTdD2PY9DYYiY/W6geFVQhxIA2pbKgR3LF/NlTLoBzd7/tCY8S2/RC1da5Bq74rgTxtsKTv12+qmGpVZliqUBmbhuDCFpcsai5SR8EjXZY03qpRD4LRncd1tQmyWUmUSt6xA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9MrxdECHAUBEkSo97I+cYEyvEIIsFAQVAglTFvCTJkI=;
 b=Vmta4qnjXsePQ8bGbn+3YqAxSdb2bc+3UB1t5CKdrNUoo6inLBKKvx3cXcUNdAdnJyBHy5dhmxP0X2EMClaO5hm/yxL/ku9mc/qnrZi6fAzvBDEleINk8V8iftBr/+7uFgnmyz0bwCijS9iKTNz3gLtHV6w7Q+bPlhiNvmZhEo9GPqMRPFn1YwMuUbAbckQa3RqPd4kyfII6qKf2GWXgxwM5lWBDkOPrTLEC/P9dGiVw8b3hg10+n2C8kvFJMB4q2izn2s4cuPaWGzyjLgbKU+bcMG/ip99yxkcSmj2c534dFUaSZXzyquUyMcN9ca8z9pP70qOKfkwfMeU4/qhstw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9MrxdECHAUBEkSo97I+cYEyvEIIsFAQVAglTFvCTJkI=;
 b=WWPESHwEeAXV3ZCNH71iViyhXNBrpIq/v3aXSJUOxt0Opt9BGGAz9KT83ZUMqi9y9NwRxzxu2Zkv8FRUDjAMzm27ejUWcr78yzNFBlQYGmumhYbbUWON5k46C6PeV/0BUjxmM8h+vvKf2Dh0UzrQlivnPV7IchnG3gWPx4/RYmcQ2JdnKXxWJ3EkIzGlJl8CWgY65lP9ZmdpCAeK1c6KdYYolBAyinCU4hTtD0IqbodFIuKJHFEpsdxNQpFCp9oz54vkkGliP95uvcyVcKnogyecixi0M+YeDd+UxRsvURG7qg9tg1dih0g1CdOhyBtNhsCwui1yVtp5CvS3/z7wew==
Received: from CH2PR14CA0036.namprd14.prod.outlook.com (2603:10b6:610:56::16)
 by CY1PR12MB9581.namprd12.prod.outlook.com (2603:10b6:930:fe::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 07:24:35 +0000
Received: from CH01EPF000BE940.namprd02.prod.outlook.com
 (2603:10b6:610:56:cafe::4) by CH2PR14CA0036.outlook.office365.com
 (2603:10b6:610:56::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 07:24:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CH01EPF000BE940.mail.protection.outlook.com (10.167.244.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 07:24:35 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 23:24:15 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 23:24:01 -0800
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
Subject: [PATCH v5 1/1] gpu: nova-core: add fwctl driver for firmware control
 interface
Date: Fri, 18 Dec 2026 12:53:32 +0530
Message-ID: <e5be492ba0eb44feeda12066ff5d10017fdb94e3.1797576992.git.alkumar@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797576992.git.alkumar@nvidia.com>
References: <cover.1797576992.git.alkumar@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE940:EE_|CY1PR12MB9581:EE_
X-MS-Office365-Filtering-Correlation-Id: 32ee6cc6-b497-45e7-b44a-08df5cd7f7ed
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|376014|7416014|1800799024|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261009223027099003|261021121427099003|261022105027099003|6133799003|261022113327099003|11063799006|13003099007|261022075727099003|3023799007;
X-Microsoft-Antispam-Message-Info: NfbSkFpMPTOjzYr4SYfaHZiKZLgWCQP3jJVdPKXV4ky8FZSggcQdnSvA0eAFMI6WxFe+D5r29E1nlpU5BHSPHCrldBcVbghwFFcUGgS98Wm2VKz5KJDmg7lEM+TuzWi3X729cSNvMXgtaqP8fcUmd8TVaJRC+3VxAeor6npqyTH64wez46Kxev/KRLpWkdGtmkJ0/LNYVm2I/IqC0ylWOpgy3eGazIw38sFgxv1GYp4Y4SFwnNafRRFz62cagh8Ua/LVMBI5un77nGNAGzn6t93JFaEP4pIU882tXZG5pzAK6te60IK50zeEhwb0n5fmiOws6LCJ5VPxwAikDz+5bb5RSoW5oEEMACiRPGHZs59khBtMnKRyCDj9z0ARhqDJCVZGPnn/JSkP7W8HwDxyxDkBaMt87MYayoCvs69NFZU4fEmuEmS0K7Xn3SWR4XdVHSA9wiZcl2B1cvYdW5SbC/FkWwult1NHi4lMj2WKHJG7WDxJYsAG4/wjCkuzRKzlweGYgVKpgQ/xIrnBgLfS3V1tGNavf1zTyeNAiaxyTEaLZz7Vp7+CLWwYmUiFTeONbzwIeUZbvpzMqHv27yoDU1JUFmU3ML8g1Yk9yP2k6Hs4SANrVhcwopEUhCdYpPhcgOC0cxXkmj03RHeIjL5iD716PGtFzxTbmqChzBQEbA2S230DHadk4WcmWpV1UO6VUWS5D6ATNMxeKkD8PgeAFQ==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(376014)(7416014)(1800799024)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261009223027099003)(261021121427099003)(261022105027099003)(6133799003)(261022113327099003)(11063799006)(13003099007)(261022075727099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ZZqWIgXiTAjc+2FZ7umG7m6c9BWJPhg0Qb2ebLeAYC6jG6OspVYp2pLwLFBJluN/WBDezBIJj78PwmY43UEiA8GwHQJ485y/dUdygwxbheDJDhFzv5TqOqbPKbYg8CGWdUPgm+qr3c6DH4sbiGyrWwQw0F+8Hpxo4BaHKl0NtE4qyufDa87HIoRq8RjQHuhSl28vx+EabRmyXFn2zEqblNja/2Zddgta8WudZBOM85OhxmhsDbPLNFMtVPz66jXX31D6GVUci5lzg7iRHy8bsCZ8HSFp8KiuKT9S7LoLrEt7p3qAp27jaNQXnBLFSkIUjjFg1RnRJEznyWb/hGRm5xMY10deVaunCx7xHV8iejSIIEzSteUmC/hdlkMMqZVxnLaV/VYC83PdySkKYKeVzUJQzQPQ9aZ9aRQIj/xsI4JXtNOg7ZEwvFQbFWv2L6gm
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:24:35.6041 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 32ee6cc6-b497-45e7-b44a-08df5cd7f7ed
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: CH01EPF000BE940.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY1PR12MB9581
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 drivers/gpu/drm/nova/Kconfig       |   1 +
 drivers/gpu/nova-core/Kconfig      |   2 +
 drivers/gpu/nova-core/driver.rs    |  23 ++++
 drivers/gpu/nova-core/fwctl.rs     | 181 +++++++++++++++++++++++++++++
 drivers/gpu/nova-core/gsp/fw.rs    |   5 +
 drivers/gpu/nova-core/nova_core.rs |   2 +
 include/uapi/fwctl/fwctl.h         |   1 +
 include/uapi/fwctl/nova-core.h     |  36 ++++++
 rust/kernel/fwctl.rs               |   2 +
 rust/uapi/uapi_helper.h            |   2 +
 11 files changed, 256 insertions(+)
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
diff --git a/drivers/gpu/drm/nova/Kconfig b/drivers/gpu/drm/nova/Kconfig
index ba16c74401f8..0214c5662678 100644
--- a/drivers/gpu/drm/nova/Kconfig
+++ b/drivers/gpu/drm/nova/Kconfig
@@ -5,6 +5,7 @@ config DRM_NOVA
 	depends on PCI
 	depends on RUST
 	depends on !CPU_BIG_ENDIAN
+	depends on FWCTL=y
 	select AUXILIARY_BUS
 	select NOVA_CORE
 	default n
diff --git a/drivers/gpu/nova-core/Kconfig b/drivers/gpu/nova-core/Kconfig
index 2e11e46c99c7..3431cac7f3ba 100644
--- a/drivers/gpu/nova-core/Kconfig
+++ b/drivers/gpu/nova-core/Kconfig
@@ -4,8 +4,10 @@ config NOVA_CORE
 	depends on PCI
 	depends on RUST
 	depends on !CPU_BIG_ENDIAN
+	depends on FWCTL=y
 	select AUXILIARY_BUS
 	select GPU_BUDDY
+	select RUST_FWCTL_ABSTRACTIONS
 	select RUST_FW_LOADER_ABSTRACTIONS
 	default n
 	help
diff --git a/drivers/gpu/nova-core/driver.rs b/drivers/gpu/nova-core/driver.rs
index bc32f7c48fd6..6047638e2ff5 100644
--- a/drivers/gpu/nova-core/driver.rs
+++ b/drivers/gpu/nova-core/driver.rs
@@ -3,6 +3,7 @@
 use kernel::{
     auxiliary,
     device::Core,
+    fwctl,
     io::resource,
     pci,
     pci::{
@@ -21,6 +22,10 @@
 
 use crate::{
     api::NovaCoreApi,
+    fwctl::{
+        NovaCoreFwCtl,
+        NovaCoreFwCtlData, //
+    },
     gpu::Gpu, //
 };
 
@@ -32,6 +37,9 @@ pub(crate) struct NovaCore<'bound> {
     #[allow(clippy::type_complexity)]
     #[uses('gpu: invariant)]
     _reg: auxiliary::Registration<'gpu, ForLt!(NovaCoreApi<'_>)>,
+    /// Unregisters fwctl and drains its callbacks before GPU resources are dropped.
+    #[uses('gpu: invariant)]
+    _fwctl: fwctl::Registration<'gpu, NovaCoreFwCtl>,
     #[pin]
     #[uses('bar1)]
     pub(crate) gpu: Gpu<'bar>,
@@ -178,6 +186,21 @@ fn probe<'bound>(
                     NovaCoreApi::new(pdev, gpu),
                 )?
             },
+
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
index 32fe9fea94b5..a9c44ebee23c 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -714,6 +714,11 @@ pub(crate) enum GmcCommandId with TryFrom<Bounded<u32, 24>> {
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
index 4c82eb86aa9f..59dc5ce0f03e 100644
--- a/drivers/gpu/nova-core/nova_core.rs
+++ b/drivers/gpu/nova-core/nova_core.rs
@@ -18,6 +18,7 @@
 mod fb;
 mod firmware;
 mod fsp;
+mod fwctl;
 mod gpu;
 mod gsp;
 mod irq;
@@ -120,6 +121,7 @@ fn init(module: &'static kernel::ThisModule) -> impl PinInit<Self, Error> {
     description: "Nova Core GPU driver",
     license: "GPL v2",
     firmware: [],
+    imports_ns: ["FWCTL"],
     params: {
         gsp_keep_logs: bool {
             default: false,
diff --git a/include/uapi/fwctl/fwctl.h b/include/uapi/fwctl/fwctl.h
index 2d6d4049c205..0e336cbbeb6b 100644
--- a/include/uapi/fwctl/fwctl.h
+++ b/include/uapi/fwctl/fwctl.h
@@ -46,6 +46,7 @@ enum fwctl_device_type {
 	FWCTL_DEVICE_TYPE_CXL = 2,
 	FWCTL_DEVICE_TYPE_BNXT = 3,
 	FWCTL_DEVICE_TYPE_PDS = 4,
+	FWCTL_DEVICE_TYPE_NOVA_CORE = 8,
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
