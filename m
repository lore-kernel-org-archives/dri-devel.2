Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AACD2606A68D
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 04:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QuOBrGff
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 27E8510E6B1;
	Fri,  4 Dec 2026 04:28:18 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010068.outbound.protection.outlook.com [52.101.61.68])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D3E110E6B1;
 Fri,  4 Dec 2026 04:28:12 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ea/EomlJH+4K1G+B1205fJbCG7OHsgTeLtrkJP/iioYqO65sO8/fX+0GOWIx5TyXkKGVs8/B+cVZdDO3RONSlelxWNn/KGez5qyuRYj7kFAhB3cGJlQMe6F9tIfgBVro6xt8mp1nYeMG/NPJxkbMhwpzTMaZwGnDLzjl//JXkEc3ZzVbIMjNZYG4EHynHx1RlXJYdxYVEXz4B6+AcNSGhgUsiqLc4EUU8/XdymXMzkPDJeIOiMMo3VhRv0aeuEQyCJAeziY4H0YYaoK+E2KbFO4kixeA0ghaM8BaxKwncQQsdD6+0hQ6hkkCz5GgPHLbbW0jfM518fB8V8bvFEONrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K6q5HGoLsnHyRDaZOv836Ce2xZgfrkARZZGokb3N5ps=;
 b=UynewzTlIFz4cFL4xuIXeFc+Thdd6spCjsIefH4VSU6q3Cc9IvmEIKzIWDmMd6TmadZtvPqk0KCPwXPSxEQ62FwNYXEGun9BRZ3pt6LfbIOSrC+tPiaCME8TBOCuSIGqeVuA1m78OF3SZ7L6FJBD01VwhhrS9SLRDJHTR2MtLfwC/cxt6Li9DpeN8XJY0RKOvS40W/6peMwU2ZiB4pPLsg6PrsU7Zg2Rc9AxtC3itgtMBVQ5vILifZnW5IsQsqa0sunQnrdY9axVEqC2ug/SpsijFNOyuz94k5rTkQRRG7RwtSqCmbj0QT23J7VlJ5q6i1hBE2H4ilayY8gRJRUAtQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K6q5HGoLsnHyRDaZOv836Ce2xZgfrkARZZGokb3N5ps=;
 b=QuOBrGffYdV54Yh4Hd0iExBOvpJU/HBGhcgiGHl4Ap9oUVGtxvNVJK5u4eaEYPn7oLUyOu8+6dV/PzgCX37ChLf4lmB4XFJbV/U8k1g1SWBkwRqqD3Ts3PVax8PT++midEzhzOye/m23nsYZ43uc3Sbgypf9uYwTBFtW/BImwY8IcDhc+IJDbN8lE0NcinUOEQRGAyRMGtwV4JEmdPf7F0ZrNAApcOVlrvWUKVPYogqsgI7rM+/si3TGe7ybIe0vZs96UXBpISCGgw7vueVCbGgrhjG8RR7iSez2+Syi9YSZnN2A5LSPovctxw/o+g1ezakB/UPz3lgamo1Lr6fd1Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 SA3PR12MB307772.namprd12.prod.outlook.com (2603:10b6:806:516::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 04:28:09 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:28:08 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 13:28:04 +0900
Message-Id: <DNBNXRERZVZB.14HMGB1MHYF69@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Miguel Ojeda"
 <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo"
 <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein"
 <tamird@kernel.org>, =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime Ripard"
 <mripard@kernel.org>, "Thomas Zimmermann" <tzimmermann@suse.de>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>, "Alok Kumar"
 <alkumar@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <rust-for-linux@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH 14/15] gpu: nova-core: gsp: delete the r570 RPC commands
From: "Eliot Courtney" <ecourtney@nvidia.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com>
 <20261203-b4-r000-switch-v1-14-b1463ec6dae2@nvidia.com>
In-Reply-To: <20261203-b4-r000-switch-v1-14-b1463ec6dae2@nvidia.com>
X-ClientProxiedBy: TY4PR01CA0024.jpnprd01.prod.outlook.com
 (2603:1096:405:2bf::18) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|SA3PR12MB307772:EE_
X-MS-Office365-Filtering-Correlation-Id: f1a4a88a-eadd-463c-d109-08df51beffc3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|10070799003|7416014|376014|23010399003|366016|22082099003|18002099003|921020|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261026121527099003|261022075727099003|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: re/1t8VATgoPvH2+gzjpJlMGUSaJ887lK3PH323RawpvGF3u2NqdS+lvyysKBBRI+i9JRFpLuvwwEsZEgtULhL37WjNx436TgjgNBcBIhValuLeHQKP6zYPcw2otoFRslOpMr7ihx0csglKFGGEpTp2PQG5BGl2Zyh2VSZCfYrgMIDszdsakItAvP0/Sh+c6kVFB52CoN1ISmefFyb0IqioV09lIARVDVxwO+LIRGAn+xln+ZtlYN/+pR2s29c9eOutHlskQT1tFDqNo8a/Ly9Af5UuvivEJTv4mxw+GTei7ZdkcRLTaOF2V7KuHmjYReiuKAMAeCnP1mj0Qw98ZESt8t0kKberXQ+QhIBImhk3UghFzKdnkpMoTiMP8E5FcfeMpIuZ7HeI035dKllPZqQL+tXKSt47XNl3erUZhTfxWyMe+uzacdTpFklLMuNB565o1NLsXNSmT6Op4vwrI2AJDCD4T5hB5/ScerKOE+mZokHXaqDrtPcHOibxSROmROBFt7qCB6X1UBXgfbw4dJ3jI+Qp44a1ZYohNFtJ8ZtcictRZcWgI7jK5xykCmXY+zuO3Ml8KwoFX0hZxf0deT2v0LGJslwZ1lrgh12rM90/cWSbPwSrbiHd31RQXlBs9O91BKWzH94tiFb70ejSEQ8cSBARoYaW80IEFal9+EFB4rn+oZjEPInhPGUB2yYBRPiwMe+Cq8+5imZJQ9oZzTQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(10070799003)(7416014)(376014)(23010399003)(366016)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261022075727099003)(4143699003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?K1JNM1VXTUYzQ0NDU3dzdE9BM1lmbDhtaytXNXFBREVBMGdFa2ZsdEZLMGZw?=
 =?utf-8?B?emRPNDVEZE9zS3RtcERSU1FiR0hFeHIxSEVUeDJqODhvb1c0eDlwTkxGYnEv?=
 =?utf-8?B?VHpRcER1WGV1Y2hrSCthZDN5TFg4SVhLODlsRUVvRkFzOWxvVE91SC9EYkwy?=
 =?utf-8?B?VjZ2dEk3NURyOGRtRFhxV1daNXFoczEzMmVFc2hITzJmL3JLNU80UXNXaTFm?=
 =?utf-8?B?MHJQQWVHbWFjVkVuemZROXNUanhERklhcldJaFNCbUFvWm56QUxsRkdVcXh5?=
 =?utf-8?B?dm5LNTF5NlA0THZXUlBQbXNSbk52NjdGdVZwYnJreGlmcXh6QlA1UDZPK2dZ?=
 =?utf-8?B?NVgrRVd1b1UzK2QzQ1FLeG9LQlNrTDQzZVpnOFJzNEZlU2hlR3ZCajg4R1FM?=
 =?utf-8?B?cEFvbEJNZU5YSm9iV1pnSTJQdHB2bkVuWGw2c2VtK1BFck9ISWFvY29UdVA2?=
 =?utf-8?B?dDZVL0ZWZlFja2JzdzMwbEhzZklBUllyUkU3SGpqaXFRNENIODltL0ZxM044?=
 =?utf-8?B?ZlgydjNYSmJVSTk3QXdVOTVHai9yRWladDJxQUQ4S2c0SGVLYzNNTnJWMVN5?=
 =?utf-8?B?N0dMOWEzVGxnUjB2VTdlVlFMRG0reU1BZ1lkSzZNWVBhZ0hKSXVncHpUZ1hO?=
 =?utf-8?B?Ny93TjF5dFljYlppZzdmcmhBY3A3ejRoeUJES25YKys2NmRvMlRzK2pJYXJY?=
 =?utf-8?B?R05HaUJNNDdDNEdFRDY2cVZLRzlwaCtmTFMzRTI1TUozdFRqaXZHUG1tVlNt?=
 =?utf-8?B?M0YrTTg3VkVTZWE0djlIbUR3Y2RqTzBtbG5RdjFDOWpraldkZVkwR2JmK05i?=
 =?utf-8?B?RFdDYkcrd3FVcGs5Ukx5d3U2MS9lN2dsVVQwSVJ1V1hDeTZ4S1pkeVBEZ1Nu?=
 =?utf-8?B?V2JpQ0cxUG1kWkhJQjhFcTNHaWhleUcyLzRyYVltbm54SmprV3dGb1Q1YmYr?=
 =?utf-8?B?SVI3YjU4RDloUHY3K1lGWDlyOGdBQ2ZGckovaXpaWmhyanFvQkI1QVRVUFlK?=
 =?utf-8?B?VyttRURzVTFvWWJTaVozSGZnV3RQb2NLeXloek9WdjV5bzJaRitEYWIwVkNm?=
 =?utf-8?B?a3A1d0p1WmRwL05QT0hkcnFDVk9wM3g1cWhieUJPMVhNZmk5SzFreFFnVm0x?=
 =?utf-8?B?NmJIVUhNa0hITExoQ0lzdjhsc2RnbVdEampCWjIvd1JkTTgxc0VTWnhCcEc0?=
 =?utf-8?B?Yi9lVzJKWG1EZDhBakhyczREWTFIOWVYdkNQL2dPaktLM29HZldIaExzY3Bp?=
 =?utf-8?B?NzRSNldLMjdEWmV0dDllcnRuMDdxUGluQnBvMTYwQlJFTm5RUi8ybUNIeGEz?=
 =?utf-8?B?N3NuZm5TTGd0OGU4ZEhxSWFhRXlGZVhtTGFVYXpKSTIvK2pQcERoeHQxc3dZ?=
 =?utf-8?B?aWQrN2plTFdFTWhqU3lGRm5XYzNzK3d2NTFnMkRadDJTaCtUVzdkbjVKYnpP?=
 =?utf-8?B?OUlGZ3VydWdFckUxV1ZDb081OGFxb1lKdjl0STV1TVNZL2cxanhLRDI2dWxT?=
 =?utf-8?B?d0VnVUVocmNtSmcyQjNFVjZDcnpHUFZWdlA3RWRQOVdnaFBFQ0VtbU95UDQ2?=
 =?utf-8?B?ZkdiNzNHNlRZaDl1WGlxSzNZTWJ6TkFtQUhJa1JLYXgwMXFYRHhnR0JBV0Vx?=
 =?utf-8?B?dzRYRHBMSEVHKy9KeVJSNk1yUFAyeDdDckpOY21IM0hpWThZaXJNNW1JYlNs?=
 =?utf-8?B?ek1WZFlXeDU1ZjJrOXBzbWo2bTZFKzVRamFaU2U1TTdxRGlQeDdSdzNWNjlT?=
 =?utf-8?B?eEFGUWRvZXFwRXpWUEdQZ0hDbnZTNkd3QmtoUkxRL0ljZ1MzbmNub0xILzlJ?=
 =?utf-8?B?OTIrOWNQQm0xeG4wQmtnNE9SU2pZWVN0S3o0SFVZR0J4d1ZLcDVabkFCV3A0?=
 =?utf-8?B?TklmcGhpY2FDSFVObDVyZ2V0RFVYcVVDUmJLN1Y0K29pTEt6V2R4cjdpbGV0?=
 =?utf-8?B?SDB5aHI4YUNrYS80c0ZwaWJBODA2MU1TWWhxTUFBTTlqNkRYR3NaYzhUdVdL?=
 =?utf-8?B?RTY2a3RlK2ZWOXhOb1lCT09mZ1h2a1g0QUZqdEtUSmxlVjQ4SkRzVkFxWVkx?=
 =?utf-8?B?Y3Vpcjc2VkJpZDRVdWQ1ZUYwR0x5SGRrWlBUMUx3UHpEcFVUWjVQK3RwakhD?=
 =?utf-8?B?a1NwVi8zK2w0dWR6RVlaTUJ2MmZaZGxyeGdUSU1ueVArdGtpcUJDK2FZalhT?=
 =?utf-8?B?ZFVYUmt5bEp0ZjR6aUVxUEtoUWNENUhWaTI0V3BjYUlyb2dhbzJZdGhIWnpF?=
 =?utf-8?B?UVZHSkxIcU9nSjJrdW9DSnhNWDhUbkY5ZU8zMDRCaXpNaGlGNHhuTmhhQ2Fh?=
 =?utf-8?B?RXVnUklteVAwdXJPdWtCZklQYllyQWpWb1l5TzRqOEovQUNHQjQxVXd0KzF2?=
 =?utf-8?Q?Wzgw6n5VY6fBIQdmTpIoDiqjR0aRErWJ1kMGRkHEe0d42?=
X-MS-Exchange-AntiSpam-MessageData-1: +13DD8el9u1qXg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f1a4a88a-eadd-463c-d109-08df51beffc3
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:28:08.8445 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OhVBtFdcr/Qxza4PKPcbHWOW0gmy1g2fEYLyM5zvrbt+p5nIUDN6srKtbqGlrSbvjOvGK3cIf5nYNCSLgU1jCA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB307772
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 3, 2026 at 9:09 PM JST, Alexandre Courbot wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> With the switch to the r000 GSP firmware, the GSP_INIT and GSP_SUSPEND
> GMC commands replaced the four RPC commands that the r570 boot and
> shutdown paths sent (SetSystemInfo, SetRegistry, GetGspStaticInfo and
> UnloadingGuestDriver), and the reply to GSP_INIT replaced the init-done
> event.
>
> Delete the unused r570 RPC commands module and its firmware payload
> wrappers.
>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>

