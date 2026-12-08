Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A70606A69A
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 05:16:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lEHiP2z0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE2C510E970;
	Tue,  8 Dec 2026 05:16:17 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011032.outbound.protection.outlook.com [52.101.57.32])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 350D410E054
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 05:16:11 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ODZ1/2Lqy/xD3SY8oXZ9enB/InzKBF4WvzawHEoV3IcYl0feQuc+cr64ZUJfW4maQFtbcl5l6D6eBUSViNZBQKBVOlw2R4hwo+Vunl2dBs3dRyvdFBPvC70BCnYiHZaf020WJfht7Ia61Zet2nFYF2Pad7dm5G9mw+YvNyK0ZlEC4NzE0xrLwlhNEp3876OgAU5JYu8p6x4S9vFZppe5TVEkTPExXECunG446CfENNrlqhTQBTByJQBoHDPJA8BBYbM3ZeSXxoBhKyo/LtdcAQiZBnao0R0gN/Vb/0rCWWf5DWU+W/3NO4Cv+jdTenmoxPbM4ZMiCJcRVXy8c/68oQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V9+ASqtRs5URN5urHJ0Eoi4/2k9mI64y2wp9ANhncho=;
 b=ftAASM+bV+oJ9CiDgdXFIp2KG+9MGsVEEsGEssfVNYGZjInX0GNd/AVE+f6u85QhHesAQQs0FAv5CIcq6pnF0z+10yYP/0+nM++iPBDAPpPEVEy8JOHUdPtcImh7t+GIHbmJkR1Tei3SPXtHOQ56meYzOtow8wwn3hjPIHQ9sd8clzv4Nvfuydxg8k0orWoigjfwBs7ac3vxqYz3tOL7IEewrBA1qldA7xwujGGbQqrafrIiLTvTlq9iN1V7Ih8ZVHPyjOBBOzsQDVQ6Kgw9KijQpsiLORayz7dbN1r2Rcu9x80RX6BHgZ4BJBd+/yG0aLp33iELgvCA+s0z/HLfgw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V9+ASqtRs5URN5urHJ0Eoi4/2k9mI64y2wp9ANhncho=;
 b=lEHiP2z0JAaAjn7FCOaWJ85mrdcluo7BKEUbyOt2ckDKyUR8o1ZPK1qiCEjROG+A/1Hhp8xSu6/hjhtEg4T/vpfX4W2Mc7RNJ5ZU+dN32Bk1hVD3p6SdbS3LqeTmmVckWtAsTu+20aKFOS7IsLGwVtt3t12DMf3fp72IocoVEmXPR0YlBST4Zay6UjRLNuyU2BhC/xgIfh0tfxsiohZ6PzdvcKblgZd4uDdCcbfimyW3mkqeIXCGvBVuEN6YK+FV7CG2sbGHanBGPG0fFSD1J/yE3X35FzwMfi5caSNehzxaTCbzcW7NMH7AMf19jILClDZrcyp4ecYc7S30t8iw7Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by DS0PR12MB999312.namprd12.prod.outlook.com (2603:10b6:8:42c::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Tue, 8 Dec
 2026 05:16:04 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 05:15:58 +0000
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
Subject: Re: [PATCH v9 11/13] drm/tegra: rgb: Parameterize configuration based
 on bus flags and DT property
Date: Tue, 08 Dec 2026 14:15:53 +0900
Message-ID: <aOoe_WevR6m2kIEhWhS3sg@nvidia.com>
In-Reply-To: <20261130114155.72920-12-clamor95@gmail.com>
References: <20261130114155.72920-1-clamor95@gmail.com>
 <20261130114155.72920-12-clamor95@gmail.com>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-ClientProxiedBy: OS3P286CA0030.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:1f4::13) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|DS0PR12MB999312:EE_
X-MS-Office365-Filtering-Correlation-Id: c4697354-6d93-4f62-7025-08df54ea5795
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|376014|366016|1800799024|7416014|23010399003|4143699003|11063799006|6133799003|261009223027099003|3023799007|921020|22082099003|18002099003|56012099006|261022075727099003|261021121427099003|261021123027099003|261026140227099003|261102123227099003|261028144727099003|261022105027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: tN3sLOPeypXJ50WQndT7uUe1E/T2UQagmjsXR24so3VN7nAIzuksa42yvrtxiR+r/M+YBEwrxjwC38GE85y6LLZClt2dDKJaGkMZADE1X2xzVTY+axLkgrK4L9zWhcXyjj3mJEor7JH1/tg6oa5V+COOmV5DGaKRSMVCFZ7wfMPaNx3bvkxEfrivKst7cBQgkJMU01XNwhVv/Xn9V/V/mT9WFuVM3+Ud4wPUw4atubfu0Hh/ByXps0T8KlLwZ2Pdy4GNh/qv4A6kQ7ZxO4z9kht0bnRNz1pDT5+hDnflmd9qnECEypgwoNQdDTu6rJTg2Htt8NiTrec5M42RC0A9xKlJZvmobdvhkVcfcv7ozho5dpMDKKgES9KCNNi1BpqhgxuVLGwxnns9RrFiETzpX+EDS5zPRNnh7lXJzYd3DoUHbFdpM/4JS+cGhGmtepAx4hElTCW9vRKPuBVy8s1UAwJ0bip1BUfqkxvMXbd5T2ke0Q+Azv5rPoDUb6mQffyRB3MKC/1D5kS2iY9XPQBlOWQzaUYws/Ym4YGMFCfaNngC9xPAcV/fwgbABQM9fvg24zRHs4J9gnLoTR+a7f5PNx1+RGiPyrn+4PFIWCC/Qwng2RT+DwFBpy5jBIYYWueH9MvyeHf9npJ1Cv7M5S5SsL7Xzsl11lwDil0Yf7qHWhxTXz5K+VkU1ylbH+5Uom3HZKcEhJqRoAkxKxQlPyotcg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(376014)(366016)(1800799024)(7416014)(23010399003)(4143699003)(11063799006)(6133799003)(261009223027099003)(3023799007)(921020)(22082099003)(18002099003)(56012099006)(261022075727099003)(261021121427099003)(261021123027099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cVkxdXBEZFVUTFFCYWpEcndBanNTZ2FaeHQ2aXBwc3AyRWZ3ck9QMWJTN3FP?=
 =?utf-8?B?TGNycGhXSWdvU0JlZnFzQm1tMy9WdHo4S0UvREZQN01pTmQ4VEFtc2srZ24y?=
 =?utf-8?B?NGRPZVRzQWkreHh3UlFUY3FPQnlJd3hhWTZ2aDJMMTJZYXFiZ2FoUUJRd0tU?=
 =?utf-8?B?cXl2VmxiOUp3cWREMjFvWHRueUJnd3lkYmozd242V3N2cE5IR3hwYytUSFJF?=
 =?utf-8?B?UmR1Rk9WRUV0cW51WStwQzRXU0tjSGZvVEdLczhaYU04RWhiNDFoY1ZQV05Q?=
 =?utf-8?B?VG44WFc2VEE1MnhTY0UxTnBlQXlveEp2UVpYQU1ERVRaK2s1MzVCZjl4eEll?=
 =?utf-8?B?L1lRWUZqdFBiZFhvZ2hSWlE2MTkwc1BlNkw0NHVNUVlaZHY3Mnpid0hzc2cw?=
 =?utf-8?B?QjJxOE5yY3dSNmdvZFZsRFNJS1FUWkJGblhXM1FBbWYvRHEzWjNmY29TZ1Ri?=
 =?utf-8?B?bUZzUUVoVXVYa0VhK2VyNjRvWWc4QjNGSWpKT1BBSVExMXBDQ3FVK0YreHhD?=
 =?utf-8?B?bG40eVFaMTI4RmlmRkNLdUp5TzdBVmprejlOVWo4Z3RIN21mUHpBakF1RzBx?=
 =?utf-8?B?dFFlVy9EZk12ajE0ZDVVNzAveGNIaVR0Vi9sM0hOYStMQ2Q2aTc0L3lzS1Nt?=
 =?utf-8?B?ZVJIN1JTYUhHaktsTDJYVmZQbXREYkpneG1tVmw0L1VyeVJ2OWF0RExoREFz?=
 =?utf-8?B?YkxYUDZxUkp5OTR0d1dxckdiTDJXeU9EZDNiblppNW90ODZUamlvTDdFNzZE?=
 =?utf-8?B?ck8vZE1Sd3NVMWZDSFUyRjh1b2VBcE1XeS9Majl3MHJvTVZjT3BkYVlRaEE2?=
 =?utf-8?B?VUR3VGhWZlBBK25jaU5VVThER3RHeXdaNllxbmpHWi84Kzh3ZUdKSFlZSUxS?=
 =?utf-8?B?YUFGbFRpV25Gb1JnK3ZQWFE5bXU5L0NjajloWnlrRDRYcldHTUo1RWd3eHZM?=
 =?utf-8?B?b3NQMFJzRnNFU1RLTjdnQVZlaE9GQ0cwanF5Kzcvd0hiR09pc2R6K3hyOU1S?=
 =?utf-8?B?TDFySzZ2N0xTQllPb2crVDA4WjQvR2ZsRG1tSmc3d2x4MFptcjM0Y2dudXdQ?=
 =?utf-8?B?emlrUnFzNDBuVG80cjFnZHA0QXVicE45cllaaFVPbndLQ2NmUkw4N0dHSEVN?=
 =?utf-8?B?Wmg0MW0xeXdPS1lFV0k4eGtGQ0xuZERwVEZZNWNHYXhLeFd5anoyT0J5WUcy?=
 =?utf-8?B?cVRVSkZ1Ry9hT25NUnE3UkRoQlJZcjJhTjN4a2VGelV1VC93Zm5CaWNhSnp3?=
 =?utf-8?B?cFhna0VaMS9meU9vQjA0UnBPSUNQcWtjOFN1ellCTzdoLysvOGl1OUdSTlJN?=
 =?utf-8?B?OG91VXcxODNpNEZnTld0NDkwemxOb0F2NVA0YzBOSTlzMUZnd25menlNVTc0?=
 =?utf-8?B?MlBYUjJhMmJxQloydm5FL0pObjBrek43eWlOYzNiU3JwdEl0NmRGMkQrOUpw?=
 =?utf-8?B?dE8yMVpOYVJ6dUxuMGh2SEU3UmwzSGMxbDkvSy9NQkNaN2Y4Z1MvZm0xOHov?=
 =?utf-8?B?K3E0bnU2TWsrREg3RG1jU2xMdGdpSTg0UXNkU3gzeE1SNkpMRVRPT3BVMytT?=
 =?utf-8?B?N2ZWRnovbXl6VXJnWjIzdVUyT0ptVHJ1Z1V6NUlkdGdYWGdyR2RYMXNpRGd0?=
 =?utf-8?B?eXFCZE4vVkVwS0RZZ3kydWpTdVdKbWRTd2pMbEdLanU1QWhuWXBxVU1XU01s?=
 =?utf-8?B?MmVTWU9vQm93M1ovYjBnQkdUSWFjQk9DVVNUZDhKa0grcXg4dHJuYzhiZkFq?=
 =?utf-8?B?SmVQL1Z1bmNKWTRrUmk2Qy9KaGpuRllNUUdLS0llNVZUODZzSVRCOTlBOSti?=
 =?utf-8?B?ajdoWDQxWW1tMEVXaHM4UXhQK1Q1cUZ4T25QeXVtMnlURTVveUpDck5GUjg2?=
 =?utf-8?B?SkUzUURVRWdNODF2a3c1N21rcUhxRFlHMktySThSN3lXUU9EZk5XcWcyaXdt?=
 =?utf-8?B?cSsyaEVDOWg3KzA3dzhWa0lQbnpkUWdNSHIxeW1lOWM0andtOVFkUkV2OVpJ?=
 =?utf-8?B?VTZwVjVSU284UEk5TnBzY0dMNGJZQlJ1clg3VWFCVXdGU0pTLzk2Y2habERV?=
 =?utf-8?B?blpyZ1VoaE8xaEZnV2RqSWFXRzRIVzA4NG5hbVhjNk9qV3ZHUVQrcm0ycWtQ?=
 =?utf-8?B?L2prOS8vNXY1RWN4QVI4RU9rckJpOEM1R1djNzg0MVErVlZ3dDVJTHpyVElu?=
 =?utf-8?B?RXBjQkg2cEdXcVJ2VkNXZElnc1dIZ2ZRQUsvOVdZVldWdzhBNmNpVlZlTTdF?=
 =?utf-8?B?RjhMODBBZzlrZEpZUnRmU1U0dEZYOG1lQ1lFUDg1ZW83VG9KQytGSVUrYXdw?=
 =?utf-8?B?Q1J3RUlwbWd5S200dytXdFY4Y2VJdzZicFlLV3U4MTdGY1NBalhUNDRPUGh4?=
 =?utf-8?Q?wrHhWDxT7oTHIebwOra/M9vjQRM4VV3fmnT7adzBX6VwM?=
X-MS-Exchange-AntiSpam-MessageData-1: ORVUFnM2EPEFKw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c4697354-6d93-4f62-7025-08df54ea5795
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 05:15:58.0506 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pErf0BQZXzp/Uss6QNmVLKc7eljHH6yzXY+Mgkehel1ZzD30mNWIr6jYaVplLt78rR1yVhpwH0Qo4KW+5qajdg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB999312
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
> Parameterize configuration based on bus flags passed from the bridge or
> panel. The supported flags now include pixel clock polarity and display
> enable (DE) polarity. In addition, the panel wiring type is adjustable
> via a Device Tree property.
>=20
> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> ---
>  drivers/gpu/drm/tegra/rgb.c | 43 +++++++++++++++++++++++++++++++++----
>  1 file changed, 39 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/tegra/rgb.c b/drivers/gpu/drm/tegra/rgb.c
> index d48d498068ac8..c311f4e2c44bb 100644
> --- a/drivers/gpu/drm/tegra/rgb.c
> +++ b/drivers/gpu/drm/tegra/rgb.c
> @@ -5,6 +5,7 @@
>   */
> =20
>  #include <linux/clk.h>
> +#include <linux/media-bus-format.h>
>  #include <linux/of.h>
> =20
>  #include <drm/drm_atomic_helper.h>
> @@ -24,6 +25,8 @@ struct tegra_rgb {
>  	struct clk *pll_d2_out0;
>  	struct clk *clk_parent;
>  	struct clk *clk;
> +
> +	bool has_contiguous_rgb_pins;
>  };
> =20
>  static inline struct tegra_rgb *to_rgb(struct tegra_output *output)
> @@ -106,6 +109,7 @@ static void tegra_rgb_encoder_enable(struct drm_encod=
er *encoder,
>  	struct tegra_output *output =3D encoder_to_output(encoder);
>  	struct tegra_rgb *rgb =3D to_rgb(output);
>  	struct drm_connector_state *conn_state;
> +	struct drm_bridge_state *bridge_state;
>  	struct drm_crtc_state *crtc_state;
>  	struct drm_connector *connector;
>  	struct drm_display_mode *mode;
> @@ -117,12 +121,20 @@ static void tegra_rgb_encoder_enable(struct drm_enc=
oder *encoder,
>  	crtc_state =3D drm_atomic_get_new_crtc_state(state, conn_state->crtc);
>  	mode =3D &crtc_state->adjusted_mode;
> =20
> +	/* Get but flags from the bridge state. */
> +	bridge_state =3D drm_atomic_get_new_bridge_state(state, output->bridge)=
;
> +	if (bridge_state)
> +		bus_flags =3D bridge_state->input_bus_cfg.flags;
> +	else
> +		bus_flags =3D DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE |
> +			    DRM_BUS_FLAG_DE_HIGH;

As Sashiko noted, the SAMPLE_POSEDGE flag needs to be OR'ed to the=20
bus_flags also if bridge_state is not NULL but does not specify any=20
PIXDATA_SAMPLE_* flag.

It might be better to do this in tegra_rgb_encoder_atomic_check?

tegra_dbi_atomic_check also has a similar issue where it only applies=20
default FLAG_PHSYNC and FLAG_PVSYNC if the input bus flags have no flags=20
set at all - i.e. a case where some flags are set but the HSYNC/VSYNC=20
flags are not set doesn't get any default.

> +
>  	tegra_dc_write_regs(rgb->dc, rgb_enable, ARRAY_SIZE(rgb_enable));
> =20
>  	value =3D DE_SELECT_ACTIVE | DE_CONTROL_NORMAL;
>  	tegra_dc_writel(rgb->dc, value, DC_DISP_DATA_ENABLE_OPTIONS);
> =20
> -	/* configure H- and V-sync signal polarities */
> +	/* configure H- and V-sync and pixel clock signal polarities */
>  	value =3D tegra_dc_readl(rgb->dc, DC_COM_PIN_OUTPUT_POLARITY(1));
> =20
>  	if (mode->flags & DRM_MODE_FLAG_NHSYNC)
> @@ -135,11 +147,31 @@ static void tegra_rgb_encoder_enable(struct drm_enc=
oder *encoder,
>  	else
>  		value &=3D ~LVS_OUTPUT_POLARITY_LOW;
> =20
> +	if (bus_flags & DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE)
> +		value |=3D PIN_POS(PIN_LSC0);
> +	else
> +		value &=3D ~PIN_POS(PIN_LSC0);
> +
>  	tegra_dc_writel(rgb->dc, value, DC_COM_PIN_OUTPUT_POLARITY(1));
> =20
> -	/* XXX: parameterize? */
> -	value =3D DISP_DATA_FORMAT_DF1P1C | DISP_ALIGNMENT_MSB |
> -		DISP_ORDER_RED_BLUE;
> +	/* configure DE signal polarities */
> +	value =3D tegra_dc_readl(rgb->dc, DC_COM_PIN_OUTPUT_POLARITY(3));
> +
> +	if (bus_flags & DRM_BUS_FLAG_DE_LOW)
> +		value |=3D PIN_POS(PIN_LSPI);
> +	else
> +		value &=3D ~PIN_POS(PIN_LSPI);
> +
> +	tegra_dc_writel(rgb->dc, value, DC_COM_PIN_OUTPUT_POLARITY(3));
> +
> +	/* configure DATA order and alignment */
> +	value =3D DISP_DATA_FORMAT_DF1P1C | DISP_ORDER_RED_BLUE;
> +
> +	if (rgb->has_contiguous_rgb_pins)
> +		value |=3D DISP_ALIGNMENT_LSB;
> +	else
> +		value &=3D ~DISP_ALIGNMENT_LSB;
> +
>  	tegra_dc_writel(rgb->dc, value, DC_DISP_DISP_INTERFACE_CONTROL);
> =20
>  	tegra_dc_commit(rgb->dc);
> @@ -287,6 +319,9 @@ int tegra_dc_rgb_probe(struct tegra_dc *dc)
>  		}
>  	}
> =20
> +	if (of_property_read_bool(np, "nvidia,contiguous-rgb-pins"))
> +		rgb->has_contiguous_rgb_pins =3D true;
> +
>  	dc->rgb =3D &rgb->output;
> =20
>  	return 0;
> --=20
> 2.53.0
>=20
>=20




