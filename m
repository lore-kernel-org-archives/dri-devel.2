Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF8360A2600
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bbsLe6Yq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC0DF10F04F;
	Thu, 17 Dec 2026 18:49:08 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012059.outbound.protection.outlook.com [52.101.53.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6617E10F04F
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:49:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VKU61QlCrx7RTDX8QzEtfVICv9GCm6yjTC9VEGel/VyWlZsHtsuJP/uYEldNEZm9AQKk6a1kL1n+N8aDqdMSVG+m/2gFRzcB3CyGrErtMngeUjFeGa3WW+1wjEifcDTgHka5EM8fc5Mq/y0Y5CuUzj9UixSleqVUr+bd7/CC7YDWsTatFh9UjSf6reDyDj4NLe2Jgd1dsVr6ZB3VIFKo8oB1LhtRdpl5BWQxQKR5BAMDyzMsj+awDscSccXQeSgfgb9BcMvT3m7/OFjv+pLPmEWUiTy3sDkZKz3NGOM7wQFRzHbO/59/tFaGdK9ZRwy4A3K4FJ/0Cr02RyQ+f5DsWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K6bWIxLrAfKBk5YLlAdC0WwhfQI5uuMtcNOkznOWzBM=;
 b=acjSRzfKJGkWF0i1NvbUat0Nu2E9ZYtIk/4LVXtVHKiH+uDBh2+f8JMd8U1hCRqJx+h0OhqkRB2vOCM5redRmRHBaiw0rbUvyKYc+dhPJUo/nnRxm5jwbJ5lN9CDubmkbwjmnPotABzrspfG4YY/M1DKr2unZ/CM9ZTRk+HzNU9jtafImieYAXZf6LmrEw1n9X9OcFCJsryc01VFQnoUIpWEMA18lMLjU72vn1QvhnxEPReQq7ULYnsV7imblydsYLvhRgGg3YxsetzMt+BWIYKjdGb+JYiF7wPkrTf61TeEFKt3pDOGI/CmlhPMas8FSZdN884gYNple2RXsFTseA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K6bWIxLrAfKBk5YLlAdC0WwhfQI5uuMtcNOkznOWzBM=;
 b=bbsLe6YqI2SzbIoOngce7vNGPRlv7h6rXkyuSspEC7hWe4+z2tUA6+P2FFyRFAxUMz3XDariRz95hGXrMNeTPTLCPezk15e43SeRSp3ut+Vj3cJ0DFnS/urBDYzZDNvj18g1qsdYcWKTkZMCHpx0a70fL6meJ57SNrQoJJ+g7d1d+vC9Jw+0PMOAd32tuQKsuM7WEQqDUWvPL6FpKpsP8RkZWWqeUktsy2ypDiwWuLGdRwEHBQrfuPKNOy21Eg87sja5RTxjm/n8m+rfmwF2zyCy8pTf+ufUf7k8NC5gp5IIKYFdzrh3s/19UUkU1Gu2w2rTwtKUYYUE9XKorPABZA==
Received: from BYAPR06CA0023.namprd06.prod.outlook.com (2603:10b6:a03:14b::45)
 by DM3PR12MB9325.namprd12.prod.outlook.com (2603:10b6:0:46::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 18:48:54 +0000
Received: from SJ1PEPF000037B5.namprd05.prod.outlook.com
 (2603:10b6:a03:14b:cafe::e) by BYAPR06CA0023.outlook.office365.com
 (2603:10b6:a03:14b::45) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Thu, 17
 Dec 2026 18:48:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 SJ1PEPF000037B5.mail.protection.outlook.com (10.167.244.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 18:48:51 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 10:48:28 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 10:48:13 -0800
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
Subject: [PATCH v8 12/32] gpu: nova-core: gsp: cmdq: gmc: add types for
 variable-length payloads
Date: Fri, 18 Dec 2026 00:14:20 +0530
Message-ID: <27b291c58ba4945d476f277e390989ed08e7f107.1797530386.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B5:EE_|DM3PR12MB9325:EE_
X-MS-Office365-Filtering-Correlation-Id: 826ded5a-f8d2-4abf-1902-08df5c6e6476
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|23010399003|7416014|376014|56012099006|5023799004|11063799006|3023799007|22082099003|18002099003|261022075727099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261102123227099003|261009223027099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: +yaSbDk4eJngkwpgC/EUci3uDyymHBxghRqEQxL1ujpNUKfnIU9pGGntM5OJn5LQ7W/k9PqYysov06/hFxGm/wWav1Rde908I5GVOXBk7UqyPQFWACm3wDbygChKcunR9gPuYz+2HwmHrnaD5cKhlLosZx//vHJQJFE5/adG0hqlv++b91JGUHQx1vEsVu1Z9sIRG90qDTG7lZNOM+dYPvVTV7nfy7Z8fpPTdWf9aLEg8gDnjQOh3P4eEphOzrTVsc2o2ygzGVtGtxSf3Xlfx3ygM64aqCqSorQ+1uDBvH77J8pJtj6EAsklxUUXZE/m0UuYwrM1oURG05DS6RlMTIvq0ix+rG/hjMNGkmOyexNQ6lvwR6Y00vNGm/JF9fI7ajoAXAlBKLaZteUFuONmY8Y0obVi7dKPQk5gOhhEK2r8oIsR5AQ8ZTfDOqwqGrg6r5eCP9Z9A/LgcFixUlKFwTQFnAxaZGCJV+huBP6HwLoChRNHBycbBo3DQhl7bM+ODNEhZbLKiTU30qcOcGPGtw+XNaoJxZF0n4lPOuv1DwigEoDe8pWw10/qlwB7VDAhMFbQUm49rXhhe25Fd+7W/eSJJL+Q7HPqxxhxOLAWm0Z5f3oaf4iVIJaLBgecvaapZAZ0WszalhBhu8PakX7kJ2StaeLFIumAGuJbNlMI+IdhTqS3gljsiDgeM5LraXzSyxQBMzOplzzeTLmShZn31w==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(7416014)(376014)(56012099006)(5023799004)(11063799006)(3023799007)(22082099003)(18002099003)(261022075727099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261102123227099003)(261009223027099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: euYposKEALc+V7ZYKlckNMssdZN1F24D4CkD3qXmvYxp85o4+r+CwqDMSOoERabLzq1slpF71mn46tXSRG6qtRFy2mnQLYnEBN23U5b58YfGEAGsL91MCN8hnY/pvlnqxrlU8y+1V9//jFF1+8/4FKmAn74bhGe3bWoolImPk+eF4KTzp3tpvVPf9l22mR50WBovz0hjq1BDqvyuUCYFB8y9yMS8PhcE8VwUIaKfLtdBb4+J2J4Q3P6NbbWLRa41kD+sPbF4RGfEkFid0nui6mWTY+MSpFLW4sVXvpCmA+rvcrl7MSXcOYSIhMb92TUK+r5X01Q14QTAbSFTERz2RLNs3ZSYtozJH00u1CjMC7EvMmU/QDHMRjvAun+g4jIPRt/cIBZvnbNu6QTDJ85IKxhGGPAeQtpFLpR6uQe3hHFDo4y1ivays2ceeaq5yj4m
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:48:51.1263 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 826ded5a-f8d2-4abf-1902-08df5c6e6476
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B5.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PR12MB9325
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
index 5fa2b8c145b0..2ff5fbc48d77 100644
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
index 44a51c3ef9e8..927e81b6e624 100644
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
 
 /// The `GSP_INIT` command, which carries the system information and registry keys to GSP-RM.
@@ -94,10 +93,7 @@ fn variable_payload_len(&self) -> usize {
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
@@ -140,7 +136,7 @@ impl MessageFromGsp for GspStaticInfo {
     ///   or omits a required key, if GSP-RM reported no framebuffer region, or if the FIFO engine
     ///   count or indexed entries exceed the supported table capacity.
     /// - `ENOMEM` if the words, decoded regions, or FIFO engine IDs cannot be allocated.
-    fn read(payload: &mut SBufferIter<core::array::IntoIter<&[u8], 2>>) -> Result<Self> {
+    fn read(payload: &mut MessagePayload<'_>) -> Result<Self> {
         let words = payload.flush_into_kvvec::<u64>(GFP_KERNEL)?;
 
         let decoder = Decoder::new(&words, UnknownKeyPolicy::Ignore);
diff --git a/drivers/gpu/nova-core/gsp/load_exec.rs b/drivers/gpu/nova-core/gsp/load_exec.rs
index 71ae3a2b75a5..b5c02e382364 100644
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
@@ -382,7 +381,7 @@ struct HsBinaryParams {
 impl MessageFromGsp for HsBinaryParams {
     type InitError = Error;
 
-    fn read(payload: &mut SBufferIter<array::IntoIter<&[u8], 2>>) -> Result<Self> {
+    fn read(payload: &mut MessagePayload<'_>) -> Result<Self> {
         let mut params = Self::new_zeroed();
 
         payload.read_exact(params.as_mut_bytes())?;
@@ -498,7 +497,7 @@ fn fbif_target(&self) -> Result<FalconFbifTarget> {
 impl MessageFromGsp for GenericBootloaderParams {
     type InitError = Error;
 
-    fn read(payload: &mut SBufferIter<array::IntoIter<&[u8], 2>>) -> Result<Self> {
+    fn read(payload: &mut MessagePayload<'_>) -> Result<Self> {
         let mut params = Self::new_zeroed();
 
         payload.read_exact(params.as_mut_bytes())?;
