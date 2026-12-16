Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6CD3606A337
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 03:12:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=la2qSWQC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C10C10EC45;
	Wed, 16 Dec 2026 03:12:19 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013000.outbound.protection.outlook.com
 [40.93.201.0])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 35C8B10F488;
 Wed, 16 Dec 2026 03:12:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CAjxV0IzHmKIhsiBMyyVE5EUnk+yMI9lQOXLenHkPj2VYQAx9f5dla0695lgObsbx7OLktq7IYMeY7S51Q4UBvS8D6uVX5otMY57t8Zp6t5FV0OjpryrPZEeef33egsTM4UMuTg6/DHw5dnKVNLVBz9HVR6EgMwvYn9iX+LXDwemziZbxe3KD5pe8nh2Uyk5gnWcocErf7/QJGmPqbxyH2G0pbU4f7Brr/IrNvhhqlTm+W0XC9UAYGl4e+8FA8PegQJpx7o5rAbEoMpNZ+fqTAyJweWK2MSyasboBKdtVzFyuI6XhwhBypUWRPPLJ9Sh1MB+KUvCP1WOz9IDGqZF4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/Ys0sBWnKWvioGO5WJdlqs4d4hKKkKYu4PNLzVmpevc=;
 b=svYWPij9aifIlEtNHeVFrnm2xqhuxYWYEFFq9vPhWcOEUuHzPNr6QjNJZ2u+RNQ0J8pvOI8grQeLkjdeLWmG6KY6zfzZfqi8GcJ9wm5f1585vmFLIanpIajHSD70LHe9zTPLAGNiJMieVfu8WzocxlKUs254XAr9bwnZbtrHOub18K3m80ThqWoUH9LKigKB+SYEPLac5xsnAOglgpeZHKu2vouDH/Z3DZXANiG5tfPgqg6ot3lUbV4JKvWECaUJhOgWqSgM6xP30QQIJz/LkuNxMyYdi8Ms2cgsgHq/U3wRw57HXdrask9Oda1ZynKRCwP3lRwIN5CpCtIyQ0a0mw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/Ys0sBWnKWvioGO5WJdlqs4d4hKKkKYu4PNLzVmpevc=;
 b=la2qSWQCxlyxShxqeXLdqD5uQQqokaHFwV4oPP3NTfu4ipehkj8q67G2tR0bcWQlk5sz4HPuGJzrT8Qa0UiNjJOnuVC+3HRXpL2rLSOE0xldD+HovwYY0126tZlIELBAmGSRBuXXAt9I1sW21xDdIJ4+6Fkn5OoTvIYAHAsQNevbLw2Z4t5uZgOJWtVOGMEwHx7AMpkCKYrDuecVOcVyg1yWlef6nR0g1kiSe6/88R594FKQl3ANl/b1s6NOEoY1a06kLZBbq5QtDsOzVMQNq59iYpaa3qNm9cg87TwoXSKcF4Dxkq8o7eynkXb4Q7kjwchZbj3GO0AsiseQJsKNMw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by IA0PR12MB7649.namprd12.prod.outlook.com (2603:10b6:208:437::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 03:12:03 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 03:12:03 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Date: Wed, 16 Dec 2026 12:11:27 +0900
Subject: [PATCH v3 6/6] drm/nouveau/tegra: Keep the fuse clock enabled
 while the GPU is powered
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-nouveau-fuse-clk-v3-6-9985d8d6ced4@nvidia.com>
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
X-ClientProxiedBy: OS7PR01CA0036.jpnprd01.prod.outlook.com
 (2603:1096:604:257::10) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|IA0PR12MB7649:EE_
X-MS-Office365-Filtering-Correlation-Id: 365dabf6-e985-4ab8-adc7-08df5b225ba5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|10070799003|23010399003|366016|1800799024|261021121427099003|11063799006|261026121527099003|261022105027099003|261021123027099003|261009223027099003|261026140227099003|921020|18002099003|22082099003|260925022911599003|56012099006|260925021311599003|260925021911599003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: sBihlDKf6vKjmkJnPtaHOrfYXwdPzl2KecLzSRf1EXtdHdphKVhAspj+rR9NXifKK3EQl2Hb6VlpKBJtChdfrpBUg5Kf7UklWpLIYt5Qs5QrqHCJueQL1ZU0F2WYurizcuIS5Gn8/3ntjICXqYmFYJcPavzgszDrp/MWiedqOlun3hjEGVNdPIza1mK15ubvjsRQGAbNRIwuin6WVfMIvS6jnRYXZtnBgNlZymTV4/1plGIU3j5NVBRzt3ElPJF+uNOwwdfXlJZRAc2KtZEUr1CMp+dqETlzvVnPcFUbDXV6WAswC9kG2lx5RAAcuw2GPObv9JkpbrLBnVw9X2gKPO7YhkO9EiXsdOEZT+H8IB2vWwQFp2GoMOuRaAltstRsPmCsCcv9riAcrABehCfGuy7bw4ZnepdzY0jptl6jaLiMJfDPd2FMTx3LtuLUyRYFRuWW/ficI+b4o2u159tXJdI5kUXWQ4HTL8hPPeqg0pmkMPK5Mn5pTJ2xq79GSpjdxZelV6kJJHmHNQajQb3dcLjMQwr0PB6TH5OyNt2ER7woIt15jijjZM9OmW0X1dIpU6LBsK/d+hI8vvuqYeywr8c/UDysTDzJQMrPh9/s0BN8CV/9WWax9i35hT6JpxEPzrHow77b4Nc+B/vsWgZ8Ex6AvIehcJ+qpOc1bcX5O1vZSQMQhZT0rza9+kGk68LKR5cvfDY23yDhWVf1kWiDMg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(10070799003)(23010399003)(366016)(1800799024)(261021121427099003)(11063799006)(261026121527099003)(261022105027099003)(261021123027099003)(261009223027099003)(261026140227099003)(921020)(18002099003)(22082099003)(260925022911599003)(56012099006)(260925021311599003)(260925021911599003)(261102123227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TjRKNVdqRTFJSmZpaENLWWwwTlFKd3gxYVVPSStTWit5cEJsWXRzaHM2dDh6?=
 =?utf-8?B?NzlkRzQwdFdaVlZhdFdTa3k2clZWTHBnZjRuQm4vYlZOdUdaM05mWjI3eVF4?=
 =?utf-8?B?OUxWcjJ1Nkl0SnJNZDFFVU8vL2FYMWZtbGN5aHBONW90dXRsMVNjNFBSckFn?=
 =?utf-8?B?WVdnQlJhb0lndDNMMUJ3eXN2ZExoeGNvZEFFWjREN041TFpxak04emlNd1FJ?=
 =?utf-8?B?a000M2prT08zZ2hpM1M5cjJSUDlkbWxsSDhkeGJ0MTRscVZpeFA2QnVQcHFm?=
 =?utf-8?B?SkdpRWxJY1BlZnMzY3pHM3dEUnN0eDBubkc0ZkN4RFdrNWpBZHFoTWpQa0pK?=
 =?utf-8?B?cmxBNE43K2ZZbHBsM3BDM01RbzZjcjJsMzZHRTZ4dTNSaXo3b0VmMGMra1BT?=
 =?utf-8?B?cEJ1RlpjSzdWYzZUNmRnOWt0VXFVWVY2eGwyd3Z1V1ZiRGNqY2xvS04wUHli?=
 =?utf-8?B?Nkg1cjd0UEhtcnhGQ0pGcjlrMDYwaXM3Q0gyUE5lZk50OFNWczZXNWx3ekJl?=
 =?utf-8?B?T3R1OGdiS0hPYlFzbFRTUUhtQUZlZ3dQNWE1cnpyclZLVnVRSkgwMnVVTERP?=
 =?utf-8?B?bzdsN2xFSDhiSnF3Nng1VmJ1STlmRzdLeVBYb1NhK2tOUVhZUGFMTTRMNkxs?=
 =?utf-8?B?aU9xR3FFWUowbzI0OUdmckZ1YU1VZ25xaVZrc3Rqdk0zSG10Z3dlWDlmTzJS?=
 =?utf-8?B?NTVKTWcxcGFWaURDbi9DcnJidlBCcWJwWktRZEhURUR5Qk51c3Z1eU10blhN?=
 =?utf-8?B?Tmhjak8wS1c1WjRkQnE5S0FrQWxvK3Q5U1RORXpiaHZ3Z0hGRFF6Z1k3Rjc2?=
 =?utf-8?B?UVZOY3ZHam9iZzc2bU9TLytwUzlscGI2MjRNcG5Yd2NVemRqR0pTdDFuSXlS?=
 =?utf-8?B?M0dFVUpyS2VLcGsxRHF1WEJyNmRUWVQwSktKTnViK3dIeTlRdFVVRXc5RUNm?=
 =?utf-8?B?ZXg2YStpVUNSUXVBTTZIUjFJY0NDaS85bmFIYnEzclZhK284alE3MHd1SlEw?=
 =?utf-8?B?d2g0RWJheGNTTDZWNlQyWXYrVFdjbXFLSVQweFpFUkJBMXA1VDg4cjlHYTFG?=
 =?utf-8?B?b2luY0FkVUtPVVpEeUF1c201Y2djVWRRdGdhWUFPd3JFU1YwaFBtMVAzNk9h?=
 =?utf-8?B?NkhHOTUyYm1FVHcrQkZVZEZJdGc2dzhITS9tNHBjd1lJZTBVa0l3YnpWTXVM?=
 =?utf-8?B?dVg4M2tqUDJFcDVFYWZCSHNlbFp1bFhJajN2VHp6c052SC92Y1lpUWdRbTZM?=
 =?utf-8?B?NUdadUZkWlVyQnhwaCtUVk01bXRsVUZBTTlOK21XdFpnb1FZSWRpc0FRUTV0?=
 =?utf-8?B?c1hOUC9GM2JMUTg1bkF5cWpaWXhNTW9IaXNsT09qQXplb0hFc3hieUR5Wmtt?=
 =?utf-8?B?VnMrM0VZZWNZd21EalJyd2lFcWhFd1Y4dTJ5YkNBZ3daYzEwMm1iSnM5YkEz?=
 =?utf-8?B?eVhMZ2NuMDRSQUhxK3FVemNpenEwQzY2Vzh2QUV6dW05ZDVScWdWaUhQcnFT?=
 =?utf-8?B?WVI3NnBZSElROFBBRG1LTTlHWkVpZlJQWElFbEhvSGZmeXpxb29oUjViOHFM?=
 =?utf-8?B?dVpWL3l2d29sVmdVZTh4TzQ5RSt6Wmk2ZHBORlV1MGpna1dKMHVNL0FTZ0Ns?=
 =?utf-8?B?SS9FTWE2ZlE5elFrRDZKUzhMRGRON1c4TWxPQzBFdk55YjFncWFtS2hRQ2l2?=
 =?utf-8?B?M2RnQmxnR3N2STZUVTh3eWNtN1ZieEJ6TzcwOFEyVk8zZHhaMmpMcGRqMXpC?=
 =?utf-8?B?U2s2N2g0Qk1hWTJJTDlqS1N6NEtac25MNk1rYlFDU1RHeFlQMVFxVVdxaDZq?=
 =?utf-8?B?dEVvZTJzYU1ZdnFmVXBCQ1owL2YrSmliNVB4MFdCdVlDb3MxNUtxbWI0YVF3?=
 =?utf-8?B?N3BIaTZ0ZVVKZmFTYTF0WTFmenZJRDA2WUZnMlgveldEeXc3eGJIcDJRT2xv?=
 =?utf-8?B?bVZzRytlRzlLY1p1eTNRREdZNWc0WExGZ0R0NUhjdVhuRmpKMk1kcUVNYUhs?=
 =?utf-8?B?S3FKa05EU1FXWEhVS3VJV01uUHRIM0tDYVhuejcyajU1Yjd6YWh1VG9kbG0w?=
 =?utf-8?B?RldpdVVPQXRQdGpQUElQTVEycDJRQSsrK1p3T0NNV1d2TWdNQTNLbWRnOUlW?=
 =?utf-8?B?cXMvN3pHR3pSTmtqbWh5WHdXOXhKNExTenRCWlROZmZDYkM3Z0pGSnJId3Rn?=
 =?utf-8?B?bktBQzViWXJRWEg0cnBZZ3JHSnBjUC9ac0V0QmJET3orT3czNWF6UVBhRGRD?=
 =?utf-8?B?bGVtc3BSUjQra1Z3QzJsVStZMWgxOHYzZkZrYUR0RnZhWEVkUjIxdTZjdUR4?=
 =?utf-8?B?NElhUEpLSFlUQW85VXJQSWhKTGZLbEJVeWRqOFFkNjFpUWNkdVowdUl5VlQx?=
 =?utf-8?Q?ezR47QvHDlVPWrT2/MGUOuhDf5GFw65qwkpGDAcwnN2qz?=
X-MS-Exchange-AntiSpam-MessageData-1: NkE6PRp+qc3aFQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 365dabf6-e985-4ab8-adc7-08df5b225ba5
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 03:12:03.6518 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: j6e0EMuPFE3BRXnqPuzupnkAXz+jByPL0jbGSefnrHRWKHIQ4ifrxaExMovhS5JqtuhFaWMJky5ZgZoxITLJ0A==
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

Since the GPU on the Jetson TX1 was enabled in commit d1b725476104
("arm64: tegra: p2180: Explicitly enable GPU"), nouveau often fails to
bring up the GM20B. Either BOOT_0 reads back garbage ("unknown chipset
(5ffefa47)"), or PRI reads of the GPC PLL time out ("MMIO read of
00000000 FAULT at 137000 [ TIMEOUT ]"), or the first register reads in
nvkm_device_ctor() stall until an asynchronous SError. How often depends
on the board; one board fails on every boot.

nouveau powers the GPU up with the fuse clock gated: since commit
24a15252ff04 ("soc/tegra: fuse: Add runtime PM support"), the Tegra fuse
driver only enables that clock around its own fuse reads. NVIDIA's
downstream nvgpu driver enables the fuse clock along with the other GPU
clocks whenever the GPU is powered. Do the same: take an optional "fuse"
clock and keep it enabled from before the GPU rail is turned on until
after it is turned off. The clock is optional so that device trees that
lack it keep working as before.

Tested on eight Jetson TX1 devkits, on mainline and on v6.18. Without
this patch, the GPU failed to come up in 27 of 109 boots; with it, in 11
of 291, none of them with a garbage BOOT_0. On the board that failed on
every boot, 38 of 40 boots now succeed. The remaining failures are
mostly a register read that stalls until an SError; wherever the console
shows when, nouveau had already finished probing. Such stalls also occur
without this patch and are a separate problem. The Jetson Nano, which
shares the Tegra210 GPU node, still works (24 of 24 boots).

Fixes: d1b725476104 ("arm64: tegra: p2180: Explicitly enable GPU")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>
Tested-by: Mikko Perttunen <mperttunen@nvidia.com> # GV11B
Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
---
 drivers/gpu/drm/nouveau/include/nvkm/core/tegra.h  |  1 +
 drivers/gpu/drm/nouveau/nvkm/engine/device/tegra.c | 22 ++++++++++++++++------
 2 files changed, 17 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/include/nvkm/core/tegra.h b/drivers/gpu/drm/nouveau/include/nvkm/core/tegra.h
index 6aaa30ef167f..0189043382d0 100644
--- a/drivers/gpu/drm/nouveau/include/nvkm/core/tegra.h
+++ b/drivers/gpu/drm/nouveau/include/nvkm/core/tegra.h
@@ -15,6 +15,7 @@ struct nvkm_device_tegra {
 	struct clk *clk;
 	struct clk *clk_ref;
 	struct clk *clk_pwr;
+	struct clk *clk_fuse;
 
 	struct regulator *vdd;
 
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/device/tegra.c b/drivers/gpu/drm/nouveau/nvkm/engine/device/tegra.c
index 3c8d0878891a..74b292659ee9 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/device/tegra.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/device/tegra.c
@@ -32,6 +32,10 @@ nvkm_device_tegra_power_up(struct nvkm_device_tegra *tdev)
 {
 	int ret;
 
+	ret = clk_prepare_enable(tdev->clk_fuse);
+	if (ret)
+		return ret;
+
 	if (tdev->vdd) {
 		ret = regulator_enable(tdev->vdd);
 		if (ret)
@@ -76,26 +80,26 @@ nvkm_device_tegra_power_up(struct nvkm_device_tegra *tdev)
 	if (tdev->vdd)
 		regulator_disable(tdev->vdd);
 err_power:
+	clk_disable_unprepare(tdev->clk_fuse);
 	return ret;
 }
 
 static int
 nvkm_device_tegra_power_down(struct nvkm_device_tegra *tdev)
 {
-	int ret;
+	int ret = 0;
 
 	clk_disable_unprepare(tdev->clk_pwr);
 	clk_disable_unprepare(tdev->clk_ref);
 	clk_disable_unprepare(tdev->clk);
 	udelay(10);
 
-	if (tdev->vdd) {
+	if (tdev->vdd)
 		ret = regulator_disable(tdev->vdd);
-		if (ret)
-			return ret;
-	}
 
-	return 0;
+	clk_disable_unprepare(tdev->clk_fuse);
+
+	return ret;
 }
 
 static void
@@ -308,6 +312,12 @@ nvkm_device_tegra_new(const struct nvkm_device_tegra_func *func,
 		goto free;
 	}
 
+	tdev->clk_fuse = devm_clk_get_optional(&pdev->dev, "fuse");
+	if (IS_ERR(tdev->clk_fuse)) {
+		ret = PTR_ERR(tdev->clk_fuse);
+		goto free;
+	}
+
 	tdev->pmc = devm_tegra_pmc_get(&pdev->dev);
 	if (IS_ERR(tdev->pmc)) {
 		ret = PTR_ERR(tdev->pmc);

-- 
2.56.1

