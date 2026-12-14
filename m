Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6CEB606A327
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=b9lQGEj6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F5E810F67D;
	Mon, 14 Dec 2026 14:07:48 +0000 (UTC)
Received: from OS8PR02CU002.outbound.protection.outlook.com
 (mail-japanwestazon11022115.outbound.protection.outlook.com [40.107.75.115])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC8DC10F67E
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:07:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SOMhojisA7oM2BMOlJiAPSYPqktQlcF7aWrgPC+YsGNyiEOXMfJPPZxBTwTTTk7IFHX07nXXUAVWZJEYWilckldLq9XX1asbSwPjc5/YzhA0LTSsC2u5fFCfx06ZV5oA+RAARHua5+1gOrpej7Wp3CxuK7yKmSeQZ0St5Yk1+8fJer9Pyszvvcs0gj1MuWaIlpHPfmd/DsgcUuluibhfobvbrE6WwXUnEGhJH8cvEuRO3giiEKFVgflq6T1k3AOwmc/GQdX9b5iQaRgjBMcEBOAx2HAiRNMTx1dYuDJbmZsskvKiKupa5R6RZZ4nlf07i0v4KwVxLx54XffvBTZ8qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hkuVcpSZ2+KSTJ75J2e2a/5b06TJ2nshrPDu3BcHqpA=;
 b=u9HPH21oj2ay75QBgiNDWfLk0ehtmHLQY0o7DqpIbzMfWla7Ht8/XG2Dit88T6Cb8s9kJvjHGxEFISV/wyeKQvz368EsS/bqN07Z8XvFlxzCItwYkQIXkUyVIgVYKBRArxQBPUC1seF5nYNM3JSToIX5AclFldIJKg+a8Cb9yxMufM8mMht+Hq7CTdGIZLpqHnSvO+hxRW1+oJQxZP/SsXR6IZMP4leST5sOT876qnDg1qRyD0DJYqt+XIiStzTBdPhWUmkBX/SZ6EAZWG+CQqaEwyHFM0rwdaFLmRQA0PFXWJr7QqUC/cWL4ai4K6IO7HpDwdRnpI6wUUxMzG+ftg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hkuVcpSZ2+KSTJ75J2e2a/5b06TJ2nshrPDu3BcHqpA=;
 b=b9lQGEj6HwfyHdS1B7tcCd3lJbfG64AMddETj9LRcV10o7X5+wZDBN00fwXa/OvmR5Go9qbSMGogdkXHlqyrmtLmWVM7pxqUiVByjK23xf2ELJ+1HLyAE0XkS7PFLtMzNf3mH9MqJLeuPr9/j6RzD0qSOJPAi3XjAwU42/HV+DYX9uOG5fl/cvrP83jCSB07aBATwQpEx0t+DVr6kVC8UfPPaACj/OrUTR44SudaZtbS0Zz3zDuaKUsFBWeqIdRN1On/KM96HzQlPA9HkkSW+Pzn7n/u58T78r6FJ69BUrZ9YoyPprHSCT1BAEG1BoxYhZP2qUFmcJyQwwqiWIIECQ==
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com (2603:1096:820:6d::13)
 by KUYPR03MB10264.apcprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 14:07:34 +0000
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e]) by KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e%4]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 14:07:33 +0000
Message-ID: <2b44fdcc-dc57-4023-992a-39239e4f6336@amlogic.com>
Date: Mon, 14 Dec 2026 22:07:29 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC/RFT v2 03/18] clk: meson: vid-pll-div: add set_rate
 and determine_rate support
To: Ronald Claveau <linux-kernel-dev@aliel.fr>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Jian Hu <jian.hu@amlogic.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
 <20261212-aml_pll_clock-v2-3-e23b60e8a3d8@aliel.fr>
From: Chuan Liu <chuan.liu@amlogic.com>
In-Reply-To: <20261212-aml_pll_clock-v2-3-e23b60e8a3d8@aliel.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SI2PR02CA0008.apcprd02.prod.outlook.com
 (2603:1096:4:194::12) To KL1PR03MB5778.apcprd03.prod.outlook.com
 (2603:1096:820:6d::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR03MB5778:EE_|KUYPR03MB10264:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5106079c-9f85-4f09-8bcd-21d825ccaf4a
request-id: 119d6b14-ee65-4c64-7af7-08df59eb9933
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|1800799024|366016|56012099006|4143699003|11063799006|261009223027099003|6133799003|3023799007|921020|18002099003|22082099003|261102130727099003|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261022075727099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: bsAkvkWDCAPbTuqaSY9c7wkwiYHeaE7RKt/RkgteG4EIHL8BRwKKMNxUDj5X3AwxTc2Xe2kPk531fV2J1nwxh9pbwfEaKTSTbNRruIyO5LG4Bpz7QmWm8VT0hW8gEYL9w/pJDGhVr0ffFQYdR6OhRplL6/FVZTjz+wDrCtwJI086eqCEz1ANRL1Ye2bHbkDFoeY0sBRkrKvHs5lUUM+qT4RL2Wmab2otQ8K0tEQvHgC4Jgu0ayk4H4Al0QVl4t+B8XZUX0EisWHODp3b5+Pnbk1a+LYX8SdWhD0estvTP+oHABtiDcrr8xNvnqgHDonONuDMRQ+A5VztADvT8ek+zTICCFlnlSmwDhShZ2jpAF0XzW3PrMZcdkZnNnIssEOJxFfNHEuj6H3zaJ3Z5W96VHmp0xizLxvXMXhBm11cKNWQTlsVJemzs0sb6QzF29vaZWjWeXcpjSE/yjXPFRpJh8SUrRFKND6JtMDA55VOARouw3xHAmGtZj5p64HPO7QL8YKZstBfZfbu7HjHtVSiCi2YWkgzhnixVVC54CbDFwQ79a3gqV6MBHXb5q36WhX8MLuWB9ZxYq6toLURY2trz51fG5/3Q+vWLdsV7aADrxpTcjNgI1Uk3GdgWxk4+taAdmav+KlR0jl9p9q08O8ScAEItyg5CUJsUbm6Kvw+k+2pgAvBCwbnZRezdiGkmaavKvM4ayx4VMSrvClS8+N1mg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(1800799024)(366016)(56012099006)(4143699003)(11063799006)(261009223027099003)(6133799003)(3023799007)(921020)(18002099003)(22082099003)(261102130727099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261026121527099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cmRGMWMrM1NrNzZzV2hyVlZwRzljb3F6SE45Z29hV0F2NGVLTmRFRVZHaksy?=
 =?utf-8?B?TnI5TFhtZ3UzRkFzL3gyWER6SVA2R1lYdXJvdHhrOGFjWGxRTjBMSGVpTUty?=
 =?utf-8?B?U1ZQeWV4a1NDRjJQeHJXRGxuNWdVaEJjYmRuWDd2RUZVZUJxNmh4Qm5PRVNU?=
 =?utf-8?B?VFV2amh6U2FZbG5RNnNTblhXbGZhYnJLcHBvVEI5dTZHS3Z4NkJ1Qk9YRzlN?=
 =?utf-8?B?NkUzVHpySm90WmNDQ3BpVmdXVjZPQnBHNU95U3R1TG0zUno1cGEzY0lYSUZl?=
 =?utf-8?B?cEJlSDdJRkY2TWRYWThnTTNaNUR5aDNiK3gwdjBaQmRqbGdjQURyK0hPUTRT?=
 =?utf-8?B?alJuYzJ3c1QrWmJxUkpzS3B2VzlXNlRFTkpaZWRBYitzQkFjUVFnNkRYOTZ4?=
 =?utf-8?B?MER3bnRYNDR1d2pVVmxjRklGdk1uSGJFbWh5bCtaR1ljbk01TVN1RkFOWldC?=
 =?utf-8?B?cnpvY1JvclFPOGs3NGlOR3pidmUyVnhYNTVWTUpXc09VVkRGeUlGc29XT2tG?=
 =?utf-8?B?Nkp3K2NEQkNxZlBjcFBiM3pLNHc0OURYb2ZiVUh4TjROTEJQVTdtNmg5M1o3?=
 =?utf-8?B?b2tNTU4vekFFTHpXMklDQ21hZEJTK3BXWHZubTVKeCtlc21rQ3hpMmNpZ1ZR?=
 =?utf-8?B?bVRkVjkwVmVFQThkMGZJTUlncytZSUpiazc0ellhOTFadUZ3aWhXRVQxODdh?=
 =?utf-8?B?Y29hWEVnd09lVTlsQy9MVHBjK1g3WWdoWkdONkhWUVVOeDVGajY4S0JBUjNh?=
 =?utf-8?B?R1hmaWFmVVZHSStMbXRBZ2RaNzM4dnRjUjVjSWwrQlpKYkZlU1JObXF0djN0?=
 =?utf-8?B?Y2hQT3BjSktUNTZpeDhySUZRaTdqcGtGN0NLNFlNVzZrRWlQOExFL1BxMTVB?=
 =?utf-8?B?eFRKUm1LRHVBTkQ2Z0FITWthK2hZUll4RDBocjhpL3VmSlc3WUhQMzMzUmph?=
 =?utf-8?B?R25WMkpBcXlFZTc1SU1nSGgvQjJDamRiSS9EUUQ3TU56U3d5YWd6TGNGNExn?=
 =?utf-8?B?dXRFbXFPa3NrbHhJdGs0Z1FGQlgzS29IL0pqcEI2aVFHS0doQjVFSllEWVl0?=
 =?utf-8?B?SjJpdHQxc002WDl2VXlpdnR5KzAraFNDUEVJRi9TQ0hkYzdHZGZQRTVrYnNN?=
 =?utf-8?B?R3g1ZWRpTWRnc0x4bnBSWDVaaFU1bHN2Wkk3S1RpWk5IejAvN3BvRGNpSlY2?=
 =?utf-8?B?M3Axd1VqUWh6dDFGUmlZTXlDVWlaenl2ZEZDQzVldzlVeDNYT1lKcHlldFlS?=
 =?utf-8?B?R0RqdDlPcUFReVJJZTJHcHQ3cE9DNWpRN0dBcHRnRUNpYWJxay9aMTZUZ3FE?=
 =?utf-8?B?VGtzOWdXR3ZvakZEcFhHRnFueS8yWmJRek9CQy9FcTNza2p0SVZ4d2IyTmdu?=
 =?utf-8?B?UWxlSC9ZVW9DNXJ2WW5ZWitWWUtMSWM0Ry9RRC9xYVFkTjBkcEI4enBDWVBG?=
 =?utf-8?B?TnZBYlMyUjVPemRRQmdxQTBCWDRGL1lZS3dKNUJaMnoxVkhqckYyOWFLSHBz?=
 =?utf-8?B?eWpTWEV2ZkFiYnYwT2cxSzY4dFlQNnRHUTNtKzhhcmJ6cWo2UmlGRTZYUytx?=
 =?utf-8?B?NlZuQUFUK0dLOXRPMmNaSUZabjgvTFF3ZjBQc0dhQVhjajdwMy8rYi9KOWha?=
 =?utf-8?B?SnZrMGNDOFEvT0NTSWVhRi9XU0NjeTY5aEdTRUNXME0rM0k4M1JraTZxcXBV?=
 =?utf-8?B?cG1DenY4VmFTNUUydWZIUWk2RzRRTWhnZUNwc3dZUkpjUlVFQ1ZFTXlmUUVy?=
 =?utf-8?B?YUprdFhqUU5jQU5PRE5SN1Zsbno1RGZiakdzc1hvZGREcHdkbDZWYmFqejNn?=
 =?utf-8?B?Q2dQMkdzalpJYUtSVG5PbE1xaXRnQzNOOGRWelo4aGZjVm54a1VVb3d0Rnpt?=
 =?utf-8?B?VDhGZ25jTU51Y0tVSVMyYkNmbkJWY05nS1FnWCtKMk1yMjFlQ1ZIK1daYWZw?=
 =?utf-8?B?Uk9qK094cHAwVy9senJINFlJL2JqWno3VnBwMjdJYkxrUEJhalQyUWJrV2lV?=
 =?utf-8?B?a2xqTmpSZVFDa0g4SWt0UXd2ZWtnREIwbUEzT25oMENCaEVvT0VkakQwTnZk?=
 =?utf-8?B?UnJPUkgvVUVkLzlKYjJpNGN3di9teVBDR05XcHcxcHFMb3ZWVWFaQ2FBQWxy?=
 =?utf-8?B?dXBGbkJVQzRGTFowRmptQ3NPZS9QcE8ya2NrUlVkdkdDTkI3Qk9jOSsrQmV4?=
 =?utf-8?B?T1g2c1U0eGswZWFkelBWNXlYVFJFdVlUN1NCR3ZVSTB2dkVkaVcrbGlxbE81?=
 =?utf-8?B?QU1XOUIzL2N5SXJJK2gvVUtXdm02eTJBZ0F0SzYwRlh2NHNTbndHU0RMOEYx?=
 =?utf-8?B?TmtDbDg1cEhucDVMbHpVWklnWFJiWWdTTWk4Q2s0VkhjbmhacU9rZz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 119d6b14-ee65-4c64-7af7-08df59eb9933
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB5778.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:07:33.3764 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IADWrNzE0yrWTyq23K2XGU66syzTQRXzBmRPdB6w7VQdDUcuTGYFoozx+uJsKB4y3uQpZUSy6ppOkGbOXbF7mQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUYPR03MB10264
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ronald,

Currently we are also trying to improve this part, so maybe I can give 
you some useful feedback.

On 12/13/2026 4:45 AM, Ronald Claveau wrote:
> Currently, the Amlogic video PLL divider driver only provides read-only
> clock operations (`meson_vid_pll_div_ro_ops`).
> 
> Add a `preset` parameter to `struct meson_vid_pll_div_data` and implement
> `determine_rate()` and `set_rate()` callbacks to allow changing the
> divider ratio at runtime. Export the new `meson_vid_pll_div_ops`
> under the `CLK_MESON` namespace.
> 
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
> ---
>   drivers/clk/meson/vid-pll-div.c | 79 +++++++++++++++++++++++++++++++++++++++++
>   drivers/clk/meson/vid-pll-div.h |  2 ++
>   2 files changed, 81 insertions(+)
> 
> diff --git a/drivers/clk/meson/vid-pll-div.c b/drivers/clk/meson/vid-pll-div.c
> index 2a3cdbe6d86a..0cf1657dd093 100644
> --- a/drivers/clk/meson/vid-pll-div.c
> +++ b/drivers/clk/meson/vid-pll-div.c
> @@ -89,6 +89,85 @@ static unsigned long meson_vid_pll_div_recalc_rate(struct clk_hw *hw,
>   	return DIV_ROUND_UP_ULL(parent_rate * div->multiplier, div->divider);
>   }
>   
> +static int meson_vid_pll_div_determine_rate(struct clk_hw *hw,
> +					    struct clk_rate_request *req)
> +{
> +	const struct vid_pll_div *div, *best = NULL;
> +	unsigned long best_rate = 0, rate;
> +	unsigned long best_diff = ULONG_MAX, diff;
> +	int i;
> +
> +	for (i = 0; i < ARRAY_SIZE(vid_pll_div_table); i++) {
> +		div = &vid_pll_div_table[i];
> +		rate = DIV_ROUND_CLOSEST_ULL((u64)req->best_parent_rate *
> +					     div->multiplier, div->divider);
> +		diff = abs_diff(rate, req->rate);
> +		if (diff < best_diff) {
> +			best_diff = diff;
> +			best = div;
> +			best_rate = rate;
> +		}
> +	}
> +
> +	if (!best)
> +		return -EINVAL;
> +
> +	req->rate = best_rate;
> +	return 0;
> +}
> +
> +static const struct vid_pll_div *meson_vid_pll_div_get_div(unsigned long rate,
> +							    unsigned long parent_rate)
> +{
> +	const struct vid_pll_div *div;
> +	int i;
> +
> +	for (i = 0; i < ARRAY_SIZE(vid_pll_div_table); i++) {
> +		div = &vid_pll_div_table[i];
> +
> +		if (DIV_ROUND_CLOSEST_ULL((u64)parent_rate * div->multiplier,
> +					  div->divider) == rate)
> +			return div;
> +	}
> +
> +	return NULL;
> +}
> +
> +static int meson_vid_pll_div_set_rate(struct clk_hw *hw, unsigned long rate,
> +				      unsigned long parent_rate)
> +{
> +	struct clk_regmap *clk = to_clk_regmap(hw);
> +	struct meson_vid_pll_div_data *pll_div = meson_vid_pll_div_data(clk);
> +	const struct vid_pll_div *div = meson_vid_pll_div_get_div(rate, parent_rate);
> +
> +	if (!div)
> +		return -EINVAL;
> +
> +	/* Clear sel, preset, val */
> +	meson_parm_write(clk->map, &pll_div->sel, 0);
> +	if (MESON_PARM_APPLICABLE(&pll_div->preset))
> +		meson_parm_write(clk->map, &pll_div->preset, 0);
> +	meson_parm_write(clk->map, &pll_div->val, 0);
> +
> +	/* Setup sel, then val under preset */
> +	meson_parm_write(clk->map, &pll_div->sel, div->shift_sel);
> +	if (MESON_PARM_APPLICABLE(&pll_div->preset))
> +		meson_parm_write(clk->map, &pll_div->preset, 1);
> +	meson_parm_write(clk->map, &pll_div->val, div->shift_val);
> +	if (MESON_PARM_APPLICABLE(&pll_div->preset))
> +		meson_parm_write(clk->map, &pll_div->preset, 0);

The preset bit controls how the cyclic shifter operates:
   - 0b0: The cyclic shifter starts operating using the configuration in 
CLKCTRL_VID_PLL_CLK_DIV[14:0].
   - 0b1: The configuration in CLKCTRL_VID_PLL_CLK_DIV[14:0] is loaded 
into the cyclic shifter's internal state.

Based on this behavior, I think the programming sequence should be 
adjusted to ensure that the new configuration is properly loaded before 
the cyclic shifter resumes normal operation.

If we do not need to control the output level while reconfiguring the 
divider, the sequence can be simplified to:
   1. Configure sel, val, and set preset = 1 to stop the cyclic shifter 
and load the new configuration. The output remains at its previous logic 
level during this process.
   2. Wait for 10 us to allow the configuration to be loaded into the 
cyclic shifter. In practice, waiting for one input clock rising edge 
should be sufficient, so 10 us should be adequate for an input clock 
frequency of at least 100 kHz.
   3. Set preset = 0 to resume normal cyclic shifter operation.

If we also want to ensure that the output remains low throughout the 
reconfiguration, a more conservative sequence would be:
   1. Clear sel and val, and set preset = 1 to load the cleared 
configuration into the cyclic shifter.
   2. Wait for 10 us to allow the internal state to be updated.
   3. Set preset = 0 to keep the cyclic shifter output low.
   4. Wait another 10 us for the internal state to settle.
   5. Configure the new sel and val, and set preset = 1 to load the new 
configuration.
   6. Wait for 10 us to allow the new configuration to be loaded.
   7. Set preset = 0 to resume normal operation.

> +
> +	return 0;
> +}
> +
> +const struct clk_ops meson_vid_pll_div_ops = {
> +	.init		= clk_regmap_init,
> +	.recalc_rate	= meson_vid_pll_div_recalc_rate,
> +	.determine_rate	= meson_vid_pll_div_determine_rate,
> +	.set_rate	= meson_vid_pll_div_set_rate,
> +};
> +EXPORT_SYMBOL_NS_GPL(meson_vid_pll_div_ops, "CLK_MESON");
> +
>   const struct clk_ops meson_vid_pll_div_ro_ops = {
>   	.init		= clk_regmap_init,
>   	.recalc_rate	= meson_vid_pll_div_recalc_rate,
> diff --git a/drivers/clk/meson/vid-pll-div.h b/drivers/clk/meson/vid-pll-div.h
> index c0128e33ccf9..297d05302dad 100644
> --- a/drivers/clk/meson/vid-pll-div.h
> +++ b/drivers/clk/meson/vid-pll-div.h
> @@ -12,9 +12,11 @@
>   
>   struct meson_vid_pll_div_data {
>   	struct parm val;
> +	struct parm preset;
>   	struct parm sel;
>   };
>   
> +extern const struct clk_ops meson_vid_pll_div_ops;
>   extern const struct clk_ops meson_vid_pll_div_ro_ops;
>   
>   #endif /* __MESON_VID_PLL_DIV_H */
> 

-- 
Best regards,
Chuan

