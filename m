Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF81606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 08:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=aem8DwLI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 00F2B10E4B4;
	Thu, 24 Dec 2026 08:38:47 +0000 (UTC)
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazon11013054.outbound.protection.outlook.com [52.101.72.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C74410E4B4
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 08:38:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h/FJkzM5rqHDlPWaaF34EwsgQ/++EwBEcPl8DaQLI27veG6AueS3defxOru/OZtn9ciwFmydzmVQxTEGNxhUbbzXVjUMv4SiHecRzHqNAyu98HO4C495z3mtZ9AhA9EQez8Pi7eoMzzRBeZTSC6l08mT/FAu1s6ILcnUpGAyEEoIQRX/66j1WOSsZb7Way+ivc+zqEdBhw+Km+IRSho6Bg6/ae5FgXNaTjntBvHtgkwwHpbkFY35VXMPEES0RV91TmI4TwZH1dvFC0zr+ZojlnnoHuZw4Ce1mzR3tDk67R1y7AoKFXh7wGwZ1tKPwiqMjPTUTI4menRYRJ0LY0wdOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j0X8waA5fhkT2BqjATniuBwbdr/fREVSvpemyOV8nWg=;
 b=WVzoHkviG/ZsD5kAjDDS2uPJsSOZTeItoUBbKBxcjxVD6FisOsDpFI+ug5phLdiTU6DY05OgMssC3SvgkhMU44kxyNnPWuvU4oWY/zOndQnGxSIWdZN6L0dMnwWCaQlhoRWovGhld7zNbOIEiiQKbP8jekcK4+LiJFndPkz8eUEEYT79aLh9REF+CGJxn+XfTd4HpSW0hTOoFjyCOfSJAr/x+6+6Dz52k2msEt/LLZui6sJyql+VBZ6v276kEwYDcRaVcRGYyavuN58Ufw/25crQm7HDeVbE0dzgts6c/AlWdkF6wZeS1Efsuqo7s//qYBoxH2GCowLTvS7xNXuepg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j0X8waA5fhkT2BqjATniuBwbdr/fREVSvpemyOV8nWg=;
 b=aem8DwLI3CD3iHU6C8+O7Y1ssPMQan5OTJS92ghf4SrU6VB//OnKJw6rLzA0DnO/cXmBPZz6gfCNuf4rR6Er7u0CAFSkvlrwPoFA6H/rQuF7Iw6L+Fl7Urf2ks3b/WJVxj5+73DEOlrLQNg49ILZ/2PYoESgYXOAkByod8f6rCvB8tvcLc+usGwptkyy3marcVzbF+TbfuJWaPSOV/TAtPWAvrtqrM5Oqn0GhcPdkvgoAdFFC6tlhruLyPATgVtlCUFDFrBoutFCVb/phyis9cEO4dVW6F0zj4Hp3x+CBGYw9XK7GckhydVlu/gNlY1PUtWgKkJ5ySxNnZqo70Pb9A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from MI9PR04MB350878.eurprd04.prod.outlook.com (2603:10a6:290:c0::7)
 by VI0PR04MB11920.eurprd04.prod.outlook.com with HTTP via P2P;
 Thu, 24 Dec 2026 08:38:36 +0000
Received: from MI9PR04MB350878.eurprd04.prod.outlook.com
 ([fe80::8537:1cdd:6c49:6151]) by MI9PR04MB350878.eurprd04.prod.outlook.com
 ([fe80::8537:1cdd:6c49:6151%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 08:38:36 +0000
Date: Thu, 24 Dec 2026 16:40:24 +0800
From: Liu Ying <victor.liu@nxp.com>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Dmitry Baryshkov <lumag@kernel.org>,
 dri-devel@lists.freedesktop.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH] drm/imx/dc: use raw spinlock for interrupt regmap
Message-ID: <ayzaeM9hgqr2Kbo4@raspi>
References: <20261209025046.221514-1-shanshanzhang711@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209025046.221514-1-shanshanzhang711@gmail.com>
X-ClientProxiedBy: SI3PR03CA0005.apcprd03.prod.outlook.com
 (2603:1096:4:297::10) To MI9PR04MB350878.eurprd04.prod.outlook.com
 (2603:10a6:290:c0::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI9PR04MB350878:EE_|VI0PR04MB11920:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7260e438-b44d-442b-bcea-66d1eb000579
request-id: d9a27066-21cb-465d-5561-08df61994d1d
X-MS-Office365-Filtering-Correlation-Id: d9a27066-21cb-465d-5561-08df61994d1d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|19092799006|1800799024|23010399003|7416014|366016|376014|261026140227099003|261021121427099003|261022105027099003|261028144727099003|261102123227099003|56012099006|11063799006|10067099003|22082099003|18002099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: Nt3CMDoURVm/LD1AytCpxA/ERTbqA2J7Vgf3trfmDH23apVuXbA1torW8EvEtd70qjEBfg6KjZgHvWFtWGcgDrJPIwANDDhFjBA/UPhiE7Y5PpfuM/zNTXipCF1MmPkKvqauFAVuWr7/0eRhjTTZhMXy9ggtoFRDnpZpy5ddZ4x4VNjXqp81aQYePvrCZkXEYgrjtWoD75kQeaQXWsXq0PscjFryM78ttbW57jwi9LBkDfOpxlZlfSBTMqRLNLXALzh5y64Gm1Cf6ZKHr8YIl2UOn5tpqCgIXn8nXrHklgaBZtQoph79myoEEEgyocm+3qjiSFsa4vFCdvmUwikS0/kHJ445E6I1cyjk7ZIXt5Q8HkXhP9YE2vqBR5NoaDGBB/mphP9ZLCu75xGiQdL9USrD9GgR+a3ZAEJAC8Zf/0XCXF98lXNlMqDz6FqExH2PLIK7YWHTQUQ3Pj58a8rE4b+3xEejH1Bm9XvDzCj0bag7lQy/GJt8g9bdDt3fSm6kQXmeS9kv3PolAYgFVoBSiA+EYaYj5FfQQybk+wXfnVcpHmonnhNUSTd/cJO+y7CM37U6nAtdi5zahXxxA70c6QsVNQeFEdlUU4u7uz3le517YxpCraT96iGLZlJaM1LRH0pah+2enZVck7y0nH81juk+UewljJg7Q27b7IX+TAs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(19092799006)(1800799024)(23010399003)(7416014)(366016)(376014)(261026140227099003)(261021121427099003)(261022105027099003)(261028144727099003)(261102123227099003)(56012099006)(11063799006)(10067099003)(22082099003)(18002099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?dICxnvD2lHwVuLHtg9I1MtIAJAbnUf/B8NaRQV4E1/CWr5LltEyoE+vRv2z+?=
 =?us-ascii?Q?J5JZhtQA9PslPcGrKkZCCm9T0W2lN+zgZE+a49kcoYBEWXBfXXRXXQeCpITq?=
 =?us-ascii?Q?qx10D9aO0l3shZG2c/KtoS785r+qXdIIWz8c+lQL90OhA7f3LbMPrqQ+VE0/?=
 =?us-ascii?Q?6pa/l5CbWTIJM3qu+1UfV+TUlLazrIVhGn0c9rTIid11EYB9CIIE5RQfawyy?=
 =?us-ascii?Q?MtACYhzpnOGEdrMk3WBk+70H1oPHnMn9tI7zDm9OAAqh2vX8uegnbfGG/E+e?=
 =?us-ascii?Q?UGswlBCbgNctvEQ77VQdZYSWjWyN6mvECAYZNVkTQSq5ybRHQMlzwgmS4jWG?=
 =?us-ascii?Q?RNtzX5x2p3w6SSAtequNvelY0rMEfAefkg/p9InveM+T+Khe3xevLBpl/X0m?=
 =?us-ascii?Q?GhTt0FX+WL79oPeV42Jn+dX3zZV4fRdiqnof+p+aGh4+Q4rM2paqVFmRwFKE?=
 =?us-ascii?Q?VDG9khqpYpJ/2Y7IIMmaNJJKP3GU9wbjDy19qffPDfStYrdkAjOj3G/5wr9d?=
 =?us-ascii?Q?bR29zVzTqNqBojz39hAKucX40JzIpCSUrMpD6eHlXHs29UPIyj8zkSLTynCh?=
 =?us-ascii?Q?oj8stR2Z3zL5j5b/Jv+YVsyN3tYr1hE1x5rglJTOnGFnCrU0NmPJHpskJyPK?=
 =?us-ascii?Q?ZuCBcWySzTtHBfUYkJwo1BBW/Zq+FuvRRnGKT6fyG8mYyIpfkcXNJYZ/1k5/?=
 =?us-ascii?Q?7OJrMh6W4Z+Y7/dy7W+Wn4upWC0ElN9GzUp7rZ5Kmk78Dbj0inU9PdENXDvA?=
 =?us-ascii?Q?04hjxB0vF/gGNRHdA1dkxsIVQVxpYSaNdR0N0HgQ2rN0mxRMDO37rN1/Nbiv?=
 =?us-ascii?Q?fgxIOG8s17FZoCduBa94vXT/DvTZP566ceNn/VoSnbjYjuo8en34GlqoY3MQ?=
 =?us-ascii?Q?cN3Y2PDm8+OVYsK9/yUX4Ox8cUFtUSRxaO2P+ehvTD/eU8BtsW6TPNFpbzfB?=
 =?us-ascii?Q?9X7hAg2jp9Zk7jHW59GA9B3i+KCI2lYCYr7nt4O+WI4RM3GGL56m69bS9lj9?=
 =?us-ascii?Q?7Qn2wuJDiblsPsya3kJh9lj8uDdTLIPMn897bF80yt+fMZqZVzG9sl1ueXFO?=
 =?us-ascii?Q?BXsiYE7uoLMTRKaRn5q1akBOXcc12P+md1hI/IFtDWpPiMA5c75nHzjYjl4O?=
 =?us-ascii?Q?0KCnMFkFavj6wKOvb+zgLex6RHEzg3Eb64S4gPaiLckW81Ze7Ba7SRsSFJ8R?=
 =?us-ascii?Q?aMc8c1ZoM+y40FJscvSCi8fCkOxoQLjAJbGCBUJz2N3Brp/RCaz272LHzgEu?=
 =?us-ascii?Q?uBf33NWT5oe2bksMJ8VP+Deg9r9IqptFFlA8w3FW7AuODLBWdQYm+Sx/yIES?=
 =?us-ascii?Q?8Fa310c2KlwWdIqmrix81mARkiBcDTbe29Ajc12ohu72Crek/yVVVeREZ9SI?=
 =?us-ascii?Q?4xOwlGFmGsC/enAwyPbnBSTjtHVeJbHf78IWW7TwoDaZywSGXUkop53hOVVI?=
 =?us-ascii?Q?4/Fwz/dnco0L+qfajyG5NM7dL6bPytgRHJ2XHPrTz8lTqMJGbTY3pvHj19hs?=
 =?us-ascii?Q?2XJfMna4X3/olN/BdXNnwil1quW/R2cBUhFkd7P30uxQRW40D1axNHdr9aCN?=
 =?us-ascii?Q?CqFkxngVptbTA91dcaq9HQ8MmVnhIugYkZCKmaMnt5GqujJkobR7Pk4m7S1X?=
 =?us-ascii?Q?MqYiocg2XnKBhRNv6KtzN3FUUuTwrMO16VdsJpNdRurNGO+xJQMu1RDow9XZ?=
 =?us-ascii?Q?GdumpMc7D5qkzw5vvlQxF3SyxtGmrofCzxSRgMyw1qHU/8WvpzGkRLYzvepz?=
 =?us-ascii?Q?+zkM1Qw8PQ=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d9a27066-21cb-465d-5561-08df61994d1d
X-MS-Exchange-CrossTenant-AuthSource: MI9PR04MB350878.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 08:38:36.4089 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RN836bgxpSBYold2pE2v7baHvgLGklVlrACwBjupKDZW7pH6OxIcNyF0W8ZvWFe6waZYWExIduu3HkyH9oChbQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB11920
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

On Wed, Dec 09, 2026 at 10:50:46AM +0800, ShanShanZhang wrote:
> dc_ic_irq_handler() is installed as a chained interrupt handler with
> irq_set_chained_handler_and_data(). Chained handlers run in hardirq
> context. It reads interrupt status and enable registers through a
> fast_io regmap.
> 
> Regmap implements fast_io with spinlock_t by default. On PREEMPT_RT,
> spinlock_t is sleeping, so regmap_read() can sleep in this atomic
> context.
> 
> Set .use_raw_spinlock so regmap uses a raw spinlock. The protected
> accesses are MMIO register reads and are atomic-safe. Behavior is
> unchanged without PREEMPT_RT.
> 
> Fixes: 37571feb6c08 ("drm/imx: Add i.MX8qxp Display Controller interrupt controller")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
> ---
>  drivers/gpu/drm/imx/dc/dc-ic.c | 1 +
>  1 file changed, 1 insertion(+)

Acked-by: Liu Ying <victor.liu@nxp.com>

Thanks.
