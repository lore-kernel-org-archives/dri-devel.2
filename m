Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 231D5606A68A
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 05:07:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FobsuYTd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7A02E10E50A;
	Tue,  8 Dec 2026 05:07:09 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012002.outbound.protection.outlook.com
 [40.107.200.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B78010E50A
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 05:07:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cN2hxlSiS0lQ6pqqIFp7pUae78KCT+GdMnYWq1WVqmDzJUcOsH7F1m1023OOq8pHKKOKMomvJuicT+Uuv/B9NVICdxchLMs2ZzrVsS1hR1MbTutj5ibunj5xf9Ml+o4N52nsCVGH4Nj93IudqyJx6D7iLt5ugH3bMropYxhRs7AMwjaHLH3Pu9FCZp4vasY7wSsmHmXZxve8++Ms/pjjw3YxrmdlD81wgV7HtE30FT8/Cf1aCmR0EV4+1uTd/+cUW6UQmBpaPM4AGHXS2w4/H9U7WuEf4xbLK5d0atkv0miQM9NKAkEmnJ9x/1YDJrA0dNp/rOpoQw8Y45jK5iGwjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QVKpNJxetqpi6pNKYZXni9EBTawFhh2WfX+g+7uRwz8=;
 b=kEIcYFwJGp6uFyvBk2reYnPTKoRZ7fK/RxNVE+EFQq6BqckrU1lD3y/WcS7wayIDfQsq5z6UWO3SaWLPb3Wd7nepwfxcj9uBcbgYvA+nRjyEeLH5wg2dVsKLTZ+zbmqmqxbhyy3744fOQ0RC368NpylSCjSNs2asw/RUvtRjrK4sS2kLREjAxlcmz1EMzEB5cwNiCAuE+3xF7y8SuKwhMpBV09ae+nB3jWNurFREXjMecA9eENZzB/gjZIF35qXVc5Xk8IWp2kN3W8xY0gU5FU6zJqhHZULiINy9fVzovyNnEGTrep2NE9N37fbfmTCA9g9kVW/EjYcGa3q2SM+G3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QVKpNJxetqpi6pNKYZXni9EBTawFhh2WfX+g+7uRwz8=;
 b=FobsuYTdvQqhvcosoHE/ErxDww05WFNZWuAtKTSBA69wD3e8rDF4JGJaOkfzShJAEvdA0RVXybXsSwf+ZFq24pGAYhnCa8ohwDHjCVKwg16qHEPW3fxwNjMPbGwn4DCYdbupNNox5jJZuhoDjNlqmqlUMYrcFs6evnjvIJiltCz/4WtmoKg5Ed0nxrvaLZqH9kcZzG9S7vlDgOr3h+TmOTkxihGYt5RwhF7FCVbpOgMuXR00Sy9VkK3nbduy5Qm551R1lcyuwrIM72P4AY84kRh4QaRSFPPNBDRs0Skuf5R8wITZ4mqiHPz3xyghrMqGspj+MynISGAQBvvWRAXmFQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by CH1PPF931B95D07.namprd12.prod.outlook.com
 (2603:10b6:61f:fc00::619) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Tue, 8 Dec
 2026 05:06:55 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 05:06:55 +0000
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
Subject: Re: [PATCH v9 06/13] drm/tegra: dc: Add elements required by Tegra
 MIPI DBI
Date: Tue, 08 Dec 2026 14:06:51 +0900
Message-ID: <cGctDGiPQ5m2uM1d2ZwaSQ@nvidia.com>
In-Reply-To: <20261130114155.72920-7-clamor95@gmail.com>
References: <20261130114155.72920-1-clamor95@gmail.com>
 <20261130114155.72920-7-clamor95@gmail.com>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-ClientProxiedBy: OS3P301CA0032.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:604:21e::10) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|CH1PPF931B95D07:EE_
X-MS-Office365-Filtering-Correlation-Id: 80a5352d-12ba-4441-eb60-08df54e913ec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|10070799003|23010399003|376014|1800799024|7416014|921020|56012099006|10067099003|261102123227099003|261021121427099003|261028144727099003|261022105027099003|261021123027099003|261026140227099003|261009223027099003|18002099003|22082099003|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: ctgkvXnNPYnFDp9YO0Fu5IxqpwCD4Im8ATUb59Eexvjh3HyvfMT6IavmZF7A40jjCljbz47O/v+K7meACpjemlVLB3CKwfDimbZOu6pHR+1StLEaWysTroE26GsI4dNhB9sW1hllpbbQlCirEIQrh9yre43kBSGi5MOXGFL/iMJ7SxOmlvHVXrko/M34237tFExqjOY2xaNLf0F+6NiDUg08sE1ZC1dEsZN+D/acv3I5hH+19zc605Nhn/406R8uUECk217T67DJQkMIMqdk4ORhwEPrdLRTKGdlBBe8Y/k9S3QQoExDtviEfkIZfLXtW0J9z++vhR+DKUnFD7O1XA3bz3gjzuwsC5WstLbccGWz1N+FzX+7DN1tg9/S88/6EdwWFrOWiWY3G7pSIWn03AgWMyytAN0JbG1e+pKXfTF3hSV+FpovZYFRNHRxuKLn3GkDSFV8OXMHttVMpnx4+cgUxzyJjehfnhjikOagv9QMVnmzXVH0u8BWxJZ/i5UojPI5rt8ww+pNyG0xe2OJPNnnxcZRy5QJUvwVRvYihqBbj35wibUu6nt7+L11anK+yB7x7zY8d9Ee1xo0RZbwa3B83eI8TzR8T8+JwXNxUW2MZElqUoPtlGRWC/q6GTCovIrLaUBmuAzt3CKR1iqPffULOThPSz2vmeoJ9DoA1P8Hz5lIQR3DvyxXY1Ju/pnM7zNZW43lcYwCXWa3Ils1og==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(10070799003)(23010399003)(376014)(1800799024)(7416014)(921020)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261028144727099003)(261022105027099003)(261021123027099003)(261026140227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NEROb2lrZmQwQnJnY1ZRTnZBbHd3SDAyQWU2ZzBtUDZWR2dKRHRudk5rYmRl?=
 =?utf-8?B?Z2Y5cEt5UzhtQXAyR1o5WW1ycHY3OFNmWEVoVkNxbk8wZVNhTnZ2Q1h2R1g0?=
 =?utf-8?B?NDMvN2w3aE9ZTXRMTzA3U3B4TTNkWGhnZjZkV25tbnYzbGdlTlVPNjNUVlg3?=
 =?utf-8?B?MklHbzVMM3hKSnpoUHBpaWM1ckxoai9RUDdia1JwakgycURnSGlSTEpPdi9U?=
 =?utf-8?B?d05TcjRNczYwSkxsL0RKN0FERWZQMWN3RGl2UlU0aFdweHR3eUd2ZDY3UlJV?=
 =?utf-8?B?eWhpeVczREhVTnQwbWMyQnR4UStVYVVTeFFsSHRXSkliWmhxYTU1M2VPL0pI?=
 =?utf-8?B?VUNrRTNDWHZrZis1dkhCdFpDS3AzeFZYK0xscEk5cmFLaUdzWmhhQ1cxT0FV?=
 =?utf-8?B?VFhTR3JySmdGU3VscG5kaHZCVkpWckJkbkMvbjhjOGg1MkdRZkhRN0lKNDkr?=
 =?utf-8?B?czlKMGltZC9FaEwxaTNQYUNTcUp2SmhGdzlQYy92SFMvZVZGVGYybFM4SXor?=
 =?utf-8?B?N2QxYmFLS2NRV2laSlJWSEU5KzdSSC9zVy9jSnJYemJOc3lNcG4ybnJnSmZV?=
 =?utf-8?B?MEFybVN0dWtZNXluWUJwOHM0bHVsWVRZNVM0ZU5yMU1ENjBiNGpiSW9wREww?=
 =?utf-8?B?U2duaVlFTjR1SDAxd0RCMEUzY0YyUmtwWTB0bTU0b0pZb3VLSDFGWXBUOTRC?=
 =?utf-8?B?cDhoS3A5czJpbjltRjNwNFBDcUZzbkdSd1ZyU1VNblBURDlGSnA4MGlyUUpO?=
 =?utf-8?B?Q1U0T2RqblRHQnJZR0Q1RmJBTlRFcnpzV29XUDRSaHlTcUVHNmJucUpTV0Zr?=
 =?utf-8?B?clJWOHhpdjBCMFk5NlhFbVBuWDRxMFVQV04vendjWk1NOEl3cjdDckNUWnY1?=
 =?utf-8?B?RFNYcVVKUElmaWJ5SWI4djNzZitFdWhQZFdxWmFncDBoK1N2dTN5ODJ3M2J4?=
 =?utf-8?B?RlNJRGNCZGp2d1VKbG5wYVVMYmxBWFFuVnNIQldEc1krSG9xdDRlOUhJYTN6?=
 =?utf-8?B?Q2FxWHFmVHhpTmJNaDY5dHJMY0ZhV25jclF4cmtpVmo5NWJwSGtOVkFpUmUr?=
 =?utf-8?B?YkY4V0U5WTZwcXBxL01na2RucER4ZU1zaGloWFFOOW1KZjU5RWpqeGMySzh6?=
 =?utf-8?B?VHlpQjFNT3lBeWUxUFJEV1V0azdlVEdsc3VuMXFzbzk0ZzZhWjJCa01wWEdD?=
 =?utf-8?B?MnkrdUNyZVkrT1VFYzAzMi9MeXd5bFFmRGxGMUU4K3RTZXlLY25uYjhDZTVU?=
 =?utf-8?B?c3Zrd0ZBT0E5eHFQVzJLVGpNNlBJNExscXBJc21KamM5TU9HdWxNUDhOTmR6?=
 =?utf-8?B?QW9VRXJFNVBKNXlrNFh1aXR2RzA5dDkzRWhjaVNDeGdOek1XdXhUdDgxVjV0?=
 =?utf-8?B?N2U4Rlc5dGFYK1hJU0xmeGNaNiswaXBkbTBIZFg4bitTQ1R6VHFyZS96WFZS?=
 =?utf-8?B?TzlwYzQxbVo3TXg4Ymd0TnNaazFxVlVCZ2krdW5sVDgrUWx1b24rTnFZOTVO?=
 =?utf-8?B?VmNiU0ZNYkFRbW1YNWxBWnlOUVpoNWIvL3V1YTZ2VVpQN2N3ZDhxY0xnRi9D?=
 =?utf-8?B?dmR6dnd4K3lONW9RWSsyUkJuSlBPV2U1c2haYVFtaFlzVTN0SDk1T1JzOUZl?=
 =?utf-8?B?blNMeFNJdDJNUEV6bDAyYTJMMGl6YTQ5bkdJSEpSMmpPY2FlL3dHUXE1WTc3?=
 =?utf-8?B?c1U1TFlKdS9ISzZMTVdFZHFpb29LcHRXK1dQV3l5eGQ1dUhVVFF4cFRpVmh3?=
 =?utf-8?B?UUtWMlN5RkluZStGRFlCV2hSYVFDSTRxY1YxSFhsRjBUTWRlaXFIVk94WkRy?=
 =?utf-8?B?M3VybElwaUp6WGcvKzAvR3BxL2JjQ0J4ZmU1RzNkbHZTS2hRdlN1ZUVSSXUv?=
 =?utf-8?B?ZkdqYjVuYVhiSUdDd01zN2NRTVAyeVYwWHZ2Y2U0dWFTQTk5Y2FYNDYxSEM0?=
 =?utf-8?B?VE96bitXZmU3NzltcTlYMlYxR0hjaHFvZmNRQVVzOXFSSDhrQUxwR0lkVWpy?=
 =?utf-8?B?UUJyRU42TUd6YzFBQ1lKa0pMckRNWC8wR1dNcnoraWFiUmQvS3J1Z1pLMkpJ?=
 =?utf-8?B?dk5XQ1FTcVpLTjRQRzdDSEYvZTUxNm5rVVJEUkg5Um5hNXFRN0hCV2ZZaWxJ?=
 =?utf-8?B?NW45S0lQT3dWcUtMV3crN2dPYXFsaHVzN2Z6eUlLYno3d0pFejZrbnd1OXQw?=
 =?utf-8?B?WGxTeS9vVVArY2ZQS09OQWpndlpYY2twSDhicERwaDU5NURBVCs4VkxXSXpw?=
 =?utf-8?B?WitxdGtSUm95N045YnFzT296cGwrcENKYlYveFlCOG5ITEhkbmt4NDNxT3ht?=
 =?utf-8?B?c0p0M1k2RERSY2FLTXp3Mjhya0RqOWgxZytPNys2V2JwZHhqbUQ1ZENFY0Iv?=
 =?utf-8?Q?yZfzfhtYwvTKuVznmDGW9rgoFEUyHmAzsksT+GrAUHJ04?=
X-MS-Exchange-AntiSpam-MessageData-1: zyC0M/d+z1klOw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 80a5352d-12ba-4441-eb60-08df54e913ec
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 05:06:55.1806 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jEGhNACP3ZeqWgBb7eHyGyK3OZlfrINFgaIDP7XmYeX4V7qJ4nTM+pbmFeNFQlGPAh/KgPMJrO7Ry/NJkj1vFg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPF931B95D07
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Monday, November 30, 2026 8:41=E2=80=AFPM Svyatoslav Ryhel wrote:
> Add DC register definitions with additional fields in preparation for
> adding the 8-bit CPU interface (MIPI DBI). Perform some cleanups and
> alignments within the scope of this change.
>=20
> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> ---
>  drivers/gpu/drm/tegra/dc.h | 126 +++++++++++++++++++++++++++++++++----
>  1 file changed, 115 insertions(+), 11 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/tegra/dc.h b/drivers/gpu/drm/tegra/dc.h
> index 0cb0515968b35..9ff57969dd59b 100644
> --- a/drivers/gpu/drm/tegra/dc.h
> +++ b/drivers/gpu/drm/tegra/dc.h
> @@ -272,14 +272,82 @@ int tegra_dc_rgb_exit(struct tegra_dc *dc);
>  #define  DC_COM_CRC_CONTROL_WAIT (1 << 1)
>  #define  DC_COM_CRC_CONTROL_ENABLE (1 << 0)
>  #define DC_COM_CRC_CHECKSUM			0x301
> -#define DC_COM_PIN_OUTPUT_ENABLE(x) (0x302 + (x))
> -#define DC_COM_PIN_OUTPUT_POLARITY(x) (0x306 + (x))
> -#define LVS_OUTPUT_POLARITY_LOW (1 << 28)
> -#define LHS_OUTPUT_POLARITY_LOW (1 << 30)
> -#define DC_COM_PIN_OUTPUT_DATA(x) (0x30a + (x))
> -#define DC_COM_PIN_INPUT_ENABLE(x) (0x30e + (x))
> -#define DC_COM_PIN_INPUT_DATA(x) (0x312 + (x))
> -#define DC_COM_PIN_OUTPUT_SELECT(x) (0x314 + (x))
> +
> +#define DC_COM_PIN_OUTPUT_ENABLE(x)		(0x302 + (x))
> +#define DC_COM_PIN_OUTPUT_POLARITY(x)		(0x306 + (x))
> +#define LVS_OUTPUT_POLARITY_LOW			BIT(28)
> +#define LHS_OUTPUT_POLARITY_LOW			BIT(30)
> +#define DC_COM_PIN_OUTPUT_DATA(x)		(0x30a + (x))
> +#define DC_COM_PIN_INPUT_ENABLE(x)		(0x30e + (x))
> +#define PIN_REGISTER_INDEX(pin)			((pin) / 16)
> +#define PIN_SHIFT(pin)				(((pin) % 16) * 2)
> +#define PIN_POS(pin)				BIT(PIN_SHIFT(pin))
> +/* Pin unmask is 1 bit above position of the pin in the OUTPUT_DATA regi=
ster */
> +#define PIN_POS_UNMASK(pin)			BIT(PIN_SHIFT(pin) + 1)

I'd name these PIN_BIT (or PIN_VALUE_BIT) and PIN_UNMASK_BIT. POS sounds=20
like it could refer to the shift as well. Calling them _BIT will be=20
analogous to the BIT macro.

With that,

Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>

> +
> +#define DC_COM_PIN_INPUT_DATA(x)		(0x312 + (x))
> +
> +/*
> + * DC_COM_PIN_OUTPUT_SELECT(x) is a set of 7 registers that allow select=
ing
> + * one of 7 functions for each pin using 3 bits. Clearing all bits sets
> + * the pin to its primary function, while setting them to 1 configures i=
t
> + * as a GPIO output. Other functions are unique to each pin. For details=
,
> + * check "23.7.17 DC_COM_PIN_OUTPUT_SELECT0_0" in the Tegra30 TRM.
> + */
> +#define DC_COM_PIN_OUTPUT_SELECT(x)		(0x314 + (x))
> +#define PIN_OUTPUT_SELECT_MASK(x)		(0x7 << (x))
> +#define PIN_OUTPUT_SELECT_PRIM(x)		(0 << (x))
> +#define PIN_OUTPUT_SELECT_OUT(x)		(1 << (x))
> +#define PIN_OUTPUT_SELECT_F2(x)			(2 << (x))
> +#define PIN_OUTPUT_SELECT_F3(x)			(3 << (x))
> +#define PIN_OUTPUT_SELECT_F4(x)			(4 << (x))
> +#define PIN_OUTPUT_SELECT_F5(x)			(5 << (x))
> +#define PIN_OUTPUT_SELECT_F6(x)			(6 << (x))
> +#define PIN_OUTPUT_SELECT_F7(x)			(7 << (x))
> +
> +#define PIN_SELECT_REGISTER_INDEX(pin)		((pin) / 8)
> +#define PIN_SELECT_SHIFT(pin)			(((pin) % 8) * 4)
> +
> +#define PIN_LD0					0
> +#define PIN_LD1					1
> +#define PIN_LD2					2
> +#define PIN_LD3					3
> +#define PIN_LD4					4
> +#define PIN_LD5					5
> +#define PIN_LD6					6
> +#define PIN_LD7					7
> +#define PIN_LD8					8
> +#define PIN_LD9					9
> +#define PIN_LD10				10
> +#define PIN_LD11				11
> +#define PIN_LD12				12
> +#define PIN_LD13				13
> +#define PIN_LD14				14
> +#define PIN_LD15				15
> +#define PIN_LD16				16
> +#define PIN_LD17				17
> +#define PIN_LPW0				24
> +#define PIN_LPW1				25
> +#define PIN_LPW2				26
> +#define PIN_LSC0				28
> +#define PIN_LSC1				29
> +#define PIN_LVS					30
> +#define PIN_LHS					31
> +#define PIN_LHP0				32
> +#define PIN_LHP1				33
> +#define PIN_LHP2				34
> +#define PIN_LVP0				36
> +#define PIN_LVP1				37
> +#define PIN_LM0					40
> +#define PIN_LM1					41
> +#define PIN_LDI					42
> +#define PIN_LPP					43
> +#define PIN_LSCK				48
> +#define PIN_LSDA				49
> +#define PIN_LCSN				50
> +#define PIN_LDC					51
> +#define PIN_LSPI				52
> +#define PIN_LSDI				53
> =20
>  #define DC_COM_PIN_MISC_CONTROL			0x31b
>  #define DC_COM_PIN_PM0_CONTROL			0x31c
> @@ -303,9 +371,15 @@ int tegra_dc_rgb_exit(struct tegra_dc *dc);
>  #define  UNDERFLOW_REPORT_ENABLE (1 << 0)
> =20
>  #define DC_DISP_DISP_SIGNAL_OPTIONS0		0x400
> -#define H_PULSE0_ENABLE (1 <<  8)
> -#define H_PULSE1_ENABLE (1 << 10)
> -#define H_PULSE2_ENABLE (1 << 12)
> +#define H_PULSE0_ENABLE				BIT(8)
> +#define H_PULSE1_ENABLE				BIT(10)
> +#define H_PULSE2_ENABLE				BIT(12)
> +#define V_PULSE0_ENABLE				BIT(16)
> +#define V_PULSE1_ENABLE				BIT(18)
> +#define V_PULSE2_ENABLE				BIT(19)
> +#define V_PULSE3_ENABLE				BIT(20)
> +#define M0_ENABLE				BIT(24)
> +#define M1_ENABLE				BIT(26)
> =20
>  #define DC_DISP_DISP_SIGNAL_OPTIONS1		0x401
> =20
> @@ -456,6 +530,22 @@ int tegra_dc_rgb_exit(struct tegra_dc *dc);
>  #define DC_DISP_SHIFT_CLOCK_OPTIONS		0x431
>  #define  SC1_H_QUALIFIER_NONE	(1 << 16)
>  #define  SC0_H_QUALIFIER_NONE	(1 <<  0)
> +#define  SC0_H_QUALIFIER(x)			(((x) & 0x7) <<  0)
> +#define  SC1_H_QUALIFIER(x)			(((x) & 0x7) << 16)
> +#define  SC_H_QUALIFIER_DISABLE			0
> +#define  SC_H_QUALIFIER_NONE			1
> +#define  SC_H_QUALIFIER_HACTIVE			2
> +#define  SC_H_QUALIFIER_EXT_HACTIVE		3
> +#define  SC_H_QUALIFIER_HPULSE			4
> +#define  SC_H_QUALIFIER_EXT_HPULSE		5
> +#define  SC0_V_QUALIFIER(x)			(((x) & 0x7) <<  3)
> +#define  SC1_V_QUALIFIER(x)			(((x) & 0x7) <<  19)
> +#define  SC_V_QUALIFIER_NONE			0
> +#define  SC_V_QUALIFIER_RSVD			1
> +#define  SC_V_QUALIFIER_VACTIVE			2
> +#define  SC_V_QUALIFIER_EXT_VACTIVE		3
> +#define  SC_V_QUALIFIER_VPULSE			4
> +#define  SC_V_QUALIFIER_EXT_VPULSE		5
> =20
>  #define DC_DISP_DATA_ENABLE_OPTIONS		0x432
>  #define DE_SELECT_ACTIVE_BLANK  (0 << 0)
> @@ -493,6 +583,20 @@ int tegra_dc_rgb_exit(struct tegra_dc *dc);
>  #define DC_DISP_CURSOR_POSITION_NS		0x441
> =20
>  #define DC_DISP_INIT_SEQ_CONTROL		0x442
> +#define SEND_INIT_SEQUENCE			BIT(0)
> +#define INIT_SEQUENCE_MODE_SPI			BIT(1)
> +#define INIT_SEQUENCE_MODE_PLCD			0
> +#define INIT_SEQ_DC_SIGNAL_SHIFT		4
> +#define INIT_SEQ_DC_SIGNAL_MASK			(0x7 << INIT_SEQ_DC_SIGNAL_SHIFT)
> +#define NO_DC_SIGNAL				0
> +#define DC_SIGNAL_VSYNC				1
> +#define DC_SIGNAL_VPULSE0			2
> +#define DC_SIGNAL_VPULSE1			3
> +#define DC_SIGNAL_VPULSE2			4
> +#define DC_SIGNAL_VPULSE3			5
> +#define INIT_SEQ_DC_CONTROL_SHIFT		7
> +#define FRAME_INIT_SEQ_CYCLES_SHIFT		8
> +
>  #define DC_DISP_SPI_INIT_SEQ_DATA_A		0x443
>  #define DC_DISP_SPI_INIT_SEQ_DATA_B		0x444
>  #define DC_DISP_SPI_INIT_SEQ_DATA_C		0x445
> --=20
> 2.53.0
>=20
>=20



