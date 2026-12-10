Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 247D8606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 03:33:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=SqcL4e9f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 855F010E341;
	Thu, 10 Dec 2026 03:33:05 +0000 (UTC)
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazon11010065.outbound.protection.outlook.com [52.101.69.65])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C99F10E249
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 03:32:58 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MjRWhNAu913flQqaAvCUNuX+hGea6RG+DFCOsjQcLjDvgKbYWs6KNkdBaeAY+lSuYdW9/FFDaXuwfjm/ovvTjEAcqHYazYLV1oAiQAuIRUQwLcD4W6YvKeInEybBEwILpMwYJhJKT2sMaszNFta9QYkoRaS5QKgY1Hk5tJXcC/7Sm+xWRBoZeLETguoii4SyfSQMkc8fqgyaal8gXuLoNfmhG0gyI3CC0iLLPkKwDXvotx3fQWuMCxIXFAltX/kdFGLDiCKvcZiDF/3B5rAbzJQzBr7v+XYFFOdMynPQNAf8olrHuSpMVTXNbcIjbhTOcGMQcnfeTTRvffRs/ybIuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Xgs9Adj9J0m4iHW2SSY6MF0oyN9SITuwUBtg4fRn+4U=;
 b=bsZ3cu7vNMpMLSqurnmawO5pmZXq7OzKm40nIsm1D+G5ka8zcW9zj6lHE5f25szi12XZ5WAjRK4vfDB5RpbNcYMMYYQeIh/PBhaba7lE4MszRzoNuZFyi3CLnGeLUHFJj0LMoj8TVqh4++iYtAH4nbclaCZ8CfNxYes7/XqwRNmG7vPMjceTEjoQIsn7SgeZ1rkolJmOkt84Y2/ceJHGYjxPna/eph/docT0ezdowbwWyHQayWr5CJHsHDkJPkGz6svW28Y6dom8E5A+1jG0bTG7flRKqv7Fi9ww5EzYmvRfFNWI+MK5SvzdR7rAcrQZZpljSbYjI8YHkcBywPyCRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Xgs9Adj9J0m4iHW2SSY6MF0oyN9SITuwUBtg4fRn+4U=;
 b=SqcL4e9fGQSOx0d/3+FeMKjIKa9ALPy/cl+20B5OGBMLAMXrbZh3fJdDADBUbQ9QL2xxURP/BqYLWL9zPm8lgnSXxFf2NJj25wMXF0+foxBtxmDNjVrnqQLcL9QR271UmeCFnJ7GZPfBWjrxzMFOxdjK2TSbfBPLD2egHRDM3gAH8PqC1nVeGmwOYYGFR0Ou4GsZHngPdVwQSNFemOw7aJCSS65lQyEq6QbYLm1RkTLoIu/CUGzuYafI3x6GP9GCfzOmLqbMSts9/ZfSxDlMJHK8NnWDzakSXeEXA2S1UXco9JgAaDLPPInnmJAQ+ehxZsp2+Xff9z82FinicImQIA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DU4PR04MB10981.eurprd04.prod.outlook.com with HTTP via P2P;
 Thu, 10 Dec 2026 03:32:54 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 03:32:54 +0000
From: Frank.Li@oss.nxp.com
To: Oleksij Rempel <o.rempel@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Andi Shyti <andi.shyti@kernel.org>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>, Fabio Estevam <festevam@gmail.com>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Magnus Damm <magnus.damm@gmail.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>,
 linux-i2c@vger.kernel.org (open list:FREESCALE IMX I2C DRIVER),
 imx@lists.linux.dev (open list:ARM/FREESCALE IMX / MXC / LAYERSCAPE ARM
 ARCHIT...), 
 linux-arm-kernel@lists.infradead.org (moderated list:ARM/FREESCALE IMX / MXC /
 LAYERSCAPE ARM ARCHIT...), 
 linux-renesas-soc@vger.kernel.org (open list:RENESAS R-CAR I2C DRIVERS),
 linux-media@vger.kernel.org (open list:DMA BUFFER SHARING
 FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b), 
 dri-devel@lists.freedesktop.org (open list:DMA BUFFER SHARING
 FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b), 
 linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING
 FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b)
Cc: imx@lists.linux.dev
Subject: [PATCH v2 1/1] i2c: use dmaengine_get_dma_device() instead of
 chan->device->dev
Date: Wed,  9 Dec 2026 22:32:34 -0500
Message-ID: <20261210033236.569603-1-Frank.Li@oss.nxp.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH7P220CA0148.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:327::16) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DU4PR04MB10981:EE_
X-MS-PublicTrafficType: Email
client-request-id: 73e4265f-bff6-46d4-8dac-6f34ba4f94b3
request-id: 26cb74f6-8064-468a-c073-08df566e4693
X-MS-Office365-Filtering-Correlation-Id: 26cb74f6-8064-468a-c073-08df566e4693
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|19092799006|376014|7416014|18002099003|921020|10067099003|261022105027099003|261021123027099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261009223027099003|261009221227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: JnDFp/rHCopmQ+mLZR8v6KNzDjHq8rpmnh531M0fAoDKn9Q85H5E2/plwvKMSWW0OEvGzakooJhmMZer0+trgzsq7KCAKyuD9/88tDu4uEy80NGS3wgA+R00+yUHBDh69Mhr8E9wWl3Ice6b/u2Z1/qdJDpmFsk+t2Q7zzxDCHY6pl5ebgNDY8i8ouF7ohDTFe6GIxPJntxRipgh0uRmSuNs3pLoLQ8ESJio6ivjUy1C+AJ6JPaWp68uFuhTPfwLdLijB4Xl5vjRU+azLPP/KmLv8eoI8Juc6n8AVFneGIHT3q2Be4FUvKcxsq329owZ9p0ozgdqcY87Z3pvu+CKefG6g/2Iq2oscfMs3/79MxEmVbF7K3r/kaMYAtZpyijp63r/bE1u68vV7nS386pDF3dHxpDf6vancYYaOuOybKnxdKV5AlvypV+aCrqtZByzjpLLuOVucCNZkBanxNED2EVtHXSk06P8BZFIlvvyHrwIdbhABWtmPKYY5dIT+V4QfFSnKZ3KL+mqFNibhDGQU9q898LNUFP4xGMCqIMi7FzR5l1TT67XeU4C6ta4JXbiM7on1Hxdrk05JGcKFG9gns2Laa8EScP6a0PzGzcDIE/I8gSDRvCZ2pxDKK5hqZtdNdSgJiCvotm16kDD3O6vJPMNqbwGA3uQSeR3AEcyDZCb2wadVapnAuyLnC91Yl/7UVS2ggHLf20ipnXP2QJQCw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(376014)(7416014)(18002099003)(921020)(10067099003)(261022105027099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261009223027099003)(261009221227099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?lByVQOmcBeEgh0PLBFlN1UYdpeICiMgmaoC/vVYxawu6x6ICjNF3ML3O87ay?=
 =?us-ascii?Q?TB9QzmRFX47JviC2TT9UGOyYWgaR0MDtLlmkY7gfwXZYDxklrOXA/hZ8PTdt?=
 =?us-ascii?Q?ALr0yWCIDkCOl9AOTa324XhkFcI3+wFm20eCVORBwWMKq8hdjVgyETTRDdqy?=
 =?us-ascii?Q?uMkEFVZR9XQdexAST6/u++6Qdpcsi0jD/qJA0+YiSJNE74uCASAyWRwHS1m0?=
 =?us-ascii?Q?Ta56CAjI3ysdcYSty7YlPUuAEGu3Z8rdkMOFxe03KYAbpIRoX47A6+j9L0qU?=
 =?us-ascii?Q?BgkRs3wcP/DCJTXqhxZUljxa61jn4xGJ2hZ5BPry5Bszy7qyKJn3GTP+F/Z2?=
 =?us-ascii?Q?FotWevpnSsNq4k2d4jue2EawBLZCDntkr6Wwg4m+UPgOrRiN05CfjDsPxmIb?=
 =?us-ascii?Q?XiynEiVMWXMe8LSVK96XJUjlH7D3St856FR7wmFwKlEQh8C8G3UK2UYz3VKf?=
 =?us-ascii?Q?7gMI+aGaWAhFusErX0j3GR7CT8aivCuA4J7Y3hVBhBk8aa7HNqqDCYnpOLwJ?=
 =?us-ascii?Q?gJisDIsLgVCYnvT3KDyHwjdk7mlEpVQNA6CKvOpoJNPvqNtVvmrF07szBUGn?=
 =?us-ascii?Q?q6Pu7GPpeuN66con1mLm92DH4MeG0yvLDc7LCEzQvt9Jrna9RSleB3O8qD/j?=
 =?us-ascii?Q?WXaaFxH/IrZvAhXxh4b0heB36p0wAW0Gdk5X4h3Gp/4FHrs+2D88lS3MfA2B?=
 =?us-ascii?Q?XgJGI1Iw9N39sM6cW17EVLYKUxpPzYUXMgekgbdq9Tur0HlK0G683gMRcXKj?=
 =?us-ascii?Q?PinAMYnZPaSW7WQBDnQK2+lAku5sFx99arpiQX1B48o7EZNFza4iiNj3lONd?=
 =?us-ascii?Q?mFg1VJS1SZDAGLUvgVVftO3Dc/ynO/DrlVVNm9pKwxYjAok7cGQUxLCncMUO?=
 =?us-ascii?Q?X2/UKEwnjN9RrodVpNXcT9v4fpv1xVVGNsvTM4+9WkQ2zwsFoMIoerMdIBxN?=
 =?us-ascii?Q?TOPpFv15wU8cUs3Xpe4AMuSw1eMPL0bjB9UFgi5L1dwYpoYNdH4/Qw+PpEzG?=
 =?us-ascii?Q?xfTmpgNmWRCtcNm5sgUIoP7hNTYsBUT8GD5zmJ7+krTBmC0KYYKJQIQwauZp?=
 =?us-ascii?Q?RF0vYoLYAoLpcAM3vl7mkN3xuMVyqskwceV7YiqPwXLP9nLMNnzfmx+gjDCr?=
 =?us-ascii?Q?+TtQ5/KdXKguXbFENDxu+B3cpwcYq2lEc/rx9zaFDSa8LcWK/Kzk2fvSOuUZ?=
 =?us-ascii?Q?iuGPaXChrznlP8tV6bbW3Io0GGLjHueYm5wbUqownIP3D1ARcxdIWRhsBAqM?=
 =?us-ascii?Q?YGZnlJlbiUV3Fw6SGUeCJayhF+GDAD+yqHOzFgrLrYJv0sBFxv9Wo+jAH5s8?=
 =?us-ascii?Q?EBM+owzoP7PADIduPcjHhoqeLZhG7X8t9j2hF514A+LsSsr4tpf6UEGOLktg?=
 =?us-ascii?Q?yqw8jb42PTbrH9NW+xnvUoIw9nYwfpvOX3JLFpaFQd0qVKJbKfBecOjFPkK3?=
 =?us-ascii?Q?JWrv6C2JwW2NkecQiBu9fuiCY25E5a5yV3WbiML8F1oqeE4iXcXjKCX4+C5I?=
 =?us-ascii?Q?fb4GQyHERmyL0w19wWMm6HD8pYzzD3EsdfLIohrouxtQGmH5+tOvqMglOtk6?=
 =?us-ascii?Q?/AvyLb+3RRu6gUSsOHamUKTm3+iqBv1ZbowuylDjl02uJQ5uZk4OHnffSupF?=
 =?us-ascii?Q?yo+L9JxihDyVWsvpYqdoDxDF8pxWivU3/kcBjPhF6PIEydz0Lp8W8ZRTagwW?=
 =?us-ascii?Q?dhAu2H1cVUDPgmuNksTJPpJXnxYJzN47l6hBGQpz+ii2tk+1LE5fwOLNyT84?=
 =?us-ascii?Q?aahDSXlnQ96yrGXkZIwiKDQ6PeXn73NyVqxwPkFBiRaUfnnsdevQ?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 26cb74f6-8064-468a-c073-08df566e4693
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 03:32:54.1557 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: r2L+Z0/F5bAXFfZKMkUk53ryJg0Vyon+oT7tm+PA1sgkjohTZUNfzmf4l+08bJfLhDoj/8Yrx8qu1NdZkwyKp9aSfvQCqxDp+N9tmZDI/W9DfrQ6PtMrl876R6jbAY/N
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB10981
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Frank Li <Frank.Li@nxp.com>

Replace direct dma_chan::device::dev access with the proper
dmaengine_get_dma_device() for consumer API.

chan->device->dev is not always the device used for DMA mapping.  Some DMA
engines support per-channel IOMMU mappings, so different channels may use
different DMA devices.  dmaengine_get_dma_device() returns the correct
device for each channel.

This also prepares for making the DMA engine provider data structures
private.  DMA consumers should not access DMA engine internals directly.

Signed-off-by: Frank Li <Frank.Li@nxp.com>
---
change in v2
- update i2c-imx
- use dma_dev var for i2c-rcar.c (Wolfram) and i2c-sh_mobile.c
---
 drivers/i2c/busses/i2c-imx.c       | 6 +++---
 drivers/i2c/busses/i2c-rcar.c      | 8 +++++---
 drivers/i2c/busses/i2c-sh_mobile.c | 8 +++++---
 3 files changed, 13 insertions(+), 9 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index ade233720275e..d1affaba046d6 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -469,8 +469,8 @@ static void i2c_imx_dma_callback(void *arg)
 	struct imx_i2c_struct *i2c_imx = (struct imx_i2c_struct *)arg;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
 
-	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
-			dma->dma_len, dma->dma_data_dir);
+	dma_unmap_single(dmaengine_get_dma_device(dma->chan_using), dma->dma_buf,
+			 dma->dma_len, dma->dma_data_dir);
 	complete(&dma->cmd_complete);
 }
 
@@ -480,7 +480,7 @@ static int i2c_imx_dma_xfer(struct imx_i2c_struct *i2c_imx,
 	struct imx_i2c_dma *dma = i2c_imx->dma;
 	struct dma_async_tx_descriptor *txdesc;
 	struct device *dev = &i2c_imx->adapter.dev;
-	struct device *chan_dev = dma->chan_using->device->dev;
+	struct device *chan_dev = dmaengine_get_dma_device(dma->chan_using);
 
 	dma->dma_buf = dma_map_single(chan_dev, msgs->buf,
 					dma->dma_len, dma->dma_data_dir);
diff --git a/drivers/i2c/busses/i2c-rcar.c b/drivers/i2c/busses/i2c-rcar.c
index 0f76d318329ff..4a655982885eb 100644
--- a/drivers/i2c/busses/i2c-rcar.c
+++ b/drivers/i2c/busses/i2c-rcar.c
@@ -455,7 +455,7 @@ static void rcar_i2c_cleanup_dma(struct rcar_i2c_priv *priv, bool terminate)
 	if (terminate)
 		dmaengine_terminate_sync(chan);
 
-	dma_unmap_single(chan->device->dev, sg_dma_address(&priv->sg),
+	dma_unmap_single(dmaengine_get_dma_device(chan), sg_dma_address(&priv->sg),
 			 sg_dma_len(&priv->sg), priv->dma_direction);
 
 	/* Gen3+ can only do one RXDMA per transfer and we just completed it */
@@ -486,6 +486,7 @@ static bool rcar_i2c_dma(struct rcar_i2c_priv *priv)
 	enum dma_data_direction dir = read ? DMA_FROM_DEVICE : DMA_TO_DEVICE;
 	struct dma_chan *chan = read ? priv->dma_rx : priv->dma_tx;
 	struct dma_async_tx_descriptor *txdesc;
+	struct device *dma_dev;
 	dma_addr_t dma_addr;
 	dma_cookie_t cookie;
 	unsigned char *buf;
@@ -511,8 +512,9 @@ static bool rcar_i2c_dma(struct rcar_i2c_priv *priv)
 		len = priv->msg->len - 1;
 	}
 
-	dma_addr = dma_map_single(chan->device->dev, buf, len, dir);
-	if (dma_mapping_error(chan->device->dev, dma_addr)) {
+	dma_dev = dmaengine_get_dma_device(chan);
+	dma_addr = dma_map_single(dma_dev, buf, len, dir);
+	if (dma_mapping_error(dma_dev, dma_addr)) {
 		dev_dbg(dev, "dma map failed, using PIO\n");
 		return false;
 	}
diff --git a/drivers/i2c/busses/i2c-sh_mobile.c b/drivers/i2c/busses/i2c-sh_mobile.c
index 0d10742a8ec0c..5fa8b2525eb5b 100644
--- a/drivers/i2c/busses/i2c-sh_mobile.c
+++ b/drivers/i2c/busses/i2c-sh_mobile.c
@@ -452,7 +452,7 @@ static void sh_mobile_i2c_cleanup_dma(struct sh_mobile_i2c_data *pd, bool termin
 	if (terminate)
 		dmaengine_terminate_sync(chan);
 
-	dma_unmap_single(chan->device->dev, sg_dma_address(&pd->sg),
+	dma_unmap_single(dmaengine_get_dma_device(chan), sg_dma_address(&pd->sg),
 			 pd->msg->len, pd->dma_direction);
 
 	pd->dma_direction = DMA_NONE;
@@ -511,6 +511,7 @@ static void sh_mobile_i2c_xfer_dma(struct sh_mobile_i2c_data *pd)
 	enum dma_data_direction dir = read ? DMA_FROM_DEVICE : DMA_TO_DEVICE;
 	struct dma_chan *chan = read ? pd->dma_rx : pd->dma_tx;
 	struct dma_async_tx_descriptor *txdesc;
+	struct device *dma_dev;
 	dma_addr_t dma_addr;
 	dma_cookie_t cookie;
 
@@ -526,8 +527,9 @@ static void sh_mobile_i2c_xfer_dma(struct sh_mobile_i2c_data *pd)
 	if (IS_ERR(chan))
 		return;
 
-	dma_addr = dma_map_single(chan->device->dev, pd->dma_buf, pd->msg->len, dir);
-	if (dma_mapping_error(chan->device->dev, dma_addr)) {
+	dma_dev = dmaengine_get_dma_device(chan);
+	dma_addr = dma_map_single(dma_dev, pd->dma_buf, pd->msg->len, dir);
+	if (dma_mapping_error(dma_dev, dma_addr)) {
 		dev_dbg(pd->dev, "dma map failed, using PIO\n");
 		return;
 	}
-- 
2.43.0

