Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53462606A687
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=mXml0tf1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A85B510E288;
	Tue, 22 Dec 2026 08:16:23 +0000 (UTC)
Received: from OS0P286CU011.outbound.protection.outlook.com
 (mail-japanwestazon11010010.outbound.protection.outlook.com [52.101.228.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 420AA10E288
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 08:16:17 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XX1pm2Q+feHQeM5v1ap2eJ6oUzJ7M03RWRrckawrhKux03wPskT3OjCJEvdIaGCnAC3hLnWAqoFSb3tgzaMn2hEQ2qwqpkg2cMUJgHwkgW0etl0lXQXtAxCtm1U5uTal2eNTCGEsiUUBdURf2N2GKrje3af7WQm/HyprFmUp4OyZw4ZcYHJ9jypX7hPFPDae8pllu5yCAWhk3Tu00utVUhl037oYlSGH2bWcBadnKFTMQbN8HtXx/vUsUWEQ2uDzAkRXHIMjti8rQ7+HD/u8AVwJ7JXtJMV8M+xpWXfs6IVahVLvNOPXcvTNJ4Eie+fDMkIOliCsVa1fa6ByjSS/zA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=brK6+HaxIkBUpiml7Hto6hcONtRT4SU0KSOODAW6YkM=;
 b=pzcjTF5f5NeyHHoTMjsLLcTPnxvggWu0aJhSsElNoyvWj15Sjm9AwxdKKbGEJ9NTih+bhiYqc0RipgoBgDJ3f5OaEoKJcrYorhliV6Ah6MIdl0QxcpsQZYKBfWC9dUYP+B+xymnmbvZgZvwLeJfkVqcNIQ8fjA1t1Qpc9JKapNZmj8+XXIJhL9yNUZn7fvLQgrcRyaXFJnfKLCx3720fCRK+RISqENFYg0qwvc7n3Iu458PM8Pdwdh92wdx0VMnPGk4JzfFsBWRvbY0RfVBdwhaOf3noYi+IqSctjXgL07CCZpYt08/CqOM/EyvwyuET1Y3hP4UtHjmMPJX5ToOwGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=brK6+HaxIkBUpiml7Hto6hcONtRT4SU0KSOODAW6YkM=;
 b=mXml0tf15SPXgOiFWSH7YmezWQVWHAgUOTnVsl2wtU6xLaLo1MBT2p61sCXevIW3VpcPWtWPk4MVKOhKA5GMFi7ljlExPj5VgcNsLXp9piB9Qif92Cf7bAu6FBl8wXsKerT/s8F4tRwCDhGWX/b1gIFaaku3r1bekSaDLsQ0CEQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TY5PR01MB898389.jpnprd01.prod.outlook.com
 (2603:1096:403:532::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 08:16:13 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 08:16:08 +0000
Date: Tue, 22 Dec 2026 09:15:49 +0100
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: Biju Das <biju.das.au@gmail.com>
Cc: Biju Das <biju.das.jz@bp.renesas.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-renesas-soc@vger.kernel.org,
 linux-kernel@vger.kernel.org, Geert Uytterhoeven <geert+renesas@glider.be>,
 Prabhakar Mahadev Lad <prabhakar.mahadev-lad.rj@bp.renesas.com>,
 stable@vger.kernel.org
Subject: Re: [PATCH] drm: renesas: rz-du: rzg3l_lvds: Fix next_bridge
 refcount imbalance
Message-ID: <ayoxtXtYrKAbca9B@tom-desktop>
References: <20261221180042.1026724-1-biju.das.au@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221180042.1026724-1-biju.das.au@gmail.com>
X-ClientProxiedBy: LO4P265CA0186.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:311::13) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|TY5PR01MB898389:EE_
X-MS-Office365-Filtering-Correlation-Id: 5c1ba6c5-b51e-4d7d-d8d2-08df6003d4c2
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|52116014|7416014|376014|56012099006|11063799006|38350700014|18002099003|22082099003|261021121427099003|261009223027099003|261102123227099003|261028144727099003|261022105027099003|261021123027099003|261026140227099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: c6hav7TIEQPgpNMAcsvck+lR4TPs8ysq0sWojvCSuho1z4qwGJckyRSEHi7VDsY+gt7GWbuaoq1NrBLkbZTLROB/ycbyxjXBVna2oiW9/rMMRYWbWwPJk8rCLzIR9f5AQyBsOE66XzFvEPUkEeYnS7LNaXtDCaGPiAvIEUw6+cHJQna4sLQR/GQvC0SXK5LggiWtYCnqG7N6IJhdBc33QKYZKT6Bhnbv5wWb/DB0pFO+meXufi9ZpR7PuhqV+Vp2gUWcV9osuLHXQfxAF8uyBFcBZdEP4mgWHH1Qhef6VuTiAh0muH3UOZtFt9SjFeeqUw6H9/0vlKudjM3Rw5gSxLRtxcjLbKSXSi3qEY+Kwi5zVWzlWoAkgVvnMNVy3uGLp/5YLfPxBZ26OSP4kuoY6E7H+EYx5FogpsmND9nQCveb7FBsOjJnCuVoQtUDiEc+5ihvvbeF/61uHrUdbfEopLQGUS6/4spzLnqJ0saagqaw0j+uWZZJVSgPvd81zd92L4kLKMfsNAVlaoAjjx7ovvhLRCgrW8DqnWaGPUIZCPbMapQGVh+mwlEKsvAFIxQCRDYV5aKJJ/yH6DdNlPcs3n0eqnepBzycmj9UuGeP0uOX+Z19FP1UtuQAx5i1FeSSp9l+LXbkFfNLTbKQng4l4JlSUsfB4mmeOHDrsMJRzLRDisDKBaYKb25N0k8J0/u05k1Ej6orSiEyoMreSWMIs8yqT6wXKE4L6rMr88aYsaI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(52116014)(7416014)(376014)(56012099006)(11063799006)(38350700014)(18002099003)(22082099003)(261021121427099003)(261009223027099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261026140227099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Dh7SVWE62OnJIidjYqsHBtW1NA3ngtdaGWUB+LUIncyPQ9kqGPezH309jpO2?=
 =?us-ascii?Q?U1dUx81kjPa2NgPj601i1KCTP6Xz0EdRq+jjM4WWQbvSyRN/FlRErNPfp5Yu?=
 =?us-ascii?Q?owSs9ZKzb2WmanHYyYukQJ47LLv/lO6sSrxmcUW2alsTDfYH31BJV4kvClFg?=
 =?us-ascii?Q?NDnuQ+KD3+yxht7PUOlrYJsG4kPCTuNukI9BQ65ngn4WVP/RjN+R6WVN94Zx?=
 =?us-ascii?Q?mdwiLP/Sxhn765VzToWA6zcBfc5hQq6q7hitqp12NQ1iOGqPN8XzpajilH9Q?=
 =?us-ascii?Q?ksQzwZ9gtD5lg1um/JJeePkRo1phUiuwEfN61jYojHTbXdfP7TRFdKg6TvaC?=
 =?us-ascii?Q?KbQ0+Thq4Cr75JvwFRVnlTcJajK6cRWGJYZVcv8qrapnCCMmh9cWAPudVOho?=
 =?us-ascii?Q?SbiEP7JPJ0WbAuye7Tcu137WuauI6bhM5G0PB/cVMic6N7kwwVt4mhluem7G?=
 =?us-ascii?Q?gdOXtslkWM0w/Bfksa8BWc6D8TmQwfOjWP8876k40tfn3MLiQravsazAoA64?=
 =?us-ascii?Q?/WzNXIK1zw7snN++rvXHdfmkIv5DtUKULQ0eNQ24xULf2wyMPT+fCYmMXWzs?=
 =?us-ascii?Q?ZeMndVeDLeJcKyULSzhhUhfSd1XzJuIjfL1iPCi0nxC33k4VkeGBhmDk/SB6?=
 =?us-ascii?Q?NcvAu9LidxK3JUV5/4LgLZBtc6bT2O2wIQEJGCFsVr/gOk03A2lHotKQQKvV?=
 =?us-ascii?Q?rKKW5Q77tV2JwQmnQ10+EMZfJAS+5TJV4JbmLLoaN5h1UKblxy8MF4OzgQO6?=
 =?us-ascii?Q?wklxvazDr9XiEaDK3MimEZ7T4DODyydbI/oaaOtO3gEqY4dhBjLa+khDawT1?=
 =?us-ascii?Q?Y84PBEp28jeg8NuNuyaJSieSEJXcFa+w4mgQjslpC05YrkAIN8VBOjgMq4VS?=
 =?us-ascii?Q?7xe5XHxpldlI7YRJasQB5fBoSpe+fguQCWaN4961cMDf5NBmTq3e8GTxGDQk?=
 =?us-ascii?Q?VC8DtEvERvXyeFnRv9hd2eU3ZVmQarugzbAZMFnhNa6QQn09nRcQqTGCHFuV?=
 =?us-ascii?Q?a7yKcyu/pLUEiT60QIlEBZIvIxt1dPoL6lIVhydHutati4KGhHkjZ6ATXi/I?=
 =?us-ascii?Q?5hsVBKcL4AGKQwbBz/MHR0KKJVS/zSqwiGCWo/UYm9trQmVWUZ/pu8J3gmlm?=
 =?us-ascii?Q?SHv08YmYnGfbEjhz8Pu93KGpaO/7zH37OCjJV8UA4xPSkLG+6RKIkxpQBZtC?=
 =?us-ascii?Q?oNHfP7rH7ZTPpA5bedjtAmeQ+z1Nn0dfcdq0Q734dnFrofrcwg/zn5yBtR2x?=
 =?us-ascii?Q?PDMtDmWEtsCXQWpu7zvDDt1u+Xu1THbaRVjBStmvjfIczrqidRCZalskhV9I?=
 =?us-ascii?Q?YPHAvUcR2kut3c5CEZD2p/vCCHgWq01AyU/iPCgBQI+pL5g9VVtBibfWWHvD?=
 =?us-ascii?Q?L6rGJIqidI8LGmO5h7ymWfht1BmNQu1Mm1CQ3cPe62bJWLoLcotftzq/u8vt?=
 =?us-ascii?Q?1DEViCThR8ZtzHfUXDRKX5f5kNVBQXmv3BKf7DIzWgQ3ISwzMVjFOfmoD71i?=
 =?us-ascii?Q?IagQJBvzax4YFa34qVPnmMSbplsJTs/o7TihDbv8fXUtZw+wqXell8ClHS48?=
 =?us-ascii?Q?e6DDNm7lYzVdUHLLzk6UEGdYArvRgF3Ku0Rvw5fC/Gnuwm/GKw+NVGF2UtIj?=
 =?us-ascii?Q?h2kf6w2AC6krblS/hPuXSb/FFJPU7cFZBCDyQBMv5VET4TqGoWCtGh4jVZXC?=
 =?us-ascii?Q?Q77t3JQtBKZWuF0beH3mFcXakV+4ryIXy9jeYi/n2p12Q2e18diKNlB8KJ1e?=
 =?us-ascii?Q?lG+qscHZUA67aQfr4E8v4VCfAcpmw+aGSvSQeanoI+XCnGTUsY9+?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c1ba6c5-b51e-4d7d-d8d2-08df6003d4c2
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 08:16:08.4224 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nNTH+AKcZbAs/K0S77H4U/+z+z+5DhFKSEcEF9vo1i27G/Tp5BnF+xCLOayawtoWvF1FUBDa69fL1zKnAtI8wGH4viOGIJLyIbg7IoFFTAqMDXPmp6+rd2IMPH3eq/oU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY5PR01MB898389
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Biju,
Thanks for your patch.

On Mon, Dec 21, 2026 at 06:00:40PM +0000, Biju Das wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
> 
> The bridge core drops the reference held on bridge->next_bridge when
> the bridge is freed. devm_drm_of_get_bridge() only provides a reference
> owned by devres, so storing its result directly in next_bridge leads to
> a reference imbalance and a possible use-after-free on unbind. Also,
> devm_drm_of_get_bridge() is deprecated.
> 
> Switch to of_drm_get_bridge_by_endpoint(), which returns a bridge with
> a reference held, to be released by the bridge core on free. Drop the
> now unused <drm/drm_of.h> include.
> 
> Fixes: 7c4bda20eb0f ("drm: renesas: rz-du: Add support for RZ/G3L LVDS encoder")
> Cc: stable@vger.kernel.org
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>

Tested-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Reviewed-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

Kind regards,
Tommaso

> ---
>  drivers/gpu/drm/renesas/rz-du/rzg3l_lvds.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/renesas/rz-du/rzg3l_lvds.c b/drivers/gpu/drm/renesas/rz-du/rzg3l_lvds.c
> index 99ad6445d359..9cfc753be62a 100644
> --- a/drivers/gpu/drm/renesas/rz-du/rzg3l_lvds.c
> +++ b/drivers/gpu/drm/renesas/rz-du/rzg3l_lvds.c
> @@ -20,7 +20,6 @@
>  #include <drm/drm_atomic.h>
>  #include <drm/drm_atomic_helper.h>
>  #include <drm/drm_bridge.h>
> -#include <drm/drm_of.h>
>  #include <drm/drm_probe_helper.h>
>  
>  #include "rzg3l_lvds_regs.h"
> @@ -223,7 +222,7 @@ static int rzg3l_lvds_probe(struct platform_device *pdev)
>  	if (ret)
>  		return dev_err_probe(dev, ret, "Failed to enable Runtime PM\n");
>  
> -	lvds->bridge.next_bridge = devm_drm_of_get_bridge(dev, dev->of_node, 1, 0);
> +	lvds->bridge.next_bridge = of_drm_get_bridge_by_endpoint(dev->of_node, 1, 0);
>  	if (IS_ERR(lvds->bridge.next_bridge))
>  		return dev_err_probe(dev, PTR_ERR(lvds->bridge.next_bridge),
>  				     "Failed to get next bridge\n");
> -- 
> 2.43.0
> 
> 
