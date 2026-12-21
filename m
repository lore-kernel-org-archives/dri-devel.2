Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A145606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:18:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Q8o0KA0q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F04E010F6A5;
	Mon, 21 Dec 2026 14:17:58 +0000 (UTC)
Received: from TY3P286CU002.outbound.protection.outlook.com
 (mail-japaneastazon11010026.outbound.protection.outlook.com [52.101.229.26])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 26F5210E06D
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:17:52 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pG0HafM+oiTboZTtVxZsl9AojgMz/229s61KuJPY2NXq/MX8/JucR4CUxPaROoKCbk+rleS4/UZtvyMLQo76OizuFiYsgpZrznZjbO29vnEqookg/5+7TRqFfwAjzOkukIOvQZTHfz5WF4GggCInZY+4FciG/qv27WOfaJymBhyQz9uTBlIS8t2iM5gOF+PDYT5LaiRa4y13WWeErnf+OKcE8BMTg9mQlfhfRSnroUoMCN7XkjBDhkfAZwqfisL03AsE/q1gXjYtLS3VL3ZnrjhbuAV+ZAbU7Y78DbLBy+yLcBuZ1SLGaUzRkApnOVJ63WyU7BX0e+3Ws6fe2inKCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0ZKT0DbaEAcq3rKnaHox9bAZh5dPz3upEuOAtpsZxEA=;
 b=pNTB/EtL4SF8qDNnkGV4I9nwfkbVPMo6aY1J5nGd9nNUiEjEz2NlkkQ4fgSDWLOWemwjrYHp7IkCIDrs7A2Wcczq/uXMCPt6e1x0PKTw8E3VuQWARD8CumthwX1XDDHCc60VNOYne2ROFiRb53TVdPvYd4dxOy4A5+zpBQM0oZhKzmoCqePUVVo91ylrOdJtoraYhb5mbID45BgKZG0nYcrge47vgZ4nCoxRmctS+ICie6QXm0q7f6vrZmLquxkq9sm4ZxGhZTZEawoGYNI9hfzOM87nGzcI+fFWYHGKNVYJXwid7FfNHdxgsoXdTlwx808ROQ+HwXIeSrcmINbaGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0ZKT0DbaEAcq3rKnaHox9bAZh5dPz3upEuOAtpsZxEA=;
 b=Q8o0KA0q/RI2ZYKwDex5SX647jZ6RYOa4U2OpM1t8+NMH7vocRN/vgePkRpV/G+36I7Z5pWDkYNV2UUBJX6V9mQeHz5zSPoDc1cFZK55G1mdiPzgKliP/nly8tntuKP50cGglqkd0gIX1WQZ5rfCi4icOb7wv23n4uhV0fvegrs=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYCPR01MB10383.jpnprd01.prod.outlook.com (2603:1096:400:226::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 14:17:48 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 14:17:48 +0000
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
Subject: RE: [PATCH v11 12/13] drm: renesas: rz-du: Add RZ/G3E (R9A09G047) DU
 support
Thread-Topic: [PATCH v11 12/13] drm: renesas: rz-du: Add RZ/G3E (R9A09G047) DU
 support
Thread-Index: AQHdjuOC0WKwuoxSkEKjyIWwntA8Mbdnji3w
Date: Mon, 21 Dec 2026 14:17:48 +0000
Message-ID: <TYYPR01MB6603CA83CDE05BA1AD54EFEF86592@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
 <6a92828d491a41055f5f8a1ca049a2c8ff8041f9.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
In-Reply-To: <6a92828d491a41055f5f8a1ca049a2c8ff8041f9.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYCPR01MB10383:EE_
x-ms-office365-filtering-correlation-id: 7311b36d-4f73-4e62-a3f7-08df5f6d30e7
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|7416014|261026140227099003|261021121427099003|261022075727099003|261022105027099003|261028144727099003|261102123227099003|38070700021|11063799006|4143699003|56012099006|10067099003|18002099003|22082099003|6133799003|3023799007;
x-microsoft-antispam-message-info: UQm8qcpxz5ZsKats3+maIuD2Kv/4K5AOPCAHDUdCCapo/PNmwyUJ1mOt/MDzxESSzzTwi+F3fGlrGp7kebtJgc1zIhDD8J5TKF6SWXiZA0AKFNuCtHs+EmM+qUPl6TsPjdZv5VGTTWKNWvkR52/h4xHFy6O7lx96EsPdeWFztVAjS/TS2/2mhXfgK2Le1Jshj0G6TSjyvRBlrxhMPsVYtxIqjQKpJJTUAPmYXmy9TyLtah2iGwmTdoA1BtOHFmEIDIv0jRD1pQ/gusflH4jFnY26T3HWeaIESUL5BtDrcRucHb2kW1yocs1JUOZUbtWPDy7Q9whFxpTkrZ1SXs9Y7wfcrKrGdTJY67PAjqon25bWdC2Gha0Pf9R1Oq2GvWrsm1YD53FuIE02CYgSL4bDKnc0D8Jv498Ww0MimpAhRV0yAmKo4qB9kyg4vDE5GH/HstY9192dHbpvVBjF+lcGkIr4eM38uDCc4FABk1Sq8C5zYq1xDfRk9BDZYGXZjcif3TLo5g1npw697SSEzHO03yoqLIL+kPLGZqLRiv01k2J0HxmlE+hQakcWtRWrWc/wn/4EiYl/4gPDUkgN2FC3Bq3QYSMVNIS6Fj7j85L5vUH407VbcYKqQriAPowHg1vEoNPDRp9lfndgAz31mfGeMSUrjkl8I1tX/lIAwc1PPvII8MzquhiB84cppjPTbBnOhjUba01Q0V0eICwdF9qbEKTxr9v20ypkxNqu7E5Yz+4=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:TYYPR01MB6603.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(261026140227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261028144727099003)(261102123227099003)(38070700021)(11063799006)(4143699003)(56012099006)(10067099003)(18002099003)(22082099003)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?3SmlKMJoL8uS9z+5A7JkQWA10AimxWePY8uikHP0atwOdGs6LgaVBDtFLzM8?=
 =?us-ascii?Q?2uYJJQltf1eXItmxWP9VT9oUGO6kdSPRU6RL/JMMPZg/Rc09w3QiX+wYNMfL?=
 =?us-ascii?Q?sbbwj6G5Aky1jG7WgCb+zs7fwNtrU9rr/Mhdnk6s/VXFwmkOUefgOMYHoHFW?=
 =?us-ascii?Q?JkBF3ihhEdPe6ooCM2RZ3jDVkqE+3e2CZTTDHpIMRIx7pDRbjnqHrqgCTsKp?=
 =?us-ascii?Q?vZSZHr+IDMRlSWqScsiUQ61kBTlg6UCWMvYNQVOkPDPAJcp35PAmDyJ2/aE2?=
 =?us-ascii?Q?p/HyxlaviPOIJuQmnE7vOz1tTdXpu0/fPo4/FDsHWgapE4sb0oQGCEe5vHL6?=
 =?us-ascii?Q?2T66UwdBDGOVAVjHN85ZGrZjIKLTsGRDoILs3gXT+tMc010nhB6wUY3+ilXP?=
 =?us-ascii?Q?2i2zO57Ortv412C4lZYi++XVgC0Szy9xZ1YFo0p0j0eM5xg34B+tfQMM7YZm?=
 =?us-ascii?Q?7rpQTfJaMPQAEHYCpRwbGnAoqxCiL+5NKntzQggywj6LOqS++7EHTccwdQOc?=
 =?us-ascii?Q?a9BjKMLqEs5Cn8fBhSTgMGbeSBn5t6HFjhWCkwpdAHOJaO1BeKFjisgxuczh?=
 =?us-ascii?Q?LcQZg/mzJ3gDd/RZLHiEOdJcYmQcpEzvX43j6f+8v9pU9Ds7IevSogPrxsQM?=
 =?us-ascii?Q?jNTxTEDGRTXmsJwTffRVwp3eBPJr/Z9ABA7H5WGc3iAYBD6RmyWGT0HBVFns?=
 =?us-ascii?Q?3FCr2lJ0OZHwHHa0BUsh3sp3JigMuP2NeiyY8Ia6VCN9Rh2t16gB3uXMtXIc?=
 =?us-ascii?Q?szVfRMKiGTbC2ks0VU3Bajr//Dte5fyNsclYOb8DtcRdOJHlhkm07MdumpIQ?=
 =?us-ascii?Q?a/6MuEJufv6YM3hWp7J7Tm9e73XyrQy4aVxBZkxIFMVfiJnloXhs+hHLznOZ?=
 =?us-ascii?Q?to2F94uJc9u3Fthx85zGhL16lxE+KjjY9hslROJCNyf2zKNREDY+FYtrNqWL?=
 =?us-ascii?Q?4OfjaU10TK+PwPvZ/cKhJQAHCG/w6rQnVERDf2bDdvndZswPkopdANzfFY2A?=
 =?us-ascii?Q?zY7n6bS2vQ8NoHMbF/yuW8y+y8zqUwqBJNncCC6cm5eoVRRK1dwsGmAGKAtz?=
 =?us-ascii?Q?CwhJ6XIP89pebWXA3JqaB2uJbo++1F6uHhgKpB7HLCD8wcWsY8Oh8A9M+SVm?=
 =?us-ascii?Q?ZPYtaX5JJGQ6/WiLm4HZOY6bhZPbv0z9BSZIuzOBw/JDybvcHoI0HPm6YgC5?=
 =?us-ascii?Q?Hy7WAvmGXvkM+4qo6feozK8nyPlQlchOKephZebNu0grKL4KCpXyYb83MKxD?=
 =?us-ascii?Q?Pz/EBIX5o457E/c6Y88wq1/9oRRreHqTurDuft96NxssyVXGUju0QKaQg16W?=
 =?us-ascii?Q?mOqyznF8qjcUlkRF205eXUJGJe8hCgRsvmL8/kW9RfOyaN6LwkkygPyiZ/sf?=
 =?us-ascii?Q?ZqmEUQRPjTHhYhNa0YXGbNqRUcUbzd1hQsoX/qnY+EsbxHwRu7lB8zO1Iiw3?=
 =?us-ascii?Q?Wmu5txBuGCSG5nGnBmEbuWFoqSrrzANcabk/fOS6OUcKJgTX50ymMS+0bnbR?=
 =?us-ascii?Q?ObqRt9FW6yxhKHZ495Fv371wBjv2acTV1MYM/aaO2P8VEBApCM9yN4WnV0Ax?=
 =?us-ascii?Q?qyBxEwzVExDdGFeoX7TNjY98yhZCfrIzBA5xBr+rz6FoYEX6iP3Rjvc4klbr?=
 =?us-ascii?Q?sCx7cEYDAwYYGbWHRKk+j4XqS1aCGMn8bIAd7mkt+5A/tDGSMkOvN03+lS8W?=
 =?us-ascii?Q?rbjv75cj740FTBRGGmOD9ULDuO7SO3341BqIdH3n7SU6lzfPHcUPIIbBJRDx?=
 =?us-ascii?Q?ZMI10Br3Xw=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB6603.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7311b36d-4f73-4e62-a3f7-08df5f6d30e7
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 14:17:48.6448 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: PTJBc47xJN8GwXlckC4SsMVizqMapfg7rFtS9qr7Q2iJIs0XTk1F7UY7wEnW40OkkwujEtTM+4UY74nifidCCIPMjWz7nWsIII0FO90XypY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB10383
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
> Subject: [PATCH v11 12/13] drm: renesas: rz-du: Add RZ/G3E (R9A09G047) DU=
 support
>=20
> The RZ/G3E (R9A09G047) has two DU instances which can both drive the DSI =
encoder and channel 1 of
> the LVDS encoder. Expose them through a single DRM device.
>=20
> Request the LVDS duty cycle for the new LVDS channel 1 output as well.
>=20
> Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
