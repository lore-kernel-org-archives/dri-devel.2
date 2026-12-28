Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22A63606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 03:23:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=mo61LqF6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 863B610E3C4;
	Mon, 28 Dec 2026 03:23:27 +0000 (UTC)
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazon11011052.outbound.protection.outlook.com
 [40.107.130.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 02CA310E3D5
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 03:23:21 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C+LfY4jfnS/Zhwa6D+1K4pWNo055QjGRT9ucl3RaZcTnNhJ+xrZuCA01bCXTXB8msCfDdovFdlAofHW+gH+uDy1SjliBn4udf9blUItTvAy4cyrfee3BT8KKtMRoC9bbGyoMNdiDVNZ501mP6jOAlnb3eE61PrE5JkgH860yAFasHnxxqgmT2XnIK3jun7mbcnzFr9Z2BTXP6gYglLwwniGdqka6CN5sk+bCfAmRLN18Yboupvro89fwO1Lv13HCfTKd1Q3d0KcLk03g59ZyFy3L/YxAJ5hjvE8BTrUf/dtEmITowp4TjGzNNryyK6em08ygRUBcTry56mqynAO5Vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dEF+YsrnOvV3d9GTNuBvevEazxfa4Q635hkaZ/SNGKc=;
 b=O1WerAYFbm+YgbfCBj1QR1i4mkWJBa1+BCZqXzOEg0o9tqNctp3jdPzq0/omZLLwUg82KKkUzmj3fe9wGbIVIkglGprEgPAgodQ+tg9wIfbnL2KvUgU9bDzzWCeHqXM3MUkmJkL9lfSY6A5G3PdTJA7NMRG5fMsUNQwC+6+3zMTMO4gFndpKWGEQjYT4ppcBbICDWPr14grFf6bxn1qxizDjwR/owK3L2PkNjVixOBk70ddEmlFRn2KVNRYXl0THsXJNzjSI+qrNi6+reuxvLb8uJIQ14jSUNZWezKjfQTwE7Q9z0SEM8kCwFZgt5ELXT3oRxGR2dQVnEpwXurk5Pw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dEF+YsrnOvV3d9GTNuBvevEazxfa4Q635hkaZ/SNGKc=;
 b=mo61LqF6XQ7pkYWXixDaXQ8K69f1+0oot0U8mE8AlwMQ/LMMkmWkihWfEqRVBOA+EuiaVrOc+0NfvpNz1+audpmHY0S/70cYMNlWy/pqJQ3fVGE9iE8bzoiiPh59lqq8lm1upe+ZRkYY8fRgZ5r1v5dJp/It4H68wfzeYJ6/rcYNB+5E2cfdt8xUO0oIm7rPT5q3YTDaXK5v9qULlXcJzMpuZurkmDllgOxaNSbtSneLgnMQV04d9//CIBOZx/DYOF6OlJtewd5Zx3KwaceAG9XLuqN+H1RtIPUJ6o9Q3HojqZW4HZC+yWqBptjq0LQnsmt2p6MmVTZbuvNtB2fjOA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from MI9PR04MB350878.eurprd04.prod.outlook.com (2603:10a6:290:c0::7)
 by GVXPR04MB10047.eurprd04.prod.outlook.com with HTTP via P2P;
 Mon, 28 Dec 2026 03:23:15 +0000
Received: from MI9PR04MB350878.eurprd04.prod.outlook.com
 ([fe80::8537:1cdd:6c49:6151]) by MI9PR04MB350878.eurprd04.prod.outlook.com
 ([fe80::8537:1cdd:6c49:6151%4]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 03:23:15 +0000
Date: Mon, 28 Dec 2026 11:25:03 +0800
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
Subject: Re: [PATCH 08/23] drm/bridge: imx93-pdfc: stop using
 devm_drm_of_get_bridge(), handle bridge refcounting
Message-ID: <azHWj-PLSIbKBlLG@raspi>
References: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-0-ef065e26b301@bootlin.com>
 <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-8-ef065e26b301@bootlin.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-8-ef065e26b301@bootlin.com>
X-ClientProxiedBy: SG2PR01CA0197.apcprd01.prod.exchangelabs.com
 (2603:1096:4:189::8) To MI9PR04MB350878.eurprd04.prod.outlook.com
 (2603:10a6:290:c0::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI9PR04MB350878:EE_|GVXPR04MB10047:EE_
X-MS-PublicTrafficType: Email
client-request-id: a4db497e-b441-4450-bd63-e54db9261cd1
request-id: 297eb36b-7ac5-4bd6-f4de-08df6491e8cf
X-MS-Office365-Filtering-Correlation-Id: 297eb36b-7ac5-4bd6-f4de-08df6491e8cf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|19092799006|7416014|376014|261223233116899003|23010399003|366016|1800799024|11063799006|4143699003|56012099006|261009223027099003|18002099003|22082099003|261102123227099003|261021123027099003|261021121427099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: K90IrSbnUUCDRNVbHpkv5SHsf4av2173hXgfQc+lFcfSV8lq11wcEmIgj+dwI6kMZGaeMj1djngNWY2XUQFamsaZeTzKBoth0ojvZvAuxOVi84QZMZrOaPE1p2z65RGF6w8VrQq56GQ8pbnjTbGwVRbVpuIRLXuoAeF4PpwONuWFMxPROaSpkv/Osj7o419LL0nQaMArAFJdJX19O0ZtGVZ87R+JYi2yFVxGGlNCRzTqqt6+TtQujJ35RucuVe7/efk/FV3r5L7tDA2ncIk/EvIt3Qnu6Xuve1dKmNIkx/ViO+G+uSXM+VIN48WvAW1HzD3rw+VLlJ96ATLp4k7yaNv2elZkaIzpGWOlgylafOFQnjBRlgQMxBs9+au9lMLEol3lPuSIhvn0bNNmGBQJ1D7JnGcKFqEnTP0UGuZD1E8ms8xszxESIeIJtcJUM47WIxH+xFtR8IvGWc4sC2r0cet03EYhNESx98WCM4GHVy+eMEWjCwvmneQIOP6A1lxH/X25Fs3NIzxDQAbNmpXxWioUH/kH+hSRFxpplTq4QRzRTAx8kvNXAUdBiRl4XpBvMYAoEZ73hYG54ATHNXVqqQie76aZ9UcK00+6IzDCsqPwCS2UEXN1ces82w0GFd7HLbymIlgAx94pEpLCTR4iE47meFYzs9UMYufw1ULckCM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(7416014)(376014)(261223233116899003)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(56012099006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?XHkX4muU+rehhe2i7w6RUIAUmOL4iApR8Q8FOeLygU+JW1a94RWKZxomyXcU?=
 =?us-ascii?Q?ty5Twpuc0xYgg0NEUC2vqGSIOW3n56Z5kCowMS+R5EomuRGMz6DeQh3Te1U2?=
 =?us-ascii?Q?/yUQzOtBv+2h7hNnVXPeWkjb8bCF3O2F2eH9BDo56OORTd1CqJblLCrzCwQT?=
 =?us-ascii?Q?N5zDNgZMHD4OvjvXJDIntiujLna9UbvH48kDUhg3YokJ3H2UXTW/v+jkz0xT?=
 =?us-ascii?Q?NO57mVqbCygZ1HV+bnXGM2f3RcOaQUq8VHWFJ2aoBRbvjVP0/C1V6Prxtnk7?=
 =?us-ascii?Q?/XhtYHhXvBGvwWyDqSDxXXVjGYPF1x9F0vva7FxsIsrA0B8qT7ufWJYNYo8y?=
 =?us-ascii?Q?4KbL9bRs5aD04t5AAMws+Kbyroc4RZ3vrmtseCCdOfhmGa78lt3tEnk9J4+w?=
 =?us-ascii?Q?ApFXQqRWaXGCFKcP8SfYf0PYo8kQGOlnCD9RYY+9tg3qvAIxZUo/rLjDpUeu?=
 =?us-ascii?Q?Z8A7xnG03ndNquoVOr4viVDVI5PduITfpGzbrs84yGPhWH5BCsdUgpmo1qD0?=
 =?us-ascii?Q?AVXeBz1GzAY5rFZXxhSfON3qHdW8GrxuqsYdtlkrdyaIOmP5hgV11z1o66DT?=
 =?us-ascii?Q?dLqr0E4McHV1AjSN/DV/0uy/UatHqcRFwJfit28Vi3JAtzf4YTb7Nm0Mx6vE?=
 =?us-ascii?Q?pWXhLC0Y688Es1sEGyTtLJJZ7DHK3vLk+zlBPkGeu8aLORVS3y2P8COtAN+M?=
 =?us-ascii?Q?dZumCqVRVyOI7mUnImNjACSXWuciCW74CJC/eXRYjNzP2C7E7Ez2PmxQSHXk?=
 =?us-ascii?Q?CQJbFGVjCf8l0RMfHNUcNPETAgwPXiW1wpAWEV92JTyqHHmFU7asgGTVe3Yd?=
 =?us-ascii?Q?ThriBJJvXC9bFdWlJqKqJ1WseHBi+uFR5ZvatZxi76yGRRHFfHZLPAyXP1HO?=
 =?us-ascii?Q?OyKde4v92PgjTU0Zr/SOwh3mtqCTNhf1LnVf4XlgcSsC+SifEiqvrBj1Hw6K?=
 =?us-ascii?Q?37HFV3KtTMjtW9ELdSi6/+eImw3Vl9qPvFZzZJ9z1zzxb/A4pFt8Dp8AIdEW?=
 =?us-ascii?Q?1v+DKUDaVtAj5liWg5mKhXKKdUj/d6MRcUDXByHW09gC/GxiKF7QajCaTPI3?=
 =?us-ascii?Q?2qFqKtHJzLAI4bl4goqdCXGKomlEgWWGuCG6rYhYUXYFTmpK/BQ1ufE1m0ny?=
 =?us-ascii?Q?WJ4yxg/UDJFsQudqchZTkfEl5RO/ubzpk+6BD9DndHmPvmRWK6WdNpy7JUUK?=
 =?us-ascii?Q?+wTYDnFi4IrHBWcXszqV3Ossyl1doyBbu4u6a6Or3ui+0TNmr/xObCXvQTRm?=
 =?us-ascii?Q?BDsSlngqCBf5LGhPb+YgsSmjJ98xYS7tNoGwZr9WIBlcY0EHsnkhziCmQdfH?=
 =?us-ascii?Q?qls1oSWZfNwWPgMtIbeRLA1dmiIhR5zrDD9DwxZZY4JK2wrMCpPQTRvlmty4?=
 =?us-ascii?Q?uB3mxN0z3bUMAtkithX9J0SksBMk2+IuSoB7LU3moc3L91bvMQRfSBlMzXWD?=
 =?us-ascii?Q?AeqxNGg2ZBIhmUEWXymPf10VYmyB6aaNxlN6PIkFq4aIF8RoBLUhQ5wQ6Ucu?=
 =?us-ascii?Q?u9jHwEpdrgGnlrW+u6/a+k0RLBVASIOxHfJcCHaFcpfVtneHCv00ClzAeH1X?=
 =?us-ascii?Q?ahvt6cBRNEKkRMK0yt/rXhEFfXNqzbUI4PZRBHyM+fzxYWVxmj3vK04OpWT6?=
 =?us-ascii?Q?v73eUB7w42BbWGWwfZcPnPb9O8lytMOGDCTAHYGijkIcCLrQE4+VL0Uqq5aL?=
 =?us-ascii?Q?HFWYRF8SKJQWFg48NHgoR7KStNThrq9yIPHbeyNovFNwyepcwIG41JHt3OIB?=
 =?us-ascii?Q?68pBkR2Z2Q=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 297eb36b-7ac5-4bd6-f4de-08df6491e8cf
X-MS-Exchange-CrossTenant-AuthSource: MI9PR04MB350878.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 03:23:15.1011 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UuZ1lYqWx/k5euO5bH5tOIZPPB8LDG+qukXyJpH1NgT8OkjqH53GO/IWV1aX/nRyrjHSR2qDgg0E2GEoWLlkhw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10047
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

On Thu, Dec 17, 2026 at 03:21:27PM +0100, Luca Ceresoli wrote:
> devm_drm_of_get_bridge() is deprecated and does not get a reference to the
> returned bridge. Switch to of_drm_get_bridge_by_endpoint(), which allows
> avoiding the short window where the returned bridge is not refcounted.
> 
> Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
> ---
>  drivers/gpu/drm/bridge/imx/imx93-pdfc.c | 5 ++---
>  1 file changed, 2 insertions(+), 3 deletions(-)

Reviewed-by: Liu Ying <victor.liu@nxp.com>

-- 
Regards,
Liu Ying
