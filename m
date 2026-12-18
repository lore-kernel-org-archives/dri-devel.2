Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55CBC606A336
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=CDzqChnh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ADCBB10EFC9;
	Fri, 18 Dec 2026 11:39:55 +0000 (UTC)
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazon11013033.outbound.protection.outlook.com [52.101.72.33])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BBD9110EFC9
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:39:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JOdSsxB3CBQ+SalwTlB/DHV9GLJyl2tofI7kcnL+VfqmHxGlcW6XgXcnN4aeunqPmh9TyJs7AZ9RDiXPrehc8QXLzMsZGzXatel8LfoHxf5TaLOIvY7biSUQSl3v4Zk4x+ff4IjYkgEPVegIii5FbGOgDSpkyPm3cM1LGFX3Z8kgKswUaMO60pf+2/ltTMFvs/a+9asWkZQF9371B7XlMTjKbpF4wlfcCgeSnw9y55/Ifya1IoB3vNr3tCsJzaRew52yjQGWnlOgPUAyzmvYS8PYYNG9Txes0O1hfZWGGoME5dSdh68ktF1Wo/a6wZE6bRydOtcvkcWje22TSOhwhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z7sjPUdXVOxxMcqdYs9XwuirwoAQS4p8CUWJjHcB+zE=;
 b=fGuVYEFzWwXsz+6YpHbs9Jw2N4qX/baUeD4Hdg7sBUYVxO/Nn8Ch5RYKA58XitEDr5GjoTLYEMV0jREm8NFzIvgB3j5SFHabwsush7ifAfFZXatG8OtfzGjqa6NIrdxoqcPByEe0xa7Pl3J3M/o0t1+4syPpXFM82rbzlaljQxm8AbDlMPLclohlp3lGaSkGVUqq+/SwHphQTfVuGOeR8O3ghE7SO+PNUGoXlKAiCVsmOAUys8UcqUn2PincRqqBPx2z/u21wzEYySH9FvO3HOlzIs3OKD2jXhmImbFF0qmAx3DBoEZ2MbuT/TGRL09EDD3S+UPRu2mUU4J9yA0ZMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z7sjPUdXVOxxMcqdYs9XwuirwoAQS4p8CUWJjHcB+zE=;
 b=CDzqChnhXa9YQdYUeiOQYX8vdvutcPUoiYH2qxSRyUykd+W3iMB6WnEEYJQKFnI79xUkJA5092T/s8uj9EWBTXI9JbfnUqa7acaL0SlrwwnaHmC6GyRN5s2FzEd+ghiyzgI4XLGMIZSNXcDCDV4B0Xio2lNp1KznlQpf3W577JNUqWmRLxasEBNBUnEnOjUuToFuvv0f82Jv0zU7/9u1rhx/LOFdivpH1Kx1icOIj2N9VK0tWpPxOo2/cZrkC74ypcnQUe7bOg2rRVDD3u0+btvh3adsXqkWjt6yafk5E++zMzNlABbDGRtrtvLjeTdpsZanzai+V/m3QEXAEVEprQ==
Received: from AS8PR10MB6699.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:563::8)
 by PAWPR10MB7848.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P;
 Fri, 18 Dec 2026 11:39:44 +0000
Received: from AS8PR10MB6699.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::948b:82d5:17f5:3cca]) by AS8PR10MB6699.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::948b:82d5:17f5:3cca%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 11:39:44 +0000
From: "Zini, Alessandro" <alessandro.zini@siemens.com>
To: "krzk@kernel.org" <krzk@kernel.org>
CC: "miquel.raynal@bootlin.com" <miquel.raynal@bootlin.com>,
 "jesszhan0024@gmail.com" <jesszhan0024@gmail.com>, "robh@kernel.org"
 <robh@kernel.org>, "tzimmermann@suse.de" <tzimmermann@suse.de>,
 "simona@ffwll.ch" <simona@ffwll.ch>, "mripard@kernel.org"
 <mripard@kernel.org>, "thierry.reding@gmail.com" <thierry.reding@gmail.com>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "maarten.lankhorst@linux.intel.com" <maarten.lankhorst@linux.intel.com>,
 "conor+dt@kernel.org" <conor+dt@kernel.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "maud_spierings@hotmail.com" <maud_spierings@hotmail.com>,
 "krzk+dt@kernel.org" <krzk+dt@kernel.org>, "devicetree@vger.kernel.org"
 <devicetree@vger.kernel.org>, "airlied@gmail.com" <airlied@gmail.com>,
 "victor.liu@nxp.com" <victor.liu@nxp.com>, "neil.armstrong@linaro.org"
 <neil.armstrong@linaro.org>, "sam@ravnborg.org" <sam@ravnborg.org>
Subject: Re: [PATCH 2/2] drm/panel: simple: Add optional reset GPIO
Thread-Topic: [PATCH 2/2] drm/panel: simple: Add optional reset GPIO
Thread-Index: AQHdjKpozh6QbAKjT0mTUInOkitVC7dfZbWAgANJ5oA=
Date: Fri, 18 Dec 2026 11:39:44 +0000
Message-ID: <dfd1dcf0c3bb787fa81cabbb8d361dc634bceb36.camel@siemens.com>
References: <20261215153840.352578-1-alessandro.zini@siemens.com>
 <20261215153840.352578-3-alessandro.zini@siemens.com>
 <179741318543.18224.6642096144346637009.b4-reply@b4>
In-Reply-To: <179741318543.18224.6642096144346637009.b4-reply@b4>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-traffictypediagnostic: AS8PR10MB6699:EE_|PAWPR10MB7848:EE_
x-ms-publictraffictype: Email
client-request-id: 6b35d0e3-7244-4571-a575-d9226965858f
request-id: 2527d767-9f79-42f2-3893-08df5cfb9c87
x-ms-office365-filtering-correlation-id: 2527d767-9f79-42f2-3893-08df5cfb9c87
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|7416014|376014|10070799003|1800799024|366016|55112099003|22082099003|38070700021|18002099003|261102123227099003|10067099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|261021121427099003|261022105027099003|4143699003|5023799004|56012099006|11063799006|6133799003;
x-microsoft-antispam-message-info: S7waOjLX5TnDAB4Bk9RkF3GkLPemUJCylpqtDYPmc1OSW3LYPMhysN/CO+OfGq63BKujjIMBDXvrQ2OZHGLrNlOUukLo6I7m1Cmxy3rv18F8ob14lv6XtmLkPPPgSr0bE8bA77YRVZffcIxZCSRe0n97HgS5/qiUF4LAheaKUVHqx4L+h3ccFiRsJElecnLEOy0cmJTeSZBr3ND9MljGEpzWqmavp/bW2q9VG6WtrQVLX4P/fWBx/JcuXMNA0/NeXqXeig8BJxhksD1rdCYn/KvMIbtHOSvBiLrW+6fr+ON8I/gRnTQUzTzh4/el8GnT/py52p+7YfMTIL5nYP8zNKAfZjy+bNXzjhv9rcVUBYGNem/ZycukSx/q2n5TLOIJ4Du/d67KukM9EiQgQBom4voOfaFhVo6hHbXCK86Bfr4vbsIdD66QpR31XjHOllEMV26HIJvmwS68aWDYZsMs03tv81Z+TqdV8VoPecdW+r26k2mUKvLL2j9itnFO/3stkdBwGMwizO98pjESO9QLJNfCI/L3b9VGGt/srlY128R1Q+1U2ZIkyKQVvPWJ31E/FlSSDCPbKnSvlikmSMV9QGwOMPWkYyUZunpX54VoNWUzjAmk3pQG0OIOTxeIRCNGdKTZrBtn1o4Ai63ln7HBsYqJnU6/VMNJkIDlsioDD5U+tL5TYVNU3P2HAILvSkJpyAB+YczqivNJZOOJdg5m9Yyrtwd35R4yFGvdmVDb7R4=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(7416014)(376014)(10070799003)(1800799024)(366016)(55112099003)(22082099003)(38070700021)(18002099003)(261102123227099003)(10067099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(261021121427099003)(261022105027099003)(4143699003)(5023799004)(56012099006)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?TEx2UDBkdEJyWDVJeVNLZEF0b0l0anBXZnFqZnNnc09JaGJINFB5eXJ5RHVO?=
 =?utf-8?B?cGczaHVQeTNJR1BoVkVWaUNqeGs2Mk16TzV5Tm9nL01YcXQrSm1WendMR3Y1?=
 =?utf-8?B?ak45c21tVUxhWXBHUUcyMG9KQ3Nvd2J3Zy9Sb0lURjlXSEVHeFN1U0dtcmNy?=
 =?utf-8?B?d092VlN1R0UvMGtla09KWUpMQ2oxVDg3NGpCdFQ0ZWo1b21Pb3E0K0dEbDZV?=
 =?utf-8?B?SE04R2QwL0p3MXNobjVTTlRwd1dxbE02RGtsaWVSRC9idnJQbFNXMi9NVm03?=
 =?utf-8?B?RmhpSGcwaU8zMCtBQVRSOVRMaEkvZVRkaW9zUHJaUTYyWHUxWTVaYkxrdVV1?=
 =?utf-8?B?cGsybTZUMjd2RlordkJhTVBiazltWEFXdyszOXVvZ3QrSFRDbXlXZzlXL0w5?=
 =?utf-8?B?ZkZRZjc3d2hsUHdQZWpPTlNodWZzbnpVWFBqRFNUK3dSeFhITVk3dDFnS2Vv?=
 =?utf-8?B?bFVXalMzMmtKeE5xYTVtbGdUQmVTWEM4UnlqeTdQZm5wbU5jdnRDUEd3OGZI?=
 =?utf-8?B?akNLcjdITDVURFkvZDM2MksxREUzVjErRDVnOW14WVQxeEllZmpvWHFMVith?=
 =?utf-8?B?cFQzK0UvazRlODhFbVVod21ZNEczYmoyUnF4L1dCc2FDUVBOMDZOOUJwc3dL?=
 =?utf-8?B?L21YTGIrOVkvK2N1WjZHRUFqWFVaY1dIbHhGeHMvRVF6UGE4b0x2ZHpHck5G?=
 =?utf-8?B?d0pNTTBwMTZPbHFXOG5JRVFuSWJ3bU9yamoxNytyMGpEUk1mVHFCeUR5c29z?=
 =?utf-8?B?cmNQTEZyMXpNZU9ZUTdxczc4V2lQK0ZJUUV1V0lTMlRKMVhwS28vb0JzMjlr?=
 =?utf-8?B?NVlOY2lGb1VzcUNEMGVQRDViZEhreDFhKzhkZU9hdmdBZm5XbzYzSW5nYW1Z?=
 =?utf-8?B?Z3luWitDcEJhVGxnU3pReDY5UnFnMzFFUUVvbGNXOWZLL2tnTHpWQU4yOEZk?=
 =?utf-8?B?N0pSQVZraldvc2pMSHlVcUE5Z0xDYmZUcW9RVGtEcEJZbW5sbFU0NHVaM253?=
 =?utf-8?B?M1BRdjkvRW0rWGd2M1ZXZWRTaHhzYVJ5NnNVOXNOemFsUTJWMWRGZmtDemc0?=
 =?utf-8?B?NkkrbmRCaWlVWlhFOG9IVU05SkpMTDVTT1MrSFV3UGdjc2JtYUVtd2lBaFYw?=
 =?utf-8?B?OGhCNkRjMVR1SGNVMDBMUlZwZTVSQzdPcURTL2hrY2dML0pQVjA0OGpVN0hn?=
 =?utf-8?B?bHhUNmMrWlZWVlZETUU2SWJDb01jOUxJaE0vY1dQaGRZQ2VOaXhVMHBvVU1w?=
 =?utf-8?B?UjRqTkhxTGVDazNtOG5DOXhQRDhzQXRoYnJpV2orQnU4MG9RL21Kbmx2Q1lQ?=
 =?utf-8?B?QkZ2cWU3WE45dDFGV2hkK0p2czUra2s0OXRRLy90SmRxRC94NXA4NG5jNGdX?=
 =?utf-8?B?dkJIaEVjWkRKbzNRTVcyK0lLQk1Gd3I4eEs3MDBJYUNQa01CMFdGOHkvSGtm?=
 =?utf-8?B?Z2hmb2V1Mk1qMFc1bDR2RitXcW5keFluM3hxa0Q3SmZ1Vy9XdmFCNVJIS3Er?=
 =?utf-8?B?emozc2dQMlIxQTVpTEI4RUZFVWxxcjdlb3FKWXFuSkFDd2xwY3g1eTA1aGkr?=
 =?utf-8?B?V1daVE0rMC8vUXMvYmlHbU5wNG5kV1RuamlhVEJpdCtrVjM3aW5ISmtPSkZu?=
 =?utf-8?B?RXdIbzlWbXlOWFZZT0M4MGFKRHVxTjNyR2U3UUpyKytPaWhZcTF2OWx5WE1h?=
 =?utf-8?B?RGRzS0l4dGE1VEl3ZThIU0tTK09KNVhKQ1hFRnVXa001allrb2ZBajdZYTVw?=
 =?utf-8?B?dnZwaDVUUm14VEJ3MmpPd2lSTnp0OGpNSm5DekhXbDdpaks5eGhvRmJsVHV4?=
 =?utf-8?B?a01Ybmp3R0poSE93M1hjb1FvclJWYzdpdXpabkI4VWhBYm5paVVNeWI0V1Vm?=
 =?utf-8?B?dDZHTEhmaEJpLzJmSVlaMXFpWFVTTzFjQlFLeDF2MDg5QzhISzJmY3JWbkNI?=
 =?utf-8?B?R3dOSHlrNEQrSXVaN2tmMFRZUnNJM1pZRXcvcXA1NDU3bXNlamhka1c2Tzg3?=
 =?utf-8?B?ODlVWmNGbHpQWnpNRlJQcy84SjRGNVJqZjlNZXA1Z0xaOWloZkZmOVNmMmRX?=
 =?utf-8?B?aDJqZXJlU243ZlJwSGl3SHpoRmNDR0Y2dmd0M2xOTXZ3Nzk4K2JVNHJ4anJo?=
 =?utf-8?B?V0dYMVlOK2tReHgvNlNPM0pTVTVacENweHU0YXJPYXZTbElGb1h0Z01pMGlO?=
 =?utf-8?B?aUtCUlFjRUR4ZlQyOTIyR0dDZWVSb2NkWGNqa0Z6dmdNb2RodzFQQkM4ejdT?=
 =?utf-8?B?UHVLQ3pNZnZuL0FVdVJNMnZkNjZ3cjFZbm9Za0RzUndORVZHdC9GTlNUMDJj?=
 =?utf-8?B?VEhQR1pZa01xZExVLzg3R2F3UG5vOU9DdEdpdnJFdnlHQ2lSZWZURExxeEtu?=
 =?utf-8?Q?DXla3Y1xjMusNuK5LWa5UhcZrycpLvw9fM7ODcEKYsUyF?=
x-ms-exchange-antispam-messagedata-1: clN0pOWeI1Ut3yjLLlGNCM8+5Vo8mlAD+ls=
Content-Type: text/plain; charset="utf-8"
Content-ID: <5BB9D29D9959294F8527B0A567CF1DBC@EURPRD10.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS8PR10MB6699.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 2527d767-9f79-42f2-3893-08df5cfb9c87
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 11:39:44.2340 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: pLFvkftLIldBv8yqfSESFyMbuM68TPwDffOAlsGFAFsa/6i9teMfmAv2TZJh3AOxQ/WXaCghMbjrBMworKMV8eDsgjIYXhZn3Tos/moU6yU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR10MB7848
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgS3J6eXN6dG9mLA0KDQpPbiBXZWQsIDIwMjYtMTItMTYgYXQgMTA6MjYgKzAxMDAsIEtyenlz
enRvZiBLb3psb3dza2kgd3JvdGU6DQo+IE9uIDIwMjYtMTItMTUgMTY6MzggKzAxMDAsIEFsZXNz
YW5kcm8gWmluaSB3cm90ZToNCj4gPiBhc3NlcnRlZCBmb3IgMTAgbXMgYWZ0ZXIgdGhlIHN1cHBs
eSBhbmQgdGhlIGVuYWJsZSBHUElPIGFyZSBvbg0KPiANCj4gd2h5IDEwIG1zPw0KDQpJIHRob3Vn
aHQgYWJvdXQgc2VuZGluZyBhbiBSRkMgYmVmb3JlaGFuZCBiZWNhdXNlIG9mIHRoaXMuIERhdGFz
aGVldHMNCmFyZSBzdXJwcmlzaW5nbHkgcXVpZXQgYWJvdXQgaXQsIGF0IGxlYXN0IHRoZSBvbmVz
IHdlIGhhdmUsIG1lYW5pbmcNCnRoZXJlIGlzIG5vIHNvdXJjZSBiZWhpbmQgdGhlIDEwIG1zLiBF
LmcuIHRoZSB0d28gcGFuZWxzIEkgc2VudCBzdXBwb3J0DQpmb3IgZWFybGllciBkb2N1bWVudCB0
aGUgcmVzZXQgcGluIGJ1dCBubyB0aW1pbmcuDQoNCldlIGhhdmUgYmVlbiB1c2luZyAxMCBtcyBk
b3duc3RyZWFtIGZvciB5ZWFycywgd2hpY2ggb2YgY291cnNlIGlzIG5vDQpzb3VyY2Ugb2YgdHJ1
dGguDQpMb29raW5nIGF0IGhvdyBvdGhlciBkcml2ZXJzIGRvIGl0LCB0aGUgdGltaW5ncyBzZWVt
IHRvIGJlIGluIHRoZSByYW5nZQ0KMS0yMCBtcy4gVGhvdWdoLCBJIHJlY2tvbiB0aGF0IHRoaXMg
YmVpbmcgYSBkZWZhdWx0IHZhbHVlIGFmZmVjdHMgZXZlcnkNCnBhbmVsLXNpbXBsZSBwYW5lbCB3
aXRoIGEgcmVzZXQgR1BJTy4NCg0KPiBZb3UgZXhwbGFpbiBjb2RlLCBub3QgcmVhc29ucy4gSWYg
eW91IHVzZSBMTE0gdG8gcHJvZGNlIGl0LCB0aGVuIGRvbid0LA0KPiBEZXNjcmliaW5nIGNvZGUg
aXMgb2Z0ZW4gcmVzdWx0IG9mIExMTSBzbG9wIHRvb2xzLg0KDQpNaXhlZCwgSSdsbCBhdm9pZCBp
dCBlbnRpcmVseS4gVGhlIGxhY2sgb2Ygc29saWQgcmVhc29ucyB3YXMgZHVlIHRvIHRoZQ0KdW5j
ZXJ0YWludHkgYWJvdmUuDQoNCj4gPiArLyogUmVzZXQgaG9sZCB0aW1lIGFmdGVyIHBvd2VyLXVw
LCB3aGlsZSBubyBwYW5lbCBkZXNjcmliZXMgaXRzIG93biAqLw0KPiA+ICsjZGVmaW5lIFBBTkVM
X1NJTVBMRV9SRVNFVF9NUwkxMA0KPiANCj4gVGhhdCdzIGF3ZnVsbHkgbG9uZy4gQXJlIHlvdSBz
dXJlIGl0IGZpdHMgbW9zdCBvZiB0aGUgZGV2aWNlcz8gSSB3b3VsZA0KPiBleHBlY3Qgc29tZXRo
aW5nIGFyb3VuZCAxIG1zIGJ5IGRlZmF1bHQuDQoNCkkgY2FuIHRlc3QgaG93IDEgbXMgYmVoYXZl
cyBvbiB0aGUgcGFuZWxzIHdlIHVzZSwgaWYgeW91IHRoaW5rIDEwIG1zIGlzDQp0b28gbG9uZy4g
VGhpcyBpcyBhZ2FpbiBubyBzb3VyY2Ugb2YgdHJ1dGgsIGJ1dCBiZXR0ZXIgdGhhbiBub3RoaW5n
Lg0KDQpJJ20gYWxzbyBhZGRpbmcgTWF1ZCB3aXRoIHRoZSBjdXJyZW50IGFkZHJlc3MsIGFzIHRo
ZSBnb2NvbnRyb2xsLmNvbQ0Kb25lIGJvdW5jZWQgYmFjay4NCg0KVGhhbmtzDQoNCkFsZXNzYW5k
cm8NCg==
