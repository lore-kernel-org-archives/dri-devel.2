Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A8B8606A337
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 05:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OkrmOTNF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B8F510E335;
	Mon, 30 Nov 2026 05:14:21 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010033.outbound.protection.outlook.com [52.101.201.33])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A86FE10E335;
 Mon, 30 Nov 2026 05:14:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=INSZdmAxzcHrpxetv4HU8trJnol1CL83tc1U9WacMTnEymQPQytbuUe+QaOIMSHd2FAZlpX37vyDoFvW7Yod1+L4lf7RMJFuv0ck8tLm83Al1xVp8PtnoBOA42iJdxhvtHmUdfOyiCq8WkqOfL8lJX1WYqspNLFsZqM1Dp/m8iyC51sU14RM7y37hdcllS1n6h79AAaQvWZh7o4YbeuPbISuX8dE9PvbYGt1Qwtepz+2aYYkn9qzDWHYj+aq2fFcs4ShicP0djRTqEESXvajD1yLzEptcUuL8U31bFL0gEuaQVJL5PDNWqRPXJgJaBYJgphlNZVBYkFR80dX6l5kVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IUWZRuE9CaagOID8n0reqJlIi2XnCcAMQEsHaeS+vlw=;
 b=V1Px9rSZYCWUqGZK+kMwHZQQcx1fMKKFz29Yql/DcHLXIxUJmW46QsKavLmTtQfbp9ChdAnimVIRpUwSL4AvbEdYFC6tch2F5oZErLtwfnDOONg7bA8e/CfLQT5e75R6LI1iNo/vIXfRjfarf/T+kDUrCE+WcTz8bR3jydJB93FI02fStDnLyYOjUDJcEHNhFHjXcr9Xsft7IJttwyP5WXJIsMAloy0aV/ES0OcbckktS96jf3NkM/TjmmXlh6tnY73OpAGFzXguyBOrmD8U9kLeK11UhOxmvGdf79UNPiLjgPhdLHy0ZUJYxBFPNXbdP/rVHlEF10cr1El9g7f1xw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IUWZRuE9CaagOID8n0reqJlIi2XnCcAMQEsHaeS+vlw=;
 b=OkrmOTNFgga5sLNOgQn/ITRdK4ZLpUt2Bn3F4gG0xFBuyhAQfTOabBX1xUUiocqCCr7MVOfJ7gR25AHq9bo6OxnwLSiz1EyWVmZM3dNhg9PTXPjJDuxXGpv88V6sOUGjmtPj4a2rifnfMWf/xUlxevEENpYlP+0U793tBJWOTY6SWSZ+iFXTbQMkkJeabFJdtBNzi6SMRfgRQt1qY4WODoNcQVDn+vpISUSiFEXoP4YlLohBwEQ1biX9B5XdJ3dTUjUgDFnEGLlFW1d8nk+pcsP1nBv3zSexLs4r63m5Gc9XghMM06NT7eIiBzKC9TAdx69o+8041UrNL8FRTUXLjg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by IA3PR12MB718185.namprd12.prod.outlook.com (2603:10b6:208:61d::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 05:14:12 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Mon, 30 Nov 2026
 05:14:12 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 14:14:09 +0900
Message-Id: <DN8AEV47DCKP.IRCHDR7F9YRT@nvidia.com>
To: "Eliot Courtney" <ecourtney@nvidia.com>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Zhi Wang"
 <zhiw@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH v2 05/11] gpu: nova-core: gsp: logbuffer: add
 LogBuffers::init_arguments()
From: "Alexandre Courbot" <acourbot@nvidia.com>
References: <20261130-nova-r000-staging-v2-0-afd079026a61@nvidia.com>
 <20261130-nova-r000-staging-v2-5-afd079026a61@nvidia.com>
 <DN86UYPJLMDO.2OHLL13T5OIH0@nvidia.com>
In-Reply-To: <DN86UYPJLMDO.2OHLL13T5OIH0@nvidia.com>
X-ClientProxiedBy: TY6P286CA0032.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:3b7::16) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|IA3PR12MB718185:EE_
X-MS-Office365-Filtering-Correlation-Id: 9e5ec59e-99c0-472a-304b-08df4ea0c596
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|10070799003|376014|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|5023799004|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: AS6srPL2N4ee2+IwUaLt42HPvv/Ko1GP5Ysop1Y9vm8G4AAa2Xj1+tJHlx5pBsoRlvcBaTMWEYRJceVHLB8014Wm9lAsAj70+O9mZ/5ssAsIf85KrEmp9z1yMxpL6XgSfYm40E464x6raJ6YIXeBQhQ/Z5Wv5EzhNaVuI6R3M+CF0mSGoTvzEQSgnrYZZSStFbNbG/6w1sMWXyQfufMLpzrGCdMLr8xYMWqt/iJA5jiJN+R/gFVbE+oPHNHPbEyGBWI9emcAI6bjH2Sfurx04EP3YmZ+31mQq6l8z3A630kFUXf/YH6zIOMjmb8BEMssFgaa0lbHWP8jBNQdAV40jLawsBbfoN5RSJUgliIadB/P7xVejG3BPH2wiBaq1hJRd9uqLYbQOoT5axMfMPZOGoA4TNWvkuqakafcNZR6as/t5OfB38pPsePrd8RSOsY2wa5RjcRbTJbKIhZ6tBVj7paikiw/V/r+D1qj+jwnDIyCp0yakUARDckgXOyFH6QN9RwNz0utf3DrtHP5n403W4K2+ukyQKsg6wFGtX4ZnumZDdTgNsGHJzFJwKduToeqGg4DolMljcHlwXwi0D7O/woffV6N4JcC2HhZlpq5h7TPLagFfPn9yycLPwxaMGnKfPVr64ooIhzlFUqCFu1/kiDhS8afw0W9/VPkRct8EUE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(376014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(5023799004)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N2t3eVU5TmNkb1Z0NmFvc2s2aTloUmN6dk1MT0R1a1JSaFA1SHVlbWdTVmlM?=
 =?utf-8?B?VmhESTlWdEdZUXJTYVljeFFPcDZTQ1drNDV3V3l5R3o5QzMxNTRMOElGcWoz?=
 =?utf-8?B?UFdxbnZ6SnNwaHhhTWxaQXZTM0toSTJqMDV5UnBzc2k4aGxUZGs3SStQVU12?=
 =?utf-8?B?MlU2Zy9XSlNRWlhuT2NMT1VRRmsvWEU3dms2TWttQjM5UzIxazhPNWtRMjFr?=
 =?utf-8?B?ZjZET2VxZlk3TGovWk9kTWRnTHZWbnlHMjlMOFI3TEltNVBMSEZ6Z0VuUG4y?=
 =?utf-8?B?VlFCZXM1aUJXR3A4WHlHWjlOYVZQTWhvT2FheUhDbGRLcGhmMTFFbE9jNmpt?=
 =?utf-8?B?TjR5Tk1qbTNsMUdzdnNZL2IwWEVlVnRUWUZ1MUFYT3BTaXl4NFdERlZEYlJ0?=
 =?utf-8?B?ODFzb2p3OVBGQS9aT0NBZDdMc3ZDckJnc3RDWkdGK2Q5V2RzS2dhb3dVWVk1?=
 =?utf-8?B?MGlPanE3N0RnL2tIYlZUb2FZVnorYWxBSUFKT3pBNktMSURXd0FCNUxPU283?=
 =?utf-8?B?Sk1UTGxvYTdRc3B5MkQ5Q0NudUpJRTVKYkNQYW5xUTFsdjZWNjRqT3NEQlpn?=
 =?utf-8?B?LzE4c3IxT3ZQSlFQcHFUR3FnZjdVS01FMGpuQWI1L0JOZVVTc0dtOHVVZ1RJ?=
 =?utf-8?B?MmlRQVpWTEdKZWVUTWYzWjBhRWRORFVmclFIYUJaaHhtV0V0cHE4WmxIRzRV?=
 =?utf-8?B?bVU0RkZlWWNVbTZFT1pvUTlnOFVOejV4NGhCQ1h2OGRneTEwaWVPMW1HeDJi?=
 =?utf-8?B?eWdjeUFRSFFaKzgzUFpBQUpSdnpZNE9zTHI5YndzNFp5K2RxWEkxK0dPUVh0?=
 =?utf-8?B?Mi9OTWtJUVBvUGJQMnJDc1NzTUFVTlo0WXdFVjdJVkIwQ3VrU3YydUZGS0s4?=
 =?utf-8?B?UzREYmg0bzRBZHRDL3N5aDZ3eTNTVXZjaWxTaHpnbndtRWxXc016M2hnR0tG?=
 =?utf-8?B?QndlU1p1dkFMNVYrSTNNQmhNUzk1RjBFYlNYcitjSjJpN2F0akJjKzh6SHpG?=
 =?utf-8?B?WkJkU0V3VlBacVMwdlFyanc1NXFuZGE0SjN6TFVUcDZGWDZvcWppTVlqb0Rq?=
 =?utf-8?B?bFcyeXg1STFZMGd3VUg4S2l2R29Sd1ZPUzFNM1pkVWg1a1JPRnVFOTBvTW85?=
 =?utf-8?B?dXI3amt6c0dEM3hmc2FRRkZjUHFwbmg2QjJBOEpLSS9LYkhHdXVLdkpJRFpi?=
 =?utf-8?B?UmZ6ZS9wR0pHcFgyQy90VWRvc3lhWDVzWWxQR3VSWHNrdkxNZ0FISENPVXBq?=
 =?utf-8?B?RVAzNnZJbytUWXFabHFMbWtiMWt4UU9pQkhnSXVXblhObTFNSWp6RmgyQ2lD?=
 =?utf-8?B?SVZoSk9WNWNib0FWZEQ5b1dnOEJ0SnR6WlBQdmxZczRUTHVCMENDZFVGMTBa?=
 =?utf-8?B?TTdJQzRKbG0vUVhIYkpRWmZWSVBjUFpVOUkyS2w1K2ErQW5RMjlQaWtuNXdO?=
 =?utf-8?B?UVNSSmt4OXpHZlZnUWl1Y2Fvb1ZtOUs2dHV1L0dtSEM3WnJZUWR6aUV4YXN2?=
 =?utf-8?B?TVI0RitQeFZVT3VjR3JWT2U0MFkxT1NmWE11N1ZXR2lBUXAwOFB5ejg4QTNs?=
 =?utf-8?B?ZjVjbTV4YmpUaU5YSC9iSGRvQVA5ODB6aW9YWTQ1bjZnVTY5YVBldUxRc2JM?=
 =?utf-8?B?RUtxQUN2RytGZHBWNGk5dk96aE5aUDN4WnVxSXVCak9ML2dOK1VISmhJTWMy?=
 =?utf-8?B?ZkRZQzFZYXozcjVIQ1hQUVJjQUZGbTR4NG81NUo0YUJpb0lETlZpS1UwN0xV?=
 =?utf-8?B?Tk9UMC8zMVBJQ3NxUkdDTU9vNmlJbzBINW50OGxTOCs1TkV0RjRwVXcyMmZh?=
 =?utf-8?B?cHdoWEgxQVd0SFdoUit0S1dheU8vVVNaUHBRV1hVZHQvak1ZdEFKNWhMd2RJ?=
 =?utf-8?B?K3B2OC95UDNTcThIOHp5aGsvU3d1V0phanZNVEkrNFlwVDJIWHM2ck9WL3VQ?=
 =?utf-8?B?bGtMYjJvaUhGUVVuQWQzUTZBVmpVRVlLcTV5MmIrOG1Wb2ZMUHVRYi9NYk1X?=
 =?utf-8?B?VEZlazUzeklKWTkxVjMvWmtwbytTcGQwZFNIKzVKRjh3eTlsd3dvRWRPRkgr?=
 =?utf-8?B?c1dEaVVUWWQvWUs2MVZtUVhxOVRmSGVQRER1YjQ2QlhwMGZnTTZVRjJzQjNq?=
 =?utf-8?B?cStLdkFkK3NyS1J5enpUWFJZOTlETlBoSXFGeFBvRks4TmRkUEFPeFlXa0hz?=
 =?utf-8?B?Z2Z0RHJ3QTdwOG5BK3FkTERQdXJaMnl3eE9PeWgvTU1DZ04rbjRaOUhVWEEz?=
 =?utf-8?B?OHEwV2hZcHRCWFhNWjg4NTRlUWlWaDZEY2wya3hKRUh3dXpUSVZqQ25YS1BP?=
 =?utf-8?B?K1FhaDExMExvdUZ4WGoycWNNK0RBcUxVdytSZWEyVkUyMVkwaE03WW5hMkh6?=
 =?utf-8?Q?bT+fQjjDQ9oYvlYdd3FMJ+wibgcQ8AautMOwT+70nitWK?=
X-MS-Exchange-AntiSpam-MessageData-1: 34ZosyZ5YyTG9Q==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9e5ec59e-99c0-472a-304b-08df4ea0c596
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 05:14:12.7626 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /Nw770vWUIfgvnyQcUVnuJPlMXCm4kwyo29Xm8J3hF6rOhT48bJrFjQ+bUd8wJhr3b3nwjUNwksq5rGMyVjyDQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB718185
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Nov 30, 2026 at 11:27 AM JST, Eliot Courtney wrote:
> On Mon Nov 30, 2026 at 12:11 AM JST, Alexandre Courbot wrote:
>> From: John Hubbard <jhubbard@nvidia.com>
>>
>> `Gsp::new()` names each log buffer in the init argument array itself,
>> which requires the buffers to be visible outside of their module.
>>
>> Move that code into `LogBuffers::init_arguments()`, and add
>> `LogBuffers::COUNT` for the index of the argument that follows.
>>
>> No functional change.
>>
>> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
>> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
>> ---
>>  drivers/gpu/nova-core/gsp.rs           | 14 +++----------
>>  drivers/gpu/nova-core/gsp/logbuffer.rs | 37 +++++++++++++++++++++++++++=
+++----
>>  2 files changed, 36 insertions(+), 15 deletions(-)
>>
>> diff --git a/drivers/gpu/nova-core/gsp.rs b/drivers/gpu/nova-core/gsp.rs
>> index bf0028e52e3c..eb5b62aa8bc0 100644
>> --- a/drivers/gpu/nova-core/gsp.rs
>> +++ b/drivers/gpu/nova-core/gsp.rs
>> @@ -137,19 +137,11 @@ pub(crate) fn new(
>>                          GFP_KERNEL,
>>                      )?;
>> =20
>> +                    log_buffers.init_arguments(&mut libos)?;
>>                      libos.init_at(
>> -                        0,
>> -                        LibosMemoryRegionInitArgument::new("LOGINIT", &=
log_buffers.loginit.0),
>> +                        LogBuffers::COUNT,
>> +                        LibosMemoryRegionInitArgument::new("RMARGS", rm=
args),
>>                      )?;
>> -                    libos.init_at(
>> -                        1,
>> -                        LibosMemoryRegionInitArgument::new("LOGINTR", &=
log_buffers.logintr.0),
>> -                    )?;
>> -                    libos.init_at(
>> -                        2,
>> -                        LibosMemoryRegionInitArgument::new("LOGRM", &lo=
g_buffers.logrm.0),
>> -                    )?;
>> -                    libos.init_at(3, LibosMemoryRegionInitArgument::new=
("RMARGS", rmargs))?;
>> =20
>>                      libos.into()
>>                  },
>
> Instead of maintaining a separate constant LogBuffers::COUNT which could
> get out of sync with how many buffers `init_arguments` uses, what about
> returning the count from `init_arguments`? You could also chuck each
> init argument into an array and iterate it to avoid hard coding the
> indices too.

Good idea. Ideally we could also have a writer type that keeps track of
the current index, let me see if that would be difficult to do.
