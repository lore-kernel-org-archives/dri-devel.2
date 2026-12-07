Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6396F606A332
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 01:53:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dPatT0Kb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C558010E208;
	Mon,  7 Dec 2026 01:53:26 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013018.outbound.protection.outlook.com
 [40.93.196.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A6FA10E208;
 Mon,  7 Dec 2026 01:53:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vvjywaJhwv8c5aGXAVeJJwtsxwlSUi1lDuTWObVxxu6oHSqZdXElv1IA2rkUJ0khH1DJqPdzoYPUZyUvqIpu3JT2cp6q6JkD7S0FCYSZrYeFHnD1Sl/vfdIYyrrrBdtZ8WQR6VQIgI36gVmCaDi5GFniHKs0KGQkwSm88RavEzS8RX7+xucaoULVKFMYZAm/j0i8asQBoq9vWpjPa7PLu50uy/feDGuITo2ffaPQMqeTK9YnWLTwtsUB2ZIaP9DIpQ8tsU1p9jV34j2W7fqBbTyAPHAVcyOFokB+PCYikYCGNaSwiEuk491Ltl3r2MRWWUmaFUXip8zAhHoQRnXmBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uvt/ulaDlBfP84Y9zblPD7Mocyxq2e196oqg4BImHYE=;
 b=B6GSD8ORtjZsYwEj6iFMYjI13R85wUD4byjMBpBhRBAk4P70+R15ZKJdkt5qAst1KVUdzAffauELM8/Y5dyejDBzW7L9aYKBDU3tmNZRJwQ+yKAhFmMRPI6Iph+lcHXI+/bFu6eoCpMPlT3fM1ttrDOj3NrYkBHwgPIUoAc4Mq+1uDiU4tjSr9xPSqaPY6PkGHKsfUvGWey5XMd596TAkJEVOObOtSwVDx382i5HZ23A9C8Qd5MMmx+Y8Z3WaRlAjdH3beHuQId7ThZf78Vcd4etLEfhJI25egQm6+vddJXnxBT5IKKTuPi6YCrnqsXfrhIvU+zZ25tO3bXaLdE78g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uvt/ulaDlBfP84Y9zblPD7Mocyxq2e196oqg4BImHYE=;
 b=dPatT0KbqvofOmaC8C1/ySVEZznaJ0UeFmG4MvT+WDxr2eLc+mqBEj9++nNzMomZSHbmbwZRnJMD5DsbJf5knGSDr0avBXKgBVfpZdo9d5k9/rKP/8khPvM+L2oQhhVp8A9Y3ZiDb7Y6u/qgmy1u4AxMsS98IWX1tB0A3ZScAOknnPVSCj03egSqntZZjvh/HPHsy48cHViMnJGyKMqm3LMbJXksIGcLcq4cw4doKwvTDLue/19QMA9jfpqakzZfvF4RopoKGKYVDBJ4Daz0iz8gk+1uOlJRwB8eSMvXXwf1qPhmxWsz55kduWGst6jZVRbAcyW9b0kXrUyP1vgdNA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 LVUPR12MB999183.namprd12.prod.outlook.com (2603:10b6:408:3a3::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 01:53:11 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 01:53:11 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 10:53:06 +0900
Message-Id: <DNE4IQT3YXN0.2HU1ZXRIH9JLP@nvidia.com>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <rust-for-linux@vger.kernel.org>,
 "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH 2/5] gpu: nova-core: gsp: match GSP RPC replies by
 sequence, not just function
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Benno Lossin"
 <lossin@kernel.org>, "Gary Guo" <gary@garyguo.net>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261204-r000-followups-v1-0-17164ae87e31@nvidia.com>
 <20261204-r000-followups-v1-2-17164ae87e31@nvidia.com>
In-Reply-To: <20261204-r000-followups-v1-2-17164ae87e31@nvidia.com>
X-ClientProxiedBy: TYCP286CA0313.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:38b::8) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|LVUPR12MB999183:EE_
X-MS-Office365-Filtering-Correlation-Id: b727cac6-8f68-4107-c80d-08df5404d910
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|7416014|1800799024|10070799003|11063799006|4143699003|6133799003|261009223027099003|261021121427099003|261021123027099003|22082099003|18002099003|56012099006|260925021911599003|260925021311599003|260925022911599003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 9tdXDCizIespqipo0yRJnTmSLVqV5R1eG0xOJ3ADv6RXOzsVQCxiOvDGf3so90u5f1ivj46bopkh1Iy3GxXBAZMHuv6rrhZQhAmpZytQbMuMK7poqcSrn/JMrK897rv99zVKflbxV5jKBNsrYD/A7R9rpWrdDFHw0N/IZoK4yyH1hvVeJWZ9HEW39e3nRhu+fbVsyX3wF1NTvi1h2//WkJgbmAasbKABYtwQU0Hkk8brWewEltE5BkCEJHFV7e0ZI3/f51yhzMr9g4CNVDIrLlD+ujJ2spt4r8f7VA1QkdwQJ3fHkgORg8IkOPIiLQhSbuJeKr599gBogWZuBvd3Dsu4w6cgvD++Ci6KGS1n7O6p7F7qHPr/3nPyOiuDaBqsJYSAuLCafvEbZKYxQ4KytQo76EfGCCufBJQF9oLyLzrRMgEsJRqGXeL8tT9TiFnATFKiMHLzmN7POSQSLenVAhzlo3jfzUP609DiEcslWeJyLcGnKiM3Lj9A+XhMV8P/hgeKgc/XBovHGXuyYrB2tLP9wkVXA3KLYoPHUs/sTdldKE1rK0LwWNy2SDqqoE86g4HfSwnhjhVNtPrr0KIklvacvsR9XV7uTMnedtCB/8KQdmuDc9qMO/MbgEC76dIcn/vhofNoZuA1oJApWNBnRW02+DiNw68iRU38kUXVEGc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(10070799003)(11063799006)(4143699003)(6133799003)(261009223027099003)(261021121427099003)(261021123027099003)(22082099003)(18002099003)(56012099006)(260925021911599003)(260925021311599003)(260925022911599003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?blUvR2tSTXFiYVR3RkIxRCtnQkduZCtNNTQySktFZHMyZkFJZlNZWjBxZnFE?=
 =?utf-8?B?bjFDdUtwUGRGYlpjY2wyVU0xQmxQOC9TL0R4Y0hUMjFjRVZWamdIaTFKU3lK?=
 =?utf-8?B?WitvL2NUSnJralJ4am5valFHbkxObW85b3ZpVmNPQURYQVkwOGhtcTRiK0dt?=
 =?utf-8?B?WTExUzhJOHdzcTVINnRzNGNCOUl1NUErL09vTHhsYmw4TC8wWHA5cm52cW4x?=
 =?utf-8?B?R0l6aVZIM0ZCbExKV1Z2cHJjVEpCU3RMa0VRanRTeVhDZElpNkRRcGc0Skt3?=
 =?utf-8?B?V0JJcFpJMUtrOS9yR2Y1RW1KT1VjWVhjUjVIRkIrWjRERlJOVEdtV2c2UmdD?=
 =?utf-8?B?S3JKblp1aU1QSk1QUEVMNnZ3Z2xhakgxc2xxR2FMKzUybnpIdTV3Y2t0VWor?=
 =?utf-8?B?UzJBWGJPcUt3R0kyRkt3K1NBMEpZVDIxcmN3Z2N3TWJXOXBMTGRJelBiT0Vs?=
 =?utf-8?B?aThXenUyRXZWZ0NDS1I4K0g5WVl5MGhNZGVqdnU1bW1abm5XUzZKT0lqenpY?=
 =?utf-8?B?c2ZQUWZtdlpLME80Z2tCcUxWUEJRamc5amQvZUNpQXdBanZYb25JaUVIUS9X?=
 =?utf-8?B?MUFwMVNMUlNuOVBUTkI1Y25laThkMW5mOVh3RFcybk0yTmIzNFZreDc1ZTNC?=
 =?utf-8?B?Zkttc3dHc1l2SGFnUTl1aDNsYjNUZTBNT3U0SzFQSnNsZG5icURnd3FaR1Bm?=
 =?utf-8?B?L2NxQ1U5S014TzExV3JxR2lYZ2VLbUpWUTlxKzZxSStYSnpuTklYZlE0Qitj?=
 =?utf-8?B?aWlmOEJNWnNsSWRSdSsrWWtmRWovV0RzTzQ1ZEFUQ3pGcE14dVRUanIzWjlw?=
 =?utf-8?B?YVBkbnEybTZvSE5OM25wRUFodTR0SFhHUGNjdEFsNjgwZjU0UUEvbnJxK0pw?=
 =?utf-8?B?Ulk1MGljMSsyUnBVVEdlK3VIZVB6anNrZEVCak9ORWdRakVNQ0NXdjZJZHN2?=
 =?utf-8?B?MkJYRUZmNlVrVUdFTGtpYW8rOHpDVjBkazhOZWlCazJ4aVMzckJVL2FCQ1lI?=
 =?utf-8?B?YkZoaWlvZDdDWjRmbDQ3SUEyS1hXdnJsNFVxeVV0N01TVXRVbkd2RXVKQm5h?=
 =?utf-8?B?SWxhUzhRMEtwUTZsMkl5TmZuTVB4a1BEUitDalQvKys3OGdZY3hEdkMyWXJI?=
 =?utf-8?B?K3ROVU9IdmlQRDdyK1ZVcjJMTERQdUVBWGZ2dFF0Yk1rcldjZy9XSTA0aXU4?=
 =?utf-8?B?cTNOcEV1S1lNM2ZIbFNBQktDZCtZNnRISkRUcit3RjI1TWIreUU1TXkybXBj?=
 =?utf-8?B?ZnVjTXE5TTNobk1IVXROK1owMFZvWG5ybGZYNWlBUzZpUWR4V2VkSTlVeVhH?=
 =?utf-8?B?ZTdnSWFxRlRCUXUvNTJiMnE3OUN6NnMyeWNQQWc5d0lxMG5RS1Yxa25yRjlC?=
 =?utf-8?B?Rkx3WklvbEFEVDl5UEhFVG9zL1pTZlF0SlMyUWIwODVwKzQ5Zk1ZRjVHZytC?=
 =?utf-8?B?R3Iva3UxQWdHTDQ5ODB0dHl5cTVwTzBwNU81VUVZTEg4T2txWEhhTDVMTnAz?=
 =?utf-8?B?RWR5ZGwrcFZYMUVZM01vcVpFTWU2UGlwYkFwSlh4cUV0cENUdzBuZUdiaHF1?=
 =?utf-8?B?ZnVrNEczSGJKRWc4TUd6eUExTFVjVDl1UHBOZ3JGOGo4VWVDYUx0WHk5MWp6?=
 =?utf-8?B?SVBZYVpHSm82bTZYQVlUOTZwaUJ6UnZ3YmNkUDBuNUs1dUNibE1mZGxQSGg2?=
 =?utf-8?B?b3g0cDRrVjQxZ2h2c0R3K1U0SXhNY3lXRzFza3JLMERld3pvWWJlRi82UFZE?=
 =?utf-8?B?cDd6UkxobEt5akdFTWJDUkx3aG45dFlEVWVkSUFwUHZadnZUUVNzUU02Y3ZF?=
 =?utf-8?B?ekJ3MWtrUUROVTNodmkwMFZVRlAzcHdYUlhxTWQ1TUc4U1B6Rjl2Ym1wRVRE?=
 =?utf-8?B?RGRIZ242NEdVUXN5QlF5MXlYdDN4YzVnVDJnS080Rnh2bGREakU2VUlHZWFB?=
 =?utf-8?B?YnM2SmhCVzdrMUJ0bWxSMXRjcEdGaGFvSUMzT0Vtcjd3bnFmcmNSZCtRVXZT?=
 =?utf-8?B?MU10UzcxYlloWHFMQVVDWldKaVQvTEJuZG1YaUdUNU1Dd3FhdlBBK3JqZ1FS?=
 =?utf-8?B?bk9kcGlXVmRiWDBQMGtwVTlFZkFIYUVxdTZWZjZDN3ZsWnVZQ3RDL2o0d1I0?=
 =?utf-8?B?QnIyaEdCeExTZzhZM1JXaE9rQ0MzS0M1QlRyNERQNnFTL3FzTWlqUWl5eXI1?=
 =?utf-8?B?OHJWL3V6UnA0ajJiUk0wWnpodHdpQ3dkNU1jWUlrOXdHemJJcEdiZzIrUG0x?=
 =?utf-8?B?T0RUYTlhUktvZjk1dmwwZEQrbVgwbUFJaDdJSks0MXhkaVR6NGZ4NER4bXlM?=
 =?utf-8?B?Z2t6YTN2YnZuUGFJLzlBREQxU2RKa3FtUXdWaE9BYUtnYzRGaVplRmFXK3gz?=
 =?utf-8?Q?cENX4THnD8nJZk+Rj2v6yecRmNfyKfOnFqFVz+KhNYOOT?=
X-MS-Exchange-AntiSpam-MessageData-1: LuY2g+dVx+YO3Q==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b727cac6-8f68-4107-c80d-08df5404d910
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 01:53:11.0225 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cP7srneOYx+aOx66wBY+V31RoXdK7z70PXFu5RRHgl+IC6/cI2q77pi+7qqUF68MxDMUdp+t1kn0WJ5UbU9icg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVUPR12MB999183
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 4, 2026 at 1:16 PM JST, Alexandre Courbot wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> Since r000, GSP-RM copies a command's RPC sequence number into its
> reply, alongside the function code. r570 was leaving that field at zero,
> meaning nova-core matches a reply on the function code alone and never
> sets the sequence in a command, so a reply to a command that has already
> timed out can satisfy a later command with the same function code.
>
> Write the sequence number into every RPC command, and require both the
> function code and the sequence to match before accepting a reply. A
> message with the expected function code and a stale sequence is a late
> reply rather than an event, so it is logged and dropped.
>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---
>  Documentation/gpu/nova/core/interrupts.rst |  5 +++-
>  drivers/gpu/nova-core/gsp/cmdq/rpc.rs      | 46 ++++++++++++++++++++----=
------
>  drivers/gpu/nova-core/gsp/fw.rs            |  8 +++++-
>  3 files changed, 42 insertions(+), 17 deletions(-)
>
> diff --git a/Documentation/gpu/nova/core/interrupts.rst b/Documentation/g=
pu/nova/core/interrupts.rst
> index 27fa21f4b10f..a155c0532cfc 100644
> --- a/Documentation/gpu/nova/core/interrupts.rst
> +++ b/Documentation/gpu/nova/core/interrupts.rst
> @@ -583,7 +583,10 @@ GMC replies match on command ID and sequence number,=
 and GMC events arriving
>  during a wait go to the caller's handler; unclaimed replies and unknown =
command
>  IDs are logged at warning level, and other GMC events are dropped.
> =20
> -The RPC sequence number takes no part in the match.
> +A command's reply must carry the RPC sequence number that nova-core wrot=
e into
> +the command, as well as its function code to be considered a reply to th=
at
> +command. An unsolicited event answers no command, so a caller awaiting o=
ne
> +matches on the function code alone.

"An unsolicited event answers no command"

Could we tighten up the docs here + other locations a bit?

> =20
>  The read pointer advances past every valid element, whether it matched o=
r was
>  an event. An element that fails framing or message-header validation, or
> diff --git a/drivers/gpu/nova-core/gsp/cmdq/rpc.rs b/drivers/gpu/nova-cor=
e/gsp/cmdq/rpc.rs
> index ffe8b950c1d9..fb7397012804 100644
> --- a/drivers/gpu/nova-core/gsp/cmdq/rpc.rs
> +++ b/drivers/gpu/nova-core/gsp/cmdq/rpc.rs
> @@ -127,7 +127,7 @@ fn write(&self, dev: &device::Device, seq: u32, dst: =
&mut GspCommand<'_>) -> Res
>          let (rpc_header, contents) =3D
>              RpcMessageHeader::from_bytes_mut_prefix(dst.contents.0).ok_o=
r(EIO)?;
>          let (cmd, payload_1) =3D M::Command::from_bytes_mut_prefix(conte=
nts).ok_or(EIO)?;
> -        let rpc_header_init =3D RpcMessageHeader::init(size_in_bytes, M:=
:FUNCTION);
> +        let rpc_header_init =3D RpcMessageHeader::init(seq, size_in_byte=
s, M::FUNCTION);
>          // SAFETY: `rpc_header` is a valid reference, and is not touched=
 if the initializer fails.
>          unsafe {
>              pin_init::raw_try_init(core::ptr::from_mut(rpc_header), rpc_=
header_init)?;
> @@ -278,9 +278,9 @@ pub(crate) fn send_rpc_command<M>(&self, command: M) =
-> Result<M::Reply>
>          Error: From<<M::Reply as MessageFromGsp>::InitError>,
>      {
>          self.with_inner_locked(|inner| {
> -            inner.send_rpc_command(command)?;
> +            let seq =3D inner.send_rpc_command(command)?;
> =20
> -            inner.await_rpc_msg()
> +            inner.await_rpc_msg(Some(seq))
>          })
>      }
> =20
> @@ -298,12 +298,14 @@ pub(crate) fn send_rpc_command_no_wait<M>(&self, co=
mmand: M) -> Result
>          M: CommandToGsp<Reply =3D NoReply>,
>          Error: From<M::InitError>,
>      {
> -        self.with_inner_locked(|inner| inner.send_rpc_command(command))
> +        self.with_inner_locked(|inner| inner.send_rpc_command(command).m=
ap(|_| ()))
>      }
> =20
>      /// Waits for an unsolicited GSP event of type `M`. Events that arri=
ve before it are logged and
>      /// consumed.
>      ///
> +    /// Events answer no command and are matched on function code alone.

Same here w.r.t. tightening up the docs.

With tightened up docs:

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>

