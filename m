Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DC5A606A322
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Uddc3jwK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B69F110FE14;
	Tue, 15 Dec 2026 11:58:20 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010047.outbound.protection.outlook.com [52.101.85.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0326510FE14
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:58:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U3KPUIWOLVSfB7Ks3jwCygP8rGslcmf6j9uz1FDj3Yu10JQzJ5VO8nNXcuL/XYlsLqGvfc7ENu8NSQW7qvtU2W3TpZiazF7N1xj2sMG3YG+SkbqxlOTzFfdg4eFKzuovd5ks53+Xb1RWcdVFExqNH8hhJtyLp2sEXoLuU6TWHcKuCQQBb4QSyXuCl73+maJpoe0PvDE6+KuLEyCey53aBDsm2qWk29Ofs303ZFs+sAEW0BPlYv8SxxuNz87c9v8gNinVzhczHV9BIPo55A78gVkhVKEeEGJ1WydB+2knI8NmRY1IKLEkB87FNsPdfQedWFoGrM2/S/BB41m59tyMKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7lX9qceLUxvXDjakUe2A+WtFHxtjL2sjGZQKZQ2jhFc=;
 b=mOjucR41p03Qgejc2ShRSLlQIJYeXIkonLs60jfr6Oy7f1r3wQPL//YmcWK11yHxgpj1fjJgd8dKTzMtBpEJ9VopcSp9ljGcDGagi/h6kpvJ5j8UoAwKwS2A+wCPFXZWaOpjAFIT8WRgt97yZ/+b+hHk942BIrSEWFyvTxoTBIAQVPaqiyNduGRMnUiwV+r83R7Y2MMs1rQ5Fqqw3Roa8duMeyRjcZSck2UThf4rEw+U9wu33v8Cmf+MT18z0kFw7fCRnLYB3HgiHK4jcQe3EKSW30v46qlX9RQ/3LxUUjORqNtzLZt3n+7O05Ahrk4m0kz/qtXBlGZ4Kx0kuYf7Zg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7lX9qceLUxvXDjakUe2A+WtFHxtjL2sjGZQKZQ2jhFc=;
 b=Uddc3jwKGHRyxEfrvzt30LixHy2t2FdT+WZ4rl/JWUjp/1jw713vXhKiq/ubXA3vnXXBpE9D8wWwzmViJu+Ew1hGWqL3QoOivX/teUK+qKZFyT63M3BQAsv1Kc8gZglK7Gt4oLKPZ36BFM7EFXxtubqKxt9g8uep96Tn/9eanNEzwX3V1cUlBOk3NkD+T3DmGAoSg8xJre4442cdYUqjpLFF9zsVT6S9siNBW24V7yxfYKszBBAZ9cc6CC7oMPrR2S9ck5MxlAq+nZI4rLRnBMyl09ATFewBwaxs7o5ya0gtTxd5KllVYdSFF7djZjZceUBB7UFtbXKgJZSE9HMhkw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CY5PR12MB6204.namprd12.prod.outlook.com (2603:10b6:930:23::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 11:58:06 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 11:58:05 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 20:58:03 +0900
Message-Id: <DNLAEA4WVGBP.1JS344S1R71BX@nvidia.com>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] gpu: nova-core: resolve PCI resource index for all GPU
 BARs
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Eliot Courtney" <ecourtney@nvidia.com>
References: <20261214-b4-r000-preqs-v1-1-0083b9985784@nvidia.com>
In-Reply-To: <20261214-b4-r000-preqs-v1-1-0083b9985784@nvidia.com>
X-ClientProxiedBy: TYCP301CA0052.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:400:384::15) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CY5PR12MB6204:EE_
X-MS-Office365-Filtering-Correlation-Id: 4884d39b-5478-4522-7d1c-08df5aa2adc6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|10070799003|18002099003|22082099003|10067099003|261009223027099003|261021121427099003|261102123227099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: JuuH85EQWx8Un5Fp8aEZSm4hb2Aczk0cBkwZgGZ2W/mkGTYPHbLN+vfiW6it2GoMDKNJzDZOph/smYLsfBAKthLJ5Fkv3hSY4zf3plhi+De4Vw0vnpB2bdv8EtCKfRGhzW4HIEgNybNsVJqxSOXschJUdS04vAF0YWcOI0Cv55Gcl2JpldOY8ChHWW17U7YbKQZDxPawgzBcD0eYtMqFgOt8VGeCqRtyZFScI6E9C09maga1Q3w4UB+fbeu28zy9O+mJolCgBXHd4ErBvJkeTPZEIpEWLvBtZXmSagJUlGWTDiuOBWHmUvjk0Qo61jur5v9tR6PdDZhdMpHjg+HZmU6UZWX9rmRcG3gs/oHAZsX309WJiO5MyfU7tZar+uf0UORI+jiumkNyuND74i4142xPiADEwXBmialkXacETcyvBuZKV8SEcrBz7zaSK5zfnzk4xTkkLIxa0SqTKyzHfOq+J3A7RXjq/gLL6KKcbEQ+QECwQRGl1uFl4X+6P8L/1+Ayuru8/tCBKp7p6eBGpmre1hS8ty5W7uMWq1hla5i5SEk68m8RlawBOswf/WRz50aocTrYUjMfej98MAXv9EUMZv57OK4DLRHZIxqKPVn+Wq6grFjpLZHsJsa2+gGF5O9b8/2zZT5/Nc8yxMb3fj8EHF9V0vk6YFc3nszTD+M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(10070799003)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021121427099003)(261102123227099003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y2g0U21JN3hKamZpQUx1WlI0V29VNlZKaTVFb3hOUG5VNWEwcVZxcEpjc2VU?=
 =?utf-8?B?aFE3NUs4dUxwVVpVcFcvT0dicWxUWm1IOGthaVAwK2tERjFhNFVzdWF4VjY5?=
 =?utf-8?B?a1ByclBPM3FoWjY5NzRCQXJ4QkRzVWwxS0ZmZ0tkb2s2TGlHaVRIZzR2a3hk?=
 =?utf-8?B?ejZMYWV6V1pmYktXaTRSNFN1dmdaRVRpeGpndWo3TG4xSFUxMG1HMnVMbko5?=
 =?utf-8?B?TGxHQVR0N0hGU1VTbExEc0tVUFk0NHc0czZmdndQc0Q1S0FoMTVSUjNEZzBK?=
 =?utf-8?B?QXhJQnZCQ3BlVUltVW1HclBmdnRlSnJVUDM4Q0tTSnlXM2lYOUNTdUx1b2Js?=
 =?utf-8?B?a1MxNDVPVTJxZGM0QllNMCs4eGg5TC9XQ00rNm1DRUFpVXcxWVE4eDZpUVUx?=
 =?utf-8?B?eWZ2dFBEUWJXeUFtYTVvV29wWUt5d2ZvL1JsMzhCaVp4QTl6bWJ6Mm93M3Aw?=
 =?utf-8?B?STBKRUJIVW4yWXgvYW1QNkRudlVPYnd4dE5YZjFic3Fwc1NqaGs2VTErMFp5?=
 =?utf-8?B?RXoyenRnRmRpbzRvQWovZ1NXMmc1Y3luLy9hSDgvcGNxMFNiV3M3NzdCV0RV?=
 =?utf-8?B?MHEzekEvQ3pqTWJtdG9nRzFLY1lWalFETFNDNU96K2s0d3NtOWEzaFNkQ2Vl?=
 =?utf-8?B?eHM4dmcxajJoMUFUbXVsSlgvdGVwV0F0RU9HcGpyVldtOUtvbzBnRVNNeU9V?=
 =?utf-8?B?c2sxZ2NjcEptbktxY3lRQ1RScWZ3Nmd2RHVoQUhLRzNuVW5IN1V2R1Z3cFYr?=
 =?utf-8?B?NGgzYmRRdUx0amU0L3NWcDYyTWRUbDRYRTJtNVdUMDNhbHJqWmUyNmExRXoz?=
 =?utf-8?B?aTdiVktPUzd3TmVkS2JFVUZBaENnUU4wdmdMcjZXNGlDNFRzZlVSdXh4QjA0?=
 =?utf-8?B?MDVVY3FITlBMTEhJbjVUbTBTbmRLcGZTU29HUnA0YXdGZTh4YmR5NXk4dXFx?=
 =?utf-8?B?aDVHQzlNL0tFNHcyeXZXQnYrOHNEZ1hqMHdIbUtsWE90R0tMaEIrNXFwb0kz?=
 =?utf-8?B?eFMwWnd2VkQ3WmRZME9ybUxqcktVTmsxdnBJc3d0R2l3SldhK3ZyYVVUUE9y?=
 =?utf-8?B?NDNGc0ROSkJqVWNXU3Vnc2FkRlBtQlRtSDRnREliUDljMWF1RXVJS3AxZWxv?=
 =?utf-8?B?TTdsRTU5Q1pZWWVRZElEcDE4b0JBbXFQb1NnKzY3aUx0OVYzRk9UZlRqajNz?=
 =?utf-8?B?a0dMWnpuZnJ2ODJ1VFBMOENXWTBsQkJXNCtsL3M0U25wWTZaZ28yTVFvQ0hz?=
 =?utf-8?B?NUhDVndEUFNhUXlHLzVRYmJ1K0NIdWVpREc3VDNxcDRBZ1ZBZllZMHZ2Qko4?=
 =?utf-8?B?YnNJeWw5Mmg3REF5Q3FkcW9PNDBVUlpwU293MjAxQXJ3clplQlFHekpMalZy?=
 =?utf-8?B?ay9oR2grRDRIYlp5THVDQXlTN0ZITXBGNDB5UGZhS2puWFo2WWc3VjRYTXRh?=
 =?utf-8?B?NHYrYmhmN3kvMjZ6cVNlMXVTb2h0bjkxTFBtRHlkaTVGOTdnT1RsQ0RlTG9s?=
 =?utf-8?B?eVA2V1JsT29INGFXNzUvUmRrM1gzdWcyNjhHY290bHJJc0FMMWdLMCtSd0Np?=
 =?utf-8?B?NzdoSWpWdXZiYTh1ZTQ0U2tVOGM0aktoaC8veTYxTTBiS3Y5ZGt3TU90TjJw?=
 =?utf-8?B?M3NGTy9tb2RvZEpWTHZXWDB1VEFicWJZTGQvRkVwVnl3V3dQYytTZ3djdXRp?=
 =?utf-8?B?aHhyUFJJMWZmYjlmL0REQ2ljRDM5UDZIcmpKa3BXbCtlYmRzc2NPQnlmeVov?=
 =?utf-8?B?NC9vT3grbzhrL2FHWSttbVFnYy9TejNBTTRpT1lveVphQVh5dStiODBNYklO?=
 =?utf-8?B?WUhKNG91ZjVBMGZNWENORjI1d25tWDgxNkVVZWs2MmJZQWFaYkRRd2s1K25w?=
 =?utf-8?B?ODA3SzI3QUpmTnhsUXhBQWkrUWpZcnlKM09GZ0NWbktza09heEZxVkdiSXlh?=
 =?utf-8?B?c1FJTEV6SXpRbmpGckFwZzJXUGhBbHN2MEN6VVlnSFVhSnNvalYyRUtBcmx2?=
 =?utf-8?B?VkdGbXBOTkVKMWhXcGRHc2J3RFJ4eFJQZmVEdlh4WlEvSkJWY2VhdmpaekdW?=
 =?utf-8?B?VE5uRTd6RDViMDV0ZTBsU2luUGw1WTdsQzQwaWJ5SVNCdTU0T0hpV25pQ0Fq?=
 =?utf-8?B?TXFzdDVNQzM3VjFyNzMvMHp3WWlIcVNiZnVlZm1kVXpIMXBadkVqQ2ZEU2o3?=
 =?utf-8?B?bjkwY0xMNWx0dVoxdXdTa01rSGN6TWQybUFsNkNtT1Z2MFFLT3hZcmpOdmdP?=
 =?utf-8?B?cnZpNnFqelRHclJXdVhORGgxTVZ2V0YxdEQrY2hNeHpsZzg3TWNWdlJKRGhN?=
 =?utf-8?B?b08xOVlWOGxkYlBaeU5NeGM0WFJpQWNTR0FNYlJxdWIzeUFLakpmUXRxYWk4?=
 =?utf-8?Q?l2POYAKX+g4nlNtzReRQSIhdG4e3j3TdIT/ld+yWMNsXe?=
X-MS-Exchange-AntiSpam-MessageData-1: aFhx7QICziKikA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4884d39b-5478-4522-7d1c-08df5aa2adc6
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 11:58:05.8866 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mtF3rf8ef3C1N7S6qI5EMoOHSjHaZTJlGiRLX2gPpKhoNExGIb8zq1Q0FIzpmFWYjgnkC+0y1iJxhNGDI4vlow==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6204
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 14, 2026 at 9:09 PM JST, Eliot Courtney wrote:
<...>
> diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-=
core/gsp/fw/commands.rs
> index 7938ad45e39f..af1a03a893ab 100644
> --- a/drivers/gpu/nova-core/gsp/fw/commands.rs
> +++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
> @@ -17,6 +17,7 @@
>  };
> =20
>  use crate::{
> +    driver::GpuBar,
>      gpu::Chipset,
>      gsp::{
>          commands::GspStaticInfo,
> @@ -88,9 +89,9 @@ pub(crate) fn init<'a>(
>              .pci_config_mirror_range()
>              .map_or((0, 0), |range| (range.start, range.end - range.star=
t));
>          let init_inner =3D try_init!(InnerGspSystemInfo {
> -            gpuPhysAddr: dev.resource_start(0)?,
> -            gpuPhysFbAddr: dev.resource_start(1)?,
> -            gpuPhysInstAddr: dev.resource_start(3)?,
> +            gpuPhysAddr: dev.resource_start(GpuBar::Bar0.resource_index(=
dev)?)?,
> +            gpuPhysFbAddr: dev.resource_start(GpuBar::Bar1.resource_inde=
x(dev)?)?,
> +            gpuPhysInstAddr: dev.resource_start(GpuBar::Bar2.resource_in=
dex(dev)?)?,

In the end we are still calling `resource_start` with an index; as
discussed on the other thread can this be implemented as an iterator?

I think we can also consider having it at the PCI device layer, if
that's possible at all.
