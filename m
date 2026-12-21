Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82676606A333
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:11:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=uyFI0LRi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DBB5810F69C;
	Mon, 21 Dec 2026 14:11:50 +0000 (UTC)
Received: from TY3P286CU002.outbound.protection.outlook.com
 (mail-japaneastazon11010065.outbound.protection.outlook.com [52.101.229.65])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C3EA110F69C
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:11:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xq9/NCDHCobvMFnfQeQT6gWywBV55N5Xmf090lsAw/ZMFCAu3roUdApGmTB7/5Otkcy88ESOB+z2AT35hueINHB3f2IWnDWHRWS8cL7EHNoeJNJJ7F+UxlVQRVM8PBmBrBJwXaUOO7Y+dzK2sjP5OuErgeYhfCdn07lgwKvZeJfQrHZaBf8FDhUIXaKYzGO9um1PleHLpqPVmCPD547cMHeUFSdTWxgsRrkJTBXkuwTDmjDerTZpizJ130NwwzEumvJPcworgICNjyhqQRsMuz0PrjWoniwjvAviY2+3y1yOEvhONibER/+2oaY1ArzF3sviJj87YQa6ia/4lzOS/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+HNnlUoawqyf/qAXuOMFHlK4MmmBoACGRcnC/LHKpSE=;
 b=HrbDLW2EJefEn+x1c68/YJH0rnhcT2MIM9wRMub6ppSaVPZlnAv6o2+3V/B/F9ADFBjLBJoFu0UEQ2g9UGoq83XB7UBtRCUABC7whYF3CRnNDvHenEMfCKijpE9CwULgToDSLmUfFVBgQc3L/qyn3EzAgK9jt6i9K2VbIQkIbTDKPipJHlG6/RhaTvwDrVkoDf7E5mjLy3Evuot37mdxZ7jGC6SNBeR5Oj1KOhaQDQr2+PuNG6DJ1X1R/mghdI4MIcny5Lo4ca7W5LcoKhLLGIHr1C/NpAAlbFzriU5IPz2hhjsJfcJ0ETQLqR5DaSAD0L1Mp5EPCd6FQdBOuJzlwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+HNnlUoawqyf/qAXuOMFHlK4MmmBoACGRcnC/LHKpSE=;
 b=uyFI0LRi/ymzvG9IEM+yuGg8WclJhpkTDFEsvC9A8Hujdn+mLMqnPrpk2b+iP/7/tx2Uhlp0IY3v7PAEPwvjvka6jhqNO8g6WqTlph08gLDZABxl+w5M0aI0/eGfz9HAappCfdNn4Oakal810tUY38Ao5JnIeob02OanQVoi6wI=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYCPR01MB10383.jpnprd01.prod.outlook.com (2603:1096:400:226::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 14:11:39 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 14:11:39 +0000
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
Subject: RE: [PATCH v11 10/13] drm: renesas: rz-du: Move the DRM device
 initialization to helpers
Thread-Topic: [PATCH v11 10/13] drm: renesas: rz-du: Move the DRM device
 initialization to helpers
Thread-Index: AQHdjuN6dAbWErlYtUKU5WOScUUuPLdnjGoQ
Date: Mon, 21 Dec 2026 14:11:39 +0000
Message-ID: <TYYPR01MB66033B3BEE4EFF4E540FD49A86592@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
 <b7233277d2c3ed134ef63b2589b025fce09d6f72.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
In-Reply-To: <b7233277d2c3ed134ef63b2589b025fce09d6f72.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYCPR01MB10383:EE_
x-ms-office365-filtering-correlation-id: bf9a870e-d92a-406a-5a81-08df5f6c54a6
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|7416014|261026140227099003|261026121527099003|261021121427099003|261022075727099003|261022105027099003|261028144727099003|261102123227099003|38070700021|11063799006|4143699003|56012099006|10067099003|18002099003|22082099003|6133799003;
x-microsoft-antispam-message-info: BOlToRrqzFLOq0d58Hb88qAdthX02W5UhInpc1VZU8+BjNdOwT7XV98nOq8pgQ2QQ8c2HhtlVo3xmHnzQSi7pFm1zStGFwXLyBHuPRpZaBGfS6+UUZ+7JJphFkhQPmE6EWUvWcOZu8CjdnHd27TkiZPISAi0Pv5uk08XEl0UM9qImG71m1ETcPjMPyEM/05z0qZBwlcJPMkX7EI5fpXnkJKEbU8yhkmDfak4pkdzkGQ+pEUG6buyWd1WQYy2WbT6IeFNQKZ8Gh9U8jeAu7tsNW3RClipQKtKuL55ikfXOXbfmWmDNly8jwxP9Ww7+yz3ed66khFXrWudJ7OLn3sCGPk4K9pYH9I/1p6jEsaAp4OvWDA2M9PIP18a7ssj/D2ytBN35fYmV26MOWOCObjwf1SA/1gKaF44Fz05hV81Auc4ks/Rg/TOvUzqen/eIlf3L2fb5m3MpE7qHvg7RZmXCJouNOUM0u+rOV8msmSfJ3DDDdq9PoNjggWlB2FMlHbjiEZJrG94ZlBdh7ueJkQPSPLVlByJ+zVpQrSnNPLB1l5RaJMCQD+kOEvVhJqn6t3x0PjTNWTpd4GUwFFFbW3jp5niR8zZktJhhnHwZNEyBDsgxmMVr5AoBKixVU5ORABkW1kuacLcc2aQj4HCIUipS/6FAJcfvQXQXYRFQv142D0saR1fia90X+WKTSSA6SCjuwPNo/FIniT77qZ2PINq7Q==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:TYYPR01MB6603.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(261026140227099003)(261026121527099003)(261021121427099003)(261022075727099003)(261022105027099003)(261028144727099003)(261102123227099003)(38070700021)(11063799006)(4143699003)(56012099006)(10067099003)(18002099003)(22082099003)(6133799003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?FdepyCqJQngYrd09DOsXtOMo//O6K1KvP9dU0YgNKUM5b6PTvdNq6L4WfuLZ?=
 =?us-ascii?Q?YYUHypY6yufOxenPrAZ4wfOnf/+QzchTscQ5QpGI7oYjYNyrWDw27SfQM2UB?=
 =?us-ascii?Q?vsNpGqSebuG/ZJK9JRZwUn0EzIO0QMznaFesyRWVBRiikUNrVO9XHYJivNh6?=
 =?us-ascii?Q?nojUiJcxFipqJGaJ7DMiT4wcJnyVhnxEd/JsgDTfE9gcPek4R3OimWVVqsMW?=
 =?us-ascii?Q?h3AYBLa8zW6swxzC7Ocdk7HRCA7kh85EEMUKJf3LU6PZu1/GMa6QOgZnXZww?=
 =?us-ascii?Q?H6bXdBYsxwbSmB0nQhpOr2C2XE1YVBaAY/e5bkoUE/EDgslj924NciZf5Mrl?=
 =?us-ascii?Q?1B2E7HgQq/kHIEOZP8bzebpL4TGE3DSOHQzJ5rWlp+DfzOxOmKIsnCjulcxS?=
 =?us-ascii?Q?xNgXXN02tw1JxvjJJys5FSbltknlG5BLQBoMgeWjj8tzramEpB1pwigMx10e?=
 =?us-ascii?Q?OmFT5+WF9H5gtt/OSYPj0bQEGreuIyZ8zFuzGOsYxeURWc5QhOqyASXaWcgb?=
 =?us-ascii?Q?VCiyzt/e54/GR9BPe1ks4MvLeKXGv8yvLQvVwbyH+NtWxsO+JLbjiBgP1byU?=
 =?us-ascii?Q?6Pe5mlT+NWXXhKn87T4QHZz0nSACUbYb5f8iqvBk7qdmW4C6SgnaJS9QaxU+?=
 =?us-ascii?Q?BG9h7s8scS7e0mqdEEGQxHletqAYHM7jHjXSU8jQbUUk87v3QVZ58pGXYO4K?=
 =?us-ascii?Q?bS8QM57nTrgfB+TqO2JhX2KVJsBHS/oyZoNHeL2STBwLGD4oWUyza77Khmtg?=
 =?us-ascii?Q?WiVdy4rIgyxVndrVxhgPPjw2gXsd/pO5diuLY6ZuJmjps+ezdOJngmTrIlVF?=
 =?us-ascii?Q?ziAUryEF7gFYXrWG5V2RTO7OX7iCi0wWZ/62J6OvTPeeHtZQ01wi5l+ZzTYl?=
 =?us-ascii?Q?AYD5WH15+0KLhew57+gNuSxSqGeIm8zdnQldKFJXicheOi6Zokv6cFEc1g7B?=
 =?us-ascii?Q?b2wo7l5jsagE85aFCYjjXNQuu9W8lqFZWJIA4yDK1wIAHS0/5oDH6i8SSNia?=
 =?us-ascii?Q?3sxOVsIL9gaEvjracEX02Mmtda274PEJHnfDa1fgub5U+7jAEEooeDQSK0Is?=
 =?us-ascii?Q?XQhawTzRgqTNLE7zzAQBtel+CLG2aBnDhR1gBQ7w65wAXn7Ix53IyaV875yZ?=
 =?us-ascii?Q?BEU/6Iltrux9y60vpVKqqN+JrscbNDXm4U2UVJwsfkiGCN6RU7pwyTLrjb4n?=
 =?us-ascii?Q?duQ65GnF6uZKBseKC4V5jeiwAfvFb39cnjOJQZ6IiNakJ2jyEgFEaLEYEJr9?=
 =?us-ascii?Q?eM+Wrmvj5YhrpyMwdFzTzOQ+kKD8PlTwlg0RhgGldkfUmKiQU0Au8REcT2og?=
 =?us-ascii?Q?0f5RXXw5xXEkkGTNHKFhB6NQDAoOry49HMYJyJInfKUR4eQR2Vp9WVeXdjw9?=
 =?us-ascii?Q?BVe73QFK1rDzHxG+crOdAeoI7yZdc/eyLdz1Bn8JirKKaUuOOmV1FnyxkPmG?=
 =?us-ascii?Q?AobgKTIMLVLz8BOwur+dmupr9yJ1wMAa5jElE4XMalroX0KopGkPczCpAOvU?=
 =?us-ascii?Q?eY1zwraNICEHvHJEwLPT9hgZDtS0/1EEnS6zzwI6QWiScRcnifJPGTaTJmQE?=
 =?us-ascii?Q?3VsJKQcSVJfOF5GQfa8QIfOHE/udLXPUPnKG5r98UKgpdUdGw3irYk7KhQUR?=
 =?us-ascii?Q?QuL6PSdLiyTFVLzD8qhobugaP71HP9biE+pDpX73L7IYooesB1Kym6Zg7oBV?=
 =?us-ascii?Q?FZXTBtqylfamflWChLV5XDZ3HzbTl8bYSKfM04aszHLv3+kEJr3pVfg+aHKZ?=
 =?us-ascii?Q?adOGjqjQ3Q=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB6603.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bf9a870e-d92a-406a-5a81-08df5f6c54a6
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 14:11:39.0842 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: VETB4KbpSaPcdJZmpLtoGNpks8AoAUdtNDriBdvC8W40YaJJ2DtQ/G6VoPvzk4YVGHUvMVEF9hp2Cjrw4/Oz72hf8HYkmesxiD31IxLxBO0=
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
> Subject: [PATCH v11 10/13] drm: renesas: rz-du: Move the DRM device initi=
alization to helpers
>=20
> On RZ/G3E the DRM device can be created and destroyed by the component ma=
ster bind/unbind. In
> preparation for it, move its initialization and teardown from rzg2l_du_pr=
obe()/rzg2l_du_remove()
> to
> rzg2l_du_drm_init()/rzg2l_du_drm_fini() helpers.
>=20
> No functional change intended.
>=20
> Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
