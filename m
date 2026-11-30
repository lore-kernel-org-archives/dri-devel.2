Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E911606A6A0
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 05:11:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GO30zViU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8BDC810E733;
	Mon, 30 Nov 2026 05:10:59 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010051.outbound.protection.outlook.com
 [52.101.193.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 76B5110E733
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 05:10:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PTISNh2d7ODakEFvvLl5K1HE8RTiCSYBZ2NAqpekCDnXo98YJaAfcGbfZQxC7ukmfiS/Z/jz79fJBLaeltG1mylDc9PLR2fl9cv5xtaHgSj5w5ON7wXZTFwQcJU4kaxjxiWp6DtvlRuBfuDrhRGpzmlJqQMU+WPV1vY5K4GKYyD7ioIAsVjinevan259/6JgLBKkuMYrb3aktV4L0/iCuCJT+t0bH4/8beB1KQq+ZJ0y5HLlrTJOyg+vsd9NGoSudP2sR/X/G58waCsMYZI7kIaCdwSzwfLwEfdK/Jvk2YOWBA98SSMNC9MkNBvdRAhJxjQpsIgwda5eKE3mwvxHDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XgCuPh4m4CzyK0SJktF5612X8mV92QK9LzH+U6tMX8o=;
 b=PgXgL9VfnrJIiXoHk3bltxOD/T5THF3seU3GIsWl/Qm6YT19IA3sOpLtlrkU9rUu3e8IIzVCZazExnVFFLMK+gzwubwGo1wifq6Sxcf1h5mSQVwzhLNYVeTmLbJIdRYReXOuESbj5jKeAD7sHTnAWQMz1rRoBVUT2JmkAzjOFPWZJPWr1CfAdExI+/hpgI5uDbnY/TpCo0XL4Zzxujmaws3LmeU5lzhev8uPgPJ5WYHsLfe0acRP29biN9CWwdEZZjGLPjUjZO0zHyBu4w+QQo1PNGEOR3SSgmTLB04TEzpNQVTO6cFwMC6WOZb7iZbhiffRPTMewG0uD9GfZWiPmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XgCuPh4m4CzyK0SJktF5612X8mV92QK9LzH+U6tMX8o=;
 b=GO30zViUtnP7YRnWY9Mu5MxFY5RChQs/CqJ4CBh9gNkJ/wciou/6DPUUCptJn9wAUr1yfez3vle3+4K68vrRzxIZ0iTRoS+DVs9GLl2UkJSqQHGKj3Lb6mICmJnOF7+SGZ886bevlxI3W2SrjuOLCplPZGTFhjIuelRBlbVVNQ7ffSyXAFiOvYSc979ZAKuYOrqOD1JyQr68lB2tjpaZ6yfhT3fEsD9bs3HL3Sca0TQo4xMiWHY6UcjP/k7rB+nNIu421kP0mJa0BESfH2pExzEWkJv2EohnR/mYJxmSJgmeLuFPjz6cgClXm4qJ7WDxe/Kmvb7qSNHnV8f8pkhe5A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by IA3PR12MB718185.namprd12.prod.outlook.com (2603:10b6:208:61d::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 05:10:48 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Mon, 30 Nov 2026
 05:10:48 +0000
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 14:10:45 +0900
Message-Id: <DN8AC95F9GL4.ZO000FYJDN3E@nvidia.com>
To: "Eliot Courtney" <ecourtney@nvidia.com>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 3/6] gpu: nova-core: remove some dependencies on
 FalconDmaLoadTarget
From: "Alexandre Courbot" <acourbot@nvidia.com>
Content-Transfer-Encoding: quoted-printable
References: <20261129-boot-rework2-v2-0-622f3560e18a@nvidia.com>
 <20261129-boot-rework2-v2-3-622f3560e18a@nvidia.com>
In-Reply-To: <20261129-boot-rework2-v2-3-622f3560e18a@nvidia.com>
X-ClientProxiedBy: TY4P301CA0079.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:36f::6) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|IA3PR12MB718185:EE_
X-MS-Office365-Filtering-Correlation-Id: 6e183efc-422f-4b66-b9d8-08df4ea04b7c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|10070799003|376014|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022115727099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: N5EK+30nBPPzf2Scn+WfAHv1Jnr065ZmIbEFQj1o013neSPIDtjOypKtv277kG2myXKC3fWkVsosd4u5ZOtn8FOk3EE66T4IBD5zEBuC1RnLn4rUNA+Y5YvmW2BIitj3owpwjYuxd80eT9IM+ESIxaoyJhxyiUr/o+LfJQAAywpNnjoj9HBLW92Yje7F9rL01cF84wujsuDhlAhhKTqlXagYdZgIYeZ5pqZB9Q6b+X/4hlHgJlSfg1OPPBNrnAnLoiWW20bU9ANo+ePDGNnj1f3pXCtt7jpKJu7cj/uGvB9lmKw1pUyC5vRw5ANKSd1ae1rbI54ge3tcxjv09Kdc9KsCTHWEf/Wt1yNyHJNb4NuZumhtcbAv1Bxxab6Az/RenC1NqFjInDuH0DayGVIeKOpG/QSeP/ez936uKnvDgETAt3di0CPMzst2G+2aRGG0jfu7S4J5xHi7B4ihA1RIkXBhiYTQEFwI+UYXV730CKt3uuVgE25uwUFlJjnSYfuHus67yIN8dxi3tuokHXKzTW4OHkW35EQFd0x8Yvb8cX6NeiqO9f5J+OaiGcHVF+3McGTxoNrtxPdi+/GhnuTgNfFM+WeBeYO6PSVKeyEypygLB9PjWtL5bi9adhwea3zUYA3AVN+Wd3RALZ+R5aEjWKuAS/ewrjsFfq+quWCQj9I=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(376014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022115727099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q3RhSFJxT1BqRmhkdGNxSHljSHRBZlRaNE9MSnJuS1hmYlBvVkIxM2Z6Ziti?=
 =?utf-8?B?RjFFVFBhdkxKUWh2QlltalpKcGZXOEU0U3hFYklTVXJyU2lwY0x1MjNnNmty?=
 =?utf-8?B?ZGlOOU5BOWVPaVFoMXE3dmZZSXlnTjRmNHZwQTBNOEhIZVRtYUhJcHk2blVw?=
 =?utf-8?B?UnZBTWxjYTkzaXNNWDZ5eTNJRTZROW9QK3hGRll2djJEaEZmbjBVcUpQVEJE?=
 =?utf-8?B?Qi9VM2szNXg3NlNlYUF3UVFyd21veGY1dzRPdUl3Qnc5Tk1nM1pxSGhXNnVQ?=
 =?utf-8?B?Ykt2MzJZc0dxV1VsNjZMOEVuaGRzNHVLdGxnR0tubXpPMGw4Z21PSlhpbjVE?=
 =?utf-8?B?Y3c2U2JtQVZ3TUdDbGpFZzhxa1U4SDZUZjhCNnNYMWFOa3JValdZb1pibHJn?=
 =?utf-8?B?dzdCQm4vOUwwWEpWNEpnSFZvSnZVbDhoYU5VOVMrL3p5Y2pxb2xjWjh0NjE5?=
 =?utf-8?B?MmlJMS9JZzBoVFpHSFFWb1p5a2xJdFppdGFrdGNGTWRwbUhIalpsdHZvQnVT?=
 =?utf-8?B?VmFyWUFDWjJGcFQ2Ni85QkNQQjBEd0hrajJrNUpHYzRhbWtHOWZiWERtKzJV?=
 =?utf-8?B?dnJGSXZsYUFtU2trV0ZwbTlKR1ZLQ3NsTklsSGlRUmxaMzlSMHVyWk1kT2JS?=
 =?utf-8?B?MGZQRU1mNHVrbnZEYjhtVjJtb3psVU94TWVnQWp4N0Z3dDk0N0xUN0Y2bmdL?=
 =?utf-8?B?Vndzc3lmQmhJemRuYzFDVEcvSXBjMUEvYnVGZmJkUUo1QzZLR1BLYkFBalNF?=
 =?utf-8?B?di83YjBmekRxTEVEcTVBUkFoRmZPT1d1M2NqL1lwMjgrZDV4elU4QWF5R3lj?=
 =?utf-8?B?SXUvZTZiSUtzMUQzQnhmb1RMejQzTk1iWE81dkJVUzBjQVFvbTU3ZXBBM0Yr?=
 =?utf-8?B?Z21MaTNCSXpFalJBZUo2SDhGYlRXV2tETTl5NElFbFVJKzdjWEFnMmJxVXF1?=
 =?utf-8?B?TnFlQVU2MDArRjhsVHc2THhwNkcvRDZzZWM4YnRmVG1CUnR5UzhLb3ZiNDA4?=
 =?utf-8?B?NXduNU9ZRFNrK05Lb2NMRXgwR3N6bGhuYmdUenpnTU1Gb1hUcHdiOGlmWlJ3?=
 =?utf-8?B?M3dmVjEzOUw2OU5heG1qMVV6WTZqbWIvSm84VVhuOEpBREcwSTd0RUVReFg1?=
 =?utf-8?B?eUJYcFJEVjFENWVER21iUmlHTU41MkxiMU5qb3hoVlNhY0VocjRyQ3lzbDlL?=
 =?utf-8?B?QmhBMng4Mk5KYnJyb1pWYnFvUDF5ejNSWUl2SWloZG1lSm1CNmdDQTRCZTFM?=
 =?utf-8?B?Tk9Cb3pERmhYVVF5THhtaStPd05TNnAvdG9aVDNVdkFOR1pWN254MjFSMm5u?=
 =?utf-8?B?REdLQTI0dDVwM0xlVEtDZk9vRkZyc3hJU256MnY3STdWL29jOUJnQ0RWTXhS?=
 =?utf-8?B?ZUxGenNTbW5OQkhUWVBST2k4VW56UUNiMUxITlByUmRva0hsM2U1VzBWYmpI?=
 =?utf-8?B?dG5WRUl3VmRFWDJObFRCTEFBRUVLMjVhYU5MQk5Oc05wWnROK0ppTmxCT2lD?=
 =?utf-8?B?L2lIU01KcHYxOSt1dmVRQXdkcjU3Z051cWFUc1NRVlFDOWpjWEtLU1oxT0ph?=
 =?utf-8?B?NjRlKzBHUUswbUovYlFmQmVNL0ViUGlkYlkrUEVYRDlFNUY4MDFJVzQraCtC?=
 =?utf-8?B?QXpQUm00d1BBNk5TSFd1NUhYK01wZlZHalN5WlQ2NXZ4ekszallidjAwaTRi?=
 =?utf-8?B?M3hNWExUcWt6aU1Kdi9RaHlubEFQcHlDQklZSEtkcjQxSEZyNWVma0RLTE9t?=
 =?utf-8?B?YWV6TmQ1ZVlkakwyZnlpMmQ5Ky9ha001N1RtN0hYdVJrcmYyeFpSQkNoVU00?=
 =?utf-8?B?bmU0dTdZYnBxUGZjbWRyWEpCVDlCaGVVcU83Ry9FWWNkNGdWcVFLSUFWTkU0?=
 =?utf-8?B?d2ZxT0w0MWwrTUJ2dWM3QmIxYUJUQVBPL2lTN2xkMnFjeTZYWGRtQ0p1TEkx?=
 =?utf-8?B?MTB0N3NIeHpzV0dpa3dtbU0zZkxxQjFGWFdNZXBNRGd6L0Vhcm5NSUQ4aGUw?=
 =?utf-8?B?WXJreW5sU1QzcFQzeThqeUZHemh1cGtZdTcrOGl0Nzlid2lyYVZKQUpGT2Qx?=
 =?utf-8?B?VnFkY1JtOXNLeEdGNDVJWDd3cFZFckNsbVJZaHVBc09oTTBPRG1PS29NYmNG?=
 =?utf-8?B?dHhTL2dicjJocWJPOGRNa3JTTmdzaHNyMDNoekhYUmN1Sm1WSVlsN3JUcE9Q?=
 =?utf-8?B?L0lKY0pVbU9ENVliQ0twZnF2REJoaXRsMnlmZmtvVzZVcnJxcGVTamcxZEJK?=
 =?utf-8?B?bEFZSDVjbiswQjM0SU5xMVhCTUE1cCs2aVhOOENmL2RXeStkTmkxWithd1Bv?=
 =?utf-8?B?UUswQkFKMnZCdGJFU25Sa0VOREFUVVVkN3VWckpvYUEydTMvSkp0MzhMZDhq?=
 =?utf-8?Q?KUJ5SQWTPHz7IWWSPqN/pzx2np/r+jIU84eUKHZ902Iny?=
X-MS-Exchange-AntiSpam-MessageData-1: PuBVQgiDSijvFA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e183efc-422f-4b66-b9d8-08df4ea04b7c
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 05:10:48.1904 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: c5LGAZgnrX89V3JSUv34Y9JRNa8tvGAdV01KYhyhxaLUi0WGNwyQph+I/dJ/RAq5UEwDpQNtj3b71eTaqIS2nw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB718185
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun Nov 29, 2026 at 11:55 AM JST, Eliot Courtney wrote:
> In order to remove `FalconDmaLoadTarget`, remove usages of it in
> `FwsecFirmwareWithBl` and `BootloaderDmemDescV2`. `FalconDmaLoadTarget`
> ends up non-orthogonal with `FalconImage`, `FalconImemSegment`,
> `FalconDmemSegment` which are added in a following change. These three
> new types take over the job of denoting where code/data uploaded to a
> falcon is stored and where it is sent to. This is part of making the
> locations of where the falcon data/code is represented separate from how
> it is sent to the falcon. `FalconDmaLoadTarget` conflates those two
> things.
>
> Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
> ---
>  drivers/gpu/nova-core/firmware/fwsec/bootloader.rs | 49 +++++++---------=
------
>  drivers/gpu/nova-core/firmware/gen_bootloader.rs   | 42 ++++++++++------=
---
>  2 files changed, 38 insertions(+), 53 deletions(-)
>
> diff --git a/drivers/gpu/nova-core/firmware/fwsec/bootloader.rs b/drivers=
/gpu/nova-core/firmware/fwsec/bootloader.rs
> index 461e5e6f7899..1efcf7a8624d 100644
> --- a/drivers/gpu/nova-core/firmware/fwsec/bootloader.rs
> +++ b/drivers/gpu/nova-core/firmware/fwsec/bootloader.rs
> @@ -19,7 +19,6 @@
>      falcon::{
>          gsp::Gsp,
>          Falcon,
> -        FalconDmaLoadable,
>          FalconFbifTarget, //
>      },
>      firmware::{
> @@ -28,6 +27,7 @@
>              BootloaderDmemDescV2,
>              GenericBootloader, //
>          },
> +        FalconUCodeDesc, //
>      },
>      gpu::Chipset,
>      num::FromSafeCast, //
> @@ -52,61 +52,44 @@ pub(crate) fn new(
>          dev: &'a Device<device::Bound>,
>          chipset: Chipset,
>      ) -> Result<Self> {
> +        let desc =3D match &firmware.desc {
> +            FalconUCodeDesc::V2(desc) =3D> desc,
> +            FalconUCodeDesc::V3(_) =3D> return Err(EINVAL),
> +        };

I'd just add a short comment to clarify:

    // Bootloader-loaded FWSEC is only used with V2.

And actually, this signals we can simplify the code even more by
matching against the header version in the TU102 HAL, and calling `new`
only when we matched against `V2` (passing the V2 descriptor to it
directly), as there seems to be a strict equivalence between "V2
descriptor" and "needs bootloader".

This would then let us remove the `needs_fwsec_bootloader` property of
the Tu102 HAL.

I'd do that as a follow-up though (i.e. not in this series), this patch
is correctly scoped and does a lot of simplifications already.
