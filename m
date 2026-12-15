Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC9E606A331
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=XvowDyBE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 63F8A10E2CE;
	Tue, 15 Dec 2026 10:11:23 +0000 (UTC)
Received: from CWXP265CU008.outbound.protection.outlook.com
 (mail-ukwestazon11020080.outbound.protection.outlook.com [52.101.195.80])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3557A10E2CE
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:11:17 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LyxILL96vmG+/wRlBbuP0MqzGc2O2Gg5S0I37qzBYCp9ehlXjKFTDdUYL5+a0XSkBGjGdhp5f0Ng+4fpHXPlkSS0juecJehWDQaZiGEe2ARwn+N7zU0StN768a49DPgBATlpiQI2Kaxho3Ke0d9GTIyVU+Unnsl1DUTGwSmO1PynaqQDy1Ajr3EgiWEIehKVTIyZLcLqFLw9O8FREEYVTnC04k6fGgbQunggLLlki5yk90Ha661EBPHXBq0cU1wmpGUBxbS5aIlUBpwQHLsbl1GT0jXxbFtDxv1n++zNjHuP7eOpVL45FUOvHCCFEg2cM1AB1psikyntTk8eN7QdzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m5cGBjJuX373HrW4CHWdpINvxeF5Yr0hVKDfu3rk3LQ=;
 b=o3gJ6ZpSbDSjW1+E7ZilpGe/U5od3yJNuL6M4kHtNmqmoa4lAY3HlZgtTmJLe54ileT5O7ItPc2aEkGsfyebk7mai6UAzVmlthgt2IJhT+0pW/JPxsydFgRFxuOeFgMrTk7cmzw6yA35+v2/Ibq9jP2jaZUHdaAPYSHNcqwpOs9Kjo/whAjeANA2vEgroTRqHGSVgX6W6rWnzW8zivIpetv1FCVoSVrXgeEG8uUYVgUNMPr+fk83JEGwJM0lLUsDBPXcj5iNNtdaVjO9aejKv5I9RxEMDF1ZDqukvmj0MYT15g6qmnUWXLpIiZLalB1v2IwP6FAwhaDtt2X4Fzqpxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m5cGBjJuX373HrW4CHWdpINvxeF5Yr0hVKDfu3rk3LQ=;
 b=XvowDyBEGR8iksgdpQDXZLmpemAQyOYKuyA96Rbty1ScKU9my9kY5pf+4tBeOGf2nsIXS2BmTQCb5PTVUirdh/6pccNubhsE6KsPY6CyUpKupbmJjodbqh+bwWy9Ir9Fv0wvvO+iPD7d/wgVrztzfxoIwQ1BQDrhYUGBRR4Hlsw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CW1P265MB7806.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:203::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 10:11:12 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 10:11:12 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 10:11:11 +0000
Message-Id: <DNL84GGE6MM3.NY1558NYOQYY@garyguo.net>
Cc: <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <rust-for-linux@vger.kernel.org>
Subject: Re: [PATCH] gpu: nova-core: fwsec: use zerocopy instead of
 transmute::FromBytes
From: "Gary Guo" <gary@garyguo.net>
To: "John Hubbard" <jhubbard@nvidia.com>, <adamelkerkouri@protonmail.com>,
 "Danilo Krummrich" <dakr@kernel.org>, "Alexandre Courbot"
 <acourbot@nvidia.com>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Miguel Ojeda"
 <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo"
 <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein"
 <tamird@kernel.org>, =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
X-Mailer: aerc 0.22.0
References: <20261213-nova-fwsec-zerocopy-v1-1-f0ec32ca3506@protonmail.com>
 <10da5f83-e1b0-4d94-8026-b3fc44172b56@nvidia.com>
In-Reply-To: <10da5f83-e1b0-4d94-8026-b3fc44172b56@nvidia.com>
X-ClientProxiedBy: LO4P123CA0089.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:190::22) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CW1P265MB7806:EE_
X-MS-Office365-Filtering-Correlation-Id: aae524cf-ca94-4547-133f-08df5a93bef2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|10070799003|23010399003|366016|7416014|376014|22082099003|18002099003|921020|10067099003|261022105027099003|261021121427099003|261026121527099003|261021135927099003|261026140227099003|261028144727099003|261102123227099003|6133799003|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: gdr524SCUtNmaoBaQYMHkfzQ+JWpMnlx0o9tjOYiY5wDvHeCTdO0tPXBlyl/s+jtCpEWFDllDz9juWv7EeJFeZ4tR98rLoQWKvU6LghTwkhdOrnyagBMPsH6Kw9WGGkGYlfGTBbj5GlKE4ujaOEwtM0TmGeBi9e1+28f35k9bs9fLHQ40CgPXxxp4GT3SUOXhcWix4uPkpTQdEVoztf2aB0KE+zbNFnAx+BH2t4uJ0vaAcpNfxvFBEDil34F0wQ5DIE95yq+nE2FAAcCoPecZPYR31Q7Ar87S0xrsreyq59T+lyWwtYPUj3AAY22f6sKk5oWYBJPxDWBgD8MBrbADsaTonPNWS+uwK8dBjKX7N5LIoyEDn32fvil+KmAWJG6RMLwne/eThNbUJ4d2w46Yj++JchhcsEmK87bJ4SSCmrjrAbZHe2j+18w5p+mxNUfFID+V1LuQ+Gb3PyHelKwEgy/aX1rUQm1XHirdWdoMKETtDZNhb7UZpa2DgBQSHx7y6mYO0IcB1w7quBCX+ekQPCWaIBfdDGDx935CktRFPa68SNpbLdswxGNDluX1SVhdBxQA+yt8ZYxk+3ZvrEk7NF27NFtwraZSQZkOp49dHxwaDrRnKALKlaozPluByKUcBaIVFc9s+kYuDm3KcI21Pv1f9IxmSn6gOddnY+qscqALe6PRs9H5ibJBzHe8qmYoL/ZPyJAx3yREq5iZzO3CQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(10070799003)(23010399003)(366016)(7416014)(376014)(22082099003)(18002099003)(921020)(10067099003)(261022105027099003)(261021121427099003)(261026121527099003)(261021135927099003)(261026140227099003)(261028144727099003)(261102123227099003)(6133799003)(56012099006)(4143699003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OEZ3Q3lmQjRIT1gxcWZFVW5rZFNRdnJ1VlpuclZJeWFCR01vRFQ2eUFqTlgz?=
 =?utf-8?B?djFWbWZ0djJkVXV2RGozTU5jdmRRQkhJcGRKcHB4WVYwT3dLY3Y0Z2hyV01u?=
 =?utf-8?B?SFo1WitETzlLNUQ3aUtkS3RoK2Zja1pITFJNUEJJYjdCNG5iajl4V3lLZ0JO?=
 =?utf-8?B?T01Ed2k5dkJ3bXpQbzVLakhYbWpaL0lwOWI3NWxRRGl4R1QrbncxaG9tWC8r?=
 =?utf-8?B?WlFsaU4zQVNkcThCYWNrOHBmSG0vc3N2SUl2WWZVWE1jWXQyUzlMTVBVTVVL?=
 =?utf-8?B?WnlCeS9aVXFwRlV0SVNxbnlBSmhtMk5NTDREQk9KQjk1bS9va1hFcCtDbXZv?=
 =?utf-8?B?aGZmdjU1UXN0WnkrcWVBdVliZVpXSkxSNVpkSFgrdE1jTzRRZjlwSk5NMU91?=
 =?utf-8?B?TWk0L3RGOGtjMm5VMDV5dFkvZURYbkh6U3hhUTRNcHRkYXlJak5nempiaDhB?=
 =?utf-8?B?K1ZKSDRVN2lFRU94NHhhTjE4aGpCMTJ4VlFUMXBVSVhPd0gwcFMwMmhkajNM?=
 =?utf-8?B?RklUNTQxNjZvUk9VOTQ1SklhOUhKbTlQcUQwRUVXdy9XaGwrNmU4WkhBcm9I?=
 =?utf-8?B?WjZIeGRSM2pvUGFmWGdPMTFMS0xFTFNCM2Y5d0ZiN2FPKzBQUW00WENqWERH?=
 =?utf-8?B?WVNVb21YbXJHdTFyU3ZqVyswTUNXZC9ZOXlXYmU0Zm5QNE5XNG1wRVNQUStu?=
 =?utf-8?B?YVNQQUtpMVRXenkra052NW9WWXdEMVpJa2VrNlhUTnprRUV6OW1xSCtCWmhB?=
 =?utf-8?B?c04zQmtpVEx4ZE5DT1E2cmZUUllyK1VNU25RTURuZDNjV0IrRXpLOWwrOW05?=
 =?utf-8?B?dEFJdDVuT2pvOEZRV2RxZVNHWm12Z2VyRHd5cjhkRVJLOGpHdTRLNUNNdEho?=
 =?utf-8?B?UitJUFpaRjVPN3BHbW9uN3NsRU43a055K0pVMVFXcENTb2ZlN0ZiWmovVFl2?=
 =?utf-8?B?T0RpRHBNQ2RVOGVISzZNNEp5OUdoVUNJRFdEcVRVV2JrMEUvRCt2T0hCaTk2?=
 =?utf-8?B?bkdleG9PcEE4SGFMM1BFSlJpZzNFcEFoUTE4K1hiMnFBYll6WjEyRVg3YTNQ?=
 =?utf-8?B?QjlleDZUTFl0NzBKRkhNSWpvcjZad1FNcjFNVXpHZmV2Tis2amVWUXlSTVJN?=
 =?utf-8?B?c1pLbmtqOW1scWkyQUMvRXpmRkgyeDhpZUY1SmFPcTVWNG0wdVU0UEFxc3NW?=
 =?utf-8?B?UVlTZ093S2tmRU5Jam43cTk2L3BmNWdveS83TnJtWFVpZVZab0Z4VTcyU2kv?=
 =?utf-8?B?SGpoWG84UHY3ditQQURwOUZ6OVRLaG9FcWVUWjZWSDhWN1UyUUlvazZSY3JQ?=
 =?utf-8?B?Z3R2VjBnYS8vMDIrcTlRQkdxcmlpdWFMbXEvZWdRMkVLKzJMRFhyMThUQVVG?=
 =?utf-8?B?aHhmbjd5a3B4TDdDb2pQV2tRQ0VhRzZSOVJDcEhHNG9XUFVlOWRjaGhVN3Jv?=
 =?utf-8?B?VnZxT010T2xYU3FkNWhqNnB0WFRUN1lpZkJtZy9ncURmdXFaeVlNL2tsVHhL?=
 =?utf-8?B?ekt0dkpBWUFYaGliS3JaLzZ1M0NaLzEwa0cxUHptREpRNjMyQ1F3NUpLYlV2?=
 =?utf-8?B?ZmUyMXNZTVhzL3ArSndsN0dSdnlBU3dPRVNlVGQ5czg2Zi9ZSXdmNEJRbVVj?=
 =?utf-8?B?YTA5VFFwdGFxMzRtMjNiYzBTRmxoZHdObW81NVZpcUN6ak51TjhXamg1azA3?=
 =?utf-8?B?blFIcWRLZFQ3NXNxQ0xsZ0NvVEsrVlVCRkErU1JaN3dzRThzZW9mWWhOQUt2?=
 =?utf-8?B?UitIR2dIYzZTRnNhU2dFcVBjdVVqdHMxaVBaRlNJUkpxeHgxVXcxWm0yZG9v?=
 =?utf-8?B?N3Z0a3p1RmRobEVCNi9oSUNzSDJwSkt5Z3E4SlRjeXZET0RRMUxTWTFnbEFt?=
 =?utf-8?B?eGFvVVBzdW5kT1dHcEJjVW55SGtYRE90NHdEYzB5SzJiTjdEd1NDVWdXekxM?=
 =?utf-8?B?TlZwYldGTkloQUt0YlZaUVFRMXIvTUlJdFN2aGR1blB3WlQ4aFNZR0IvNGl1?=
 =?utf-8?B?eWY5RDgxMXlqWEJYbFNkYjFkb3MzSVViaEtkTkQzeUNvcE1DeE1yQzBzdHp4?=
 =?utf-8?B?Ym5IZjNmZ1RSSWR3bnk2Y2p6VU1IN0RyOUQ4Q3ViWnEvNS9INFNXYkt1Tkp4?=
 =?utf-8?B?V3IyTU1JVEZXTHgvQnFnVzR1dzVlc0JnaHpxSzR1dlVHaUc5SXcvRlFmWkJP?=
 =?utf-8?B?Uk1xSTFsNXNEdnphMW10V2NDUXpLa0tUdjFQOHFBczdOWFVxSVFwQ05UQ0Vh?=
 =?utf-8?B?Z2x1eWpLMW5kbzJyN0pXRFgxajgxTTAvWWRuVlRmVzlWV0lRNDFDYjJTYlhO?=
 =?utf-8?B?SmJxdFNpNUtWZTZiNnF0TDEzTGwxRDc4bEh5OVY0aTIyRXBxbFpJZz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: aae524cf-ca94-4547-133f-08df5a93bef2
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:11:12.2402 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sAFJu6D5jtvwoiYVZVQ+tqvy2J3pyq5fNNchMSRttqE9+KlJbUx5PYHabQ2jwn41vBB5lX/nRSXS3a4pn8Au2Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CW1P265MB7806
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Dec 15, 2026 at 2:48 AM GMT, John Hubbard wrote:
> On 12/13/26 8:28 PM, Adam Elkerkouri via B4 Relay wrote:
>> From: Adam Elkerkouri <adamelkerkouri@protonmail.com>
>>=20
>> Replace the manual `unsafe impl`s of `transmute::{FromBytes, AsBytes}`
>> with `zerocopy` derives, and switch callers to `ref_from_prefix()` and
>> `mut_from_prefix()`. This lets the compiler check the layout instead of
>> relying on `SAFETY` comments. No functional change intended.
>>=20
>> Converted using Claude. I have reviewed and compiled, I have not
>> runtime-tested.
>
> This is a device driver. Runtime testing, even if only on one particular
> GPU, is a big part of the value of a patch to a this device driver. If
> you are going to contribute to this project, I expect you to at least
> least take the time to test whatever it is that you've posted.

I wouldn't encourage doing that for many other changes, especially Nova-tar=
geted
ones, but this one is part of RfL core cleanup (see the referenced GitHub i=
ssue)
and for tree-wide changes it's often reasonable to only do human review + b=
uild
testing. I often do that for tree-wide changes that affect Nova and Tyr and=
 I
have no way of testing Tyr at all.

This change looks fair mechanical and it does look fine.

Best,
Gary

>
> If that's somehow too hard, then please consider looking at some other
> project to send patches to.
>
> Also, some prior communication with the community can also ease the
> way. It helps people figure out where a patch fits, in the spectrum
> from "drive-by AI-generated noise", to "a human actually thought about
> this and it is reasonable".
>
> thanks,


