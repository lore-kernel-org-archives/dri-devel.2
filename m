Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECCF7606A332
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:39:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QduoknAI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 587B7113677;
	Fri, 18 Dec 2026 12:39:28 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011015.outbound.protection.outlook.com [52.101.57.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8BF6A113671
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:38:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CMtViuKqVavZvm39sWaved4ANn6yfAOhYmEtbr29IZWyopT8dMYrSIWMiuLok1HeLxgq4NwSjUgkL610HCCLnMJ+flav+jLl89a1w7gTPG9GPUdEyqIB9snqrtQ9D993C1PKcEIKDqTAg69fBvoQwXLl/dazWdZ8mcms4HkeOQJcWS4ZSVlhJBqC1jI2gVaQWCEqwbfeQqLZRT/UNYj+/lWS4S2TP2EunvfFslZB8DnGLaA9DQZWnaYckvoh3Yp9AbIG6aahCiB8XgTDuyrI3FhhteLu8wgRhVRfUS1R0rYXSc+q73oc8sCDhg1XkzNhB1q6C5k5qGTelJQnHloOcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=53HR5ymgcIogmX7pFudbEmMdeuR4X+ex4Mm+DUtpUH8=;
 b=TqHR5ydmUjCvNrENHFmXRrtklRe2O8rIpvZlfBXL49ND9me9mRCeIHziHdwHQy4fm/5We2tXq92ndBCN7F7UZOeEHvImBm+xckZ7va1V14RUjfzwK4YgPO4J34pKqECxMJgUg07/k3eYFf+0zo1132dDobfGPi9HjT2vfOr5Q73o6qjCkzx+2PjoH4yqOO2Bmm1X2tsaBQnKt7LdvHWa8FGwzHT6jFU5LWdAcQ58jI+pzgP2U+eRRRfrfVVgig3XKyAY6nUWbYE7mzUohobSsBrWJTu6qBWjbNMpVkC5iGc4ucOZjPDdgQdAztFLyIpIcvMOvSArsVZkJUZt3jODsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=53HR5ymgcIogmX7pFudbEmMdeuR4X+ex4Mm+DUtpUH8=;
 b=QduoknAIy7ohKxCMY1H34V8mwL5VoFCqNhTaTDiWyVjmMc9YeYSTwtJwgdFQyu85+LSpWZjip4Jisq2WCoNU22S5STkQECgG/gwUmXVKVmjWnLq0fZobWYtE/brasFjO/wuzDeVkh/ZYU1vFU4O79U52CLChMsQ0P2xNiys3MQb4JfnAzRM79JBixOADNq7ZWVrtEBy1rqfAMegSSL7u5LyK0kxsT+pfuN/riVP1lFxV1Pgf5Rs6/RQq68+zt6P6ru7Zd652uFQXtke1qo3IZ2+lH5mWTxqI41C2wqX76iI26CYXFFg1bJNV7Rw+ts71Wl32GkjPhBgq19EmF+MhPw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by LV1PR12MB028288.namprd12.prod.outlook.com (2603:10b6:408:515::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 12:38:12 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 12:38:12 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Fri, 18 Dec 2026 21:37:45 +0900
Subject: [PATCH v2 7/8] gpu: nova-core: gsp: cmdq: consume elements of
 unknown NVDM type
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-r000-followups-v2-7-208594460e07@nvidia.com>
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
X-ClientProxiedBy: TYCP286CA0336.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:38e::7) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|LV1PR12MB028288:EE_
X-MS-Office365-Filtering-Correlation-Id: c4b5d03b-2c64-440d-8207-08df5d03c737
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|10070799003|1800799024|7416014|23010399003|366016|11063799006|56012099006|22082099003|18002099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261022075727099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 37IcK5Nc40aBwuFdAO9gtspBxd3pLy6AWAugc705N/QSsxY6cEkL+Y8Tobs8lwe6P7iYHcGwW8vHlqACTowHiI0E3X61pMUxXWlIaPHqyqX1UhuA045WIihziMPCD9bPxyk4Q255rPKZyLQvZozxenaFFk5GawExw1HXAjO1S8J3sIsiQtp6uSwprXzwEr414P5xCOJVwgEaDPKvoTN0xJeIEpcE9QM23mCjlNtFU2cSq6gzjUoUuZ0jT3oa+OqWa3gF4cNxE4gfxO0vClSxG7yOuaYurhT4Rqev/nPDFWGq0dplL/XnbdL9x7c78M5kIRKFXt4XyTwple2P8cyexTaLNKTJCYuX7VgpNnrR+xAiPbuVeSE77S3bfVuf4ZtU156OH744t9rYqBFokS0tzsLJ5oXFmk3IPBIFP579tufVAs6TJC0TQc8Z+Ep2Sh4DDSSNwNvhgtdAilheYFMBoTt5wlC+wqCzu7cmQUcV7B6rdyzwR0+4mOj4t6rxuruYQ3roAssqOeHotPA3ddpXSygl/RyQAV61uL/DhyWOgLO6ZD5xOCdUqjMdidwSEOAClUQC+Rspo0HKYkSdJyEKWoa5w1xHU7rERhtBTECQygLwVOxNqoAY4rZtTM93aEJbrTdvF81g8N+NFxxLs4sS9iW1xuSsK794ywqllMn0ulQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(10070799003)(1800799024)(7416014)(23010399003)(366016)(11063799006)(56012099006)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022075727099003)(261009223027099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NVdOb01ROW5rOUgvWFRCdjFGYXh1QnZLek1WRUNYMkZoU09pWDlMUTNSRjVv?=
 =?utf-8?B?MURQZmg5Y3hIdk10SFFSNGgzTDlRR0ZPRXRjUjZ4TlUyb1RFS0piaW4rdFZv?=
 =?utf-8?B?Vk4xKzJxUkhadW9sM2kxeXhzbDZ4Y0hUVWJiZ0dmb1NqNERFV1VhRVcwUXdq?=
 =?utf-8?B?ZVJxL3NPdVhRZ1NYSElrbS84ZEU2cjBvbnllcGxjbXgrOGkreVdLVzBsOHBR?=
 =?utf-8?B?REt0a21rekYzMUhSSjcxcFJuc2xUTFV2OHNERzRQNWU3SUF0Um11empWTjNl?=
 =?utf-8?B?bUZ4S1lVV2VzSzBNb01id1VSN3AvSEdiNzRGcUNycEZlcXAzUUlVNFZwdnhH?=
 =?utf-8?B?NGEvZmU5ZlhnNzlFQ1R1TnlJdWd2SUE3TitZV3JDaVpnMmV6RE1LTEVhcExs?=
 =?utf-8?B?SUdoZG90TVN6Tk8rbmc1eU9TRm5kenFZdGhKVVJwQ0YyWEpHZ3BaejF2Qnkv?=
 =?utf-8?B?c3Nyc3ZVak5oWWJpMDdEaEkxL2R1clVaRDgyQ28xdzczSXl6QUtOaUtxRmRL?=
 =?utf-8?B?TzRGemxnNXJUY1lvTkdVN21QYUl1eHdvbTIrWkoxLzFxNXk2OWxEOFNRTERC?=
 =?utf-8?B?TTBRWWNyMm1oa0Fja0dXMlAzNGdFVWVFWkhkdExYcGtuYVExQVhrTzVsSzVs?=
 =?utf-8?B?RjY5M2owU2hGQTdvNTlPSU1HWTFCWWJUcStoUUR3QUxDYnFvRml2a3lCSC8x?=
 =?utf-8?B?YTIxcWk1Uy81UDJKV1RBOEpmbHh6dUxNM2czeUR3Mkd3NmdaV1phT3JkRW5m?=
 =?utf-8?B?UUZrT2VGUXpEM1MwaSt5bVBtdkJ2cm1ucm1YVmlqeTNMS0Z0bk5PbnFqRk1p?=
 =?utf-8?B?M3ZQUFpuSUdPb0hDOGRRNmlqOTNoRW1HTElQem1yYlVKSklIUnM0bkw5T3dE?=
 =?utf-8?B?WWM3UG9YbEV4SXcrYUMwRDVQZHBiMG92ZnYrWnRCdUp3WUZJRHJCNE9SYnl5?=
 =?utf-8?B?L3ZjVlgvWXpoUVBYaCtGdXFCVko3Ni9uNVJyVjRXSlRFejJpTm1oMmdQbGhu?=
 =?utf-8?B?bFJJRlFqbmwvck5JSHhkOWgrVFJZZnM1VWRpL3pkdzJNUTIwVFdic21UQk5i?=
 =?utf-8?B?SnZ0QlpRMXM2aHVDOTkzYXFzTTJFbUxXT1g4bkcwNDJtTURxekRkUFBpTjlq?=
 =?utf-8?B?OG9iaHRnWGxISVd3b1lRMTNSTVc5MXBJeEFxUENPYWFubnlJWlBvTlVHamxF?=
 =?utf-8?B?U1VodDFOUzdNYXBxbU5mSDJ6b0V4RzREWGE2M1VIYllQUjJGamxLbERId3Ra?=
 =?utf-8?B?eVBKY3c5RVBaZzBPNVpubFA5eFJ1TUZZWmVXbUxiSitLbVZLb1psSHMrc2Vy?=
 =?utf-8?B?NzZXeHdJTDRQTkVhY2h4VStUNDA0bFBPZ3dLWUxuUitSRSs4Qk1OM0RoYnBw?=
 =?utf-8?B?YjlhcnhTUU9NWjZUQnorUEhpQVl4cFRrMU51NElaUnJkMzlzOVlHSGdlc0tD?=
 =?utf-8?B?WUJVQm5zaWxBSGJxYm1SOUcvYlZ2M2ZjL2g1dTkzaE5CcG5hLzE4N05VZ0NM?=
 =?utf-8?B?OVQxQ0JJS1Eva1YwUUtpWUhrRlozWXNCNll3d2ZscTRhM0dsdXNzZ1grUENZ?=
 =?utf-8?B?WldZWklDbnltMVpjR3RLT0VhN3VMNDNMWFBiVjBQdXU3Q2M0Mzcvdjl6Nm1R?=
 =?utf-8?B?bll4TThxN2RnY2ZkL0xBSExkbjBsUG5QOWpGTlZDZWlHd3JZbXA2NEw4Zm8v?=
 =?utf-8?B?enh1dDA3bjR3enIxM01LMlVQNEo5aTdTdjJJdUYrcmFQelJYRXFsNFhySUt0?=
 =?utf-8?B?YVhwazEyUDliendoRnhqSjNBRzhhTC9pcVVhdEN6RjI5cDgvTktXRCsveVc5?=
 =?utf-8?B?NnpNK2Y1T2xCRm10czFEdGkvTkpzUXVjSnBDZ1BQZ25FZzFQemZJV2N6Slor?=
 =?utf-8?B?TWI5OGI0d0R6WGhzeTNOMnlOMGk0N2JsUGdCZStlUGJ2bUdQY29iZTNCSlZw?=
 =?utf-8?B?SVdvRXcwZFdmd1k1amx1cHNmYWRVdDF6c2pmV0Z2aEVtMlBmYlAzS2tHd0RM?=
 =?utf-8?B?M0ZIZklIU2dHSGR6M1lVcGUvTy9HdThqUEZwUHV3NE1VeTJrZDM1SEdFbVhH?=
 =?utf-8?B?SWxXa3VlbWJIaVVuQkNUYW84bWxhSlY0YjNBd0xFRkNrenlJK0JCVEVZZHgy?=
 =?utf-8?B?dlNqYW5UZVdiMk5JSWViRXJHUjZmOTkra0wrRUhhdmFBZEhvSmY4ZDduaTln?=
 =?utf-8?B?YzNIcnZiWnRpQmtmWnRGb1BFcjRia2JIeHlCc3lLMmNkMXN2SFY5d2ZWVi9N?=
 =?utf-8?B?eEdya2gra2RuOUhrRDk1eXhiUFhCeGc4WlpOOFI1dFdCdERUbnVGSEEvdG1D?=
 =?utf-8?B?M2grcnFTWmlDdGs1K1hPN1ZCRW40Wml2aGFSSUxmWkRLU05ybTJONGNOdmd0?=
 =?utf-8?Q?SbRWvXLN+iN6j+gDXiCVrlEt8l71g/PqOMz0oox1reQty?=
X-MS-Exchange-AntiSpam-MessageData-1: +JGto233gDVbhQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c4b5d03b-2c64-440d-8207-08df5d03c737
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:38:12.2054 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Y8SLBlKuIYMJm7eXOwdiV6kximEGp6eSUg/O/XK22cArkjI5QAFc7bPlc+Q3MmVpZFnydOJxuAjUd5+BX9cfGg==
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

An element whose framing is valid but whose NVDM type is neither RPC nor
GMC currently fails the receive with EIO and stays at the head of the
queue, which stalls it for good.

Its length is known, so log it and move past it instead. OpenRM also
moves past such elements, although silently.

Fixes: f22436b834a7 ("gpu: nova-core: switch to the r000 GSP firmware")
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 Documentation/gpu/nova/core/interrupts.rst |  6 +++---
 drivers/gpu/nova-core/gsp/cmdq.rs          | 26 ++++++++++++++------------
 drivers/gpu/nova-core/gsp/fw.rs            |  7 +++----
 3 files changed, 20 insertions(+), 19 deletions(-)

diff --git a/Documentation/gpu/nova/core/interrupts.rst b/Documentation/gpu/nova/core/interrupts.rst
index eb7aa8da8733..a6fb68b476a5 100644
--- a/Documentation/gpu/nova/core/interrupts.rst
+++ b/Documentation/gpu/nova/core/interrupts.rst
@@ -582,14 +582,14 @@ reply or an unsolicited event:
 GMC replies match on command ID and sequence number, and GMC events arriving
 during a wait go to the caller's handler; unclaimed replies are logged at
 warning level and unknown command IDs at debug level, and other GMC events are
+dropped. Elements of unsupported NVDM types are also logged at debug level and
 dropped.
 
 RPC replies match on function code and sequence number, whereas unsolicited
 events match on function code alone.
 
-The read pointer advances past every valid element, whether it matched or was
-an event. An element that fails framing or message-header validation, or
-carries an unsupported NVDM type, stays at the queue head and every later
+The read pointer advances past every element that passes framing and
+message-header validation; otherwise it stays at the queue head and every later
 receive fails with ``EIO`` until the device is reset.
 
 The polling path and the IRQ thread both read the queue under the command-queue
diff --git a/drivers/gpu/nova-core/gsp/cmdq.rs b/drivers/gpu/nova-core/gsp/cmdq.rs
index 83c842f00d51..e730353a06b7 100644
--- a/drivers/gpu/nova-core/gsp/cmdq.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq.rs
@@ -57,7 +57,10 @@
         GSP_PAGE_SHIFT,
         GSP_PAGE_SIZE, //
     },
-    mctp::NvdmType,
+    mctp::{
+        NvdmHeader,
+        NvdmType, //
+    },
 };
 
 use super::regs;
@@ -441,6 +444,8 @@ enum GspParsedMessage<'a> {
     Rpc(rpc::RpcMessage<'a>),
     /// A [GMC message](gmc::GmcMessage).
     Gmc(gmc::GmcMessage<'a>),
+    /// A message of a type that the queue does not use.
+    Other(NvdmHeader),
 }
 
 impl GspParsedMessage<'_> {
@@ -449,6 +454,9 @@ fn log(&self, dev: &device::Device) {
         match self {
             GspParsedMessage::Rpc(rpc) => rpc.log(dev),
             GspParsedMessage::Gmc(gmc) => gmc.log(dev),
+            GspParsedMessage::Other(nvdm_header) => {
+                dev_dbg!(dev, "GSP receive: ignoring {:?}\n", nvdm_header);
+            }
         }
     }
 }
@@ -668,8 +676,8 @@ fn wait_for_msg(&self, timeout: Delta) -> Result<GspMessage<'_>> {
     /// # Errors
     ///
     /// - `ETIMEDOUT` if `timeout` has elapsed before any message becomes available.
-    /// - `EIO` if a message fails framing validation or has an unsupported NVDM type. In this
-    ///   case, the read pointer does not advance and the queue is stalled. This is a fatal error.
+    /// - `EIO` if a message fails framing validation. In this case, the read pointer does not
+    ///   advance and the queue is stalled. This is a fatal error.
     ///
     /// If an error is returned, then `f` has not been called.
     ///
@@ -684,21 +692,15 @@ fn consume_element<R>(
         let elem_count = message.header.element_count();
 
         // Parse the message header according to the NVDM type.
-        let message = match message.header.nvdm_type() {
+        let nvdm_header = message.header.nvdm_header();
+        let message = match nvdm_header.nvdm_type() {
             Ok(NvdmType::RmRpc) => {
                 GspParsedMessage::Rpc(rpc::RpcMessage::parse(self.dev, message)?)
             }
             Ok(NvdmType::GmcApi) => {
                 GspParsedMessage::Gmc(gmc::GmcMessage::parse(self.dev, message)?)
             }
-            nvdm_type => {
-                dev_err!(
-                    &self.dev,
-                    "GSP receive: unexpected NVDM type {:?}\n",
-                    nvdm_type
-                );
-                return Err(EIO);
-            }
+            _ => GspParsedMessage::Other(nvdm_header),
         };
 
         let res = f(message);
diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index 2d8b99695b6e..d712d86092d3 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -618,10 +618,9 @@ pub(crate) fn element_count(&self) -> u32 {
         self.mctp_payload_size.div_ceil(cv!(GSP_PAGE_SIZE))
     }
 
-    /// Returns the NVDM type of the message following this header, or `EINVAL` if it is not a
-    /// known one.
-    pub(crate) fn nvdm_type(&self) -> Result<NvdmType> {
-        self.nvdm_header.nvdm_type()
+    /// Returns the NVDM header of the message following this header.
+    pub(crate) fn nvdm_header(&self) -> NvdmHeader {
+        self.nvdm_header
     }
 
     /// Validates the framing of the element.

-- 
2.56.1

