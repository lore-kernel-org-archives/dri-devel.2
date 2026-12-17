Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 774CB606A322
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 01:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KfzPBwOy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA1BD10EF7C;
	Thu, 17 Dec 2026 01:01:59 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012014.outbound.protection.outlook.com [52.101.53.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B6F810EF7C
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 01:01:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iCKMXdYb6/ROaLabLzd1jkzQ5OfMj32YyrcmOFL6zwBI8qLu1osMBX+Z64LptBiESULRYoZyAR+SvfG1X53DcdDKENhpJDoRfHvOHPPyEwXVrKQQikDQWx1SVckOu3Kt4FHzyC7Zfn6iOXhjH1Uif5yjNnU1o+6bn9CmcUfXOoPhQ5nUXsMFXQOolro0MrayrpXXPq9w+/RUjfz6rzYIvJFuenFRVwp5D5mKy4J2a2+y55H/coIDik+4ZAi87zQM9y/Pigt3BoEIIV1X6icXFHbo/uiPWcJnMgpH2aLBHb/ZDMZZovKB9loWPcayHL5spIJVGGC0k3Wdv2HbdIguVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0pFz/r7gFDLiSXbu8fNC7eD+V4frclrf32bMIGcBRaI=;
 b=rXObf/6FXcMUbd/jlkSrSCT169vIKiW+6dVl596cNUc9bj9ulDiwfMPhSsvaS/n9+iJxgBEGjcaB8pYIFIEbkIaPouaDhnNrqs4PQnwLNmN2a/lnioEkLCmkaiRgdMybjGG3hUJMe/7GQNAMQ7KacBGyzS7Gop/NGciB8z21mw1tw8mhV/x2SP8iP/pbYn1IzgDpU4IUAsXdYPJgR3qDod/F6k1Ryi5sBEv7KU2AybLDa8t3H6LXw3uuhDtN4SxB1bKlO/2M3df5EhRgZJK3trlwhv6uYvy3p9MrsBx9pnlDqSxfhMsf3MaGdAbkRE3fVMt4WEwTiyTGJYugG4EjZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0pFz/r7gFDLiSXbu8fNC7eD+V4frclrf32bMIGcBRaI=;
 b=KfzPBwOyJKt8SIUk/aZkNntjk+1IY1i4jdVjGplaFWc1rF/8CVkwNPAC7Wyys82RH+aUHf2CTC4DFKcFTRMy9QIymBw7ds2Hp0l5tdNK2gMywD7ADA2h7PJH26rJrKVCeWG7Xd5T4Ts2QmtyyEx/8EeB1/HVPPbvEVNfDkF+XjfuYS0LZ5ENxqTJ4Bxx64q4IbMZL2mGKt5jOzrF0HYFbbQjqrVVBbF17S8KjhB6aDdp3qDskEYV8ZWv0J4ASDRvqYLH+4zhkRmJ5U7m04vphUh6uyATLaCdCtfVFYX/qY4Amtk4SuA+NDnAlevieNbYDTeUFAit4IjAcApHJmBuAA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by SA3PR12MB9180.namprd12.prod.outlook.com (2603:10b6:806:39b::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 01:01:46 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 01:01:46 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
To: Thierry Reding <thierry.reding@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jonathan Hunter <jonathanh@nvidia.com>, linux-tegra@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org,
 Artur Kowalski <arturkow2000@gmail.com>,
 Artur Kowalski <arturkow2000@gmail.com>
Subject: Re: [PATCH] drm/tegra: gem: Implement vmap and vunmap for in-kernel
 clients
Date: Thu, 17 Dec 2026 10:01:31 +0900
Message-ID: <pmTEesFHSAe0qtWO69XBqg@nvidia.com>
In-Reply-To: <20261128-tegra-drm-map-v1-1-1f1a43f0ed8b@gmail.com>
References: <20261128-tegra-drm-map-v1-1-1f1a43f0ed8b@gmail.com>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-ClientProxiedBy: TYCP286CA0324.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3b7::12) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|SA3PR12MB9180:EE_
X-MS-Office365-Filtering-Correlation-Id: d643ffb2-b394-4a1c-7fb2-08df5bd95259
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|10070799003|366016|23010399003|18002099003|22082099003|261026121527099003|261009223027099003|10067099003|261102130727099003|261021123027099003|261021121427099003|261026140227099003|261102123227099003|261022105027099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: Pz66iEUUoxDMw0LVLSlMDEDvzKOS6ea4HK1ZU17s+jDGFS9xKfSwDsoH2NBgw9w3ZBlNOL6bHHHEbkPvjmdv39KVABfd5jZRjKYi9VdKwv+bOgLbFSCxuXnlLEauWc1duSSOosxbNvOmNvSE/ZI7bU/jwRW2OM8UZpNsOhW4fg3zIzCixwfLLu/A6bQZ20oz+E9HSDBrbETKW6Gagc+n13+EGvhh25l2cSqX+1fusX2Mn57DnwUSlvLE12qnDWHQZ+RMmlHVZypMBoGW5xTlceTvFekyRzgRP+JATYiurV3yEsldV6VsPgz87MHqslTZczz0KnZSmuyr43vGYNJmNg7mdo8qSSIjLKRQLKHhPFJob1DsOj0kuNkEIVzRnyHldn/ntXkkX4uGBAnrJddSyLUb+UQ+lgAfWptCQZ44+bcAqIDp3cZz9Y1GkoFLjoiuKgGlc3drNTc+xH4fRBwE4QXVRn7+RyFp8zFJ+xtw/Ky+rw2DUS/GbjvfA4HtwcZPW4ngcvMG4gScnxu1uQhV2B7nwGuBXS1cKmv0y59IN46F6w2DvqQCXDBzZSyBu0XOQ2g+mpweViRaYxH2shVhl0W0rBquXjjKU96fcHxdvBQnBboUgZ2ZuaqS8UTpBwehUuOTMCcOUTW9XDYdutnM1zfA5h+FblK5JNPvTgx1Ig4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(10070799003)(366016)(23010399003)(18002099003)(22082099003)(261026121527099003)(261009223027099003)(10067099003)(261102130727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261102123227099003)(261022105027099003)(261028144727099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dkhWSFBrTFA1OTdmK1hMRi9Ic0pyYkU2NkdKTGVDMTcwME5ySVlZQkc5SzV6?=
 =?utf-8?B?SXV5RGJjMEVnU3k1Njg2MzlWT1pqZmY4SGRQem9VVUhrRlRXWTdrWFRGcElS?=
 =?utf-8?B?eFp4SktQN3Z6RHcrK0FXNFhFSE0yeEJTMjZZQ3JXcTl0clpiVE93NkMxK2Ey?=
 =?utf-8?B?d3gramN6eEFOUHdjWmY5U1d6LzNVbVZ2S2xKZjZvbStQT0cxa2tKZXVjZkY2?=
 =?utf-8?B?aEtWSFFnV3RTYWRCdHhPTGxxbTlMN002elp1V3JkcHI1alpJbkUvdUlCckhZ?=
 =?utf-8?B?MFRyRGo1U2Z1ekN6T21rd2Z5U3htd3Q1S1NGNDc1emFRSUVJSWRNcUFJK2hP?=
 =?utf-8?B?TkNBY2xzaHhITk1RbVp2SUtSaVg5RHM3ZnMyanBicm8rTWMzWjN0RUNPcHJ5?=
 =?utf-8?B?ZTViK3JhWHZmbVAwRGdPbWV1dkpLNTZnRnlaZEJNZGN5bUNmb0tXUEd1YXlj?=
 =?utf-8?B?YmNLeEJtR2wyc1o0aG5Sdnp4Z3lManc0bGpIR1ZzNUw0eVI4ODRvUDJ4TjVl?=
 =?utf-8?B?VFp4VXNrdllvQnhxYm9Ka3Ruc1ZkNnlyb0VXRU9sRy9hMG9JQ0JlUHgzaGJX?=
 =?utf-8?B?WlUva2cvckRNZ3JCaWMyVWRCOExMSkluakFoZ3ZRRXZ4K1luV2FFeWJDdHBi?=
 =?utf-8?B?ejZzSVJkL2ZJYmUyWGxXUXIwekdDREoxVExaV001Zkx3TmszVzFlekJtUC9s?=
 =?utf-8?B?a0lOMWVobVJhM0FWeGp4TEdhcmYwRFlIL3dVVGl3SFNNTVNSa2E2Y3dlQ2I1?=
 =?utf-8?B?U2xVMFFOQi91WUlCNG1DUjMvRDUwSXJ1V0F6bmxDc2hjV2ttOEZPMVBrZkFi?=
 =?utf-8?B?MGYwSDkzR3lYcjJERi85OWFTODRjNGFyN3h5dzFFSS9tb1N0QVdhNHdIWitZ?=
 =?utf-8?B?VTVVek5EN1dDakM2cmFYeGY3Yy8rZVBpdEIydEpOZHQraEJFaFFlUFJKTlJi?=
 =?utf-8?B?VXp0Q0cya3BPblFoNjBpWUpGWVA4M2V1ZHUyRXlGZnAyVUdoWHNuVTlZZ0Nv?=
 =?utf-8?B?TUI1dGowKzl2K3RHaytLM3lVOXduc3dLVThLaC9lbWJtZFFQTmV4eTJmQnVT?=
 =?utf-8?B?bVBpRjUvYXR2U1lDKzFiOUJCMlROQlY4Y2E0ZVl5NnB3UjIwendneUZSeko3?=
 =?utf-8?B?N3N1ZXRvaHVKRUFnNkMzV1J1Zkdvd0t6NTF5QWhkSFhCaVp5SnVoLzBUazM0?=
 =?utf-8?B?R3RrRDhYbW00RlBPRE5XRkNza2kzV1pGL0VjQ3BRR09UWnhxaWZTYnJHdXg3?=
 =?utf-8?B?NGM2N3ZRZzhYTUVKSnVSeUdsZy92Y2VoZG1QUmNyRmpSNWF4T1dyWTV1K1Nr?=
 =?utf-8?B?UytKMENsZkFoN1VvRFhsc0FveXRmaGRqU3djeXNIUnkxZlRoMjNaVjczTWNj?=
 =?utf-8?B?d09pSFJZcVpLQXE5c2ZBWWs2MllPaSt4dlBOTWJ2UENUQkR6SWl6dVg3aWEz?=
 =?utf-8?B?dHo0YXVOK1VwYjBBeWc4T0kwZVN5SUxZTllCRmJocTRQOFBGdnB2OUQwWnUx?=
 =?utf-8?B?MDFZL2dPenVaQ2tPamM0ejhJQVVQMjRtdTN3L0RkU21Gb09JU1NQaUM0ajhS?=
 =?utf-8?B?anpuVXJjSWFnV2ZBT1FDbjI0Tnh1NXEyRDBJUEowYnJmZlczUG91aGFFN3lZ?=
 =?utf-8?B?WVM3QlFDbzVkZGtINGkzVnlRZ0k2Sjd3YUFBQ1dXU3cyTlRqOWI2YUYrWDR6?=
 =?utf-8?B?d2dNK1VSbmpNMWdZd3VKeFd3S0M5VXN0Qitza0NkUEVnR0VzdVNHV0MrN3Vs?=
 =?utf-8?B?eENjOU1RWnZWSXFxbDRzTVJiejNLZXZCc0FaRG95dzNpOVFEMlc5dHg1MnVn?=
 =?utf-8?B?Y2hBZVQwczhHb2ZOZTlVTFRRY2xWTy9Od1hXZU1yRTB5amJUYzkrT2JJR1pW?=
 =?utf-8?B?WXkvTlp5Q1hDTjRGaVVTTDFWSG1pV3cwL3VxM2svTW9ZT3Y1V3lmL0hBc3dH?=
 =?utf-8?B?VDZUMmVqelRhNndMV2prOEgxejA0bFd0SC9MckhZd1ZRRzE4cVBMU3pNVFlY?=
 =?utf-8?B?RXo4R1J5ZjN3SE02eVo4OStoYzJwckNQclkrTEl5dWRiWGMwcTB6MTJQVG1D?=
 =?utf-8?B?T2tnN3owVndUemE3alZUakVhNmR4NDFzTDB6WVdTMmhKVkVFUmYxTWZ1MFo3?=
 =?utf-8?B?Rk5Gc0R3TGZSWWRQdWNoUHh6NTJ0MktoSVRUK3N3OUZ0ejZGa0JkTzJyNHN4?=
 =?utf-8?B?NzdnODFGL0FDUnZSZXJUbUZpNVN5MHFPVjFZVFBqMTdLcUg4S2xxajZIZ0RY?=
 =?utf-8?B?ZGNtNXdwR0xNd09xWGlaWkIraUYvVE90MXA2RDlNQndIQXhPbUZIVkFWR3ZU?=
 =?utf-8?B?RmNXSDcvcWUwTDRuS1ROQXdQc1lHUjNQTlBpQkZVNmh1ZDl6eU1pS1NRR3VI?=
 =?utf-8?Q?QN/wZUmRogvphsB+VOl3dxF4Jp9BzHpveQg0BKagZSyt5?=
X-MS-Exchange-AntiSpam-MessageData-1: 5NnTYBfCHmJprA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d643ffb2-b394-4a1c-7fb2-08df5bd95259
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 01:01:45.9970 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Qyh9M0o4yKBjEijB7GHhYLIrc+FqaA2QTaAFKOnDwwf1PMiWNxRrVmt4c+Qj9J/DyaOOgVqB0ylYOlVoL0dOLQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB9180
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sunday, November 29, 2026 6:15=E2=80=AFAM Artur Kowalski wrote:
> In-kernel DRM clients map their buffers with drm_client_buffer_vmap*(),
> which go through drm_gem_object_funcs.vmap. Tegra only implements vmap
> for exported dma-bufs, so drm_gem_vmap() fails with -EOPNOTSUPP and the
> drm_log client sets a mode but never draws anything.
>=20
> Implement the GEM vmap/vunmap callbacks with the existing mapping
> helpers, and make the dma-buf callbacks use them.
>=20
> Signed-off-by: Artur Kowalski <arturkow2000@gmail.com>
> ---
>  drivers/gpu/drm/tegra/gem.c | 40 +++++++++++++++++++++++++--------------=
-
>  1 file changed, 25 insertions(+), 15 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/tegra/gem.c b/drivers/gpu/drm/tegra/gem.c
> index f76af733ea79..e52d2ee9f69c 100644
> --- a/drivers/gpu/drm/tegra/gem.c
> +++ b/drivers/gpu/drm/tegra/gem.c
> @@ -293,9 +293,32 @@ static int tegra_bo_iommu_unmap(struct tegra_drm *te=
gra, struct tegra_bo *bo)
>  	return 0;
>  }
> =20
> +static int tegra_bo_vmap(struct drm_gem_object *gem, struct iosys_map *m=
ap)
> +{
> +	struct tegra_bo *bo =3D to_tegra_bo(gem);
> +	void *vaddr;
> +
> +	vaddr =3D tegra_bo_mmap(&bo->base);
> +	if (IS_ERR(vaddr))
> +		return PTR_ERR(vaddr);
> +
> +	iosys_map_set_vaddr(map, vaddr);
> +
> +	return 0;
> +}
> +
> +static void tegra_bo_vunmap(struct drm_gem_object *gem, struct iosys_map=
 *map)
> +{
> +	struct tegra_bo *bo =3D to_tegra_bo(gem);
> +
> +	tegra_bo_munmap(&bo->base, map->vaddr);
> +}
> +
>  static const struct drm_gem_object_funcs tegra_gem_object_funcs =3D {
>  	.free =3D tegra_bo_free_object,
>  	.export =3D tegra_gem_prime_export,
> +	.vmap =3D tegra_bo_vmap,
> +	.vunmap =3D tegra_bo_vunmap,
>  	.vm_ops =3D &tegra_bo_vm_ops,
>  };
> =20
> @@ -718,25 +741,12 @@ static int tegra_gem_prime_mmap(struct dma_buf *buf=
, struct vm_area_struct *vma)
> =20
>  static int tegra_gem_prime_vmap(struct dma_buf *buf, struct iosys_map *m=
ap)
>  {
> -	struct drm_gem_object *gem =3D buf->priv;
> -	struct tegra_bo *bo =3D to_tegra_bo(gem);
> -	void *vaddr;
> -
> -	vaddr =3D tegra_bo_mmap(&bo->base);
> -	if (IS_ERR(vaddr))
> -		return PTR_ERR(vaddr);
> -
> -	iosys_map_set_vaddr(map, vaddr);
> -
> -	return 0;
> +	return tegra_bo_vmap(buf->priv, map);
>  }
> =20
>  static void tegra_gem_prime_vunmap(struct dma_buf *buf, struct iosys_map=
 *map)
>  {
> -	struct drm_gem_object *gem =3D buf->priv;
> -	struct tegra_bo *bo =3D to_tegra_bo(gem);
> -
> -	tegra_bo_munmap(&bo->base, map->vaddr);
> +	tegra_bo_vunmap(buf->priv, map);
>  }
> =20
>  static const struct dma_buf_ops tegra_gem_prime_dmabuf_ops =3D {
>=20
> ---
> base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
> change-id: 20261128-tegra-drm-map-a729e4d02835
>=20
> Best regards,
> -- =20
> Artur Kowalski <arturkow2000@gmail.com>
>=20
>=20

Thanks!

Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>



