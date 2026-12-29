Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA552606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:39:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=knmsLTm9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 47EE710E7C2;
	Tue, 29 Dec 2026 15:39:41 +0000 (UTC)
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazolkn19013079.outbound.protection.outlook.com
 [52.103.46.79])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E29A510E7C2
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 15:39:34 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W0evMnK/294XzVT0f2IZTaQO3x0mBMvCOF4gMDHs7Ni5zVMTyWu7DFQC/gluaWyLpEkZCzrh3ZPEavBDHMzXPjrL1o8zaMoxyb98PuddJUOJz1YbzjWl+Fx4tBxUzrU8YAj2fjfu4sDHxhoOUAWTRlpXdr1k4IKqsFbMDLqcuXYPZpsYYY82jYHjUDNcrrjsX03/AtasBYZ3myYhwmdLqera+F6i2aAo+pBy4cfCQ6McOXpdtbNOu/fEbU4w+8UrSPN3sndxpXFxP+qlwKW1tlnKVXsxx255LwYmMRx11kitWXUAx4Vu13/6GSxFsqo1dq3nYgSDvMlY6UECCuDSvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8K7UmuvQqoMUtVRjFhF1dMZA6Me0hUKUc6xY8BtINRQ=;
 b=QihHXIuWTAlLxp6zMdm+9qtcsAMOFeZZjSUsXbcFo8edm324PlfA85gM1wJov6M2tl3sAvQK2xyEodPWj8g6UryFapT3JjlgG2Gm/jF2taYDzNUDURZuZjpUGaoy3kzHl2ykxnVfhKB4fhJ/LsXc/80iGty6gvx2f4cHiUhn0bg4JsVV0+ZAeE+gkyc5RVs34PLJ8ajpVPI8AWhGECKmNwPvEwmK+cL+1hzyF2iS9DFOkTGdKIdj+25bC6voU9Ao2v+4Uh8HQhRrQULBBhGXByT0oQ89Q+HGtsY9j8IZbDZYhzw+BvA+nc92kZzPM6NpaKUmojPN5iOv9V96DVF+cg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8K7UmuvQqoMUtVRjFhF1dMZA6Me0hUKUc6xY8BtINRQ=;
 b=knmsLTm93bnGl80AToeLHtbtBnZs2ooDsvOZ3XT4YUVTzGFx+Mr2BR0Fg+ZBaoClDIMpkAfS6neS3mnE77VU4Kb+E63FqExvdl3HhX8WIs2RVJ4RKGIjyTg7D4hUXLeRS8Fbm1sfS02k5foseL4IUfO4ccTFiTqlTGw1MDFwQfRr7B3APqy1/4Obmim+66/Yemo6nqLJWdD1XeZs5CXSa6vIits8raUxfyK5r51cpw/P+U40Kh3Kcw0IAiN9Za3oXUclu6VgIcowRMwWH3GIkGbl7gfCeXvBIQE4GGfFUW0t6ECtiZsmhCxLWYpBkQWneUsrpIkCVs84RMQA/dTdLg==
Received: from AMBPR09MB899807.eurprd09.prod.outlook.com
 (2603:10a6:20b:7e6::24) by GV1PR09MB7427.eurprd09.prod.outlook.com with HTTP
 via P2P; Tue, 29 Dec 2026 15:39:32 +0000
Received: from AMBPR09MB899807.eurprd09.prod.outlook.com
 ([fe80::7eb9:2d05:40a4:fa44]) by AMBPR09MB899807.eurprd09.prod.outlook.com
 ([fe80::7eb9:2d05:40a4:fa44%7]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 15:39:32 +0000
From: Valentin Porumb <qvalentin@outlook.com>
To: "louis.chauvet@bootlin.com" <louis.chauvet@bootlin.com>
CC: "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: [RFC] drm/vkms: add XRGB2101010 support
Thread-Topic: [RFC] drm/vkms: add XRGB2101010 support
Thread-Index: AQHdl6naqlat3DB/G06ACDjsO7Z58w==
Date: Tue, 29 Dec 2026 15:39:31 +0000
Message-ID: <AMBPR09MB8998078356FC7E3E7D91BCAC48AE21A@AMBPR09MB899807.eurprd09.prod.outlook.com>
Accept-Language: ro-RO, en-GB, en-US
Content-Language: ro-RO
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
x-ms-traffictypediagnostic: AMBPR09MB899807:EE_|GV1PR09MB7427:EE_
x-ms-publictraffictype: Email
client-request-id: afc701c4-3129-4681-ab88-fda15d5de78f
request-id: fe4b6bfb-701b-4ec2-c193-08df65c1eecc
x-ms-office365-filtering-correlation-id: fe4b6bfb-701b-4ec2-c193-08df65c1eecc
x-ms-exchange-slblob-mailprops: bHQ38DpbEWCyI6jAQxstdxgywVhfORYIpirjHYHFdeIexKnTVLBD3NN8PKjStM8TbViZtvC9xwkPpIOcR+D2cAlTS51fuukv0FFXorRoHKKCbxs3JwtSj93qszPeL5jqb68TbadC9BDyHZ188jbt9HhilnFcLi3rymWmj08xLuW0Z78+kab+C3w2PLvBqwRq1kdKUlMcm4sGvO8HN4B/YioIiq0xMLwre0GkgC5uZ/WEgCS2VPKpNKA2MDwwYhiKl5c3qEXgeG3XoM7Dzwiq/JDWSfCptXKIpXxCAEWOONSoCtZVvwAU21YoM12hXOnMBFqUvPa7KN1nhPxSDBCy/OY5mFeLod0febBpMik33REi9/cYvz9f9zDfkdba2CF7zfp0e7Bam0OIiphWrASd5txjHcXyknYKpJ+a51raKqkY7Z/cKxRgvNCpkkb/PFD0UymK8Wwvzn7WpzdlwmwNoNSmpnRJtKqhSnTLwZsxpTL9f7f/Z9ApoRP/8bwHePX7/ebATog/ZZUr+XDiIrODpofhqWPY5il79vTOG08hSSBsleCBUXOJT6ONveSuYInNYuqDb6X3VP+x8fxMyGBAI7IjnJdp1xHi7CHZ+Tc3bL7xynXy4Jqh/z9ilzfajMkqBkx1SSa3r9DCJH/0wX+n7ECJrOALFRUE73i+Z0wniL1uRJYIVThQrw==
x-microsoft-antispam: BCL:0;
 ARA:14566002|15080799012|19101099003|15030799006|4140399003|25010399006|20031999006|31061999003|8060799015|8062599012|19110799012|261223233016899003|39105399006|40105399003|102099032|440099028|3412199025;
x-microsoft-antispam-message-info: =?iso-8859-2?Q?jeDLP7Oj+PTygmNV/hS31WF6mI62dbr0huqWxBrk1Sh9vd8YzZM/kKxJsE?=
 =?iso-8859-2?Q?B19J2+OQBG4khqpvOu4ZRGHfc07uWOU0i6kNwqUlrjBwbdyy6IfQrQDJaa?=
 =?iso-8859-2?Q?DAAsvo/PpLY8UC5lAjkyPsBylvngw3sEQFaz7+LDci0EC1vjBUBhMBG3f4?=
 =?iso-8859-2?Q?4K5J+RojoCgcKg/qSa3TvhULdjkmKORZPG/UComtT06a5zspmYSEhFhHJE?=
 =?iso-8859-2?Q?AkWrDXsYsfbzvV38I7OUhdH8nLZkDx01SgOmOnjf+Yh14OcgUf5CrgbJMh?=
 =?iso-8859-2?Q?0nb6z8f57Q8AZXIeCpY6rEe4kcGgfCRAWieyq3oc+FJVrkdIMMrT9EkhY8?=
 =?iso-8859-2?Q?MJXtqqrcAOsYnM9KnNx84nxTyw2Te+T+O6BvdYfBs9fDwQZfGSpLP57nhh?=
 =?iso-8859-2?Q?bZLH1T0TCm1TgVVJIOshtn57RsJJN5tHNde7Ga+/5ktf63ZIHVNLFHdCNW?=
 =?iso-8859-2?Q?2Rhgygkw9uFkDvDMoQvBrFvLERyueEKoObC3fiZeaifPG7NnAo2AMoo6Ew?=
 =?iso-8859-2?Q?Z5fbsQGMn0kG1X0B46RedKK1oCmfQGmoEO4FFXkrbmlmjVgB7hcMV6gF+6?=
 =?iso-8859-2?Q?nOYQCjzgl261ap9kelCEn5rEX4eAqFcVsdP79X3wHf/cvrcssrs+Y1Girx?=
 =?iso-8859-2?Q?ywA1gBYxcBRUFPvWBfxZbxVpBXzUa5kh0awK1kgHj3e5tA0i3FLYc/Elou?=
 =?iso-8859-2?Q?CWmy8xtMfri/uKIemLaBUkQ0u8FSpnXVt67jvwk4h1/pEO6M1DUFdCg380?=
 =?iso-8859-2?Q?QkfQiALjXm7dHX8wcr4MWccBwTO7xQ2cIs/xPgH21u0udx18zbbLvVZZmu?=
 =?iso-8859-2?Q?19zoQfCnTv/20ojcenJ/hR4VcmsLjXPNbc75ZB9gn7nc/L8DuEvlX5Pw0Z?=
 =?iso-8859-2?Q?hWGELZBwVeyr3290xAfAsxUYkzwbj/pfGr7o0/oPm+g6IU7NTFg1j6+ovR?=
 =?iso-8859-2?Q?h38AriVSTwk2tX4Djh3K7JET4HDHyRvteRfjZJ/SO5OXbqy72f7zZ6LHgH?=
 =?iso-8859-2?Q?dp221bFuodmRjC4KiSXGfy2OjQDpJJOOJKfC+p?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-2?Q?bbEVHjbqTc7hQLq1GRfciEt+yYiY9OKsz0eoiF3vHcs8/ClBiyi1RnNBCw?=
 =?iso-8859-2?Q?69Ix5ENsN1LgitCwYenT87KtxBHhSVvyW1AxwPiQYssxUeqYJtkYwcLfnY?=
 =?iso-8859-2?Q?E0RdkZ7Q3LOOzE69qyPEvkd17/1gZ76hDYzLGRWtVYVSI4vO/Y1fPpeqcw?=
 =?iso-8859-2?Q?/rYjA/ps2rUY1hGGsI3RQgiY5oHtfVe9m8jgCBe4tQt9LNGSXnO6wm9oeF?=
 =?iso-8859-2?Q?zzvAQgPEiBN8K5W5x2L8FrORi5AstKHeZrHF2tCTxryncURzJZufMaAYr0?=
 =?iso-8859-2?Q?iVpzYTwD08QWwr5CYCcltLPntvUp8oACmqJDfinTwjWYGHMJfYUknXSd+z?=
 =?iso-8859-2?Q?FZf9mUqAaInuh0U5qrobH1kiPCc4bhnwaB8oZxG9TlWeg/jHpYyv7zG3OS?=
 =?iso-8859-2?Q?nZofPPgzkdN2Rkq7OciZj/+eW8Wz3Y1rDvjGD7nh9uNNZbf4+cIwbmG6+j?=
 =?iso-8859-2?Q?JX193IE9X3G25IZaKO8YFZg3PPFgAbhdM0JYsQqmFKaIm5V7r/Q/rFJWKk?=
 =?iso-8859-2?Q?VuxhsI5W0vwboEu5vJMTpQfX5ihAKCthDv/heFuS/VdnzEqH5Y1JlGUxR2?=
 =?iso-8859-2?Q?yBtcY6r2NVZFTjkfsXjatw6rKzueD5JccJ0TBn77u2/0dlZEQ6wOpQzUFq?=
 =?iso-8859-2?Q?a50DnDemRVdGI6+o6D3/K2qaZGWakDP45VN/HnIkDL73JA3+cpkVxOK7s+?=
 =?iso-8859-2?Q?5UYsxhUQW+qBwKO8VYp0MG/bMNCNnw1skbBMxQMvHY44iYGR7tl52ObZpN?=
 =?iso-8859-2?Q?F8/mADSofcKH48NN/fv7R9zl9BPH1bo59mxY/VOI7IuevWmdf2XhhDq+pq?=
 =?iso-8859-2?Q?l+cvbt201MUOberQHw+BbK0YTsNUJ+XtgqnIzb6FgGAjHXUfXaV2yJkCS3?=
 =?iso-8859-2?Q?gmm54km4+N+7eQH7cspwvPHF5aHXYP7KOiUjFNN7sOWCI2xH88jJyA3fzs?=
 =?iso-8859-2?Q?hxpWtxlc0vE9ZeASjkvfyPwv+62gcftdgM7+RaSdGchGkfdzyCrkApK/+j?=
 =?iso-8859-2?Q?N2dyHx7rwyh2j0ttqLiDqnZOID4To4IIfwjFEXCXYw6sWoYAfCmDT/7qz5?=
 =?iso-8859-2?Q?GStTj7oNB+XLOXFWoTSchic1kORZjaVFiQzb9ncCDo2KbcMCzrx45+IQ3O?=
 =?iso-8859-2?Q?DMAsUWle5QsSGXlZPs6J9U863+DVUUmkDvd+v8y1gJRIQiitYNXQP9JThE?=
 =?iso-8859-2?Q?J/lHdljpIoo8hm7alqh//j8NqQlVGkTnc2j1CuGpUQEr/WLD0yLvg/nTzH?=
 =?iso-8859-2?Q?QaFFSnH9ieHYNNrq4YieIcHcr8mgkONFF6zej4sGDTi5imF9TS77IPIwNm?=
 =?iso-8859-2?Q?1tRpPRC/JffOl2HuSrpUPDn652yCD55WiXYKza5wskRuCAvDQ65gTn0T4E?=
 =?iso-8859-2?Q?Dm1AKE3kDdKx8T236RzLVo5uA8BV/oKYQzujbdmICWoibzgVJoQG8=3D?=
Content-Type: text/plain; charset="iso-8859-2"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AMBPR09MB899807.eurprd09.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: fe4b6bfb-701b-4ec2-c193-08df65c1eecc
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 15:39:31.9288 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR09MB7427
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi VKMS maintainers,=0A=
=0A=
I'm a student looking for a small kernel project and would like to add DRM_=
FORMAT_XRGB2101010=A0support to VKMS planes and writeback. I noticed IGT sk=
ips the kms_writeback=A0XRGB2101010 subtests because the format isn't suppo=
rted, and the VKMS TODO lists additional buffer formats as a good starting =
point.=0A=
=0A=
I also saw the XRGB2101010 patch in the 2024 writeback series. Is that stil=
l something you want revived, or is there a reason it wasn't merged? I'm ha=
ppy to rebase it against current code and test with IGT under QEMU.=0A=
=0A=
This is an early inquiry, I haven't written the patch yet; I'm asking first=
 as the VKMS documentation suggests.=0A=
=0A=
Thanks,=A0=0A=
Valentin Porumb=0A=
