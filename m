Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAFDC606A332
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:45:15 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2852710EF07;
	Mon, 30 Nov 2026 11:45:15 +0000 (UTC)
Received: from OS8PR02CU002.outbound.protection.outlook.com
 (mail-japanwestazon11022132.outbound.protection.outlook.com [40.107.75.132])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7EBB010EF09
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 11:45:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rvm1//Cmu1OoYaLwj6t3rCmded/ngtTKLdnaD5vHaVnJ6j/0sjFa8TUy8/jTB0TWiDTQ0ggk9/2LdCcX1OU3rZsJd0wwBNmx9bfdPz8z2l+Of8mn18MSXRviIz/qVvvo+6MTk6NY1jGoVhKPQhR7djzcr3QmU4ia0V8TLjqTqMNxhyvaR4knp0FlAs9HQiTPWs8MU0Vyz1NdJugGlEyF2Sa7a7oN1NHRyVAPPxyrNaE2SvfwdeXxGlFR25hpgidHbTJh5GBtHDoQDdwS+19e8Iwv7Yfu4K88apTmtfxH7qD4yiYjE6VlL5s0DiXvbQ1ZA3TYCKIH4kJRjz7BSofVLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gaBocsEX9mfHj/dgM0SW9J5yBTR2x7SlI0i3kjfb4sQ=;
 b=qownsYg8Cb4bxmp0DMrcr2i3U0PfLBeTGMygvonSWr5DiziRMD5KtNUZQHVrfkA4yJeqGwjPQ/ucW/50p+T27b7XrlqzhxsjZrRbsYIfA6qWeUIZusEcvBNaJzzEBisXWBFS6/pQrGwbWn85mfIrNxcsWNrFfEgJQkbzQTAZxw+rZ3sqU+AB7hnJI96+wQGq7vSWMC1nOO7DJYttlzgSjXG1tk69msgihZdS5224EpB9XHXtrCYAOwJCWJc2jlE/yPpHIg9MOACM9jKrKSoRDHUHRP/hUijrvj0+j4e48pmHznElgbIL8gDGAF8PjKlC8USKWb7TeubBQ7IalJMz+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cixtech.com; dmarc=pass action=none header.from=cixtech.com;
 dkim=pass header.d=cixtech.com; arc=none
Received: from JH0SPRMB0074.apcprd06.prod.outlook.com (2603:1096:990:63::5) by
 TYUPR06MB6049.apcprd06.prod.outlook.com with HTTP via P2P;
 Mon, 30 Nov 2026 11:45:09 +0000
Received: from JH0SPRMB0074.apcprd06.prod.outlook.com
 ([fe80::d5a:16db:d97c:df7a]) by JH0SPRMB0074.apcprd06.prod.outlook.com
 ([fe80::d5a:16db:d97c:df7a%5]) with mapi id 15.21.0688.001; Mon, 30 Nov 2026
 11:45:08 +0000
From: Luo Liu <Luo.Liu@cixtech.com>
To: Kory Maincent <kory.maincent@bootlin.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Liviu Dudau <liviu.dudau@arm.com>,
 Russell King <linux@armlinux.org.uk>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>
CC: Ayan Halder <Ayan.Halder@arm.com>, Andrzej Hajda
 <andrzej.hajda@intel.com>, Neil Armstrong <neil.armstrong@linaro.org>, Robert
 Foss <rfoss@kernel.org>, Laurent Pinchart
 <laurent.pinchart@ideasonboard.com>, Jonas Karlman <jonas@kwiboo.se>, Jernej
 Skrabec <jernej.skrabec@gmail.com>, Luca Ceresoli
 <luca.ceresoli@bootlin.com>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, cix-kernel-upstream
 <cix-kernel-upstream@cixtech.com>, =?utf-8?B?V3V5aSBTaGVuICjmsojmrabkuYkp?=
 <wuyi.shen@cixtech.com>
Subject: =?utf-8?B?5Zue5aSNOiBbUEFUQ0ggdjQgMS80XSBkcm0va29tZWRhOiBVc2UgdGhlIGJy?=
 =?utf-8?Q?idge_connector?=
Thread-Topic: [PATCH v4 1/4] drm/komeda: Use the bridge connector
Thread-Index: AQHdgHY/g0IOhJwjDkSMLf+sxehB1rdGYGQAgAAW/3A=
Date: Mon, 30 Nov 2026 11:45:08 +0000
Message-ID: <JH0SPRMB0074A5D7AA847DC2648EDC88F54E2@JH0SPRMB0074.apcprd06.prod.outlook.com>
References: <20261130025520.766762-1-Luo.Liu@cixtech.com>
 <80f86f05-c12c-445d-a7ad-e75888562081@bootlin.com>
In-Reply-To: <80f86f05-c12c-445d-a7ad-e75888562081@bootlin.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cixtech.com;
x-ms-traffictypediagnostic: JH0SPRMB0074:EE_|TYUPR06MB6049:EE_
x-ms-publictraffictype: Email
client-request-id: aedbb8c0-40f9-4ef1-bcea-b593739596ca
request-id: c37e41fe-2386-40b2-dd52-08df4ed7626b
x-ms-office365-filtering-correlation-id: c37e41fe-2386-40b2-dd52-08df4ed7626b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|7416014|42112799006|1800799024|366016|23010399003|4143699003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261022075727099003|261022105027099003|261021123027099003|38070700021;
x-microsoft-antispam-message-info: ULQSlF8nHklBaBKsEAgv7Z2ShVYyoFpW9BCEUPbmSe5lulcJLq6S3Fw5Dk0vs5WcqsTAl4WKlEHQZ377ipTOJ/WRKgDXtKk171/LQ69vw1vgVBHmlVC1roo/uB4mEhrcc7AWDeQVAiZZfjO2Y5MleSFW7Cz/+0nRhY6ECykhxBaHespxrBl3tZ7efzb97C22nqJA2e/GDkwvxMdoJ1pc4mGtnE/bArd9cZ+sVjHi/Zr71hGI3R1gIW9zLX39FRGH8Ht0KW+nsU6Tjf86WoxzPlsT60WnOatTYWMeZIf0xZbtNe8SR+FNgCyhYa9Q/mYVlKltFDVyQE+O8y+uL9TZZTWDngvQaYoAhJnLtVlfvFnd+j3/p+rOdKUJbmYrnC3NAokM56VxmOne/hJc4fYenaKqf4VrGIFEv46IVWMTA6ov0JwPlvAf3RtZCYjiUvm5ra43XymT0C7aGC1QIt1kqiMFiyf8ck53BDFgyB93Bud+XuFKTZr6jq44Bcijhdk/ctyvxFbHJVqRo1TRJbjeA9mHIlv24T0bRs/EX2uOA4+OuC2scGjGuFhKCdAZ3UEd+8cK60Gof4ovYLjyxbgASFjFM2WaGdE1Q+sc+pHk/oAVhY6m5N980p9NOz6MN/fIH8UssIBmyiguZem7OX5CvjK0OkV7zwGc29V9XJVOxkI=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:zh-cn; SCL:1;
 SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(42112799006)(1800799024)(366016)(23010399003)(4143699003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021123027099003)(38070700021);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NkM0RDdvUUsvVUtiRkh0RVo4T2Y2NGdqaWhPNlZJMkg2TXJmWjB5WXJSYlF6?=
 =?utf-8?B?WWh0bTRJMTlPSVExOHRNbDFTMEN3UmdTcGNSbS9Qa2pjZzcvcndjTFYvak1a?=
 =?utf-8?B?WlJoZ2pWc21OTWxWM2lLY2NZUlRhYkNwdVBZVGRzNncrZk1RMTA0Qnk1a1pz?=
 =?utf-8?B?UVhWNEI3em40RkhrVDJvVEhvZ0djd3NNbDlIQkdCejVuNStqdHQ5NTZFdXIv?=
 =?utf-8?B?WnpJQ3lUbWlmMHR5NysvZGVYRGxBdmd6LzFzbk1uS2Z4NWFGNXNJUHN0MGlM?=
 =?utf-8?B?aHhLYWtRVFRtZUJpMHdmbDZsWUhGdTMxeDlqd0dUL1l5cWlxak5NNkJpd1FG?=
 =?utf-8?B?dE9tUWw5TzBTRmpja0NGd3JKbmh3Tmx6ZndIREh2TkRybWFUdlJWQlFUb29W?=
 =?utf-8?B?b3J1eEg4QUxlWTZiYkZaYjFVR3J4bmt5U01QeHpscDIrYVh2NGlqUmhkN0Ja?=
 =?utf-8?B?dTh0S0U4M3YyTGovUzYzbGhUcUwxeGxVZ2pwWUFoMWpOUFpkMk5mM2cxNlc3?=
 =?utf-8?B?YkUzcG1OMUlEaktCWGJPK2Fwb2kvRGpncDBpVmxhRWdUZ2JtN0R0SnhtOGg5?=
 =?utf-8?B?ZlU2K0JuWktMRWllMkhMSC93TWVONDBLYldxWHd6R3g5eW1tK3hkS214dVMz?=
 =?utf-8?B?NExjcm1maUM0ZFNDdXFsV3JzVytXY1pOS2dBMmZsanppK3BNVHZiR1hjYnNw?=
 =?utf-8?B?QVRmRndtYjljaVRRVzJXZlB4MGxnVGNKYnpheXdCYTlDekk0SERyUnpzS0V0?=
 =?utf-8?B?MnhKMDhzNTZsZTN4QktBZjFPTDFOUmFQc3NZMnRhTmoxTEZUUzRKaHE3VjN5?=
 =?utf-8?B?R01BVSswQ3NsRXhnM0lwK1p4MFZQbENDT1d0UGozY0dWeWp6aDVxVW8yRU55?=
 =?utf-8?B?dzdRYytMR3dkRGwwd1ozb1Y4M1RtTDVCQU1SM2FtbVY2Z2QyU0NCTit5ZkMv?=
 =?utf-8?B?b00rdVBLYWR3VFAzd005QUtxYjNBVFQ3SlhhazVXcFdxTmx2UDBhaUFkd3Zr?=
 =?utf-8?B?alk4S2dSdFFkZitnUnA3dWZpVWgzYW9haVNmMEl3emViVDVWa1hzWTVXVHdi?=
 =?utf-8?B?bDh1R0NWOWh2MS84TTFVNExQZXFGQkJQZ3RBck10MVNPdWp5MmtOQmVIb0ov?=
 =?utf-8?B?REZYOVVpN2NnUkZjZHdwQXVQb3N0K2ZDdG81bmVqbHBONW1xM0NkTDE5dU9Q?=
 =?utf-8?B?TXR4Vmc3MzMvd3V5dWxBNkFtU2NFa2ZVWXZFUHBaTjJQak9QOFZVdllNazEz?=
 =?utf-8?B?Y0IrUSttUy9kZzJnUWdTanM4cXZ6dEY2eFlCYTVTMzc5aEs4QU1FVGs2SklY?=
 =?utf-8?B?Zk9JVnV5cE5DT2NhODRTZ2dLcDFmK3lkOEFDM3RQQmR4cVpGRG1ac21SWVRp?=
 =?utf-8?B?b1cvV0dLVld1aGNrRzh6U3oxWVZ4ZEJtQmZrMzVzcWRHK1VIODJzNDEyZ2Jx?=
 =?utf-8?B?aDRoOUtmK2swK0Yvc1B3MytjS1dROGVocUlTZmI4QktsT0wzN3BKcXIyQkdj?=
 =?utf-8?B?NXB0ZzBrVDhKZEdQbVcxUjJkWDZmLytkNGV4VDRIL3FJNmdDVWlocDRBRlFV?=
 =?utf-8?B?NjZCY3dhV0lxVXhrRUVSRHJsU3lzc1RuT3p2bE9TU3g3RUUwRW5XU3UyK2h1?=
 =?utf-8?B?UjB3Z2o4NER0YkszV1Z3alBERld3WmpIeFIvek1LYWxNMFh3TnorOEVwVVRp?=
 =?utf-8?B?aC9qTTlzRVpTMlF3ZHRpZ0E5NHdUL0tqaGtRWHFFNVFyNHZYd2xjSmRQTVk0?=
 =?utf-8?B?eFJ0ZzdhdjR1UHo3dDhxbERDUU5KamNtdnZ5S2FpNkc2N2VnN2dWWlczblpy?=
 =?utf-8?B?bWYwb09wbE9LUEF4OFE1WUcwNGlsVHZqakRXZUo2RXJReDlDVERjc2lnd0hv?=
 =?utf-8?B?VTBiNlVIODduM3ZFdHhPZG9uK2xSNm9VcmIvZ2hZQzRjRlY0THFvZmpFU3h5?=
 =?utf-8?B?SEY2dkNzMmRNU0ljWStVSEJaOC9hWHcvUmtsb1pQY3VkaTJFMFVWT01sSWxK?=
 =?utf-8?B?THVDWFpMVHdTOThuQlpvV1NJcURyQVQwTVA0M2RjcktFaHVKd2czeUl1Q2pP?=
 =?utf-8?B?N2FCWFdFVmNoa1p1N3dwODc3UDVWeHlYWmd5K3hGWXo2eHE0clBiblV2dVBt?=
 =?utf-8?B?WWswTmdoVkQ1VURDUWNlSFNITStiNkxKNEdzV0NpMFJKbmJMc3ZvajhvbDlz?=
 =?utf-8?B?YndGSDRrMTBKUThUenBYdU85NVZ5VWVIMW15WEZhOTdsY2hXLzZQOHlRbVhx?=
 =?utf-8?B?TWhDbjJ4Tk1vcklCSjErdjdWbmtCcUsyYlZnbllwNGJiaWxiaTdET2Ewc3ll?=
 =?utf-8?Q?/j4fQRF9gOf4rkNB/w?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: JH0SPRMB0074.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c37e41fe-2386-40b2-dd52-08df4ed7626b
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 11:45:08.5462 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: BtOPjdQkj7H9oyxST/Z8yYGkfOrREmtWFIPV3GWw59FSjV70RNnl1H0fFY4Ez4CM6/frz+Y1cfnH5Qx9fVmkWg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYUPR06MB6049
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgS29yeSwNCg0KICAgICAgICBUaGFuayB5b3UgdmVyeSBtdWNoIGZvciB5b3VyIHJldmlldyBh
bmQgc3VnZ2VzdGlvbnMuDQoNCj4gLS0tLS3pgq7ku7bljp/ku7YtLS0tLQ0KPiDlj5Hku7bkuro6
IEtvcnkgTWFpbmNlbnQgPGtvcnkubWFpbmNlbnRAYm9vdGxpbi5jb20+DQo+IOWPkemAgeaXtumX
tDogMjAyNuW5tDEx5pyIMzDml6UgMTc6NTQNCj4g5pS25Lu25Lq6OiBMdW8gTGl1IDxMdW8uTGl1
QGNpeHRlY2guY29tPjsgTWFhcnRlbiBMYW5raG9yc3QNCj4gPG1hYXJ0ZW4ubGFua2hvcnN0QGxp
bnV4LmludGVsLmNvbT47IE1heGltZSBSaXBhcmQgPG1yaXBhcmRAa2VybmVsLm9yZz47DQo+IFRo
b21hcyBaaW1tZXJtYW5uIDx0emltbWVybWFubkBzdXNlLmRlPjsgTGl2aXUgRHVkYXUNCj4gPGxp
dml1LmR1ZGF1QGFybS5jb20+OyBSdXNzZWxsIEtpbmcgPGxpbnV4QGFybWxpbnV4Lm9yZy51az47
DQo+IGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmcNCj4g5oqE6YCBOiBBeWFuIEhhbGRl
ciA8QXlhbi5IYWxkZXJAYXJtLmNvbT47IEFuZHJ6ZWogSGFqZGENCj4gPGFuZHJ6ZWouaGFqZGFA
aW50ZWwuY29tPjsgTmVpbCBBcm1zdHJvbmcgPG5laWwuYXJtc3Ryb25nQGxpbmFyby5vcmc+Ow0K
PiBSb2JlcnQgRm9zcyA8cmZvc3NAa2VybmVsLm9yZz47IExhdXJlbnQgUGluY2hhcnQNCj4gPGxh
dXJlbnQucGluY2hhcnRAaWRlYXNvbmJvYXJkLmNvbT47IEpvbmFzIEthcmxtYW4gPGpvbmFzQGt3
aWJvby5zZT47DQo+IEplcm5laiBTa3JhYmVjIDxqZXJuZWouc2tyYWJlY0BnbWFpbC5jb20+OyBM
dWNhIENlcmVzb2xpDQo+IDxsdWNhLmNlcmVzb2xpQGJvb3RsaW4uY29tPjsgRGF2aWQgQWlybGll
IDxhaXJsaWVkQGdtYWlsLmNvbT47IFNpbW9uYSBWZXR0ZXINCj4gPHNpbW9uYUBmZndsbC5jaD47
IGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc7IGNpeC1rZXJuZWwtdXBzdHJlYW0NCj4gPGNp
eC1rZXJuZWwtdXBzdHJlYW1AY2l4dGVjaC5jb20+OyBXdXlpIFNoZW4gKOayiOatpuS5iSkNCj4g
PFd1eWkuU2hlbkBjaXh0ZWNoLmNvbT4NCj4g5Li76aKYOiBSZTogW1BBVENIIHY0IDEvNF0gZHJt
L2tvbWVkYTogVXNlIHRoZSBicmlkZ2UgY29ubmVjdG9yDQo+DQo+IEVYVEVSTkFMIEVNQUlMDQo+
DQo+IE1pc3NpbmcgdGhlIGNvdmVyIGxldHRlcj8NCj4gQWxzbyBwbGVhc2Ugc2VuZCBmaXhlcyBz
ZXBhcmF0ZSBmcm9tIG5ldyBmZWF0dXJlcy4gVGhpcyB3b24ndCBiZSBtZXJnZWQgaW4gdGhlDQo+
IHNhbWUgdHJlZS4NCg0KSSBoYXZlIHNwbGl0IHRoZSBzZXJpZXMgYXMgeW91IHN1Z2dlc3RlZC4g
djUgb25seSBjb250YWlucyB0aGUgY29udmVyc2lvbg0Kb2Yga29tZWRhIHRvIHRoZSBuZXcgYnJp
ZGdlIGNvbm5lY3RvciBtb2RlbDogdGhlIGJyaWRnZSBjb25uZWN0b3IgcGF0Y2gNCmFuZCB0aGUg
ZHJtbV9tb2RlX2NvbmZpZ19pbml0KCkgY2hhbmdlIHRoYXQgdGhlIGNvbm5lY3RvciBuZWVkcy4N
Cg0KVGhlIHRoZSBrb21lZGEgZGV0YWNoL2NsZWFudXAgZml4ZXMgYW5kIHRoZSB0ZGE5OTh4IERS
TV9CUklER0VfQVRUQUNIX05PX0NPTk5FQ1RPUiBmaXgNCmFyZSBpbmRlcGVuZGVudCBjaGFuZ2Vz
DQoNCkJlc3QgcmVnYXJkcywNCkx1bw0KDQo+DQo+IE9uIDExLzMwLzI2IDAzOjU1LCBMdW8gTGl1
IHdyb3RlOg0KPiA+IEJyaWRnZXMgZm9sbG93aW5nIHRoZSBuZXcgRFJNIGJyaWRnZSBtb2RlbCBu
byBsb25nZXIgY3JlYXRlIGENCj4gPiBjb25uZWN0b3INCj4gPiB0aGVtc2VsdmVzOiB0aGUgZGlz
cGxheSBkcml2ZXIgaGFzIHRvIGF0dGFjaCB0aGVtIHdpdGgNCj4gPiBEUk1fQlJJREdFX0FUVEFD
SF9OT19DT05ORUNUT1IgYW5kIGNyZWF0ZSBvbmUgY29ubmVjdG9yIGZvciB0aGUNCj4gd2hvbGUN
Cj4gPiBjaGFpbiB3aXRoIGRybV9icmlkZ2VfY29ubmVjdG9yX2luaXQoKS4NCj4gPg0KPiA+IENv
bnZlcnQga29tZWRhIHRvIHRoYXQgbW9kZWwsIHNvIGl0IGtlZXBzIHdvcmtpbmcgd2l0aCBicmlk
Z2VzIHRoYXQNCj4gPiBoYXZlIG1vdmVkIHRvIHRoZSBuZXcgb25lLiBUaGUgYnJpZGdlcyBrb21l
ZGEgYmluZHMgdG8gaW4gbWFpbmxpbmUNCj4gPiBzdXBwb3J0IGNvbm5lY3Rvci1sZXNzIGF0dGFj
aCwgc28gYm9hcmRzIHVzaW5nIHRoZW0gYXJlIHVuYWZmZWN0ZWQuDQo+ID4NCj4gPiBTZWxlY3Qg
RFJNX0JSSURHRV9DT05ORUNUT1IgZm9yIGRybV9icmlkZ2VfY29ubmVjdG9yX2luaXQoKSBhbmQN
Cj4gPiBEUk1fRElTUExBWV9IRUxQRVIsIGFzIHRoZSBicmlkZ2UgY29ubmVjdG9yIGlzIG9ubHkg
dmlzaWJsZSB3aGVuIHRoZQ0KPiA+IGRpc3BsYXkgaGVscGVyIGlzIGVuYWJsZWQuDQo+DQo+IFJl
dmlld2VkLWJ5OiBLb3J5IE1haW5jZW50IDxrb3J5Lm1haW5jZW50QGJvb3RsaW4uY29tPg0KPg0K
PiBUaGFuayB5b3UhDQo+IC0tDQo+IEvDtnJ5IE1haW5jZW50LCBCb290bGluDQo+IEVtYmVkZGVk
IExpbnV4IGFuZCBrZXJuZWwgZW5naW5lZXJpbmcNCj4gaHR0cHM6Ly9ib290bGluLmNvbQ0KDQoN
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
