Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1541606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:28:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=KeD61r6w
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D53F11245E;
	Wed,  9 Dec 2026 16:28:43 +0000 (UTC)
Received: from CWXP265CU010.outbound.protection.outlook.com
 (mail-ukwestazon11022142.outbound.protection.outlook.com [52.101.101.142])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D2D3811245E
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:28:36 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MUcgsZRp/HKXs3XW8+vjK1x7ADXmQ7MD5Ea8HjwUTvjlOEUyFQHyHmgTPipAQIm4A2NOM2Czbz/vOwUIUMte84AsnldfLUrsWXXgZjPlTgPKKU2pDJLpnoFHtFvtATxEtjbGWyk1dafVo0B8UxFCxwO66S1uZKsZLL9/3U5y6iVUrFqskDYHsbmukbxxrTu0dK5C7ZRRRXCXz+5PoUh30OeGFrAeJvpoE8V1N/jfhwbLNrf8z7sLNS1F1pVjHsxqwWut0aa7NdhHf4Ag4FspO6tvJ9L/r3+Mfli1BXPyAIdRv+kn3omlVeeUjvQ64qq3nrA1rab8WrXs1yrOfu/MDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=STASZhTLtZTGBvZeRUXHirlqKpejCN8KKzzZNsjIZUc=;
 b=R125g+1TVN5rOPs0hK2pngCQHThb5Om7bR0p3K8Uw+o9Fv/TmB1dkfph4gHr2J1ycCNoJkwDXV45V70buWWY3Aur68UVyj12fYK05cUr12LTlAmvjuq8LwRad2l8ZazSrmba50VKtp2GRSRy9IGOPU70iXpkqmuvUn7kyxERppeg9Y4r3384y1dYZhfz0euUAi3xROesFc+A6uSYr/T2s/R5IA0iP5YntgAO3lfAYPqPsKau99WT9QihtcBnTGWYczhwERcSpA/lvhhmbUqa4CD9JtN78bkQZl00eJFs2dUEfrOqlkgXvPpbHzFjvGBAGdwigb048xDJ1GLyXwsRSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=STASZhTLtZTGBvZeRUXHirlqKpejCN8KKzzZNsjIZUc=;
 b=KeD61r6w7HcopqeyN679AA6nYH4lJQxyqzPGrs2AICynIWgR6m9A5FDUbz2mCNCPzWd9Uyvo2CNCbJlWbDk4/B46GrX/7Tk4OhkdyPP7va1pdPAK5mvqn3+befGI0XvfK36qrRxOUugzpMr7yUyTHPCqyrJQmCxv9oVSScRiTcQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO6P265MB6112.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:2b0::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 16:28:31 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 16:28:31 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 16:28:30 +0000
Message-Id: <DNGCE36V04NZ.29G44PT2ROY7X@garyguo.net>
Cc: <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <rust-for-linux@vger.kernel.org>
Subject: Re: [PATCH] rust: drm: expose pinned registration data
From: "Gary Guo" <gary@garyguo.net>
To: "Danilo Krummrich" <dakr@kernel.org>, <aliceryhl@google.com>,
 <airlied@gmail.com>, <simona@ffwll.ch>, <daniel.almeida@collabora.com>,
 <ojeda@kernel.org>, <boqun@kernel.org>, <gary@garyguo.net>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <tmgross@umich.edu>, <tamird@kernel.org>, <acourbot@nvidia.com>,
 <work@onurozkan.dev>, <alvin.sun@linux.dev>
X-Mailer: aerc 0.22.0
References: <20261209161032.1613851-1-dakr@kernel.org>
In-Reply-To: <20261209161032.1613851-1-dakr@kernel.org>
X-ClientProxiedBy: LO4P265CA0140.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2c4::13) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO6P265MB6112:EE_
X-MS-Office365-Filtering-Correlation-Id: 8e226d35-6953-4e20-8cc7-08df56117692
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|10070799003|1800799024|376014|7416014|56012099006|18002099003|6133799003|921020|22082099003|261021123027099003|10067099003|261022105027099003|261028144727099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: M2F5iuApPKvMVxYuJsU7WyxGNnfAz7BrLnbd4+WqrUJutRO1n8GSbQo0B5JSNSCYzyh3MmEG+xF21IWjKy7urGvPuhGY4+vqkrh9UA/XSn2uqlp63oVdqKSk9ZmcJwu7D92oDma+ng/48zhMtpOOrmFF5nwfxNLWfJdzIRW3L38KEVq2dvf1u/Uu3+61kKeEUyiskYoJMspOovM8WMA/cwEJ29KPPDj21iixzhkJE/M8EaZuVpa4e2DlGr5tqfuYspl0jSfR+D9a3ovRUe9DiBKA1EMMZFoelw8pyFrJ3tSkfQONebO3x4rUUrR5hwhkbcU1rwPfA9aJvPGIORrli/bRvX7lbNe2E/2s0P67GtaI4WYlAzNv4JZOSkNfAkCkOo92kMabQA+5GkJFR7fXE7wZDG7PKNJdb/w1xntkX3SoBsxHEg9i2Xt6l5bxzv1VjYsAlqDfvG1w0Bka5Lq0Gl7BoKpk/Pgmcc8qyQS7ZAKmeJ7sFXl1hXRa6GanSV6TYZ0b5Lb32d5me/HiEiJQOFzLSGT+Ttq4zjZpxJfJV4I0f34kjl96+wa8k6jAhqThpc9mGoUpc0c3+JWYmRP7JbQpVEFpwoT3ktpadh1dD/KemXht1Td/XMV/dQTW0JUc+M2zIyS/Z1eNz7vNa9uzHp4Jf5cghl0KXU+tUOr4rctNt/8jvAkCPaNtAlyWANtwpxGY3Wcwt1wk2HnC8gt2jw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(10070799003)(1800799024)(376014)(7416014)(56012099006)(18002099003)(6133799003)(921020)(22082099003)(261021123027099003)(10067099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?L2VNMURudUxzYWNueVBkRENHeHNEcFE4VEJoOXJkazAxTU9BeHhpNWVBVUQz?=
 =?utf-8?B?ZGFTdXYva1RNRVc1dG0wOUc4dWtjVGV4S0xBZERBM1FpSCs0N0hibW1GT3VP?=
 =?utf-8?B?Q21uZlhtYXBORFRwaS8yN3JPWndkK3F1V3NFOFVRb3h2UkZQSm5vTnJXbEM5?=
 =?utf-8?B?UHJCOVBMcnNaVnpzcDZGd0E3ODdaVWVydDB2eVNSVzdpT2ZPRmVyWlY5eGYz?=
 =?utf-8?B?Q2k5VGxoTGMwd05nUDkvNUhIRkhMYXdGaTdIa3lSSmtZbWowcElVSDA4S09j?=
 =?utf-8?B?Rms4ajhtVStpWkJRT0ZSZkZ2dEkrWmhBMVExalBZU1lsR0lXdzJ2M3BKd3NT?=
 =?utf-8?B?ZXJCT3gvc01DRGE5NVlnMEtiSEZSbkVwdWJhOWh6M094YXlhQWI2SWJWcVM4?=
 =?utf-8?B?cytsK1UwRXVPNWJwN21PdHhaSEpCWjBDTUdERHF1R2ovdDExVjA5UHQ3YU1Q?=
 =?utf-8?B?ZHRvWFRScGFhT1RiREVYdHBYSG5KS0c1NFBSUVpKM3VSQUFWTGdmVGxuNDIw?=
 =?utf-8?B?d0h5MWxMQnFiVC95L3gwS2l1WWVSR3VPdEdRUW1BSkk5MHhaczFXREVRK2Vl?=
 =?utf-8?B?M2k0eUNEd1hFb0F5SnJmZEVzNGRONDgwQ1RXVi9IdS85RmNHK3BqbG1wc0Vu?=
 =?utf-8?B?STIxNXFrTXg2ZnB4QXl5NlB3RzVtMTUvVTVpNVh2dWNYS09tL3lWVzgySFVV?=
 =?utf-8?B?TUtDci9acmY3Zk9Kb0xSTER1U3U4bHNlVThiaUdmOGlSNCtuRUhsMmd0Wjl4?=
 =?utf-8?B?SkprdWRwN3dydG5ZdW1lTmYrREtlaDc5M21zVTQ2YWhVOGppSU1WNU9MUG1q?=
 =?utf-8?B?aGRpd2dNUWxDaHphdlFRWjRrcFRpRUNrZXJIc1J0dm5mNDFZYlhneFhPME9l?=
 =?utf-8?B?eTYzS2V1QWU4VDdjRUFYcHppeVdrSGtoK2FpWGE0bVZsaHJmMno0REx6VVVj?=
 =?utf-8?B?aHJlbUYrSzd6Nzd2UTBtd0poUTh5VHJndjFPSllVa2JaK2xGRkRNakx1bVcv?=
 =?utf-8?B?RU0yT2NIVy8raGtlamQ5ZHYrR050S3lIQWNiOGYyRFRrdGlzcjhZNG9DVFps?=
 =?utf-8?B?WlZpZkwvbnlBRmJPVUtzZ01vdWhpL3NubVFzRVY2Y0R3TzVMN05kb2N2WVRF?=
 =?utf-8?B?Yy9PcHFtRHkwUmYvYzZ1YVI1OHo2UnJMY1VYeklSKzJkTnFYQXp5bEpDd1Aw?=
 =?utf-8?B?Mlc5VlI4RU4xOG8yMnZLanFDOTAvY1RhdjZwcFMzMWI4ZGx3R1BlQXlYVCs2?=
 =?utf-8?B?R2gyN3l5T1VzQ2hpY0QvbmN3QmNZcldvN0JLL3ZFL2F3OU1Edy9Pa2tvU2tk?=
 =?utf-8?B?UmRBdHdZSlhuUXQ4RUxkK2FoeXl2b1FBOHRYcVVLay9WSzY1bjJBNG1ESVhG?=
 =?utf-8?B?dC9kVkhxQkRjM1FGL1plMk1jVEFPM3BvL2R1c0wyWkRMdFNmME05dGZpSVZD?=
 =?utf-8?B?OXpLVGZvR3U3SHBHSjhxcS9id3hpejZEN3IwQW1jSEJvMjdWdStrVXpFK1g4?=
 =?utf-8?B?VlN2NUc4aGNpZjJvdFpESTlDdkxYTEZneTNmRTRWRnN1OTJPck1ub2JsNHBw?=
 =?utf-8?B?SmtBanE1N2o4cHl3RFgwbDNMVHhIZEg4Y1c4SWxOSXo2YmJhQ1EwR0drN1Fn?=
 =?utf-8?B?OStNODNMRC9mV0wxc014eENobTI3NW5VWmk5YkNHbENHTzJ5SzBHcjI1Z1o5?=
 =?utf-8?B?UkhWdDdpVEZhTmVaUGZ5UmxpOS9hNWdOQkNzNEk0ZjZHVld4Y1lGZHBiSW9p?=
 =?utf-8?B?MTRXV1lYYWhINCtpY0QwN1VudklaNHVVSVMvbW5QdGVMczdCVXVBR3RlRkxP?=
 =?utf-8?B?OWhrQVU5Tzk2cnUvOEJaV1Qxay9NS0FERUs0TmZDcGRKbVkzWC9CWGtIa1A2?=
 =?utf-8?B?V0RRWFJ3eXh0WFMrc052ajNJaHdrV2xjN2JXTDBYK1ZOeWplbHBVNHViTGht?=
 =?utf-8?B?NDhoalJWemUzREdTSVVmM2x5bmd6Mk9tNFkzZ05Gakp0N2dUVG5qaGpLZjhG?=
 =?utf-8?B?SzdTRWhvN0I5VkJkak9XME9qMnh0ME9xeGt1RFlLQUttaGV1MExaTFlpblgr?=
 =?utf-8?B?T1FMZURzVitOa0xGWVNmakxvMU1GdERMd1JodDRzc0JiR2IyRGZ1VGI5ZXox?=
 =?utf-8?B?VUdnczBhd1ZFRWQ4OXk3RnJ1TVh2aTU4TUVxd0xBeUJnWHRtcFhjZk9kY01E?=
 =?utf-8?B?UE1XT1NQUS9CMzZDWlJCNjhZaUpwUTNzMEhqVnNIajNJRWtaMUFoNlRtTGJQ?=
 =?utf-8?B?ODg4eFg2RzhaNnNRQnFscUF3d2dGdFRDZmJmbmsyT2tTQ2w1OXM2YndSMytN?=
 =?utf-8?B?Qm9YejFiQnFqQ28zRjZob0prdzBDaVZTZU50ZGcxODhSVXhSVk0xdz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e226d35-6953-4e20-8cc7-08df56117692
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:28:31.5490 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4crKxIAbd40+fQSueLWT5N+KJervrSTEVFAv1shHYO9BTocTIDStInhTimpuPxY33m4m+br7OikSyCIzLPAZ0w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO6P265MB6112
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 9, 2026 at 4:10 PM GMT, Danilo Krummrich wrote:
> DriverFile::open() receives an ordinary shared reference to registration
> data, so drivers cannot use pin-init's with_project_ref() to project
> self-referential fields together and preserve their lifetime
> relationships.
>
> Registration structurally pins its data from initialization until the
> data is dropped. Expose this guarantee by passing Pin<&RegistrationData>
> through registration_data_with() and DriverFile::open().
>
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>

I think it might help to add a helper trait to pin-init

    unsafe trait AlwaysPinned {}

and have `#[pin_data]` automatically generate this trait for types that _ca=
nnot_
be unpinned (self-referential struct would be one of them).

Then `&T` -> `Pin<&T>` would be a safe operation for these type.

Although, arguably just use `Pin<&T>` is better because you can just use
.get_ref() to turn it to `&T` (and deref works too).

Best,
Gary

> ---
>  drivers/gpu/drm/nova/file.rs |  2 +-
>  drivers/gpu/drm/tyr/file.rs  |  2 +-
>  rust/kernel/drm/device.rs    | 18 +++++++++++++-----
>  rust/kernel/drm/file.rs      |  2 +-
>  rust/kernel/drm/gem/shmem.rs |  2 +-
>  rust/kernel/drm/ioctl.rs     |  2 +-
>  6 files changed, 18 insertions(+), 10 deletions(-)
>
> diff --git a/drivers/gpu/drm/nova/file.rs b/drivers/gpu/drm/nova/file.rs
> index 8b800f821e2c..ec8c2b4f7559 100644
> --- a/drivers/gpu/drm/nova/file.rs
> +++ b/drivers/gpu/drm/nova/file.rs
> @@ -104,7 +104,7 @@ impl drm::file::DriverFile<'_> for File {
> =20
>      fn open(
>          _device: &NovaDevice<Registered>,
> -        _reg_data: &DrmRegData<'_>,
> +        _reg_data: Pin<&DrmRegData<'_>>,
>      ) -> impl PinInit<Self, Error> {
>          Ok(Self)
>      }
> diff --git a/drivers/gpu/drm/tyr/file.rs b/drivers/gpu/drm/tyr/file.rs
> index 78c2147328e1..54a3fc836ee3 100644
> --- a/drivers/gpu/drm/tyr/file.rs
> +++ b/drivers/gpu/drm/tyr/file.rs
> @@ -63,7 +63,7 @@ impl drm::file::DriverFile<'_> for TyrDrmFileData {
> =20
>      fn open(
>          _device: &TyrDrmDevice<Registered>,
> -        _reg_data: &TyrDrmRegistrationData<'_>,
> +        _reg_data: Pin<&TyrDrmRegistrationData<'_>>,
>      ) -> impl PinInit<Self, Error> {
>          Ok(Self {})
>      }
> diff --git a/rust/kernel/drm/device.rs b/rust/kernel/drm/device.rs
> index c460ba3706bf..f23b23292eef 100644
> --- a/rust/kernel/drm/device.rs
> +++ b/rust/kernel/drm/device.rs
> @@ -450,7 +450,7 @@ pub struct RegistrationGuard<'a, T: drm::Driver> {
>  }
> =20
>  impl<T: drm::Driver> Device<T, Registered> {
> -    /// Returns a reference to the registration data with lifetime short=
ened from `'static`.
> +    /// Returns a pinned reference to the registration data with lifetim=
e shortened from `'static`.
>      ///
>      /// # Safety
>      ///
> @@ -458,27 +458,35 @@ impl<T: drm::Driver> Device<T, Registered> {
>      /// it, as that would be unsound for types that are invariant over t=
heir lifetime parameter
>      /// (e.g. it must be passed through an HRTB-bounded closure).
>      #[inline]
> -    unsafe fn registration_data_unchecked(&self) -> &T::RegistrationData=
<'_> {
> +    unsafe fn registration_data_unchecked(&self) -> Pin<&T::Registration=
Data<'_>> {
>          // SAFETY:
>          // - `Registered` guarantees the parent bus device is bound, hen=
ce the pointer is valid.
>          // - The pointer cast from `Of<'static>` to `Of<'_>` is layout-c=
ompatible since lifetimes
>          //   are erased at runtime.
>          // - Caller guarantees the reference is only used behind an HRTB=
, making the lifetime
>          //   shortening sound regardless of variance.
> -        unsafe { (*self.registration_data.get()).cast::<_>().as_ref() }
> +        let data =3D unsafe { (*self.registration_data.get()).cast::<_>(=
).as_ref() };
> +
> +        // SAFETY: `Registration::data` is structurally pinned and remai=
ns in place until dropped.
> +        unsafe { Pin::new_unchecked(data) }
>      }
> =20
> -    /// Access the registration data through a closure, with the lifetim=
e tied to the closure
> +    /// Access pinned registration data through a closure, with the life=
time tied to the closure
>      /// scope.
>      ///
>      /// The data is owned by [`Registration`](drm::Registration) and is =
guaranteed to remain valid
>      /// as long as the device is registered, since [`Registration`](drm:=
:Registration)'s `drop`
>      /// calls `drm_dev_unplug()` which waits for all `drm_dev_enter()` c=
ritical sections to
>      /// complete.
> +    ///
> +    /// The data is structurally pinned, allowing `with_project_ref` to =
project self-referential
> +    /// fields together and preserve their lifetime relationships.
> +    ///
> +    /// Callers that only need a shared reference can use [`Pin::get_ref=
`].
>      #[inline]
>      pub fn registration_data_with<R, F>(&self, f: F) -> R
>      where
> -        F: for<'a> FnOnce(&'a T::RegistrationData<'a>) -> R,
> +        F: for<'a> FnOnce(Pin<&'a T::RegistrationData<'a>>) -> R,
>      {
>          // SAFETY: `Registered` guarantees the device is registered and =
the parent bus device is
>          // bound. The closure's HRTB `for<'a>` prevents the caller from =
smuggling in references
> diff --git a/rust/kernel/drm/file.rs b/rust/kernel/drm/file.rs
> index c77b082a12b5..a780c96b3f4b 100644
> --- a/rust/kernel/drm/file.rs
> +++ b/rust/kernel/drm/file.rs
> @@ -30,7 +30,7 @@ pub trait DriverFile<'a>: Sized + Send + Sync {
>      /// `reg_data` with lifetime `'a`.
>      fn open(
>          device: &drm::Device<Self::Driver, drm::Registered>,
> -        reg_data: &'a <Self::Driver as drm::Driver>::RegistrationData<'a=
>,
> +        reg_data: Pin<&'a <Self::Driver as drm::Driver>::RegistrationDat=
a<'a>>,
>      ) -> impl PinInit<Self, Error>;
>  }
> =20
> diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
> index 2a07990ef366..a4b5c91366af 100644
> --- a/rust/kernel/drm/gem/shmem.rs
> +++ b/rust/kernel/drm/gem/shmem.rs
> @@ -605,7 +605,7 @@ impl drm::file::DriverFile<'_> for KunitFile {
> =20
>          fn open(
>              _device: &drm::Device<KunitDriver, drm::Registered>,
> -            _reg_data: &(),
> +            _reg_data: Pin<&()>,
>          ) -> impl PinInit<Self, Error> {
>              Ok(Self)
>          }
> diff --git a/rust/kernel/drm/ioctl.rs b/rust/kernel/drm/ioctl.rs
> index 0ed7dfaac851..627608c68e1f 100644
> --- a/rust/kernel/drm/ioctl.rs
> +++ b/rust/kernel/drm/ioctl.rs
> @@ -198,7 +198,7 @@ macro_rules! declare_drm_ioctls {
>                              let file =3D unsafe { $crate::drm::File::fro=
m_raw(raw_file) };
> =20
>                              match guard.registration_data_with(|reg_data=
| {
> -                                $func(&*guard, reg_data, data, file)
> +                                $func(&*guard, reg_data.get_ref(), data,=
 file)
>                              }) {
>                                  Err(e) =3D> e.to_errno(),
>                                  Ok(i) =3D> i.try_into()
>
> base-commit: a4c8dd96fdb1fce27ca86bbf060b4f0706393be4


