Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F6C9606A326
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 03:12:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QqAN8s8j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D20510E862;
	Wed, 16 Dec 2026 03:12:09 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013000.outbound.protection.outlook.com
 [40.93.201.0])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C878B10ED01;
 Wed, 16 Dec 2026 03:12:02 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IsSME0MkoNOHllg41/3p2ffTlWXmkNMpaB3enQRU6vlNW7u9BgPTkDSgxZRBzHWvkprYuQkE8liEI9xx6xM8SRPOCcU1udwMmlJldQABeiWRZdX3E8fDATWRIc5w/++NKo/bELON0ehG/B2MTnq+FkE7V99nrO3NatQczjTgOvzsYBOgUCLGxIEKFKgrSBBnCeTFhYAlezu47TrTzeU1WHb4SWSSMukzHK5XDGQr+vsWXGtCMtN6uHHDyDDUJYX6M0O0qH85ydHgct/MMAuJqj7sQ3jKOgiqh2X2mLgIOM9iFDycAbz+43jvSlN6bmjNNsQ6ZUke1iEWzDzX0hk9eQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bYECmp8nWGW6LzkwJ7Nv+Y6D0MoscUfxDxiwx9hQMjM=;
 b=PunUCBysaKa7oEapEYJD2SXDvtUEX6QY33lr/5CiXN+6IMiSnUFY1Oi6oET2xVSOGkeqS7247LGUEwxI+xf0htLE+b8aBPFdK2V1ViEDFldEUv+G7BAbfmkR084pHZYmDAwvJrzBPbm2lf35SHpk3w3KcdulgI+TYMTJY2vLQr2SKmiu7zcwRnDlBvS1pigzPDpMBWDgRGeoG1jQht7FMsO/F5WugyLAU978UxTMHLawiIWEPeYZS2+VcA4uRVtmEu8vIvIY6fm97P7HqDGFQc/3OavJUpUkCzvW01c8Ih3ssS3YtUu8C0nYT3uBUX3Vf1RAC8jWQlM5pppmUqhqdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bYECmp8nWGW6LzkwJ7Nv+Y6D0MoscUfxDxiwx9hQMjM=;
 b=QqAN8s8jJfU/oM98JbkYU/z6i1SZzQ6x9ye8hHvjRuGaeHCTbPANy+v0ZJRgy1fJW666nryc9pDhhNTii7N3HzdwEhL0btBm9fsPsdXnLALhHX+KaNwp1OfGJ214B0kUw+1wlj2ZTcHoYjLcEb1VzSihoY+46eknklbFRvYy5MUJhSMzdLuCV+YRcYc/a0x6I6JGV3oWbogpnp8z3iIyyO9F2cSbspzTm/uVi36MvnyvGs2TPOiUX91AEFqfw8A5ytYdpEppH8bu/FlGDlN5I9KQpmjwEDYvhlKfdWfsTBIYSIwtXp/irec/sD7Rx1P6h6ssjRB1PnOwx5MIBNYRvg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by IA0PR12MB7649.namprd12.prod.outlook.com (2603:10b6:208:437::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 03:11:55 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 03:11:55 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Date: Wed, 16 Dec 2026 12:11:25 +0900
Subject: [PATCH v3 4/6] arm64: tegra: Add the fuse clock to the Tegra186
 GPU
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-nouveau-fuse-clk-v3-4-9985d8d6ced4@nvidia.com>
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
X-ClientProxiedBy: OS7PR01CA0210.jpnprd01.prod.outlook.com
 (2603:1096:604:24a::12) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|IA0PR12MB7649:EE_
X-MS-Office365-Filtering-Correlation-Id: b4af1d17-f20c-4055-0f61-08df5b225685
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|10070799003|23010399003|366016|1800799024|261021121427099003|11063799006|261022105027099003|261021123027099003|261009223027099003|261026140227099003|921020|18002099003|22082099003|56012099006|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: OAa0rkoyWVUMKeSbhJNlCvsDVes35mJM2qQxTzahl/AwEUFKZyl07jpEj693jR0LHCAQaOLjZ685WGmeJkNCis0VkX1LidFqkIXdNcjgs/sl4/gi1nblj4B0EMrLRBSKSFRF0ZelHQM541fXg+3bSYPCDsKX/Go8NLF2e8QJy5IHDlVlR0MBXt527iiQXk0z6N9XDwjWorO/GT0HLn8zW9qt69x247Hqp7QfSHB+ZkRHPW1e43K9wOFeucdW1eDteTssITluXina5bK3C3nuYO+Iq2KudEDrw9w07hSE8jDxH2B+PuYcq+ZSaBtkhGmElWJ0t2ajUKN3NrvH9hdbxMrbaRU8p40wiuT4IdWIsqfstiDAE2kAESH2w7UsMqDsQ90M5Hv1g/WFrZD23oRSlbGeTpg8i+nBQCqfaTAEXN1kumPW/G4+e1wJHEiKPbMZMGz6eTfKhG9uyxR5uEsGyMOuUGzeD7najbYCawDa+bplmLR6xMVH68R42jq+Xuzr131VPB8pVzmoZQnqfDj2nbg5xvUA+auUCGLaEnXQwMz6UGJTJP0LMyy9dcOqLlj9/D+d3dJRj3OanS8LzKUCRC6qPHBg5sRC3/aCTICGOcDvFF4784/tP9O7ahWA5sH5Tr2FSZE3VQF/2RIqE6EmEs2tbFGU6r8brNlFIdQ0rXGVvD+W0DohUIyZohFsh6iK63+VOSqnz2zqPVosLd/ufA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(10070799003)(23010399003)(366016)(1800799024)(261021121427099003)(11063799006)(261022105027099003)(261021123027099003)(261009223027099003)(261026140227099003)(921020)(18002099003)(22082099003)(56012099006)(261102123227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NlhFc3cxUG9QdUI2MTZIWGwvWThCak93QWJQa3Rla2d4Y3hqSmxQMTlJQU9n?=
 =?utf-8?B?WmJjUlJCNngzY0dsMVZBd1UyRkRwVFhqZ09xRjVWemNMOFBLUnBJMkhENHVx?=
 =?utf-8?B?T3lXK21hMVd3WUh6U0NUTlk0OEhZVVJ5a3ZhdzEvdzlkb1dQMm0vK3BXd0I4?=
 =?utf-8?B?bXpNUGRaUjRDRUNydERPUEVvaHk0U1pyMFVveEw0RXA1bmcwYzMrQlljd3Vk?=
 =?utf-8?B?bU1QU0ZQN08yWlVmTUxGcnpOVDVzeXBoT2RkZUpDMDJWby9uQTZYTkwzNjlP?=
 =?utf-8?B?VGdqZHNlTXo3UjVneDdKa2tQZHRwamZ1Y04vQlBndFl5UUN1R0ZUc0dudjcx?=
 =?utf-8?B?SFcwTVN4U0NuTUNZV3h3RUpuekRRcVBSVDErQit3UWJBclJob0t5RG55dWhx?=
 =?utf-8?B?cGRxVHMxMzZoVnFyV3NkU0NYVDRKb09qM1dKbzRhUkdtaHhxbklETDF3OTNs?=
 =?utf-8?B?ZHpPdzZjYkJVd0VsV0VtVFI3VVVkRkd4M3dRMVBSelhHRmovSXl3Kyt4Wjl0?=
 =?utf-8?B?MkFRVlFyYnMzLzhNcjhqYXRhYkFETUUwUFlldDkwaDgwV2drTXJGRDc5cmJH?=
 =?utf-8?B?WTNHcWF3MjJnSXFWdWw1WVRoOHJob1NIaWswRTZNWmhXL2dYREh4SE9CbEpq?=
 =?utf-8?B?WWNSNTlSYWhOUEVMN1pVSUc1M3dyc3RpZUhYWXZ4S0hDNWtsTVlEKzBMZWdo?=
 =?utf-8?B?K2RuZWZvSU9tN2V5Y1cySGlFVVBKNjFwbWNuTCtDaU1pR3ZoWHpPZU14UU84?=
 =?utf-8?B?Q2hLSzBVc25DWUsvaWVNV29CcHRuM2xBS28wb2hQUm4wN3UzV2VsSm9OYzMy?=
 =?utf-8?B?WlRKRllUYmc3OVdjZjFOR2JrRzU4N2FJYTdDbmlIK215ck1sSnBybnZzSi8r?=
 =?utf-8?B?ZklJWUNFK0RVWEhQQ0pRL0pyK3I3Nml6VnRadnZYb2l1dHBhdGNYS0xzbUJY?=
 =?utf-8?B?U0FITW5XM3p2bkxMMVJ3dEpsTSt6OUt6NHJTeTdPSmp5aWpkTnQwOWV3aFV2?=
 =?utf-8?B?OEIwUXJuZzdtZ1pEUlN1Tjg0d3h6VkpVa1RGUHo4TmpXdmdKVFZYNnN5RnpV?=
 =?utf-8?B?cnY2ZzNqR1BBcm4rdnFlNmVNUG8xYmpQcGJJdEw2T2FzV3d2VjBOYWVIYW5s?=
 =?utf-8?B?LzE5djU1VnhzSFZ1dkZ2ZFRnVnQ3MFpZVDNsQ2s5cGsvU1NOTytjclJySi9r?=
 =?utf-8?B?elVnbTVxMDBScUtHY2pHYkFZdEFpZ2VSSU9vWmMzWWdjdExaR0RLNVFMRFg2?=
 =?utf-8?B?ckp4MjFBM2poUjVPejBFaTQ5Z2lxVE1sV054OHlDU3VldXhFRHZhUXN0REtO?=
 =?utf-8?B?Z2tCeUwrV3R2K1hwdHNFbjh2QmZmbG5FOXlYYUtpRC9OSjRzTlAvMlRnNjRu?=
 =?utf-8?B?MTRMVWJ0ZGtxMkxoWXJnRGZCenNveFVNUjNCK0lsNFhIY0QrdXJHY1BGbk82?=
 =?utf-8?B?NVVIcnMvak4zaHFoSzhhelhqME1ja25sK0xYWUEzb202WUI3c1pVdnlpT3Bw?=
 =?utf-8?B?VVM0NHBEVFRlZHhxRU41UzlSbm9FSldFSXJ1THJybVUvTFA2L3RERzVwQklL?=
 =?utf-8?B?UXNzQVByeTZ2RzliNVpVTitWZC8wREhlUUdpSHRueGExZTJBSE9FMWI0S29W?=
 =?utf-8?B?cXdQNHpsSWx6U2NpWFd4QVh0WDVQamtHZWtpazQwa1lxMkFkMzJ4MVU3d0JV?=
 =?utf-8?B?bTh2T1VVRllZV1V6NHFaQzVGVE1wM1Z2YS9LcjZ5d0N3UGhVU1NFbjlVN3Fu?=
 =?utf-8?B?YmI3U3kvQ1pHYjhlcmZZT3pqNVhYQ05ZdVA3d1o3Y3RnWEFZd3RaMjZPTjJh?=
 =?utf-8?B?OGZFbWlRTGU5cngxMEp5UjJvVWlkdnV3aDZqaDFPWUt5amZCcFpBbklSeVhp?=
 =?utf-8?B?N2loSzhSRjZXeEdCZFZCNllGU2xGMHl0ZXd6NkVndmMyQW1pMElMNkxIRytL?=
 =?utf-8?B?eEdTblVma0NWMTFrbTk0Q2gyQVlEYnY1YlllM3F2TzYwRDNaeEY0WjRXZDhP?=
 =?utf-8?B?Nmh6d2FWVTlNdDVscVozZmRjZ2lwNVVucTVHYStLcW5xNlRuNklHaU9ZcUhn?=
 =?utf-8?B?SnpveXlGMVN0bUc4UGFpWmZrM3lEWnhNakNaNjdFUEhVMDZqbVRyV1VlV0tx?=
 =?utf-8?B?S3lYeHFqUlQ2REhvZGhGQ05hU3JESmFPaU0raU1xOEdzLzRvbGhjVGFYVVV3?=
 =?utf-8?B?R1I1aHRvaVBPUUhEc2U3enBuWnErUVRwUmZyeXJIOTY1Y1FJTis3RUhmS0NH?=
 =?utf-8?B?WHhIam55RjVoOWhtMkNFRHNLTGhkbjViRVg1akkzVGw4U0tEUENiMjJ5QjJL?=
 =?utf-8?B?Qkp5a3Z5NXg4OGRETytxTHQrUEI1TGZTWkRoR3hmejQ4YnRBOG9QVzFOY1k5?=
 =?utf-8?Q?VjlHqvTK3e0DqG0OOeE/jYsHSa+XDXmxr8uzrNz9enx6a?=
X-MS-Exchange-AntiSpam-MessageData-1: Yee6uMUVciDSoQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b4af1d17-f20c-4055-0f61-08df5b225685
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 03:11:55.0615 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AGOt13MtT4BF0TFTpNDcyd/RcpjxtXz0QJTTTCiXM1R/UlCMrMMSwurQHbhE13N6wNeSDAdfffaKsQrbkIWgqg==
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

The GPU needs the fuse clock running while it is powered: Tegra194
already describes it for its GV11B, and the GM20B on Tegra210 often
fails to initialize without it, so the GP10B on Tegra186 is expected
to need it as well. Describe the fuse clock so that the GPU driver
can keep it enabled.

Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
---
 arch/arm64/boot/dts/nvidia/tegra186.dtsi | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/nvidia/tegra186.dtsi b/arch/arm64/boot/dts/nvidia/tegra186.dtsi
index 3d7ba77141fc..f55dde4de833 100644
--- a/arch/arm64/boot/dts/nvidia/tegra186.dtsi
+++ b/arch/arm64/boot/dts/nvidia/tegra186.dtsi
@@ -1883,8 +1883,9 @@ gpu@17000000 {
 		interrupt-names = "stall", "nonstall";
 
 		clocks = <&bpmp TEGRA186_CLK_GPCCLK>,
-			 <&bpmp TEGRA186_CLK_GPU>;
-		clock-names = "gpu", "pwr";
+			 <&bpmp TEGRA186_CLK_GPU>,
+			 <&bpmp TEGRA186_CLK_FUSE>;
+		clock-names = "gpu", "pwr", "fuse";
 		resets = <&bpmp TEGRA186_RESET_GPU>;
 		reset-names = "gpu";
 		status = "disabled";

-- 
2.56.1

