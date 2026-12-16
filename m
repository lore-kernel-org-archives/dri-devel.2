Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9ED1606A696
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 03:12:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=N4GW6OJ2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 02CB110E5C7;
	Wed, 16 Dec 2026 03:11:59 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013000.outbound.protection.outlook.com
 [40.93.201.0])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 643CC10E8DE;
 Wed, 16 Dec 2026 03:11:52 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Tb+HJjsvKWVl2abRAMqUhQgCISbGt8pnZjGPvYxhA5yWLhXNkLu5M4/xI5Lk+qxCwL2xz/rn6lip4Ub7QhtRFeDBmbDlTpYuyGT6+yvsbbHuRmH5/vmbZC504LcqBk9SnTRZujKsi6xJ5Dd9gWkZ7axoiBK+b1AUzoa3YyYVhl2gzO1uaaZSbwHO1IQyi5bkAc4uL5m0ELHuvKcvWofVJ4dFhV3c3QOqhObqzhuhAAuVfPg3SGz3bUZO9C5+an4C4nh2/e/QcEcE5QdedSTr1t8G5gjLO3vsz141K6k7/rrfHQUERheOTrrbTFtKk5itw2sujTgYPHW79Yy9Fpfo2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7aF6zgzz3AxVtwVGMjzQJstevGuqjAaBkBbjfGUY8RE=;
 b=y43SHCBg1unRNis3LaLJNuhNJ/35ObNLekRUFXtClKMuVUXzeqcqk7KUoAYLMYNn4rcKvTzaYJOHd07jwRixILgBE9CENRACLv2bRUivMMrwWBjPtUBlQAgatpw/pPAT9iFS+vtqmsK19q3PgDcYFrJI/wvInl+4cTSvAhgMyK5IoZ/QBRL31BXqgS/kvs0s0JR3TEtLPS27hMnFBz5ZfrBY/d8DiHHCawSlIrd/wuAcIGiDzzqixS7ngNOoNaP+gnmLsyTHGf6EG9trkGtjkdjUZeHpLOI33WhRKFly2blWIE8zk1zObO4xgiaJAGJKC9zoazS5EKq5od18QWiMpg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7aF6zgzz3AxVtwVGMjzQJstevGuqjAaBkBbjfGUY8RE=;
 b=N4GW6OJ2bTGFm7zutRUpkKZhPxBTK8xClsQwxAOEGDa1d9hntY8dIftHSTWCw6rAmDrmhCLx8p7gYDVq6N2rb3anjq00Rf1wzRPA7GQvDBrFhTP5T3phL/3XTEcFytStHBeeb7Sp3GmhzZJ0DjSDdSunfPyI+eieFC8om3XeDeFr0tomTilsPwZ7IfPRxWTBFdcZApEjfG705NSfopA4lO9bmniFpW9w9ackbON/WIJgaPYnYQs9H4j4mbudZGRW0IdIQbS15sTWfRsEfzireMZC/hANrWjhdoj6yJ3rIM71hZPdKdUsfkJGcpfgmeuExcHIwxcm3oXQUcUH5FvU4w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by IA0PR12MB7649.namprd12.prod.outlook.com (2603:10b6:208:437::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 03:11:46 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 03:11:46 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Date: Wed, 16 Dec 2026 12:11:23 +0900
Subject: [PATCH v3 2/6] ARM: tegra: Add the fuse clock to the Tegra124 GPU
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-nouveau-fuse-clk-v3-2-9985d8d6ced4@nvidia.com>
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
X-ClientProxiedBy: OS0P286CA0022.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:9d::9) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|IA0PR12MB7649:EE_
X-MS-Office365-Filtering-Correlation-Id: 7ff200f2-51ec-43f4-9d9e-08df5b225131
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|10070799003|23010399003|366016|1800799024|261021121427099003|11063799006|261022105027099003|261021123027099003|261009223027099003|261026140227099003|921020|18002099003|22082099003|56012099006|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: Zz4IqdlGXbRAIvgPLpR8CGYM8CeMzwuts5D9PfuwnBM8gn+jUX5ggBpsrPs8wU5NJr5Lq/y2rqVa8PLsEO816IN41YOzL4/3k3Dn7cYL+Xnr/z3DfnBQ0c54ETKpEVP+L7L/lLhFSsUkxEuSclxizZrsijSIFgaqMVBol/jamL6rbBYlkDoH5CG8WEw621mAf6b/zDWuYN07alDYlKZ+utqAT1jAqCGrQ4g69Z6mDuYycdXEMoLF0BuVcwRVX85Q7ABxrXFPvbCXsFW1gfQB1xUGvbp5V5a6H4qa0wyslFEkeIOOQifkBVH313qD4Zlvr/gORnz3jQuk3w4uldUhyhgMJNRyshnEZP1kiNYQuoWXpQR75F6ncfa61SK0O0YbLknTbIt7YgaIFfC/ft/oZz0HTO6fIlZwTXzFSq12KSOuS8SJnstypg1Wg3OSJDomtlQIPzHCPd6xs4Y9KlDejDigw6Z22ppNkHcRtayKOe+Mv8V/o2tZklJih0+WJO1fC0kqeGAwXpSSGgsAMSoYzZp3b1GgMJAuFGrUv8VvLjkvzd5wFBeS5rmMQ3RLQXFnLt/MNvXoEID8aBBsLlAKkmfZpNYxh7z87kqmpx1lEyJb/a2LqdDmeOpEpIwJeD6WKkm7buwAZQZt2SKySQu4dwKHxd36w6IoWdphgWpNVsSrOhP/OMlM49Gz9PRQBoIDVRYzmd6WVJWTLDuzs08+LA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(10070799003)(23010399003)(366016)(1800799024)(261021121427099003)(11063799006)(261022105027099003)(261021123027099003)(261009223027099003)(261026140227099003)(921020)(18002099003)(22082099003)(56012099006)(261102123227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cFBVRW52a3AzQm9iN0FrYlpDSUNxUTZlZGdsN1U3Y3dmamwvVXhRMk1WTCtC?=
 =?utf-8?B?NVY0MHVPRjRnSmh2UHJOMms2cnNRamcxYWlBTndONWp3L09EY2NMZ0VtZ1kw?=
 =?utf-8?B?YW5XYWQ4MjJtWE9rWkRBNG05MklsZlEvcVo3b0I3STdLSEN3eUV3UEJ2RC9U?=
 =?utf-8?B?VlBjdjI1a2V1b0tDT1M2M3dsOHZocXNqQVFpQ2FITzBZL2QvWEVBT0hRQ0ZT?=
 =?utf-8?B?ZUlDdVU4cXBhL1pqSkZxcDc5M3pFMmdPUUZHbTZBWnFXckI5ckpOYzdxckJM?=
 =?utf-8?B?U2ZFOTFNTGZVTHNKQkVBVTBJbU0wdGN1ckZGTHRZUlRwZllKVnRNN1RLL0gz?=
 =?utf-8?B?WDdkakVzWm05UW0zV3A2Rmt5a3QybVZPR3dPL3ptakVDSExTWU5jUUh2MHBi?=
 =?utf-8?B?VC9jQzVveFQ0Rlp1NWlmcXFONXhsdWUwWUtrNlZuR2V4dVh4SndabERLYzM1?=
 =?utf-8?B?UEJScXpPNys0cTE2RUZtYm9pazBvb0xkYUdqNm9FdUQvNE0zV3ArT3FtZU5L?=
 =?utf-8?B?MGN4WHF1VzVxYjdSclVTU3lRdy80UENTVzJhbjcrV0RDR2c1MVlaektUcUhl?=
 =?utf-8?B?Rm5qWm9hMjBUamR1MVBPdUFkbTlSaXhWOEhiV1krdkpYTUp3Qzh4a2E0MjNS?=
 =?utf-8?B?WmxBdktWbENGSkk1eVczMEF5UyswN3hrVFZuTm9pdWlLbmhYNkpsTk5tRERZ?=
 =?utf-8?B?K2NOUmJuY1NQeFRKTUszZkNUZ2pCTDltRHk2dUlrQWZaQTcrSEpiQ0R6N3Rr?=
 =?utf-8?B?Sko2OVc0NmdoOVluV0dHQ253VWpURlRQNlZCK3ROWk1mWVpMeTFubU53RWsr?=
 =?utf-8?B?eHBLdkE3c3lVdG8vUnlzbThnaGgzTXMyUndPK1VSMEtGQVcxR25aYmhhUnha?=
 =?utf-8?B?M1J5K3lBQjBiRER4ZTc5amRnbkJVMTBBVTBKZ01lYkhCMnlwdE9uWFBBdXZ5?=
 =?utf-8?B?NXd0TFJ0b0YwRS8zL0dHMG1USlRINDZKaExBc3VQcWFkaHBsa0pZak0zOTJm?=
 =?utf-8?B?eEM0cTBpU1JrbXYxcmRNck5EbzNxMVdRTXNyVzQvWVBjZ1ladGtlNXdhRkJr?=
 =?utf-8?B?TlJUSnFlV0J5enpZdG5WcU1yTkZhcTMrOVczcjJPeGZDWDM5dHp4RjhtcHBD?=
 =?utf-8?B?WG42czU1L1hwQlIraE5tKzdsc1RSVE9VZ1dBK21sZWpDZmNuR21DcU5DOFdR?=
 =?utf-8?B?SWRXQlZyTDRMUURtRVU4dGNvRUw1YURFZDZmV2k5OXBpTVZWUUxEcDUzSXFE?=
 =?utf-8?B?aWJlcmtRaWd2Z01QdkhzRjc4ODZjWXNCVmtCVW85YmpnTEM3eTJmV01GU0dZ?=
 =?utf-8?B?RG5VM3VML0pWUFk0b0N3REl6NDMxT2lzdVBRSVhvVEgxSWVHZ3l2UHRGUmRa?=
 =?utf-8?B?OFcvNGtYOFZvTUtBNjZjNnNKQVFsbitIbUVNRTBVbjkySUU3dmpsWVhuSFFG?=
 =?utf-8?B?aXhYd3Roak1qWThlK0pUSUpydURmdUtyakdqbEwrVXhOZExyQzROa1hFaXIw?=
 =?utf-8?B?WUJDdkN0clUrTmZYcUFUY01MTktncVdKUStGeGo5VlMvWWl4aUM5SnJDOWJ4?=
 =?utf-8?B?b28rajB4U1hrNC91Ynk4UWlhUGQzUTB3V3FLSE4zYVI5MngwcUZaTVh2MnZI?=
 =?utf-8?B?dkNHVXFHNzRDWHhhSHJFUHN6eldoVEUwS2NiQURTMFVKd3c2Qk40WExxckFW?=
 =?utf-8?B?eVY2V1o5bjg1M1NlY2FMOXJ4cTd4TFRpMVhYUVZCbkU5UTFNNVY4SjFRYmRR?=
 =?utf-8?B?WDkxa2FTYzE4cHZ1eWxXYTNEdFMvS3krTk5NNithSlV2QWdJMjcwK29HaWM5?=
 =?utf-8?B?ZlBTemlWckZjSG84Y3NqNVg5dVVYd2c5clZxMEovOE9XeUNzMjZ1b3NJNGlZ?=
 =?utf-8?B?WXNQZFcva1pRRS96NTBtcE96dFAveCtIVU1QRE1qTDd2clFmalFGRVR6eFNp?=
 =?utf-8?B?dDRTenFwUDJtei9PanROZGc2MDdXNVlqeFFXejVSZUh0VE9jY3JjNXN1MUlR?=
 =?utf-8?B?M2Zxa2c0YWdTUWNFbGNZdm9ORTVPRmdWMWFrQWJwTG1TNm44OVE2N3M2NXNa?=
 =?utf-8?B?VlpLU0pPSTZaZGdmYWJ6V1NRVWdySFFvdGUrNDUyRkhrZFdtVFFjSUxlNXlm?=
 =?utf-8?B?a2VOWk5JWHp6eVhlWlBRNy9xSEtWYS84aC96NzZkM3k5ZDdTMjh6UkJTTHRh?=
 =?utf-8?B?L3V4bko1dndKM0NocTM4N0VyWGJsS0prS0dmQXpiYWNBUnB4MkJOVkxmRFJl?=
 =?utf-8?B?eEVJNkVoZmR4QVlYejhSTXRvSnZjZjFzUnVXRlVZZk5pM2ZiN0NIbjFNZTFC?=
 =?utf-8?B?RHU2cDlyQ3pNOVovNHZLbld6L2RHK29rSjVmeU1yTU1xMmhFUkJ0THhJK2lH?=
 =?utf-8?Q?rktQJQxiGmkcfAMehkSxU+8MvSHpZE2A/8MbIoW30GJAz?=
X-MS-Exchange-AntiSpam-MessageData-1: PATsDYyjxuMreA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ff200f2-51ec-43f4-9d9e-08df5b225131
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 03:11:46.0786 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RiW6NxEqFzpueSWV9fIU3hivboSKcihA9m2o0o3yiEaLZxFVDyWdbIuiTkRIkhxHJm+wzuEZ56PLVls3PBwPtg==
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

The GPU needs the fuse clock running while it is powered: the GM20B
on Tegra210 often fails to initialize without it, and the GK20A on
Tegra124 is expected to have the same requirement. Describe the fuse
clock so that the GPU driver can keep it enabled.

Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
---
 arch/arm/boot/dts/nvidia/tegra124.dtsi | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/nvidia/tegra124.dtsi b/arch/arm/boot/dts/nvidia/tegra124.dtsi
index 86956b94ca0b..1ca80f90b6f3 100644
--- a/arch/arm/boot/dts/nvidia/tegra124.dtsi
+++ b/arch/arm/boot/dts/nvidia/tegra124.dtsi
@@ -327,8 +327,9 @@ gpu@57000000 {
 			     <GIC_SPI 158 IRQ_TYPE_LEVEL_HIGH>;
 		interrupt-names = "stall", "nonstall";
 		clocks = <&tegra_car TEGRA124_CLK_GPU>,
-			 <&tegra_car TEGRA124_CLK_PLL_P_OUT5>;
-		clock-names = "gpu", "pwr";
+			 <&tegra_car TEGRA124_CLK_PLL_P_OUT5>,
+			 <&tegra_car TEGRA124_CLK_FUSE>;
+		clock-names = "gpu", "pwr", "fuse";
 		resets = <&tegra_car 184>;
 		reset-names = "gpu";
 

-- 
2.56.1

