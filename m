Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38DDB606A335
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 13:58:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MNe9pEC8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9877D10EB18;
	Tue, 29 Dec 2026 13:58:17 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010050.outbound.protection.outlook.com
 [40.93.198.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5259B10EB18
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 13:58:11 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nUUFzO+qYhKBIZ9/ESBhhM55Tgk+FrjKbj7vnLB03VZb6Pee3JYHulf/QnmhjnDy9t078kJi9/QeNcegdAWmn3O9pa4u+6M0FeqmfqFJmnLY/4BsqVwP/OpXWw4E5hbvvEYTdh6i+1OA+rCvZQomUIQMuaoTFpNrBwB4Na5Fx+CvaLBIhepMF1rLUiF4qpQUmVcV0Syrhs5elgGiHBUS6X0yMbIzy5gRfY6YvFLymMCOwnAXjeMjqs6WNUJklHKjS2M6+biK3usOCKGi9ONws0brPlJ3fSibbpCzUiiL4XiNjzoXU8E+UyVluYRmfdAvzacYBb/EzsECPWocwR4wew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o/vU+qzUT8VCaMp2iWumD67fYL3fHciKuZdBRYP5r+s=;
 b=DsRDwf+LNwl9d+tzUVe9TtZNKIqA5wFgs0aXCnhcM14tKJHkVQgUJAs5Gaj7rJSMoVphnA37YGs7q7hvT3bLhQbnmpvklxHKffiu8f7+3Yz1m5BSr1aJxEf3KrSoR5Ger3N/nf5QBJPE+kFKcq5PEU9yf4Wk8RonnuC7zxR6m2hPF+SU/F5/pyJcYkR98Yv4km8TwTSqyHTYSnRQgf3eKknuF7pMbP/rRtNIxhOhaqklO4ZBfeR6GOnIL8Hk1vWad/GGkdQeJVWMuz6EZOUrLCTDvR/aIQqdMrTxLOwJvqhZWHIkS+OmSYvcLDU+lmRqix9Muds3HL1nkBzzUX0w7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o/vU+qzUT8VCaMp2iWumD67fYL3fHciKuZdBRYP5r+s=;
 b=MNe9pEC8OqbQUekwyG9LJE46diACwME9X7ECR2O9Ta+BQ/ZmEHg14N8dBjmTmyZrScVDThgPhwJvGezxsDlG9s8glPzwvFfGAvJ6ceNqA9qcLWsrHRdMfP6YMAflu/WdnCzuLIEAnS869Hr3h9usof0R/54n8bUlu2pUvJQL0rhH8oyfiL43WPTRugXYq4FpZOd0fmsE0fQ12dpiSwsa9bDrROePhC+iHbcHL6YWGBv2rNNUffgsoM0hlJZgJjQNo2EaZE6CsVyqK3kLR+R6Ip38D5XdEpENR6vPHuhLvTzdUqUwaBoi6v5ospU2Sl+vi5NVLRkQWwqO5FVZ81snVA==
Received: from MW4PR04CA0309.namprd04.prod.outlook.com (2603:10b6:303:82::14)
 by PH7PR12MB7966.namprd12.prod.outlook.com (2603:10b6:510:274::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 13:58:04 +0000
Received: from EA8PEPF00000006.namprd05.prod.outlook.com
 (2603:10b6:303:82:cafe::ab) by MW4PR04CA0309.outlook.office365.com
 (2603:10b6:303:82::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend Transport; Tue, 29
 Dec 2026 13:58:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 EA8PEPF00000006.mail.protection.outlook.com (10.167.249.229) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 13:58:04 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 05:57:46 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 05:57:31 -0800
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
Subject: [PATCH v9 11/29] gpu: nova-core: gsp: cmdq: add
 send_gmc_command_await_event
Date: Tue, 29 Dec 2026 19:24:04 +0530
Message-ID: <489b3abed71097db3c7dc406cc7408b2b81cfd69.1798550026.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: EA8PEPF00000006:EE_|PH7PR12MB7966:EE_
X-MS-Office365-Filtering-Correlation-Id: 911fb79c-b46e-40bb-0ca9-08df65b3c23c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|7416014|82310400026|261223233116899003|22082099003|18002099003|10067099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|261028144727099003|261026140227099003|261026121527099003|261102123227099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: xntaPP3rC7Kyr7Fr1ULh0KbjNlgaRVlVBxLKutQrbQXZl7+OpjWWXGyQjoG7yzTm88cr4Jm/lNsQNkLXJlikZaq0W/KDJxHNCe+juoS8IVgTlE3w3e7Vb+Z0XOf0g05DAnGT/E7dVEUh4kaHKdYFzwYH4xulSD55I8ebgVZLQQq1LOCaj4J+G+9ybJl8wTpPqAy1DvI2OpVw5FjeXfeRnzj7ApWMwrNFqg7E0kWU42tUwCdf0WCqVSHcQzOpT+vdF6/VXTW4bvKZfHSFpPnOOT5HBqKdsK5DnpdvBF7OA9lHrRORptL5pTmmXkcjWSeAQGQj/y5sh+htZjf65f8QvZIvDt2OmbKQ49AegQnkY4FPMskjhCvsgc58H4M/FvEjIx8QwqGq9Tg0KdE6AznMGhXJyCPmacHKIcPmruxHA0hbmFLHyo1V6Sy31pe5N6Lh3rjYYg9/bT0hLy8QhkIImPnrkcTixDPKPL6V6nlXGiZSFjZABe/vs2jfkW2ZwMsHBO+JHsP1vsB4ntp8C0vrwvG32R3Ihj2oGFYXpdNB5DkDv2oHZEqvA4k+dR4TQ9xT7VBj3qBe5Qi/sMtURm+FtYD2Z4SjbTMl6QttI8lWoFWT+EcprlxLCTOEJvvO2YcZ+bDh3UNi/5vsfSa8DNh+MSVlJqEmGMdrBMKKtwOtexyMiQxOjusi9vuL35iAnuNPZdbJNjemPrlhpmEGNKTfWA==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(7416014)(82310400026)(261223233116899003)(22082099003)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: JJxN2HjNcbQY8fGA96HA7YAAcPHJ9Rmyc/167RfFhF1cW4OWlvBA9o4Isn6s3zsyeQ1Pho142pkcK9/TZSU9q1LDTtbUKZEFAcpGNw+DylG5+agSMD41RNdl+RnCTidrQA2q9JmjT/ImDjiFBALID81OA/XWMdD5Xggy6Pv7aZ4Qga0dhNCV4+Rui1A9ta3LTtNDXR9ajK0mJsE6GatVwZZM4p4C80yejiKgH2JcmRp175Qwe0vcNKbqJwkS4IpSwmkCndMMlL8dMjXAL9tIcd3RkJL1q5v8NidH43Odgeu1oD4vREJxhTaM81G5xVgndzCYt9lp5/wsBTB16x9zXU6IUfsrQ9kuHBBL2phfSL83UGoaApvtacDpuUneHs78XR8W0Jct/EQhOgMV7+hPXHq3ewOOHPp+YbzkjUFFIuwRDcKxejSGwhnmH6xwv1O3
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 13:58:04.1479 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 911fb79c-b46e-40bb-0ca9-08df65b3c23c
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: EA8PEPF00000006.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7966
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

Some GMC commands are not answered, and report their completion with a
separate event instead. Receiving that event after releasing the queue
would let another receiver, such as the interrupt thread, consume it.

Add a method that sends such a command and offers the GMC events that
follow to a closure until it accepts one, all under a single lock of
the queue. The wait is bounded by the command's `COMPLETION_TIMEOUT`.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
---
 drivers/gpu/nova-core/gsp/cmdq.rs     |  4 +--
 drivers/gpu/nova-core/gsp/cmdq/gmc.rs | 44 +++++++++++++++++++++++++++
 2 files changed, 46 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/cmdq.rs b/drivers/gpu/nova-core/gsp/cmdq.rs
index cf77570e10ab..1361289f9dd9 100644
--- a/drivers/gpu/nova-core/gsp/cmdq.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq.rs
@@ -66,8 +66,8 @@
 use super::regs;
 
 /// Marker type representing the absence of a reply for a command. Commands using this as their
-/// reply type are sent using [`Cmdq::send_gmc_command_no_wait`] or
-/// [`Cmdq::send_rpc_command_no_wait`].
+/// reply type are sent using [`Cmdq::send_gmc_command_no_wait`],
+/// [`Cmdq::send_rpc_command_no_wait`], or [`Cmdq::send_gmc_command_await_event`].
 pub(crate) struct NoReply;
 
 /// Trait implemented by types that can be sent as a single command queue element.
diff --git a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
index 6689aab31d22..3cf0a2f98efc 100644
--- a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
@@ -353,6 +353,50 @@ pub(crate) fn send_gmc_command<C>(
         })
     }
 
+    /// Sends `command`, which the GSP does not answer, and waits for the event that completes it.
+    ///
+    /// GMC events are passed to `on_event` until it returns `Ok(Some(_))`, which ends the wait.
+    /// Other messages are logged and consumed.
+    ///
+    /// The queue is locked for the entire send+receive cycle, including the calls to `on_event`,
+    /// so that no other receiver can consume the event. `on_event` must thus not use the queue.
+    ///
+    /// # Errors
+    ///
+    /// - `EMSGSIZE` if the command does not fit in a single command queue element.
+    /// - `ETIMEDOUT` if space does not become available to send the command, or if `on_event`
+    ///   accepts no event within [`CommandToGsp::COMPLETION_TIMEOUT`] of the send.
+    /// - `EIO` if the variable payload requested by the command has not been entirely
+    ///   written to by its [`CommandToGsp::init_variable_payload`] method, or if a message fails
+    ///   framing validation.
+    ///
+    /// Error codes returned by the command initializer and by `on_event` are propagated as-is.
+    #[expect(dead_code)]
+    pub(crate) fn send_gmc_command_await_event<C, R>(
+        &self,
+        command: C,
+        on_event: impl Fn(&GmcMessage<'_>) -> Result<Option<R>>,
+    ) -> Result<R>
+    where
+        C: CommandToGsp<Reply = NoReply>,
+        Error: From<C::InitError>,
+    {
+        self.with_inner_locked(|inner| {
+            inner.send_gmc_command(command)?;
+            let dev = inner.dev;
+
+            inner.await_msg_with(C::COMPLETION_TIMEOUT, |message| match message {
+                GspParsedMessage::Gmc(event) if !event.header.command().is_response() => {
+                    on_event(&event)
+                }
+                _ => {
+                    message.log(dev);
+                    Ok(None)
+                }
+            })
+        })
+    }
+
     /// Sends `command` to the GSP without waiting for a reply.
     ///
     /// # Errors
