Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F32A606A69C
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:27:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rSi4j1Lr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EBA6E10ED6C;
	Fri, 11 Dec 2026 06:27:22 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011024.outbound.protection.outlook.com [52.101.52.24])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE2EE10ED6C
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:27:16 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Kae2+/HDplHBORM2WH4dq9FFnvc8Bp/1Jz3dmhnw/DZcIe0jlN6fjde3k9scI7J0igFvUESuLMMb3IKYJitK7BWfvkHooSqKQ8c2YXpI7svwZYllzcBnQcp/yiAYFxGSmJGBi3TgUxq0J6DHSstSOaE2birre78w0tzVHKIbCrsw/bAkIolKbAyKbBUdoehOmDIwxd6IIgpBWzu+8ZDriaWEjyPYTq9HnDyRRdDa5QSMTVeYc+bQaXhZZzF2xpf0MXM+hDOd5eGYxWuvKPXmlliMod7K0Wglwtb9/bI5Da0hF4qwhs/hUg1soYk7I5htNbJG0oJbb2Gcyr7feSsPSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SUv/jHqyKQEkXmda60uP2kyiRsM+C7z5GuaOQLhGtp0=;
 b=uBY8LgC/muxL27TLEIo3EF35HR/WhUe9VznGw23pmMNkXduhiQLmgnDG5Z6G0eh1z5edQfSR2gdnLN0KrYbjLgFL9Wbsprvtp/XzHM8bspfqpClEzhRSkC97ciDWhf6d5AlRSnWlUPMr68QTJftyXUhU08txN45lz2GyS9ZDIfgCblrHr6Yh55dbvFT3q1511qMos9jURo5//zZ9Zekyyl2GOzqkiJwOB69/ML7+nA3QeUyvl7ho/IlrxV6eELkm93xQsN2ahi51gAdj+Zt+2i7/6MuNCNsClo8i6QlmSsbEl21J0fbL4Y4wR84XtEnbGEF0rthDuosNjLWoAvQqgw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SUv/jHqyKQEkXmda60uP2kyiRsM+C7z5GuaOQLhGtp0=;
 b=rSi4j1LrQ3EhJG7CJKZ39Jjqtvcsy1X9ehxmVuCc6fwlcIG3WemfXT9gG44WMiMXQss/RCgDnbbwL807f18x8Gd+AtZZXr76Y20ewCZiTRMbvx4RLdFnK2p7aPMV50rBYkvYErO6f4J/j84LAQ9N+kJVs/cN+yE0eboz/xREjetBaWMzQKvOs3ZqYaGPP7WU6SuwB5Bjspr+l9Mgdf0PJEDw6cpE+R/+f0Mr4vHvt6RmhLuduESe5zGewXx/TA1aJTytDu/YkveDH0+8WGLJTJxd89gXfSahcTR+I89ZneXgns/mu9NaDTgOVCI5PqNMImbfw7ssBjJWu9p6WmVddg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by SA1PR12MB7442.namprd12.prod.outlook.com (2603:10b6:806:2b5::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 06:27:07 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 06:27:07 +0000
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
Subject: Re: [PATCH v10 09/12] drm/tegra: Convert to use atomic versions of
 drm_encoder_helper_funcs
Date: Fri, 11 Dec 2026 15:27:03 +0900
Message-ID: <JNEgvVSgTkqca7_ZOv4RrQ@nvidia.com>
In-Reply-To: <20261208124141.181932-10-clamor95@gmail.com>
References: <20261208124141.181932-1-clamor95@gmail.com>
 <20261208124141.181932-10-clamor95@gmail.com>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-ClientProxiedBy: TY4P301CA0091.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:37a::14) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|SA1PR12MB7442:EE_
X-MS-Office365-Filtering-Correlation-Id: 019da28b-f687-413e-3b84-08df574fc73d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|366016|376014|7416014|23010399003|1800799024|11063799006|4143699003|6133799003|261009223027099003|261021123027099003|10063799003|3023799007|261021121427099003|921020|22082099003|56012099006|261102123227099003|18002099003|261026140227099003|261022105027099003|261026121527099003|261028144727099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: MRYA5EzGkLB7mUcZZPBcBbHm73vwMGYa+pmXGIoVNpgP8feYu3PwkS6rL+zMFRRIJgcnWvxjQz5+/KJ7JK5QFmMRsIuDgS2H9Hs6Nv7lbB5evfDAZt8RyYAIcmNhu1wZfp7Q69InqjAmS8sBCkMvbkXhsFo7Jdbd54c76kcP2cYKQdvPV1m14+AEnPXLXV8ngU+I+EZ5YMRqUkCgzRprext2y5Ah3pliDkDJJlXV2X5anYqqtBhQ7ktgdnndCy069MzivvyKbCFfFCUBOPknfTdEnIjSbpLbaOjhnXv59HOXnuMor9ytE/A92NvP372TBfbiqJTosFr7+tLCITR+Iknf6sgcbOp0KNeWQSoOVQW+d2gnOIVqNOA2NlPPZgxbzDQa5HDhz3G0ozdiKTrNQTDp8nZE3zsb6ITGlu42/oZhKkROuoi9T6dw3ipOXZkAYjXjh7G6FkxumIw4HMHnjsmu5s7fYO/gyAVwXDxxq526qdpCzVuaBH6nLAGmqLNEkZrJbsKteAXruYf65YTCxeqxhtbEGBlBiGA099p8RcE+xsJFtSCgT+kOvaTWrAxo+XZGXPHUzPZ6RTmpEOnSCZ2ISuo4hroORF89I8lKlPfc5uFZ248OtvfqLixlGreli3MAfVETqOOuSDIoDmG4Fh8cyNZ+OUcfcYbuAdrf+pENNvfxQZUNvDyytzGFQ2XoA3nsL/G6IFY+UDIsX5XFyQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(366016)(376014)(7416014)(23010399003)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(261021123027099003)(10063799003)(3023799007)(261021121427099003)(921020)(22082099003)(56012099006)(261102123227099003)(18002099003)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Z3owTWoxZHVEQ3JKeE5hT2U1WWN2MmlZZzZMM0dHaEJycGtQU1o4WW1iSGE0?=
 =?utf-8?B?bS9USW9RcENzYVZUc1YzT0JYeDFQcE9qS1hnYklFZWFhc0NUWld0dHlFa1lo?=
 =?utf-8?B?UitkV3czK1oyZzlUTzBZQVU4Zi9JQ1RKQzVzOUl5TnhMWFY1V0tlVUJSNTEy?=
 =?utf-8?B?WDRKS0tjK0dJeTIzMlVxNWVEY25KT1RXSGV6SGhrd3Q2ZjRtblVPWjA2RjBY?=
 =?utf-8?B?aE5GQ1FuVnF0Umh1YTA2Q3NZOE9DVktva0dMQVRobFJvQ29OZU1aU2VQVUxQ?=
 =?utf-8?B?MWpZODc0QlpZZ3o4YTM1b2drUHJMV3k0aFZXekZDWDR5OE9RTDN0aGphN0hO?=
 =?utf-8?B?WnZvRzJDMXhzTUVrUkRtTUZyRDVmcXFrVk5zQVprZEJuWDAyZDNBa1d6SW8v?=
 =?utf-8?B?alA0dW9YdzhXQzhPazdWT3NiSnU4STdXYlp0cFU0bW04N3RpbS9SV3RiQ0lw?=
 =?utf-8?B?S1I1U0pTU1o0blkvT0xhZ0hLbTRrWHByZ25RMU9VSk5lbHo4TFFGWE52ZjFa?=
 =?utf-8?B?QlV0ZnI1SkJkcUVuQkJaYzkxZFp0RmNZTlYxMlZZdFNEUll6L1g5NFBVQlZ0?=
 =?utf-8?B?UHIvMFF5UXowUTEvQkFkbjFRbzZDSWV1TmhpZ1ZHSXlISVhvMXQ1MHNEN2Nr?=
 =?utf-8?B?Umt6ZFV3TlhXMUoveVpxTG5Od3BXbFp6clh0a1ZDanpYN0dsWUVRWmxCZy81?=
 =?utf-8?B?QXBvU3B2WHhNY1BxRGV1NHRFQUNIOTRoS2ZRZ2RmUzBKTjJ4cXIyRFFoUGFs?=
 =?utf-8?B?bzJXZFpxU0Yrc1RNb05STVZhVXJQTXdTa2tzckl3eU53cU5lNnNCQTN6dEUw?=
 =?utf-8?B?bklGUmhwU0pkd0Q5dzV1eldsWVNLVFBZTjh3RFM3cElXc1FzTFBVVEw0eGlj?=
 =?utf-8?B?dks0R2NLZS8yUkxOUmMzcW9UQk9xbFpySEd2dUhyUm9OemdFU0dXRFduUFVx?=
 =?utf-8?B?Wjg2ZEtHelR6U1AraHoxRlgyK0o2VkJzdndLVFlXendDWXY5b2w2ME9lRFZT?=
 =?utf-8?B?TEVTZU1mWTdlakNtODlyZHBOSDkyRHBwZStzb25Ub2ZSdGo2dDQ1anh1Y0pl?=
 =?utf-8?B?bmN1Qjlkdm5aQmtuclZzVzRjTlJET3VsMzBpdmUzQW1VRDUwS25DWTFrWnh0?=
 =?utf-8?B?ODlyQ2JMcjNjM1M2S2orSUljSW0veE5IdjhBd3hmRnNocHgzZ1FWK3VWRFpn?=
 =?utf-8?B?NThBWU1peTRtTS9rQzZhbGNRTHJqZTRCMFk2bXZpaEQ2S2wveEFaUk1BWDNl?=
 =?utf-8?B?VVBWRWZQTDBoZzBkTVFQTHZUY2F6Z3FEUjFyTXVBaWFzT0F2dCtqTm5UM3lT?=
 =?utf-8?B?STdRdWgxOVAvV0VJRU50d2VudTBxSnUyK2RIeFNpaEp4dlNab1FXVWZZUkRB?=
 =?utf-8?B?bUFFTW1mVFo3R0Z2WGtRZ2FEMDV2b0FnbFJ0US9YcG1hdFIwM0tPNi9DcWND?=
 =?utf-8?B?bklpelppWTZsMzkzeWMxY1NXVzVtTjBuT0FXeURROVF3eEhoLzhXNjJua0sv?=
 =?utf-8?B?U1AvbzNRa2VwR3REeHVLdHRTaU94ZE0wWWw5OVIybjdnKzVCZ1FWRGVRNUtW?=
 =?utf-8?B?WjdHbHkyejV3ZU5KWjJiUkFNeVJPZTVJbG1KUzhlYzdvVmlwSzVvMjBoVnV5?=
 =?utf-8?B?MWFNUlhBb3d2TmU3S1IyeWVIQlVYNTg2Q0NPcXBwL0o2bmxTL1dSWjhVNWdY?=
 =?utf-8?B?bGRyKzhvY0ovbFVzOURNRFZRb2lwRU9Ya2oxRmVrL1pyUC9aMUNOVDN4RlhU?=
 =?utf-8?B?bGhhYVY4Mkp5Wk5tYjlVcWFFbzlpUzIwYVpBUlBHN0lYekRxRGIyUjhvM29s?=
 =?utf-8?B?NkxoRDZxWHNaSktTcFNhU1B1d1VhZ0ZKQ1g4Q2VTeXdVV3FkRHhiazlIKzFF?=
 =?utf-8?B?TG5pK2tCUE9rVVd5MjZIdDlSZys3RlZEQ0ltbUVsV1lwT0tXQy9UOEdOYUNB?=
 =?utf-8?B?b3JYQ2xma3JmVi9GUjhmdjNPRkVSajFIL0UyVEltZW02OEVhN0xoS1pURnNl?=
 =?utf-8?B?MDlqZ3BSSU12UWI2ZGp0eHlEbGxrOEpjRXBvNnhMUGhKekhocFg5WklJSXpU?=
 =?utf-8?B?bUxRMUhLWHkxVFZsWlFGeTBrd1daRXVpR0k3MVFwN0U0RHJweXZvSTFCbVVu?=
 =?utf-8?B?M1VEeDRhTmlrRkRZZXdQeHg4QnNMcHRINjdDWHl6Q2lEK1cxNFNtZGovN3Ix?=
 =?utf-8?B?RDVPRmg1bzI3d1FzR1pFWlc5YVBFWFd1cVc0dE9GTjVyaGI2Y1VJZ1lrVVlG?=
 =?utf-8?B?eUJlb2QwREpQWEM3T2VKMG5JTUN3VTdkMXc0a2p0WVkrQmxJNW4rcEFpUHlK?=
 =?utf-8?B?UkVJTTE5TUZ0MmJGS1V0M1FKbXRJa1JadjBnRGFkc2tETTdEd0lHWmpRVjNW?=
 =?utf-8?Q?+ZnBPT7cn/fWoQHesBDa6lZgg5r05h7T9bvpx58e+HV55?=
X-MS-Exchange-AntiSpam-MessageData-1: hPZ6uvlfSanLOQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 019da28b-f687-413e-3b84-08df574fc73d
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:27:06.9187 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: h6Z/Wkm2T7i72CKw2x9+5Qbg/BruKjDElUWOV/9Q1cqUn1+QtlR5Df1j/XdcFTcWhx4AXQmeRlTORdE+pQBbTA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7442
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tuesday, December 8, 2026 9:41=E2=80=AFPM Svyatoslav Ryhel wrote:
> Switch to using the atomic versions of the enable() and disable()
> operations.
>=20
> This is required for RGB to acquire the next bridge state via atomic stat=
e
> access, which is not possible with the non-atomic functions. DSI, HDMI,
> and SOR are also converted for consistency.
>=20
> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> ---
>  drivers/gpu/drm/tegra/dsi.c  | 55 +++++++++++++++++++++++---------
>  drivers/gpu/drm/tegra/hdmi.c | 31 ++++++++++++++----
>  drivers/gpu/drm/tegra/rgb.c  | 23 +++++++++----
>  drivers/gpu/drm/tegra/sor.c  | 62 ++++++++++++++++++++++++++----------
>  4 files changed, 127 insertions(+), 44 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/tegra/dsi.c b/drivers/gpu/drm/tegra/dsi.c
> index 6d6adc485e51e..7189180307014 100644
> --- a/drivers/gpu/drm/tegra/dsi.c
> +++ b/drivers/gpu/drm/tegra/dsi.c
> @@ -108,9 +108,16 @@ static inline struct tegra_dsi *to_dsi(struct tegra_=
output *output)
>  	return container_of(output, struct tegra_dsi, output);
>  }
> =20
> -static struct tegra_dsi_state *tegra_dsi_get_state(struct tegra_dsi *dsi=
)
> +static struct tegra_dsi_state *
> +tegra_dsi_get_state(struct tegra_dsi *dsi, struct drm_atomic_commit *sta=
te)
>  {
> -	return to_dsi_state(dsi->output.connector.state);
> +	struct drm_connector_state *conn_state;
> +
> +	conn_state =3D drm_atomic_get_new_connector_state(state, &dsi->output.c=
onnector);
> +	if (!conn_state)
> +		return NULL;
> +
> +	return to_dsi_state(conn_state);
>  }

tegra_dsi_get_state can be removed, tegra_dsi_encoder_enable already has=20
conn_state so it can just call to_dsi_state(conn_state) to get the=20
struct tegra_dsi_state *.

> =20
>  static inline u32 tegra_dsi_readl(struct tegra_dsi *dsi, unsigned int of=
fset)
> @@ -486,7 +493,8 @@ static unsigned int tegra_dsi_get_lanes(struct tegra_=
dsi *dsi)
>  }
> =20
>  static void tegra_dsi_configure(struct tegra_dsi *dsi, unsigned int pipe=
,
> -				const struct drm_display_mode *mode)
> +				const struct drm_display_mode *mode,
> +				struct drm_atomic_commit *comm_state)

This can just take a struct tegra_dsi_state * instead of comm_state and=20
then converting it.

>  {
>  	unsigned int hact, hsw, hbp, hfp, i, mul, div;
>  	struct tegra_dsi_state *state;
> @@ -495,9 +503,9 @@ static void tegra_dsi_configure(struct tegra_dsi *dsi=
, unsigned int pipe,
> =20
>  	/* XXX: pass in state into this function? */

This comment can then be removed

>  	if (dsi->master)
> -		state =3D tegra_dsi_get_state(dsi->master);
> +		state =3D tegra_dsi_get_state(dsi->master, comm_state);
>  	else
> -		state =3D tegra_dsi_get_state(dsi);
> +		state =3D tegra_dsi_get_state(dsi, comm_state);

This code is currently explicitly fetching the master's DSI state if=20
we're configuring the slave (which happens recursively by this function=20
calling itself below). Therefore if we pass in the struct=20
tegra_dsi_state * directly to this function, we can just get rid of this=20
if-else and use the passed-in state.

> =20
>  	mul =3D state->mul;
>  	div =3D state->div;
> @@ -620,7 +628,7 @@ static void tegra_dsi_configure(struct tegra_dsi *dsi=
, unsigned int pipe,
>  	tegra_dsi_writel(dsi, value, DSI_SOL_DELAY);
> =20
>  	if (dsi->slave) {
> -		tegra_dsi_configure(dsi->slave, pipe, mode);
> +		tegra_dsi_configure(dsi->slave, pipe, mode, comm_state);
> =20
>  		/*
>  		 * TODO: Support modes other than symmetrical left-right
> @@ -855,14 +863,21 @@ static void tegra_dsi_unprepare(struct tegra_dsi *d=
si)
>  		dev_err(dsi->dev, "failed to suspend: %d\n", err);
>  }
> =20
> -static void tegra_dsi_encoder_disable(struct drm_encoder *encoder)
> +static void tegra_dsi_encoder_disable(struct drm_encoder *encoder,
> +				      struct drm_atomic_commit *comm_state)
>  {
>  	struct tegra_output *output =3D encoder_to_output(encoder);
> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
>  	struct tegra_dsi *dsi =3D to_dsi(output);
> +	struct drm_connector_state *conn_state;
> +	struct drm_connector *connector;
> +	struct tegra_dc *dc;
>  	u32 value;
>  	int err;
> =20
> +	connector =3D drm_atomic_get_old_connector_for_encoder(comm_state, enco=
der);
> +	conn_state =3D drm_atomic_get_old_connector_state(comm_state, connector=
);
> +	dc =3D to_tegra_dc(conn_state->crtc);
> +
>  	if (output->panel)
>  		drm_panel_disable(output->panel);
> =20
> @@ -919,16 +934,26 @@ static int tegra_dsi_prepare(struct tegra_dsi *dsi)
>  	return 0;
>  }
> =20
> -static void tegra_dsi_encoder_enable(struct drm_encoder *encoder)
> +static void tegra_dsi_encoder_enable(struct drm_encoder *encoder,
> +				     struct drm_atomic_commit *comm_state)
>  {
> -	struct drm_display_mode *mode =3D &encoder->crtc->state->adjusted_mode;
>  	struct tegra_output *output =3D encoder_to_output(encoder);
> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
>  	struct tegra_dsi *dsi =3D to_dsi(output);
> +	struct drm_connector_state *conn_state;
> +	struct drm_crtc_state *crtc_state;
> +	struct drm_connector *connector;
>  	struct tegra_dsi_state *state;
> +	struct drm_display_mode *mode;
> +	struct tegra_dc *dc;
>  	u32 value;
>  	int err;
> =20
> +	connector =3D drm_atomic_get_new_connector_for_encoder(comm_state, enco=
der);
> +	conn_state =3D drm_atomic_get_new_connector_state(comm_state, connector=
);
> +	crtc_state =3D drm_atomic_get_new_crtc_state(comm_state, conn_state->cr=
tc);
> +	dc =3D to_tegra_dc(conn_state->crtc);
> +	mode =3D &crtc_state->adjusted_mode;
> +
>  	err =3D tegra_dsi_prepare(dsi);
>  	if (err < 0) {
>  		dev_err(dsi->dev, "failed to prepare: %d\n", err);
> @@ -944,7 +969,7 @@ static void tegra_dsi_encoder_enable(struct drm_encod=
er *encoder)
>  	if (value & DSI_POWER_CONTROL_ENABLE)
>  		tegra_dsi_disable(dsi);
> =20
> -	state =3D tegra_dsi_get_state(dsi);
> +	state =3D tegra_dsi_get_state(dsi, comm_state);
> =20
>  	tegra_dsi_set_timeout(dsi, state->bclk, state->vrefresh);
> =20
> @@ -957,7 +982,7 @@ static void tegra_dsi_encoder_enable(struct drm_encod=
er *encoder)
>  	if (output->panel)
>  		drm_panel_prepare(output->panel);
> =20
> -	tegra_dsi_configure(dsi, dc->pipe, mode);
> +	tegra_dsi_configure(dsi, dc->pipe, mode, comm_state);
> =20
>  	/* enable display controller */
>  	value =3D tegra_dc_readl(dc, DC_DISP_DISP_WIN_OPTIONS);
> @@ -1059,8 +1084,8 @@ static const struct drm_encoder_funcs tegra_dsi_enc=
oder_funcs =3D {
>  };
> =20
>  static const struct drm_encoder_helper_funcs tegra_dsi_encoder_helper_fu=
ncs =3D {
> -	.disable =3D tegra_dsi_encoder_disable,
> -	.enable =3D tegra_dsi_encoder_enable,
> +	.atomic_disable =3D tegra_dsi_encoder_disable,
> +	.atomic_enable =3D tegra_dsi_encoder_enable,
>  	.atomic_check =3D tegra_dsi_encoder_atomic_check,
>  };
> =20
> diff --git a/drivers/gpu/drm/tegra/hdmi.c b/drivers/gpu/drm/tegra/hdmi.c
> index e8c4347f09e69..51f387c7efabd 100644
> --- a/drivers/gpu/drm/tegra/hdmi.c
> +++ b/drivers/gpu/drm/tegra/hdmi.c
> @@ -1166,14 +1166,21 @@ tegra_hdmi_connector_helper_funcs =3D {
>  	.mode_valid =3D tegra_hdmi_connector_mode_valid,
>  };
> =20
> -static void tegra_hdmi_encoder_disable(struct drm_encoder *encoder)
> +static void tegra_hdmi_encoder_disable(struct drm_encoder *encoder,
> +				       struct drm_atomic_commit *comm_state)
>  {
>  	struct tegra_output *output =3D encoder_to_output(encoder);
> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
>  	struct tegra_hdmi *hdmi =3D to_hdmi(output);
> +	struct drm_connector_state *conn_state;
> +	struct drm_connector *connector;
> +	struct tegra_dc *dc;
>  	u32 value;
>  	int err;
> =20
> +	connector =3D drm_atomic_get_old_connector_for_encoder(comm_state, enco=
der);
> +	conn_state =3D drm_atomic_get_old_connector_state(comm_state, connector=
);
> +	dc =3D to_tegra_dc(conn_state->crtc);
> +
>  	tegra_hdmi_audio_lock(hdmi);
> =20
>  	/*
> @@ -1209,18 +1216,28 @@ static void tegra_hdmi_encoder_disable(struct drm=
_encoder *encoder)
>  		dev_err(hdmi->dev, "failed to suspend: %d\n", err);
>  }
> =20
> -static void tegra_hdmi_encoder_enable(struct drm_encoder *encoder)
> +static void tegra_hdmi_encoder_enable(struct drm_encoder *encoder,
> +				      struct drm_atomic_commit *comm_state)
>  {
> -	struct drm_display_mode *mode =3D &encoder->crtc->state->adjusted_mode;
>  	unsigned int h_sync_width, h_front_porch, h_back_porch, i, rekey;
>  	struct tegra_output *output =3D encoder_to_output(encoder);
> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
>  	struct tegra_hdmi *hdmi =3D to_hdmi(output);
> +	struct drm_connector_state *conn_state;
> +	struct drm_crtc_state *crtc_state;
>  	unsigned int pulse_start, div82;
> +	struct drm_connector *connector;
> +	struct drm_display_mode *mode;
> +	struct tegra_dc *dc;
>  	int retries =3D 1000;
>  	u32 value;
>  	int err;
> =20
> +	connector =3D drm_atomic_get_new_connector_for_encoder(comm_state, enco=
der);
> +	conn_state =3D drm_atomic_get_new_connector_state(comm_state, connector=
);
> +	crtc_state =3D drm_atomic_get_new_crtc_state(comm_state, conn_state->cr=
tc);
> +	dc =3D to_tegra_dc(conn_state->crtc);
> +	mode =3D &crtc_state->adjusted_mode;
> +
>  	err =3D host1x_client_resume(&hdmi->client);
>  	if (err < 0) {
>  		dev_err(hdmi->dev, "failed to resume: %d\n", err);
> @@ -1460,8 +1477,8 @@ tegra_hdmi_encoder_atomic_check(struct drm_encoder =
*encoder,
>  }
> =20
>  static const struct drm_encoder_helper_funcs tegra_hdmi_encoder_helper_f=
uncs =3D {
> -	.disable =3D tegra_hdmi_encoder_disable,
> -	.enable =3D tegra_hdmi_encoder_enable,
> +	.atomic_disable =3D tegra_hdmi_encoder_disable,
> +	.atomic_enable =3D tegra_hdmi_encoder_enable,
>  	.atomic_check =3D tegra_hdmi_encoder_atomic_check,
>  };
> =20
> diff --git a/drivers/gpu/drm/tegra/rgb.c b/drivers/gpu/drm/tegra/rgb.c
> index 227a178f761bd..d48d498068ac8 100644
> --- a/drivers/gpu/drm/tegra/rgb.c
> +++ b/drivers/gpu/drm/tegra/rgb.c
> @@ -90,7 +90,8 @@ static void tegra_dc_write_regs(struct tegra_dc *dc,
>  		tegra_dc_writel(dc, table[i].value, table[i].offset);
>  }
> =20
> -static void tegra_rgb_encoder_disable(struct drm_encoder *encoder)
> +static void tegra_rgb_encoder_disable(struct drm_encoder *encoder,
> +				      struct drm_atomic_commit *state)
>  {
>  	struct tegra_output *output =3D encoder_to_output(encoder);
>  	struct tegra_rgb *rgb =3D to_rgb(output);
> @@ -99,12 +100,22 @@ static void tegra_rgb_encoder_disable(struct drm_enc=
oder *encoder)
>  	tegra_dc_commit(rgb->dc);
>  }
> =20
> -static void tegra_rgb_encoder_enable(struct drm_encoder *encoder)
> +static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
> +				     struct drm_atomic_commit *state)
>  {
> -	struct drm_display_mode *mode =3D &encoder->crtc->state->adjusted_mode;
>  	struct tegra_output *output =3D encoder_to_output(encoder);
>  	struct tegra_rgb *rgb =3D to_rgb(output);
> -	u32 value;
> +	struct drm_connector_state *conn_state;
> +	struct drm_crtc_state *crtc_state;
> +	struct drm_connector *connector;
> +	struct drm_display_mode *mode;
> +	u32 bus_flags, value;
> +
> +	/* Get mode flags */
> +	connector =3D drm_atomic_get_new_connector_for_encoder(state, encoder);
> +	conn_state =3D drm_atomic_get_new_connector_state(state, connector);
> +	crtc_state =3D drm_atomic_get_new_crtc_state(state, conn_state->crtc);
> +	mode =3D &crtc_state->adjusted_mode;
> =20
>  	tegra_dc_write_regs(rgb->dc, rgb_enable, ARRAY_SIZE(rgb_enable));
> =20
> @@ -201,8 +212,8 @@ static const struct drm_encoder_funcs tegra_rgb_encod=
er_funcs =3D {
>  };
> =20
>  static const struct drm_encoder_helper_funcs tegra_rgb_encoder_helper_fu=
ncs =3D {
> -	.disable =3D tegra_rgb_encoder_disable,
> -	.enable =3D tegra_rgb_encoder_enable,
> +	.atomic_disable =3D tegra_rgb_encoder_disable,
> +	.atomic_enable =3D tegra_rgb_encoder_enable,
>  	.atomic_check =3D tegra_rgb_encoder_atomic_check,
>  };
> =20
> diff --git a/drivers/gpu/drm/tegra/sor.c b/drivers/gpu/drm/tegra/sor.c
> index ebac9068b670f..8a4d5e30ea286 100644
> --- a/drivers/gpu/drm/tegra/sor.c
> +++ b/drivers/gpu/drm/tegra/sor.c
> @@ -2203,14 +2203,21 @@ static void tegra_sor_hdmi_scdc_start(struct tegr=
a_sor *sor)
>  	}
>  }
> =20
> -static void tegra_sor_hdmi_disable(struct drm_encoder *encoder)
> +static void tegra_sor_hdmi_disable(struct drm_encoder *encoder,
> +				   struct drm_atomic_commit *comm_state)
>  {
>  	struct tegra_output *output =3D encoder_to_output(encoder);
> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
>  	struct tegra_sor *sor =3D to_sor(output);
> +	struct drm_connector_state *conn_state;
> +	struct drm_connector *connector;
> +	struct tegra_dc *dc;
>  	u32 value;
>  	int err;
> =20
> +	connector =3D drm_atomic_get_old_connector_for_encoder(comm_state, enco=
der);
> +	conn_state =3D drm_atomic_get_old_connector_state(comm_state, connector=
);
> +	dc =3D to_tegra_dc(conn_state->crtc);
> +
>  	tegra_sor_audio_unprepare(sor);
>  	tegra_sor_hdmi_scdc_stop(sor);
> =20
> @@ -2244,22 +2251,30 @@ static void tegra_sor_hdmi_disable(struct drm_enc=
oder *encoder)
>  	host1x_client_suspend(&sor->client);
>  }
> =20
> -static void tegra_sor_hdmi_enable(struct drm_encoder *encoder)
> +static void tegra_sor_hdmi_enable(struct drm_encoder *encoder,
> +				  struct drm_atomic_commit *comm_state)
>  {
>  	struct tegra_output *output =3D encoder_to_output(encoder);
>  	unsigned int h_ref_to_sync =3D 1, pulse_start, max_ac;
> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
>  	struct tegra_sor_hdmi_settings *settings;
> +	struct drm_connector_state *conn_state;
>  	struct tegra_sor *sor =3D to_sor(output);
> +	struct drm_crtc_state *crtc_state;
> +	struct drm_connector *connector;
>  	struct tegra_sor_state *state;
>  	struct drm_display_mode *mode;
> +	struct tegra_dc *dc;
>  	unsigned long rate, pclk;
>  	unsigned int div, i;
>  	u32 value;
>  	int err;
> =20
> -	state =3D to_sor_state(output->connector.state);
> -	mode =3D &encoder->crtc->state->adjusted_mode;
> +	connector =3D drm_atomic_get_new_connector_for_encoder(comm_state, enco=
der);
> +	conn_state =3D drm_atomic_get_new_connector_state(comm_state, connector=
);
> +	crtc_state =3D drm_atomic_get_new_crtc_state(comm_state, conn_state->cr=
tc);
> +	dc =3D to_tegra_dc(conn_state->crtc);
> +	state =3D to_sor_state(conn_state);
> +	mode =3D &crtc_state->adjusted_mode;
>  	pclk =3D mode->clock * 1000;
> =20
>  	err =3D host1x_client_resume(&sor->client);
> @@ -2657,19 +2672,26 @@ static void tegra_sor_hdmi_enable(struct drm_enco=
der *encoder)
>  }
> =20
>  static const struct drm_encoder_helper_funcs tegra_sor_hdmi_helpers =3D =
{
> -	.disable =3D tegra_sor_hdmi_disable,
> -	.enable =3D tegra_sor_hdmi_enable,
> +	.atomic_disable =3D tegra_sor_hdmi_disable,
> +	.atomic_enable =3D tegra_sor_hdmi_enable,
>  	.atomic_check =3D tegra_sor_encoder_atomic_check,
>  };
> =20
> -static void tegra_sor_dp_disable(struct drm_encoder *encoder)
> +static void tegra_sor_dp_disable(struct drm_encoder *encoder,
> +				 struct drm_atomic_commit *comm_state)
>  {
>  	struct tegra_output *output =3D encoder_to_output(encoder);
> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
>  	struct tegra_sor *sor =3D to_sor(output);
> +	struct drm_connector_state *conn_state;
> +	struct drm_connector *connector;
> +	struct tegra_dc *dc;
>  	u32 value;
>  	int err;
> =20
> +	connector =3D drm_atomic_get_old_connector_for_encoder(comm_state, enco=
der);
> +	conn_state =3D drm_atomic_get_old_connector_state(comm_state, connector=
);
> +	dc =3D to_tegra_dc(conn_state->crtc);
> +
>  	if (output->panel)
>  		drm_panel_disable(output->panel);
> =20
> @@ -2726,21 +2748,29 @@ static void tegra_sor_dp_disable(struct drm_encod=
er *encoder)
>  	host1x_client_suspend(&sor->client);
>  }
> =20
> -static void tegra_sor_dp_enable(struct drm_encoder *encoder)
> +static void tegra_sor_dp_enable(struct drm_encoder *encoder,
> +				struct drm_atomic_commit *comm_state)
>  {
>  	struct tegra_output *output =3D encoder_to_output(encoder);
> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
>  	struct tegra_sor *sor =3D to_sor(output);
> +	struct drm_connector_state *conn_state;
> +	struct drm_crtc_state *crtc_state;
> +	struct drm_connector *connector;
>  	struct tegra_sor_config config;
>  	struct tegra_sor_state *state;
>  	struct drm_display_mode *mode;
>  	struct drm_display_info *info;
> +	struct tegra_dc *dc;
>  	unsigned int i;
>  	u32 value;
>  	int err;
> =20
> -	state =3D to_sor_state(output->connector.state);
> -	mode =3D &encoder->crtc->state->adjusted_mode;
> +	connector =3D drm_atomic_get_new_connector_for_encoder(comm_state, enco=
der);
> +	conn_state =3D drm_atomic_get_new_connector_state(comm_state, connector=
);
> +	crtc_state =3D drm_atomic_get_new_crtc_state(comm_state, conn_state->cr=
tc);
> +	dc =3D to_tegra_dc(conn_state->crtc);
> +	state =3D to_sor_state(conn_state);
> +	mode =3D &crtc_state->adjusted_mode;
>  	info =3D &output->connector.display_info;
> =20
>  	err =3D host1x_client_resume(&sor->client);
> @@ -2961,8 +2991,8 @@ static void tegra_sor_dp_enable(struct drm_encoder =
*encoder)
>  }
> =20
>  static const struct drm_encoder_helper_funcs tegra_sor_dp_helpers =3D {
> -	.disable =3D tegra_sor_dp_disable,
> -	.enable =3D tegra_sor_dp_enable,
> +	.atomic_disable =3D tegra_sor_dp_disable,
> +	.atomic_enable =3D tegra_sor_dp_enable,
>  	.atomic_check =3D tegra_sor_encoder_atomic_check,
>  };
> =20
> --=20
> 2.53.0
>=20
>=20




