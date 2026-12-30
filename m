Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FDEA606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:34:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=OfunhvwD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7DC1F10E071;
	Wed, 30 Dec 2026 05:34:16 +0000 (UTC)
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazon11012001.outbound.protection.outlook.com [52.101.66.1])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B0FA510E040
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 05:34:09 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dGfxA90LXzF7ogxQ6uemsg2Z93jJtGxptnc+V5ID4pVne43ZmdGraPgiibANlOioT6GsCIFzvhnFZWC0Q670seXlQUmnOs3q3SxW5fJ68xgJc6j9lZKPbIJ/uilagO8nbn6rs1bnif2pTqjsscOO2n5cZRvg83H5Os+S+xwzBUlje84hxSqU2pA80H2ld5M+WL0wgxf+pr5oA8MHLM2LJy9W4X4iM/QWgFAWsZMqD7s+Dn2biN7HH5MauNQ9q/WFia0Bwdr3v100yLT1sfJRS075wu6If3OGeCr0CqJK+8Kegm+3YwhZU9kPaV5KSQ6SLoab88YWZX1jwEOlmZbpNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MNQbE7CkzfD4RoUcIccTpRB+sZU8cE1oYNFASBtyRXU=;
 b=SMfwdUPISvMC3wi+1FMvnBYo8Ch+2iZftWNv0n4LHnDdi8B7DEhTdo0Xe7yZ++BrgvT48rB2Gqlpx/LPAhEyHOeDsdTEFdrPJ/2LFED7c/JVfY1pNWqwrJxXByiE0IDCpJc5v5pVw6Ec3KOq72GaV1+sfyj2LapT4aiQ78N1K0lykVB+/fcUGUVNG2MUYMv+muaNuvy+XBskFUXCLhwBNxYDX6uFBETK+TPxCO0ocPlX9vYkeZ/C6BrqDZrOHUELtx/b/+2Zc1Xja7v+EI/Hgt5T062IHSu5pmGhRVdsMtEAwkDCdRI/f+njWaNP1QcHxQobHsKFu8Zp5qw5da+kRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MNQbE7CkzfD4RoUcIccTpRB+sZU8cE1oYNFASBtyRXU=;
 b=OfunhvwDkXUbEUGTs8xa02gjNUDNiOGIPNOzixd0Jnvcnf3f3dUqfPxlRmVNXKY6bO2lSdsPa2h1G1TZfNrfbdqXSDb2t0Xoe1/D3OEaVmR98P3VRP0AR4kSGvYLJ87qRpA7IZv7aTx/Kw5k/1iF6vkRcg431mpVsPkd5750VsiPfk90iKdjuQogSfk9W9mcvohqyxdrCJvr0e7VfzhioTNHrhPvzdvbJX02YzcSncBOp0CtHTBPoyNsClNB64r1X+LvRow/FzGqf31xo7xIgR8XO8lj6/gUuMMr9HVSeYkntcCpqLflb4GyXDTtBremlb+RQtVyVYsLCbC/6vDFFw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from MI9PR04MB350878.eurprd04.prod.outlook.com (2603:10a6:290:c0::7)
 by AS8PR04MB9080.eurprd04.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 05:34:06 +0000
Received: from MI9PR04MB350878.eurprd04.prod.outlook.com
 ([fe80::8537:1cdd:6c49:6151]) by MI9PR04MB350878.eurprd04.prod.outlook.com
 ([fe80::8537:1cdd:6c49:6151%4]) with mapi id 15.21.0779.004; Wed, 30 Dec 2026
 05:34:06 +0000
From: Liu Ying <victor.liu@nxp.com>
To: Philipp Zabel <p.zabel@pengutronix.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Shawn Guo <shawnguo@kernel.org>,
 Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, Dmitry Baryshkov <lumag@kernel.org>,
 Liu Ying <victor.liu@nxp.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, Marek Vasut <marek.vasut@mailbox.org>,
 Alexander Stein <alexander.stein@ew.tq-group.com>,
 Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>, Frank Li <Frank.Li@nxp.com>
Subject: Re: (subset) [PATCH v9 00/16] drm/imx: dc: Use prefetch engine
Date: Wed, 30 Dec 2026 13:35:49 +0800
Message-ID: <179860875084.2412315.5249078401628768474.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261103-imx8-dc-prefetch-v9-0-3b985e7636e2@nxp.com>
References: <20261103-imx8-dc-prefetch-v9-0-3b985e7636e2@nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SG2PR01CA0195.apcprd01.prod.exchangelabs.com
 (2603:1096:4:189::17) To MI9PR04MB350878.eurprd04.prod.outlook.com
 (2603:10a6:290:c0::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI9PR04MB350878:EE_|AS8PR04MB9080:EE_
X-MS-PublicTrafficType: Email
client-request-id: 53f25259-ea98-47f4-b01d-ddfb76bda7f7
request-id: 630664f1-d00a-4f69-f668-08df66368528
X-MS-Office365-Filtering-Correlation-Id: 630664f1-d00a-4f69-f668-08df66368528
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|19092799006|7416014|376014|261223233116899003|22082099003|18002099003|921020|10067099003|261021121427099003|261022105027099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003|11063799006|5023799004|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: buxsIOQ/RinsCcwX/Dt9DEpj9b7HkGRwoobB7VdpG3a7QGbTY6sCHzsHFNsNilCqdpLq+PEBheJTMzDF9plo7Nuz93ZlJ4lECgQT4lrqDJ2C3dYQJsOnfnS27e8l95TyXVxAhEmgySv4iI2n3++Dze6lpmwF4PaH3JQZoDO1C4wyYPQVzI8kr03fQshNmX0ZHc4bDbTlWvm9W5MxD1WBuL+fVVMj7Ju3+tYQzckINxzmk2TjM2FG+3X8Yx3WbDKUrSvhC3ITL6nRJSvEmBv2RkLoqgQSDUPMx8hXfnTjxlPcaQuwYQz8B3sfAeHakOfrMlwB5GMM7EbjulnWR1Tx+HeiTTTinaLIwt8EWivxodDqMEJarP1nyRh0awb/LSVOIhBiLRlavnLCKE48wdXfLxyybxdzaNfBWqfyMy7IrBhZTsafjYkLrQsuW13fEHDe/24bAQQorb535VYEIP0Sv40RDPKz8KT8+OucAxG2oaKR88nMnmRLdlISEM0x1r3Tq3K8y43EWXoEwRpSV6Z5zPW+PrFK2bTauM0rQF+XWmjSeZQPp89ulV2XN7ffYVtec1hHWtC3bhkn41pTJWiJ099UP6+4KR6VBc6b4VyPkMetSbX4JfIpsiHSxhHmQ5tsOJ/cJj8IQBpi059d8FM4mRZour6UAEwoy+yam2PuQc3R5qQ38onw3AUM52k6FKP5xIU/7gH4NXNjNqGmYyWqCg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(19092799006)(7416014)(376014)(261223233116899003)(22082099003)(18002099003)(921020)(10067099003)(261021121427099003)(261022105027099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003)(11063799006)(5023799004)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dGgveTRxTVI5TzFqcDdaY29DT043RzNtRTdLamFSSmMxZDljVER3VFlPNEtQ?=
 =?utf-8?B?SVFTUTI4VWZQRTFvQVlXaCs4ZUUwd2V5K1l6ZVZrcGJzVE92elIyVDNtUnVs?=
 =?utf-8?B?NmZDQzVxd2hmL0lyazVaWjZIUEZvbzd3eVo2a2VZRzk2dEFxYThQejRTbSth?=
 =?utf-8?B?T21selZ0ZVZrTUozQjB2d2lCR0ZoeWUyVU9sVTZQL1cyNzBYRzRONEFUZExS?=
 =?utf-8?B?MDdjMXdLMHdmSGRTeEZnOW4xWEM2YThmV0h4bWh6VURCTGg4bm1LeDh0ZWpa?=
 =?utf-8?B?TFpjQTRLWmljbUVjcHU4aHpIUjBiaUVTRERZZDg1WDgxcHVuQXB4dy9TWHlj?=
 =?utf-8?B?U2FSSysvd2dJTFRKOEhrbFB5Mk5YeFZFbjZTeHg1YnJxTDBZQ2tyTVEwMFZq?=
 =?utf-8?B?TW40VUdDSFpCcUQ5bk1WeDYrS1RRbU1hTDhaTE9YYWFDNXh6R2pITGVxSndx?=
 =?utf-8?B?WFlvRFBRSXFSYXhoNFhiSnNOdU4vczhnVXllNTg4c3VMMnpEeURteS9YTm1h?=
 =?utf-8?B?M2lBZXZ3UnF0aEhhMkNVcmpIVjI4ZTFjWUtkTmtkTVlwOGtqZkFvZFNqRVY4?=
 =?utf-8?B?ZnVxMTVqK1Fzd2RONmg1czR5M2pqZHhrczBGbFFiZ3lCeHJrdzhZanluYTJM?=
 =?utf-8?B?Y2JMaFV6RXhWWEE4aHlzNU5PTFZYa3JNYWxpN2NEUmZFOFh6T2xTWTVLQ1NB?=
 =?utf-8?B?WmoyRTNLUFJNUHgvSnRWRkRHWS9Lam03OFJ0U1VneTYrdjRjbU1UaUtFUTJY?=
 =?utf-8?B?dU84VlpESmg3WmQxRmF3R2N2ODNKckw5MkN1TTV5UG45M2twMzZxSUVEZVFU?=
 =?utf-8?B?YlJKbkpwNWVwYSt2WXRTYTNhdFZpeEh0UVJPcC9ySTF6QktSeDdOK01TNXNS?=
 =?utf-8?B?bmozMDJ0Zm11Mkp0WUVScm9WY0ZESEUwZ1NUbXJvSFd2TzJMOS9oOUxTeXk5?=
 =?utf-8?B?UWlpYTlIQ0xRRmpuaEtwM2t6M3NkaUxNMERKdzNHSlNwQjczZ3I4RUNHVXIv?=
 =?utf-8?B?VWhrVUdkMm43aDAxZVB3Q3B6cUFFNGhTY0RCS2hhQWRRb0JvQ3VJV01hTVhs?=
 =?utf-8?B?KzJEZFRFYWJsb3pncm12VkY5TXZHaFM4ZmFvSGt2Q29jREk0c0NHd0huOXpK?=
 =?utf-8?B?M3VYSWFqcmgyQlJZamlWN1EzTzdKeG1iR2xiM3NzbS9aRFJQRWtSNjg0SjVB?=
 =?utf-8?B?eUR3VjQvMDRGcXhtcmVuZ05ENitHK0lvWXhzeUNnM0hxRVJLWmI3YjE0YkI5?=
 =?utf-8?B?QXhNUDN3dlJ1WFJ0WjdVQ0ZqVlc2WXFNUGVwY0c3M0U2Nis1cG5CWXJTNHc0?=
 =?utf-8?B?NzRXaVVCZDlsMTBZSmdnZDZFckZMTE5iNC8xSTBKcTBUT3FiR1BjWGtYZ1pi?=
 =?utf-8?B?cStuMUEwWnNZbVp2NzdGZWluQWxWSkI4NlY4Um1GdVlwbEorSHBqUmlZSHMy?=
 =?utf-8?B?WGdGZDdiZFRvUXJvRUdJcnNSVXVpNjVCNzdMSXhCTURlSDhrWHhWbVI1d1RQ?=
 =?utf-8?B?TmdCRDFjNkQ3bUpXYXQwR3h6akxoNzdjd1RDemw3N2VZakJiSEpLSHBTRGlB?=
 =?utf-8?B?R05icGNMTkU3eVczQTNvNEJrNjQ2OCtWNnBiRXMvMUxuYnFKTTRWZXBYeXdr?=
 =?utf-8?B?aTJXNHJSTWYzamhLdkdqdEJYbHFMTjJORlM4dTB6ZGNkc2R2RXRNNlhvWWJL?=
 =?utf-8?B?aVk1cGc0NGJ0NnZMeHpKeG41VEVKSHRqOG9XTG1zd202QmhtMjE4L1R4aWtO?=
 =?utf-8?B?bCtrdXljYmkycXBWeUErZ0ZHRkVvZXdSSU1VNmxxaTYyeWlXVk9kREdXQWFr?=
 =?utf-8?B?WHJjRjQ0di8wNm9yRkdRSXFLT3NnQjN1UTBPSFUzc20vSU54NHkvZUx6dDVI?=
 =?utf-8?B?WUs2QjN2M09tUEZOdzZ3bTlIbVc1V3p4OWM2UnlmeEJITnJobTdicmpTdVoz?=
 =?utf-8?B?LzAwZmt2V29GbXhsRFJPa3RJTWJxUG91cmJpVHN0bzhJQ1ZDcGNSV1pBbGFY?=
 =?utf-8?B?VHpQcjhkOTlzeUtDOTVyWmpsY1g0OFlLQW95dHM5elVXMVYzRzdKNkJzWE55?=
 =?utf-8?B?Qm9UMmZDSWU3YUZFT3hwdTdVYk9xODl3ankrYlBqL1N5MTRKWEsyNklhM3hM?=
 =?utf-8?B?QTZnUnVFQU9hN1V2eHFQTTZ4Mk85c1pOTk15SGhPcnNJYll1MnhrTGtlY1Qz?=
 =?utf-8?B?Mk8wYUJTdDBic1A3RjkxNGxGNkxuS0htbFNhbThrTUt0Z0FDb0RGa2ViOVk4?=
 =?utf-8?B?cmNXVFF2bHBjb1hmL1UrTWxLV01meWxiQVBsazlLV2htNWdoRTNGbkhFY1U5?=
 =?utf-8?B?cVJTWXRVWGlUY2NaZUFoTExpcU1aZEhjSUZvU3pMd2FDTkxPbTRvZz09?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 630664f1-d00a-4f69-f668-08df66368528
X-MS-Exchange-CrossTenant-AuthSource: MI9PR04MB350878.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 05:34:05.9064 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JwN/F8xlLtN8mHtNZLxtiupqI5FXtNMc3IULj3Uqx145zzo+weW8tO8ItRda0XXNyQxlIAZCIN5Pw+LvsdQAzQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB9080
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 03 Nov 2026 14:21:56 +0800, Liu Ying wrote:
> This patch series aims to use prefetch engine in imx8-dc KMS driver.
> 
> One prefetch engine consists of one DPR Channel(DPRC) and one or two
> Display Prefetch Resolve Gaskets(PRGs).  It prefetches data from
> DDR, resolves data in tile formats if needed and outputs the result
> data to FetchUnit(s).  When one PRG is used, a prefetch engine supports
> processing pixel formats with one planar, e.g., RGB formats.  When two
> are used, pixel formats with two planars are supported, e.g., NV12.
> 
> [...]

Applied to misc/kernel.git (drm-misc-fixes), thanks!

[03/16] drm/imx: dc-plane: Disable plane when it is invisible
        commit: dcdf2b4908be4273457fc5f9ea67e69c239dfabd

-- 
Regards,
Liu Ying

