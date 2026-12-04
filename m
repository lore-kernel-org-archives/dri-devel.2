Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 863CA606A69A
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 04:38:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MBzyQZ1d
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F0DD610E357;
	Fri,  4 Dec 2026 04:38:17 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010045.outbound.protection.outlook.com [52.101.56.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D48910E357;
 Fri,  4 Dec 2026 04:38:11 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pzD9/aZ96qWVU4ICxVpzA8WElNgogTcSX0D4NUq2f8qHaKrWmVhHXPNE2wKtv664njObBQSZktRHx8iL4IPW4yFKC18iZTNaIbI9TBhxhIbOxH80k1Urskuo/4Fivhf74jbSWuGzACFE+HR9ZsyV6rU58DokW+792trcdjmF8KqATcgccvl/LlRs00R9njt6FnhBi4IQNdPiS7NfquMgGqzihtLvrkNqV2N+RfOcI321eVy3XSByhoYtVnlNOmrr27xbPuk1uPF0ImzI72UtWtHX90sUcVLA1UA8Mt7Lt2DQ/U1443OuhAnf+OizpdtUx6aO9QYLenlaLNVOiUC2kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Wm0bb1F9SXa49LYmXTPwY0bX8e0OS7G8c+EN8sCSCRM=;
 b=R9z07pPwmNsf0VxyYxE9VhRBwqUNupvs4LBoJzbkBFYMEuQzmTVWPCM4OZw8E4XdtQVJexkXFQd7huZ5IRUHeNFQm54m9zVZw8Di2r0Q2Xr6K8SLse+Sr1iicVwKVi1w30c4BoVA4kYjzdbmuVPscPuesmTrwiZOImx84a8D7pMg2TIpbCZO1ALiHwEJyyYQqIrRVxxFEs/Ncd/nHOl9puvfkGCS3Y8gZ3gI4hmTskegnl8BrzSeEq/mOKa2Wic+R+dD4gzfjnldWGE/RAVa+MRBImce5OOQAAIB+Q0sZgEg4opttuUvm4X18ugGt8ZRaZP20tg3IhdMXnw94D2DTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Wm0bb1F9SXa49LYmXTPwY0bX8e0OS7G8c+EN8sCSCRM=;
 b=MBzyQZ1dTJs3x27LcGmRCKi6qlecUR0K1orYgLBIGU8er1CNn7kfEsgtAdrgQHUMLMxdqeYji213Y47tMQQZcQXQiUMlvVffUwDFdHbhXJhDn8qYAimEZO9X1EC4GzU934GNCS3CVllXOfFeazzowBlabqBLz8etEsR7LoJSyGTJ/Gssma71ebfi8cAf9fyKtdbMupkVK8BzsY2p2OvoD2uog5yZaKPm3qltAo3M4z3zKEioXVcqQUYtUgMUOw/H7LPMCuHo0k3y2x2xjeM2zHz/vVww8NdgT+Y/2k2IM5G/Wi3rYagzaNI2p99ZauKYC93pK6yaVYf03EfIvvG+VQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 FT1PR12MB917062.namprd12.prod.outlook.com (2603:10b6:170:2b::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 04:38:06 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:38:06 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 13:38:02 +0900
Message-Id: <DNBO5E0MTATJ.1M6FU4SNDYKH5@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Miguel Ojeda"
 <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo"
 <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein"
 <tamird@kernel.org>, =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime Ripard"
 <mripard@kernel.org>, "Thomas Zimmermann" <tzimmermann@suse.de>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>, "Alok Kumar"
 <alkumar@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <rust-for-linux@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH 08/15] gpu: nova-core: fb: increase Blackwell reserved
 memory sizes for r000
From: "Eliot Courtney" <ecourtney@nvidia.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com>
 <20261203-b4-r000-switch-v1-8-b1463ec6dae2@nvidia.com>
In-Reply-To: <20261203-b4-r000-switch-v1-8-b1463ec6dae2@nvidia.com>
X-ClientProxiedBy: TYCPR01CA0159.jpnprd01.prod.outlook.com
 (2603:1096:400:2b1::15) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|FT1PR12MB917062:EE_
X-MS-Office365-Filtering-Correlation-Id: 49306e71-f335-4699-557d-08df51c06392
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|7416014|376014|10070799003|22082099003|18002099003|921020|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: 09Pb1tEoX7uTZ3lyTxFLS28F2uXbFd12S5zpiKYYD04G2NH8ez8cdlBR8Wt9ELr/wrNVjPyQZieltikUNbjH8q/7pon9EMRqGcku0vGCWP4WoHUfVIZKND5GWlvC2NKx7UpxXMH50KZFgdBT+F9RKxg5BzEz3e7mODkokD+Zu2iJlr0ixq0nWo5C5cfoptP3M4yRfbeR0tmrx6EC/H1anvJWj/3AMl5xtL0uk/nxZIEdxanx9ecpoQ2mCv6WpwLHEPrquJifYDPeD4MdEzAbp816NNBc/aXDLavLJJpJy2KXN28G6Yu9t6aVhBNPe146K+43YgbARyeeENfKa41/fmGF9jmp2kuGuQxI6LnAQXve8tlKn9ALF22I9nIkfc0COtDt1SYn8/MCyXxaNFbNcdngYxoE9dEJws+v8NeOXrYARg5+rKO+11lnSJXqMspvBAQWu/4dcIAIVWvmKEZupf7oi5DSfp29vHoQgxAIiggzklxHW/s8nGv3dypMDr7eTc5a58j+1P0GBfTJx1FTvNBserh44XC+hLZwbkixPZ0kjIYJzQJLWRvPLNkj7KebHn3ZmmxjjAFI6LnLh+DelU98Y1EPGwIo0nQ+a25E0lIT6giDccM66hguRWbfysuo+6rSF3S3N49XuDo69/I18wYRohrTw6Z7ZWg+Jr+XAnN/XmyOfAOSYgjIwKPNlMtTuQYiLYK5KrakyuNEk0RB+w==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(10070799003)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OS94bE53ZlpTWlhrSGVFZk1hR21UNGg1ajFrWWFSK1JkTkxSR0NIQ1ltQzZC?=
 =?utf-8?B?TVZOSEltQkEzTXAzVGFtMTRLd1ovNGVaejhYT3YwUGZ4ZFFkNWJUVzBWMDEz?=
 =?utf-8?B?ei9VblN4M2ZFdG1mb1pMalBvSDZobVVPTzEraUhIQ2VNZjRrQ2dvK05rRGtJ?=
 =?utf-8?B?elVnS0V1KzRrdmc1ckZhUkJsalZ4aDBINDVRTkxoL2VYRnV0cmFKdElWQmtL?=
 =?utf-8?B?R29rQzVZZE5MWTBZTzAzRjAyRVpDenNNaDM5WWNpQ1VHYXNxNDFFMjVCOW52?=
 =?utf-8?B?Qm5PbWltbkIrTEhZT3JGK2pHdUwrWmswYW54RUhacnF1UFI3dWw5M2VJTlIx?=
 =?utf-8?B?am93blg2b2Q4WE9xMHlpMWRPcm9yWitQaFdXYi9LOFRuanNCbktKY2dud3Zr?=
 =?utf-8?B?M2NMZHNpeU5aQis0K3YxbjU0Zk1IM0YwQm9xak1uekwwSGhudDBETk9MQk9y?=
 =?utf-8?B?MU9yMkxZZmxrZllTdG5KTHRlZG5vdnNucmpmSHRVUUVuK2p3QUJmbEIreFhn?=
 =?utf-8?B?MjZmTEN1WUViRzFsZEhaWXpHempPOWJxM09COG95Z2E5aEV4NG9xNDZtR0tS?=
 =?utf-8?B?WDNYYzJxc29yNGRUTDkrQy9XUXZkNUR4eERJWWo5bTZKN0R1eHAxTHFQcUFJ?=
 =?utf-8?B?UlBXNW4ydHpmcXhPVEFjbTYxLy9namhDQlBQUTFoU0ZBR2t4U3JCMUxaakNj?=
 =?utf-8?B?U05VZ1ozYVVDQUxiQ3grdHY5dHRkbkRzSTdQRUtuV3hnTlpBdjcyTEZoZDYz?=
 =?utf-8?B?czZ2TnR4dENkMWVQbDIvbmNWeEZsYTY3RUFSQkFmNTlickJwUm1oUmFicEJz?=
 =?utf-8?B?d3lIZS9pWlgwTUdtM2pwRTRNdzZ5L1NMaEgyNHhyY2Q0OHdlOVAwT0ZQOERG?=
 =?utf-8?B?RWM0alI2RTZpMDRuT3Y4VnNaZUFVSFdoL240bmhpeEozNk5xWGhhVXF0NHhM?=
 =?utf-8?B?KzI0T3JXWUdMNjFBQ09FTHJBaVlYTG85eC82anpNcWhvMXByU0hkL001UXh6?=
 =?utf-8?B?a0ZDanhDa09GM0pua2pKTThVZEdCdGNVZjk1OUtNYVNVdk5MZ2FodTJSOUVl?=
 =?utf-8?B?SmtqVitXU28vMlorRTY4NDE0VnJsd3UxUUx1YXQwSGlPbWlGUGdFMFBJdEVm?=
 =?utf-8?B?NUFNb05XSVpwRjFvQUNnSWE3eUs1elIrbGEzQTNkRVZac3VRblljemxucFJt?=
 =?utf-8?B?WGp3cWlYdHg2eFlzeUw5NCtwajkwd01YUnJyd0VHaVJyUzNjZitJdHJUM2hW?=
 =?utf-8?B?YW9TZFd2NWxvZ2R1U3ZNNU8zY3RaeGcyNzBMWUlaM1hEYnBRTVlaVGV6dG50?=
 =?utf-8?B?dHF3b3FlQm1nL1dkTkhhejRIM0ZnY1MyS0RYRVI0MGllcWU2VmNlMVl6dDdC?=
 =?utf-8?B?YWRHdklrU1E4TXJZTG9xQXoydGZHT1pCUk5BcUZuRTBYVmtleU11TE9qcVBx?=
 =?utf-8?B?Y1VmTWdhYVc4cUJrUkFpcUprR2NXZHZxSDl0L0RLT0JzdklWTU1jZUR0NlQw?=
 =?utf-8?B?N2Y4YitEcHltcW5CL3BNUm9RcnM4YnM5dnEvb1dpWk40VFpaY2c4VjB5V0F1?=
 =?utf-8?B?a2lLc3dDSTJJVWxDZllFYVQ1NmFxNzhSL09MbXNHOHZlTWJMdXJkK2FxYjY0?=
 =?utf-8?B?bndSZGRTSVA1MUNkVFlURi9VcGRQaDI0enMyWC9idGhuYTRkL2F0bHJScThW?=
 =?utf-8?B?R2tESkFhQWFEcEtjYjZaL0U2SXkwd3RlRE5uUmJSZit0YzVtbS90SzR0eEg4?=
 =?utf-8?B?alNueUFYc01zRUFOOHIva0xQWUxqUDh3MmhRbUE1eThlWXBBUForMlBBaG5z?=
 =?utf-8?B?TDR3OFVLTkVsZjdvOFlvWU53RXdYSTRoTFU3M2ZXOE4vN2c1Z3NQdk0yQkVl?=
 =?utf-8?B?NlF5aEFtbEtoQWhyZlY5aUx3RnNTMHd1UHBJbmhkT0FnaktwSHQzNVhZVTNh?=
 =?utf-8?B?ckgxUWo5bmhodzhQczZxbFczVFdwNzRxWXVDMHErRE8rS2RWbitWM1ZVVG9Z?=
 =?utf-8?B?MnU5QVlKcjFmenlWalBaZXNJdHhGS3d4akhWeG1ORytGWmFxb3MrYkdQQS92?=
 =?utf-8?B?anBkOWY0RFVCK3lkL3dVV2FjVkVTWG9RYXNoNzNsZ2hPQ0R3VkUvRHFmbWY2?=
 =?utf-8?B?d3g4WmdGeWY0VWNRYkdOZ3hzb1YrWlo2VjBnUEZQQXpIbTVTOHpaSDZ0ZzdT?=
 =?utf-8?B?eUlKNElYYUpvYjdLMXloUjlFZkZjNzQ3UWY4Mk1OOHUrdi9uamhwNCtjOGpN?=
 =?utf-8?B?VmVHL2l5TDJMK0FYdmFvc0xpT1I5eUplUFA5OFlhWkc2dE14SitzRVZoR0pT?=
 =?utf-8?B?ZVFIMGJwZVRYTHBZQnFaWk1aMVpzS2U2MnhDVDZnTmRPZ0FESjIzd3RKeWNJ?=
 =?utf-8?Q?L/ObMd1bikgOzFwnHgqHzILggXzSUKrhrsXmSl4xOwTLk?=
X-MS-Exchange-AntiSpam-MessageData-1: +gLvCUxLBGbAuA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 49306e71-f335-4699-557d-08df51c06392
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:38:06.1525 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lUUU6jpoJPq4TcbVT043sxEyxQAa2UGXBSEqxc6qvkb7c1NevoRF90i+TQQhX/JNGXFovTOC8Q8Aru2arF8zgg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR12MB917062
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 3, 2026 at 9:09 PM JST, Alexandre Courbot wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> The r000 GSP firmware requires larger framebuffer reservations on
> Blackwell than r570:
>
> * On GB10x and GB20x, the PMU backing store grows from 8 MiB to
>   0x950000 bytes and the PMU surfaces grow by 256 KiB.
> * On GB20x, the non-WPR heap grows from 2 MiB + 128 KiB to 3 MiB.
>
> Reserve the larger regions ahead of the r000 switch, as the r570
> firmware also accepts larger carveouts.
>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---
>  drivers/gpu/nova-core/fb/hal/gb100.rs | 23 +++++++++++++++++++++--
>  drivers/gpu/nova-core/fb/hal/gb202.rs |  4 ++--
>  2 files changed, 23 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/gpu/nova-core/fb/hal/gb100.rs b/drivers/gpu/nova-cor=
e/fb/hal/gb100.rs
> index 37b2ae762df4..34e9f08581fc 100644
> --- a/drivers/gpu/nova-core/fb/hal/gb100.rs
> +++ b/drivers/gpu/nova-core/fb/hal/gb100.rs
> @@ -78,9 +78,28 @@ fn write_sysmem_flush_page_gb100(hshub0: Mmio<'_, regs=
::Hshub0Registers>, addr:
>      hshub0.write_reg(regs::NV_PFB_HSHUB_EG_PCIE_FLUSH_SYSMEM_ADDR_LO::ze=
roed().with_adr(addr_lo));
>  }
> =20
> -// This PMU reservation size is r570-specific.
> +/// Size of the PMU backing store (9 MiB + 320 KiB).
> +const PMU_BACKING_STORE_SIZE: usize =3D (SZ_1M * 9) + SZ_64K * 5;
> +
> +/// Size of the PMU surfaces.
> +const PMU_SURFACES_SIZE: usize =3D SZ_16M + SZ_256K;
> +
> +/// Miscellaneous PMU memory.
> +const PMU_MISC_SIZE: usize =3D SZ_4K;
> +
> +/// Alignment of the PMU reserved region.
> +const PMU_RESERVED_MEMORY_ALIGNMENT: Alignment =3D Alignment::SZ_128K;
> +
> +/// PMU region above FRTS: the backing store, the surfaces and the misce=
llaneous memory, aligned to
> +/// [`PMU_RESERVED_MEMORY_ALIGNMENT`].
> +const PMU_RESERVED_SIZE: usize =3D const_align_up(
> +    PMU_BACKING_STORE_SIZE + PMU_SURFACES_SIZE + PMU_MISC_SIZE,
> +    PMU_RESERVED_MEMORY_ALIGNMENT,
> +)
> +.unwrap();
> +
>  pub(super) const fn pmu_reserved_size_gb100() -> u32 {
> -    cv!(const_align_up(SZ_8M + SZ_16M + SZ_4K, Alignment::SZ_128K).unwra=
p())
> +    cv!(PMU_RESERVED_SIZE)
>  }
> =20
>  impl FbHal for Gb100 {
> diff --git a/drivers/gpu/nova-core/fb/hal/gb202.rs b/drivers/gpu/nova-cor=
e/fb/hal/gb202.rs
> index 4341ecf36188..40ea8e6b8a7d 100644
> --- a/drivers/gpu/nova-core/fb/hal/gb202.rs
> +++ b/drivers/gpu/nova-core/fb/hal/gb202.rs
> @@ -73,8 +73,8 @@ fn pmu_reserved_size(&self) -> u32 {
> =20
>      fn non_wpr_heap_size(&self) -> u64 {
>          // Non-WPR heap for GB20x (see Open RM: kgspGetNonWprHeapSize, G=
B202+).
> -        // This size is r570-specific.
> -        u64::SZ_2M + u64::SZ_128K
> +        // This size is r000-specific.
> +        3 * u64::SZ_1M
>      }
> =20
>      fn frts_size(&self) -> u64 {

I guess that Timur's series [1] will come after the switch to r000 so we
still need this patch?

If so,

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>

[1]: https://lore.kernel.org/all/20261130194045.358943-1-ttabi@nvidia.com/
