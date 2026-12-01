Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB769606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 02:12:36 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4102D10E0C9;
	Tue,  1 Dec 2026 02:12:36 +0000 (UTC)
Received: from OS8PR02CU002.outbound.protection.outlook.com
 (mail-japanwestazon11022074.outbound.protection.outlook.com [40.107.75.74])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 38CCE10E0C9
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 02:12:34 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JXpGAw8A4vBk2il29tvTpeH8vsM4Z5UPZm+0ClJj15ZUdJh2Z32EtqnzlmvRS2hDTEeKpfCwg1t3TegJUGI8WEX4Q+4zXqYNAEEBuKUwfQt0tKnXO10D6bS1gVETYgEC4l95hBfxG8LVWa6QB7s4lEn+mhnKfP8R5ORy38hdW+1jtEPouo0NNG+nJrh6nW3t0ELApOqTF8d5pwv0DPb9MCMEFFEBW4eS3a+jyBJWBtmbEzQp45Sf+79pQnB/Xi7/yyOkOFC9oXA4r2ILDO0ueKewVFiIxIu46b17qnMEgHyKYwiINKPK0VO+zW53f4UPrecOkFYhTfDfsWYI2gVM4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9ET5w4KcuMkLnxE+mJtHSDM2bT2AQzH+AHEJYkETHiI=;
 b=bEj0sO4gmTJ7j2Cy1rJPA0WSqqf3ttfFF6VUe9LuR9zfvHXxylqO1BaYXRgg5OCNfCCMTwNQAS4ox3GVDCp647BmLSTClV/sNfS0nnQGzQhcS8dhQcYlJlfls6WllRjDTgeSY7LkqT1PtkMcRdOvYbR7t6qM6E+aQFonkWD2zj4tTEd+uaHU5ljd1SJlvntwDoC9JBkSigq5jNAZaVS23+QijgBsqZo8wLYlOMAkWjgdCL/ZSH84nW3QKrdzhXTtyFlIejiGUFgHBAm0FUQzWe6KIUikZ+loCBAl2Iu/KIfaSuIzb1+P72sUT3Q/id31MJFN9nJOVuBdN8rl6Ux1gA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cixtech.com; dmarc=pass action=none header.from=cixtech.com;
 dkim=pass header.d=cixtech.com; arc=none
Received: from JH0SPRMB0074.apcprd06.prod.outlook.com (2603:1096:990:63::5) by
 TYSPR06MB6502.apcprd06.prod.outlook.com with HTTP via P2P;
 Tue, 1 Dec 2026 02:12:24 +0000
Received: from JH0SPRMB0074.apcprd06.prod.outlook.com
 ([fe80::d5a:16db:d97c:df7a]) by JH0SPRMB0074.apcprd06.prod.outlook.com
 ([fe80::d5a:16db:d97c:df7a%5]) with mapi id 15.21.0688.001; Tue, 1 Dec 2026
 02:12:23 +0000
From: Luo Liu <Luo.Liu@cixtech.com>
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
CC: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, Liviu Dudau
 <liviu.dudau@arm.com>, Russell King <linux@armlinux.org.uk>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>, Ayan
 Halder <Ayan.Halder@arm.com>, Andrzej Hajda <andrzej.hajda@intel.com>, Neil
 Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, Jonas Karlman
 <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, Kory Maincent
 <kory.maincent@bootlin.com>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, cix-kernel-upstream
 <cix-kernel-upstream@cixtech.com>, =?utf-8?B?V3V5aSBTaGVuICjmsojmrabkuYkp?=
 <wuyi.shen@cixtech.com>
Subject: =?utf-8?B?5Zue5aSNOiBbUEFUQ0ggdjUgMS8yXSBkcm0va29tZWRhOiBVc2UgdGhlIGJy?=
 =?utf-8?Q?idge_connector?=
Thread-Topic: [PATCH v5 1/2] drm/komeda: Use the bridge connector
Thread-Index: AQHdgMFCeCFQXckvckGgjbv8zY2curdG32gAgACOg4A=
Date: Tue, 1 Dec 2026 02:12:23 +0000
Message-ID: <JH0SPRMB00747EB784CB7EFCF887E1CBF54D2@JH0SPRMB0074.apcprd06.prod.outlook.com>
References: <20261130115213.843515-1-Luo.Liu@cixtech.com>
 <20261130115213.843515-2-Luo.Liu@cixtech.com>
 <179605981489.15431.7423904477627385419.b4-review@b4>
In-Reply-To: <179605981489.15431.7423904477627385419.b4-review@b4>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cixtech.com;
x-ms-traffictypediagnostic: JH0SPRMB0074:EE_|TYSPR06MB6502:EE_
x-ms-publictraffictype: Email
client-request-id: 54e0a3a1-4ce0-4b3a-8905-72a098ec4f75
request-id: 116f6a81-fad6-4515-6d1a-08df4f5089b7
x-ms-office365-filtering-correlation-id: 116f6a81-fad6-4515-6d1a-08df4f5089b7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|7416014|376014|23010399003|42112799006|38070700021|10067099003|56012099006|261021121427099003|261021123027099003|261009223027099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261102123227099003|261022075727099003|22082099003|18002099003|4143699003;
x-microsoft-antispam-message-info: aqj7S3s4t6qsdU2JVPzeL8yiynkCrxCjL4ShF++TmZhBClbirRZtsq3KZ/v5oFuei/hvrW+ep4s6xvPLAv55R5k4lhr/9MyJbmubNQ1HjT0LCLaAXUJCA/mfwu8al4FgB2a2u0KYURXzGEXm6jsyLyEPkIkhtnGBmvQv/npJ3+JLoJh2sSxcQFBkvzFxT13z+WwL7nMVay7k4zfG3nw81jjYmg3nAXgsstnah72f+HPwzoik03nL91O/S4dKjLZJ4YrGaFowSULFWG5GxkbEJ45WMJ3wKRT56Anlqt1OkwxQIQVs0TWb4eA6aXNXuVJ1YW4DNNq5OR0jYjtSYYYr15ceaof0Kwr4+swUabHS311F88S9+qKFoRAFVY1AfF3uIn4N69kkbRFO9n8S/Q1u13QZqpXClnacC3RThp4TrVUmnddG+WHCUK3Cf2LC4ZuRm5coP43mAzvDxJyNI/GYrKBqGH127iiXYT0uA+BQ60nJ590KuiosMqb+yShaeDUDoqnk+jeDyETHRz4UfDWDQQzylR/WtE4P5ZZePcu82bCtqvdDmSZBv4aQotg3qKx+5mLDb4G/cmvHPg5qBzy/biAxKEqO7adMjq96A5G7n6W++uD+Ucn+juGKZY6ntLir/nBnBlBGK1BtLc0dFOhfHboPchmrtiJXE17Ak0AsB68=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:zh-cn; SCL:1;
 SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(7416014)(376014)(23010399003)(42112799006)(38070700021)(10067099003)(56012099006)(261021121427099003)(261021123027099003)(261009223027099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261102123227099003)(261022075727099003)(22082099003)(18002099003)(4143699003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?MDZQcWNTbVVOanNzYmhXeFlkS25Yb0VRL055V1NTVEpSTDMrcVllWHU3SUFh?=
 =?utf-8?B?ZGcxOWpVTU91azg1NVZRSHc2b3oxOHd5S1Jtc3h6dmRHSzNzS2hrUDNObFMw?=
 =?utf-8?B?RmF4c1daa1BUYldLNU9hMWhRYXRCNDZ5OE5wbUw5Y1ZGeVFhWUdjaHhGdk14?=
 =?utf-8?B?OUlEYi8wcGZvaldFUk01OUhtbm41S1RVVkUyRHFTY21oZTlRcWFQMzBxSkhH?=
 =?utf-8?B?Wm5icDRjQU9LcDJ5aEdXZDlaVW5mYTUraEk5QzBZeUVRNGlwaW1vV3lWMFhp?=
 =?utf-8?B?Z0FTckhZQW5UdmZMSkFkQldxd3hFZUtPT21GTjRTVmhYU01DN2NjQkxYTWkz?=
 =?utf-8?B?Ry9KOEIwaWdMT2kyY0hWWW9vWGl6VXpvek5jR0w2RnlObHUzWDVUdXB6WStR?=
 =?utf-8?B?UlZ2RnNtcWw4bHovK0dXb291S0M3WTVxUithYmVBaUFmZzNjUVNYY3g2VnBD?=
 =?utf-8?B?M2FITWh3L0VoSDJMQ082QllxeTI3RVVlMG1oK0dvbFdldnhOSDFnYXRud2x0?=
 =?utf-8?B?QXlJTWNTa24xdmlWT2hQcVNTRzUzRnpMMXh6SHQ1OFZrM2dLYlZyazJGSXho?=
 =?utf-8?B?VklsSlhTK29LblZxaXpVTjY4TWk5czVFK1lNUEo3Z25Bd051WW9BYjhjVXhp?=
 =?utf-8?B?VmZ6Uk9BMTQzbjBwVFJjVUZWY0NlblVCWEx4YmJraHp1dzl2QkNtMStzeWhZ?=
 =?utf-8?B?TmROdlBMckRWd21nWXpwZjFZb05icHJ3VVFXTVBNeWdFd2dWOTFCenpQcGpE?=
 =?utf-8?B?bmp6L2RaZGxPdU5RYnhZVytGMy9ubW16MGkxTDh5ZGtvc3ltZ2FSMzN5eFk1?=
 =?utf-8?B?dEo3QzFwYzJrSXNHVnFHQkwzTUFIWXJuRUJRdWxnLytqODVoRWx4a2Zvd2c3?=
 =?utf-8?B?V21BUWlEMERCZmhrcmY5Ni9lSFJ2VTNyUXBpYy9rWW00OHcwNzhQVVo1M21N?=
 =?utf-8?B?YUIrU1BkaVBKK2ZHb3E2VjIyUENJSFJKN1I4d29jUVlqY05UZmlMUk1Pd1BO?=
 =?utf-8?B?NW9ab1llT2szSG1yamRPaTVNUGx3eURpc1ZCcEdNaEVKdWJpSElZcnJXVlBV?=
 =?utf-8?B?MHo3UUVuNWhnNy83T1dYNVhHSjRzcktHTmdLOFJaWjUrRkVaRXRZR1RjRGpD?=
 =?utf-8?B?UEdnUnVDTzF1OHpuYlRmRGxpZTFjUUp1Z3dNaW1hUDl3bGswamlMWXdLem45?=
 =?utf-8?B?Z2gyUnBabHR0MWxkVHo5bDBwZ2dySHcvanBuRDFpY3RudjU5QzBCbEdpK3ZZ?=
 =?utf-8?B?RHVOYWJKeFZLanlZM2F1M1RwcGhya0ZCL3hibFpDTVNjTVdXTHNPNjVNYlBM?=
 =?utf-8?B?bnljRWk1Ynd4V2gzdURvQzlyK29Cb2x5a09YQ05NSzk4dEFNT1Viek13UkJ4?=
 =?utf-8?B?TThwQkR6UldsRFBBUlhiSTdVQk8xYkFQZTBuUkpXZ3JCeXJyMEJUUS9Yc0hC?=
 =?utf-8?B?VXpRZ01VaTBqWXFxZStiQ2dONkU3RjBKK3RUeWh6VnU1VVBKMnBheUtZWjNx?=
 =?utf-8?B?a0FiQXNNTkRMRCtFSmk0dllxOXBNZTNkZWxOdVlXYk5xNVdUVjlPR3NReDZI?=
 =?utf-8?B?OHJQUUQyeWxMTWtjSlNFQVVkazZVNlp5RENSWFBhVUg1blRLU1loL1ozT1Nn?=
 =?utf-8?B?N3J3MzNQaHdDRkswWDdaQXFOZkVKeWZrQytxNTNRQ2xtWEk5dGRCcHlwanBS?=
 =?utf-8?B?ZDM0VTRTdm5sajcrd1J4YnBDQzRmRlJOaE12ZDRnSW92TFR1amRmOHkxK3Fz?=
 =?utf-8?B?UHhaaXRWYTEwblNWaTU2KzlTWmpDUGdEclZWRUZHWHNwMjZHRDZBR1pSTVRn?=
 =?utf-8?B?Z1JwakJuN1VDWTFKcEdqakkrUWlWazI4UDFya3FyaUJQcmYwa0h0M3lqaENv?=
 =?utf-8?B?a1IwYlBKQnMzZHc5QmVQaCtuTWhSRUFNNU1TdW45TDZ2RW9xQmN3VldTeFVm?=
 =?utf-8?B?RlNnWDRvYytSUVlPZ2NBaEVOeWR1bVgyVjVLdDFEK0svbU5mOU8reDhvZE1S?=
 =?utf-8?B?WjNydnp5V2Z0RUUvQ3VDWFZ0S25OSDBGdkZ0WDFEWHBlelgwT29zdUlZY3RS?=
 =?utf-8?B?aGlCb3JUNFdoTVBTMUpIZXNYQUJJWldFRTdNYlFmNFplWmpLL1F3S3hMakxq?=
 =?utf-8?B?ZnA5WkN6MWpJbnNuREdXZ21sZTdGY2Y5ZW9mbGRtRytOS2dhYVh2c2JlY3dJ?=
 =?utf-8?B?bXVwamhHcFFFa0g0NUlKQlRwL0ptRG9acWVkcTUxa0dleUNZYTRGZGVrMXp1?=
 =?utf-8?B?d2VjbUMwQ2VVa0hTMFRXOXBkc1Z5cmMrOGRVR0hRZnhnREc4OHE3TFBkdGVB?=
 =?utf-8?Q?Him1VFqKuhcWzRWJ74?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: JH0SPRMB0074.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 116f6a81-fad6-4515-6d1a-08df4f5089b7
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 02:12:23.5856 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: hW0rwrvz2AEMPhGCLxXsJASG/yRb7OpwnquuepapZ/hpf3t8fjTdLGZMfft0x64tmz7Uh4/UK9cgIAJ3Mg7YNg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYSPR06MB6502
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGVsbG8gTHVjYSwNCg0KICAgICAgICBUaGFuayB5b3UgdmVyeSBtdWNoIGZvciB5b3VyIHJldmll
dyBhbmQgc3VnZ2VzdGlvbnMuDQoNCj4gLS0tLS3pgq7ku7bljp/ku7YtLS0tLQ0KPiDlj5Hku7bk
uro6IEx1Y2EgQ2VyZXNvbGkgPGx1Y2EuY2VyZXNvbGlAYm9vdGxpbi5jb20+DQo+IOWPkemAgeaX
tumXtDogMjAyNuW5tDEy5pyIMeaXpSAxOjMwDQo+IOaUtuS7tuS6ujogTHVvIExpdSA8THVvLkxp
dUBjaXh0ZWNoLmNvbT4NCj4g5oqE6YCBOiBNYWFydGVuIExhbmtob3JzdCA8bWFhcnRlbi5sYW5r
aG9yc3RAbGludXguaW50ZWwuY29tPjsgTWF4aW1lDQo+IFJpcGFyZCA8bXJpcGFyZEBrZXJuZWwu
b3JnPjsgVGhvbWFzIFppbW1lcm1hbm4NCj4gPHR6aW1tZXJtYW5uQHN1c2UuZGU+OyBMaXZpdSBE
dWRhdSA8bGl2aXUuZHVkYXVAYXJtLmNvbT47IFJ1c3NlbGwgS2luZw0KPiA8bGludXhAYXJtbGlu
dXgub3JnLnVrPjsgZHJpLWRldmVsQGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsgQXlhbiBIYWxkZXIN
Cj4gPEF5YW4uSGFsZGVyQGFybS5jb20+OyBBbmRyemVqIEhhamRhIDxhbmRyemVqLmhhamRhQGlu
dGVsLmNvbT47IE5laWwNCj4gQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPjsg
Um9iZXJ0IEZvc3MgPHJmb3NzQGtlcm5lbC5vcmc+Ow0KPiBMYXVyZW50IFBpbmNoYXJ0IDxsYXVy
ZW50LnBpbmNoYXJ0QGlkZWFzb25ib2FyZC5jb20+OyBKb25hcyBLYXJsbWFuDQo+IDxqb25hc0Br
d2lib28uc2U+OyBKZXJuZWogU2tyYWJlYyA8amVybmVqLnNrcmFiZWNAZ21haWwuY29tPjsgS29y
eQ0KPiBNYWluY2VudCA8a29yeS5tYWluY2VudEBib290bGluLmNvbT47IEx1Y2EgQ2VyZXNvbGkN
Cj4gPGx1Y2EuY2VyZXNvbGlAYm9vdGxpbi5jb20+OyBEYXZpZCBBaXJsaWUgPGFpcmxpZWRAZ21h
aWwuY29tPjsgU2ltb25hIFZldHRlcg0KPiA8c2ltb25hQGZmd2xsLmNoPjsgbGludXgta2VybmVs
QHZnZXIua2VybmVsLm9yZzsgY2l4LWtlcm5lbC11cHN0cmVhbQ0KPiA8Y2l4LWtlcm5lbC11cHN0
cmVhbUBjaXh0ZWNoLmNvbT47IFd1eWkgU2hlbiAo5rKI5q2m5LmJKQ0KPiA8V3V5aS5TaGVuQGNp
eHRlY2guY29tPg0KPiDkuLvpopg6IFJlOiBbUEFUQ0ggdjUgMS8yXSBkcm0va29tZWRhOiBVc2Ug
dGhlIGJyaWRnZSBjb25uZWN0b3INCj4NCj4gW1NvbWUgcGVvcGxlIHdobyByZWNlaXZlZCB0aGlz
IG1lc3NhZ2UgZG9uJ3Qgb2Z0ZW4gZ2V0IGVtYWlsIGZyb20NCj4gbHVjYS5jZXJlc29saUBib290
bGluLmNvbS4gTGVhcm4gd2h5IHRoaXMgaXMgaW1wb3J0YW50IGF0DQo+IGh0dHBzOi8vYWthLm1z
L0xlYXJuQWJvdXRTZW5kZXJJZGVudGlmaWNhdGlvbiBdDQo+DQo+IEVYVEVSTkFMIEVNQUlMDQo+
DQo+IEhlbGxvIEx1bywNCj4NCj4gPiBCcmlkZ2VzIGZvbGxvd2luZyB0aGUgbmV3IERSTSBicmlk
Z2UgbW9kZWwgbm8gbG9uZ2VyIGNyZWF0ZSBhDQo+ID4gY29ubmVjdG9yDQo+ID4gdGhlbXNlbHZl
czogdGhlIGRpc3BsYXkgZHJpdmVyIGhhcyB0byBhdHRhY2ggdGhlbSB3aXRoDQo+ID4gRFJNX0JS
SURHRV9BVFRBQ0hfTk9fQ09OTkVDVE9SIGFuZCBjcmVhdGUgb25lIGNvbm5lY3RvciBmb3IgdGhl
DQo+IHdob2xlDQo+ID4gY2hhaW4gd2l0aCBkcm1fYnJpZGdlX2Nvbm5lY3Rvcl9pbml0KCkuDQo+
ID4NCj4gPiBDb252ZXJ0IGtvbWVkYSB0byB0aGF0IG1vZGVsLCBzbyBpdCBrZWVwcyB3b3JraW5n
IHdpdGggYnJpZGdlcyB0aGF0DQo+ID4gaGF2ZSBtb3ZlZCB0byB0aGUgbmV3IG9uZS4gVGhlIGJy
aWRnZXMga29tZWRhIGJpbmRzIHRvIGluIG1haW5saW5lDQo+ID4gc3VwcG9ydCBjb25uZWN0b3It
bGVzcyBhdHRhY2gsIHNvIGJvYXJkcyB1c2luZyB0aGVtIGFyZSB1bmFmZmVjdGVkLg0KPg0KPiBZ
b3Ugc2F5IGFsbCB0aG9zZSBicmlkZ2VzIHN1cHBvcnQgY29ubmVjdG9yLWxlc3MgYXR0YWNoLiBC
dXQgSSBvbmx5IGZvdW5kIG9uZSBzdWNoDQo+IGJyaWRnZSBib3VuZCBpbiBtYWlubGluZSBkdHMg
ZmlsZXMsIHRoYXQncyB0aGUgdGRhOTk4eCwgYW5kIHY0IHBhdGNoIDQgKHdoaWNoIHlvdQ0KPiBh
cmUgY29ycmVjdGx5IHNlbmRpbmcgc2VwYXJhdGVseSBub3cpIGlzICJ0ZGE5OTh4OiBmaXgNCj4g
RFJNX0JSSURHRV9BVFRBQ0hfTk9fQ09OTkVDVE9SIHN1cHBvcnQiLiBTbyBkb2VzIHRoaXMgcGF0
Y2ggZGVwZW5kDQo+IG9uIHRoZSB0ZGE5OTh4IGZpeCBwYXRjaD8NCj4NCg0Ka29tZWRhIGlzIHRo
ZSBEUFUsIHRoZSB1cHN0cmVhbSBlbmQgb2YgdGhlIGRpc3BsYXkgY2hhaW47IG91ciBEUA0KY29u
dHJvbGxlciwgd2hpY2ggaXMgYmVpbmcgdXBzdHJlYW1lZCBvbiB0aGUgbmV3IERSTSBicmlkZ2Ug
bW9kZWwsIGFuZA0KdGhlIHRkYTk5OHggSERNSSB0cmFuc21pdHRlciBhcmUgYm90aCBkb3duc3Ry
ZWFtIG9mIGl0LiBrb21lZGEgdGhlcmVmb3JlDQpoYXMgdG8gYmUgY29udmVydGVkIGZpcnN0LCBh
bmQgdGhhdCBpcyB3aGF0IHRoaXMgc2VyaWVzIGRvZXMuDQoNCllvdSBhcmUgcmlnaHQgdGhhdCB0
aGUgTW9yZWxsbyBTRFAgYm9hcmQgYWxzbyBuZWVkcyB0aGUgdGRhOTk4eCBmaXguDQpUaGF0IGZp
eCBpcyBpbmRlcGVuZGVudCBvZiB0aGlzIGNvbnZlcnNpb247IEkgd2lsbCBwb3N0IGl0IGFzIGEg
c2VwYXJhdGUgdGRhOTk4eCBwYXRjaC4NCg0KPiA+IFNlbGVjdCBEUk1fQlJJREdFX0NPTk5FQ1RP
UiBmb3IgZHJtX2JyaWRnZV9jb25uZWN0b3JfaW5pdCgpIGFuZA0KPiA+IERSTV9ESVNQTEFZX0hF
TFBFUiwgYXMgdGhlIGJyaWRnZSBjb25uZWN0b3IgaXMgb25seSB2aXNpYmxlIHdoZW4gdGhlDQo+
ID4gZGlzcGxheSBoZWxwZXIgaXMgZW5hYmxlZC4NCj4gPg0KPiA+IFNpZ25lZC1vZmYtYnk6IEx1
byBMaXUgPEx1by5MaXVAY2l4dGVjaC5jb20+DQo+DQo+IC4uLg0KPg0KPiA+IC0tLSBhL2RyaXZl
cnMvZ3B1L2RybS9hcm0vZGlzcGxheS9rb21lZGEva29tZWRhX2NydGMuYw0KPiA+ICsrKyBiL2Ry
aXZlcnMvZ3B1L2RybS9hcm0vZGlzcGxheS9rb21lZGEva29tZWRhX2NydGMuYw0KPiA+IEBAIC0x
NSw2ICsxNSw3IEBADQo+ID4gICNpbmNsdWRlIDxkcm0vZHJtX3ByaW50Lmg+DQo+ID4gICNpbmNs
dWRlIDxkcm0vZHJtX3ZibGFuay5oPg0KPiA+ICAjaW5jbHVkZSA8ZHJtL2RybV9icmlkZ2UuaD4N
Cj4gPiArI2luY2x1ZGUgPGRybS9kcm1fYnJpZGdlX2Nvbm5lY3Rvci5oPg0KPiA+ICAjaW5jbHVk
ZSA8ZHJtL2RybV9wYW5lbC5oPg0KPiA+DQo+ID4gICNpbmNsdWRlICJrb21lZGFfZGV2LmgiDQo+
ID4gQEAgLTYxNyw2ICs2MTgsNyBAQCBzdGF0aWMgaW50IGtvbWVkYV9hdHRhY2hfYnJpZGdlKHN0
cnVjdCBkZXZpY2UgKmRldiwNCj4gPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBzdHJ1
Y3QgZHJtX2VuY29kZXIgKmVuY29kZXIpICB7DQo+ID4gICAgICAgc3RydWN0IGRybV9kZXZpY2Ug
KmRybSA9IGVuY29kZXItPmRldjsNCj4gPiArICAgICBzdHJ1Y3QgZHJtX2Nvbm5lY3RvciAqY29u
bmVjdG9yOw0KPiA+ICAgICAgIHN0cnVjdCBkcm1fYnJpZGdlICpicmlkZ2U7DQo+ID4gICAgICAg
aW50IGVycjsNCj4gPg0KPiA+IEBAIC02MjYsMTIgKzYyOCwyMiBAQCBzdGF0aWMgaW50IGtvbWVk
YV9hdHRhY2hfYnJpZGdlKHN0cnVjdCBkZXZpY2UgKmRldiwNCj4gPiAgICAgICAgICAgICAgIHJl
dHVybiBkZXZfZXJyX3Byb2JlKGRldiwgUFRSX0VSUihicmlkZ2UpLCAicmVtb3RlDQo+IGJyaWRn
ZSBub3QgZm91bmQgZm9yIHBpcGU6ICVzXG4iLA0KPiA+DQo+IG9mX25vZGVfZnVsbF9uYW1lKHBp
cGUtPm9mX25vZGUpKTsNCj4gPg0KPiA+IC0gICAgIGVyciA9IGRybV9icmlkZ2VfYXR0YWNoKGVu
Y29kZXIsIGJyaWRnZSwgTlVMTCwgMCk7DQo+ID4gLSAgICAgaWYgKGVycikNCj4gPiArICAgICBl
cnIgPSBkcm1fYnJpZGdlX2F0dGFjaChlbmNvZGVyLCBicmlkZ2UsIE5VTEwsDQo+ID4gKw0KPiBE
Uk1fQlJJREdFX0FUVEFDSF9OT19DT05ORUNUT1IpOw0KPiA+ICsgICAgIGlmIChlcnIpIHsNCj4g
PiAgICAgICAgICAgICAgIGRybV9lcnIoZHJtLCAiYnJpZGdlX2F0dGFjaCgpIGZhaWxlZCBmb3Ig
cGlwZTogJXNcbiIsDQo+ID4gICAgICAgICAgICAgICAgICAgICAgIG9mX25vZGVfZnVsbF9uYW1l
KHBpcGUtPm9mX25vZGUpKTsNCj4gPiArICAgICAgICAgICAgIHJldHVybiBlcnI7DQo+ID4gKyAg
ICAgfQ0KPg0KPiBQbGVhc2UgYWRkIGEgcGF0Y2ggdG8gc3dpdGNoIHRvIGRldl9lcnJfcHJvYmUo
KSBiZWZvcmUgdGhpcyBvbmUsIGluIHRoZSBzYW1lDQo+IHNlcmllcy4gQXMgSSBzZWUgdGhpcyBm
dW5jdGlvbiBpcyBvbmx5IGNhbGxlZCBieSB0aGUgcHJvYmUgZnVuY3Rpb24sIHRocm91Z2ggYSBm
YWlybHkNCj4gbG9uZyBjYWxsIGNoYWluLg0KPg0KPiA+ICsgICAgICAgY29ubmVjdG9yID0gZHJt
X2JyaWRnZV9jb25uZWN0b3JfaW5pdChkcm0sIGVuY29kZXIpOw0KPiA+ICsgICAgICAgaWYgKElT
X0VSUihjb25uZWN0b3IpKSB7DQo+ID4gKyAgICAgICAgICAgICAgIGRybV9lcnIoZHJtLCAiYnJp
ZGdlIGNvbm5lY3RvciBpbml0IGZhaWxlZCBmb3IgcGlwZTogJXNcbiIsDQo+ID4gKyAgICAgICAg
ICAgICAgICAgICAgICAgb2Zfbm9kZV9mdWxsX25hbWUocGlwZS0+b2Zfbm9kZSkpOw0KPiA+ICsg
ICAgICAgICAgICAgICByZXR1cm4gUFRSX0VSUihjb25uZWN0b3IpOw0KPiA+ICsgICAgICAgfQ0K
Pg0KPiBIZXJlIHRvbywgdXNlIGRldl9lcnJfcHJvYmUoKS4NCj4NCj4gT3RoZXJ3aXNlIGxvb2tz
IGdvb2QuDQoNCg0KVGhhbmtzIGEgbG90IGZvciB0aGUgcmV2aWV3LiBUaGF0IGlzIGEgdmVyeSBn
b29kIHN1Z2dlc3Rpb24uDQoNClNpbmNlIHRoaXMgc2VyaWVzIGlzIGFib3V0IHRoZSBjb252ZXJz
aW9uIHRvIHRoZSBuZXcgRFJNIGJyaWRnZSBtb2RlbCwNCmFuZCB0byBrZWVwIHRoZSBjb252ZXJz
aW9uIHBhdGNoIGFsaWduZWQgd2l0aCB0aGUgdmVyc2lvbnMgYWxyZWFkeQ0KcmV2aWV3ZWQsIHdv
dWxkIGl0IGJlIGJldHRlciB0byBhZGQgdGhlIGRldl9lcnJfcHJvYmUoKSBjb252ZXJzaW9uIGFz
IGENCnNlcGFyYXRlIHBhdGNoIGF0IHRoZSBlbmQgb2YgdGhlIHNlcmllcyBpbnN0ZWFkIG9mIGJl
Zm9yZSBpdD8gSSB3aWxsIG9mDQpjb3Vyc2UgdXNlIGRldl9lcnJfcHJvYmUoKSBpbiB0aGUgbmV3
IGVycm9yIHBhdGhzIHRoaXMgc2VyaWVzIGFkZHMuDQoNCg0KQmVzdCByZWdhcmRzLA0KTHVvDQoN
Cj4NCj4gTHVjYQ0KPg0KPiAtLQ0KPiBMdWNhIENlcmVzb2xpLCBCb290bGluDQo+IEVtYmVkZGVk
IExpbnV4IGFuZCBLZXJuZWwgZW5naW5lZXJpbmcNCj4gaHR0cHM6Ly9ib290bGluLmNvbQ0KDQoN
Cg0K5pys6YKu5Lu25Y+K5YW26ZmE5Lu25YyF5ZCrQ0lY5YWs5Y+455qE5L+d5a+G5L+h5oGv77yM
5Y+X5rOV5b6L5L+d5oqk77yM5LuF5L6b5pys6YKu5Lu25oyH5a6a55qE5pS25Lu25Lq65p+l6ZiF
44CC5Lil56aB5Lu75L2V5pyq57uP5o6I5p2D55qE5L2/55So44CB5Lyg5pKt44CB5YiG5Y+R5oiW
5aSN5Yi25pys6YKu5Lu25Y+K5YW25Lu75L2V5YaF5a6544CC5q2k6ZmQ5Yi26YCC55So5LqO5oyH
5a6a5pS25Lu25Lq65Lul5aSW55qE5omA5pyJ5Lq65ZGY77yM5YyF5ous5pyq57uP5piO56Gu5o6I
5p2D5aSE55CG5q2k57G75L+h5oGv55qEQ0lY5YWs5Y+45ZGY5bel5oiW5Luj55CG5Lq644CC6Iul
5oKo6K+v5pS25pys6YKu5Lu277yM6K+356uL5Y2z6YCa55+l5Y+R5Lu25Lq677yM5bm25rC45LmF
5Yig6Zmk6YKu5Lu25Y+K5omA5pyJ6ZmE5Lu244CC5LqS6IGU572R5Lyg6L6T5peg5rOV5L+d6K+B
5Y+K5pe25oCn44CB5a6J5YWo5oCn44CB5a6M5pW05oCn5ZKM5peg55eF5q+S5oCn77yMQ0lY5YWs
5Y+45a+55Lu75L2V5Lyg6L6T6ZSZ6K+v5oiW6YGX5ryP5qaC5LiN5om/5ouF6LSj5Lu744CCDQo=
