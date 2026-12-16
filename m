Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8360606A324
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 12:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dCHGD0Wj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 28F66112803;
	Wed, 16 Dec 2026 12:04:45 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011068.outbound.protection.outlook.com [52.101.52.68])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 74A361127F4
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 12:04:39 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UkCkAfoODnMXC01axt/Zo+befpEcUrrFKOH7HSAkoTJcQByh3LgjRmrL8tNLA5h5CZhJTZP2gGOfsSKTi0Nq6I+ICuCj2B4a41v9zvd4GZA9mRgNaMEWO7XtzhzdWaMn7Fk9B9bDMOI9zb6+XnCMB5srKfGLh9ataL42y21gh5ZajFEA09EpmZxvgo9d3x56wRqe795ea2NdH4Zi07PWmldc/tCL/prpiz+lmb0vaIdPQZS3UzyClTppzgPlOBvTWmvoiRa2jh4K7NOtjlpVkdg0Xo7W1XNds/uHaSxTapU6yC1S1Eyt9lg8eI/UH7c8BzTxbf2mg/m+cAS7cbLYmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eL+zvSBxC+JdZLDHjuECjgamxTTFqNbTCbzl2SXpp1s=;
 b=piPz5/FNxJRg6+G+iSii3yK9yoVeUkST4NXHZrJ0PQI/QirF0SyJUlot3BebUvocuuaQOXdIeYiuzg4eA2Hs/ytWdrC73o9jLkk+DY5AK2cZcZJLPQXvTcyuFi+/EICuD5h3HlJsT5rDBLwqqwzgnTHzxc9AivoaiVfQWgPGcwwYUF+/wJokq4OqlUma5t4W7Nik6Y7LxObpyzE21JOWhNughBCTBqLMOTzm1YZFXmHf7Ssag3RHmevNlPmGM9RJlJkjdGkrmz3WW+mIoqd/bkhaiKW1UGmj76sGvw172TcIT/aa/7B2HDPe3UGFf8wWZuJiFUey8u8aV3fhJUUg8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eL+zvSBxC+JdZLDHjuECjgamxTTFqNbTCbzl2SXpp1s=;
 b=dCHGD0WjcJ3ugj7pQpLoLQtwKeJDqidvNEnTWhfOu/6vXmpTNj3aIhQmRVVWl9pgk3fJedUW4Y2QoPH0lVTxBBZQgre0k4fqtQMyXlj8cFfrVqrl90VsM6BbN76bZhGST9buOZkIoFnZo6QidNBee4UflS6DuWPb5GH7INPYF0vt5Xw6lpJoWpBVDnH3v4hFgdBA8ssPxC5vfK3jQE9Ubx7aUllGj0/X/XTIwgMGA/MWAk4zN6GSUu8MvrmHLZGWwF1tKrRMf6htnIiL73EA9mKVpdifIRxcC2G19i7gVE1of5HpN1Zd6WzG80Bm9ds+u9rggO3jZjLsFm71iAEKZA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by DSVPR12MB922022.namprd12.prod.outlook.com (2603:10b6:8:3e9::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 12:04:34 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 12:04:34 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 21:04:31 +0900
Message-Id: <DNM55S1CQ34K.UAH1ZS8MYCGL@nvidia.com>
Subject: Re: [PATCH] gpu: nova-core: fwsec: use zerocopy instead of
 transmute::FromBytes
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Adam Elkerkouri" <adamelkerkouri@protonmail.com>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Gary Guo" <gary@garyguo.net>,
 "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>,
 "David Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>,
 "Miguel Ojeda" <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Trevor
 Gross" <tmgross@umich.edu>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <rust-for-linux@vger.kernel.org>
References: <20261213-nova-fwsec-zerocopy-v1-1-f0ec32ca3506@protonmail.com>
 <10da5f83-e1b0-4d94-8026-b3fc44172b56@nvidia.com>
 <DNL84GGE6MM3.NY1558NYOQYY@garyguo.net>
 <67d0fa3a-4b96-42c4-8616-23563ff6e816@nvidia.com>
 <H0Of-0Sv6GAj8d6UmFSpRx3nRq5fjIXEM5DU1ItT7sjDX43-qfBmDi09JVkpOLwvjOGaGMx1NKsHqEfs5UceBPAQm9JhX4VEuQZn5minogg=@protonmail.com>
In-Reply-To: <H0Of-0Sv6GAj8d6UmFSpRx3nRq5fjIXEM5DU1ItT7sjDX43-qfBmDi09JVkpOLwvjOGaGMx1NKsHqEfs5UceBPAQm9JhX4VEuQZn5minogg=@protonmail.com>
X-ClientProxiedBy: TYCPR01CA0198.jpnprd01.prod.outlook.com
 (2603:1096:405:7a::19) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|DSVPR12MB922022:EE_
X-MS-Office365-Filtering-Correlation-Id: f794716a-87b0-452a-49e6-08df5b6cbfcb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|10070799003|7416014|376014|1800799024|23010399003|11063799006|4143699003|56012099006|22082099003|18002099003|261028144727099003|261021121427099003|261026121527099003|261022105027099003|261026140227099003|261022113327099003|261022075727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: ylnL/o0YamKpoXHLbU2cMOvaYrq0xS6t7hMD69mbT0DDqLZJZ0wJOnVIduUsQKRv9DfZVizquxpzRMoxC39zc2ZYf73hxK+UnwukThJU2BCZFBKBuF22b51MUqbf4k/GbZG2iaoLTDT6JDFWd6PnLNEVd9a5w5Bb9ET2cyFhwJtvGPgfHQkaa8N0QI0sHdem6mQdcssbaMqB23abDEWat0V6+EQMIRjqRjC+sm5UOl2ZtgHtjEHen+Agi2qy8jWSE2IWpQgLpoO+SR8u/W/MlEsZilzzfE+r167cO4aP+JDm7QSgKu9kZXlGn86mWN3pk9iDtsLhkKdVxeo5rzNTsUn9HQCaVe7e0sGwRuX7TDlVrMAABlVDKcrddH15+DZxi8ODQigIEVtY1EdVCgsiJ0VudWN/ZbN7WS8Nlc7sNV4+kOeNHnP8TReoDaJtjUkpPG05wskb33fpIIqW1GHRgXKzg0aRFELauwxgPSstmAntrHicfwPf0veem2HCeVcnMy07oPkawGPbdYrgqMLbAKrGp6Awhb2QTrcPAa7jKg0RFqvmUlObSNA7xH+sscozN03EtOlF/oNJ55MdB24nAMktvR/GPboPgpJJGJnSR+/4yNh5YbceGV3KeTLy3Adgphn7OTevysii9LpjbjCci3EzQBrtMygWGul544dURy4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(10070799003)(7416014)(376014)(1800799024)(23010399003)(11063799006)(4143699003)(56012099006)(22082099003)(18002099003)(261028144727099003)(261021121427099003)(261026121527099003)(261022105027099003)(261026140227099003)(261022113327099003)(261022075727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Z05BZXlMU1lnUDdTRkhwMjY1SzhxZWdiY1VBMXZ0WXQvSEYrclBOTTloUHNu?=
 =?utf-8?B?eXdNVjZPQUpPOHVEaUgzclZscnFjeWwrbGdRU2lFOVpCbHhESTdRZUJQQ1dw?=
 =?utf-8?B?aGdYSWhiU1BScXRRL0FrYzVwUEdHTG55Y0tLRjArVzk4elMvRE0xTFpjbkRr?=
 =?utf-8?B?alNGOTN0UzFGV1NNOVFSdUVmQm1uZXhWQzJvUkN0QkV5MEltdUZYbDhoanFh?=
 =?utf-8?B?cWxlWGdEVWg5RTViNUxyL3B1Tk5RMU9udnlKVjJEQ29GQmpKQm1Rc3ErZU1M?=
 =?utf-8?B?TEdHL2NXR2pkNHNjTnVwcExyREFBMWxQeUNQMVl2S01hTHBrRlRFTjNZSENB?=
 =?utf-8?B?cEdTWkN4SXYvWmY0YjRvYmFLcnludjljRUhIb3R1S3I2OHl6TnhieTJ4dUli?=
 =?utf-8?B?dmx1VXlseGltT25QcWp0WWE3NU40alRNSHpkSTJkY3cvWitYMEJhOEFxZktJ?=
 =?utf-8?B?SDA1Z2xCS29qMk1SbHJRSW95eHdUOVpUbFNOeDlWbloxcWc5dW9uQUFWZXB2?=
 =?utf-8?B?YXpZckhwS1Z4aUsxTC9PaHFzd0dJSUhkNUFraHk1ZGVQZG1IckZidmxzajNE?=
 =?utf-8?B?dEtLQ3Zac3AvM0tEd1FuOEh3cGxLTEZSeGNOSnFaUU1rRVFIMy9PK3lzV2E0?=
 =?utf-8?B?ZEszY2pyL3Y3Y2MzWFRmNGN1YWJuVlc4UllUUThlV2FBK3pLNEpYMlUxQkk4?=
 =?utf-8?B?cVBRMUY0K2FSMFhmWjM4cU1hSlZWMjAzMWpjOGdUL0M2UllvbXZndGJpamdL?=
 =?utf-8?B?ZUF3YnBXQVhHa0JYczI3Y09UenVScDlUSzZMNi9FM2FEOEhWOVo3ckhPclpk?=
 =?utf-8?B?ak04NWhvSjlIZm1OMVVrQ2xVSlk0ZGdHeDFzRy9Udjh3TXRGdzV6L3c4Q1l4?=
 =?utf-8?B?MjRuYmJ6NWlBV2tUL2gyWUZUTENQMjdDTERtRjA2elNSUGp4OWM5cnVvNDZD?=
 =?utf-8?B?MWR4TzIvdlcwNk51ZEZJejZjK25IUG1MZitzYXZJN0l1bkxQVVZKWVREam5k?=
 =?utf-8?B?V1pyRDhrenhvbmY2aHZDYW9zdFYyTldQWm5DL3hPYlZ5WGtobUJjNFNuMzJV?=
 =?utf-8?B?eng1dmpCUDErWC9aYXF2OG5acTVXWGZTQkFabDJaVVc1S3BSeHkwdnlFT2dJ?=
 =?utf-8?B?N1k0NUNkZ210TFMrRmtFUEFNcXJzbXkwK2dvR3pVekdQY3pNcjgyS0N1UEww?=
 =?utf-8?B?TDF1SFp4VEF4aVV4OFFnK2dESEN1Ym8zQjdKc2tNL2V6S2tlMG9lL1hkc1F4?=
 =?utf-8?B?by9oeEU1d2dlMkpjMkZkRlIzTkVUeWh6ME5nYzhaVnNNLzRjbGhoa243bUhT?=
 =?utf-8?B?QnZhdDJUMHlFbmFyNSsvb044amFGcUg2dE9YSEREQ0NxVWlZODQ0OE40TGZ4?=
 =?utf-8?B?cW1yTlAyYkNxRHNjNGthQXdlSndMcGFTZ3kxWXppdExrVFVNQW9rMU9zb29k?=
 =?utf-8?B?SzgxSkhJRDRRWUs2bDhpY1ozdjhKSDV1REtramF3WW5wb0NCNDR2M2dWUnBl?=
 =?utf-8?B?QkdmYTQ3a2J4b3JwcFVWNnNMcHNsMXF2ektmTnJlcnFBazFaUDVYMlNiV3Ey?=
 =?utf-8?B?SytORTVTbVAwTG44SHdkc3VHVVdnNU9FbFA1Wmp1M29kTnYvaDJvMlZtdW1u?=
 =?utf-8?B?K0ZHbks5THVwMkJRdDhCeThwMDZSTSsrNTdlalQvR0V3djZqODJ5M1pzell0?=
 =?utf-8?B?eW1CZFV4Rmw5dWdPWnJweHd3ZmFYdjY1TzVsL1JkbU4ybUJ3UTIwalFKNmUw?=
 =?utf-8?B?MnVwR0g5TTlkeG9WNm9JVDh5eENEd3JQZkVTZW9yaUNBeC9jdEVIQUlGaUdG?=
 =?utf-8?B?L0lZNVhSc2VvUGZvZlhJU0lZWUNIb2hUWk9IZnFtUk1uNCtqN2RlS2FRS1Ra?=
 =?utf-8?B?WDdvTUhjYlM2RGllRHdYc0lvM0lDSktYbWVLT1VzNmJ4Y1k3YWlUT0VaSGtL?=
 =?utf-8?B?a2N6VnRFa292TG00UG5jeUIvWFJwZXRDK0xoNk4yZlVqK1NXaUp3aXRIdk1X?=
 =?utf-8?B?amdleXJIcHhaeFJzSGtid2FDY2RQalMrWEwwNXdVL3RYd0xFRGpNNTd0UTZV?=
 =?utf-8?B?dXV3TGRZcnpIYnRuZW9yNnpvdXZBMlBpZkc4K0s3MVUwRG5IdlI1S2tEU21n?=
 =?utf-8?B?U2lqUUVDYnMxR2hHMnpwVFVJdkg5U2wrQTRVMHYrNWordHR5WDhqeUNoenAw?=
 =?utf-8?B?azZHZ21QRVBoZG9qakkyRHd4SGJzTlZYRXVadDRmNGRMOTZaaExBaWFIdmVa?=
 =?utf-8?B?c3k0aEFTaWZNYjk0dlJOckduUWgyRG96dVhJb3daYmVBczN2bGZNQVRMZHZU?=
 =?utf-8?B?SFI0ekdIaUMxdUFZREtqSTJnZllrUlBUVWx2YUhBRmNKYmJuSmFCMmhGUENi?=
 =?utf-8?Q?vchu5JqU0K7vpAXYCVby7gFkwZHxhD8wij8/WC5Z+g/pV?=
X-MS-Exchange-AntiSpam-MessageData-1: xiWAPb+LRIdvaQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f794716a-87b0-452a-49e6-08df5b6cbfcb
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:04:34.5183 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NcJb6/BdogufwO0eUlrLqg9g/rTEwGkXvFOMvMEaLbwsLmmdWVQiCGu2k0Wawk9+3Eju7aI+YHc/g98YNXbvPw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR12MB922022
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 16, 2026 at 1:49 PM JST, Adam Elkerkouri wrote:
> Hi all,
>
> Thank you both for your responses, I really appreciate it. I understand
> the concern around AI-generated code, especially since nobody here knows
> me. I never try to send anything that is purely AI-written, I always
> review, and I am honest about any usage. I'll be sure to introduce
> myself on Zulip and check before sending patches in the future.
>
> I did want to test this, however the only GPU I have access to at this
> very moment is an RTX 50 series card, which does not boot through
> FWSEC. I do have an Ampere card somewhere that I can hook up later for
> future use and to test this patch if that is still wanted.

If you are doing due diligence in terms of understanding the code you
are sending (and rewriting the comments and commit log so they don't
read like slop), then I think the latest social contract is that you
don't need to mention that AI has been used. It's pretty much assumed
nowadays that most people will involve a LLM to some degree anyway.

If not for the last two lines of your commit message I would not have
guessed that you have been assisted by a LLM, so as far as I'm concerned
this looks like an instance of using AI the correct way.

John's concerns about testing and potentially more involved
contributions are very valid - we had quite a few folks sending
LLM-written code that is indeed correct but completely misses the mark
in another way, and this applies pressure on our very limited review
bandwidth.

But as Gary said this particular patch indeed looks like it can be
assumed correct by virtue of just compiling. And it even happens to do
something useful. :)

I'll try to review (and test) the patch shortly, but after a quick skim
this looks like something we want.
