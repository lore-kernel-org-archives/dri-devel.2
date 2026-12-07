Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 621E3606A6BB
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:11:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Vrby3C6R
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C5DA810F462;
	Mon,  7 Dec 2026 16:10:57 +0000 (UTC)
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazon11010028.outbound.protection.outlook.com [52.101.84.28])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 13E6210F460
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 16:10:51 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Lui0n8BACWb7PWFYESt8KgJCTdfFOTPij7tbPXQGVBs1oGBS05FMESQymxDZeg7+F333Ib6SgMLyz3YLrFmsQdjCVzToDXo4gQUUYc/EQZvqLywJVAhMhVxP66YwkPD7a19jq3fYfNA6sQ9sRWDAqhyPfo/IrrfJSDX+sm/r0m0eIOTNMSsBTRMqwnVz4lPaIv0Lq8wknNob3jwod/IFqCdciBgDVRhaHoF0lyA00tnT4HXWRchDEgf8rhCB49je2enUaRYrI2fkP6LhNAguAS/4bbgl44VAsx2gLIOBuqG2bCqdVSGh1WbUnPP8FA83uTWprSPUtaV9Cl5Y2QPhYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3jJOL1k/1X2N65JZaWv6FGxhmJBMiKKP6bezIo61rMM=;
 b=qXlrPzWFrRK5GWHcMQPFKQexq3dGSd1cws0l5gLWSzSWlsYpZ5GCIkqk16z0NnOSO62E9ayzRrtNZTfbJtBnyOrJXK5R8gAZocEiyOAmzVZT6+34gsm8yRnXsiXpjrMRupSJNewPmaGGwUBUOh9hCSrDwcUXRE81PZy2aMO8cVZt620PQPoK9Iqdwe1E+667gQN4adVnLj+ni4qMbokofDP6d1T66e6UeDtdNGHPEzsc1larZlj5/bJzwDoLmWgavzn4AtIpkzO9p9oWpaIhIaKTpGa6nJbyQuhlp+Syv3PciGUDxHvkGMWArDrSQYnrds2L3E+XsAPmWpgfcYY27Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3jJOL1k/1X2N65JZaWv6FGxhmJBMiKKP6bezIo61rMM=;
 b=Vrby3C6RX+lKGiRCGs9VLYGSosh/kyMQp93dhOtt4nN/Eem5MRy27KPeNa/Sc02T2dXN/nHkXrvkvCpFvhXg7gfruclW3ZOrORc9vEN3y466TVCmNbeQYcwKLZLh76l3ObUESMha8OhVqdH5bHb2IjHDHtSvHz+diCa2S+FJk/TgcVhzkm0gwqpY3UAHGoUu6734XspO1pZYs+wD8wuJ8F+/RnlS9pKG+N7gnPDY7XePPj468xA088HEFvmgqQZwTZTS5xx3uDbDrkmrXr9P+uYGzMwfVXt9ILl43ctrZJcBAEzYO/kMGpAea71C6NtjhFt4tQ6sfwq3L8TI0H1UCA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AMZPR04MB177920.eurprd04.prod.outlook.com with HTTP via P2P;
 Mon, 7 Dec 2026 16:10:47 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 16:10:47 +0000
Date: Mon, 7 Dec 2026 11:10:38 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Dave Stevenson <dave.stevenson@raspberrypi.com>,
 =?iso-8859-1?Q?Ma=EDra?= Canal <mcanal@igalia.com>,
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
 "open list:DRM DRIVERS FOR TI OMAP" <dri-devel@lists.freedesktop.org>,
 open list <linux-kernel@vger.kernel.org>
Cc: vkoul@kernel.org, imx@lists.linux.dev, Frank Li <Frank.Li@nxp.com>
Subject: Re: [PATCH 1/1] drm: use dmaengine API instead of raw function
 pointers
Message-ID: <axbafntxBDNxOrM6@lizhi-Precision-Tower-5810>
References: <20261002200620.230735-1-Frank.Li@oss.nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261002200620.230735-1-Frank.Li@oss.nxp.com>
X-ClientProxiedBy: PH1PEPF00013305.namprd07.prod.outlook.com
 (2603:10b6:518:1::17) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AMZPR04MB177920:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0454f5c8-a0bb-4dd3-9760-5e4760e63d9b
request-id: e54648e7-e348-4757-e7df-08df547ca792
X-MS-Office365-Filtering-Correlation-Id: e54648e7-e348-4757-e7df-08df547ca792
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|19092799006|366016|23010399003|376014|7416014|11063799006|261009223327099003|261009223027099003|261009220027099003|261009221727099003|261009221227099003|921020|18002099003|22082099003|56012099006|10067099003|261102123227099003|261026140227099003|261026135527099003|261026121527099003|261022075727099003|261022113327099003|261028144727099003|261026130827099003|261022105027099003|261022115727099003|261021123027099003|261021133027099003|261021130227099003|261021121427099003|261021135927099003;
X-Microsoft-Antispam-Message-Info: k68bn4fF46voiHBNnYg1HwUJM6fIRjYDuZHaRM5wNVNa4Ac+AGnfc7vepZJ23GALUEm3FLj9nhwe6IOUo3+8PIOF3VfmsurTto42xud73O3hY/t96MNmbusD8HbdhDDP7yf2/Equ6RkHkyt6Z5RudIf/Wu6FyKrZzvnwBMuYFm/PpzSl/G+5uNk6rmWdcN/RMq2XmvQqnFiQGtCT03iGvFmELKBQQLjSakeIFvMBX761XtMITsKr+XFA2CzNsgTNLNB+pAEvcSZ9uLBACNBmX0PS8zJU9ef0pvzOZlGSa5ci/FuSPAZpXpWD9ak7XL2iS9uvy+F+53KiAZ7gBxve+hCXaAuA055CR8flRlgu9Pdx9We/6WjbQp/XEnXKT7hX8ILTUfA1KYYAZoEx6lFB3Q7PpIpgQHwwb0krpUJinvbAkRupPFWUtSgMwN2q84qEyUh7+m/jE+s/2oHzGtiM3NYMHWMAjRSgtrxcABPQCUMVXLsmVj3L/K3VWm6J1mztbvoV6UaY0s7pdIGBBuoBuI0wuJjqYKpP4P9/J3rwsN8p0mUB2CZl0ywd7Vasw/lr8y/DULi1Qudxtv6B94mcw3sg2X5ttwZgm6xM1R3yixQv3l3xmU4t71XiiLtQvFs8OBaz/YeGR8H5CEgbXd7yKtBXVmB7LxRPLrydhy/NdwpKAdn9rOvboWCgxejNC39Mn34w3sBk4a3VHkBw4Nm66Q==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(19092799006)(366016)(23010399003)(376014)(7416014)(11063799006)(261009223327099003)(261009223027099003)(261009220027099003)(261009221727099003)(261009221227099003)(921020)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261026135527099003)(261026121527099003)(261022075727099003)(261022113327099003)(261028144727099003)(261026130827099003)(261022105027099003)(261022115727099003)(261021123027099003)(261021133027099003)(261021130227099003)(261021121427099003)(261021135927099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?HkeKJOyT9wDiF7a1SB8Xim4IuzaDc64oCdvZ4wjWf28wYxFuMGgx40fO4GS5?=
 =?us-ascii?Q?NTjDBobzMoQBTeK7Ggsta7Aya79C9TbcU/kjIl/i5KJgUkoGylJs8UFqAuy+?=
 =?us-ascii?Q?NB2bC5pgPObrLbhuilSl1sBLEfxKVPi68VGui7pU1Z7JW0U+L2WbscPZPHGr?=
 =?us-ascii?Q?hMISShS4njvwY9oyA6Xml8VrTrxUU4vs+bTnj4xkHTV5Od7Mo9xImeq4iHiO?=
 =?us-ascii?Q?cNO0jXNaN0gQYRMMZ0deavPThC5E0hNKbg9v7Ety4hLDhlWogxfcgJtDPOsD?=
 =?us-ascii?Q?Tl45PYbELeoIFVHgLvhgd+jajS5qSdv88TPFjeNW0S50FDigi0pjbk6u/cGZ?=
 =?us-ascii?Q?fcdeQFQ3RtALGJFE/JhyUNXcJS8+4BWJ9HX8UGMghjLckxVhec3P51w/27Zx?=
 =?us-ascii?Q?CuIDQyllGAS1JkZ/MXMmz38rAqrT+gcuAIFnidgsRby3bfaVG3vuN3IE27wb?=
 =?us-ascii?Q?nniSM0w8DBzZa1xJpjv78nlAZTHkk5CiCwauKVfxPVOSz65iur4B2LIQH291?=
 =?us-ascii?Q?ZO1xea9FvkHsL+Z6TgotSGbNghCr9Avl43JlkMSLp5VlOxnd/WHy//yCcvbK?=
 =?us-ascii?Q?jItkYQFEIz90MxrRlwR6asImxT2j82Mc9+SaLkpLqCc/qkhCWOJxQ2Xpo8SC?=
 =?us-ascii?Q?mm7IU9rEc3tkRIUvtGW8XY8T1gH3VW92wSs71NFCDql7fHOs7zrzCvrRuoyR?=
 =?us-ascii?Q?TDWgpIIjNSusmDX/sbKO6qOfJ/zf1LUNhGg3rLpVGyAnM+zz1NxwWY/eNpE0?=
 =?us-ascii?Q?cHj3eh6FOTO5iADtK45HUCQZbaY/mSQPoMWdvQnoO9r0yumv80mG6qlrFTMB?=
 =?us-ascii?Q?dwlCT20emtP0VXxZd47/5O8K4YfYu5RThL79OZeQeVSudwoFuGAD/2e/45UV?=
 =?us-ascii?Q?1qksXKrLTc3NbJYDok/RGJs3z2yDTh5TK+xCeAb3iTwku99wv4TdPz7iHk/I?=
 =?us-ascii?Q?lSy8USTY7mtWJHnD+mNb2CtlcleBkUXKgKo0uVdxN51c1QmnT7U7cBtuLlQb?=
 =?us-ascii?Q?QjK1327BLv2omdJ8bvmrC2k9VHvGNZ1iv0VLe5ORsEXsCWNsQIMwXCGbVDBq?=
 =?us-ascii?Q?tlG77ASPoEUzGdcf7t7NSj6LKeCBMQcqQzuapOPHBSbguoQAa+duR/wF1KDG?=
 =?us-ascii?Q?GvgBWWk7oda26KjREQ1ffXOlztQJXDpWFXIGyo4QkqEa19zy4a3Mw5oDzJjx?=
 =?us-ascii?Q?lzEd8N7lx00YUEO45DyjJJWUBKBvnQ10CvLhKfbEI2oqerqeHAc042SePqS3?=
 =?us-ascii?Q?kEfRAb3K0cWHAa+K+wDWTkBl7pAU5ibmBmW8w6nCrI15xHcaLe6tyWRnZaBA?=
 =?us-ascii?Q?uY8U5UO3EFpzjwNOXDZCzMsefXbsg+dbod3sxYNKSIPDA13M+7HoHV9FwtWe?=
 =?us-ascii?Q?oQAazk2FpEveprOWy8PXmJIAfSfiVX6+afeqlOv4u6yXB83rs7HOHSsc4s2i?=
 =?us-ascii?Q?2Zi401TIBukK8UBOHIu8MRvACXKMGalg3dOo93kgkS0FQdSK69tSLDkTvp+I?=
 =?us-ascii?Q?9O+8TwC5iqqFx0nchpwNJma63TSDpn6HoWFNRErF0j0cF/wL2fof/kduNJ/N?=
 =?us-ascii?Q?PoAhe3KJtGXoHYOaff5+r42NLd3lkkCyAGSFvFFA0qpJFlLc3xKtVj8H7l49?=
 =?us-ascii?Q?5gk0//gXV8PV5/CUEhHsR9SW8240AAfKmPNFjYz1145v8E5JxBhEha798T9Z?=
 =?us-ascii?Q?jN6C+sVjwqQtjEQ1mxTCAnuIO9X06M5qSOzR147MfJXy5RTH9PS8/Z/dxh1f?=
 =?us-ascii?Q?E41F5T8ngqEGxlDFpsChL5LSAMLPv0YtKDPtAcRj4eSiGjOJv+bq?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e54648e7-e348-4757-e7df-08df547ca792
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:10:47.4896 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JiLylMiQztt48S8k9P5is9DbSaY6kVBMfmKRT93F9MaCwmpqsFXlYUjOPP8JgM8JJ2MWXQpa6GIWZpyeSJcEb05azZbQ5/5C9KBz3GdR9/WcrQwfuU5hPrcrSk2fAMdO
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMZPR04MB177920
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Oct 02, 2026 at 04:06:19PM -0400, Frank.Li@oss.nxp.com wrote:
> From: Frank Li <Frank.Li@nxp.com>
>
> Replace direct calls through dma_async_tx_descriptor and
> dma_device function pointers with the proper dmaengine API
> wrappers in vc4_dsi and omap_dmm_tiler.
>
> Assisted-by: LLM
> Signed-off-by: Frank Li <Frank.Li@nxp.com>
> ---

Anyone take care this patch, which impact the whole dmaengine cleanup
work.

Frank

>  drivers/gpu/drm/omapdrm/omap_dmm_tiler.c | 2 +-
>  drivers/gpu/drm/vc4/vc4_dsi.c            | 8 +++-----
>  2 files changed, 4 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/gpu/drm/omapdrm/omap_dmm_tiler.c b/drivers/gpu/drm/omapdrm/omap_dmm_tiler.c
> index a2c702b831a7c..c5dd350f937f4 100644
> --- a/drivers/gpu/drm/omapdrm/omap_dmm_tiler.c
> +++ b/drivers/gpu/drm/omapdrm/omap_dmm_tiler.c
> @@ -87,7 +87,7 @@ static int dmm_dma_copy(struct dmm *dmm, dma_addr_t src, dma_addr_t dst)
>  		return -EIO;
>  	}
>
> -	cookie = tx->tx_submit(tx);
> +	cookie = dmaengine_submit(tx);
>  	if (dma_submit_error(cookie)) {
>  		dev_err(dmm->dev, "Failed to do DMA tx_submit\n");
>  		return -EIO;
> diff --git a/drivers/gpu/drm/vc4/vc4_dsi.c b/drivers/gpu/drm/vc4/vc4_dsi.c
> index 0148f2befed14..b1626c2d3a582 100644
> --- a/drivers/gpu/drm/vc4/vc4_dsi.c
> +++ b/drivers/gpu/drm/vc4/vc4_dsi.c
> @@ -628,16 +628,14 @@ dsi_dma_workaround_write(struct vc4_dsi *dsi, u32 offset, u32 val)
>
>  	*dsi->reg_dma_mem = val;
>
> -	tx = chan->device->device_prep_dma_memcpy(chan,
> -						  dsi->reg_paddr + offset,
> -						  dsi->reg_dma_paddr,
> -						  4, 0);
> +	tx = dmaengine_prep_dma_memcpy(chan, dsi->reg_paddr + offset,
> +				       dsi->reg_dma_paddr, 4, 0);
>  	if (!tx) {
>  		drm_err(drm, "Failed to set up DMA register write\n");
>  		return;
>  	}
>
> -	cookie = tx->tx_submit(tx);
> +	cookie = dmaengine_submit(tx);
>  	ret = dma_submit_error(cookie);
>  	if (ret) {
>  		drm_err(drm, "Failed to submit DMA: %d\n", ret);
> --
> 2.43.0
>
