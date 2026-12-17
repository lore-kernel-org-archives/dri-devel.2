Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97B61606BBA6
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RH39OdOV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E8FB711332D;
	Thu, 17 Dec 2026 18:49:53 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010069.outbound.protection.outlook.com [52.101.46.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 94C6811332B
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:49:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aIXQvr8XhFnBiyz/hXg0zlVE+iEYWQKMWsyxQ/OV9rknxs7lLEWgKUjAHnd8u6jwEJWojCbS/CuL7gSBRPR2cMZ47iLFDY84s0whIzFLm0a8RrNQMSxY+NXybGsTbOVMC1PwNjaoK5yklom9b6JjQkOSwRJB8r7j05BVqeO3BdapB3/kTW2rjE9v1cDb/pQJf7LsTB3WYeydCVN4/FWnRXoATkygCzQ01b74ayrmNB0JJfvHCnblwJQrT7TGDZSCYTo+gGhBhC4ykUZGF0teHFTo7398NAPQRUttL2TwJsRBeLK+pEWTttKIIWiam4blRwRLNNLTm/UQyz8FVpiAyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4Lytztb2rPgmFORyGISSgEzKdVcUL/FjAQfs+pPqyF4=;
 b=BZ2XJE2UzWBIoxnoIfzfvvOSNYJNMW4YrvgN9sETTRrZBbLkJHYNCQyPwKGR/YLsjN0mZ5maJb0Peyiq35Ysp/sehjE/p6mTHas6u7jwkE3jzZThqmJFgvbpRH04Hud74XER9q06XJ+jbxvyfBnrNoSg32fWioZiVzEUR6Ws3fii11ISdQntAtzYaOUlzZBbY3drotGr748ie/LPPMtsi8SKAPxoXzIm6XJYyGgj1/Ji6zd6ghfb0XdLyi8wBe21AoafKq5ZLup35qO4w30Bp4QJUkYf5jet791tbwVyFfOzogBdAratYyoS7XQK15K9YFJ+HdlF61XKj2DmazpFig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4Lytztb2rPgmFORyGISSgEzKdVcUL/FjAQfs+pPqyF4=;
 b=RH39OdOVyUhvtyn+tgG2JJzT9JoZb9WH7fu6EmE0UxmmihngFe2ZM8VngJrNaY88WD7Zx9NsRl/dmEyEtbiJLxTmxCKJt0s9/fppQiJQJG4+uAq/nc/cKAfLz1HJ6YCVXeXspJhaQMt3S6dptx9nQYMdrYElorHu8BBH90eWW4LhYtq5bT9K8MbIs4bshBKHtJRtm38+5Q0pGg7iYc3ewU3EqotvFxZFvofe0ALGDvI1Kifq39tY2qaxeJbuxl9zDX1O/s/lNSgkQoys4BGdDe1m7Yd04WeVmw47dEZuwY+3cjvt1tn807nSxmNFxGk71s9jT40p6R6uKXJpmjrhYQ==
Received: from PH8PR07CA0042.namprd07.prod.outlook.com (2603:10b6:510:2cf::8)
 by BL4PR12MB9721.namprd12.prod.outlook.com (2603:10b6:208:4ed::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 18:49:24 +0000
Received: from CY8PEPF0000005A.namprd21.prod.outlook.com
 (2603:10b6:510:2cf:cafe::ae) by PH8PR07CA0042.outlook.office365.com
 (2603:10b6:510:2cf::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 18:49:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CY8PEPF0000005A.mail.protection.outlook.com (10.167.247.23) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Thu, 17 Dec 2026 18:49:23 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 10:48:57 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 10:48:42 -0800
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
Subject: [PATCH v8 14/32] gpu: nova-core: gsp: cmdq: add
 send_gmc_command_await_event
Date: Fri, 18 Dec 2026 00:14:22 +0530
Message-ID: <e07ba098244719e7e00f49ad13c4da3a46fe31e1.1797530386.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CY8PEPF0000005A:EE_|BL4PR12MB9721:EE_
X-MS-Office365-Filtering-Correlation-Id: 229ac0e0-43f3-4ccd-b6a6-08df5c6e77e3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|7416014|82310400026|36860700016|23010399003|56012099006|11063799006|3023799007|18002099003|22082099003|261026121527099003|261026140227099003|261021123027099003|261028144727099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: aX1Zl7cie7mQHeV38IeCFW3ZP5fF9PTEtVu2+S1g3GjGYAEvrljuMgMppvpdIWuigJLuSsVsQ2slqMclJqkyeGtdqkSvxw3o+Nqu10759r5eojlJ0UU5aqo7CsWl7Oek67Tdsdzhdif0eTlA8Pgkz+LZVblxmYYMn34h556if1bIsE0hEszek09zcOKO7mxlkoMuVeCCOp8fpTVh9oDVD3atirmpRzxr0WildgmMn8uZ9e1SPz9HcTC4SWAzojSuLGnk05jFuKQF3sjP+UxX7nc5UztwGrYb4kv+E+ZZUdSKeJ1FRyBSpLQHNvlluycNtafIVfVxPkwiNdsELhN6uDwxWQ1ADIdaFL2P0hk93ZUfVPVVhO3r8gyqPUws5GXHjQlUli9DTJAG/NHwQ/aT82x3qXklmV0yB7AJSUMAtwFI8RVyeajpFrHIgy4cegZBzppTGWqHGfgNlL72023WOdoUqkCTuXfHaNflxpUKfxlFYhPv6VqR/Ygm4LpRXHYbS7X5zCb0STHtFVZYhZDI/K4WuWLcnqSyVixpPod2RB8b2R5+qjc+eGYtSTh44fCxFbaEpKU108CqVFk3GNu0LK0Kymbvzp+lzPfmnbE6F3T7yb6BpQye57HuXZ577fRdLFuILpqyuIAADriKhiXnco4nFw0TBWhMvS8xnj3buksZ0RdTEMr/sEeb4Odc1sS5QRP2ML2oAAYewc4NoLsN2w==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(7416014)(82310400026)(36860700016)(23010399003)(56012099006)(11063799006)(3023799007)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261021123027099003)(261028144727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: C/E9DwnsdAkhyRCelgu6TkhvotdAyF3Z3avlglMvqelj+RWkkaLncCpPepAv5Vz01KpVh7B3zTeIKtaG+jc3KcqZ1H2goRDeIkkr1JSk4EhShCkr7r3ufrt6zJeIL+Cxc/PIvEw3m/HnmiiqQHk2jdf3hM2N4NdMpfapmMdwhmXO1B55eit/GNvAiCoW/Q6V/mcMKTthzGBcMrf6wdTiQDzYJ4iRKaYZsgsal2jfAMaeroIlqYd7fASg/5RiYA8WC/xXAb6PzHafsQIZim6AGe7mGtgdQhOW1KYv5bvVNatyFvflGJ3RqVmif3Dn4WQuN8mHf+Lzrvul4mjEH86KCl8jYCCZm5XMST+KdZ/pTZE2uqneg31UYbPHSCMiz8VPOEalNKi8Zrhco9/+OdtWlYLTCUDiblUTWabR85hS3gZZTE9VUbM2qWgbZjuW5QEd
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:49:23.6811 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 229ac0e0-43f3-4ccd-b6a6-08df5c6e77e3
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: CY8PEPF0000005A.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR12MB9721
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
index e210dc760a34..f45f2454f868 100644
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
index 2ff5fbc48d77..2045e6a2e5eb 100644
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
