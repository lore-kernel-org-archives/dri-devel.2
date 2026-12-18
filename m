Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F91606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:36:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=mfJB+xBg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C008112E26;
	Fri, 18 Dec 2026 08:36:45 +0000 (UTC)
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazon11010041.outbound.protection.outlook.com [52.101.69.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E567112CAF
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:36:22 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dob4TMra8vNTXAvsJMtQo3HLFQj0k7Oc3wZ6FZxDeRHteqtaqOQ4Ywv5EwJ9QIW5/pwvy9GKOTXgnuo9Fy9xpTnVEYmpdx4RcLBE5K2LZEtNH93nj3Y9ccOCg3oAuTpHVWAXQUvonTQUpCb2zaXR3OyJixPb9wPaLWf69hYSOO+t62DzhwBIrWPaXHhjJCE9Wy9xAkjXeiJ85P/AfZNw0+lkC4kpRvFzYawVA2DfIrYnzkAy2O8BRZl1wXC6UCCY1tEP6D4ED7QNoJkn0tPFSEhgCYe/kb6MII0XEWlu7dWNLokF6/mpHMLHDisxUz0DmDlEAfvafN3YBSCiRqiqkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T2uk7TgwKnY4XfUS8zyBny9+zTx7QaUr0E4mRj/6VqM=;
 b=fxjeR3u8FRRngrx2n2GoU8JP3Ra0AKLZLE4Xb2KMkWi8txZ4j7ICqt/6WKyLIf6dqZYA0HRTi/B99d5+bZAT28rSWUdmickmGt6bG8ZGRRfK5P8+jw/ib59DxIIFLHcxpodW9VnQoE24gZesJlGlV4LBm8XwqSJjKMvl8GEhQ/LXsI9hxcxrUtftjgdejgWHtnf4vxNvHWoA2BAMv4zMwDqcCZs99RqHWy00SXPSAPqhNuGg8Hn5MeQyTJW6upnSyJmKyV4TBkCpch2UUiXxEqT6BpC3v0k65FI9wNNZzqD1GeFhtaLtim2udBsTLRWKXPCAcrrvoQMPJq3DUQaQ/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T2uk7TgwKnY4XfUS8zyBny9+zTx7QaUr0E4mRj/6VqM=;
 b=mfJB+xBgb7OID8qi/B3iZoOfPoPE7KFKQ8kHi/pL360jJxU9DEYFwFrJ54e8Jka7h3BPXapYHmVmYmLa2EXZJBEcT7yLxK1DN50+i7HauC973Org7Nwi0KjqMj9n42BaCyOrTm2hStkFTSLBHMK2PVXCcCzQXEs3O11cjBw+1YLBXR5YAOMuvi+utDKyjn4F66CQhw8VkBCih9SE1ykJVC0Y1C94FWvFTt7WhGX5PYFCT2UJkq7bWgCNIQZpRWw0RC+NW018YSvSKA0mr2O4psHFt780Wa/AL2Y/BM1wtDDIF7tGYlx+SkWPXdu/Cd1384/SF7G93c4kwDtE0M6Emw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DU4PR04MB12327.eurprd04.prod.outlook.com (2603:10a6:10:631::12)
 by PA1PR04MB11505.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 18 Dec 2026 08:36:15 +0000
Received: from DU4PR04MB12327.eurprd04.prod.outlook.com
 ([fe80::7dca:7a16:4167:a139]) by DU4PR04MB12327.eurprd04.prod.outlook.com
 ([fe80::7dca:7a16:4167:a139%7]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 08:36:13 +0000
Date: Fri, 18 Dec 2026 10:36:08 +0200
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
Subject: Re: [PATCH 07/23] drm/bridge: imx8*-ldb: simplify and improve error
 logging
Message-ID: <ayTwZ67oeoE0Ro9R@vm>
References: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-0-ef065e26b301@bootlin.com>
 <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-7-ef065e26b301@bootlin.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-7-ef065e26b301@bootlin.com>
X-ClientProxiedBy: AM0P309CA0012.EURP309.PROD.OUTLOOK.COM
 (2603:10a6:20b:28f::19) To DU4PR04MB12327.eurprd04.prod.outlook.com
 (2603:10a6:10:631::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: DU4PR04MB12327:EE_|PA1PR04MB11505:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8c01da54-9468-484f-91e2-f5e6b442a983
request-id: a86d2308-5ed9-45b8-6054-08df5ce1f977
X-MS-Office365-Filtering-Correlation-Id: a86d2308-5ed9-45b8-6054-08df5ce1f977
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|19092799006|7416014|1800799024|376014|366016|18002099003|22082099003|10067099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: ahZ/CXdRTq5PPU0dSUUjBW03hNXNCLhdjQQvgeJy9ydDml0Oz0ce03AI4VCK6+93PiLoqLBhVGzWK0TjgZJ2tPOCV10wiIIT6pdjiZboNF2q5DAsyks2dduslS7VDitvUtTLCB3TVHl+rMC7/5PRJoHz8+AgTMUWBu3tDJ8dm805KHUotzeD4qNb0Op6lFdbNzY/L6l9DVHkL4VtGexQGcU07Q0OwvJj2+C3zCy+PCCPojAVequXAEJOuPwI2+QIIsnZ/kOkLEqu3oRIIxNqI0rzPsNLBOZxz20SYKZtTh1PaKGdlQiJlQ4/ABiENSQvifcLCUq45Bs5R+BPRxy8cyMO7i1RbP+MRmDW/oUA6q1VJy0JyOLoouVHAl5vis/Zmoz5nPh53SInK13z8rAyeGUyLd3WZudSdbVT0nZ9UpxekXCFChUToRp4nNQHghJgadck8Msr2Cbsc6YVq5gfy+vuj1Sy750ToiuYBpuB97SDStAsmpgmcMRtrL/Mezmy//X82jvcEqvRJD1e1CYywQLBCYdA7Yk2A+wQZdXE+clPGN3eRhshvVJqBjufBa5gNd5ldZ+kcfwlO6mD0OTSlrNTRQQJN/aRpqTj0koB39Qf3kwRDLcE3Zkwyw4Ir/n3e6paS+Kla64LzvQnBvz0v6dMeq2JeRkcoP7N0MxDFJw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(19092799006)(7416014)(1800799024)(376014)(366016)(18002099003)(22082099003)(10067099003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?b21Fywpn/IbPgp9RYNBObludCVtBFXRgqcAUCCkmNbY8b7ytQcal9l7rw4MO?=
 =?us-ascii?Q?dIyfDflvXxO+U6hJb8Llygj69nO2d9t0fS41Ejvqsv9A/6qTV8T6qJ7lrJne?=
 =?us-ascii?Q?3+dyT9KSgkQZoE4N0ui+zC9p2HjKUIra5e72l2zgT7dwsJjM/bvDBkuKr6J1?=
 =?us-ascii?Q?ptI/pYV3UnXRBKc7jrdLVTxplvqG+AcaehGvy3QWdjuxNd4keRiD2RaV/EAT?=
 =?us-ascii?Q?gOE6o2lXqJlrgBEgQwwHRtNfHSBL2p31bLj03i1IJcqzMoF23TEe+khP0BLR?=
 =?us-ascii?Q?rJfQeFqGT1OUhNM1jPdpayaoFazatc0NgXuNdScx3l90iLc+SJKQ3o1GGc50?=
 =?us-ascii?Q?3dmJ0UX366UGch8g4juaAcNqMjtRBg3oxNhBt9cEkhuOJbCGUg0yMBnB4dba?=
 =?us-ascii?Q?/s+q0kgaJv5gymVZ2htjmygpk6BEeKww141JuqK5U+Woe5QH/j2mSEuMIlPx?=
 =?us-ascii?Q?dh0eBldxEz9IC3kPaYAb87uowtjAq08U+yQBSKjRzGj6llh8UI4vrrVpUSIl?=
 =?us-ascii?Q?VOYeNYmAz7dY3BllwP5vTNhXWUbpof3OTVtBwbPHTr4wjXeebcbpARi+RWay?=
 =?us-ascii?Q?peyCw9150q7jVUQstib6VMqAIEinjS9DTG5rOivveu2Gho2e0CAevOT4DtMh?=
 =?us-ascii?Q?e4fDna68ZGW4uDRafQZKqw2QBNr1zi+de1lM7OcB2IQbi0L1HOI6iZXxTdy6?=
 =?us-ascii?Q?fWco8PhPnWCAAtiK6n/kO9Z/if+HbMQC2D1rxuh8NK+Jdz+v2zINAmGQD1tg?=
 =?us-ascii?Q?4joWWbWWvGKHhiqBSt3cp2eKBI1d/DJuxTuoLvyEZlDxa6nbrzpggrc6WJg0?=
 =?us-ascii?Q?k7yDn/dF0U9iYyj2BJ/W3fv+LcJ/l7LmcHe4f6eGo2M6U1D+e0R03agwRh/W?=
 =?us-ascii?Q?Lj7FZC+klh4MOkTfKbVyqK18Q8mOK4e5e9jd4mlmTbzr6oikas6/VULHLNsF?=
 =?us-ascii?Q?aSsN7HEStm0yclRGQI1G96/HwE934ThlOqkbqKC32gwuiBUANSTeduyGKuEE?=
 =?us-ascii?Q?Rch2XFebZ4iaUQN8E9SInGlW+zmonPjo9Qee3zOPbUm2xK+8w9ngsGlC3nGS?=
 =?us-ascii?Q?yFHRYkJx9OMKkk/+JkAHH3+Lpzl/EPhYP6c/Eh5/oFWocwRU9B1vI+9seBow?=
 =?us-ascii?Q?2fFTqJtMBjT6OwaBfdONGH6MMBLJS9hcIHY/XFnYXlTZ4fAy+Kqr8OqoDpFH?=
 =?us-ascii?Q?9I/CGEqlgOSFWTudjBcP/YeroJwhvs8Ia0iJJo0RZ0MOOnmwLRuAVQNDFchK?=
 =?us-ascii?Q?m0s8fOC1NBSliw54N99afNb5jpJWfrbMTuDMMovkD27nR9bkm9k8AYAiP6Bi?=
 =?us-ascii?Q?B8YLqxQr1oaFw88m+DQmS9dfryxCysiOUcioMWN4MUpibsoIvOcj1/6EBmUS?=
 =?us-ascii?Q?QXf2SHHHZ9htOI6vfGpDWYWgu5Cgb/xvVH/mjzaIa+8oollF7MfCamwB0yLz?=
 =?us-ascii?Q?XXFQ0GR0fZCf2v1RsT558EBm6zhIfD7zXR1yI7wDhi0T7vejKSS5gZYvYRtJ?=
 =?us-ascii?Q?kGhP7y5VeyI5aQh2STKUXvYY9hDIfkvVFdXs2kicvsgxSsgEh7pF7dKsMMSl?=
 =?us-ascii?Q?oMfKahNBdVLfE61sOKuCFlqb6vXGFE0WN+skE5OkFVjrWhg+EkBp6mEVci57?=
 =?us-ascii?Q?nIrCk8iOeqUtj7xOERUyqRd+1QzvZlFWf5Y7tpy2LgcCAn5JiI2SfVUy2/tu?=
 =?us-ascii?Q?2Z83zEY6iGfsOkWeZv9ygNnK+VR+cLPISnrMfOvfsZHbzn3PyebPPbjT6phJ?=
 =?us-ascii?Q?/mMs+d0dUw=3D=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a86d2308-5ed9-45b8-6054-08df5ce1f977
X-MS-Exchange-CrossTenant-AuthSource: DU4PR04MB12327.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:36:13.3436 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: H+rohXK4eSmvsc0ydVw2iWOFD/sfPqnqiRkZ4VlWszBEfcjZ35y9K6DS7WRK1B9t6ZI4uxRxNfCsvvwih1GxXA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB11505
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

On Thu, Dec 17, 2026 at 03:21:26PM +0100, Luca Ceresoli wrote:
> Use dev_err_probe() to log an error and return in a way simpler way, while
> saving the error message in case of probe deferral.
> 
> Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

Reviewed-by: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>

-- 
Thanks,
Laurentiu
