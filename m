Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA1A5606A682
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 04:17:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qVz8DU/O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 584E110E1E3;
	Fri,  4 Dec 2026 04:17:08 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012054.outbound.protection.outlook.com [52.101.53.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 668B910E1E3
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 04:17:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L2wZJNDMd9zJ2HAx5vEBHar5XzRKxCPmINvG5jbhgQNZtoiE99/dHi1bbCsydFQXzIQRXharuGJ2uSWIGOLAJiJOUlqN7ricQK4fQGaqseXs3Bsys/mbcc7+dES2NKZqdgOgV0nWeXF4kzzx9tVN2SirS9gf+H+E0UgW6K1HYT/yqmDOL6WqX/ZpkUiPUAEzquJ8FeTIUxWo7xSFYSyFGYBP1ZsuGwMhPSibF8PIcxQsydd/hUGHSJ4oD83p700XV0Plv77zvyfdRjc/1x8tt5NDpKxPJ/AY8TtNqDyUooDlMx4f6rkzx4GE1gDyzvnXtppKSIm7xj4K6LmGOXCk9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=x75wpKv+bUv5Gd/9TKYNWAV+ErgQKqoW8s4kiqqBZFM=;
 b=H2+BVAN+Iv69tgNA3YLVDGSLrVR1FXC8h/D2ie0jlFMLf4vFNJTl2anJSYdV4zy9rCkuS79FO0V5txDPex+Pts0AdFN3vb4c2/cuBbvwKuqZBFSMx/fZ0CzJz7Cz/xpW8xzTSSlEVphhiv3POalv39s4uO8zKZowsf8PZDNgs+P3W/EhtMENTWXHrm+RjJtzJ5J8oTZTp+3ujnJuofihj7H9Wyyduk1Y1wNXHfj6mhKy1xzt/rX0NCGojJXkEENbsQNfLh9wzvjDt9Y4QDfpHynh2DkOcUmYfNWOUj5tFsp8Ye0iGpkiFs3m+8wnrP/tfno5cEbFak0yv33MKmi/Kg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=x75wpKv+bUv5Gd/9TKYNWAV+ErgQKqoW8s4kiqqBZFM=;
 b=qVz8DU/Oiok0hFf+L3UAmi/iKFAOFWTLybtUS+Ea8Stqr/DDWymZhU+ht7XHUbFjwnHKtBJJQJKdu9xpi5vO/tOHN47IMZeAQFwQww7HqId8//2zV9MBfeM4ps/kNCo33eUKRG1s/T5Lz13LQgVVyXeZtoxb36kYs9tBUJLxceX7lGi1TLz2zlLzlDEmC5yqQIwebAOaVmFqHCdcgdo1KQfHkDSxJQmdK2mgdOY1rWgMtvaKaUquPHI4mPhjOj4LnxIF+Egg+VylyxtOX0noJjiNhFulMPBs5XyNhcQlacSezRz+Is0iCGvQ4TXk/9zxigbjcq6RYKmZDToqYk+96A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by DS7PR12MB6311.namprd12.prod.outlook.com (2603:10b6:8:94::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 04:16:43 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 04:16:43 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Fri, 04 Dec 2026 13:16:29 +0900
Subject: [PATCH 4/5] gpu: nova-core: gsp: cmdq: consume elements of unknown
 NVDM type
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-r000-followups-v1-4-17164ae87e31@nvidia.com>
References: <20261204-r000-followups-v1-0-17164ae87e31@nvidia.com>
In-Reply-To: <20261204-r000-followups-v1-0-17164ae87e31@nvidia.com>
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
X-ClientProxiedBy: TY6P286CA0036.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:3b7::10) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|DS7PR12MB6311:EE_
X-MS-Office365-Filtering-Correlation-Id: 2b2d63dc-2eb8-4e9f-56e3-08df51bd66f4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|10070799003|23010399003|1800799024|366016|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261022105027099003|261021123027099003|261028144727099003|261102123227099003|261022075727099003|261026140227099003|261026121527099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: 0s2TjkAZgeKXghRiXQcY3kklUzqMzr/vUjpZcdCXJgLLXZrpgeu9x9obdXfqnggoFbspuOOjr8XpAFp6Lf5VhNbffpmCLLvTQyaK3Yvf+6oQFuLhy7BN99X9jEpICNoONSqcxS8RByAUKuwZmdfKlXemgvGy6si+zl/6O7B1uQFbAsCTWDfCf9CaaCybGTeXQu8/gGIsIe4FOBL4/uRWASBUOgIppkNMEeVug3YmZeO14ZNG56SFIvdCO+TCeR8+tlkBHIMxsY3iXL3tLIMwODVD8ZR1ezGCWAJxZ9ZTtoMYjCuEZa+EjH+fp9ID7g/md7TQaBg/64QDoP9vgCUNqIjb4Qv2h+xbBJ38DXhe9rV0RlloGsGEmZ/01t/S945kDRVUWYgj72cgMuSrqRN6k0G6XDQppIlJjvO6eU5S+PTL3phJ1+mw7BoQdNX1YnZcnKQxq9/+M+6l4XITMZRC8lH3B9BT5yyIwe91nZQiNMxTRIPkwLKy8nCc+GrRdibK2zaYF7YKuKeR+kmkViL/ksN3V8nRmZkH1jMZJ9WEyGAzqVLR35v0BURRNJGJDmIiApOrzdu5Mda/Pf+zshH2iI1UrMBECggwbw1kSC9uGHO95Ky8TCxZqZV4v1ZvkUuv7ocL19TvGxBSd2/i9JQKMkeOtB2ADMcIeqKOnnsshwE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(10070799003)(23010399003)(1800799024)(366016)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261021123027099003)(261028144727099003)(261102123227099003)(261022075727099003)(261026140227099003)(261026121527099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?T2tuVHBwakE3UzNwRURUd2xpcU9kTStvbDZMMFhDUHNkNHpFS3E0WFlydnZv?=
 =?utf-8?B?S1ptcmg2bksrSitOdnluNU03VTJhNmk3dWhGVldsK2JzK0h1OVhIOHMwYzcr?=
 =?utf-8?B?RkNJQXJKL0NZTXdtYXZJSk9jQUdHZ1RlOGZQTUNCNVUveE1UTXdkSUpLaHAy?=
 =?utf-8?B?dHFHVllDd2ZTQkM0ck91QWthdTJ6aVo4aVJ1d1dVUkdXUlB4L3VzQjlpaDlq?=
 =?utf-8?B?MW9kUnpVMExTUnFnWU1OODI1MGV6UGtJbUtKOHA0ZWJ2NFFURklMc3FQWHJi?=
 =?utf-8?B?WDh3Z08yTkJXVE0wTjVnVzZkTHhqZGNUNHlVQkh5Q1NlVEl4UThyZW12aktP?=
 =?utf-8?B?bEsrK0RnWUsxdjA2bkU5dlFRRnFpRWgvWVBweXVXdGpJcFU2K0dvYk1NYUd3?=
 =?utf-8?B?Z1BmK0hNWUh1ejB1cXQvbm00TUprYmJnSzFzSmRqa1o3MkZ4YmhxdnVqUlhn?=
 =?utf-8?B?MEs5RUtCYTNiWE1QbEQ2RkNZNWY4Q00rNTF0NXY1VlNYSVRxdDFnQkdnWlI2?=
 =?utf-8?B?SzRCVHhVelAxN205U0xvOHU2eG5nellIZDk4ZXBsOTkwZk9IWnBOdjNSK3Q1?=
 =?utf-8?B?emc0S3ZCR0ZFeDFaRXY2SjA2TnRMZE1CUmREUW13VHROVTR1UG1YTkNTR2l1?=
 =?utf-8?B?RDk0Ry9pWXBscXN5VFMyZjJPZ243R1MvZytLMEl6UTAvOGd0U3kxcUNFcUN4?=
 =?utf-8?B?bHdsQ2tSNzAzYU9JMVFmSnZXMmZmY3gyRzlWZS9ZZDhqcDVKZElobFZrZiti?=
 =?utf-8?B?YW8xL0o4WXBlYjJXNE11ajVVa0FsVVlQUjlVbmlYUmNEczhhTHU0emJPT1d1?=
 =?utf-8?B?b0prcWViRXNsb0dZclEwOEpWNDJqb3dHZm5ESUtwODVxMGloQlljcTJGdnR3?=
 =?utf-8?B?UFNiSWw4L0lwTDZtTU5kQTZXQTNVcFFvNTZQZFNYMTBtUFE2VnhrTTQ5ZkVR?=
 =?utf-8?B?NVJidVQrcUJYcmhLaVV6SjFuZk9ISGRrTDVjR2hBNEJpR1ZQVDZhN1RmVlhH?=
 =?utf-8?B?SlVDaDZhZFBSN0JlZlVZVncvUVZNNzgzU0pNVkxlVTNId2xIYlh3OEZXbFpT?=
 =?utf-8?B?RWtRRE1KNk5La0ZweDlueFdmSkpZMWFaRXgxWFA3RldPRmxMZFhtSUJmZDF4?=
 =?utf-8?B?YVN3VmczcElwa1FRQ003NXdIZXdVWnM2OTFXVnczQmZ5cUk2dC9nMmtuYVhm?=
 =?utf-8?B?MzhYNjBISEZqSnV3WnhYa3pFdmNmaGpEdXo3aURZaitOTDZoeWlyeW96d2dx?=
 =?utf-8?B?M0MraVJ5UzhFNTdOeGhRa0F2WnphK25hb3VrMUszMDhrRGVPS2FRY3ErNDZz?=
 =?utf-8?B?K0NESVZQYU1oRUVKUTI2MVcyQU5mbUVsdFVOS1g5cnUva0dyd0ttdjVodkV5?=
 =?utf-8?B?ZCtYZjNFOVFhYXUrUTBGbDFnVG5UdXMxK0k2M2xKcmdFWGNwNVFFNTlGQVBD?=
 =?utf-8?B?a0tpMENkY3hxbVllUWdWaUdGaC9nbFFtQlloNkRzY3YxV2ZvUDlCZ2NyVGx0?=
 =?utf-8?B?bEZLVGJMZk1LSWFvbGRZRmx6R2tVclRucm9mazMyRWlEcWhKa2M1ZWU0U3lv?=
 =?utf-8?B?MDZ0ODBzUlcrWFQrbFhxY3dTWExDQ2RBb3liNEFheG41OFd0VHcrMU5GeUVy?=
 =?utf-8?B?azJDOHZ4cWNHYnZrNlJIQStVaml2VzVtYU4vSzFSRVpYamluZmR6VERsejUv?=
 =?utf-8?B?bE9rcVVYTVJpc2s3UDBEaEpOWG5kd1l1MGdTNzFUU3FsVEt6OEI4T05oempP?=
 =?utf-8?B?czFHQ2V0Ry9HTWIxTEpYZU11b1pCWUhDOER5V0doQi95VGEzTm1iekkwOUZv?=
 =?utf-8?B?ZDJWTkpHNUFBT0FTRllEcEN5Y2xIcEd2K1FiN21oTnZ6M1hCQUs4bFRsRlFZ?=
 =?utf-8?B?Q1RBTytLTWRMWHY2eUgzQzZZRG1kbXZIRTMzSXhJa1paSkZxcHNwNlZZYTBz?=
 =?utf-8?B?SW5jeDN2dUJSK21qb3N3WFVqdXdyelUwNUl6bDZFMDRrTHVibHlpcVpNTjQv?=
 =?utf-8?B?S1BOdDNpQUNySzZzekZHSUkxbVdONlM2bU5SUk40K25nNHVLQklEUG1FYzV3?=
 =?utf-8?B?ZVd0TVhXeWxQbk5GanBJckx6QXlEMU94dGI5QTNHOVpkbmxlc0ZDR2lFMlN0?=
 =?utf-8?B?eFk2ZjdWSWRPeDc2R051Q2JIT1VmNmw3Z0ZnWjE0bDJ2a1dIZTQ4NXNqcjU1?=
 =?utf-8?B?blBRNGFmUjgvOFJOTlh5S29HY2t6SEZtNGhPRU9LNGVVemRiaDZpcGdqZUx1?=
 =?utf-8?B?Q0NMcTBXMWwvYW9MYS95aDI5REszS0cwOXNwa2tUSkMzUjlzUVVkTEV5Vy9U?=
 =?utf-8?B?ODdka2NrekZiN0N1TjIxcENXeUxpMFJxYVZFZG9RVXhaVnpSY0JaT3Jia1Fm?=
 =?utf-8?Q?ZPb89PqQ47+5VfN7eIuqzBVdEBzbffR8FIJ7S1hePWXnE?=
X-MS-Exchange-AntiSpam-MessageData-1: kwVT+sHssfbmtg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b2d63dc-2eb8-4e9f-56e3-08df51bd66f4
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:16:42.9966 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aKwme7pWJxspT2620CbEKaR4mfu3ZXEWUnyd1bSABjujiNIKcOlcvj8d9kcEVmkMRHtGSkV+NSKBHTiLRDyszQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6311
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An element whose framing is valid but whose NVDM type is neither RPC nor
GMC currently fails the receive with EIO and stays at the head of the
queue, which stalls it for good.

Its length is known, so log it and move past it instead, as OpenRM does.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 Documentation/gpu/nova/core/interrupts.rst |  8 ++++----
 drivers/gpu/nova-core/gsp/cmdq.rs          | 24 ++++++++++++------------
 drivers/gpu/nova-core/gsp/fw.rs            |  5 +++++
 3 files changed, 21 insertions(+), 16 deletions(-)

diff --git a/Documentation/gpu/nova/core/interrupts.rst b/Documentation/gpu/nova/core/interrupts.rst
index a155c0532cfc..bb3509f636a3 100644
--- a/Documentation/gpu/nova/core/interrupts.rst
+++ b/Documentation/gpu/nova/core/interrupts.rst
@@ -581,16 +581,16 @@ reply or an unsolicited event:
 
 GMC replies match on command ID and sequence number, and GMC events arriving
 during a wait go to the caller's handler; unclaimed replies and unknown command
-IDs are logged at warning level, and other GMC events are dropped.
+IDs are logged at warning level, and other GMC events are dropped. Elements of
+unsupported NVDM types are also logged at warning level and dropped.
 
 A command's reply must carry the RPC sequence number that nova-core wrote into
 the command, as well as its function code to be considered a reply to that
 command. An unsolicited event answers no command, so a caller awaiting one
 matches on the function code alone.
 
-The read pointer advances past every valid element, whether it matched or was
-an event. An element that fails framing or message-header validation, or
-carries an unsupported NVDM type, stays at the queue head and every later
+The read pointer advances past every element that passes framing and
+message-header validation; otherwise it stays at the queue head and every later
 receive fails with ``EIO`` until the device is reset.
 
 The polling path and the IRQ thread both read the queue under the command-queue
diff --git a/drivers/gpu/nova-core/gsp/cmdq.rs b/drivers/gpu/nova-core/gsp/cmdq.rs
index f6bede6a77e7..f526558d4d59 100644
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
     num, //
 };
 
@@ -432,6 +435,8 @@ enum GspParsedMessage<'a> {
     Rpc(rpc::RpcMessage<'a>),
     /// A [GMC message](gmc::GmcMessage).
     Gmc(gmc::GmcMessage<'a>),
+    /// A message of a type that the queue does not use.
+    Other(NvdmHeader),
 }
 
 impl GspParsedMessage<'_> {
@@ -440,6 +445,9 @@ fn log(&self, dev: &device::Device) {
         match self {
             GspParsedMessage::Rpc(rpc) => rpc.log(dev),
             GspParsedMessage::Gmc(gmc) => gmc.log(dev),
+            GspParsedMessage::Other(nvdm_header) => {
+                dev_warn!(dev, "GSP receive: ignoring {:?}\n", nvdm_header);
+            }
         }
     }
 }
@@ -645,9 +653,8 @@ fn wait_for_msg(&self, timeout: Delta) -> Result<GspMessage<'_>> {
     /// # Errors
     ///
     /// - `ETIMEDOUT` if `timeout` has elapsed before any message becomes available.
-    /// - `EIO` if a message fails framing validation, or carries an NVDM type that the queue does
-    ///   not use. In this case, the read pointer does not advance and the queue is stalled. This
-    ///   is a fatal error.
+    /// - `EIO` if a message fails framing validation. In this case, the read pointer does not
+    ///   advance and the queue is stalled. This is a fatal error.
     ///
     /// If an error is returned, then `f` has not been called.
     ///
@@ -669,14 +676,7 @@ fn consume_element<R>(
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
+            _ => GspParsedMessage::Other(message.header.nvdm_header()),
         };
 
         let res = f(message);
diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index a576fc86708c..5fd8cff209df 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -665,6 +665,11 @@ pub(crate) fn element_count(&self) -> u32 {
         self.mctp_payload_size.div_ceil(cv!(GSP_PAGE_SIZE))
     }
 
+    /// Returns the NVDM header of the message following this header.
+    pub(crate) fn nvdm_header(&self) -> NvdmHeader {
+        self.nvdm_header
+    }
+
     /// Returns the NVDM type of the message following this header, or `EINVAL` if it is not a
     /// known one.
     pub(crate) fn nvdm_type(&self) -> Result<NvdmType> {

-- 
2.56.1

