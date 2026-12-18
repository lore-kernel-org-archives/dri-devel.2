Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B0B606A69C
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZMnafjSK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AE92911366E;
	Fri, 18 Dec 2026 12:38:00 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011015.outbound.protection.outlook.com [52.101.57.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6657211366B
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:37:52 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rJIpqfEz72lYlqKm1fdlpRqe/FzJHxjvfwF6OimC+7jO55qGBOc9DzPQ5lnMxKPCagG5f6SpgHlTCICYRTjgqiRFpbAPUJfm8I4Gy9gAmKj35rP+ADQVV7llXJ0JED7ne+Mt/sNPHg1CXemSrE9GNGXlOAh5Xe4zb7a53V3P+czcR2s4es2hYegYFPeoa5hL4W6IVWOartbO/MRX3kBBR1BaxDWeJWFEBD1ZpgtEcxqmsmu16Qw+w3z+67vKIb1xjb09yuUqOtPxCvO9roByqgbsPujQ7ezF/5833qQEZiYiK0NNo0m8n9GE5nVwPeoI6xyX3OtGupmMg4OMjlVkWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0mQa5Wkw2cWJxvELK6B3ihZxD481I0/q24QzkUyj5ZI=;
 b=GDyCa7Pqhb26oYP9Xl6LnSPqI7jM0GdDpezx1l56AknVJazINCFwyK23Ss4C18OwF2I/WUHmsoryDlXBGgFNqfcr8+J83I3asqlo2nYDW5d3DmyNoHLXcv+abPCooKdXgxR1PH3ipqHMymzNYZ6Ib6C+aMhgQs5E9ItNJhH1+UWrk/6uX9kd11SdRQ1jxODKRCvjb3RCXQ8Ttc1R/VFqnHiZnJuqkXy2EWn9qxRVDLcGWL99k/fSnqt3kYegFJJ8X5cAH0FdgzHZij2zyqYLpsahzbhJC/9q/kVqJKg81xUzv/7Pd40utLYl8TBu/D5Y8X0SMVeg3z+n2DbhdfUZ7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0mQa5Wkw2cWJxvELK6B3ihZxD481I0/q24QzkUyj5ZI=;
 b=ZMnafjSKuwQcuVBDPvqnOPP5/bD/QP69wxeDMGWlqSm4Sr51Lszaa5ksk4dqz2NsYA6qOZ8RCXkep9RPvTB1wxaYk8gmm46T5EFljmXrrBH32HzsfbhFoctyrnakaLomEhkzM1YH4/C9dnSyjCoYg9aoGzT8ArUqyQgeTaj/NcGKzOs9n/NIocjF9rlpknCx8FsVWHsbdJSZODHm4sBotOT6sO2SabDNN3IORnl+ItYZQ/lWHgA54LxzJxvG186LGFQQaILEoxp50jfCQR5TodD7+zC0z5lesuhSzwuBEDQObmp5D510FHDjVbq9faczKYSSoxOuyEZGYUckE2sSfQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by LV1PR12MB028288.namprd12.prod.outlook.com (2603:10b6:408:515::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 12:37:46 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 12:37:46 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Fri, 18 Dec 2026 21:37:39 +0900
Subject: [PATCH v2 1/8] gpu: nova-core: gsp: cmdq: add a timeout to drain()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-r000-followups-v2-1-208594460e07@nvidia.com>
References: <20261218-r000-followups-v2-0-208594460e07@nvidia.com>
In-Reply-To: <20261218-r000-followups-v2-0-208594460e07@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Benno Lossin <lossin@kernel.org>, Gary Guo <gary@garyguo.net>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY6P301CA0020.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:3bf::10) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|LV1PR12MB028288:EE_
X-MS-Office365-Filtering-Correlation-Id: 36fb4a71-7a4f-40e2-c01d-08df5d03b7bb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|10070799003|1800799024|7416014|23010399003|366016|11063799006|56012099006|22082099003|18002099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261021135927099003|261021123027099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: izrf1wrhlSkAg07Vc+sdVt/SH2D7Kx8PResd3Grw4DjmkBftAqnrdsHyV8xYuDkooyPVv7owj0IiJN+FQM4a/yIsnVUNIzSNGf+BYM1wgUImjtpws2gGwYSGdr/4F4pCb1qwTGRxjLBTsDy6Kw1HLMVlfSeJBwMK+HEBlqnuriTACDVT3T8573OGqowmuw0buxxgUs9JlstOBItUUY/+Ighys+2+ED2zoSbRXRAAR6hgtnhAkHnTB9Ii9jqkpdr9CAY0XV0w8648daHpNbntqrkNuz4L76FIzKcen4NRO3RMoR+UD3g0VLivm0gi0RgbSk141+ZYDh2i/V7NGy0TCk7sAX1uz22eISWUx0yaWRZnPsKQ1KHHNfGUlmf/KHhmAddypi/fw7VF5qU+NxFe5ll4+Cglx3aq6cN9HQ6rfiwG/XiOXw50J8T9wLDT6nWm+knLiKdd5Z5Pm4syXLRFxi8kwqxqQnjnCNYZSNqYZZNDlhGQkq2uuXRacANd01UCi5zMiAPRISyqyg1BclnwvTvhv2ioAAkDUv/CRSVMTdZAE7A17gxdwOmobJm/nuH3bMy/vtMlIp1IKljJMeVujbkCizf8EgOJGEUt7IJRuqFeF10rH6hVJO39fCoicGWu2q2PEznksjMWcNWe3n/g8Iu8R00t7GBgNRqSJIq/SQA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(10070799003)(1800799024)(7416014)(23010399003)(366016)(11063799006)(56012099006)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021135927099003)(261021123027099003)(261009223027099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NEQvS29lNjVvWUNnczlHcUVvRXh3aUlFamNWZWNPbHFzT1ZnVmRRZ3hiVnJY?=
 =?utf-8?B?R0p3aGZVUG0xZWJFT1V5TE1STnZqb3RHVElwZ3E3blJtb2dUWFFhU3I2TDlB?=
 =?utf-8?B?dGdhekZiQ3pROEUwb01oN3h6WVQ4VHVLdDcvZzU2OENVV2RLV0ZhSVNKbytN?=
 =?utf-8?B?OGlIdHNUcEpxK21XaVB2N1NCVzYxNU9abk1SSzltTTVXRlhra0VNbm8wVG5q?=
 =?utf-8?B?aGs2eE4wY0ZmZWRZNGE4amNFMjVxZXBGcllTbEZlTGxZQ2N3RllMOGRqblFT?=
 =?utf-8?B?ZVIwVXZ1c2gvVHhsNG5NQmdpdmJYM1NkMFI4TXJ6SGF3Q28xVnoyQjA3a0tZ?=
 =?utf-8?B?NmMzdXN6OWQ4LzZjODd0ZVBtMnBoMUF0MkNXWDc5SjlVWFlxckI1RHQwSXVr?=
 =?utf-8?B?bGtGNldMNjhvVnZZdXg3cXFGWDQ3NU1LeXBmMVdFNk5idXlLYitxUHYwajVz?=
 =?utf-8?B?dkdSS1RMZ1huY3k0cUxTRjJTWXRjd2Rscm1nS3Y0WVJNdTNGRm5Wbm9peVVS?=
 =?utf-8?B?Vms3WUZiZXg3VGcvMThWYStUb3JXSzRiOXNQUlhtODIrK0FlSEhibEJoeE55?=
 =?utf-8?B?K3IrNzdOWGJVSzdoMmRDTWFVeDJZUG42bU9aUmtvblJUb1M4MXpsNUNYNjFY?=
 =?utf-8?B?ZHZGT0Q4bkk4QzZJc0hjSFd1Vm5NYXFqWkVldVpPMW1BMS9WUUtTeCsyMkRP?=
 =?utf-8?B?d1V1alpROXRmeldTeStYSjlMa2FPV0dpVDJSOU4xbW1ZWVpnTFJDKzBxdzR6?=
 =?utf-8?B?cm96eXBKRjltZ1liSVZqUU1iVTg4SHBCN25TQXd5RkJhait2cjQ1cXpQQ0NZ?=
 =?utf-8?B?NzkwQzc4MEdReDQyOHdJUk5pVUdUcm9hMnJRMUEwZEpBdjZMVmZYTHdRZzFt?=
 =?utf-8?B?NmdWYXNXcCtLSmpMMENvTzhLZUtDMC9IWjA4eEtkeGNTYi9TVjNrTUp5VEJS?=
 =?utf-8?B?ZlFZMVc2MWdVeVdPSTB4aUlxYU5Dd1lBcDhlRlNKdHg0Y3lvSHBheUxIZ2ls?=
 =?utf-8?B?V2hNZ0lWZDlzVmlKODlZN0t1VlJPWW9MQVBvY09BazJyK09sOWVPR2FpeHIx?=
 =?utf-8?B?eHdRb2IvUFNsbTl0Wmh0RkhMU1BWSXFITThNbjF4MmNDV1dyeGhML0FiV0My?=
 =?utf-8?B?eTB4L1BYYmwwbkc1Sk5ldGtkZkY3dGF0eXNyVllObUV3c3RyUEcxSFNUMDhX?=
 =?utf-8?B?WVlmTGYySW1aNUtPR1VCQk9CUHdyUXBoejc0S2IzS0NKdmIrN0crNzBMYjV0?=
 =?utf-8?B?cmVjc3EySHlMWTlWQ3A2eE4xZ2pwRnJXdEt2Y3JnQ2tpYTBrc29veU1TVHlF?=
 =?utf-8?B?VVhuL2MrZXB3YWE2RnJIaVdRUnQ4c3k0S0Y1eVR6WW9zVnBKRGV0M1pNVDVl?=
 =?utf-8?B?MHhHelp5d0xQd2wwTytIQnJZQzE0NmRLOWNpSGh4MnkrR2FYSGh0UWVpeWRD?=
 =?utf-8?B?RHE1S1VJdG00TDlQcC9BaXJ1UUltL1NXVTRUR3B6RGpVY2M4U0lLQkl3aVlt?=
 =?utf-8?B?NklibDhETWF3eUNWcjYrQ2pDUFl1Z0NVclA1dGljYUJad1JhUzk0azNuSnlX?=
 =?utf-8?B?K0tQdWszUHRRVC9SN2VaU2FyZHFuUWRnVS9wczhPbldiSTFBd2xXdzlyZDdG?=
 =?utf-8?B?ZEVvd2dKSGtsaGJ3TXYxL1NEZE1PWjBxMUlWREZvdCt1Vk1wTFg2em1YWnYy?=
 =?utf-8?B?emJjTVdLK21jbkxoNzRBSjY0VWNtbXM5ZXRNY0pKK0lPYXE5akZaV1liUHcv?=
 =?utf-8?B?UWlkalU3VW5acE1xZHNSNGxQVC9sM3ZIVVJjQnAzdTN1eXB3UWMrWXZDd2lG?=
 =?utf-8?B?c1RKbGJ4RTF5ZHA4dGhxODJnZW10ZEI1c0luUFZCQlRFNzRUYy9WRWROTDM5?=
 =?utf-8?B?TVViZ2QrN2hXMnhMcDg2RTBKVWpvWHNGN1hiMzRmYXdpZUVEeXJCc3lyZFRm?=
 =?utf-8?B?M1lTY0VNS1NyVXBNYmY5WnF3bXJxUno4Zm8wYTlaVG1ZcWwxNHczV1NNUXRG?=
 =?utf-8?B?OVlPNWRPdGRDQm9QSU5GR1lSRlY0TXZiSGlFSjdBUi9GRTgvZGxrblhOL3Fm?=
 =?utf-8?B?NW1JZEFQdmNVa1JFNk1jTGFXOHJlblRUK3hqRmo3SDhieklyemRiZW83VHhI?=
 =?utf-8?B?aEczK3lTV0tucTNKYS8zLytXYUtXRU1XZnhXMmdKKzZ2VHlKQ2luZHUzc3lG?=
 =?utf-8?B?RHJUM2lSeUw2TzE2MTJkOXZKMFdjanN0bjFZc0FGU1VaOUJYRHp0amViSTZx?=
 =?utf-8?B?Q1hLQW5zbEJybkxNbDJmUVZLUUxXN0labFhYNlc1UVFvL21lNXFQZzQ5TTdI?=
 =?utf-8?B?NnVmenZPMGVWZ1VIdW5pRWU4bFNJTjNua1ZWNW1nY2UvckhwTE5ONzVwKzFN?=
 =?utf-8?Q?1NmXwILRJHXnqHSutjbbhM1ys0MkdXIJEdx3p1z+cL8yw?=
X-MS-Exchange-AntiSpam-MessageData-1: KQH+7fM4biFfsA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 36fb4a71-7a4f-40e2-c01d-08df5d03b7bb
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:37:45.9942 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zR5khiU5YzGJChgqTv2Igk7zJc+lXuFLzVEL6363GRgj7gCmfDwkTMCXk1aKIqmU0m3ZOEoabph/nkVmaJijsg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB028288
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CmdqInner::drain() currently loops until the message queue is empty with
no deadline. If malfunctioning GSP firmware continuously posts messages,
drain() never returns, hanging callers such as shutdown_gsp() or the GSP
event IRQ thread.

Bound drain() with a 1-second timeout and return ETIMEDOUT if messages
are still arriving past the deadline.

Suggested-by: Eliot Courtney <ecourtney@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/cmdq.rs | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/cmdq.rs b/drivers/gpu/nova-core/gsp/cmdq.rs
index 8d2b29f0e2c0..83c842f00d51 100644
--- a/drivers/gpu/nova-core/gsp/cmdq.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq.rs
@@ -533,7 +533,8 @@ fn with_inner_locked<R>(&self, f: impl FnOnce(&mut CmdqInner<'_>) -> R) -> R {
     ///
     /// # Errors
     ///
-    /// `EIO` if a message fails framing validation.
+    /// - `EIO` if a message fails framing validation.
+    /// - `ETIMEDOUT` if messages remain on the queue when the drain times out.
     pub(crate) fn drain(&self) -> Result {
         self.with_inner_locked(|inner| inner.drain())
     }
@@ -553,6 +554,9 @@ impl CmdqInner<'_> {
     /// Timeout for waiting for space on the command queue.
     const ALLOCATE_TIMEOUT: Delta = Delta::from_secs(1);
 
+    /// Timeout for draining pending messages from the message queue.
+    const DRAIN_TIMEOUT: Delta = Delta::from_secs(1);
+
     /// Allocate enough space on the command queue to store `command`, initialize it with
     /// [`CommandElement::write`], and send the command to the GSP.
     ///
@@ -741,10 +745,20 @@ fn await_msg_with<R>(
     ///
     /// # Errors
     ///
-    /// `EIO` if a message fails framing validation.
+    /// - `EIO` if a message fails framing validation.
+    /// - `ETIMEDOUT` if messages remain on the queue after [`Self::DRAIN_TIMEOUT`].
     fn drain(&mut self) -> Result {
+        let start = Instant::<Monotonic>::now();
+
         loop {
             match self.consume_element(Delta::ZERO, |message| message.log(self.dev)) {
+                Ok(()) if start.elapsed() > Self::DRAIN_TIMEOUT => {
+                    if self.gsp_mem.gspq_readable_slots() == 0 {
+                        return Ok(());
+                    }
+                    dev_err!(self.dev, "GSP receive: drain timed out\n");
+                    return Err(ETIMEDOUT);
+                }
                 Ok(()) => (),
                 // No more message pending on the queue, drain is complete.
                 Err(ETIMEDOUT) => return Ok(()),

-- 
2.56.1

