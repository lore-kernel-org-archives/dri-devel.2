Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88247606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:06:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=eQcH8PBK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EDBAF10F56B;
	Mon,  7 Dec 2026 18:06:32 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013033.outbound.protection.outlook.com
 [40.93.196.33])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7106110F56B
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:06:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J+VqaoI/Q6obvdHObIySaSWDBxoOiJmhSY5gf1wtX80OHhc0HIZenJgHfrUsj2nkb23Os0XQk5gy9N/KU1hHipy/uPlSeSJkJ+la50fPJmyQJade0BeAbV+cOBO6BwnC2rE4cG2tzkKilCcTZI6TlqCy6j8XvG5quN3g/5C/DtYrT3SRy3oGaZYCk+bPAiudcJ9uoI16oNmbDHdIIF9mqgKdcAN9jBW6ticmI9+3b1wm2UXWSKXbuMyfklW4WwvumvQ9f3zi6cC0CQemi3Sw6pfi1Z7I170y8Sf7st+lOSg1S3VPkBbSuLALqd5j+7KZIS1/PIidYTekkkgZs9spgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8HaeCfWPiiNAvFzUS84BF7LXESyizDTz/jeZ3cT94ts=;
 b=gw3K0yt0h43GRhrO7f+5L+Cwg6h40tiJbz6T//ig9CF0bDwLX87kHlCl/VkLlpkQZal+s6Rp7Q1jsdvJWu3Ka2mu88VHss2u4MycpUzQwWSb76PlhIOWXmjYyS1CHz7Fn8+P39Sv69RL2jYRuhcPcJCLqdyHwIscJuBTVBs6vEta+AJNOuXhoT/34bVCqN67wWyV0PJBt/Q7jvOFbaN7pLFEsycZGyNq4JBPxTj7JR6aCOWqmUInJrp13QmifxVKhuh/Xi7ufZKGug++SmDTX2RmiJ2UFtNwvdrL4bmzGXyLE5D8oUf7xc6zWs2AAzyEX0ECvr5F8VOOYxH4rELJaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8HaeCfWPiiNAvFzUS84BF7LXESyizDTz/jeZ3cT94ts=;
 b=eQcH8PBKNUy1FQ3YLJ8gpwsPj7oN1DBZRD+blNvF6WQu+9iXQjtzIXUFo0JwB5y++w4sokCzHGjPrHr5t4JJY5chzBtl2t948aBRncVqC8r+hbLy6JOpvH/yFbwnB4UELBu1byc4Y1ggddQsxcGMY0x74B7auDEJ0e0cDb6uAaSzwJdp47MvQfI3HVymj+B/+ROmO7KTugeMz2+43rpYf2FJGP4kv2VyQgW6kXClimcbb9np+PkPM+J+SJFvSyWDlAPrz/AI+pQyk9JlvEEJSEIvqk0nPq2zB3JUvNc/ybF6roqclLBrqVyrdCv7aT7NKmiZ/sFfKfNhH+gXOy5frA==
Received: from CH5PR02CA0009.namprd02.prod.outlook.com (2603:10b6:610:1ed::10)
 by BY5PR12MB4146.namprd12.prod.outlook.com (2603:10b6:a03:20d::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:06:13 +0000
Received: from DS4PEPF000001C3.namprd21.prod.outlook.com
 (2603:10b6:610:1ed:cafe::21) by CH5PR02CA0009.outlook.office365.com
 (2603:10b6:610:1ed::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 18:06:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 DS4PEPF000001C3.mail.protection.outlook.com (10.167.23.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.0 via Frontend Transport; Mon, 7 Dec 2026 18:06:12 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:05:43 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:05:29 -0800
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
Subject: [PATCH v7 17/34] gpu: nova-core: gsp: cmdq: add
 send_gmc_command_await_event
Date: Mon, 7 Dec 2026 23:30:56 +0530
Message-ID: <1d992bc43264634ef9dac2e393fe9a85d15e9772.1796642647.git.alkumar@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: DS4PEPF000001C3:EE_|BY5PR12MB4146:EE_
X-MS-Office365-Filtering-Correlation-Id: 9ce44bf5-a59f-4326-0a8b-08df548cc794
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|7416014|36860700016|23010399003|1800799024|11063799006|261009223027099003|3023799007|22082099003|18002099003|261028144727099003|10067099003|56012099006|261021121427099003|261026140227099003|261102123227099003|261026121527099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: 9do9wt1ZbT5CYEJ4ZTDu6brHdfFpHtQNiu95Fm5aOxbldnefzLUbv08gN7Sq7x9NipwDl/looqYxG5kBkO+6STNAMKdwM4UPndnaYoEOcdQE6syBNAgMkNnoEea7SKbFghhrF5cb7vWThAcRnvRre9HkSnA2+6jZXtE9rfkAyGi81oFQ99nPEsi4OX+SB5d4a6bdpeaRqOqLJaQxLlhuPKsC8X9DHt3WFRI5l5m5dEavcsejpmfoapnb1TI/OmQSIgQ2kUL3GFx8Ge+cerNwWK0N+oQnEKEoOLZvbKxTsRIKiOJdGw1O6uolWa/JcrbjIzKHbU5V/KXIy5xb/4zEJ6WOy0Mm0rc+3Tn9ivSxcRlsjTB7Dt+PxzcjPlRBqxA8gZ9d0bf+zhrurAwJYWzxewXOVN7P+8DimwqvA5eojwV8Emr+8lc3KmS4o2nl1TtJ+OZjoqjuX2OQ5UVOgbtiGP8vYfpzj4+iCDKnErQZX91TkMUsrkZ5fiSaf4ju2xIfyorDhMUwpKihXUBJqRZa5yJ9JVcOaakSREfTlzZMLkPMzlGRZtN1X6kWAl6DxRTWzX4OfG9LTRXMBVUrmApapUGY1M+eLg1IIFBimqCszp4+9jiBgoJmFD7Jy/Kt010AvimzH2YEO1kwA6dJLkKR9unJpSory3GzkInOVjbux2TQ1lkDP0q++y8Fvy4pZ3GsdoHAaZrZh2mHrETXVTshZw==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(7416014)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(3023799007)(22082099003)(18002099003)(261028144727099003)(10067099003)(56012099006)(261021121427099003)(261026140227099003)(261102123227099003)(261026121527099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: UYdVIbrrL0PuPSlsouXMQqV1uQVBb3bf+SHDiRNTclVwellgRBXfbxhysfjn25Pzjd/CQEfOpOm0giGGqmPbk29EhOuNpEEY4M4tSoghdK5Oc7Lkj9UEhTDc6jPJ5R3PF1k6TBq6fy8cntKO3pPPfCxp8zkSJTLdr4HNkIAj/tbiXDdmxAFEqyfb2pPHNTPmkSRa1joYrIyFZ/qSNqc5abDZXEpStlZHjjf5GNSYUC5KtmEpgyoSjAIm5VTqHQu+my9mpB2V2qKcDTs866smodkZ5mPAwD7qI5j9RdSbvXjo+Y1t6mGuHCpEVSs8s4+spkYdqNAQ71bsMjoOEFSsbH4YzvXyQEp+xffzzgCiBYsf8FihRtKJNnrVIbv3fEh6FKl5AqLdM4HFE7MutxAX0+HQNrL6al657Da/okOAEF+sUA58zblTVQrX8P3yl+kO
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:06:12.9432 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9ce44bf5-a59f-4326-0a8b-08df548cc794
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: DS4PEPF000001C3.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4146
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
