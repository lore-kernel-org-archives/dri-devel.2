Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FEF4606A327
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:12:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=injuhkhL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C60A610E81B;
	Mon, 14 Dec 2026 14:12:41 +0000 (UTC)
Received: from TYPPR03CU001.outbound.protection.outlook.com
 (mail-japaneastazon11022100.outbound.protection.outlook.com [52.101.126.100])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B2CB410E81B
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:12:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TwSETSLR6deYv2GfqPaoTZ3zoV64dsIq5+U8KzrXkPr2pxazZEhujn9M4xjK7DAl8r3r8pH2oNy5gH2GcHfvc2ghfUcaiVv7J5f1IzSeDQBbGfO3dV0jgYzO1RwzRDTesizz8XHsUnRfYz0ZuhNhJP57j/Y7CdBRBJMVfQaaP0GeF4NQodSTQAMWQ+jMlnMN8XgMJvUQoC4ekx/JPHsL+ub6PfAv73AQNp2DZnN/0UAFIXBkoup6gv1ya0FnlrnDuSeCGarmBZ94280gMLkl01xbtRh+rfvYjP5PDbkmJ0S8MDyORDekGy0CQpP+GwbKessBjGJKQHeXcCnAeMYEeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QGnji02gl7vmTQJevBHSCNLJeTrktC506RvcMYRrlbY=;
 b=w80f3iwjgTGyHCXNQcl46tn/arg2wgfviG8cJ41yLj5ZzqeV5BXkVPX1W4THI0ALgZUna1F8dhbeISQpU+Rofy7eCSLmh249Zdch0GYMqvEECmjBNMgf46KqmH2qszV4s0XKVWz0zIjYJ921Omr8x6CKvRzfVu/wsdPgujH4GFS2ih+LAk1CkLfWfSSGAtR5FrOSeBE+p4CHKqp+UoBnnvFxt+4hLdgBprnO+igwzQNuCOGOZ3UZtjiWWBT185UFB6JBWPzkGgRyNLTYegXGdxawgs/cdHTfsvnfbqAGoL5cI6RU2L1f31SvNB0l4fAKzSlT+dgRsz5qZcVpYpU4rQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QGnji02gl7vmTQJevBHSCNLJeTrktC506RvcMYRrlbY=;
 b=injuhkhLBRT1aKkyn3ZnLRdZLgeVZEpMkEwfhJzNqtE3/xPVtBuvUQgooRVFtuW2mZWDtBy7nrhAs9+zSjyJ7B1jbgOq2VCErRc/8t73voqOmlnPpEypozhbljftNXbqDEM/9GM0lLWVOGEzjFQvUUqtgZ92/0V8YhO/ggnOxx1KkckakFQFlvqJyJjpamEL8KiMlKnKXcGJFFngqStH+2oHzpZRLCvYR1WYUhETEwoH5HB00k7wKUmpAB8rL8a2oHsWtgtf6FZoeaR/czvh4e2V0l9Tfs5S9jqAFWvQJDJ3DlYYlF47RcfbKSze1FM5ZesFHg6e7bGFn5ScaAYFMg==
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com (2603:1096:820:6d::13)
 by SI2PR03MB6662.apcprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 14:12:31 +0000
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e]) by KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e%4]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 14:12:30 +0000
Message-ID: <c786ce18-b296-4908-9e39-9fdd03d55ef3@amlogic.com>
Date: Mon, 14 Dec 2026 22:12:26 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC/RFT v2 04/18] clk: meson: gxbb: enable rate setting
 for HDMI PLL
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
 <20261212-aml_pll_clock-v2-4-e23b60e8a3d8@aliel.fr>
From: Chuan Liu <chuan.liu@amlogic.com>
In-Reply-To: <20261212-aml_pll_clock-v2-4-e23b60e8a3d8@aliel.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SI2PR02CA0016.apcprd02.prod.outlook.com
 (2603:1096:4:194::9) To KL1PR03MB5778.apcprd03.prod.outlook.com
 (2603:1096:820:6d::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR03MB5778:EE_|SI2PR03MB6662:EE_
X-MS-PublicTrafficType: Email
client-request-id: ca533a3b-00d7-4df3-8392-01d644018bb5
request-id: 4f42cfa6-2143-4bad-d886-08df59ec4a80
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|7416014|376014|18002099003|921020|22082099003|10067099003|261021121427099003|261021123027099003|261022105027099003|261026140227099003|261026121527099003|261022075727099003|261009223027099003|261028144727099003|261102123227099003|6133799003|56012099006|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: xoA+ZET32zYLsMp5AewQ8ZY4C8LPXzErqb0LuDOy6VpXmjUW1fsZ884oRNJc5X2ePMO5gwP+zOFaP7l9KalOlaumuIDezFgp/mk9u34dLTbEHDmbexXwX4jidLY3L7l6PLNFaeKxeuyTJJmT7IiA6UIv9giUFXtKSSM4buKlancBFj+IbI7ZRE8wA8YipzCWLS69D3moc2STjiPzV2Uab4GayooeEzj1zPyh/ipVSfjHeyUbVWP6u+LDKjxWcFCUAluRugmiCvy2j8eijhjBv9SAKtQFuypceFJ8bbyUOUWxpbF1iKbsrn70rWNc26QaqHNlN7+1k13ZPk7vs/soXU771jdU5Go0strRMD3JcRCRZYMMV/90iupAL84C52YiRAIu+ge9B66+lxiRk/gQFwN8j9R6Af2Lyw5My4wGdgcRN6GQ1L+zesW8VQf3ZTS+U6H4UohmIUldyIUYh0Oe/2ozP251jjGqwQUMCJrJrBCu1R4xeJ0SbNrX8NkNuCY9fBzt9imCmq0xMmXppx7GIDY9GTemFTGH+1TKVobQZG+gRYBBtKPTz784jK0I3Z3Nv8koid7eZUyrFSqT/GqmIbkzdYBtX0fb7jvqa5hA+8KaQIwnprkaS91WZnDDv7OEKGoeRW3frXzV/aA0TAJTJkL+C6zuT/9/Io15eNLZZqKdI/EWmVIsCoSQWdeYPBri11L9QtepflgYdt0Gs+8dlQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(7416014)(376014)(18002099003)(921020)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026140227099003)(261026121527099003)(261022075727099003)(261009223027099003)(261028144727099003)(261102123227099003)(6133799003)(56012099006)(4143699003)(11063799006)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZUtnWnhvWmYwTE4vQXkrRDlLV3l3TGd0dTFDb3BKNE1Telh4a3lpNmRwblE2?=
 =?utf-8?B?eXVGTS80eWl1SjNwbFNFNkpPN1BzdTcweTh5SUExQkExM2hqWS9RVUV1RWFn?=
 =?utf-8?B?RGQ0dzdkUWo1OElpS0U2SjFxZlJCOFRwbnRhTWljdmhVQ29nZWxhYy8yQURY?=
 =?utf-8?B?Q05VYktibjAzNWRnNXpuZkFmdFVCVHRjVlJYNXBnNmdMc2xteldtdWxWOVMy?=
 =?utf-8?B?Q0ZQT0V5OG90WEZJejhEUS9CSnBIcDBJbmllcTA5ODJCQm9xSlZrOEVoR21L?=
 =?utf-8?B?Wk1yYm9iK2loQkE1ZC9YMmtweHNKaGRkMXBJMm5ONUJocHBTdzM0QTV5L1RW?=
 =?utf-8?B?dTNQQ3JLNVpxQVZMMXlFVkV2NURhbkxYYXpCUnVEWHlvQnpOMTNCaEcvYm4x?=
 =?utf-8?B?cHhBcS9SUm8xR0VNREZGTTFKQlVNa2QvNnNxWks1K1kvZUlMaXJndG0yY2Vv?=
 =?utf-8?B?WGc0SFY2dzJNd3JQNWJkaXpicUdDQys0by9raXFSaFJKN1FiL3RNSThqTE40?=
 =?utf-8?B?c29OcG5oZ1JzZmxjamlqblFveUM3dnErY0lqL3JEcjU4SHEzZkNwQU1GUzg5?=
 =?utf-8?B?dEhhRHcwUEFMQ29GRGg0dmtyVXBpWTNzRmprbHplZElNM2h3T2Z1SkFZUlRD?=
 =?utf-8?B?cy85dm44SEhDTXphbFdvWWhxZlBxcXlaWWZFNVJhMTlNa0RyR2wyWUtqSk44?=
 =?utf-8?B?N3FhOEJlODFzK2xvYUxtUVpRUk5SZENUQ1pmdnhoaUZ5MFloRGNUZ3B1Q3Vk?=
 =?utf-8?B?RjMxci9rL3BlRkE2MmdKbEduYWRmZk15d1dRTXRydU53b2R3UkszamlWVERk?=
 =?utf-8?B?SHVLZWttUVh1aDRMWm56V0xCbHl1bUlBVFdqMGFyd0NWN2tOY2lqNDNsTjgz?=
 =?utf-8?B?QjVFcWNxeU5hcUdRZlU5Nlhlbm50d1BTRmdBckpibXk3c1JWaWh5YWo1MExv?=
 =?utf-8?B?cU1vMjE5MnFSVnBCTXYrTEtaZGkrR3hoejdSZEdmVDdmUkZoOW9pY3BaY3hs?=
 =?utf-8?B?NDM2akMvS0EvSXAwR292WWlQU3NsanphT1hLSzJ5aHVDOTM4ZGZFckpHY2o3?=
 =?utf-8?B?cklZTURGK3diQWV3Y0hJM0llRkd4cHlkS0cxc2wrbmJBbFJUeDcxSWZ3WGkz?=
 =?utf-8?B?K0dWUzlBc0NwcktoZHZwQTRTTmxBdUl2ZFZ6dG51R29QV3NKYXIzcjl3ajNC?=
 =?utf-8?B?RlZFZ2V6a1VGandBdnNUcXJaSHUybkJadTZUZWIzRVpSdDYxUHZWM0c3UHJZ?=
 =?utf-8?B?ZXFFMlhQWFlUYitVK29lODRQMnNLQlJtY2ZTQkhiQjZnVXo2OU9SZWt5VVpa?=
 =?utf-8?B?UnZqUERnd1l2b0tvbWl0L29ZekFCeGU3VGlIYmI0OXhNOWMyOTJjYm82NVVh?=
 =?utf-8?B?bGRRTEtIdEl4VnRHTzFVK2p1TEtlWHdZNnQ4VFhNbzZySXFYVFBGQis3Wmdo?=
 =?utf-8?B?QTJldkVMaVJNL0pWZStHQ3VkTUZZenNmTHZRSWh3dTdZV3laYkp2dzgzd1Nn?=
 =?utf-8?B?UGtsNk5iNE9KV2NSWDFxNUVaYXR1MHpWQVJVY29CbkZycGVuSWJ0dWZqZzJs?=
 =?utf-8?B?WDM4emFiV3pZc3F6VHlPRmdOM3ovZ0xDMFNNd2tnTXVTOHFMYll4Y0VIWDV1?=
 =?utf-8?B?RWVUSUUyR1Q0V0FjN2thRHBMaUVUOFlMMU45ODZob3kvamhqeWlhaE9MT21P?=
 =?utf-8?B?WE1Xb2cwVEUyK0sxdURXNHd3K1B6VGNDY0s3K3d4bzJhWk5UMng1aUdPZm9B?=
 =?utf-8?B?ZHUvZnlwbndteFBNVjBMdFNXTlRFVWVlZUFLcEVQeDdJNHpmNjlidVRzdk9I?=
 =?utf-8?B?aDd4Z1lUWmswdFVFcVlGbnBJcWJXRHJ2cEJ2TjEyV3l3S3VMbDhUY3BIRGNB?=
 =?utf-8?B?TTg2bG1jTHpkQkpEbEt3ZWUvMGJzZmRFMTBJd256cGJtb05GNHRXK3pNRFZU?=
 =?utf-8?B?eldlUk1Na2gyYU90ak1jSzlSTG1zZG0vNXZRbzRtRWYyMEVabVlNQTIwOFZJ?=
 =?utf-8?B?U1Uybml1S2tiL0xJOHk1YU9pWG81TXo3OXIxeE1xNWh1T3BJWFFsWXRmN3VJ?=
 =?utf-8?B?ODI4eFNpdUJKbXFqWjBVRHlvODlLWGZ0Y25Pam1ZaENndThkVEltZGhKQkdj?=
 =?utf-8?B?WjRxR3Y5aFFSY2Q3QjU1RWx1aCtMbXhOcnJ4Q2lYcitkcS8va04zQWRjWDRE?=
 =?utf-8?B?Q0hmSGdPWllvVXB6UkhTRVZ0eEF0MklFcVR6a1ZQeW4rZ3ZmczYzUFR2TTRM?=
 =?utf-8?B?My9oeW1YQTJhd21wQTYzbm1GR3IyU01QMVVvWjVManlBVlJoMTYzTmFxV3Ay?=
 =?utf-8?B?RmFoeWZRcTFIeU9SK0xFcjVvRXh2UFBiOTNiSGREWEVtOU1xWlc2dz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f42cfa6-2143-4bad-d886-08df59ec4a80
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB5778.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:12:30.8318 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 348E5d7gATPBKs7Rczd6OvI8rjRIjT311BrFeHnxIBdpesqJ0TN0JaHN8tO4IYmBwM9UE1M83qMGO4tKcyZDiA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SI2PR03MB6662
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

On 12/13/2026 4:45 AM, Ronald Claveau wrote:
> Currently, the GXBB HDMI PLL and its output dividers are registered
> with read-only operations, leaving HDMI clock configuration to the
> display driver via direct register writes.
> 
> Configure the multiplier range, initialization register sequence, and
> `frac_mode` parameter for `gxbb_hdmi_pll_dco`, and switch it along with
> the `hdmi_pll_od`, `hdmi_pll_od2`, and `hdmi_pll` dividers from read-only
> to read-write clock ops.
> 
> Also drop `CLK_SET_RATE_PARENT` from the output dividers so they can
> scale independently without always propagating rate changes up to the
> DCO.
> 
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
> ---
>   drivers/clk/meson/gxbb.c | 37 +++++++++++++++++++++++++++++--------
>   1 file changed, 29 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
> index 69ba06c367f2..e33d35505692 100644
> --- a/drivers/clk/meson/gxbb.c
> +++ b/drivers/clk/meson/gxbb.c
> @@ -233,6 +233,18 @@ static struct clk_regmap gxbb_hdmi_prediv = {
>   	},
>   };
>   
> +static const struct pll_mult_range gxbb_hdmi_pll_mult_range = {
> +	.min = 53,
> +	.max = 123,

Could you share where you got this parameter from? I may not be very 
familiar with the background of these older SoCs, but the information I 
have shows that the HDMI_PLL_DCO frequency range constraint for GXBB and 
GXL is 3 GHz to 6 GHz. Converted here, it should be:
   .min = 125,
   .max = 250, /* HDMI PLL supports fractional, so 249 might be more 
appropriate here */

> +};
> +
> +static const struct reg_sequence gxbb_hdmi_pll_init_regs[] = {
> +	{ .reg = HHI_HDMI_PLL_CNTL3, .def = 0x0d5c5091 },
> +	{ .reg = HHI_HDMI_PLL_CNTL4, .def = 0x801da72c },
> +	{ .reg = HHI_HDMI_PLL_CNTL5, .def = 0x71486980 },
> +	{ .reg = HHI_HDMI_PLL_CNTL6, .def = 0x00000e55 },

Also the default timing of PLL configuration here is different from the 
documentation I got.

-- 
Best regards,
Chuan

