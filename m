Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3428D606A323
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=sOi4JZXY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7FECF112F67;
	Thu, 17 Dec 2026 12:17:02 +0000 (UTC)
Received: from OS0P286CU011.outbound.protection.outlook.com
 (mail-japanwestazon11010033.outbound.protection.outlook.com [52.101.228.33])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C235D112F99
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 12:15:51 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=msV3ELWrnbaO4ifAechUMnaW+VjGVNhbCTRMIhW5emhITBkH0QDQRL4HDu9iTEtBtcRAcStPNfbBNdv+g3Q2tKoe+9V/ItVIsxwaHpHMZn6iOs34oulZILFDQOhp9mm5mDLWOpkZLNKZe2CIevv6Eo5+Ikj+CXO+xnWZbzwlYg0722Dh+PPcCdwp5uNJM/6R6GA183dYd3tIdQQc3T7XhWbCWZJKfM3D2zTHz2C1+xqGWGPhquompiKMxdNjBCaqZ35BLcQCC+Xar+ezWt8Hk+AvST7LjVHeC5sUgiV6IoRvy2zLDGceVX75gP0B0MINA2F56oLFRy9mi9tMOYcA7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CkyNGfpYsJVOaD5sUw9DzgmcJBrSmA99cKwbqC5U9LU=;
 b=Bzc3PV2ltm/nYKOrvgfdpBwuDBMjVPiNu2R6SSEZcDrGd3gm+yXYrXRhsFcoK/1R9uZkaxrrPiqLEEDHBGZ9iWgaJMXzPCKUjBu4a/FtrJSe1OH5FM/+JjrLoSKi1jLYj1ZcxFjWmBwt1xhfHCZGVFR8s0JqUzru+vC3vDutlp/BEOT3D0JXLTkthPJUnsgOcjotyi9KrtJ9M6QLfOuafdoEoNL1f5qa7FMB+aW8D87Mdgs8Du8fcmIWd8sSIZiOc1gk9AAWu5Ty30AbPd41GzJmR1tgSplrjdfIhZH9wloKkq6uAWMh6oLwM0bYh6mnoFhhctRv7qvRkkPq2Bs1tg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CkyNGfpYsJVOaD5sUw9DzgmcJBrSmA99cKwbqC5U9LU=;
 b=sOi4JZXYrp5Kx9YcNYVY5tsjOnVN7+AT4KGJxouw9vtTe9Dy+85y014CviAU9eovaeCVhg+WTMFaDjeVkeD7AIiu9wDxY1r05keI5M8xNtRTX9VFi2ToUEoBGhHwGqdRzPPqY1b14sCCOXmm2CQJz2vmwf+ctBWZ+Nhy4vuMhb4=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by OSCPR01MB12913.jpnprd01.prod.outlook.com (2603:1096:604:339::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 12:15:47 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.018; Thu, 17 Dec 2026
 12:15:47 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, "laurent.pinchart"
 <laurent.pinchart@ideasonboard.com>
CC: "linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, geert renesas <geert+renesas@glider.be>, "magnus.damm"
 <magnus.damm@gmail.com>, Laurent Pinchart
 <laurent.pinchart+renesas@ideasonboard.com>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v9 00/10] drm: renesas: rz-du: Add RZ/G3E support
Thread-Topic: [PATCH v9 00/10] drm: renesas: rz-du: Add RZ/G3E support
Thread-Index: AQHdYw5ZSjCMpq0y6U6Hw+fafLBu/LdheFHg
Date: Thu, 17 Dec 2026 12:15:47 +0000
Message-ID: <TYYPR01MB6603F62F32EC659DC47464A3865D2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <cover.1792770965.git.tommaso.merciai.xr@bp.renesas.com>
In-Reply-To: <cover.1792770965.git.tommaso.merciai.xr@bp.renesas.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|OSCPR01MB12913:EE_
x-ms-office365-filtering-correlation-id: 3a06f53d-47fc-476e-3758-08df5c377b72
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|7416014|38070700021|22082099003|18002099003|10067099003|260925021311599003|260925022911599003|260925021911599003|261026140227099003|261021121427099003|261026121527099003|261021123027099003|261022075727099003|261028144727099003|261102123227099003|261022105027099003|261009221227099003|6133799003|11063799006|5023799004|56012099006|261009223027099003|3023799007;
x-microsoft-antispam-message-info: EMd9iifTZAzhKJ4cFk3X1XLCQNV2kVABh4yiq8ncXlRpXyit3/OVHKeA33P4wSJetF3/zUKVSQVQB+wBm2opvK0KEDObLzm8rb06hFd71CiMu1nb2efczxvhPKFwVKH8rwtbLZbdShL4K5EVitHBynH2rG21KORvacvGlcZxPxjSo6ANDxbt0Sgc+5k9M7/fMN4l7NvpxiI5gQRfKTszda4PUQyCDLByRTvoJJv+2RYpTmvQOBFCQ0qAzzRSc1aGGy6ianVAPx7IlljWReMZ5DmCoLLsT1t0pVl+7l6NLzZ+WnExSR6akclTreqmR26qtcP1zFya503W058G8MAOhHn0WJNBHm7XOKiS7JvNkkPHLU9Eqc3+InVayooZozolVFzI+FgHnqnh0Mn/GJpgNhqHdBiZzdVdovrhv3Dc7mERFuzilFd+ZvwfsIeOBNkMf47FfpaaMv6RDDzQf81OPiIfgYW5HZg09warvPtF4+HbKk/FWN0lPpxeSUhk9tf5sL1KAoqbFoXHc1byWIrZqFCvKm6LkHVKbYB2m8fZ8AvMgyGYHJ6A+vt3tkOW7B+4OX2fMbEohDl4XnZ+KGdV5eubSdru7cvzHIC+6m/qxbcRhYZNYb6K1dSDKXUxzCG55KOl3uHQrGv+17uKr0iLagwhcLXcSQ2Kj+6p3z20Fq0=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:TYYPR01MB6603.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(38070700021)(22082099003)(18002099003)(10067099003)(260925021311599003)(260925022911599003)(260925021911599003)(261026140227099003)(261021121427099003)(261026121527099003)(261021123027099003)(261022075727099003)(261028144727099003)(261102123227099003)(261022105027099003)(261009221227099003)(6133799003)(11063799006)(5023799004)(56012099006)(261009223027099003)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?lkLYXIffw1oCVdukFppB9r+A3En2dukYSbVKcz69iE0jlPFGW5f6MuOM0ldc?=
 =?us-ascii?Q?CXlkNehFW0+xz9PfwAI+ND7g64CS3aVdQHzz3SD34V9v8tp7n5KKMEEinHDi?=
 =?us-ascii?Q?uRgBJNSDQzLW9P0qYrvK4O5n5HlIChAy8/JeYsYJCxkYPlBb/Xw+l8qIOgaJ?=
 =?us-ascii?Q?YglFyh2SpBKcFbTuGew5eywk+VSRR6qncr2Nxad9XTk5ThhecZpRL1yAeg+c?=
 =?us-ascii?Q?Ytjp0cVYtTGQtr1sx+LhKQJZtV+4jTcfkbp3D0vlvfe3WfnPiStNR98ug8Qu?=
 =?us-ascii?Q?TbXXeq4N7NOPkwhm8GHWLPz9khVUMzDviT6OpV/cks2qwmjn6EbQN54U1WYC?=
 =?us-ascii?Q?b0ImcwYEJlS5+fYiSiMayRWQk6RsaxO1OkoVQzesJemGbISCNkRwEHnNfivr?=
 =?us-ascii?Q?XqZQbdLU6ZvEb4UMMvBXp41tc988gKl3w+PkmZBAzEIPu+XFV1RF2ufCIwHF?=
 =?us-ascii?Q?ImY6Hwg18Yernoca63vL17YkKJoM+we/KGZRT2Ws4I0qe3aDj/hSoS8Po5nk?=
 =?us-ascii?Q?CX6lhsVoNTlAwz7oU08ay978Qzhqz/HjDlMCKLRxaqj9zmGyb6CP0D45EdJG?=
 =?us-ascii?Q?joCCHCW89YdTA3JV83TXv618NSJr5AkoXdor8B24P3DNxGAc/PHxWdaJtVmh?=
 =?us-ascii?Q?HCzAkClRMBjQXDDgqlyRZQ3hon8lgleT9/h7CYyUetA6407XVEz4ZxF6/sp/?=
 =?us-ascii?Q?8KQsCP9tNhmkJLA16/7+hjhBMgpy43R4X7ZpiJ42JZZklwVlNalYD6ywE35G?=
 =?us-ascii?Q?3OxUGC743a/vrch7kKVORyHDaJyWCtXkbIR0UwnPkP1jhaTomuY8LRYO2m/x?=
 =?us-ascii?Q?As5dV3zUYpmHrtRdqDsBMLGUvSvYkMu1Wcr06rhIeqa+ZotRF+kk1EzvgFR0?=
 =?us-ascii?Q?DtIctXu6FQkh34TjzL3eFAVwGMBkxFDxCmSNtHkZJYYz597GbeMExVPgDOg5?=
 =?us-ascii?Q?YDOYhh2YGAjr+PLIrJqA1xxQrciaO1UE8xwosy7zd9G3oERtaszmojWqud5R?=
 =?us-ascii?Q?qM4xAmRQjKTdD7vB+YA2w1LQyZ0j7LtLhunaVCwRVX1Q31iFuXJ4WfMq2ZvE?=
 =?us-ascii?Q?1xKzvgv5tzfmD3IfsUD5HHnE7aN78uWfn6rZ2HaxaVUmM10ZS9OEmPOPawgN?=
 =?us-ascii?Q?3F/NOYL/6/cWDRBv4RQ7ELJ6/25bP5/+2Q4k6l0RNM1BaZTTWsuIbSvjU+Na?=
 =?us-ascii?Q?U2mvxoggfMXtVjHI0SgcRsJ3AIuBtvDsISqWs5dqssFbRipJ+qAhC2DeXOwc?=
 =?us-ascii?Q?a+NN7o98zVbPWT3IGk37Xoeoa0wi3H9ufN3/bLL/4ivfq60ntJDB0HmvHgli?=
 =?us-ascii?Q?LiNiHHBrWptTWrlwmbw97ETisvANoZ4WmR+CRmrSjEYLOqb1NEi2KVB2pK0r?=
 =?us-ascii?Q?qCrBkbRjBx0evmYCVvP9D/qRaMpmkRDFGfLa8i0qe6CSrlqFPNiwecQ4qACn?=
 =?us-ascii?Q?/T1125gha9F0D/1a3FD8xrU8hHDmz5XcBj95xQKjvKLefjt4L745m8VknyoJ?=
 =?us-ascii?Q?HpFxzk9Y5x3gHbRZSqWcDSeE4spLaF+cyWM/OsEm41ZaASajqeXyNuD3HTzM?=
 =?us-ascii?Q?0CLj47+a/TFC4sIapUhrlb1/XtyxlSDbI4M8gvdLUtnNJjCD82MhYLTX2r76?=
 =?us-ascii?Q?kcGRHQER2qsfwpqMhXFxxkVyVN7mVp7mYlF4iVDP/AfrWZmvZyRL7D995syD?=
 =?us-ascii?Q?5gpfViAfriEJjVf/JNsfC+x54noJnUKZ4wR4wZvLyfymzh3/toxpzNfZNs4Y?=
 =?us-ascii?Q?frAadQTosg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB6603.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a06f53d-47fc-476e-3758-08df5c377b72
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 12:15:47.2764 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: iu27ufW63ISsv6ZF87ue9/qtnfQ7VeZXhKldf0emKqi3X2g00jdymgt3NbI6a1beSvws4ee8UI3FSc3orIvAe98MgkoXLfkqe96hZyDcUn8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSCPR01MB12913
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tommaso,

> -----Original Message-----
> From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
> Sent: 23 October 2026 17:48
> Subject: [PATCH v9 00/10] drm: renesas: rz-du: Add RZ/G3E support
>=20
> Dear All,
>=20
> This patch series adds DU/DRM support for the 2 Display Units (DUs) inter=
face found on the
> Renesas RZ/G3E SoC.
>=20
> RZ/G3E SoC has 2 LCD controller (LCDC0 and LCDC1), both are composed of F=
rame Compression
> Processor (FCPVD), Video Signal Processor (VSPD), and Display Unit (DU).
>=20
> LCDC0 is connected to LVDS (single or dual channel) and DSI.
> LCDC1 is connected to LVDS (single ch), DSI, and GPIO (Parallel I/F).
>=20
> Kind regards,
> Tommaso
>=20
> v8->v9:
>  - Rebased on top of next-20261022
>  - PATCH 1/10: Step back to v5 -> 2 du model du0 and du1. + added refusal=
 of
>    port3 for others SoCs and adjusted order and ports description.
>    v5:
> https://lore.kernel.org/all/ca022fdbba5236c36e0cb3095db4c31e8e0cb1b8.1770=
996493.git.tommaso.merci
> ai.xr@bp.renesas.com/
>  - PATCH 3/10: Dropped the vsp_pipe bounds check in rzg2l_du_crtc_create(=
) and the
>    now unused num_planes field, aligning with rcar_du_crtc_create().
>  - PATCH 9/10: Added newly architetture support creating an ad hoc compon=
ent
>    driver for RZ/G3E display subsystem that embed the 2 du instances
>    into single drm device.
>  - PATCH 10/10: Split du into du0 and du1 node and added newly
>    display_subsystem node.
>  - Improved cover letter.
>=20
> v7->v8:
>  - Rebased on top of next-20260827 + [1].
>  - Improved cover letter.
>  - Modelled using ports/port instead of port/ep.
>  - PATCH 01/9: Add RZ/G3E support on top of [1] using R-Car like architec=
ture,
>    improved commit msg and commit body.
>  - PATCH 08/9: Use R-Car like architecture for RZ/G3E and added
>    mode_clock_min, mode_clock_max for parallel output, improved commit ms=
g
>    and commit body.
>=20
> v6->v7:
>  - Rebased on top of next-20260605
>  - Splitted the original series into smaller chunks for easy review and e=
asy
>    merging. The original series is available here:
>    http://lore.kernel.org/all/cover.1775636898.git.tommaso.merciai.xr@bp.=
renesas.com/
>  - PATCH 01/13: Collected LPinchart tag. Removed wrong fixes tag.
>  - PATCH 02/13: Rebased on top of [1]. Use single DRM device aggregating
>    both DU instances (1 DU dt node), modelling single port for each DU0,
>    DU1 and multiple endpoints for outputs.
>  - PATCH 12/13: Removed feature flag usage, rebased on top of T2H/N2H LCD=
C series [1]
>    Reworked commit body as now outputs routing is based on endpoint id
>    instead of port number. Fixed rzg2l_du_r9a09g047_info instead of
>    rzg2l_du_r9a09g047_du_info.
>    Added bump of RZG2L_DU_MAX_CRTCS and RZG2L_DU_MAX_VSPS to 2.
>=20
> v5->v6:
>  - Rebased on top of next-20260406
>  - PATCH 1: Fixed rzv2h_cpg_plldsi_smux_clk_register() removed u8 width, =
mask
>    variables and replaced with direct use of smux.width and clk_div_mask(=
smux.width).
>  - PATCH 9: New patch.
>  - PATCH 10: Extend patternProperties from "^port@[0-1]$" to "^port@[0-3]=
$" and
>    explicitly disable port@2 and port@3 for existing SoCs that do not exp=
ose
>    them. Reworked ports numbering + improved/fixed ports descriptions in =
the
>    bindings documentation. Improved commit body.
>  - PATCH 15: Aligned ports numbering with the bindings changes.
>  - PATCH 20: Update ports numbering accordingly to the latest DT bindings=
.
>=20
> v4->v5:
>  - Rebased on top of next-20260211
>  - PATCH 9: Dropped renesas,id property.
>  - PATCH 10: Collected tag.
>  - PATCH 14: Fixed RG2L_DU_FEATURE_SMUX2_DSI_CLK to RZG2L_DU_FEATURE_SMUX=
2_DSI_CLK
>              Added features field documentation.
>  - PATCH 19: Rename du0_out_dsi0 into du0_out_dsi.
>              Rename du1_out_dsi0 into du1_out_dsi.
>              Drop renesas,id entry from DU nodes.
>  - PATCH 20: Use DU0 -> DSI instead of DU1 -> DSI.
>=20
> v3->v4:
>  - Rebased on top of next-20260130
>  - PATCH 1: Fixed build error: https://lore.kernel.org/oe-kbuild-all/2026=
01311423.gWtJuxiU-
> lkp@intel.com/
>=20
> v2->v3:
>  - PATCH 1: Added missing defines for duty num/den.
>=20
> v1->v2:
>  - Rebased on top of next-20260129.
>  - PATCH 1: Added rzv2h_cpg_plldsi_smux_{get,set}_duty_cycle clock
>    operations to allow the DRM driver to query and configure the
>    appropriate clock path based on the required output duty cycle.
>    Updated commit message accordingly.
>  - PATCH 2-5: Collected tags.
>  - PATCH 6: Moved clk_ids to match enum order.
>  - PATCH 7: Collected GUytterhoeven tag. Fixed "dsi_0_vclk2" position
>    to match order.
>  - PATCH 8: Collected GUytterhoeven tag.
>  - PATCH 9: Use single compatible string instead of multiple compatible
>    strings for the two DU instances, leveraging a 'renesas,id' property
>    to differentiate between DU0 and DU1. Updated commit message.
>  - PATCH 10: Removed oneOf from clocks property, which is not sufficient
>    to differentiate between RZ/G3E, RZ/V2H(P) and RZ/G2L. Use the already
>    existing vclk instead of vclk1 for RZ/G3E DSI bindings. Updated allOf.
>  - PATCH 14: Instead of using clk-provider API to select the right parent
>    clock, just set the correct duty cycle based on the output. Updated
>    commit message accordingly.
>  - PATCH 15-16: Collected tags.
>  - PATCH 17: Squashed fcpvd0 and fcpvd1 patches into a single patch.
>    Collected tags.
>  - PATCH 18: Squashed vspd0 and vspd1 patches into a single patch.
>    Collected tags.
>  - PATCH 19: Reworked DU nodes to use single compatible. Use vclk instead
>    of vclk1 for DSI Node and set to the right position.
>  - PATCH 20: Fixed: dsi, du and adv7535 are part of the R9A09G047E57
>    SMARC SoM board then add entries in the rzg3e-smarc-som.dtsi instead
>    of using the r9a09g047e57-smarc-du1-adv7535.dtsi.
>=20
> Tommaso Merciai (10):
>   dt-bindings: display: renesas,rzg2l-du: Add support for RZ/G3E SoC
>   dt-bindings: display: Document Renesas RZ/G3E display subsystem
>   drm: renesas: rz-du: vsp: Keep the planes in the VSP
>   drm: renesas: rz-du: Reference the DRM device by pointer
>   drm: renesas: rz-du: Count all registered encoders for the possible
>     clones
>   drm: renesas: rz-du: Split the mode setting initialization
>   drm: renesas: rz-du: Make the CRTC index relative to the DRM device
>   drm: renesas: rz-du: Share the encoder of an output driven by several
>     DUs
>   drm: renesas: rz-du: Add RZ/G3E (R9A09G047) DU support
>   arm64: dts: renesas: r9a09g047: Add DU{0,1} and display subsystem
>     nodes
>=20
>  .../renesas,r9a09g047-display-subsystem.yaml  |  44 ++++
>  .../bindings/display/renesas,rzg2l-du.yaml    |  28 ++-
>  MAINTAINERS                                   |   1 +
>  arch/arm64/boot/dts/renesas/r9a09g047.dtsi    |  80 ++++++
>  drivers/gpu/drm/renesas/rz-du/Makefile        |   1 +
>  drivers/gpu/drm/renesas/rz-du/rzg2l_du_crtc.c |   6 +-
>  drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c  | 108 ++++++--  drivers/gp=
u/drm/renesas/rz-
> du/rzg2l_du_drv.h  |  21 +-  .../gpu/drm/renesas/rz-du/rzg2l_du_encoder.c=
  |  23 +-
>  .../gpu/drm/renesas/rz-du/rzg2l_du_encoder.h  |   1 +
>  drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c  |  60 +++--
>  drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.h  |   3 +
>  .../drm/renesas/rz-du/rzg2l_du_subsystem.c    | 231 ++++++++++++++++++
>  drivers/gpu/drm/renesas/rz-du/rzg2l_du_vsp.c  |  23 +-  drivers/gpu/drm/=
renesas/rz-
> du/rzg2l_du_vsp.h  |  10 +-
>  15 files changed, 564 insertions(+), 76 deletions(-)  create mode 100644
> Documentation/devicetree/bindings/display/renesas,r9a09g047-display-subsy=
stem.yaml
>  create mode 100644 drivers/gpu/drm/renesas/rz-du/rzg2l_du_subsystem.c
>=20
> --
> 2.54.0


I am happy with your series, as you have addressed Laurent's review comment
about dynamically switching the DSI output from one LCDC controller to the
other using a single DRM device. The binding has also been reviewed by a DT
maintainer.

If there are no other comments, I plan to merge the next series once it is =
posted.

Cheers,
Biju
