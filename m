Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4976606A32C
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 02:29:37 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 094AD10E4B9;
	Tue,  1 Dec 2026 02:29:37 +0000 (UTC)
Received: from TYDPR03CU002.outbound.protection.outlook.com
 (mail-japaneastazon11023080.outbound.protection.outlook.com [52.101.127.80])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B17310E4B9
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 02:29:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IKJM7u8sEpjjlYD+i+0a3mBucZ+LOL58uaUtFaokwFUcvpnTJJ88PtyQfqhYeIe5PIUcCqTxIdDUyNB5SwdTN0rlOHjjnEwCk3M51vBF4VusCipTAuW9Yf88uqjoIzUwhaXaf3tSlFscwtZOgqNgghl5RYgvuLDW5YR+wz4UJQ04aA+UOMjMQkUVpzUhzhMpwyN8eHgKrGE+aOStI+J/lvLhBtud5vzOPlw9WL+jYY3s0xC0AILmuoktfJCAO67rFe+J6KWALsa6TW+tfSnDCpZGrUUc04SBLGEnp/2bdlWDkGAkNeUYhknRe/zaI0c9Ghl3gscHu0bFukiceQiZLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LpnetUEaCUlzrWU4oT+i8Fgd0mYku8jjaO1+Jmdtq+E=;
 b=PLLNoKCQCeZc5bTiEDErV12CQGD0BbDqQ6o2VkwF93wwQ06KJRYDqjXA7+aoodxIuOO6l8CIeZMhAqVUu7Uo65KIE+pS2/Tj3ImvGtLPFtP9t3Rt1tNCo07Md1u8ZXE/34WS+FgC9upNiD31pSLgdSvPcxdlGb2JYVEY0p4exwZ1dntM/2m3KJCRXZdUOdKk6oNIkYT9ijUPT1MxXw57LVv85Ha2no4zgrOIXlR+EF6g5M38PiqIRsAdf+5excg+Eq9huIIAe7YCcjJ9f66oQsBTt3lurJgUh93SpGOFbr7oN/Avih+8xzHhIpr5QTA7iKjZBnQ7ypNlZRzTvPc2Ng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cixtech.com; dmarc=pass action=none header.from=cixtech.com;
 dkim=pass header.d=cixtech.com; arc=none
Received: from JH0SPRMB0074.apcprd06.prod.outlook.com (2603:1096:990:63::5) by
 TYUPR06MB5909.apcprd06.prod.outlook.com with HTTP via P2P;
 Tue, 1 Dec 2026 02:29:29 +0000
Received: from JH0SPRMB0074.apcprd06.prod.outlook.com
 ([fe80::d5a:16db:d97c:df7a]) by JH0SPRMB0074.apcprd06.prod.outlook.com
 ([fe80::d5a:16db:d97c:df7a%5]) with mapi id 15.21.0688.001; Tue, 1 Dec 2026
 02:29:29 +0000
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
Subject: =?utf-8?B?5Zue5aSNOiBbUEFUQ0ggdjUgMi8yXSBkcm0va29tZWRhOiBVc2UgZHJtbV9t?=
 =?utf-8?B?b2RlX2NvbmZpZ19pbml0KCk=?=
Thread-Topic: [PATCH v5 2/2] drm/komeda: Use drmm_mode_config_init()
Thread-Index: AQHdgMFApFDQzELwqEmu03a/W13evrdG32gAgACVWiA=
Date: Tue, 1 Dec 2026 02:29:29 +0000
Message-ID: <JH0SPRMB00745BCBB78C562D01D95B67F54D2@JH0SPRMB0074.apcprd06.prod.outlook.com>
References: <20261130115213.843515-1-Luo.Liu@cixtech.com>
 <20261130115213.843515-3-Luo.Liu@cixtech.com>
 <179605981489.15431.6597478078060426403.b4-review@b4>
In-Reply-To: <179605981489.15431.6597478078060426403.b4-review@b4>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cixtech.com;
x-ms-traffictypediagnostic: JH0SPRMB0074:EE_|TYUPR06MB5909:EE_
x-ms-publictraffictype: Email
client-request-id: e3534739-25ee-44e5-ab79-32e055e47121
request-id: 082d57c6-2b38-414f-664a-08df4f52ed32
x-ms-office365-filtering-correlation-id: 082d57c6-2b38-414f-664a-08df4f52ed32
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|42112799006|7416014|376014|38070700021|56012099006|10067099003|261028144727099003|261102123227099003|261026121527099003|261021121427099003|261026140227099003|261022075727099003|261022105027099003|261009223327099003|261009220027099003|261009221727099003|261009223027099003|261009221227099003|18002099003|22082099003|4143699003|6133799003;
x-microsoft-antispam-message-info: B+kU2Sh6l4T9yTTjiEgPSBh2RSRgKJqKSrcojaI1fMLNvX2GnsE/XZ194gjR5wVsek2N+zZ6ZYlji41Y9K5bBwsTEtQ/124t7lIyT3vN0a4ah2BWh/B96qnsGdrtWKxLe+EWIFl/Q/ye0RgIfphjLGTYbPICpPKeriCZGd/K+Rqhs8efwgDWwHmPgg64LYP7JKL35TIuehMF78AXMWRDU7fHItEkjxvNraXBQFxQqvYmyjBZnjRlz/yhT05hjDKDhMiiKNUp3Iyx5ZcZkX50mw8H8lb7PFIowyg23C3ATBKf0PkMplzU4bg0+r7DsCVXtXChyCFyPQY4dCzPiukBNvlAlTBY2zqzB8pNmBt/6Tf8gn/nEewd7YiU55dqms8e01UsGzriII0qgSdLLJwMr/gQpzfo8PUEzOv5kDyihoAnMTLWeKo7hesukRjLpY0yU7Sr1evGOrk8RZYNHF0nYCQumft07IFRV83aqk9Sdc6VPqYNDdxMH947KraLSKHAWFOaUMM3GmPEXN2IpqVcwqet9E7fSBbXXmoJ7JXATzqp0M7P7ecRCUSVbBGsVv4EYuzbRlppIb1Bw+YQY3svv1rIQFcyqM0ekDoU6v3XfLSZc6dlMBYUvpBVMQ64K6B98f7ZUIy2eBk5KL84Mcq6cA5MSsZ/1z0MT9kW8xOPr1Q=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:zh-cn; SCL:1;
 SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(42112799006)(7416014)(376014)(38070700021)(56012099006)(10067099003)(261028144727099003)(261102123227099003)(261026121527099003)(261021121427099003)(261026140227099003)(261022075727099003)(261022105027099003)(261009223327099003)(261009220027099003)(261009221727099003)(261009223027099003)(261009221227099003)(18002099003)(22082099003)(4143699003)(6133799003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?OGlubVNENE0yZWF6M3F6clBlcjdZMVQ3NDZBa0U1QkVjMzJyN2hKcXlqSVRP?=
 =?utf-8?B?RzhnV1ZOOHBEUUFXNlZNSVZuTHpjbWxWMWdiQjZMNjRrZUs0TFVHMWVCcGhh?=
 =?utf-8?B?Wk9vVk1pU2ZKWlp0RUF4cGxjaFgvT3FKbGhlR0lTbmlSMmI0RW1mbVYxS25B?=
 =?utf-8?B?M2QwWndtRkZpUjBubUFQVkJUVUFseTllczFqOEg0aDFlMG50TlJNeUd4cURF?=
 =?utf-8?B?RTBTbHRkVVFDYWZmUk02R1g2Z0NOWkdSY0duUzBWR3pXWjd6TjUrWDdLSEE2?=
 =?utf-8?B?eldLcUJzVm9TZHIzQXFaV25YSzgrZy9wLzBQUGN2K2dzSVduZUNwUTNQTy91?=
 =?utf-8?B?OHNOREM1VkY5UDNSVzBVbE0wZjRxOEJBSDRNUmNOemZQSUFzRDYrWUVNZDBE?=
 =?utf-8?B?d0VwZ2NEV3l2ZVczbXkrWENySktOVENzY3JVQTJkeUwwT1c5NzJWY3RRUStP?=
 =?utf-8?B?Q0E1cVMrWjNNZnB3alV0eG9qVnp4VmlUVXFaTE9wYy9UMHlrcFV0SkpxOGl2?=
 =?utf-8?B?S09pQVN1TllnNEJLMnZuNmFMMXl5Ukp4REdzQkd3eElVZDF2c3VXbHhNRTVJ?=
 =?utf-8?B?TjY4THlVZmJxNWZ1bFV4RW5ob1FxRzR5TW9FSlJGYmw2eGhxMVRaNFh2YlJS?=
 =?utf-8?B?bHBDUjVJWTRTSWQwQWxKY2x4TDNDa0p2OUVOcDFVRVZSY1lrb1o1NjB3Umxj?=
 =?utf-8?B?ZmxBUWJMUTJjNXErelhqbWROb3B0MEZZRzh6MmJOUVdZa2FLckx4VXFWSm13?=
 =?utf-8?B?Um1FeVFaTnhzNTQ1NlVMM0d3MHFsdHBuUEJmdTBRbGdaTjRuT2xXSkcycTFm?=
 =?utf-8?B?aXRoUlZQSjdzSEcvWnV5ZS9XcmVuTG5OMXFJT3V0b253VlpQOUFtUVg1T0xa?=
 =?utf-8?B?aXJVellDbUdNSEpQMjNNbVpyYUJjUm9rSk5nM3BYUTEwVTZTV2VwTkZvTThn?=
 =?utf-8?B?NThyMXFvdkRnS1JoRjBLT2ZiMDNId1pRWUpKa1d4Z1JYQnZsNEF2aDJkbXhG?=
 =?utf-8?B?OEtWb0cyM3RnbzlNTXNFRCtaTVpBT0dMQWZpUndWc1R4ZFJVbTFDMVpTSVZH?=
 =?utf-8?B?aTc4UGJtb0k2emtXS09nS1NUVXhQcUtLRmszMDU3anRjUGRzMzVHTmZpcm1G?=
 =?utf-8?B?V01VM09nbDJlaWRJcUZKT3B0VHRPZWpudCtTTkZDUVF5RStLN2Z1SHhlMUlz?=
 =?utf-8?B?VEhFWVplWG5tOXJCOTJOWGxGajNSdUpwU2xIR2Q5aFFpNlhNdWVHZzQ1OHVv?=
 =?utf-8?B?RGFFUlQvejVGRnNsb1ZTUUN1OHVCMzQ1QVFqbGlNQ0Q1a3ovTTZqN2dDeHR3?=
 =?utf-8?B?L1g2YjlzTWpHTFd0eU92Q0tSRm8zSVplQTJDRjRIYkR3VFVpUE03VytVSmpJ?=
 =?utf-8?B?djhybHJkL2prSldvRmozMXNNK2FzbXRpNEhtQi9pcE1XRktkYU1VVWFWdFhJ?=
 =?utf-8?B?Y3RQOVN2TEV4eFhqODBnZW9BOW1wUEdqQWtMN2pnVXpsWVBiMTlucVFkb0wz?=
 =?utf-8?B?bGFIZzUyMlN4MEFyczVnaU9BazRhRGhNS1YwKzBOYmhuRU0yL0hDSjFVRUht?=
 =?utf-8?B?eDMwbTlSTGVaSkRXWGhoZlMxZ2I2VFpkcnJFVUpxZklMaWgzTUtIVHp5Um1Q?=
 =?utf-8?B?OFMzbDFWT1A4eEtJV3JvLzBXdDl6bjl6YUJGRmNLYUJaZmNQODNOLy95eE9J?=
 =?utf-8?B?RmVDT05ud091aGl1OHZUT2xhTDFabHZtR1hzNzNwK1pPMHNIbm4xdEd4NHhU?=
 =?utf-8?B?dU9sMGFUeU4wRjd6a2NTNGd1WmQ4cGRwV3UxRERhUE1Cb21xZTdsZlRUMlVW?=
 =?utf-8?B?NDR4dkVNejJXR1lhVXRpYnFDUlpaL0t6WlZDRTV6YVFFZlBmNlQ2QmtVOXdl?=
 =?utf-8?B?QndlVU14UHdka1UyRTlERGlVeThhTXpMYmlRSUJ1cUMwNElIbU0vTWlFNWRM?=
 =?utf-8?B?dW8rWnZCYTNBVFovaDlsZGVic3dhVFNNYUF5UUthS2lueWdVenpoT0dUQTBX?=
 =?utf-8?B?VzlqNEhLcG95R0hyN1JNUnlEMlU4SkFvb3Z5bWJabEpjYjVncmxMQnlZY20v?=
 =?utf-8?B?MEk4Z1FLRGtyN3pVNmMvdVBGTy9kektHZ1kyWnI2K0tzSVJKM2FjMmc5WWlP?=
 =?utf-8?B?WXo4QWM4cHV1SHdOYTBoZEs1VmF0amswSVY3MHU5amwyWnF1WGxseXZtQUV0?=
 =?utf-8?B?aFg5b3ZPSzVBem8rNmRJY1FoTGIzK3JleWNuVTlaalR1bmlNZXdvcnZ6SW4w?=
 =?utf-8?B?UnJsV3B3OTBRTEtzUEUwR2R6TWQrNUZkemptUVk4ZFgwajdzSFgxUHA3R3lO?=
 =?utf-8?Q?RCuvuUJrr6JxeIakaA?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: JH0SPRMB0074.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 082d57c6-2b38-414f-664a-08df4f52ed32
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 02:29:29.5199 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Q5iTahM7CVxaFqVoTSLOIexyDRM+qcvNcgXmmovn9YK17iK2dX/l+pTeKduxsOGPe8U6Y9euWcIpcrcZtkXQZQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYUPR06MB5909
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
eHRlY2guY29tPg0KPiDkuLvpopg6IFJlOiBbUEFUQ0ggdjUgMi8yXSBkcm0va29tZWRhOiBVc2Ug
ZHJtbV9tb2RlX2NvbmZpZ19pbml0KCkNCj4NCj4gW1NvbWUgcGVvcGxlIHdobyByZWNlaXZlZCB0
aGlzIG1lc3NhZ2UgZG9uJ3Qgb2Z0ZW4gZ2V0IGVtYWlsIGZyb20NCj4gbHVjYS5jZXJlc29saUBi
b290bGluLmNvbS4gTGVhcm4gd2h5IHRoaXMgaXMgaW1wb3J0YW50IGF0DQo+IGh0dHBzOi8vYWth
Lm1zL0xlYXJuQWJvdXRTZW5kZXJJZGVudGlmaWNhdGlvbiBdDQo+DQo+IEVYVEVSTkFMIEVNQUlM
DQo+DQo+ID4gZHJtX2JyaWRnZV9jb25uZWN0b3JfaW5pdCgpIGNyZWF0ZXMgdGhlIGNvbm5lY3Rv
ciB3aXRoDQo+ID4gZHJtbV9jb25uZWN0b3JfaW5pdCgpLCB3aGljaCBkb2VzIG5vdCBhbGxvdyBh
IC0+ZGVzdHJveSBob29rIGFuZA0KPiA+IHJlZ2lzdGVycyBpdHMgb3duIGNsZWFudXAgYWN0aW9u
IGluc3RlYWQuIENhbGxpbmcNCj4gPiBkcm1fbW9kZV9jb25maWdfY2xlYW51cCgpIGV4cGxpY2l0
bHkgZHJvcHMgdGhlIGNvbm5lY3RvcidzIGxhc3QNCj4gPiByZWZlcmVuY2UsIHNvIGRybV9jb25u
ZWN0b3JfZnJlZSgpIGVuZHMgdXAgY2FsbGluZyBhIE5VTEwgLT5kZXN0cm95DQo+ID4gcG9pbnRl
ci4gVGhhdCBoYXBwZW5zIG9uIHRoZQ0KPiA+IGtvbWVkYV9rbXNfYXR0YWNoKCkgZXJyb3IgcGF0
aHMsIGFuZCBvbiB1bmJpbmQgYXMgc29vbiBhcyBubyBvdGhlcg0KPiA+IGNvbXBvbmVudCBob2xk
cyBhIGNvbm5lY3RvciByZWZlcmVuY2UuDQo+ID4NCj4gPiBMZXQgRFJNIHJlbGVhc2UgdGhlIG1v
ZGUgY29uZmlndXJhdGlvbjogc3dpdGNoIHRvDQo+ID4gZHJtbV9tb2RlX2NvbmZpZ19pbml0KCkg
YW5kIGRyb3AgdGhlIGV4cGxpY2l0DQo+ID4gZHJtX21vZGVfY29uZmlnX2NsZWFudXAoKSBjYWxs
cy4gVGhlIG1hbmFnZWQgY2xlYW51cCBpcyByZWdpc3RlcmVkDQo+ID4gYmVmb3JlIHRoZSBjb25u
ZWN0b3JzIGFyZSBjcmVhdGVkLCBzbyBpdCBydW5zIGFmdGVyIHRoZSBjb25uZWN0b3IgY2xlYW51
cA0KPiBhY3Rpb25zIGFuZCBmaW5kcyBhbiBlbXB0eSBjb25uZWN0b3IgbGlzdC4NCj4gPg0KPiA+
IFRoZSBtb2RlIGNvbmZpZ3VyYXRpb24gdGVhcmRvd24gbm93IGhhcHBlbnMgYWZ0ZXIga29tZWRh
X2ttc19kZXRhY2goKQ0KPiA+IGhhcyByZXR1cm5lZCwgc28ga29tZWRhIGNhbiBubyBsb25nZXIg
cmVseSBvbg0KPiA+IGRybV9tb2RlX2NvbmZpZ19jbGVhbnVwKCkgZGV0YWNoaW5nIHRoZSBlbmNv
ZGVycycgYnJpZGdlcyBiZWZvcmUNCj4gPiBrb21lZGFfa21zX2NsZWFudXBfcHJpdmF0ZV9vYmpz
KCkgd2Fsa3MgbW9kZV9jb25maWcucHJpdm9ial9saXN0IC0gdGhlDQo+ID4gYnJpZGdlcyBhcmUg
cHJpdmF0ZSBvYmplY3RzIHRoZXJlIGFzIHdlbGwsIGFuZCBmaW5hbGl6aW5nIHRoZW0gYQ0KPiA+
IHNlY29uZCB0aW1lIHdoZW4gdGhlIGVuY29kZXJzIGFyZSBjbGVhbmVkIHVwIHdvdWxkIGNvcnJ1
cHQgdGhlIGxpc3QNCj4gPiBhbmQgZnJlZSB0aGVpciBzdGF0ZSB0d2ljZS4gU2luY2UgdGhlIGtv
bWVkYSBwcml2YXRlIG9iamVjdHMgYmVsb25nIHRvDQo+ID4gdGhlIHBpcGVsaW5lIGNvbXBvbmVu
dHMsIGZpbmFsaXplIHRoZW0gYnkgd2Fsa2luZyB0aGUgcGlwZWxpbmVzIGluc3RlYWQgb2YgdGhl
DQo+IHNoYXJlZCBsaXN0Lg0KPiA+DQo+ID4gU2lnbmVkLW9mZi1ieTogTHVvIExpdSA8THVvLkxp
dUBjaXh0ZWNoLmNvbT4NCj4NCj4gQmFzZWQgb24geW91ciBkZXNjcmlwdGlvbiwgaXQgbG9va3Mg
bGlrZSBwYXRjaCAxIGJyZWFrcyBzb21ldGhpbmcgYW5kIHRoaXMgcGF0Y2gNCj4gZml4ZXMgaXQu
IFNob3VsZG4ndCB0aGUgdHdvIHBhdGNoZXMgYmUgc3dhcHBlZCwgd2l0aCB0aGlzIG9uZSBmaXJz
dCBhcyBhDQo+IHByZXBhcmF0aW9uIHN0ZXAgYmVmb3JlIHN3aXRjaGluZyB0byB0aGUgYnJpZGdl
IGNvbm5lY3Rvcj8NCj4NCj4gQWxzbywgdGhpcyBwYXRjaCBkb2VzIG5vdCBhcHBseSBkdWUgdG8g
YSB0cml2aWFsIGNvbmZsaWN0LiBQbGVhc2UgZW5zdXJlIHlvdSByZWJhc2UNCj4gb24gdG9wIG9m
IGRybS1taXNjL2RybS1taXNjLW5leHQgYmVmb3JlIHNlbmRpbmcgZmVhdHVyZSBwYXRjaGVzLg0K
Pg0KPiBPdGhlcndpc2UgbG9va3MgT0suDQoNClNvcnJ5IGZvciB0aGUgY29uZmxpY3QsIEkgd2ls
bCByZWJhc2Ugb24gZHJtLW1pc2MvZHJtLW1pc2MtbmV4dCwgYW5kIEkgd2lsbCBhbHNvIHN3YXAg
dGhlIGZpcnN0IHR3byBwYXRjaGVzIGFzDQp5b3Ugc3VnZ2VzdGVkLiBQYXRjaCAyIHdpbGwgYmUg
cmV3b3JkZWQgYXMgYSBwcmVwYXJhdGlvbiBmb3IgdGhlIGNvbm5lY3RvciBzd2l0Y2gsIHNvIGl0
IG5vIGxvbmdlciByZWFkcyBhcyBhDQpmaXggZm9yIGEgcHJvYmxlbSBpdCBpbnRyb2R1Y2VzLg0K
DQpCZXN0IHJlZ2FyZHMsDQpMdW8NCg0KPiBMdWNhDQo+DQo+IC0tDQo+IEx1Y2EgQ2VyZXNvbGks
IEJvb3RsaW4NCj4gRW1iZWRkZWQgTGludXggYW5kIEtlcm5lbCBlbmdpbmVlcmluZw0KPiBodHRw
czovL2Jvb3RsaW4uY29tDQoNCg0KDQrmnKzpgq7ku7blj4rlhbbpmYTku7bljIXlkKtDSVjlhazl
j7jnmoTkv53lr4bkv6Hmga/vvIzlj5fms5Xlvovkv53miqTvvIzku4XkvpvmnKzpgq7ku7bmjIfl
rprnmoTmlLbku7bkurrmn6XpmIXjgILkuKXnpoHku7vkvZXmnKrnu4/mjojmnYPnmoTkvb/nlKjj
gIHkvKDmkq3jgIHliIblj5HmiJblpI3liLbmnKzpgq7ku7blj4rlhbbku7vkvZXlhoXlrrnjgILm
raTpmZDliLbpgILnlKjkuo7mjIflrprmlLbku7bkurrku6XlpJbnmoTmiYDmnInkurrlkZjvvIzl
jIXmi6zmnKrnu4/mmI7noa7mjojmnYPlpITnkIbmraTnsbvkv6Hmga/nmoRDSVjlhazlj7jlkZjl
t6XmiJbku6PnkIbkurrjgILoi6Xmgqjor6/mlLbmnKzpgq7ku7bvvIzor7fnq4vljbPpgJrnn6Xl
j5Hku7bkurrvvIzlubbmsLjkuYXliKDpmaTpgq7ku7blj4rmiYDmnInpmYTku7bjgILkupLogZTn
vZHkvKDovpPml6Dms5Xkv53or4Hlj4rml7bmgKfjgIHlronlhajmgKfjgIHlrozmlbTmgKflkozm
l6Dnl4Xmr5LmgKfvvIxDSVjlhazlj7jlr7nku7vkvZXkvKDovpPplJnor6/miJbpgZfmvI/mpoLk
uI3mib/mi4XotKPku7vjgIINCg==
