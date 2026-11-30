Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43635606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=VmDkeSXA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A052010E01F;
	Mon, 30 Nov 2026 13:08:50 +0000 (UTC)
Received: from LO0P265CU003.outbound.protection.outlook.com
 (mail-uksouthazon11022083.outbound.protection.outlook.com [52.101.96.83])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D301C10E01F
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 13:08:44 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zVCAfRsmbvqs6b/NvtnjA6L1fq0i8m3c2y+QV3fyCwhk/OEWYW9osT83S+ko2DWY46dAvsGVAPK2YOc9rsH3O/llEfZb3PUgercxfi4eXSmzbkpSuzOwT+9WrISvtjeHh67J/rNOdu18XXxGYcdBmi/1bUiEvVKlqeEASaMpggUV0y/tCZh/V4kXjULPqXcVudR5sZcdPxhqwNIDjCEl8bR71BQ+D+6oOtPXIT5IbANqVbq0UuipnmSVl6HZQR2s4D9SBceKS91YnF6nAL5rM/6Edh/zzZdx5qQ077znUR0w2c+e45+YLm8U2P256/Wjh01lA0rhKce9RlR6Iyf5TA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M/ey8o7KKjMVVvzQkCvbfVgoeso74765HudRhXn/a8Q=;
 b=Jcs2cqgxm8NWa/Y+XZv4rdENPi9EdD71lpUxvtqC5hAlh62ZjLWLZzUIkLb1pzf+xOaNrnHiHF3rukcNQVyqQk1nG277MousayOzQ7Tqs2+pNyKQrs9d53z5LWq+BN8ItAJP0jY3MvFy1Ag6DRq4dTTHxdcffnp+bGROMGMEbXnIUBmD0wqKPK83ZX6adr72ay7XSt9qdopkox3QxZMgAB0z7p5AL5Cv1AezJfVwFkjwt1Nkb6/djqnxMQK7k2DZ9QpM9gjZ8jLvwGhomENw1P+g1Tk0zHPZso/sKO+T/6yYUaQtmhqA+DkNsszQMOSk8DOI5K6CRO4CmqanJ0Ys9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M/ey8o7KKjMVVvzQkCvbfVgoeso74765HudRhXn/a8Q=;
 b=VmDkeSXAylAaYZ/ISr8EbnH4gjdfPiGP/wzDKTeqeqmg8LabMt+NPwyVfvvaGYR81HxgyFe1j2DOa20NUgxKvyqFm/vgEGdJ7HxtoRA2nJRbiq6TPMCgc2eD8IbN12QuzhvHRin2JC6M8LuPGhP4H3lpPezgYVf44AX3FDVd1vU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO7P265MB7799.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:410::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 13:08:38 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 13:08:38 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 13:08:37 +0000
Message-Id: <DN8KI56NJVSQ.1JYCV5NL627VP@garyguo.net>
From: "Gary Guo" <gary@garyguo.net>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Yury Norov"
 <yury.norov@gmail.com>, "Miguel Ojeda" <ojeda@kernel.org>, "Boqun Feng"
 <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>, "Danilo
 Krummrich" <dakr@kernel.org>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Bjorn Helgaas"
 <bhelgaas@google.com>, =?utf-8?q?Krzysztof_Wilczy=C5=84ski?=
 <kwilczynski@kernel.org>, "Alistair Popple" <apopple@nvidia.com>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>,
 "Eliot Courtney" <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>,
 <rust-for-linux@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-pci@vger.kernel.org>
Subject: Re: [PATCH 1/3] rust: bitfield: add missing doccomments for
 associated constants
X-Mailer: aerc 0.22.0
References: <20261127-nova-gsp-dbd-v1-0-0fb5f7c2ce63@nvidia.com>
 <20261127-nova-gsp-dbd-v1-1-0fb5f7c2ce63@nvidia.com>
In-Reply-To: <20261127-nova-gsp-dbd-v1-1-0fb5f7c2ce63@nvidia.com>
X-ClientProxiedBy: LO4P265CA0259.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:37c::9) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO7P265MB7799:EE_
X-MS-Office365-Filtering-Correlation-Id: 26ec4bca-e9cd-4cc5-8f6e-08df4ee30c90
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|10070799003|366016|23010399003|1800799024|4143699003|6133799003|18002099003|22082099003|921020|10067099003|56012099006|261102123227099003|261026121527099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: LRnMH+pt8CFYdeJJHxcvlHCzf/ZLDuELtTpL0BnChfcWEPipaRunTIB7v2OEZBMB2oRKv1G1kH7tcaMaajnmRKnDcJZ3JC6Aaqs7PPMrJC2J3IJWm6W7bR32oQz6nsFRRcf6cxhBFIz4hl8hU/FTh9ZhbObebCc3fA36UUQEeUVOkgJ0AnFb7FvxaytkShjrOkP//09uqSm68AoNYF6r3jcsfS6kK6L5r6pO3/w3RWNWKC01p3haWzFFYnHxzEdwK1vpss03eTCZauPWnUgcjlV4oZupSjIl+FsJxNtbLPcxOhrACKl7OqEJuvsbzRZP+sHvpsCkmmYZFrFEF51+4Gc4rvP+LeectZ+1RXhK1ZLGXUbUDxKHbS7OO0XtYQ/DpPNULlNmjJX0JqAcJ01/O/Wp9CpVZg85AGtqI7yWHi2fMro4bVT3bh4MKn39MbKqoNI3Nn5A+Oj2CtIpqKOceQaeRtwH44xmzRtljNaBswFb4OAmofd6eX6MEfn7pTkwoAA32jssQ+ipQHlHOazINeKgqp7LBGBPkDhWqRR8msCD7q3Laq2ofYRg4tHpaI0EFPonsrLiPohycWPLiOWKqzT+U1Xiz2lS+g1BYlHyWlBNpkL/ZXhCBK0L/DZa5Ji63rlzCG9POPP6JAb3CPcG9wx5uAaEG9QOYxEmtTOnZlMsVUJXJbwTv1O7tJNplVMFa5fYMRPq/NQHXdkksjcjhg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(10070799003)(366016)(23010399003)(1800799024)(4143699003)(6133799003)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VFlmdHJJMjd1cFdNYXNMNnUwd1RFL0NwTGhiOVZXMVNPWFpEdkFZK1A2L0Fl?=
 =?utf-8?B?cnRYd0VibG1BRS9oTVloeXVDa3RhamJDNERLMVI0T2JRdXU3N2U3Z1V6cWZi?=
 =?utf-8?B?OHl0akxwcXFjU0FleEtpdXdJTk5SeG14Q1c1T2QwZ2graEcvQjlDRklmdWx5?=
 =?utf-8?B?bkcvZUFCYjZGODN4WjQrSklPbHlRQ1hjUjRZMHZrUE04elo3cTJSWkZJSFRI?=
 =?utf-8?B?UTV3STNJaHR3czc5TWF1S0kzU2lSZWtmektJY3NwazdFV05nS1NPYWRsV2Jv?=
 =?utf-8?B?ZjBtR3FKc3NjMllwenNZTG9rUUprUHRlTEFpbVFUOGNsVzBtVkhKemVmK1dF?=
 =?utf-8?B?ME0zc2RYYlAwT0cvc0tieVlEYkk1cW4yQlUyck5rOWgxWmJaZTczQ3hheEMw?=
 =?utf-8?B?cHhQWlhFdmVheC9VTWVvaWN4RVhWejJRUFVRY0w5WHhrYThUYytYbUwvakxm?=
 =?utf-8?B?aElpMUpRM2tBOEtNMzg2RzlLTG9ma0o5aVJPSjUwNlBSUkRNUkVQNXF0RXhO?=
 =?utf-8?B?aWVqeEI2ODREL21CdTZYUU8xUW0rOUpScjhydnNXbVZpT1B3SDNITEpLaXgx?=
 =?utf-8?B?SHFTWHpqQnE0bHB6Q2wwM0FwTUFkcC9IWFNOYWFzam5vT2lkaEQ5a2tmWThR?=
 =?utf-8?B?THkxUHFQKyszNzcvV0Ywd3hNUzJRaENOUW9FUmhWbkdMNEFQbUtRa0xKOWlj?=
 =?utf-8?B?cW8rTmR1WkpFVktIS0s1U3R1enZwMFZtUlU0M05ldENHZWtldzVmTnk2dm45?=
 =?utf-8?B?cmZmbzJwTDRuQVdjMnZrZHBXV0JPZHlyQnEvZjhuaGc0MStoKzRHWUdzbEpY?=
 =?utf-8?B?RDc1MERZRk1BVm44K0xWQnBPbmtsYzJnL3dDd1lOeGhMM1Y4bmp2ZXFKMG5r?=
 =?utf-8?B?Y1Jmd2NZcU9xUFYxZzN4NS91OTRjSHpUejNtL0pncFZQdW8yR0RqNnpIa0Vt?=
 =?utf-8?B?VXNsUWN2OUJIQmJ4SzEyUXpRcFppVnlmVmtFS3ZseWl1dDlLUXlPT0hwcGxs?=
 =?utf-8?B?Nko3WFRSMHRFdmd2U2xEbVJGd3JaUjBFVG4rbFczalBYZHNtbmFTTjd3TEVm?=
 =?utf-8?B?ajE5UHNSQ3lFRGxJaHB2MExXb2lhNjU4bXR4VzlISnErcHVLeUdhNTczTHFW?=
 =?utf-8?B?V2lheitFUU0wcU5SblAyWHBoV2x0dkNjVklPSnFEMzlvS2NOZHQyeUwxOEFk?=
 =?utf-8?B?RjhqcG52Ym5YRlRqNkdmOXRBTEVvakxteHU4cnVhdG9xcjVQdkZwZHhUczRT?=
 =?utf-8?B?cHZhRnhBWGJaOTF5VnZnYitqTEN0NXJHRmFQOW1rdVdVRGoxOWVKcnV1eEpa?=
 =?utf-8?B?VEYxZEh2blMyNVRYbWJ4eFRpcXR4MVJxQXVqbkJqc2tkY2N6ckprb2EvbExH?=
 =?utf-8?B?MGQ4NWRTc2xDeU5QcThwY3Z4U3dMK3B1TlJDemU4VHpQRHZWdWlVeU9RVldx?=
 =?utf-8?B?ODB5TndrS1c2bnJ6Z1pLdVJYMEp4WkZkTVZNYWprRlFHNkltWDUzTm5HR0lv?=
 =?utf-8?B?THh6T1pHR3pvNE1pUGhOeEJETGNJYlhRelJoRFN2WmhWWEVtaGZ0RU1UZnRy?=
 =?utf-8?B?OEw4dnJSUFN1MFM5djkxS2l6Y0IzQythVkxsdVlhSzdiYTlXUXg3SFBrUTc3?=
 =?utf-8?B?TURidnRWVGhqT1gxcFpLakduWnJ5TVVqWlJWWTlMRFNFSU5aYXBzSWFBeWRj?=
 =?utf-8?B?ZTI0T2VZTDdJR1hVRDcvWlJheUJoeXBtZU9majlOeEhRcm1lYXpvWE9CMFA2?=
 =?utf-8?B?TG1CYTRSaHFhNVNnOGlDY1ZOZFdtM0dtakJWbzJpK3I2Z25aRmpvc0haMW5l?=
 =?utf-8?B?QWNTMFVwQzdGU1NzWklDMGFWRDFMdVYwYTN4MjFpL0dVRHE1NHJkYTFna3ZR?=
 =?utf-8?B?V3NxK285b2l6MDJieTE4VlRUcjFuUTNPNGhjQzZ6V1c1ZFNuT0VycHVtd0Rl?=
 =?utf-8?B?dmRxQk9HcmIrRzdsUEc5NldtWmxmZmIwRVM2L3lZb2t2SmhDTGVxWVhlSFly?=
 =?utf-8?B?NDVjSzBsN0YrRjFYL2ZGZmNFa3d5Z0VCSU9TN0ZIcHJjTWh5dkcvN0xKcVhL?=
 =?utf-8?B?dTQxUXZQa3pabXJuZE12bDhQbGVFZHNvY3ovQ1REWW4wN0sxT1RxZkQvdWRp?=
 =?utf-8?B?MzBuOFVNekRwYnM1dlNQUTVQc05TOTdIQ29GejhsVWJSSzh2TE10L0pzOGlG?=
 =?utf-8?B?SXVML29RNGVGc0dvVTJpOEFrenpiZlFDMGJ2WlRSd2x0bFNzTmxiUUYvM1RV?=
 =?utf-8?B?Z3NORkR4V2NaMkxFQlRPNkg0dW84aWRHbkdlWFdzZFEvMzU1a0wvTnBMRy9V?=
 =?utf-8?B?UmsvNjFRWEVTQzJVL3JsYlVvWVg5ZWlYcEhWazA2MGs2UitXYmFTUT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 26ec4bca-e9cd-4cc5-8f6e-08df4ee30c90
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:08:38.6245 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zdUPiTQmmJLP3JccDqr+bKkUNTrzIgrkt02pOYH8L3dvKyQr+vsKo50jxGqUdSrXx1favf5IwTGF0MGnuK7JZQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO7P265MB7799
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

On Fri Nov 27, 2026 at 11:46 AM GMT, Alexandre Courbot wrote:
> The associated constants describing the range, mask and shift of each
> field do not carry any doccomment. This triggers the `missing_docs` lint
> on bitfields declared with `pub` visibility.
>=20
> Add a simple doccomment to get rid of that warning.
>=20
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>

Reviewed-by: Gary Guo <gary@garyguo.net>

> ---
>  rust/kernel/bitfield.rs | 3 +++
>  1 file changed, 3 insertions(+)

