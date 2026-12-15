Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03214606A321
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 02:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=hC+zTMFo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5935210E156;
	Tue, 15 Dec 2026 02:43:53 +0000 (UTC)
Received: from TYDPR03CU002.outbound.protection.outlook.com
 (mail-japaneastazon11023092.outbound.protection.outlook.com [52.101.127.92])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5390010E156
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:43:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j/YkWz+sj/iYJ+qlxOiGG3GGyJRLJewoDLfMllXYKW7LB3slSjjSRC+9sq4CSJsIkg5irkHfBYZ1WNFMmx73uDS7L0enwejhV2Rj9dhvVgFtn2Fr1foa5XkDGATZ+whlLS9wPnkYSdhqYU/iz3a3amspwcHJ2j1jCHz372vFcfScM31506mV6rAB4oiP9IQN0FcaIvNXVWlnG4lnvqirbOwEuQCZh5FqUhpBBQiCzmDP0RoDk0WgXz/YRLQhWoLwGywlfOrhKDwHypZozv0Y39QULRFuyc4ptWwFipvwUChlQdA5cB6RTsd5p598fdZh9BVEK+FJS6q33zxfzY1NRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Rfi+xpDb8f0BVopvRYY424DOKILJhHybaCDYdIwSVN8=;
 b=GTOmxCTgYcPVnne3ZfYRx0pCXalULQus96dgaJAfSS8Xz9gzvETDVycZsCmZD0yrYX0MnYlur7rM+H9llaaQk8g+HfTYpQ8EeK9QSHtuuRqw1q+CucbFTzBbWlkrnBMTU1FU7WVuRMGmeozMZ9eyZG9glxjRuF3Auok1YgL0N+XatjK7AifT54YgWnWZtBd1p3Juk1LRf8tPPDnPDJ20hVYnzJq83VIpAi5Q+1EIS5qEQvEl/cmdZkIf+J1PVaKMbNG8nlk1jQTGAN5ul4uckbxujeeNi9jS1gZMyCCX7UA7DIRW2PiG06GYL6FasGfuTmwrxrWJUKYfjstHbik0Sg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Rfi+xpDb8f0BVopvRYY424DOKILJhHybaCDYdIwSVN8=;
 b=hC+zTMFo9+OK4WgEl/YariUCjKbVkELGQPkzQRLVEPWUxWiTyQWC2+CHETUDyhQIGaM7+mvZs0/GA9cIXxlNnFM+TORTjVrEbicvwks2bDRVvh46NhZqKsTHW5fE2f8+VGMTDDAIzZekCsm1sYt88wndaEoQrcuIvtXkQNrbiUIiGDXG3tTdEVLXe76gYarpYar3ZYOitwdyuR0iJNKmHx2Osy9EL1hnP+duAh4g/1qMPed/vADaqY2/yb9KxqA6on/oBIquf9n135IPYATZmhO1gLFLilfDQ50EIWybOyaqOno/k003HOFlcNGNfUNa/rcC6iJ9A7buBoksLChkbg==
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com (2603:1096:820:6d::13)
 by KUYPR03MB10142.apcprd03.prod.outlook.com with HTTP via P2P;
 Tue, 15 Dec 2026 02:43:42 +0000
Received: from KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e]) by KL1PR03MB5778.apcprd03.prod.outlook.com
 ([fe80::e1e:5c95:a889:828e%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 02:43:42 +0000
Message-ID: <141688ba-455f-44ac-aff8-970487df9720@amlogic.com>
Date: Tue, 15 Dec 2026 10:43:38 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC/RFT v2 04/18] clk: meson: gxbb: enable rate setting
 for HDMI PLL
To: Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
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
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
 <20261212-aml_pll_clock-v2-4-e23b60e8a3d8@aliel.fr>
 <c786ce18-b296-4908-9e39-9fdd03d55ef3@amlogic.com>
 <848a712e-c957-4bbd-a278-96c7eead57bb@aliel.fr>
From: Chuan Liu <chuan.liu@amlogic.com>
In-Reply-To: <848a712e-c957-4bbd-a278-96c7eead57bb@aliel.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SI2PR01CA0029.apcprd01.prod.exchangelabs.com
 (2603:1096:4:192::8) To KL1PR03MB5778.apcprd03.prod.outlook.com
 (2603:1096:820:6d::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR03MB5778:EE_|KUYPR03MB10142:EE_
X-MS-PublicTrafficType: Email
client-request-id: f7cb456f-bd67-451e-a558-2e789e2571d5
request-id: 8fa2bfd3-9adf-42d3-b5e9-08df5a553b02
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|366016|1800799024|56012099006|11063799006|4143699003|261009223027099003|6133799003|3023799007|18002099003|22082099003|261102123227099003|261022105027099003|261021123027099003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 3Tr+y9mgLwvOhi9wrNty65UezHwjCKqAMteEWIjNuaGBvgl5rzpPNDd5FKAI6kfrjZ7A3Rm8sNcb0e+3YOtjzBuHG9ROgiYLwfPi2KMCKOhMrdiuJ9iOFnS+20zhvDK/KUAiU1zCFMG9rH47CC51c77jmKWNTWVIEVCj0bHC9kXl97SztNe/O/gBpNozUA4XZaycWk/hRmaz3zfDHzwiKY+LLQbLFmh66NBMEhyy4ZGlGw9twiXbVx08CckhuZe1u4ixmHAg+lMTlbhiBFzfd14r0Jjcp4Tps0+591HYLf65T63ldFEzBYtNwNKLam2TZ5JGx7eEjZ0jhTt9PzU9e19xuWT0TEUqcDQ+CRwSEVrzdXFYHo6nQykHuL+F323D8Xk7KIgTs3foAEcqMRGv7llkvJbo8za7l3nYF+uinBdiqNTgbjkLGXKO3g4Zdb4+rIOZymUUybrhCX5e+g/Qb/h5eKAENwJeAq0RA3KKcqWcKRK7BQPEyxb8eamMnM7CPybRBqSsmqbJv5U1Rt6LSvVgM6hIgDz+hIs6OyQOY0iM1zOU0YKaD5/M6xH4DjKiHx3ozyEEfCcAQtZqtpTeOBLm+MkIxy/mx4P5QkDYETGtdlZEbC9eZbh/0V3R4ByNSXPKnK7Yixx+YKMGKu1sE7CIfqAQVJ+qUZrQa2ivRAw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(366016)(1800799024)(56012099006)(11063799006)(4143699003)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261102123227099003)(261022105027099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MTRsMFFTSHRTazVNL1ZaK0NhUGVLQ3lwb3BUcWYxQVA0WDQrOWJDMVlsdTJF?=
 =?utf-8?B?RDZ4UTVLLzV3YWhvL1AxL2t4WVMrd2VNMmFnUXpBZFF6Sit6MWxlbVBmTnZH?=
 =?utf-8?B?NXhXTGNYZWRTUWhJN3J1QXJvY3pBZ2tmU0VnYWdjeDdTUDQ4bERyVnRTNHQ3?=
 =?utf-8?B?OE1wSVdzZ1I0YzMrcC9ac3BsT2Jnd0piYlhqRHY3ek1DeTU2OGtCc1pNVEtJ?=
 =?utf-8?B?UDlQa3NvL05LM3VTRE9lZkdIQ1FMWVV4TERkeWhGNGE3ckd6dis3U3N5cWhR?=
 =?utf-8?B?eVNHY3kva0l0WjEvYWl4UEduRmE5MEJhYjIrcnVad0ZFT2hkbFJBT3VhSldw?=
 =?utf-8?B?UXR1OEtEZ2dCbE1qZWtWbTBNNXY0QU5uQkZUa3crcWZ4dWN3QXZrS1RJdGxU?=
 =?utf-8?B?RFFTZDdPdWxoTjFyMGM5TDhFT0FDNEtqM0NGYzd4TXBqemtJMmp4YU5xTmdn?=
 =?utf-8?B?aEp6OTFLQ1RJay9kUTFuNjlYeHU0ZHZQaG11UmNDSWdRWndEcko2L3JkUlRD?=
 =?utf-8?B?LzYzN3B6eW81T0RoNmtBb2d0L0drMnl2RTkxdkhKbklleDBLYW1kSU55NHhK?=
 =?utf-8?B?NW1tVWFiQ1VJRmRWZEFjWllDeml3d01GT05DRFJJcllzcTY5UDNkUGdlS05B?=
 =?utf-8?B?YzNVNGZ1SWxibjh4STBxbDNzU1pWdTlROWNXNnZaaHFNc1FYSFhoTnVVTThS?=
 =?utf-8?B?UVNxM0dRQ3F0bXFLekJuWlNiajh4NVNmUmVPVytPNkh1Q3BBekliV01ldDJo?=
 =?utf-8?B?cmhQVnVJVkpWM2lCS2lVaEtGRmRzTVNwZFBxYW13bk1SUEpKc3RZRHozNitk?=
 =?utf-8?B?YmdNc3lCM1UwYzBjV0hIZ0dTMHlFdWcvUlYrWWpuQ0ZDVjVsS1BQdjVoRzRl?=
 =?utf-8?B?NVVrMHY0cXppVHJZS0d1TUpHQmVDdlNIZ2Vjc3IveXU1bXAyZUR3N1lhdkFM?=
 =?utf-8?B?eEVmQ1N3M1o1WFQ0dWR6bkdXaVZUYU9IcHZiYkNLNVNTQmg0c09DNFA5SGFZ?=
 =?utf-8?B?WGhISHRXZDNjVFQxbGFNanZ4cnNYMGE2ZUs0YzkxaU9WU2Jpa1J1d1Z6NWsx?=
 =?utf-8?B?NmVySDVJZ1dIRFlpT2VuZE41aVhNTysyTWQycW9oVExxYWExeE1BUWNHSkw1?=
 =?utf-8?B?dDBpR1g2bUFWMUwxT0VmckdxTjUzMmZwSXVBRkxTZCtuenl0S1FtbXBOMThU?=
 =?utf-8?B?MnVTaDc4aXdIMXUvVjFZN1JWSnpxVzh0RFZZOGp3OTBrZlRWTGNTUmE2dWVh?=
 =?utf-8?B?OUpIaHd3cngzLythNVUxSUIzQVdOaTg2MS91SGVrY3FkT3hVZy95eWYrczU2?=
 =?utf-8?B?S3BIWThBYVJJSmVBOE9jWUVYV3A3bHhTazVPSFNGQ0YwZzRTWmdvV0NwKzY0?=
 =?utf-8?B?ajdiUFJCanhSRldWM2pTYktNbmJyWXVzUnRhMkNveVNhdVBEQU9IRXRJODNk?=
 =?utf-8?B?dkFVNDV0VDhZM3ZmeFVDak1SR1BZYmp2bFVRZEJWdGFDRmkvNm5TM3V5Mjkr?=
 =?utf-8?B?K0ptc1RNRVFCdkpMT0EyWm9NUisxOGg1NEo4Zkhab0RXMVJNQWdRV2U1c214?=
 =?utf-8?B?VzNiZkJkYjcrbjdpOGFQdzFubWFaYVpTU1YycjR6M3RHekptVUpTNVl5MjFp?=
 =?utf-8?B?d2ZYMXJFbDNNdDJleDNVbVE0ZldiQng1L0pDT1VINTNHbGVrMmtIcWRiaWkx?=
 =?utf-8?B?WmNCbUxpSDZiMTNRVUxRaVphYVBsU3dUWi9nTmVGVnNYRTJHaHlERjk2OGJS?=
 =?utf-8?B?MEp0S21vSVBzQk1GNHNFdU9jRVRHdEU1bVgwWEE2cHZCMXlZZUQrNHZQajRG?=
 =?utf-8?B?amxZZ3dCS0RhejI0UjRDd09zcG10cmplOHdkaDloODZBaDUyYjlxbGFMZlVh?=
 =?utf-8?B?MEM4dUlKcmpabU5DNndldFNkSEUzQ0NwY1ZKZGxtRWkrMTZ6TmR6aFdIZG13?=
 =?utf-8?B?Q2pZRVpuRUc1ZlZqNkJpS1p6c2VhWDRFOWN4OVNYdVZ4cVNvUGtQRnVRODlu?=
 =?utf-8?B?M2Q2dXQ1cDFWWEhrV1dmR29yRkJvaHkybFh6enhlaGVsME51T1QwaHJFY25r?=
 =?utf-8?B?cTY0MjdkZm5lam5iVHp5c3JqcnViTjEyb1E1MEVqMm9WYWhyUG1kNjFjLzFv?=
 =?utf-8?B?QXNzSUhaeENQWXY1SFdkUW1ZMFlIdkJLcFMvUzh1Z0lZdDc3RW1IYnNIRmlj?=
 =?utf-8?B?azd6VlFNLzlnL1E4aDUzeGZmMkJmcWxaR282b21OKzVpWXdiM25RVEZCYnJl?=
 =?utf-8?B?SDRacmdrMHdHMlFNODJjdHpqdnYwVk1ZdkxyUHBKT1kzZGw1Q0hHcWMwSS9L?=
 =?utf-8?B?cjdPbXBiNjhrWEpKOXhzdHRCdUZsWHd2ejZzbklGT2RKb3p2V3VzZz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8fa2bfd3-9adf-42d3-b5e9-08df5a553b02
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB5778.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 02:43:42.0751 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Su6RwZoM1L6Z881sgVUvf/prIyns7QOaylZLHMOxuvgLXnZm+8/IIpy+cNz4tTHuEsqKj245aHEPY8tZ9qLDpg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUYPR03MB10142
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

On 12/14/2026 11:11 PM, Ronald Claveau wrote:
> [ EXTERNAL EMAIL ]
> 
> On 12/14/26 15:12, Chuan Liu wrote:
> 
> Hi Chuan,
> 
> Thank you for your feedback and your help on this series.
> 
>> Hi Ronald,
>>
>> On 12/13/2026 4:45 AM, Ronald Claveau wrote:
>>> Currently, the GXBB HDMI PLL and its output dividers are registered
>>> with read-only operations, leaving HDMI clock configuration to the
>>> display driver via direct register writes.
>>>
>>> Configure the multiplier range, initialization register sequence, and
>>> `frac_mode` parameter for `gxbb_hdmi_pll_dco`, and switch it along with
>>> the `hdmi_pll_od`, `hdmi_pll_od2`, and `hdmi_pll` dividers from read-only
>>> to read-write clock ops.
>>>
>>> Also drop `CLK_SET_RATE_PARENT` from the output dividers so they can
>>> scale independently without always propagating rate changes up to the
>>> DCO.
>>>
>>> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
>>> ---
>>>    drivers/clk/meson/gxbb.c | 37 +++++++++++++++++++++++++++++--------
>>>    1 file changed, 29 insertions(+), 8 deletions(-)
>>>
>>> diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
>>> index 69ba06c367f2..e33d35505692 100644
>>> --- a/drivers/clk/meson/gxbb.c
>>> +++ b/drivers/clk/meson/gxbb.c
>>> @@ -233,6 +233,18 @@ static struct clk_regmap gxbb_hdmi_prediv = {
>>>        },
>>>    };
>>>    +static const struct pll_mult_range gxbb_hdmi_pll_mult_range = {
>>> +    .min = 53,
>>> +    .max = 123,
>>
>> Could you share where you got this parameter from? I may not be very
>> familiar with the background of these older SoCs, but the information I
>> have shows that the HDMI_PLL_DCO frequency range constraint for GXBB and
>> GXL is 3 GHz to 6 GHz. Converted here, it should be:
>>    .min = 125,
>>    .max = 250, /* HDMI PLL supports fractional, so 249 might be more
>> appropriate here */
>>
> 
> The values come from meson_hdmi_pll_validate_params() in the DRM driver,
> where they are documented as "empiric supported min/max dividers". On
> GXBB, the DCO parent in CCF is hdmi_prediv, fed by hdmi_pll_pre_mult
> (fixed factor x2 on the 24 MHz xtal), so the DCO input is 48 MHz, which
> matches meson_hdmi_pll_get_m() ("The GXBB PLL has a /2 pre-multiplier").
> 53..123 therefore gives 2.54..5.90 GHz. On GXL there is no
> pre-multiplier, the parent is the 24 MHz xtal, and the DRM range is
> 106..247 (2.54..5.93 GHz).
> 
>>> +};
>>> +
>>> +static const struct reg_sequence gxbb_hdmi_pll_init_regs[] = {
>>> +    { .reg = HHI_HDMI_PLL_CNTL3, .def = 0x0d5c5091 },
>>> +    { .reg = HHI_HDMI_PLL_CNTL4, .def = 0x801da72c },
>>> +    { .reg = HHI_HDMI_PLL_CNTL5, .def = 0x71486980 },
>>> +    { .reg = HHI_HDMI_PLL_CNTL6, .def = 0x00000e55 },
>>
>> Also the default timing of PLL configuration here is different from the
>> documentation I got.
>>
> 
> The values come from meson_hdmi_pll_set_params() and are the same in
> meson_venci_cvbs_clock_config().

Thank you for your feedback. I have been busy with other things 
recently. I will sort out the historical background of these problems 
later and give you feedback. Thanks!

-- 
Best regards,
Chuan

