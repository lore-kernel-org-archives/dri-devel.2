Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECEB6606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 13:58:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=acYvc3M9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B99B10F603;
	Tue, 29 Dec 2026 13:58:45 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010037.outbound.protection.outlook.com [52.101.46.37])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 353A910F603
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 13:58:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HW4siA1L/dRTItyK6O4dU7qIun7ZiE4LxScuLrC1APaVXB8XZRwhCCpFPhEVgXua1oMM+y/pWc0SDyti35G8UCYmkpKPvfcZlQekffAkoRMS1T01VQL2TfRW0Y0OJXXbLGHqJrfYl3HO4zE6VqgMFs9c0ZNJVVxF1bzj87NI5CoQFiok4GFWA/ePsYCUEsl7EUh1Wh790D/xfMbxmgyPb+il1AVmowCnNCqkkpHm3MmD3QPevEvTdlU1LWTTobb4a3DzSoXAeHKQx9mGCwuPJOBE1k4n4wG2IlM6XmPh7UK34FTvgFS3n2xEJkPki76lOaHjZaPNyJ6eAwqqJJL4aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f8de0F/KSZnmh1QqgOvlV7q2e8mljFQ+JaUWf+a2nA0=;
 b=gAV81YCQmfGNblzT2jSXuz+fs0c1uinGgCfl4mL6+/+oFblYSLXDvDLd8YI4eAq6UaQQholGM5UiymSAgVhgHtG7I1NgN1bjGNrgBmcXNGPHj8Uw1Cp210LKwakSsGUy3U8qSNBi9leKnsHcvJ6NigP8NmrvnD2Woqos8ltwuQ70Q4Z69gHbrn9udia5eFfyyMA9vl2KGO0k5eP6ffvXfSspwZ1E6ejK9Siezo4X5+6qZ34z0mjr6HS5gNwUnXnL6X5TdSLM93w255xfEV3IX6c/bRJD+6mI/uZWSS3DCEnhNc2b1jOnpNrlCSCLWCReQX3g0QEkHA6Hvp3Ahm50Iw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=f8de0F/KSZnmh1QqgOvlV7q2e8mljFQ+JaUWf+a2nA0=;
 b=acYvc3M9qwl9xgaXSx9/jSyyg4hq7PIvuCFJW508u1MAxLlUosm3Uqc4BYLVPd3et7jxThYrrN9dNVvsKxOIhcpLopEsmdQji6RabeOLOSbyCqlZxUWjQTMhO3Qpyer8uAL0JEJV8Quz8QkW7RXOZ4546bj3nQJtSWQMX61rbv2w6DY/SMtk1YNpqOi+ReXn3WYZ8UzCpZIMzlzDBZ8qRamF+z2boQms0vG/HLO/yV/6nXQquL1P1dvaRdDp8AK0h7LNnkiQGT1OkxsmZEq4ls3YUNcFRSSha+hWSP6tfqGgzSRDIGT8sbLNshPBCxFHVTVJ/V+RRgQ2lldOE1FJyw==
Received: from BN9P222CA0013.NAMP222.PROD.OUTLOOK.COM (2603:10b6:408:10c::18)
 by SACPR12MB069464.namprd12.prod.outlook.com (2603:10b6:806:541::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Tue, 29 Dec
 2026 13:58:32 +0000
Received: from BN5PEPF0004698D.namprd02.prod.outlook.com
 (2603:10b6:408:10c:cafe::50) by BN9P222CA0013.outlook.office365.com
 (2603:10b6:408:10c::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend Transport; Tue, 29
 Dec 2026 13:58:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN5PEPF0004698D.mail.protection.outlook.com (10.167.245.42) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 13:58:32 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 05:58:17 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 05:58:02 -0800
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
Subject: [PATCH v9 13/29] gpu: nova-core: gsp: factor out NVKV payload
 conversion
Date: Tue, 29 Dec 2026 19:24:06 +0530
Message-ID: <1278ca94bdd938d0f85440632f3017e70a259cde.1798550026.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN5PEPF0004698D:EE_|SACPR12MB069464:EE_
X-MS-Office365-Filtering-Correlation-Id: 6600de77-6501-45ea-1b3f-08df65b3d324
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|7416014|376014|82310400026|261223233116899003|18002099003|22082099003|10067099003|261022075727099003|261022105027099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: beucx+6EJIbKJVLGlmnWSNPGsIg2W4SwI1p5cKepPsTW1v9Mq7dgGScT3VWC5j2hluRTwoip1xRfeQcM8aZ8fdRw5BZouBj4CUtqf3Y3XoHEHELDzfGd/hlXRaOeTD44jW5D2lGyB8wZlW54YBApE78Oh7dR4aOTtEmXFOosap+nL8ioiVPu6SHuGYA1Qt4Utl5rtOxcdO6U9751gm2Yer8NjtWHj+rtO19MtRLwlC+6bZvEUX4G7dXU++aiDvTBcwYGz16eaFMoNf1+Fi73BndJenhNmtIWuWq8Jl1Oqh2JUZnYdCZeqosK8ukq0KmNDXyWpsITSESAxfiM3qLvURyQvqad3E22YrRXMq6vWNTBf9NDq4qQNhsaGuTR8Q0lA+3mMdFsn+V9IWP/95cqzkZ/9lAigZQ/+WRjfkDd72eTJQ+B1ehD0I4SKZj4FnfDjFrtzJRW+mVJiAotP7LppbF15DTlsIv3WxFLtY6IJQ3s/bBqJULymwMEamUoSTjsUynfyInXbzh52cGtg/0ehCU5FbcUp2xLIWs5DZwJrgLMQRUrLVxDI/gGLoGGLnJcto+6ZRzOqftm1QuQLAqIsn6Qmb+A0FZn9LhxUbmUSYBZXo0qpG66HgDXwwP3+xzGdJT9B21nhRs8V7rMl4owv5WBRrJMSICM4akLfPLjbCfoxwx+/jaOndl6y68AgNQwQcMSEbdeG5r7uTLorPh3Fg==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(7416014)(376014)(82310400026)(261223233116899003)(18002099003)(22082099003)(10067099003)(261022075727099003)(261022105027099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Iy7KHbDL4tVzDfA83zLb6xhipeI3NOhj2YdtsybKkBBpVuoWv+JwlvhN84U56eV8rdr+IGNygwbX16el5TykVaqWTW/nflbB0WSJ5xPnAp/fIQC+GJmvQ8w3Nga9KmTde6RygMktpPwgAlmx/4YT+y2vrzZpexgjLc0Ia+Lno/2RC4/E+nBP+Vsxk3tsS9XQs9BdquB4/fM/4Q807P0wK+Cim1x+CMbusqOYaMDuKEZbEhJeqi7yic1qtBcsde8NspU0npufnLqRS9RTR5M0HX0ehpaL9MNQ7sF8sXNvJy6F+B6D/U16KHIebZ14zTTbD4hWp4H6TDjCaML5t0V7yCPU1hbuoq4SPCxhMjfQWIZscsrl1ILrFlFJJ4B1h3Riu/Zokz7prtRvU+Gf4Cu3gVgNRBZvlKf31AdqJgylxgTiJll8Aa4qr6unW1hVjoLl
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 13:58:32.4416 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6600de77-6501-45ea-1b3f-08df65b3d324
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BN5PEPF0004698D.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SACPR12MB069464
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

Use nvkv_words() to copy GSP_INIT replies into a word buffer,
preserving the payload bytes for the decoder. Make the NVKV module
crate-visible so vGPU property queries can reuse the helper.

Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/gsp.rs              |  2 +-
 drivers/gpu/nova-core/gsp/commands/gmc.rs |  3 ++-
 drivers/gpu/nova-core/gsp/nvkv.rs         | 15 ++++++++++++++-
 3 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp.rs b/drivers/gpu/nova-core/gsp.rs
index 81126b2519bb..33adadf04b22 100644
--- a/drivers/gpu/nova-core/gsp.rs
+++ b/drivers/gpu/nova-core/gsp.rs
@@ -23,7 +23,7 @@
 mod fw;
 mod load_exec;
 mod logbuffer;
-mod nvkv;
+pub(crate) mod nvkv;
 mod regs;
 
 use logbuffer::LogBuffers;
diff --git a/drivers/gpu/nova-core/gsp/commands/gmc.rs b/drivers/gpu/nova-core/gsp/commands/gmc.rs
index 472a9a385ee6..9835e2e32bc7 100644
--- a/drivers/gpu/nova-core/gsp/commands/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/commands/gmc.rs
@@ -34,6 +34,7 @@
         GmcCommandId, //
     },
     nvkv::{
+        nvkv_words,
         Decoder,
         Encodable,
         Encoder,
@@ -136,7 +137,7 @@ impl MessageFromGsp for GspStaticInfo {
     ///   count or indexed entries exceed the supported table capacity.
     /// - `ENOMEM` if the words, decoded regions, or FIFO engine IDs cannot be allocated.
     fn read(payload: &mut MessagePayload<'_>) -> Result<Self> {
-        let words = payload.flush_into_kvvec::<u64>(GFP_KERNEL)?;
+        let words = nvkv_words(payload)?;
 
         let decoder = Decoder::new(&words, UnknownKeyPolicy::Ignore);
         let mut schema = KBox::init(GspInitResponseSchema::init(), GFP_KERNEL)?;
diff --git a/drivers/gpu/nova-core/gsp/nvkv.rs b/drivers/gpu/nova-core/gsp/nvkv.rs
index 5338ab323673..a2cafdecad9d 100644
--- a/drivers/gpu/nova-core/gsp/nvkv.rs
+++ b/drivers/gpu/nova-core/gsp/nvkv.rs
@@ -20,11 +20,24 @@
 use kernel::{
     alloc::ArrayVec,
     bitfield,
-    num::Bounded, //
+    num::Bounded,
+    prelude::*, //
 };
 
 use crate::bounded_enum;
 
+use super::cmdq::gmc::MessagePayload;
+
+/// Copies the remaining GSP payload into an NVKV word buffer.
+///
+/// # Errors
+///
+/// - `EINVAL` if the payload ends with a partial word.
+/// - `ENOMEM` if the word vector cannot be allocated.
+pub(crate) fn nvkv_words(payload: &mut MessagePayload<'_>) -> Result<KVVec<u64>> {
+    payload.flush_into_kvvec::<u64>(GFP_KERNEL)
+}
+
 mod encode;
 pub(crate) use encode::*;
 
