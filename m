Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF0F606A327
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:17:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=vK7bfMqy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F0CF410F62D;
	Mon, 14 Dec 2026 14:17:07 +0000 (UTC)
Received: from OS8PR02CU002.outbound.protection.outlook.com
 (mail-japanwestazon11022119.outbound.protection.outlook.com [40.107.75.119])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DFE4D10F62D
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:17:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D0Q277L1qGsdlOCjjlttby4RHCN9M6nMmfYQW7i0xe3oY3Zb4OjrgOCVIqpRIe+lNombDsU82faMm4j4FLuE+jfscqneZWCtXE2595kZF95aAJE+eiVDO0+M/qmRjit2VfI9GHNl08iR73xOtxWSm1Cj59C1ubHNJab7UXs9UwtuNTLWRhLk++rxhuB/vjVFYu7Y/gEHLkVlY7L6qd9LiihBvmNq8oGXz1qnw/EzxyX3H2bZm0NucX7YLJMTX8+H9lt3cdAyKpD/+Q1z/1BYTAFYTgTlPwBv8JQ4IbNT3g56WDFjDtIi+K6h7zf66msNv6NUNxUx2MV1HTviA6DRZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SRzL/pF9KjkZUZkHeCfXiOW5T5ML9rETx4COgmYKqKI=;
 b=PCFUmIGsAazCyHqwlYL86OjK1KMkS7VjCHUXMXbDPFrwi5O3LGFhIQabHqJQshLtyB77OF4QfzARSlNQMQ4DKX31v4eAYIXfevahB69QcKXpubzApTPZT/ANbV18FgsGpVLjCrkDmajMqG2YWpAaxSDCF58usU0mAw0jIQYctc4nzpMgqx1vrL2uVlbcAO1rYR4mi9Oqe+LTSHxO8t9xNBoKi62j/B8wae/yD+feej1uA6SF3zuLrEWuFzFWpJj1n+RtTuS2ji5xOUqYM8QraCPn4IVF7G5D9E6MBnK7iymXW2ry2YEGriVNbbPp1JtbLJFU1hk/6BGc6D/Aqwn4qw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SRzL/pF9KjkZUZkHeCfXiOW5T5ML9rETx4COgmYKqKI=;
 b=vK7bfMqy85hKsIadzftuq0mycPWoArw6sn5yNZTH6NOsB1IGYSs6h86ne+IbZnhIykdvHT+ZaOVTfEDgEihIPCzSPQ3w6Q+5TvlAF0yeoU8aW9wNxYEy51IWE12xKdd65oP0O/W8EWFu43PfMa6FTfDNMj+tjola3dq3ysu5DAZtVPjWwI5OfknRC1e0EjLsaCCi/qy+MHslRE6rj600j6X4V+Tzh8zMAHJ4cpLoa1pAncIB5vun15SJmCK97zI+aAzG916suGb651q4S+wb89EcxQeu8oC38RQYhXHUxEkmRy5MXlpPbOcEImTtaVxgA87Smks/MGu0WJSpVuu8CQ==
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com (2603:1096:820:6d::13)
 by KUZPR03MB9783.apcprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 14:16:55 +0000
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e]) by KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e%4]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 14:16:55 +0000
Message-ID: <bb4e217b-4c82-4eec-807b-696f7c1a88bb@amlogic.com>
Date: Mon, 14 Dec 2026 22:16:50 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC/RFT v2 06/18] clk: meson: gxbb: enable rate setting
 for vid_pll_div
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
 <20261212-aml_pll_clock-v2-6-e23b60e8a3d8@aliel.fr>
From: Chuan Liu <chuan.liu@amlogic.com>
In-Reply-To: <20261212-aml_pll_clock-v2-6-e23b60e8a3d8@aliel.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SI3PR01CA0006.apcprd01.prod.exchangelabs.com
 (2603:1096:4:296::19) To KL1PR03MB5778.apcprd03.prod.outlook.com
 (2603:1096:820:6d::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR03MB5778:EE_|KUZPR03MB9783:EE_
X-MS-PublicTrafficType: Email
client-request-id: a48c6ea8-d3cf-4464-8c61-ad6ed1065fa3
request-id: a759f189-eaef-4f9e-2a1a-08df59ece837
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|7416014|376014|18002099003|22082099003|921020|261022075727099003|10067099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: Df+LpcT7jFeuhrtFQlzjJAaf179kHa4FuMCOgsVrg7405ditwjQg8KXbqQX4PaGuTHLEVXnZL43LREkQdgNKxu1rIEi3GCuoiNj1/wzS0W8nx9qqbJqxP04e1lXYK3PPk2n9ytuYbGJFQ0Q2RG950t/RBZiLiU1NbKzPu7TsL49alX9gnShTmNSPSDI/KciN4xUzc88OkpbIvlMMaTGRfvo8cPjQ1uwCanQgcpwqN1K20Jt1dCpcoA5J9MVCyRBL8ZDSM420S6PHyqal5Txh9d9nLfns05oB6wRBOFMCSP8iDyfnqzQqluEIWOyr9B6uAYBjXwsd/YwsKoU+z8QI6NsGuxPiQeCLzBoUck5c9jMFUIOq0LP0nyFYIJW4+1/DCkt4Z0/5av8wfEpnZLk7aqAjlHYBc0tNJ4fczJTqbslp7z1eTG9zUNINHvuNZQRqT2SUf3SBiJJRRAGJNCP0kj77pNBBcZXMVDdJyDe0+VS6oGVgQouKMrLjz/TfMmh56zPzmQF9O/efjz/vpXaf7oggPvyuhkyoTcmS1U3vwtZ9T1hqxcusqSYvGihYXYauMvrHA1shtB6guu9SnaiBtvo0mOknTeovpf1axz0hvZN9SkjzFee7e0Lgv+PfNjpSvX097ldN27oAXxDEUhlPd4sFMcYdHBmgN5iomSymq07iLpyyImVXDr+oWKOQR7Pxl44oCUZvkk5TzKDW5FCCjQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(7416014)(376014)(18002099003)(22082099003)(921020)(261022075727099003)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WE03YkxTRjROblZyVW04WVpoZGpxUS9LWWc4d2sxeThhZnYwK0dEcWVpVmhz?=
 =?utf-8?B?ZlQrMjhWYTNZS01tNTFWRUlYVWt6UlZMdGM4ZktITTl5bkV2SjNlSmFla2JQ?=
 =?utf-8?B?RDd3d3VVYUMyMkJqdkZOUndCTisvN1pGUUdzampIejA2dE1lSHZUbkJrZThH?=
 =?utf-8?B?UkoxSVlpVzRoYnZWQjl5eEFQVUZXWGI0aTUvUkIzSHd6amV3ZVQ1dWYwNHQy?=
 =?utf-8?B?V2JycUdiSDFScmFIZW92TStES2pCc1l6OUxiRXJ3KzVtYzZsUS9zc0FsdFc5?=
 =?utf-8?B?Mmk5aFpLM2puUm1PMEJUNkcyQ2hqNFBqd1JYRktIZUo1UjVrZmoyQXpyLzh1?=
 =?utf-8?B?dHhzUG5QNEtyTVFSZWdjczlrdU5TVXBuUzM0WmQ0OWhRd2VCMjhKZ2N0dFJs?=
 =?utf-8?B?bnZDUmtVSjJXbUpEM2V2VXNEbDhuaXNEbzJUYm5QZVd3YzlwZ2ZucGRDV1Rv?=
 =?utf-8?B?OVJiV1g2RXlyQ0lFWVBOa3FWU3hiSGJuNEJFTVUrQWIvTEVmRklhRnZSQk41?=
 =?utf-8?B?elhoRWlhZ0lLemplUytJT2hPQWp5YXUrQUlKankyOE1PTHo2Z2tnR1U4M3JX?=
 =?utf-8?B?cDJuNDRKK0lmY1lZWXN4MkU3aDJmU2RTR0tya09LdnlRYll1Yk1hbTJpK21T?=
 =?utf-8?B?cXdMT0U2QW5TRnA4SS8zMFdCeTdVVElSd2ZuQysvTG1YWE03bWNTTENHVGJM?=
 =?utf-8?B?ZVpwWENXaXBnS0h6ZVRJT0Q4ZEkxa3dhRk5OWHh3Uy9ScklkcUFpaW5wMjFD?=
 =?utf-8?B?Ui8rS1NrUDZNblQrUERWMlVhV1o2QWhueGxsbHdYTnFGNjg5Y3BGM2U0SFdL?=
 =?utf-8?B?TnNZZ1Vob1dzdDd1S2JNN0NxVzRSVElocmtKdzJMaFQ1L05Ia0ZXRTAxbExL?=
 =?utf-8?B?RDBUTjdudncvUm5qOHBBOENaaGFvVmV2am9HSlpUSkhCVzlBYUx4c1lpbm0x?=
 =?utf-8?B?Q1JQdFYrTFZremYrMGVHMGdzM3dSVitDOHBDandtdTRPaW8rL2t1bHAzTGxk?=
 =?utf-8?B?TUVWVkV0NXJQaE1DajREQ0JWekw2dE9ZOGs3MlJKbEh5aGR6bjZPbnNsQnpH?=
 =?utf-8?B?N3pycUJ1VWpFWi94bU0vQ0VreU8xaHAxYVU3L2ZuVXF6VlVoWVFGNnFjWmdu?=
 =?utf-8?B?Rkt0VS9DSldqZ05WZXJyUUhKZFRFMWRNK08wdW1iMXFQb215QlZiaG5mNFgv?=
 =?utf-8?B?RGFJY0RSQ1FlZlJ3SGhxL1pTSkhuV1FobUdkcXRTMTdCbE14Y2F2d0JzU01D?=
 =?utf-8?B?K09Ga0NrNENIV3UwQW1pQ0pRSmN3K083WXdsNVhySW9ZdTBhY3hrNEx3ZkNT?=
 =?utf-8?B?bzNaZXRqWVJhSlVacFM1ZGtrZGdEOGNMSkRhOTFOUThUNVRxanRUR2pkYnY5?=
 =?utf-8?B?TTk5T2ZkdzAyQWN6a2hoVFJCV0RWZDVrSzZ6QlhGaHN2Z3NEb2xyd09DbGVu?=
 =?utf-8?B?UjBwV3V6M0JaR1JyTkJ1RnR2VXdFd3NrN1lFTE4vdmV1dURwSjl6MlFQSU5W?=
 =?utf-8?B?M0YyampOU1lMUmltYk5lWThpNXFwM2l3NHZOZ3dxcFQ1VlZCeU1ZcyttZjN6?=
 =?utf-8?B?d0M0TUE3clV5cnVyU0hCLzFqWnRzcXlQVUFGeXdteWh2UXc1RzllMGVoVGEz?=
 =?utf-8?B?QXRSYml4cEJ4VjIzK09WUTVHS3lDdklObm5WVjg2WFZET01WcWo5aWd3aXBy?=
 =?utf-8?B?WHE4YStDa05wSXhXNG1JZWwyR25XcEMwQWpBb1NVVU95R3JaR2wwdWRhRWtM?=
 =?utf-8?B?U2FnN1RHT3BWcC93NUIySCsvTGFrT3U3VDh3ZEhvUmd6V2hiZXdZSTI5Y1Ix?=
 =?utf-8?B?TU01Q2hFRGlFNndzcXNjaUhxOFlSY2k4YzVsWkFGSTBvK0lQWisvVlpvdHly?=
 =?utf-8?B?UjdsajNsZDVDaUpyMXRBRDJWV2JaekJxQU5QSHJOUFltNVkrWG9CTFU2YXgy?=
 =?utf-8?B?MURNbHl0cnZWUTlIaUQ3ZXp4dU5xcXJGME9QemFGRUZHMWhuT2xaZjA2OVJP?=
 =?utf-8?B?ODJldi90LzB3cWFLR21YUldWMWxTV1RVYVVFSFRzcXRDczg1eXdYTXFGeFB5?=
 =?utf-8?B?Y3pzM0hNMVoxdmRveU5COEg0YVFiNldlUUVhRFBwSVdoOVRYcHJTNHhIbVpQ?=
 =?utf-8?B?anlaSjQzVDhEdTZnRi9QcnpEdTFpUFRIck1pUUNDemswSVBNY1lvN3NQRm9W?=
 =?utf-8?B?eDhkRFRHUWdWZzR5ekxwTlg1ckdpS1A1aEFxYjZ3WGpSR0l2VzdDYk5LKzk5?=
 =?utf-8?B?TEVwUUJmcThWemJSUDY3RnVDMVgrTUduUkxhNStxekFyTk1rdkxXYTcxOE1k?=
 =?utf-8?B?KzRMNXN0Uy9OL1lSWjRsRWdmZm5WMzQ0TUlLV0VKVlF6VUZtNzV1dz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a759f189-eaef-4f9e-2a1a-08df59ece837
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB5778.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:16:55.4193 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rtXAxlT94MNV4WPALZ57W5idRY+lGnDvwcEoqnJvjeJ3rFF7/euLjnIMNVvwfA55QgFJlmVnLEVK/nZ7IVKKeQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUZPR03MB9783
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
> Now that `meson_vid_pll_div_ops` supports rate configuration, switch
> `gxbb_vid_pll_div` from read-only to read-write clock operations.
> 
> Add the `preset` bitfield definition in `HHI_VID_PLL_CLK_DIV` and drop
> `CLK_SET_RATE_PARENT` so the video PLL divider can adjust its ratio
> independently of its parent clock.
> 
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
> ---
>   drivers/clk/meson/gxbb.c | 9 +++++++--
>   1 file changed, 7 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
> index c2175da6c8d8..d30c38a31f85 100644
> --- a/drivers/clk/meson/gxbb.c
> +++ b/drivers/clk/meson/gxbb.c
> @@ -1967,6 +1967,11 @@ static struct clk_regmap gxbb_vid_pll_div = {
>   			.shift   = 0,
>   			.width   = 15,
>   		},
> +		.preset = {
> +			.reg_off = HHI_VID_PLL_CLK_DIV,
> +			.shift   = 15,
> +			.width   = 1,
> +		},
>   		.sel = {
>   			.reg_off = HHI_VID_PLL_CLK_DIV,
>   			.shift   = 16,
> @@ -1975,7 +1980,7 @@ static struct clk_regmap gxbb_vid_pll_div = {
>   	},
>   	.hw.init = &(struct clk_init_data) {
>   		.name = "vid_pll_div",
> -		.ops = &meson_vid_pll_div_ro_ops,
> +		.ops = &meson_vid_pll_div_ops,
>   		.parent_data = &(const struct clk_parent_data) {
>   			/*
>   			 * Note:
> @@ -1988,7 +1993,7 @@ static struct clk_regmap gxbb_vid_pll_div = {
>   			.index = -1,
>   		},
>   		.num_parents = 1,
> -		.flags = CLK_SET_RATE_PARENT | CLK_GET_RATE_NOCACHE,
> +		.flags = CLK_GET_RATE_NOCACHE,

vid_pll_div needs its input clock driver to work (here "hdmi_pll"), so 
you may need to add "CLK_OPS_PARENT_ENABLE" here?

>   	},
>   };
>   
> 

-- 
Best regards,
Chuan

