Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF118606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:02:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=MyuN/vnq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1EC2010E3DC;
	Tue, 15 Dec 2026 12:02:08 +0000 (UTC)
Received: from OS8PR02CU002.outbound.protection.outlook.com
 (mail-japanwestazon11022136.outbound.protection.outlook.com [40.107.75.136])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 113CC10E3DC
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 12:02:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OCqkj2ln3xmLdt3FAvs3f9Aubgasp6BH5sH9xHrBiTMZjr90S9pDXE2CdQ15djDqg5pGICkd2Y2bXK74Top+8mWtTQsGT1Qjf8Z4KJJeLUd77kD5/4eJQCbIT8WQPPbI5zxd8IV8s9htF9zeTYw9gAXTeYOgqTKhafhofhVjTg10/1GpEUQElGifCu02gVHvQys9R60l+5usE9vmwWunHljBIHAhisWR6Q4tsqnGLQ5ZiCuc5/TpBlU8fYyvv6FMmhCPne9kNFEIa6HyA/Tf539aflImYToGYsuoQMZggr7jgjPcPBOJMiFHRHzutjoDgCT6l6A0mUq624bgv1zJNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yGtVVwLJpYTQiSfcF/r7B85669NKK7gtJbsm8ulWZ+k=;
 b=gpwutesYuI51i6YMe78mZGTbDCeYZ2D45EqZOAnOhcv9zm0BGmsFggPnROEzQyaGco/CpedkGp4gsgmz28+8Orc0UXP7vhA3jpMlZq+8WtssmKxUql/Xxk76dMypWU3cSYCXqDBd12+p4XzzTWe/24fjb3jqe3TvJJb9MrkxgTzViYnWCJzyKCq1jNPAKot5lwQVWvs0nsxp/tkiw2nYmwPGrU7StQ9eagQpu54XY8jPba04qL+qQYsDG1wBb53eJUwjyATqpMmgb4OWaFstmM5KWOvEedAtCv+zrDDzKxHXZN7pzlxpTvSKXXBAOFuOYK+aQHo1E4JCTZEM+BBeDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yGtVVwLJpYTQiSfcF/r7B85669NKK7gtJbsm8ulWZ+k=;
 b=MyuN/vnquEgXuWwWLU2HGayJIRcVRTcPmwP5Ss9khjgrPRY6viiPSb+OLhtgVKzjBnpiFO5QiG5tMUeZYe9+cvDefTAwO2jeYR71CF+a8IFgq2JLVi4uSArUSPeWOa7RhdK390ZPx0DJukh9ohl3dHLktFcTHBjVxiELY659kgetSI+GPvjqvH9h6VOajGtYURt7Cl8xBJKk6W/yeZf7EqVMSdMDuw2iUPysk2qkOYsHLrTqvFowuDgwgjuaOg/FC7LF1Zv3zmmAMJhCZx2ehdcPNLmBzq1Cr6Wqmd6cI+cMWJFjP4TZiiQSzQJrtFb08xRDmGAXlmh7D05n1OTf/Q==
Received: from SI2PR03MB5786.apcprd03.prod.outlook.com (2603:1096:4:150::10)
 by JH0PR03MB8074.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 12:01:55 +0000
Received: from SI2PR03MB5786.apcprd03.prod.outlook.com
 ([fe80::6f51:1229:dd08:bfc2]) by SI2PR03MB5786.apcprd03.prod.outlook.com
 ([fe80::6f51:1229:dd08:bfc2%6]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 12:01:55 +0000
Message-ID: <53e18a8c-251c-4db6-b5c9-9fad33fc1e97@amlogic.com>
Date: Tue, 15 Dec 2026 20:01:48 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] arm64: dts: amlogic: t7: add the Mali GPU
To: Lucas Tanure <tanure@linux.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>,
 =?UTF-8?Q?Adri=C3=A1n_Larumbe?= <adrian.larumbe@collabora.com>,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org
References: <20261215103611.49320-1-tanure@linux.com>
 <20261215103611.49320-3-tanure@linux.com>
From: Chuan Liu <chuan.liu@amlogic.com>
In-Reply-To: <20261215103611.49320-3-tanure@linux.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TYCP286CA0231.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c7::9) To SI2PR03MB5786.apcprd03.prod.outlook.com
 (2603:1096:4:150::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: SI2PR03MB5786:EE_|JH0PR03MB8074:EE_
X-MS-PublicTrafficType: Email
client-request-id: a22a9bf5-dafd-417d-8451-224d6928d03f
request-id: d3b34447-4808-4389-1964-08df5aa336b6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|7416014|1800799024|376014|11063799006|4143699003|56012099006|261009223027099003|3023799007|921020|18002099003|22082099003|260925021911599003|260925021311599003|260925022911599003|261022075727099003|261102123227099003|261028144727099003|261021121427099003|261026140227099003|261022105027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: VlGA9oP8elSC/LOwyyIaiyTxJFJVOZR2LunISPXLzrhAWbqy4H873+ToSqAEni4ISMfK5N7nKe6U3UYLrPDIQx8q7IWXS8ppr0efcVbJta6sTla09Y+ccd0VkOnEcwgTRpImHH8Tvy2GY64BxnSMC9Qfom3kmoP84O8ZLC2VbQ3i0iaj4LRHBIJKszATJ6LBDy6nJdtkbnVMPHeyiuVaYzELPkP5CrRZibbByrglUn5V7CViMhjETnsn+kSq0O+mXVdL0OFMkhgbXHuvJsfp5Go42mRLIqw4NH2uqNBdTij5VVaaDsBD7XpJRuSkv6ArtUE1dxKf/dkvWD2c9QPq5JvRuuRAQV2S1Z2bod8ukyzJHJffNNAt0E4qbT4GVJJ/QWp3aFMJKcEpJQGzsNL1YN+SQ6XsiI/vUPm0bpt/qYMvO4AIUSKHub1q6mFeernROgp5oDLcTbFOnrq5E3mtBJFpnONblI/ToPs8BVTifrMaBo+DlfYotiVly4qj996bh8YUZ9zZCeKgzhPmjplEoNBbMjOExEYon/+2uE3RhFagi7jV3ARh8hM3Ng85n1uvn/uaNUxguwkN5PQw96G+S0PMZgkcPxulY+N79Dwt1040sSXS/v5u/WnYriRvC+hEg989hni9Zy9ZfNgpQr+RtdVYHPymCRTEe3oWRRnfmMc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(7416014)(1800799024)(376014)(11063799006)(4143699003)(56012099006)(261009223027099003)(3023799007)(921020)(18002099003)(22082099003)(260925021911599003)(260925021311599003)(260925022911599003)(261022075727099003)(261102123227099003)(261028144727099003)(261021121427099003)(261026140227099003)(261022105027099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TUo4bzZPVkFSQnNod0djZ0dQNkhRck5keUFXQVd2cnNzUjV5VW9pVmR0R2dz?=
 =?utf-8?B?MDIydFlhMjl1L21ic3RxbjdpeTZNQ2kvOUxWL09FbGdtdmRxby9EbitFbzBD?=
 =?utf-8?B?ZVBaQzBGeDlaRVU3WjNEeTRhV0RMNzJNYXQ3U1hLVm9qd1FEV3JmZDh2d25r?=
 =?utf-8?B?SFhGb0piRlZ6cnBIRXVBNlF6bnA4dC9udWtKejRTcEM2L0VEazZ2OEJiRk8v?=
 =?utf-8?B?Wm1yUis5R3F5a2J6K0lFcGlLcG1zaTl5aDA1TVlrVTYxL0RZeklZNkgveThw?=
 =?utf-8?B?R0ZJZVZNcHJUcEgzb2xTbEFURSs4M2NZRnFIMG9nK2MwMFZTZ2ZEQXVSRFlm?=
 =?utf-8?B?a0hMQjQyMms5NjRmYkoyaTYrZkFLNURQdXJMbVppV0hPZXIrVDB4ZnhOR2RW?=
 =?utf-8?B?bzhWTlB3YmhZZEtYWHZIbWREYXpNR0NCUVRhd0xjWmFaSmZjS0FNNXlsWmpK?=
 =?utf-8?B?RWNzREFuVFNwbExzejk3aEJUbU9nNXRWNVVXK1hNSzlTbFF4RXp3amR0cVpW?=
 =?utf-8?B?cDVpYkxHSWNOL1diOFNraXBON3hnTjh3NjYzQlg1WTF1eUJCTE9yM1V4UVQ3?=
 =?utf-8?B?dUI1eFBDVlJWSnh2WkI2bjZIZ2ZWOXhvcHpodi9RaXQyRndlYTBsRS9ST1Iy?=
 =?utf-8?B?eXZ4Z0RieVMrRU9FVlZWcDNpcG5jMG9GZ20rMnl0S2NrU0FYQXllQ3NKWVRk?=
 =?utf-8?B?WlIxcGIybXVzWFY1SHFEYVlFc0RIL0JtL0dOTXJjTUNhOEtFT1ZhNmEzczkx?=
 =?utf-8?B?aWE0S29Wdy9zT3VHdjU0djVFQzVFYkhsUHBVRWlxcTVPcmpWMDFMSlllL3d4?=
 =?utf-8?B?TEZkZlE4RmI1SkRQY2VlZzR1YWJwMytGR09KMS94N2l6bVh1anZIQW5oc09m?=
 =?utf-8?B?SmVuaVhGdTVxTmFNUmNFSmw4K2pGekhHeXB6dHZJMDJyZHV3anUvTlFQQ0M0?=
 =?utf-8?B?WVdoak5PQnA2MXB2UWJRL0N1VGpEQjRZcWFhTGdydG9IMFQ3V3MzZGpRSnln?=
 =?utf-8?B?alJlZW9ubjRsNGxHbEdKbWNEQmdnblZmVUFaTVlpd1BBM1RVQmpsVDlnT0Yx?=
 =?utf-8?B?NEdnVWJuTVgyVFRtRElZS1V5TWtBM2todWVPVGh3SWR5MkpuTzgvY09nV2JQ?=
 =?utf-8?B?UEZWamViM0NpaERRWEE4ajdibjRQRVNibjZYL0xWMDZMNWJxZ0NSQTdMWVN2?=
 =?utf-8?B?Vy9CcDZEc013UXFCM0dQU1p3S2JmZWRvb2FvZGZuSkJZcHBrV1dTeXhwUmI0?=
 =?utf-8?B?N1dNM2FCUEdqT0gvZ2F1eU93L3R5dFdXdmxEUG5OeWo3eVpuZlViZ25IejRo?=
 =?utf-8?B?N2dqeHdHbUNtR0VqSUptbmg5STRybXhZU0VidDh3a3JEWVpic0pObG1KdFFj?=
 =?utf-8?B?NHlFN1NDQytCNURDSlk2THJKSXFvT1psYk9mcU5zMDZqaDFzUTZkaTVZTmdw?=
 =?utf-8?B?R0hpOHM4VFEvR2phaHowaWp1WEtydVFKMkZYTkl4ekIxY1ROSXhrYnF4TkEx?=
 =?utf-8?B?MlVBMWJpSWVKTVNtTDJtSkJhRzJVYThMVGYvc1NJZlcxY2RTclp6bmxuQjN2?=
 =?utf-8?B?cFhCbGdiUTNMbWZFbGNqUmR2R0d4L0t2S1FPQkpRRVZRNnhyVkV3MVVLY0Ns?=
 =?utf-8?B?TVlud3h3ekVWaTZwc0kveHlEd1lqSHl0cFg4RCtCbFNiUE9TL29wenFFRU96?=
 =?utf-8?B?Q0NOUmdDUzdUd0svZlVnRnVwNG85QnNpMmUyUXZUOEZPaml2eDk4bEpTWVlv?=
 =?utf-8?B?MEU1QVdFSlF0R1NTY2w5dVRYT2Z4SHdIL1FaQXJEVldBWUxxZjVlTll2c1pE?=
 =?utf-8?B?bVFwc0t6b3F2Wjd0WDYzZnVIMndqOXM5cTIxV2g1RWM5T2FCRzVtczFxT3Jt?=
 =?utf-8?B?Ui9JUmxIdnRzOWdXMzVkUi82T21VdVJRY0I5OGc3ZVVER1ZVamRWd3NRdDh5?=
 =?utf-8?B?ZGRuRGw5eExuNGhYY0tMbytYSDVVQm5KUGVmUFJvTGwvekE2N1VWdGdaMXhF?=
 =?utf-8?B?cWt3NHpQUFFGN2I5bGNyTjNvV2tyNTJ3S3RGSlFFWkFjbS9qOWdJR0lLa2Zq?=
 =?utf-8?B?cjdLRVFOMDRzczlkKytyNHZtbWhDa2VxZjBtaTNsNnhZVjVrRUp6SEg0akFX?=
 =?utf-8?B?YWxjS01tV05EaGRiVmN1aDdLMFI5WXpvc0FGQytlSmM5ZDkwaXlnaU0rc0xU?=
 =?utf-8?B?b3p4RTR2dk5IWTJybDl2eExVU0JZSUxqaWw3Y1k4L3gwY3ppeUlWbTB5djZY?=
 =?utf-8?B?RVFVN3plRWUzcW9KSjJUdWxoV2wyZ3Y3RUxORXBlZTBRYmYwTE56QmlZeVha?=
 =?utf-8?B?UEtYekZKMTZ4eFp1MlZMSzhNQlJYZE4wZ0VseUxuZUxSNzJxbjlLdz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d3b34447-4808-4389-1964-08df5aa336b6
X-MS-Exchange-CrossTenant-AuthSource: SI2PR03MB5786.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 12:01:55.5683 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aRS7qH3sW7WEsWWJJCfofBT8fWnqunjhFXtwzQ7BRUJtFhYZyYvEYnq7El0hEEIpz7NdXWiWh+bJ110GduUQ4w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: JH0PR03MB8074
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

Hi Lucas,

On 12/15/2026 6:36 PM, Lucas Tanure wrote:
> [ EXTERNAL EMAIL ]
> 
> Add the Mali-G52 GPU, its OPP table and a GPU cooling map.
> 
> The GPU is cache coherent: the vendor kernel sets its port to ACE-Lite
> coherency. Without dma-coherent, it reads stale data and its jobs
> fault.
> 
> All OPPs keep the 860 mV set by the bootloader, as the vendor kernel
> never changes this supply. 285 MHz is left out, because switching to
> its fclk_div7 parent caused an SError.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>   arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 64 +++++++++++++++++++++
>   1 file changed, 64 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> index aacdd0db1ca2..c44828d76ab6 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> @@ -241,6 +241,35 @@ scmi_clk: protocol@14 {
>                  };
>          };
> 
> +       gpu_opp_table: opp-table-gpu {
> +               compatible = "operating-points-v2";
> +
> +               opp-249999996 {

Nit-pick: Could this be defined as 250000000 instead (similar to the 
opp-table defined by cpufreq)?

The unusual frequencies are mainly due to some SoCs having a 
fractional-based fix_pll, which cannot generate an exact 2 GHz output. 
For example T7 here, the fixed PLL output is calculated as:

   24 MHz * (166 + 87381 / 2^17) / 2 = 1999999969 Hz

Therefore, the actual frequency corresponding to the expected 250 MHz is:

   1999999969 / 8 = 249999996 Hz

Some SoCs, such as C3 and A4, etc, have an integer-based fix_pll that 
can generate an exact 2 GHz output, and thus provide an exact 250 MHz rate.

Perhaps using rounded frequencies of 250, 400, 500, 666 and 800 MHz 
would be more appropriate and provide better compatibility between SoCs:
   - For SoCs with a fractional-based fix_pll, requesting 250 MHz can be 
mapped to 249999996 Hz by CCF.
   - For SoCs with an integer-based fix_pll, using 249999996 Hz in the 
OPP table could result in selecting a lower frequency instead.
   - Using nominal frequencies also allows SoCs with the same GPU core 
and process technology to share the same OPP table, regardless of the 
fix_pll implementation.

> +                       opp-hz = /bits/ 64 <249999996>;
> +                       opp-microvolt = <860000>;
> +               };
> +
> +               opp-399999994 {

Similarly, 400000000

> +                       opp-hz = /bits/ 64 <399999994>;
> +                       opp-microvolt = <860000>;
> +               };
> +
> +               opp-499999992 {

500000000

> +                       opp-hz = /bits/ 64 <499999992>;
> +                       opp-microvolt = <860000>;
> +               };
> +
> +               opp-666666656 {

666666666

> +                       opp-hz = /bits/ 64 <666666656>;
> +                       opp-microvolt = <860000>;
> +               };
> +
> +               opp-799999987 {

800000000

> +                       opp-hz = /bits/ 64 <799999987>;
> +                       opp-microvolt = <860000>;
> +               };
> +       };
> +
>          soc {
>                  compatible = "simple-bus";
>                  #address-cells = <2>;
> @@ -885,6 +914,33 @@ hevc_tsensor: temperature-sensor@9a000 {
>                                  #thermal-sensor-cells = <0>;
>                                  amlogic,secure-monitor = <&sm 5>;
>                          };
> +
> +                       mali: gpu@400000 {
> +                               compatible = "amlogic,t7-mali",
> +                                            "amlogic,meson-g12a-mali",
> +                                            "arm,mali-bifrost";
> +                               reg = <0x0 0x400000 0x0 0x40000>;
> +                               interrupts = <GIC_SPI 146 IRQ_TYPE_LEVEL_HIGH>,
> +                                            <GIC_SPI 145 IRQ_TYPE_LEVEL_HIGH>,
> +                                            <GIC_SPI 144 IRQ_TYPE_LEVEL_HIGH>;
> +                               interrupt-names = "job", "mmu", "gpu";
> +                               clocks = <&clkc_periphs CLKID_MALI>,
> +                                        <&clkc_periphs CLKID_SYS_MALI>;
> +                               clock-names = "gpu", "bus";
> +                               assigned-clocks = <&clkc_periphs CLKID_MALI_0_SEL>,
> +                                                 <&clkc_periphs CLKID_MALI_0>,
> +                                                 <&clkc_periphs CLKID_MALI>;
> +                               assigned-clock-parents = <&scmi_clk CLKID_FCLK_DIV2P5>,
> +                                                        <0>,
> +                                                        <&clkc_periphs CLKID_MALI_0>;
> +                               assigned-clock-rates = <0>, <800000000>, <0>;
> +                               resets = <&reset RESET_MALI_CAPB3>, <&reset RESET_MALI>;
> +                               power-domains = <&pwrc PWRC_T7_MALI_TOP_ID>;
> +                               operating-points-v2 = <&gpu_opp_table>;
> +                               #cooling-cells = <2>;
> +                               dma-coherent;
> +                               status = "disabled";
> +                       };
>                  };
>          };
> 
> @@ -986,6 +1042,14 @@ gpu_critical: gpu-critical {
>                                          type = "critical";
>                                  };
>                          };
> +
> +                       cooling-maps {
> +                               map-gpu {
> +                                       trip = <&gpu_passive>;
> +                                       cooling-device =
> +                                               <&mali THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
> +                               };
> +                       };
>                  };
> 
>                  hevc_thermal: hevc-thermal {
> --
> 2.56.1
> 
> 
> _______________________________________________
> linux-amlogic mailing list
> linux-amlogic@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-amlogic

-- 
Best regards,
Chuan

