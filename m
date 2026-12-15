Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ADEC606A681
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 02:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QHHMtx7r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CEAB310E2DD;
	Tue, 15 Dec 2026 02:48:20 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010035.outbound.protection.outlook.com [52.101.201.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6B88110E74F
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:48:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=th126r5xHHDtKcIDH1PZcYIP2kheQJSzYDaw5zYR5rWGxFwaPt+rB5b1JlIDyJSkkIVRUbRAIxPha7KWoq/uwZHjk7YKJ/H0hqHUoZX6m9Kx/EwGu/A7jChDGBCias3CbvWxhmj6IFzqL283hBQza2EbK9OZ3ptL93T/nqwhKhBh3ii/EMgMDdV+EWWdqUXtlfAn7tmVm5GhOlYmOsBYp4PnwxAsA+D5eB6CLbZDrSAZy6lxLmU82cj++LXMfMt55fGlT80ek8aL+KjAnrAzI+bsc0QAz76wzuviL/cp+d0o/UbZ68QXQrd421hPJ1+II/DVpvBg41dW1Jxp3dyGgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ys/jIOrPZQcvPJxlnu3uNqCWWM2qv4DBZ00zspmfoAI=;
 b=qZ068pSXAkrsFshwsJxP+EsI2wE3Hd/c+RGatsfP5+rGSKuP3HD0pMxUwvx9wYpIHjatdnWH4/HUD7ZxzI+5+bGKI9zuI1IJ79CCtBB+lwPRfHn2HzIzC+4bzM76GgYlLND0g0tOJOp1wU5l6nifTLUvErN8nuBw5dRNIJZlKW6t+M/Rbh+BQpUaipUW1L3D25Qy5iC8A/qQ/6cFt/FazEXyKwypKgFq4YeupF91sUn0rWQfgtTP8w8qonEmKzHodDMDoBb99Li8PKCOocjQDEyHYgpTZm/UWpu2CP27bi5ZRfmS52+7dw45oAb+dZOI1rIYZ/hftnOVOhysbYYfPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ys/jIOrPZQcvPJxlnu3uNqCWWM2qv4DBZ00zspmfoAI=;
 b=QHHMtx7rywnZqBKm3I3HQeemsxoggeg1Ew4zPTsE0BaNUCoj1EoKze5CIDA38GnOm4PwGMro7bQ8MkzcCrieEowoK1HE3JhaI4IpaYIw/0DbGA6EBW3Qsl9CT/5DTiE4zY5CjHqi1pj42d96/pfFOTB86ICJySGHsgZX8mDrGb/Ago++gev1eN5NvjY2LQSbWhWraDrmOeiFD+LBKptgAc8Se3JdKb2vFnVyclodvwpvcAdubAI/+XapWvE3w+e7NyVXZvF0RqJtmwXz3YoQJQ/u4ZwOhufwk4cBOl1FkF+B3zwD28vDxXkexswIztC98eJVHnKlbpt1g1/lf4gq6w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA1PR12MB5614.namprd12.prod.outlook.com (2603:10b6:806:228::7)
 by CH1PPFC8B3B7859.namprd12.prod.outlook.com
 (2603:10b6:61f:fc00::622) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 02:48:08 +0000
Received: from SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6]) by SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6%6]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 02:48:08 +0000
Message-ID: <10da5f83-e1b0-4d94-8026-b3fc44172b56@nvidia.com>
Date: Mon, 14 Dec 2026 18:48:06 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] gpu: nova-core: fwsec: use zerocopy instead of
 transmute::FromBytes
To: adamelkerkouri@protonmail.com, Danilo Krummrich <dakr@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>, Alice Ryhl <aliceryhl@google.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>,
 Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, =?UTF-8?Q?Onur_=C3=96zkan?=
 <work@onurozkan.dev>
Cc: nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
References: <20261213-nova-fwsec-zerocopy-v1-1-f0ec32ca3506@protonmail.com>
Content-Language: en-US
From: John Hubbard <jhubbard@nvidia.com>
In-Reply-To: <20261213-nova-fwsec-zerocopy-v1-1-f0ec32ca3506@protonmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ2P221CA0004.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:a03:5db::14) To SA1PR12MB5614.namprd12.prod.outlook.com
 (2603:10b6:806:228::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB5614:EE_|CH1PPFC8B3B7859:EE_
X-MS-Office365-Filtering-Correlation-Id: 773c1cf4-022b-468f-228b-08df5a55d997
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|7416014|18002099003|22082099003|921020|261026140227099003|10067099003|261022115727099003|261021135927099003|261021123027099003|261022075727099003|261026121527099003|261021121427099003|261102123227099003|261028144727099003|261022105027099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: LjkjaP4sy+DR/rhZCFhdlRrXVhv3MV+Ivlz7z3ZcNa1I/l4DVyMPLnWnM2L94Q2PoVi+UoAU43iczhvYNfsJhDi9Ty+RnK49fInWf9O8tEC8w5VmjYAqemr98dCqzS4MRRMk2HvNTX7oAEZ0I1U4BIbjpeVH6GIAc8ZzxviyI59+yCQFM5V/5KAldaasDjPorK1MR2szDU1XxqiXQjTiqwrUrv0TxVkLgt76Fh8XA02j5Io+TMGOXODtvRjZAq7xSar6L6QcKA1wmT2G84jnyEhKKhl5f7x9T09rReMYPvkkI+v1+Xq7Xj5lw0VbHlWKS1r/7n7B22appiEgzXBCebGudpPu8efPZLwKpyFof9giiaRq84EaMZJbOrHM1RDgdKmbYkbNFYFQDpMlpaSGQpyvlB3DQaClKCcZ8eRMnSgnWLs3xfIzdkG10mph5RG7kYLUPB7WpfOEhr18z3Z3s3V2BnrpndSXSDlaXAHQmtBDWyrSfkEuducboCqElsTAf8uV4stj7YV8Weafw1FfuZTYD/kVgwHMKaqK0nS2xMV1REHZU8MaGfsLdep9LynPhZaVUcEQGLj3J3SpBVXdAZEGcvRxGcf9CCqmVV9HoLe3hucjSUjrwqQeHTekCDNgepTLIMOjltuQOVrqLuxTqP8+8ol6I3w3JkEDfN/CENDpjquNdpdS/kWiS8G2Sppyk19VdT38BWOqh+Sl5tS6Qw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA1PR12MB5614.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(18002099003)(22082099003)(921020)(261026140227099003)(10067099003)(261022115727099003)(261021135927099003)(261021123027099003)(261022075727099003)(261026121527099003)(261021121427099003)(261102123227099003)(261028144727099003)(261022105027099003)(261009223027099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Z2lzUmo4azZmaVRHb2dudkpEZ0xwQm5CWXkwSWdVWjFvUUtnbkRLRGJCbDVp?=
 =?utf-8?B?d1I4UTd6RXBEYUluWVIzRUp6bkFXYU5mZThkVHZDUFhNYThlaEFLY3d1VFZy?=
 =?utf-8?B?VUJGRDJCWWw2b1gzN3lNNFpwL2dlWTR1RnBkd3F3SnprZ1c5aWJPenBXdzlD?=
 =?utf-8?B?dmZyNmh4bDhhN1ZoSlY1QXJhYjJBNlV1aHJYY1llbFhsK25IczNZQ3p2UUpo?=
 =?utf-8?B?NUJ0WjlOWllkODVkbmp0a2x5RXNoVkRWSXVkODVTQlU5akUvdGxoNHFJUzJG?=
 =?utf-8?B?NDhBNmwvRFhqVVdxNGJvRnJoMWhuSWh2YnBZeGlTMkNxMzBnbW9FOWp4dk4x?=
 =?utf-8?B?V044K1hlVkFhWDRoNFNMMHo5RnV4Qk9CQ0JFTFNWeTlaOXhVM2o0cThBa3VZ?=
 =?utf-8?B?d0c4U0daUXhzRFgrUWs5QjMyNTEvVjFNcDlYR0RGQ2hiR1pMVGZ5V2lIOGNR?=
 =?utf-8?B?SGgxL0UwTGxBcmhMM3o5S1ZSWU85ZGRBd2I1YjZBdFRkeE92YkxmREY1bjY3?=
 =?utf-8?B?YS9FQXVYczExdm0veTZxQUNDQUt2SjBFenRvUytnSnk5MjBLTUs4bENJVjhR?=
 =?utf-8?B?cW81eXNkT3RWVVpLMytXZjdhZ244TENodHl6UW5UdElTSVUwZGN3Y0pBRXZk?=
 =?utf-8?B?dGU2c0kwK3dlRE5ySWZaOEVVdHoreVRXVmVqaFlkaStrQURBQStEQUdPL1d0?=
 =?utf-8?B?ZHZGM0Rzbk04SGxMVlhnallPTGs2L2htanRvYjU2b0FsOUIwRkNuZUl2ZnJF?=
 =?utf-8?B?Z0pYQ1JlejNhWlo5RjVDL1NIVENrckJlTGhyZlRFa00rWW50L2dxN2lYKzFC?=
 =?utf-8?B?UkRXOWV5V09OZUtvN04xakIwM2ZRYkpYOHJyRWJhYU5SRzNPZGtNd0xQQ0Rv?=
 =?utf-8?B?T2QvYXN3SWQ5Vkt6UHZxc2NYc09EeVJtM3FMTzVwbDl5Zm1Xc0Z3NmdtclVI?=
 =?utf-8?B?Vk5RckdCRnVhdHJPSUhRRFhUQjBUb3RKeWhrbDlFa0ZjVm9jSEVvemlyZS9Y?=
 =?utf-8?B?b0ZkNFhKOTB4TzFHMEVqOE5WV2dRQVQwQ1dQUG4yU3Y4aC82SFA4ZGlWWWts?=
 =?utf-8?B?eWVKejlkRXVZUnhBMnE3S3BmZTZ0OEpMTHZKT0hXRmxKeWJiSlREWUUyTjdw?=
 =?utf-8?B?UzJ1aDNURTI4VVBwWHY1Uk5wVStIL1RTUGRkMlVnQk5HYnB1MmlMMnBCK0g5?=
 =?utf-8?B?c0FBQW9SMTFsL3RPUnVwUGhWSzF3YlhPOEZTOEVNN1BNZ2Q1UVlvUTdZR1lZ?=
 =?utf-8?B?aFdlOWJUdXAwTGJQRllCeVNVL2JoUUhqYmpVY3JJbkN1MVZJUGx6ckpaRzlB?=
 =?utf-8?B?YVpYMTRPUEZwczBZRGhGaXBlemFSTWlacDZ5eWxNR1JLR3ZXckdvd2NCUzlX?=
 =?utf-8?B?K0xWRlpURU1oUFY1ZkhLM012Vlg5WEZKNVRHQmlMSU1TWTVhQmpFTGxCSlJ6?=
 =?utf-8?B?K1lXZStiSGsrZi9zL1dBVzNTWXZ2L25WOGFSVW5TMFNXNk5wOXpyYWlZMTBR?=
 =?utf-8?B?ZlJHbHpJNkl3NGxhUk1JK1ZweENqR3ZIUVB4THlVelZDQkZNV3BNQ1pBN1JJ?=
 =?utf-8?B?UWVpT2h5eUlzMytQc1BzMm8yTERrWm0wM2sycS84TUE0eWFJK0hrMnNZb3d2?=
 =?utf-8?B?blJBL1h3bmhUOHNVdUhCZysrdjZ5RDJZZVNEUTZ5em95dGNxN2NobDk2Z1o0?=
 =?utf-8?B?RjhwY1V6Y2VrTDNJSXNmSFdBcXlIbGlpdEN5RnFIR3BYRi9ETi8zQTlWWGNn?=
 =?utf-8?B?Mzg4cTBNMHZsMGRVQ1FBVm9wVytTQzl5c01LNDJnd1JISGZWQng5TklROUg3?=
 =?utf-8?B?L0lrdHdoRFFsT2FpYk5nS0VKUVBPTFVMaW05T2lVbWFDNFdpTjZjaW16WGg1?=
 =?utf-8?B?Sm1kN2FBM0FsV2dOamFHTVZZcGZaMXIzQlAxOUl5OTJqaUJOOVhZUm56dkRG?=
 =?utf-8?B?clNWVVpRTGNFeHkzS0xGdWxtdWo2TnIxS25oNWdIYjM1bjVQOEw3MTNNUi90?=
 =?utf-8?B?eEp1Y3lyN2hSdFk4NCs3eWlpb0pGTjRXOUdUS2NiZTBzaFlaUjBBcEY2L0dZ?=
 =?utf-8?B?K2tMN1E5QTZpN2dvVERVaVF1b1dkdlczQ1NYUlBZMnRPWlJtU3pkV2FGVEN0?=
 =?utf-8?B?Yll4KytTUVo2UUlRZXpzVnNYSXU1ZTIya2NUV0d2QTdiK21NWHVpelpsemh1?=
 =?utf-8?B?OG1PUkd3S0s4ZzRIVzdKaXZZMkRubmNXa2JsdmZFYWJYQlN1TlhnY2JXS1lm?=
 =?utf-8?B?cVdJWGxETDVoUjB5Z3BwRHlQU2QxY2tRSVpWL29KVjkrcHN6V1lGYmlXQk8z?=
 =?utf-8?B?dHE1SnFPSkhNZGVBTE1MWHJaWHBwbFRYOUtSaUQwZ3p5YXNCQnFFZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 773c1cf4-022b-468f-228b-08df5a55d997
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB5614.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 02:48:08.0410 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Q2pvmoqAP/5rAedJY/tockpMEpIToa2CAsPeH2HxtSOfawCwk7ZDM5NouyedIShwCvStx2fKj22p8lnW6EnlFg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPFC8B3B7859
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
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/13/26 8:28 PM, Adam Elkerkouri via B4 Relay wrote:
> From: Adam Elkerkouri <adamelkerkouri@protonmail.com>
> 
> Replace the manual `unsafe impl`s of `transmute::{FromBytes, AsBytes}`
> with `zerocopy` derives, and switch callers to `ref_from_prefix()` and
> `mut_from_prefix()`. This lets the compiler check the layout instead of
> relying on `SAFETY` comments. No functional change intended.
> 
> Converted using Claude. I have reviewed and compiled, I have not
> runtime-tested.

This is a device driver. Runtime testing, even if only on one particular
GPU, is a big part of the value of a patch to a this device driver. If
you are going to contribute to this project, I expect you to at least
least take the time to test whatever it is that you've posted.

If that's somehow too hard, then please consider looking at some other
project to send patches to.

Also, some prior communication with the community can also ease the
way. It helps people figure out where a patch fits, in the spectrum
from "drive-by AI-generated noise", to "a human actually thought about
this and it is reasonable".

thanks,
-- 
John Hubbard

> 
> Suggested-by: Miguel Ojeda <ojeda@kernel.org>
> Link: https://github.com/Rust-for-Linux/linux/issues/1241
> Signed-off-by: Adam Elkerkouri <adamelkerkouri@protonmail.com>
> ---
>  drivers/gpu/nova-core/firmware/fwsec.rs | 52 ++++++++++-----------------------
>  1 file changed, 16 insertions(+), 36 deletions(-)
> 
> diff --git a/drivers/gpu/nova-core/firmware/fwsec.rs b/drivers/gpu/nova-core/firmware/fwsec.rs
> index db6aa0a70370..3c541aa2e427 100644
> --- a/drivers/gpu/nova-core/firmware/fwsec.rs
> +++ b/drivers/gpu/nova-core/firmware/fwsec.rs
> @@ -21,10 +21,11 @@
>      },
>      num::casts::FromSafeCast,
>      prelude::*,
> -    transmute::{
> -        AsBytes,
> -        FromBytes, //
> -    },
> +};
> +
> +use zerocopy_derive::{
> +    Immutable,
> +    KnownLayout, //
>  };
>  
>  use crate::{
> @@ -51,26 +52,22 @@
>  const NVFW_FALCON_APPIF_ID_DMEMMAPPER: u32 = 0x4;
>  
>  #[repr(C)]
> -#[derive(Debug)]
> +#[derive(Debug, FromBytes, KnownLayout, Immutable)]
>  struct FalconAppifHdrV1 {
>      version: u8,
>      header_size: u8,
>      entry_size: u8,
>      entry_count: u8,
>  }
> -// SAFETY: Any byte sequence is valid for this struct.
> -unsafe impl FromBytes for FalconAppifHdrV1 {}
>  
>  #[repr(C, packed)]
> -#[derive(Debug)]
> +#[derive(Debug, FromBytes, KnownLayout, Immutable)]
>  struct FalconAppifV1 {
>      id: u32,
>      dmem_base: u32,
>  }
> -// SAFETY: Any byte sequence is valid for this struct.
> -unsafe impl FromBytes for FalconAppifV1 {}
>  
> -#[derive(Debug)]
> +#[derive(Debug, FromBytes, IntoBytes, KnownLayout)]
>  #[repr(C, packed)]
>  struct FalconAppifDmemmapperV3 {
>      signature: u32,
> @@ -91,12 +88,8 @@ struct FalconAppifDmemmapperV3 {
>      ucode_cmd_mask1: u32,
>      multi_tgt_tbl: u32,
>  }
> -// SAFETY: Any byte sequence is valid for this struct.
> -unsafe impl FromBytes for FalconAppifDmemmapperV3 {}
> -// SAFETY: This struct doesn't contain uninitialized bytes and doesn't have interior mutability.
> -unsafe impl AsBytes for FalconAppifDmemmapperV3 {}
>  
> -#[derive(Debug)]
> +#[derive(Debug, FromBytes, IntoBytes, KnownLayout)]
>  #[repr(C, packed)]
>  struct ReadVbios {
>      ver: u32,
> @@ -105,12 +98,8 @@ struct ReadVbios {
>      size: u32,
>      flags: u32,
>  }
> -// SAFETY: Any byte sequence is valid for this struct.
> -unsafe impl FromBytes for ReadVbios {}
> -// SAFETY: This struct doesn't contain uninitialized bytes and doesn't have interior mutability.
> -unsafe impl AsBytes for ReadVbios {}
>  
> -#[derive(Debug)]
> +#[derive(Debug, FromBytes, IntoBytes, KnownLayout)]
>  #[repr(C, packed)]
>  struct FrtsRegion {
>      ver: u32,
> @@ -119,22 +108,15 @@ struct FrtsRegion {
>      size: u32,
>      ftype: u32,
>  }
> -// SAFETY: Any byte sequence is valid for this struct.
> -unsafe impl FromBytes for FrtsRegion {}
> -// SAFETY: This struct doesn't contain uninitialized bytes and doesn't have interior mutability.
> -unsafe impl AsBytes for FrtsRegion {}
>  
>  const NVFW_FRTS_CMD_REGION_TYPE_FB: u32 = 2;
>  
> +#[derive(FromBytes, IntoBytes, KnownLayout)]
>  #[repr(C, packed)]
>  struct FrtsCmd {
>      read_vbios: ReadVbios,
>      frts_region: FrtsRegion,
>  }
> -// SAFETY: Any byte sequence is valid for this struct.
> -unsafe impl FromBytes for FrtsCmd {}
> -// SAFETY: This struct doesn't contain uninitialized bytes and doesn't have interior mutability.
> -unsafe impl AsBytes for FrtsCmd {}
>  
>  const NVFW_FALCON_APPIF_DMEMMAPPER_CMD_FRTS: u32 = 0x15;
>  const NVFW_FALCON_APPIF_DMEMMAPPER_CMD_SB: u32 = 0x19;
> @@ -153,11 +135,9 @@ pub(crate) enum FwsecCommand {
>  
>  /// A single signature that can be patched into a FWSEC image.
>  #[repr(transparent)]
> +#[derive(FromBytes)]
>  pub(crate) struct Bcrt30Rsa3kSignature([u8; BCRT30_RSA3K_SIG_SIZE]);
>  
> -/// SAFETY: A signature is just an array of bytes.
> -unsafe impl FromBytes for Bcrt30Rsa3kSignature {}
> -
>  impl From<[u8; BCRT30_RSA3K_SIG_SIZE]> for Bcrt30Rsa3kSignature {
>      fn from(sig: [u8; BCRT30_RSA3K_SIG_SIZE]) -> Self {
>          Self(sig)
> @@ -238,7 +218,7 @@ fn new_fwsec(bios: &Vbios, cmd: FwsecCommand) -> Result<Self> {
>  
>          let hdr = ucode
>              .get(hdr_offset..)
> -            .and_then(FalconAppifHdrV1::from_bytes_prefix)
> +            .and_then(|b| FalconAppifHdrV1::ref_from_prefix(b).ok())
>              .ok_or(EINVAL)?
>              .0;
>  
> @@ -256,7 +236,7 @@ fn new_fwsec(bios: &Vbios, cmd: FwsecCommand) -> Result<Self> {
>  
>              let app = ucode
>                  .get(entry_offset..)
> -                .and_then(FalconAppifV1::from_bytes_prefix)
> +                .and_then(|b| FalconAppifV1::ref_from_prefix(b).ok())
>                  .ok_or(EINVAL)?
>                  .0;
>  
> @@ -273,7 +253,7 @@ fn new_fwsec(bios: &Vbios, cmd: FwsecCommand) -> Result<Self> {
>  
>              let dmem_mapper = ucode
>                  .get_mut(dmem_mapper_offset..)
> -                .and_then(FalconAppifDmemmapperV3::from_bytes_mut_prefix)
> +                .and_then(|b| FalconAppifDmemmapperV3::mut_from_prefix(b).ok())
>                  .ok_or(EINVAL)?
>                  .0;
>  
> @@ -291,7 +271,7 @@ fn new_fwsec(bios: &Vbios, cmd: FwsecCommand) -> Result<Self> {
>  
>              let frts_cmd = ucode
>                  .get_mut(frts_cmd_offset..)
> -                .and_then(FrtsCmd::from_bytes_mut_prefix)
> +                .and_then(|b| FrtsCmd::mut_from_prefix(b).ok())
>                  .ok_or(EINVAL)?
>                  .0;
>  
> 
> ---
> base-commit: dafa9218c3bfdef1d86111e4d2c298cb37a1aea3
> change-id: 20261213-nova-fwsec-zerocopy-fb1579cc238c
> 
> Best regards,
> --  
> Adam Elkerkouri <adamelkerkouri@protonmail.com>


