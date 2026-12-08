Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 650AB606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 04:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=g+decrr/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BD95810E134;
	Tue,  8 Dec 2026 04:59:00 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013051.outbound.protection.outlook.com
 [40.93.201.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2862410E134
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 04:58:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O89SgtGo5tU9OEjgT+4nsuysiXFE6EcQT3nN/adaVxp7fRPMrnZbDMwwvDeIRGlJ1OPavWgdk7EYIuJMJj8sVoMnFY41YyLWjjD70kIdARv9TjDk1fw2G4QN6Bsrs9OrEv09R6oMUqKdI1ppDLc7p8eEqyjJCijX1R/iNcbWVlWYf+xWcstHHkuOL34lJi9WEXBvvTFX8DmissiYBMk9wSSybuf7k2jtTrXXFWfChW1VY0fgeybY+J1sXjTc7Xa2u/odIfyGaB6XceWIDqxIC9plRI2EynkFcwRuM+ytF5eUsymW5LgM+bo7BYB30nADA8iG8p6dLjbyby7jqpRXYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8sFBcEv5+rK+orGbjvwQOPL2tXEcbJbxf4vqm9E1kD8=;
 b=e3LQkniOzyo6PF0+JL1b0v8YBHpxUjL8jnR8qPs2tztYwGnSGLepfv5W1F7SdObZLI2Fad1qAwQXEfG825/v/b3WgG+83uXIAb/ImXxNj6ePbGqJVAdQ+KYcnxTQ80PYDz4nxV4bbnU3F9zBHMD3mGtWm+Mg+I4GlaXVW1broIZH4gk/sa4fO96CnFUu9pBMscvX0638KnI8+Rj9H+YtWv6njiIdyQq76mqkZnzNZS5CViwEEqYeojoe1TkJjqbSCNy0NPQ5vbacqHD9YtxqUb8NBaQeZGJS7D7+zqYehzPJKjdvk4kOrmmSUqrOrTgR+WGdeYUmk11p1oodPfyWWw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8sFBcEv5+rK+orGbjvwQOPL2tXEcbJbxf4vqm9E1kD8=;
 b=g+decrr/Mski7WO3ZUHYhQyzLstolWqYQQhiTFNGIhTmSk03hZQIEG+xqxA+elDP5bt0HtkF3GdR/PyHoHekYnjCKgz+cHUOnLlZ2HYEwGdovZRgQmmLp0I28HA3+D7T8xfxfMn4a9slcIPctRC7fV4lUieb1MT6KKnvcWgGRMHkBMiEloqT/dwANssrnJJ3fwGMiK+bun56DAII+RkiBntpUz44uSpd32ZzRTEo25D67pvlbiuVcVd8eNVLCS8rLh2xMjdUEmnubFfqEp/gcbzVEwH7ouXdGb8aPDJZpEWHxVkxo9zkx8q8O/M1XQowV4f+BBSrn7EJCQmGiZbfsA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by MW4PR12MB6921.namprd12.prod.outlook.com (2603:10b6:303:208::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 04:58:49 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 04:58:49 +0000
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
Subject: Re: [PATCH v9 04/13] drm/panel: panel-lg-lh400wv3: Convert to use
 MIPI DBI bus
Date: Tue, 08 Dec 2026 13:58:45 +0900
Message-ID: <JwzqBEBRSRiyHUaU5aJ4sg@nvidia.com>
In-Reply-To: <20261130114155.72920-5-clamor95@gmail.com>
References: <20261130114155.72920-1-clamor95@gmail.com>
 <20261130114155.72920-5-clamor95@gmail.com>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-ClientProxiedBy: OSTP286CA0035.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:224::20) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|MW4PR12MB6921:EE_
X-MS-Office365-Filtering-Correlation-Id: d99fe616-6e7b-4c4f-e3fb-08df54e7f284
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|10070799003|23010399003|366016|7416014|376014|18002099003|22082099003|921020|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022113327099003|261021123027099003|261021121427099003|261022075727099003|261102123227099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: l2MNUoUtX5UtRfGQezyZCroXaBa2AWQ884rLHRm2p+4C9AVZn01uVWbpuZZ+qf41rvfFuwif/+oYPT/3W2cL9qZhA6W4JVppt1I4iyscPwDG3hBKlYNYWqFtRBm3XhHk4lTmEss37fsDs93aQjlDzGdImW/ETUUMScD3oyC3/n0e0m81YLJn+reGadPPwbywBgvj7wP5sqcMg4jZxqKR1+J9veJZGTa81zpt4Wpc5eSWBidbQPGXLsTahmg2AZat/WaicYz0fMeG7AZudawKWuLhiAXSS/e6YLeSn1wr4wzLHdqVVz0eFa1DvNUrYaScnrmFf3EwXwBDupkZYp+9U/Rbl/PyNg9rAVvcNdUEHdcgEAX8I8sQ5jXiGczx611ACZDTFMPOayifCDKdIA9gl0BMJARCQPO5DRHSSM051Ojwzmya+FxW7OSOsZaS+A9JXUtHD/LXp/RHAL1u82v/XnvW9XyUTHbBs0Q1Mm4nIsXmIJuZKRAaQDbWQmPgXWsUdHPoHuiEVb/MPdFrnyudFYyz1nAI1Nje8atyOf/7tc0quLKWgHgS/LrEBoatJRB7TueNU5liDb/imEnoCstHhwMf3yFuTtIQpu6P0F4GF3ZW/iRS1PGYcYADkD2UP5kmXWCrRt/vakmz6YQ157tJzIYdv0jJr8AJ99SVyMFujMxjv08J9xz6TBrWFRqpQmg9LvfFr5sqLRTwao7EuGbvbg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(10070799003)(23010399003)(366016)(7416014)(376014)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022113327099003)(261021123027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RnBjalovam11QitBMmZvbTRWN1NURjhNaU1Lb2VKQnI0Ti9pK3pveVptK3Nr?=
 =?utf-8?B?WXZYVHQ2eDdjVkdpVDRDNkNWRVdvUTJ5QlN4S3Y1c2xubk4vZTdiaks5WC84?=
 =?utf-8?B?UHRxTG1jVEg2b2NOcDlPMlFQdUd2WE1rS2hYckw4Vk9hcTFGVTlIZnIrWmFn?=
 =?utf-8?B?Y3R1N0UveGljV2ExcEk4NFVjOTNnNUpDcmcwbnV2MlRKa2lNUVNlRXc1NFdj?=
 =?utf-8?B?aFJLcEVPNVlrd25SOHQ1M01MZWNxRTdZc1E3ZGt0YzFqSUkreTJYY1BQTitN?=
 =?utf-8?B?Y3UwL1YzanN3V203QmYyZ1dSWVA5cDZoUnl4Wjc3ODlqd2VzZGx5UmgvSUVr?=
 =?utf-8?B?ZnJpM21RRlpiTXY1K1MrcWVDOXdMQnFvK0RCRkZYR2Y4MGVTVDhyQThBZEpQ?=
 =?utf-8?B?TGdqVnEzU2NtMFl6Smd0ek5iaXhQT1pWV2J5UTNwYTBhM0h6Qjh0bnBSS0VX?=
 =?utf-8?B?QnFYa0ZMSW9uL2tIWmRSWHF3TGlvSjQwQ2R4SG1rZWFIYkxXSUl0dXdPTTh6?=
 =?utf-8?B?Y2hMdkwrRFd4RjJYMzZWOGxxQUNhNHJscHdMZENBelRJUTVMZEJmVmpQL1Ja?=
 =?utf-8?B?blp6ZHNoeXhEOUJ4NHhXaG9lRDN5TkVqZDZnTlVnbXkyZzFZWDBTZ3BrQnF3?=
 =?utf-8?B?ZngxRVNrM1dSTG8ydW9hSkRhbkdRNGpHTjNaL2ZTS3AxdTcvWDN4QW9KSFE5?=
 =?utf-8?B?bklwK2l1VTZNeThObXdncVFsbVVwTUljUkFXbDBWb3Y4bjJKcWh5S3BpWU14?=
 =?utf-8?B?TXJ4UlpORDdXWXVaYmY4THNLV1h2YllKUUk3QUczMGhMU01oalZlUTFEc0FW?=
 =?utf-8?B?QlNVcElBVW9aM2M2cW1RWFk1dXBuMUEvSmNXWkVJQjFoRzZqeDRVYlpKL2M0?=
 =?utf-8?B?WlVXaEpBNnFYV0pja2FCam1IVHhTeWlFZVlrZHNOQ3pya1dGcmJtUW9FNm9N?=
 =?utf-8?B?SWxudHRYc3VHandxUUJLSmFmWTRSZzVKQlJLSFBRZkhVTHFhcXVYSlVDR3Bz?=
 =?utf-8?B?elUyR2c5VnBWcjZ5S1U2ZUdxcm9LU3RuUHZzd3I2aE5QNFVUdHhBcW5ramU2?=
 =?utf-8?B?aExBV09iOCttdE9WV2JQaFRkNEVEL1o1R2tuclVCaGxOenRySWsyZ2tHaE9J?=
 =?utf-8?B?cE1ydWlBOTFwbCs2VnFXVFQzYkZIdnBSeGdpaW1zYyszMEtoYnhCdEJFRVJa?=
 =?utf-8?B?R2xrZ0hOZGhSK043bzZKN1Q2eWFtS3lsS2t4eGpEZlJta09mdmQ4WE1WaS96?=
 =?utf-8?B?MmxMVVZjTzBDNjNMak83T3dPKzcwK1BEdHQrTTA3YmdjVFdMZlVwbmZWWHhw?=
 =?utf-8?B?NFpoMCt2SGdoc0JXWnladXd6SVBXaGZtUVpIRzJTaGYwL0ZORVBpeGVHL0E5?=
 =?utf-8?B?NDJuNzZpc0p4ZzdyUzB2bk4wYzJjc3RWWlRxK2YyZkNoOTlicTJjTzlKYlRk?=
 =?utf-8?B?UVYyQUpBLzRPMTc5NkFlZGd3cmdXWWc0cFZKU1JZUmh1OWxjTXdrcTJvVU5q?=
 =?utf-8?B?ZEFqYjIySHRBNVRpNXlGdDdHUFg5NCtqdnVWQlhjRkk1c045TXNDM1N4dytw?=
 =?utf-8?B?d2JoWDBmM3hiaXJvQ3RHQzQwV0VYR2t6T2hCaDBidjlUY3NyL3ZJUW5nL29V?=
 =?utf-8?B?N0dqeUtUa1FjMTV4Z0JDb2kzTm13UHJNRkU5QWIxOC8vbWZ4dW4yTW84TlU5?=
 =?utf-8?B?aUI1MXUyYkExL0grcU5iZzlsdithSDRjS01pTHJ6QkIrUGs5OEJhUk5SV282?=
 =?utf-8?B?S0RGalNXdFdIRmZIVzg3Z3QvRVhsQ2pQT2Z3Q1BHOURUL08rM0RoRUdoc1JJ?=
 =?utf-8?B?bTYzemJyVi80QUx2aElBS2ZwMGZValNxOU1FRjRPTGF0dmJvQ1pET2N2YUJq?=
 =?utf-8?B?Y3pHZ29xcUx5SEVGWVJScHRUdmdNUHJzWVNWa2w5d1NXaTdJT09MeU95Umwv?=
 =?utf-8?B?cGJwVk9rdlNVb0NVeXB3N01tZUhsTGJmTGZ0YmJyaWF5WHdqRUJ1S0lETG9a?=
 =?utf-8?B?a1NYTzZmSnpCQmRISUNVREN6aEE2SldBMEMzNC9qbmprbUYyaExFdlQyMW93?=
 =?utf-8?B?VGNseFdkOUR1OGJDbXo5ejY5WllBWVNBZ1JwOUZJMitkcy9EWlJsbUpnU1Jy?=
 =?utf-8?B?dVJjWFQzL1pyckxiRGJyMXpUaUhXQkFGVFpIUkM2MlV2UzFPbzdKMDI1akJX?=
 =?utf-8?B?QVZlY002V2xoY2FRMEphZjF2UTBhNmlzOFFQODAyV3cvQXZCaGdXd1FBMUp5?=
 =?utf-8?B?VS8wc1VPNjZ2MHRYNmxoTG1hTTh0SU5aRlpCVG1Xb09WUVlRQy9IaGh5RTJH?=
 =?utf-8?B?dnFSZDNGcUVacHl6Q2dROVplcmFzWVdHZXN2YXMzN0lSdjA5Z1NSWE03T3Fa?=
 =?utf-8?Q?dCTwqVyeAOTAVBc/CVLo1+5MDFM6djx59w5bQ3mKps3qy?=
X-MS-Exchange-AntiSpam-MessageData-1: isaohaJ752YFIQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d99fe616-6e7b-4c4f-e3fb-08df54e7f284
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 04:58:49.5151 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ePUSPozJFiL2bOnQshQPx749N41usy6CWOnEkPc10M4a7sSyXlPZj18FYmckpcICWq014IRGrFQRVNkT8Udf9w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6921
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
> Switch from a generic platform driver to a dedicated MIPI DBI Type B
> driver.
>=20
> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> ---
>  drivers/gpu/drm/panel/panel-lg-lh400wv3.c | 34 ++++++++++-------------
>  1 file changed, 15 insertions(+), 19 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c b/drivers/gpu/drm/=
panel/panel-lg-lh400wv3.c
> index 557bcb6f2ca70..6fe9654a7c3e8 100644
> --- a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
> +++ b/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
> @@ -6,16 +6,14 @@
>  #include <linux/gpio/consumer.h>
>  #include <linux/media-bus-format.h>
>  #include <linux/module.h>
> -#include <linux/of_platform.h>
> -#include <linux/platform_device.h>
> -#include <linux/property.h>
> +#include <linux/of.h>
>  #include <linux/regulator/consumer.h>
> =20
>  #include <video/mipi_display.h>
> =20
>  #include <drm/drm_mipi_dbi.h>
> +#include <drm/drm_mipi_dbi_bus.h>
>  #include <drm/drm_modes.h>
> -#include <drm/drm_of.h>
>  #include <drm/drm_panel.h>
>  #include <drm/drm_probe_helper.h>
> =20
> @@ -25,7 +23,7 @@ static const struct regulator_bulk_data lg_lh400wv3_sup=
plies[] =3D {
> =20
>  struct lg_lh400wv3 {
>  	struct drm_panel panel;
> -	struct mipi_dbi *dbi;
> +	struct mipi_dbi_device *dbidev;
> =20
>  	struct regulator_bulk_data *supplies;
>  	struct gpio_desc *reset_gpio;
> @@ -40,9 +38,10 @@ static inline struct lg_lh400wv3 *to_lg_lh400wv3(struc=
t drm_panel *panel)
>  ({ \
>  	const u8 d[] =3D { seq }; \
>  	struct drm_panel *panel =3D &(priv)->panel; \
> +	struct mipi_dbi_device *dbidev =3D (priv)->dbidev; \
>  	struct device *dev =3D panel->dev; \
>  	int ret; \
> -	ret =3D mipi_dbi_command_stackbuf((priv)->dbi, cmd, d, ARRAY_SIZE(d)); =
\
> +	ret =3D mipi_dbi_command_stackbuf((dbidev)->dbi, cmd, d, ARRAY_SIZE(d))=
; \
>  	if (ret) \
>  		dev_err_ratelimited(dev, "error %d when sending command %#02x\n", ret,=
 cmd); \
>  	ret; \
> @@ -54,10 +53,6 @@ static int lg_lh400wv3_prepare(struct drm_panel *panel=
)
>  	struct device *dev =3D panel->dev;
>  	int ret;
> =20
> -	priv->dbi =3D dev_get_drvdata(dev->parent);
> -	if (!priv->dbi)
> -		return -ENODEV;
> -
>  	gpiod_set_value_cansleep(priv->reset_gpio, 1);
> =20
>  	ret =3D regulator_bulk_enable(ARRAY_SIZE(lg_lh400wv3_supplies), priv->s=
upplies);
> @@ -73,7 +68,7 @@ static int lg_lh400wv3_prepare(struct drm_panel *panel)
>  	usleep_range(10000, 11000);
> =20
>  	return 0;
> -};
> +}
> =20
>  static int lg_lh400wv3_enable(struct drm_panel *panel)
>  {
> @@ -129,7 +124,7 @@ static int lg_lh400wv3_disable(struct drm_panel *pane=
l)
>  	usleep_range(10000, 11000);
> =20
>  	return 0;
> -};
> +}
> =20
>  static int lg_lh400wv3_unprepare(struct drm_panel *panel)
>  {
> @@ -182,9 +177,9 @@ static const struct drm_panel_funcs lg_lh400wv3_panel=
_funcs =3D {
>  	.get_modes =3D lg_lh400wv3_get_modes,
>  };
> =20
> -static int lg_lh400wv3_probe(struct platform_device *pdev)
> +static int lg_lh400wv3_probe(struct mipi_dbi_device *dbidev)
>  {
> -	struct device *dev =3D &pdev->dev;
> +	struct device *dev =3D &dbidev->dev;
>  	struct lg_lh400wv3 *priv;
>  	int ret;
> =20
> @@ -203,6 +198,9 @@ static int lg_lh400wv3_probe(struct platform_device *=
pdev)
>  		return dev_err_probe(dev, PTR_ERR(priv->reset_gpio),
>  				     "Failed to get reset gpio\n");
> =20
> +	priv->dbidev =3D dbidev;
> +	mipi_dbi_set_drvdata(dbidev, priv);
> +
>  	ret =3D drm_panel_of_backlight(&priv->panel);
>  	if (ret)
>  		return dev_err_probe(dev, ret, "Failed to get backlight\n");
> @@ -211,9 +209,7 @@ static int lg_lh400wv3_probe(struct platform_device *=
pdev)
>  	if (ret)
>  		return dev_err_probe(dev, ret, "Failed to add panel\n");
> =20
> -	platform_set_drvdata(pdev, priv);
> -
> -	return 0;
> +	return devm_mipi_dbi_attach(dev, dbidev);
>  }
> =20
>  static const struct of_device_id lg_lh400wv3_of_match[] =3D {
> @@ -222,14 +218,14 @@ static const struct of_device_id lg_lh400wv3_of_mat=
ch[] =3D {
>  };
>  MODULE_DEVICE_TABLE(of, lg_lh400wv3_of_match);
> =20
> -static struct platform_driver lg_lh400wv3_driver =3D {
> +static struct mipi_dbi_driver lg_lh400wv3_driver =3D {
>  	.driver =3D {
>  		.name =3D "panel-lg-lh400wv3",
>  		.of_match_table =3D lg_lh400wv3_of_match,
>  	},
>  	.probe =3D lg_lh400wv3_probe,
>  };
> -module_platform_driver(lg_lh400wv3_driver);
> +module_mipi_dbi_driver(lg_lh400wv3_driver);
> =20
>  MODULE_AUTHOR("Svyatoslav Ryhel <clamor95@gmail.com>");
>  MODULE_DESCRIPTION("LG LH400WV3-SD04 MIPI DBI Type B panel driver");
> --=20
> 2.53.0
>=20
>=20

Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>



