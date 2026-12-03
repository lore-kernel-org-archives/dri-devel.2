Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E14606A336
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=HOgLMp75
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 60C9510E065;
	Thu,  3 Dec 2026 12:25:07 +0000 (UTC)
Received: from CWXP265CU009.outbound.protection.outlook.com
 (mail-ukwestazon11021085.outbound.protection.outlook.com [52.101.100.85])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E45EA10E065
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 12:25:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=knrTVkL2YxyI3u/EkLt3bCoYx4ygrwAU3ZNyhHpj3h6dSPBCGfU7LTaZpIDnbg9dd77HDg/GS2BfqFEq8Ym0oLx51kOsLVZpsxcGqF+WkoQckKkNvOa23Kpes4xoZfyo9XvjxKsqtJtfaJ3yp63shXHa/xZTB/w+63LXgr96Vf5FbXoEF/pFIJmXQWIlJG2F2rOX/zgX6HDd9yOlU+MNCwLsMCvdJW4Vd4ueIrtNSBOyCWnngdGpZMStN5r2ARntMSFPzu/oAo/VwxGh2W3WQk8JrvLLsJCJghxIZsG0NjKP8Wstopp53LDH6OSIbbcziQy+wkrEX4GXqgFBfSWjwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j1JkCyBaXH9TnatbJm90wm0p1mNJjAMHPQBi2nFuzA8=;
 b=Z+sBAm94zkFc6h/ITKNjIN9nknaWhXJh32ks40XWHqTV+qzHAgIuFlID9DPjWj6J5f1CjAb8HNc7b1uNCbZfJJF43LswWqsDHL4XfhxbSq/pYU2U4b53wxUdtI0bNDIds1o/HquFzmmkAb/WnP3s4N7QjN86X2TCRK0ew0P2uHKkomyzlfWO4/TMmHD8nZWH2VlzZ1ZAVG/H3EDJ0GLDOnqICHCYsY1bnv2n9wSqNiNO6vBdFwTecQ+ir7Y8GsmrCxZmmrnkX+PyQqvyOvYUEHLQT/pX91Z32KVu+qUx3N/FNiwxYKEy5cj7PhpK96stHIwZMdfu5yvbF7+3haycsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j1JkCyBaXH9TnatbJm90wm0p1mNJjAMHPQBi2nFuzA8=;
 b=HOgLMp75hoQHJFyVPKeptwgjVAhuFkFsCMpYZ/rGcQSUN+M7k2XNxHtn5I1d/lvpiB2JDXHKVwltxWRmHYs7GJ3QstB/1Ug2lCAFtjxUCG88rqb92NdAcsfD9eO85RkV4VM9KSIS1NKaT8gdaQ5QH+88UX3Fc+n8MvENbJTJGJA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CW1P265MB666976.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:2a8::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 12:24:57 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 12:24:57 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 12:24:56 +0000
Message-Id: <DNB3GBR3SBM9.361032JRHDZTI@garyguo.net>
Subject: Re: [PATCH v2 2/3] drm/tyr: use pin-init self-referential support
From: "Gary Guo" <gary@garyguo.net>
To: "Danilo Krummrich" <dakr@kernel.org>, <aliceryhl@google.com>,
 <daniel.almeida@collabora.com>, <airlied@gmail.com>, <simona@ffwll.ch>,
 <lossin@kernel.org>, <gary@garyguo.net>, <ojeda@kernel.org>,
 <boqun@kernel.org>, <bjorn3_gh@protonmail.com>, <a.hindborg@kernel.org>,
 <tmgross@umich.edu>, <tamird@kernel.org>, <acourbot@nvidia.com>,
 <work@onurozkan.dev>
Cc: <dri-devel@lists.freedesktop.org>, <rust-for-linux@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261130231950.955224-1-dakr@kernel.org>
 <20261130231950.955224-3-dakr@kernel.org>
In-Reply-To: <20261130231950.955224-3-dakr@kernel.org>
X-ClientProxiedBy: LO4P123CA0381.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:18f::8) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CW1P265MB666976:EE_
X-MS-Office365-Filtering-Correlation-Id: 9c9cd72d-9287-40dd-db90-08df51387131
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|10070799003|376014|7416014|921020|10067099003|261021123027099003|261102123227099003|261022075727099003|261021121427099003|56012099006|261009223027099003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info: tErqvEp/Cga7MuRjNE+ehH1z6FPvdob52SyztVZX3KZgCf+6JfRgsxEvJ4jM0pbGH3tDhQinSmSfiQcYHJzVnf1fYvz0zOknr3tHBsHdF0TaN9yHkCMX+QhUcdk5XIUlR7qtQIhWXM1wuo/J4sDTmBDVAG5yy6VS/BSazpHUR/ghl+uwfSKTB2YYJzLG8Ds+A2H6McAUkQqd2VbI+q+65gcebDVBvvycsAyryvJ/CJJK7DVspxWrTY1V1U1GH2yr05LovD6cledxBAeoZqaLNYpKvcZOAdVd3TeBkRGrXQTX63Am+VcbQDaOL3vTegPppafLeIRQMkZFqjiaIN5tGbbImTCHxGUTDxJ/c5vpKhuxTjMNbyoYB1N2HIp1miGSdufdQRVAnnJO+s/4QSGaw7jGef6Ls6vW9mzSclUMlya+UpzVc2cWK2kJGAur82R5siumhATtNbCdLArLF9TEK5XBFZJM7TOqujJjkp3A2e3IOYsdRmYlM90yxgPIL0PwomjmcucLM8OH18cb448JN44rUdvXqH0Z8VTiFOkI5C42JitRCMdkI0IOQhEtceDxiMoBY5c+rSkXvknxjKIBmSSEZAweZsSnuHoACKm+4IwPI++rf4hxAN/6wB0yfnfoOtdco8m7VwdnVlnUSUtg2EYzsu9ltxTfdVxmKqUPTajhewzTzaszASAOTkDIcPhI8KAw11LHm6OzFlpu3v3wtQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(10070799003)(376014)(7416014)(921020)(10067099003)(261021123027099003)(261102123227099003)(261022075727099003)(261021121427099003)(56012099006)(261009223027099003)(22082099003)(18002099003)(4143699003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dGxkNWMwbVhtRmdhYUxqRkplQkN4SnQ0dkswUFpYMFAvbElBbWdFSzcyLzlU?=
 =?utf-8?B?OFNTV0doazZUejgxdkRaNlRQeHpSVU92M3JaUWxyR3dIcW5kTVhlREVXN21G?=
 =?utf-8?B?SmF5dDk5QVVCUjFYR29vSnBleC84akFmaDRkR1lyZG5oSXE5RHFKcVh5UTN5?=
 =?utf-8?B?WTA3ZThMMStBZnRGN2pQb2hzMEFoYXlJT2J4TFZWZE5zTDRPWGZ4Ujh1bnE1?=
 =?utf-8?B?SzF2aW5sVVB4d2kzekFBM0NwUVFaVlBUTjY1UzJHOFR2WktLeS9sbDlaYkZO?=
 =?utf-8?B?dWUyVDdrdWZYVFVmT1V1T01CRUJiUGZmMDF6TFpURFk5dzRJUVljeEtadzlj?=
 =?utf-8?B?WnFMWWxFOXBHMzRwZElDT0xEbGFzNTdHcjJQQ0k0Rm4rSjJobVNyR256R285?=
 =?utf-8?B?VjF3WXgvdHBPMTlGc2dmejJSVGJCUVcvcm5xSGgzdno1cVAzZ2dyTG1oL3J1?=
 =?utf-8?B?SFBuaXRoRFVUWDBqcS96U3M1TmR2L2RIR2VwamdHcnRlaGFjV09ZTzZ3VjdK?=
 =?utf-8?B?aHRnL1dqazJPT3Z4dE1acnU5OFhYY0xrVjUveFRDOUhaa2l1dkJwTGdiVTVO?=
 =?utf-8?B?WUU0R3Rycy8vT0FVY255dlJqbzNDeU1jZTlxN1BJSnIycllHRDhKQWNDZU5S?=
 =?utf-8?B?QlNmT1pSb2FLakpBdk5lc1U4dnJEc0V5d2NPZi9qSEFyMkZkYU4yVVdsRFdE?=
 =?utf-8?B?NGp6UHI0ZnIxaXZnV003Yi81MlNDZXZDdld1MU9nWEtjdnJ1VFRnSithM0Nk?=
 =?utf-8?B?ckRXSzJYRm5lYjhvRU1FTmVTaGh1ZTVCUTZ5bnJBOGFHVlBBemppOW9qcUVQ?=
 =?utf-8?B?dEZtUXFqSDRGYTRSRTdQZ01aeGxJRXZjVEdCSTFQR1NHWkVpYmloNElnUjVP?=
 =?utf-8?B?c21UTHFJV1I1WkU3bUY5ZnR6U0lQZDh4TTQ3Nk5FTDB0aWM2ZEtGMGM4K0hi?=
 =?utf-8?B?Vm5rTUtERzVTK1lWQjArbXlFNFFtRlQ4MzFpRnozdTFpZGx0bnJUS2xtMklS?=
 =?utf-8?B?NHJSNGxjU2Q0c2dLMEpUUlV5UzVrVXBiOENzRklMRzVvYzFiOEhCK0dDeGZa?=
 =?utf-8?B?NDRJa3U4dlRKVDJwWE9uTGtaS2xXYmhQVFRYSjF1ZVFnM1E3Zk9sZ2lXMS9S?=
 =?utf-8?B?MTNXRXlqYStIeFI2VC9iSjltbFpNNnVPNytwWTBvTVpGQW9EZWxmQ21BUnov?=
 =?utf-8?B?ZnBvY0VxNkVqZkNGdzFlZ3dKaXgxejhyNWhBSlNHVzl1VGJ3UW1yNVZYa2h4?=
 =?utf-8?B?M280SlBnUnVVaytkeXdWSXVlaHBRU3Jmd1pONWpyK0VXeGpIZHY2UjQzS08x?=
 =?utf-8?B?TTh6WVMyQ3ZZN3RZUEp4MHlLaG5EelBjU0N4L25ES2IxZW4ySTdZWkI5a1RR?=
 =?utf-8?B?VUx5UUNDUlMxb0lFaVJ4K1A1TUdlUEo2eis2TWVjSkllMHJrZEx2VFFlcVhI?=
 =?utf-8?B?TVBmNjJFRlpmU0g5U2EyUmExbW5ST1dNK3l2WnRCbVE0NW9MWC80d2J0UDRz?=
 =?utf-8?B?QXlLMTB2TEkrVmFGZmRpTmdJbUIxazUzZ3JRaG0wRnhNQjM5VG0ybEcrRHJD?=
 =?utf-8?B?SkxPUC8yT3NmclRmWkJpVGdYRHRZTjBHckRpYmh5VTZBeERJdnNJdjl4aXNF?=
 =?utf-8?B?Vk1KUDBBQ0diVkhEL1ZBYzBFNVZRdmhPNmNJbEF4VmFmOHVvS1I4VVBBNGxt?=
 =?utf-8?B?MFRFZ2JYVnBSNU9Yb2N6dXRsZWh6Z2FIQ3VRK0RhcVdYS0ExY2xlUjUwc1FK?=
 =?utf-8?B?ZjZCVFNia0xKeGpsNTBTWEdONXZJbXJaT3lydmJSd3NRK2hKNFdoWXBSYUw2?=
 =?utf-8?B?ZGllOG5iaDg2OXBFUDIwTXpGM0VNSmcvc1IzalArYVd3c085bU1rRXZ0NEhh?=
 =?utf-8?B?dGZLWm9lL0lJNFlkazBkTGM4VzkwKzRhUHEyemNQRnltS1VNTmZaemwrUW9Y?=
 =?utf-8?B?Z3d4dzdHZW15ZDZmclJVaVNNYkFCR2RabjJSK2xuOUlaSzZmUnFvekZlMWl4?=
 =?utf-8?B?czUyTGpMRjB6WnBQVjBJQTk0bmt0cFVqSWFpNXV0OCtMMmFuNWIzTmxPU1FC?=
 =?utf-8?B?cGszUGtXMDE0c1hXNWF2TWpXbzZqU0VIcDlCVzFXYndYUUx1eWNValF1ejFu?=
 =?utf-8?B?dXp5Y2ZXTmd6ZTVUN05jSW5qdU1uUFVJaml4WE1VZk5NWkMrWWJHNUphbUU5?=
 =?utf-8?B?dW1ZZTZTUlJuN0J6SUJYMDBjblFrUFJQRzAvWSt5blZYbHc2ZTJnOUt4cE5C?=
 =?utf-8?B?QTNDMDdQRGErTE5tOHZCRGllK2tOTlpRQjFpUGRpNEJ1eW56Zm1HTlN5aFpz?=
 =?utf-8?B?dWFwYXRWVk9GY3B0OWU3R1ZvYk80eG5iZVJrVFpiUjdUaXY0Z2J3UT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c9cd72d-9287-40dd-db90-08df51387131
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 12:24:57.0097 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: a9bymwjXkXcKMYah5wDLI/6g6JCBQDZ90dShjsVf0X579yf+608KOJZVi0HM1m326iH1V6xSwrawZtqa6UVdEA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CW1P265MB666976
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

On Mon Nov 30, 2026 at 11:19 PM GMT, Danilo Krummrich wrote:
> Now that pin-init supports self-referential structs, Arc is no longer
> needed just to share resources whose lifetimes are bounded by their
> owners.
>
> Use pin-init's self-referential support to share the MMIO mapping, MMU
> and firmware VM through borrows instead of Arc, avoiding their separate
> allocations and reference counts.
>
> Hide the invariant resource lifetime shared by the VM and its sections
> behind an existential lifetime that outlives 'mmu, so Firmware only needs
> a single lifetime parameter.
>
> Cc: Gary Guo <gary@garyguo.net>
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>

Reviewed-by: Gary Guo <gary@garyguo.net>

> ---
>  drivers/gpu/drm/tyr/driver.rs            |  38 +++---
>  drivers/gpu/drm/tyr/fw.rs                | 152 ++++++++++++-----------
>  drivers/gpu/drm/tyr/gem.rs               |  15 +--
>  drivers/gpu/drm/tyr/mmu.rs               |  36 +++---
>  drivers/gpu/drm/tyr/mmu/address_space.rs |  14 +--
>  drivers/gpu/drm/tyr/tyr.rs               |   5 +
>  drivers/gpu/drm/tyr/vm.rs                |  93 +++++++-------
>  7 files changed, 179 insertions(+), 174 deletions(-)
>
> diff --git a/drivers/gpu/drm/tyr/driver.rs b/drivers/gpu/drm/tyr/driver.r=
s
> index 557f2ec0a767..a2fa7350f144 100644
> --- a/drivers/gpu/drm/tyr/driver.rs
> +++ b/drivers/gpu/drm/tyr/driver.rs
> @@ -29,7 +29,7 @@
>      regulator::Regulator,
>      sizes::SZ_2M,
>      sync::{
> -        Arc,
> +        aref::ARef,
>          Mutex, //
>      },
>      time, //
> @@ -71,7 +71,14 @@ pub(crate) struct TyrDrmRegistrationData<'drm> {
>      pub(crate) pdev: &'drm platform::Device<Bound>,
> =20
>      /// Firmware sections.
> -    pub(crate) fw: Firmware<'drm>,
> +    #[pin]
> +    #[uses('mmu: invariant)]
> +    pub(crate) fw: Firmware<'mmu>,
> +
> +    /// MMU shared by the firmware and its buffer objects.
> +    #[pin]
> +    #[uses('iomem: invariant)]
> +    mmu: Mmu<'iomem>,
> =20
>      #[pin]
>      clks: Mutex<Clocks>,
> @@ -80,7 +87,7 @@ pub(crate) struct TyrDrmRegistrationData<'drm> {

This isn't renamed because it's top-level I suppose?

Best,
Gary

>      regulators: Mutex<Regulators>,
> =20
>      /// GPU MMIO register mapping.
> -    pub(crate) iomem: Arc<IoMem<'drm>>,
> +    pub(crate) iomem: IoMem<'drm>,
> =20
>      /// GPU information read from hardware during probe.
>      pub(crate) gpu_info: GpuInfo,

