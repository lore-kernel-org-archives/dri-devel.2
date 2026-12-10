Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E39606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:07:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=ll6NQs23
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D38E210E75D;
	Thu, 10 Dec 2026 15:07:20 +0000 (UTC)
Received: from LO2P265CU024.outbound.protection.outlook.com
 (mail-uksouthazon11021081.outbound.protection.outlook.com [52.101.95.81])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1FBAC10E75D
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:07:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n/8t9aMgcdUoLzK8UfItDsMAVMbtRGQ8I9XUoD4l2bO69ZtoGZipNRhHtL4bJUY20HEV8dRUHSbsvUxtnbxVcGHTt/GoNOnoAA8PT/WUPSdN39++741Db8Z4iraT9RQfdE3hRMm/7iqbj2Egx6H9A+ls4YZWujSeYbLUJd+ww+3WlLyDY8HWIXuE9c2TKAUNIm8tLasq3fHWmpxz6PncrUurT9UQMtisrqO/d3RCoI+WdmXxJubFEtIEFmfmbTwQPPj7FnlvF/gDCGLympKXFsDUFeSl+qEvcYte2NbGjnt71mZ6A6eYAbWr+vRQPyImqRykcGK9N9QZ8Jj7Gavc/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NY1M1V8+gxpaOnNvg/uq0wcxfDnEpJB6Tcm+y8478yY=;
 b=og+vKzkl793yBbOb78qWFaN/ssU6cni8RXAaklU/0Q9Pglyp2uOLxW6ty1QjiKTIECAkkEbXSUs1EeDT/kHbVtTOe8M/N3U+asAD+TmMZuhRlniAoV96VraJ7v3iIwZq46zoGTlU6ANeFAN3SOBAaGNS5bwaTu5gzKMTxe16RRmqo9mjdE66WfQWFcI3xwzSKDOUoLiLCnGbipWsX4SBeT9xhs9nQTjl0WGG/vZHj4zWRXFIMIorSVaRQXjumkaSfHYTUBBeQCWAQvcXIwGpAbvYAzO8I/gmsMgltIp53DhHKJDIOwan9YSBzTpm8vF7mGmRBfF/Ut38EJbyT5TBww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NY1M1V8+gxpaOnNvg/uq0wcxfDnEpJB6Tcm+y8478yY=;
 b=ll6NQs23zSQ7KYO8Uvra11boB0Lb4xACZV+tm34auiO+WQnVKhmn67xJtPXB3G+uAWEdsA5Qp67lDKJLQzF/5m6ds1WLeg0k/duaRVa9zZUInV9rTKHkPLBhDWBiQ881rby5RCjDXpLN5Yv1vruLEiihh3VE1/Wc5ZddTZWNlvU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO2P265MB5109.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:250::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 15:07:04 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 15:07:01 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 15:07:00 +0000
Message-Id: <DNH5A8FI7BK7.334NPS8DS17NI@garyguo.net>
Cc: "Daniel Almeida" <daniel.almeida@collabora.com>, "Boqun Feng"
 <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Trevor
 Gross" <tmgross@umich.edu>, "Tamir Duberstein" <tamird@kernel.org>,
 "Alexandre Courbot" <acourbot@nvidia.com>, =?utf-8?q?Onur_=C3=96zkan?=
 <work@onurozkan.dev>, <dri-devel@lists.freedesktop.org>,
 <rust-for-linux@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <driver-core@lists.linux.dev>, <llvm@lists.linux.dev>
Subject: Re: [PATCH] rust: io: register: assert RegisterArrayLoc index bound
 in offset()
From: "Gary Guo" <gary@garyguo.net>
To: "Alice Ryhl" <aliceryhl@google.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Miguel Ojeda" <ojeda@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261210-tyr-arm32-build-fix-v1-1-57079e795c45@google.com>
In-Reply-To: <20261210-tyr-arm32-build-fix-v1-1-57079e795c45@google.com>
X-ClientProxiedBy: LO6P123CA0051.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:310::7) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO2P265MB5109:EE_
X-MS-Office365-Filtering-Correlation-Id: 7dc9c147-e4d9-4d8a-53eb-08df56cf3e5e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|1800799024|23010399003|366016|10070799003|18002099003|22082099003|10067099003|261022105027099003|261009223027099003|261021121427099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|56012099006;
X-Microsoft-Antispam-Message-Info: quciY54cx9qISFHhQlbFBy0zJv35s1grVgXsDXQqDvgOrPMPniePkIy07J3kev6d3M6KnuHlsXLbwWsx6ZG++Pu9SkjXW6c3ei0ZO6R5lir++s7v48jUfpN94Xdfv132d1j9okoMbQyrdZ+wk8Uq+DOh5j3+MSnLzxEwXS3xV12+V3mup1OJH5UwqT/3vZaukZVFBLi59ifZ3+5gu1jizbiTRENPQCRHIkRYfQtxSjWay4t9lGyj2VLaVtYz949HIcf3aicrxiOLqAHgsqixUPvfl3e1AeeXs5qmNCJIl8V/1j9HEP5ho5dHz7ykYlUMMc9Z56oMy5L+w3c0Y+0u7abspVlklwRmMJSad04A9gcH6sRgMgOhTapHim5a2EY+n47v2Sg7MNgI5g0g6ot4xOmDsDWSxH2IeEexzOI51dC0h/SrQaOqoPJZgaXUE0kEWChkYRILFWcFvGedGg5a7z4FADTIOFrY76F5qLjZs2EspNxQj1dJdud5Gceg3ZuY34dOWBBuQeX/j6F+UCpOmL/vxzN3QJKDB1gRz482LYY+zY3NBmL2pJcqcn40b/Q5HDy+BAvrGUwAKXJe/16nkgPHzQIl24Vs+CZ7MFbzrO2gOZtCz9lDz/bgXNr2wb+r
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(10070799003)(18002099003)(22082099003)(10067099003)(261022105027099003)(261009223027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?c0xiNEtnSE5kbVBiZHppdlhiS3NRRDFWM2RKKzZCV2R6SFBaRmVMdFNRdkt5?=
 =?utf-8?B?MjhoSDF6ZTRwQzI2SklMaGhCU2IwamNhT2owdUo0UVFsa0FZYjhCV2hYdmVv?=
 =?utf-8?B?Y3pxU21VYnNKaExCTDBxbVhzQktPeUNHRXduM1h6ZFppbUlKUkpMcmhFRVBX?=
 =?utf-8?B?M1pDMHJqZG5qTjVZRUVkUm85aU1tQUE2NmFTQ3B5YmFQTVozTEROQ1NtVmZU?=
 =?utf-8?B?cXZSZzJhOGtHeEtRQy9Yb0h3U25tWnR0MU5lZUxkdkszZFZuaHF3aFpFWEc3?=
 =?utf-8?B?WGJZZzVUVkpma3ovWDFkUSs0TmQvRmlZbEpqU3BkNUViUXZjWjd2T0FVL0hM?=
 =?utf-8?B?YjlkZDgwOUFOSXF1NTNCYnZmZm1ZazBhMVkzQkJsNVR2b0E2YWFob2EvSlMy?=
 =?utf-8?B?ajEyRm0xOHFjMU0yVW5uWWR4V2lJdVFiUGtRRVo5Z0VhcDh1Ukc2eVIzblBa?=
 =?utf-8?B?Mm10Mm5NaUI4L0FrdzkrTjhScEd4UDkyYXA3dkt4TEFuUmxiOVoybHRHYy9U?=
 =?utf-8?B?OWhpVjRUenZGRCsxUGpua0lqdFNZZGNlWVRSWHVrWXp3SUl4ME52NUZveEtG?=
 =?utf-8?B?K1NSOVBkZlZDcWlxU1JJWEhmeEZDTGFQUFNnenZZSmZqS25jdmFtdlI5ejNC?=
 =?utf-8?B?MGNuQ2dpR25aekV0V21hMzREdURPdGc0Z3QvMDZacHRBSW9Td2pPbDRlZW5R?=
 =?utf-8?B?VkVJSUpCTlFuZXRCanpBQ0dyYk9QZnlFZk5zcVBJdnU1anpZZFhQNW5OcUNP?=
 =?utf-8?B?Y3o1RUV2dmEvN1pSVldBcG5WNUp6cmFBTFEvRWRKNWE0VWJRR3huc0kzdWs3?=
 =?utf-8?B?WjRpc3dLMFFrQUUyOW9DVkZXK0lzdjdtMlU3OW4yZEZ5UFlZcTlGR01uQmtI?=
 =?utf-8?B?amF0OUlIbVlRM3VwUUdsZXhKS3JLWUhtNHBkenRXMVdZSXlrMGt5N051ZTVi?=
 =?utf-8?B?cEMxY01zbkdTYUN6U0NGTDF5eStUZXNVbXN0dVk0M3U2UjRGb2J5dkx5UlBx?=
 =?utf-8?B?bXN2dVppUVRkVDNtWnhseFlEc1Qzdk5nL0xYK3JUK1JRbWlWNWVuVUZDT1hI?=
 =?utf-8?B?QXVoWHdtV1ljTlRxM0xuMXk1elVVUS9UYkpySDhvZGtrbFpuSktNT2RXY1FI?=
 =?utf-8?B?TFlRS3NFcDk2Y241UGgvSjd3dERYMGxrb3laVjRkL0NGVXlmck45dFE1RVph?=
 =?utf-8?B?K0pJM1htMmxQRjBxRVpRbG56Y04xOWFKZXVsQTZreko5a1NqdUwwblcwZ0Vo?=
 =?utf-8?B?UWNBUmNxUFM4emJrcFVhR2R4SFZZYU5Mbmp6MlVmMW0xSm5QWkw5SmhBWG50?=
 =?utf-8?B?dXJIOE01R0dsRFZYSFJZTjZkV0hHcVJ2Qlgxandic1BCNDhBbS9yRWRRZ0Qz?=
 =?utf-8?B?b3pqVHRrWnJBSXdsSkpuQ0JDTENFODlaUGJiRjUzOGZTRTF1aDJEUXNQNHRQ?=
 =?utf-8?B?c0pFLzd1Z21GL0ozNEJrek00YTZwRExneFpCdkhVdXBuQ3RJY3VlSXhaZGcx?=
 =?utf-8?B?eUhhV0E4ZTdUSCtiM21VazhYbjF3V1gxeTVYRlhUQzNHTGJhSXVrM0k0a3hz?=
 =?utf-8?B?MEJNc3J1Q3RQdzd5MDdwT1lob2JtRUZ2NHdCUktvNWxYM0xTT1FIZ1FQRCs3?=
 =?utf-8?B?TjhiSDVDempDU08rZWRxKzQyWXFyV3JBTmg1Y0NHZWlHWjNCS3FuZVJSeUNG?=
 =?utf-8?B?M1pZckZ4eXIyRjFCR09CbnVIcjhmUjJJekRUMFpNRzErcThUOTl0anBSOHE5?=
 =?utf-8?B?NTZ2ejVUcFZDWUpvWWZqSXJ6NnJSZ3JRNWdIYzRqbzdvTlZXak5sZEZqMEo3?=
 =?utf-8?B?UDdtWjF1RGhRcFA2bmxGcTdicDBCbjcrNFdYeitmekZtVlB6NTl2cEdJYWJT?=
 =?utf-8?B?YzlOZFlEQisrTTNQQTJaUHJhaDhGcFZSazFCdlZhV1VRRndmYXk0WEJzOGds?=
 =?utf-8?B?WEtTUFJFMlNYNHdzeHBFVTI1TzZxL2dNdnZaS0hLelF5OWpXbm1hb1FObHUy?=
 =?utf-8?B?QisrZ2NqTzNrQjMrOHFlSVYxdGEwclhBRjJZQ3VERURFSnRxZlBsN3d2SVpm?=
 =?utf-8?B?V3FtcmJsbnVwSHJpVG80MkR3ck8zb1pkVTVIQ0Q4bk1YMkFpTmhDYXNRcklj?=
 =?utf-8?B?ZDlpemNDdEVKN1krS3pLckx5OHN5amZ0SUpoZVVMMnh5d3lsU1dJT2FSYjlS?=
 =?utf-8?B?ZElOZG1LMUxza0JRZ1V4eGlpTzVlMVVzd2J1TFpRZGEvVUNLSVU0cloxTzVo?=
 =?utf-8?B?NTc4UFdnanl5L3lmcUR1VXFnQXoxOVp1SFhqekxpS1QzYjk5VWdtVVVXTzZl?=
 =?utf-8?B?Vzg0K2w0UmVLM0xVRVVUajd6a0RFSU9pcUVHRnJqNkQwQVZJbnNkZz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 7dc9c147-e4d9-4d8a-53eb-08df56cf3e5e
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 15:07:01.5668 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: c1CvoLRAqX6K5bsMcy6L2ld7II1RQX8e5dnAF2ERwPB7LmN0+kC55ZTwIhb0IvzUA0l5CIMHRMR4dI1CkEFyvQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO2P265MB5109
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

On Thu Dec 10, 2026 at 2:30 PM GMT, Alice Ryhl wrote:
> On 32-bit ARM with Rust 1.85.0 and CLIPPY=3D1, building Tyr with
> CONFIG_DRM_TYR=3Dy fails to link with an undefined reference to
> rust_build_error in AddressSpaceManager::as_start_update().
>=20
>     ld.lld: error: undefined symbol: rust_build_error
>     >>> referenced by address_space.rs:0 (drivers/gpu/drm/tyr/mmu/address=
_space.rs:0)
>     >>>               drivers/gpu/drm/tyr/tyr.o:(<tyr::mmu::address_space=
::AddressSpaceManager>::as_start_update) in archive vmlinux.a
>=20
> In most other cases where bounds-checks have failed in this
> manner, it was because the index came from the caller, so if the
> function is not marked #[inline(always)] and doesn't get inlined, the
> bounds check is not optimized out. But this isn't the case for
> as_start_update(), as the relevant bounds check occurs within the
> function, rather than in the caller.
>=20
> For some reason, marking as_start_update() with #[inline(always)] seems
> to fix it anyway, but as far as I can tell, this is a matter of ordering
> of optimization passes and seems quite fragile.
>=20
> However, a much more direct fix is to add the bounds information that
> the compiler needs to optimize this out as an unchecked assertion. Thus,
> add a call to assert_unchecked() to RegisterArrayLoc::offset().

Make sense to tell compiler the information close to where it's turned into
actual offset.

>=20
> Reported-by: Miguel Ojeda <ojeda@kernel.org>
> Closes: https://lore.kernel.org/r/20261210082013.12462-1-ojeda@kernel.org
> Fixes: 20ba6a1dbcb9 ("rust: io: add `register!` macro")
> Signed-off-by: Alice Ryhl <aliceryhl@google.com>

Reviewed-by: Gary Guo <gary@garyguo.net>

> ---
>  rust/kernel/io/register.rs | 9 +++++++++
>  1 file changed, 9 insertions(+)

