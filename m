Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D7E606A693
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:25:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=r8GIUMyI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0B04810E611;
	Mon, 14 Dec 2026 11:25:32 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010006.outbound.protection.outlook.com [52.101.46.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AF13910E611;
 Mon, 14 Dec 2026 11:25:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p/DMToNi1jMFvZHxbZVRdyQqCVU+9dE9VukQ0/H786G6isS7DiRE5ysHlRyXFU4G+yfDtuTD96+5SKpc1cKp3Wy42V9FUEeVjlL++4igyoToG62DWfyARNgHywCB4v/v3ALGq1qZnbh4Ssl/0/qBcBZ/MHp61f55iGDKX3/YTn8CvSas2dIpYBuF+gAB3ROd6dUVNmMwJ5Hfm+IYlLYWX01tkHbnBmaBsAHlGGMgtJhbcbOqfE5R4pTdwzzbdERbJjIx1rEJmbpOhW5dshw4HHLgwuehnnZhZNNk8FCwu3H5SHRgOdsthzHKpXmuJV5IqGQTdvAz6XDfCA5QyfZqrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dZKgsJZ1GIj9R0/mUe9TmCiRpwRt5UP15Gp833c7XXk=;
 b=sTVVA3M8UBo4Hy2I8+FmHmcCaEQN00OOZmclM/hEGUZRZQysEh6e8HoOgPyLUda74l0zFrhFSg2i2vJJZ8ab/kXvOprCMupVm8FGJ96d0WmnXtnVaVMjCs3aTcsSA0NisU7+SrU5WzIZVbG6eYlh6vSEof6DiliJf2lZHvdFNu3wdEX+XETBZQQ0ZSt/p42TW/+Vl2zMD1tONuLZVan+fafYEfvnop3NRGCenMOWKVac3B035SzDN2dXpmVAyZut+et8K67aDt8vCJK1p9Irrx5JIMIlD98exXPh13ZihhpZRFxqfRybwMXDR8Hf+WccN4bHbt5xtC3c2lwFWBmNkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dZKgsJZ1GIj9R0/mUe9TmCiRpwRt5UP15Gp833c7XXk=;
 b=r8GIUMyIqCoFXXUY9sNW/O82pqsaxpJ+Wk20XpT+7LO1/Xfsa20KBSuJ4nBwjRgXYbxkIBCK7bZ9Jcb4GcPogW0yuhn754LwyLqGeCF8Y1QK3qsEtoiPLhWJ15vjLsVXFBZLHDhUUGBX8jok7aAGM9VEyS87n/+xWl2WxlNr/1bxSrSJd/q90rZ37xfI+iPW1sERU8oQaEMK58QUE3ywClS2yD4Lw8SoTJ6CXuP/JW8eylBH03M5lbkdR28eQ7HS4I8uJkyxlhynhTsMNlcWXMuAf+54bXKM+fy633OSUmicqhpt5t9eLAi50EioJiJL1bNSVP1lB2OIpqEgYBoKZw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB9322.namprd12.prod.outlook.com (2603:10b6:8:1bd::14)
 by PH7PR12MB6610.namprd12.prod.outlook.com (2603:10b6:510:212::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 11:25:21 +0000
Received: from DS0PR12MB9322.namprd12.prod.outlook.com
 ([fe80::92a8:28c9:d1f3:babd]) by DS0PR12MB9322.namprd12.prod.outlook.com
 ([fe80::92a8:28c9:d1f3:babd%2]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 11:25:21 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 20:25:18 +0900
Message-Id: <DNKF2NMMQN5G.Y8YU6TIZ6R4F@nvidia.com>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>, "Alok Kumar"
 <alkumar@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <rust-for-linux@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH v2 03/17] gpu: nova-core: gsp: add the GSP_INIT command
 and its reply
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Miguel Ojeda"
 <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo"
 <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein"
 <tamird@kernel.org>, =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
 <20261211-b4-r000-switch-v2-3-0b869dcbefec@nvidia.com>
In-Reply-To: <20261211-b4-r000-switch-v2-3-0b869dcbefec@nvidia.com>
X-ClientProxiedBy: TYCP301CA0012.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:400:386::10) To DS0PR12MB9322.namprd12.prod.outlook.com
 (2603:10b6:8:1bd::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB9322:EE_|PH7PR12MB6610:EE_
X-MS-Office365-Filtering-Correlation-Id: 51f96f81-a3ec-46b1-1380-08df59d4f07b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|10070799003|366016|23010399003|18002099003|22082099003|921020|10067099003|56012099006|261026140227099003|261028144727099003|261026121527099003|261102123227099003|261021123027099003|261021135927099003|261021121427099003|261022113327099003|261022075727099003|261022105027099003|261009223027099003|6133799003|4143699003|11063799006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: HhyzQOugQGXQJcvlpeqDf0VKygc0NYdL18jDxErImadqVgWLWOcPXrs/2ZoLWcOsSaskxLdUuP6mnCGSGAQVl4pjYfEv4SYxIpsUisylexONn42jFlKnYMEm3towmGqDVgjkpxQqn3Gw9rzZEBqM5mtrmLLxX4JOVTyC7iTfpXUPT6wtiFIXTACpSOpKhCVZbbioarsXBOGiEFJrgQj6hC1B89umvObcHHwMFNxtSyNpaq+G8ieUAtNWj4uxJp+CrIYNgIuMCBnyYc5aoyfCMbMGTIPozzzydmmN9QcwgHLlbXEaWhxCmBYRo9/CzgrL4nxV0Pt4RyFHGNs2rzKgOSdAj8bZIpclGqquPu4waCZ172st1jnUlDqCjr+CCP42N8k4E2grGwzDk4aPI3npRV2Dxetzabmb/jmj5K/MgfsxUWYiY+GQOSrb7819b7gylj9E/5AnRmQYZlRxi3YMMt5nKouaLELz8Oa1D6MWBdVeAlk+Zvu1yy9kE58bKt4n5f7IAMZHkLxhJjiz6H5Z86I0Tb3MXZBzwcKeFEhO4NjkfthIhbO+VhG8AtdiV/PMWZgyTsD2yGyCId0azt7eExBI+fgyAEdpavKqlxaCjjIDfwosKfV5NHfspT4VSjI/4sBvTDWZXZMnV0hRh3wx7ieSpt0rtyRhaXvIs0sZy8Yzzq8ZGpIX+VXOjzyF+qD8dCrNK1NeYoJR6mHGqwGUDA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB9322.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(10070799003)(366016)(23010399003)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(261021123027099003)(261021135927099003)(261021121427099003)(261022113327099003)(261022075727099003)(261022105027099003)(261009223027099003)(6133799003)(4143699003)(11063799006)(13003099007)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dEdzM1huZnh0MGlQWTc1Q0h5VVM0U0ZSZFRNb0FPaU1FM1V4NFZhUEsreURm?=
 =?utf-8?B?YUwyZkdVbXYxY2xVb01ENXhxamQxY1FLWnZ3cUd3SkFORUpkdmFUdU1QenZp?=
 =?utf-8?B?eWRiUnlGRk5BZStEMXRYUjEzSWlCdm1IZjAzQUhjcVpKVEdabWRxWjMrbENu?=
 =?utf-8?B?NWgrSWZhMmFZR0lnVTF6aVNVN1l6SmhTYTJscDR1dHRXQ1kwam1zVzJpV3hG?=
 =?utf-8?B?engwRmcvekhHa2NzQVpDVG4vT3pDVVpBa2lncVdncEdldkJoWGRaUmlVZEd5?=
 =?utf-8?B?UGk4QitvUElGaGJhTEpPVHduY281WFJGdy8xUmQxRFQ5TUZWWi9CK01LalYr?=
 =?utf-8?B?UmpFN3hOT0UyM3NzT1BDY1F2cFI3bEVSNWRKbmhtcEJaclUrRU9Yd3RNd3lJ?=
 =?utf-8?B?R2tuSkVrYXZnSHlTOUI0WDh3MmRVU3Jhc1ZpclRCS2xiazBBcGE4YmVlallq?=
 =?utf-8?B?YjFGYkEwSXpwdHdDZ212WGExMTJtRTFnSGdJc2Y4RGNzTmNDcmxXN2hheDJ1?=
 =?utf-8?B?TDM5SENSNGVJNkxkQ0JtVEVGK05lRHNteEExODVIeENYVTdyUVl3Zk9Yd1N0?=
 =?utf-8?B?emtCUGRMamdNZmN6TFlvVmNIYXdUb3krWHpLSE5IOXZKM1FzQnFMOGpBdm1l?=
 =?utf-8?B?dkFpZitWYmpGTEVsSFJzUnVSeFhRNjBLcTdYS1ZzaVhKcTl2a3RuR3VGL0t1?=
 =?utf-8?B?SjNUaENzZmRxTGtZdEZKTUZ6Rzg2bHZDaHBnRTZtQXRsdFZ1STlqYzdEWk9h?=
 =?utf-8?B?b1hMaGdqVkFma1VqdFhRc2tZUlBSZytiakJ6SHY3cW50UERWMG51SU43WFFO?=
 =?utf-8?B?Rm8rU2d0VHlENE5Vb2x1VlFvNTJJa2pBcEVOSDY0RWkyWkdZNEdaSUs5SGhJ?=
 =?utf-8?B?UVhhTE1PRDZieEEyN0wxODYxenZoazgyc3o3QlkxNDBidFJ5RVg5endDZ1o1?=
 =?utf-8?B?Y3ZWQjFnMWtxOHRJaTE0ZmFNQUJwRVBhd2RaaUg2am1CaTZWeEw4SWs5aW5x?=
 =?utf-8?B?clZKYlU2SUN4S1pqQ3NYejYwbXFYM25MTDlXVi9zemZIcmFVRHA1Z3d4ZWZ6?=
 =?utf-8?B?YW95c29yMDVZeDcyZ3ZXMzRyZ3NLcGlhMVV0NXVkei9zSENwRGNtdEZITUZz?=
 =?utf-8?B?ZUd3aEZRTzZjRFdiS3lzTFVMNDRGR1A5bUtIV3ZTWVVrcFhrQVpmdnJwcWxh?=
 =?utf-8?B?eFhxSXBWcTFtSjdiMjh3SzNHKzFIUFNOcHVCa3l4eG1nbi9DWjNxbWxPNG44?=
 =?utf-8?B?MXBuNkF0KzZoNkZvazlFRWNEK0V1VkRnWjVkM3hicmo5NklRYjkxQTUwSCtx?=
 =?utf-8?B?Q01QblZ1djFlRVdOaTJoZVFSdGVzVHYxZnYxTGxBTThGZmUzTkd4eEhmWmY0?=
 =?utf-8?B?T3lxN0FnT3FtbGhBMjRHT1pFYTZNUkdyU1E5Q2hSeUlVMXAxekY0bTd5UkRx?=
 =?utf-8?B?aTgzdDlEWG50MXFGOVA4K0pvakUvM05vZ2FzdmZCeTRZWll0dmRIWDhkQjNP?=
 =?utf-8?B?VUlVdjdJL0NDczkzMEU2Q3pGc3N5QWdKZzZpVnBNUDg3WjZiK3hOUk1BSUhQ?=
 =?utf-8?B?Sml4L0NTN0x1L0dtb1RKRjFuN2hieVhqd2RKMWZXS0xMaWdtbkh5RG9UVWJX?=
 =?utf-8?B?dmNBSFRHYmZoQXhPZVoxcVNydGJrR0tzcHZjSGFxU25EY09nY3Z4VFJnOXd5?=
 =?utf-8?B?dklyZGRuSTNzTVhlakVFbXZmSldlRFgxMEJmZ1RhdmhSNVZCc1NtN01PWXFH?=
 =?utf-8?B?cVhoelFqLzMydVkvZm0rNTZOZ3pGeEs1aVBndDZqTXZUN2pIVDZQQmtnb2NM?=
 =?utf-8?B?RERMR3ZHMWcwZUlGblRXSXhjQjlFQ1UwTnFnU0FEWWROZEJlNUNmSURhVElo?=
 =?utf-8?B?UzZJRU9NQkpKMEZvQ0dMNkdVTUg5VElRbkJtdTd4K1NHVENQaUdBWGN6U3Vq?=
 =?utf-8?B?ZWZHcERZd0pXclZmY1hhQmhpM1ZNWFZSaVgyVmlmeVZDaTFVMFp6ck9YS0FS?=
 =?utf-8?B?KytqTnR5Y2ZJbnpEeEp1SFRBR0RENkxIODFEN3luem11NjIxRlZ1ckp3VXlj?=
 =?utf-8?B?WFVyOUw3RDJ2RitHZTE3ZGpoUWxKcldaYklYMFNBc0NvY1d0cW9YejNnZ2hs?=
 =?utf-8?B?Y3pRaXBoclZOSXJScDB2allvVU9tTGJEeGpHbTlQWkc1TEVoSjUrK3Fxc00y?=
 =?utf-8?B?OU9jR2dSVUN4QXQ1aUpnSjJHU1FaNVpDaXJhcEdpekdUdnNxWXY1bGl6Q1Zs?=
 =?utf-8?B?cFpYNVJWZ2RFSnBMaXgwTDFmaittRUo4cmYyc3EzVHhaUnU0TWRoTUR4QnB2?=
 =?utf-8?B?Sm8wRWhsenp5d0pHSERJVjYrdmdGK2lPWDNTbUFtcUhUaDhrZjlUbG55dWMy?=
 =?utf-8?Q?BWKJq6rOvZclfUsJMLlKLkgsfHG24j9NhIKPAPYSKlHsU?=
X-MS-Exchange-AntiSpam-MessageData-1: TS2Bl96AtB/nbQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 51f96f81-a3ec-46b1-1380-08df59d4f07b
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB9322.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:25:21.4984 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1qfw44sTAB1OYIVssd5iwQL19pfrOoFbIOoAa4b7Nc7JtyA3Rulv57gWSVGk1hWtIuOyEytc20sHiUU4GnQeBg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6610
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 11, 2026 at 3:09 PM JST, Alexandre Courbot wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> The r000 boot protocol replaces the system-info, registry and
> static-info RPC commands with one GMC command, GSP_INIT, whose payload
> is an NVKV stream of key-value pairs. GSP-RM answers it once it has
> finished starting, with the static GPU configuration.
>
> Nova-core has the NVKV codec and the GSP_INIT schemas. It has no code
> that fills the request schema in from the PCI device, and no code that
> decodes the reply into the static configuration type that the boot
> sequence returns.
>
> Add the GSP_INIT command, whose variable payload is the encoded request,
> and decode its reply into the static configuration type, so that the
> rest of the driver reads the same configuration whichever firmware
> reported it.
>
> The request carries the registry keys that the r570 registry command
> sends, and it reports the architecture that the kernel is built for.
>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> [acourbot: declare `REGISTRY_ENTRIES` as const `Key`s.]
> [acourbot: avoid double-copy in `read`.]
> [acourbot: use `CStr` in `RegKey::new`.]
> [acourbot: return fixed-size arrays from `GspInitResponse`.]
> Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---
>  drivers/gpu/nova-core/gsp/cmdq/gmc.rs     |   7 +-
>  drivers/gpu/nova-core/gsp/commands.rs     |   3 +
>  drivers/gpu/nova-core/gsp/commands/gmc.rs | 132 +++++++++++++++++++
>  drivers/gpu/nova-core/gsp/fw/commands.rs  | 209 ++++++++++++++++++++++++=
++++--
>  drivers/gpu/nova-core/sbuffer.rs          |   2 -
>  5 files changed, 336 insertions(+), 17 deletions(-)
>
> diff --git a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs b/drivers/gpu/nova-cor=
e/gsp/cmdq/gmc.rs
> index 8de8e93ddd7f..fe02773b1cd6 100644
> --- a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
> +++ b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
> @@ -29,13 +29,18 @@
>          fw::{
>              GmcApiHeader,
>              GmcCommandId,
> -            GspMsgElement, //
> +            GspMsgElement,
> +            GSP_MSG_QUEUE_ELEMENT_SIZE_MAX, //
>          },
>          GSP_PAGE_SIZE,
>      },
>      sbuffer::SBufferIter,
>  };
> =20
> +/// Maximum size in bytes of a GMC message payload.
> +pub(crate) const GMC_MAX_PAYLOAD_SIZE: usize =3D
> +    GSP_MSG_QUEUE_ELEMENT_SIZE_MAX - size_of::<GspMsgElement>() - size_o=
f::<GmcApiHeader>();
> +
>  /// Trait implemented by types representing a GMC command to send to the=
 GSP.
>  ///
>  /// The main purpose of this trait is to provide [`Cmdq`] with the infor=
mation it needs to send
> diff --git a/drivers/gpu/nova-core/gsp/commands.rs b/drivers/gpu/nova-cor=
e/gsp/commands.rs
> index 91f63f704e55..b48cf30978cf 100644
> --- a/drivers/gpu/nova-core/gsp/commands.rs
> +++ b/drivers/gpu/nova-core/gsp/commands.rs
> @@ -1,6 +1,9 @@
>  // SPDX-License-Identifier: GPL-2.0
>  // SPDX-FileCopyrightText: Copyright (c) 2025-2026 NVIDIA CORPORATION & =
AFFILIATES. All rights reserved.
> =20
> +// The r570 firmware does not use GMC.
> +#[expect(dead_code)]
> +pub(crate) mod gmc;
>  pub(crate) mod rpc;
> =20
>  use core::{
> diff --git a/drivers/gpu/nova-core/gsp/commands/gmc.rs b/drivers/gpu/nova=
-core/gsp/commands/gmc.rs
> new file mode 100644
> index 000000000000..b0058398b3d0
> --- /dev/null
> +++ b/drivers/gpu/nova-core/gsp/commands/gmc.rs
> @@ -0,0 +1,132 @@
> +// SPDX-License-Identifier: GPL-2.0
> +// SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFIL=
IATES. All rights reserved.
> +
> +//! GMC (GPU Management Controller) API commands.
> +
> +use core::convert::Infallible;
> +
> +use kernel::{
> +    device,
> +    pci,
> +    prelude::*,
> +    time::Delta, //
> +};
> +
> +use crate::{
> +    gpu::Chipset,
> +    gsp::{
> +        cmdq::gmc::{
> +            CommandToGsp,
> +            MessageFromGsp,
> +            GMC_MAX_PAYLOAD_SIZE, //
> +        },
> +        commands::GspStaticInfo,
> +        fw::{
> +            commands::{
> +                GspInitRequest,
> +                GspInitResponseSchema, //
> +            },
> +            GmcCommandId, //
> +        },
> +        nvkv::{
> +            Decoder,
> +            Encodable,
> +            Encoder,
> +            Schema,
> +            UnknownKeyPolicy, //
> +        },
> +    },
> +    sbuffer::SBufferIter,
> +};
> +
> +/// The `GSP_INIT` command, which carries the system information and reg=
istry keys to GSP-RM.
> +///
> +/// GSP-RM answers it with the static GPU configuration once it has fini=
shed starting.
> +pub(crate) struct GspInit {
> +    /// The NVKV-encoded request.
> +    payload: KVVec<u64>,
> +}
> +
> +impl GspInit {
> +    /// Builds the request for `pdev`.
> +    ///
> +    /// # Errors
> +    ///
> +    /// - `ENOMEM` if the request or the encoder buffer cannot be alloca=
ted.
> +    pub(crate) fn new(
> +        pdev: &pci::Device<device::Bound>,
> +        chipset: Chipset,
> +        sys_timer_offset_ns: u64,
> +    ) -> Result<Self> {
> +        let mut encoder =3D Encoder::new();
> +        GspInitRequest::new(pdev, chipset, sys_timer_offset_ns)?.encode(=
&mut encoder)?;
> +
> +        Ok(Self {
> +            payload: encoder.finish(),
> +        })
> +    }
> +
> +    /// Returns the request as the bytes that the GSP reads.
> +    fn payload_bytes(&self) -> &[u8] {
> +        self.payload.as_bytes()
> +    }
> +}
> +
> +impl CommandToGsp for GspInit {
> +    const COMMAND: GmcCommandId =3D GmcCommandId::GspInit;
> +    /// Largest reply that the driver accepts, in bytes.
> +    const MAX_REPLY_SIZE: u32 =3D cv!(GMC_MAX_PAYLOAD_SIZE);
> +    /// `GspInit` can take longer than 5 seconds to complete on some SKU=
s.
> +    const COMPLETION_TIMEOUT: Delta =3D Delta::from_secs(15);

We poll every microsecond; it feels a bit excessive to do that for up to
15 seconds. either we could include the polling rate, or derive it from
the timeout. let me send as a follow-up since it's not a correctness
issue.

[...]

> +impl GspInitRequest {
> +    /// Host OS type value identifying Unix/Linux systems.
> +    const HOST_OS_TYPE_UNIX: u32 =3D 1;
> +
> +    /// Creates the request for `dev`.
> +    ///
> +    /// The registry keys are [`REGISTRY_ENTRIES`].
> +    ///
> +    /// # Errors
> +    ///
> +    /// - `ENOMEM` if the registry list cannot be allocated.
> +    /// - `EINVAL` if a PCI BAR resource cannot be queried.
> +    pub(crate) fn new(
> +        dev: &pci::Device<device::Bound>,
> +        chipset: Chipset,
> +        sys_timer_offset_ns: u64,
> +    ) -> Result<Self> {
> +        let mut regkeys =3D KVVec::new();
> +        for entry in REGISTRY_ENTRIES {
> +            regkeys.push(entry, GFP_KERNEL)?;
> +        }
> +
> +        let (pci_mirror_base, pci_mirror_size) =3D chipset
> +            .pci_config_mirror_range()
> +            .map_or((0, 0), |range| (range.start, range.end - range.star=
t));
> +
> +        Ok(Self {
> +            pci_device_id: PciId::device_id(dev).into(),
> +            pci_sub_device_id: PciId::sub_device_id(dev).into(),
> +            pci_revision_id: u32::from(dev.revision_id()).into(),
> +            pci_config_mirror_base: pci_mirror_base.into(),
> +            pci_config_mirror_size: pci_mirror_size.into(),
> +            host_arch: HostArch::host().into(),
> +            host_os_type: Self::HOST_OS_TYPE_UNIX.into(),
> +            host_page_size: cv!(page::PAGE_SIZE =3D> u32).into(),
> +            gpu_phys_addr: dev.resource_start(0)?.into(),
> +            gpu_phys_fb_addr: dev.resource_start(1)?.into(),
> +            gpu_phys_inst_addr: dev.resource_start(3)?.into(),

This is using fixed indices for the BARs, but sometimes they're 64 bit
and take up two slots (see driver::bar1_resource_index). Let me send a
patch extending that helper so we can use it for bar2 as well, so you
can use it for both what's currently 1 and 3 here.

> +            bus_device_func: u64::from(DomainBusDevice::new(dev)).into()=
,
> +            // Using TASK_SIZE in r535_gsp_rpc_set_system_info() seems w=
rong because
> +            // TASK_SIZE is per-task. That's probably a design issue in =
GSP-RM though.
> +            max_user_va: ((1u64 << 47) - 4096).into(),

Agree using TASK_SIZE sounds busted, otoh this value is x64 specific
IIUC and even 4/5 level paging specific. What about using TASK_SIZE_MAX
on x64 and TASK_SIZE_64 otherwise? There is no rust helper for this atm,
let me send a patch.

> +            sys_timer_offset_ns: sys_timer_offset_ns.into(),
> +            regkeys,
> +            vf_info: None,
> +        })
> +    }
> +}
> +
>  // Decode:
> =20
>  // Should decode with UnknownKeyPolicy::Ignore.
>  nvkv_decode! {
>      /// Schema for the `GSP_INIT` response.
> -    // TODO: expect() doesn't work here before rustc 1.97.0
> -    // https://github.com/rust-lang/rust/pull/154377
> -    #[allow(dead_code)]
> -    struct GspInitResponseSchema =3D> GspInitResponse {
> +    pub(crate) struct GspInitResponseSchema =3D> GspInitResponse {
>          gpu_name: TruncatingArray<u8, { GspStaticInfo::MAX_GPU_NAME_LEN =
}, 0x2000>,
>          gpu_short_name: TruncatingArray<u8, { GspStaticInfo::MAX_GPU_NAM=
E_LEN }, 0x2001>,
>          gpu_gid: TruncatingArray<u8, { GspStaticInfo::GID_LEN }, 0x2002>=
,
> @@ -427,10 +545,7 @@ struct GspInitResponseSchema =3D> GspInitResponse {
>  }
> =20
>  /// Payload of the `GSP_INIT` response.
> -// TODO: expect() doesn't work here before rustc 1.97.0
> -// https://github.com/rust-lang/rust/pull/154377
> -#[allow(dead_code)]
> -struct GspInitResponse {
> +pub(crate) struct GspInitResponse {
>      gpu_name: ArrayVec<u8, { GspStaticInfo::MAX_GPU_NAME_LEN }>,
>      gpu_short_name: ArrayVec<u8, { GspStaticInfo::MAX_GPU_NAME_LEN }>,
>      gpu_gid: ArrayVec<u8, { GspStaticInfo::GID_LEN }>,
> @@ -439,6 +554,72 @@ struct GspInitResponse {
>      vmmu_segment_size: u64,
>  }
> =20
> +/// Copies `src` to the start of a zero-initialized array.
> +fn zero_padded_array<const N: usize>(src: &ArrayVec<u8, N>) -> [u8; N] {
> +    let mut dst =3D [0u8; N];
> +    // PANIC: `src.len()` never exceeds `N` per the invariant of `ArrayV=
ec`.
> +    dst[..src.len()].copy_from_slice(src);
> +    dst
> +}
> +
> +impl GspInitResponse {
> +    /// Tag of a general-purpose region. Any other tag marks a region th=
at GSP-RM reserves for the
> +    /// use that the tag names.
> +    const FB_REGION_TAG_NONE: u32 =3D 0;
> +
> +    /// Returns the GPU name, zero-padded to [`GspStaticInfo::MAX_GPU_NA=
ME_LEN`] bytes.
> +    pub(crate) fn gpu_name(&self) -> [u8; GspStaticInfo::MAX_GPU_NAME_LE=
N] {
> +        zero_padded_array(&self.gpu_name)

nit: it's (theoretically) possible for this to be sent as longer than
MAX_GPU_NAME_LEN (with the null byte). OpenRM's behaviour is to write
the 63 indexed byte as 0 to ensure it's always null terminated.

Ideally we can also return ArrayVec here instead of the static array.
But that's a bit awkward to do with r570 code still around. Let me send
a follow-up for this.

I think the only thing that can't be addressed as a follow-up is the bar
index stuff. Let me send a pre-req patch and if you use that,

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>

