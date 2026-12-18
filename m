Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3114606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:45:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=SXzHYejA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ECCCA11330A;
	Fri, 18 Dec 2026 08:45:44 +0000 (UTC)
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazon11013003.outbound.protection.outlook.com [52.101.72.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5F08511330A
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:45:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NwQzhJIZMnRwZGcGE7w2IsSOFRa18oia7fI172Of6YA1zdUXFzRdG0nEGdzRsO3/FPeVt+e+YsuxBjQQ7ca3YrZPgW/rBvAjqMRI4CciKYkdupU1scd/BPFfu0GrtDfgok2U72dS4IMeWtkP66V12HjH23fTJRe1cYos9HaQl3e9ySUi9O1iFKCVTJ7p8NtIpIwN4YVw6gm+LUzBiu8uAKeUu19CO5THyN+Kbl+JcM8W0O+grGJHwyPoNJJTrblL+OcmD/X6iso29++wlToIaDsAfyxXfWwuF4hBUUssm0NnEI7x1RygQg+1PH4W6fp1FcdlOwn6dOQl/oUQsaO90w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pVoz3WW7o2cPOUdiHjZT6Ha1nVdMXXB1zpilknfbOMA=;
 b=CYHK4JdTtdptxLg43WyZojFl87CPxmBA3Ki3hXQY4vnTj2c4BPBC6EEI1r/7HzgXn+va58tjAb3OEjS+EEEOUyyzoPRwF7pfR93Ew4kukGC4sXJzSmzcuT2WuT0b1K+U6cCKpYq36mQPiq7pDklg6+7H8ZSP7EvzCiwo8+3zYPLZPg0AhBOYbXY6hlWEtZADeYyjuHq/2ItSFgbP9MjdJjaBKAVbRWlDUX3vDHA23pf5Ljx1Emp1sdsyrceEOMbGeGRP6Bs1qkRGbigDdf0WsNB8SrLZmrlXI28e4kvojoA79KA6AUSv4soS2vvGwS7PnB7ARvPaHrdUKp/wQDv2Mg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pVoz3WW7o2cPOUdiHjZT6Ha1nVdMXXB1zpilknfbOMA=;
 b=SXzHYejA5M/Wye6OIHxuEjLDvKmccy6UelHYiZtV8sGtqvJGYWdsJSfaCvHKogcDTyx8vWmPqv5NMg+R8mmhAQTAzU0TDAkK2wMRz57394PTEFEaQwzCWWeGqEpMX9BGOd7eBVyeiMaJk0q4GLG5gLlGGCTT5nEWAwZCYGZBxGFAdVBTCRCS1Y/OiM+mlWEL9y4INtEJMqzaPcLsMKQBG7/I4LCQKd98fmSaYAzIAfLf8UkEZR2IgKiUd9bBn9m7F2Ku9Ijz6IjHjl1dibEAhnlTAZ9Y4EMLvW+OhKKVteS1T5jLVqnT+IvW9HiP89USs/JsN513FXcS8w/JhommJw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DU4PR04MB12327.eurprd04.prod.outlook.com (2603:10a6:10:631::12)
 by VI0PR04MB12351.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 18 Dec 2026 08:45:33 +0000
Received: from DU4PR04MB12327.eurprd04.prod.outlook.com
 ([fe80::7dca:7a16:4167:a139]) by DU4PR04MB12327.eurprd04.prod.outlook.com
 ([fe80::7dca:7a16:4167:a139%7]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 08:45:33 +0000
Date: Fri, 18 Dec 2026 10:45:28 +0200
From: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?B?TsOtY29sYXMgRi4gUi4gQS4=?= Prado <nfraprado@collabora.com>,
 Jagan Teki <jagan@amarulasolutions.com>, 
 Liu Ying <victor.liu@nxp.com>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>,
 Manikandan Muralidharan <manikandan.m@microchip.com>, 
 Dharma Balasubiramani <dharma.b@microchip.com>,
 Hari Prasath Gujulan Elango <hari.prasathge@microchip.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, Douglas Anderson <dianders@chromium.org>, 
 Hui Pu <Hui.Pu@gehealthcare.com>, Ian Ray <ian.ray@gehealthcare.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 12/23] drm/bridge: nwl-dsi: stop using
 devm_drm_of_get_bridge(), handle bridge refcounting
Message-ID: <ayTyl5_snpR3ZBUE@vm>
References: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-0-ef065e26b301@bootlin.com>
 <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-12-ef065e26b301@bootlin.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-12-ef065e26b301@bootlin.com>
X-ClientProxiedBy: FR4P281CA0348.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f4::7) To DU4PR04MB12327.eurprd04.prod.outlook.com
 (2603:10a6:10:631::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: DU4PR04MB12327:EE_|VI0PR04MB12351:EE_
X-MS-PublicTrafficType: Email
client-request-id: 84ac0ba1-96be-4507-a891-8f7db2793985
request-id: 8f68b44b-fc41-445b-b8c8-08df5ce34742
X-MS-Office365-Filtering-Correlation-Id: 8f68b44b-fc41-445b-b8c8-08df5ce34742
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|19092799006|7416014|376014|18002099003|22082099003|10067099003|56012099006|261026121527099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: qWjy1pTwqZXhla+Omio2lfOxGlBEhUFsuxrd2oYJs29b6KxFmTRds9Dv4y0Gu+O9vYTmUUo4PhKUwlSp8hUGFNujvwZdE4csjqcBVrzsYnnB56K+fQHq9zYlXKHr/iYGWTkloQDV7dhZfHCEyq8N4i4+f3Ugr6ygb+6jzx13CAcUCtfGEqjng6879yN+sj3hrsg4DOWT0SYCbSus7b8YOizSDLb4st2GwG4S2h7MQeFHGN/6oQPgKpaawwTr5ZVMZrZcP4tr5GiJGPunvEBPiA7ukrsb/5etgScJQgWrUjr6lDWpWMb0P5x0ca8YMJGVvo/jwss+EuX5qBYbnCArhnmM4BsOLtJWKsOFmOkcHEz7DBh1+W6qxAkssI4dQZW+gQ7UnC1p8PC0kVTOXv8CdEnv+0ZtWtVAM/Srns1MzxFP++36dcKMk7e4HAnMkJm0MbshOkVItwYZkgTKsZnJ1iShTNfboRRwvvqfOySLEbWRoFszWyXOiy3UkkznEnPdUOOGLnNRkGQv0wRpAqb+X8qDqgTt0QmTuVvl33gXfUptdtDhrD9oDNWoJhJGPFIORHVRXUrsC6sGzME4etufW05cdZ23hWWyrsiGCpHy8TqPh8JkQ3H/e7MskWQ8SGsfXR+sY0kYcHXqdxq22Z6iJVQwAceKWdnk1DAZeQED/4s=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(7416014)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261009223027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?DMlvlXSKIJ/w53gCqgASSHrfp4i9RVtYBs+fLbPRTyq3rUyyBydMDkO2BvBx?=
 =?us-ascii?Q?13DHtB/0Asq1T8uq9Mu2l6Q0a58YnavmzTpT7qvUt97LBUCjnPsCFS07Mb79?=
 =?us-ascii?Q?x8PlJmA8xh5lW7amWpaubUrarnacfuXkIzb0+Z9iWMAQmXzBsPTxf+RSLIOG?=
 =?us-ascii?Q?u3ksTHIbWbh+2F131VVXOafxPJUGY5GgIVGTs/ZwsPZmX6l+FLenEl0A3+1Y?=
 =?us-ascii?Q?Z6QgdUjv0GIDbvWZ+k2JOZKCdTYRzedJp84ryLoGsf8eZ2EZcCfua+sxrP9a?=
 =?us-ascii?Q?SCG7HJ+hFdKd5QPRkgQ1c2vlame5aGhGHH/kK/HK6Zij/PfqY1xvM33GDd1+?=
 =?us-ascii?Q?x2rLYN5Ob080tsTJtvSwcTIkWwjBV7LTYJuZRyhUS5qVwXg30IjvnPHW0foi?=
 =?us-ascii?Q?vrjS0M/cxnLgZDWhPst66+XmhNRNSrD9Aw7W0s6rvMyMoKzwd6CP/SHtNnMt?=
 =?us-ascii?Q?CQWPdtErJxaCpvZ4P8NCBSIbeet5fKI1QeIx/H6YO6ZGb3bqiSonysPNIXkR?=
 =?us-ascii?Q?VnvTj/dYLl6LpaZptq5WUtvovMjiGODiE868HszdkT8fZI3Rb5abj4sTm547?=
 =?us-ascii?Q?oNT/Jd/xmXKu7pIR6QgqzF8SVQreln8Y9ufnhID1B149F9RbDbhP0AOIj3/A?=
 =?us-ascii?Q?a3TyE18PBluybXKzQkg0Qw9GSZQ8H5s+KShfYLAm0uTz07PtnZNZIKSJtZ6Q?=
 =?us-ascii?Q?GuLoPbBf+7HCPgJXFcOGl5HEm3AWS6JxZGBOHkg0NklCQNs6REvSnnJLDOdS?=
 =?us-ascii?Q?CM19rJlBGlnwb96MrVDUXouBiYFUgx8+gD3UqiL1/TBxB35ydMhqk26U0o4K?=
 =?us-ascii?Q?4nNb7E4r9vvHWwrDxb8cvD7MmUZpfwE6+bstGIuzmgDQiwQoRNGvdv0TWyRv?=
 =?us-ascii?Q?xSk8p4Ww6L2GiqoZQatiXaMIFbYf07xEhMUX4LQl41fMr8GYWMPqrO6p2aQO?=
 =?us-ascii?Q?f/tn+FqrPqNxKoYW7zp0iOPAhEufC41A0srSQtAksCk04YuPHlxgjfaTFiu5?=
 =?us-ascii?Q?IKcdvQTm9+kCtNaWB+lbbnXIv35v/4TpBiYNEBJ31X6p+1QwrZ8KdXOJ09w9?=
 =?us-ascii?Q?QcDUCvLKyCYnTOvCZYaCkPtNmXe7NbFu62pOjcLBwaahws6YYR2f/X14SG4n?=
 =?us-ascii?Q?mZ+Ur4CDzPaD5cV9eXexcLRLCK/mh5Ri79Xf0/KxH3ZK5MEVqbmZpXaoNouM?=
 =?us-ascii?Q?hNOFt4GWIzXyLyoVVGgIoHbgoGHBprLBWvXdySMz4PZimEAPzpat+d2vRNIA?=
 =?us-ascii?Q?u46a+BXF9bNwSjE9vLWGU69lYz5wxIrv5wXT5L5VI73hx5xYUGzVhO/3UkE8?=
 =?us-ascii?Q?ysep07GAGWCBr2TBunZ4lcE9V3ATZoddqqRfqLFO6ftm2JDrH1FeBFXADoMA?=
 =?us-ascii?Q?f/NuM7US/RChffPHKCslk/JchxFMyOk2eP313a+CGbNipk2sgkjCVnauuYD9?=
 =?us-ascii?Q?qwPFtV8DPKUcjOxuo1oekPAX0vSXptLmFfSfthVvolVgNwkrS4ItGhikkoZ/?=
 =?us-ascii?Q?5vy5jbHejKFDcZdMULSfbfUYzIKmxGp/rby1WShdsXGkwr3KZ84eIowHXQ1O?=
 =?us-ascii?Q?Qs06a/SMZRJDJ6tZBqQhdz1f9U5/NSnSLrH6JhX1e/5ResNpr/lAJs3dr3za?=
 =?us-ascii?Q?Ea9KoCZFP0xh08yQxT4Ht8kzxIMNQWJRiBMsOBxjev9V97HWDzG3IHRVnL0/?=
 =?us-ascii?Q?T5ilgExQM11pQJoypXj7ynMpkohYOOgZvg9Sc87ImvAL6oma0xCy0tRCNY8N?=
 =?us-ascii?Q?SOEGIZoUGw=3D=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f68b44b-fc41-445b-b8c8-08df5ce34742
X-MS-Exchange-CrossTenant-AuthSource: DU4PR04MB12327.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:45:33.4068 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: K0YiZVOJE32AVt1fwH8feltoOmaMGzaisVjtFAfHlztsSrxswIJt7MQk+2IgLH7ajORQCX+2TMNXejBvXHV2vA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB12351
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 03:21:31PM +0100, Luca Ceresoli wrote:
> devm_drm_of_get_bridge() is deprecated and does not get a reference to the
> returned bridge. Switch to of_drm_get_bridge_by_endpoint() and ensure the
> returned bridge is put, which can be done simply using a cleanup action
> because the bridge pointer is just a local variable.
> 
> Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

Reviewed-by: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>

-- 
Thanks,
Laurentiu
