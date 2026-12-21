Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60DD0606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:34:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=camlingroup.com header.i=@camlingroup.com header.a=rsa-sha256 header.s=mimecast20250414 header.b=gMYjX04F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 138C610F3D5;
	Tue, 22 Dec 2026 08:34:48 +0000 (UTC)
X-Greylist: delayed 377 seconds by postgrey-1.36 at gabe;
 Mon, 21 Dec 2026 16:34:05 UTC
Received: from eu-smtp-delivery-197.mimecast.com
 (eu-smtp-delivery-197.mimecast.com [185.58.86.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 441FA10ED9B
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 16:34:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=camlingroup.com;
 s=mimecast20250414; t=1797870843;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=sKipU4MEDQbxxtHJPdOD0PFUy9gIG9NAxclIPNXcEh4=;
 b=gMYjX04FdSLn4P8KRPcJGl1M4r2b3Vqo0XeZCd+TctrydaO8qM8qayFKe106s25RDqVsR0
 KA0fx2Zh9AtnwlECW9paX37J70wgwxpwGlHmCzD7FwNt4jyqWn1jUsecAdD2mYCDk3VHBZ
 nKyRw1OHa8SXkKzliQK/gVg+BzXbfEHS7sC0/gVC1OMuEXpBPTykUa+2dhyh0RKWYWDbSR
 hrqk1RKIQlLipgeZQzUWpi6e+9mrCsSe5UazFgDRcxdgec/Ft7YB5E2NWz+UikED0LipJx
 4I3/GuRntdjpTWeJg0MEfT8BhSw4nNfucUYjdSvIu5KYbZyWX2Rklo1hNVvqFg==
Received: from LO3P265CU004.outbound.protection.outlook.com
 (mail-uksouthazon11020134.outbound.protection.outlook.com [52.101.196.134])
 by relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id uk-mta-53-7YrSKa7iO3am652xIPnwsA-1; Mon,
 21 Dec 2026 16:27:44 +0000
X-MC-Unique: 7YrSKa7iO3am652xIPnwsA-1
X-Mimecast-MFC-AGG-ID: 7YrSKa7iO3am652xIPnwsA_1797870463
Received: from LNXP123MB2154.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:d4::21)
 by LOEP123MB033378.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:502::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 16:27:42 +0000
Received: from LNXP123MB2154.GBRP123.PROD.OUTLOOK.COM
 ([fe80::53b4:793c:fe8f:1728]) by LNXP123MB2154.GBRP123.PROD.OUTLOOK.COM
 ([fe80::53b4:793c:fe8f:1728%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 16:27:42 +0000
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
Subject: [PATCH 1/1] drm: bridge: samsung-dsim: Add platform-specific data for
 the imx7d soc
Date: Mon, 21 Dec 2026 17:27:28 +0100
Message-ID: <20261221162728.916533-2-jan.kuliga@camlingroup.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221162728.916533-1-jan.kuliga@camlingroup.com>
References: <20261221162728.916533-1-jan.kuliga@camlingroup.com>
X-ClientProxiedBy: WA2PEPF000008AF.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::657) To LNXP123MB2154.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:d4::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LNXP123MB2154:EE_|LOEP123MB033378:EE_
X-MS-Office365-Filtering-Correlation-Id: d525909d-88ad-4358-a36e-08df5f7f561c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|7416014|376014|23010399003|366016|11063799006|56012099006|921020|22082099003|18002099003|6133799003|10067099003|261022105027099003|261022075727099003|261009223027099003|261021123027099003|261021121427099003|261028144727099003|261026140227099003|261026121527099003|261102123227099003
X-Microsoft-Antispam-Message-Info: 5Ttd6JlaVoo3AeTqq4V2N8kusT2LOQXlixavO0o6TTXhENZKXbCgI3gH/XuZw3EqezKW2ZLW548Va9P49zAKCRBBd90GDiyAPRb3QEyw2ppTRZauAc43VVt9gsbfJbYXE6pNmcPOjVs5SQaOiwVRBloizC+fJPi2EcNqpEaJiAUOXfVsXeGOabHUL66mFbKuZTB0PIpiwrrhxOdVI6ukiQuQTP8EJejH6JgjqWg3NZZ7ENCyt5GlcJGqgTeWl1OX3YSotEkW5oYoNkRAH+pZyCAuGSBqgGZPqIIZ3uP73jwewCObR0bOiEr9ZAOAZWPunauPuvwznDOX73vSYf8Cwf7GxOfDKfSBqTha2Q6SrCtkMwi0GiVkojSRjxkvFg67Le11jwDt2m93L8rcNtHETIRRMGaNwM92znH5tWPrYe4UUGjUnmt4OEDDqPXQ7Vapl1vIcg7dcjc0mqcPJpJBZosYh6K3gwBIfrpZ4glNI5hyadbfGu838Yi9dnmNYmdetdf5jQjy0pfyyXixil7RYVT+wpm+LmQuXMWR2VVt+w94e7m+NBUuZhcFglidZY0esqEbEvdr2Mz2ssopqebP0pmJ8Q+Q7HVpSCxjhJnUh8SrGLSMm/5yDB89z9B6NgDml9QpgUcGCZdUOGLq1caum5Zy0fprPRrt9MgVRI5SK9qoST4uCkv0zJyvQwo/BBP7YZpNttiQjE7f+nQ6P1/oFw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LNXP123MB2154.GBRP123.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(11063799006)(56012099006)(921020)(22082099003)(18002099003)(6133799003)(10067099003)(261022105027099003)(261022075727099003)(261009223027099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003);
 DIR:OUT; SFP:1102
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?SchEOIIHePr8j3JdUjCYuY8Ruvv5agbFvFJqbCP8Wf1StKK7JHskvj50rZ2Z?=
 =?us-ascii?Q?PHrJo6C0gkxwp8uDh0CinOHQF8f6sc6+zgo3X3SQDYBXgmbqyVNuj2fvflAd?=
 =?us-ascii?Q?3iEgKuXy/dqlxsFrx96yYuNe8qpe9K9srOADOhmo0l3/Y+NRsh8Wq5EdKbMo?=
 =?us-ascii?Q?GwXFR/Hs3oAiYsMfXixNbzvU0IPbEis/zdXJRYrWvCCK0KcwUwYyCdpR4LGY?=
 =?us-ascii?Q?KJ+xut24nAJ2Il8ir5ctElf1vKATAgl5Ig25twUt8289tQVLehn3VL0yYYEM?=
 =?us-ascii?Q?ke7l/8gZtyCaRLzDrutJS9ZrmWTo6jQNzQVisivr2YYZFPesk3zhI+5LbaOe?=
 =?us-ascii?Q?7cSL517nrc3jOPmzzwmPayRNDq4//i7n7IOVNddNLyv/8IVJowkWvin2Sjlo?=
 =?us-ascii?Q?nUe5C14fJgdwjjmfbS5HJlWiZYTt/QFXybn9Bz5RDWfofoomOGmNOzYq4/XM?=
 =?us-ascii?Q?ta3MBmBZuuyiXfwUX8lb+uFTXL1y1WYdGq1OJ9kdSX0sl8ffG9GZjZKbhuUW?=
 =?us-ascii?Q?k5Mqu5vMBQmStW6KHR9lMsxfleedPjEVR2fVDSV8+XnSIdGS+sAu0CD48OSk?=
 =?us-ascii?Q?uDCI3mDOhihmMwn63b0ylQ86VDqVosZ2NtnmNEUswmQIKrFn25kGDXdZa3ki?=
 =?us-ascii?Q?d3Cn3Kli+bz259Vi2SjgnVisbf2GCskcDM4BotXJVA3cPrYqY3hZ8X1BpAPZ?=
 =?us-ascii?Q?R6Bb8tkGhFGvaF15hIgxT0+375iqZxaTusrMLKjnqkKq9XJnmwhTh0zJ9mMO?=
 =?us-ascii?Q?J3g7GRe17xG29KYns/39vPTCfMaZd1AHVGYPwb+6JQxb+BEq0mvwDbcSEd4U?=
 =?us-ascii?Q?eC3c1t5J7kjkZhDmwKc5OYRl7oOW5rsVixyH0OMoJRvDRA++cQ8LYc7V4ewW?=
 =?us-ascii?Q?qwxcWsKj0Y2R1eQOWICp3Qb5+dPG2tRwkuHoatEEf4DQW9Mr1Ds2oORzoiTn?=
 =?us-ascii?Q?ZjfHz8dJr67ijr2KpBswGrHsZ4ZFgNv7laKYiesmbqT/YwMTtaT2Hrqu8Puc?=
 =?us-ascii?Q?YUrwrb/dkJ4y+5bj6wUMdEZ621wydD+M6rsz1Ozkh883SpZlGyOsJ958LyvZ?=
 =?us-ascii?Q?BBuCkzGG5f6UUpS2Nu2vzNNNMwO5fcwV41PRLz9IMdnV/3FiFMt3xOuoC1iY?=
 =?us-ascii?Q?Zb+2/9SHX4mIldfA9jLBplzPGyABDoyPJotYPUvbw/V+p+Tk90t24E4c3SJC?=
 =?us-ascii?Q?T9Wp7PQeIcNrBbc+zdMXTVZNeGeyy7+/+PiOmenTXgK9Mwl+5HbNTGShrY9m?=
 =?us-ascii?Q?bi+f38Dl6p4GeJVpvHS5nsk5GNckF2FHKFwDBnIGMz/bX7rjWWYl6UHQXYEF?=
 =?us-ascii?Q?Gsfp09OHLX21deAcbJO1HQ97F/XeZj0nZmKTyew86+qjlKox0II/9cpqRTCi?=
 =?us-ascii?Q?2zjXvkdrx8MPlJr7yxV1WZJqSCUa0CxBgmv4F11IqJtzzTF1dRDE89JcfROG?=
 =?us-ascii?Q?Z4FLq7M1v4KEU/ZWG78u+4WXHCDFT1AUvUSSAaAlK2QpC3m5atMQXGxaR2gg?=
 =?us-ascii?Q?wtDUzXF23Z7JfB17v2xOi6ZxI452b44ztMQIPtSi04/5dW84KxjPKAR67qxX?=
 =?us-ascii?Q?vIyYAROO9VvdkN1kvLJuP4tju9S035qH7i11M1A8lDW85lrUPDFa4sNK/WUz?=
 =?us-ascii?Q?//9xPKgXSNIqcvOp1Mt7VuTfAWhekiu5z9BXaw8gi9vMUs1B+xIAKO3O+pkE?=
 =?us-ascii?Q?0Az30IP4ti+sd09pqWLDOrTbw6d76R/TFYlTCGKsi0cl22pExQ6u8dEOhYt3?=
 =?us-ascii?Q?bqFf3GRdiH81wFurzDD9VFiQzfF8OAI=3D?=
X-Exchange-RoutingPolicyChecked: CTDPacb1Q0zdLxdW9mo2u2U2+94engE8Y2P5s92Qb2TLCVrjMFyem7UDXw+hUsCZAnZ+trvTYmDkb3bp1hBhDbvd6QLcskXmsgHo7AwXH8FhcI28mIlE8bznNCUIYPjgRS9k75GR6UNbcLMrE0+m2ZQGQveCOdWRd+leh/dhemUaPG0ZnoueQq0img/xF+ICumEy9CjUJqr/meFco3mTTgHEYpcqVJfsFrFSR6i+34YjU/J35nyYA93inbbWdPStTIAS2+3NQiv8ZyEscGOg6doVurDPeOS8TyCZJ2r1M2cGz3Dh2nScBi/tLnTtwwuCAFoA6qKJbgcWWxBCnyVKSQ==
X-OriginatorOrg: camlingroup.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d525909d-88ad-4358-a36e-08df5f7f561c
X-MS-Exchange-CrossTenant-AuthSource: LNXP123MB2154.GBRP123.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 16:27:42.1268 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fd4b1729-b18d-46d2-9ba0-2717b852b252
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: alCOP2/dPGUqGBo6miWZTiOCSmg3oVVy45TelFcjGnVj8zvKeK40ZdJ1uNGp38CsWHi5J6lv+XBzGZACP4QOg1oXR376flDQ6+a1UtWKZ3o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LOEP123MB033378
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: ByQf4S-lKzNmA8ozlbt_f3VFwBbIi8KxPLQrXzP1SZs_1797870463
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

According to the NXP support, the D-PHY bridge residing in the imx7d soc
is basically the same as the one in the imx8m{m/p} socs. Therefore, its
driver can be properly reused for imx7d soc just by providing required
imx7d-specific data and handling several, similar to the imx8mm platform,
hardware configuration differences in the video source LCDIF IP block.

Signed-off-by: Jan Kuliga <jan.kuliga@camlingroup.com>
---
 drivers/gpu/drm/bridge/samsung-dsim.c | 79 ++++++++++++++++++++++++---
 include/drm/bridge/samsung-dsim.h     |  1 +
 2 files changed, 73 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/bridge/samsung-dsim.c b/drivers/gpu/drm/bridge=
/samsung-dsim.c
index 480e568dd2c9d..4abc8c3d0fc64 100644
--- a/drivers/gpu/drm/bridge/samsung-dsim.c
+++ b/drivers/gpu/drm/bridge/samsung-dsim.c
@@ -74,6 +74,8 @@
  * Rev. 2, 07/2022 Page 3058
  * The i.MX 8M Plus Applications Processor Reference Manual,
  * Rev. 1, 06/2021 Page 5436
+ * The i.MX 7 Dual Applications Processor Reference Manual,
+ * Rev. 1, 01/2018 Page 4376
  * all claims this bit is 'HseDisableMode' with the definition
  * 0 =3D Disables transfer
  * 1 =3D Enables transfer
@@ -460,6 +462,24 @@ static const unsigned int imx8mm_dsim_reg_values[] =3D=
 {
 =09[PHYTIMING_HS_TRAIL] =3D DSIM_PHYTIMING2_HS_TRAIL(0x0b),
 };
=20
+static const unsigned int imx7d_dsim_reg_values[] =3D {
+=09[RESET_TYPE] =3D DSIM_SWRST,
+=09[PLL_TIMER] =3D 500,
+=09[STOP_STATE_CNT] =3D 0xf,
+=09[PHYCTRL_ULPS_EXIT] =3D DSIM_PHYCTRL_ULPS_EXIT(0x190),
+=09[PHYCTRL_VREG_LP] =3D 0,
+=09[PHYCTRL_SLEW_UP] =3D 0,
+=09[PHYTIMING_LPX] =3D DSIM_PHYTIMING_LPX(0x06),
+=09[PHYTIMING_HS_EXIT] =3D DSIM_PHYTIMING_HS_EXIT(0x0b),
+=09[PHYTIMING_CLK_PREPARE] =3D DSIM_PHYTIMING1_CLK_PREPARE(0x07),
+=09[PHYTIMING_CLK_ZERO] =3D DSIM_PHYTIMING1_CLK_ZERO(0x26),
+=09[PHYTIMING_CLK_POST] =3D DSIM_PHYTIMING1_CLK_POST(0x0d),
+=09[PHYTIMING_CLK_TRAIL] =3D DSIM_PHYTIMING1_CLK_TRAIL(0x08),
+=09[PHYTIMING_HS_PREPARE] =3D DSIM_PHYTIMING2_HS_PREPARE(0x08),
+=09[PHYTIMING_HS_ZERO] =3D DSIM_PHYTIMING2_HS_ZERO(0x0d),
+=09[PHYTIMING_HS_TRAIL] =3D DSIM_PHYTIMING2_HS_TRAIL(0x0b),
+};
+
 static const struct samsung_dsim_driver_data exynos3_dsi_driver_data =3D {
 =09.reg_ofs =3D exynos_reg_ofs,
 =09.plltmr_reg =3D 0x50,
@@ -677,6 +697,36 @@ static const struct samsung_dsim_driver_data imx8mm_ds=
i_driver_data =3D {
 =09.min_freq =3D 1050,
 };
=20
+static const struct samsung_dsim_driver_data imx7d_dsi_driver_data =3D {
+=09.reg_values =3D imx7d_dsim_reg_values,
+=09.reg_ofs =3D exynos5433_reg_ofs,
+=09.plltmr_reg =3D 0xa0,
+=09.has_legacy_status_reg =3D 1,
+=09.has_clklane_stop =3D 1,
+=09.clk_data =3D exynos4_clk_bulk_data,
+=09.num_clks =3D ARRAY_SIZE(exynos4_clk_bulk_data),
+=09.wait_for_hdr_fifo =3D 1,
+=09.wait_for_reset =3D 0,
+=09.num_bits_resol =3D 12,
+=09.video_mode_bit =3D 25,
+=09.pll_stable_bit =3D 31,
+=09.esc_clken_bit =3D 28,
+=09.byte_clken_bit =3D 24,
+=09.tx_req_hsclk_bit =3D 31,
+=09.lane_esc_clk_bit =3D 19,
+=09.lane_esc_data_offset =3D 20,
+=09.pll_p_offset =3D 14,
+=09.pll_m_offset =3D 4,
+=09.pll_s_offset =3D 1,
+=09.pll_fin_min =3D 6,
+=09.pll_fin_max =3D 12,
+=09.m_min =3D 25,
+=09.m_max =3D 125,
+=09.max_freq =3D 750,
+=09.min_freq =3D 38,
+=09.main_vsa_offset =3D 22,
+};
+
 static const struct samsung_dsim_driver_data *
 samsung_dsim_types[DSIM_TYPE_COUNT] =3D {
 =09[DSIM_TYPE_EXYNOS3250] =3D &exynos3_dsi_driver_data,
@@ -687,6 +737,7 @@ samsung_dsim_types[DSIM_TYPE_COUNT] =3D {
 =09[DSIM_TYPE_EXYNOS7870] =3D &exynos7870_dsi_driver_data,
 =09[DSIM_TYPE_IMX8MM] =3D &imx8mm_dsi_driver_data,
 =09[DSIM_TYPE_IMX8MP] =3D &imx8mm_dsi_driver_data,
+=09[DSIM_TYPE_IMX7D] =3D &imx7d_dsi_driver_data,
 };
=20
 static inline struct samsung_dsim *host_to_dsi(struct mipi_dsi_host *h)
@@ -937,9 +988,10 @@ static void samsung_dsim_set_phy_ctrl(struct samsung_d=
sim *dsi)
=20
 =09/*
 =09 * TODO:
-=09 * The tech Applications Processor manuals for i.MX8M Mini, Nano,
-=09 * and Plus don't state what the definition of the PHYTIMING
-=09 * bits are beyond their address and bit position.
+=09 * The tech Applications Processor manuals for i.MX7D,
+=09 * i.MX8M Mini, Nano, and Plus don't state what
+=09 * the definition of the PHYTIMING bits are beyond
+=09 * their address and bit position.
 =09 * After reviewing NXP's downstream code, it appears
 =09 * that the various PHYTIMING registers take the number
 =09 * of cycles and use various dividers on them.  This
@@ -1773,14 +1825,17 @@ static int samsung_dsim_atomic_check(struct drm_bri=
dge *bridge,
 =09 * 13.6.3.5.2 RGB interface
 =09 * i.MX 8M Nano Applications Processor Reference Manual Rev. 2, 07/2022
 =09 * 13.6.2.7.2 RGB interface
-=09 * both claim "Vsync, Hsync, and VDEN are active high signals.", the
+=09 * The i.MX 7 Dual Applications Processor Reference Manual, Rev. 1, 01/=
2018
+=09 * 13.4.3.8.2 RGB interface
+=09 * all claim "Vsync, Hsync, and VDEN are active high signals.", the
 =09 * LCDIF must generate inverted HS/VS/DE signals, i.e. active LOW.
 =09 *
 =09 * The i.MX8M Plus glue logic between LCDIFv3 and DSIM does not
 =09 * implement the same behavior, therefore LCDIFv3 must generate
 =09 * HS/VS/DE signals active HIGH.
 =09 */
-=09if (dsi->plat_data->hw_type =3D=3D DSIM_TYPE_IMX8MM) {
+=09if (dsi->plat_data->hw_type =3D=3D DSIM_TYPE_IMX8MM ||
+=09    dsi->plat_data->hw_type =3D=3D DSIM_TYPE_IMX7D) {
 =09=09adjusted_mode->flags |=3D (DRM_MODE_FLAG_NHSYNC | DRM_MODE_FLAG_NVSY=
NC);
 =09=09adjusted_mode->flags &=3D ~(DRM_MODE_FLAG_PHSYNC | DRM_MODE_FLAG_PVS=
YNC);
 =09} else if (dsi->plat_data->hw_type =3D=3D DSIM_TYPE_IMX8MP) {
@@ -2184,8 +2239,9 @@ int samsung_dsim_probe(struct platform_device *pdev)
 =09dsi->bridge.of_node =3D dev->of_node;
 =09dsi->bridge.type =3D DRM_MODE_CONNECTOR_DSI;
=20
-=09/* DE_LOW: i.MX8M Mini/Nano LCDIF-DSIM glue logic inverts HS/VS/DE */
-=09if (dsi->plat_data->hw_type =3D=3D DSIM_TYPE_IMX8MM)
+=09/* DE_LOW: i.MX8M Mini/Nano and i.MX7D LCDIF-DSIM glue logic inverts HS=
/VS/DE */
+=09if (dsi->plat_data->hw_type =3D=3D DSIM_TYPE_IMX8MM ||
+=09    dsi->plat_data->hw_type =3D=3D DSIM_TYPE_IMX7D)
 =09=09dsi->bridge.timings =3D &samsung_dsim_bridge_timings_de_low;
 =09else
 =09=09dsi->bridge.timings =3D &samsung_dsim_bridge_timings_de_high;
@@ -2293,7 +2349,16 @@ static const struct samsung_dsim_plat_data samsung_d=
sim_imx8mp_pdata =3D {
 =09.host_ops =3D &generic_dsim_host_ops,
 };
=20
+static const struct samsung_dsim_plat_data samsung_dsim_imx7d_pdata =3D {
+=09.hw_type =3D DSIM_TYPE_IMX7D,
+=09.host_ops =3D &generic_dsim_host_ops,
+};
+
 static const struct of_device_id samsung_dsim_of_match[] =3D {
+=09{
+=09=09.compatible =3D "fsl,imx7d-mipi-dsim",
+=09=09.data =3D &samsung_dsim_imx7d_pdata,
+=09},
 =09{
 =09=09.compatible =3D "fsl,imx8mm-mipi-dsim",
 =09=09.data =3D &samsung_dsim_imx8mm_pdata,
diff --git a/include/drm/bridge/samsung-dsim.h b/include/drm/bridge/samsung=
-dsim.h
index 03005e474704b..1e4e0334de86b 100644
--- a/include/drm/bridge/samsung-dsim.h
+++ b/include/drm/bridge/samsung-dsim.h
@@ -32,6 +32,7 @@ enum samsung_dsim_type {
 =09DSIM_TYPE_EXYNOS7870,
 =09DSIM_TYPE_IMX8MM,
 =09DSIM_TYPE_IMX8MP,
+=09DSIM_TYPE_IMX7D,
 =09DSIM_TYPE_COUNT,
 };
=20
--=20
2.43.0


