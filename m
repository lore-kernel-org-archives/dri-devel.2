Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20318606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Sj6NBdWj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B26210FC5B;
	Tue,  8 Dec 2026 15:44:52 +0000 (UTC)
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazon11010030.outbound.protection.outlook.com [52.101.69.30])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 09F4B10E1E9
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 06:54:09 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jCqC/Iq+Oj/xakTjgJNLWV/gtzhTDmKFbakWQPsNDQdutNFJaD/70Vbsw1FFzkLFEaG7LKj3O7GZTxMzoIgZ6sLLpWwFVzD1zl7KOm+pj97aDMFKYL9tFg978ludfnYi7ug5hOl4gl9gwtX3wOocZB1YtUVla55MV3/h3xUUE92utt1oWqodieulpApWYz73DsmJXtoAJRCWfWJgYfHnxdPAR7UOms93VdydP43aGaOjTi/qrNSXM8yQ4GeS7JYC7OYZyNGS+OzKeYcVzVYqTwBTL3P2v7lV/KrXKDXSgyD5aZtY2ESJdg9OrNQzrm07hkjSaw5yi1q19xPpRVgPcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Si83y5os7sGgPNu03ksbUuhxBSCWMrFD3XHlqlajL7Q=;
 b=v1eA3kj3/+fbPb7/q+9tppu22R1IlrzacOaYWUvs6S0vydPPKgMGS11Zv96mloOkb1OTkuhKNn9DsvF6KlZ6eoEmpmoAq1NO1+s6pEPm1zBv+Yp7HS4mgEks4naFG7PCtBjjTgTB49eg5wqSqoFxO7hDBxUb3MzXYJVNGM7vtHIvHTCN88UohDuyJUy5eeVTZv41lZ4z+dbTFLff9qtu/7AkPJ7H2NndCrnsGyskk8YJa9xKijS83+nVS84RwNtOiNmo77BZV4WHGV0f6kDNEIo9RyGirGLox5j/jpw5aqxXdpVYDzF9gLV8URmwlz3ZpwQ3Mezr61+DunIzjGnPQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Si83y5os7sGgPNu03ksbUuhxBSCWMrFD3XHlqlajL7Q=;
 b=Sj6NBdWjfeN6ewul9mOy/NwlzQXjTjhwezKFA55hT5Kc0xndX+/xB3WnO1IKVwqPRHhVPWrJTrpbhU2YyGJy5eEvITSLfqLVMev1OAUhfDpGPKSlJPXzt7uRL9mmO3RizXVDTf8f+O7sYHspe+zq5yXloc33VUK8WpTQiTLpuAB3NbhzU1dIgUDCIiKQ7pZ5uzHSa/3Guhj9LYTUsciy1ZnXDnuWd55wyG0LC+Rdj4eha9sHnCT3oLuSs16RjYFMtl/rd6RIe/nT/4owBfdrAjRZfqfACMjpZNpEuUIT4L9E0IdawuZejDSoz6JgGx5h21IFfKRUvheziWxxIifsyQ==
Received: from PA1PR04MB12199.eurprd04.prod.outlook.com
 (2603:10a6:102:560::10) by VI6PPF8D640FF00.eurprd04.prod.outlook.com with
 HTTP via P2P; Tue, 8 Dec 2026 06:54:03 +0000
Received: from PA1PR04MB12199.eurprd04.prod.outlook.com
 ([fe80::9ced:186:b5d5:d062]) by PA1PR04MB12199.eurprd04.prod.outlook.com
 ([fe80::9ced:186:b5d5:d062%7]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 06:54:03 +0000
From: Xianzhong Li <xianzhong.li@nxp.com>
To: Boris Brezillon <boris.brezillon@collabora.com>, Steven Price
 <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>, Akash Goel
 <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>, Lukas Zapolskas
 <lukas.zapolskas@arm.com>, Chris Diamand <chris.diamand@arm.com>
CC: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Sumit Semwal
 <sumit.semwal@linaro.org>, =?utf-8?B?Q2hyaXN0aWFuIEvDtm5pZw==?=
 <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "linux-media@vger.kernel.org" <linux-media@vger.kernel.org>,
 "linaro-mm-sig@lists.linaro.org" <linaro-mm-sig@lists.linaro.org>
Subject: RE: [PATCH v4 0/3] drm/panthor: Improve job pipelining
Thread-Topic: [PATCH v4 0/3] drm/panthor: Improve job pipelining
Thread-Index: AQHdglEUeAziGEGhhk2zEAGSOQgjtrdSu2Jg
Date: Tue, 8 Dec 2026 06:54:03 +0000
Message-ID: <PA1PR04MB121994329089675A2EE50A46692562@PA1PR04MB12199.eurprd04.prod.outlook.com>
References: <20261202-panhtor-dep-skip-v4-0-f84482d7a49c@collabora.com>
In-Reply-To: <20261202-panhtor-dep-skip-v4-0-f84482d7a49c@collabora.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Enabled=True;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SiteId=686ea1d3-bc2b-4c6f-a92c-d99c5c301635;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SetDate=2026-12-08T06:47:35.0000000Z;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Name=NXP
 Confidential; MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_ContentBits=3;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: PA1PR04MB12199:EE_|VI6PPF8D640FF00:EE_
x-ms-publictraffictype: Email
client-request-id: b0b73b85-a395-4788-858a-6c8deeb28595
request-id: bba28c35-bf5e-4bed-b5a3-08df54f80bc5
x-ms-office365-filtering-correlation-id: bba28c35-bf5e-4bed-b5a3-08df54f80bc5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|23010399003|1800799024|366016|7416014|19092799006|261021121427099003|38070700021|22082099003|261028144727099003|10067099003|56012099006|261021133027099003|261021123027099003|261009221227099003|261026130827099003|261021130227099003|261009223027099003|261026121527099003|261026135527099003|261026140227099003|261021135927099003|261022075727099003|261022105027099003|261022113327099003|261022115727099003|261102123227099003|18002099003|11063799006|4133799003;
x-microsoft-antispam-message-info: z9R3LNp4fKUZkEYKvLz0sll1YyOz+jE89QHZejc3g+BBah9aNQFUQHUWxuFNIULQ/06HsmLvfnReX50hJw00FxHJPyEXcnJmxc+U6krS6d7EIuqawiZvZVeXAWqFzG4Ns6Z407yln2HcZ5jV3b7aHxFyzS+MUZs4sbz/TtVP7KsJnk2NFtQeXkvM2Z/Xb3u2ctabwyZSIXD1z77xEp6jvfrk/XOL9trIP4coVEjjUb0g4DsTGeHTLFirwFh6N2aYb95QQDg4Y/R1F18hZ4qASFaJUAzxk2Ca8nf74PEOseP576tjzZF7LJ/tvrD2Vox3cO8RsvcClW+0M6RRB9lm5O9llZPxEs9VKOl6PCI2QajEvhmEJRauOr0n2flE0XwUTa7tvJJoHOw18OLnZFIOxoIC9hM18w2nhTFWLwyp2vXEmi3sIfBCQLuFoLD6wDLUuXQ0rcNaf3sy6YUYWwYGb5Yo0EM25HeL66xSbYuhU68NMvAzuQWkrqZc8VfAhVdfI+8mqu2Kh7EW7kkBba8CbBQlBGhGfDwj1bLw2uE6M17IG/D2z8aoMqYcxdpzhJ+bLbQWDuGBBNJgUVBjc164znRZgBTKJvWzx+VWUmcujxs0wiiJMil1UePrPDAxbJ5d2w9FHgsFzL+/edVmAPMxSqirYrH/Ta/lVR1jNvzfDaU=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(7416014)(19092799006)(261021121427099003)(38070700021)(22082099003)(261028144727099003)(10067099003)(56012099006)(261021133027099003)(261021123027099003)(261009221227099003)(261026130827099003)(261021130227099003)(261009223027099003)(261026121527099003)(261026135527099003)(261026140227099003)(261021135927099003)(261022075727099003)(261022105027099003)(261022113327099003)(261022115727099003)(261102123227099003)(18002099003)(11063799006)(4133799003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?WXl0Z2tYb1ZIdmNSRFJsWEtrbTJoYXRBbzlyUFJwTXo0YUs0T3pHTWczb2JW?=
 =?utf-8?B?THk3VkdVVHpuZzZzWHBWZlV0czJjNFpReUVkQXdNY2IvbnYxVmlCZXduQkZ0?=
 =?utf-8?B?cSs1UUtJbmJRdm55YVFqYXg2WHhCdVB5K2laZ2lmTFZQaGtieGNDdm02NmRE?=
 =?utf-8?B?N2ROL0ZJaGRLekJWeHBiNGU3bWJJVVRNZTk1QkJMVjgwUHlmMzJYNXYra1Ur?=
 =?utf-8?B?cWVFRlcvd1NRTFNPa1VxWkg2eWVFUmI0bnc4OEFiU1llbXhkQ3ZRM3RoYzF4?=
 =?utf-8?B?SEZwdDY5akhGaVVPRUlHN3QvcTZIL3EyTzJlRXZJckVwMjlsMkFKYS9IYVdY?=
 =?utf-8?B?bk9GLzNGNnNLTjJFdGdIYjdBaXc2WTZadCt4Q1ZwOWNBUmNlMjlZTkNtMVpO?=
 =?utf-8?B?OVRobTBJejZVQUVOWWsvem1aTjZENXBNcFZkRzNDVVFaTCs1SDBvZlFtODlp?=
 =?utf-8?B?MmJ6dERDVk51a2NsTHI0Q0JFRUM1cGVYZFk3aGxwMDZ2eW9zK0FXTE5QQk02?=
 =?utf-8?B?Mk1MQzlKaW1VTFVGT1BqNjRjTWRNSzZCQ2swTTZRaVBKYzBuRGhmK0R2VmZw?=
 =?utf-8?B?aEdVNWRXcU16eURTZ3pPcVBseTkwYzk2eFZOVDBrVS9YNVhscHNESjg3b1ZR?=
 =?utf-8?B?T3RPYi93L0VOZmNjZzJnWVd5Q1J0LzdEeXRrY1pvOWlManJHc3FBNWRLZzEr?=
 =?utf-8?B?M0prODkrNS95Q2M0YzJXVmNta2dpaWhWcExLQnhnREZvZVVPVnhoQ2pJdnVU?=
 =?utf-8?B?ZGtsU1VJVVV1LyswVHFNL3pGRllQcEZRZzlSMWpTVm8veW50bjRMVEF3dXZX?=
 =?utf-8?B?N2V2ZEpYR1lYYjRBTjdpbFpxOEFoeDFCS0lSQ3J2RVhKRnQyYWxPc2VCY2N2?=
 =?utf-8?B?QXZnVngzOExNamJMT1lzbGYrYlVRUnM4YzZuN3dlRXA3L3R3UWVjSkNJc3VS?=
 =?utf-8?B?SnA4cHpnbXhteW5zdWYyc1BBMzB3RkxFOENBMTJ0K1dFNmd5c1pzK2paTk9H?=
 =?utf-8?B?TzRKNGJBWldQb3VqVm01MG5XQkZYcXhMa1JMRmdZalg1V0cvMjNOUG5NVnhr?=
 =?utf-8?B?bG9rVDlCZUJqYXVVSXoweWdYUkdqVGQ0cUtjeWFoaW9BZXdPdzdDQ3UyUUpL?=
 =?utf-8?B?ZG9qQ2w3Yk1CbkMvVWRzK3NpNUNZNTAzNkxSVERNUHpLTFpSU29rRG51QmJ2?=
 =?utf-8?B?VERRckJJRDFDVFBkNWV2Z0xQa29VdFlyQUZuOStNUnp2U3V5MXZFY2t3SzVL?=
 =?utf-8?B?RTlMdUd5Y2tFVC9wMW9SUW4yUkhCL01OOEtUTnBJbDA1MjNrZVZWdlAzTGVk?=
 =?utf-8?B?TVdiUE5BZHZiRndiTG1kam14MUNuQ3FyTXdZcFRZQXF0M2M0TklOcFl5a0pv?=
 =?utf-8?B?S2lFd1crOSt0dGNZNXBkZmRSSGJRRGFFcjBpUWlWNEJlM3FyTDFZZTlIQ0hC?=
 =?utf-8?B?TVlrMXZrdWhTZndGUmYwZ1dvanZwUEROWlNvd0ZTUGJ2VkFFaFFXRjJGSGdJ?=
 =?utf-8?B?aFplZmZNV1NUMGhuQ2MzOUZuK1JnT25uMXE5emU1bkhtcThRWUNBNGFQR2ta?=
 =?utf-8?B?YXl5S3R4aFRRWmU5cisxSlFXWDFqQ015SFc0NFJHNDQ5bDZENktaQnpYOE91?=
 =?utf-8?B?K1Zxb3BiOFA5OHlkdC9TQllCRUI0V3JiSHpCS3JnN3NqYklvenZhRjJEUmNF?=
 =?utf-8?B?a01Ldm1yYmozL3Flek5rYndGYmkvenZOaWVZZzBmK0oyWG1Ra09YbjRFZWo4?=
 =?utf-8?B?SzlaaUdTK3gwcHVFdzhmTHE5OFBpeGdRYUgza3owUG04WGdrMHI2ZEk5Z0Vt?=
 =?utf-8?B?aUp3aWE2NUtCWGx1RG9Vd1BOTFVZQlN4VkJxRlJabEk4dFFCL3lvamNsdjZn?=
 =?utf-8?B?MElzRnVTTmc0SktxYmF0bHB2anR5Z3B1SzAvNmw0TzdCSzk5SzJsbW5neGRT?=
 =?utf-8?B?bVV2UndtYXZCYjNCWjE5SXRYTm9jWDVqZ1JOV1BpRUxHemQ5WkJmeUo0VnFa?=
 =?utf-8?B?b2w2ZElUOXFNRnQzbk9pZEk4d3BxaVU0bGxWaGYzUG9NaENVbHc3UlBkZUdK?=
 =?utf-8?B?ODZJNUtNUHBoaHF0eXJYUVhBMENubCtYbFRQK25qbFVyZkdTNzMvMTUvZlNI?=
 =?utf-8?B?Yi9QVEg1aHdzdFp4Q054VW5kUEZCZFovaUlnVEduSUNKb2NGT2JiM3ViZU9Q?=
 =?utf-8?B?WHR3aVVNdDN5UGVXSlpMamQxQ2VoYnl4RkpPenJpK1UxdndLaE5XdmFQejF6?=
 =?utf-8?B?Skg2YUEzUmU5QkdTaXJzWkN3bFhhRUZoMTh1dU0vQ3BHMzFxTjNIcUwzNzds?=
 =?utf-8?Q?w8PmsCh27dLMV87ugY?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PA1PR04MB12199.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bba28c35-bf5e-4bed-b5a3-08df54f80bc5
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 06:54:03.5577 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: KA6TdoKlG+wsoIxDirdXdRF35uKCBEZwaWd4zTpUIoYc7iK1f2uMCKAKU84dWj7vOldDj9VPqFsSHaupPUREbQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI6PPF8D640FF00
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQm9yaXMsDQoNCkkgZmluaXNoZWQgR1BVIHRlc3RzIG9uIE5YUCBpLk1YOTUgYm9hcmQsIGlu
Y2x1ZGUgZnVsbCBDVFMgdGVzdHMgZm9yIE9wZW5HTC1FUzMxLCBWdWxrYW4gMS40LjUgYW5kIE9w
ZW5DTCAzLjEsIG5vIHJlZ3Jlc3Npb24gZm91bmQuDQoNClRlc3RlZC1ieTogWGlhbnpob25nIExp
IDx4aWFuemhvbmcubGlAbnhwLmNvbT4NCg0KQmVzdCBSZWdhcmRzLA0KWGlhbnpob25nDQoNCk5Y
UCBDb25maWRlbnRpYWwNCi0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQpGcm9tOiBCb3JpcyBC
cmV6aWxsb24gPGJvcmlzLmJyZXppbGxvbkBjb2xsYWJvcmEuY29tPg0KU2VudDogV2VkbmVzZGF5
LCBEZWNlbWJlciAyLCAyMDI2IDc6MzQgUE0NClRvOiBTdGV2ZW4gUHJpY2UgPHN0ZXZlbi5wcmlj
ZUBhcm0uY29tPjsgTGl2aXUgRHVkYXUgPGxpdml1LmR1ZGF1QGFybS5jb20+OyBBa2FzaCBHb2Vs
IDxha2FzaC5nb2VsQGFybS5jb20+OyBLYXJ1bmlrYSBDaG9vIDxrYXJ1bmlrYS5jaG9vQGFybS5j
b20+OyBMdWthcyBaYXBvbHNrYXMgPGx1a2FzLnphcG9sc2thc0Bhcm0uY29tPjsgQ2hyaXMgRGlh
bWFuZCA8Y2hyaXMuZGlhbWFuZEBhcm0uY29tPg0KQ2M6IE1hYXJ0ZW4gTGFua2hvcnN0IDxtYWFy
dGVuLmxhbmtob3JzdEBsaW51eC5pbnRlbC5jb20+OyBNYXhpbWUgUmlwYXJkIDxtcmlwYXJkQGtl
cm5lbC5vcmc+OyBUaG9tYXMgWmltbWVybWFubiA8dHppbW1lcm1hbm5Ac3VzZS5kZT47IERhdmlk
IEFpcmxpZSA8YWlybGllZEBnbWFpbC5jb20+OyBTaW1vbmEgVmV0dGVyIDxzaW1vbmFAZmZ3bGwu
Y2g+OyBTdW1pdCBTZW13YWwgPHN1bWl0LnNlbXdhbEBsaW5hcm8ub3JnPjsgQ2hyaXN0aWFuIEvD
tm5pZyA8Y2hyaXN0aWFuLmtvZW5pZ0BhbWQuY29tPjsgUGhpbGlwcCBTdGFubmVyIDxwaGFzdGFA
a2VybmVsLm9yZz47IGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc7IGxpbnV4LWtlcm5l
bEB2Z2VyLmtlcm5lbC5vcmc7IGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZzsgbGluYXJvLW1t
LXNpZ0BsaXN0cy5saW5hcm8ub3JnOyBYaWFuemhvbmcgTGkgPHhpYW56aG9uZy5saUBueHAuY29t
PjsgQm9yaXMgQnJlemlsbG9uIDxib3Jpcy5icmV6aWxsb25AY29sbGFib3JhLmNvbT4NClN1Ympl
Y3Q6IFtQQVRDSCB2NCAwLzNdIGRybS9wYW50aG9yOiBJbXByb3ZlIGpvYiBwaXBlbGluaW5nDQoN
ClNvbWUgcmVjZW50IGVmZm9ydCB0byBpbXByb3ZlIGpvYiBwaXBlbGluaW5nIFsxXSBzaG93ZWQg
dGhhdCB0aGUgTUNVIDwtPiBDUFUgcm91bmQtdHJpcCB0aGF0IGxldHMgdXMgc2lnbmFsIGpvYiBm
ZW5jZXMgYWRkcyBhIG5vbi1uZWdsaWdpYmxlIG92ZXJoZWFkLCBhbmQgdGhpcyBwcm9ibGVtIHNl
ZW1zIHRvIGJlIGVhc2llciBhbmQgbW9yZSBzeXN0ZW1hdGljYWxseSBmaXhlZCBpZiBpdCdzIGFk
ZHJlc3NlZCBhdCB0aGUgS01EIHNpZGUsIHNvIGhlcmUncyBhIHBhdGNoIGRvaW5nIGV4YWN0bHkg
dGhhdC4NCg0KWzFdaHR0cHM6Ly9naXRsYWIuZnJlZWRlc2t0b3Aub3JnL21lc2EvbWVzYS8tL21l
cmdlX3JlcXVlc3RzLzQ2MTcyDQoNClNpZ25lZC1vZmYtYnk6IEJvcmlzIEJyZXppbGxvbiA8Ym9y
aXMuYnJlemlsbG9uQGNvbGxhYm9yYS5jb20+DQotLS0NCkNoYW5nZXMgaW4gdjQ6DQotIEFkZCBk
cm1fc2NoZWRfam9iX2FkZF9kZXBlbmRlbmN5X3Vud3JhcHBlZCgpIGFuZCB1c2UgaXQgaW4gcGFu
dGhvcg0KLSBNb3ZlIGRybV9zY2hlZF9lbnRpdHlfY2FuX3NraXBfZGVwZW5kZW5jeSgpIHRvIHNj
aGVkX2ludGVybmFsLmgNCi0gTGluayB0byB2MzogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci8y
MDI2MTIwMi1wYW5odG9yLWRlcC1za2lwLXYzLTAtODFjMTQxZWUwNDYxQGNvbGxhYm9yYS5jb20N
Cg0KQ2hhbmdlcyBpbiB2MzoNCi0gRml4IFVBRiBhbmQgbGVhaw0KLSBBZGQgYSBwYXRjaCB0byBt
b3ZlIHRoZSBkZXAtY29taW5nLWZyb20tc2FtZS1lbnRpdHkgZXZpY3Rpb24gZnJvbQ0KICBkcm1f
c2NoZWRfZW50aXR5X2FkZF9kZXBlbmRlbmN5X2NiKCkgdG8gZHJtX3NjaGVkX2pvYl9hZGRfZGVw
ZW5kZW5jeSgpDQotIEJhc2UgdGhpbmdzIG9uIHRvcCBvZiB0aGUgZG1hX2ZlbmNlX3Vud3JhcF9m
b3JfZWFjaCgpIHJlZmFjdG9yDQotIEFkZCBhIHBhdGNoIHRvIGV2aWN0IE5PUCBkZXBzIGF0IGlu
c2VydGlvbiB0aW1lDQotIExpbmsgdG8gdjI6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3IvMjAy
NjEyMDEtcGFuaHRvci1kZXAtc2tpcC12Mi0xLTFiMzhlZmRhOGEwZEBjb2xsYWJvcmEuY29tDQoN
CkNoYW5nZXMgaW4gdjI6DQotIEV4cGxvZGUgY29udGFpbmVyIGZlbmNlcyB3aXRoIGRtYV9mZW5j
ZV91bndyYXBfZm9yX2VhY2goKSBpbnN0ZWFkIG9mDQogIGFuZCByZWx5IG9uIGRybV9zY2hlZF9l
bnRpdHlfYWRkX2RlcGVuZGVuY3lfY2IoKSBlbGltaW5hdGlvbiBpbnN0ZWFkDQogIG9mIG9wZW4t
Y29kaW5nIGl0DQoNCi0tLQ0KQm9yaXMgQnJlemlsbG9uICgzKToNCiAgICAgIGRybS9zY2hlZDog
RWxpbWluYXRlIE5PUCBkZXBlbmRlbmNpZXMgYXQgaW5zZXJ0aW9uIHRpbWUNCiAgICAgIGRybS9z
Y2hlZDogQWRkIGEgZHJtX3NjaGVkX2pvYl9hZGRfZGVwZW5kZW5jeV91bndyYXBwZWQoKSBoZWxw
ZXINCiAgICAgIGRybS9wYW50aG9yOiBFeHBsb2RlIGNvbnRhaW5lciBmZW5jZXMgdG8gb3B0aW1p
emUgcGlwZWxpbmluZw0KDQogZHJpdmVycy9ncHUvZHJtL3BhbnRob3IvcGFudGhvcl9kcnYuYyAg
ICAgIHwgIDMgKystDQogZHJpdmVycy9ncHUvZHJtL3NjaGVkdWxlci9zY2hlZF9lbnRpdHkuYyAg
IHwgIDggKy0tLS0tLQ0KIGRyaXZlcnMvZ3B1L2RybS9zY2hlZHVsZXIvc2NoZWRfaW50ZXJuYWwu
aCB8IDIwICsrKysrKysrKysrKysrKysrKw0KIGRyaXZlcnMvZ3B1L2RybS9zY2hlZHVsZXIvc2No
ZWRfbWFpbi5jICAgICB8IDM0ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKw0KIGluY2x1
ZGUvZHJtL2dwdV9zY2hlZHVsZXIuaCAgICAgICAgICAgICAgICB8ICAyICsrDQogNSBmaWxlcyBj
aGFuZ2VkLCA1OSBpbnNlcnRpb25zKCspLCA4IGRlbGV0aW9ucygtKQ0KLS0tDQpiYXNlLWNvbW1p
dDogMjhmMjg2YjBkZmE5NjEwZDRlZTI0NDc0MTVlOTY0ZThiYzYwMzA1Ng0KY2hhbmdlLWlkOiAy
MDI2MTIwMS1wYW5odG9yLWRlcC1za2lwLTljNmEzZTJmN2NjNw0KcHJlcmVxdWlzaXRlLW1lc3Nh
Z2UtaWQ6IDwyMDI2MTIwMTE2NTYwMC45NDE1LTEtY2hyaXN0aWFuLmtvZW5pZ0BhbWQuY29tPg0K
cHJlcmVxdWlzaXRlLXBhdGNoLWlkOiBkNDRiYTQxY2MxZTcxN2E5NjE4MDA0YzM2MGM5MmRmZDIy
ZjQyYTRhDQoNCkJlc3QgcmVnYXJkcywNCi0tDQpCb3JpcyBCcmV6aWxsb24gPGJvcmlzLmJyZXpp
bGxvbkBjb2xsYWJvcmEuY29tPg0KDQo=
