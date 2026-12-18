Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5421606A698
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 07:46:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BZIemRMm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 422FC10E050;
	Fri, 18 Dec 2026 07:45:58 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013023.outbound.protection.outlook.com
 [40.93.196.23])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B8AF810E050;
 Fri, 18 Dec 2026 07:45:52 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zVck8Te2YwqNfG/ZWr2pYjYMMqzlZomXDMDFsQBLfPah36lX5iQNxA1IhOctcQ6QJ8g+wyEy9fLuVWF1hwYzWpWy7VxwCgvToJ+/obFYqbyldtpEw0zKfIfGIkrlddeo8dQC98aW0RREZF89/PBQ/40axAhJZiASs5VdnSX9irWf0igQWDiPMYUqDwiY4HSPyzkgEjNJoIFd1BDejIuql89GDzYMzcNJABnEv+G+yxdm74DDmzwqsk4FnoYwV0UGpTdK380ok20a/o+3LKHZfyRi9tkeM6xsylHvYcFZYgrKJnRncfVpzQ4Op3FBPZux/9EtnTbI1D9qRg8dUDtKag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m6HfbpSG0/DKyW9nYnYaQN75n3KNme9oxmb5vbeXN60=;
 b=MAmOIpsCsnzZlZQEIwglWr5th6i0QcTjc5cQSTtdyV84LrDDZfaYGm7rBcI5CqIvYkDKaCYM7OFmnekhaFDlHAC9/PWm/XzZ9tYzVliFS+vrCK3YiWw/OZU/mfUDTxJssnaAdevYKTZVFbg0nZi/X758wC/nBNO2KCzC1GzYfP8GxR7/tYRng5GQyz0rZDtwc94WL9rd5ktA118eSksk78o6xpBVwtbvYy7r4DTuaHv7M2SzICo5KbsNdAulxNLsugs+Y5qeLgl9xug+mQieNE1JXhQu2QL/NQT3HJK4TVZWrd7aC5TBTYApEe29HPxoWH0wZVdqA2ChBPomgN/boA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m6HfbpSG0/DKyW9nYnYaQN75n3KNme9oxmb5vbeXN60=;
 b=BZIemRMmZXY7/XaJp+J6C0/3BW/rXtoYNyOlpFRGKL0v6lHMvbuPcAdAIZNaUC3nq1S1V24qdM9yD4Se71/2TJI9eVfp0JvV+RBG4iw25gyLrLZ34lzaSZdfen1JQN8US4Ygfqd1vN99xyj+j1HcLE4GJFR6jW1twWf8YB7Afk9rXRY4sN8IltbJduAiCheFxbivLty36MSDcQnK0C3nr10XuVCgk4KGHR9A5CPFSP8uQ/s1Wz398P/+PM0IbV5qHFT5jQ7JhCUCJL5DYIrrkKcK7qlWDqH5+Cab+Us73/1FJwD+BeaXjuRYktHpq4gnry9DIGLJgmQRdfuTuOtRBw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by IA4PR12MB616689.namprd12.prod.outlook.com (2603:10b6:207:12a::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 07:45:49 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 07:45:48 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 16:45:45 +0900
Message-Id: <DNNOWQLL4LTP.3HGD2GUIDFVI4@nvidia.com>
Subject: Re: [PATCH 4/5] gpu: nova-core: gsp: cmdq: consume elements of
 unknown NVDM type
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Eliot Courtney" <ecourtney@nvidia.com>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "Benno Lossin" <lossin@kernel.org>, "Gary Guo"
 <gary@garyguo.net>, "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Zhi Wang"
 <zhiw@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
References: <20261204-r000-followups-v1-0-17164ae87e31@nvidia.com>
 <20261204-r000-followups-v1-4-17164ae87e31@nvidia.com>
 <DNE80RJCBTWR.2JIED8FLXWGHZ@nvidia.com>
In-Reply-To: <DNE80RJCBTWR.2JIED8FLXWGHZ@nvidia.com>
X-ClientProxiedBy: TY4PR01CA0107.jpnprd01.prod.outlook.com
 (2603:1096:405:378::15) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|IA4PR12MB616689:EE_
X-MS-Office365-Filtering-Correlation-Id: 59faebdb-faf8-4344-0ae5-08df5cdaee87
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|10070799003|7416014|366016|22082099003|18002099003|261021123027099003|261021121427099003|261022075727099003|10067099003|261102123227099003|261009223027099003|261026121527099003|261026140227099003|261028144727099003|261022113327099003|261022105027099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: 4koniPSL8xnnX7PgjViPi6ZoMa91/8eSgsgo0fTjE8ipz7v+0q7RWhjZ+VOYFPCkbQoEY1fpxZCuZX7fyxEtIZwHMJ5GmIov7jcwuFnREk+O1fp6aAPpEx7tqCArndMwx6uaNpQ8WXTcgqBca/LinkjZOqwNyApVLZI41st4xW4LTbsq0PwOokm862YRYhpULvn/mnCN4V+YXaJ+YwWzEzLsRpdOXgEx2fa7Mg3CgpCMtJrgEJzCFwFUx7/R4bJL62YNqSi/fjxkWcyMNj8ljef5GUfFCU4rilyOiwSL/a0LDc60zN0lbkwcyGLnQBRqYNFiwCWqvGiswj2rGLo764Uhvx5ReWvIgvk3LtSrKOzze+6QAhvrYPyGdKQhgB0v19tbamBjl+xULNDshnVVv4YoZAlMuiIKt9QsGvJacz46h1aWUwJS1ZQxUm+SKbbdmbgNW+dHOCmAFmo7Qh2wC6/N2Qa1xo15HI9O7GSjSTX1ajiqnn3DgPH+ZYbt/w1LP/n+omFLzU8dOKTH5pqkuFhrHyRLPie8Wq3+S4cRR8pLmzZO5NHpnXXOh1RaipP4FoGHMTkd28RzkhXmtbT775Cq9SOVlEOKyTnbGBCKgtrcFcYYJ21JUnqTLQlYRXbVhR4ic3LHd70M9oGoAZk8lQXynPne4sPqLt36b9Kb2+8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(10070799003)(7416014)(366016)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(261022075727099003)(10067099003)(261102123227099003)(261009223027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022113327099003)(261022105027099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MTlCTG5IeEVvZExMNnZFa2xsL3RQLzdYTUJKRnVkUmo1czZZdGZGTmM5RmhV?=
 =?utf-8?B?anVMZU53U3BlMGVGREE1M3YxRjRXcVJIaHJFSWVmTysvZzJkeHhSWTZsaWF0?=
 =?utf-8?B?Ung1SGl3b1BtTVJjb0xyNEQrMU9NUjlMMUtjbmpVTjFtYi8zRDgxbG14a0Mx?=
 =?utf-8?B?aUc4Rk5KejkxQ0xVMXBMaVBJVG1uUUI4bXJOdjMvVU1jNUdzdHd3UW5wNDRS?=
 =?utf-8?B?anZUNnpVcjl6YWVnSmg1eXJTbXUrS1lLOHl1NWxqY0JHbFkwbWEyMmRITlpN?=
 =?utf-8?B?UkZBWDhiWDZnL0pLUGpTdVh5TDY2YUJFczFsUTJmRkFka2c4aUg3MFJuN3R0?=
 =?utf-8?B?M05ibzJGNE83c2x2cWxUTHo3SVo4UUVPY1V1b1gxNWJEcHFmZDdaMlRqMjlx?=
 =?utf-8?B?ekJ3M25tSkFPcXBiMTRERUZEeStIZGdIeGs2RmtGektPdkVEZ3RCVU10Njhz?=
 =?utf-8?B?bjdoUXpGckpiNmxBaDVQMDFYTHA5OFB0OXVlTEdleXptOTlQME1uRDY5UFpK?=
 =?utf-8?B?T0NKaDF6ay9hR3dHTjNuV2NlTEZPWjJzcE9CR3ZRczNOMm9pU1FFZElMY1c1?=
 =?utf-8?B?bzdBUUVJRkJLOVNydkk1K1VYRkU0aTRPOXQ5Z200WnFCc0NSa25EUE9JaVU5?=
 =?utf-8?B?SlhuK2duMW03NVRUWlo0NkFoR3E0OUlsMEgvNWxRZUxDd3FoTEhnc0hZUE1w?=
 =?utf-8?B?TjNBZG5SLzFNbTgvR2duVU0yZEo2ZTc3eVhQaUl1YU5hekUzK0dnbHhFdzQw?=
 =?utf-8?B?TmswRys0cTNOSEtVaDY2QjFVb2xMODdOU3N6SVpQRFVTNURHcnhxUzlORnEx?=
 =?utf-8?B?SERBNUhLa3A1b3RYajY2Zi9WNUtSeWpBOU1ZR0w0RGNEamE0ZGVjTkRPc0Uy?=
 =?utf-8?B?YkpVbSszNzJlMFI5YVJQN3FhTlRreVlHQjhuNVpVZnpKQkRwL0dPME0vM3NZ?=
 =?utf-8?B?aGdISlo5cXNuWEF0TDVxeXFZbUxwaitaMzJ2R1RNUFFVU0t2S1BZVSttdytE?=
 =?utf-8?B?NHR5V2Z5eEcvU1k4UWJvVUQvQk5peG1PRmUyUE80aEpHZFJpTE9tK093SlhV?=
 =?utf-8?B?OW4rUExNeHZzV0lTbFA0alFJbmhtV3FaOHgvZHVFMHdKL2M0ZkVVUFZ5ME1P?=
 =?utf-8?B?M3RqV005UWVrNW1QQlVqdXgzeXVDL1VVQWV4eWY4clpQU3BzMXBMa3VwcTZO?=
 =?utf-8?B?dzB6QUQ1T242aXFyNyt0d0tOMy8rdFhWOGVXeWdCWnkxR3ZINTFVOUM5QklL?=
 =?utf-8?B?RHpwV0QxbFNHaXpGOTRWTngrSmpueUZ0eFhibW5QNGh5SktVSkRPcEMxcTVm?=
 =?utf-8?B?d0tkUEhuMjA2ek5MZDVrN256VnVzaUVVeG1VZXJWL3dEWU5hZjFNeDlENzZO?=
 =?utf-8?B?Mmx6YkVPbWNEa3QweWk2SmQwV0FUVStzY29jOVR1MDV4cjRrT0JQMnVGMG5k?=
 =?utf-8?B?MkxGbFcvUnBmZ2l4Z2xzMFArUHFpaDZUL1Y0MUNTM0kydVMyVXpsczBxZVZ3?=
 =?utf-8?B?UW1xdlA4ZVNiRmJ2QkxyeFk1cXFQY1JMUmpqYWxaU0RDb1h2dDU5bDJvcUJO?=
 =?utf-8?B?UXlmS1hmUVprWDdyMVRQT2tlbDQ2TDc2dGZ4aCttRG0zTmdwQTRvQTBhMEww?=
 =?utf-8?B?UnpYSi94VnhWZlZyMFcwdWxvZVltcDMxWEc3SitvckVycmVzdmp3eVBhODJD?=
 =?utf-8?B?RDVJU3FhMDlhN3VQcjN4S2t1WkQ3UjNEZElPdzhnZ3JBVm9FeDUwRUptQTFQ?=
 =?utf-8?B?SktCUk8rYnBBSThxMDJhaHlGL0RzNUs5NiswdUNMVnB5a280ZytzTU1hMUlq?=
 =?utf-8?B?YjBhbExSeHFqWGk4K1lsbHNJbjBnUFh0NzVGZDdqcVllWjEvSEhNelNTMS9S?=
 =?utf-8?B?azhGcE40dkptaVJobjF1TnZRMjRLUnlHZUJLbVB3V2owTGROTFIwU2dHck5i?=
 =?utf-8?B?amxPR2d5NWN1N0ZvVnAvTXViK0NaQ2NLQllvbEJCV0JPajVZVkc0Sk04c3RQ?=
 =?utf-8?B?LzZmNVVScVBwMkZUY3NFTGIwL01RbzhaSHVseTVVclJsK0QyWDN3V2JHLzhi?=
 =?utf-8?B?UFFNZERKUEdaUGV2TW9SZDVlVUlmeFBFK24zdnM4d2tlSnJ3UURtRTJRMzU3?=
 =?utf-8?B?VzB0Yk5zUzZlbGNtQW1MbmZjRzZQOTRRcVgwalpVakZ1aWxPUzkrQ1NCeTB3?=
 =?utf-8?B?SEdDeUpUc3kycVEwanpIU1ZtZnhqc2Urd05Zd0hLQUVXblFGa3hTM2hiRGhh?=
 =?utf-8?B?UEo3WVlKQk5jNmFsT2VYVkR5Q3M1d2FkS1NwR2VKTUY5aTFZdTZsV2R2WWZs?=
 =?utf-8?B?UjVVU0ZRaWRoaGNnNjBpNGEvdS9Rd3V1YkZrVzNwMHl6b3NLNFlsTnVybU5i?=
 =?utf-8?Q?OkUR9tli+euSxIf7Ox3BMmEcPi1w3E9hWHBPW+VJ4H4g9?=
X-MS-Exchange-AntiSpam-MessageData-1: 9nkY46BgEZIEfg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 59faebdb-faf8-4344-0ae5-08df5cdaee87
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:45:48.7421 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MKFgBhwjAG9zwTPLQMD/bHWazZIh9zvWYKQiWxsOaQ6RViw0o9ShIPK0ffQ6IzUUVy82D8rdpjSAExuOL8aMrQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB616689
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 7, 2026 at 1:37 PM JST, Eliot Courtney wrote:
> On Fri Dec 4, 2026 at 1:16 PM JST, Alexandre Courbot wrote:
>> An element whose framing is valid but whose NVDM type is neither RPC nor
>> GMC currently fails the receive with EIO and stays at the head of the
>> queue, which stalls it for good.
>>
>> Its length is known, so log it and move past it instead, as OpenRM does.
>>
>> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
>> ---
>>  Documentation/gpu/nova/core/interrupts.rst |  8 ++++----
>>  drivers/gpu/nova-core/gsp/cmdq.rs          | 24 ++++++++++++-----------=
-
>>  drivers/gpu/nova-core/gsp/fw.rs            |  5 +++++
>>  3 files changed, 21 insertions(+), 16 deletions(-)
>>
>> diff --git a/Documentation/gpu/nova/core/interrupts.rst b/Documentation/=
gpu/nova/core/interrupts.rst
>> index a155c0532cfc..bb3509f636a3 100644
>> --- a/Documentation/gpu/nova/core/interrupts.rst
>> +++ b/Documentation/gpu/nova/core/interrupts.rst
>> @@ -581,16 +581,16 @@ reply or an unsolicited event:
>> =20
>>  GMC replies match on command ID and sequence number, and GMC events arr=
iving
>>  during a wait go to the caller's handler; unclaimed replies and unknown=
 command
>> -IDs are logged at warning level, and other GMC events are dropped.
>> +IDs are logged at warning level, and other GMC events are dropped. Elem=
ents of
>> +unsupported NVDM types are also logged at warning level and dropped.
>> =20
>>  A command's reply must carry the RPC sequence number that nova-core wro=
te into
>>  the command, as well as its function code to be considered a reply to t=
hat
>>  command. An unsolicited event answers no command, so a caller awaiting =
one
>>  matches on the function code alone.
>> =20
>> -The read pointer advances past every valid element, whether it matched =
or was
>> -an event. An element that fails framing or message-header validation, o=
r
>> -carries an unsupported NVDM type, stays at the queue head and every lat=
er
>> +The read pointer advances past every element that passes framing and
>> +message-header validation; otherwise it stays at the queue head and eve=
ry later
>>  receive fails with ``EIO`` until the device is reset.
>> =20
>>  The polling path and the IRQ thread both read the queue under the comma=
nd-queue
>> diff --git a/drivers/gpu/nova-core/gsp/cmdq.rs b/drivers/gpu/nova-core/g=
sp/cmdq.rs
>> index f6bede6a77e7..f526558d4d59 100644
>> --- a/drivers/gpu/nova-core/gsp/cmdq.rs
>> +++ b/drivers/gpu/nova-core/gsp/cmdq.rs
>> @@ -57,7 +57,10 @@
>>          GSP_PAGE_SHIFT,
>>          GSP_PAGE_SIZE, //
>>      },
>> -    mctp::NvdmType,
>> +    mctp::{
>> +        NvdmHeader,
>> +        NvdmType, //
>> +    },
>>      num, //
>>  };
>> =20
>> @@ -432,6 +435,8 @@ enum GspParsedMessage<'a> {
>>      Rpc(rpc::RpcMessage<'a>),
>>      /// A [GMC message](gmc::GmcMessage).
>>      Gmc(gmc::GmcMessage<'a>),
>> +    /// A message of a type that the queue does not use.
>> +    Other(NvdmHeader),
>>  }
>> =20
>>  impl GspParsedMessage<'_> {
>> @@ -440,6 +445,9 @@ fn log(&self, dev: &device::Device) {
>>          match self {
>>              GspParsedMessage::Rpc(rpc) =3D> rpc.log(dev),
>>              GspParsedMessage::Gmc(gmc) =3D> gmc.log(dev),
>> +            GspParsedMessage::Other(nvdm_header) =3D> {
>> +                dev_warn!(dev, "GSP receive: ignoring {:?}\n", nvdm_hea=
der);
>> +            }
>
> Actually AFAICT openrm doesn't warn here, it just silently ignores. Here
> we have some un-ratelimited warning, plus the same for unknown GMC and
> RPC messages (see gmc.rs:log). It's expected that future FW versions can
> add new e.g. GMC message types, and the FW stability guarantees should
> mean that additive things like a new MCTP message type, or new GMC
> message kind should not be required to handle for things to still work.
>
> So I am worried that this means we may end up doing a lot of logspam
> warnings when a newer FW adds some new message (both here, but also in
> the GmcMessage::log fn etc). For now I think it's ok but may be worth
> considering rate limiting, or dropping this to dbg, or something. WDYT?
>
> This is a preexisting issue so ok to do in a follow-up.

Would it be ok if I changed this to `dev_dbg`?

>
>>          }
>>      }
>>  }
>> @@ -645,9 +653,8 @@ fn wait_for_msg(&self, timeout: Delta) -> Result<Gsp=
Message<'_>> {
>>      /// # Errors
>>      ///
>>      /// - `ETIMEDOUT` if `timeout` has elapsed before any message becom=
es available.
>> -    /// - `EIO` if a message fails framing validation, or carries an NV=
DM type that the queue does
>> -    ///   not use. In this case, the read pointer does not advance and =
the queue is stalled. This
>> -    ///   is a fatal error.
>> +    /// - `EIO` if a message fails framing validation. In this case, th=
e read pointer does not
>> +    ///   advance and the queue is stalled. This is a fatal error.
>>      ///
>>      /// If an error is returned, then `f` has not been called.
>>      ///
>> @@ -669,14 +676,7 @@ fn consume_element<R>(
>>              Ok(NvdmType::GmcApi) =3D> {
>>                  GspParsedMessage::Gmc(gmc::GmcMessage::parse(self.dev, =
message)?)
>>              }
>> -            nvdm_type =3D> {
>> -                dev_err!(
>> -                    &self.dev,
>> -                    "GSP receive: unexpected NVDM type {:?}\n",
>> -                    nvdm_type
>> -                );
>> -                return Err(EIO);
>> -            }
>> +            _ =3D> GspParsedMessage::Other(message.header.nvdm_header()=
),
>>          };
>> =20
>>          let res =3D f(message);
>> diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp=
/fw.rs
>> index a576fc86708c..5fd8cff209df 100644
>> --- a/drivers/gpu/nova-core/gsp/fw.rs
>> +++ b/drivers/gpu/nova-core/gsp/fw.rs
>> @@ -665,6 +665,11 @@ pub(crate) fn element_count(&self) -> u32 {
>>          self.mctp_payload_size.div_ceil(cv!(GSP_PAGE_SIZE))
>>      }
>> =20
>> +    /// Returns the NVDM header of the message following this header.
>> +    pub(crate) fn nvdm_header(&self) -> NvdmHeader {
>> +        self.nvdm_header
>> +    }
>> +
>
> If we add this, the below `nvdm_type` seems a little redundant since you
> can access through NvdmHeader, plus it's only used once.

Indeed - removed it, thanks!
