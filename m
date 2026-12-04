Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA9DE606A32D
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 15:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=EV3kx8bM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C7C6113097;
	Fri,  4 Dec 2026 15:11:03 +0000 (UTC)
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazon11010044.outbound.protection.outlook.com [52.101.84.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB73E113097
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 15:10:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M43VuheZi6oQwj7IyXcr8FR9PYXZTYCrLXoE5F2CxqGewFQ6kIkKXLQh/VSI2hwP49zj3nkKI0dKC2Cf1DMnbJ87rtGVoduqRsAO/L7eElxcIut49EGNV/foQFRw0O6AG6tvGMkOiIVjZeephiHNQ3WtZAYQOHQuIST/3UV7Yi1ywbu32kJEBGkPokQbaqgTRcjYdcApAhkZd3exXkLtMVZWCeWD5gnFNuFoXKjOogdbVzUtNZfHTpEFmE8+MSALd1zpMhyE7U3R0RvU7TTgliRlHOyg+bku7rzxKbT2xbMpAMTT83p2/u3ZqldS1toBTsNdGY3FL0IbFfNj+2U4Gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GTERB4ZQQ8G6FU23oW976SCIWUpoevtrJw7BMMjIkKk=;
 b=AW2Ogw9Yr3s7IAKoG+6KkWd7y+GLBuzKCiL0W6AhLcOcyUl4SBEv8OMiI3SjnsrLrphLpvpzn2bkMUzrhINcEM91J9M2OcBmSVU1M4s7SX8n5gWLdIYS/9MTdChtXzMU8WataNpTAW0mRT867OuOcFAZOoYVq33naaxMUPjTaXvQRpGyE8/doaJ8xIpCpE+ybJqINdi6sK2qAx8JwXdxqFOaFo/HCDjNgxMmM48JQcX0C+YfTCHZtgfrVUwPlRpeuWZxXkHqFEVaujSDMYjplf/cPP4mWmFjBbW9ms3HSGYR7lk3Y4uK5IHDLY3z0J4jpWnUkfMxXp8USaDStVhaWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=oss.qualcomm.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GTERB4ZQQ8G6FU23oW976SCIWUpoevtrJw7BMMjIkKk=;
 b=EV3kx8bMZ75/OwHzy0Uitsq2kH/2wXwn8P6f3ztcLMGDLzx7An4MD2RSJZgL96kY4+gr4Z4vk0ppFNPZtg27lwrAZdVRoy3SaAEm82Gm16hpj0HyLDt9gyzV7j01sYg1HNh1LrxxJ5APD+0QdozyeBPV3uSJ+b+cs5vZ+HefXiwbQHKHIEYtQaXifLUnD3dw7Ikdfz4y53XTO87+YTNUL09hbjWsJ2ri3/3sxetpUdJ4vrzb7EA6KlZSA5atSUOXIf3DBMMma+PcrPyJ3rsIW724CIcqhI2Gn+G7hhmU3bJBtNrQrj6N6ZftrNeuusyEGW3lfxBC1nH6HY3qwef2Dw==
Received: from DB9PR06CA0013.eurprd06.prod.outlook.com (2603:10a6:10:1db::18)
 by PAVPR10MB7444.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:2f4::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.6; Fri, 4 Dec 2026
 15:10:49 +0000
Received: from MA3PEPF00000403.eurprd04.prod.outlook.com
 (2603:10a6:10:1db:cafe::68) by DB9PR06CA0013.outlook.office365.com
 (2603:10a6:10:1db::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 15:10:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MA3PEPF00000403.mail.protection.outlook.com (10.167.241.148) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Fri, 4 Dec 2026 15:10:48 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 16:11:56 +0100
Received: from [192.168.8.15] (10.252.31.122) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 16:10:46 +0100
Message-ID: <c867217f33de853d5df137238286ebde814e4c99.camel@foss.st.com>
Subject: Re: [PATCH 3/3] drm/panel-mipi-dbi: drop GPIOD_FLAGS_BIT_NONEXCLUSIVE
From: Antonio Borneo <antonio.borneo@foss.st.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Russell King
 <linux@armlinux.org.uk>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>, Chen-Yu Tsai
 <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, "Samuel
 Holland" <samuel@sholland.org>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Linus Walleij <linusw@kernel.org>, "Bartosz
 Golaszewski" <brgl@kernel.org>
CC: <linux-arm-kernel@lists.infradead.org>,
 <linux-stm32@st-md-mailman.stormreply.com>, <linux-kernel@vger.kernel.org>,
 <linux-sunxi@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-gpio@vger.kernel.org>
Date: Fri, 4 Dec 2026 16:10:45 +0100
In-Reply-To: <20261103-panel-mipi-non-exclusive-gpios-v1-3-aa862c1d71e3@oss.qualcomm.com>
References: <20261103-panel-mipi-non-exclusive-gpios-v1-0-aa862c1d71e3@oss.qualcomm.com>
 <20261103-panel-mipi-non-exclusive-gpios-v1-3-aa862c1d71e3@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.48.4 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MA3PEPF00000403:EE_|PAVPR10MB7444:EE_
X-MS-Office365-Filtering-Correlation-Id: 4dd5d039-84e4-41dc-a07f-08df5218c77c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|7416014|376014|1800799024|4143699003|18002099003|22082099003|921020|11063799006|10067099003|56012099006|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: 9mfAURxm0jHQP/rgYSG5iYPgykpncoZPqIyEj5tYv3cTtn6R6CLxp6A+/xVN1oKpSL8dHKp+INsWgQDapopbve2YvQFpP4GYpLXkG6K3yAW1HBnIzvY9sEQYoYYPbUKXn/d2w5W26xVKGe4MtEFdoMIzMhhWACJCS4tcN293i3X0k7buwoz4JcVcEVcC8vFA5tOaeNBKR8s3j1Rlq7B4dXJfbXgCqauCoKUeP1qNS6aYVOATn+f27A6TkryDdJV1AntZig6TNaV976d//JPk4P62m+NncG3lvJBx1Ww3uip6UXDAXOqS+EC2GRqLB9YhM+ihnRjGdgmAmQOwT87QhryZn8qLRtm87yCnOJJ5bfzblepSkAOIWvXkq+bQp10mRqy74+qv8tfeg82Gfnr3HF4Rl/HYLg95axnVTUo+K08Ur4WIjhQoLHfZnP01Zfq47zwpOuStMxFVl9wMYrVaC13S9OsRBfcijsS8aGFnu2NG22oGuaY5ilaNMSqC4TTJyaikqc9J8tCW/qLrsDtScHDkYq6thwsu/mONpsPsFe0UgxO0wy7Svfgj92M1NkXAGlytQhp2r6BhMqRzIOHNbn5BQK4TpxVmr8/4J0VEey6d6c5W+9uRE3nJJzgkL4/C1sAlfymhbZM247tF9Pc307IvO4taWdr/alwpFUun1tsmvPlfx/jAhfcgE9L+xItmOhWVKoGWPRsWrE6MPIJYwlt7VAiyO8d6+x4uEwKaUASXrBe2GzhnVEpx5oFUiey5
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(7416014)(376014)(1800799024)(4143699003)(18002099003)(22082099003)(921020)(11063799006)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: s6ajCx1AxFM3Sdui43/3C3s0Sk33zjySDAb7z2+xKvo32VYeAwOpwV3JT4TOIzerrBEf0VrW61bFhTc+DPLYPH+4Cc3YYRGnZsn2D6FSqzNWmXI2c32r2KdLoxaR2QkvbtWD24746T4YpTFNWD+/U70M0DE3YTQdICcrzoxCZdKi/IqD+5LVWZl4VacUHZM9jQIUy+qKTXWuONRNTH4Sx9JGcVoAjaaSidVkbjSwucnLaCy40i3Wdk/liIcos6p+AXKyUf2ZYoPI/EHq2Tq2Un5uKeCrVOBzVBa6wU9TGTiam6CTdsO7cubY+RWNkxXtyfPU0SEbTaisL0X0t7qyXdQcD4tLrzhsYFFRe92VWF24ijaPGvMQZ/8E59hMVHhyvH2jB0SQrlSVHtzopLHp3lGRcSNG88WfhpwqIZWIPcOYrUPz7317z0pQvDBSOXZL
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 15:10:48.8290 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4dd5d039-84e4-41dc-a07f-08df5218c77c
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MA3PEPF00000403.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR10MB7444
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

On Tue, 2026-11-03 at 14:33 +0100, Bartosz Golaszewski wrote:
> GPIOD_FLAGS_BIT_NONEXCLUSIVE is deprecated and will be removed. The
> preferred way of sharing of GPIO pins is relying on the GPIO shared
> proxy provided by GPIOLIB. There are only two users of this driver in
> upstream DT sources and both now select HAVE_SHARED_GPIOS so we can
> safely drop the non-exclusive acquisition of dc-gpios.
>=20
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
> =C2=A0drivers/gpu/drm/tiny/panel-mipi-dbi.c | 3 +--
> =C2=A01 file changed, 1 insertion(+), 2 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/tiny/panel-mipi-dbi.c b/drivers/gpu/drm/tiny=
/panel-mipi-dbi.c
> index 60cd65cae41d8d4f4f6e5fbc57d5d34058ca4d38..6f09b723cd7c352b0a1ea9f11=
a2e58052978cf0d 100644
> --- a/drivers/gpu/drm/tiny/panel-mipi-dbi.c
> +++ b/drivers/gpu/drm/tiny/panel-mipi-dbi.c
> @@ -418,8 +418,7 @@ static int panel_mipi_dbi_spi_probe(struct spi_device=
 *spi)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0if (IS_ERR(dbi->reset))
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0return dev_err_probe(dev, PTR_ERR(dbi->reset), "Fai=
led to get GPIO 'reset'\n");
> =C2=A0
> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0/* Multiple panels can share t=
he "dc" GPIO, but only if they are on the same SPI bus! */
> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0dc =3D devm_gpiod_get_optional=
(dev, "dc", GPIOD_OUT_LOW | GPIOD_FLAGS_BIT_NONEXCLUSIVE);
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0dc =3D devm_gpiod_get_optional=
(dev, "dc", GPIOD_OUT_LOW);
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0if (IS_ERR(dc))
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0return dev_err_probe(dev, PTR_ERR(dc), "Failed to g=
et GPIO 'dc'\n");
> =C2=A0
>=20

Reviewed-by: Antonio Borneo <antonio.borneo@foss.st.com>

Thanks,
Antonio
