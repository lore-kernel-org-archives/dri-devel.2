Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF30D606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 03:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=iwxzfL9K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2535610E26E;
	Mon, 28 Dec 2026 03:20:59 +0000 (UTC)
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazon11011068.outbound.protection.outlook.com
 [40.107.130.68])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 62B5C10E26E
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 03:20:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=opMAviMfIQ38l7vvtrL/z4kzJIa0Kce2kHupiCSo9ScNKpNxomHlecvypbjKvelTUpxmleg/2DkxaM1w80teQ0wgLYr7leL1yNVu/uBjKSh55jfaSkPWvpjwdtV7y5y7oQP4Hr9BAwsuD2T+0bLpj0L7uZm1WGdFHM6XUpDOF6aKzEsLzY2mU2slo1mrx6mmCOhoAJeRaS9Iz15CxXayktzHafJx/rQ8SSZCly4f9/y3JHik/W3BB2t5ao5XRoxzexR6X70hv08uvK500Wfl1b+KCcYoVuTs5RnISg1hhneICTYS2bnAyUp0z2y31dRFJ5IZj080t0FUzYTQB4pndA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2k951z5/5XmGtLLwbcq3vApWOqmJs7Lqeb2hkyhfyMM=;
 b=I2MHu0e9Ro2WyC/2ZSJJLCVhli73UkixFXntzjwYfhk3MGhdbACkPGm/+F9zdbiLujhMtEJN5ph0gR3EHpgLWDRWTxuZXTlWtb4847NCViOGoNNJgk2vljjngALB1R01XuxgPMhuKaIBXZKRCKuCaZsOdtX0jKLIOlShZ80sYs83uBCcw/lMBVu2H2sKEvHDkrn9xvdqpQp2IznG3O/fSGx0V6VbUfn2MiweiyTj16jYQR6bQEegjUyRHhlRAhJktdLtDu+2fZQj9tuvrlGD89awBtXWGepKGD1O1Rs2fPIj8IZS2wo8VYGUKL5YNSetrnG9qk1jUIemLn0IdkkyIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2k951z5/5XmGtLLwbcq3vApWOqmJs7Lqeb2hkyhfyMM=;
 b=iwxzfL9KTD4xCcAAaSEzVcOLsGRgIPGvJGYgzneQacmIVjBP+Og4KzmZFw0hyhFWi9K0+ZcZI7Qavd/2x5dNY8BwE555dl3zlSVM+x+67uaqkztzQJwGg0q/XQyj56iSdclY3dV+QlZk7Xp8r31XIZoqbK3DTnmTwtiR2pC9BSG34k659Iz0N3BNiKUQ15mZfCtdVFaMcgIVo4rs1sX+Ek+f5+a1WVJSg+hzU5bHPrpRdZ8ZZAv4HebT12ziSVfKp05rcv1SOfOpVCzxqZzR9k05sJ94vphj+zuiO1D6QUp8LqR5oB1WE4m0JrNjESHJB782thjS1JA5Z2MVZ84lHg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from MI9PR04MB350878.eurprd04.prod.outlook.com (2603:10a6:290:c0::7)
 by VI2PR04MB10287.eurprd04.prod.outlook.com with HTTP via P2P;
 Mon, 28 Dec 2026 03:20:48 +0000
Received: from MI9PR04MB350878.eurprd04.prod.outlook.com
 ([fe80::8537:1cdd:6c49:6151]) by MI9PR04MB350878.eurprd04.prod.outlook.com
 ([fe80::8537:1cdd:6c49:6151%4]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 03:20:48 +0000
Date: Mon, 28 Dec 2026 11:22:37 +0800
From: Liu Ying <victor.liu@nxp.com>
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 =?iso-8859-1?Q?N=EDcolas_F=2E_R=2E_A=2E?= Prado <nfraprado@collabora.com>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>,
 Manikandan Muralidharan <manikandan.m@microchip.com>,
 Dharma Balasubiramani <dharma.b@microchip.com>,
 Hari Prasath Gujulan Elango <hari.prasathge@microchip.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Douglas Anderson <dianders@chromium.org>, Hui Pu <Hui.Pu@gehealthcare.com>,
 Ian Ray <ian.ray@gehealthcare.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 06/23] drm/bridge: imx8*-ldb: stop using
 devm_drm_of_get_bridge(), handle bridge refcounting
Message-ID: <azHV_SvRPlRBGP-R@raspi>
References: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-0-ef065e26b301@bootlin.com>
 <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-6-ef065e26b301@bootlin.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-6-ef065e26b301@bootlin.com>
X-ClientProxiedBy: SI6PR03CA0015.apcprd03.prod.outlook.com
 (2603:1096:4:285::19) To MI9PR04MB350878.eurprd04.prod.outlook.com
 (2603:10a6:290:c0::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI9PR04MB350878:EE_|VI2PR04MB10287:EE_
X-MS-PublicTrafficType: Email
client-request-id: 353032a7-f991-4f54-b9de-9a1ccec283e2
request-id: 58f2ef18-be3f-46b4-813e-08df6491913e
X-MS-Office365-Filtering-Correlation-Id: 58f2ef18-be3f-46b4-813e-08df6491913e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|261223233116899003|19092799006|366016|23010399003|1800799024|11063799006|56012099006|4143699003|22082099003|18002099003|261021123027099003|261026121527099003|261102123227099003|261021121427099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: E7qJoVqZssVCkxoILfd2dVozlemV4mAaLusUbBi+R1oANk/W9i1/S7Fsh7uNhFcE8X3cBYns/O7vNOab2jk/b88qdFvE/40N2etax4+lIMJX77ib7f7Agjxa7BKhN10jv+Xt4kMNnPL5laYWsc05pYNMdppObVNrzywwBCvlHoNKHbPxAxkPrqV6h9uE2h+H9/bH0uTXMM72DsAD1/vsD16X1OpbFzGinpw/51QVYXLCnPyM0JXsjnwqxNh3Qnu6rNPlSGQYdyeQqFtFYAKYpZREKELwsqvSJxT8MYxTvbja3Onl/rJz1lD0hY2+m4km9RrfoBmEozMm4yHhRFvZwkBs654lHALJ/wIVemoZyMr6tZjeZPm3ZAy0JtYJRy/M+thM1ljEWcdYAA8HDbA5olca3bqdByUQj0BsH67Au7us/vcmR6+GQhHFz1qwYvWnF8drmYBlh4Evoashrup/KNkiKp+vgGGezE5qd5c93HpSY73qHNa8Mnrfo4SwkvDetGQ/YReEbyHdhVCHOt38LfBxlL/sGGQdtJ2kcgioSUu5lnP5tViTRHViqAG2xA9rLRIFAMhXJy2g+bvM+wVqZihWuU0SStVf7TC1j/Fl7atDinZYkyf2kdz4kaRe/WJjYyicfjzFpdDLZ3/2PFjxS/V1Y6obUEqgYmetZXJoft8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(261223233116899003)(19092799006)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(4143699003)(22082099003)(18002099003)(261021123027099003)(261026121527099003)(261102123227099003)(261021121427099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?DkiuyjgbIY5QUtvjZ80FL5+7HCA1yOFUwZ3FnoYvfJ1JwM2gHGRCysx2V4aL?=
 =?us-ascii?Q?iQAW1TdH+8cvIGY69E/CQDYJN7r5TSnWcTomPGf93yPRbSDz71Juh3GQ1fVD?=
 =?us-ascii?Q?ZtkxMdSjlohUIXR5pJmEqQ9p1S9449cxpFmqcPBAP+lXZRv7oA54+xpKZZck?=
 =?us-ascii?Q?OcUhBS4RqPMr1e4aqvIdAknvXc6gfv9B1eP6VD9+0YrMHNvli40Eq7JoJ3+q?=
 =?us-ascii?Q?dDJCQEVN0ik/cQpVsHPXszcrKA/F1ulr5tDq+UlB7t0V3kgpLuHds3M+N6S0?=
 =?us-ascii?Q?9ig8OKJvUuHNq22/Z/rrMLL5u0qP8sw1yTYKXoL2m/SHgxdYLulTQlwDR0yJ?=
 =?us-ascii?Q?Bl68z6mSMESXf4jLflasdpqcM2EUmw17zZ3e/hHfk+B6ouO9cCUUuhJ2OhEi?=
 =?us-ascii?Q?yDgYvl7XxOKLSwP9D+i+hCI07/GvNZfE1F4ztt1Buvl20lkOntgASLfYBObW?=
 =?us-ascii?Q?RzYKSuv8TmKqoZc5MQ8k9w50WFGBLqghZxqSuF7hkzFD64qGj6S7Qq+lwjHk?=
 =?us-ascii?Q?eFeb5HqDwavpSFReMabdGTO9l4XNsWR2amqHrTze1kOPIDn4pbpBI5Emh4oX?=
 =?us-ascii?Q?eXHR1k9S425YeN5HGU3XgX8QnbdtdqHbaXKU4AlQP6LBlObp8yKZzN13e1MS?=
 =?us-ascii?Q?dhJ/0XzVo6HvMcso/ZKqMiI+Viw93R+R31d69w3JUkjk/lKnn5nnnpjiY21E?=
 =?us-ascii?Q?qViCYBNJQ9zrotiEI957j2LOYD6ClAeVTq/UaC86GMMx4Cr8vKLfQu6Q/ws0?=
 =?us-ascii?Q?Fe3pkHgkPzWPb/gyhW+7sCuE3A/LTV9NMOOGVLc1RlaySi7z3JVQK4wEiFfk?=
 =?us-ascii?Q?/mpyIBPRd9aLEkI5O3Tb522+LFv2kGjpXhdqvjfcJ6Peux6N8lHoId26Flqb?=
 =?us-ascii?Q?1sfY9fgg0KLCYck0WkNMBOF7Cr2VgL06IW937XRZGH8GubOaCNMbLSIJjzoC?=
 =?us-ascii?Q?yYK9w6YZfC0oHLid2Wd8tVnlXcF8r/6VggOPxN98o9Q/C934vUqav042Fmo/?=
 =?us-ascii?Q?EbSlu6urj13avhbXBsUBpSjcsPVnS+esxYVEKqcsYbqLZkFUxUPe1HUtg4In?=
 =?us-ascii?Q?6MrkztyqbC7lC+8cBm9e08HKVE2aZG2iY/asoDH4L6J8T1+T5yANKD6sCYH3?=
 =?us-ascii?Q?/+ZB5yQvd/n8FwEoZRKnAXYnPw219K9IowLi/eLz4q9xfvTsVWyvg2LOhI/B?=
 =?us-ascii?Q?/ojpT1LPXeyUGI9BZx3PZCFptRjjTg2l6I8o4TfECfiV8ivucMleIIozICLY?=
 =?us-ascii?Q?It036bVRdO5Znqbp3k/PUWWFzq8Zuv7Nom3xewQAoP2HDKhsOdvJgqUNhQUO?=
 =?us-ascii?Q?DAACvn2tKFyrS90EQKJiL3iiKvdJHgmzM5xhunRGHwSQz4TTg8T0+b4ZsVsh?=
 =?us-ascii?Q?xJ1r+Y1mKnBbTWOPEOLKy81IGfLc4k5xwesBBhKPRrqPoRa/TYhPexcoZHIX?=
 =?us-ascii?Q?XdMW7z0s6xfhNuGqgRqIr9MKjM/yUdcbcGcgICRTgL0AkCUA9FYJ/qJxAyqZ?=
 =?us-ascii?Q?aRhe/EYlGyhoOyh2G/XA0sL3TTT413S67WSda7XM+FdJ2Gsiy4MdPl+3jvpq?=
 =?us-ascii?Q?WDE2XHBZ0/EiLjs/SR9Cqj3N60BciVwfrL3yNscpv3gQ4lQPeH5ePgje+Q4G?=
 =?us-ascii?Q?A4P4jdFEUAU9cp2Mr2mbICTwU4I7rIuVoNhuZqgsgJj+zurVrp1s6L+ZFEut?=
 =?us-ascii?Q?MzxY7btV424p4l7prolvjQ1keV1JxQ3wrsJyeLgkvQmEi7fb9J1SqBUHadPk?=
 =?us-ascii?Q?WwpZOuOswA=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 58f2ef18-be3f-46b4-813e-08df6491913e
X-MS-Exchange-CrossTenant-AuthSource: MI9PR04MB350878.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 03:20:48.1952 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nUK+dtL3y5c1s++ejF8cOIi5AFD4BAhg2ZisMcUSSjnNXmIksIr0RbSWNs5j76Wu4WwZRHPUvuVYxyPhvVaMVA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB10287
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 03:21:25PM +0100, Luca Ceresoli wrote:
> devm_drm_of_get_bridge() is deprecated and does not get a reference to the
> returned bridge. Switch to of_drm_get_bridge_by_endpoint() and ensure the
> returned bridge is put by using bridge.next_bridge.
> 
> Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
> ---
>  drivers/gpu/drm/bridge/imx/imx-ldb-helper.c | 13 ++++++++-----
>  drivers/gpu/drm/bridge/imx/imx-ldb-helper.h |  1 -
>  2 files changed, 8 insertions(+), 6 deletions(-)

Reviewed-by: Liu Ying <victor.liu@nxp.com>

-- 
Regards,
Liu Ying
