Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3237E606A330
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:06:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KVvFVWCd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 91F0F10F56D;
	Mon,  7 Dec 2026 18:06:51 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010050.outbound.protection.outlook.com [52.101.46.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3BA2D10F56D
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:06:44 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c9HVv9lpuxAotk1B6DmzP6Y+Y5VvdTUQjrLgTD2vNDUVrvNhxInJuXaQUS7ag4u8c/S0yeUMlf+mH+SWlMiNe3ZmErobEVTgAxSLvq6PELwKfZw9jFGJDt4tdSPqSVS8nMtwNse7C1ouXKtw4TtY53s0cRLkEs/9XkU9++6bJujis0lWCezoojAzJOFMo4FaJyZ1cKXecVOLtxcybmjQ6D7qKb5FVxhLefzEBjW48m4Y+Rr+nv71puhQPY3qNPm3SkGDpdCJA7hZ3BeX1S2TKfG5W9PvaWFxZTbtUyGwNt4JUCUq+TxzqX4pMcfckHDQlIibHjT7LA8HJqXFRRKhnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VXRLM/P2mGiuY6CoCRLDS7v+sPQ64ycMZREnoRMzTZQ=;
 b=Sewc3P38zbK0OBmPLjgZBXIkwB5OuatWqSZd7/yK1xH01jNxMncII/+H/zU2OtxEHVqyFL3ziIjgZWGHbpxbNIyAW7gzyM53miRWr7u0ks3d8x5MM+N+0v3E3xUfRe8KxTat/t7ToXYFzUFmbHqZvMxBPhUixZlXElqPoNUqwTkMFQ5VGh1QheNULfaRFpSOrbO3oZtAyAaLqe371LduQusxJssK7jo/JNWa8R8n7/F605QR3sZsM+vRlc5yqJgHMq9npezfd2XIoKKDh1PSD+4Mb8pJEwikrTXLmfhFKdrGDfzzcBwm+nYHkYk0nS4tQt0bGKsqLv1jmy9zl6y/Pw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VXRLM/P2mGiuY6CoCRLDS7v+sPQ64ycMZREnoRMzTZQ=;
 b=KVvFVWCdhMqlqHSocd0Ts7aNEFgrZj0yZBUjmkt48LCqREwwU/xGEvTuZJFIUhTD4k5GVu4z/Kyy+YnpUJN/+cvECFUyyn/IsmmKt4GkgK+7zvwdIBX/o7FbgGDJiGKlnT7IMQM3NcVO2x+T1ScgbEfMVnaWKNnexGuPxa8Z3Jf0LB5w3MLtZWKXkZLW+W04aHwTe/kPKCQenOFY2nV6QPte5AmYeQsGmmqyFGcU0H1IbhJ25DXAeQlvJAR9/i1NS8mLyrl+6vgot8oqdfcRu++jw5FNsQ84EAuxqJIUEnMonAVVpMjFdhQgBbM49C0mKXbd0s6mfmsxrofFg9xm4A==
Received: from CH2PR12CA0021.namprd12.prod.outlook.com (2603:10b6:610:57::31)
 by SN7PR12MB7179.namprd12.prod.outlook.com (2603:10b6:806:2a7::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:06:39 +0000
Received: from DS4PEPF000001C0.namprd21.prod.outlook.com
 (2603:10b6:610:57:cafe::5d) by CH2PR12CA0021.outlook.office365.com
 (2603:10b6:610:57::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.8 via Frontend Transport; Mon, 7
 Dec 2026 18:06:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 DS4PEPF000001C0.mail.protection.outlook.com (10.167.23.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Mon, 7 Dec 2026 18:06:39 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:06:10 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:05:57 -0800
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
Subject: [PATCH v7 19/34] gpu: nova-core: gsp: factor out NVKV payload
 conversion
Date: Mon, 7 Dec 2026 23:30:58 +0530
Message-ID: <6b06563ca0ad147daa5e47bc6eb5c7a6336aae04.1796642647.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: DS4PEPF000001C0:EE_|SN7PR12MB7179:EE_
X-MS-Office365-Filtering-Correlation-Id: aa1d0999-589a-46af-ac0a-08df548cd75d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|82310400026|36860700016|1800799024|23010399003|11063799006|6133799003|261009223027099003|3023799007|22082099003|18002099003|56012099006|261102123227099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: oZzTlSp38p0Bmr6LSuxTyPxjizSIo/IqVOkJZEgiFd1vWZq6wLwshjNG7Tp6XEsS6qF/jQhKjye6HwoBGSYqUW+9Uz8uLPPSwz0HiTyZzy+i6vaij55GCvnVLbekj3vUxiZd6TN3izllXUGs1wdcO8o31IUxFYBKrI7sebF6Uf9jpY+iGN/1IPvOcJfkkt3iBdjyGOBX8ff/Jz09TXQbfkXCnBiJxZqiRsGb9jVEQwbBWXb3MmvRsyGd4MbVvCglcg26h3J6sgTeNqj8/kO2LdOISYVDJOAf3Y0sNuiaBjRnLQuAddimNhUzWSBUa3CyYbyqfHefeE0k1QWzNpXM+nXz4u3vER5hyS5MZRqk9t6ci48E7h2/f2xpXsSyY1p/RZjX6u7FgCafapYbXWPwv8fSpYzzKPi34iMbD3YkspS7wvJaixrNDtVF3fnT8zFUy0xO1H2Csy2zi+YssE5GvxPxZVKY4s8yl12aj6fN4ywBTTg3nSuWuD/TQeGWUFeQOmZx5D42JEPcdUwJJLxM4d46QlaSl0Mzq/z7ioew18paUG2UgEp6Tm9gF5tEz6JlVdtwM4DL3nr61JAsqU+wB+tVMT+xpYB49CH2P7dLXmZ3GY/Ac4n28Yb03JLPOGwTCcwkhe3x8lUo9mv9gPLnrvlkZYV+1VhuVRgZltVG3HFP4wS9VW3wGBC0HWVhw4nGzedSFn42RJn1hdPhWgfiTw==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(3023799007)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: WKWUqY3cVMl70Ch2dAfvYGLo7mMScHbmqyJpIdiW0LBKeNVC2v9QKzYq0KxnfnLRPfcLtblZ+qwNmRsmgYxXAC75aX9p87FRVC9UBnqDvQPykN+5SwlSIEVkjSyV/q86xngl2dV4jVWMI+IV5gVNZzGkGYs7MM9v7+Xv60Bx1i1r7/Pe3vHsMvxa2Dfj74ZXK8c3I+dX1fDtOKIIx/62B4uosnnXRE3GxTVWMPNk32NJkdqaHnA/WAWYkxky6+KAOb6zY0hZ9JBF85fR5yIs52zzgl8s17/h+bCwfYjcs8U6xJKpvEIEO68cgbCDb9N1gM+OQRJXobhEpbAfl2Jhb+I9yk/DKLqlOojtMHTQ9KsQ9Gn3EmZTLfP8TzhzeHNV5T1RzSvWbQ64wUiYCAE8V12aCG2uaSAqL8uVNhmSOgvg5zsxUpsVxhnM1oLGsMK9
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:06:39.4310 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: aa1d0999-589a-46af-ac0a-08df548cd75d
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: DS4PEPF000001C0.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7179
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
index 6174e9bd1f06..01d83bb66da1 100644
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
 
