Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72FA0606A334
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:31:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=eMqfiwDu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE29710E8A6;
	Fri, 11 Dec 2026 07:31:31 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012053.outbound.protection.outlook.com [52.101.43.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE4EE10E8A6
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 07:31:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FuSxWW7NF/l/eHa5Gg4qrvBqBjOELoRcRd6QusK5zc5ONMfSZrpyhFHc1FGJ5hnwOrUyF0Y//k/Cp7gcXSOmxIQ9Bi6ldENxMr7dPKBSoY3/7bktEx66Y2k+8DFHrIV/dF5YPZJ1oGdVgIKq64cJEhgQH7S5UV9itTZQupoWMKCHAjQehMKzrP2oLS4SdgNW5O03cHwsrH6Xzy4U602Q/FY2e+LP7sZwB6AN5hCEVrdMIJ/BbTnU15cs2alhoIBxyIPGsScyLgqWIi9Mms/ejFBBySbDF2EGc84fH9bN9HdC9Vfrgi/t2RAys1QAGVKx8H6K/npKotx8svtmcF1j2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XVCA3GAqfn632TACXAzzSlXRmjz4KhOfx2wYLKMQ/VM=;
 b=ymrUTd5d6Yq2yPVLorxncostvwQuBHTN42JvE6AMsgSd/CS44ugQF1/dD9Fzg3zmpYCie87xGrgADvY36KaKPE09LRGFJoGv51vi5wqSYd87BHfAaiqDQQvbk5rd/Kcmq/oF42l3OQvolqYieqsYknfnWXfrNoT9Xqvfb1hAsKaf2eD9GAPlGSu9qy7zB4GqY71ZGdgMD6/m58qCR120rLAbShkKuMhaK4zEbadBlkunm/CoVRvY6Nb7XHXApQLt4UuvnbzZ8/lHaBCPrRNyViAb031+/C9zGZJFtPt1xXzybx8wQyNIiNH4AGx3PC1qLIbPCj5+QDX6PHrFZWgHHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XVCA3GAqfn632TACXAzzSlXRmjz4KhOfx2wYLKMQ/VM=;
 b=eMqfiwDugBA7QL4hF5h0i8w/yyVyDZO+kITG1Pn1aVVA0SvorIwjES6RdsJcES7bUIhtzsz8GQL98db6nZWHAwJUE1CRRzaQvlZgliYw+qr4Q3NtgYmvnDc4soTAkHhyOghnv+InrqoXjZ1+FZFVI3S+pDsG8pCxmSVmh7b9rI9pt8xWHZPz/p+8fSC5V2qylym7Eoon0qLrLavqsEoPHqnh6Y7aBFG/3MIOcSyYmJKghz9zbuD++D+rjd/9E+k/soMqpiCKap2We8tvh3BzXglgaYVz12IjcB0XxLovGLcJmNdwQlkwcm+az+Un6RpjAaegPxFzhc0Te660ag2z5A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by LV3PR12MB9142.namprd12.prod.outlook.com (2603:10b6:408:198::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 07:31:20 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 07:31:20 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Svyatoslav Ryhel <clamor95@gmail.com>, devicetree@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org,
 Svyatoslav Ryhel <clamor95@gmail.com>
Subject: Re: [PATCH v10 12/12] drm/tegra: Add support for 8-bit CPU interface
Date: Fri, 11 Dec 2026 16:31:15 +0900
Message-ID: <3VjPGxS3QR-g77Z1Fz7bbQ@nvidia.com>
In-Reply-To: <20261208124141.181932-13-clamor95@gmail.com>
References: <20261208124141.181932-1-clamor95@gmail.com>
 <20261208124141.181932-13-clamor95@gmail.com>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-ClientProxiedBy: OS7PR01CA0170.jpnprd01.prod.outlook.com
 (2603:1096:604:24c::15) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|LV3PR12MB9142:EE_
X-MS-Office365-Filtering-Correlation-Id: 8fbbca7d-4fba-4ce7-ec4c-08df5758bfe2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|10070799003|7416014|376014|366016|23010399003|11063799006|56012099006|4143699003|6133799003|3023799007|921020|18002099003|22082099003|10067099003|261028144727099003|261026121527099003|261009223027099003|261021123027099003|261021121427099003|261022075727099003|261022115727099003|261026140227099003|261009221227099003|261022105027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: 42/a6eontpqcqnGu27+5KFWw9QBRLYDSMluIRsuL/am4ZDtk+d4vE2r/bxhjEYI9tvZyX2MzLbaI3XdZe1U/FHNzCbNpbq7Yu5Yg0zkB/mvF7x9QMG0ZE4rct4nPz3q7MvRV3Pxr8GOXu+bxY63eZI4Re1d6QXY0oc0n2RsLEcGZR0uh0WnRKapzsfMJM7SKAkAjyw9VIEAxjRzruSRalufdR2CZr4lQ5e0k8pKmbu9qejBmqRlxFayzCjWmytlFq2GKk8+yyEuaw8teHaXxsQgHdio1E7VNvmDEkBDraSpvJH59mwc7DurNqTIDg88mHLmX3fC1lsETsxVABSm/IM9QfXQBUMU7UYHITH17uKCONkcu7rbc5Ghq2D3ThQwvWG0Zjz7CQey0KpmFASQImx2Lc6aSYsE9QAlPUNAlwsyDMnxm0q9IR+NFssfdGieNeL7BJLum0iFiTaKGwKMWu3IVsEvLuEYWr0Qwnh8yy/Be2qMqTx2hmH0QuFumATV6kJeIX77b16hxFJiqfgTqOoxcnviDd8s2zbbtSisfFL6qoeMqX7+vGogDPa8H15vdy22pW8tcLVAVz+E7XtlcuQ1Vn2Ug27l277dOUEqOYboKpqel6myLpe0WNs3ZPCCtpIageu0AEGEdHTOUFoSc99gMn8BJHFF2q7Il/VQ4eNcNs6ssYdDc7ZXIAxIuRgwagUYCp5Py+2JVM164c42AXA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(10070799003)(7416014)(376014)(366016)(23010399003)(11063799006)(56012099006)(4143699003)(6133799003)(3023799007)(921020)(18002099003)(22082099003)(10067099003)(261028144727099003)(261026121527099003)(261009223027099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022115727099003)(261026140227099003)(261009221227099003)(261022105027099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Ny9Bc0tpWm1NSDd3VUNsRDlvZXYweklhc05MQ3M2REc5Z1cwNUZGbFNtSjBQ?=
 =?utf-8?B?S1hIUDZCc3Q4L3hhQkJ4K0ZVeVp3VmxMVUlSMkdkMFdzSmo5TE9Td3dNUkVx?=
 =?utf-8?B?SWVPcm5SaHlpM0hxdSt3RXpjT1grME53UWQxbmo5ajl2UndLOFRqTWI2c3dO?=
 =?utf-8?B?NUJhakkvWkxZTW9haFQvc3FlWEhtZUxXVzgvTnZybGxoOVFuOGhFd001UlR5?=
 =?utf-8?B?cnNMbXVQajJCZ01HMXdwMnkxQWIwTEN1SzhsTm84QXIzOFFoWTg2NkRHdmR0?=
 =?utf-8?B?UllBQ2RrV2RsdVpCMUJNdW52eW82dlFNeG1hMFJQcWU5bjBEbUs1Q3VPVlVp?=
 =?utf-8?B?bzZYNlE2MUd1L0pTMDRnMlo0bHZJNFpiZ1o3ME5uSGtJVFdwUzZ0eEhWRnBy?=
 =?utf-8?B?aFArOXcwb1M0ek9LUUFRa0FmMUFmZFRHT1ZVbE1PbXc3OHl4bFFGUVlVUGhL?=
 =?utf-8?B?RklxeTQrUkRKSndrd3UvNmF5aGtBMXpZajlKRjFQdlBSNUt4TEpheHpGalEr?=
 =?utf-8?B?SFozNEJZdmFuaTdpaWNVRXU5Ty9FeVdrOEYwanhGWk5pNWhNWHRGQkFBQURF?=
 =?utf-8?B?djdpeVVPZ25hU3hFTVZrc1E0TTEwR3dQa0IzenpmRTd5T3h6bkJaMXNuRGJu?=
 =?utf-8?B?UTdDU2lhcmVLZDB3OHduOW5Bc2RnQXlDajA4aTVGMkdBbFphOU1TQ2JkOFlY?=
 =?utf-8?B?d1pPWTNjQkNaV09uQ0k1czJzL3Q1eFR0c2tOUCthK1BrTlFmRTUxSHBwWExk?=
 =?utf-8?B?UFdDSWpUM3Zlc0JoMXltWC9MdzI3Q0NQRG42SjB0UWgzRlRHMmZRQktGMnYr?=
 =?utf-8?B?aHV1N25FYWpuNlBxa2lSbVEzTHpLa1VvODF3THQ2Qk5sdmlxa0poN3dHYWpG?=
 =?utf-8?B?ek42NjQvSlNnUG5lVTZEbnJrV0tIWE5NMnU0SlVTWnp6NHJ2TE5iQ3RRQ0xS?=
 =?utf-8?B?OHhsL3pmZEN5cmxpSUpXSjQ2Y2xFWlNJcmx2Y1hJd3ROeWN3WGoxSEVUUjI5?=
 =?utf-8?B?dGRROWd0Y3FaZkVaVEdYZ3NrV1Nia1pHVDF6b2JJVkg4eXZ5TnZQKzhvaTht?=
 =?utf-8?B?ekE5VGNQV0ZvOStFRXE5ak82OWRDWGJ0OGY5TmdPMnJ5d0lWdERLaEhoaHNO?=
 =?utf-8?B?bzI3YXNzdnJidVZMbkphRDh5TFc0LzhGK1JFMnJYUGg2Y0dMZlVoUGJLSGV2?=
 =?utf-8?B?U1NzK2pMZStWUWxnUUVIN0lpc3dWeXZReUxHeDllWFY2cGtFL3Jvell3WGln?=
 =?utf-8?B?ODB3ZzJQdVdsZ09EMVpvV1J5UlVkK1lrWW81cDF5Sm5Qb3hrSDRWMm53amdP?=
 =?utf-8?B?VThnYzdqZlR5YXgzdXR4ZlVFVzJ1QWxiMndxdDc3bUdvanYwdE9KM20rQ2JT?=
 =?utf-8?B?Y0xQYUVlcU5ld1g5aHR2RGZycFlLSmg0bW5WNDFVMlA2R1pLei9EQ3hSY0pj?=
 =?utf-8?B?aXFnbmZMNnZ4Z2E4T3J0bHdLYzFZa3NNUmJnRzV6VG92QU5hUHdxeExEU081?=
 =?utf-8?B?aFZxcExUUVI5T1RFSFltblU2QStLa3Ryb2d6RHl3WlYwMnV0UjIvYWd6c0oz?=
 =?utf-8?B?d1BuTjZzMkppV1FlOEFWWlNpR2g2T2JCSGxuckFpTE5aSWN6Ym10MkNyOXFy?=
 =?utf-8?B?MGk3VzVEeEh1QmEyK0x3eHV5UStqOVREdG9YWGd3NExIR2RHTGFSZ1YvVGFv?=
 =?utf-8?B?bDNYeE5GNUNvYlV6RC92N1J5RGU0YjRyVEo5RjdNdlFuSkJEYmtqYnhQbHJl?=
 =?utf-8?B?djRmemRwRVFlNDBnU0FadzVPVmVrVUdVa1YwTjY1a1pVb05obTFpOEZ0dXIr?=
 =?utf-8?B?cVF0S29kWEhXRE1Ra2lvK1VlWVNydWVPaW5kNXg5VzZtTkh3L1dPMG0rc3Qv?=
 =?utf-8?B?aUorK0FoeHhPbC9vTm0xQlBSWEtnZmRGWTUyVklKYk9NOVF5UVlKNUNlSHFG?=
 =?utf-8?B?a1JMVlpCMytQQXZxM1Jwc0VEOVR1N1B4YU5SWENiekVVRmJncTAxY0grcFox?=
 =?utf-8?B?Uyttd05neDhZV24rOTl2aW5uMGxMTTIrS3gyenNXemUwWFlobC8rRnBYN0JW?=
 =?utf-8?B?MGdiaEpaRnJTL0JHRXhIejN5Ky9oek94bWhsUFBNaTg0ekwzOTlIUys1TVha?=
 =?utf-8?B?d1VZeVZyR0twMS9LdkRYYWhNS2xGcS9LbFAyazN1V01ZNWdOekRMVFdMcVo4?=
 =?utf-8?B?VDNkdURHMCswc01MSUdmZ2RSakJqOWxrNEhkYkI4ZFExRGZBQ2RTVVdRNm1C?=
 =?utf-8?B?TFpWMHlVT0dGRXNxOTlVclpWNWdxdEQwNDB2RTBiN3E2dDNIN0ZhV1ZjeGNm?=
 =?utf-8?B?aVNEa1cwQVE5OVhyd0JFdklSZVpJdE04OEpHN3B1YUNVMkVuNmwxcDBudU9M?=
 =?utf-8?Q?diFU2PByEHp8igPO9E3c+9zFmWsIo17zu2wEIfkuqz5Yc?=
X-MS-Exchange-AntiSpam-MessageData-1: 1JyVs57IEqgVlQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8fbbca7d-4fba-4ce7-ec4c-08df5758bfe2
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 07:31:20.0156 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2oTpOyZnpQLCwwy7cSBBar5FKrbHmCE57qda9WIj4CqQwmo0GLel6cVROb8stRAJ2mw+CNVKW7lfNSr3RhCG6A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9142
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNWANTED_LANGUAGE_BODY autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tuesday, December 8, 2026 9:41=E2=80=AFPM Svyatoslav Ryhel wrote:
> The display controller in Tegra20/30 SoCs features an 8-bit SPI interface
> that closely resembles the MIPI DBI Type B protocol and is referred to as
> '8-bit CPU'. Each display controller provides two such interfaces, which
> can be used to send MIPI DCS commands to initialize and control the panel
> while image data is transmitted via 16/18/24-line RGB.
>=20
> The '8-bit CPU', although being the DC interface, is modeled using a
> bridge framework for flexibility and convenience. This implementation doe=
s
> not change the existing codebase besides registering the bus.
>=20
> Suggested-by: Mikko Perttunen <mperttunen@nvidia.com> # DC command transf=
er
> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> ---
>  drivers/gpu/drm/tegra/Kconfig  |   1 +
>  drivers/gpu/drm/tegra/Makefile |   1 +
>  drivers/gpu/drm/tegra/dbi.c    | 569 +++++++++++++++++++++++++++++++++
>  drivers/gpu/drm/tegra/dc.c     |   4 +
>  drivers/gpu/drm/tegra/dc.h     |   3 +
>  5 files changed, 578 insertions(+)
>  create mode 100644 drivers/gpu/drm/tegra/dbi.c
>=20
> diff --git a/drivers/gpu/drm/tegra/Kconfig b/drivers/gpu/drm/tegra/Kconfi=
g
> index 8a3b16aac5d68..6f57fd3985edc 100644
> --- a/drivers/gpu/drm/tegra/Kconfig
> +++ b/drivers/gpu/drm/tegra/Kconfig
> @@ -12,6 +12,7 @@ config DRM_TEGRA
>  	select DRM_BRIDGE_CONNECTOR
>  	select DRM_DISPLAY_DP_AUX_BUS
>  	select DRM_KMS_HELPER
> +	select DRM_MIPI_DBI
>  	select DRM_MIPI_DSI
>  	select DRM_PANEL
>  	select FB_DMAMEM_HELPERS if DRM_FBDEV_EMULATION
> diff --git a/drivers/gpu/drm/tegra/Makefile b/drivers/gpu/drm/tegra/Makef=
ile
> index e399b40d64a1d..ae7fccb3d6421 100644
> --- a/drivers/gpu/drm/tegra/Makefile
> +++ b/drivers/gpu/drm/tegra/Makefile
> @@ -18,6 +18,7 @@ tegra-drm-y :=3D \
>  	hdmi.o \
>  	mipi-phy.o \
>  	dsi.o \
> +	dbi.o \
>  	sor.o \
>  	dpaux.o \
>  	gr2d.o \
> diff --git a/drivers/gpu/drm/tegra/dbi.c b/drivers/gpu/drm/tegra/dbi.c
> new file mode 100644
> index 0000000000000..0f13505cdf0d0
> --- /dev/null
> +++ b/drivers/gpu/drm/tegra/dbi.c
> @@ -0,0 +1,569 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Nvidia Tegra20/30 MIPI-DBI Type B host driver
> + *
> + * Copyright (C) 2026 Svyatoslav Ryhel <clamor95@gmail.com>
> + */
> +
> +#include <linux/bitfield.h>
> +#include <linux/cleanup.h>
> +#include <linux/delay.h>
> +#include <linux/device.h>
> +#include <linux/err.h>
> +#include <linux/iopoll.h>
> +#include <linux/kernel.h>
> +#include <linux/media-bus-format.h>
> +#include <linux/module.h>
> +#include <linux/of.h>
> +#include <linux/of_platform.h>
> +#include <linux/property.h>
> +#include <linux/platform_device.h>
> +#include <linux/string.h>
> +
> +#include <drm/drm_atomic_helper.h>
> +#include <drm/drm_bridge.h>
> +#include <drm/drm_drv.h>
> +#include <drm/drm_mipi_dbi.h>
> +#include <drm/drm_mipi_dbi_bus.h>
> +#include <drm/drm_of.h>
> +
> +#include <video/mipi_display.h>
> +
> +#include "dc.h"
> +
> +enum tegra_dbi_dc_signal {
> +	TEGRA_DBI_COMMAND,
> +	TEGRA_DBI_DATA
> +};
> +
> +#define TEGRA_DBI_DATA_PINS_MAX			8
> +#define TEGRA_DBI_DEFAULT_BUS_WIDTH		24
> +
> +static const u32 tegra_dbi_pin_regs[] =3D {
> +	DC_COM_PIN_OUTPUT_ENABLE(0),
> +	DC_COM_PIN_OUTPUT_ENABLE(1),
> +	DC_COM_PIN_OUTPUT_ENABLE(2),
> +	DC_COM_PIN_OUTPUT_ENABLE(3),
> +	DC_COM_PIN_OUTPUT_POLARITY(0),
> +	DC_COM_PIN_OUTPUT_POLARITY(1),
> +	DC_COM_PIN_OUTPUT_POLARITY(2),
> +	DC_COM_PIN_OUTPUT_POLARITY(3),
> +	DC_COM_PIN_OUTPUT_DATA(0),
> +	DC_COM_PIN_OUTPUT_DATA(1),
> +	DC_COM_PIN_OUTPUT_DATA(2),
> +	DC_COM_PIN_OUTPUT_DATA(3),
> +	DC_COM_PIN_OUTPUT_SELECT(0),
> +	DC_COM_PIN_OUTPUT_SELECT(1),
> +	DC_COM_PIN_OUTPUT_SELECT(2),
> +	DC_COM_PIN_OUTPUT_SELECT(3),
> +	DC_COM_PIN_OUTPUT_SELECT(4),
> +	DC_COM_PIN_OUTPUT_SELECT(5),
> +	DC_COM_PIN_OUTPUT_SELECT(6),
> +};
> +
> +struct tegra_dbi_priv {
> +	struct device *dev;
> +	struct tegra_dc *dc;
> +	struct device_node *dbi_np;
> +
> +	struct mipi_dbi dbi;
> +	struct mipi_dbi_host dbi_host;
> +
> +	struct drm_bridge bridge;
> +	struct drm_bridge *next_bridge;
> +
> +	const struct tegra_dbi_interface *interface;
> +	u32 com_pin_backup[ARRAY_SIZE(tegra_dbi_pin_regs)];
> +
> +	u32 base_color_size;
> +	u32 disp_data_alignment;
> +	bool active;
> +};
> +
> +struct tegra_dbi_interface {
> +	u32 dc_pin;
> +	u32 rw_pin;
> +	u32 cs_pin;
> +	u32 data_pins[TEGRA_DBI_DATA_PINS_MAX];
> +};
> +
> +static inline struct tegra_dbi_priv *mipi_dbi_to_tegra_dbi(struct mipi_d=
bi *dbi)
> +{
> +	return container_of(dbi, struct tegra_dbi_priv, dbi);
> +}
> +
> +static inline struct tegra_dbi_priv *dbi_host_to_tegra_dbi(struct mipi_d=
bi_host *host)
> +{
> +	return container_of(host, struct tegra_dbi_priv, dbi_host);
> +}
> +
> +static inline struct tegra_dbi_priv *bridge_to_tegra_dbi(struct drm_brid=
ge *bridge)
> +{
> +	return container_of(bridge, struct tegra_dbi_priv, bridge);
> +}
> +
> +static void tegra_dbi_pin_configure(struct tegra_dc *dc, u32 pin)
> +{
> +	u32 reg_idx, value;
> +
> +	reg_idx =3D PIN_REGISTER_INDEX(pin);
> +
> +	value =3D tegra_dc_readl(dc, DC_COM_PIN_OUTPUT_ENABLE(reg_idx));
> +	value &=3D ~PIN_VALUE_BIT(pin);
> +	tegra_dc_writel(dc, value, DC_COM_PIN_OUTPUT_ENABLE(reg_idx));
> +
> +	value =3D tegra_dc_readl(dc, DC_COM_PIN_OUTPUT_POLARITY(reg_idx));
> +	value &=3D ~PIN_VALUE_BIT(pin);
> +	tegra_dc_writel(dc, value, DC_COM_PIN_OUTPUT_POLARITY(reg_idx));
> +
> +	reg_idx =3D PIN_SELECT_REGISTER_INDEX(pin);
> +
> +	value =3D tegra_dc_readl(dc, DC_COM_PIN_OUTPUT_SELECT(reg_idx));
> +	value &=3D ~PIN_OUTPUT_SELECT_MASK(PIN_SELECT_SHIFT(pin));
> +	value |=3D PIN_OUTPUT_SELECT_OUT(PIN_SELECT_SHIFT(pin));
> +	tegra_dc_writel(dc, value, DC_COM_PIN_OUTPUT_SELECT(reg_idx));
> +}
> +
> +static void tegra_dbi_pin_set(struct tegra_dc *dc, u32 pin, bool value)
> +{
> +	u32 val =3D PIN_UNMASK_BIT(pin);
> +	u32 pin_reg =3D PIN_REGISTER_INDEX(pin);
> +
> +	if (value)
> +		val |=3D PIN_VALUE_BIT(pin);
> +
> +	tegra_dc_writel(dc, val, DC_COM_PIN_OUTPUT_DATA(pin_reg));
> +}
> +
> +static void tegra_dbi_write(struct tegra_dbi_priv *priv,
> +			    enum tegra_dbi_dc_signal signal, u8 value)
> +{
> +	struct tegra_dc *dc =3D priv->dc;
> +	const struct tegra_dbi_interface *interface =3D priv->interface;
> +
> +	tegra_dbi_pin_set(dc, interface->dc_pin, signal);
> +
> +	tegra_dbi_pin_set(dc, interface->cs_pin, 0);
> +	tegra_dbi_pin_set(dc, interface->rw_pin, 0);
> +
> +	for (int i =3D 0; i < TEGRA_DBI_DATA_PINS_MAX; i++)
> +		tegra_dbi_pin_set(dc, interface->data_pins[i], field_get(BIT(i), value=
));
> +
> +	tegra_dbi_pin_set(dc, interface->cs_pin, 1);
> +	tegra_dbi_pin_set(dc, interface->rw_pin, 1);
> +}
> +
> +static int tegra_dbi_dbi_command(struct mipi_dbi *dbi, u8 *cmd, u8 *para=
m, size_t num)
> +{
> +	struct tegra_dbi_priv *priv =3D mipi_dbi_to_tegra_dbi(dbi);
> +	u8 command =3D *cmd;
> +
> +	/* Blocks all commands when interface is not active */
> +	if (!priv->active)
> +		return -ENODEV;
> +
> +	tegra_dbi_write(priv, TEGRA_DBI_COMMAND, command);
> +
> +	for (int i =3D 0; i < num; i++)
> +		tegra_dbi_write(priv, TEGRA_DBI_DATA, param[i]);
> +
> +	return 0;
> +}
> +
> +static int tegra_dbi_host_attach(struct mipi_dbi_host *host, struct mipi=
_dbi_device *dbidev)
> +{
> +	struct tegra_dbi_priv *priv =3D dbi_host_to_tegra_dbi(host);
> +	struct drm_bridge *bridge;
> +	struct device_node *ep;
> +	u32 bus_width =3D TEGRA_DBI_DEFAULT_BUS_WIDTH;
> +
> +	bridge =3D of_drm_get_bridge_by_endpoint(priv->bridge.of_node, 1, -1);
> +	if (IS_ERR(bridge))
> +		return PTR_ERR(bridge);
> +
> +	bridge->type =3D DRM_MODE_CONNECTOR_DPI;
> +	priv->next_bridge =3D bridge;
> +
> +	/* get input ep (port0/endpoint0) */
> +	ep =3D of_graph_get_endpoint_by_regs(priv->bridge.of_node, 0, 0);
> +	if (ep) {
> +		of_property_read_u32(ep, "bus-width", &bus_width);
> +		of_node_put(ep);
> +	}

Both panel drivers already report MEDIA_BUS_FMT_RGB888_1X24. We can=20
derive BASE_COLOR_SIZE_* from that in rgb.c. We can add=20
'.atomic_get_input_bus_fmts =3D=20
drm_atomic_helper_bridge_propagate_bus_fmt' in dbi.c to have the bus=20
format propagate.

> +
> +	switch (bus_width) {
> +	case 16:
> +		priv->base_color_size =3D BASE_COLOR_SIZE_565;
> +		priv->disp_data_alignment =3D DISP_ALIGNMENT_MSB;
> +		break;
> +	case 18:
> +		priv->base_color_size =3D BASE_COLOR_SIZE_666;
> +		priv->disp_data_alignment =3D DISP_ALIGNMENT_MSB;
> +		break;
> +	case 24:
> +		priv->base_color_size =3D BASE_COLOR_SIZE_888;
> +		priv->disp_data_alignment =3D DISP_ALIGNMENT_LSB;
> +		break;

Regarding disp_data_alignment.. let's not pretend we're determining it=20
correctly if we aren't. AIUI both DBI panels use _LSB. Just hardcode the=20
value as _LSB with a comment describing why.

> +	default:
> +		WARN(1, "%u bus width not supported\n", bus_width);
> +		return -EINVAL;
> +	}
> +
> +	return 0;
> +}
> +
> +static void tegra_dbi_host_detach(struct mipi_dbi_host *host, struct mip=
i_dbi_device *dbidev)
> +{
> +	struct tegra_dbi_priv *priv =3D dbi_host_to_tegra_dbi(host);
> +
> +	drm_bridge_clear_and_put(&priv->next_bridge);
> +}
> +
> +static const struct mipi_dbi_host_ops tegra_dbi_host_ops =3D {
> +	.attach =3D tegra_dbi_host_attach,
> +	.detach =3D tegra_dbi_host_detach,
> +};
> +
> +static int tegra_dbi_stop_dc(struct tegra_dbi_priv *priv)
> +{
> +	struct tegra_dc *dc =3D priv->dc;
> +	void __iomem *disp_cmd =3D dc->regs + (DC_CMD_DISPLAY_COMMAND << 2);
> +	u32 value;
> +	int ret;
> +
> +	value =3D tegra_dc_readl(dc, DC_CMD_DISPLAY_COMMAND);
> +	value &=3D ~DISP_CTRL_MODE_MASK;
> +	tegra_dc_writel(dc, value, DC_CMD_DISPLAY_COMMAND);
> +
> +	/* Disable all options except cursor if enabled */
> +	value =3D tegra_dc_readl(dc, DC_DISP_DISP_WIN_OPTIONS);
> +	value &=3D CURSOR_ENABLE;
> +	tegra_dc_writel(dc, value, DC_DISP_DISP_WIN_OPTIONS);
> +
> +	tegra_dc_commit(dc);
> +
> +	/* Ensure the DC is fully idle before reconfiguring pins */
> +	tegra_dc_writel(dc, READ_MUX, DC_CMD_STATE_ACCESS);
> +
> +	ret =3D readl_relaxed_poll_timeout(disp_cmd, value,
> +					 !(value & DISP_CTRL_MODE_MASK), 1000,
> +					 100000);

Please add tegra_dc_stop and tegra_dc_wait_idle to dc.h, then this code=20
can call those functions rather than open-coding the same logic.

> +
> +	tegra_dc_writel(dc, 0, DC_CMD_STATE_ACCESS);
> +	if (ret) {
> +		dev_err(priv->dev, "timeout waiting for DC to become idle\n");
> +		return ret;
> +	}
> +
> +	return 0;
> +}
> +
> +static void tegra_dbi_init_interface(struct tegra_dbi_priv *priv)
> +{
> +	const struct tegra_dbi_interface *interface =3D priv->interface;
> +	struct tegra_dc *dc =3D priv->dc;
> +
> +	tegra_dbi_pin_configure(dc, interface->dc_pin);
> +	tegra_dbi_pin_configure(dc, interface->rw_pin);
> +	tegra_dbi_pin_configure(dc, interface->cs_pin);
> +
> +	for (int i =3D 0; i < TEGRA_DBI_DATA_PINS_MAX; i++)
> +		tegra_dbi_pin_configure(dc, interface->data_pins[i]);
> +}
> +
> +static void tegra_dbi_atomic_enable(struct drm_bridge *bridge,
> +				    struct drm_atomic_commit *state)
> +{
> +	struct tegra_dbi_priv *priv =3D bridge_to_tegra_dbi(bridge);
> +	struct drm_bridge *next_bridge =3D priv->next_bridge;
> +	struct tegra_dc *dc =3D priv->dc;
> +	u32 value, reg_idx;
> +	int ret;
> +
> +	ret =3D tegra_dbi_stop_dc(priv);
> +	if (ret)
> +		return;
> +
> +	tegra_dc_writel(dc, V_PULSE1_ENABLE, DC_DISP_DISP_SIGNAL_OPTIONS0);
> +	tegra_dc_writel(dc, PULSE_POLARITY_LOW, DC_DISP_V_PULSE1_CONTROL);
> +
> +	tegra_dc_writel(dc, PULSE_END(1), DC_DISP_V_PULSE1_POSITION_A);
> +	tegra_dc_writel(dc, 0, DC_DISP_V_PULSE1_POSITION_B);
> +	tegra_dc_writel(dc, 0, DC_DISP_V_PULSE1_POSITION_C);
> +
> +	value =3D 1 << FRAME_INIT_SEQ_CYCLES_SHIFT |
> +		DC_SIGNAL_VPULSE1 << INIT_SEQ_DC_SIGNAL_SHIFT |
> +		INIT_SEQUENCE_MODE_PLCD | SEND_INIT_SEQUENCE;
> +	tegra_dc_writel(dc, value, DC_DISP_INIT_SEQ_CONTROL);
> +
> +	/* Init cycle 1: WRITE_MEMORY_START, set LCD_PCLK and COMMAND */
> +	tegra_dc_writel(dc, MIPI_DCS_WRITE_MEMORY_START, DC_DISP_SPI_INIT_SEQ_D=
ATA_A);
> +	tegra_dc_writel(dc, 0x0, DC_DISP_SPI_INIT_SEQ_DATA_B);
> +	tegra_dc_writel(dc, 0x0, DC_DISP_SPI_INIT_SEQ_DATA_C);
> +	tegra_dc_writel(dc, BIT(12) | BIT(14), DC_DISP_SPI_INIT_SEQ_DATA_D);
> +
> +	/*
> +	 * Set the LDC pin to V Pulse 1. The secondary interface may require
> +	 * LVP0 to be set to function 6 (V Pulse 1), but this is not confirmed.
> +	 * TODO: parameterize this if needed.
> +	 */
> +	reg_idx =3D PIN_SELECT_REGISTER_INDEX(PIN_LDC);
> +	value =3D tegra_dc_readl(dc, DC_COM_PIN_OUTPUT_SELECT(reg_idx));
> +	value &=3D ~PIN_OUTPUT_SELECT_MASK(PIN_SELECT_SHIFT(PIN_LDC));
> +	value |=3D PIN_OUTPUT_SELECT_F4(PIN_SELECT_SHIFT(PIN_LDC));
> +	tegra_dc_writel(dc, value, DC_COM_PIN_OUTPUT_SELECT(reg_idx));
> +
> +	value =3D tegra_dc_readl(dc, DC_DISP_DISP_INTERFACE_CONTROL);
> +	value &=3D ~BIT(8);
> +	value |=3D priv->disp_data_alignment;
> +	tegra_dc_writel(dc, value, DC_DISP_DISP_INTERFACE_CONTROL);
> +
> +	value =3D SC1_H_QUALIFIER(SC_H_QUALIFIER_NONE) |
> +		SC0_V_QUALIFIER(SC_V_QUALIFIER_VACTIVE) |
> +		SC0_H_QUALIFIER(SC_H_QUALIFIER_HACTIVE);
> +	tegra_dc_writel(dc, value, DC_DISP_SHIFT_CLOCK_OPTIONS);
> +

> +	value =3D tegra_dc_readl(dc, DC_DISP_DISP_COLOR_CONTROL);
> +	value &=3D ~BASE_COLOR_SIZE_MASK;
> +	value |=3D priv->base_color_size;
> +	tegra_dc_writel(dc, value, DC_DISP_DISP_COLOR_CONTROL);

This looks like it's generic RGB configuration? It should be in rgb.c if=20
it's not specific to DBI.

> +
> +	/*
> +	 * Backup registers before unshadowing since actual register values
> +	 * may differ and their state backed up now is the correct one.
> +	 */
> +	for (int i =3D 0; i < ARRAY_SIZE(tegra_dbi_pin_regs); i++)
> +		priv->com_pin_backup[i] =3D tegra_dc_readl(dc, tegra_dbi_pin_regs[i]);
> +
> +	/* Unshadow to set up command and data pins */
> +	tegra_dc_writel(dc, WRITE_MUX | READ_MUX, DC_CMD_STATE_ACCESS);
> +
> +	tegra_dbi_init_interface(priv);
> +	priv->active =3D true;
> +
> +	/*
> +	 * DBI requires that the next bridge be enabled here in order to
> +	 * send DCS commands, since the interface pins will subsequently be
> +	 * reconfigured for video data.
> +	 *
> +	 * Using the prepare_prev_first flag in the panel will not work,
> +	 * because the DBI bridge requires the panel to be enabled beforehand
> +	 * for proper configuration.
> +	 */
> +	if (next_bridge && next_bridge->funcs && next_bridge->funcs->atomic_ena=
ble)
> +		next_bridge->funcs->atomic_enable(next_bridge, state);
> +
> +	tegra_dbi_pin_set(dc, priv->interface->cs_pin, 0);
> +
> +	priv->active =3D false;
> +
> +	tegra_dc_writel(dc, 0, DC_CMD_STATE_ACCESS);
> +
> +	for (int i =3D 0; i <  ARRAY_SIZE(tegra_dbi_pin_regs); i++)
> +		tegra_dc_writel(dc, priv->com_pin_backup[i],
> +				tegra_dbi_pin_regs[i]);
> +
> +	tegra_dc_commit(dc);
> +
> +	value =3D tegra_dc_readl(dc, DC_CMD_DISPLAY_COMMAND);
> +	value &=3D ~DISP_CTRL_MODE_MASK;
> +	value |=3D DISP_CTRL_MODE_C_DISPLAY;
> +	tegra_dc_writel(dc, value, DC_CMD_DISPLAY_COMMAND);
> +}
> +
> +static void tegra_dbi_atomic_disable(struct drm_bridge *bridge,
> +				     struct drm_atomic_commit *state)
> +{
> +	struct tegra_dbi_priv *priv =3D bridge_to_tegra_dbi(bridge);
> +	struct drm_bridge *next_bridge =3D priv->next_bridge;
> +	struct tegra_dc *dc =3D priv->dc;
> +	int ret;
> +
> +	for (int i =3D 0; i < ARRAY_SIZE(tegra_dbi_pin_regs); i++)
> +		priv->com_pin_backup[i] =3D tegra_dc_readl(dc, tegra_dbi_pin_regs[i]);
> +
> +	ret =3D tegra_dbi_stop_dc(priv);
> +	if (ret)
> +		return;
> +
> +	tegra_dc_writel(dc, WRITE_MUX | READ_MUX, DC_CMD_STATE_ACCESS);
> +
> +	tegra_dbi_init_interface(priv);
> +	priv->active =3D true;
> +
> +	/*
> +	 * DBI requires that the next bridge be disabled here in order to
> +	 * send DCS commands, since the interface pins will subsequently be
> +	 * reconfigured for video data and tegra_rgb_encoder_disable() will
> +	 * be called before drm_panel_unprepare() runs in post_disable.
> +	 */
> +	if (next_bridge && next_bridge->funcs && next_bridge->funcs->atomic_dis=
able)
> +		next_bridge->funcs->atomic_disable(next_bridge, state);
> +
> +	priv->active =3D false;
> +
> +	tegra_dc_writel(dc, 0, DC_CMD_STATE_ACCESS);
> +
> +	for (int i =3D 0; i <  ARRAY_SIZE(tegra_dbi_pin_regs); i++)
> +		tegra_dc_writel(dc, priv->com_pin_backup[i],
> +				tegra_dbi_pin_regs[i]);
> +
> +	tegra_dc_commit(dc);
> +}
> +
> +static int tegra_dbi_atomic_check(struct drm_bridge *bridge,
> +				  struct drm_bridge_state *bridge_state,
> +				  struct drm_crtc_state *crtc_state,
> +				  struct drm_connector_state *conn_state)
> +{
> +	struct drm_display_mode *adjusted_mode =3D &crtc_state->adjusted_mode;
> +
> +	/* Set safe default bus flags if panel does not specify them */
> +	if (!bridge_state->input_bus_cfg.flags)
> +		bridge_state->input_bus_cfg.flags =3D bridge->timings->input_bus_flags=
;
> +
> +	/* Default to positive sync */
> +	if (!(adjusted_mode->flags &
> +	      (DRM_MODE_FLAG_PHSYNC | DRM_MODE_FLAG_NHSYNC)))
> +		adjusted_mode->flags |=3D DRM_MODE_FLAG_PHSYNC;
> +
> +	if (!(adjusted_mode->flags &
> +	      (DRM_MODE_FLAG_PVSYNC | DRM_MODE_FLAG_NVSYNC)))
> +		adjusted_mode->flags |=3D DRM_MODE_FLAG_PVSYNC;
> +
> +	return 0;
> +}
> +
> +static int tegra_dbi_attach(struct drm_bridge *bridge,
> +			    struct drm_encoder *encoder,
> +			    enum drm_bridge_attach_flags flags)
> +{
> +	struct tegra_dbi_priv *priv =3D bridge_to_tegra_dbi(bridge);
> +
> +	if (!priv->next_bridge)
> +		return -EPROBE_DEFER;
> +
> +	return drm_bridge_attach(bridge->encoder, priv->next_bridge, bridge,
> +				 flags);
> +}
> +
> +static enum drm_mode_status tegra_dbi_mode_valid(struct drm_bridge *brid=
ge,
> +						 const struct drm_display_info *info,
> +						 const struct drm_display_mode *mode)
> +{
> +	if (mode->hdisplay > 800)
> +		return MODE_H_ILLEGAL;
> +
> +	if (mode->vdisplay > 800)
> +		return MODE_V_ILLEGAL;
> +
> +	return MODE_OK;
> +}
> +
> +static const struct drm_bridge_funcs tegra_dbi_funcs =3D {
> +	.attach =3D tegra_dbi_attach,
> +	.mode_valid =3D tegra_dbi_mode_valid,
> +
> +	.atomic_enable =3D tegra_dbi_atomic_enable,
> +	.atomic_disable =3D tegra_dbi_atomic_disable,
> +	.atomic_check =3D tegra_dbi_atomic_check,
> +
> +	.atomic_create_state =3D drm_atomic_helper_bridge_create_state,
> +	.atomic_duplicate_state =3D drm_atomic_helper_bridge_duplicate_state,
> +	.atomic_destroy_state =3D drm_atomic_helper_bridge_destroy_state,
> +};
> +
> +static const struct tegra_dbi_interface tegra_dbi_idx[] =3D {
> +	/* Nvidia Primary 8-bit CPU interface configuration */
> +	{
> +		.dc_pin =3D PIN_LDC,
> +		.rw_pin =3D PIN_LSC0,
> +		.cs_pin =3D PIN_LCSN,
> +		.data_pins =3D {
> +			PIN_LD0, PIN_LD1, PIN_LD2, PIN_LD3,
> +			PIN_LD4, PIN_LD5, PIN_LD6, PIN_LD7,
> +		},
> +	},
> +	/* Nvidia Secondary 8-bit CPU interface configuration */
> +	{
> +		.dc_pin =3D PIN_LVP0,
> +		.rw_pin =3D PIN_LSC1,
> +		.cs_pin =3D PIN_LM0,
> +		.data_pins =3D {
> +			PIN_LHP1, PIN_LM1, PIN_LDI, PIN_LPP,
> +			PIN_LPW0, PIN_LPW2, PIN_LVP1, PIN_LHP0,
> +		},
> +	},
> +};
> +
> +static const struct drm_bridge_timings default_tegra_dbi_timings =3D {
> +	.input_bus_flags =3D DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE |
> +			   DRM_BUS_FLAG_SYNC_SAMPLE_NEGEDGE |
> +			   DRM_BUS_FLAG_DE_HIGH,
> +};
> +
> +static void tegra_dbi_node_put(void *dbi_np)
> +{
> +	of_node_put(dbi_np);
> +}
> +
> +int tegra_dc_dbi_probe(struct tegra_dc *dc)
> +{
> +	struct device *dev =3D dc->dev;
> +	struct device_node *dbi_np __free(device_node) =3D
> +		of_get_available_child_by_name(dev_of_node(dev), "dbi");
> +	struct mipi_dbi_device *dbidev;
> +	struct tegra_dbi_priv *priv;
> +	struct device_node *np;
> +	u32 interface =3D 0;
> +	int ret;
> +
> +	/* Missing node means that DBI is not used, continue DC probe */
> +	if (!dbi_np)
> +		return 0;
> +
> +	of_property_read_u32(dbi_np, "nvidia,interface", &interface);
> +	if (interface !=3D 0 && interface !=3D 1)
> +		return dev_err_probe(dev, -EINVAL, "Wrong interface value: %d\n", inte=
rface);
> +
> +	priv =3D devm_drm_bridge_alloc(dev, struct tegra_dbi_priv, bridge,
> +				     &tegra_dbi_funcs);
> +	if (IS_ERR(priv))
> +		return PTR_ERR(priv);
> +
> +	priv->dc =3D dc;
> +	priv->dev =3D dev;
> +	priv->interface =3D &tegra_dbi_idx[interface];
> +	priv->dbi_np =3D of_node_get(dbi_np);
> +
> +	ret =3D devm_add_action_or_reset(dev, tegra_dbi_node_put, priv->dbi_np)=
;
> +	if (ret)
> +		return ret;
> +
> +	/* Initialize MIPI DBI interface */
> +	mutex_init(&priv->dbi.cmdlock);
> +	priv->dbi.command =3D tegra_dbi_dbi_command;
> +
> +	priv->dbi_host.dev =3D dev;
> +	priv->dbi_host.dbi =3D &priv->dbi;
> +	priv->dbi_host.ops =3D &tegra_dbi_host_ops;
> +
> +	priv->bridge.of_node =3D priv->dbi_np;
> +	priv->bridge.timings =3D &default_tegra_dbi_timings;
> +
> +	ret =3D devm_drm_bridge_add(dev, &priv->bridge);
> +	if (ret)
> +		return ret;
> +
> +	np =3D of_graph_get_remote_node(dbi_np, 1, -1);
> +	if (!np)
> +		return -EINVAL;
> +
> +	dbidev =3D devm_mipi_dbi_device_register(dev, &priv->dbi_host, np);
> +	of_node_put(np);
> +	if (IS_ERR(dbidev))
> +		return dev_err_probe(dev, PTR_ERR(dbidev),
> +				     "Failed to register DBI device\n");
> +
> +	return 0;
> +}
> diff --git a/drivers/gpu/drm/tegra/dc.c b/drivers/gpu/drm/tegra/dc.c
> index c9df14544ced0..b491aa00bd101 100644
> --- a/drivers/gpu/drm/tegra/dc.c
> +++ b/drivers/gpu/drm/tegra/dc.c
> @@ -3381,6 +3381,10 @@ static int tegra_dc_probe(struct platform_device *=
pdev)
>  		}
>  	}
> =20
> +	err =3D tegra_dc_dbi_probe(dc);
> +	if (err)
> +		return dev_err_probe(&pdev->dev, err, "failed to probe DBI\n");
> +
>  	err =3D tegra_dc_rgb_probe(dc);
>  	if (err < 0 && err !=3D -ENODEV)
>  		return dev_err_probe(&pdev->dev, err,
> diff --git a/drivers/gpu/drm/tegra/dc.h b/drivers/gpu/drm/tegra/dc.h
> index f6afa48e31b0b..8497ba845b601 100644
> --- a/drivers/gpu/drm/tegra/dc.h
> +++ b/drivers/gpu/drm/tegra/dc.h
> @@ -177,6 +177,9 @@ void tegra_dc_rgb_remove(struct tegra_dc *dc);
>  int tegra_dc_rgb_init(struct drm_device *drm, struct tegra_dc *dc);
>  int tegra_dc_rgb_exit(struct tegra_dc *dc);
> =20
> +/* from dbi.c */
> +int tegra_dc_dbi_probe(struct tegra_dc *dc);
> +
>  #define DC_CMD_GENERAL_INCR_SYNCPT		0x000
>  #define DC_CMD_GENERAL_INCR_SYNCPT_CNTRL	0x001
>  #define  SYNCPT_CNTRL_NO_STALL   (1 << 8)
> --=20
> 2.53.0
>=20
>=20




