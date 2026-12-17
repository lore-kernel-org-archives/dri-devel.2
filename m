Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5704E606A6AC
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:36:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ni79ILSn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B7A8A112DFC;
	Thu, 17 Dec 2026 08:36:01 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010061.outbound.protection.outlook.com [52.101.56.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7178C112DED
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 08:35:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QAuJ+Ht9/KUbCp4Ro5cvJP60ioU3ingLTGX5JfNuGpQuAz/2vf+ag66M/ILSzBl0E8DZP0Qi45XUhAVVgdNuTNhBwzJef5cS1cEvq8yr8RBRSFHe0Z81JGFt3nKbkDplmxKeOaeiisLzt1OpWtYjVjpqaRseNtLVByMVekpd5BsgqzUwbS46/OC1lBY/Xg/EZ9/DnMhxskNGETlrJg5rk6IywMDTvOYCyFNTJWspL4+Uue2TVr8NGOw65OUv7BLfhTxvSRwjxleYbmzugEe7/ELANqFP4vBE2FWg0+IaayepXFcgAlLy0RyiOFRAW9rS1RwlU6wkPnvBeaGvtIfTlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Sp8JAXgTgYwHOYVzG+IcUmRt9BbuGJPzVspRVdZEH3s=;
 b=DlnfShAQdZSBJgUVRr7wBi9/V5+Nel9c8AwKpLDskwFuGFzrCnA/y512Hjr7KjlkE25xo0w0c+0RCeT14Fa414cWEpgXfDFi0789ToMjY9Jc8WVmmt7rziYrq62yHlAJn5JqT0ZGPw6gTRxy8idL9mAZ7CITVQO519pqERHm3hZwBvIOZyp+BnAxVf8iUWDjPOufA839aXaDly6hBWvwUXelieQUeT0bXEamUtLNWfZ7X0CI7cNIo2iKvki8dXLxGl/EMKbEfhAAGZ3357rJwXlejlajW/xyGD98wLyJtT/FmP2dg4p0v68u9SrQ2ie0WiOEs/RhKpMsbk2/UfAu9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Sp8JAXgTgYwHOYVzG+IcUmRt9BbuGJPzVspRVdZEH3s=;
 b=ni79ILSnkDPPyHMClAT5kpTUKYZATwgTBKftB5Bv0omldG3XXizwHBApMrPPveL632kZozrx78x6n/2kJnG3gm+zMxUgPgEHvIOeTYf0sdQeQEJ7hMf11wnj4wWPglZe2CiIDlBvjzYH5UnJIRWWlF3iQ1nYnT0M/FNNFYkoEAR3PnsXc3Kzndg96F1Q1mVs+jN16y4XngcLfUyuXg6eMC0lukaanFFJQTFBk0xed4B2llsADRHjiuxFOpcI8e04u1tm+n6YOUTZMxErPjqTGI09qlMlhvZwXBqMuMHe6Aoui0+544sLdm1hsc6pcgit5L6/o9KmtgcRBO4NNxiAzQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by SA1PR12MB7247.namprd12.prod.outlook.com (2603:10b6:806:2bb::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 08:35:34 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 08:35:33 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Thu, 17 Dec 2026 17:34:43 +0900
Subject: [PATCH v4 17/18] gpu: nova-core: gsp: delete the r570 RPC commands
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-b4-r000-switch-v4-17-5bdb5cfe3d4a@nvidia.com>
References: <20261217-b4-r000-switch-v4-0-5bdb5cfe3d4a@nvidia.com>
In-Reply-To: <20261217-b4-r000-switch-v4-0-5bdb5cfe3d4a@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 Alok Kumar <alkumar@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TYCPR01CA0142.jpnprd01.prod.outlook.com
 (2603:1096:400:2b7::11) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|SA1PR12MB7247:EE_
X-MS-Office365-Filtering-Correlation-Id: 76898466-ee53-4171-cd0c-08df5c18b6e0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|10070799003|1800799024|376014|23010399003|366016|56012099006|11063799006|261009223027099003|6133799003|3023799007|921020|22082099003|18002099003|261102123227099003|261022075727099003|261022113327099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: PG45S6A5cuhgIwfh2bWGwurCs6czOZTKWkQyH+APmB4TP82D6JuF3XbCATkZ7I3Rz0MV4+wCqkcBHY8BiGX6dRhO67vLdJOMVYgcRkmc/J9pXVffUggX5r7xlSU6auSv538+23UvIyImQvgwKiyG7YVozKaUdrYy9C8YAM/9/EIv5ji4kpOifpT2kWcPzU9LhBCHhUaJZfvzQp+E4RxoePnFLlIBEpWROOLDrQ+LzCfLAdc9nh2GWvkXqvUr/jonEyJyYWi1MJT0pv0SP4fC9jc6MBH/0rdRdRj292xsxlmV5IWR9lHz1ULcebNMCYlzWUzJBZmUa7t5I+Ql+tMdQH1CjcZ7qd2X7E/SkBHGso3sbtjSHnna23ndZUmJ382qCQLL0946qNLV4FWn9WEGkmM8EM7jzp8hJ/q0Wc9WEvbhXQVKo7Xy5LOSONEUEOT6Tvu7SxY72vbceEM/gpStunOgYH4bFAgiOZFs9uqbklYURlrHTmEep6gu+ybYzL0+PANYpOU1+arpEF3LsrfIcEi1LbopMpypjSg7nDF43sD+EU8R+JMzyqN7u6vNMe2ThZktUkJkNyo9NTm7jn7fRJDLVK/CK4uRQz8O1wtCQkTkOWnM0Vdw2RPIb4bFG1SlJLryt0FBtTyi4w2OMvh0Ul8gtFESn4AfsrAbfnqQ3bjdizIH9vCQuDR/BqdjyZ1PxUunFx4jLcZdQi15heimWQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(10070799003)(1800799024)(376014)(23010399003)(366016)(56012099006)(11063799006)(261009223027099003)(6133799003)(3023799007)(921020)(22082099003)(18002099003)(261102123227099003)(261022075727099003)(261022113327099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?b2Qxbk8wSWtQZThFNmNvTVB2SmE0ODB2REdQU3krQUQxcDFVUmluakpkTFI3?=
 =?utf-8?B?RHZBUlNnSkdJeCttZklSZDBSNXNDN2pnVzZ5NmwxcXY5bWdTQWlPTGN5c2Zr?=
 =?utf-8?B?bW9Ba0s3bDRjN1VkRzE0Vi9iN2VlbTVOaFRnVEhFRUVnbnRrbm9ld1R5ZE9s?=
 =?utf-8?B?ZnA2QnRIT3lldlZmYVFpQndtT2NUdHBLTldVdGJmVWZ4VmJ4cDNkbmdHN2dK?=
 =?utf-8?B?VkVHTVpRd3RSVkhoSVdSbThIZ282eFMyM0xwR1NHOVFJNXJKZGZzaWxGYmJ1?=
 =?utf-8?B?a1dxcGhGUERHYWN6QVFDczN1a3FKbkNnK3RTSW9wZ1Jtc0FmQ3lTL3drSmc5?=
 =?utf-8?B?bVc4Q2t1bE9LRTZFUVFhdWh6MTFaeDl4YXAxdmdQM0tFV1dIVjVUOG83TmZL?=
 =?utf-8?B?NjZuMGVNMit6akJodlJhVEhjNUZ6WHUrOGJVVFYzR2ovSEpodGdJZTRDLzE2?=
 =?utf-8?B?NVlFWnI1ZjlrUnZaWnFLR0NOczdKSmhvcXRMMzVLdVdnNXJQcHlWNDh2ZXEz?=
 =?utf-8?B?UjZJUXdzSElOQmY4SU9Uc0NDemwvcDhVQWhlcG9HZG52aFB5LzlmWWVhaUpW?=
 =?utf-8?B?a0dGUTJiUnRpWVg1NFVyNEFzdXM4RVFEaTBSMjVUejgvd1oyb0lBSHlrRUF2?=
 =?utf-8?B?ZkJVNVdHbERJaGJ2TGFxbXFYcW4weDdVL08zbnVIVVVJT2RlbmhYbE9PNE9n?=
 =?utf-8?B?N2JLbTBLMUo5ZU5KNzVUY25CY3ZuZzIvWWpjc0xDOFZ5ZXdTY0wwMTN2VGdo?=
 =?utf-8?B?WU1OS3pablBpN3FEOEtiaGhCaDYyM3hoWHpNSzRCMGY3aVFicFZrRGs0Z1d0?=
 =?utf-8?B?T3c2Q0ZYdUFmSWpaUWlhcmpNRFJKMkdXVnNJd3c0WlFXUGIvbGFQeFBOZnVv?=
 =?utf-8?B?SDF3dTVuaGNpL3pUSFY5S3B2d1FGaG1YOG1BM295OW5WT0dSSTlDa1I4OHYz?=
 =?utf-8?B?TGc1Z29td3dlK2VIMUhBNFN2TGpvWDRxOWRqdUZGQzVHTUI1N2xQUEk1eG1h?=
 =?utf-8?B?c051WGdMRExVTlowcHdvaGhYOWlmNkdyYS9NWFhwWG1DQWRCOG9icjFJeFdX?=
 =?utf-8?B?Y1lsT2lZRTY5Q1RXaDNRbW8xOGdTVWNDWGNraDNFSm56UE1ya1hIS2VDNldj?=
 =?utf-8?B?dG40RGVMTlZacDhqMFNIZlQ3Yjl1b2ppTzh1WHhOMzZjOEt3OU1BUFpQbnp0?=
 =?utf-8?B?REQ0aHZXTlZrN1NlTzdPK3lORUd6OE9MRm4wbjZUWm5ENDMvNGcxNmdNSGVj?=
 =?utf-8?B?SjBVcnRJR05zMmhCbU5oVTlxZFJaZGk1ZHdiaVNPSnc4WG80ekZhbThwSFB4?=
 =?utf-8?B?R0JScjlNaVprWlBsRVUxSDZqUTVYcTVaU0dicGJJRWxaWW9GTWRoK0RDTG1S?=
 =?utf-8?B?S3ZGeThPL1AwOW5xQnJwMytoUllNZzFxWW1CZHlnMk56Y082ajM2cURHemxY?=
 =?utf-8?B?ekZMU0Y5MUg3Z2h1T250VC9ZTnlDMGpXaE4vSXRXdHVPdjVpeTROMm1lNlc2?=
 =?utf-8?B?SXZBb0M2clQ4cGpXdnVzWmNpNFExdFd6TCt0VkFMelBIZDB6V1doTk5wREFt?=
 =?utf-8?B?TmIyeTdDL2UyVWlPU3lqejZGRGtHb0RNVERudXg1T2FadUt1RCsrWCsrdUJ0?=
 =?utf-8?B?NVZiV0VHVEZRcVBrZDVwYXZDNEVuVTIxMFpqTzVhTUx4MnJyUTF1c3I4cm5D?=
 =?utf-8?B?c01MdGhydmNwZGE5dnQ2Ukk5MFh3VVhwdUVXMEVCOHo5TGNpQXFLS2hVMHhY?=
 =?utf-8?B?THVzZmVlRUtqMWNYK2UvZ1hFdWJxeVp0TXJSd1VvaEVpcDRhQi9PLzVOektV?=
 =?utf-8?B?cUw5dWIwbEYvUDU3ME9rUUFQd0NhT0t2VmVISGljMnl0T0pSYjlrb1pKNmZr?=
 =?utf-8?B?anA2cnhoTGh2UkdmUFNpL1VzK0w5bWQxalhXQXZDNWlHbFFmZ1ovcjBJR3RC?=
 =?utf-8?B?R09hMng2empaNEJ2WWkxc0xIQzdhRDBFNElaenJpMFRsYmRacEpIdXRqTExp?=
 =?utf-8?B?Yi9rWjBNR3ZJUXdkMXFSb3pnK2dXeVBZRUFEWjkyWEtaK2VERGFabzV3Yjhx?=
 =?utf-8?B?ZzkvTU9qSytIRDRXUkxNRVkxWjNBV0tXendycURoYThpNzZzeW4wS0RQRFE4?=
 =?utf-8?B?TUYzVTQvRVpva1V3bVV5MFpVUitzUzQvdDFKVW41U0kyaXRXVU1TS1JnQTVL?=
 =?utf-8?B?QXZlZnk3RWkvM1A5YWlsRjZYTWlNOVhhbTJpMDhpVUJnNWtzaEZSSmphSFlQ?=
 =?utf-8?B?Mm5sOTJ5STE1RTYxc1lDL0hWNGtSYXVNdER3V05OOWJVeGNXaVltTjVZQnZp?=
 =?utf-8?B?NjE4WVh2QzFvMHRGQkh3Y1BTeHA4TUNhQlFuNHZvQ2dIUUpiVitIY3dKaVdj?=
 =?utf-8?Q?oF9j2CiaVDtDyrXxNO719hFXDPbpwI4VXWxTIqRhBZZLt?=
X-MS-Exchange-AntiSpam-MessageData-1: 8RNtNgIANV9t6w==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 76898466-ee53-4171-cd0c-08df5c18b6e0
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:35:32.9216 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uj32NlEpVDvYPcgiGSmoS7FxzhEswi0+ItxuwRjrLDCvD3kSuqshrMuFzggRCKxfi22wkxjoC7BCCjrFlCyWQA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7247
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

From: John Hubbard <jhubbard@nvidia.com>

With the switch to the r000 GSP firmware, the GSP_INIT and GSP_SUSPEND
GMC commands replaced the four RPC commands that the r570 boot and
shutdown paths sent (SetSystemInfo, SetRegistry, GetGspStaticInfo and
UnloadingGuestDriver), and the reply to GSP_INIT replaced the init-done
event.

Delete the unused r570 RPC commands module and its firmware payload
wrappers.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/gsp/commands.rs     |   2 -
 drivers/gpu/nova-core/gsp/commands/rpc.rs | 285 ------------------------------
 drivers/gpu/nova-core/gsp/fw/commands.rs  | 252 +-------------------------
 3 files changed, 3 insertions(+), 536 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/commands.rs b/drivers/gpu/nova-core/gsp/commands.rs
index df920e3d8322..cf522a90eae4 100644
--- a/drivers/gpu/nova-core/gsp/commands.rs
+++ b/drivers/gpu/nova-core/gsp/commands.rs
@@ -2,8 +2,6 @@
 // SPDX-FileCopyrightText: Copyright (c) 2025-2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
 
 pub(crate) mod gmc;
-#[expect(dead_code)]
-pub(crate) mod rpc;
 
 use core::{
     ffi::FromBytesUntilNulError,
diff --git a/drivers/gpu/nova-core/gsp/commands/rpc.rs b/drivers/gpu/nova-core/gsp/commands/rpc.rs
deleted file mode 100644
index 084214d69f1f..000000000000
--- a/drivers/gpu/nova-core/gsp/commands/rpc.rs
+++ /dev/null
@@ -1,285 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-// SPDX-FileCopyrightText: Copyright (c) 2025-2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
-
-use core::{
-    array,
-    convert::Infallible, //
-};
-
-use kernel::{
-    device,
-    pci,
-    prelude::*,
-    transmute::{
-        AsBytes,
-        FromBytes, //
-    }, //
-};
-
-use crate::{
-    gpu::Chipset,
-    gsp::{
-        cmdq::{
-            rpc::{
-                CommandToGsp,
-                MessageFromGsp, //
-            },
-            Cmdq,
-            NoReply, //
-        },
-        commands::{
-            GspStaticInfo,
-            PowerStateLevel, //
-        },
-        fw::{
-            self,
-            MsgFunction, //
-        },
-    },
-    sbuffer::SBufferIter,
-    vgpu::VgpuState, //
-};
-
-/// The `GspSetSystemInfo` command.
-pub(crate) struct SetSystemInfo<'a> {
-    pdev: &'a pci::Device<device::Bound>,
-    chipset: Chipset,
-    vgpu_state: VgpuState,
-}
-
-impl<'a> SetSystemInfo<'a> {
-    /// Creates a new `GspSetSystemInfo` command using the parameters of `pdev`.
-    pub(crate) fn new(
-        pdev: &'a pci::Device<device::Bound>,
-        chipset: Chipset,
-        vgpu_state: VgpuState,
-    ) -> Self {
-        Self {
-            pdev,
-            chipset,
-            vgpu_state,
-        }
-    }
-}
-
-impl<'a> CommandToGsp for SetSystemInfo<'a> {
-    const FUNCTION: MsgFunction = MsgFunction::GspSetSystemInfo;
-    type Command = fw::commands::GspSetSystemInfo;
-    type Reply = NoReply;
-    type InitError = Error;
-
-    fn init(&self) -> impl Init<Self::Command, Self::InitError> {
-        Self::Command::init(self.pdev, self.chipset, self.vgpu_state)
-    }
-}
-
-struct RegistryEntry {
-    key: &'static str,
-    value: u32,
-}
-
-/// The `SetRegistry` command.
-pub(crate) struct SetRegistry {
-    entries: KVec<RegistryEntry>,
-}
-
-impl SetRegistry {
-    /// Creates a new `SetRegistry` command, using a set of hardcoded entries.
-    pub(crate) fn new(vgpu_state: VgpuState) -> Result<Self> {
-        let mut entries = KVec::new();
-
-        // RMSecBusResetEnable - enables PCI secondary bus reset
-        entries.push(
-            RegistryEntry {
-                key: "RMSecBusResetEnable",
-                value: 1,
-            },
-            GFP_KERNEL,
-        )?;
-
-        // RMForcePcieConfigSave - forces GSP-RM to preserve PCI configuration registers on
-        // any PCI reset.
-        entries.push(
-            RegistryEntry {
-                key: "RMForcePcieConfigSave",
-                value: 1,
-            },
-            GFP_KERNEL,
-        )?;
-
-        // RMDevidCheckIgnore - allows GSP-RM to boot even if the PCI dev ID is not found
-        // in the internal product name database.
-        entries.push(
-            RegistryEntry {
-                key: "RMDevidCheckIgnore",
-                value: 1,
-            },
-            GFP_KERNEL,
-        )?;
-
-        if matches!(vgpu_state, VgpuState::Enabled { .. }) {
-            // RMSetSriovMode - required when vGPU is enabled.
-            entries.push(
-                RegistryEntry {
-                    key: "RMSetSriovMode",
-                    value: 1,
-                },
-                GFP_KERNEL,
-            )?;
-        }
-
-        Ok(Self { entries })
-    }
-}
-
-impl CommandToGsp for SetRegistry {
-    const FUNCTION: MsgFunction = MsgFunction::SetRegistry;
-    type Command = fw::commands::PackedRegistryTable;
-    type Reply = NoReply;
-    type InitError = Infallible;
-
-    fn init(&self) -> impl Init<Self::Command, Self::InitError> {
-        Self::Command::init(self.entries.len() as u32, self.size() as u32)
-    }
-
-    fn variable_payload_len(&self) -> usize {
-        let mut key_size = 0;
-        for entry in self.entries.iter() {
-            key_size += entry.key.len() + 1; // +1 for NULL terminator
-        }
-        self.entries.len() * size_of::<fw::commands::PackedRegistryEntry>() + key_size
-    }
-
-    fn init_variable_payload(
-        &self,
-        dst: &mut SBufferIter<core::array::IntoIter<&mut [u8], 2>>,
-    ) -> Result {
-        let string_data_start_offset = size_of::<Self::Command>()
-            + self.entries.len() * size_of::<fw::commands::PackedRegistryEntry>();
-
-        // Array for string data.
-        let mut string_data = KVec::new();
-
-        for entry in self.entries.iter() {
-            dst.write_all(
-                fw::commands::PackedRegistryEntry::new(
-                    (string_data_start_offset + string_data.len()) as u32,
-                    entry.value,
-                )
-                .as_bytes(),
-            )?;
-
-            let key_bytes = entry.key.as_bytes();
-            string_data.extend_from_slice(key_bytes, GFP_KERNEL)?;
-            string_data.push(0, GFP_KERNEL)?;
-        }
-
-        dst.write_all(string_data.as_slice())
-    }
-}
-
-/// Message type for GSP initialization done notification.
-struct GspInitDone;
-
-// SAFETY: `GspInitDone` is a zero-sized type with no bytes, therefore it
-// trivially has no uninitialized bytes.
-unsafe impl FromBytes for GspInitDone {}
-
-impl MessageFromGsp for GspInitDone {
-    const FUNCTION: MsgFunction = MsgFunction::GspInitDone;
-    type InitError = Infallible;
-    type Message = ();
-
-    fn read(
-        _msg: &Self::Message,
-        _sbuffer: &mut SBufferIter<array::IntoIter<&[u8], 2>>,
-    ) -> Result<Self, Self::InitError> {
-        Ok(GspInitDone)
-    }
-}
-
-/// Waits for GSP initialization to complete.
-pub(crate) fn wait_gsp_init_done(cmdq: &Cmdq<'_>) -> Result {
-    cmdq.await_rpc_msg::<GspInitDone>().map(|_| ())
-}
-
-/// The `GetGspStaticInfo` command.
-pub(crate) struct GetGspStaticInfo;
-
-impl CommandToGsp for GetGspStaticInfo {
-    const FUNCTION: MsgFunction = MsgFunction::GetGspStaticInfo;
-    type Command = fw::commands::GspStaticConfigInfo;
-    type Reply = GspStaticInfo;
-    type InitError = Infallible;
-
-    fn init(&self) -> impl Init<Self::Command, Self::InitError> {
-        Self::Command::init_zeroed()
-    }
-}
-
-impl MessageFromGsp for GspStaticInfo {
-    const FUNCTION: MsgFunction = MsgFunction::GetGspStaticInfo;
-    type Message = fw::commands::GspStaticConfigInfo;
-    type InitError = Error;
-
-    fn read(
-        msg: &Self::Message,
-        _sbuffer: &mut SBufferIter<array::IntoIter<&[u8], 2>>,
-    ) -> Result<Self, Self::InitError> {
-        let mut usable_fb_regions = KVec::new();
-        for region in msg.usable_fb_regions() {
-            usable_fb_regions.push(region, GFP_KERNEL)?;
-        }
-        let total_fb_end = msg.total_fb_end().ok_or(EINVAL)?;
-
-        Ok(GspStaticInfo {
-            gpu_name: msg.gpu_name_str(),
-            gpu_short_name: msg.gpu_short_name_str(),
-            gpu_gid: msg.gpu_gid(),
-            bar1_pde_base: msg.bar1_pde_base(),
-            usable_fb_regions,
-            total_fb_end,
-        })
-    }
-}
-
-/// The `UnloadingGuestDriver` command, used to shut down the GSP.
-///
-/// Only used within the `gsp` module.
-pub(crate) struct UnloadingGuestDriver {
-    level: PowerStateLevel,
-}
-
-impl UnloadingGuestDriver {
-    /// Creates a new `UnloadingGuestDriver` command for the given [`PowerStateLevel`].
-    pub(crate) fn new(level: PowerStateLevel) -> Self {
-        Self { level }
-    }
-}
-
-impl CommandToGsp for UnloadingGuestDriver {
-    const FUNCTION: MsgFunction = MsgFunction::UnloadingGuestDriver;
-    type Command = fw::commands::UnloadingGuestDriver;
-    type Reply = UnloadingGuestDriverReply;
-    type InitError = Infallible;
-
-    fn init(&self) -> impl Init<Self::Command, Self::InitError> {
-        fw::commands::UnloadingGuestDriver::new(self.level)
-    }
-}
-
-/// The reply from the GSP to the [`UnloadingGuestDriver`] command.
-pub(crate) struct UnloadingGuestDriverReply;
-
-impl MessageFromGsp for UnloadingGuestDriverReply {
-    const FUNCTION: MsgFunction = MsgFunction::UnloadingGuestDriver;
-    type InitError = Infallible;
-    type Message = ();
-
-    fn read(
-        _msg: &Self::Message,
-        _sbuffer: &mut SBufferIter<array::IntoIter<&[u8], 2>>,
-    ) -> Result<Self, Self::InitError> {
-        Ok(UnloadingGuestDriverReply)
-    }
-}
diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index 725b61471862..ea570a4d5016 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -10,14 +10,9 @@
     alloc::ArrayVec,
     bitfield,
     device,
-    num::casts::IntoSafeCast,
     page,
     pci,
-    prelude::*,
-    transmute::{
-        AsBytes,
-        FromBytes, //
-    }, //
+    prelude::*, //
 };
 
 use crate::{
@@ -35,231 +30,13 @@
             Required,
             TruncatingArray, //
         },
-        GSP_PAGE_SIZE, //
     },
     vgpu::VgpuState, //
 };
 
-use super::r570_144 as bindings;
+use super::bindings;
 
-/// Payload of the `GspSetSystemInfo` command.
-#[repr(transparent)]
-pub(crate) struct GspSetSystemInfo {
-    inner: bindings::GspSystemInfo,
-}
-static_assert!(size_of::<GspSetSystemInfo>() < GSP_PAGE_SIZE);
-
-impl GspSetSystemInfo {
-    /// Builds the VF topology passed to GSP-RM as part of the system information.
-    fn build_vf_info(
-        dev: &pci::Device<device::Bound>,
-        vgpu_state: VgpuState,
-    ) -> Result<bindings::GSP_VF_INFO> {
-        let VgpuState::Enabled { total_vfs } = vgpu_state else {
-            return Ok(Zeroable::zeroed());
-        };
-
-        let sriov = dev
-            .config_space_extended()?
-            .find_ext_capability::<pci::ExtSriovRegs>()?
-            .ok_or(ENODEV)?;
-
-        let mut vf_bars = sriov.vf_bars()?;
-        let bar0 = vf_bars.next().ok_or(EINVAL)?;
-        let bar1 = vf_bars.next().ok_or(EINVAL)?;
-        let bar2 = vf_bars.next().ok_or(EINVAL)?;
-
-        Ok(bindings::GSP_VF_INFO {
-            totalVFs: u32::from(total_vfs.get()),
-            firstVFOffset: u32::from(sriov.first_vf_offset()),
-            FirstVFBar0Address: bar0.address,
-            FirstVFBar1Address: bar1.address,
-            FirstVFBar2Address: bar2.address,
-            b64bitBar0: u8::from(bar0.is_64bit),
-            b64bitBar1: u8::from(bar1.is_64bit),
-            b64bitBar2: u8::from(bar2.is_64bit),
-            ..Zeroable::zeroed()
-        })
-    }
-
-    /// Returns an in-place initializer for the `GspSetSystemInfo` command.
-    pub(crate) fn init<'a>(
-        dev: &'a pci::Device<device::Bound>,
-        chipset: Chipset,
-        vgpu_state: VgpuState,
-    ) -> impl Init<Self, Error> + 'a {
-        type InnerGspSystemInfo = bindings::GspSystemInfo;
-        let (pci_config_mirror_base, pci_config_mirror_size) = chipset
-            .pci_config_mirror_range()
-            .map_or((0, 0), |range| (range.start, range.end - range.start));
-        let init_inner = try_init!(InnerGspSystemInfo {
-            gpuPhysAddr: dev.resource_start(GpuBar::Bar0.resource_index(dev)?)?,
-            gpuPhysFbAddr: dev.resource_start(GpuBar::Bar1.resource_index(dev)?)?,
-            gpuPhysInstAddr: dev.resource_start(GpuBar::Bar2.resource_index(dev)?)?,
-            nvDomainBusDeviceFunc: u64::from(DomainBusDevice::new(dev)),
-
-            // Using TASK_SIZE in r535_gsp_rpc_set_system_info() seems wrong because
-            // TASK_SIZE is per-task. That's probably a design issue in GSP-RM though.
-            maxUserVa: (1 << 47) - 4096,
-            pciConfigMirrorBase: pci_config_mirror_base,
-            pciConfigMirrorSize: pci_config_mirror_size,
-
-            PCIDeviceID: (u32::from(dev.device_id()) << 16) | u32::from(dev.vendor_id().as_raw()),
-            PCISubDeviceID: (u32::from(dev.subsystem_device_id()) << 16)
-                | u32::from(dev.subsystem_vendor_id()),
-            PCIRevisionID: u32::from(dev.revision_id()),
-            bIsPrimary: 0,
-            bPreserveVideoMemoryAllocations: 0,
-            gspVFInfo: Self::build_vf_info(dev, vgpu_state)?,
-            ..Zeroable::init_zeroed()
-        });
-
-        try_init!(GspSetSystemInfo {
-            inner <- init_inner,
-        })
-    }
-}
-
-// SAFETY: These structs don't meet the no-padding requirements of AsBytes but
-//         that is not a problem because they are not used outside the kernel.
-unsafe impl AsBytes for GspSetSystemInfo {}
-
-// SAFETY: These structs don't meet the no-padding requirements of FromBytes but
-//         that is not a problem because they are not used outside the kernel.
-unsafe impl FromBytes for GspSetSystemInfo {}
-
-#[repr(transparent)]
-pub(crate) struct PackedRegistryEntry(bindings::PACKED_REGISTRY_ENTRY);
-
-impl PackedRegistryEntry {
-    pub(crate) fn new(offset: u32, value: u32) -> Self {
-        Self({
-            bindings::PACKED_REGISTRY_ENTRY {
-                nameOffset: offset,
-
-                // We only support DWORD types for now. Support for other types
-                // will come later if required.
-                type_: cv!(bindings::REGISTRY_TABLE_ENTRY_TYPE_DWORD),
-                __bindgen_padding_0: Default::default(),
-                data: value,
-                length: 0,
-            }
-        })
-    }
-}
-
-// SAFETY: Padding is explicit and will not contain uninitialized data.
-unsafe impl AsBytes for PackedRegistryEntry {}
-
-/// Payload of the `SetRegistry` command.
-#[repr(transparent)]
-pub(crate) struct PackedRegistryTable {
-    inner: bindings::PACKED_REGISTRY_TABLE,
-}
-
-impl PackedRegistryTable {
-    pub(crate) fn init(num_entries: u32, size: u32) -> impl Init<Self> {
-        type InnerPackedRegistryTable = bindings::PACKED_REGISTRY_TABLE;
-        let init_inner = init!(InnerPackedRegistryTable {
-            numEntries: num_entries,
-            size,
-            entries: Default::default()
-        });
-
-        init!(PackedRegistryTable { inner <- init_inner })
-    }
-}
-
-// SAFETY: Padding is explicit and will not contain uninitialized data.
-unsafe impl AsBytes for PackedRegistryTable {}
-
-// SAFETY: This struct only contains integer types for which all bit patterns
-// are valid.
-unsafe impl FromBytes for PackedRegistryTable {}
-
-/// Payload of the `GetGspStaticInfo` command and message.
-#[repr(transparent)]
-#[derive(Zeroable)]
-pub(crate) struct GspStaticConfigInfo(bindings::GspStaticConfigInfo_t);
-
-impl GspStaticConfigInfo {
-    /// Returns a bytes array containing the (hopefully) zero-terminated name of this GPU.
-    pub(crate) fn gpu_name_str(&self) -> [u8; GspStaticInfo::MAX_GPU_NAME_LEN] {
-        self.0.gpuNameString
-    }
-
-    /// Returns a bytes array containing the (hopefully) zero-terminated short name of this GPU.
-    pub(crate) fn gpu_short_name_str(&self) -> [u8; GspStaticInfo::MAX_GPU_NAME_LEN] {
-        self.0.gpuShortNameString
-    }
-
-    /// Returns the 16-byte SHA-1 GPU identifier supplied by GSP-RM.
-    ///
-    /// GSP-RM reports the GID in binary SHA-1 form, which occupies the first 16 bytes of the
-    /// GID info payload.
-    pub(crate) fn gpu_gid(&self) -> [u8; GspStaticInfo::GID_LEN] {
-        let mut gid = [0u8; GspStaticInfo::GID_LEN];
-        gid.copy_from_slice(&self.0.gidInfo.data[..GspStaticInfo::GID_LEN]);
-        gid
-    }
-
-    /// Returns the BAR1 Page Directory Entry base address.
-    ///
-    /// This is the root page table address for BAR1 virtual memory,
-    /// set up by GSP-RM firmware.
-    pub(crate) fn bar1_pde_base(&self) -> u64 {
-        self.0.bar1PdeBase
-    }
-
-    /// Returns an iterator over valid FB regions from GSP firmware data.
-    fn fb_regions(
-        &self,
-    ) -> impl Iterator<Item = &bindings::NV2080_CTRL_CMD_FB_GET_FB_REGION_FB_REGION_INFO> {
-        let fb_info = &self.0.fbRegionInfoParams;
-        fb_info
-            .fbRegion
-            .iter()
-            .take(fb_info.numFBRegions.into_safe_cast())
-            .filter(|reg| reg.limit >= reg.base)
-    }
-
-    /// Iterates over usable FB regions from GSP firmware data.
-    ///
-    /// Each yielded region is a [`Range<u64>`] suitable for driver memory allocation.
-    /// Usable regions are those that satisfy all the following properties:
-    /// - Are not reserved for firmware internal use.
-    /// - Are not protected (hardware-enforced access restrictions).
-    /// - Support compression (can use GPU memory compression for bandwidth).
-    /// - Support ISO (isochronous memory for display requiring guaranteed bandwidth).
-    pub(crate) fn usable_fb_regions(&self) -> impl Iterator<Item = Range<u64>> + '_ {
-        self.fb_regions().filter_map(|reg| {
-            // Filter: not reserved, not protected, supports compression and ISO.
-            if reg.reserved == 0
-                && reg.bProtected == 0
-                && reg.supportCompressed != 0
-                && reg.supportISO != 0
-            {
-                reg.limit.checked_add(1).map(|end| reg.base..end)
-            } else {
-                None
-            }
-        })
-    }
-
-    /// Computes the exclusive end of the FB physical address space.
-    pub(crate) fn total_fb_end(&self) -> Option<u64> {
-        self.fb_regions().map(|reg| reg.limit).max()?.checked_add(1)
-    }
-}
-
-// SAFETY: Padding is explicit and will not contain uninitialized data.
-unsafe impl AsBytes for GspStaticConfigInfo {}
-
-// SAFETY: This struct only contains integer types for which all bit patterns
-// are valid.
-unsafe impl FromBytes for GspStaticConfigInfo {}
-
-/// Power level requested to the [`UnloadingGuestDriver`] command.
+/// Power level requested by `GSP_SUSPEND`.
 #[derive(Clone, Copy, Debug, PartialEq, Eq)]
 #[repr(u32)]
 #[expect(unused)]
@@ -299,29 +76,6 @@ fn from(level: PowerStateLevel) -> Self {
     }
 }
 
-/// Payload of the `UnloadingGuestDriver` command and message.
-#[repr(transparent)]
-#[derive(Clone, Copy, Debug, Zeroable)]
-pub(crate) struct UnloadingGuestDriver(bindings::rpc_unloading_guest_driver_v1F_07);
-
-impl UnloadingGuestDriver {
-    pub(crate) fn new(level: PowerStateLevel) -> Self {
-        Self(bindings::rpc_unloading_guest_driver_v1F_07 {
-            bInPMTransition: u8::from(level.is_power_transition()),
-            bGc6Entering: 0,
-            newLevel: level as u32,
-            ..Zeroable::zeroed()
-        })
-    }
-}
-
-// SAFETY: Padding is explicit and will not contain uninitialized data.
-unsafe impl AsBytes for UnloadingGuestDriver {}
-
-// SAFETY: This struct only contains integer types for which all bit patterns
-// are valid.
-unsafe impl FromBytes for UnloadingGuestDriver {}
-
 /// The host CPU architecture.
 #[derive(Clone, Copy)]
 enum HostArch {

-- 
2.56.1

