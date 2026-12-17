Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30B966071240
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:51:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dS+Dxgj5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 88AB410E0B5;
	Thu, 17 Dec 2026 18:51:51 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013051.outbound.protection.outlook.com
 [40.93.196.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 776B5113340
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:51:45 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tgNpjBHyH9iHc4+qFzVZV3gdocu8oFe9tFfayUb9FmfK+W9lFZuJdv4hY6AUg2LuyYNGwS87bIQPI5I5qHwFe8k2TXPchvLIsOrRlAfTscj+wo7zgauwHSiZgk42MF2a2LLAtgRU59RYhJtvHjUuzfPIXMZ5UJZOORc3eoM2IELGNdhE9LW+9myVxZHls65LQ0e3GnPYIdbcQzXhnrd3lchSk+yBzS+gaND3mJBHomjOkzloNpMkb05zXfq1ie5sqzcLsjXzc26390PucKLvLEWzgQiRFS2dctkcS5vGEZJbb3q1MO038fQPx7YSi/zWnnYbQRZJ0hk/OY1BnRGE+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3gDxit7RSr6H7NURhIFs0O4tG2wzJtw8dBekLClqjlU=;
 b=CLzWcYpPYxEDNl00Ml91LilCvaTPlZB5cdTbO/GJAwrUfAgVlq+mzdIb3QzikfAtNMfp9VchzvHNvi7q/1eDNjcqWHMErmAtJ+eFsooQxtneiE8TKF2a0nTPfDBAic3GvRLRYW/V2s7WL0CPb8NRKFkI/X4/BSoPdbSywOALFzO7S9ZL782nkEA3bBbmzGSpdWZ95hJUjGT6ioPlgF516o+qU0EO94bJAjTWptwy49rigSWpPLZOM1F3dgSzZQ67EJsxb0kjWSkbcDBkGfMye678O6o+WiEynnfRk2aHfUxzz0jDmfRQz6v0NtDxSQkaAFAPwn9RhQUktak2WvrkQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3gDxit7RSr6H7NURhIFs0O4tG2wzJtw8dBekLClqjlU=;
 b=dS+Dxgj5N5mxp+USctEvftpEmhf4ssSw92mTdcqZY96Gssjqg9kVAMEsetTEpyj6/Nj1RQbfq97Ta1f4vmT/yXqJ9oxdH0RQuie1wccm85qavVY7+fC68kd1l5lpa8n0t/cf9TyGDuqLmo8zH/lPc/RMErneaOcjQsyprJ9siAV/7tVQmPiubIS3ZeQFb4PmtGLou7GrGc+Kx6YYEY47lluOpl1fV7y4QFAGOuYLktA/vHlLtc9gF15oOhQ6yzUl/sViaBRmXTEzTovH1RvPoyip+E/gwExDekwLdhLnRvVqFiHUQLcMRZL03zd4qXiY/2NiJCNkMaxw0DBp7QZkUg==
Received: from BY3PR05CA0027.namprd05.prod.outlook.com (2603:10b6:a03:254::32)
 by CH3PR12MB9283.namprd12.prod.outlook.com (2603:10b6:610:1cd::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 18:51:36 +0000
Received: from BY1PEPF00026959.namprd05.prod.outlook.com
 (2603:10b6:a03:254:cafe::9) by BY3PR05CA0027.outlook.office365.com
 (2603:10b6:a03:254::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Thu, 17
 Dec 2026 18:51:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BY1PEPF00026959.mail.protection.outlook.com (10.167.244.170) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 18:51:36 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 10:51:11 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 10:50:56 -0800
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
Subject: [PATCH v8 23/32] gpu: nova-core: vgpu: add instance boot
Date: Fri, 18 Dec 2026 00:14:31 +0530
Message-ID: <549361e341d27f8097d8e86c031cf63dda78cd39.1797530386.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF00026959:EE_|CH3PR12MB9283:EE_
X-MS-Office365-Filtering-Correlation-Id: 55a4474d-8681-4c32-dd03-08df5c6ec6bc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|82310400026|23010399003|1800799024|36860700016|22082099003|18002099003|10067099003|261022105027099003|56012099006|261102123227099003|261021121427099003|261021135927099003|261026140227099003|261021123027099003|261028144727099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: h3S4PRzMi3SQhPOaNQjB/eLu8PN1zkuLs0CtLRxYcvl9iCmY37Qi2YA7Nl6tHqiwGwLgVsR1Psw9WaSOSBvhFzz502CA2c13J3PId59yGSrOXPcfElfEOvfjDXx+egZtXOLKz6cfICPJx1m1lsQwVlOTr9FA1ubNrUJe2BRBu06N8Szk7dluTCTHsZeKQvBnbKYiDDhhV5OeZ8x6+6mouzvsN83W4kdDU/HE+ycOuqT7HkCoS4LWPLkr7kjrYrIsYjaZRlFwHzrT/m4LMigJ4Brq1HAPjTkPmNi7NVhRCpbvddldl+eLwbgubcIqVxZ4ii1TxndiFZHNL5E90hIOU7qZ1nDToPah/hAHIEO7na9eXMrKEjdXc0WisDAE1ZEn7GzRh6eIYgftS/ULSAgTpbb37DYmCvtm6XGtN+nucMBtV+ya/258+naKxOHfO3DVYxDaLhsLNvwESBqgoRqmsnSwVGI9Lvp/PJejNgFn/XDahV26QFE4NXvf8FMa//+BDvfPigMSJBLOB5yyFa4mfyeQvi06degMM+u+JkNVCkgFIjEdtX00124ACQ7EsfzXYUsjyLVEzt7BsBPSxEl3PunpMjfHEXhrkB7H1YKGMn6HTEfrC86JHO/RWQdDxIZjznUUto3lIeHdyA77auXbKTLhRXf5S/0YRym5Im94J43ds+ij7ZBUz/CKOzsgkYyB9x+r57TiWHbweurKoRBL0g==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(82310400026)(23010399003)(1800799024)(36860700016)(22082099003)(18002099003)(10067099003)(261022105027099003)(56012099006)(261102123227099003)(261021121427099003)(261021135927099003)(261026140227099003)(261021123027099003)(261028144727099003)(261009223027099003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: sRsXIIufnPOBQCeEAjEVnypKFDBR9Q+x//pYWajblGBFMFKiFKBULz6KYWndxek2vFHyHHG352toczmb5IhxkgXX8JSVYkng6kt0kX5zbjZ5p72+7dPzHh0QZV9/OhEUTbNEB7hvjtG+RNAKLuKvhVsfeV2zBYXHd6AEZm86uHElCKGHtjPd7mIsinosZ6fsTcbifuYE7lC7IP/n56mqN1FSXuAnBI6hAtaYyC1VUWmZF9/wRde6gKCaZk3grWzoQvNklzZDzjVrVaFNWntW0Xb39fW0BEa1kPqO1vsMUTC2JndW6ifm4lNOcw2cMAcKKhnenVUwqmGQphznFuhnUEfnsBGSAxCbY8FUpFPodIGFJl7mEy5BoonutHh1spFr38YBzpx7kMd7ei4QrDHSJmV8sN2EqGBf0K+wJkx8iDuVQt+sS7UcCIT+1UWeSYnu
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:51:36.0051 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 55a4474d-8681-4c32-dd03-08df5c6ec6bc
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF00026959.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9283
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

Start an allocated instance's GSP plugin with its channel map, VRAM,
plugin heap and log regions. Clear the old ready marker before BOOTLOAD
and wait for firmware to publish a new one.

Retain the command queue and memory dependencies needed by the instance,
and map its communication buffers before boot.

Distinguish known pre-start BOOTLOAD rejections from failures that may
have left a plugin task running.

Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Co-developed-by: Alok Kumar <alkumar@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gpu.rs                  |   7 +-
 drivers/gpu/nova-core/gsp/cmdq/gmc.rs         |  34 ++++-
 drivers/gpu/nova-core/gsp/fw/commands.rs      |   1 -
 drivers/gpu/nova-core/vgpu.rs                 |  25 +++-
 drivers/gpu/nova-core/vgpu/commands.rs        |  86 ++++++++++-
 drivers/gpu/nova-core/vgpu/fw/commands.rs     |   2 -
 drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs |  21 +++
 drivers/gpu/nova-core/vgpu/instance.rs        | 140 +++++++++++++++++-
 drivers/gpu/nova-core/vgpu/vram.rs            |   1 -
 9 files changed, 295 insertions(+), 22 deletions(-)

diff --git a/drivers/gpu/nova-core/gpu.rs b/drivers/gpu/nova-core/gpu.rs
index 999cbfd36611..5fc7125fc381 100644
--- a/drivers/gpu/nova-core/gpu.rs
+++ b/drivers/gpu/nova-core/gpu.rs
@@ -607,15 +607,16 @@ pub(crate) fn new<'a>(
             },
 
             vgpu: {
-                let info = &gsp_resources.get_ref().boot_result.static_info;
                 match gsp_resources.vgpu_state {
                     VgpuState::Disabled => None,
                     VgpuState::Enabled { .. } => Some(KBox::pin_init(
                         VgpuManager::new(
+                            dev,
+                            &gsp_resources.get_ref().gsp.cmdq,
+                            bar_user.get_ref(),
                             mm.get_ref(),
                             chid_pool.get_ref(),
-                            info.fifo_engine_list(),
-                            info.vmmu_segment_size,
+                            &gsp_resources.get_ref().boot_result.static_info,
                             cv!(TOTAL_CHANNELS.get()),
                         ),
                         GFP_KERNEL,
diff --git a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
index 2045e6a2e5eb..260f11330237 100644
--- a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
@@ -308,6 +308,14 @@ pub(crate) fn log(&self, dev: &device::Device) {
     }
 }
 
+/// A failure in the transport of a synchronous GMC command.
+pub(crate) enum GmcSendError {
+    /// The command failed before it was published to the GSP.
+    NotSent(Error),
+    /// The command was published, but waiting for its reply failed.
+    ReplyFailed(Error),
+}
+
 impl Cmdq<'_> {
     /// Sends `command` to the GSP and waits for the reply.
     ///
@@ -340,6 +348,24 @@ pub(crate) fn send_gmc_command<C>(
         command: C,
         on_event: impl Fn(&GmcMessage<'_>) -> Result,
     ) -> Result<Result<C::Reply, u32>>
+    where
+        C: CommandToGsp,
+        C::Reply: MessageFromGsp,
+        Error: From<C::InitError>,
+        Error: From<<C::Reply as MessageFromGsp>::InitError>,
+    {
+        self.send_gmc_command_with_error_stage(command, on_event)
+            .map_err(|error| match error {
+                GmcSendError::NotSent(error) | GmcSendError::ReplyFailed(error) => error,
+            })
+    }
+
+    /// Like [`Self::send_gmc_command`], with the stage of any transport error.
+    pub(crate) fn send_gmc_command_with_error_stage<C>(
+        &self,
+        command: C,
+        on_event: impl Fn(&GmcMessage<'_>) -> Result,
+    ) -> Result<Result<C::Reply, u32>, GmcSendError>
     where
         C: CommandToGsp,
         C::Reply: MessageFromGsp,
@@ -347,9 +373,13 @@ pub(crate) fn send_gmc_command<C>(
         Error: From<<C::Reply as MessageFromGsp>::InitError>,
     {
         self.with_inner_locked(|inner| {
-            let seq = inner.send_gmc_command(command)?;
+            let seq = inner
+                .send_gmc_command(command)
+                .map_err(GmcSendError::NotSent)?;
 
-            inner.await_gmc_reply::<C>(seq, on_event)
+            inner
+                .await_gmc_reply::<C>(seq, on_event)
+                .map_err(GmcSendError::ReplyFailed)
         })
     }
 
diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index e58db7389f78..f361f6d3fc69 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -388,7 +388,6 @@ pub(crate) struct FifoEngineList {
 }
 
 impl FifoEngineList {
-    #[expect(dead_code)]
     pub(crate) fn gmc_ids(&self) -> &[u32] {
         self.gmc_ids.as_slice()
     }
diff --git a/drivers/gpu/nova-core/vgpu.rs b/drivers/gpu/nova-core/vgpu.rs
index 1196514c7edf..5048b98bf408 100644
--- a/drivers/gpu/nova-core/vgpu.rs
+++ b/drivers/gpu/nova-core/vgpu.rs
@@ -21,10 +21,17 @@
         channel::ChannelIdPool,
         Chipset, //
     },
-    gsp::commands::FifoEngineList, //
+    gsp::{
+        cmdq::Cmdq,
+        commands::{
+            FifoEngineList,
+            GspStaticInfo, //
+        },
+    },
     mm::{
+        bar_user::BarUser,
         GpuMm, //
-    },   //
+    }, //
 };
 
 mod commands;
@@ -129,6 +136,9 @@ pub(crate) struct VgpuManager<'gpu>
 struct VgpuManagerInner<'gpu> {
     #[pin]
     instances: Mutex<VgpuInstances<'gpu>>,
+    dev: &'gpu device::Device<device::Bound>,
+    cmdq: &'gpu Cmdq<'gpu>,
+    bar_user: &'gpu BarUser<'gpu>,
     mm: &'gpu GpuMm<'gpu>,
     chid_pool: &'gpu ChannelIdPool,
     /// VMMU segment size in bytes, or zero if GSP-RM omitted it.
@@ -141,15 +151,22 @@ struct VgpuManagerInner<'gpu> {
 impl<'gpu> VgpuManager<'gpu> {
     /// Retains runtime parameters from a completed vGPU-enabled GSP boot.
     pub(crate) fn new(
+        dev: &'gpu device::Device<device::Bound>,
+        cmdq: &'gpu Cmdq<'gpu>,
+        bar_user: &'gpu BarUser<'gpu>,
         mm: &'gpu GpuMm<'gpu>,
         chid_pool: &'gpu ChannelIdPool,
-        fifo_engine_list: &'gpu FifoEngineList,
-        vmmu_segment_size: u64,
+        info: &'gpu GspStaticInfo,
         total_channels: u32,
     ) -> impl PinInit<Self> + use<'gpu> {
+        let fifo_engine_list = info.fifo_engine_list();
+        let vmmu_segment_size = info.vmmu_segment_size;
         pin_init!(Self {
             inner <- pin_init!(VgpuManagerInner {
                 instances <- new_mutex!(VgpuInstances::new(), "nova-core::vgpu-instances"),
+                dev,
+                cmdq,
+                bar_user,
                 mm,
                 chid_pool,
                 vmmu_segment_size,
diff --git a/drivers/gpu/nova-core/vgpu/commands.rs b/drivers/gpu/nova-core/vgpu/commands.rs
index d2c09281f104..d36c6188b2ea 100644
--- a/drivers/gpu/nova-core/vgpu/commands.rs
+++ b/drivers/gpu/nova-core/vgpu/commands.rs
@@ -8,13 +8,20 @@
 
 use core::convert::Infallible;
 
-use kernel::prelude::*;
+use kernel::{
+    device,
+    prelude::*,
+    time::Delta,
+    transmute::AsBytes, //
+};
 
 use crate::{
     gsp::{
         cmdq::{
             gmc::{
+                CommandPayload,
                 CommandToGsp,
+                GmcSendError,
                 MessageFromGsp,
                 MessagePayload, //
             },
@@ -121,3 +128,80 @@ fn read(payload: &mut MessagePayload<'_>) -> Result<Self, Self::InitError> {
         Ok(properties)
     }
 }
+
+/// The `BOOTLOAD_GSP_VGPU_PLUGIN_TASK` command, which carries NVKV-encoded parameters.
+struct BootloadPluginTask<'a>(&'a [u64]);
+
+impl CommandToGsp for BootloadPluginTask<'_> {
+    const COMMAND: GmcCommandId = GmcCommandId::BootloadGspVgpuPluginTask;
+    type Command = ();
+    type Reply = ();
+    const MAX_REPLY_SIZE: u32 = 0;
+    const COMPLETION_TIMEOUT: Delta = Delta::from_secs(10);
+    type InitError = Infallible;
+
+    fn init(&self) -> impl Init<Self::Command, Self::InitError> {
+        pin_init::init_zeroed()
+    }
+
+    fn variable_payload_len(&self) -> usize {
+        size_of_val(self.0)
+    }
+
+    fn init_variable_payload(&self, dst: &mut CommandPayload<'_>) -> Result {
+        dst.write_all(AsBytes::as_bytes(self.0))
+    }
+}
+
+/// Whether a failed BOOTLOAD may have started the plugin.
+pub(super) enum BootloadError {
+    /// BOOTLOAD failed before publication or firmware rejected it before starting the plugin.
+    NotOwned(Error),
+    /// The plugin may have started despite the failure.
+    MayOwn(Error),
+}
+
+impl BootloadError {
+    fn from_firmware_status(status: u32) -> Self {
+        // NV_STATUS values from nvstatuscodes.h.
+        const NV_ERR_INVALID_ARGUMENT: u32 = 0x1f;
+        const NV_ERR_NO_MEMORY: u32 = 0x51;
+        const NV_ERR_NOT_SUPPORTED: u32 = 0x56;
+
+        match status {
+            // These failures occur before firmware attempts to start the plugin task.
+            NV_ERR_INVALID_ARGUMENT | NV_ERR_NO_MEMORY | NV_ERR_NOT_SUPPORTED => {
+                Self::NotOwned(EIO)
+            }
+            // Firmware can report timeout or a generic failure after attempting startup.
+            _ => Self::MayOwn(EIO),
+        }
+    }
+
+    pub(super) fn into_error(self) -> Error {
+        match self {
+            Self::NotOwned(error) | Self::MayOwn(error) => error,
+        }
+    }
+}
+
+/// Send BOOTLOAD and report whether firmware may have started the plugin.
+pub(super) fn send_bootload(
+    dev: &device::Device,
+    cmdq: &Cmdq<'_>,
+    payload: &[u64],
+) -> core::result::Result<(), BootloadError> {
+    cmdq.send_gmc_command_with_error_stage(BootloadPluginTask(payload), |_| Ok(()))
+        .map_err(|error| match error {
+            GmcSendError::NotSent(error) => BootloadError::NotOwned(error),
+            GmcSendError::ReplyFailed(error) => BootloadError::MayOwn(error),
+        })?
+        .map_err(|status| {
+            dev_dbg!(
+                dev,
+                "GSP vGPU plugin BOOTLOAD failed: status={:#x}\n",
+                status
+            );
+            BootloadError::from_firmware_status(status)
+        })
+}
diff --git a/drivers/gpu/nova-core/vgpu/fw/commands.rs b/drivers/gpu/nova-core/vgpu/fw/commands.rs
index 05e7b2f383f4..464dbb874530 100644
--- a/drivers/gpu/nova-core/vgpu/fw/commands.rs
+++ b/drivers/gpu/nova-core/vgpu/fw/commands.rs
@@ -54,7 +54,6 @@ pub(crate) struct ChannelMapEntry(u64) {
 }
 
 impl ChannelMapEntry {
-    #[expect(dead_code)]
     pub(crate) fn new(engine_type: u16, index: u16, chid_offset: u32) -> Self {
         Self::zeroed()
             .with_engine_type(engine_type)
@@ -117,7 +116,6 @@ pub(crate) struct BootloadInfo<'a, 'pool> {
 }
 
 /// Encodes a `VGPU_BOOTLOAD` request using the typed NVKV schema.
-#[expect(dead_code)]
 pub(crate) fn encode_vgpu_bootload(info: BootloadInfo<'_, '_>) -> Result<KVVec<u64>> {
     let mapping: &[u64] = zerocopy::transmute_ref!(info.channel_mapping);
     let request = VgpuBootloadRequest {
diff --git a/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs b/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs
index da4ff0e8ce59..99606a9f4ecc 100644
--- a/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs
+++ b/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs
@@ -10,6 +10,7 @@
         io_project,
         io_read,
         io_write,
+        Io,
         Mmio, //
     },
     num::casts::FromSafeCast,
@@ -159,6 +160,26 @@ pub(super) fn plugin_logs(&self) -> Result<PluginLogRegions<'pool>> {
         })
     }
 
+    /// Clear the boot-ready marker and shared RPC state before starting the plugin.
+    pub(super) fn clear_plugin_ready(&self) -> Result {
+        const CONTROL_SIZE: usize = size_of::<RawControlRegion>();
+        const RESPONSE_SIZE: usize = size_of::<RawResponseRegion>();
+        static ZERO_CONTROL: [u8; CONTROL_SIZE] = [0; CONTROL_SIZE];
+        static ZERO_RESPONSE: [u8; RESPONSE_SIZE] = [0; RESPONSE_SIZE];
+
+        let comm = self.view()?;
+        let control = io_project!(comm, .control.buf);
+        let response = io_project!(comm, .response.buf);
+
+        io_project!(control, [try: ..CONTROL_SIZE]).copy_from_slice(&ZERO_CONTROL);
+        io_project!(response, [try: ..RESPONSE_SIZE]).copy_from_slice(&ZERO_RESPONSE);
+
+        // Complete the posted BAR1 writes before starting the plugin.
+        let _ = io_read!(comm, .control.__bindgen_anon_1.message_seq_num);
+
+        Ok(())
+    }
+
     /// Return whether firmware has published the plugin boot marker.
     pub(super) fn is_plugin_ready(&self) -> Result<bool> {
         let value = io_read!(self.view()?, .control.__bindgen_anon_1.message_seq_num);
diff --git a/drivers/gpu/nova-core/vgpu/instance.rs b/drivers/gpu/nova-core/vgpu/instance.rs
index c2dfef834047..88454bc74b3a 100644
--- a/drivers/gpu/nova-core/vgpu/instance.rs
+++ b/drivers/gpu/nova-core/vgpu/instance.rs
@@ -7,19 +7,40 @@
 };
 
 use kernel::{
+    device,
+    io::poll::read_poll_timeout,
     num::casts::FromSafeCast,
     prelude::*,
     ptr::Alignment,
-    sizes::SizeConstants, //
+    sizes::SizeConstants,
+    time::{
+        Delta,
+        Instant,
+        Monotonic, //
+    }, //
 };
 
 use crate::{
     gpu::channel::ChannelIdReservation,
+    gsp::{
+        cmdq::Cmdq,
+        commands::FifoEngineList, //
+    },
     mm::GpuMm, //
 };
 
 use super::{
-    fw::commands::VgpuProperties,
+    commands::{
+        send_bootload,
+        BootloadError, //
+    },
+    fw::commands::{
+        encode_vgpu_bootload,
+        BootloadInfo,
+        ChannelMapEntry,
+        VgpuProperties, //
+    },
+    gsp_plugin_comm::CommBufferRegion,
     vram::{
         VgpuVramLayout,
         VgpuVramSlot,
@@ -29,6 +50,48 @@
     VgpuManagerInner, //
 };
 
+/// Ready limit used by `vmiopd_negotiate_cpu_gsp_version()` for the same marker.
+const PLUGIN_READY_TIMEOUT: Delta = Delta::from_secs(10);
+
+/// Per-engine channel budget reserved by the full SR-IOV plugin.
+///
+/// The supported GB20x path keeps firmware's non-heavy default, which uses
+/// `PLUGIN_ALLOCATED_CHANNELS_PER_ENGINE` rather than the heavy-mode budget.
+const PLUGIN_CHANNELS_PER_ENGINE: u32 = 3;
+
+/// Build the typed channel mapping from the GSP FIFO engine list.
+fn channel_mapping(
+    fifo_engine_list: &FifoEngineList,
+    chid_offset: u32,
+) -> Result<KVVec<ChannelMapEntry>> {
+    let mut mapping = KVVec::new();
+    for &gmc_id in fifo_engine_list.gmc_ids() {
+        // CAST: The mask leaves only the low 16 bits of the GMC engine ID.
+        let engine_type = (gmc_id & u32::from(u16::MAX)) as u16;
+        // CAST: Shifting a `u32` by 16 leaves at most 16 bits.
+        let index = (gmc_id >> u16::BITS) as u16;
+        mapping.push(
+            ChannelMapEntry::new(engine_type, index, chid_offset),
+            GFP_KERNEL,
+        )?;
+    }
+    Ok(mapping)
+}
+
+fn wait_plugin_ready(dev: &device::Device, comm: &CommBufferRegion<'_, '_>) -> Result {
+    let start = Instant::<Monotonic>::now();
+
+    read_poll_timeout(
+        || comm.is_plugin_ready(),
+        |ready| *ready,
+        Delta::from_millis(1),
+        PLUGIN_READY_TIMEOUT,
+    )?;
+
+    dev_dbg!(dev, "vGPU plugin ready after {:?}\n", start.elapsed());
+    Ok(())
+}
+
 /// Guest Function ID validated against one device's total number of VFs.
 ///
 /// GFID 0 is reserved for the PF; VFs start at 1. Keeping the nonzero `u16`
@@ -51,7 +114,6 @@ pub(super) fn new(gfid: u32, total_vfs: NonZero<u16>) -> Result<Self> {
         }
     }
 
-    #[expect(dead_code)]
     pub(super) const fn get(self) -> u16 {
         self.0.get()
     }
@@ -77,14 +139,72 @@ fn from(properties: &VgpuProperties) -> Self {
 }
 
 /// A vGPU instance and the resources reserved for it.
-#[expect(dead_code)]
 struct VgpuInstance<'block, 'res> {
     gfid: Gfid,
     dbdf: Dbdf,
     vgpu_type: VgpuType,
     vm_pid: u32,
-    chids: ChannelIdReservation<'res>,
+    num_plugin_channels: u32,
+    comm: CommBufferRegion<'block, 'res>,
+    // Unmap the communication region before returning its slot and channel IDs.
     vram_slot: VgpuVramSlot<'block>,
+    chids: ChannelIdReservation<'res>,
+}
+
+impl<'res> VgpuInstance<'_, 'res> {
+    #[expect(dead_code)]
+    fn activate(&mut self, vgpu: &VgpuManagerInner<'res>) -> Result {
+        let dev = vgpu.dev;
+        self.bootload(dev, vgpu.cmdq, vgpu.fifo_engine_list)?;
+
+        Ok(())
+    }
+
+    /// Bootload the GSP vGPU plugin and wait for its BAR1 ready indication.
+    fn bootload(
+        &mut self,
+        dev: &device::Device,
+        cmdq: &Cmdq<'_>,
+        fifo_engine_list: &FifoEngineList,
+    ) -> Result {
+        let fb = &self.vram_slot.fbmem;
+        let mgmt = &self.vram_slot.mgmt_heap;
+        let logs = self.comm.plugin_logs()?;
+
+        let payload = encode_vgpu_bootload(BootloadInfo {
+            dbdf: self.dbdf,
+            gfid: u32::from(self.gfid.get()),
+            vgpu_type: self.vgpu_type.vgpu_type_id,
+            vm_pid: self.vm_pid,
+            num_channels: u32::try_from(self.chids.len()).map_err(|_| EOVERFLOW)?,
+            num_plugin_channels: self.num_plugin_channels,
+            channel_mapping: &channel_mapping(
+                fifo_engine_list,
+                u32::try_from(self.chids.start).map_err(|_| EOVERFLOW)?,
+            )?,
+            guest_fb: fb,
+            plugin_heap: mgmt,
+            ctrl_buffer_offset: 0,
+            init_log: &logs.init,
+            vgpu_log: &logs.vgpu,
+            kernel_log: &logs.kernel,
+        })?;
+
+        dev_dbg!(
+            dev,
+            "bootload: gfid={} sending {} typed NVKV bytes\n",
+            self.gfid.get(),
+            payload.len() * size_of::<u64>(),
+        );
+
+        self.comm.clear_plugin_ready()?;
+        send_bootload(dev, cmdq, &payload).map_err(BootloadError::into_error)?;
+
+        wait_plugin_ready(dev, &self.comm)?;
+
+        dev_dbg!(dev, "bootload: gfid={} plugin ready\n", self.gfid.get());
+        Ok(())
+    }
 }
 
 /// Identity and firmware profile used to allocate an instance.
@@ -241,14 +361,17 @@ fn allocate_instance(
             .reserve_ids(channels_per_instance, Alignment::SZ_1)?;
 
         let vram_slot = self.alloc_vram_slot()?;
+        let comm = CommBufferRegion::new(vgpu.bar_user, vgpu.mm, &vram_slot.mgmt_heap)?;
 
         Ok(VgpuInstance {
             gfid,
             dbdf,
             vgpu_type,
             vm_pid,
-            chids,
+            num_plugin_channels: PLUGIN_CHANNELS_PER_ENGINE,
+            comm,
             vram_slot,
+            chids,
         })
     }
 
@@ -273,14 +396,15 @@ fn create_instance(&mut self, vgpu: &VgpuManagerInner<'res>, info: InstanceInfo)
         // Reserve capacity before acquiring resources so registration cannot allocate.
         self.instances.reserve(1, GFP_KERNEL)?;
 
-        let instance = self.allocate_instance(vgpu, info)?;
+        let mut instance = self.allocate_instance(vgpu, info)?;
+        let result = instance.activate(vgpu);
 
         // Register live instances, and failed ones whose resources firmware may still own.
         self.instances
             .push_within_capacity(instance)
             .map_err(|_| EIO)?;
 
-        Ok(())
+        result
     }
 }
 
diff --git a/drivers/gpu/nova-core/vgpu/vram.rs b/drivers/gpu/nova-core/vgpu/vram.rs
index 11368c7aebd2..d4c5406dcfda 100644
--- a/drivers/gpu/nova-core/vgpu/vram.rs
+++ b/drivers/gpu/nova-core/vgpu/vram.rs
@@ -83,7 +83,6 @@ pub(super) fn max_slots(&self) -> u32 {
 ///
 /// All device accesses and mappings of its regions must end before dropping the slot.
 #[must_use]
-#[expect(dead_code)]
 pub(super) struct VgpuVramSlot<'pool> {
     /// Framebuffer VRAM region.
     pub(super) fbmem: VramRegion<'pool>,
