Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85759606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 13:09:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=pDMC3jnb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E97F21121D9;
	Wed,  2 Dec 2026 13:09:37 +0000 (UTC)
Received: from CWXP265CU009.outbound.protection.outlook.com
 (mail-ukwestazon11021105.outbound.protection.outlook.com [52.101.100.105])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EED301121C5
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 13:09:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VNmL+b5FOegFkFgJSPgwGsS/zWlZsqMW1OJosKGCwt5JQ2DAp9VOscva/UNlZDy+ig6KDHjd3p4t4Rf/v345bKLgFbk5guXhNnZGzYV3x6jviw1PX2jqhN278h2y1VF5Fq4U3h6E7xXbwmk2MKtb7oRXkOIti9fCmNu9HEI4dSKot3EQZ2iWRsammEzxD5RpfQgSj0M1/+vBj3EwKo19rvpmvit5frL74OdkT8adtDE4Strb5DZVS2b3lJZn7VhzD19ISce1dhwHtp6S7G/gdSczin+19/38grRGAjHY+tFJR91TUVn6i1yBpqRv4f3D3NVlYbgF400zYqzut0eNlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5ZDUOmOateCREteXyJV0bwg1nticb6hC3DCMuyCnfO4=;
 b=JFSS0XrIW3j3gYdLJeAVyjwGKWhbykZ18AP+qDACUvz7HAjGEEObMxOBbAxaA1e70CafTk//dJrX5zQ+S8onsiMAjIeTbKLXQ4H/Sfuu8RdgV+Zxgv6tDjgaAlLAfHkyguc+4YNvRm+rsWu17QN3mu4/GJAJki4GCBJMbeNSRhGWJTY0r6TssN4bW7MC5SKaMkh63x2CVXtyzReTHWzCNa7oDylaJoPFaIXFmaj9uyypg2q1OBSQwTfsr0vTbZe9FgkUquN1gP6pNGRRJBYvtRAGROySsBuNSlsruuukVrfjKTTD7Ov5mvi1IPUJLXXbdBP5PEtBwrg+cfmYFFXLkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5ZDUOmOateCREteXyJV0bwg1nticb6hC3DCMuyCnfO4=;
 b=pDMC3jnbLczQmFBjdCIqNg1umv+EzVUzWYZSeUriAGOyviYooWJUIz06/aqsiREX4f4HfR2dJa97L/20TDqlM7+njQfBNvDMfF5FUh2JUKLOJ0DLT7tIX6VLNTGlXS2rOtzlvh6cO3gSB70+3XknvyQ4HTpvJyGVaMZx3gEnDcs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CW1P265MB9022.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:26c::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 13:09:28 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 13:09:28 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 13:09:26 +0000
Message-Id: <DNA9RV0UX5G4.2TDR5PSQM2FPC@garyguo.net>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Gary Guo" <gary@kernel.org>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, "Gary Guo" <gary@garyguo.net>
Subject: Re: [PATCH] gpu: nova-core: migrate to `kernel::num::casts`
From: "Gary Guo" <gary@garyguo.net>
X-Mailer: aerc 0.22.0
References: <20261130-dev-nova-num-v1-1-6f8e19907b9d@garyguo.net>
 <DNA1TZ0WZKWN.1F08MI3NYYCZA@nvidia.com>
In-Reply-To: <DNA1TZ0WZKWN.1F08MI3NYYCZA@nvidia.com>
X-ClientProxiedBy: LO4P123CA0687.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:37b::13) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CW1P265MB9022:EE_
X-MS-Office365-Filtering-Correlation-Id: 1416fe86-230a-4aa6-214e-08df50757ec2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|10070799003|1800799024|366016|10067099003|56012099006|261022075727099003|261021123027099003|261022105027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|22082099003|18002099003|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: xntATR6gGhPqKC5xpyr281eAPxf6G78lHPOFstwglC6RJDtofNq0uNzearXMtmPg1rjK0yGdWt1zI9dWKK9Ed/CawrI8dX9YSfOLT/rGGSoEbqxJCboQfTbly59zp6CxgNJcS3HZdj1U75mvRltUm2Nl/RB4M89KwUd/xlDQ5f2v88zv7DOkMK0oNAsdQonKiBiYVuCgCMwhnanEL7RLvrBxFy/9jyWOKAMvw3Y9QoAcHupzERgmKj6XUTmh9474n6GK3uqk1AC9bzR9NA48wcc5tuj3oJEDZJLMef0sfeZWFct/6C2AJkmmeg8MjmB084NhMR5UwZn0ItHfKpPVyMVYEuc8nzKQa04/tn26zzz2G3R2l1d5XJ9EBWhSkTe3W2TnwrqxbPXcxKgvCnpCnXxW4zs5aDIWZWJiFSqwM9W3qyKKFkqyAeTT5pqHq7f2q6Z6UPxEjAOUoJrPHTKcDIsm/Ei2YbSlV9JDQTpUk5oSimNLZFOUM0FDFlxXAXMvHx1l5sa17UOsB7nvAclnuGe9scweE2/B64bndE0ABfwpKRff3oFgH85S+oHynmb5hesS0gwhxcfbC/mU9mYeRRZThaKtsLjv9yOrJ00ig/lbX3oTlfKIE05TCffnfcft
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(10070799003)(1800799024)(366016)(10067099003)(56012099006)(261022075727099003)(261021123027099003)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cCt0ODlCZ2g5YnlmWDdOMjdmdktLZmc3RTJQQis1RzFxQ2RVeHF2ajlHLzU4?=
 =?utf-8?B?R1cvb1lJcXNtNVhxTnRzL1Z6aWNubjludFZ5djJIeUcxazQyYXRqQStVZnJW?=
 =?utf-8?B?TitjU2xFemE3NW40NTRiUnA5eXRVU2tPUjI0QjFDMU1rYy9BQml6eVcyWUE2?=
 =?utf-8?B?YjBLSVJBa0JHOUllWFNqN1A5dG9GYjN0cnV0cDYvT1hIcEJWUEMwTjIxWkUv?=
 =?utf-8?B?MmZaY1I0ZVZ1STJoeTc3cnpjeHdqeHBIdE9rM2ZQVGdEM1lRM0dBb2s2ditG?=
 =?utf-8?B?V0dGR0EweC9GNTIzVlhTWGxycUVXTUxyNzhKZUFVUWFuUTA2aUFiRGVWdzRY?=
 =?utf-8?B?WHR5czJLV09GVVR3cURPcFJWblU1VXR3ZG1RZHMxRjJTcmFPTFRacCt3bTNG?=
 =?utf-8?B?MlR2d0x3UmZyQWJYWk9BcC93R3lDWTVtU0VJU0tFUzk5WnRNbmFwQWpjcldV?=
 =?utf-8?B?eGVpenZKQjdkdWNtYmxXRWUvRWVxWk9MMHQxZzVJZFN5M28xRWpZcmo5dTA5?=
 =?utf-8?B?MS9lbmc0N1NUU2FkemdWcmd4S2RyYTBoNk1NL1dGaTJhWWhndWs3YU1SV1Vm?=
 =?utf-8?B?WVR1TFkrODhRR0llci9pbXNqYjlmaVgvMFlkT2RkSURJejdkYVFzdW81cEJx?=
 =?utf-8?B?Nkd1dkRkRDF2TmhpUXA2NTNYUVRoTVRWdlM1cW9VWk5ieXBleS9WMmZ2MXVo?=
 =?utf-8?B?d05kS0lGa0pjZ3BjOTZxdUhpeHU1QlFsU3VjTzFJNUZvelNoT2w0Ny9YeXA5?=
 =?utf-8?B?WlZtbm9Pc3BwUDV4L0ZYdjFUWGpQdmwxZGNuWkViZ1FpZ0F3YlpjSncrTFoz?=
 =?utf-8?B?WGV1a21UekM3WlowYmVlTTlLWUpUcFpyRWtIVjNOWHhPL0kxcDhaOUpDS1hu?=
 =?utf-8?B?WWlnNDdKek1ic3VqenNGMTVFOGhFTlloTWVlemZtcWdwWnMyRUY1VXJwL1BO?=
 =?utf-8?B?VGpzd2tBeDFDZEYzMTd3MmtiQlFQS1pUajI2ZjRXYU5Vc2tlMmd0cURqTlA3?=
 =?utf-8?B?YjJaR2w2d3RkeTJtNGhLMFNSRjFvbmtOV2ZwV3hZUzBYY2FEeHlNMXQ0TmRX?=
 =?utf-8?B?bkpzSTNia2Vkc1ZXREF2d2pNTk0xWTF6ZzlqbnRjMElkdWdRUHNYUitIbWZZ?=
 =?utf-8?B?VGVVYVUwZSt1TW1tVzhPTnV5N0kzV1k5RHpmQkxxMnljQkFoSlJjVC85QnR4?=
 =?utf-8?B?a3FXY2VLSnYrVTZ0eks0R0tOOGtjN1poVGQ5d3BkSDYzeHNoUkY3WWhRVnZv?=
 =?utf-8?B?RC9LcHorMDdFRlJzb280a1ltMUdyQ0wzU3l3TEM3b2RHa0htdzdGVlpaQ01j?=
 =?utf-8?B?MStMbUc0WkNNV0xHdU1iQUVOWEI4bi9TdVlGYWlFbmxBenpZODFjdmdOR3E4?=
 =?utf-8?B?NnoxNkhWbnJWUC9acnI5YnpnTnZiU3pGSU1EWFM5V1l6Qzl2MTJTdDZCY29j?=
 =?utf-8?B?cnpXelhGY3E4THF6ME1TTW5rbGZBU0tHYi9jMVkxNkJRekNoUDZUSFp6YWc1?=
 =?utf-8?B?a1ZrYTRTR3ptbmpYVFVrWGtvQU1SK0FWdm15dkFmSWhoSjNKTDhVUXZUdCtp?=
 =?utf-8?B?aVhGZVNpdXJFYlExS05YbVoreXI3OFNXazBQT1I1L2xFZEVDeG91TGZVTWFR?=
 =?utf-8?B?dGp0dzkxYTZIKzJLTDFaN2J5QWF6eXlwOXV3M3RoeXd2dHV5SW9XTFRNZ0ZK?=
 =?utf-8?B?ODlWSmZIMEZXc2lNMmUvMkVIcy85TUpLRUR6QXJSb0pjaFIzUWd5SEIzM09n?=
 =?utf-8?B?VlR2TXJjbm4xOXdZWUNwTWtmcGFJc2R3ck9veEtpTlJJOTNBSDQ0QzA4Ry9t?=
 =?utf-8?B?VWpQbVE2SytSdmw2M2JrclNFU0pvdm9DRHNZcGhWMnpZNEtBbEpKTnRUaU5T?=
 =?utf-8?B?ZnBCSW1YY0k4T2IrSy8rZE1TSFBIWFZpSk1tWFFxTmx4NjFWdVhVSmtXeURu?=
 =?utf-8?B?bSsrNkxMaXlsWWpNUXZDUWxONDhyd05yV3AvQnVRQjBmcDFDWitER1o5Qllu?=
 =?utf-8?B?SnZHNmFkSGxXemV0MlNya0IzYjhrMFFmTHRGZ3NzT3AyWmMxNXAzVnVGUzRB?=
 =?utf-8?B?amVGek1nbk5JSEY0TFlIZWUrSWFHMXhrNTl0ZnE1YVI2QTlGMTVlaXRBdmh6?=
 =?utf-8?B?dkw3R2xPaTZ1UFQyeXpKWEd0YkVqdHNkcnFZVExKbGYrR0ZhNFBLNlJxSmI0?=
 =?utf-8?B?N1Nac0VQbUNmbGxzbkFhR1o5RjF4WGlBUVBUYWZ5dkFEY0ZxbHZ2R0ZUNUZa?=
 =?utf-8?B?dStrbVBiZko2cFYraG5pZ1k2UHRSMGJFRlpDeXZaUkM1N0hvR0JXRWkxeHhq?=
 =?utf-8?B?T2JLNkhNS2ZRLzN6UXNYd0JrcCtTREtYT3FSREpscGZPU0R0ek5tZz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 1416fe86-230a-4aa6-214e-08df50757ec2
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 13:09:28.0229 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NJ7A2SnWKlbVQiYdfAo6U8ZSFMsblG1wtRitp+2ldf0vIaJWph+NCOkRYZvqZCy9A4rSL5WHHphs5xRGK62dTg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CW1P265MB9022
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 2, 2026 at 6:56 AM GMT, Alexandre Courbot wrote:
> On Mon Nov 30, 2026 at 10:07 PM JST, Gary Guo wrote:
>> From: Gary Guo <gary@garyguo.net>
>>
>> Migrate users of the Nova's internal `num` module over to the
>> `kernel::num::casts` instead. `FromSafeCast` and `IntoSafeCast` are
>> migrated to the same-named traits or their `Arch` variant; `uX_as_uY`
>> methods are migrated to `FromSafeCast`/`IntoSafeCast` outside const
>> contexts and migrated to `cv!` macro inside const context.
>>
>> Signed-off-by: Gary Guo <gary@garyguo.net>
>> ---
>>  drivers/gpu/nova-core/falcon.rs                    |   2 +-
>>  drivers/gpu/nova-core/falcon/fsp.rs                |   4 +-
>>  drivers/gpu/nova-core/fb.rs                        |   2 +-
>>  drivers/gpu/nova-core/firmware.rs                  |   2 +-
>>  drivers/gpu/nova-core/firmware/booter.rs           |   2 +-
>>  drivers/gpu/nova-core/firmware/fwsec.rs            |   2 +-
>>  drivers/gpu/nova-core/firmware/fwsec/bootloader.rs |   2 +-
>>  drivers/gpu/nova-core/firmware/gen_bootloader.rs   |   2 +-
>>  drivers/gpu/nova-core/firmware/gsp.rs              |   2 +-
>>  drivers/gpu/nova-core/firmware/radix3.rs           |   6 +-
>>  drivers/gpu/nova-core/firmware/tlv.rs              |   8 +-
>>  drivers/gpu/nova-core/gsp.rs                       |   4 +-
>>  drivers/gpu/nova-core/gsp/cmdq.rs                  |   3 +-
>>  drivers/gpu/nova-core/gsp/fw.rs                    |  14 +-
>>  drivers/gpu/nova-core/gsp/fw/commands.rs           |   2 +-
>>  drivers/gpu/nova-core/gsp/nvkv/decode.rs           |  18 ++-
>>  drivers/gpu/nova-core/gsp/sequencer.rs             |   2 +-
>>  drivers/gpu/nova-core/irq/interrupt_tree.rs        |  20 +--
>>  drivers/gpu/nova-core/mctp.rs                      |   7 +-
>>  drivers/gpu/nova-core/mm/bar_user.rs               |  20 ++-
>>  drivers/gpu/nova-core/mm/pagetable/map.rs          |  18 +--
>>  drivers/gpu/nova-core/mm/pagetable/walk.rs         |  24 ++--
>>  drivers/gpu/nova-core/mm/pramin.rs                 |   7 +-
>>  drivers/gpu/nova-core/mm/vmm.rs                    |  17 +--
>>  drivers/gpu/nova-core/num.rs                       | 158 --------------=
-------
>>  drivers/gpu/nova-core/vbios.rs                     |   2 +-
>>  26 files changed, 94 insertions(+), 256 deletions(-)
>
> There have been a couple of efforts to do that already (most recent
> being [1] IIRC), but landing it has been tricky and pending on the
> availability of `cv!`.

I did searched the list quite extensively and I didn't find one in this cyc=
le,
so I sent this one.

>
> And with all the code landing in Nova at the moment this is going to be
> difficult to apply, actually this already results in lots of conflicts
> on today's drm-rust-next.

The good part is that if we skip removing content from num.rs , then you ca=
n
just leave conflicting file untouched and leave the rest as follow-up?

Or the idea is to avoid this introducing conflicts to the patches that you'=
re
about to apply?

>
> If we want to get this in soon, I think a good point to land this would
> be after the r000 switch and before we start landing the vGPU patches. I
> can point you to the tree once I have a better idea of what it will look
> like, or I can revive my own patch if you prefer.

Not necessarily "soon", but given that we spent a few cycles on this I'd
definitely like to see this landing this cycle. The time point you suggeste=
d is
fine; if you let me know then I can do a quick re-spin (or if you want to s=
end a
version for me to just review it's fine too).

Best,
Gary

>
> [1] https://lore.kernel.org/all/20260828-nova_num-v1-0-e21f17ba4127@nvidi=
a.com/


