Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C73D606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:38:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=NwA2kZLM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CB83F10E9E8;
	Fri, 18 Dec 2026 08:38:36 +0000 (UTC)
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazon11013017.outbound.protection.outlook.com [52.101.72.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A501E10E9E8
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:38:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g+vss4PZJwYx+M1pbmyErZepoGYD3z91kjo+Gdo+IPRJEJpsLkBJ1hQS1eVZuKIh2rFOs4nvQYmWl+2wk7QxnWcmDd0g26zY0GuQM2BfxR134M7pxaYcZnXeHMqqLuwKJrUecPAqn1sFcvZcDzyKrVUw/V/8w2E1hy2xuby2hHKqIJaAGw4MH8qemZMMmVxGi6OP/6R4D8ic7O/ilEMcj43kZ/Qlamy6+kR6ZqAhOCuwOgw+5wXFxBmkNAlv4eEnepy81qdmvzI7X4y+u6SlrzhvDyT9MrXh6D4h62mLJxjK2wcp1M21Xndg1CPpwBm84LHVElry415/rA4FW8WcuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F9EP+FYPDP/V3Pq3cR2ceNNVpUeqGkrTuSGpaGz3xPY=;
 b=riqUM4sokgtdXrODrBNP0iY/ahAQ/dGshZA4OSKDWcKEjavPzkLhyXgzw3fjiVhVl20/KmAkRqH8XPcXWE49yZjgUkB+Tu26KPgEMLIPRSgQKxmYrMTbYWrwjxlv8vzed9u5Y30o1959fpDR4I62mv3TauvyK+lXVYxJ39PmWnRK3gAZ5e6EDVJ4uoPp9GghPTp0N8Tb2zhlWnk6DJRrK7WkZ5Dwz22OcfN5IoYU7Y1msTP1TYXlMAVlFpMNNUWwn8DdYhde0FHipQyuxNJG+Y/Fz7fAm65jIFW6lvuOm4/UEOqTwxDptoq3hZxpbrXn78J2nvArbf9kTripGi8Qlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F9EP+FYPDP/V3Pq3cR2ceNNVpUeqGkrTuSGpaGz3xPY=;
 b=NwA2kZLMVLjRVRWW2EUGFG2P7HGpm9I1GjXLoKZ7BYggfuiN1qAxiE1o66UImhcJJwWUAhihz8AEsk+3kPEtItHW4QjZjZSdpxoFStkHBxPuzO2bcyNfBUq/R27fC4z5j5xGbhF2N5oCHWUcKH2KQjz5AdzgKZW3sTcBT3RJDTScND5FZmvcje/ffRPjiezedfm/7pDSwYr29h+LAdSZxRK9g3EKzZa5FI5Whkwp/XFVTpvo80iD+0hmHHqmKejbJBdYex9DDVDwNxm5f9Qsk19MN+ED/jAL+WgJhiD6+QGPs3A60LkBu/d26uPMhFiQy9Ygbmv9LrEBbo/1MCFZbw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DU4PR04MB12327.eurprd04.prod.outlook.com (2603:10a6:10:631::12)
 by AM9PR04MB8538.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 18 Dec 2026 08:38:25 +0000
Received: from DU4PR04MB12327.eurprd04.prod.outlook.com
 ([fe80::7dca:7a16:4167:a139]) by DU4PR04MB12327.eurprd04.prod.outlook.com
 ([fe80::7dca:7a16:4167:a139%7]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 08:38:25 +0000
Date: Fri, 18 Dec 2026 10:38:20 +0200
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
Subject: Re: [PATCH 08/23] drm/bridge: imx93-pdfc: stop using
 devm_drm_of_get_bridge(), handle bridge refcounting
Message-ID: <ayTw3Iw9nHnHz4pl@vm>
References: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-0-ef065e26b301@bootlin.com>
 <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-8-ef065e26b301@bootlin.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-8-ef065e26b301@bootlin.com>
X-ClientProxiedBy: FR4P281CA0157.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ba::12) To DU4PR04MB12327.eurprd04.prod.outlook.com
 (2603:10a6:10:631::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: DU4PR04MB12327:EE_|AM9PR04MB8538:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1d2f6208-a6fc-4dca-a779-edff957f4dea
request-id: 64410886-29aa-41da-df18-08df5ce24858
X-MS-Office365-Filtering-Correlation-Id: 64410886-29aa-41da-df18-08df5ce24858
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|7416014|376014|19092799006|23010399003|366016|261026121527099003|18002099003|22082099003|56012099006|261009223027099003|10067099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: f1+yJmgPCm3hPjCbtip7jEkZnUUm16fg+3xdTsb3/3f5BXMHpVwON2ozI99YUCTnmhhzLQ6R9IxtEScI6hejnr3JCILcXXcDzieXgBmOR+gaJ/UTDiIRlrS24EURzK1hQwIfR1Dn3BVvrvW+PhjfbVyqhPS7w8DPq7iHByh8qbcOLvTkC0BuoWFihNuEPAzi3jOskzvPk/fyV3KvN6VcMucfF+G2xtyyHOTvcIiRsmL8kP+1vBONFOGL3Us6F0SnJFZe/Q2h1eblopredgb59raUMW1Ik6ksnxjM4eZdXoMbZ/hvo2QZSaTMamBZNA8ui+nycGyAO9WnDLNdCBrcwkOV/vIF3Q7VTeQDWMNDCyp3BUyC68vAbXzcNP/c24Yc/5Qm3RzSDXQxo9LloDxH6aEn2puL56m42TcO3OJanUNWLOK72R4UQ+ToNe4bt4FvYcAL+AypOLb7GLu2Ar2GGXsaD/qb7hgjsWqhdBnaQVNXCqkRbrB4SPT6nG6b4svg6Vgd1wrcAk3j32IIeFhGGCDzxeLn3I/NVRKl6zf1LwAyQJsdy1Blr3cMNdSGLCkSo/nghC+akvysRi+ZGQtBEhBZR0tTaYhdHHvOhWI1pXdrw3Rp9Dh5RuV8upbTzJeVWa2DSM0JIwcMYvy6iT0o1n+0LGDrJ7rz8QFTIVCNlmw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(7416014)(376014)(19092799006)(23010399003)(366016)(261026121527099003)(18002099003)(22082099003)(56012099006)(261009223027099003)(10067099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?6vatWyYlIOq/8zMgDRAScvuQ2HlXytfnxjase5+1ZdmaF0ZpqGEJSkkmn5zq?=
 =?us-ascii?Q?aVVByNsk85tIU9GRNLkb4osgtAfyFGpSxCyAgLxZ2XfmZcH0Hgy7QMuUu26H?=
 =?us-ascii?Q?Je+W02oNzBMVGENXBZXA7ofnZFZ6f2vi5+61TFdCgyqoQTcFIkBzUdqW5SKr?=
 =?us-ascii?Q?mT3PU2EedszAXJFoWos4gmUYVclWvKANIl9iomGX8v2ZwP9a1ZRZ1YWkr8KN?=
 =?us-ascii?Q?Fw+yq5rYmOS5qH4Y+5jx/FEFN48z2W8O0bZCGNTH2lfUrkokotBxbTbr7Vzc?=
 =?us-ascii?Q?8HIIvIRQvF6J7z7zFT7aBo4C954l6tsDbKuZXPzrc5w2Z3OnnPfechc0Gsp3?=
 =?us-ascii?Q?lHhGHUZQpwlvheQAV+Nw+9APRmDCyO4BihZyQEtk2BHugpDhrwh+AWfspbqY?=
 =?us-ascii?Q?oPhnPMGet/WY5UZK1WOn5TiwMhcrjLZxpbhZwflEpFhyCSwXqoaMH95Exsf3?=
 =?us-ascii?Q?O0UeUbETQCDZsWLDPWZqhPOQe1cIfMzvxS5jSQ0IsW7IZHG3C6NbfljNT7lQ?=
 =?us-ascii?Q?y49BeIefIU/6iK2R6BMXu7LeYEmilgsO1yCK+5yY5fWKS2sqvAQNXSTIJDTh?=
 =?us-ascii?Q?tQYoo3XSFELv32xPLSuRW3ssz7EQQOKAbkldMDyDVvlyf+p2dOSp+QqqzHgv?=
 =?us-ascii?Q?NF0A185CDSIBrrTswZ5WJ3SqSjyonKdospOo5XKXo+uuJGV5h/OjgZV7NnAY?=
 =?us-ascii?Q?S2HOr3wXMvKRHiDu396vUT3Vjtfh91bwnHhwIS2SCFAh683I0r/A3dvS2K49?=
 =?us-ascii?Q?8Q+oMduetmYYZXzL7DJoPa2c6aTfSqycb+np9F/mjq6iC87eZBcW3lLKJMJp?=
 =?us-ascii?Q?y8BqmPkLJt+XYQmharj+qJBnnSLGrm65wG0m8g90lEP4dTKrKbA/j6njN4GO?=
 =?us-ascii?Q?SbOKPs6bJTaJmxPFMP47A7p4AgEMuuQqIOyybDyW4p+aqn/zuv7+YU4QHoY0?=
 =?us-ascii?Q?DSFM3OObTJIB049ig8GFfEQBO8ksYHLw9xFzk9eY28ogrcPgVuOC6iy6CfGe?=
 =?us-ascii?Q?Don/8xE5JWm2RZiMVC+kB230wwikANkzSAFkC00vZhF+A1sUqd8QqkMjQk+z?=
 =?us-ascii?Q?uiXR0Sgh8vWkeCo4CAqkYpVrfEdT7p5uqb2TB5cIpoOGwrJXl/jp0OYTO+Je?=
 =?us-ascii?Q?nadO8g27oku6xeOEJCnAJ59/5NwjVRBwRoukWf69Hb9vpkRddxwTS5iIpOPQ?=
 =?us-ascii?Q?J9lmxOKew3I1YHqwjNTix7sN3zfRw5KbjknuyA9q67Ku6SiXIXUXdTwZpcEE?=
 =?us-ascii?Q?BqbhY2K9B8YHs2dqI6opyhpvzhW+lWqRffhxkPjlHmzFQwLLKyVOFszmIEad?=
 =?us-ascii?Q?y5fZdlKWxo2aKHFXUeKaOUsbm23Yu/pnjETkXko7ky6p10+gO2+wXCDB8CE5?=
 =?us-ascii?Q?zcrtLkNX+msWcP2zMByrGHLp5FUF5dqC/TsS51nCWrYT8jkIT61JIKXUhn0v?=
 =?us-ascii?Q?51oOXRXOxshZrCeDmeWnb0w95LdXncHfE9ta9ATId7pmFh4i+jb9ThMFze4L?=
 =?us-ascii?Q?J48HpRO62gz7X92+4ndf/gVnmLa+84yHkfMwty33trZDbwSWnGGmuVR+kUNa?=
 =?us-ascii?Q?nKCOt4i6rDv0jmtfgSG/CrXcY1dyFmsYqM0jTqOvvjl02ZAblAn+6W89JsSK?=
 =?us-ascii?Q?fmcDqijjQ+suv5SVftBhbGCra5onvnj79L+R4hByzyA+gQM49hHAYQfzcGCn?=
 =?us-ascii?Q?12B6xg9L7beHrZwaxGRmICcKH/uO9bQ0mymLGrn7RP/A5LgyHFipSJPGlEpO?=
 =?us-ascii?Q?qGR9S+h/qA=3D=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 64410886-29aa-41da-df18-08df5ce24858
X-MS-Exchange-CrossTenant-AuthSource: DU4PR04MB12327.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:38:25.7446 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RHdY5D2RhQQHoe3rMkWEzkVCSeL3ZKaP63G2BrmiGesFp5DfAWL5V5LY2ubhTLt3HDjqciC7mqHdYfZloIGQFQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8538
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

On Thu, Dec 17, 2026 at 03:21:27PM +0100, Luca Ceresoli wrote:
> devm_drm_of_get_bridge() is deprecated and does not get a reference to the
> returned bridge. Switch to of_drm_get_bridge_by_endpoint(), which allows
> avoiding the short window where the returned bridge is not refcounted.
> 
> Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

Reviewed-by: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>

-- 
Thanks,
Laurentiu
