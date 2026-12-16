Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD154606A680
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 03:12:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RA2tjDjP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2369810ECC9;
	Wed, 16 Dec 2026 03:12:15 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013000.outbound.protection.outlook.com
 [40.93.201.0])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 05AE910ECC9;
 Wed, 16 Dec 2026 03:12:08 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=doeIZo+jcpJ48eEWrL7bh1duntuUG+XrVAiuA/favzY+OY7hOr63c9dxqsf2e5UJexPJ0WSFRRY4rkgdQlxUlurwYMXtdf134oe3VW1+SvbjXeNK7OFXrVXzoidcQIQgYMyy1vlk84DK/wxUGM712/+mVDd6EaAYlqJX4DSIDjufTGUYtclLEWy8Hmc23pGMUymbI3LAVNee7N9iv/ah1p/PUd40Zb+qnvyjcxkVp9+x+a4kDaAMV1QpDyCBpAKs0NTyXqsup6iBIT1dxMU2ErMgGIx5st86KMr2K+JZLHrd4pveVXK3ke4uo8phBwqPa49heNmV7tBwqcS3/DX7ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Dfwfc6Bpcy8i+XzWUgvMY15ppSqrLUyuTl/SIVJbTV4=;
 b=x0YbwjWWBelhioynpn3c3x3Ln+YhMNlyu1b4Z+ggfOtHT4ZojG7SHQ1OtDeIMgH8xy9KWiGvAx2XbwqbN10BA0JI12A5z96qsbhYPWBY/TmwtfKv1RR0a6702vDEgBiGXqrF+bH3ld2xIhWqp2pD+Jchi8HFwZdJN3iRN7vLgBHaiZb8CtYdKwFByS8jyMyhjZySozGhEzP3i2acgQhx//afjchU/lFtqrHdX0E1ixcC1py564tJiIedKYWtNR/oHBOMuuXGgDgHnykXD3J8Pg6xq3UssEIrNzF2j50nEYjg0cufuuBHNRgxfbgEEdfUKPwImRIG3tCS0pko1ruwHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Dfwfc6Bpcy8i+XzWUgvMY15ppSqrLUyuTl/SIVJbTV4=;
 b=RA2tjDjPFCwv3MapXr+UYHS0MbL+JFvkZB8bg7oKW7s4E1bbn4fKTKl22OGVNr3GA2/O79umkEn6RLx58B6bJelr0j8SfXfXq5RkpOPO+xfoQGvpA1ivUDGing86bWGkF+yR4qfO/2ChD6hhMNhdf5D/k23kzObXVa5p5WqoQaonhXeRcQzQpxfVmxZmajNencuCXHK3eIUGzANNUIPsCQOmRVdJ4hLDVAiboYrAPNotQgCJ1NXfv6O8YaVuLTeLUu66s/cvJyHZbf+BWAhL0IvDFrDSHoUa77oFCnOJGaBGKbHtHLAx/vxWq3WdJqHIorxAI0f5NSgVfz42tTIpOg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by IA0PR12MB7649.namprd12.prod.outlook.com (2603:10b6:208:437::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 03:11:59 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 03:11:59 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Date: Wed, 16 Dec 2026 12:11:26 +0900
Subject: [PATCH v3 5/6] arm64: tegra: Add the fuse clock to the Tegra210
 GPU
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-nouveau-fuse-clk-v3-5-9985d8d6ced4@nvidia.com>
References: <20261216-nouveau-fuse-clk-v3-0-9985d8d6ced4@nvidia.com>
In-Reply-To: <20261216-nouveau-fuse-clk-v3-0-9985d8d6ced4@nvidia.com>
To: Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Lyude Paul <lyude@redhat.com>, 
 Danilo Krummrich <dakr@kernel.org>, Sasha Levin <sashal@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
 Mikko Perttunen <mperttunen@nvidia.com>, 
 Aaron Kling <webgeek1234@gmail.com>, Diogo Ivo <diogo.ivo@bootlin.com>, 
 Svyatoslav Ryhel <clamor95@gmail.com>, 
 Dmitry Osipenko <dmitry.osipenko@collabora.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-tegra@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16-dev
X-ClientProxiedBy: OSTPR01CA0031.jpnprd01.prod.outlook.com
 (2603:1096:604:21b::17) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|IA0PR12MB7649:EE_
X-MS-Office365-Filtering-Correlation-Id: 1dbd34c6-966f-4aaa-7b34-08df5b225903
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|10070799003|23010399003|366016|1800799024|261021121427099003|11063799006|261021123027099003|261009223027099003|921020|18002099003|22082099003|56012099006|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: iTQ8hhhMuPT8nViuEFu5ZsgrnF7w00AIFPlJ4g1iAyi/ClsZvk2rGj6jxYFUnRRjz68xqaOolM+WYOUDVxNsIyYSzQQV45gEmy9yVepInIKNkVAm5x5cR+NnxzMDgr58N3n5O/xTfVf4Jmbd1HrrPavZOcxAOiFN7W1ZkZEHJBinHkjJ1gxN9bWHjicyBK7RPh7rkBvvDXC4swrOPXNzEj3iUiqXX9T6pES/GHDpIaDZBr/aTINUpOvBdn47mScNyRTBVTaMaLYUdFPMuhMXECQU1JokQW52xJN5BoXZcKTlNz11YG8Xgol6XxDtJfICrStXIeZ+qDi/5n8dynzfFNGZ/rL3GjJZ4rA0JpXS40SJijmHSoEGg4Xp5wTChWTZnxkjDjsslrgyiTTJCuxm1m+Tl8q9HWox0VUJRsEhQRYZhYpkJzj7jSG9+fKvNQc5u//qo5dVemGn/yosb+GCWz+iy4JoqGSr6GbQPqhobDLIfYg7LEonfrZr3VxoDTozfpMNA/iO4bQjspUmFUVq+tZrXskzoLl5xC6g7xX6aFoShCfLc8S7rh4DqJqt9au6I/elDm8osH239rlzvvFmGB6I0sRxmjN5iU8p3jSJoY9mHht75v+Fiw3wgiIv7+ZgL8oKmC7tly7VH4lnvOcJDIcXfTDiC8zltfXXXmJrfScFIsyQTojk1kXy8SAMIVRgMGFhny5Zn1VCaZzyhZHLqg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(10070799003)(23010399003)(366016)(1800799024)(261021121427099003)(11063799006)(261021123027099003)(261009223027099003)(921020)(18002099003)(22082099003)(56012099006)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eXJnS3FReWF3MnY0TzZLYytJOHNyZXZReTZJMEZvcmlFVUs1VUtFUjdZSXhq?=
 =?utf-8?B?VU1pWEVtZUUxTGRWS2tNbmxEL3VaT1dHVUF2K1Z4VldUTUcwL2EzczZGQkFz?=
 =?utf-8?B?Nys2YU16b05TZXB1QWFZU2dwQjRyQ0hHcU9qa0FyUTJYbnN6T003eVROTEM0?=
 =?utf-8?B?ZE9IR21SaVNMbjhIL3pIeHlCT1BPd1JWa0R5WmNuRnhuS1ZQUUh1MDMyUThB?=
 =?utf-8?B?a0MyZklJNVN1S0lXdk1uY1NwWVdEUlZOblRHUVhMazZWL0NjN2xoL2pmQldX?=
 =?utf-8?B?Q2E5dzErV2wvS0NCWnpSaDYrMkkwamxaOEcwM0d0NWhsTjEwNnM5MTNzazJL?=
 =?utf-8?B?N01GK25nZ0hoMmQvNStCTjVTb3B6TEVaTXBZRlU5UjZYZm9nc2pRZ3hTN0lC?=
 =?utf-8?B?cDA0dUtIMHJRZ0ZaUlVTQ3VRMHRzZjRHdFZSbGJ5dXFFYmh3aXZvbjJ6M2hT?=
 =?utf-8?B?Q05mLzFyT3ByaW1EbzZWQmUzc3RsckFTUWFDN2x6SXZjQnM5T2w4QThpZGUy?=
 =?utf-8?B?T1hoVTJSOCs3T0UvaDhrdHVPQ0JVZzdFTHVVVWtwbnlITkNyeE1VQ1hwQ2x3?=
 =?utf-8?B?MWovS2ZTMHhZOTU2ZDlRa0dXdlJGb3hWb29WSlJyUFZFQmYwUjk5aWhUWVFk?=
 =?utf-8?B?SjZJbXM5Tld3Q3pwSEhuaFEvbUtOR1lvZElVZ0VwRkF1V0xtNS9ENU5RYno0?=
 =?utf-8?B?c3hRZ2o5U0g3d0tZbmRVOUhtNFZnT2xHckU1N1pzK05LZWlmUG56MnVzYUU1?=
 =?utf-8?B?YjhkUnUzMEpCc21rM1JHeDY0eC8ybStHa2JpOGQwVnZQaEpWUDJIK0VTc1dQ?=
 =?utf-8?B?N0F2YW9reHY0Tjdla20wYTdmSit1TlBxem0xdkxyaTRtZjkxaTVOMmxJR1ZM?=
 =?utf-8?B?a3ZtTEozamZrZUc1ay84WTdEOHJrd0dKSExUWExHOWJ4azlRTHRRVFVWSUpU?=
 =?utf-8?B?QVZOcHBja2F2U0RKclAwTHZtL3VJbXY3cnZ4cktqMUpTdE1rZnkyZFc0Uzgx?=
 =?utf-8?B?ZDVreWF5dnBqM0RCb1ZINDArTDNnaldSc1B5TE5pZEZTNk93TU9JbjNQaWR4?=
 =?utf-8?B?eW8zT3MraDVSZ25UelFMbjVzdU5vN1NWVG4waFFIMUJadzVHN2Z3LzdEVXh6?=
 =?utf-8?B?MzJIamErQTg4d0hUdjlScjk1M1NBMW4wZU1UU1NDVUZwSGxJTzRKaHRHZ2pv?=
 =?utf-8?B?d3Y0Nzc1T0M4WDgyaXN4ZFY1djV6bDZHR2FSbWRsQ3R0MUR5TkRoc2E2aWhI?=
 =?utf-8?B?WmU1d2dzUlF0Um1nSVE2dzFLMUJIVHJQWUp5QVlEQms5WVRPNmhJMlZDUjZj?=
 =?utf-8?B?UFZKYnVQeks5S2RiaHl4S1FIMWNGQW1TYXRoTW9GUVhQczRNM2pzQjVSMUtv?=
 =?utf-8?B?Zk9ncEJyYnlyQWNnUXpSY3JTRmJtK1Q2ekJIU0ZNYi9ldngvWmpNRlR1cVk0?=
 =?utf-8?B?UFIxTkdBSEV1enUrbHhmVnJoL2V0TFJ6a0xCN0hSL2d4eE9JWGVMY0R1TkRK?=
 =?utf-8?B?UklHaFB5WTAzQzZIM0lSMDFtTU43NWFtVGZQbDZ1dnI5dFBoSlA1MGdZZGlX?=
 =?utf-8?B?dnhlOGNIa2h3ZHcxY2tDbjhVOERHNWpZL0syR2dpRy82K1JlanpNeW4wVFFt?=
 =?utf-8?B?dzZGSWRodmR1bXBlYjRpTjk1dUVzd3lkRHVwYUNhV2toM2UyaDJYV2lSZ0dC?=
 =?utf-8?B?WWJJc3VCVWYyQW9ldGNxSTR5cisyenVFVGNhMWlwalBCbno1VTFkUFY0NWJi?=
 =?utf-8?B?SW5nUXcxUlNTZjlLOFRicDZ0YzBhWU1UcGNaQnJFelQ5YTVzM1ZXVVhsRmV1?=
 =?utf-8?B?d2Jnc2pKczNiOEk3WWZKZ2hXenBqMFkrZkp2cVIvZEZEQ1FPejdtOHU4Ylls?=
 =?utf-8?B?REdOVEhESnVacWh6TS84dFdmek45Mmlnc2ZsNTJWZ3FoZEZhTjR1QUVhaDY3?=
 =?utf-8?B?bkY3TVhWZDk3SU1Jd3g3eWtOMENvQ0lJM0RmdEoyVW93SW5WejkvY0szTWR2?=
 =?utf-8?B?WS9FdHUrSGR0aElaM0Flb0JCbTJjMzkwZjNMRkVnUWxpdVIzbkZZcjc0REhN?=
 =?utf-8?B?MmdTOVExQ2gvVDJiMkhhUngyK3RIZUFKTXdVaFVWNktzSDMzSngxbTFDNXJU?=
 =?utf-8?B?Z09FM1pFL1JrdlNQSk81TW5XYVdWcVFkU3kwWEFLNkFaa0RoZUZobW01MnM3?=
 =?utf-8?B?NVRYUXB5ODlYK0VjS0tRY3lFU3FNdk9FOEVoYlpDVVFQTnVuVDAyc015b0NM?=
 =?utf-8?B?cHNKVkl3T1IreU5ZeHh1YktxdmVJRjZBTHFEakVVK3NBWkpYSjB5ZzlpWTIx?=
 =?utf-8?B?cno3dkNuQklvUjlpblpCSTBjM1U5Q2Z2MHRvNjcxTXUzckVSWDMyN0dPWUdJ?=
 =?utf-8?Q?PzQZD7MikwvPfQkRAV4GN4ypDHPxGHWFFEXEi0IzXsccJ?=
X-MS-Exchange-AntiSpam-MessageData-1: L0ByqLLz0iTCvg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1dbd34c6-966f-4aaa-7b34-08df5b225903
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 03:11:59.1255 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qYB+g+3UrbvixCOe3UjBY6HivzZdo3YUzF/gokrZqEy0gkKjzBa646KywBeWK1Lppo3X7Ib3VEXf29etvkamWg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7649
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Sasha Levin <sashal@kernel.org>

The GM20B GPU on Tegra210 needs the fuse clock running while it is
powered. Describe it so that the GPU driver can keep it enabled.

Fixes: d1b725476104 ("arm64: tegra: p2180: Explicitly enable GPU")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
---
 arch/arm64/boot/dts/nvidia/tegra210.dtsi | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/nvidia/tegra210.dtsi b/arch/arm64/boot/dts/nvidia/tegra210.dtsi
index 49d22506b7b7..f572779e4ad4 100644
--- a/arch/arm64/boot/dts/nvidia/tegra210.dtsi
+++ b/arch/arm64/boot/dts/nvidia/tegra210.dtsi
@@ -446,8 +446,9 @@ gpu@57000000 {
 		interrupt-names = "stall", "nonstall";
 		clocks = <&tegra_car TEGRA210_CLK_GPU>,
 			 <&tegra_car TEGRA210_CLK_PLL_P_OUT5>,
-			 <&tegra_car TEGRA210_CLK_PLL_G_REF>;
-		clock-names = "gpu", "pwr", "ref";
+			 <&tegra_car TEGRA210_CLK_PLL_G_REF>,
+			 <&tegra_car TEGRA210_CLK_FUSE>;
+		clock-names = "gpu", "pwr", "ref", "fuse";
 		resets = <&tegra_car 184>;
 		reset-names = "gpu";
 

-- 
2.56.1

