Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DD19606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=qIygyZKm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DFBAC10F0BD;
	Mon, 30 Nov 2026 15:35:24 +0000 (UTC)
Received: from CWXP265CU008.outbound.protection.outlook.com
 (mail-ukwestazon11020117.outbound.protection.outlook.com [52.101.195.117])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 662F110E92A
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 15:35:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y0Nigcubh7YzKbYZZMCjVjKFCo2EeKykDZ1mrHKDCqyejGUTLRD6m8bfU/sxkk7i1KI+pg75iHM6TMG8PanutUZqOTXCDn4IqcSjfHwh1u8LFHLHU1Rbqx5CVEb+3NwcR+Oud2GBJm36nPGDB+J/03lVhuq61FfFUxPm72Bd9gMyFL9rdr1Xu6htaNfd+ZTWIGpchIPiex+++BKvlCT/NKm9WvNy2PHPcP/dBovc4S+Qmm/WvOE0q5CC60nGPYOSAZ/w6BfeHd4HbdoW/y7eBQkCZ8gPMlvLkBbj68V3nqoDo40fau8PerGwV44Q2TnFdkOmUke9kA+pYEkLeOiYKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IyeN+oYr6/M2jdGRZpsfkYOPMfSQFplFDVdFq7tnPpk=;
 b=uZ+z6zvrdfUpHW5eEk206j/T/hsN1Tn4POqnNC1z1l8t6vI1m7jKgTzn4W98eTIE7ia41Cu7jt1gjKBsloWiBoBBJXArJqW4/Skt1Pad1s2xPSK9+X6MwcrfcSfmDE7sEbhZkjGMD1+u98a22TXdBgXrpSlvEkAQ0EW7jJFuT0z3IfQ1+cmdI3Fn9ZP02f7Ge9JTPdBJa+mUAsvYPI3sxIc79OblekYsk0qnddn/H+jUu9IdXNi9LkmZnzyZH31GziyoAD/q9JjqDS6Z13eXEYXguMlcFad6vRgvwatljqTEfjRYv7TTLva2taxRClUOwOXkqOFtcZq+hObHHUXd4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IyeN+oYr6/M2jdGRZpsfkYOPMfSQFplFDVdFq7tnPpk=;
 b=qIygyZKmKOjcfN7KANgjUBIs1zBm56c0MVvcIRtEVV1GcUa3FSoSz9/+l/FDY0Ph2C8HfutliNK2nk4/bOPp0rIhs4KIEdtOfwh+x1bglsB9bA3UEQ482JmB0ch+QpBa07OhUJYYH5824PRx6Ps/zi7+sg/2e5baYHCcDsc7BOk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO4P265MB7369.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:33e::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 15:35:09 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 15:35:09 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 15:35:08 +0000
Message-Id: <DN8NMBGU6CQC.2YBONZV859BTY@garyguo.net>
Cc: "Miguel Ojeda" <miguel.ojeda.sandonis@gmail.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Daniel Almeida" <daniel.almeida@collabora.com>, "Miguel
 Ojeda" <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo"
 <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 "Tamir Duberstein" <tamird@kernel.org>, "Alexandre Courbot"
 <acourbot@nvidia.com>, =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <rust-for-linux@vger.kernel.org>
Subject: Re: [PATCH 1/2] rust: drm: ioctl: return Result<i32> from ioctl
 handlers
From: "Gary Guo" <gary@garyguo.net>
To: "Janne Grunau" <j@jannau.net>, "Alice Ryhl" <aliceryhl@google.com>
X-Mailer: aerc 0.22.0
References: <20261130-drm-ioctl-return-i32-v1-0-2134e8274300@google.com>
 <20261130-drm-ioctl-return-i32-v1-1-2134e8274300@google.com>
 <CANiq72nJPNHpvJtYXHdiRnNRF_NE0hVOcfwyyP7W1UhwHdhh7w@mail.gmail.com>
 <CAH5fLgjSH9nB7G-90HW97K-J0KuwSa6XpP0tVq67czNbYeCQnQ@mail.gmail.com>
 <20261130141927.GC41778@robin.jannau.net>
In-Reply-To: <20261130141927.GC41778@robin.jannau.net>
X-ClientProxiedBy: LN2PEPF0002022B.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:608:1::50f) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO4P265MB7369:EE_
X-MS-Office365-Filtering-Correlation-Id: 365ee095-a7b8-4e5f-0776-08df4ef78401
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|7416014|376014|10070799003|23010399003|10067099003|56012099006|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261009223027099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info: 9lTMQalfm9JuRbxLy33wLj/ta9dE18s0QHYid4oHWe5Kowyv3Eq3ItmgtpV5WGvFP0kLN8i77EaP5osYApziX5S2hZt0g6RSbFn2aYT+RDOQSwc7f9CwjV1cto56RVzGrkAOicJZcRZ9QJ/6c8k5q1/QyfQ+eJbYNFC8wk1LeqrL51D3SlSAs15XSTqBQHXf2P3iMQHYWkub6NFsakKsOTa7Aq+CPSK7Ch18ejQk83sQ1/E4hLu0AkOE1sneYKKlNVfuRO87IMBvHTjmXiDUfy9/h36tB3CDPS/+tcD6tksBtlE87HQdZU+l0jZjbXyjXoY5wCzYaB1opGsB75O2qOX8or9SvdV5j/6tQeuwYWKqa3DO8bRQLzF3rlmqlrhbOl5EH9Jo7qz3a6OJxQLhBsqh5u046REYniwrKvGDFU07nUBY8jODprkHnA6k2kPnHMfihUPxjPG8q/wR1qx2EHmKZUYqX86dijF/W28aeK4wJ9dEg1OGHWvzgopXV+/AS3fGDrrDJv3g9/jT17RnkAf4gKp6A2wSHXRdgaTYf18gTOeMNJvW/rCQbGtzD/CNrNgHzEjyYzh2BkmvmdMlrxzltdkS7iIBHY4vRBp4xik=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(7416014)(376014)(10070799003)(23010399003)(10067099003)(56012099006)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261009223027099003)(18002099003)(22082099003)(4143699003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?am8vcVlTelVsT0l4YjFsaWZpVnFmazZwQXZUc25VT05kN0MvQU1HQkwwNHQ3?=
 =?utf-8?B?b291TGZqTHNHeUtCNS9PMGc1N2FDLzkvU0x1ZmVHSUIrM2g4eWZSTHpBdit6?=
 =?utf-8?B?M3VKQVUrNDQ5UERFQWFIN3orSGRQdHF0ZGk0eUZ0VWVaNUhrblF2TGE3bmZi?=
 =?utf-8?B?S3lCcEhOR3FyOWlyRER3bnRDNnRGaEhZRnRGbUxVWHVnZEFoUzFrY1lNMXVN?=
 =?utf-8?B?bW9xSk1LanQ5OUFEamczdXgvcllNMHVpVnQ1Y1JWQ2dTWWwrbzJGNG0rdGRR?=
 =?utf-8?B?cEhGejJTQ0ZySHVqb2lVMnFiUWxOVFA3c2VtQ0RUZk9aWUFCN3JpU29zeVJ4?=
 =?utf-8?B?eEFuVlcyY3VLdlhkbzJpeE9wY0lkbnA3ZlBpOCtuMnl6NUZzMlVSM2Nicm02?=
 =?utf-8?B?eUk1RTZXakdPc2l6aXc4cStTZjlyMjBSWTdCR2dyWGJGbWkrRUpKZGdjQU90?=
 =?utf-8?B?SHJjcVBuNkdxYnhrSWFsUUFjdzFuQnh2TUtkZzNlSHlBRytlVm5pWUhZQjF5?=
 =?utf-8?B?eU41Y0YvalgwUE5EdXBOeWZaRGowamVNTGk5ekFUMkRVMSs3bmNNSVVvSFhy?=
 =?utf-8?B?K1JjcUdGZ0ZCMGdSTUtZNGFIK0huVzFQV2lhU1E0NzQwVVdEUmkva2tqcm5S?=
 =?utf-8?B?NFo2RGoxb1BDdmx0UUUvKzRHalU3QTBrQTQ4SUlRVFhUbmFqMkQzYTF2dkpT?=
 =?utf-8?B?VVFCdVNLd1JKWTI4R3lDNi9aU3VFcHNjSUNKZThxMDJjVEFLZEFmaE1IQWtM?=
 =?utf-8?B?VVEwKzMyTSt2V2NVblZaK2c0RXROTlBNL2dVT1dEU2xjc1dPTXl5Wi9qWmRS?=
 =?utf-8?B?T291TzlVdVhTUWdGRm44cTd3ZS9nTHdDQzZGY1FoUXNsdGM2QVplenpjR3A0?=
 =?utf-8?B?SnJ5dVdvTEpsb1VLNXB2cTNLUzNvUlVLNTdyaFc1OWI2NVRCTDZrMGpqNU96?=
 =?utf-8?B?WU5OVm43UnlUR1ozOHRLTFM4S2Z5SkhUK3dVT3ZheDY5UUZvdmVTbnVRNXB4?=
 =?utf-8?B?YmNVWkdURlpWSStUTTAzR3dqZm5wTlpkR3NjcXdNWXJVOVIxQVlsSDJOak0v?=
 =?utf-8?B?djhzYlRGYWdTQXdPRVdXWG9KejVieE51dU16NmVMY1JQTUpra0ZSYVNWa21E?=
 =?utf-8?B?UzRRM0JxR3l6TnhhblJKM1lMNFFJVUZ1dXlkaXdaVHVxWTVQbUJoWHY1QmtU?=
 =?utf-8?B?Zy9DTWUvaVRwbk5lUmVJQzZCTUNmQldqU21kVitEQXpMdVBzR3NiSEtxR1Ro?=
 =?utf-8?B?L1lscVo2NGRieUsrT2lLWDJyVTRMSHJ2dWdlcTRaajk3T28rOXRSamt6U3BF?=
 =?utf-8?B?Z3JJcVRjRC85L0VnSTNpV21zQWlHK0tyUFVoVXc5VG5BQ0VjVkxMMHcrNll0?=
 =?utf-8?B?ZElBR3ZsUEZLZWoyaWVWbGJ1aGhweHc3ZkxhZ1VyOHdKQit1Wjh1VUJJM1JQ?=
 =?utf-8?B?RnBSdzlFTlFOZGJ4c0FiRkdxK1VWRkorZHVkTWtvUEMyWGs2bzFkK2tFZVd0?=
 =?utf-8?B?ZlNZTStJMkRNQlZkd2xGbWdPNFF4WFNjYTFnanRERDVoN0UxYW1MRjFMSE9W?=
 =?utf-8?B?NEJ3UlFvaHc2c0pjb3BNa0MxcmZERGp6NUw1UXNmN0RZVW9VR2pEWERKUXZh?=
 =?utf-8?B?eFgyWlJsejhWbDdJVHFHU3o1UlprM1RBdzdkWmRqWWczKzdnc2xEaGtWaElX?=
 =?utf-8?B?MHNDUlh4eDc3VDJZRU05eWtZR1ZPVnQ3c0ExZFVCRnlFSXRYb2ZXM0tvdjdJ?=
 =?utf-8?B?VmZsZGlEeTZSZ21PSVkxOS9Hd1JBb2dCaEg4b1JBNVdwRmRmL0pCWlBRMHVC?=
 =?utf-8?B?WkNJSmhTVDg1bCtvdWZzSllwWGgwZ1l1UVQrYnh6RUdFLzNJaDV4QTk1ZXox?=
 =?utf-8?B?elcvOWpVSE1OcVdienNKY3o5REtoVkpjaDdITWlRem1EM3F0U001V0NLVy8v?=
 =?utf-8?B?L0VSaGQ4SzZWMmlydFhyZzRBbVZYTm9DN3FPbWZoTktuVGlIdEJ3UStxRjFX?=
 =?utf-8?B?Zmxaa1JWR01LWkFsSUdjdWplaDZVbVNMMk5ia0JTNWdOems5dkFVYTV4TTRU?=
 =?utf-8?B?Zkthc3pCOCt1YXE3Mks0Q0pZblVLVmpOYWtScXR3UnR3UURXMnZpN056OGRN?=
 =?utf-8?B?eklrZjV4aFhHWXVlTHpPYXZCeUkzSVZ4NlhJLy9aTTBHRVhNQldzcEJZVmJG?=
 =?utf-8?B?SGdFY0Rhbk9MMlVZTVRPaW1oRk1lTzlsSUVaWGFtWFJjanl5cVNjYjJrcjBi?=
 =?utf-8?B?aExSUzFzS0V1SGVrQjZNQ2RVUVBJMzMxN2xvZnZUSzBXMzBFY1ZJMVNSK04x?=
 =?utf-8?B?UlMzT3FwRFZGditVR1RZRnRCcVExM1Zmd2pjV3EyNkR2b3BGQjkydz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 365ee095-a7b8-4e5f-0776-08df4ef78401
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 15:35:08.9884 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Qcfp9VT9ZjFogotIp3ZQ5U/Zijxl0D/YnMaSGCcr0+NEXOf5hYRZZv7Qb4O/0iCgbCcqOxT4xtFlQTwrYCHg0g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO4P265MB7369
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Nov 30, 2026 at 2:19 PM GMT, Janne Grunau wrote:
> On Mon, Nov 30, 2026 at 01:32:18PM +0100, Alice Ryhl wrote:
>> On Mon, Nov 30, 2026 at 12:48=E2=80=AFPM Miguel Ojeda
>> <miguel.ojeda.sandonis@gmail.com> wrote:
>> >
>> > On Mon, Nov 30, 2026 at 11:18=E2=80=AFAM Alice Ryhl <aliceryhl@google.=
com> wrote:
>> > >
>> > > While teaching the Rust for Linux course,
>> >
>> > Without context, people will not know what course it means. Maybe add
>> > the company name?
>>=20
>> Yeah I worded this "my" elsewhere but forgot to do so here.
>>=20
>> > > integer, so it's not clear what values about i32::MAX would mean.
>> >
>> > "above"
>> >
>> > > This means that there are two ways of returning a
>> > > negative value to userspace (either Err(err) or Ok(-x)), and that
>> > > userspace cannot distinguish whether the driver did one or the other=
.
>> >
>> > Yeah, I am not thrilled about having two ways that look different but
>> > do the same.
>>=20
>> Well, I don't think the current behavior that has errornous behavior
>> is great either. Perhaps we can just return Result<()>, but I am not
>> sure if any DRM drivers actually need non-zero return value.
>
> drm_ioctl() is annotated to return "Zero on success, negative error code
> on failure." [1] so it should be safe to switch to Result<()>.
> I verified that it's true for the asahi downstream driver. A quick
> verification of panthor's (and nouveau's?) ioctl wouldn't hurt but I'd
> be surprised if those return values other than 0 on success.
> So it should be safe to return Result<()> at least for now but I
> wouldn't expect this to change.
> The drm_ioctl implementation had since forever (the git root commit in
> 2005) a debug log statement on non-zero ioctl return values.

I asked a clanker to search for the codebase (and I verified), and there're=
 a
few ioctls that return non-zero on success:

- DRM_IOCTL_I915_PERF_OPEN -- returning a file descriptor
- DRM_IOCTL_I915_PERF_ADD_CONFIG -- returning a OA config ID
- DRM_IOCTL_XE_OBSERVATION -- returning FD or OA config ID
- DRM_IOCTL_MSM_PERFCNTR_CONFIG -- returning a FD

All of them are driver-specific ioctls and according to the clanker none of=
 the
core ioctls return non-zero on success (unverified).=20

I think we can define a trait for allowed return values perhaps? Initially =
just
implement it for () which converts to 0, and we can add more when it's need=
ed in
the future.

Best,
Gary

>
> Janne
>
> Link: https://www.kernel.org/doc/html/v4.11/gpu/drm-internals.html#c.drm_=
ioctl [1]


