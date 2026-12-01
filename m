Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7819A606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 02:47:40 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CBA8310E00A;
	Tue,  1 Dec 2026 02:47:39 +0000 (UTC)
Received: from TYPPR03CU001.outbound.protection.outlook.com
 (mail-japaneastazon11022127.outbound.protection.outlook.com [52.101.126.127])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 76AF110E00A
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 02:47:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gKveobJd0X96vEpj29jiObbj3iVEjFhTIKvaD/i2RtZMHUqBeAE6TZGecTLhG+GYiAbxPQwt8wZ4WaDGK61BjmtwljpM8gVxAiCrUyTRmt5BDmbGUe+AZLug2IQLGzgptqnf00MVHxr7FcHsYlpGnM6rD0dXdchxJCn7THwOC3WahWzPrmq/MXp5z8WPRoQD1WPQe98V2jFJ+VvzvIhzks04nCM5L2liVq5/Row3EVX9YhzqYDCesaIZBP05df7BRZwcTkNFx9KcPXgaV+cia2UMgDnnmU80juD+10Tly3MrllB86CloQj2o9cSVBbpmtoUyMCAxdaqWUnX24PNbBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xVJmem3fYL3C2hszKwK+W4EHaK3GrtTKlaoJR7ZV8Xc=;
 b=nDnlKHWHvp4SvcQeyJ39abV7Kt/QxauqBCxOxF7ktwpsWHRAgRIsXGKSmFZ02TG6DZ7LKuyFpwF0SK75Xvb/vTfCsz2KP1mnrvpNj28CCVG1PHVrz7gURW6TbEfUQ9L97pxt+PDPU1RCpRcL0uSdJFsd731fhyL7ThktvYZqYgwPJoFgYlrw21hKK5J6XoQMQgCMz+hd5uo0t8orsyjeiv0CHzqaFcz32dXBn9kyghH+XJ0kDMWLS0xB5losp7XahEdihulQ1U42YJNqu1oWdMC3K6vb/2ja2oNogr543QPZAMPnJKdZsNj1y1c9tI09IDZePSgwq+vhM9cKsz+t+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cixtech.com; dmarc=pass action=none header.from=cixtech.com;
 dkim=pass header.d=cixtech.com; arc=none
Received: from JH0SPRMB0074.apcprd06.prod.outlook.com (2603:1096:990:63::5) by
 KL1PR06MB6425.apcprd06.prod.outlook.com with HTTP via P2P;
 Tue, 1 Dec 2026 02:47:28 +0000
Received: from JH0SPRMB0074.apcprd06.prod.outlook.com
 ([fe80::d5a:16db:d97c:df7a]) by JH0SPRMB0074.apcprd06.prod.outlook.com
 ([fe80::d5a:16db:d97c:df7a%5]) with mapi id 15.21.0688.001; Tue, 1 Dec 2026
 02:47:28 +0000
From: Luo Liu <Luo.Liu@cixtech.com>
To: Luca Ceresoli <luca.ceresoli@bootlin.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Liviu Dudau <liviu.dudau@arm.com>,
 Russell King <linux@armlinux.org.uk>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>
CC: Ayan Halder <Ayan.Halder@arm.com>, Andrzej Hajda
 <andrzej.hajda@intel.com>, Neil Armstrong <neil.armstrong@linaro.org>, Robert
 Foss <rfoss@kernel.org>, Laurent Pinchart
 <laurent.pinchart@ideasonboard.com>, Jonas Karlman <jonas@kwiboo.se>, Jernej
 Skrabec <jernej.skrabec@gmail.com>, Kory Maincent
 <kory.maincent@bootlin.com>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, cix-kernel-upstream
 <cix-kernel-upstream@cixtech.com>, =?utf-8?B?V3V5aSBTaGVuICjmsojmrabkuYkp?=
 <wuyi.shen@cixtech.com>
Subject: =?utf-8?B?5Zue5aSNOiBbUEFUQ0ggdjQgMy80XSBkcm0va29tZWRhOiBGcmVlIHRoZSBJ?=
 =?utf-8?Q?RQ_before_clearing_dev=5Fprivate?=
Thread-Topic: [PATCH v4 3/4] drm/komeda: Free the IRQ before clearing
 dev_private
Thread-Index: AQHdgHY/ZqEF8kj6aEmv3I0V74rbEbdG4mAAgACYi4A=
Date: Tue, 1 Dec 2026 02:47:28 +0000
Message-ID: <JH0SPRMB00748FC07EB621FF059BC87FF54D2@JH0SPRMB0074.apcprd06.prod.outlook.com>
References: <20261130025520.766762-1-Luo.Liu@cixtech.com>
 <20261130025520.766762-3-Luo.Liu@cixtech.com>
 <DN8Q8ZKMYOXM.HQ5VXL2J3EZ@bootlin.com>
In-Reply-To: <DN8Q8ZKMYOXM.HQ5VXL2J3EZ@bootlin.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cixtech.com;
x-ms-traffictypediagnostic: JH0SPRMB0074:EE_|KL1PR06MB6425:EE_
x-ms-publictraffictype: Email
client-request-id: 17b27884-40ea-4b0f-8825-09d80add4625
request-id: 9d524d35-2ff8-4e60-bfeb-08df4f55704f
x-ms-office365-filtering-correlation-id: 9d524d35-2ff8-4e60-bfeb-08df4f55704f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|7416014|1800799024|376014|42112799006|23010399003|366016|38070700021|10067099003|56012099006|261022105027099003|261026140227099003|261021121427099003|261028144727099003|261026121527099003|261022075727099003|261102123227099003|261009223027099003|261009223327099003|261009220027099003|261009221227099003|261009221727099003|22082099003|18002099003|4143699003;
x-microsoft-antispam-message-info: aMAjHnoX6ggiDysCpxZezBAt7VOYnhQuEhvazn9cKprKukQkOYsYO6lVY9Acyj1IxWZNs05UPFALWQ8IAH5uExMuXT99FPfMYTjZ+PdxJ+ly88UuWZI8dRN/aBbHyCtJQz6c/fe/66zcI1CjsahyYhGEu4VCzrewtxdjX60xdaaXykE/JRg/xGzNktcqaS7KwHjL3uht9cuqGRLAfiq92XE9BzXoW/k4IeefUVv4ps3rC06e1duakonE3kScmNbeFbaEXYARcHKHJXiMJQzXocrpJtyMOoiEbap2biVUTkaTipw6Y9AREGtFpscDq2hOmbw+1/xVdhJ15mm5JJmtsyj4t8IbVfJWqPdaW+Zoc8OFGDifihdmZmMQnjhuZIQzyKewzmxYNZ9iHY/rWGnXrGKBu9qKq+c+x4O1yA9Wkq0iLwsoKT/+pIRYWDqOb2qpAuQ6b2Dxsyp0JkL9IMpZWGOUfsQRAtNFtM9oxTsqvo+6H7ppg1OzarTfisjNnmKx6RGOOSYeRWq1YIpL+FwQbILaAY2ueN65uBx+snMsMkTrs2rX0voJvafWAo0PSRPWvRAeOHY22XcnQzDLlGzr/76s3eulY7w/7tYPO85poyWfGS00Jv196FonoG4pDNNz34S2TSuWyPKSzSUjGfg+akVUpE9vCXYjy0O7dA0SxuA=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:zh-cn; SCL:1;
 SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(1800799024)(376014)(42112799006)(23010399003)(366016)(38070700021)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261021121427099003)(261028144727099003)(261026121527099003)(261022075727099003)(261102123227099003)(261009223027099003)(261009223327099003)(261009220027099003)(261009221227099003)(261009221727099003)(22082099003)(18002099003)(4143699003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?eStWazhpT2RRZG1sZG56eSt4ck9UN1UvN0V0ajRWQ0VwSWVMR2lRQW8yd3Az?=
 =?utf-8?B?OGNSa2RKYlI3NW9GMTRBTGgvSm84OVAvTEx3SGpEV25kMjFBU25NK3kydjNq?=
 =?utf-8?B?cXRGZWo2d1lyUXk4dFpzNEYvRXUyN2pjenlxSHFoMTlyNnh2UUlQcHNaNmpj?=
 =?utf-8?B?U0VFOTlUc1ltZzJlSHR0OUNzeG5PYmxIcWNrVzBZTzMxTEh3MTN2OVhVSE1r?=
 =?utf-8?B?T0V5aEtuQ0dnQzlqejJLZVFETWdBc1k4eHZOaGFRMXQvNWl6dUJqUC8zbjh6?=
 =?utf-8?B?eEgxSDJCZld3NUFHMWhyTHhveU4xR1d0aFJ2WUVveExxOWN1emRrMkN1VnJr?=
 =?utf-8?B?Ly8zbmVkUm9iTndaaEhBV01VRTl1aGRzeEtQVEVNMWF4U1l1Z3ZzclRvTkh0?=
 =?utf-8?B?K1FMUDBmWDdCd2VZVjdtcGV3Rnk3eEtaVktEa1VUcE9YczVLSVVBV0loeWg1?=
 =?utf-8?B?UVlJOG1NbmJaK2YyeEI5RFFMRlpmNWkvZTZNNmlRYWt6REw1V3YxWUNrVjFN?=
 =?utf-8?B?dmxKYUZiYlJJRE1LcWZVMUNqYlNVUzNBc1FNcnF5ZkZsUCsyNTBycWREUngy?=
 =?utf-8?B?bGdUZkQ2T3RKSUJJajQ2VnA1cGxkVXVLZTFNZFExUXB0MnpzWkxkcGdXYitF?=
 =?utf-8?B?QWVIb2tMRFl1WlZzc3didno0cWttdzU4RXdLVm0wN0k5citnRXVYRXpxZDBG?=
 =?utf-8?B?SUFvN3ZKQXIxS2w1bXNzVldUbk1kZHFnUmVXUmxzSFJ6OVdDb0NhV0RoczVF?=
 =?utf-8?B?QjhwTWRRNWljckMwbVordWV0T2NMUVFwQ09xQkdKbTNPN1FRdEd5b1dHWWkx?=
 =?utf-8?B?Y0NTck9wd1dzcklaVU5wZDk0eXF5QlZCNTkyS0JRR0RNbVBhQ3NIQzN2Mi9m?=
 =?utf-8?B?Vm1tSmRSaGdwSEJMTTZlTkJBOHNCT0dsV3dVcXRPQURITzRHWmxiZ3lTeUpP?=
 =?utf-8?B?MTAvRlBZSjBCaVVJSmlKTnU3ZXkycGFSQmY1OUJlbWR1cEloZ1pwOXg5Y21M?=
 =?utf-8?B?aHkxVER4SlVYWmI4dGt2RUxuMGloUnluWm9FSkZKVFBCeEwzMG9qL2pVU1RC?=
 =?utf-8?B?cVRhMm1McHg3Yis4eTJ4Y1Yvb1JPUm1saFAwWEpiYjFpR1M4ejBIaVE3V29Y?=
 =?utf-8?B?Q3VDV1ZzYXBYV1p5ejhLeHY2NzR3QkNzZUQ0ZjVVMHdlZHc3aWd3VVp2aXc0?=
 =?utf-8?B?dVAzbStHckR4YlVST1RXNi9LKzF5alhQV3RTekU0c1N1ZmtDZzd0UGt3MHJp?=
 =?utf-8?B?NGZlczhwcyt3YWlwSEMwOHNQRnVWSU94cnJnMTFEb0Q3WlhxSEJ3VTBXZjBD?=
 =?utf-8?B?T3NRSHBIWS9SOGlnQ0xoSXBRcEVyaEoyMXFScmE1eWYranhZd0ZEYWxmZlZY?=
 =?utf-8?B?RS9LUXh6eks3ZndacGQrOVI5cit6UGRKeXpMRXcxOW9RcTdLalVIdVU3NHlu?=
 =?utf-8?B?ZlFUcU82aHpXdExuQTlpcWhvR2pLL3JzR0I2U2VKSFFIeGRxVWthS09OTkNF?=
 =?utf-8?B?VlUyNENCKzY1MVF0aFlhUTdwc0J1VnBWQW5aTndzK203NGc1bG9XRFhrM3V0?=
 =?utf-8?B?Q2hpTXV1dEVrRHNYM0dUMDIrTUlQWlJyWUpLKzl5UVZGZk9MSDFPMXdkNCtx?=
 =?utf-8?B?R1JUS0RiRk1vMURRTm1FemlJb2hyOGx3M1NJYjNIY0FFaExGZzJnbmJJRzV5?=
 =?utf-8?B?R3ljdnY0TE0wZ25POURWN2QvOXhhUEt4S1hoYklPdEVZYnlNNnYwRi9RRjZC?=
 =?utf-8?B?SFY4RXJEbS9iL0R6cHlIbnFBZDdPR1dLSXFLUEJRa2dSNnRWZjVpQkNBcm5n?=
 =?utf-8?B?QlBaSjlVSlNVcXY0QkVreEQvL0Q1OW1XSTJPcnBaTnBiUDQrZm1VYkMzTGM3?=
 =?utf-8?B?TU8zRkhkQW8yOWhLK0ZSaFFhTXFrWkpWZFVxb29xR3pucVU0a3JIajA2WDlL?=
 =?utf-8?B?WXUxQkRlbkFrZHQzaDd5VXJmS3RYdUcxWlFRZkNtYXp1MGdQRW5sVFJWZDZT?=
 =?utf-8?B?YUFYY3grRVBVMEp5MVlIcEJrSk9iRjE0TVRpYzIrSC9PbitQdy9UempoVXB6?=
 =?utf-8?B?Z3luSzB5OUlIWGRmQ043L1pxc3J6bTRtL1Nhak1PS0lzQnNyODZrYWtVQlBY?=
 =?utf-8?B?Q1Q1STRoaTh1WE51aTJGMjQ1Y1A2ZExBTHNDVmovc0UxV2EvZnNVT2lvcW9k?=
 =?utf-8?B?TTFYd3FhaWN3RHMvYUFkcG5oSTE1MFRDcWppSGZPTDJTL1VwL0QzdllJYUNE?=
 =?utf-8?B?dTF5QTgvdVMreXJ5S1QzRG1XK1l4bENBWDJqVEdqVVFxdkxPR0VwY2ZLSmJH?=
 =?utf-8?Q?MTBWJQ9X06E9lb7HC7?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: JH0SPRMB0074.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9d524d35-2ff8-4e60-bfeb-08df4f55704f
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 02:47:28.3935 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 9Q/B7LsTr3gqA2ZAU4Tbe0PxJiUPCQsO4q3IJYl+Zuo54HQQz1xDivd4W68Rx/L4dEKO1pACXuenhTZS4jsZkQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KL1PR06MB6425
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
dyBhbmQgc3VnZ2VzdGlvbnMNCg0KPiAtLS0tLemCruS7tuWOn+S7ti0tLS0tDQo+IOWPkeS7tuS6
ujogTHVjYSBDZXJlc29saSA8bHVjYS5jZXJlc29saUBib290bGluLmNvbT4NCj4g5Y+R6YCB5pe2
6Ze0OiAyMDI25bm0MTLmnIgx5pelIDE6MzkNCj4g5pS25Lu25Lq6OiBMdW8gTGl1IDxMdW8uTGl1
QGNpeHRlY2guY29tPjsgTWFhcnRlbiBMYW5raG9yc3QNCj4gPG1hYXJ0ZW4ubGFua2hvcnN0QGxp
bnV4LmludGVsLmNvbT47IE1heGltZSBSaXBhcmQgPG1yaXBhcmRAa2VybmVsLm9yZz47DQo+IFRo
b21hcyBaaW1tZXJtYW5uIDx0emltbWVybWFubkBzdXNlLmRlPjsgTGl2aXUgRHVkYXUNCj4gPGxp
dml1LmR1ZGF1QGFybS5jb20+OyBSdXNzZWxsIEtpbmcgPGxpbnV4QGFybWxpbnV4Lm9yZy51az47
DQo+IGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmcNCj4g5oqE6YCBOiBBeWFuIEhhbGRl
ciA8QXlhbi5IYWxkZXJAYXJtLmNvbT47IEFuZHJ6ZWogSGFqZGENCj4gPGFuZHJ6ZWouaGFqZGFA
aW50ZWwuY29tPjsgTmVpbCBBcm1zdHJvbmcgPG5laWwuYXJtc3Ryb25nQGxpbmFyby5vcmc+Ow0K
PiBSb2JlcnQgRm9zcyA8cmZvc3NAa2VybmVsLm9yZz47IExhdXJlbnQgUGluY2hhcnQNCj4gPGxh
dXJlbnQucGluY2hhcnRAaWRlYXNvbmJvYXJkLmNvbT47IEpvbmFzIEthcmxtYW4gPGpvbmFzQGt3
aWJvby5zZT47DQo+IEplcm5laiBTa3JhYmVjIDxqZXJuZWouc2tyYWJlY0BnbWFpbC5jb20+OyBL
b3J5IE1haW5jZW50DQo+IDxrb3J5Lm1haW5jZW50QGJvb3RsaW4uY29tPjsgTHVjYSBDZXJlc29s
aSA8bHVjYS5jZXJlc29saUBib290bGluLmNvbT47DQo+IERhdmlkIEFpcmxpZSA8YWlybGllZEBn
bWFpbC5jb20+OyBTaW1vbmEgVmV0dGVyIDxzaW1vbmFAZmZ3bGwuY2g+Ow0KPiBsaW51eC1rZXJu
ZWxAdmdlci5rZXJuZWwub3JnOyBjaXgta2VybmVsLXVwc3RyZWFtDQo+IDxjaXgta2VybmVsLXVw
c3RyZWFtQGNpeHRlY2guY29tPjsgV3V5aSBTaGVuICjmsojmrabkuYkpDQo+IDxXdXlpLlNoZW5A
Y2l4dGVjaC5jb20+DQo+IOS4u+mimDogUmU6IFtQQVRDSCB2NCAzLzRdIGRybS9rb21lZGE6IEZy
ZWUgdGhlIElSUSBiZWZvcmUgY2xlYXJpbmcgZGV2X3ByaXZhdGUNCj4NCj4gW1NvbWUgcGVvcGxl
IHdobyByZWNlaXZlZCB0aGlzIG1lc3NhZ2UgZG9uJ3Qgb2Z0ZW4gZ2V0IGVtYWlsIGZyb20NCj4g
bHVjYS5jZXJlc29saUBib290bGluLmNvbS4gTGVhcm4gd2h5IHRoaXMgaXMgaW1wb3J0YW50IGF0
DQo+IGh0dHBzOi8vYWthLm1zL0xlYXJuQWJvdXRTZW5kZXJJZGVudGlmaWNhdGlvbiBdDQo+DQo+
IEVYVEVSTkFMIEVNQUlMDQo+DQo+IE9uIE1vbiBOb3YgMzAsIDIwMjYgYXQgMzo1NSBBTSBDRVQs
IEx1byBMaXUgd3JvdGU6DQo+ID4gVGhlIGludGVycnVwdCBpcyByZXF1ZXN0ZWQgd2l0aCBkZXZt
X3JlcXVlc3RfaXJxKCksIHNvIGl0IHJlbWFpbnMNCj4gPiByZWdpc3RlcmVkIHVudGlsIHRoZSBk
ZXZpY2UgaXMgcmVtb3ZlZCBhbmQgaXRzIGRldnJlcyByZXNvdXJjZXMgYXJlDQo+ID4gcmVsZWFz
ZWQuIGtvbWVkYV9rbXNfZGV0YWNoKCksIGFuZCB0aGUga29tZWRhX2ttc19hdHRhY2goKSBlcnJv
ciBwYXRoDQo+ID4gdGFrZW4gd2hlbiBkcm1fZGV2X3JlZ2lzdGVyKCkgZmFpbHMsIGNsZWFyIGRy
bS0+ZGV2X3ByaXZhdGUgYmVmb3JlDQo+ID4gdGhhdCwgd2hpbGUga29tZWRhX2ttc19pcnFfaGFu
ZGxlcigpIHN0aWxsIHJlYWRzIG1kZXYgZnJvbSBpdC4gVGhlDQo+ID4gaW50ZXJydXB0IGxpbmUg
aXMgc2hhcmVkLCBzbyBhbm90aGVyIGRldmljZSBjYW4gcmFpc2UgaXQgaW4gdGhhdA0KPiA+IHdp
bmRvdyBhbmQgbWFrZSB0aGUgaGFuZGxlciBkZXJlZmVyZW5jZSBhIE5VTEwgcG9pbnRlci4NCj4g
Pg0KPiA+IEZyZWUgdGhlIGludGVycnVwdCBleHBsaWNpdGx5IHdpdGggZGV2bV9mcmVlX2lycSgp
IGJlZm9yZSBkcm9wcGluZw0KPiA+IGRybS0+ZGV2X3ByaXZhdGUuIGZyZWVfaXJxKCkgcmVtb3Zl
cyB0aGUgYWN0aW9uIGFuZCBzeW5jaHJvbml6ZXMgd2l0aA0KPiA+IGFueSBoYW5kbGVyIGluIGZs
aWdodCwgc28gdGhlIGhhbmRsZXIgY2Fubm90IHJ1biBhZnRlcndhcmRzLg0KPiA+DQo+ID4gRml4
ZXM6IDJjZmIxOTgxZGQwZCAoImRybS9rb21lZGE6IE1ha2UgS29tZWRhIGludGVycnVwdHMgc2hh
cmVhYmxlIikNCj4gPiBTaWduZWQtb2ZmLWJ5OiBMdW8gTGl1IDxMdW8uTGl1QGNpeHRlY2guY29t
Pg0KPiA+IC0tLQ0KPiA+ICBkcml2ZXJzL2dwdS9kcm0vYXJtL2Rpc3BsYXkva29tZWRhL2tvbWVk
YV9rbXMuYyB8IDMgKysrDQo+ID4gIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKykNCj4g
Pg0KPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vYXJtL2Rpc3BsYXkva29tZWRhL2tv
bWVkYV9rbXMuYw0KPiA+IGIvZHJpdmVycy9ncHUvZHJtL2FybS9kaXNwbGF5L2tvbWVkYS9rb21l
ZGFfa21zLmMNCj4gPiBpbmRleCAzNzM4OGQ0NWIzMWYuLjRmYWJlMWFiYTI1ZiAxMDA2NDQNCj4g
PiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vYXJtL2Rpc3BsYXkva29tZWRhL2tvbWVkYV9rbXMuYw0K
PiA+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9hcm0vZGlzcGxheS9rb21lZGEva29tZWRhX2ttcy5j
DQo+ID4gQEAgLTMzNCw2ICszMzQsNyBAQCBzdHJ1Y3Qga29tZWRhX2ttc19kZXYgKmtvbWVkYV9r
bXNfYXR0YWNoKHN0cnVjdA0KPiA+IGtvbWVkYV9kZXYgKm1kZXYpDQo+ID4NCj4gPiAgZnJlZV9p
bnRlcnJ1cHRzOg0KPiA+ICAgICAgIGRybV9rbXNfaGVscGVyX3BvbGxfZmluaShkcm0pOw0KPiA+
ICsgICAgIGRldm1fZnJlZV9pcnEoZHJtLT5kZXYsIG1kZXYtPmlycSwgZHJtKTsNCj4gPiAgY2xl
YW51cF9wcml2YXRlX29ianM6DQo+ID4gICAgICAga29tZWRhX2ttc19jbGVhbnVwX3ByaXZhdGVf
b2JqcyhtZGV2KTsNCj4gPiAgICAgICBkcm0tPmRldl9wcml2YXRlID0gTlVMTDsNCj4gPiBAQCAt
MzQ4LDYgKzM0OSw4IEBAIHZvaWQga29tZWRhX2ttc19kZXRhY2goc3RydWN0IGtvbWVkYV9rbXNf
ZGV2DQo+ICprbXMpDQo+ID4gICAgICAgZHJtX2Rldl91bnJlZ2lzdGVyKGRybSk7DQo+ID4gICAg
ICAgZHJtX2ttc19oZWxwZXJfcG9sbF9maW5pKGRybSk7DQo+ID4gICAgICAgZHJtX2F0b21pY19o
ZWxwZXJfc2h1dGRvd24oZHJtKTsNCj4gPiArICAgICAvKiBUaGUgaGFuZGxlciBkZXJlZmVyZW5j
ZXMgZHJtLT5kZXZfcHJpdmF0ZSwgd2hpY2ggaXMgYWJvdXQgdG8gZ28uDQo+ICovDQo+ID4gKyAg
ICAgZGV2bV9mcmVlX2lycShkcm0tPmRldiwgbWRldi0+aXJxLCBkcm0pOw0KPiA+ICAgICAgIGtv
bWVkYV9rbXNfY2xlYW51cF9wcml2YXRlX29ianMobWRldik7DQo+ID4gICAgICAgZHJtLT5kZXZf
cHJpdmF0ZSA9IE5VTEw7DQo+ID4gIH0NCj4NCj4gSSB1bmRlcnN0YW5kIHRoaXMgaXMgYSBzaW1w
bGUgYW5kIHF1aWNrIGZpeCwgc28gaXQncyBraW5kIG9mIE9LLg0KPg0KPiBIb3dldmVyIGRldl9w
cml2YXRlIGlzIGRlcHJlY2F0ZWQgWzBdLiBXb3VsZCB5b3UgY29uc2lkZXIgaW1wcm92aW5nIHRo
ZQ0KPiBkcml2ZXIgdG8gdXNlIHRoZSByZWNvbW1lbmRlZCBwcmFjdGljZT8NCj4NCj4gWzBdDQo+
IGh0dHBzOi8vZWxpeGlyLmJvb3RsaW4uY29tL2xpbnV4L3Y3LjQtcmMyL3NvdXJjZS9pbmNsdWRl
L2RybS9kcm1fZGV2aWNlLmgjTDEyDQo+IDYtTDEzNg0KDQoNCkkgd2lsbCBhZGRyZXNzIHRoaXMg
aW4gYSBzZXBhcmF0ZSBzZXJpZXM6IGl0IHdpbGwgbW92ZSBrb21lZGEgYXdheQ0KZnJvbSBkcm0t
PmRldl9wcml2YXRlLCBhbmQgaXQgd2lsbCBhbHNvIGNvdmVyIHRoZSBkZXZfZXJyX3Byb2JlKCkN
CnBvaW50cyB5b3UgcmFpc2VkIG9uIHBhdGNoZXMgMSBhbmQgMi4gSSB3b3VsZCBsaWtlIHRvIGtl
ZXAgdGhpcyBzZXJpZXMNCnVuY2hhbmdlZCBmb3Igbm93LCBzaW5jZSBpdCBpcyBhIHNtYWxsIGZp
eCB3aXRoIGEgRml4ZXM6IHRhZyBhbmQgSQ0Kd291bGQgcHJlZmVyIHRvIGtlZXAgaXQgZWFzeSB0
byBiYWNrcG9ydC4NCg0KQmVzdCByZWdhcmRzLA0KTHVvDQoNCj4NCj4gTHVjYQ0KPg0KPiAtLQ0K
PiBMdWNhIENlcmVzb2xpLCBCb290bGluDQo+IEVtYmVkZGVkIExpbnV4IGFuZCBLZXJuZWwgZW5n
aW5lZXJpbmcNCj4gaHR0cHM6Ly9ib290bGluLmNvbQ0KDQoNCuacrOmCruS7tuWPiuWFtumZhOS7
tuWMheWQq0NJWOWFrOWPuOeahOS/neWvhuS/oeaBr++8jOWPl+azleW+i+S/neaKpO+8jOS7heS+
m+acrOmCruS7tuaMh+WumueahOaUtuS7tuS6uuafpemYheOAguS4peemgeS7u+S9leacque7j+aO
iOadg+eahOS9v+eUqOOAgeS8oOaSreOAgeWIhuWPkeaIluWkjeWItuacrOmCruS7tuWPiuWFtuS7
u+S9leWGheWuueOAguatpOmZkOWItumAgueUqOS6juaMh+WumuaUtuS7tuS6uuS7peWklueahOaJ
gOacieS6uuWRmO+8jOWMheaLrOacque7j+aYjuehruaOiOadg+WkhOeQhuatpOexu+S/oeaBr+ea
hENJWOWFrOWPuOWRmOW3peaIluS7o+eQhuS6uuOAguiLpeaCqOivr+aUtuacrOmCruS7tu+8jOiv
t+eri+WNs+mAmuefpeWPkeS7tuS6uu+8jOW5tuawuOS5heWIoOmZpOmCruS7tuWPiuaJgOaciemZ
hOS7tuOAguS6kuiBlOe9keS8oOi+k+aXoOazleS/neivgeWPiuaXtuaAp+OAgeWuieWFqOaAp+OA
geWujOaVtOaAp+WSjOaXoOeXheavkuaAp++8jENJWOWFrOWPuOWvueS7u+S9leS8oOi+k+mUmeiv
r+aIlumBl+a8j+amguS4jeaJv+aLhei0o+S7u+OAgg0K
