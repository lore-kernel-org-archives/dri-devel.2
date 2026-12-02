Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA7A606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mrywWhG7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 564D510FF33;
	Wed,  2 Dec 2026 08:37:12 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010067.outbound.protection.outlook.com [52.101.46.67])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 315D910E00C
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 08:37:06 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qaLe2BlxplO3UOUw90I70m0rzKO/RYfPzjC7VfNfQD8Nkckdp7ggnNEM8Qep4riWhLHsv25oQvhE31LsRsRT3PlasaZxcsw4NppSHC7nOWYha6Fy6ZhypgOw5h+5tv4kEVqEJTDhe2532yI+axJ+VJcNr0Yo1ZeJhVpMHuKyrIdCnS+P/4E68i+LoNzREh+IEatibPITH6z3M2K/0TEnjhKULcNk6jSEMUX6u3LzuzTS/Sv9RalkmkvvGd3zFM747q4NqeCGcdYNd9JbLT4bF+MbPJG8XfVnYoJGzAjTJqPlcQEKaP9ymqBd+H6y7GpCE4dl7DCOEbTJp9EYsu6VEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UARuc6cxj8Fcy+CEH9sb2zMqVBonSTtTFYZcZX3Rs2c=;
 b=NY3RZVZ/6Trf6xS5XUY1NQCeMKCmCR22PY7Ns5WN/YOTfhZs+qYmIgLPr0nnnB8M6FBy0teUA+j2A9UaeQ1I7sWEULt2lW5fOUXBdcXWD8Am/FXaDrwml5epnwepra/5CDTeriHl4zoL+zKibKwwB5WWb2nFPt2hR7fpD3Di7ExuNquZSpd+cYAIJeQVRcr/cW8R/IEv+SnUwFXb/MNqDLVaqNIm/pdvptU2MGgvbcUjTbWr3LPGbH2q9xh+HlB6GsYHnmH3m1v0s4569LoEZdoiH9HHIklmv+odK3EBYpnmmJkNysBcGOmCmJxmHtDu4orraeqOcmgfZC42UhgByA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UARuc6cxj8Fcy+CEH9sb2zMqVBonSTtTFYZcZX3Rs2c=;
 b=mrywWhG7nMKPnIVzF71RuLqm9GH8W3IQAWB4vuBkQ+1M9ZDHBY9PJW92Z/LanFefG+JMwvfgtIew8cg24+Jea7kCVpqhkgZdqV1WPolHChN7wsOb9W8j/I2qWbAiqA3Ib/d8+/8sUbywDggxbUhFQC8Bx+z+jbSbhMorHHVfx+5x2TFiWwhucVDYlcEBNhbn6CdFbr5GmEeiu8LpI8xL+Z1jlH61fenARpGcVMMFXb3SlldFW3rE1aHzbTIAH+2Tl3pgeUzgEhhd1HH2EjEqTqTcu0n1ZvIKrizTXB0M/HdQkHYBKvpCBXJ0EX09BYYVXlCVYyWqmijGATcTkd5xhA==
Received: from BN3PR12CA0017.namprd12.prod.outlook.com (2603:10b6:408:2af::25)
 by CC6PR12MB386350.namprd12.prod.outlook.com (2603:10b6:170:207::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 08:36:57 +0000
Received: from LV8PEPF0000005D.namprd02.prod.outlook.com
 (2603:10b6:408:2af:cafe::a3) by BN3PR12CA0017.outlook.office365.com
 (2603:10b6:408:2af::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 08:36:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 LV8PEPF0000005D.mail.protection.outlook.com (10.167.245.134) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 08:36:57 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 00:36:42 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 00:36:28 -0800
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
Subject: [PATCH v6 19/34] gpu: nova-core: gsp: factor out NVKV payload
 conversion
Date: Wed, 2 Dec 2026 13:58:43 +0530
Message-ID: <66e1c40112e0e318555a785eb930f195e3f85039.1796191007.git.alkumar@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796191007.git.alkumar@nvidia.com>
References: <cover.1796191007.git.alkumar@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005D:EE_|CC6PR12MB386350:EE_
X-MS-Office365-Filtering-Correlation-Id: b69d4d3c-8ac5-4381-5708-08df504f6d14
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|7416014|11063799006|18002099003|6133799003|261009223027099003|3023799007|22082099003|56012099006|10067099003|261102123227099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: JUvnZxDXsEhWu87ZlTTeJ/ZF808EGOtFgnE5Wjc3uyaRunnB/LBKHf4eT1J/leBZVhWd4iX7QkL+IxrgaujUeb2TZrukiOJJw4UZG9psGuaYnQKRwLhoWYAxOi0fMwqbb105nUflwSQSmdQz7PNnhHR0H2viYfZituOCzqFPICRstztJQL4+ySfgRMHCQRJ80RNAK7IIM9g0EXUVv+cy8g79XOehu7Ob1txT4dQoIlqYrLGpkhhb5KvpNh37CMreOMMMx3RGWDX5g/f7mq5JtD9hTkshvqK6mXK2FeCEs1ZU+VmuA+jhNRuGj3SrJngJrJcy/2KghC5BNSClvjLpNQnKXTHX5Usc86oqUFy8pTsHX2EdAiTP6lU8Es1vw6TYwtq+jepWDeZ1n9CSGKiuf+C5x/oTc6eyK7dutEPmFH9Yipd/GjyUsZnG0wF33p9QzW5pSB81TzE5KrFpSZm8EVmdFpAyC8HT4gRlBAE4NpJCEyt5k5Fhvyz0PNicrCms9o/WL9nzmrBUWm6UwfMHY70UGWBeY7phnQPuVA8cNJFrZzlmnMJ36Xz1DxEjzOyPoTesBqEsfx0hT9bJH3BcYwEGi+K/yB4nvr/HSgHhAWbvkny1oxgzzCojYq+lyPzHJdFPXKajG6POiRCmk6DE3AlfAX5Leh9W/buiunV14yJtf+ZflQ7JJwlT3a8z05n4u4M/+s1Y3QP6lgxGY1gU0A==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(7416014)(11063799006)(18002099003)(6133799003)(261009223027099003)(3023799007)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 8lJVHWHOaaSsg4griG1bU4k2yycmo7/JmtUCeQMnTQucj0uLmUycxib39yk9Adz9KEdHSojVeQDjMoxZnf2Q/RJeBoOhux7sudRm4RTpRk3UE0GR4uZ9MyAxiZGFNwPq/dtqVGwdC3Q7NlrXcwtU9q51YOlXMdnBjKFiEPUhRdrMRC1WtLJyFF1S/DcND4td+VxNeKSIFK69pri0mMO3ULSesZxM7Zs/Z1+gMBQ3d5mVsWmx8DGXG6fQGRCpnNX1tv37z/cK5DaZyIDy0V+cHqU5AfiDN8lXUwp9Tg+eEMG80Mg52YVujGAzwAGTr7g07bjKnTnXDYKmmQ0hHZMlOiplfzRKu3sk0wz+OeNeqVWUBOMKAenJbNFeauKynfzoXH/Y6rwkPjuoZUZ685M2dMU9g/L+wZdj0IJlt3k3nD1iFuMgciaadjS+cdBFdTG2
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:36:57.1211 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b69d4d3c-8ac5-4381-5708-08df504f6d14
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF0000005D.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CC6PR12MB386350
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zhi Wang <zhiw@nvidia.com>

Both GSP initialization and vGPU property queries decode their replies as
NVKV streams.

Move the byte-to-word conversion helper into the NVKV module and make
that module accessible to the vGPU firmware interface.

No functional change is intended.

Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/gsp.rs              |  2 +-
 drivers/gpu/nova-core/gsp/commands/gmc.rs | 12 ++-------
 drivers/gpu/nova-core/gsp/nvkv.rs         | 31 ++++++++++++++++++++++-
 3 files changed, 33 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp.rs b/drivers/gpu/nova-core/gsp.rs
index 687f455a17fa..84a76c1c39cd 100644
--- a/drivers/gpu/nova-core/gsp.rs
+++ b/drivers/gpu/nova-core/gsp.rs
@@ -22,7 +22,7 @@
 mod fw;
 mod load_exec;
 mod logbuffer;
-mod nvkv;
+pub(crate) mod nvkv;
 mod regs;
 
 use logbuffer::LogBuffers;
diff --git a/drivers/gpu/nova-core/gsp/commands/gmc.rs b/drivers/gpu/nova-core/gsp/commands/gmc.rs
index e1d47e86c82e..81abeb3264ce 100644
--- a/drivers/gpu/nova-core/gsp/commands/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/commands/gmc.rs
@@ -31,6 +31,7 @@
         GmcCommandId,
     },
     nvkv::{
+        nvkv_words,
         Decoder,
         Encodable,
         Encoder,
@@ -146,16 +147,7 @@ impl MessageFromGsp for GspStaticInfo {
     fn read(payload: &mut MessagePayload<'_>) -> Result<Self> {
         let bytes = payload.flush_into_kvec(GFP_KERNEL)?;
 
-        let chunks = bytes.chunks_exact(size_of::<u64>());
-        if !chunks.remainder().is_empty() {
-            return Err(EINVAL);
-        }
-        let mut words = KVVec::with_capacity(chunks.len(), GFP_KERNEL)?;
-        for chunk in chunks {
-            // `chunks_exact` yields slices of exactly `size_of::<u64>()` bytes.
-            let word = chunk.try_into().map_err(|_| EINVAL)?;
-            words.push(u64::from_le_bytes(word), GFP_KERNEL)?;
-        }
+        let words = nvkv_words(&bytes, &[])?;
 
         let decoder = Decoder::new(&words, UnknownKeyPolicy::Ignore);
         let mut schema = KBox::init(GspInitResponseSchema::init(), GFP_KERNEL)?;
diff --git a/drivers/gpu/nova-core/gsp/nvkv.rs b/drivers/gpu/nova-core/gsp/nvkv.rs
index f81a9e60d89c..5887a61af02a 100644
--- a/drivers/gpu/nova-core/gsp/nvkv.rs
+++ b/drivers/gpu/nova-core/gsp/nvkv.rs
@@ -20,11 +20,40 @@
 use kernel::{
     alloc::ArrayVec,
     bitfield,
-    num::Bounded, //
+    num::Bounded,
+    prelude::*, //
 };
 
 use crate::bounded_enum;
 
+use crate::sbuffer::SBufferIter;
+
+/// Joins the two halves of a wrapped payload into the `u64` words an NVKV stream is made of.
+///
+/// # Errors
+///
+/// - `EINVAL` if the combined length is not a whole number of words.
+/// - `ENOMEM` if the buffer cannot be allocated.
+pub(crate) fn nvkv_words(payload_0: &[u8], payload_1: &[u8]) -> Result<KVVec<u64>> {
+    const WORD_SIZE: usize = size_of::<u64>();
+
+    // Each byte slice is at most `isize::MAX` bytes, so their sum fits in `usize`.
+    let len = payload_0.len() + payload_1.len();
+    if len % WORD_SIZE != 0 {
+        return Err(EINVAL);
+    }
+
+    let mut words = KVVec::with_capacity(len / WORD_SIZE, GFP_KERNEL)?;
+    let mut bytes = SBufferIter::new_reader([payload_0, payload_1]);
+    for _ in 0..len / WORD_SIZE {
+        let mut word = [0u8; WORD_SIZE];
+        bytes.read_exact(&mut word)?;
+        words.push(u64::from_le_bytes(word), GFP_KERNEL)?;
+    }
+
+    Ok(words)
+}
+
 mod encode;
 pub(crate) use encode::*;
 
