Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF42B606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:09:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=eBD4rKPU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2434F10F581;
	Mon,  7 Dec 2026 18:09:38 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013066.outbound.protection.outlook.com
 [40.93.201.66])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 974F510F581
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:09:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IXqbzQXslhNbfDJHi5F6nBcHpXrjUi0FXSIMXmYTrjoXGmqbGBC22RxjD71e0TOBoQm+HvErCTn3SRWzQbN6teZWRq1lrXfNBvJLIcd3bDtUzWNw0zYAKpsnym/eLBDJJ8qqYJKEHvkmqky0XpZlORHeijnlOESGFSiAJCDxSMuDl7RYDjss0J154haGvA5f11O44pdWgg+6iyToMPpS2eetbp6qWrFz+SkbhIl9SAgKs3QMSG2oJhAWOMzMrPbn8WQrNvLYjl1ddDS6E1SpO/rNpvR/OEUatHmpQE2pCZPTnbFfNvLM/aht4C8Qdg2ioB7qcB6cvjJ1JSdXGTG8jQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N81bf0s7AGYo/OFHhHgrzcUiP1bbgmA5Ior4w5yoTKk=;
 b=PZJwv1IvetSHEVYVQOOl2psq6L36e+o3lE51dDwhvt+Oa/NJlMJ1+HbydlnuN1PMEQnmDNqhy6Srfd0VojsgakDy+a89j3+aG5xZU3uEUKFi5aYEypXCrSjjQr3SZYa3YM4wTU0HRoaxgjioRbRXYOnmZu/gTgznAe29r5YOMQDebdADsNSio1cj9zM92QPv4FIW5K0jZzbgbb1lwgnZqZ8nVKj/g2+8BeZeQUamRxxta+yq5aZ5KoV1vGcjAQJ5LxyZDAbdg3PfFinQom5P/tin8FxT+rdOTcsfWa8wBYOu3pq/rQG1xd0knXFrGJAvItRGES7/Tqt6NsdhEqjyQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N81bf0s7AGYo/OFHhHgrzcUiP1bbgmA5Ior4w5yoTKk=;
 b=eBD4rKPUrxCD/xI7FBxs9odgSTBtqfP3jDE6xO9nvpIGLvc6NuV/fTdq7/qr0geRTM4vqSlPMisUkUh0cm0jaTu0HgtphAO5Sb+2QZct1g/zvdtZ7S6JKiZv3cgJjH6QvApQt4cFq3SmkFpoL+ex1tQfIZvY0fLrp0t7AAj9qRjSjlX2ctZMZG9ZG75RBWXN7rJi3kiOOO8zPsco8MEpCRS7DBKuXIlkNWOwo5c4YpND1KQCeUpKt/H1hGPzlgoDQJiQ+mD0V5B9Rv8zwoLF1j7tNtJBubTdg+XI6ldkAu/NMKxZMp5dFA/v8GFqslv6fFrUquO+vczOM8BhjEaTQQ==
Received: from CH3P221CA0008.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1e7::22)
 by LY0PR12MB427268.namprd12.prod.outlook.com (2603:10b6:408:3b9::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 18:09:23 +0000
Received: from DS4PEPF000001C5.namprd21.prod.outlook.com
 (2603:10b6:610:1e7:cafe::2c) by CH3P221CA0008.outlook.office365.com
 (2603:10b6:610:1e7::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 18:09:23 +0000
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
 15.21.709.2 via Frontend Transport; Mon, 7 Dec 2026 18:09:23 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:08:55 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:08:42 -0800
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
Subject: [PATCH v7 31/34] gpu: nova-core: vgpu: add CeUtils commands
Date: Mon, 7 Dec 2026 23:31:10 +0530
Message-ID: <5dafd5ad303fd8ca85fb93177e0a66c6f70d27ce.1796642647.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: DS4PEPF000001C5:EE_|LY0PR12MB427268:EE_
X-MS-Office365-Filtering-Correlation-Id: dc54e680-198d-4294-e144-08df548d38ef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|1800799024|23010399003|376014|7416014|18002099003|22082099003|6133799003|56012099006|3023799007|11063799006|261009223027099003|10067099003|260925022911599003|260925021311599003|260925021911599003|261022075727099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: 2WDLWhIdAoYBiCzY6WjF7xXHrG2/dAlhMmfY4NE+O4nbrDmJZ4lPwYLzaaV8vV0eFr60IeqweQGjVuSJfMNkft5C67bVtt7MH0V80LnWKUflY/H9x643plXDe8b/mhFBqpYkmnXP1Zk3cpEVIePeJfLu2Rs7W2cvTciM5Z376wbXcQlwvvWaERIwEUQb0QolJvX1EjtyMhDztRQf/LAtYIii2TnvraLyWhS05xeDxJpI+7KxNQnQ0o4b5Ua0WwpxG3cDUjJtZ0v2O8aKhAjXPxKKDFEONQw7x+z27yyG4P38Jz7U9GUzCM5YETbJ7B/P3BW1QUbe2oo+hUzIcUgCBalvueKKLTW5Pqeuop+z41GOk/VFvI3iViwQbLNtiZUVm8FUErOg4634X99JLY8I7lNdywRnHbkzekm8gncEFUrjC7X6Zui8tFutJqGB7Mth9CwmHJ96sCRAudAZ2JKiXxLPJFyNZKPuQrYo62TU+u26BqSomofEnd48bIWc0GIPWu32Z/eaxX5F9eKCJiAWlWsSmXMhHdjUR3FiOMvi/ThYqbFc5bLQ5mMyE5yqLqDV1UgCihv9fi4ueqzlXcOx1nSgN44ehtLYFSxrgfZnZlB8oLbvJqFfw4RdOTSWssKhC+D653rzZjPbrBIy137JJDdhZEY42DE4HaggFWyJDFP2jydl3asVgjGRoKuPIouvyj6KDPBvbfXtqVZZexaD/g==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(1800799024)(23010399003)(376014)(7416014)(18002099003)(22082099003)(6133799003)(56012099006)(3023799007)(11063799006)(261009223027099003)(10067099003)(260925022911599003)(260925021311599003)(260925021911599003)(261022075727099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261026121527099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: VcksQWT4ST9yFzMC+O/MAZAuXqriIzREzfS0re69v0/SiukGQh2oL+YwUFMlmgharTKkMlXbSl3YVISRYiJKkuO2BhtaUjCdtHQPSiCy7/jKwUGS7E4rdHcy6/7nBPV28JNdQEILBl4xPT9YRKlQ0PnGYFslHTJnyXHdeEv65rug/DxBeedmT9hJTFpkx5QQUIYTrg+Xn2VJ3AV0SiCgk5zv4oMabIiU2lEMfL/KbE4FBfaINCQcRp3lyeZNUdzHXcH+KL68WvYhf4loh6eALXce/fg26GuHwXFHJsCXlLZKbI8vOH4G2IfeYWi0A05IlQNDGDpx8T/mtVxgpeVmwMvqzA/mHdzcHsITnr6785u9QA52NWCuXnsQqMK6rPYOo3j4i0NjV2omX19xbQQLSJewXEZwSZAFu49R4RcANkpFRnVhCd+T0Bnh6/JsCMGZ
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:09:23.1243 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dc54e680-198d-4294-e144-08df548d38ef
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: DS4PEPF000001C5.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB427268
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

Add Cmdq operations to allocate and free a CeUtils channel and submit
guest VRAM scrub requests. Decode the allocation and scrub replies, and
validate the returned semaphore address and aperture.

Distinguish an explicit allocation rejection from failures that may leave
firmware owning the channel, so callers can decide whether to retain its
host resources.

Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/vgpu/commands.rs        | 153 ++++++++++++++++++
 drivers/gpu/nova-core/vgpu/fw.rs              |   2 +
 drivers/gpu/nova-core/vgpu/fw/commands.rs     |  48 +++++-
 .../gpu/nova-core/vgpu/fw/r000_00/bindings.rs |   1 +
 4 files changed, 202 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/nova-core/vgpu/commands.rs b/drivers/gpu/nova-core/vgpu/commands.rs
index 1a5cc1a35433..bce1a127e573 100644
--- a/drivers/gpu/nova-core/vgpu/commands.rs
+++ b/drivers/gpu/nova-core/vgpu/commands.rs
@@ -10,6 +10,7 @@
 
 use kernel::{
     device,
+    num::casts::usize_as_u64,
     prelude::*,
     time::Delta,
     transmute::AsBytes, //
@@ -36,16 +37,22 @@
         GmcCommandId,
         GSP_PAGE_SIZE, //
     },
+    mm::PAGE_SIZE,
     sbuffer::SBufferIter,
     vgpu::{
         fw::{
             commands::{
                 encode_plugin_set_bme,
+                AllocCeutilsRequest,
+                AllocCeutilsResponse,
                 AssignedVfVgpuType,
+                ScrubGuestFbRequest,
+                ScrubGuestFbResponse,
                 VgpuProperties,
                 VgpuPropertiesSchema, //
             },
             RpcMessage,
+            NV_ADDR_FBMEM, //
         },
         gsp_plugin_rpc::PluginRpc,
         instance::Gfid,
@@ -256,3 +263,149 @@ pub(super) fn set_plugin_bme(
     let bme = encode_plugin_set_bme(enable)?;
     rpc.rpc_call_nvkv(dev, RpcMessage::UpdateBmeState, &bme)
 }
+
+impl CommandToGsp for AllocCeutilsRequest {
+    const COMMAND: GmcCommandId = GmcCommandId::VgpuMgrAllocGspCeutils;
+    type Command = Self;
+    type Reply = AllocCeutilsResponse;
+    const MAX_REPLY_SIZE: u32 = cv!(size_of::<AllocCeutilsResponse>());
+    type InitError = Infallible;
+
+    fn init(&self) -> impl Init<Self::Command, Self::InitError> {
+        *self
+    }
+}
+
+impl MessageFromGsp for AllocCeutilsResponse {
+    type InitError = Error;
+
+    fn read(payload: &mut MessagePayload<'_>) -> Result<Self, Self::InitError> {
+        payload.read()
+    }
+}
+
+/// The `VGPU_MGR_FREE_GSP_CEUTILS` command.
+struct FreeCeutils(Gfid);
+
+impl CommandToGsp for FreeCeutils {
+    const COMMAND: GmcCommandId = GmcCommandId::VgpuMgrFreeGspCeutils;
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
+impl CommandToGsp for ScrubGuestFbRequest {
+    const COMMAND: GmcCommandId = GmcCommandId::VgpuMgrScrubGuestFb;
+    type Command = Self;
+    type Reply = ScrubGuestFbResponse;
+    const MAX_REPLY_SIZE: u32 = cv!(size_of::<ScrubGuestFbResponse>());
+    type InitError = Infallible;
+
+    fn init(&self) -> impl Init<Self::Command, Self::InitError> {
+        *self
+    }
+}
+
+impl MessageFromGsp for ScrubGuestFbResponse {
+    type InitError = Error;
+
+    fn read(payload: &mut MessagePayload<'_>) -> Result<Self, Self::InitError> {
+        payload.read()
+    }
+}
+
+/// Whether a failed allocation may still have transferred CHID ownership to firmware.
+#[expect(dead_code)]
+pub(super) enum CeUtilsAllocError {
+    /// A matching firmware response explicitly rejected the allocation.
+    NotOwned(Error),
+    /// The request may have completed despite a transport or response-validation error.
+    MayOwn(Error),
+}
+
+/// Allocate a CeUtils channel and validate its semaphore description.
+#[expect(dead_code)]
+pub(super) fn alloc_ceutils(
+    dev: &device::Device,
+    cmdq: &Cmdq<'_>,
+    gfid: Gfid,
+    chid: u32,
+) -> core::result::Result<u64, CeUtilsAllocError> {
+    let request = AllocCeutilsRequest {
+        gfid: u32::from(gfid.get()).to_le(),
+        fixed_chid: chid.to_le(),
+        force_ceid: u32::MAX.to_le(),
+        swizz_id: 0,
+    };
+
+    dev_dbg!(dev, "alloc CeUtils: gfid={} chid={}\n", gfid.get(), chid,);
+
+    let response = cmdq
+        .send_gmc_command(request, |_| Ok(()))
+        .map_err(CeUtilsAllocError::MayOwn)?
+        .map_err(|_| CeUtilsAllocError::NotOwned(EIO))?;
+
+    let semaphore_address = u64::from_le(response.semaphore_address);
+    let semaphore_aperture = u32::from_le(response.semaphore_aperture);
+    let page_size = usize_as_u64(PAGE_SIZE);
+
+    if semaphore_address == 0
+        || !semaphore_address.is_multiple_of(page_size)
+        || semaphore_aperture != NV_ADDR_FBMEM
+    {
+        return Err(CeUtilsAllocError::MayOwn(EINVAL));
+    }
+
+    dev_dbg!(
+        dev,
+        "alloc CeUtils: gfid={} semaphore={:#x}\n",
+        gfid.get(),
+        semaphore_address,
+    );
+    Ok(semaphore_address)
+}
+
+/// Release a CeUtils allocation, including one whose allocation reply was lost.
+#[expect(dead_code)]
+pub(super) fn free_ceutils(dev: &device::Device, cmdq: &Cmdq<'_>, gfid: Gfid) -> Result {
+    dev_dbg!(dev, "free CeUtils: gfid={}\n", gfid.get());
+
+    cmdq.send_gmc_command(FreeCeutils(gfid), |_| Ok(()))?
+        .map_err(|_| EIO)
+}
+
+/// Submit an asynchronous guest FB scrub and return its work identifier.
+#[expect(dead_code)]
+pub(super) fn submit_ceutils_scrub(
+    dev: &device::Device,
+    cmdq: &Cmdq<'_>,
+    gfid: Gfid,
+    fb_offset: u64,
+    fb_size: u64,
+) -> Result<u32> {
+    let request = ScrubGuestFbRequest {
+        gfid: u32::from(gfid.get()).to_le(),
+        reserved: 0,
+        fb_offset: fb_offset.to_le(),
+        fb_size: fb_size.to_le(),
+    };
+
+    dev_dbg!(
+        dev,
+        "submit scrub: gfid={} offset={:#x} size={:#x}\n",
+        gfid.get(),
+        fb_offset,
+        fb_size,
+    );
+
+    let response = cmdq
+        .send_gmc_command(request, |_| Ok(()))?
+        .map_err(|_| EIO)?;
+
+    u32::try_from(u64::from_le(response.work_id)).map_err(|_| EOVERFLOW)
+}
diff --git a/drivers/gpu/nova-core/vgpu/fw.rs b/drivers/gpu/nova-core/vgpu/fw.rs
index 76bd2b7e4e52..02f51bb8cf7f 100644
--- a/drivers/gpu/nova-core/vgpu/fw.rs
+++ b/drivers/gpu/nova-core/vgpu/fw.rs
@@ -31,6 +31,8 @@
     VGPU_CPU_GSP_VGPU_TASK_LOG_BUFF_REGION_SIZE, //
 };
 
+pub(super) use bindings::NV_ADDR_FBMEM;
+
 /// State observed in the response buffer for an expected RPC sequence.
 pub(super) enum RpcResponse {
     Pending {
diff --git a/drivers/gpu/nova-core/vgpu/fw/commands.rs b/drivers/gpu/nova-core/vgpu/fw/commands.rs
index 7d67a1172d3d..9164e28123f6 100644
--- a/drivers/gpu/nova-core/vgpu/fw/commands.rs
+++ b/drivers/gpu/nova-core/vgpu/fw/commands.rs
@@ -20,10 +20,10 @@
         Array,
         Encodable,
         Encoder,
-        Index, //
+        Index,
         Key,
         KeyId,
-        Required,
+        Required, //
     },
     mm::vram::VramRegion,
     vgpu::Dbdf, //
@@ -330,6 +330,50 @@ pub(crate) fn encode_plugin_config_params(
     Ok(encoder.finish())
 }
 
+#[repr(C)]
+#[derive(Clone, Copy)]
+pub(crate) struct AllocCeutilsRequest {
+    pub(crate) gfid: u32,
+    pub(crate) fixed_chid: u32,
+    pub(crate) force_ceid: u32,
+    pub(crate) swizz_id: u32,
+}
+
+// SAFETY: All fields are integers, and the struct has no padding.
+unsafe impl kernel::transmute::AsBytes for AllocCeutilsRequest {}
+
+// SAFETY: All fields are integers, for which all bit patterns are valid.
+unsafe impl kernel::transmute::FromBytes for AllocCeutilsRequest {}
+
+#[repr(C)]
+#[derive(FromBytes, IntoBytes)]
+pub(crate) struct AllocCeutilsResponse {
+    pub(crate) semaphore_address: u64,
+    pub(crate) semaphore_aperture: u32,
+    _reserved: u32,
+}
+
+#[repr(C)]
+#[derive(Clone, Copy)]
+pub(crate) struct ScrubGuestFbRequest {
+    pub(crate) gfid: u32,
+    pub(crate) reserved: u32,
+    pub(crate) fb_offset: u64,
+    pub(crate) fb_size: u64,
+}
+
+// SAFETY: All fields are integers, and the struct has no padding.
+unsafe impl kernel::transmute::AsBytes for ScrubGuestFbRequest {}
+
+// SAFETY: All fields are integers, for which all bit patterns are valid.
+unsafe impl kernel::transmute::FromBytes for ScrubGuestFbRequest {}
+
+#[repr(C)]
+#[derive(FromBytes, IntoBytes)]
+pub(crate) struct ScrubGuestFbResponse {
+    pub(crate) work_id: u64,
+}
+
 nvkv_encode! {
     struct PluginSetBmeRequest {
         bme_enable: Key<bool, 0x0100, u32>,
diff --git a/drivers/gpu/nova-core/vgpu/fw/r000_00/bindings.rs b/drivers/gpu/nova-core/vgpu/fw/r000_00/bindings.rs
index 85f965335b64..e46f7339544a 100644
--- a/drivers/gpu/nova-core/vgpu/fw/r000_00/bindings.rs
+++ b/drivers/gpu/nova-core/vgpu/fw/r000_00/bindings.rs
@@ -8,6 +8,7 @@
 pub type u16_ = __u16;
 pub type u32_ = __u32;
 pub type u64_ = __u64;
+pub const NV_ADDR_FBMEM: u32 = 2;
 pub const GSP_PLUGIN_BOOTLOADED: u32 = 1315261039;
 pub const VGPU_CPU_GSP_CTRL_BUFF_VERSION: u32 = 2;
 pub const VGPU_CPU_GSP_CTRL_BUFF_REGION_SIZE: u32 = 4096;
