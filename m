Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1D07606A333
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=W8uN7rBE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DBDD3112D15;
	Fri,  4 Dec 2026 07:59:52 +0000 (UTC)
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazon11013028.outbound.protection.outlook.com [52.101.72.28])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 95D24112666
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 02:05:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ix71+6/ilzEJN+xpuxcPjjW8PTKrvlOkCngWRP0y2v0hNZ2l7tkuOwF7wsY4YSqG9b+Gc8KjR1MOo0QmjhZlobExGbxFDJXNg/uhfH2iOR67xdxDOBvbAy1nV6ACYmI59RjXwvzh6rOZ+qdoiDKd4L/udwfMLN/0UXGf34pzcVBF0/RjHawsED3bfu8Qe+OPGW45bPA1N9QDmT2EhWW52GJfb9P/2XaZti1KVey5k888k8h6LiApxX0ntpELxW0etz5jC4YgHTmVTWZVU/PjJEowJQqqH3KbA0bDx+6Rs5W1Hv11hdL4pn5zxpRDKwXxK9GaumVerw4HORVWBWG0qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cGPoLkq5zwcWFpt4ueHIjX6RYtbjxDg44tH+zPYi9cw=;
 b=rRy59/FXVj6MBdIiVkEG+D46lZVnjdnMteEXcf3CB/KrPksK+kxMXVXjXfJ+xcWpZ5yu1TiQWwsoBTE4gzzy/m7YkJx8TrmRTZk6yTfSLkBhACdOw28KHo/EXqScrMvP1Yz4Y+Pa8ydHdF2JdPxXkQAJpO7upTvh05HLbd8P/DVw5NGPMSdVgxcw+ttWRsse8WoU44TmM29pnwmS0eO8Y4r3KY/nuL+/3hby2A8KGy3n18NbOh5tgPMSMS4G5ZLN4ygUF2xr6I7UQE4XoyK63WViTGn8ZPDgt5hWuDnwqjtgkhinZkFl1VothLtQ5Pj4n8gc9HAeXf0HPOUaGanQCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cGPoLkq5zwcWFpt4ueHIjX6RYtbjxDg44tH+zPYi9cw=;
 b=W8uN7rBEtWB8tht3quXjXXKY04NyieFH8jkB35tcHQwBy1673pLsgxv28wXHFWsMrjnrz7F+IO6CQ2VzI7WNvGaTTNfXAVL/79hm2xhceYpYxgrfA6I3G6dLaQrioA9igCVdubpwolUJX8VCUdXj5GacVfjWl2Q31m3I9/67a5JGdtNZSdmv6pK91wFmEOIG3w+rYC8M/Klg9/LAowNx8Ocf5Fw+4GTEuTERGBm+tJrw+UxtIcmwP6AeTCH7j/ffqJc1wo3H21nVm4fmz0QzNAY6gBziZ4UCWwYK/Ku+rAZCXptj2MKsXcmS0TEW84tMd0nHIy3GJqj4DEfQVO3iDg==
Received: from PA1PR04MB12199.eurprd04.prod.outlook.com
 (2603:10a6:102:560::10) by PA1PR04MB10604.eurprd04.prod.outlook.com with HTTP
 via P2P; Thu, 3 Dec 2026 02:05:35 +0000
Received: from PA1PR04MB12199.eurprd04.prod.outlook.com
 ([fe80::9ced:186:b5d5:d062]) by PA1PR04MB12199.eurprd04.prod.outlook.com
 ([fe80::9ced:186:b5d5:d062%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 02:05:34 +0000
From: Xianzhong Li <xianzhong.li@nxp.com>
To: Boris Brezillon <boris.brezillon@collabora.com>, Philipp Stanner
 <phasta@mailbox.org>
CC: "phasta@kernel.org" <phasta@kernel.org>, Steven Price
 <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>, Akash Goel
 <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>, Lukas Zapolskas
 <lukas.zapolskas@arm.com>, Chris Diamand <chris.diamand@arm.com>, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Sumit Semwal
 <sumit.semwal@linaro.org>, =?utf-8?B?Q2hyaXN0aWFuIEvDtm5pZw==?=
 <christian.koenig@amd.com>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "linux-media@vger.kernel.org"
 <linux-media@vger.kernel.org>, "linaro-mm-sig@lists.linaro.org"
 <linaro-mm-sig@lists.linaro.org>
Subject: RE: [PATCH v4 1/3] drm/sched: Eliminate NOP dependencies at insertion
 time
Thread-Topic: [PATCH v4 1/3] drm/sched: Eliminate NOP dependencies at
 insertion time
Thread-Index: AQHdglEWQIZ0OWxo3Uqn5trELrBRA7dJoGSAgAAKB4CAAOJhIA==
Date: Thu, 3 Dec 2026 02:05:34 +0000
Message-ID: <PA1PR04MB12199B92DA3D66597AA1EA4A3924B2@PA1PR04MB12199.eurprd04.prod.outlook.com>
References: <20261202-panhtor-dep-skip-v4-0-f84482d7a49c@collabora.com>
 <20261202-panhtor-dep-skip-v4-1-f84482d7a49c@collabora.com>
 <ea7b2b10879f2337f34541b8608261b52b8c4cc6.camel@mailbox.org>
 <20261202132033.4203d9cf@fedora1.home>
In-Reply-To: <20261202132033.4203d9cf@fedora1.home>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Enabled=True;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SiteId=686ea1d3-bc2b-4c6f-a92c-d99c5c301635;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SetDate=2026-12-03T01:50:47.0000000Z;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Name=NXP
 Confidential; MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_ContentBits=3;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: PA1PR04MB12199:EE_|PA1PR04MB10604:EE_
x-ms-publictraffictype: Email
client-request-id: 8145b882-933d-4424-83c7-fbf233b8e121
request-id: f5257294-cefd-4625-3359-08df50e1eadb
x-ms-office365-filtering-correlation-id: f5257294-cefd-4625-3359-08df50e1eadb
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|7416014|366016|23010399003|19092799006|1800799024|376014|261102123227099003|38070700021|10067099003|56012099006|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261028144727099003|261022075727099003|261009223027099003|22082099003|18002099003|4143699003|11063799006;
x-microsoft-antispam-message-info: SnYteK6bAvCh2RfArb+bOdi8+78vtIsicVst7GgboNP3Pc6TISM6a9LX/vN01bI+BWTZVpfKCFzBrN40Ud2M4vmKeG/w+wlkycIexIARFkR3f3iqACTrLPhcWRdEDtWqFWGygzfE5bhoejj0a5c6M6mQYp8OaHPBtWnXeicxAY7/Oi0IPvg00t6Zt5tN40uXt9ntJWRu3GJA4EAdnpO7qPInwhU/Sw9yhsBmYd2VbNkDW+IbwItY1c7hCtZ9WON7X4Btv2fB8H34kMhvlG9QRbgO7PXZG8s5gmdbt4zIVnfxWzrPcfxZ4vnU+mi5ER3obPCGZEBU+V+rc3Q8i5o/Jzchh+kQKqUZ0+HSc1uuezNLo3sMWjoVeVnaCD8tYhG9imRjVJnj6ja/4N3/uWCrvPtCahA5JvFxvW65zKZv8djS17WEZUP60QnQc6vIImFMx1cskulx6PIoOqYpvnqyZjT5Z+MGE8hOGPPKuYkwUu+F0sHylUTdxS4Vj7HxyySJ6tZeGjIIGZ3aAQJWMRW/KgMgCzs7xJYH1W1vvtjKlPAPzgI0jHhDjGIbmvfvqfXfZeRK7JLvI6nuYLjl61fqwkqMK+t1mIBZ6IY521FqYLytdvEcQkbQq7jl7gN2hUspOHVzc4N+FAV58S7MnoL5zKcOcgK6bkiAUDGhAp05qiQ=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(366016)(23010399003)(19092799006)(1800799024)(376014)(261102123227099003)(38070700021)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261028144727099003)(261022075727099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?TU9nOUcrVDBONC9TVFBkdU53VGVxeVVrNDFlOXgxbHpxSmxlNDNQL2p6VDkz?=
 =?utf-8?B?ZzB0NUdqWWtodERmdU1HbDM1bzVEM3BwSkVxQTUzbWNBaERDZFRXVTBQWTNJ?=
 =?utf-8?B?UFpJN3lTSGt4YU0vaUJsYlg1WENucE9OS2xoeVRjRENVa1Z1YlhjeWdMZENr?=
 =?utf-8?B?VkZob0dUTUV6QnVRY2lEVkhHSWlsM0ZWRVJvU2tzZmZjMkdURTN5YUZld1FO?=
 =?utf-8?B?RS92UmFHbzFSZ2UveFpVS2RVeU9DOVZpVlNBZENsN2pqNTFld1FIdk5DUnEx?=
 =?utf-8?B?aDhaYlpUVTFObDNVL2trYy94bUJLcEkzUVAwVGlNQUE2SzExZFExVGZwTkJD?=
 =?utf-8?B?cU1WaUFudW1PUlVXay9JQW5SSVNpbTRCM2Z1N0haNDRSTE8yenBSN3BIS2pu?=
 =?utf-8?B?enlOaU80SVY0MU41UHpvSWUyYzltaUYrdEx4b3VLYlQxQW9RN3Y5RjVmLzN2?=
 =?utf-8?B?WFhjaWt3OWRQODR4akRrTEVHbE1hS1Vod2lQeHVsem9CQnZydCtyMmNqTXN2?=
 =?utf-8?B?cWFKbUJ6c210OGxGdlJET2M4TXhudkxyY1NpbGR6d1BKcExGYld2cUY0VGwr?=
 =?utf-8?B?NXptQ21CUngxZ3g1RjBpOSs4RUlnYzdSWTRkM0tHM0JPN3I4QnpyaVBpOEVH?=
 =?utf-8?B?MTl0U3BITDlrUWVKM0d2YUZDbE5ocHVnV0k4U0lRUXBRUHdjS1MrNVhFOG84?=
 =?utf-8?B?NkZoRlpESTlrd0duN25oNElxQUNmWlBlMWhFWUFNVkZ2NzdTRlZyQ0w1Wkdl?=
 =?utf-8?B?NHlpcFViRlBnUS9lZ3hLRGFnLzdIekNsT0FkaUMrZWU2N3lZZmFHYWkybXRq?=
 =?utf-8?B?WUlwYVQzT2UrOTBrMlBzQklvMGpzZW5aWURoT0Y4ZCtIa0pzRWZNeVViYnNH?=
 =?utf-8?B?ckJyVWg0VHpTeE1Temh5WUoxZ0hkWXMrRmRvRGloL3dGZXpvQmU4MnFuYU5N?=
 =?utf-8?B?Y0ZlWWVDYTBWZzZHT2hrMTVvZTN3TnAycWRzbzZHb1B2MnJYNjVwTmFNdmdv?=
 =?utf-8?B?aGUxYkZSZ3RBdUdHMnJ4bzJNVUJ0Z1hUYmVKbzV1Tngxek9qbnFaV3FKbVpk?=
 =?utf-8?B?S3h0RlVjZXU5TjFvbWRWaU1rK1NHa0VZU2IyZFpGSGFHRXBpUWlUTk5yaVZS?=
 =?utf-8?B?NXdvZ0J5SVBlL0FIanREK3djR0lvdUg3V3JSampBN0ViVzllendpV1ZoMWlR?=
 =?utf-8?B?dUpkN2lUcGNDekMvMytIeWFTYWxrdmEybWdINE5aMVQvTndqMmlyMHpqNnJz?=
 =?utf-8?B?aFBiaFlFNkowMjFtRTU4WU5LUzlXNERndWZVelVTS3BhWmpTTDVoR3ZtR0I0?=
 =?utf-8?B?Zk5iem5NT3krZEZkRWJJZ2lqYjFSQm9JWUNaL042QlhDbkhNV3UzZzVzTDRr?=
 =?utf-8?B?aHd3WEcwa1JyRWtHTmh2ZTMydVk3N1htTkU2R0N3ZWpQVmhwSmJ2YmQ5RGdC?=
 =?utf-8?B?NHQ2QzI0b1RYT1FXSUpmT040aU9PRCttcEhaUGZJbnlCeU91WG9DYUFEbWcr?=
 =?utf-8?B?RkxlM0h3dVd0alpHcmFjeUl0bi96a2duM2JsYUJST1RiRnNxTUwrbW82Q1lw?=
 =?utf-8?B?UTBCZHBEdVk0Q2RmcytTVVNOckcxOVlmWFBxdnkxaEVUbWJGaVJ0MUYzeWFH?=
 =?utf-8?B?WVpFT2ZtZ2ZsMjd2d0lHdGlkSWdUK2daS0ZTd1lKeEZpbEc3d3piMDJDa1U5?=
 =?utf-8?B?ZEo5RHVKczlGVkhMVFcyRW10Z3hDelBRNVpwYlU5YkIxVjNhbktuSWpRb2FQ?=
 =?utf-8?B?UnoybTNuK2E3VytjdFh0SlBjb1Zuc3lyVElzYmZPTWc0K1FaTGdOVWJqWHJx?=
 =?utf-8?B?b1BONXRqekJERVdxVStRWUxnNVo2V2wxVlN3VUdrSmZDM25yTUVwV0lPa2sr?=
 =?utf-8?B?N1AyUERnY3dQQWh3MTZUK0s1Y3lqMHpwZGl0cDRuSW9MTkhSWko4S1dDcTdR?=
 =?utf-8?B?cE1DeUNSZnZJZktFWU9SdFEzeXgxcXRUQjE2RldCY2FUSXZQU080U1A4WERu?=
 =?utf-8?B?WmE0QXZnQnd5M1o3QVZMdEt5MUtOeWVmZWRsa3NqajdMV0FkTisrY1FBUUxX?=
 =?utf-8?B?c1o2YWk2dDZINW1GOCtENUxXVUcxWEZRUkx1YkJvcTJDN202MkNBSjQyaWhD?=
 =?utf-8?B?c1dGcG9PRFBDT2w0Y2VUcUhTMUhWSmZaeUI2bWlnRU5QMVFsMG5LdjNOVHhC?=
 =?utf-8?B?azIwaldIZWNSZ2RrUS90ZHUxK2RNR3Rma0lkaUhwZkErc0RISmdVRnRrQkZF?=
 =?utf-8?B?b0tBSE5hNlJnTk5sSUVldzE5RXFzV3VuS3RKdSs5N05MekYvZUEzcStqRC9T?=
 =?utf-8?Q?MtPOFOHWDk9EyYfZkC?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PA1PR04MB12199.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f5257294-cefd-4625-3359-08df50e1eadb
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 02:05:34.7632 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: WhT/zEVciyNgU+WWQZK/ahd1hJUhDao7dJ8aOoe092uG1uWRFXYD0l4Qyaq2NgjxfpgqPUhD+zfkvKRYHp/2SA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB10604
X-Mailman-Approved-At: Fri, 04 Dec 2026 07:59:46 +0000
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQm9yaXMsDQoNClRoYW5rcyBmb3IgeW91ciBlZmZvcnQgb24gcHVzaGluZyBmb3J3YXJkIGZv
ciB0aGlzIGtlcm5lbCBhcHByb2FjaCwNCkkgYWdyZWUgeW91ciBpZGVhIHRvIHNsb3cgZG93biBh
IGJpdCwgYWN0dWFsbHksIEkgd2FudCB0byB0cmFjayBwZXJmb3JtYW5jZSByZXN1bHQgb24gZWFj
aCBpdGVyYXRpb24gYXQgdGhlIHNhbWUgdGltZSwNCg0KSSBtYWRlIGEgc21hbGwgZml4IG9uIHBh
dGNoIHYyIGFuZCBmaW5pc2hlZCBwYXRjaCB2ZXJpZmljYXRpb24gd2l0aCBnbG1hcmsyIGp1c3Qg
bm93LCBpdCBpbXByb3ZlcyA2LjYlIHZzIDcuMTUlIChrZXJuZWwgcGF0Y2ggd2l0aCBjYW5fc2tp
cF9kZXApLA0KZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9wYW50aG9yL3BhbnRob3JfZHJ2
LmMgYi9kcml2ZXJzL2dwdS9kcm0vcGFudGhvci9wYW50aG9yX2Rydi5jDQppbmRleCAwNTg1NTE5
OThhYTAuLjNkM2NjNzkxODIyMSAxMDA2NDQNCi0tLSBhL2RyaXZlcnMvZ3B1L2RybS9wYW50aG9y
L3BhbnRob3JfZHJ2LmMNCisrKyBiL2RyaXZlcnMvZ3B1L2RybS9wYW50aG9yL3BhbnRob3JfZHJ2
LmMNCkBAIC02MzgsNyArNjM4LDExIEBAIHBhbnRob3Jfc3VibWl0X2N0eF9hZGRfc3luY19kZXBz
X3RvX2pvYihzdHJ1Y3QgcGFudGhvcl9zdWJtaXRfY3R4ICpjdHgsDQogICAgICAgICAgICAgICAg
ICogZWxpbWluYXRlIGZlbmNlcyB0aGF0IGFyZSBjb21pbmcgZnJvbSB0aGUgc2FtZSBxdWV1ZS4N
CiAgICAgICAgICAgICAgICAgKi8NCiAgICAgICAgICAgICAgICBkbWFfZmVuY2VfdW53cmFwX2Zv
cl9lYWNoKGlubmVyX2ZlbmNlLCAmaXRlciwgZmVuY2UpIHsNCi0gICAgICAgICAgICAgICAgICAg
ICAgIHJldCA9IGRybV9zY2hlZF9qb2JfYWRkX2RlcGVuZGVuY3koam9iLCBpbm5lcl9mZW5jZSk7
DQorICAgICAgICAgICAgICAgICAgICAgICAvKiBkcm1fc2NoZWRfam9iX2FkZF9kZXBlbmRlbmN5
KCkgY29uc3VtZXMgYSByZWZlcmVuY2UsDQorICAgICAgICAgICAgICAgICAgICAgICAgKiBidXQg
ZG1hX2ZlbmNlX3Vud3JhcF9mb3JfZWFjaCgpIHJldHVybnMgYm9ycm93ZWQNCisgICAgICAgICAg
ICAgICAgICAgICAgICAqIGZlbmNlIHBvaW50ZXJzLg0KKyAgICAgICAgICAgICAgICAgICAgICAg
ICovDQorICAgICAgICAgICAgICAgICAgICAgICByZXQgPSBkcm1fc2NoZWRfam9iX2FkZF9kZXBl
bmRlbmN5KGpvYiwgZG1hX2ZlbmNlX2dldChpbm5lcl9mZW5jZSkpOw0KICAgICAgICAgICAgICAg
ICAgICAgICAgaWYgKHJldCkgew0KICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBkbWFf
ZmVuY2VfcHV0KGl0ZXIuY2hhaW4pOw0KICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBy
ZXR1cm4gcmV0Ow0KDQpPZiBjb3Vyc2UsIHBhdGNoIHYyIGlzIHN0aWxsIGJldHRlciB0aGFuIHRo
ZSBvcmlnaW5hbCBzeW5jLXdhaXQgdmVyc2lvbig2LjI1JSkgaW4gbWVzYSBkcml2ZXIsIGh0dHBz
Oi8vZ2l0bGFiLmZyZWVkZXNrdG9wLm9yZy9tZXNhL21lc2EvLS9tZXJnZV9yZXF1ZXN0cy80NjE3
Mg0KU2luY2UgcGF0Y2ggdjQgaXMgYXZhaWxhYmxlIG5vdywgSSBtYXkgc2tpcCB2MyBhbmQgY29u
dGludWUgcGF0Y2ggdjQgdmVyaWZpY2F0aW9uIG9uIE5YUCBib2FyZCB3aXRoIE1hbGkgR1BVDQoN
CkJlc3QgUmVnYXJkcywNClhpYW56aG9uZw0KDQpOWFAgQ29uZmlkZW50aWFsDQotLS0tLU9yaWdp
bmFsIE1lc3NhZ2UtLS0tLQ0KRnJvbTogQm9yaXMgQnJlemlsbG9uIDxib3Jpcy5icmV6aWxsb25A
Y29sbGFib3JhLmNvbT4NClNlbnQ6IFdlZG5lc2RheSwgRGVjZW1iZXIgMiwgMjAyNiA4OjIxIFBN
DQpUbzogUGhpbGlwcCBTdGFubmVyIDxwaGFzdGFAbWFpbGJveC5vcmc+DQpDYzogcGhhc3RhQGtl
cm5lbC5vcmc7IFN0ZXZlbiBQcmljZSA8c3RldmVuLnByaWNlQGFybS5jb20+OyBMaXZpdSBEdWRh
dSA8bGl2aXUuZHVkYXVAYXJtLmNvbT47IEFrYXNoIEdvZWwgPGFrYXNoLmdvZWxAYXJtLmNvbT47
IEthcnVuaWthIENob28gPGthcnVuaWthLmNob29AYXJtLmNvbT47IEx1a2FzIFphcG9sc2thcyA8
bHVrYXMuemFwb2xza2FzQGFybS5jb20+OyBDaHJpcyBEaWFtYW5kIDxjaHJpcy5kaWFtYW5kQGFy
bS5jb20+OyBNYWFydGVuIExhbmtob3JzdCA8bWFhcnRlbi5sYW5raG9yc3RAbGludXguaW50ZWwu
Y29tPjsgTWF4aW1lIFJpcGFyZCA8bXJpcGFyZEBrZXJuZWwub3JnPjsgVGhvbWFzIFppbW1lcm1h
bm4gPHR6aW1tZXJtYW5uQHN1c2UuZGU+OyBEYXZpZCBBaXJsaWUgPGFpcmxpZWRAZ21haWwuY29t
PjsgU2ltb25hIFZldHRlciA8c2ltb25hQGZmd2xsLmNoPjsgU3VtaXQgU2Vtd2FsIDxzdW1pdC5z
ZW13YWxAbGluYXJvLm9yZz47IENocmlzdGlhbiBLw7ZuaWcgPGNocmlzdGlhbi5rb2VuaWdAYW1k
LmNvbT47IGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc7IGxpbnV4LWtlcm5lbEB2Z2Vy
Lmtlcm5lbC5vcmc7IGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZzsgbGluYXJvLW1tLXNpZ0Bs
aXN0cy5saW5hcm8ub3JnOyBYaWFuemhvbmcgTGkgPHhpYW56aG9uZy5saUBueHAuY29tPg0KU3Vi
amVjdDogUmU6IFtQQVRDSCB2NCAxLzNdIGRybS9zY2hlZDogRWxpbWluYXRlIE5PUCBkZXBlbmRl
bmNpZXMgYXQgaW5zZXJ0aW9uIHRpbWUNCg0KSGkgUGhpbGlwcCwNCg0KT24gV2VkLCAwMiBEZWMg
MjAyNiAxMjo0NDozOSArMDEwMA0KUGhpbGlwcCBTdGFubmVyIDxwaGFzdGFAbWFpbGJveC5vcmc+
IHdyb3RlOg0KDQo+IEkgZG9uJ3Qgd2FudCB0byBhcHBlYXIgb3Zlcmx5IG5pdHR5LCBidXQgY291
bGQgd2UgZm9sbG93IHRoZSAid2FpdCAyNA0KPiBob3VycyBiZWZvcmUgc3VibWl0dGluZyBuZXcg
cmV2aXNpb25zIiBydWxlPw0KDQpEdWx5IG5vdGVkLiBJIGd1ZXNzIEknbGwgZ28gYmFjayB0byBt
eSBvdGhlciBzdHVmZiBhbmQgZm9yZ2V0IGFib3V0IHRoaXMsIGFnYWluLiBYaWFuemhvbmcsIGlm
IHRoaXMgaXMgYmxvY2tlciBmb3IgeW91LCBjYW4geW91IG9yIHNvbWVvbmUgaW4geW91ciB0ZWFt
IHB1c2ggdGhpcyBmb3J3YXJkPw0KDQpUaGFua3MsDQoNCkJvcmlzDQo=
