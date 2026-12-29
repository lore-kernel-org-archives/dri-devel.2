Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07209606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 13:57:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=knrjfBp4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 640B310F5DE;
	Tue, 29 Dec 2026 13:57:45 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011000.outbound.protection.outlook.com [40.107.208.0])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 698A410F5DE
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 13:57:39 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UQ+CDLkRz58xsuCH+1MV9YTyvMhjcU/E/nkQegGT4vP9LTnq5urMJKFllBpciHmroe9IrdRJhsfF8r8xOPHfkq4XlohZ0N7L6gLSGzAdNzdm0fuQ5xN4kM5MdW70Q+UDvDPdqBjvR5/St18w5iVMeog0Y8CgrC+fYeOZLGj9UpeicV9pIqXJiC33pExvfKGN+PVkuvAOkZyVXCUBX4Kdr3ROa12hfiZT2JzjcfaZFH3yxWAxc7Ap/h8/QbAH88V4E6pd8Z5TepVbp4PY324nM034pl1+io/3TSC+oA5cZ3BLsDN4CzEfkhExZ4HbBPkNez5jpdcLugi2j7ZIbNY6rQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hsCaH9ZMhCvpwkaXr3cbWAjx5b0QLWGNpT2lMNN50aA=;
 b=o3p5IoOPOebES6DmjR0xQEAZ9LoPnlh4x5wr91T8YA3A+nmepu5kdsvg27lWU9PlibjGo9ghBaDZPYT9kjfVBzKgF3bVQckinBKOrIft2NP7YcVnvyxpXeLxJTzQlheHnu0lHOVAn4GCLks/I3cc4Ikpzau3zmEhLadD2Y9UyRN8ZeW7ZLY2jolocMy01G7GzLBeMCK6z0MHDAXI0yEllyeTNYA3TwEAkz6W3riu18FWw7Q3xJBcA/sR3SqofH7h3P0AtKCDq637PezFFl7GHsE39PjjJnscGg63eEayqiHnUREWxsSFbvAj52AvBkDYtWwkUZFKf5T1FFXVNJCFdg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hsCaH9ZMhCvpwkaXr3cbWAjx5b0QLWGNpT2lMNN50aA=;
 b=knrjfBp4QmTQRqRASviefgc/Ln7H3HJz5krFKAQLc9eaFb7SVMVt5G2VOYmZLymxxPkt9bXL9S8yHyhPJIlPjHyXiLJ3azmsReIC5DbvgQBmYNBfJHl2BixlhaBiFD/xagiJvPyY8ZMyJSoOvk7r6NE05nAM8sw/PaQpJ5s/qC7NmSkjKXwTe4ktRmegG4fyyTKouutjO1MnSoN12w691yagDUUwsgwf3UzwRzrny3NhF3b5JQ218X65P9oCoYXjc2ttfM/ahYEXoNIChGB4PtILmwCZmPJckYO+FRtRQtI7eI8o8X9SRIPBxIRTjTWW5m/Z5W50200G7jiEGpxvdA==
Received: from CY5P221CA0121.NAMP221.PROD.OUTLOOK.COM (2603:10b6:930:1f::19)
 by DM4PR12MB6325.namprd12.prod.outlook.com (2603:10b6:8:a4::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 13:57:30 +0000
Received: from EA8PEPF00000005.namprd05.prod.outlook.com
 (2603:10b6:930:1f:cafe::2e) by CY5P221CA0121.outlook.office365.com
 (2603:10b6:930:1f::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend Transport; Tue, 29
 Dec 2026 13:57:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 EA8PEPF00000005.mail.protection.outlook.com (10.167.249.228) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 13:57:30 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 05:57:16 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 05:57:00 -0800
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
Subject: [PATCH v9 09/29] gpu: nova-core: gsp: cmdq: gmc: add types for
 variable-length payloads
Date: Tue, 29 Dec 2026 19:24:02 +0530
Message-ID: <185fb99bccd9f20b6cfedd6695bd153bf12d7f32.1798550026.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: EA8PEPF00000005:EE_|DM4PR12MB6325:EE_
X-MS-Office365-Filtering-Correlation-Id: 81960cd9-9be8-4d00-5bf5-08df65b3adff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|7416014|376014|82310400026|36860700016|1800799024|23010399003|56012099006|5023799004|11063799006|261009223027099003|3023799007|18002099003|22082099003|261026140227099003|261026121527099003|261102123227099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: j0Ct32yfJPfLV2rKB9AgYPFlOG2K0sSAbu86rUksOJZ2upPrKFhES6i3CjQo+D2apIKWJNdHdL6Hac+hEOqLpE6xA4Zb7/UY+noOcIRzbUFHvGNVENPVoseRVlANdFr4RoRcw3hU3qAfMj5VGODnvCAtRPFXrglECzmREX28ztC9yL4D/cUnwM99moWfVPO2GgfYRgZmti89X10pqQmk0BZNeTnUTcHzoHd/kF0ZwdzJPy1If5/fvRb7ecyLJzo8JJ8rGYWmK+BS3AIiSagjA10RgvsT1a2pbjcP3TwlHmwKbEPWzl3UDP9SB0qLWL9zU/lx9Hx+ck+YugWLyWCuRHDbu7FcR1VrNy+QAr1k6SYF04rwiveyVlwGY8ahBUS1Mli6U4wYyaIy9Y0FhFa4cxLj5p1VMF3Vnb+JYcb/DnsEUXQrbQth7H6eyRE4smR64WUgATG3E0EF4dg/nVjLS/03v3oh/OLytT5gP23yFMRadGTlaer5RD8EyfylA4ChKlFpHyOyuGH7XpjCSMqVtGLCuaBN4MElt23mcA0NNSPyRUKWE3uxP3ri72WZfhIw7AJkWv6+rOr9xBM8QdPyX121FUKxwJ2E2gcGiG1z+W2WvPYJimXRV5CehVZTZXsG1++2lQNmblWfoubAeAgEojC6o1fx0Lr9ze7jhXJmdwX5dDKG6YTM1iuHUPp5LanLghKq/Nvt9j7ETCl6h1WtEw==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(261223233116899003)(7416014)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(56012099006)(5023799004)(11063799006)(261009223027099003)(3023799007)(18002099003)(22082099003)(261026140227099003)(261026121527099003)(261102123227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: DqSObry07iaQQL08watv0cpaBU9FB/6HYlCl9Ge4KPc8JB6hV2R3oF5Ma9AoHHbHX7DOyE/lOg8V/F4YOu8TeDoSuSuKow6Vv9sLI5lznMyG9pPTShA02OT1lQO+MmoNFKRGng+gCbSWhWsCj6HKio01L2p8Nj2cpgfZjfVcirm6PQRbuEF8YT+DiQkCS+7CLHGqd6bmEbuuruDby/akEmYrXZyYxvRKv1IPN1NjGNVqWgcdhrQUWQzu2TLDes9GR4CereWSObbUUeIOenQyAEvN/kAKhGPx5q84ejrfUJxbYWLZOk4ShMedjKQtxMyUalU3OWpe93kdJC1FjmD7+Ck+QbO4Qb4jyx+bDnLIIpEh4paWygwjwdRPdf4Mp0NC5ZfyrD0SeSbND0Ih/IgoUS+xKD/B3chuCl1/zyA9W4KJDkuGUFdetpM2mZz/xjR/
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 13:57:30.1967 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 81960cd9-9be8-4d00-5bf5-08df65b3adff
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: EA8PEPF00000005.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6325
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

From: Alexandre Courbot <acourbot@nvidia.com>

Both the `CommandToGsp` and `MessageFromGsp` traits support a
variable-length payload, described using a `SBufferIter` of two slices
to represent the fact that the payload might wrap around the message
queue.

The type of this slice is rather convoluted, and does not convey its
purpose, eventually getting in the way of writing clean implementations
of the traits.

Define two type aliases, `CommandPayload` and `MessagePayload` that are
shorter to type and obvious as to their purpose, and use them where
relevant.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/gsp/cmdq/gmc.rs     | 25 +++++----
 drivers/gpu/nova-core/gsp/commands/gmc.rs | 62 +++++++++++------------
 drivers/gpu/nova-core/gsp/load_exec.rs    |  9 ++--
 3 files changed, 48 insertions(+), 48 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
index c0945652a7d7..6689aab31d22 100644
--- a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
@@ -42,6 +42,18 @@
 pub(crate) const GMC_MAX_PAYLOAD_SIZE: usize =
     GSP_MSG_QUEUE_ELEMENT_SIZE_MAX - size_of::<QueueElementHeader>() - size_of::<GmcApiHeader>();
 
+/// Payload of a GMC command.
+///
+/// Since the command queue is circular, the payload may loop onto the start of the queue. Hence it
+/// is presented as a [`SBufferIter`] of potentially two elements.
+pub(crate) type CommandPayload<'a> = SBufferIter<core::array::IntoIter<&'a mut [u8], 2>>;
+
+/// Payload of a GMC message.
+///
+/// Since the message queue is circular, the payload may loop onto the start of the queue. Hence it
+/// is presented as a [`SBufferIter`] of potentially two elements.
+pub(crate) type MessagePayload<'a> = SBufferIter<core::array::IntoIter<&'a [u8], 2>>;
+
 /// Trait implemented by types representing a GMC command to send to the GSP.
 ///
 /// The main purpose of this trait is to provide [`Cmdq`] with the information it needs to send
@@ -99,10 +111,7 @@ fn variable_payload_len(&self) -> usize {
     /// unwritten space will lead to an error.
     ///
     /// Most commands don't have a variable-length payload, so this does nothing by default.
-    fn init_variable_payload(
-        &self,
-        _dst: &mut SBufferIter<core::array::IntoIter<&mut [u8], 2>>,
-    ) -> Result {
+    fn init_variable_payload(&self, _dst: &mut CommandPayload<'_>) -> Result {
         Ok(())
     }
 
@@ -183,18 +192,14 @@ pub(crate) trait MessageFromGsp: Sized {
     type InitError;
 
     /// Method reading the reply from the payload of the message and returning it.
-    fn read(
-        payload: &mut SBufferIter<core::array::IntoIter<&[u8], 2>>,
-    ) -> Result<Self, Self::InitError>;
+    fn read(payload: &mut MessagePayload<'_>) -> Result<Self, Self::InitError>;
 }
 
 /// Reply type for commands that the GSP answers with a status and no payload.
 impl MessageFromGsp for () {
     type InitError = Infallible;
 
-    fn read(
-        _payload: &mut SBufferIter<core::array::IntoIter<&[u8], 2>>,
-    ) -> Result<Self, Self::InitError> {
+    fn read(_payload: &mut MessagePayload<'_>) -> Result<Self, Self::InitError> {
         Ok(())
     }
 }
diff --git a/drivers/gpu/nova-core/gsp/commands/gmc.rs b/drivers/gpu/nova-core/gsp/commands/gmc.rs
index 5b7dca7edaec..472a9a385ee6 100644
--- a/drivers/gpu/nova-core/gsp/commands/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/commands/gmc.rs
@@ -10,38 +10,37 @@
     time::Delta, //
 };
 
-use crate::{
-    gsp::{
-        cmdq::{
-            gmc::{
-                CommandToGsp,
-                MessageFromGsp,
-                GMC_MAX_PAYLOAD_SIZE, //
-            },
-            NoReply, //
+use crate::gsp::{
+    cmdq::{
+        gmc::{
+            CommandPayload,
+            CommandToGsp,
+            MessageFromGsp,
+            MessagePayload,
+            GMC_MAX_PAYLOAD_SIZE, //
         },
+        NoReply, //
+    },
+    commands::{
+        GspStaticInfo,
+        PowerStateLevel, //
+    },
+    fw::{
         commands::{
-            GspStaticInfo,
-            PowerStateLevel, //
-        },
-        fw::{
-            commands::{
-                GspInitRequest,
-                GspInitResponseSchema,
-                GspSuspendFlags, //
-            },
-            GmcCommandId, //
+            GspInitRequest,
+            GspInitResponseSchema,
+            GspSuspendFlags, //
         },
-        nvkv::{
-            Decoder,
-            Encodable,
-            Encoder,
-            Schema,
-            UnknownKeyPolicy, //
-        },
-        GspBootContext, //
+        GmcCommandId, //
+    },
+    nvkv::{
+        Decoder,
+        Encodable,
+        Encoder,
+        Schema,
+        UnknownKeyPolicy, //
     },
-    sbuffer::SBufferIter, //
+    GspBootContext, //
 };
 
 /// The `GSP_INIT` command, used to pass system information and registry keys to GSP-RM.
@@ -93,10 +92,7 @@ fn variable_payload_len(&self) -> usize {
         self.payload_bytes().len()
     }
 
-    fn init_variable_payload(
-        &self,
-        dst: &mut SBufferIter<core::array::IntoIter<&mut [u8], 2>>,
-    ) -> Result {
+    fn init_variable_payload(&self, dst: &mut CommandPayload<'_>) -> Result {
         dst.write_all(self.payload_bytes())
     }
 }
@@ -139,7 +135,7 @@ impl MessageFromGsp for GspStaticInfo {
     ///   or omits a required key, if GSP-RM reported no framebuffer region, or if the FIFO engine
     ///   count or indexed entries exceed the supported table capacity.
     /// - `ENOMEM` if the words, decoded regions, or FIFO engine IDs cannot be allocated.
-    fn read(payload: &mut SBufferIter<core::array::IntoIter<&[u8], 2>>) -> Result<Self> {
+    fn read(payload: &mut MessagePayload<'_>) -> Result<Self> {
         let words = payload.flush_into_kvvec::<u64>(GFP_KERNEL)?;
 
         let decoder = Decoder::new(&words, UnknownKeyPolicy::Ignore);
diff --git a/drivers/gpu/nova-core/gsp/load_exec.rs b/drivers/gpu/nova-core/gsp/load_exec.rs
index 1ac6b415e35a..5974ad328a51 100644
--- a/drivers/gpu/nova-core/gsp/load_exec.rs
+++ b/drivers/gpu/nova-core/gsp/load_exec.rs
@@ -12,8 +12,6 @@
 //!   memory (DMEM) of a falcon, and the DMA engine that loads a binary into them. The DMA engine
 //!   accesses the framebuffer or system memory through the FBIF (Framebuffer Interface).
 
-use core::array;
-
 use kernel::{
     device,
     dma::DmaAddress,
@@ -42,7 +40,8 @@
     gsp::{
         cmdq::gmc::{
             GmcMessage,
-            MessageFromGsp, //
+            MessageFromGsp,
+            MessagePayload, //
         },
         fw::GmcCommandId,
         GspBootContext, //
@@ -383,7 +382,7 @@ struct HsBinaryParams {
 impl MessageFromGsp for HsBinaryParams {
     type InitError = Error;
 
-    fn read(payload: &mut SBufferIter<array::IntoIter<&[u8], 2>>) -> Result<Self> {
+    fn read(payload: &mut MessagePayload<'_>) -> Result<Self> {
         let mut params = Self::new_zeroed();
 
         payload.read_exact(params.as_mut_bytes())?;
@@ -499,7 +498,7 @@ fn fbif_target(&self) -> Result<FalconFbifTarget> {
 impl MessageFromGsp for GenericBootloaderParams {
     type InitError = Error;
 
-    fn read(payload: &mut SBufferIter<array::IntoIter<&[u8], 2>>) -> Result<Self> {
+    fn read(payload: &mut MessagePayload<'_>) -> Result<Self> {
         let mut params = Self::new_zeroed();
 
         payload.read_exact(params.as_mut_bytes())?;
