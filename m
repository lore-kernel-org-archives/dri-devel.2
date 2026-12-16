Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 466B2606A33C
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 06:41:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cm/i/2Hx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F0B810E45E;
	Wed, 16 Dec 2026 06:41:39 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010005.outbound.protection.outlook.com [52.101.201.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D155810E45E
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 06:41:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uGALgWBMMrPNyHEvNZ8BNaZbHlwS9g4iGhU9wf4jT0jXJOOfIrqBe35BI/RuYAe5XM618YxvnifJPc0fFsHWG7cz1ZTkGqcimiTdff3UapWdqE6ghT/dMNCxDjsvC6UQZyhwFkvyCF7qn8lV6i2Uw+mFIXwM7qcwzX8GvGJ28/preUNdVGFw8IqPywLsFYGqsvB3LkRIiUXkvos6OAayDvN8T1/Lkmz9O0hz+VlCRAHoEqQ+oCrahm4Hl5zr690irIkOUo7qBTXr3TLfkqljMmVDaCLrlSOfnAjC1okIO3jcnzVWY0ysSSRM0KbW4RGiMpj0wSCFJcuMgUKllAT2DA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aB8cqEfu+ECmnG2h3oU8lnEBDm+9gXasMsugQRJIx0M=;
 b=r1y7K3L0Dq3ZX36cxUfetyefvsbMnD+/4HPsB++oWwgsPgSpMjafcCKtXPCzFDofTPDSrzYRoPfPasTT9Zcfn8ENd1xmifAUTwAhz1zsMXdPhR43VxWg/4c0AANp1RQuwmEnIM07RJ7oWn903A3YLo/SqgiEZibIaAwMP+esTQuZDfdRS4GENQBa2iMH4o74i/QnHwydufxiBuUySJIQT+qeyOhbFxU7EPB+vZZR76xPy7I+AoZ7FAVdX3X3LcaLssQZXBbt/Z0r3Y25O3xPr5vhWdGjh2u13JNp8nrHT8xgi/1ffpmxJYS5MoDB02fkcgcnVEJUIkFz+aeTy7J6tw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aB8cqEfu+ECmnG2h3oU8lnEBDm+9gXasMsugQRJIx0M=;
 b=cm/i/2HxaeGJc/H2COEBU2uYGKpwKGyemH6ezuZIb0pODFSMaHAzDF5JIOVM2KuXpsgOTIdjV2A/aI/Rt66DNPW7ceojfh5z9MYBbinWD2Y0wi1DYYwnUhCWmyFxZhfGKOJTY3YwS/U79XalRzTip6A4DJPWa5/9cYk8wfM0zmbo7kp3UVU8JuRLvitVHJtfOfvDi/THl1W/M3+en4rLvac7E6rrgV5E3LAghnEzLtIBV1HGdf+fudKytPX+Z0x+xr0qwaFAfXl//SJD6Sy80eIi5p8L3G4MVLFQwVQtwNp9oElCnroCqSNO7qXo3xtJn+a3YWJvh9T2T1d5GesMcg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA1PR12MB5614.namprd12.prod.outlook.com (2603:10b6:806:228::7)
 by DM4PR12MB6351.namprd12.prod.outlook.com (2603:10b6:8:a2::6) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.13; Wed, 16 Dec 2026 06:41:27 +0000
Received: from SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6]) by SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6%6]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 06:41:27 +0000
Message-ID: <8b6188e3-851d-4a9f-8020-7ff90e30d353@nvidia.com>
Date: Tue, 15 Dec 2026 22:41:25 -0800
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
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0159.namprd03.prod.outlook.com
 (2603:10b6:a03:338::14) To SA1PR12MB5614.namprd12.prod.outlook.com
 (2603:10b6:806:228::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB5614:EE_|DM4PR12MB6351:EE_
X-MS-Office365-Filtering-Correlation-Id: 95b0e92f-6c55-4c85-aeba-08df5b3f9c42
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|376014|1800799024|23010399003|366016|7416014|5023799004|11063799006|921020|18002099003|22082099003|56012099006|6133799003|10067099003|261022075727099003|261021123027099003|261021121427099003|261022115727099003|261009223027099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: c/Y6G+/cA+E36ze3k+9IMkJv4bqV0elE7yOw/9mVkCal0u3yBMUQNZOjKyAEdlr2PvON7iTQKLfUMLsqEw3NNzecP6nwg4AouBmn5oc1iASuDrjXQnTkn3ZGQYr4FibuMX0LsLDOjsKMR2du8eFlNeO2uTgPmkURM8AW/9xOED6sb6yGae4LdNBqV3edTiKzSDSAVchL21mWH+5Th+E5r9vMuoQ7piDTFBLmUUfVgV+2D9GX50RLp2jKJ6slRdW8Un4/oTLpiNpbIW/7AamTpUGMIZ9nSndUsEAR+9LtLvAyoMopCVpKBQ1SvjqwkoQaPMDLI/3GkTkhHQsKNidH7iluug8Pl8+O6MCDz6JQhTECQzFazBbMKqUDxA+YFVM6X3rooNM86slwZUNifd+WElPZCSGhjhQWrXW+YGZXICy17R29sNYyEIOC5/BYkOtziCuHzpM3NRY2kFWJXAvxGnCVh6BaXIfbfRvUnXPb/IpKYR+Jj4OawYN1oUHAyu6BYNZemdxFYY5ARxyTWkWwU76cV6tEHjfYTBZBXXNBAFG6zOy36pzNpbWPJIdQXrKiLebw2pgsjZUb/4xqhPG9AR1D9GxwkRm03Uz0ZrpgQDpIK2Qgrl1Y9gIgbG4Oxzq4wLDJvTXJ8UJ+GTuEy65K5kI1tcZ21KRXQ5nnJH1/elHloUbK6HOxAP1Qfzb/2xHDFZHa7k1LDMVttpDfj0ZRGg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA1PR12MB5614.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(376014)(1800799024)(23010399003)(366016)(7416014)(5023799004)(11063799006)(921020)(18002099003)(22082099003)(56012099006)(6133799003)(10067099003)(261022075727099003)(261021123027099003)(261021121427099003)(261022115727099003)(261009223027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cTVWTHJkRHpwby9HTEN2bEdaMFErTGxQSy8vd1ZCTzA1QUFRcXN0T2trOVZF?=
 =?utf-8?B?c2U1VWY1UGVMV1NLYjVBbkNkbU12QlRyRUVwNFdsRGJicjlXakg2OVVsczk0?=
 =?utf-8?B?NlprVDg1NkY3eGdjS2ZtdlpFZ0tSb0RyMUs1V1F5Y2dscWh1c3B2NktrZ0t4?=
 =?utf-8?B?Q2lUVTNNMUM2aGh3SDhwNEtFLzJDVFo5T3NZdURNMmtoQUF3L1V6Y0RvUEt6?=
 =?utf-8?B?YjdRVk0vU2JjSkp4Q2d5V1IvaUJ2TnV5TVZINjFYc25jUHlDcGhDSU5BZTBO?=
 =?utf-8?B?U0lrSTd5K2xNYVlOVEhLZkpzVGtzOE52QzJEVzd0UnlreWd1UjN1cHRWRXlO?=
 =?utf-8?B?WEZOQ2JMSkEwaVVtaTBYSjRXdWNpaUhmenlGS0pGa2RndUp4eHJMenJ3bmo0?=
 =?utf-8?B?OW14NzBzdjRpeXdvaG8xWjRkcHZzelkrNnkzSklzSEhIMzRpNkxhQ043R0o3?=
 =?utf-8?B?TGRwM2lESW9QVngvcmpGaktaYnk5WVdObFJQc0t4eDlXMVlYSUk1Uzk3enJY?=
 =?utf-8?B?bWZJS25CKzgwNDRzTi96WHB2NEdVN1FTM0UwdTcyeThOdXMyS2lJdkE5ZzQ0?=
 =?utf-8?B?N0Z6QTlRNVU2VkVTdTdFMmFHRXNXRC9Xb0JwUnBxRkltdEl2NFpXeFlZaldO?=
 =?utf-8?B?ZEY5UTgvYjBVYUJ4SFdSekcxV2lETTFUYW5JL3VmdEJBSHAvUTZWOWs2dDJt?=
 =?utf-8?B?OVZ4VjNVdTFSaThnck9nTThvNjk5Z3lVN29BcDNIbUJlMC91MzA1cklDY1lh?=
 =?utf-8?B?bm1mK1liSWttQjJwb0JkYWR0MzJuNDhXWkJwZXFEVFNnV084QlcwOEF0WjJF?=
 =?utf-8?B?MTMzRjRNNW5oSWYzVmJPQnNCYkVpbEh1cXFyUi92OVg5bFJOdVlQTDY3OTlE?=
 =?utf-8?B?SFFBeUYxRGllMHdKaWZ4bEZEYTVJaEZ0R1dhTGtKQnpBc0JxSEhsd2t3cGI2?=
 =?utf-8?B?V0xURU52bkhaaWJvNmFZNGJpbmFJTm5NRWNrUUF4UkFNeE9rZklndjVGQUxC?=
 =?utf-8?B?V3ZPaStIeFRyZ1A3b0JNOWw2dHlvM3NaZlZheG41cSszNTMyWDdic0wxc2ds?=
 =?utf-8?B?NTgwNGx4N0NZRVROR3J6OGVsZk9sa3RTMVlOVXFOZUhRRi9kcW1xd2xyYTJW?=
 =?utf-8?B?OCtsVFgvN1JHTzNpUFc2SFFTUkMrS0lxTmpxa2VPRXU0aFh4dE8zRDhaVERq?=
 =?utf-8?B?bUVwZko5SGVuTDdXSmtiR3kyOTVvNjVEcjY1VHIzVHkrZVhLekRvNnV2cE5s?=
 =?utf-8?B?M3Z2TDg1QTBCMWwrako3bDNzNGJXQmNZZ0pReTd0dmNrSjliWWVFSm1kTTRK?=
 =?utf-8?B?ZXVKaWFIWlpXaStoS0NBWFJMTlYyRUZBNGd5eS9UV24zRGFHZ2dYbFlZSG5H?=
 =?utf-8?B?b3NVRkw2R1hqb01XSjVIYUtXc0dWRy8vV29YMDlzZnJCbFUyb254R2s3WmhI?=
 =?utf-8?B?Q1R3a0ZXS29jdllwSnpwRktWcFk1M3B0L2VDdEwrb1pwVEJ5MytoQzZCb0FM?=
 =?utf-8?B?VCtXUkNxbWk1bXFFVCttU2EwT1paQ1Y3OXBBeFVLLzgzZXFia3R1Nk5ha1BF?=
 =?utf-8?B?Rko5MFRxWnZYRThOTGtoRGRDWnVyRy9PR1IvTnZrR2VQcGRkb0padkR4czY4?=
 =?utf-8?B?Mm1Xcnk1cnE3aVUyb2JyWHp0ZXg1VnBhYjBJbEJDYk1PRXRLZkd3T0F2aGlv?=
 =?utf-8?B?VzU2dXllTWZUcFFQQzIyNUNQMVpEa2lHeGc1VjZ4SElIR2pkeVlWb0VGN1lC?=
 =?utf-8?B?ZkNYK3Q2SUFSZG5mc2U2Njk2Nmc1ZlY5ZlZUV2JEUDBMQSs4VFBkdUVjM3RT?=
 =?utf-8?B?SVE5U2J0YzNFWUdneHpGUS9Gek4rek9lYXdvUW1EVnhucS9nbmZINFVSRTcw?=
 =?utf-8?B?Q1RBazVaYzJEOXVUZnJHMTBlUGdlY0FpNHVtRHhKbnZnQkVJdGpyR0V2T0RF?=
 =?utf-8?B?OHRzUnRacTRXaEtVSjdNZWxQRVVFVktBOFFVTjN1eTZzKy9aMWhUamJaS3k1?=
 =?utf-8?B?MFB5dkJZc2I5dWQzYnpDbTVZVlBMMjl4SmpleWMwaExwZWtudVpUNkZoSjhn?=
 =?utf-8?B?eUQ0U2MwSTBieG1FTWxNRXk4WDkwUitlRGEwYmVkeXY5NHhNNnl1bFZvN3Zx?=
 =?utf-8?B?MmFaMHB2a0pYQXNxTjlBdnJDVTc3TnVYSWpwZlZtQk8rMS9uaTNjMDd2R1Bo?=
 =?utf-8?B?V1lMUjhHLzhSNDBSSkR3MklVOGYvQVVDcytCM0VXME9qZ2RaYjdyd0ozSGtH?=
 =?utf-8?B?d2dlbmFYaHZZdFF5cFpGWXVoNGZWY0xMa3ZUUldoVXhoWHNTTE45UUZWOE5m?=
 =?utf-8?B?SFk2ejk4UEttRWZTdHdZRTRKQmFYWDNlakVLc3U3c2VidFMyWTVUMXkvN1Ix?=
 =?utf-8?Q?l2etOXdGAavNZ+RI=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 95b0e92f-6c55-4c85-aeba-08df5b3f9c42
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB5614.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 06:41:27.3875 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rmhkQgbMv7uQjvEzRCBPJDvEDs9DC0zldXHGKvdAl+CAYmX2pDnO2qoq1LuiuRgkXLZx/mxEqma57LvXD9vDlA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6351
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Those two sentences should be removed from the commit message. The
latest guidelines say to put LLM usage notes either in a cover letter,
or after the "---" line. And testing notes have always had that same
placement.

Acked-by: John Hubbard <jhubbard@nvidia.com>

thanks,
-- 
John Hubbard

> 
> Suggested-by: Miguel Ojeda <ojeda@kernel.org>
> Link: https://github.com/Rust-for-Linux/linux/issues/1241
> Signed-off-by: Adam Elkerkouri <adamelkerkouri@protonmail.com>
> ---
>   drivers/gpu/nova-core/firmware/fwsec.rs | 52 ++++++++++-----------------------
>   1 file changed, 16 insertions(+), 36 deletions(-)
> 
> diff --git a/drivers/gpu/nova-core/firmware/fwsec.rs b/drivers/gpu/nova-core/firmware/fwsec.rs
> index db6aa0a70370..3c541aa2e427 100644
> --- a/drivers/gpu/nova-core/firmware/fwsec.rs
> +++ b/drivers/gpu/nova-core/firmware/fwsec.rs
> @@ -21,10 +21,11 @@
>       },
>       num::casts::FromSafeCast,
>       prelude::*,
> -    transmute::{
> -        AsBytes,
> -        FromBytes, //
> -    },
> +};
> +
> +use zerocopy_derive::{
> +    Immutable,
> +    KnownLayout, //
>   };
>   
>   use crate::{
> @@ -51,26 +52,22 @@
>   const NVFW_FALCON_APPIF_ID_DMEMMAPPER: u32 = 0x4;
>   
>   #[repr(C)]
> -#[derive(Debug)]
> +#[derive(Debug, FromBytes, KnownLayout, Immutable)]
>   struct FalconAppifHdrV1 {
>       version: u8,
>       header_size: u8,
>       entry_size: u8,
>       entry_count: u8,
>   }
> -// SAFETY: Any byte sequence is valid for this struct.
> -unsafe impl FromBytes for FalconAppifHdrV1 {}
>   
>   #[repr(C, packed)]
> -#[derive(Debug)]
> +#[derive(Debug, FromBytes, KnownLayout, Immutable)]
>   struct FalconAppifV1 {
>       id: u32,
>       dmem_base: u32,
>   }
> -// SAFETY: Any byte sequence is valid for this struct.
> -unsafe impl FromBytes for FalconAppifV1 {}
>   
> -#[derive(Debug)]
> +#[derive(Debug, FromBytes, IntoBytes, KnownLayout)]
>   #[repr(C, packed)]
>   struct FalconAppifDmemmapperV3 {
>       signature: u32,
> @@ -91,12 +88,8 @@ struct FalconAppifDmemmapperV3 {
>       ucode_cmd_mask1: u32,
>       multi_tgt_tbl: u32,
>   }
> -// SAFETY: Any byte sequence is valid for this struct.
> -unsafe impl FromBytes for FalconAppifDmemmapperV3 {}
> -// SAFETY: This struct doesn't contain uninitialized bytes and doesn't have interior mutability.
> -unsafe impl AsBytes for FalconAppifDmemmapperV3 {}
>   
> -#[derive(Debug)]
> +#[derive(Debug, FromBytes, IntoBytes, KnownLayout)]
>   #[repr(C, packed)]
>   struct ReadVbios {
>       ver: u32,
> @@ -105,12 +98,8 @@ struct ReadVbios {
>       size: u32,
>       flags: u32,
>   }
> -// SAFETY: Any byte sequence is valid for this struct.
> -unsafe impl FromBytes for ReadVbios {}
> -// SAFETY: This struct doesn't contain uninitialized bytes and doesn't have interior mutability.
> -unsafe impl AsBytes for ReadVbios {}
>   
> -#[derive(Debug)]
> +#[derive(Debug, FromBytes, IntoBytes, KnownLayout)]
>   #[repr(C, packed)]
>   struct FrtsRegion {
>       ver: u32,
> @@ -119,22 +108,15 @@ struct FrtsRegion {
>       size: u32,
>       ftype: u32,
>   }
> -// SAFETY: Any byte sequence is valid for this struct.
> -unsafe impl FromBytes for FrtsRegion {}
> -// SAFETY: This struct doesn't contain uninitialized bytes and doesn't have interior mutability.
> -unsafe impl AsBytes for FrtsRegion {}
>   
>   const NVFW_FRTS_CMD_REGION_TYPE_FB: u32 = 2;
>   
> +#[derive(FromBytes, IntoBytes, KnownLayout)]
>   #[repr(C, packed)]
>   struct FrtsCmd {
>       read_vbios: ReadVbios,
>       frts_region: FrtsRegion,
>   }
> -// SAFETY: Any byte sequence is valid for this struct.
> -unsafe impl FromBytes for FrtsCmd {}
> -// SAFETY: This struct doesn't contain uninitialized bytes and doesn't have interior mutability.
> -unsafe impl AsBytes for FrtsCmd {}
>   
>   const NVFW_FALCON_APPIF_DMEMMAPPER_CMD_FRTS: u32 = 0x15;
>   const NVFW_FALCON_APPIF_DMEMMAPPER_CMD_SB: u32 = 0x19;
> @@ -153,11 +135,9 @@ pub(crate) enum FwsecCommand {
>   
>   /// A single signature that can be patched into a FWSEC image.
>   #[repr(transparent)]
> +#[derive(FromBytes)]
>   pub(crate) struct Bcrt30Rsa3kSignature([u8; BCRT30_RSA3K_SIG_SIZE]);
>   
> -/// SAFETY: A signature is just an array of bytes.
> -unsafe impl FromBytes for Bcrt30Rsa3kSignature {}
> -
>   impl From<[u8; BCRT30_RSA3K_SIG_SIZE]> for Bcrt30Rsa3kSignature {
>       fn from(sig: [u8; BCRT30_RSA3K_SIG_SIZE]) -> Self {
>           Self(sig)
> @@ -238,7 +218,7 @@ fn new_fwsec(bios: &Vbios, cmd: FwsecCommand) -> Result<Self> {
>   
>           let hdr = ucode
>               .get(hdr_offset..)
> -            .and_then(FalconAppifHdrV1::from_bytes_prefix)
> +            .and_then(|b| FalconAppifHdrV1::ref_from_prefix(b).ok())
>               .ok_or(EINVAL)?
>               .0;
>   
> @@ -256,7 +236,7 @@ fn new_fwsec(bios: &Vbios, cmd: FwsecCommand) -> Result<Self> {
>   
>               let app = ucode
>                   .get(entry_offset..)
> -                .and_then(FalconAppifV1::from_bytes_prefix)
> +                .and_then(|b| FalconAppifV1::ref_from_prefix(b).ok())
>                   .ok_or(EINVAL)?
>                   .0;
>   
> @@ -273,7 +253,7 @@ fn new_fwsec(bios: &Vbios, cmd: FwsecCommand) -> Result<Self> {
>   
>               let dmem_mapper = ucode
>                   .get_mut(dmem_mapper_offset..)
> -                .and_then(FalconAppifDmemmapperV3::from_bytes_mut_prefix)
> +                .and_then(|b| FalconAppifDmemmapperV3::mut_from_prefix(b).ok())
>                   .ok_or(EINVAL)?
>                   .0;
>   
> @@ -291,7 +271,7 @@ fn new_fwsec(bios: &Vbios, cmd: FwsecCommand) -> Result<Self> {
>   
>               let frts_cmd = ucode
>                   .get_mut(frts_cmd_offset..)
> -                .and_then(FrtsCmd::from_bytes_mut_prefix)
> +                .and_then(|b| FrtsCmd::mut_from_prefix(b).ok())
>                   .ok_or(EINVAL)?
>                   .0;
>   
> 
> ---
> base-commit: dafa9218c3bfdef1d86111e4d2c298cb37a1aea3
> change-id: 20261213-nova-fwsec-zerocopy-fb1579cc238c
> 
> Best regards,
> --
> Adam Elkerkouri <adamelkerkouri@protonmail.com>


