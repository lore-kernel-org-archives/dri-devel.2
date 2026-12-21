Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCD39606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=we1c5hzD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2C1A010F693;
	Mon, 21 Dec 2026 14:07:52 +0000 (UTC)
Received: from TY3P286CU002.outbound.protection.outlook.com
 (mail-japaneastazon11010046.outbound.protection.outlook.com [52.101.229.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DD13010F693
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:07:45 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XHzzs44v3nto+p8PWZc81tPJHVXLQtNyZS18eDDxSArYGV5KjKiRqyp420QGaKjw4W1kyZ66GT8yXgwkRYj8TZcNsvwIODUtvqL59xqqKteb/YHUJ+1w892jAc2ydH9Y1IgpryXsd2GNUsiRrKXp7p1MRopEuFUs5sVp6kwNmHPbLeoJO6edGXWww8zRU9pm8Fmsz/vYj6/gJLwD/OAXpdY/LyJ8pVq0z9JvyU1o+6HT+ckXPI9fqS/70+CJ0UmLkg6O332hp++4wE364xXNquPlgjJj685SnXge3ffCe3lr3ZksiQ8ritpR1zG3G620vfmUmsQMmi8ZPIATtt/iNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=44hKDTX29HHXEpDCKnUrojWUjKAyvKFxNDnzMFzdszo=;
 b=fs0bcbcfvgwiPhzchPLEe+WFhawbjArRBUbJjH9WkKB8Ade2MiPThV8slwOgmNRW3fv79qax4xAvbcqAaI04DSdpgu7WPiC0PMAkgqp3fogxkJfdEJxD1iLy9sfvkShkwuIVOYf+tqyJU+5snKW0QUortrpGMn4jFjzYZea1aSuSHXRQGnlPKbCG7Av2Jjsfq66t8mnfybqOsMYqC4AdcGcfhJnuRsrkXNDgUgxMTO+eK7PZz/l7g+b7lAhLVAenEpwli1OJL5uEQdmuKED1rR29TrvOITyzl9vJWLM+VCA4G8l1d4QS410K5Gk+OueR+TX6h2iOJO/MPetOxUWgrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=44hKDTX29HHXEpDCKnUrojWUjKAyvKFxNDnzMFzdszo=;
 b=we1c5hzDy238UXBh1PiLDBUyLl6MYLPKdKodOalH/SPFWt93glNB09SYc345a8h/KzslHRT8zFUSTvqf4b283/90MumIw+E9wbKmeSYyptS1vrul6+Fk++EiU8rsMmilFT6b1ZXletra586xONSqcMESgle2yCPW232Il4/y83Y=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by OS9PR01MB095850.jpnprd01.prod.outlook.com (2603:1096:604:539::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 14:07:43 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 14:07:43 +0000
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
Subject: RE: [PATCH v11 09/13] drm: renesas: rz-du: Separate the DU instance
 from the DRM device
Thread-Topic: [PATCH v11 09/13] drm: renesas: rz-du: Separate the DU instance
 from the DRM device
Thread-Index: AQHdjuN3zI/OVe86RUC7g3YVfIlXxrdnitgQ
Date: Mon, 21 Dec 2026 14:07:43 +0000
Message-ID: <TYYPR01MB66034EC356B0BC44CB9039DC86592@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
 <7dafc73758a71136fda5d32bf10385b8296adbd6.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
In-Reply-To: <7dafc73758a71136fda5d32bf10385b8296adbd6.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|OS9PR01MB095850:EE_
x-ms-office365-filtering-correlation-id: fbe8ab6a-342b-482a-649d-08df5f6bc7fa
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|376014|56012099006|4143699003|11063799006|6133799003|22082099003|18002099003|261102123227099003|261026140227099003|261026121527099003|261021121427099003|261022105027099003|261022075727099003|261028144727099003|10067099003|38070700021;
x-microsoft-antispam-message-info: qKZAN3OzZpUNypZTKr0NJyhPKUikPtchSapLH9cNP0vliSO8RrbXJATXsJsHyTiJMVJ3aSHj1FwdeXgsvXC+zn6+8NXlLPweGXipy/+UWcj0VuPbiIxndH0Sz2sK7whScRBVCmLvWMvyFrjsTFZ+IHzKX8N4c+lRIsOWIlrJORxpDesSvrf9QfbC2DzEtaM/TLF6NO5l31owjio6lUQmcSXbMUum6Xwka/eySYjQNgOVrIpGn9YlfyJP95brhaDF8rvbqWqWSPSbrNUmLYD47PL08/lbqRikEFcY5tEayeKZuV46yRyemQh3NvV1s9qtprk45cDROl2qbgrQRHo8BylkmPnnEEqEF7OvYhtV/ZdbQg+tOxoq+rvUGG+WJT11v6Bgt8V8AbRfdE+oOn48KNIIZkJRFFItJmi1KjoFWcy8dfWCI8yI/38WZN+2g+WbGsuDiZM97CVUIkO2m67MZ7JECZBB7xcD3IfO6SN5tI92fDbLPTPBfcdEUatnekuc5XzEyC3EKaXLphD/RE1icgI55P6h6OKP3Y7nT1bfasSvlNcfKxWtb5cDppqsUzgbabxiTH7xCv8zyI5pFsngYX7hY19MvssMH+FKl075DJL08Bgl4a2vr17/Gp4Z/o6cY5FWc2rlTaUdACRag2yebJ0HdnHQUwX5oupIbzYgtA4K+/XmV9W2Y6ne+6yFIWC2Qj1FtNgcLqkKXfFoQYoey5/Q11f3X2UZGLB5ZCPpYvI=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:TYYPR01MB6603.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(4143699003)(11063799006)(6133799003)(22082099003)(18002099003)(261102123227099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003)(10067099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?1CmErKx+zgCWGGAmmo6V3RAoW6FpXt7BCk45uNnfQ8M4yskc/onko5TzTi+0?=
 =?us-ascii?Q?Nm5KlVVa34oFERsyAVFz14zLOaDGeUUFUS0gv5TApcaPLSrBUW3mwmAauEy9?=
 =?us-ascii?Q?VVC3mUFwiov9jT7yvjCReP+iqk7vILbzfHzX6YRcKVkEjeUTxI9QeLrA2Qvq?=
 =?us-ascii?Q?eNJSNyCey3vJ6I5738nNBHYgLlhj89EDO/TWY3KdmV8YEMkGpjN4r7SiJF9P?=
 =?us-ascii?Q?8KvMGwMAMQ0lPgvN13JfCVV18JCfXx8WmpyZpbSAiPp+Ej66Gr2wdXSRF/6X?=
 =?us-ascii?Q?JSw9oWPp8KCwg4t9AYMKyWfNBPqpFki+WiLJiaIM80ryn5O0f4n5btOlbNpN?=
 =?us-ascii?Q?bZyhy5lrBqx1uiwvzicXhpeb813yo+U7+6nnGxhTS8qgX1bCYMaagx9bsNzx?=
 =?us-ascii?Q?hPoMtcJCiBlLsyNioci6EUNsrqqCyzJhbYnW63bf04lwHGNQp5oipNel7bMq?=
 =?us-ascii?Q?pfaOh/jr5z/zf8DS1Glyf3lHuHj7NJnINrsZO5Uw1S7XxSFAlbGSIdd5zoZ5?=
 =?us-ascii?Q?lWKFr/xzKf045pTrN95EhvskIkfaanT1GQfkmfgtDisSyI+Ar5EqNzjhyy9N?=
 =?us-ascii?Q?rprxF5nC1BSC9qne/JdoQtsLcCszsBW4nEi9CrEECxOAlkiw0lBt4Rkli0pK?=
 =?us-ascii?Q?DyGS0nS4rNZs9RhEPwf3uhJ07SinR96aQUXZiVvnZTXbtwsSqFxACPOSoD1/?=
 =?us-ascii?Q?oPxUYmUOGMc0Z41mTyXGjjdB4R7Ep2lQ5VlbokOZFAjbhC0MoejWfn88NnnT?=
 =?us-ascii?Q?FDMOnYxVqpI29gxHfbPLxxpz0/EtXpTj4/PQmNsDAffuU2kVH6agujzL+GYd?=
 =?us-ascii?Q?jadlF6WoKjvCCm3bSL4Ogh7awtyD5rvOodlCzN4vAbeJuIwSIVGkrlFX50tS?=
 =?us-ascii?Q?q9Xt3kzWpbUqThKC1J+c66PnrYLS0hGUpHpnZhUoq4vkcTQktH9HSS+HiS+u?=
 =?us-ascii?Q?LyV0UlaGaFzdJoakDMtP5syhSjKWTmkoljFr9UGnY9rKewz8xnQNKr60J4Cv?=
 =?us-ascii?Q?B+YHYIaLRfsfrXKxFEtUIj/MMTOYbfJRxZElv0PBpPQ92/IQcj03ukT3y/Ye?=
 =?us-ascii?Q?FDNSzns1cmdZCk2kPTsLqhHLl3oMwmdhP2rptE40tIjaomM4np80pO4NzRAB?=
 =?us-ascii?Q?0T3UPSP2BjgXAufxpxh/at6+445y+WOPczyhtJXqK421bpz4Bpl2ZiqYkmCo?=
 =?us-ascii?Q?Wy13Z4Q+3pmE+icSCK1/+O/BNm67ELRYGUxLmEwTiJjcDMLHeYDKmty1mp8D?=
 =?us-ascii?Q?ovDG1dfvxuRd7vdI82qKLzaTkbjgJxJzm0OkAoRA3LA5qjb6D/uCkb5s6EoF?=
 =?us-ascii?Q?IUlQZhJ1f8Wdgqjc6Mq9UVcAOfpZZoqiGRFC9+1ojg5OmMaVrE6ePkiFnX+I?=
 =?us-ascii?Q?qekxWQO0MHU9KWFnXDJI44VMaqn9m1nLZjw06XxSj4f9ozIlHiqcnLhtAycW?=
 =?us-ascii?Q?D4oiO0/CjUvObWM8r8vHr07pbTE+Tq2lBw+lpZa9E31l55DJGrF1U5AQ+nxR?=
 =?us-ascii?Q?XVc/K0feRUaEDgEGyAqdEzXknHDDLU92d5ceCwkaiOJOjZY/y15G7htMsyJ2?=
 =?us-ascii?Q?kPVeyNwYh7r3pHxM8gZtsUBTfA+QsdR64eIlolUJMwPOhx93yltHHg9o5SHA?=
 =?us-ascii?Q?iBQFVmyNU6XuHXEhWw4/lbu4ophRjKUFLCulIo6xwp0/Z4hH4/HRnFDAPHna?=
 =?us-ascii?Q?ie9Bf8FpjtWPzIPuzyPYL3393Jv49MwSbUqG1+VSXaujNzzmFHYZ511lneK/?=
 =?us-ascii?Q?s2dwBbP/Iw=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB6603.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fbe8ab6a-342b-482a-649d-08df5f6bc7fa
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 14:07:43.0814 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: imWahWp1WwCCcG6phF+++L6kFahSyiKhRznw3weehPpVrZkppOuUCZZSdIResn0upRLL3KVs4Z//gFQ+WI2Y0Mmi4RboR9zGid9igGumgAE=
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
> Subject: [PATCH v11 09/13] drm: renesas: rz-du: Separate the DU instance =
from the DRM device
>=20
> On RZ/G3E two DU instances share a DRM device, which can only be created =
once both instances have
> been probed.
>=20
> Move the allocation and initialization of the DU device structure to a ne=
w
> rzg2l_du_instance_init() helper. The structure holds the KMS objects and =
is allocated with the
> DRM device, as they are released with it. The registers are mapped there =
as well, and the DRM
> device is stored as driver data for PM, remove and shutdown.
>=20
> No functional change intended.
>=20
> Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
