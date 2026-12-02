Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24751606A332
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CI/H4YLT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 874AD10FF2B;
	Wed,  2 Dec 2026 08:36:46 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011045.outbound.protection.outlook.com [52.101.57.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 91BD510FF2B
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 08:36:39 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gE++Ts3NKnhE/95NlHhaZKwLqIFDcqwZ7paxrYtjPeKN8cI+zJe9+6mtcPQCKNGFuylkBhY1GfGzUX7kNQ2QX/Yf10tcA2sbbj+0JOGZ2UxJo17K8xwg459McTVHq1g+zE8Y05eItfvnW8EqgAGQwLL0BPWDgSt1LUijLMeYWIuD8edZcAEz5LUEfAFbGxp0zSEmJHbM+BszotJGbRHkH0rycUYi3yXPCWvORCrJvY4Ozg1Mxj95KX51318KcTUy9c6bhI8LKO9S+qfmiTRH3HBXXHecrDPAlwfoUAvIuBMI2mSCy4E+58iEN9eGPlP3t0JlMWB0LsYlVBCX6jJvMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8HaeCfWPiiNAvFzUS84BF7LXESyizDTz/jeZ3cT94ts=;
 b=DLCs5+lqYyusXnbS9A8ZLdArSxFomVAA2uie2DtYEjiVTOtejob3xpJlQWlRXKgzZzCGrfE5N5cuAcFg9ckIv2XCaWUbB2ktAGT5CX57WTKT6FlulGlzNT5xf6sRKeZhFQ/Va0tsnIPGydQrNJomjKftSdoA43XvdqolNlGv2qA5K3DI7rdCOuJOIA80RQCQjz+CVG8yntMltP1ESMDJSjDoDnZ3ZefKcZFJex5b+AzAlDPpz2E/MGx9IirP93gD4J9GwxC8ikROPBpiZqG9bw0FiwyhELN/hGViaeLqkdxvrl4j616Ez5wVcxgxIgwEq3oLZ6DmvNhq1eURhw8FyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8HaeCfWPiiNAvFzUS84BF7LXESyizDTz/jeZ3cT94ts=;
 b=CI/H4YLTQBMwLJvGodtgAn+oBUxLHgb7VjpO8/Ufe0zLi1JOIiqMn/nXvAFVUE/QxNQ35jYLUzYcvtx/m1DxinsuFbs7Dy9cTHLY5QYSBlCTDTCoICl2RQzQrz+jXYWz7xyAMG8ezj4Ucocu6QL0WzZAyf76QpBaKdM+zEZBSaW36oP2UF/wybUhcH6U0i1Tihn7bKH7N0BxUSs93LalmUr8WjLLs5AW9dUg6IkjIzx61hOyAmn9Tkr7rKCEnAY1bE80P4TIK8f2qWiskRQWn2LSttF4WhexuaiXfN9y3nEmbupLtkop+9RupxKqZj/4OV8eSjRtQXqHi8kwpur7Ww==
Received: from SJ0PR03CA0051.namprd03.prod.outlook.com (2603:10b6:a03:33e::26)
 by DS7PR12MB8203.namprd12.prod.outlook.com (2603:10b6:8:e1::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 08:36:29 +0000
Received: from BY1PEPF0001AE1A.namprd04.prod.outlook.com
 (2603:10b6:a03:33e:cafe::76) by SJ0PR03CA0051.outlook.office365.com
 (2603:10b6:a03:33e::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.592.11 via Frontend Transport; Wed, 2
 Dec 2026 08:36:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BY1PEPF0001AE1A.mail.protection.outlook.com (10.167.242.102) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 08:36:28 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 00:36:14 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 00:36:00 -0800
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
Subject: [PATCH v6 17/34] gpu: nova-core: gsp: cmdq: add
 send_gmc_command_await_event
Date: Wed, 2 Dec 2026 13:58:41 +0530
Message-ID: <0039d5d0ebbc24e34e24f0d287173577d62194a3.1796191007.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE1A:EE_|DS7PR12MB8203:EE_
X-MS-Office365-Filtering-Correlation-Id: 64b2ae35-4c3d-4920-f632-08df504f5c27
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|82310400026|36860700016|23010399003|1800799024|11063799006|261009223027099003|3023799007|22082099003|18002099003|56012099006|10067099003|261102123227099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: t+YaI9OleeGSghbHju28B3HU5mSuMkzzqmcX16uD17VOKjHBGPvVCWOogI7srmvCJPr4qhYRYcws6MhCtVdcOM4qh0c4QTLoz0QPQXpNWVsufv9vy0/jvY6V8/kVWODogQr8gBpzEFdip9YvdGMeFko7DJHfcbPI6czUTGiK/D3wWVt6ilISSoR+s//u9UQCaFvvJrVu0nIc2xV8xmN9iAjPHW9F9bNldivkibuk909Rc2cClXe1x1Am7q1IVNZHJF92M6tfnrX5eQFTA1P5weGuwtX93AdPqZJ4yZ7Uy6a41aL352i569YRmUpQUpfoeYotFvj13axPCD/vHQLZqw9hYEaYZxWxkEY5j+gJjZzMAt/+uQuvmKrY97acYZZYnvjscuKidZibt0IKnFeo0auOb2GyQk+HXcTKaQzsW7fGA80pvpiYvpuSEBmoau6uwfjlXqCButEqgqe7h3vPuaXO6ujy2Ei8xnlbo9mt2GmPjZF3ezeeEfzDlTzpYRVNQzu/j5eYiYr3r6Y4VK48+esbzeddytV+c5XH72hXrKUp5u2U4VocTnRsY4PEtTBosUQVCgg2AA6gElmNv0eftxUqZ/EuQPCsRY+q/CP+y197btlP54Y9aoCJfjxO/BlLVFubQ1/oxB8Bv0DifH6gbf9TnXiwVSZ/7E1OWhYYewb3eb2yrp/qUTZmNIWgtqj8oL8vZef8zHwanvs6VXlDYg==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(3023799007)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: SeG+4uxSoVXmiePy7rIV2GAKI0dwDLk/opyRmx+W2m3auWW/gD3okZ98Y06fzEL5pFgOi3SHY9x+998ePvwQ/ngNHYD8KUaXaORrrcJgPghgWZzIGyiAc9FEpwbr1ktGY/8lp9A/qJwrCDQxR1fwFxoGKHA/My4x55ZcYED0JOqSKI4/bKHAh3zh0MITKCwduV+96tcWfBEtQRvc/wcku/6ICL2tHgcJcY58tLHbVwcJjowQi0qw5s4X8jOS6tEiJlCQpnmWnlW3wlQ3rx9egehN0y9mvLNDYcOH446wIhhtkuAgVNUMIZdzuNkKjxy7PTR5rTsKZHsLVm3a6/+c0A7lvOFnRFOuFQFV/7irqtE48I0JQTaYKGOZAu5cRSGwrnJt8Yhx4e1xxFMwxZf8YEPgR5ioDjxA3UWMJOIjwb+KSIFF4cIIo+Cg0Zph+55g
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:36:28.8394 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 64b2ae35-4c3d-4920-f632-08df504f5c27
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF0001AE1A.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB8203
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
 drivers/gpu/nova-core/gsp/cmdq/gmc.rs | 44 +++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
index af99e7d8e19c..c9465b20df78 100644
--- a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
@@ -349,6 +349,50 @@ pub(crate) fn send_gmc_command<C>(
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
