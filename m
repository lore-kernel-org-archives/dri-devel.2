Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9290606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:08:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=ln+AnvZ8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A6DCE10E4BD;
	Wed, 30 Dec 2026 10:08:41 +0000 (UTC)
Received: from TYDPR03CU002.outbound.protection.outlook.com
 (mail-japaneastazon11023082.outbound.protection.outlook.com [52.101.127.82])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CD49E10E094
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 05:50:10 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dqUcj1KSrMqrvqaR/lvqEypnHOJFeqN25X39jyN/UVV7tZtMPivD6f18yYIHQoY15jIEd/dpNhK8oRD7rpXB9Itzon76/Lz4cfwknaxNitzLh3h2y4B6wUPO2ogjqJDODLRNVu8MGTxY0+Y1kOz40WtSwCiKcBMMqB5+7zji/TzEE38keCghUxUED/I3PoS2p7BE1Nr+UEWIOoAtfu73OxltGr+xIfwDJIj+WO3AKTN+vlNtM9qjxVytoM4bV96n01Bm++JZqOpoR551/kZMLADtTPKa9yVzi/R4GIN+lHnUtYsjuWnCKXieH/kL/tg9itet4xtb4X+e2YZ+7eXoyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hpswwMfB+nZp7nk2cTisGFNIenLJv7DAx8hemViFtmc=;
 b=GZAbPurCehauNJdd+tVCeqEFGA6aSTE4ntOiscF7SS2+VxtKtkdXO6NBTYtt2lTyL1lRtAhvkwPlaj/kVc/98VXWgAZtqSCDqVTp5S66qLGLKlA6eKNnKQ4gCPZF/HpFKoIBv9Pjgm9kcl217Vp2SvevcI2zhjZsGJSHemKi9VDsoygU9F91pmsJ2JlzlEVRzHX0jK5uBUuV/agffxsC/Men9EG25ktg6xg+YAaK8+V5FUR2g+jH5Adn4gUc800o0HuInt1nZPWbGbv9PMS+Sz2FsvC1jiEjjwk9qR354kMwBeEDLFKD1eTcN+JPcGxplJvhQJu+kiklv+fl40N9Jg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hpswwMfB+nZp7nk2cTisGFNIenLJv7DAx8hemViFtmc=;
 b=ln+AnvZ8MIPSyPMEuPEpfLVwk7YFfqKaMGEa/gwIJkWdLh56K/lhadCur1CvZ3gtlEbfD68k98fDQrrBACUeX5Fr3OJop1MV74w+5Fu1OvH6CdM3QQv38Ryi9jl8ZXYFJg/83LNlE4cIYFQ48ouUUkXPO2krnxGMQuIoCT/07fn6yAbiv9skKL5Si9gSGyFp9e3hZJ2oUjsQGe+PBhiIIcjhLPhL+iwNFnO1YoMLrYpGEp28+CBrACFXHPhK5ouvTueXQMcOXaklF/GxxggsSGjRKLaSVH/1aVbx+9GBRjCivyjj4o+vJOIG6O1uDsviiWW3ZP1+dVn8lskuN5bQnw==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by TYNPR03MB9924.apcprd03.prod.outlook.com with HTTP via P2P; Wed, 30 Dec
 2026 05:50:05 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 05:50:05 +0000
Message-ID: <4b948a0f-6d96-47b9-8679-f8237d2e90ec@amlogic.com>
Date: Wed, 30 Dec 2026 13:50:02 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 12/12] drm/msm/dsi: Handle divider_get_val() errors
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, linux-sunxi@lists.linux.dev,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 wsa+renesas@sang-engineering.com
References: <20261229-clk-divider-get-val-checks-v1-0-7a2384e5ab56@amlogic.com>
 <20261229-clk-divider-get-val-checks-v1-12-7a2384e5ab56@amlogic.com>
 <sashiko-outbox-291473@kernel.org>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <sashiko-outbox-291473@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SE2P216CA0038.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:116::13) To KL1PR03MB7149.apcprd03.prod.outlook.com
 (2603:1096:820:ca::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|TYNPR03MB9924:EE_
X-MS-PublicTrafficType: Email
client-request-id: 58cac6ec-5686-49d0-b761-e86fe2ce0f7a
request-id: 6e3b919f-70dc-41f8-34f5-08df6638c116
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|261223233116899003|22082099003|18002099003|10067099003|261022105027099003|261028144727099003|261026140227099003|261009223027099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: MJ1XPu2AJ8DkYV9wsgnjmqE8lXhjBOqLksevF/wR1aBVmNYa6fieki6a8NSUVYMhr65z+DP7VsdgIDr3dYIq9tonueGcDqxvjr2ruGsVio0lLnxvt1SuOauoh/kvIbYb4AEJvyR2ePJfQnycANS40ETIchs3QVxVVVz4EyJNvW/yJnQ8LxSpO6BNMW1u4Z3aBij0D2VzaBbhngIBTOm6mXMYXcbW0U/VHU38ojknJThMTP0MXQjSboQp0Je7T80c6MaZYxwwVcrMc8bxIT6atX30uBApJT/WSR+G7TY1NmY2Y1TRVZodyY2Og7MGgJIei5BTrZb7tw/MmXm1alk0W3/DJGDTvXiBOsTs/eFv/1XIi1k24avd4Cw4XZH+qNXdkwuAxIx1Wm57G4gA+pRMgedR1eM0QRylEIEvzl0+rrqZ833vVe2LyUtabxugxwF/hfH32mu9p0qVNZvE69GiQZtP8IUxskMWINyVHG4jozfr6OCOWtJbQmvEF60F7+EMwWIRlRKr9Q/qjkJSAYbmaiRTyNNFs2oRe98SpW0VudmnhdhaUDYatf807q+hXp6OBifFlHnAJkY0DwS0dqlbwRZZsHib1FEZ/YJPx6RUe0A=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(261223233116899003)(22082099003)(18002099003)(10067099003)(261022105027099003)(261028144727099003)(261026140227099003)(261009223027099003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ejUwdENZU3B4amdsTzN3Y3lERjNYZG0wRnlsaHdFTnZaRGhVTEIzTHZpNWR0?=
 =?utf-8?B?NnNvcjN0MGF3c3B0dTdTNmszaXpiM0RmRkNac3dMc1hZamZNalpqWDNCMWpx?=
 =?utf-8?B?bEVEdC9UNWxsZU91cUV1L0tVM0VsRHlKTno2blV1M3lvUUMrbG9Ub2c4QWxV?=
 =?utf-8?B?WHdZT3hYSis5NngyK1RMbVBiQldsM3Raa0VlcTQrTEE1MVdJUkJLZnJMTFcv?=
 =?utf-8?B?T0prYlpLY3VjZk9SL3I4RjA1V2ZEWXlqZndqZHlNR1RLWlNFajdYRGpNZGVv?=
 =?utf-8?B?SmF4OFF2YXlVRGJpeEx5K053UWwvUm9WU3NCYlJ3ekMrdms5SDUyVmhVQ1Vl?=
 =?utf-8?B?R3oxOEQxSDhMSStKQW9tYU11QzlPTU41NE9pY0p5bklQUXpKcDc5MWZqRHhM?=
 =?utf-8?B?ZitxcW40WEhIU1FiWlRPYXo5YktqTVJBRDZvUXZhZ1NnTXRteEZpZi9ZSlVW?=
 =?utf-8?B?cnFrTm9wa2VlMCtpTjFKVHMrbmhHdUlhSzBreHpySUdna1lRam9Td2t1dWFO?=
 =?utf-8?B?d1JGTC82ZE1TTUNXS0h2Q1pIY09MME5BbFZzRXlRSitEbXJPbXVxVUhmeXNR?=
 =?utf-8?B?cDVoY0NDNUdnQ3d4QlF2R3VWQnhZR1hMNnUwcDZFd3l1NnlUSnZaWkZCSDFF?=
 =?utf-8?B?ei9ucVEyVFhPbjRxM1ZYMnNiS05KOTJqT21jMHJOUm9Pb3JmZWFlQ3hEcGk2?=
 =?utf-8?B?MElRUmFFaEQ1NGFTWWl4cW0wZ0JWVVU4clRvcWtTb2JqQzVyODlKTjg0d0RK?=
 =?utf-8?B?ZkNaMnBXZjVTOXNLdE5mZmEydUsxVnBVUE1WNUhMOWJWNmxaOHlSVkhZVUNG?=
 =?utf-8?B?L284dkppYlU2Mm1aRGZIMDVISDR0UnFuT2VqOGJxZUxWR2tNdTcyYlp5ZnYx?=
 =?utf-8?B?aXRBSHk2TG1MdDQ4MzF4MStZdFJjNi9sSklCNWRyczZPTGV4SVZNbit6bjlS?=
 =?utf-8?B?YWFEN1pjRm0wZi9aZVpGRHNOUEJsazJMVFNqbTByZVgrS3NpR2NYOWxzQi9U?=
 =?utf-8?B?U09MMUFZM3ZkU2ZOUzlsSXBoRUFjWHdkdGN5RmpmT0JEdHJjYytNQTkxRDN3?=
 =?utf-8?B?L2VJK2tUaGJsZ01jNG5iNG0wY016KzhOUjYrZmlnMjdLMnZFOUhEdTUrNkVr?=
 =?utf-8?B?dEE4Y2ZiVWNIL1ZITlpyWFhhVWpTZk1SNHdzTXVobmJtSXNtdFhTdGhxM2VF?=
 =?utf-8?B?dnRpc3RiYUo1YnNldDJQOU9iRHZyT0pxU2NvRWlsT2YxdmE2NFg4SVBBVHQw?=
 =?utf-8?B?bW1ZV0Z0c3ZDZTlwMXF4dWdzV3MwYnEvUnE5ME93V0JOUWZIcmdkSVNGUmJz?=
 =?utf-8?B?YkZEWE1HMTVvcUEydXgwOUk0NE9NMFhLMk5NeFl3YXV5dU1QK3pwMEs0bVcv?=
 =?utf-8?B?dE1UY0RiQkJRWVlONklQZ0lvLzVNMXEwQ04reUNNNStoTHhXemZ5OTB5eXZs?=
 =?utf-8?B?WllWWVp3NU1zeC9aRmUrTmptanpNaEN2Tmx6MjhNT2txR0NTWTJlTVdQMlow?=
 =?utf-8?B?Zjg2OE0zWkpudnVLZldPZHl6eUMxNGpDZWdrY29uekt0K3FoR3ZoSk1BV3VH?=
 =?utf-8?B?S2ZiL2hQZ1F0MG5vcHp0RkxiVnNQUGhFYkMxcHljKzMxMFUwWEs3TGQ0Lzl5?=
 =?utf-8?B?UVlKRG9TRnd6WSt5SkREL3ZLaGliaU92M0UvTzZ4VmdIUjUyZEFDWDY4MGw5?=
 =?utf-8?B?UVd3UXJ4MXN6YW9jZWpnU1RHZjJHTEtBNmh3aTZvNFJReldXcUVvdy94Kzcv?=
 =?utf-8?B?bU5HcjVISEhhZFY5cFBOYTBPbUdMWU8rMmxQRHpDakJ0eWlFc2ZEK1Z1YVYz?=
 =?utf-8?B?SnMrbC9SbmRvaHBBYmM4dlF1Rm9PNTB2azJwYmNKb0ZYWTJoN1JCOHBWZ3Ar?=
 =?utf-8?B?QmphU243UmI1MXp2TWwrNStPeTlNV1hEYVBCSU9ycFVmR3NDM1FXNnRBVlBB?=
 =?utf-8?B?a0RaVFMvcHpIWDdYRVBqSnc1NE0wcHdnYVNnZEhicDJOUzNWRzlzakJNZWk3?=
 =?utf-8?B?WENJQk9yODZ3NlJHbHBVRzZSbW04N05Wc0x1YmRibllvWmpVaWRFYm1OM09M?=
 =?utf-8?B?cDdjWTIxR1RETnVHVEQveUE1bDVlT0hqOWQ3UElIb0hndjgrN3F0VEo1cXlK?=
 =?utf-8?B?bjFuNTdDNUVNWVpock1QTHVZdkZFUFBHNVpVd0orNC9Wc2FUOXVnTlJMR3hp?=
 =?utf-8?B?RUNxRW5ZWEtMMTV3bWJXcmNvNnI4WXR0a1ZUM3ZRdThyT1ZKVTZ6ZURLZnZw?=
 =?utf-8?B?aUYyVDl0V1l4UTJ4eEV6ZUtKTGk5NHZUVG5nNGZRaVpSSHZBV2RGcnk4bFdC?=
 =?utf-8?B?UExac2ZKcDFnU2ZZdEpNK1FnVldWRmZMbUdPRTNpdkxaWk16eVZaZz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e3b919f-70dc-41f8-34f5-08df6638c116
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 05:50:05.4706 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dkVkSU0pmDD7Z2rbkjB6HiuUUV1nTmOssP3U20e5WDQpnN/0JHJs9zcxckLQxrx3Z3WZc/IbTbM2C7a+t4uybw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYNPR03MB9924
X-Mailman-Approved-At: Wed, 30 Dec 2026 10:08:35 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/29/2026 7:58 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/msm/dsi: unreachable divider_get_val() error check and wrong
>    Fixes tag
> --
>
> commit 0fa57b5f2190c26517854015fc68be44a21c2ccc
> Author: Jian Hu <jian.hu@amlogic.com>
>
> drm/msm/dsi: Handle divider_get_val() errors
>
> This commit stores the return value of divider_get_val() in an int in
> dsi_pll_14nm_postdiv_set_rate() and returns early if it is negative.
>
>> diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_14nm.c b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_14nm.c
>> index a156c7e7cea83..264efd80c1b14 100644
>> --- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_14nm.c
>> +++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_14nm.c
> [ ... ]
>
>> @@ -649,13 +649,15 @@ static int dsi_pll_14nm_postdiv_set_rate(struct clk_hw *hw, unsigned long rate,
>>
>>        value = divider_get_val(rate, parent_rate, NULL, postdiv->width,
>>                                postdiv->flags);
>> +     if (value < 0)
>> +             return value;
> [Severity: Low]
> Can divider_get_val() ever return a negative value here?
>
> pll_14nm_postdiv_register() sets width to 4 and flags to
> CLK_DIVIDER_ONE_BASED, and table is NULL.  In drivers/clk/clk-divider.c,
> _is_valid_div() always returns true without a table or
> CLK_DIVIDER_POWER_OF_TWO, so divider_get_val() clamps the result to [0, 15].
>
> That makes the value < 0 check unreachable dead code, so an invalid rate
> cannot corrupt REG_DSI_14nm_PHY_CMN_CLK_CFG0 as the commit message claims.


Agreed. In 10 and 12 patches the divider_get_val() error path is currently
unreachable:

- clk: sprd: sprd_div_helper_set_rate() passes table = NULL and flags = 0.
- drm/msm/dsi: the 14nm post-divider uses width 4,
   CLK_DIVIDER_ONE_BASED and a NULL table.

> If this is kept as defensive cleanup, the commit message should say so and
> drop the Fixes tag for f079f6d999cb ("drm/msm/dsi: Add PHY/PLL for 8x96")
> to avoid unnecessary stable backports.


In both cases _is_valid_div() accepts every divisor, so
divider_get_val() cannot return -EINVAL today. I will keep the checks as
defensive programming, update the commit messages to describe them that
way instead of claiming a reachable register-corruption bug, and drop
the Fixes tags from both commits.

An updated revision will follow.

>
> --
> Sashiko AI review · https://sashiko.dev/#/patchset/20261229-clk-divider-get-val-checks-v1-0-7a2384e5ab56@amlogic.com?part=12

--

Jian

