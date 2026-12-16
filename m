Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5B71606A697
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 03:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=I1x6vsDq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA8D410E0E2;
	Wed, 16 Dec 2026 03:11:48 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013000.outbound.protection.outlook.com
 [40.93.201.0])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0009A10E82B;
 Wed, 16 Dec 2026 03:11:41 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D7u+N83HOqHvSGBl45rPNgveKjhFIu5Mc7mbn5/j66lxGxY7uFwH26GH7Mlh+tUDn4u0M8B3c7uy+SxOAarNhtaWKobk+ktkYgVdaPEQ2PE2zf2bK61fgInnPcCdIQZoR1eb21wWkyaecec+MBS0fvUlioRZlggyYoGbX3lhrKqkwmxdsRLdyfpbnUktIfGUaIGg7IA2dgxD7O8KC3J+hy2+ucWzypQUpJcw5OSyXMMv/wfggn+9yG/GBkFW+LOFyjy6J47GX9s7OYcsLVYnP9W74raTzeOEBAgxVymjlsqcbTPFybcscLuCRFgdVF0qgLIiLZZOayfgqtSkQN3wtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d4WEcQfXwK2tCVfWd8nsba3JsC88SLIsq0ox0OkArbY=;
 b=mXGj4rT+nMcXq/mW4StIRFAEEOUd9AKtnYHQGusq3nLjQbWc6IfoJy57LjCilGpun+iUeuONIMyCaV8aeCkk9xp3tAQqKXNe0UvgFaHM34Y4YGiAPX7+A49K5nuFq+SMG+1CdVKWthwDzhIhaM3/ChlidtnLVWTxA6GFTZQ1BWLrPtlLiOg4Tr5ttwIOZ15OFpxa+y62q35O0FSGOacxU4un8Gp348qh5Eo6A4X7jx3bZb6kWkbPf576yN1ObbMN9DXMF1JmzgBGdw75Gf5z+aFmUj0keb3pW3hHYiwGkuWfjCc6vsBNKcBYAA08mV4XwaohRIAEPlDlCzH8AAVgag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=d4WEcQfXwK2tCVfWd8nsba3JsC88SLIsq0ox0OkArbY=;
 b=I1x6vsDqkpJkYEY6Bz33ZEUxp0alQnFKmJ6EE/Vw+m3nDyPYk9rZ8PbsKhH9uqIDDBic9ykvRKSWyhuuNY33G+e5cIQiiy+sr7DoT6WQ5DtZL+cZdY7DOy21/kj3vkjWGYlKnncI1hBpwSf+fX+oaQH/cn9Ccg80QR9c3uTDkzalCBeC44IQ9dXkJ8iGo4wKzFbarxIXYH5K5evs1eanq2jN5MrFUvFvrXSgakg9gZ90g78bOHUMHW7UCDLlLE/RWDQZI6DGkyRE4s66Ja9T3ImS/3YCReCL1rjRhC/AfISIsONquY3nasR/b7Fk9E8YgUgO8sI4AxB9ewIoxsgHCg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by IA0PR12MB7649.namprd12.prod.outlook.com (2603:10b6:208:437::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 03:11:37 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 03:11:37 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Subject: [PATCH v3 0/6] Keep the fuse clock enabled while the Tegra GPU is
 powered
Date: Wed, 16 Dec 2026 12:11:21 +0900
Message-Id: <20261216-nouveau-fuse-clk-v3-0-9985d8d6ced4@nvidia.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/0XMQQ6CMBCF4auQrh0ybbWiK+9hXNQyQAVb06HEh
 HB3QRcu/+S9bxZMyROLczGLRJNnH8MaelcI19nQEvh6baFQGalwDyHmiWyGJjOBG3rAQ+0Q5cl
 Vrhbr7ZWo8e8veb39mvP9QW7cnG3RpPiEsUtk/zRKIw0eEUtdaam1AQlsubPDpacUaChjasWyf
 ACJ+pbosQAAAA==
X-Change-ID: 20261204-nouveau-fuse-clk-05dc0019c8cd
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
X-ClientProxiedBy: OS0PR01CA0191.jpnprd01.prod.outlook.com
 (2603:1096:604:1c5::9) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|IA0PR12MB7649:EE_
X-MS-Office365-Filtering-Correlation-Id: 45431a77-8bfd-4f62-918f-08df5b224bec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|10070799003|23010399003|366016|1800799024|5023799004|261021121427099003|11063799006|261026121527099003|261022105027099003|261021123027099003|261009223027099003|261026140227099003|921020|18002099003|56012099006|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: WILiSGCpe4+WTj4Ytz3V0jpDOAopFBCMatmjSafIlXRx/O7vqN0tgxGGSQgoL1tykiZYN0uUttiNACNT4oYTle+yNQIGGmHQsBykHdX0OJXoIqeihTQswPYyT2gdWUAwvRa4KGkzefXfAZ8aeYTWmjHoPxIteTOQgSGg+XyniajFkbsjG1STk0MxCqA7BOFOEdsqsU++BjUjGZLbbIvIDFTI7MCqLM/8sAnwfNno7RzFaAtfL8hPj9ZivzHzhy5iGE7qRVeb3ZVVvarg6fJd2Ig4mxhJ0HQBlw+sOE8Pj22JnyWJTFZyfSWMPH8zsD9GgsL6JOvIptZqxzIT1sfWjM25AsCGyVVsM4w11boqcgpdA9owMCr6bPObGxX+x22DdQ1zOE8gmWEbedzUwab1YiEqXBAQiffKGG/fQOrw4PKRHGLKmd4bRLE7l4SnKgJGURdG5XaASx8X8hs5XuXecsFbKKmQqNQWDKGRGkM78KHBlJ0FxLXvVYzpoAgx/I9iReG6IGihIn+q7BtI6RgJrD2615LeP9l2qgN4H78GKHM5aBw+2wTM0vCTG1nEJemi0flEJO2J4RsGJJjz6CsyAt0NUOjEedh7QsyyN4qBTj8YjthM7FaimxBsYWMYqCg7p2rB4F6yOyAIdYTlZueKIwovKmf1dUgpX0l2XuAXOP/amIPK/aKnUohZ1FL4tP51CAP+QnPwbvcNeGNQ9Ojyhw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(10070799003)(23010399003)(366016)(1800799024)(5023799004)(261021121427099003)(11063799006)(261026121527099003)(261022105027099003)(261021123027099003)(261009223027099003)(261026140227099003)(921020)(18002099003)(56012099006)(261102123227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QkVPTjBaU3NuRW9xRHBsdXZmaEdXRW9COWs4cTJQcmVUMWgzVG8veXVkRnBR?=
 =?utf-8?B?VzRabFBXV3lWME00S0g3eGFSY0c4OGdyckZndllkTStPRmdqcHk1SzFZVWJF?=
 =?utf-8?B?Y01relhwVXZORWFVT0J5eEx0SDRpK05NdkdnWGdWUWlpZ3NJbGNJL05MR1FF?=
 =?utf-8?B?c0Vzak9IcnNkajZRYmpZcW0zazArQ0J2ZHZQbHpBK1c2Z29oVE8vdHA4OTR6?=
 =?utf-8?B?d240N09ybmtOTUxPRENjVE9nbUY2N3NDbnMwUlNiVkV6bWNqVXJGVHRGQzFn?=
 =?utf-8?B?bUplbmtMQ0gvVXEyQVlZYWpvNDNQVWhVU1BaZVVOcHNNY05XQXRoUkF4Lyty?=
 =?utf-8?B?SUYxWU9zTmxYelduaTNIVnlEUHJ2cVpXVlU4eHVoMjIxRmo4WUwxVmJSSlVl?=
 =?utf-8?B?N3BzR0Q3VkpnMUNJcVVKb3JpZFgzZ2dYWEpaVzFEa3loK3Nka2JCUE5zL1ZS?=
 =?utf-8?B?eUFJeXoySHZHUk83N0I1NlRBSC8xY1dETFVxblFiNk1JbnRCNXo4WVhwb0tn?=
 =?utf-8?B?UHpzbGFNVHFNZi9pYlFLNk91MkpkS2RqN051TUZOQkVOV1dVSEFoRDFGM2NS?=
 =?utf-8?B?dTZxbk9Bcm05OHBxd0U0bGpSdUYySy9mQVNXcFE5NTJJVHBwWVFzNjZJMVFX?=
 =?utf-8?B?R0JUNFp0cTcxbGxHOUdzZk92M25KK0QvN2xFbzVZYUhJbndRUWE5elMxb0Zi?=
 =?utf-8?B?SThTcDcyS0RlQW1GV0J5bjM5d3VMeE9VRkEwaG1jaCtjNmJNUllqWEZsaEpQ?=
 =?utf-8?B?M3o2K24yR0NlVDBOblh3SENNRnZjaGJHenlSRURIaFRQai9jS3JheWYvS1Nh?=
 =?utf-8?B?SDljYmVFRU1xQU9Bc29DSUw4NTVVS0hkV0NrVEpMVnNxQ2lmS0ZYMVA5Qmdz?=
 =?utf-8?B?Y2RxbmJ1MWZLNXR1LzdpQ0kxTFllVzZtQXFtWm45OXQ2SzVMNXBCNzVMb2NJ?=
 =?utf-8?B?WWxCaURvRG1keFQ3Z0laVkltQ1FYRWVVNUV3eHdUOXNNSE12Wm15RFBCeCtz?=
 =?utf-8?B?c3pXYVc2YmN4enVUSnVtM0Z1eWxCUTZxQlhkODY3VVdrQzZOQThqbG1Ya2Zs?=
 =?utf-8?B?RTZHa2hmWUdhZWhXbEZHenU4NjJQUTBmTGI0TXoxVFlKL0hwSWRWekVKNklQ?=
 =?utf-8?B?d1g0TmRsRTN6dml3VERTckhZSXRMUUtDazBneFcrT0NpK0tpYjRLSFo4Vzkx?=
 =?utf-8?B?M3U2d2lHQS9RUHFSWkwzN2NSWXRQVWJhbTZ5QWI4azFVSnQ2U0lOMUxxVjNs?=
 =?utf-8?B?RTg5YmdsamxYd3dEYURrZmQvaXh4VUlaRVZCVU9adUVwZy8wRDFDdlNBcTFE?=
 =?utf-8?B?ZHRIRWdBUFpJS3FPZXRmc21PV2JUSWhUb2JqVGNLbTY4UzVxUnNxUEtDMDJS?=
 =?utf-8?B?dHlYTVpvbnQ1akhMTmpHeFBKOHBGbU0wUyticHJ6c20waEJoRXpoSGNnMU1X?=
 =?utf-8?B?NTFrVFFBMldrdEZWWVVkQktTWElHaVU3aU1KdEE4N1hDcHB5Y2ZVdzZnbEJW?=
 =?utf-8?B?QmRLZmZIOWFiaGRXTlJaK2laTWN6MVFqRXJoWTI4Y25NZWtLcThReU9haFZv?=
 =?utf-8?B?djZvVVpaV2hzTmlwbHd1QTJSSGpYTm9HbHpCKzhwU1J0Z0J3Q3dZdE1TaDhw?=
 =?utf-8?B?L0l0UzExcUdwWkJYNm0rTm9nM21XOHdZRFY5Y3ByKy9VL21hN1l4N0RsYWNS?=
 =?utf-8?B?Qmk0Umo0Z1pxU2ZGY09Scm9OemhXV2JIcVRydjNZVjN5dUNpaGg5ZXFCL0My?=
 =?utf-8?B?SEF1K1pWQjg0eVpUbmJ6eGQ1MG1ZNFBBSDkwb0VFNXVSanU5WVdoTnVoV2lB?=
 =?utf-8?B?ZG5ybzM2OFRod0UxZHFUQ1ZDeGcwN05CK0RTdkV4QlhRTm9kSWVaeFVvbFkw?=
 =?utf-8?B?elRvYUtxMVJkZDRROG1xZjdtUXlOSElMV2xPaklXSEJDckQ1dFhXVUR1RFhL?=
 =?utf-8?B?YitkamFJQWpRcGZJYVhlYVZmWTVzZjhHNjZiMzRvSFpSZXIyd25VbDhZVzU2?=
 =?utf-8?B?R0NxMVBoU3VlQmJBUjJnVjhFOEdtdHhoekJLbVl6cFFRR2NpekZpeXZud3JX?=
 =?utf-8?B?d1VvSUlwRDRKUEVEZlBFNTU4RFlSQmxMZUxQWEwzTXhmK0kvUUxhblo5YWxy?=
 =?utf-8?B?MngzWWphWjY4MjV6UE9KYmhzRzZoL2s0eTNFbk9XVS9tRUQ2SHNBb1ZuQnl5?=
 =?utf-8?B?WXY5V002WDJmOGRvTW1qK0J6UHl5UGhvMldqY0xCVUxON0JVenNUOFJSWWp6?=
 =?utf-8?B?N2ZyQzdkbHMxaEpGWUI5VkhyV0krRUtnSTdseUt1ank3OEpUMTlvSTdkdVFP?=
 =?utf-8?B?LzBkRkN3cGdvTnRIS3BNNUtZamxXM2EydnhuUS9nRjEzYlI3YzVVOGRYbmF1?=
 =?utf-8?Q?RNDIRDabBkcwW79JEom0ql/Yf6BWkhZpKopWQK/ZTLJyj?=
X-MS-Exchange-AntiSpam-MessageData-1: ggGf0Mo6TToKsA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 45431a77-8bfd-4f62-918f-08df5b224bec
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 03:11:37.4420 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rqCei0Q7TRQYPSTlflIQpknZJCIoS/aeAXeoTC8ozWU6XLPUJMlCUzwBVyArKiPCwvfztECkxgphYGGFcrtbwA==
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

(From Sasha's original cover letter)

Since the GPU on the Jetson TX1 was enabled in its device tree, nouveau
often fails to bring up the GM20B: BOOT_0 reads back garbage, PRI reads
time out, or the first register reads stall until an SError. The GPU needs
the fuse clock running while it is powered, but nothing keeps that clock
enabled: the Tegra fuse driver only turns it on around its own fuse reads.

This series describes the fuse clock in the GPU device tree nodes and has
nouveau keep it enabled from before the GPU rail is turned on until after
it is turned off. Patch 1 makes the fuse clock required by the binding and
lists the exact clocks for each GPU. Patches 2-5 add it to the Tegra124,
Tegra132, Tegra186 and Tegra210 device trees; Tegra194 already has it.
Patch 6 makes nouveau use it.

nouveau keeps treating the fuse clock as optional, so device trees that
lack it continue to work as before.

On eight Jetson TX1 devkits, the GPU failed to come up in 27 of 109 boots
without the fix and in 11 of 291 with it; patch 6 has the details. Aaron
Kling reported that a Jetson Nano that almost never loaded nouveau did so
on 3 of 3 boots with v1. The Tegra124, Tegra132 and Tegra186 device tree
changes have only been checked with dtbs_check.

Changes in v3:
- Update DT binding change to list clock names only at the top level
  of the binding.
- Remove LLM trailers, add my trailers.

Changes in v2:
- 1/6: List the exact clocks for each GPU, so that "fuse" cannot appear
  twice, and make the fuse clock required (Thierry).
- 2/6, 3/6, 4/6: New. Add the fuse clock to the Tegra124, Tegra132 and
  Tegra186 GPUs as well (Thierry).
- 5/6: Add a Fixes: tag, as the nouveau fix depends on it.
- 6/6: Disable the fuse clock on power down even if disabling the
  regulator fails (sashiko).

v1: https://lore.kernel.org/r/20261013145210.103565-1-sashal@kernel.org

Link: https://lore.kernel.org/r/20261016160700.3831336-1-sashal@kernel.org
---
Sasha Levin (6):
      dt-bindings: gpu: nvidia,gk20a: Require the fuse clock
      ARM: tegra: Add the fuse clock to the Tegra124 GPU
      arm64: tegra: Add the fuse clock to the Tegra132 GPU
      arm64: tegra: Add the fuse clock to the Tegra186 GPU
      arm64: tegra: Add the fuse clock to the Tegra210 GPU
      drm/nouveau/tegra: Keep the fuse clock enabled while the GPU is powered

 .../devicetree/bindings/gpu/nvidia,gk20a.yaml      | 54 +++++++++++++++++-----
 arch/arm/boot/dts/nvidia/tegra124.dtsi             |  5 +-
 arch/arm64/boot/dts/nvidia/tegra132.dtsi           |  5 +-
 arch/arm64/boot/dts/nvidia/tegra186.dtsi           |  5 +-
 arch/arm64/boot/dts/nvidia/tegra210.dtsi           |  5 +-
 drivers/gpu/drm/nouveau/include/nvkm/core/tegra.h  |  1 +
 drivers/gpu/drm/nouveau/nvkm/engine/device/tegra.c | 22 ++++++---
 7 files changed, 71 insertions(+), 26 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261204-nouveau-fuse-clk-05dc0019c8cd

