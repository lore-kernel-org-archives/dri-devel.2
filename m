Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EAED606A33B
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:28:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=fH0ymtb0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EEA6410FA54;
	Mon, 14 Dec 2026 20:28:22 +0000 (UTC)
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazon11010046.outbound.protection.outlook.com [52.101.84.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9462210FA54
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 20:28:16 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p7WW10FK/lMRPwWSua+FTICdyds61UZmhA2QArP6TX/BWEmOJF7o6AmrffcdT0VSYW7f1Md8AIAYL3oBg9ty93FoBfbcJCiGIUFOLGvEXtkkGZROBC5452GewovgcQcD9iqX0cEwvSAjzSWb3v4m6s2djss51nn6h/10UYR0Ynv6q1YzhGXbWaQm9RWsytuPrSJ4tAfJ5ELGXk45cmlWJJ35dcjB1n0wKzWbSH9s8QzZnCqjIwPbj6JiO72rizKPbW+YWaYyxgy6p9+T4McD7rHT3Le6DEvN1wqwpn6Ra9Ri/TFU30QLmrx3W6hhWjRlVevgiaTl7t9CrW2q16CjRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O1YMumv/2uKIhOFvSQwvYpyKc+awNGPVHo+g2NebyOc=;
 b=R0nGL2pxwo+OzfY1gWD96ZyyVlGjhJ518N4Qxaf3NLVF+JMbod9UF8GH9jMhS2Mwjj/UW2ZkJ+kpEye+G4or3g6pwON0MS1qYU6fmPnNjtrtTeihdaXnz2aELJfOxKeBKfEf+3VO2XR4PNU+pXV3H0IV9gcJGDckKvCDES8cgXoFaXD6gnXxpc2cJdIiPh8vznF+c9zRKXCTI6qF/3CMES51Kgl1ajCcABf9I9rJO/qswXmqCxeGGVezOOGufc0GX1pwbvq+9wAkPTFy3z/EROzo26M0hcrqOW4k9yVEDBm8VDXXqgI+SiD0iyOFmZwejgtiDX96D/MIXHvFWFhhaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O1YMumv/2uKIhOFvSQwvYpyKc+awNGPVHo+g2NebyOc=;
 b=fH0ymtb05eJwEE43Wjy0tUvEtIEI60d1A0PZfrbH01wCmhnXmPKM0svoDwQ6mRBygqEEf9mWRJIijQb5jshDzJIfuEjWoSY53EDbk4PK5rXKnNVqIWYZZPsZooY2HK54FeagF+TRc9mNENYJuQQvn3Ot690x4WGmDuk6Rz4CqPVThn5OkDaX1vrPwD+H2xoGZ5qXUk8QF3Fh14RJTZcVe0E8CyJZ5CwkGHe++O7DdGlu0GnQpvOOVqQRqWF3XL6vR7wocc6kDLukxIo/tZVGirr7omGl38oAGSDsSJ1XTyZ0jtlavTi49VOB9FeohZ6bjxND6RuXjQKgFqv0cUQN0g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DB9PR04MB8123.eurprd04.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 20:28:13 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 20:28:13 +0000
Date: Mon, 14 Dec 2026 15:28:04 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: =?iso-8859-1?Q?Ma=EDra?= Canal <mcanal@igalia.com>
Cc: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Dave Stevenson <dave.stevenson@raspberrypi.com>,
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
 "open list:DRM DRIVERS FOR TI OMAP" <dri-devel@lists.freedesktop.org>,
 open list <linux-kernel@vger.kernel.org>, vkoul@kernel.org,
 imx@lists.linux.dev, Frank Li <Frank.Li@nxp.com>
Subject: Re: [PATCH 1/1] drm: use dmaengine API instead of raw function
 pointers
Message-ID: <ayBRVGLEKmTInP2p@lizhi-Precision-Tower-5810>
References: <20261002200620.230735-1-Frank.Li@oss.nxp.com>
 <axbafntxBDNxOrM6@lizhi-Precision-Tower-5810>
 <794fb425-48de-477b-9914-e1b6f8761f33@igalia.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <794fb425-48de-477b-9914-e1b6f8761f33@igalia.com>
X-ClientProxiedBy: PH7P220CA0133.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:327::20) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DB9PR04MB8123:EE_
X-MS-PublicTrafficType: Email
client-request-id: 07aa84eb-bd26-4906-86cf-2e905f4759d3
request-id: 6380f15c-de0e-40b4-6608-08df5a20c6b6
X-MS-Office365-Filtering-Correlation-Id: 6380f15c-de0e-40b4-6608-08df5a20c6b6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|19092799006|23010399003|7416014|376014|366016|1800799024|56012099006|4143699003|11063799006|261009221727099003|261009221227099003|261009220027099003|261009223327099003|261009223027099003|261026135527099003|18002099003|22082099003|261026121527099003|261026140227099003|261026130827099003|261102123227099003|261028144727099003|261022115727099003|261021135927099003|261021133027099003|261021121427099003|261022105027099003|261021130227099003|261022113327099003|261021123027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: F1kN3BTitPDW1hXef0sPAN3bemDTqAQ3UnPHhmgIMxj4ONHOEmdidWWdtAb4XZ3hjuKFLOrPRCh5HUNKzjf03zIN/bNPTrUA0KHQgYD2ukvDPFhshsHOe/4wTEOf6FbY7Xpt1RA2ObxGyGvFcdnVmPh6eowK0TMxIUdLUXRLRmOWQQnv9A17o4Y3LYrmRk/xJplk0I4KcCj6+qQYlezjvMwo7D4WLtjdxeqxUE9YxYJbsc3/ImSuWfgp/+pHK9rCyiM1vQtDjpSIwCrwZksByf32FvO+N94SJBB3r5PP6L519fdJaK25YiJ0kMeI+/okzB8r7rZFmjHMowa2ZglOxJCYS+gHdkzk/k2jNYAtMm4PLNGM8tcEYQmNxNmLPEXqucMn+mV4vgh+CrAwDL91KKDm77nTuM5IkixXr6/nLc7PCfrPiRQ1lL7SwHTVrGA2W5kwl3ZBa2Fd2UVwl2aZjh2WFNDF6d3aHA9FK/u7JH/3g9jELOiqUK47dBbaKAzbTHt6FPvfdSSpfPqPxFYFYFPHTsoF1G0/YmI58+/0ykwG+x89jRHtX5oIN/vk/7kFQdg0jchmYo/Vx+M/lODtx8nZIt0xkhiBFGVJ3hSoq8xunKovNTxmRU/65/tFmhY4/MkzUu0O08T6nGVHD6KEhOQp+LGbZX55LsgtCb9tHek=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(23010399003)(7416014)(376014)(366016)(1800799024)(56012099006)(4143699003)(11063799006)(261009221727099003)(261009221227099003)(261009220027099003)(261009223327099003)(261009223027099003)(261026135527099003)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261026130827099003)(261102123227099003)(261028144727099003)(261022115727099003)(261021135927099003)(261021133027099003)(261021121427099003)(261022105027099003)(261021130227099003)(261022113327099003)(261021123027099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?HJc0GIFD39jEkmPpY5l1HxkSWUH1UyYLdQrNprUJp3IH3O7R0uHUZcXJp4?=
 =?iso-8859-1?Q?ZU3WqUaQuEjMs8HmnZ8dSw13vRdgpZ+KmMd1ioel1UwyiF4xivzqXqSUmv?=
 =?iso-8859-1?Q?TQI4igvtXCjQaItAzM5pdJiu7wOr6SWeNYpZ1tx25sfGmkLvk1yUPOFQCo?=
 =?iso-8859-1?Q?nMK9SGCxNv/Nzc18hWLTBpR2zPU2DN+BIHn2RF9RFti7ueB2pOCRjE0OEv?=
 =?iso-8859-1?Q?NmC6g0qR6OsU8T9Sjd24AC++yEwn+tpOv+dzMOLtv+1KP3MlcuI1Jgqe6V?=
 =?iso-8859-1?Q?rGRi7BiZtIOnS3l5enSCaY01e87nted8N1WB4ELaYjSlHvMjwLr+cYZqDF?=
 =?iso-8859-1?Q?x3vMNiyV2AsRhdQzxKxWt/y46kkxflD5iP4meMvDTvrsNp4llELV/cvDoc?=
 =?iso-8859-1?Q?rY85gnGgxF6fg86VOqXBkAzVASQWt7wVG82hz92dUcqa+2fiKHg5gehN6t?=
 =?iso-8859-1?Q?pZs6Cm0UzgcPtl10ZvSBeOgcPM+xjcjCwRf43jZeVcI/IQKLnFgQBnFXqT?=
 =?iso-8859-1?Q?mpkp6AANp+ouaOn5VBTXxEu+r5chOHrRbzbmhgUdmM53NY6KtdVtTpETEh?=
 =?iso-8859-1?Q?0rZQSsYQi7t69rg7OtOM41TH/6lGXN4qSo8KQ0MvVsizhVaZfOk1OcIVgf?=
 =?iso-8859-1?Q?3hNvcYiyWnZkegiiBEsu1tiO5lpArdGIhIAk4lLtEv7o6m6cLJzCejvxVE?=
 =?iso-8859-1?Q?hErDU/GpzsQJ+Ef3sSfTI/90CbRTcW6pHUS+zue+wgNX8DKO409gOZuSsw?=
 =?iso-8859-1?Q?2eTIXOP/Hu+z2r+r+JYNfis//yDHm3QuS0xjLcyZJWKNgdwAv378On6K5S?=
 =?iso-8859-1?Q?FwmmIEEsyjqL2/+XJIhxHLpq4s6POOYTbFkWT36ky2HhpjsExFyiQ8DoJD?=
 =?iso-8859-1?Q?ovl7gnQEnhqUoLQ/0aO6tgyDJWYKXXviF2EN5hATgv2+CQvxQocb/JAumJ?=
 =?iso-8859-1?Q?5IDwdcmVOG0yR1g7zE1uCmtv7aBI06EJlqeRqiJnAGmXXBMXlvi6atC9mB?=
 =?iso-8859-1?Q?S+EWKYBuIwQ4oqcLFQCAK/VaxaeelRpNP/5au3nESb4RvJOKXT3sWn7rQQ?=
 =?iso-8859-1?Q?KbN5E+KeFHlpvbd9mnVl0G67YubhdNeI///6HOafY+JH1rfx8+vPyNBay5?=
 =?iso-8859-1?Q?Mb2QdQNkPbyqYfCxbKY0OasT/3+mw7Q09RV4MAbHTeVO97BC/63uYAxR44?=
 =?iso-8859-1?Q?KSzAARJ+zSfLl+Fn02S53+NVwT6IeWDDlHinrTDSAIGtJ8XJSkvGo2z20S?=
 =?iso-8859-1?Q?Tixa2lO/8NdZghVNK+woPgg/hYdOIqd4h7l4TN59ifjdixnRixl1vA67AA?=
 =?iso-8859-1?Q?6nCYXza0CvmBfGuYtskPzOt7Qh4Q8K3dPMmjTVFzWoxQ+Cb5ZduNg0Zvxn?=
 =?iso-8859-1?Q?zq6T/WhFOUlQQnwIauCMFlqcDpyiBKRxvQciXp9vcFt8nPHXGuX0C/Ru9W?=
 =?iso-8859-1?Q?7shuppUn3jG8T8DRG6WXNCYfSiv9tBynSWJsQfcN4MNlopAoEvQeCN0Fo1?=
 =?iso-8859-1?Q?X/JFs+zRg2g2qD3YhQpHIWSKMveZOIGFVicQ6AcJjKJV8JMXGID88ccL+f?=
 =?iso-8859-1?Q?BivUwX2p2EBsZZ/gUVQiHXjbw1yB7Cz3oCAP+dlrOwSrw2WpXoZo22l4Wd?=
 =?iso-8859-1?Q?C3YIMQQ+QOc8L3btU4HltgEK7hNBrqNge6vNl9lsAqC6RsAx5jG82B5/Fb?=
 =?iso-8859-1?Q?zzl+vAw/m0hMyyqPGhSJXZPbEteGGeVo0enpmpa4NBMIHMYlvZvGi8DZlY?=
 =?iso-8859-1?Q?PMQ1XSpRRN5Xjc7vnd5c/f5zys3nDMYM4w3tFSD8lHoycTrdNnoDyfr2y0?=
 =?iso-8859-1?Q?MZ+iy/Px5p8EtaOCxRR7alhICwO0i8FKUwWu8dlwF1/OtddV0A1y?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6380f15c-de0e-40b4-6608-08df5a20c6b6
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 20:28:13.0539 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kxMhDpVwzwewqstHpMSCRdK9ttPglNW3LMiXqY5kbw1iRANRTgiaaEUkyfVafPfBjUCfJUKgU5BNfPtQsaTq+ieSGDr1PznynXD/AQokA8mU3WdG9ns638rEu59FasQU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB8123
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 10:25:43AM -0300, Maíra Canal wrote:
>
> On 07/12/26 13:10, Frank Li wrote:
> > On Fri, Oct 02, 2026 at 04:06:19PM -0400, Frank.Li@oss.nxp.com wrote:
> > > From: Frank Li <Frank.Li@nxp.com>
> > >
> > > Replace direct calls through dma_async_tx_descriptor and
> > > dma_device function pointers with the proper dmaengine API
> > > wrappers in vc4_dsi and omap_dmm_tiler.
> > >
> > > Assisted-by: LLM
> > > Signed-off-by: Frank Li <Frank.Li@nxp.com>
> > > ---
> >
> > Anyone take care this patch, which impact the whole dmaengine cleanup
> > work.
>
> If someone from the OMAP folks acks the patch, I can push it to drm-
> misc-next.

This is straightforward cleanup patch. Not necessary for OMAP ack (which
already pending enough long time in mail list).

maintainers show maintained by Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>

Frank

>
> Best regards,
> - Maíra
>
> >
> > Frank
> >
> > >   drivers/gpu/drm/omapdrm/omap_dmm_tiler.c | 2 +-
> > >   drivers/gpu/drm/vc4/vc4_dsi.c            | 8 +++-----
> > >   2 files changed, 4 insertions(+), 6 deletions(-)
> > >
> > > diff --git a/drivers/gpu/drm/omapdrm/omap_dmm_tiler.c b/drivers/gpu/drm/omapdrm/omap_dmm_tiler.c
> > > index a2c702b831a7c..c5dd350f937f4 100644
> > > --- a/drivers/gpu/drm/omapdrm/omap_dmm_tiler.c
> > > +++ b/drivers/gpu/drm/omapdrm/omap_dmm_tiler.c
> > > @@ -87,7 +87,7 @@ static int dmm_dma_copy(struct dmm *dmm, dma_addr_t src, dma_addr_t dst)
> > >   		return -EIO;
> > >   	}
> > >
> > > -	cookie = tx->tx_submit(tx);
> > > +	cookie = dmaengine_submit(tx);
> > >   	if (dma_submit_error(cookie)) {
> > >   		dev_err(dmm->dev, "Failed to do DMA tx_submit\n");
> > >   		return -EIO;
> > > diff --git a/drivers/gpu/drm/vc4/vc4_dsi.c b/drivers/gpu/drm/vc4/vc4_dsi.c
> > > index 0148f2befed14..b1626c2d3a582 100644
> > > --- a/drivers/gpu/drm/vc4/vc4_dsi.c
> > > +++ b/drivers/gpu/drm/vc4/vc4_dsi.c
> > > @@ -628,16 +628,14 @@ dsi_dma_workaround_write(struct vc4_dsi *dsi, u32 offset, u32 val)
> > >
> > >   	*dsi->reg_dma_mem = val;
> > >
> > > -	tx = chan->device->device_prep_dma_memcpy(chan,
> > > -						  dsi->reg_paddr + offset,
> > > -						  dsi->reg_dma_paddr,
> > > -						  4, 0);
> > > +	tx = dmaengine_prep_dma_memcpy(chan, dsi->reg_paddr + offset,
> > > +				       dsi->reg_dma_paddr, 4, 0);
> > >   	if (!tx) {
> > >   		drm_err(drm, "Failed to set up DMA register write\n");
> > >   		return;
> > >   	}
> > >
> > > -	cookie = tx->tx_submit(tx);
> > > +	cookie = dmaengine_submit(tx);
> > >   	ret = dma_submit_error(cookie);
> > >   	if (ret) {
> > >   		drm_err(drm, "Failed to submit DMA: %d\n", ret);
> > > --
> > > 2.43.0
> > >
>
