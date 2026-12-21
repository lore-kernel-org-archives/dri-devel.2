Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A12606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=camlingroup.com header.i=@camlingroup.com header.a=rsa-sha256 header.s=mimecast20250414 header.b=RSf1qq5E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0251F10F2FE;
	Tue, 22 Dec 2026 08:34:48 +0000 (UTC)
X-Greylist: delayed 380 seconds by postgrey-1.36 at gabe;
 Mon, 21 Dec 2026 16:34:05 UTC
Received: from eu-smtp-delivery-197.mimecast.com
 (eu-smtp-delivery-197.mimecast.com [185.58.85.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 02C6410EC1A
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 16:34:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=camlingroup.com;
 s=mimecast20250414; t=1797870843;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=GL6VoNmp3WMmTIRnuB7KEn5FDfC03DlxGB+tfwiw29c=;
 b=RSf1qq5Et3u+9JyMdh0JK7joJv7bAnwvyUk6wrCWEp9/popwm5rmyp55Z8ogSpW32PDAAs
 0SItdA7UthnLiqZF6QboeMCKwMCu3Akqsdy3+HEgTwrPUBVFT0cU0sHAEnclMhaqFHOOTA
 mXClpdwI5gS1VbDBWPUD4uMnpzwlYsxrc1L09RDd9BTidw2rw5X5VMWnXMY5vAGODPiR6O
 8BrD+ReY/7sPjJZz/dZs5cEONcLRheC6CehpqMY2FMV2dBrGM5/Gu9OMyVf4t8aG3nRTL1
 r1ZiDMuW5XytsMNKNQkeFEmjyk7iT9Mlr7RumzJ8vKfUkmCUiZlk9eAeejKj+Q==
Received: from LO0P265CU003.outbound.protection.outlook.com
 (mail-uksouthazon11022127.outbound.protection.outlook.com [52.101.96.127])
 by relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id uk-mta-122-uoAkaFE7Py-FwEU-OASi3Q-1; Mon,
 21 Dec 2026 16:27:39 +0000
X-MC-Unique: uoAkaFE7Py-FwEU-OASi3Q-1
X-Mimecast-MFC-AGG-ID: uoAkaFE7Py-FwEU-OASi3Q_1797870459
Received: from LNXP123MB2154.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:d4::21)
 by LO6P123MB7096.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:340::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 16:27:37 +0000
Received: from LNXP123MB2154.GBRP123.PROD.OUTLOOK.COM
 ([fe80::53b4:793c:fe8f:1728]) by LNXP123MB2154.GBRP123.PROD.OUTLOOK.COM
 ([fe80::53b4:793c:fe8f:1728%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 16:27:37 +0000
From: Jan Kuliga <jan.kuliga@camlingroup.com>
To: dri-devel@lists.freedesktop.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org,
 Andrzej Hajda <andrzej.hajda@intel.com>, David Airlie <airlied@gmail.com>,
 Inki Dae <inki.dae@samsung.com>, Jagan Teki <jagan@amarulasolutions.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>, Jonas Karlman <jonas@kwiboo.se>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 linux-kernel@vger.kernel.org, Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 Maxime Ripard <mripard@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>
CC: Jugunu George <jugunu.george@camlingroup.com>,
 Jan Kuliga <jan.kuliga@camlingroup.com>
Subject: [PATCH 0/1] drm: bridge: samsung-dsim: Enable imx7d support
Date: Mon, 21 Dec 2026 17:27:27 +0100
Message-ID: <20261221162728.916533-1-jan.kuliga@camlingroup.com>
X-Mailer: git-send-email 2.43.0
X-ClientProxiedBy: WA1PEPF00005B82.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::60f) To LNXP123MB2154.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:d4::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LNXP123MB2154:EE_|LO6P123MB7096:EE_
X-MS-Office365-Filtering-Correlation-Id: 83f4eb98-38eb-49d2-9f9c-08df5f7f536f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|23010399003|366016|1800799024|10067099003|3023799007|6133799003|261022075727099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003|921020|56012099006|11063799006|18002099003
X-Microsoft-Antispam-Message-Info: zYKoEYMppmSMqvSOT5Xlrd5Aocc7+475RwDNLausn6InLPBYvpfsC8KYN7R0ClxppSiQTzOGKQQWIH7cXxzjDkx7r/sM7MIZE7Z6ip679+bPK1mgGZtitQ+Fg8d7gGcszKDUNKVdpgYQu+I/xehBFFWZx+SDt5tgzmE3CNxYu9EhIIlktQVAhpOmynm/1ainDVh8wD7/uEqwQZNAQM/otINdFedZPEwQ3M9bkUl0AKYuVVuAZyxGv8r+uGKq1Awtl8wuKQWMVdnLyCbhw0KfjXgOYGbxrC/stZKMhS0gmt8Zt0v2taBSYx/8F+eFwRI1l8sw+wV9vxUXe3Nt5dVWo8GQbMbjcWbKqk7Pye+Z9Ip++sXrU0U6w6LrK4pdGRC4giZeTbJ85XsO1Ionsp32LsbHYU1t2E7BgInOBf71XLvuh9RsBNS6x0ecmN11znt7P7um/rq16mbshy/r+J6w+0O5h8Np6d12IykTvfL971KCsZ+vk1LcJxOd3/eB98mZWdhsrxsN8iYuSAIlEl+Vj8ytotz2RhGkx236Ov2btNRDcxH5+fvMDpC3yXBxeqEJtJusN+T1pI/p09dxXzlfw8BN0ab4CLMcmpFb0o118Zdk9hwHt5Wee3hK4vkEjm2J0o9AH0LJZghBCQ0x33m3yvbSIV1Q2CqLoJB3h1L7E2QvSoUDNsQQpPELVQpBnXjmITzybNMLUo782EcbjUtFSg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LNXP123MB2154.GBRP123.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(10067099003)(3023799007)(6133799003)(261022075727099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003)(921020)(56012099006)(11063799006)(18002099003);
 DIR:OUT; SFP:1102
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?NpKtyXLVhcWA4nnVzbGLcQc0AnTnpLIWAjHZFfH5QYXeyp/hG+j9qghHp88W?=
 =?us-ascii?Q?lyPYXIhQWDhNZT5RRE+TrhjydQPil35R9QBGDKySZGdBQ9pPqsOzPB79jUNn?=
 =?us-ascii?Q?Zf+nP2T/JyZBPXbTYKNTIJ56A2Gcw7lPKGbMgI+ZJiQwsypJntr/4ICJpHN/?=
 =?us-ascii?Q?JhtNVAOXzkfMrJKjvtqxxQkQhxazndiQ6VzKyoCwz7Hkc9Jb9l8vC7gOOMdD?=
 =?us-ascii?Q?loh2zSIChshm67wNJFmTU/qclmbFcuYldbb8/Fq5mfhG4fIW2wJ/X5R++58j?=
 =?us-ascii?Q?onrpsghMgfZUDEmqq4z6lVVWCotu9huZ4p47wPi2MS0cVgJ+LGv0HL0Adg7k?=
 =?us-ascii?Q?TeBvPkv2g6Ik2y0Bivv6gznosFbfprAYFhNiZScAhsnT5cUawq7cTg/pBZ2z?=
 =?us-ascii?Q?64gwNG4SHqrAHbMwaLWfL0Eyp98xxC6rLJ1Colv5Tn4xuPC3QzLti6gWgZKd?=
 =?us-ascii?Q?WPl5y1++HJ84oGm6IlWwZ/MCo0IZPUVq9zSZTkZc7d1Kx2S2BLaHuSfrt2z2?=
 =?us-ascii?Q?mU+kNuvQvgDMSzeICLfhOgntPJsUhHozKHvcgIT1gzbr5kjlYwYBGl1VIs4A?=
 =?us-ascii?Q?XHno8ljAH6HLadZ9JX8arN4rCH/o2GIdJt3FmWpQryWZOZwaHpp4aUj6SmY6?=
 =?us-ascii?Q?D/PaYGr7gtKya9vSD2bU/v3nFzxHASOU0r82vi4Zo57uOhdWD3YM5IL18Rtr?=
 =?us-ascii?Q?cSCDsq2uHXljo44/lo1plPlWgnoeY92IWunImgytwKBHc+EG7/8YNSwoioQO?=
 =?us-ascii?Q?U1s+vP8B877ya4hPPbFQY5caMe6V5oLeNyb1tEdQz3x9S3Kh6SGQd9sviMqT?=
 =?us-ascii?Q?SxiMAVrfxv/xozvJJTfbPOpCsLCG04qW91Utwhot+VSPqfwYDmJsETCafcim?=
 =?us-ascii?Q?2cHF5xyFlhn2E6ugQNXKbnTJOZ/RYK/GYjjcAEdzDa0d5CLykq1WVwod5+sL?=
 =?us-ascii?Q?f9ZvxQ0HdaGkQmc1/FWf//prz7QUe30cW2rjl6irdEZh6ZTA9kgCpjyAQp6x?=
 =?us-ascii?Q?ZwjrAEKJ70J/ybMZRfuLwx6dzDOccQfIG1kQ5TLerS+UxpxUjWwQFhuF10Vl?=
 =?us-ascii?Q?F1pyMWD1x3JPRPWHUPDAjbKd1P2Dwzme/Y/5EH8aG8W8/gVgfAUCK2B69DRT?=
 =?us-ascii?Q?ic9ck+DeBOunka/LDdvM7mdTq/YyOjOJ4uPeDQxiGvufbwn8qM92gwmpErui?=
 =?us-ascii?Q?1YWLgA3BbNCQOSppXSZl+jhhyGzfzlF0emMEDTjzfFDZj+pHBNIxs3zompPl?=
 =?us-ascii?Q?pcWzAsTRexgcWgv6aP/0mA4DBkdMK1zC1N2/ZYycklLA1151u2OBVhJpqXf+?=
 =?us-ascii?Q?NjBvP44SDNUt+lzHWOwLPxl6nEBpyhxR+PkDVAxMDSdlw2cTzthAw22/KBNB?=
 =?us-ascii?Q?oWlReTMdSBaDyp4X7Ju1QW4zs3M9UllDiSmk0agyN7LCAYrjMGVL0yAWfVpq?=
 =?us-ascii?Q?TM7nHXrr1x19vws99e4rkUXX/lHXuLemn/eskkTMpGkrHPJRh4Ub65bzbiRU?=
 =?us-ascii?Q?WAVag88U3E50eZcOEnIY8DmyFgzqzmNeKl06N3YEGCVxcwBRrFv18BPGYNLy?=
 =?us-ascii?Q?doCtW8x+X8ZYljZpE4Bl5JRzgOrl2WC0OCovQVj02cg3gF3EHuP577fANI8j?=
 =?us-ascii?Q?gsm4Hkgp74XmV3jJd/43NqIJh8OujEvAyFh+psTQQ7tgm3DG9p96zKD7sZxY?=
 =?us-ascii?Q?y/IN4IVNy5ED6OWdVAivvFcH6lYAQP3HgQ3KhUlO4m7XrZE/iOxQnZU5Bs0W?=
 =?us-ascii?Q?2gNtOHwgl3lFBM4e1/rlLDBbFR/SJ1Y=3D?=
X-Exchange-RoutingPolicyChecked: eKFAwiLBSlpFFOWlK57OEndC/0+cJLunbYOgsiXkxmM9Ajmnx2LeDv9qejOAT0NAgSvgiTdoHMcr3+QhQk7LggKna2TAPeuy4dM36kQ1ihNeVLFw8kURMC0T7skP0UKLVyquCj5XefFZi/0WMpJmm7Si5KMagmqf5bnJdw0vGe8miN9UtiH2Gc0bDLIa5/N/pD6V6oBn9pwLKggrJSv2Qm9Axc27nkyzOUCYe7tk80iKH3b4Knrsd2CnOu5Uzp4XWXlQ0O+0Lyiw2Cf25iGAJmbhT8PRnUe9rG8a4UPy2P2LEykbK5m0XLY4rWeQjjRs3ORo0pd3Q6rBvCIcQeD7aw==
X-OriginatorOrg: camlingroup.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 83f4eb98-38eb-49d2-9f9c-08df5f7f536f
X-MS-Exchange-CrossTenant-AuthSource: LNXP123MB2154.GBRP123.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 16:27:37.6946 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fd4b1729-b18d-46d2-9ba0-2717b852b252
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MgpK4k19DyF9QHTEa2wZ1LsuaYO0WwKhrG7rV28FdMx8t64QFWIE4bqfyCB9qEULIsi1zCgzyG0WZmrYlZ0zoPnYxIWp6K2/EH3EE13Y1yk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO6P123MB7096
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: V7vnVjQsIlzL9Pra7k1mMgazXW-s5fLH3SCLRRdXLZc_1797870459
X-Mimecast-Originator: camlingroup.com
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=WINDOWS-1252
X-Mailman-Approved-At: Tue, 22 Dec 2026 08:34:16 +0000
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MIPI DSI controller found in the imx7d soc is closely
related to the one used in the imx8m family, making it possible
to reuse the existing Samsung DSIM driver.

This patch introduces imx7d-specific platform data, including
PLL configuration, D-PHY timing parameters and register layout.

It's been tested on a custom imx7d-based board with a TFT LCD panel
connected via MIPI D-PHY 2 lane interface.

Jan Kuliga (1):
  drm: bridge: samsung-dsim: Add platform-specific data for the imx7d
    soc

 drivers/gpu/drm/bridge/samsung-dsim.c | 79 ++++++++++++++++++++++++---
 include/drm/bridge/samsung-dsim.h     |  1 +
 2 files changed, 73 insertions(+), 7 deletions(-)


base-commit: c4b75eeff93cf05527ce68286612324f7ba2e084
--=20
2.43.0


