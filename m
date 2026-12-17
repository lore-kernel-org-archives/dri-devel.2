Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56DE9606A68C
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hAGaV249
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 89FE2113334;
	Thu, 17 Dec 2026 18:50:04 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011057.outbound.protection.outlook.com [52.101.57.57])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 115EB11332E
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:49:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HHSamq6zbOKxASiuLkjzCvxdiPSLZyIl11WOgwOaLh3FPlh4CpsYdCJQlQlebc7GQ0UlG2mCcz7AzvJox4eu2DE+xEzEjV9Mxwo9NXiQSygijwNeyCVyqouVQXBOgdjoQROCKwh0qPxml2cNLZBazJnDB4oBjbObuV03XdTTvkf1eK+dN9mjhcvwf6eHxYCS5L0g3LiHLvk4Vk+KfXVV8xnFuFOF9UCJ1oKOYf7dBznx3Hxe66WbNTBZ5n5INSf43LGYstwtdfl9tv+jtkbZAqhbSsmbHaz32DkEee8Q3qeHs3y/S/QECQ2PvnNjrhxr0141iQ4IXBH+g50xDX09vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o3AQ6+iratiMiU/Ayqo26WIwZnqTIV6Z5Nl2CZI5+rQ=;
 b=OJpa9MM66aL8MYCIMrqFFqPOT71JFT3sBlr3eJMI0/Gz2MpI8lU+SAzKwdt04EjAgB1P+yIIfJfblNVbxwSC6B+CIUsuuUeh9xwygKhY5L+sb/QB4+UOTxPtnrZltUpzQuJqmPL94T/pXGGh3BWd8Lc7mnZQ5nwOwwT8wuhEOU6cNmCL8NQaZ+ZXzSL89Rap5uHdkHq4wJsclS0V8G60GGsz26+ZbathNd9AHDVhjbMjgYLwMjQnF5nWBbsMaCj9S2zzBD4pRDwA6GXkQhKU8YS0rRbV0eC0gj31eS44lv1NsqzX8W18pLGWYGNwNTwwa0UeoR8MCko7uB43YaWhjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o3AQ6+iratiMiU/Ayqo26WIwZnqTIV6Z5Nl2CZI5+rQ=;
 b=hAGaV24949PBkn15+tNa9YdrtkwhdfgUO9PyDF67ushq0cwtpNKB8t50nGAfdmnkZtLnaDZoIH4ptiGya0N/lQcuAKGZlCXXOYiqmpRr1TyrIRjOyGD5xKWepnZi1jzIu4XfODTzoaOcbdaFFam0bCgu/0Ic9+r/L5SLpbaZ/BtGKnqsapMiokJGR7cSrSYM90ektjd6bIWDuekOg+phMD0kJsw81Mo129xQ8vCvCBdZBLhHZXgnuFUB4jE56aR5qiJUMVvaOjohoe0zadBhKehfN7ceSLOCC9HdgyO8ruV2QlBdtAKr9+/nUh6PKLwGgI4aO4Wl9svrn2secoOKwA==
Received: from MW4P220CA0004.NAMP220.PROD.OUTLOOK.COM (2603:10b6:303:115::9)
 by IA5PR12MB999275.namprd12.prod.outlook.com (2603:10b6:208:602::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 18:49:44 +0000
Received: from SJ1PEPF000037BA.namprd05.prod.outlook.com
 (2603:10b6:303:115:cafe::24) by MW4P220CA0004.outlook.office365.com
 (2603:10b6:303:115::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 18:49:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 SJ1PEPF000037BA.mail.protection.outlook.com (10.167.244.199) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 18:49:42 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 10:49:27 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 10:49:12 -0800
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
Subject: [PATCH v8 16/32] gpu: nova-core: gsp: factor out NVKV payload
 conversion
Date: Fri, 18 Dec 2026 00:14:24 +0530
Message-ID: <5a1b5b94e32f961cfae6be15ca010704e0a372a4.1797530386.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037BA:EE_|IA5PR12MB999275:EE_
X-MS-Office365-Filtering-Correlation-Id: 1ddc82a3-e5cb-4e7d-fc32-08df5c6e8335
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|376014|7416014|1800799024|82310400026|18002099003|22082099003|10067099003|261009223027099003|261102123227099003|261022075727099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: 8n7Z4VLEd6xS31CC4bsySiI8t8BiM3PKxwEd/joNcEDpY9EAvBNfO6Qe5Qqaz1BeqjQOokrMAgJwLvDSn8iSofcuq26exKC2GFTSpkBi+hbzbqlg2jfSidN1CqBKSMXrvSSKJJ/Ye2JcybhqkM9VWGJFWXGBbpKy+QyCx4N2CpDJRk4vMSmOkrRno5brXbCldjLNuJfUXV2CxFI1YcippUyraWvilmh2l0jOk5nLXxp4DqfB8CxGzwB2qpZcrC5l1O96bdZ5OY71rcqjDjdAxZk4Rvbois7DtGfZxACP18v3B4KVjFzKLLeEGDw03nUQv2Guha4tC1uqWGeBppQs8DtZyUT9RPo+rFv8d06hKGtWw1GjrWLcDHb0CwCBA71WwI2T9aHFEL1iGy1uMCVvp6dLG9mEcQdqh1VXV563NlHfB77uS2Sc25Em+JxGdzRu34bdETCUW3BHfxYI5U6H9tub43BlDgutAYQl3cqXClpM/MhPoERD+LXkDe7sfFtnCOsOdanl8v4FIRdBzfpUtA/zZdcKg3XCwCXd8g7I9XJEvMaZuUrtKkfgIBroDVAaiTnmypRgaZrRjBuI689Fm2vYKqfmsB+AQdiXFHojn9FWASChI4hJgbZwGdje1Bw6iuU1vF1/tD2mZcqe8ToOwYcETEBIjMKJDSJZZivzLHqPACK2WvLTIY3sXjUqUC6FIMxFlQKe16Bwb5AbE1z2oQ==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(376014)(7416014)(1800799024)(82310400026)(18002099003)(22082099003)(10067099003)(261009223027099003)(261102123227099003)(261022075727099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Cb7zB8IwRKwMBZDzZyl4wZt1PqSf/gnWkN5BzBxp1OTO78vGplTKnUArYp7cUPKynstg5Z2ToaMeDMkQtakuS85eVS+uLWNytab5v5XUJ3AB48SgBq0A3TzlkWvwJFdgn1CmEIk1KKdX9l+PxwaZjEDHOH9DJSHV6kDj714QkAlq+L1t3Sg2VBP1dM8niAeS6lxaQEQJOwdrHj91H/unF+u3ebnIV5ZV6K6tJjRvV6dAwD3UMVwhn4dDHPf4lk7Ysb0KqKGRMDApe3BH/14u/UO9gADbdRh84q2D7zDU+SfaFQ3rwOn+eOvdnqg7VFrEN253yQeC/LbxxvSKRRA7de6Tyd0GzQIFgh6lAc2WhQ69ubNGjVv/pT8J04NIvQz3cdgbdZzEBJKW8R83cl9yB+uPfxrSp+1LuloX39BuH/TZDXfunmjfjWX0sRK0AX44
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:49:42.7150 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1ddc82a3-e5cb-4e7d-fc32-08df5c6e8335
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037BA.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA5PR12MB999275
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

Use nvkv_words() to decode GSP_INIT replies and convert the
little-endian words in place. Make the NVKV module crate-visible
so vGPU property queries can reuse the helper.

Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/gsp.rs              |  2 +-
 drivers/gpu/nova-core/gsp/commands/gmc.rs |  3 ++-
 drivers/gpu/nova-core/gsp/nvkv.rs         | 20 +++++++++++++++++++-
 3 files changed, 22 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp.rs b/drivers/gpu/nova-core/gsp.rs
index 038316fa58a8..94a47f09932b 100644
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
index 927e81b6e624..d713906e01b3 100644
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
@@ -137,7 +138,7 @@ impl MessageFromGsp for GspStaticInfo {
     ///   count or indexed entries exceed the supported table capacity.
     /// - `ENOMEM` if the words, decoded regions, or FIFO engine IDs cannot be allocated.
     fn read(payload: &mut MessagePayload<'_>) -> Result<Self> {
-        let words = payload.flush_into_kvvec::<u64>(GFP_KERNEL)?;
+        let words = nvkv_words(payload)?;
 
         let decoder = Decoder::new(&words, UnknownKeyPolicy::Ignore);
         let mut schema = KBox::init(GspInitResponseSchema::init(), GFP_KERNEL)?;
diff --git a/drivers/gpu/nova-core/gsp/nvkv.rs b/drivers/gpu/nova-core/gsp/nvkv.rs
index 5338ab323673..64d525b74dd0 100644
--- a/drivers/gpu/nova-core/gsp/nvkv.rs
+++ b/drivers/gpu/nova-core/gsp/nvkv.rs
@@ -20,11 +20,29 @@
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
+/// Reads the remaining GSP payload as little-endian NVKV words.
+///
+/// # Errors
+///
+/// - `EINVAL` if the payload ends with a partial word.
+/// - `ENOMEM` if the word vector cannot be allocated.
+pub(crate) fn nvkv_words(payload: &mut MessagePayload<'_>) -> Result<KVVec<u64>> {
+    let mut words = payload.flush_into_kvvec::<u64>(GFP_KERNEL)?;
+    for word in &mut words {
+        *word = u64::from_le(*word);
+    }
+
+    Ok(words)
+}
+
 mod encode;
 pub(crate) use encode::*;
 
