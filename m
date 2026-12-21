Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20F09606A333
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=S4Yn9avJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7832110ED58;
	Mon, 21 Dec 2026 14:03:46 +0000 (UTC)
Received: from TYVP286CU001.outbound.protection.outlook.com
 (mail-japaneastazon11011035.outbound.protection.outlook.com [52.101.125.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 159F710F669
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:03:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v6+/UfFKYA+R6g4h10UgxBobNkEuVw5q+3hvgXnYY3vkFNlSc2pbQOnH871HVposGk+V66Ou+yQcCmzTnhJxzBPAPd9HGenDQC/8ZfC0d4z8OTadZdNhGwDazMspAjG1/YeDj6m3ZzRwHwjmzRK3FQG4w3YzM/gfTEQHc4ONmJ2369Q5uM4ZDD2Qw/ye/3kFSl/P++cC1IMDrlbmpLTddX1mj7eXY9jRSaw70p6DGNGDr3GmWo+Q+7ktVazH5+SiEbcCDiO7q1DvesTGmFboAsQRBpjsGfnXdbxDdLI+PCjS1ICKI+NbkAVl8doEP1ivtmrGYnAD1v6o1XDXbIofhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ESjkefVvXqptp3ybmRwRiNRiulJXbwDJDmrUqdB5bMc=;
 b=MHEk9Wi67YURgHcICATYdEN/XGtw/q85jCYf7Hn3zj+n/2TGXlomOHD3d0FnG/rDZgValTScTpFuQQTqd8Z/wIR14DkrQl4jIrdybWywIBfBsQNW8PJc+53oZfKmRGdwNj0TDvDe3amM8IDKFAY46cpUCTz0L5NYuHEqgketNQ6VsgfQOAR0uHkNJ4DGSqJPUUMJceX2fBpaVCWxGfWGOQLrwy6Oc/rzDZg3et083T8B3fh2mbZzARVgg/U07gWGP49ufRQugGFA+amctej54khOu2CRku3jry2KKeth6uLNfPCiGm+nZAmKUxtLd6ksHUcYnjQF1itsXQ/cc6hOeg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ESjkefVvXqptp3ybmRwRiNRiulJXbwDJDmrUqdB5bMc=;
 b=S4Yn9avJ+KNR+Y9qhHQNgTs88ZQgP9nrTsm62GKlR7wPd3NdT81veIsglzFq0zHx66DDQfGFzSk1WE8YgNxr4R/6KqvUCytf5+TBHjWBY/9UJXjUYjolb8ceg05Qz9oymNUuFjrOzVMNXrAb1zqXTgSv9F2yGVx0HYKtSEk9X3I=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by OS9PR01MB095850.jpnprd01.prod.outlook.com (2603:1096:604:539::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 14:03:36 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 14:03:35 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, Tommaso Merciai
 <tomm.merciai@gmail.com>, Prabhakar Mahadev Lad
 <prabhakar.mahadev-lad.rj@bp.renesas.com>
CC: "linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, geert renesas <geert+renesas@glider.be>, "magnus.damm"
 <magnus.damm@gmail.com>, Laurent Pinchart
 <laurent.pinchart+renesas@ideasonboard.com>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v11 08/13] drm: renesas: rz-du: Share the encoder of an
 output driven by several DUs
Thread-Topic: [PATCH v11 08/13] drm: renesas: rz-du: Share the encoder of an
 output driven by several DUs
Thread-Index: AQHdjuNzjpYVYBJuAUi0AHItRrxCmbdniagQ
Date: Mon, 21 Dec 2026 14:03:35 +0000
Message-ID: <TYYPR01MB660358C4290E5E40F7B968F086592@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
 <aea4e0a9e4672c7f123b3cf5c3b41fcff2333545.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
In-Reply-To: <aea4e0a9e4672c7f123b3cf5c3b41fcff2333545.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|OS9PR01MB095850:EE_
x-ms-office365-filtering-correlation-id: f7fd6e06-301f-49d0-4b37-08df5f6b3494
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|366016|23010399003|18002099003|22082099003|261028144727099003|10067099003|38070700021|261021121427099003|261022075727099003|261022105027099003|261009223027099003|261026140227099003|261102123227099003|56012099006|4143699003|11063799006|3023799007;
x-microsoft-antispam-message-info: rdbEvFGuSYQA3HAZkCu0wGHliJUDtydiKpICFjgJtiU5h/6Il45UzNCNsjhKj4/eZ3jxTnHCycPAJ158P4gAjhExeVLG4FxDJLTEgtzjHoJiFGfAkLGfnO5n4iX/wTC18wY/COZA6y+EqrQh/Q8NMSMd87MPTtwp5baPOI/hlOB1enh59v7zgqQibwSpvTeBg42l47y9ukqyaiye9I7B78sMGlYO40mzcR8LttZy1neZtwboRPZFVKL2D8hC+tGlxEvnHPdNBVBBMxIK/+B9x4DZ5QdfhMYVISYfKhfXthkbFJDV4KPy5UUc1ieQ0u/xlXtzu19lTnL8zKfcFCPRwr1sRMJMpKwj2aqN3lIAE62GOP8OMzDl0NVIJJjXTT12RnyunnStA7gTd8gudI2EIrmOIyM6rVq+lhKVG99scPAcjp46Af29Ha0WQpjOQ3uMJaI5Nr5YPari10H2jg4cDmrS+Xc3IHifrxauFjA42eDpWZP+EF37qS5Kz3d4R8q1TlrCu6U3BvN0uX27NFkQScEKFkl7hcwgLL3D7bC2zFSSInAWKWgczH96AXyMMUHkBI9AJPLgVrR3arW6s+/wpwv4Ak6cvzitSN5nzuDeC1TcTN6Y2O+FtRdzR6wMCbzt4WpYubW1VSskhfmdIzDG3+zODHa3cmx0zY0EQE2QDmAKXF0RDpnkZdywWc6Ncyia/MckJQ/qY309IJoOQB9FOHLKDL3eHEy2NufKREfzYlw=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:TYYPR01MB6603.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(261028144727099003)(10067099003)(38070700021)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(261026140227099003)(261102123227099003)(56012099006)(4143699003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?hcH9u7dXNfKIPymJltNvqgwFkVUAQ3CoIG7mXk6rqaMrJghWjSrQUi5cA/zB?=
 =?us-ascii?Q?/oCfqy1j5UmIq6cOpMYiv8FCQ2tTOyqOaOwBWS/Il92s9teQkfRXUieF13Hu?=
 =?us-ascii?Q?fKGqyMajKChfOhJVr/XOiRlsSnrGXHpBu/37nv43d/SzqpTORd6pRFDEXVKi?=
 =?us-ascii?Q?3+Ah8dSjtRSiyNLccHoB1fLhqq8eZtCL/ailsL9jsvPw1l6BmREiI7tKCP90?=
 =?us-ascii?Q?s1oqmVJNzxTI20xW1QuLI5i+vmy0Ui8DnXyTSZfujd+8F0mQabocdBHO8UmT?=
 =?us-ascii?Q?LoLjfR6KYzPB0xN3xMNPVKjSeMtCevGndiNnhlJ7KrErPI6S7QaGlwT/x58U?=
 =?us-ascii?Q?caifxeLx1Iftv1y/VzMTJw04zm5rsy1Lcy2Ub7ouhOcIZbaD0v1oLeSCaKJe?=
 =?us-ascii?Q?TjkpYgaT0PPNZgUf32UjW358zCdj3WA0UiD0zhThin+LHkD8+ZLia12L3nZ0?=
 =?us-ascii?Q?hlgyt2QYdXbmugW9zizXrdIFbzbzIg9xxyFPVw8lq5tTziA20FGZpuineg0L?=
 =?us-ascii?Q?H6r9SNEdLj9Jx2wg0WnTASpHsEVqKij25BMx30rfAMJM8M/BAgcWniHdvwXA?=
 =?us-ascii?Q?DzbU3nTs5MqUUzWciGVPQT1jmTJv7xaPcwrwN79Lw9Dc646y6/dEV7McqQYb?=
 =?us-ascii?Q?SxyvVrlNS/l1Gd583XnEtVmxMuez9yuZ8l72TTQwOeFvRZ4Sk09M+iu1z1N4?=
 =?us-ascii?Q?LUnBWDsp5GYGVZVndcHpfcuTg1I6LpsRpKCJ5iBpan6nc9RpMWRB7osf7+5p?=
 =?us-ascii?Q?YslPhFNR35ELFrxIQ4iOEqDoi4xdPIJMvIBUxzUNTUdjd+BlkXTDBXl4jbLZ?=
 =?us-ascii?Q?FV6tT067CQCZR01NyI48X5EChSYiKEcqMoKzMmBcp7EsLO11U8nEuWxDoSWX?=
 =?us-ascii?Q?IwknAZ/IADZekeivO0Dpv22Dc80ghtQMuaoPPP+pxkOpQDqbjiW/zKzuCS/p?=
 =?us-ascii?Q?pQm1PANktdIntP5+1/T5BQgFZNMtJC/CjJnbt1isyZr0MDuVJUDYzH/O2Qbp?=
 =?us-ascii?Q?jmRIHDYbwmCM+5YSduyOKT6NBq0NAwY/W6iZnJG2WvxBr+N2r3zWk/GzKvsW?=
 =?us-ascii?Q?JF87q/UuJ6t4WLCSqvqLP747wCkFQuWwrKHrJMje9q+YKd3OPH4SO1PE/Ycd?=
 =?us-ascii?Q?gmlY69r51+Jv/D0xHSVAIOd6bpyZ7pNAqOCPLwgsD1BeLArmRDo5ZTvVj+Uh?=
 =?us-ascii?Q?UuN9BK4lnGAE0M7Ts0qfEKVikE6jgoWNBhEFg6E/FUYLB9r8zy1NrnogLYdw?=
 =?us-ascii?Q?fMBMvG8Jbs62I73FV80dI41hdwobnq8tdI+/L4P8mao2skKTD6e/sEYwOrA5?=
 =?us-ascii?Q?bEobxeqOaTSO0a7NJMcsG95+/FIu2LR+L2hkkSov4YCmzyl9fjJBz1g5U0wQ?=
 =?us-ascii?Q?vbo1skLfg9tHcBuzvBAB59dVGew0GPnIgB/4cp89VlNByIFC/gIW5RJb11Hb?=
 =?us-ascii?Q?7NmrWmeA83AivP3Y9P8bzDREWQQCsS1tQ43J1EnsxPQICGVjc0mYG35tDzKk?=
 =?us-ascii?Q?0ELSLGeTCmcTOt833K0+mDD/HmFtbum9h0HKC/IRZX+VaMkaxZo76JinqOxv?=
 =?us-ascii?Q?1zyugwQuXIkuBenPJ3moHNDmysijCASlTJtq6mc8O7ynod7CUwp7m0rPmqRs?=
 =?us-ascii?Q?NKu2SfBouaF39c6avMfVqag2lhgzsKmqW2Nl7LqBTNjDl7FD42UCNlnDY7rp?=
 =?us-ascii?Q?ycEj9uhKwZ3rhaMWklxIsIKFzmh9mDNDamkotElJVHQ4fGvZKQKmFKcm41pa?=
 =?us-ascii?Q?uM6OIYRlfA=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB6603.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f7fd6e06-301f-49d0-4b37-08df5f6b3494
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 14:03:35.7354 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 5djlrAsuMekq6CK/cqPqmuKwebibyZJe1Mp9ZWo9Q7meyVev35sMz+wc6xHin2MK/hXqJe3XBqonp/lrQZ70bB9eXs6QHI27bstLQ/+8K5w=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB095850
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
> Sent: 18 December 2026 11:30
> Subject: [PATCH v11 08/13] drm: renesas: rz-du: Share the encoder of an o=
utput driven by several
> DUs
>=20
> On a SoC with several DU instances an output can be reachable from more t=
han one of them, but a
> drm_bridge can only be attached to one encoder.
>=20
> In preparation for supporting RZ/G3E, where the DSI and the LVDS channel
> 1 are reachable from both instances, let the first instance create the en=
coder and the others add
> their CRTC to its possible_crtcs mask, which
> rzg2l_du_modeset_init_finish() then extends rather than overwrites.
>=20
> Without this the second drm_bridge_attach() fails with -EBUSY, leaving be=
hind the encoder
> allocated just before it.
>=20
> SoCs with a single instance are unaffected, as no encoder is ever already=
 attached.
>=20
> Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
