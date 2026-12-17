Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1192A606A33B
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:52:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=l7jP9gUY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5561F113341;
	Thu, 17 Dec 2026 18:52:08 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013064.outbound.protection.outlook.com
 [40.107.201.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C972810E52A
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:52:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XYzOXlE3oL/3nl/KsIxcsC/qY7JsT44zFQHEZMA2i/Lsq1H6zgDrmTIczE65jXRoCHXR/vNr+z91hK/l123xiE48Tomsj9gFRWFYSrbxUYFaie8fNB3ASj46xNjUKufqwx1elZAO7h2D1qYrR+JIITVf9YdHJ++SOmNmntHAJEgOAGTidQLAwuzmK/yYPZzQtiDUffrz8NUoMp25FRMdOG8pC6h1HoObHeXkIUOWq+FqrrBUylE2WnWKLWHr8RSFQ1uH3kcm2b1tq7LbmBtbTKCQEJcXOlRm9wRepVMUsTQhzJtdqXaaTXEz125USOQgXD2w07vhMoz3TLu17XAWtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sXK2zKTf58BBSkAa0vHMYbzV8jVjAjcYI8I8qnvh5yo=;
 b=coUKzSFETqLgjz3JO8oZitEQ9L3o2AYJqnG5PmGK/leavCInz22yvsHYcFzK/cnn4okBKXSl4JO/J4nP1Jfz7MUh6xutb1F5QfUSOmysBRdvr+YDPclbc6TYwH7TYVrDJo5AwQcK/ZnQi9lt0Se0jWGuXp0C1i02ildqMhBOEVMwBRdptS63Z7immwbXakC38h+xRtGsnNqtBErx8W9vuEbfUSDZ4ixxEiMMuDAxooggUhMcKMarDeELCWU7dhq/DCXt59CwhL0oVYxULjLGyk5mZJjuLvHBdpnZ/w6USQpVBkM//Wi/bgqk2t/xbxEiArK0o2ZOEYfKea1zVKi97g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sXK2zKTf58BBSkAa0vHMYbzV8jVjAjcYI8I8qnvh5yo=;
 b=l7jP9gUYO1VLZcZNCDqGg7X4GUUGNe2PPTiEcdWAFrUs5DD+QuIZB1cy1DRzErevC/mdKfCpzeNSUStiPh7WFLr3HlPBL1gW5OultuSq3rBN6FdgQOc2+UWDsDToV1qsp4B0CvN+QjsQSWsuzaLJxL2yKMXdbhu91tZaa0Uge1LSLggtBb44x5TJ0mX+JEdDq9J9BXyWb0jHPnhJX1otOIGcCShYZvwLCTnu7SBEuyjMY3Ec2ur4DCnnf2Hfg2zmDcsXJjsPaCKhRJDYJxlN5Wo/rHSs2m+uugmMN/AL1w4ovQkgkpvUlSEFwI5bdETho3uo9tOZU5HWwqGnVZdaTw==
Received: from PH7P223CA0030.NAMP223.PROD.OUTLOOK.COM (2603:10b6:510:338::15)
 by PH7PR12MB6834.namprd12.prod.outlook.com (2603:10b6:510:1b4::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 18:51:50 +0000
Received: from BY1PEPF00026958.namprd05.prod.outlook.com
 (2603:10b6:510:338:cafe::10) by PH7P223CA0030.outlook.office365.com
 (2603:10b6:510:338::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 18:51:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BY1PEPF00026958.mail.protection.outlook.com (10.167.244.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 18:51:49 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 10:51:26 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 10:51:11 -0800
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
Subject: [PATCH v8 24/32] gpu: nova-core: vgpu: add instance shutdown
Date: Fri, 18 Dec 2026 00:14:32 +0530
Message-ID: <69ac78e43a8a7e2ca790b1012d93d23d9d2fa32f.1797530386.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF00026958:EE_|PH7PR12MB6834:EE_
X-MS-Office365-Filtering-Correlation-Id: 67eb3c8c-41a2-4551-dc0d-08df5c6ecf00
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|1800799024|376014|36860700016|23010399003|82310400026|5023799004|11063799006|56012099006|261009223027099003|3023799007|22082099003|18002099003|261022105027099003|261021121427099003|261022075727099003|261102123227099003|261026140227099003|261026121527099003|261021123027099003|261021135927099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: v8mjhGhmRC4lRb8uDZ6HuSrkcZSgOO5hrsjvLexHYXj0+H/rePgj96Coga/eSZ1PM7rBWkEF+Fy7GjsBXcY3NGbGPArNBTHLLnTWc4bN4bpP5/xTTIYvb/DSVg3KC2Q3jAszAZGzbk0Cg5Zj7eDuFkhH2Pp6soX3JbYcRDvOeyXlvO5cuGS7PYLlDoFt+q4YbXa0rsJGTpaMkTGMpUqj5seo8yT6nPyG5FF9mxcmO9ktNOtP3qN05zaLFYmmLOsB5KZoNCvH6GLi3Iyur1czwppjpWSQ6Fg94QxTMGqed3kiMTZh5yNEasrEl1cJEhsk8Qy29iUMjs09NVpE3yBGK4TMHpzIzpd77C0wwlDRJXW8gvphu+IDSmdGkQFGxmHvZb9g12vo92PPvkHkfeA1M2ppOhRsGvwXw9ebYMOuYWSrE6S4iiU/VJlpcMRq2OXjhZhkxmFefuVW8DItL7VnJNQkDnapWBphjEuNMq921SMczq5BV0aY3fNFb9/ZE1ucZPH7cYI4G2fG0HuKEk00JGVGH1DADW4CAbibZ2VZu9ceABBpj/hwZSh61ykltcP7cSG5LwdOuXvzke1arkG6O0gB8UJ6sytS+e4770tiRxWu38PYnrtFSwkqpxjp2vJ/j+qgFxKPJsYF9BANOOpk0EqBEupT3eHb/FKJGzGdZHAZ/02eRf8Zmqa/CkWPOGJ0xNyKPUphgIQ2aBkejFI1YQ==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(7416014)(1800799024)(376014)(36860700016)(23010399003)(82310400026)(5023799004)(11063799006)(56012099006)(261009223027099003)(3023799007)(22082099003)(18002099003)(261022105027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021135927099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: zmXb/3TW4y+B/7uz2W1Y+P6D3aFNvJGu6j//NbOpd1FAZ+WCiagK8BUx2WF9AV1Sc0vSxbpHcD0Sz/9sJljeA9dqc5vh7l6BqOr8Vc/waUjtO7shltR2v9sdyawrj38eVNWw41+JEaaG3gWdF1RuSy+SQUzukk1vpVFQavQXmrowzNVJ+nsDSresO9pBQ8rb/L3WGhVNdUl9cUJE/x57Kxj7jQ6sx0HEELwZM1cIwJbgPud7IGK2NKDNuWS0ZZrbiCwKTWm2Q14GKAkWWpCAL0KyFCZu2xs4L8KQKGrx2qnBBswyQyHln54VT9mgK3WBoWAP2KynBZRAGX+GNVmIfMCDvhajL6+nBoJ4V9GDCsLedFxPjl7GhQY7RK8cOZoKPHwKI57fC+vhtI2Nyl8rtHGdYwVMY12lq+pJzegnFOl7n8n7GZy4IJvwwaAOGZG7
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:51:49.8742 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 67eb3c8c-41a2-4551-dc0d-08df5c6ecf00
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF00026958.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6834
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

Stop the GSP plugin, wait for SHUTDOWN completion, and release its
firmware resources with CLEANUP before unmapping the communication
buffers.

Skip plugin shutdown and cleanup after a confirmed pre-start rejection.
Keep rollback enabled for uncertain failures and when an accepted
BOOTLOAD does not lead to a ready indication.

Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Co-developed-by: Alok Kumar <alkumar@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/cmdq/gmc.rs         |  1 -
 drivers/gpu/nova-core/vgpu.rs                 |  9 +-
 drivers/gpu/nova-core/vgpu/commands.rs        | 66 ++++++++++++++
 drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs |  1 -
 drivers/gpu/nova-core/vgpu/instance.rs        | 91 +++++++++++++++++--
 5 files changed, 159 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
index 260f11330237..ab14caca017a 100644
--- a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
@@ -401,7 +401,6 @@ pub(crate) fn send_gmc_command_with_error_stage<C>(
     ///   framing validation.
     ///
     /// Error codes returned by the command initializer and by `on_event` are propagated as-is.
-    #[expect(dead_code)]
     pub(crate) fn send_gmc_command_await_event<C, R>(
         &self,
         command: C,
diff --git a/drivers/gpu/nova-core/vgpu.rs b/drivers/gpu/nova-core/vgpu.rs
index 5048b98bf408..73fb24f77dcf 100644
--- a/drivers/gpu/nova-core/vgpu.rs
+++ b/drivers/gpu/nova-core/vgpu.rs
@@ -132,7 +132,7 @@ pub(crate) struct VgpuManager<'gpu>
 ///
 /// The instances kept in the registry borrow the GPU resources below, which makes this type
 /// invariant over `'gpu`.
-#[pin_data]
+#[pin_data(PinnedDrop)]
 struct VgpuManagerInner<'gpu> {
     #[pin]
     instances: Mutex<VgpuInstances<'gpu>>,
@@ -176,3 +176,10 @@ pub(crate) fn new(
         })
     }
 }
+
+#[pinned_drop]
+impl PinnedDrop for VgpuManagerInner<'_> {
+    fn drop(self: Pin<&mut Self>) {
+        self.instances.lock().release_all(&self);
+    }
+}
diff --git a/drivers/gpu/nova-core/vgpu/commands.rs b/drivers/gpu/nova-core/vgpu/commands.rs
index d36c6188b2ea..54285cace160 100644
--- a/drivers/gpu/nova-core/vgpu/commands.rs
+++ b/drivers/gpu/nova-core/vgpu/commands.rs
@@ -26,6 +26,7 @@
                 MessagePayload, //
             },
             Cmdq,
+            NoReply, //
         },
         nvkv::{
             nvkv_words,
@@ -36,12 +37,14 @@
         GmcCommandId,
         GSP_PAGE_SIZE, //
     },
+    sbuffer::SBufferIter,
     vgpu::{
         fw::commands::{
             AssignedVfVgpuType,
             VgpuProperties,
             VgpuPropertiesSchema, //
         },
+        instance::Gfid,
         Dbdf,
     },
 };
@@ -205,3 +208,66 @@ pub(super) fn send_bootload(
             BootloadError::from_firmware_status(status)
         })
 }
+
+/// The `SHUTDOWN_GSP_VGPU_PLUGIN_TASK` command.
+///
+/// The GSP does not answer it, and sends a `SHUTDOWN_GSP_VGPU_PLUGIN_TASK_COMPLETE` event carrying
+/// the same GFID once the task has stopped.
+struct ShutdownPluginTask(Gfid);
+
+impl CommandToGsp for ShutdownPluginTask {
+    const COMMAND: GmcCommandId = GmcCommandId::ShutdownGspVgpuPluginTask;
+    type Command = u32;
+    type Reply = NoReply;
+    const MAX_REPLY_SIZE: u32 = 0;
+    const COMPLETION_TIMEOUT: Delta = Delta::from_secs(10);
+    type InitError = Infallible;
+
+    fn init(&self) -> impl Init<Self::Command, Self::InitError> {
+        u32::from(self.0.get()).to_le()
+    }
+}
+
+/// The `CLEANUP_GSP_VGPU_PLUGIN_RESOURCES` command.
+struct CleanupPluginResources(Gfid);
+
+impl CommandToGsp for CleanupPluginResources {
+    const COMMAND: GmcCommandId = GmcCommandId::CleanupGspVgpuPluginResources;
+    type Command = u32;
+    type Reply = ();
+    const MAX_REPLY_SIZE: u32 = 0;
+    type InitError = Infallible;
+
+    fn init(&self) -> impl Init<Self::Command, Self::InitError> {
+        u32::from(self.0.get()).to_le()
+    }
+}
+
+/// Shut down a vGPU plugin task and wait for its completion event.
+pub(super) fn send_shutdown(dev: &device::Device, cmdq: &Cmdq<'_>, gfid: Gfid) -> Result {
+    cmdq.send_gmc_command_await_event(ShutdownPluginTask(gfid), |event| {
+        let command = event.header().command();
+        if !matches!(
+            command.id(),
+            Ok(GmcCommandId::ShutdownGspVgpuPluginTaskComplete)
+        ) {
+            dev_dbg!(dev, "shutdown: ignoring GMC event {:?}\n", command);
+            return Ok(None);
+        }
+
+        let (payload_0, payload_1) = event.payload();
+        let mut event_gfid = [0u8; size_of::<u32>()];
+        SBufferIter::new_reader([payload_0, payload_1]).read_exact(&mut event_gfid)?;
+
+        Ok((u32::from_le_bytes(event_gfid) == u32::from(gfid.get())).then_some(()))
+    })
+}
+
+/// Release firmware resources after a plugin task has stopped.
+pub(super) fn send_cleanup(dev: &device::Device, cmdq: &Cmdq<'_>, gfid: Gfid) -> Result {
+    cmdq.send_gmc_command(CleanupPluginResources(gfid), |_| Ok(()))?
+        .map_err(|_| EIO)?;
+
+    dev_dbg!(dev, "cleanup: gfid={} done\n", gfid.get());
+    Ok(())
+}
diff --git a/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs b/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs
index 99606a9f4ecc..2168cd7220ca 100644
--- a/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs
+++ b/drivers/gpu/nova-core/vgpu/gsp_plugin_comm.rs
@@ -242,7 +242,6 @@ pub(super) fn initialize(&self) -> Result {
     /// Invalidate the PTEs and release the communication mapping.
     ///
     /// Failed unmaps retain their resources and original error without retrying the operation.
-    #[expect(dead_code)]
     pub(super) fn unmap(&mut self) -> Result {
         match &self.map {
             CommMapping::Unmapped(_) => return Ok(()),
diff --git a/drivers/gpu/nova-core/vgpu/instance.rs b/drivers/gpu/nova-core/vgpu/instance.rs
index 88454bc74b3a..d35cd189698f 100644
--- a/drivers/gpu/nova-core/vgpu/instance.rs
+++ b/drivers/gpu/nova-core/vgpu/instance.rs
@@ -32,6 +32,8 @@
 use super::{
     commands::{
         send_bootload,
+        send_cleanup,
+        send_shutdown,
         BootloadError, //
     },
     fw::commands::{
@@ -149,10 +151,12 @@ struct VgpuInstance<'block, 'res> {
     // Unmap the communication region before returning its slot and channel IDs.
     vram_slot: VgpuVramSlot<'block>,
     chids: ChannelIdReservation<'res>,
+    needs_teardown: bool,
+    /// An uncertain or failed operation retains resources until device removal.
+    failure: Option<Error>,
 }
 
 impl<'res> VgpuInstance<'_, 'res> {
-    #[expect(dead_code)]
     fn activate(&mut self, vgpu: &VgpuManagerInner<'res>) -> Result {
         let dev = vgpu.dev;
         self.bootload(dev, vgpu.cmdq, vgpu.fifo_engine_list)?;
@@ -160,6 +164,26 @@ fn activate(&mut self, vgpu: &VgpuManagerInner<'res>) -> Result {
         Ok(())
     }
 
+    /// Tear down once, retaining all remaining resources if an operation fails.
+    fn teardown(&mut self, vgpu: &VgpuManagerInner<'res>) -> Result {
+        if let Some(error) = self.failure {
+            return Err(error);
+        }
+        let result = (|| {
+            self.shutdown(vgpu.dev, vgpu.cmdq)?;
+
+            if self.needs_teardown {
+                send_cleanup(vgpu.dev, vgpu.cmdq, self.gfid)?;
+                self.needs_teardown = false;
+            }
+            self.comm.unmap()
+        })();
+        if let Err(error) = result {
+            self.failure = Some(error);
+        }
+        result
+    }
+
     /// Bootload the GSP vGPU plugin and wait for its BAR1 ready indication.
     fn bootload(
         &mut self,
@@ -198,13 +222,24 @@ fn bootload(
         );
 
         self.comm.clear_plugin_ready()?;
-        send_bootload(dev, cmdq, &payload).map_err(BootloadError::into_error)?;
+        let result = send_bootload(dev, cmdq, &payload);
+        self.needs_teardown = !matches!(&result, Err(BootloadError::NotOwned(_)));
+        result.map_err(BootloadError::into_error)?;
 
         wait_plugin_ready(dev, &self.comm)?;
 
         dev_dbg!(dev, "bootload: gfid={} plugin ready\n", self.gfid.get());
         Ok(())
     }
+
+    /// Stop the plugin when firmware may own instance resources.
+    fn shutdown(&mut self, dev: &device::Device, cmdq: &Cmdq<'_>) -> Result {
+        if self.needs_teardown {
+            send_shutdown(dev, cmdq, self.gfid)?;
+            dev_dbg!(dev, "shutdown: gfid={} stopped\n", self.gfid.get());
+        }
+        Ok(())
+    }
 }
 
 /// Identity and firmware profile used to allocate an instance.
@@ -296,12 +331,19 @@ fn create_instance(&mut self, vgpu: &VgpuManagerInner<'a>, info: InstanceInfo) -
             .with_project(|this| this.registry.create_instance(vgpu, info))
     }
 
-    fn destroy_instance(&mut self, gfid: Gfid) -> Result {
+    fn destroy_instance(&mut self, vgpu: &VgpuManagerInner<'a>, gfid: Gfid) -> Result {
         self.pool
             .as_mut()
             .ok_or(ENOENT)?
             .as_mut()
-            .with_project(|this| this.registry.destroy_instance(gfid))
+            .with_project(|this| this.registry.destroy_instance(vgpu, gfid))
+    }
+
+    pub(super) fn release_all(&mut self, vgpu: &VgpuManagerInner<'a>) {
+        if let Some(pool) = self.pool.as_mut() {
+            pool.as_mut()
+                .with_project(|this| this.registry.release_all(vgpu));
+        }
     }
 }
 
@@ -372,21 +414,45 @@ fn allocate_instance(
             comm,
             vram_slot,
             chids,
+            needs_teardown: false,
+            failure: None,
         })
     }
 
-    /// Remove an instance and release its channel and VRAM reservations.
-    fn destroy_instance(&mut self, gfid: Gfid) -> Result {
+    /// Remove an instance only after firmware and mapping teardown have succeeded.
+    fn destroy_instance(&mut self, vgpu: &VgpuManagerInner<'res>, gfid: Gfid) -> Result {
         let instance_index = self
             .instances
             .iter()
             .position(|instance| instance.gfid == gfid)
             .ok_or(ENOENT)?;
+        let instance = self.instances.get_mut(instance_index).ok_or(EIO)?;
+        instance.teardown(vgpu)?;
+
         let instance = self.instances.remove(instance_index).map_err(|_| EIO)?;
         drop(instance);
         Ok(())
     }
 
+    /// Release the registry while the manager's MM and firmware dependencies remain available.
+    pub(super) fn release_all(&mut self, vgpu: &VgpuManagerInner<'res>) {
+        for instance in &mut self.instances {
+            // Failed operations retain their resources until this final device removal.
+            // Do not resubmit commands whose firmware outcome was uncertain.
+            if instance.failure.is_none() {
+                if let Err(error) = instance.teardown(vgpu) {
+                    dev_err!(
+                        vgpu.dev,
+                        "vGPU teardown failed for gfid={}: {:?}\n",
+                        instance.gfid.get(),
+                        error,
+                    );
+                }
+            }
+        }
+        self.instances.clear();
+    }
+
     /// Allocate, register, and activate a vGPU instance.
     ///
     /// Keep the registry locked through creation or rollback so duplicate checks and
@@ -399,6 +465,19 @@ fn create_instance(&mut self, vgpu: &VgpuManagerInner<'res>, info: InstanceInfo)
         let mut instance = self.allocate_instance(vgpu, info)?;
         let result = instance.activate(vgpu);
 
+        if result.is_err() {
+            match instance.teardown(vgpu) {
+                // Firmware owns nothing anymore; drop the instance to release its resources.
+                Ok(()) => return result,
+                Err(error) => dev_err!(
+                    vgpu.dev,
+                    "vGPU creation could not release gfid={}: {:?}; resources retained\n",
+                    instance.gfid.get(),
+                    error,
+                ),
+            }
+        }
+
         // Register live instances, and failed ones whose resources firmware may still own.
         self.instances
             .push_within_capacity(instance)
