Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A08606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:09:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=X/FVWk06
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 539E510F57B;
	Mon,  7 Dec 2026 18:09:51 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012042.outbound.protection.outlook.com
 [40.93.195.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C9A410F583
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:09:45 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xyKD51zNZSTanwf/EfU0NZqBcB2ZJD/6inQlLcyIkkep6EAqhE7ELjhh9apJ5GwQwhr2ayicvVAQ6B60asp82Y9dUtkh2bZ4uStRtk3LYppe2E4VFFYA5eY70wjjASv+ClrOoFST48hQV1uPzNrs5PmvzzGprSxgYbZpW7eM+s0Ng/qNVI3D/ychJiYpIrvTxYRK43raSrCJjxQrTKU4wczsyMQ93SsVS+1isszu3aENxEVmzq0QsdJR/UXA00vZlgmV17FH+yH+ueo8lUg1gmna+rM6TvRXqVGLNW4FP98MjgmRlz0FZm9/wy6Yg5oS+wbgQWJ45nTZ2vikXVDCNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RHJ6oiPEMSOrZXL5iPd+H9zX5irDe3D+S7iRHIK9BTs=;
 b=bDw7pia7ZFy/9lWcPHr4VeGQD2lHREiZv0+nPNytayRjxn6bqzdZFSHkyBGxLhPMCYiaX7fzzUptlgi3bSdQ4tVDNQ5LLkpTbWhdIXxDyoaSRHcm2rLy7d2UDyvimriZ/xgFSu5b91lp4MPignZEWQFMdqFyEdGlndJ79rE/id5XCvZnkciODMRPGzKritoF1VX4UokZ6fO7xtXN7nJ0j1xRzgrOnVTepUA5XyB8HfbWqt8NE23PY4BYbmASAk6w+CIX7xHxiCjfTaBhd+TgSvBSCVhuMKIPmiVwxuLLaSV/SdnRPubtUDj7PRTD7YlahVb07hMKGJiRmAtYCp9xYQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RHJ6oiPEMSOrZXL5iPd+H9zX5irDe3D+S7iRHIK9BTs=;
 b=X/FVWk06E+nWmaz4qEseh3coqKVVsaLcKlBL8oKLCNGwZqX3aMInGeNfyy7y6cJM3eaaeJE4aDz6hN0On06keytdNwyxS0GVfOzUrtJjnfpmB72XI8alVBZ1icb8VBODI5QHclFQ5g6TARha6kijRU0UTuiV2mmFq4z1zXW/pjekPhUURmscAEbtMQ6KcD07D4QCr/185S+q7Z8bZs/NWBWtihkCnIip92sAVPrTEPkwGnxHtsuy6J5Tz/IF+PU1it92iosPj1HQPH5fZ0Zv4YTisUI1WdoWbqkDbNai236Ylw47h44r1xsiMi5e0Ku8/LTKMj4I+vngxWQFjr9pnQ==
Received: from CH3P221CA0003.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1e7::14)
 by MN2PR12MB4373.namprd12.prod.outlook.com (2603:10b6:208:261::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:09:38 +0000
Received: from DS4PEPF000001C5.namprd21.prod.outlook.com
 (2603:10b6:610:1e7:cafe::73) by CH3P221CA0003.outlook.office365.com
 (2603:10b6:610:1e7::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 18:09:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 DS4PEPF000001C5.mail.protection.outlook.com (10.167.23.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Mon, 7 Dec 2026 18:09:38 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:09:09 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:08:55 -0800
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
Subject: [PATCH v7 32/34] gpu: nova-core: vgpu: scrub guest VRAM with CeUtils
Date: Mon, 7 Dec 2026 23:31:11 +0530
Message-ID: <8ac9f4fdb54b5e9d416f172bf1b1dc18d14681fb.1796642647.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: DS4PEPF000001C5:EE_|MN2PR12MB4373:EE_
X-MS-Office365-Filtering-Correlation-Id: 609beab4-9ae8-4a32-c351-08df548d41e8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|23010399003|7416014|1800799024|36860700016|11063799006|5023799004|261009223027099003|261021135927099003|261021123027099003|261021121427099003|3023799007|18002099003|22082099003|56012099006|261102123227099003|261022113327099003|261026140227099003|261022115727099003|261026121527099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: DQIQz7lR/6+IhW/pd0jxDgm+R+3iSeAJMNxf3iZfXoyujl0gPnQ1W4ae6YGvBZy23qh9mkO6JQx25KTtBXqw9qWd40CReHOjAel7j8m3vYMLjPUpM0VHTGU6TDaQ1jXNvknfm3seZmPztHc5Mf1QkhiM01OxLxPgxOXyfRQXvFH4G2qfOOkrhhscc58nwRGOZG8LFkTYEr5FWoCnLKVBQPBDV/7+3smdUQrsk/qPfu9gZW4wkpsUs8Fdtoq9op+dTTpN97IudJqig7GKbXRXhQ6MoJjo32VGwEphew0Y/8M26pgiN7kFEy8JUWT1gzk7ZklZ6+ZnCUeFjMOf+83znZalSvJKpdP8jKnrWP8vksR/N1jhSSscmQ69M+ltNHoS9CxaST4u8OTE8I0sli2C5Zjf0hGXUsS7VXdEm8I9RTKx+FDWcUS1mpm0RRS8FbW/WlQiRE3i1CHKYtl5+/jHYnd+L+a07Iz2q8GxeMr5zvjyGVomVjPzY+J4oo/9Q2rr9w4QR+X+2xn2b8WJixLN65Guegv/QFl8uJvGZd7Ry0CXCXo5rgNLuU2nt1SnNXsncZT0s8L0dohjoQv70znAZlB2SQPE4zq6WUFPIJIUCQbEE6bx72iZ1CdGD5VoA/a3zUVuKF41zJUF+Yn2Htydb8XPdpZ/G5kDtvc6fQE9C1M2RAStGOlSjAjTVl99S6TvQArMivZYkWPW18erlUSMog==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(23010399003)(7416014)(1800799024)(36860700016)(11063799006)(5023799004)(261009223027099003)(261021135927099003)(261021123027099003)(261021121427099003)(3023799007)(18002099003)(22082099003)(56012099006)(261102123227099003)(261022113327099003)(261026140227099003)(261022115727099003)(261026121527099003)(261028144727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: QElexg5IavEmR+pkg/ssbqE5u3xmlUEDRI2NeKRdKoONK9xVVlirB46Pj+T/+o2GpJWzHrn8ky/vQZIl8xGra3sA7RzM/eedFjhAQio6CPvXZnA7pLcfP5RwdodvYP5CwHtjv4RS4flOglGcztoCUucC0GVBgwGKNnyYZul3sqW5UTjA2CDPkOn40/Hx8qOUOlA6uHkInxVeYvTdEZscNwsZoi10kwa7HsznZKNHi3gsPnG+tCs0C0jUF0kJxNHgcz65s4pBoPOQ9/LaTKBkF+nfHBQqM3yANA267XlSaJqsnncDg95mT9ak0+YtZtAWsXYbOgnWe0DClCLpwzioVmf0OBZClCjgkGEpJF7+zDEtqLdQ6H23dPpwm2ztTh/LbV1VOBVZsOroigLwu/dJ1lYQCQOUOoa6UyijtNaJXF7C/Zgw8xXPIZXn1yWAlhee
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:09:38.1841 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 609beab4-9ae8-4a32-c351-08df548d41e8
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: DS4PEPF000001C5.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4373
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

Scrub guest VRAM before plugin boot and after plugin shutdown, before its
slot can be reused. Reserve the last channel ID in each instance range
for CeUtils and give the remaining channels to the plugin.

Submit scrubs in chunks and wait for completion through a temporary BAR1
mapping of the CeUtils semaphore. Release the mapping on both success and
failure, preserving a polling error if unmapping also fails.

Keep allocation, scrubbing and release within the instance lifecycle.
Retain host resources until device removal when firmware ownership is
uncertain or a scrub fails, and do not retry a recorded teardown failure.

Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/vgpu.rs          |   1 +
 drivers/gpu/nova-core/vgpu/commands.rs |   4 -
 drivers/gpu/nova-core/vgpu/instance.rs |  56 +++++++-
 drivers/gpu/nova-core/vgpu/scrubber.rs | 172 +++++++++++++++++++++++++
 4 files changed, 225 insertions(+), 8 deletions(-)
 create mode 100644 drivers/gpu/nova-core/vgpu/scrubber.rs

diff --git a/drivers/gpu/nova-core/vgpu.rs b/drivers/gpu/nova-core/vgpu.rs
index acc2e81d0dc3..0e1dd78743a9 100644
--- a/drivers/gpu/nova-core/vgpu.rs
+++ b/drivers/gpu/nova-core/vgpu.rs
@@ -41,6 +41,7 @@
 mod gsp_plugin_rpc;
 mod hal;
 mod instance;
+mod scrubber;
 mod vram;
 
 bitfield! {
diff --git a/drivers/gpu/nova-core/vgpu/commands.rs b/drivers/gpu/nova-core/vgpu/commands.rs
index bce1a127e573..9ba6bc8e7ea8 100644
--- a/drivers/gpu/nova-core/vgpu/commands.rs
+++ b/drivers/gpu/nova-core/vgpu/commands.rs
@@ -320,7 +320,6 @@ fn read(payload: &mut MessagePayload<'_>) -> Result<Self, Self::InitError> {
 }
 
 /// Whether a failed allocation may still have transferred CHID ownership to firmware.
-#[expect(dead_code)]
 pub(super) enum CeUtilsAllocError {
     /// A matching firmware response explicitly rejected the allocation.
     NotOwned(Error),
@@ -329,7 +328,6 @@ pub(super) enum CeUtilsAllocError {
 }
 
 /// Allocate a CeUtils channel and validate its semaphore description.
-#[expect(dead_code)]
 pub(super) fn alloc_ceutils(
     dev: &device::Device,
     cmdq: &Cmdq<'_>,
@@ -371,7 +369,6 @@ pub(super) fn alloc_ceutils(
 }
 
 /// Release a CeUtils allocation, including one whose allocation reply was lost.
-#[expect(dead_code)]
 pub(super) fn free_ceutils(dev: &device::Device, cmdq: &Cmdq<'_>, gfid: Gfid) -> Result {
     dev_dbg!(dev, "free CeUtils: gfid={}\n", gfid.get());
 
@@ -380,7 +377,6 @@ pub(super) fn free_ceutils(dev: &device::Device, cmdq: &Cmdq<'_>, gfid: Gfid) ->
 }
 
 /// Submit an asynchronous guest FB scrub and return its work identifier.
-#[expect(dead_code)]
 pub(super) fn submit_ceutils_scrub(
     dev: &device::Device,
     cmdq: &Cmdq<'_>,
diff --git a/drivers/gpu/nova-core/vgpu/instance.rs b/drivers/gpu/nova-core/vgpu/instance.rs
index 381c1842d723..986beac40964 100644
--- a/drivers/gpu/nova-core/vgpu/instance.rs
+++ b/drivers/gpu/nova-core/vgpu/instance.rs
@@ -31,12 +31,14 @@
 
 use super::{
     commands::{
+        free_ceutils,
         negotiate_plugin_version,
         send_bootload,
         send_cleanup,
         send_plugin_config,
         send_shutdown,
-        set_plugin_bme, //
+        set_plugin_bme,
+        CeUtilsAllocError, //
     },
     fw::commands::{
         encode_plugin_config_params,
@@ -47,6 +49,7 @@
     },
     gsp_plugin_comm::CommBufferRegion,
     gsp_plugin_rpc::PluginRpc,
+    scrubber::CeUtils,
     vram::{
         VgpuVramLayout,
         VgpuVramSlot,
@@ -156,12 +159,41 @@ struct VgpuInstance<'block, 'res> {
     // Unmap the communication region before returning its slot and channel IDs.
     vram_slot: VgpuVramSlot<'block>,
     chids: ChannelIdReservation<'res>,
+    ceutils: Option<CeUtils>,
     needs_teardown: bool,
     /// An uncertain or failed operation retains resources until device removal.
     failure: Option<Error>,
 }
 
 impl<'res> VgpuInstance<'_, 'res> {
+    fn initialize(&mut self, vgpu: &VgpuManagerInner<'res>) -> Result {
+        let ceutils_chid =
+            u32::try_from(self.chids.end.checked_sub(1).ok_or(EINVAL)?).map_err(|_| EOVERFLOW)?;
+        let ceutils = match CeUtils::allocate(vgpu.dev, vgpu.cmdq, self.gfid, ceutils_chid) {
+            Ok(ceutils) => ceutils,
+            Err(CeUtilsAllocError::NotOwned(error)) => return Err(error),
+            Err(CeUtilsAllocError::MayOwn(error)) => {
+                self.failure = Some(error);
+                dev_err!(vgpu.dev, "CeUtils allocation failed: {:?}\n", error);
+                return Err(error);
+            }
+        };
+
+        let result = ceutils.scrub_guest_fb(
+            vgpu.dev,
+            vgpu.cmdq,
+            vgpu.bar_user,
+            vgpu.mm,
+            &self.vram_slot.fbmem,
+        );
+        self.ceutils = Some(ceutils);
+        if let Err(error) = result {
+            // A failed wait does not establish that the submitted scrub has stopped.
+            self.failure = Some(error);
+        }
+        result
+    }
+
     fn activate(&mut self, vgpu: &VgpuManagerInner<'res>) -> Result {
         let dev = vgpu.dev;
         self.bootload(dev, vgpu.cmdq, vgpu.fifo_engine_list)?;
@@ -180,7 +212,17 @@ fn teardown(&mut self, vgpu: &VgpuManagerInner<'res>) -> Result {
         }
         let result = (|| {
             self.shutdown(vgpu.dev, vgpu.cmdq)?;
-
+            if let Some(ceutils) = self.ceutils.as_ref() {
+                ceutils.scrub_guest_fb(
+                    vgpu.dev,
+                    vgpu.cmdq,
+                    vgpu.bar_user,
+                    vgpu.mm,
+                    &self.vram_slot.fbmem,
+                )?;
+                free_ceutils(vgpu.dev, vgpu.cmdq, self.gfid)?;
+                self.ceutils = None;
+            }
             if self.needs_teardown {
                 send_cleanup(vgpu.dev, vgpu.cmdq, self.gfid)?;
                 self.needs_teardown = false;
@@ -246,7 +288,7 @@ fn configure_plugin(&mut self, dev: &device::Device) -> Result {
             self.dbdf,
             self.vgpu_type.vgpu_type_id,
             self.vm_pid,
-            u32::try_from(self.chids.len()).map_err(|_| EOVERFLOW)?,
+            u32::try_from(self.chids.len().checked_sub(1).ok_or(EINVAL)?).map_err(|_| EOVERFLOW)?,
             self.num_plugin_channels,
         )?;
 
@@ -419,6 +461,9 @@ fn allocate_instance(
             .map(usize::from_safe_cast)
             .and_then(NonZeroUsize::new)
             .ok_or(EINVAL)?;
+        if channels_per_instance <= cv!(1) {
+            return Err(EINVAL);
+        }
         let chids = vgpu
             .chid_pool
             .reserve_ids(channels_per_instance, Alignment::SZ_1)?;
@@ -435,6 +480,7 @@ fn allocate_instance(
             plugin_rpc: PluginRpc::new(comm, vgpu.bar, gfid),
             vram_slot,
             chids,
+            ceutils: None,
             needs_teardown: false,
             failure: None,
         })
@@ -484,7 +530,9 @@ fn create_instance(&mut self, vgpu: &VgpuManagerInner<'res>, info: InstanceInfo)
         self.instances.reserve(1, GFP_KERNEL)?;
 
         let mut instance = self.allocate_instance(vgpu, info)?;
-        let result = instance.activate(vgpu);
+        let result = instance
+            .initialize(vgpu)
+            .and_then(|()| instance.activate(vgpu));
 
         if result.is_err() {
             match instance.teardown(vgpu) {
diff --git a/drivers/gpu/nova-core/vgpu/scrubber.rs b/drivers/gpu/nova-core/vgpu/scrubber.rs
new file mode 100644
index 000000000000..ade630b5a490
--- /dev/null
+++ b/drivers/gpu/nova-core/vgpu/scrubber.rs
@@ -0,0 +1,172 @@
+// SPDX-License-Identifier: GPL-2.0
+// SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
+
+//! Per-VM CeUtils guest VRAM scrubbing.
+
+use kernel::{
+    device,
+    io::io_read,
+    prelude::*,
+    time::{
+        delay::fsleep,
+        Delta,
+        Instant,
+        Monotonic, //
+    },
+    types::ScopeGuard, //
+};
+
+use crate::{
+    gsp::cmdq::Cmdq,
+    mm::{
+        bar_user::BarUser,
+        vram::VramRegion,
+        Pfn,
+        SharedGpuMm,
+        VramAddress, //
+    },
+    vgpu::instance::Gfid, //
+};
+
+use super::commands::{
+    self,
+    CeUtilsAllocError, //
+};
+
+// Semaphore layout from OpenRM `channel_utils.h`.
+const NV_CEUTILS_SEMA_PAGE_MAGIC: u32 = 0xce5e_5ea0;
+
+#[repr(C)]
+struct CeUtilsSemaphoreHeader {
+    magic: u32,
+    payload: u32,
+}
+
+static_assert!(size_of::<CeUtilsSemaphoreHeader>() == 8);
+
+const SCRUB_REQUEST_SIZE: u64 = 4 * 1024 * 1024 * 1024;
+
+// Host timeout policy; not a firmware ABI value.
+const SCRUB_TIMEOUT: Delta = Delta::from_secs(5);
+
+/// A firmware-owned per-VM CeUtils allocation.
+///
+/// Submitted scrubs must complete before releasing this allocation or its VRAM.
+pub(super) struct CeUtils {
+    gfid: Gfid,
+    semaphore_address: u64,
+}
+
+impl CeUtils {
+    pub(super) fn allocate(
+        dev: &device::Device<device::Bound>,
+        cmdq: &Cmdq<'_>,
+        gfid: Gfid,
+        chid: u32,
+    ) -> core::result::Result<Self, CeUtilsAllocError> {
+        let semaphore_address = commands::alloc_ceutils(dev, cmdq, gfid, chid)?;
+        Ok(Self {
+            gfid,
+            semaphore_address,
+        })
+    }
+
+    /// Scrub the complete guest VRAM and wait for semaphore completion.
+    pub(super) fn scrub_guest_fb(
+        &self,
+        dev: &device::Device<device::Bound>,
+        cmdq: &Cmdq<'_>,
+        bar_user: &BarUser<'_>,
+        mm: &SharedGpuMm<'_>,
+        fb: &VramRegion<'_>,
+    ) -> Result {
+        let mut offset = fb.range().start;
+        let end = fb.range().end;
+        while offset < end {
+            let size = core::cmp::min(SCRUB_REQUEST_SIZE, end - offset);
+            let work_id = commands::submit_ceutils_scrub(dev, cmdq, self.gfid, offset, size)?;
+            wait_scrub_complete(bar_user, mm, dev, self.semaphore_address, work_id)?;
+            offset = offset.checked_add(size).ok_or(EOVERFLOW)?;
+        }
+
+        Ok(())
+    }
+}
+
+/// Poll the GSP-owned CeUtils semaphore page through a temporary BAR1 map.
+fn wait_scrub_complete(
+    bar_user: &BarUser<'_>,
+    mm: &SharedGpuMm<'_>,
+    dev: &device::Device<device::Bound>,
+    semaphore_address: u64,
+    work_id: u32,
+) -> Result {
+    let pfn = Pfn::from(VramAddress::from_raw(semaphore_address));
+    let semaphore_map = mm.with_locked(|mm| bar_user.map(mm, &[pfn], false))?;
+    let semaphore_map = ScopeGuard::new_with_data(semaphore_map, |mapping| {
+        if let Err(error) = mm.with_locked(|mm| mapping.release(mm)) {
+            dev_err!(
+                dev,
+                "failed to release semaphore BAR1 mapping: {:?}\n",
+                error
+            );
+        }
+    });
+
+    let result = (|| {
+        let semaphore = semaphore_map.view::<CeUtilsSemaphoreHeader>(0)?;
+
+        let magic = io_read!(semaphore, .magic);
+        if magic != NV_CEUTILS_SEMA_PAGE_MAGIC {
+            dev_warn!(
+                dev,
+                "bad CeUtils semaphore magic {:#x}, expected {:#x}\n",
+                magic,
+                NV_CEUTILS_SEMA_PAGE_MAGIC,
+            );
+            return Err(EIO);
+        }
+
+        let start = Instant::<Monotonic>::now();
+        loop {
+            let value = io_read!(semaphore, .payload);
+            if value.wrapping_sub(work_id) < 0x8000_0000 {
+                dev_dbg!(
+                    dev,
+                    "scrub completed after {:?}: semaphore={:#x}, target={:#x}\n",
+                    start.elapsed(),
+                    value,
+                    work_id,
+                );
+                return Ok(());
+            }
+
+            if start.elapsed() >= SCRUB_TIMEOUT {
+                dev_warn!(
+                    dev,
+                    "scrub timed out: semaphore={:#x}, target={:#x}\n",
+                    value,
+                    work_id,
+                );
+                return Err(ETIMEDOUT);
+            }
+            fsleep(Delta::from_millis(1));
+        }
+    })();
+
+    let cleanup = mm.with_locked(|mm| semaphore_map.dismiss().release(mm));
+    match result {
+        Ok(()) => cleanup,
+        Err(error) => {
+            if let Err(cleanup_error) = cleanup {
+                dev_err!(
+                    dev,
+                    "failed to release semaphore BAR1 mapping after error {:?}: {:?}\n",
+                    error,
+                    cleanup_error,
+                );
+            }
+            Err(error)
+        }
+    }
+}
