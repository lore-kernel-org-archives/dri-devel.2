Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C78BB606A33B
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:51:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Yoi29Akj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 352A110F642;
	Mon, 21 Dec 2026 13:51:35 +0000 (UTC)
Received: from TY3P286CU002.outbound.protection.outlook.com
 (mail-japaneastazon11010060.outbound.protection.outlook.com [52.101.229.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 04F6310E97F
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 13:51:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YJMdcB6p9aHKY7+nV++8Lr4hFgJgZT18oqFlZIgnajJJ2Jk0jJE6FZY1Q1prj8c957wYxy8n6xFho8eaCN1AWYmMm55Q5149iS4f0z7MWZcBFtUeptnnVWZSd0U7LJvWLKTMjhvNLnQpgtk5C74Pb2wPfjeU7FlCQdEvSAhEuvnZNgxzOiIBftLUEhmQuzLd3uEq7XjJKaL8dL3kZ8NI3LHZjwTX4QgZXIJKMilRm68uH4qxxych5WJenFWUPm4EEeJEPLPWyZZrc9R/CgvhsRGScX7zXX+zeLByxLfkn5e0ufC7F8++fIxA3EwvZQ4Bz6i05e2Ds9yuIg5D8DO1yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TsAOVBastLpKx9CuHWXC74cm0Ypt2UPFPRt8cQGcFL8=;
 b=BNNIGgXe3eY8vbJN+TQU5z8WtjzjYJgLiTjGKDpXOHmgK9jfctjz0lq6UbnE2l33RCpeAw7rj5i/6GZLnKOpHaLOQwaD909pV7tpKJqUs6NtQmZjPU6o6XOppMm4sjJETqZDZQXjhQZE/YQyFUuMJwKUrD1Qz85RU9yoQOGaTYgZnz1GO1xwioF6ozgHj/vigBoABkzwu0oyhO1ZwkxnJWAvTAy6Q4nxQZ6bDquFLsGtTuhbXLFqYJh9ds0ZYRBfiKvhniqWEZvg/dZdnoD4MtDsjzOc8L8tzX7seQq/Jblwtx24Hjy/lf31UDU885gScoh5WeXE1aD4mGrsvxDyKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TsAOVBastLpKx9CuHWXC74cm0Ypt2UPFPRt8cQGcFL8=;
 b=Yoi29Akj/XNEhkVHFmJL1PeqlyyUPccSJQLA6Z0nw41JrQzTMHk2knAB5PKEkOISCtzFFJ+4bfDuhcovaWUEdtRFiClj+GS9m2ICKI7ZtZLDD6jrfTx2nuErrnfKmy+lJWQybPtE8msSK5dB/0wCFcSVcKWefuYvnhAom1rA3YA=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYWPR01MB11272.jpnprd01.prod.outlook.com (2603:1096:400:3f6::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 13:51:25 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 13:51:21 +0000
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
Subject: RE: [PATCH v11 01/13] drm: renesas: rz-du: Count all registered
 encoders for the possible clones
Thread-Topic: [PATCH v11 01/13] drm: renesas: rz-du: Count all registered
 encoders for the possible clones
Thread-Index: AQHdjuNXTpuDIcJls0qRbcoxOzMzT7dnhlmg
Date: Mon, 21 Dec 2026 13:51:21 +0000
Message-ID: <TYYPR01MB66039F5829F3A89663DCBAEF86592@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
 <ca0bdf17f0a92b10e1a1bf5dabeacfd630c7f56e.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
In-Reply-To: <ca0bdf17f0a92b10e1a1bf5dabeacfd630c7f56e.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYWPR01MB11272:EE_
x-ms-office365-filtering-correlation-id: 4d94df8b-098f-41dd-a1ef-08df5f697eeb
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|376014|22082099003|18002099003|38070700021|261102123227099003|10067099003|261022105027099003|261028144727099003|261022075727099003|261021121427099003|261026140227099003|261009223027099003|11063799006|56012099006|4143699003|5023799004|3023799007;
x-microsoft-antispam-message-info: xf7OZyY6C/xjwZcSxPoUjVuLGsh/JWz73WE6D84rOat/aafSeLuSYRlaWgNahFuMEMj5aj7nBf1wa0KQCqM61jAYWRzwQwMIjep7ZI4eoQ1+O70zN0ZdGektw4Evw8Inj+pLQ4eCOrHxxsNDV0fprX/MYSSlmIfsDkjvPMLbQLFxgMyogmmpIDY4axBSPjjuM7hB7nnPVS0SVEiHNFkWd4Atn2HatRAFa/xriTz0Hy3fdhcNhgoPhgbx4HQ2b85umi9G3g1QwPItB1V5otuj5tFUJzL4hfxWZ6CKOPjlrUbhXX5Afmrb1t8K8ZuXojLnwucD46tAmYY1ANZwTZGg4yFDJ8IUV4YUEgKjPvsoJMkkUkTzMVQBLHKbbs/PdnYdJeKG8i7/8wBItwszHbZAOdRYZKZ3L0i2FIdbY/i4IWu9qSD4ggEUG3OzZ2a0eKRA2SxGSqv979OxjrYSykNI3bqI6FSHkNz1L4F6QDcW2IJlC6MRUhV+QQBHaUZrVhP4EXseCt+ohVTRiSqVJXLM3HLcdLyYu15LwVzWtJXbCxarv1pbbszwTag6uTmMs1o5RbqT2/hqQKvxJdV1iS+HZhVy/CdYGW3BpyJPdyHGUu+ZlFF4abdTG9QO7/lZwqs7z1xu8ZZC73SDtLINXeTKtNwYsTYpqhGFOWwn/qvDsBAcyQMNuG8CkbXg8DeYXHzsizSxSbFiAljyB8CwlNW1okGM1alIQKNDBmN+NiogoKQ=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:TYYPR01MB6603.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(22082099003)(18002099003)(38070700021)(261102123227099003)(10067099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021121427099003)(261026140227099003)(261009223027099003)(11063799006)(56012099006)(4143699003)(5023799004)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?BneLeAKJ96do/A2rwYUKBMO0tAZ5LmH52yLl4Hs731q+IvXm5YfJ89M+CJ3Y?=
 =?us-ascii?Q?HevvO51mKKMouxDfBDmbpwHH0NjdHsBrGVfeOCWxma9GA+Iii0BmmB8x+Hvi?=
 =?us-ascii?Q?FV8I8+m1KIc8C+pPfHre2YxWsjTOjeAunxZDLuCaPryBTl3T5b8b88oh0C4t?=
 =?us-ascii?Q?1mb12QJLFjZ4mlIUKMi8xF3xdYVzy20ACYlbl7CPJ+inmL8kA0KaMnyIfzXX?=
 =?us-ascii?Q?ioIx+LrQToNtsyvtJBnnAW+ny1nX90GDM9EVvyQj/3ktfP3UALhRfRXG0jX5?=
 =?us-ascii?Q?TQdVowt8PWly9VhohErsePX1n5PIDC5lMDqod/a1Bcu+HZmx5eJJn2R7Jclb?=
 =?us-ascii?Q?saZsePHElbf7WrM1PtRa2wTDPvEJtEGItepFm0qYDE+ZtXm1ChMOyEWgmCTc?=
 =?us-ascii?Q?n1Lc1JRxw+1QX9VAtvR0kXUL3HSRQj3vBKzeh2zh9lT++44Q0Bh2/+KCNdHm?=
 =?us-ascii?Q?sfusoTzDKDQF1WZKKiMY58Vu4bWQ0t3j45IaoKRTFeveSyUE5YtAowIriKnh?=
 =?us-ascii?Q?bsJEhjYVdErV6aI+5pSclbLLjO3BRhLkpupdZpcHcxc39+2SNLGJCSBR4JJM?=
 =?us-ascii?Q?HZlJ3bSbbEekHLl28+GZ9W7jrVDD7owWOofYCVUzsw81VhjdpaU1YM2sYSAc?=
 =?us-ascii?Q?19T1d4B7laa0aTjIkiUK5VUtzCRHuWtMaAyndfgvh0/jGkxMt9MU+r0irmPW?=
 =?us-ascii?Q?xWE0ENptg031q0DdxZdW7q41zI/Vy+ABicSyZW2tNXDh1KZv6oeOmOVobozX?=
 =?us-ascii?Q?lha4kp7IEN0UaCmcopYeNtAM85nqLXI0v/GU3VOUWpwqRXgdNQlmq6ijpI7B?=
 =?us-ascii?Q?FYTYPtA+LmdzvuV3S/Yf3NvvtMI/Dq9UxJ7MOny/gIoEP0NQn8sTc5ZnnTso?=
 =?us-ascii?Q?QmjrB44SJmThNXtdRSiiHSFglkr2mrZFN8SVs5pTHRwsvXBG29ghu2WNjt2L?=
 =?us-ascii?Q?kSoSyVU11exRn+aiQIBOL8xDVGG9SDz43BlxJEOsDs4rNM7caRhZ1CeUmQ9X?=
 =?us-ascii?Q?/bz5Onp3XKfebypvRhYBMqFEuH3flUqLj+ZIqcrk5p/xVLpUmCOvthJbcvMj?=
 =?us-ascii?Q?bs5NpcrQXUdISEgxcV7dHYESCiV1O7p2YyJcDVWb7c6OIo5DMspWil0J06w4?=
 =?us-ascii?Q?STbRR0oifgLBCtvhcxYNeO8itYl0tNyr5oqhePnXMgY194NanvbunT7I07w4?=
 =?us-ascii?Q?8Mozg+pvHcqyUohmM1ejnYq+hBSWoHVsuqk3cRM/NMQ5brD1lK4yURBYe47f?=
 =?us-ascii?Q?FGVUw8LSFFJP6L2wuYFZhLAPiR8qz3IWQFICquMShHLBqirGPTcdAuk9ODCJ?=
 =?us-ascii?Q?dXuikMXAPhFNzlV9ViYjT0eCn0tZ1uMYaqPYBGvs5jZd8kynzWNP162H/yr0?=
 =?us-ascii?Q?kz05SK/lUjW42QR4EUSg7isu4x1AjQjZbS8sc40nc/H//0XoLSzb1WmxU4ju?=
 =?us-ascii?Q?IGaxQvPpGvTFNfBZy+sr5hk4oNoeWbvcBTiUf759UFugkaYUEVRnFLakQzsq?=
 =?us-ascii?Q?aXmtoOf+v0Lr2wmXjk31qyYz8SfkmyySPvIchv/9iloBZJXzJ4+7DzRLaViS?=
 =?us-ascii?Q?vX9Rd70Vi12oGYo0agp/ZLoW8nVPxjAIKrHOIQ3PgDBLFhpPYcXudltMYzDJ?=
 =?us-ascii?Q?5l7V7Q+jCU4Wh6r9lkjymCF6yIzb48kbtFa0r6BGv0avKBQb4PoC2ruiwlpY?=
 =?us-ascii?Q?I68TaUbNwjYH3cowWO7jXKPeFpjFYvM4k7f4MNWXeRIDupRwueG7fhi0iF6K?=
 =?us-ascii?Q?ezWdMdjl+A=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB6603.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4d94df8b-098f-41dd-a1ef-08df5f697eeb
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 13:51:21.5267 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: fRJ2ZhrvRgUfWMSk72jd/tXBsYDO2OlRm/14RzR3oEKB6yLQ0dXVTGf9ZODBeuDLu3PK3Xs3I9BAYbj8J6A3T5SU420zTtbAUiSFOj9/bQY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB11272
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
> Subject: [PATCH v11 01/13] drm: renesas: rz-du: Count all registered enco=
ders for the possible
> clones
>=20
> rzg2l_du_modeset_init() sets the possible clones of every encoder registe=
red with the DRM device,
> but builds the mask from the number of outputs that rzg2l_du_encoders_ini=
t() initialized
> successfully. An output whose bridge fails to attach after its encoder ha=
s been allocated is
> skipped and not counted, while its encoder stays registered. The mask the=
n misses the bit of the
> last encoders, and
> drm_mode_config_validate() warns about bogus possible clones.
>=20
> Build the mask from the number of registered encoders instead.
>=20
> Fixes: 768e9e61b3b9 ("drm: renesas: Add RZ/G2L DU Support")
> Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>

Cheers,
Biju
