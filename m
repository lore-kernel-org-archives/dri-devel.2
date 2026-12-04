Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB8F3606A697
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 04:17:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HCrm3VEO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1CB9810E3A4;
	Fri,  4 Dec 2026 04:16:56 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012054.outbound.protection.outlook.com [52.101.53.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D892810E1E3
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 04:16:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eETeeVVsi5eW0rIqg8cRg61Nwm1f78hJkB8vHRSzVO5lH1PZU5dSbmgb7Fq+pqedJdDkLlCFO3wgie+SD0J6DgaFSWOYoK/yoySY+x5XA2Usy7YnmWzHj6K4kOv5aqqEozhHVhjgRANJLzHCKn6bdtRtuZXim4K0V0Nu9NSobS9DbLqo8u4wL/lOliEV2NCFsBFPr+vOUlncR+lxwfDgjjZZVKm8vg3tXmKy+eJdC0O9XD+9jm8AanfzFxySGG7H9DqsXUnycm+IV631HmxhpIddFf6CUWXxb75PYTu+I3YD/Fgnh1ASsOlrj21EWoHca+5anSWV8xMeRgsXrIGVfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PuLrvq0JD/w6mpF8taO8pOGAK7zZa54yhcIdWpmqoaI=;
 b=rROyPdbZ1/WPHBotoYJuw1k4t9H/QzpAOO0xWYu6I78fBLpCO47kEQdD0Gd6JcvY58Yy0V5FXIZRocWFuzxZWsipY7lbKNq/dC4FOgYHNVKpT+hnlMqqP4mAhWIOIVq1bTB1VUKBXoCNHPrwR2uor22ueg9Or8FQ3iaR4V4RorTbcftypUXzV82gVyrXuWt+37aYuMuUME04UhJZ/Nt2DW7RRpf7apDwK4S8GbIXchZdOk6BkPZeumkfjSs++ZLW5jUqRDWRGBhXxYFsmasDyoYsksZk+uxDNCqNEIOrWOEI7w+lUtr09kUuUoEikiX2FbA9fe2WdCnxReRklwEb2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PuLrvq0JD/w6mpF8taO8pOGAK7zZa54yhcIdWpmqoaI=;
 b=HCrm3VEOEQjBQlIXpuU3T1zWD+2YUTG4bi3C7SbH8ZZ9C0XhX9qKEiDYW1jagis/a+3MK1Mgd2tCwnX7PG2s7KqsDpvuDAdjDyy3+z+03u5oV9B+f8/tP5dC0Z+qfafgb0Q+fS4NZiEGGgTFmM1FT8GOJgRSsODYCVmUScNbfTgIqpUXYApC0fuxycqXm+5Nzv8jdSZRtMP58M1COjwFlktjYq/UhViQHT2ZfEWzTIVO+ZwwGgz/q2tDffu1kfNKgXF+xUSTX/ZaRNJ7gaM3xXzS/OeEP2Aua3QPEiVPIJ7/Ycdetb83i0jN+XZjtALC/F0WPVeKj8NHQxJTu1Xs1w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by DS7PR12MB6311.namprd12.prod.outlook.com (2603:10b6:8:94::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 04:16:37 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 04:16:37 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Fri, 04 Dec 2026 13:16:27 +0900
Subject: [PATCH 2/5] gpu: nova-core: gsp: match GSP RPC replies by
 sequence, not just function
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-r000-followups-v1-2-17164ae87e31@nvidia.com>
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
X-ClientProxiedBy: TY4P286CA0123.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:37c::13) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|DS7PR12MB6311:EE_
X-MS-Office365-Filtering-Correlation-Id: 6c26f9b9-9f4c-464e-6999-08df51bd6378
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|10070799003|23010399003|1800799024|366016|11063799006|6133799003|261009223027099003|18002099003|22082099003|260925021911599003|10067099003|260925021311599003|260925022911599003|56012099006|261022105027099003|261021123027099003|261028144727099003|261102123227099003|261022075727099003|261026140227099003|261026121527099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: Etz8G8SwKdSeA+Olq0BrcgtZ0zfyknQE05GJm6xHI3c2gXe5qM1aFT8q7L+amFpcui9CFH9c85b5nTdAN4bOce08vgTfBUXC7OVHy6QqdjqqnWiiwhkqMpEeFmGfL6PV2P5sIcraAmirZgRybvY0nuVZw8iNp/aA1lg0JGN0sNDEJqDO6p6HsvLUu2M7ODeREMZjCtA2ZxWgW2/6NpdIBE4xZqaRsLb3w4ujSd0+AOsL21KZWf0CD56lS1+Ntbms+gHgEbzFP0yGpNS+vF/pQsfXnqmr3bs4cfGb0cTRADjmmA20Cx7tDLdveo+OEa9KKlhOlq7E5Zyjti37JlFZjPMxtKvShqkPQ7ypyEO+HbfCpUq/D2YUkb+Woy4wKdsw4Q0AthhmFK8nxru0tulFwRn8k1ISgo8b0uXr5RZSK9/tDZLyQ2erIB4ASnnuhOCnwitFqvQUQIpGBzM6v2E7EGLa/Kfo21bitGnZp1iHBhZK2Qkci8+a9dW0mbjQGSVd7dntNU8kDfVcR2HiEdn9alrkPPN7NfKWVNIwKKpLPkRyT5sxzVAp4NNJLIHmJg5P0FrfaneBFtJ2son5nIPsSYY1KcemS+0K28yjZwinAnEKysr0BnYfZUbA9Ns6lm9rUMkz/anv8aFAgOWTR3+Hymm8av1fg9YgyL+POoQc9oE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(10070799003)(23010399003)(1800799024)(366016)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(260925021911599003)(10067099003)(260925021311599003)(260925022911599003)(56012099006)(261022105027099003)(261021123027099003)(261028144727099003)(261102123227099003)(261022075727099003)(261026140227099003)(261026121527099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U3hZYnJncUxDREQvc2F3UTFLeFI5Zk5mcDZ0a3F2MHVSazJ2MmtCVDlqanls?=
 =?utf-8?B?SGhUSHA4aEJidzNXOVRVSHYvYTlpU2hPTndXbVBGd3FRMGVRUWlHNkJZUHZp?=
 =?utf-8?B?Rzc2elhEMWxWV1VraHBWMXQ1bVh2MmlWQlcvRmpNY1RIZytYSEhGM0lWdlBx?=
 =?utf-8?B?elA1eGNJeVZoa0UyUG5sSGpaVEtVWXF1dTVDZjBzUGZJVWFIR25OY3lLUXZD?=
 =?utf-8?B?MHRMTlhzYnNCUWhCdytPaVRpTDY4eXRTOG8yMlJtNGRqd1FkM213enlURzVX?=
 =?utf-8?B?M3NVS3pGSHVUNmVxelNORC9BNmNWdkszUndPd2RCSWMwNUh6VE9Kb2N5ajJM?=
 =?utf-8?B?VGJ6ZHhtZWthMXlFL1Y1UXgrQXZkZzN0Lzg2MUorcE93QnF0T2tzL3lXZTFO?=
 =?utf-8?B?VDdtMHh5K2U1VEIzZVFLK202eTR0WmxlQW9VYms1ajF6TVFJZXlMZE9EcWxV?=
 =?utf-8?B?WGRaWG9ZM29CN1Ezalpsa1dKS2psVGZHazI3WmNwRjB6OHRMakRLUm41YlZt?=
 =?utf-8?B?TzU0YW5RbjNDa1M5anRpZHlrNlUyWTh3VTVQbU45aUUyMjdtQ2xtTFdjZmsw?=
 =?utf-8?B?RkdsRWx6UUUxa2h1RW5aODBqQndjcHFGOXRLSENPeWh0UFlNRlZZeWE5TENk?=
 =?utf-8?B?Mi94ZTFZNEl5UWh0K0thNE1PMUtldm5rRTN6SllrR2QyK1N2OHZxVzVYcXk3?=
 =?utf-8?B?Wk9vKzFGUHNjSU9JeEJGL3h3K2R5RU11NWpqNXRFTHZDelovSVJVYlhzSWE3?=
 =?utf-8?B?cmxERnN6Yk1GNkExdFVkajA0ZUg5MktsZUg5NXY3REx2N08xL1BMbkpqY3ZK?=
 =?utf-8?B?SW1OZWk2M3Q0cEdsQUgxbENyZTNrTVJnWGhYTDdJMU1UZVBrZlo3dDZjWHJm?=
 =?utf-8?B?cVQxMkQzVHErSE0zNldxQ0hyV3ZpaytzbmxUcnpVVUNkQmxtellHWU9WaktW?=
 =?utf-8?B?UDIxMkpsS095bHNFMlg5SGZMVkl6VzZ6TEJLeHRYMEc4NTRFM09zMEREQnNJ?=
 =?utf-8?B?NnRaaWJMT05ZNk5pSDV0SnRLQllDREp1SjFZYjZheTVIc3JvcFVnMEpHVC90?=
 =?utf-8?B?ZCtWY3BMTTkwTCs3TWY5S1Nmd2xDaW0xWUl0SEtYZ3l5VURwSCtQOXQ1N3FI?=
 =?utf-8?B?bWVNRDRuUEhOblczdjNocDNlUmdJemszWGo3ank1UWxtb2N0SkdOVm1BZFVI?=
 =?utf-8?B?MXZTNmx0cnNHTGJKZnFSYzRNNkpJUXJneUt6U1llNW9YRDRoR1U5Ti8yRlRz?=
 =?utf-8?B?eE84OG9XeWpTYmp1clVnZUNjN3hrUzFnYjEramNxUkpsaEdWa0YrMThjbjNk?=
 =?utf-8?B?MGNRc01qbTBxYS80UE5PTm1JNWNtbHhCV21PeGRHR3M2aUhuWUFxeHB2YlY4?=
 =?utf-8?B?bUVoejBpODNqVEp3SEd2d3NiTUNNdy9odktraERtNE01QVJqSHVHTUxYaG5X?=
 =?utf-8?B?OTg2b1dUVEx6YlQ4VWdwV3JxYWJBV09UN0EvTVdLR0V5V0Y1Y0p2alpUcklx?=
 =?utf-8?B?UG1RblFhZUxxRjFsMFV5c0wySmlBa3A2R0l0RW4rbzJoTEZaNXJUanBnd2Jt?=
 =?utf-8?B?VEF4ZTJGSWJ6RnMyK2V1SkRxUm1ia2lLeUl4Y0ZDWG53QXBLbmZzc09CbzVS?=
 =?utf-8?B?b1NlQktIb3dSZW0rZno3K0t2alNhRG9RdGZqZ3RqWUw3ME1qYlUzV3VSbjZu?=
 =?utf-8?B?NFMrMFhZN3F1TWNLWVBNWlNvbW95R0pPM1l0Y3EyQmNvK3dWWmtsY1FNS1kv?=
 =?utf-8?B?eXl3T2xYOFJlNHRNdk9ITi9YbGo1ZkNpS0Z1SzJLcTV4THZzVXA4eXR4aW05?=
 =?utf-8?B?UW1VZXI0SE9VcGFMaHJONjFJZ2NtaTI3bnYrMFNheFdObUFxMlB0dzc4YWs4?=
 =?utf-8?B?akU1dmlHcGxLY0RIWGxsZWRMWTZCei9LUHVuYmZFSk00NllsNVlWQU0za3Yz?=
 =?utf-8?B?Tm54UGw1LzJmaHJoc1EvN0s1ckF2L1J2RU1VV0hPb1VBQ2lNdHRDT2VpakND?=
 =?utf-8?B?NGlLRm1nS2ZQVms0T0QvdDRTT3g3Q3J2TldRZnp2RHpERGtJUUFMNnB0ZHd2?=
 =?utf-8?B?aS9GQ0tmTnpHdlZBT25MRVBON1lZQWFHTUVzdGEramZteFBRbU9STENyMFBM?=
 =?utf-8?B?UXRRRlY0UUM5S0I5alBmQXBBWmNpY25HMUF1ZitwMnVhbkRkR09YMHRDVVJi?=
 =?utf-8?B?VWU1ZFVFek44VWJZdDdJYUk2WVhQNEtudjRGdGt3WldMTlJDUHlBbTg1TE1M?=
 =?utf-8?B?Z1NuQlpaeWpLZnhNZHFTRVZMa01MRytJSzVnVDcvc1FxWmYybnE5S3R1YWFx?=
 =?utf-8?B?bGp1a3pVOVhHQThpRmRsdjlGUlFTenpWT25laGttcWxoaG5DcVhPZ3MxVU0r?=
 =?utf-8?Q?6oVHzZJ5rI60TmDA6OCHpH/lVGds2vm9O5+ON/9tDrgea?=
X-MS-Exchange-AntiSpam-MessageData-1: UI2NbuKPXKRZFg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c26f9b9-9f4c-464e-6999-08df51bd6378
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:16:37.0542 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jv8ncvPCIu65KhK/SEwNzKQGI2D8IbeQnNdCLsxcIdh2cCDMtEikMLx1m/ru+DTwhJ/ZthB5JXx0hpfmUaQZqQ==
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

From: John Hubbard <jhubbard@nvidia.com>

Since r000, GSP-RM copies a command's RPC sequence number into its
reply, alongside the function code. r570 was leaving that field at zero,
meaning nova-core matches a reply on the function code alone and never
sets the sequence in a command, so a reply to a command that has already
timed out can satisfy a later command with the same function code.

Write the sequence number into every RPC command, and require both the
function code and the sequence to match before accepting a reply. A
message with the expected function code and a stale sequence is a late
reply rather than an event, so it is logged and dropped.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 Documentation/gpu/nova/core/interrupts.rst |  5 +++-
 drivers/gpu/nova-core/gsp/cmdq/rpc.rs      | 46 ++++++++++++++++++++----------
 drivers/gpu/nova-core/gsp/fw.rs            |  8 +++++-
 3 files changed, 42 insertions(+), 17 deletions(-)

diff --git a/Documentation/gpu/nova/core/interrupts.rst b/Documentation/gpu/nova/core/interrupts.rst
index 27fa21f4b10f..a155c0532cfc 100644
--- a/Documentation/gpu/nova/core/interrupts.rst
+++ b/Documentation/gpu/nova/core/interrupts.rst
@@ -583,7 +583,10 @@ GMC replies match on command ID and sequence number, and GMC events arriving
 during a wait go to the caller's handler; unclaimed replies and unknown command
 IDs are logged at warning level, and other GMC events are dropped.
 
-The RPC sequence number takes no part in the match.
+A command's reply must carry the RPC sequence number that nova-core wrote into
+the command, as well as its function code to be considered a reply to that
+command. An unsolicited event answers no command, so a caller awaiting one
+matches on the function code alone.
 
 The read pointer advances past every valid element, whether it matched or was
 an event. An element that fails framing or message-header validation, or
diff --git a/drivers/gpu/nova-core/gsp/cmdq/rpc.rs b/drivers/gpu/nova-core/gsp/cmdq/rpc.rs
index ffe8b950c1d9..fb7397012804 100644
--- a/drivers/gpu/nova-core/gsp/cmdq/rpc.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq/rpc.rs
@@ -127,7 +127,7 @@ fn write(&self, dev: &device::Device, seq: u32, dst: &mut GspCommand<'_>) -> Res
         let (rpc_header, contents) =
             RpcMessageHeader::from_bytes_mut_prefix(dst.contents.0).ok_or(EIO)?;
         let (cmd, payload_1) = M::Command::from_bytes_mut_prefix(contents).ok_or(EIO)?;
-        let rpc_header_init = RpcMessageHeader::init(size_in_bytes, M::FUNCTION);
+        let rpc_header_init = RpcMessageHeader::init(seq, size_in_bytes, M::FUNCTION);
         // SAFETY: `rpc_header` is a valid reference, and is not touched if the initializer fails.
         unsafe {
             pin_init::raw_try_init(core::ptr::from_mut(rpc_header), rpc_header_init)?;
@@ -278,9 +278,9 @@ pub(crate) fn send_rpc_command<M>(&self, command: M) -> Result<M::Reply>
         Error: From<<M::Reply as MessageFromGsp>::InitError>,
     {
         self.with_inner_locked(|inner| {
-            inner.send_rpc_command(command)?;
+            let seq = inner.send_rpc_command(command)?;
 
-            inner.await_rpc_msg()
+            inner.await_rpc_msg(Some(seq))
         })
     }
 
@@ -298,12 +298,14 @@ pub(crate) fn send_rpc_command_no_wait<M>(&self, command: M) -> Result
         M: CommandToGsp<Reply = NoReply>,
         Error: From<M::InitError>,
     {
-        self.with_inner_locked(|inner| inner.send_rpc_command(command))
+        self.with_inner_locked(|inner| inner.send_rpc_command(command).map(|_| ()))
     }
 
     /// Waits for an unsolicited GSP event of type `M`. Events that arrive before it are logged and
     /// consumed.
     ///
+    /// Events answer no command and are matched on function code alone.
+    ///
     /// The queue mutex is held for the whole wait, up to [`Self::RECEIVE_TIMEOUT`], so no other
     /// caller can send a command or consume an event meanwhile.
     ///
@@ -319,14 +321,15 @@ pub(crate) fn await_rpc_msg<M: MessageFromGsp>(&self) -> Result<M>
         // This allows all error types, including `Infallible`, to be used for `M::InitError`.
         Error: From<M::InitError>,
     {
-        self.with_inner_locked(|inner| inner.await_rpc_msg())
+        self.with_inner_locked(|inner| inner.await_rpc_msg(None))
     }
 }
 
 impl CmdqInner<'_> {
-    /// Sends `command` to the GSP.
+    /// Sends `command` to the GSP, and returns the sequence number of its first element.
     ///
-    /// The command may be split into multiple messages if it is large.
+    /// The command may be split into multiple messages if it is large. Each message carries its
+    /// own sequence number, and GSP-RM copies the one of the first message into its reply.
     ///
     /// # Errors
     ///
@@ -335,29 +338,29 @@ impl CmdqInner<'_> {
     ///   written to by its [`CommandToGsp::init_variable_payload`] method.
     ///
     /// Error codes returned by the command initializers are propagated as-is.
-    fn send_rpc_command<M>(&mut self, command: M) -> Result
+    fn send_rpc_command<M>(&mut self, command: M) -> Result<u32>
     where
         M: CommandToGsp,
         Error: From<M::InitError>,
     {
         match SplitState::new(command)? {
-            SplitState::Single(command) => self
-                .send_command_element(RpcCommandElement(command))
-                .map(|_| ()),
+            SplitState::Single(command) => self.send_command_element(RpcCommandElement(command)),
             SplitState::Split(command, mut continuations) => {
-                self.send_command_element(RpcCommandElement(command))?;
+                let seq = self.send_command_element(RpcCommandElement(command))?;
 
                 while let Some(continuation) = continuations.next() {
                     self.send_command_element(RpcCommandElement(continuation))?;
                 }
 
-                Ok(())
+                Ok(seq)
             }
         }
     }
 
     /// Receives a message of type `M`, waiting up to [`Cmdq::RECEIVE_TIMEOUT`] from the call.
     ///
+    /// If `expected_seq` is set, then the message must carry that sequence number too.
+    ///
     /// Any other message that arrives first is logged as an event and does not extend the
     /// deadline.
     ///
@@ -368,7 +371,7 @@ fn send_rpc_command<M>(&mut self, command: M) -> Result
     /// - `EIO` if a message fails framing validation.
     ///
     /// Error codes returned by [`MessageFromGsp::read`] are propagated as-is.
-    fn await_rpc_msg<M: MessageFromGsp>(&mut self) -> Result<M>
+    fn await_rpc_msg<M: MessageFromGsp>(&mut self, expected_seq: Option<u32>) -> Result<M>
     where
         // This allows all error types, including `Infallible`, to be used for `M::InitError`.
         Error: From<M::InitError>,
@@ -382,7 +385,10 @@ fn await_rpc_msg<M: MessageFromGsp>(&mut self) -> Result<M>
                 }
             };
             let function = rpc_message.header.function();
-            if matches!(function, Ok(f) if f == M::FUNCTION) {
+            let seq = rpc_message.header.sequence();
+            let func_matches = matches!(function, Ok(f) if f == M::FUNCTION);
+            let seq_matches = expected_seq.is_none_or(|expected| seq == expected);
+            if func_matches && seq_matches {
                 let (cmd, contents_1) =
                     M::Message::from_bytes_prefix(rpc_message.contents.0).ok_or(EIO)?;
                 let mut sbuffer = SBufferIter::new_reader([contents_1, rpc_message.contents.1]);
@@ -399,6 +405,16 @@ fn await_rpc_msg<M: MessageFromGsp>(&mut self) -> Result<M>
                         }
                     })
                     .map(Some)
+            } else if func_matches {
+                dev_warn!(
+                    self.dev,
+                    "GSP RPC: dropping stale {:?} reply (seq {}, awaiting {:?})\n",
+                    M::FUNCTION,
+                    seq,
+                    expected_seq,
+                );
+
+                Ok(None)
             } else {
                 rpc_message.log(self.dev);
 
diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index 4fb150dfba8b..a576fc86708c 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -478,13 +478,19 @@ pub(crate) struct RpcMessageHeader {
 impl RpcMessageHeader {
     /// Creates a new RPC header.
     ///
+    /// `sequence` is the sequence number of the message, which GSP-RM copies into its reply.
     /// `cmd_size` is the size in bytes of the payload. `function` is the RPC function of the
     /// message.
-    pub(crate) fn init(cmd_size: usize, function: MsgFunction) -> impl Init<Self, Error> {
+    pub(crate) fn init(
+        sequence: u32,
+        cmd_size: usize,
+        function: MsgFunction,
+    ) -> impl Init<Self, Error> {
         let init_inner = try_init!(bindings::rpc_message_header_v {
             header_version: MsgHeaderVersion::new().into(),
             signature: bindings::NV_VGPU_MSG_SIGNATURE_VALID,
             function: function.into(),
+            sequence,
             length: size_of::<Self>()
                 .checked_add(cmd_size)
                 .ok_or(EOVERFLOW)

-- 
2.56.1

