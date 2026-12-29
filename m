Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC96606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 14:02:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=aZ/4V5rs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3A73D10F2F2;
	Tue, 29 Dec 2026 14:02:12 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012002.outbound.protection.outlook.com
 [40.107.200.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0325510F2F2
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 14:02:06 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lDJ6j3UvjA833ntxqseslRkbENeZSCJ+mH/OtjdDvqC86mEjgT6y28USFxebosSs+xLV5a67DBtTFB2cdHo9lVqylD1JyqfbTl/JKNc4dr2J5Yvb7oIuPmxY1o5pG4KrqFswIL6U8Sr4o6401bWI4oNAd/ARLj1xJo2L3sfojLoJug2D2b6mBNEGV31uRbD2KzmBQAMvhSXHyX4ZK/kjKtKPZgWIAIZGgrwYMAkabIZABMZSxLS9JlTWHl3fGY1ViMxV9UZwIFZkFPGtI6WzkIjOWZl/R0o8Rp0Bi+JalerdePEdfquR1hBQjxhpvg3Strc2Qc2MPQkptVPPzhxuOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G8jwNjskFcnoWnVVOKEJh7u9j9EYzLpwUwt0DGWmAfY=;
 b=TpUC9xeAoxKlA0AXUpPFb63YwFkR3CJ10cwYXLveFxhede11HQL+6qdCkWHg2VA+5lkQ5ETPp83PYAhihbM1aWV0zlAAHo9g1joqXYaTOFyrl75x0oIyXo+tIJGlEZhBMcezYKBaMlbJ5fci2NVfF7HYd8Heu9aG4+ufYP1yXskbD3Gct99jp25E/GqsCqu2ADhwOm6adV/c89Qt/RapfL1pLY/H89rVvoAQ6yN2R3MGLZLwQFroVdtXiO36Pp2SPB29GxYXW/byPQqD7LdVhKnhZ33ySKnFo6fuGfoeQSEKMObIRsOy6bNvfCEdyaDr3YXLVfXTOts8SeZsDhOhiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=G8jwNjskFcnoWnVVOKEJh7u9j9EYzLpwUwt0DGWmAfY=;
 b=aZ/4V5rshokzXHedBthN/46TZ/3Ja2TCncOwKTvJrvf0q/+VTpnlpSAhgOy7JxIS6LfQqJ6qahEtdUCm7CcAzQEZGnN/9HUnUvjoVxbgLV14jsKDr29HT5Z9m+lz6jdLPVa6aVI/mOerexywDGvwKLutfwBk+Vuul/5lwiF6me29cOld1enPjNzTGDwDVbEaCe9Sn0y+kSTWfdJo9N/qc6e7BLkKdSoU2pUtWjbK+W2fm7i1eEubjilMM8LhUKzmverfH/SrluNQj0QseMiRWtfv/8LUes6J7fjFyVEnMbuduF/fci+zNcFiB2FyqJ/VDSFrwN294a4B+wv49IaDKw==
Received: from PH8PR02CA0005.namprd02.prod.outlook.com (2603:10b6:510:2d0::13)
 by SA3PR12MB078285.namprd12.prod.outlook.com (2603:10b6:806:58d::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 14:01:59 +0000
Received: from BY1PEPF0002696A.namprd05.prod.outlook.com
 (2603:10b6:510:2d0:cafe::62) by PH8PR02CA0005.outlook.office365.com
 (2603:10b6:510:2d0::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Tue, 29
 Dec 2026 14:01:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BY1PEPF0002696A.mail.protection.outlook.com (10.167.244.154) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 14:01:59 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 06:01:38 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 06:01:22 -0800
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
Subject: [PATCH v9 26/29] gpu: nova-core: vgpu: add CeUtils commands
Date: Tue, 29 Dec 2026 19:24:19 +0530
Message-ID: <223cd892eb0301261cf23d08bf811ad8ed54d271.1798550026.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF0002696A:EE_|SA3PR12MB078285:EE_
X-MS-Office365-Filtering-Correlation-Id: f60ece80-a103-471f-05ee-08df65b44e6f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|36860700016|7416014|82310400026|376014|261223233116899003|22082099003|18002099003|10067099003|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261022075727099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|260925021911599003|6133799003|11063799006|260925021311599003|56012099006|260925022911599003|3023799007;
X-Microsoft-Antispam-Message-Info: 6tVjFT/CFedBP/FIAKlHJXuHPpgonqyIEnwBwC+YwcNuFW9rZRr/hYAIApfDL2eNffJO0O8zF3pPoLk7lIKMPCtf3zyWqK1ceuaZDFyeN+nbxNaAGiQ653uu0szIjhwPf61Uhe1SMiLGykO6kaQ8QcUsF/h8L+9mH4lf2HlY5uQTl3p2amc85yLrCxj7/Mawb0/1joEvahk/JDgTPL75I8jAeSAPwu8YaVv3ZLeKcNLO0cjSrCJyj5EURwkcACNILsZWnUedGm2eYfb3EDN3G3MEucZs3EMmXmwqTxL8YlNHDD1m+/gy5LqE3WhMW9cMF+4THNXyLCCB0KAWXYx51cM8VwVtsEJw2lmCkhduf5InIl/jEVt8kMsLc5p32TQZACShFapGQyd0dWeZ1EQbhGucBAjooKwocRqq6rMWlC34HsIk7KiEoMpeNYxo7UriG/qiClJXFtjFSggUDRdpaLWLZVt+GAqcugQ9O6E6byceHjoo+MLFbzxYyqEtL+7OEWlbmynHnszDGsmt4LwDVRjy5mKVWclfe4rcaGHpfitDBzaevYxyyf1aKo23rI/QvRoQUp7pKKSeMCdCL7gcv+w3Z17Mt0fs98v30oh76cU0bz4SJgmJ+B4YCeoJamgAInTIAXi2FWZWFMDPlGFCzOSVl3Ylm7+EjLi7oGqu74S9gBv7PjuodPy+JksRHs5Ll1AhjmrGouJQ5GMlDaXsaQ==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(36860700016)(7416014)(82310400026)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261022075727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(260925021911599003)(6133799003)(11063799006)(260925021311599003)(56012099006)(260925022911599003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: OgbDE9IUy7rMPFEYuNrS2JKYH3bPA4IMXgiwtnYGskNk1AXo+Rl8VQVKc44COQBwYrDdQImhS3RRNBxeQLZuMw7mq0O2Fp2TEMrhdGw3YysCKOOyRe3Hg7opa9cKnAifiz1N7nA0oTHdiZIcAKsAwVQEcsSnPvVNeAYpGln3wfkXSmjGsXHl4ybc5wGhPjvbjYKKtGiVv5u2LC93u2HWdOficxyOpTVoYxUz928jnfuUM+WLjgSaa8cfh8C4GNd86tkjluAkcS01Rfa637+vlixOkQrF30DM08VJpulFZtjjXp0XowSjzFpfsjx758+3SfAGCdE5oL+Lnpvbp1cEUFuNx+K8VcwpiYte1vF7FtZZE+S23iAaU9YHBBf+avghZxwjCojEZjfjFsTZCfxNQuCe0xVB4jcJC8EeUBlPhKwKPIV/OeZ5S+H9yeN87fn3
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 14:01:59.3793 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f60ece80-a103-471f-05ee-08df65b44e6f
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF0002696A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB078285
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
 drivers/gpu/nova-core/vgpu/commands.rs        | 160 ++++++++++++++++++
 drivers/gpu/nova-core/vgpu/fw.rs              |   2 +
 drivers/gpu/nova-core/vgpu/fw/commands.rs     |  44 +++++
 .../gpu/nova-core/vgpu/fw/r000_00/bindings.rs |   1 +
 4 files changed, 207 insertions(+)

diff --git a/drivers/gpu/nova-core/vgpu/commands.rs b/drivers/gpu/nova-core/vgpu/commands.rs
index 0b76416b58a5..08698b4581a7 100644
--- a/drivers/gpu/nova-core/vgpu/commands.rs
+++ b/drivers/gpu/nova-core/vgpu/commands.rs
@@ -11,6 +11,10 @@
 use kernel::{
     device,
     prelude::*,
+    ptr::{
+        Alignable,
+        Alignment, //
+    },
     time::Delta,
     transmute::AsBytes, //
 };
@@ -37,16 +41,22 @@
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
@@ -303,3 +313,153 @@ pub(super) fn set_plugin_bme(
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
+    /// The request failed before publication or firmware explicitly rejected it.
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
+        // Firmware only uses swizz_id when MIG is active.
+        swizz_id: 0,
+    };
+
+    dev_dbg!(dev, "alloc CeUtils: gfid={} chid={}\n", gfid.get(), chid,);
+
+    let response = cmdq
+        .send_gmc_command_with_error_stage(request, |_| Ok(()))
+        .map_err(|error| match error {
+            GmcSendError::NotSent(error) => CeUtilsAllocError::NotOwned(error),
+            GmcSendError::ReplyFailed(error) => CeUtilsAllocError::MayOwn(error),
+        })?
+        .map_err(|_| CeUtilsAllocError::NotOwned(EIO))?;
+
+    const PAGE_SIZE_ALIGN: Alignment = Alignment::new::<PAGE_SIZE>();
+    let semaphore_address = u64::from_le(response.semaphore_address);
+    let semaphore_aperture = u32::from_le(response.semaphore_aperture);
+
+    if semaphore_address == 0
+        || semaphore_address.align_down(PAGE_SIZE_ALIGN) != semaphore_address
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
index 476b3c8b09df..8894b61d245d 100644
--- a/drivers/gpu/nova-core/vgpu/fw/commands.rs
+++ b/drivers/gpu/nova-core/vgpu/fw/commands.rs
@@ -323,6 +323,50 @@ pub(crate) fn encode_plugin_config_params(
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
