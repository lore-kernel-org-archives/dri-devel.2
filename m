Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE564606A324
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 13:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=AnCxmXz3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 20A8910E529;
	Mon,  7 Dec 2026 13:29:59 +0000 (UTC)
Received: from LO2P265CU024.outbound.protection.outlook.com
 (mail-uksouthazon11021109.outbound.protection.outlook.com [52.101.95.109])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7AEA610E58A
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 13:29:52 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xHYEUSkN8kIO+esqqNEm3HahJWvYaTbR54S7YUj5Mbm+rwhxzaAzimmh0cgMISg8kiy05VMws5EfJuEBMfrqljbzBpHvVioHzCgyJHpknMZpo1GsQe5em/1jtPjrHhD/9XEQLhjFdIcyXfOAJn3kJ0j4IjX+ggmRdvKlD5P7wDbHfCG8k24Y8TB6hTAUSZgetOb9HvhUu13DC2anwuzm2NcgECtl8/RhvgNbws7ooppP42TmUSKONFF3L1o87w9idnm5JHR2qk8ZR+k5ibF9WKK09m6MK8SOGataYB9qCHiIi2sKr9pPcR7oJ9sySKpSNZsdchhn5uwzoUBTkxX6UQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RB/UT5wicdJW7PIZ1b4OTyFhDNUjtAm3pGS0NZUhJqI=;
 b=QRjWhurmVKJKG2bvphC3/OVokpxCpCax5xVddO2B7wT03wQ4f5i6DgM7cTrlDU4b0S4zuj9wzui7ofWUEWhfWbpuQeigwdTgwY3uBzWW7wNU7szgnNSTI1/26RV4yDKAsrOtj5r5a2wcj1oxy4CiPBYYS2ilqGyk/rBIcbhvwLOZxW5z1NMyy9lKV5uXOgeEDrlR9LGAo3JKLYMEpGnw6J7h9IJtYyqcp8NGp2o6Tk3LF53RYSi+oWtNSl7YzipqNuEOUvhw6ht77L/UJBnvsI8vty9WsouE2gMg4paH99nnytCOIBZfQgIy9oSwUWCikef8y+JFZrdb1/0C0lDiCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RB/UT5wicdJW7PIZ1b4OTyFhDNUjtAm3pGS0NZUhJqI=;
 b=AnCxmXz3dACb6dnf/tfE2BCP1ybWft10nAv28LyAyvewmX1hr8dLvfmImmOS5ff9JFkUUO6UjR/x8TMT8q7gTTrr8X0kS/GcI9m2OlKkC0WPLgaBpwrrOokFgIB3e+9DtxDqbP/65yNcKKEQkCueiAHnHOuUNB61/Jcravq3BOA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CWXP265MB1863.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:3b::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 13:29:48 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:29:48 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 13:29:47 +0000
Message-Id: <DNEJC5SCTKAF.1KGWG8SYM6QSE@garyguo.net>
Cc: <alex@shazbot.org>, <jgg@nvidia.com>, <yishaih@nvidia.com>,
 <skolothumtho@nvidia.com>, <kevin.tian@intel.com>, <airlied@gmail.com>,
 <simona@ffwll.ch>, <ojeda@kernel.org>, <alex.gaynor@gmail.com>,
 <boqun.feng@gmail.com>, <gary@garyguo.net>, <bjorn3_gh@protonmail.com>,
 <lossin@kernel.org>, <a.hindborg@kernel.org>, <aliceryhl@google.com>,
 <tmgross@umich.edu>, <jhubbard@nvidia.com>, <ecourtney@nvidia.com>,
 <cjia@nvidia.com>, <smitra@nvidia.com>, <kjaju@nvidia.com>,
 <alkumar@nvidia.com>, <ankita@nvidia.com>, <aniketa@nvidia.com>,
 <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
 <boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <peter@colberg.org>, "Liam R. Howlett" <liam@infradead.org>,
 <linux-mm@kvack.org>, "Lorenzo Stoakes" <ljs@kernel.org>
Subject: Re: [PATCH v5 1/4] rust: uaccess: support bounded forward buffer
 traversal
From: "Gary Guo" <gary@garyguo.net>
To: "Simon Song" <xinmengs@nvidia.com>, <dakr@kernel.org>,
 <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261204041727.4021092-1-xinmengs@nvidia.com>
 <20261204041727.4021092-2-xinmengs@nvidia.com>
In-Reply-To: <20261204041727.4021092-2-xinmengs@nvidia.com>
X-ClientProxiedBy: LO0P265CA0009.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:355::20) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CWXP265MB1863:EE_
X-MS-Office365-Filtering-Correlation-Id: d318c192-3ee8-4e8b-eb47-08df54662a72
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|10070799003|23010399003|366016|1800799024|376014|10067099003|56012099006|261028144727099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261026121527099003|261009223027099003|261102123227099003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info: BYW/dVaiS93TFiE+h+/X5Un62OIPdgg5SNEmW5NxsOvE+SavzZ1NyztEvRdHOfjHy/cJXf/jsdlRmwdCdMZ0JfbDNosszHWTRaeZ+lynCXee1/t97Gp/b2w7FsdkFliTgfWGU1pg6onsdVM87jpXbN1+w2Ivj8b6Ihah16FaD6Fnprwi7oYzvqylWG94zJkVuIlir6yaDDLb9OdKBZpK+AHyJML0BXUVCIXX82R4pQVPhDfbu5Lsthz6wk9Tv1xK1ygGSgyi55jO+Y+AX8DgnsLUM2cldBkOGnBVOMAd+KCGrAKL/mkywbjQRdW8Rh1U1+oq4yalgZXTIkeEpxeWMFxihmAN3dQp6P/9rjH/h8C+vIjXbNTXEkS8unYkBMAjLxxmkbIqzM4OS7jxWW3i7uslFaA9yEVz1jYxcG6yKsMlaoJ39l9+Q+0dsTygNs9edlgDvYzzuBBsgc+evmxNgNEocOHHuqc38Us/Vt83rKpTIsuoM3vom0fBIYnlxhVRIF0Nm0fgTJ5NgEIFnIvrXdRncnwJmDAvKPE1j6MlYH9VdPDhVTWu2GJ821ZL5JEQVGc4+BQG2X2AdxLZ2Q0xY8yIM7vA7yW60OrVAmez64eh3YHmbC69oqm47c7NPz4WW/sZSJsr+BZu+M+tlMANZkETR+fP+otfGmczsfCpz+8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(10070799003)(23010399003)(366016)(1800799024)(376014)(10067099003)(56012099006)(261028144727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261026121527099003)(261009223027099003)(261102123227099003)(22082099003)(18002099003)(4143699003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ODZPQlAwZE1DbUYyNzgvdTkvaThma0t3VFVraWM5UUk0VW43bExGNGQ0emNa?=
 =?utf-8?B?UTZ5b25GWkltaFhKajNyNmR5N1cvbWpwV0RYdkw4c0twdW5wcDk0YUFLSXI2?=
 =?utf-8?B?TjZFUmYwemJVM203UnJKbUR3TnUvcmFJMUlQS2t1OVN0VWx0YmdTS2lKSHVF?=
 =?utf-8?B?cXFkUXB4OHZScUVoUTN0bzZrNE1iUzhJTFZIQWJQbW4ydnloOHI1eFkxaWpO?=
 =?utf-8?B?bCtGN3IwT29HV05tZ29iZFRqa1ZzUjlDS0M4NUY3SGwyR0xjc0tlZXNzbVZE?=
 =?utf-8?B?T2lBSytVMUpqSWtMZCszcEIrTkhKeUZSdU9UMHZ4UXRQZ0VrYkZWKzJ6dU5k?=
 =?utf-8?B?ZGZKSnlab0tkSmZIR0p5QVc1Nm5PejhiUVY4SEp1dmg1OC91QVVOdXB3bEs1?=
 =?utf-8?B?VmE5SmkxNExXTFFsS0x6SEtpT0Z1Y1dBM1IwRjZRV0pRZklmK0tkYmNDVDUw?=
 =?utf-8?B?dWs4VTVWM3Bubkp4Zkp5dkFsOUMzMnNTUkM4WHJQaGVNQzFCL05DVjlXYkwv?=
 =?utf-8?B?dS90T3loN3JhczE2ZmI0eWsyRVNxRndmUlU3S1NtQ0dYU1RYekdzTm54WXBE?=
 =?utf-8?B?NHZJNVVTamxtcStyWjN1YUMwMGhQSFpFZlpDbG1CVi9TZjJ4TmhZZmpBTlIx?=
 =?utf-8?B?M0ZrMElYenFFYkZGZEFOMVRYcEpWaDBLNEhlRUE2Q1JESnZ3bUN0T2NQMms0?=
 =?utf-8?B?akZxR0FJU3hGZ0R6WWhqeVBPUmI1NW5hQXRzckZvdVl3YkdsZi8zdHNtNUM3?=
 =?utf-8?B?NjFjSFh0aHdOb2JyQVFESVB6OWFsZWRLeEpSYlJtMkxNR3g1SFRDTjRBaGI5?=
 =?utf-8?B?ZWxRMjUvN1lIUmViY0JpN0hjbVROSlJYRnZCUkpqVi9xZjZ3anh4WTBxYmVt?=
 =?utf-8?B?Ly9ML01LbytJVDM1N2hlNXVYSkYrZHVPOXhOUVZ4M09oT0VIK2Q5aTRSRmJx?=
 =?utf-8?B?N2xUUWpWRy81UlI4Q3huR015UnpsTnJYcUkrcWtUcUM5cExNbzJqZ2FSZEdM?=
 =?utf-8?B?czZ1Z01TZ3hiaVhtMHdTSEhNcEJTWTBSTmorM1piOFZWcnZrWUc3R0U3SlRJ?=
 =?utf-8?B?VU52dkJQVHZXZ01KbU1PQWZJTU9nZHFZdmFuNnZ5aVdJR1UxRmFGcVNpTDVV?=
 =?utf-8?B?am4vanAwU2pOZHV4MHBjakxJcFg4anMzZUNWYjQ1YndubXZ1dkk5aWVwR3NV?=
 =?utf-8?B?UXhwVUxmaEFEOWEvV1BiSHlvRXQ3ellXWWRSZDM2WW9FeFVMWkFBcUNQUlB3?=
 =?utf-8?B?UGVuVnh4VFpyMWRVYVp2Z0p3U3RvT0JmQjN3Z3BKQzhtNFpxN1o1c0toaVRt?=
 =?utf-8?B?MVVKSzJRZ3IzZzBZcTVYUnpDNzVtbnpzQi83ekZvSDV6S0h0dTUwNVRNYUpQ?=
 =?utf-8?B?V2RadUZuTjQ2M3c0NzhjL3JhZ2NBSWtWS0ovYzNRSDI2Vjl3SmVsamNYQitk?=
 =?utf-8?B?STFPR1h2aERuQmwzcFE4Z2hJQUxJcVhScExQOGhGVmd6eXhQSzk4UUt3Y0pm?=
 =?utf-8?B?MkRXemNBcXVTeHo1VmhLN2FKM2NzcTNqQ0xCd1o2ZFJ4RGVWdklqWEtmMkpl?=
 =?utf-8?B?RmF1TWpvYTB2ZVhsL2xWRXlqTlRxSThxNmVYVVBXM3laZ0JQbTRKWjBRc09j?=
 =?utf-8?B?WjhvVUVsUVhPV2hGS3ViQjNsQmdCa3AxWW9YSjF3dC9EQWg3YlMzOGhPSWxC?=
 =?utf-8?B?dEliSlpZYmtuTjFUWFkyMmlhbFZPa0xWa0pKZ3BqMTloSTVCWFkrMXoxOXVH?=
 =?utf-8?B?Ynl0MndjVk1mdmZ2bDhyVGt4YkxYUTQxWG9XeDVoMFIxdGdVeFB4bUlPQjl4?=
 =?utf-8?B?dmw2cGw5L0hhOUxFWnFtb3VsUEtvS0hrMDRNVUFaMW9kU2E4Zi9BdzNRb2hj?=
 =?utf-8?B?WUpOdC9uQ3RZMTNZNVJtZGY3RU5CVDF6NjZ5V2huRTlPM21JSVNGV0VRbDVC?=
 =?utf-8?B?N3BpbnVVOERFQ2ZQaUxaeGpFcHh5UW5PcmRybm8zcXNyZDE1a21mVEtHS2pa?=
 =?utf-8?B?MGdBMWtkaFFnUThkUzZvcU94N1hLZjBrZHU4RXpNb21lSHVDK3hNNjArTW0y?=
 =?utf-8?B?dytmc1A2MURMMnhIM0gxazlmMlBZTE96U0VwYnBIR3lOdHovWllmZ2xCWGJz?=
 =?utf-8?B?bTcrZ2ZiZ0xaSTdLNnE1WTVMNVMreG83RkVjZlVSWE5zTU9SRWwxdW80ZmE5?=
 =?utf-8?B?eWl0N0JQUjkwaWFKMkV4MTVpZjV3cVo0ZVhIcitYcSttUFZTV2xSYStVQ1Jx?=
 =?utf-8?B?V3ZVOWJWVHFVSHM1ZnVnejU5bWdFUGtPQzJXYnFLZGN6WTdkU3NwR0FmS1ox?=
 =?utf-8?B?NS9nSW82U2FENDFZWGF6NDBla0FGR1phV2VPQnMzZzYvNlNuTkdSZz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: d318c192-3ee8-4e8b-eb47-08df54662a72
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:29:48.6700 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6XCftZaog6F1eXPnXXduuWATYkEPC2BN+EG1bazQ/Bo33BTzhqErMRN7+OcVkRhZIx1odaXJprd7YM3yVZSq7g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWXP265MB1863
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

On Fri Dec 4, 2026 at 4:17 AM GMT, Simon Song wrote:
> VFIO PCI drivers need to bound user-buffer transfers delegated to C
> and traverse device-specific fields without fetching preceding bytes.
> UserSlice should cover that use without a separate VFIO buffer type.
>
> Suggested-by: Danilo Krummrich <dakr@kernel.org>
> Signed-off-by: Simon Song <xinmengs@nvidia.com>
> ---
>  rust/kernel/uaccess.rs | 44 ++++++++++++++++++++++++++++++++++++++++--
>  1 file changed, 42 insertions(+), 2 deletions(-)
>
> diff --git a/rust/kernel/uaccess.rs b/rust/kernel/uaccess.rs
> index ab6b34a0fc97..d002769f21e9 100644
> --- a/rust/kernel/uaccess.rs
> +++ b/rust/kernel/uaccess.rs
> @@ -15,7 +15,13 @@
>      ptr::KnownSize,
>      transmute::{AsBytes, FromBytes},
>  };
> -use core::mem::{size_of, MaybeUninit};
> +use core::{
> +    cmp,
> +    mem::{
> +        size_of,
> +        MaybeUninit, //
> +    }, //
> +};
> =20
>  /// A pointer into userspace.
>  ///
> @@ -226,13 +232,25 @@ pub struct UserSliceReader {
>  }
> =20
>  impl UserSliceReader {
> +    /// Returns the current userspace pointer.
> +    #[inline]
> +    pub(crate) fn as_ptr(&self) -> UserPtr {
> +        self.ptr
> +    }
> +
> +    /// Limits the remaining buffer to at most `length` bytes, keeping i=
ts current address.
> +    #[inline]
> +    pub fn truncate(&mut self, length: usize) {
> +        self.length =3D cmp::min(self.length, length);
> +    }
> +
>      /// Skip the provided number of bytes.
>      ///
>      /// Returns an error if skipping more than the length of the buffer.
>      pub fn skip(&mut self, num_skip: usize) -> Result {
>          // Update `self.length` first since that's the fallible part of =
this operation.
>          self.length =3D self.length.checked_sub(num_skip).ok_or(EFAULT)?=
;
> -        self.ptr =3D self.ptr.wrapping_byte_add(num_skip);
> +        self.ptr =3D self.as_ptr().wrapping_byte_add(num_skip);

This is unnecessary change. Just keep using `self.ptr`. Using `self.ptr` on=
 one
side and `self.as_ptr()` on another is strange enough that I had to look up=
 if
`as_ptr()` is doing something fancy.

>          Ok(())
>      }
> =20
> @@ -458,6 +476,28 @@ pub struct UserSliceWriter {
>  }
> =20
>  impl UserSliceWriter {
> +    /// Returns the current userspace pointer.
> +    #[inline]
> +    pub(crate) fn as_ptr(&self) -> UserPtr {
> +        self.ptr
> +    }
> +
> +    /// Limits the remaining buffer to at most `length` bytes, keeping i=
ts current address.
> +    #[inline]
> +    pub fn truncate(&mut self, length: usize) {
> +        self.length =3D cmp::min(self.length, length);
> +    }
> +
> +    /// Skips the provided number of bytes without writing to them.
> +    ///
> +    /// Returns an error if skipping more than the length of the buffer.
> +    #[inline]
> +    pub fn skip(&mut self, num_skip: usize) -> Result {
> +        self.length =3D self.length.checked_sub(num_skip).ok_or(EFAULT)?=
;
> +        self.ptr =3D self.as_ptr().wrapping_byte_add(num_skip);

Same for this, just use `self.ptr`.

With these fixed:

Reviewed-by: Gary Guo <gary@garyguo.net>

Best,
Gary

> +        Ok(())
> +    }
> +
>      /// Returns the amount of space remaining in this buffer.
>      ///
>      /// Note that even writing less than this number of bytes may fail.


