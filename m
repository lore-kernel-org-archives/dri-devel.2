Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 699D3606A33D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 03:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZBxmF3DK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CC6B610E8DE;
	Wed, 16 Dec 2026 03:12:03 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013000.outbound.protection.outlook.com
 [40.93.201.0])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 96A9E10ED45;
 Wed, 16 Dec 2026 03:11:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZWwYcjXNaF3Jmn93ozVlnBmLKPlj6BdoY+nLBbhM1dMAu7FJx3X2rwgVrq7BmePOVCIehJTrnZvKCIx/H0NYs/Ai2gvwCAke5hqF1Jmy15sm5YALSmXrPHRBxdYQIpkkM9Xjj4ALVi/wxNcFmffPFcLSddgdqaIOm670G7Usn1A9l4QDpNdZB3bx5ODTRHN0atZqBq/F8TjXhL0JDQLjkqag9BpTRDrOXGIVHtM2KylJuscw+AC2MBlfuKFtY6OCuCXu4zUljzJWzjBfLy7rcQoFuMRDTwZhVR0raQr7zkhBKupqL3Sia0diszRUo7f58wDiMvYgu7H23y8bFDA6rQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AnxFV/BaB8VzVS8UwEmm/gVdaSlUG1GWib4lseW8Wi0=;
 b=irGF+SJa1uzYN9CtENIQZIQaF8NMTDPVrccN2OodW6PwV/2KcwNT2TyZGZRfwBL76cTMWbD3ITRRmPFDx9AtMIn+2y+fZ+wZdjeGSFxChN/H9SUrxhzyTO9htDOmc+ISN7mxEk4tgEimql6+Rf8LhUA5EDm4QjvcxLwdz9/Jgg3Kix/wzENhZ0DUTPKHn7Da0O+TbUgEExA9ej489kq0VNCidPX+4zIswOwuygANbaDbnFjG4xBuMp113QhThJ5cjsQlBNi+zo+36wnStoFxkAAbR47o3vxgCsM8bMoLsLKjcsjTII/R9rxuklUpCi7NELeqttHvRM6Q8ihHXGHDgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AnxFV/BaB8VzVS8UwEmm/gVdaSlUG1GWib4lseW8Wi0=;
 b=ZBxmF3DKw5wryROJBkyrrryWWc9Bp607SueM9ThuNHbkKXp6CH15jfikNjyyjNthmR34b/X0whG7fSyI9d4C6VvyuIIlBtQYe6zDFQ9jbpFgV2ejhYgjKmNjREkb+lymKtosCpoPHsV3Q+ah+HuOY7LvSmLbyhVwoHvJHVoe/7pE98pi5kFwQTL/GrKNkmJwBtGxk6vucniSXfly6wflJc2kYtysasnTfGyMmJV8fKCNCAf83Bz+jZgrsFj1IW7q9uGD+sQ397Q4GoFk299sW8kBdvQslUpNZaY6xeRR8VKzGpmJaPwugcPer8O8TBqdvhQzv8EMQ1yPfGEO5tnHmQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by IA0PR12MB7649.namprd12.prod.outlook.com (2603:10b6:208:437::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 03:11:50 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 03:11:50 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Date: Wed, 16 Dec 2026 12:11:24 +0900
Subject: [PATCH v3 3/6] arm64: tegra: Add the fuse clock to the Tegra132
 GPU
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-nouveau-fuse-clk-v3-3-9985d8d6ced4@nvidia.com>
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
X-ClientProxiedBy: OS3PR01CA0017.jpnprd01.prod.outlook.com
 (2603:1096:604:dc::22) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|IA0PR12MB7649:EE_
X-MS-Office365-Filtering-Correlation-Id: 7c6cb94a-572a-4f09-f670-08df5b2253af
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|10070799003|23010399003|366016|1800799024|261021121427099003|11063799006|261022105027099003|261021123027099003|261009223027099003|261026140227099003|921020|18002099003|22082099003|56012099006|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: zttruOCFlFuuLSFABjCwAtmNXQBEoO7yHEwHBc1xDr26SVXBD3SoKlTtOt1L+IfsW9Ttw1tfh35rgBxi60B13VNK/pKvw2wmtx6aQA1jf85xvWVF6N/Kk/e/UMS4PjDnXMsbVJcaXtQefKMGJdzzRA3dXGiPz29t79ZK9ViERvNSf/PVO14Q7mxRCvwlODDX4FZB74dl/CVQa1VDiG8EyjcUx3eg+H8MGv2gAGZGq1XGsUcs8A51TLGP5yNqlVuAzdTnea29hFXv/8WbjyOTOmuGdlpNnOrhK7VcuJ+KByPi0WGf5TPTrKe22VgUmRyqU4x6GpdNwzDsvRfIljk1ITtAsYamKVTeuFeLmddwrmFBXJE3F669h5PwEs9uVevKnuO6BShWepL5aYX5edWAvyEgLzwcIitOUMfX4M65bgTDdzRO3F+IJgU0F0GYMqcrtnVQZO1P89ecuTnwmnT609ZZRitM8OOx85mfjZslZ9tq0YQ7v0lzCkNOAYZdbMn0GdIdGb3dWyL2aawGwvecEymCci7QsG3QbJxFZbiGfwTMT5JR0+6pvI+f3UZMdfHgOT4OZjx7xZBC7/upItQFG2sLD5PkhtOSzOtEN1FbThMbqAzCZ62PzgAQnIQ1V45U2xYDdpD3yBGcwIXUU06XtjFcLG/ZGHe5VY0KQPMRm+Wlmhgc7gFzmCXQhvZ2BQaweR+hd60X2CE30klpZ/aiWw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(10070799003)(23010399003)(366016)(1800799024)(261021121427099003)(11063799006)(261022105027099003)(261021123027099003)(261009223027099003)(261026140227099003)(921020)(18002099003)(22082099003)(56012099006)(261102123227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MDNBMkRGV3QvNFRUcThmaDdCMUxnNG80NDZwZlVTSE1hRlUweGgzODZIYVUw?=
 =?utf-8?B?VHdWbXdDUmJsVGNGa3BBeEx2eFpPNzQrWjRHaEtnTERMcWVmdHI1a3k5M0FP?=
 =?utf-8?B?RGcwZVlmNVQ4LzE3UlpyYWZLM3N0RkEyb2Y5eGdVMkZJcEdkbUpFOGxoOUNF?=
 =?utf-8?B?NFRNQzJtZEpqNWxkL3I0bzBaS0p2QTBJdllBZ3MrbXBWVXFuM3JhUXoza2pQ?=
 =?utf-8?B?dUs4cHFqL0Z5NkpWZWdtRFIrWUdxRjFwTkFDWGkydUYrUTJZTFhXU29SR25y?=
 =?utf-8?B?bm9WT1lUc1phaGhkeVhBbjBLeFJBMmwxWFowL3ZpZHdURXg5ZkhVVXB6R1NJ?=
 =?utf-8?B?VytIcEVObmc5MU1zSEJzSzBESVQ4WUcrT1RFb2N4TDBKbElRSFBpNE0xSVJo?=
 =?utf-8?B?WE5KS2syRFg2TXJxZ2Q4NDhUbkYvNiszdmdOWTl0czloaHZHWGhUT0RvQUtx?=
 =?utf-8?B?VmVkZlFQS3JFUUFkclJrTS9PSkNzaCtxdWZpMUJXQ2l3ZlFQR0ZpdkRhME56?=
 =?utf-8?B?b21LN3dUbElCcGZlcmI1OG9aREx1R1dsTEhIVUx4eXRJUTJKRzkvRFhVQ0o2?=
 =?utf-8?B?QjYraVVGcldrc011eHUwWng0YlNNejl5ckpQZk8zT0FaT3FZRVNjL0NCaW5r?=
 =?utf-8?B?MVZNZlpFQ3pRTGpweEYrZ2s3WFFxUmZGUDVBMmFuNm1tWGpqNmxJY2dVM0t3?=
 =?utf-8?B?MzQ5M3VjSFAwdXhOaUtxbmdWeDliZFJsVG04RDYrNXpXcHJGcUFJcWpzaTFm?=
 =?utf-8?B?K09EODNrWE9vTXM2MzBHS3dLcDU2YUxIMlVYTXErZGpIbUtLM0tkaklzazNh?=
 =?utf-8?B?WURxblJ1YWNpNk5XOUJiUWFmMVg4RWh3bkhoeGRFQmdtMGpobkxaQUJPQVJx?=
 =?utf-8?B?QU54MEF2UzllcHJqTmpaQTd3UDhuSmMyQjduOUJ2UHpQS2dOYTc5ZGNZY3J4?=
 =?utf-8?B?V1U1R1JGdzFuK2R1NmRiamlGOHR5UXBucVZTRStBQ0wvUmN1MnZRa0VkdG9h?=
 =?utf-8?B?bkFBVkordFN6bjdtU09jR0Jic1ZveGphWUpNYWVPV01JeXcwZ0RRVDhqOUN6?=
 =?utf-8?B?Y05uT29MaTRXK21UdmtTY3pmSzZPQXA0ZEx5SURiWGNVTWVVYVQyU0dIdnhy?=
 =?utf-8?B?NmpQbnpUZWZsREhjcjg4ZmxqZEllR2RwbFVpeDUxTFRSN2ExeE5hbGxObnBF?=
 =?utf-8?B?akFRZGJubCsvdDc1MUEvZVVwWk1NajZ0T0hNdzdlTFdTaGlvZUx0cmtaSll1?=
 =?utf-8?B?c2t0T3JJb0JrQklPVDF1QmtpdS9zRmxQL1ZkNzFFMXpBQzhpY3Q1QXdiU2o4?=
 =?utf-8?B?Mnk0ci9SM05TRTY1OG91c1oyUVNheDYybEVFMUpRanR0cnpMRWZIMC9nQjQz?=
 =?utf-8?B?dU1PTWR3dzJkYktKem9CV0JpTnBSaUI5WCs5djN3cHJnL0RrY2VyRTc4dVRx?=
 =?utf-8?B?MXR6TVFQWkJ3a1J4VFhUb3lJanNvNEV2RFpWT1lscFp0WUV1VHdrZ1lsK3RU?=
 =?utf-8?B?UlVkMlpqYit0S2plckdYWjNDbUZrNmJ0OGFIZmxocDRkNUhoRDZMMlE1bzBH?=
 =?utf-8?B?WlphME1iVEM1MkZrWjFwaE5JZ29zL1BEa3llVkNTd1pSVDhBa2x4YTRCTlEv?=
 =?utf-8?B?ejNGMjgzN29ZeERwb1BLbWVsUXFOQXdvMWNxODNzQ3FkcEUrL1krKzlnZjUr?=
 =?utf-8?B?RFl0ZzA3eVhjMkxGWmxYQ1FtL1lybHRoTjBUYkU0M2hyck5oTjZrOC9FVUNv?=
 =?utf-8?B?Y1REYkhZUDMzck9rdVlsWktja21tVGlyYStDczhwYWxhcVRheVJqRlcyM0Jo?=
 =?utf-8?B?SGwwNzNZNjRQNTRJaUViM1NYYjMxR0pJeGZ2TEUvYUJJb3pZbkRtamRGc3VS?=
 =?utf-8?B?U2dOVVJOQ2w4Wm5zY0dpa2RycWh4b1VTUU11Z2I5SWNKTnNXbjlTalBMelo3?=
 =?utf-8?B?Rk9HMExyQmwrZjJpeE41TFo0YnplMjRJYnhvczhGck9zN005OXltNTd5TFhz?=
 =?utf-8?B?ZzV5YW9YQWxVVjhJdnJrWTJNK1BkMnRHVlo5ZStWWjFmQ1B3Rkc2NVgxMjdC?=
 =?utf-8?B?QmRMbTU4blhETEZxeDFEYmRuaEZyczNJVDM1L0t3SDNwKzhMdXdMNXdLU28z?=
 =?utf-8?B?RmZHc3dyZVpQTmlZenZvUmZvajByUURJSnFmNHZJM05adHBPSjRRWXlRTTlP?=
 =?utf-8?B?ZmtUeUU5eVVWYThyU2x0MnBPVS9Ed0pjUlRzSmQzSkxjZ3hYL3AxRzZHWmlo?=
 =?utf-8?B?V1UwUGNJd3dIWEQ4VXk4RGFBMStDakFVSHlmT0x6UFhXcmp4b1JCZGRQay9l?=
 =?utf-8?B?cnAzU0xJaTlCMUtlUlU1M1dMZWY0Q0lQQ013UlBpQmhzYXlHbE9EbFE3Mzlz?=
 =?utf-8?Q?XmKvT27/xMneVyDrCSx7w8UkXtsCy4t65OxezpIMrn1tL?=
X-MS-Exchange-AntiSpam-MessageData-1: kotJjWdIVBMEqg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c6cb94a-572a-4f09-f670-08df5b2253af
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 03:11:50.3030 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xfd49XlJci/WQkEzoS8v34EEOTL1krlSxZHtQuwXQAvGUtyQGY+nXE10vIH9ZgC6lLiVqZ1cqhbSxgIWbMTzmQ==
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
Tegra132 is expected to have the same requirement. Describe the fuse
clock so that the GPU driver can keep it enabled.

Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
---
 arch/arm64/boot/dts/nvidia/tegra132.dtsi | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/nvidia/tegra132.dtsi b/arch/arm64/boot/dts/nvidia/tegra132.dtsi
index e9015f783f19..b9249a476b99 100644
--- a/arch/arm64/boot/dts/nvidia/tegra132.dtsi
+++ b/arch/arm64/boot/dts/nvidia/tegra132.dtsi
@@ -195,8 +195,9 @@ gpu@57000000 {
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
 		status = "disabled";

-- 
2.56.1

