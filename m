Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B19606A333
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:00:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=douR8P7N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B4F2C112D47;
	Fri,  4 Dec 2026 08:00:05 +0000 (UTC)
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazon11011039.outbound.protection.outlook.com
 [40.107.130.39])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CCC33112784
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:38:58 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dRpatiGGNNmkhjWchWfh3JeBkOxnDJ1cW0gBqETTMMIYByPZkhAE1Jsb0fXaA/Ax4FHf+oNWpn1KbEqTDZeSQzDVUr/KAXklb1SvBkmsZZ/P2hNYmW1CBh4wFqynbzjOqlhxgV0Xt6I6B8McXFbi5A8VvG3SVvRGzbZfO+ihix6GctKoSrBvR5LPyvMViokP+k47LCJflpldIR1WP6q6cUup0O2cYhh+FpngTTdHzwjxjtrmx8W7H7FF7OmDtT8lF3M5M57B1BF/FlHTrgNfD83qMiKSvRtciVGm/fIlPKvcMPB+LRGGoT+UAZqQKvUJ/d2jydJZwebBPd1eDamgYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PpVeOI3kSuFZerNaiSxdqkGsuL8zceeK0q/AzbgrFoI=;
 b=u8FoNvAL23KWZkBG1tWy9om5FNjDIpAxU4Ed/hN3dlPebzjPI++GW/4wIsvMYSf0BbKj0g8qPwlt5VEUSFDFhTA2fSz90rdWjJsHGMIeGXOdePHz05cYG7h88zbEgyuUiniWaf6aEqDz3AvjL6KB08BIt/cfi6JVnZwyKDm+b0dIHTxY13JzwYOBdHpOb1ckQxyW2S2a3a632nGNlA8d7CDf4tEK5P5VtFDN4OnZYqseE63OkAfpCKX4syJUnOqekRFhnmxzAu+lUAAeyut3BL/F1MWt+x/Fv4cVK5RzrP9N8svFnXMEVdufhr6omd7mq8spMew1iVEopnKvuOZ3gg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PpVeOI3kSuFZerNaiSxdqkGsuL8zceeK0q/AzbgrFoI=;
 b=douR8P7Nb+NnIc3d1C0s8/z87HABrcPkXcErsbyogTuJcMDqKq2NCkiN5vpladlp5DV6190yUZAAwckBAnOYxGsXzsBEaIPAKuw+uVIMab2D4GuShIQN10kHqqw9PkSGXz+mE7bI19jXNZw9usWOculfquGIfVgKMMMOneBH5mclKxhWNeMbBrQZ9M9ZpHI1AhjSV4kzUJfWCKq9nWqTHJX22JRv+QND0+x6RV9JWmtn7rN+fM8yBGHnhCvHgRw0qg80Y0qQxmiG1IMHxnYoNn3+40ClylzOBKznqcUiA2WU4v+CrYuXwD0zNkmyshzO4UyAgTYNtthdkt75UGYowg==
Received: from PA1PR04MB12199.eurprd04.prod.outlook.com
 (2603:10a6:102:560::10) by BR0PR04MB280690.eurprd04.prod.outlook.com
 (2603:10a6:2c8:33::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 10:38:55 +0000
Received: from PA1PR04MB12199.eurprd04.prod.outlook.com
 ([fe80::9ced:186:b5d5:d062]) by PA1PR04MB12199.eurprd04.prod.outlook.com
 ([fe80::9ced:186:b5d5:d062%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 10:38:54 +0000
From: Xianzhong Li <xianzhong.li@nxp.com>
To: Boris Brezillon <boris.brezillon@collabora.com>, Tvrtko Ursulin
 <tursulin@ursulin.net>
CC: Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>, Lukas
 Zapolskas <lukas.zapolskas@arm.com>, Chris Diamand <chris.diamand@arm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Sumit Semwal
 <sumit.semwal@linaro.org>, =?utf-8?B?Q2hyaXN0aWFuIEvDtm5pZw==?=
 <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "linux-media@vger.kernel.org" <linux-media@vger.kernel.org>,
 "linaro-mm-sig@lists.linaro.org" <linaro-mm-sig@lists.linaro.org>
Subject: RE: [PATCH v4 1/3] drm/sched: Eliminate NOP dependencies at insertion
 time
Thread-Topic: [PATCH v4 1/3] drm/sched: Eliminate NOP dependencies at
 insertion time
Thread-Index: AQHdglEWQIZ0OWxo3Uqn5trELrBRA7dJ9k8AgAEZLoCAAArUAIAABNpw
Date: Thu, 3 Dec 2026 10:38:54 +0000
Message-ID: <PA1PR04MB12199827939B2E9933752769C924B2@PA1PR04MB12199.eurprd04.prod.outlook.com>
References: <20261202-panhtor-dep-skip-v4-0-f84482d7a49c@collabora.com>
 <20261202-panhtor-dep-skip-v4-1-f84482d7a49c@collabora.com>
 <287283e4-261b-4ebb-92a5-14d5d2a2b443@ursulin.net>
 <20261203103833.0f99048a@fedora1.home> <20261203111718.76144d52@fedora1.home>
In-Reply-To: <20261203111718.76144d52@fedora1.home>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Enabled=True;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SiteId=686ea1d3-bc2b-4c6f-a92c-d99c5c301635;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SetDate=2026-12-03T10:34:40.0000000Z;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Name=NXP
 Confidential; MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_ContentBits=3;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PA1PR04MB12199:EE_|BR0PR04MB280690:EE_
x-ms-office365-filtering-correlation-id: a0d21151-3dac-4315-8d9e-08df5129a0fe
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|19092799006|7416014|376014|366016|1800799024|23010399003|11063799006|4143699003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026140227099003|261022075727099003|261028144727099003|261022105027099003|261102130727099003|261021121427099003|261026121527099003|38070700021;
x-microsoft-antispam-message-info: c4eyVlNxCcWFO4gIUiCNd5J70DT15MV91svDHthDLjJTNH6SESE7ybgj6JEJBRaBsY4X9pJgA1YBw874jVj35XarAf5vW3aTI/1hCXRtjHm0QAgkkx8EuE/wjW29lGnjhwbHaOdiFhmw/EfRTWunVVKcQKcaIuHhPujpBHDkmJFLyEYcNrzmNlCu3WSFHm/QOOhn67cL9R5gaC3Yo0o/FyMu7vH6DplLQBoM4iLfZpoNPJXqED3AlAWhgqLcMpo7jpGjv3VDqBmDCXXV3EyNBABpIxEHaHNAgY8TRMRKSeVJzEih40pe+8m+mkuvGrT9gQ0v6eAHCxXKj9AilYkuVCYxvyetHZMy4XviWZBj5XlAA1JQ1gdbLbDR/1wW41ddItFqrUd2IgskRAW9WZBnQWoRbKyyoPh7u5u6PcBgPIbjo5EkXclfM2kuqgp1G9TXQ0q/sP3BEiu8iMAsV7eRhN/30ZKgyfMKWWOEHUfF5uwLb1K8GFJsr5CVsUfZtDQBByzpIPqxN0ZIiQbqB0s6AlwiOtPRy0mUMqv7KgIrvTPIjFTq3ZStYshDzk9vFzEqa3dVBdrQK6EOl5mL7ht1hmwwiwgIoru5W+8A5jFnZktqRRwXohDQJv1CRS7XsExS+lUAJS2mkDhVD5CdiC/jBdMeWqr+ZMePIRijcHM2pKTg3NiaRBddvKPG5txrvZVelhFJT70N14TgOkdCPX1Fn0URwQ3TPXPGKFilpm0StxI=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PA1PR04MB12199.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(7416014)(376014)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261022075727099003)(261028144727099003)(261022105027099003)(261102130727099003)(261021121427099003)(261026121527099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?S1kvZVhyZElmQXNtRlZlQVBac01zMGlJNG8reldSajdDVFNoMkNhbkU5QTc3?=
 =?utf-8?B?YkU1TFV0OTBRRG9FRTdVY3BnQk9NeWY4NDBDVHBsMUdCZEYrWCs4QmRENy80?=
 =?utf-8?B?Njg5QzMyUVFvQVY4U2drYzFnRXh3OSttSGRHbkN6dWpPU0Jwem1pMWF3OVRN?=
 =?utf-8?B?dFJLdDliRS96SXZEd0JJaUlmdXZGSTIvZTBDQlY3SlB1cWRYZnFtcElOclFL?=
 =?utf-8?B?UVh2RVBaRDRHbHB1ZDlrZVlkVkV6Qm1SUXhBQk5yRjYzS0FDQVRqQmFIUTFO?=
 =?utf-8?B?dk0xUTA3YndMdVhUaGJvQWlmSlloZW11YlVwOHVoZ0lSR3F5YzMzNE81S1JL?=
 =?utf-8?B?akNNQlFlQUlPdmd2V0I2ZENIalIyTHh3V3V3eVBVckRheitXU3ZvYm1YdnVE?=
 =?utf-8?B?VWIxbzI1amw4UGNtWVJBZUFIcjVFSGxwdmIxS3VGcU1jYXFsaUtJQ3dmb3dy?=
 =?utf-8?B?ci9teUFsUk9KRWtDSW50V1R2OHJLK1JBNUhwalN0ZGxTNVRucVVsKy9ZRlN5?=
 =?utf-8?B?b05oNGpVLzd0R2RpVHFjR0w2UTRZaCtwVzJpRXQ1bnRyTWFxR0Y4NkZGMk1U?=
 =?utf-8?B?dW9rcUlwVlRwRVYxRWxMTzJkRDZTWnY5Zis2QWRXRmFsbjBwL04yUnVwL1dh?=
 =?utf-8?B?TnozS0g5VExHTzNJUVgvWlFldUx3aE1lZWpYemYxdEwrUGQrSmZPRTlmYW55?=
 =?utf-8?B?aUJqTkQwOUgyRjVsK3pDVnlWREJCbDYyTk5taHN1VkZTNVhEc0tHL2RPRTB0?=
 =?utf-8?B?cldJMXFsczB1YmkwUHlITjl3cm5sMFV1NVpoSVpsai9ZYy9xandyTzlrYS8x?=
 =?utf-8?B?N1U5K0pOQWQ1NXJ0ZVd3cHNSOEZaM0dPSGZxc0E5Uk9NdkFZRTJhZ3BFaEZM?=
 =?utf-8?B?aGI1KzV1Y2ZSU2RyVGtvY25FdmNKQmRqMHNkT1dCNkJrMjZUd1FKaUZ4QVdF?=
 =?utf-8?B?N0JxS1NnYmJPWkxtdC9DSXJKRFlvTE1UMjBpQjBFRHVOMkpiUUFXZVl2eTdX?=
 =?utf-8?B?VXl0b2ljZjkzN1RNQjl6SHBzOGpseVYvYVp2eDhoZlBwRkV0S3NWZzlxNGRR?=
 =?utf-8?B?OG02YjNWRHJBaW9JWDV0VGtIamx1ZldUVzFpU0JUajhQMzNCdGJ5RGhvRmlQ?=
 =?utf-8?B?V3JtSy9yb1JyOFZwUVdGNDFORjBUMU9GQy9aS3pQOENValBzcmlNMDA3Nk5l?=
 =?utf-8?B?SFZzM1hHcytVV2pzU2pOOWJybjBjTGxLWUpwdzg2aFJpZi9WellKeUhLSDRo?=
 =?utf-8?B?NFYrVUk3ODUwTldCbjh1YWljY1pNVFQxdGM3N3VhV0xBdno2UnM5WnNXRkJz?=
 =?utf-8?B?SldWT1Z6QVNrTmRwdjVpY29zVTVNeWhycVdxb0d6cnBFdzFOM2MrMDhrN2x1?=
 =?utf-8?B?bzNqeU8xSVdSNkJMWFhYanZEamthTkdaaTQ1dEpwU0VoWUVtclV4L29tdHJ0?=
 =?utf-8?B?QWFSZ0UzVWovQUFsakJ2WGR2RWtoa0tPcGZjdkptWVJNY0tQV1BrL2NDTlVC?=
 =?utf-8?B?ZjdiYkFVK01oSENoRVZrMU5OTlI0R2pVVmZmSTgwVXc1ZFg4Yk4xVUxWcWpC?=
 =?utf-8?B?Uk5aOWttTCtiNHV3cExOY3R4L0tiRXJaVGFNSE00WWNHR0d6S2V5YlNyRGl2?=
 =?utf-8?B?Mlc4THRydGF1bCt6T3NaSnBKK29KOHpkYWVQRTNONUU0RnBxaG42cEJPMVBX?=
 =?utf-8?B?RWt3MnB6bDJJWFl6MDlKUUZMcDFYajhrWUlIRktCR2E3dmcrMFRzNWtEV0tr?=
 =?utf-8?B?TXBwcDBjQ2tXdHd5OS9Cb2tNTSttSmhsMXZyYlBaRzAwMHVvZy95ZnkvMkJz?=
 =?utf-8?B?WFFRNURRMEh3S21lc1F1bSs2LzIvTHl1TTA2MjR1NmNJWFBBbjMycUtBRXAz?=
 =?utf-8?B?R1pnU1dxYWNFaHIrQ0M4Qkg2RlN6N2NuVjIzZjZxVTEzSWM3Zk04NC9HSmh6?=
 =?utf-8?B?alBGb1RHYXNYSVdNWE44SkFCL2VlMHN3OXBNS2pPL1JXbHR2ZFYyWEwxNVZR?=
 =?utf-8?B?SjFoMkZ4QmhCUEhvNGo2WGpCb09VY1llL3ZIU0ZpWDJORTR3RjZOYUhGN29y?=
 =?utf-8?B?aDZSVnAzNnlEcjlsZkNlcFE3VU5YRUUrRjdib0VRZXR0OXNSTDhTMVprUjVo?=
 =?utf-8?B?bXhUVTU3Q0oyamRPZER1K0t5bkJwck91Z3lXaUphT0xNWlR6VW1NOU1tTTdi?=
 =?utf-8?B?SGQrcHpKazdzd0lxM285WXozMVhOMmg5YTZaQy9TUjZUVEZWY0RhTjdyNlJh?=
 =?utf-8?B?d2dVRGEzUEg0SFlFdVI4SFBGcHl2NzJhcERQRlU5Qm5EcCtodjl3TFdzcE9U?=
 =?utf-8?Q?wSKHSGmyFjDh3aqXAf?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PA1PR04MB12199.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a0d21151-3dac-4315-8d9e-08df5129a0fe
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 10:38:54.5964 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Lqm20kaasyF58zwvCLIAuzSaz77wTK1FNnAaAE+YzyT1KdA9cREZC/Vq69fg3SP+J9/14VK9ShKeNVEPu5egRQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR0PR04MB280690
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQm9yaXMsDQoNCkkgZmluaXNoZWQgcGF0Y2ggdjQgcGF0Y2ggdmVyaWZpY2F0aW9uIHdpdGgg
Z2xtYXJrMiBvbiBOWFAgaS5NWDk1MihHUFU6IE1hbGktRzMxMC1WMkAxR0h6LCBDUFU6IDR4QTU1
QDEuN0dIeiksDQpUaGVyZSBpcyA3LjMzJSBpbXByb3ZlbWVudCB3aXRoIHBhdGNoIHY0LCBhIGxp
dHRsZSBiZXR0ZXIgdGhhbiBwYXRjaCB2MSBhbmQgdjIsIHNlZSBwZXItc2NlbmUgaW1wcm92ZW1l
bnQgYXMgYmVsb3cNCg0KVE9UQUw6IFsxNTkxLDE1OTYsMTU5My41MF0gLT4gWzE3MDgsMTcxMiwx
NzEwLjI1XSwgKzcuMzMlDQpbYnVpbGRdIHVzZS12Ym89ZmFsc2U6IFsxNTEyLDE1NDQsMTUyOC4w
MF0gLT4gWzE0OTcsMTUyMywxNTEwLjAwXSwgLTEuMTglDQpbYnVpbGRdIHVzZS12Ym89dHJ1ZTog
WzI3OTcsMjgxOCwyODA3LjUwXSAtPiBbMjg3NywyOTQ1LDI5MDkuMjVdLCArMy42MiUNClt0ZXh0
dXJlXSBuZWFyZXN0OiBbMjgxMywyODM1LDI4MjQuMDBdIC0+IFsyOTA3LDI5NjYsMjk0MS43NV0s
ICs0LjE3JQ0KW3RleHR1cmVdIGxpbmVhcjogWzI3OTQsMjc5OCwyNzk2LjAwXSAtPiBbMjkwNSwy
OTcyLDI5NDcuMDBdLCArNS40MCUNClt0ZXh0dXJlXSBtaXBtYXA6IFsyODQ4LDI4NjAsMjg1NC4w
MF0gLT4gWzI5MzEsMzAzMiwyOTc3LjUwXSwgKzQuMzMlDQpbc2hhZGluZ10gZ291cmF1ZDogWzIx
MzEsMjEzOCwyMTM0LjUwXSAtPiBbMjQxNiwyNDMxLDI0MjMuMDBdLCArMTMuNTIlDQpbc2hhZGlu
Z10gYmxpbm4tcGhvbmctaW5mOiBbMTkzOSwxOTQxLDE5NDAuMDBdIC0+IFsyMjA5LDIyMTEsMjIx
MC4wMF0sICsxMy45MiUNCltzaGFkaW5nXSBwaG9uZzogWzE0OTcsMTUwMiwxNDk5LjUwXSAtPiBb
MTY3MSwxNjc2LDE2NzQuMDBdLCArMTEuNjQlDQpbc2hhZGluZ10gY2VsOiBbMTM1NSwxMzU4LDEz
NTYuNTBdIC0+IFsxNDk2LDE1MDEsMTQ5OS41MF0sICsxMC41NCUNCltidW1wXSBoaWdoLXBvbHk6
IFs4NzMsODc0LDg3My41MF0gLT4gWzkzNiw5MzgsOTM3LjI1XSwgKzcuMzAlDQpbYnVtcF0gbm9y
bWFsczogWzI5MTQsMjk1MCwyOTMyLjAwXSAtPiBbMzAyMSwzMDg0LDMwNTcuMjVdLCArNC4yNyUN
CltidW1wXSBoZWlnaHQ6IFsyNzczLDI4NDMsMjgwOC4wMF0gLT4gWzI4ODAsMjkwNiwyODkzLjI1
XSwgKzMuMDQlDQpbZWZmZWN0MmRdIDN4MzogWzExMTUsMTExNiwxMTE1LjUwXSAtPiBbMTIxNCwx
MjIwLDEyMTcuNzVdLCArOS4xNyUNCltlZmZlY3QyZF0gNXg1OiBbNDE4LDQxOSw0MTguNTBdIC0+
IFs0MzMsNDM0LDQzMy43NV0sICszLjY0JQ0KW3B1bHNhcl06IFsyMzkyLDI0MjUsMjQwOC41MF0g
LT4gWzI1MDcsMjU0MCwyNTIxLjAwXSwgKzQuNjclDQpbZGVza3RvcF0gYmx1cjogWzMyNiwzMjYs
MzI2LjAwXSAtPiBbNDIzLDQyNSw0MjQuMDBdLCArMzAuMDYlDQpbZGVza3RvcF0gc2hhZG93OiBb
MTA2NywxMDczLDEwNzAuMDBdIC0+IFsxMTg5LDEyMTksMTIwMy4wMF0sICsxMi40MyUNCltidWZm
ZXJdIG1hcCAobm9uLWludGVybGVhdmUpOiBbMjA0LDIwOCwyMDYuMDBdIC0+IFsyMDUsMjA3LDIw
Ni4wMF0sICswLjAwJQ0KW2J1ZmZlcl0gc3ViZGF0YSAobm9uLWludGVybGVhdmUpOiBbMjAyLDIw
NiwyMDQuMDBdIC0+IFsyMDcsMjA4LDIwNy4yNV0sICsxLjU5JQ0KW2J1ZmZlcl0gbWFwIChpbnRl
cmxlYXZlKTogWzMyNCwzMzAsMzI3LjAwXSAtPiBbMzIxLDMyMywzMjIuNTBdLCAtMS4zOCUNCltp
ZGVhc106IFs1NzcsNTgwLDU3OC41MF0gLT4gWzU1OSw1NjMsNTYwLjc1XSwgLTMuMDclDQpbamVs
bHlmaXNoXTogWzc2MCw3NjAsNzYwLjAwXSAtPiBbODAwLDgwNyw4MDQuNTBdLCArNS44NiUNClt0
ZXJyYWluXTogWzU2LDU3LDU2LjUwXSAtPiBbNTgsNjEsNjAuMjVdLCArNi42NCUNCltzaGFkb3dd
OiBbMTE2OSwxMTc1LDExNzIuMDBdIC0+IFsxMzg3LDEzOTUsMTM5MS43NV0sICsxOC43NSUNClty
ZWZyYWN0XTogWzE2MywxNjMsMTYzLjAwXSAtPiBbMTc0LDE3NywxNzYuMDBdLCArNy45OCUNCltj
b25kaXRpb25hbHNdIDAvMDogWzI2NzgsMjcwMiwyNjkwLjAwXSAtPiBbMjc4OCwyODYzLDI4Mjku
NzVdLCArNS4yMCUNCltjb25kaXRpb25hbHNdIDUvMDogWzE5MzQsMTkzNCwxOTM0LjAwXSAtPiBb
MjE5NCwyMjAxLDIxOTcuMjVdLCArMTMuNjElDQpbY29uZGl0aW9uYWxzXSAwLzU6IFsyNjc5LDI3
MDUsMjY5Mi4wMF0gLT4gWzI3OTksMjg0MiwyODE5Ljc1XSwgKzQuNzUlDQpbZnVuY3Rpb25dIGxv
dzogWzIzODQsMjM4NywyMzg1LjUwXSAtPiBbMjU2NSwyNTk2LDI1NzguNzVdLCArOC4xMCUNCltm
dW5jdGlvbl0gbWVkaXVtOiBbMTUwMSwxNTAyLDE1MDEuNTBdIC0+IFsxNjY5LDE2NzcsMTY3NC4y
NV0sICsxMS41MSUNCltsb29wXSBmcmFnbWVudC1sb29wPWZhbHNlOiBbMjM1MSwyMzU1LDIzNTMu
MDBdIC0+IFsyNTU4LDI1NzMsMjU2NS43NV0sICs5LjA0JQ0KW2xvb3BdIGZyYWdtZW50LXVuaWZv
cm09ZmFsc2U6IFsyMzU0LDIzNTksMjM1Ni41MF0gLT4gWzI1NTMsMjU3NiwyNTYyLjAwXSwgKzgu
NzIlDQpbbG9vcF0gZnJhZ21lbnQtdW5pZm9ybT10cnVlOiBbMTU2MiwxNTYyLDE1NjIuMDBdIC0+
IFsxNzQ2LDE3NTIsMTc0OS41MF0sICsxMi4wMCUNCg0KQmVzdCBSZWdhcmRzLA0KWGlhbnpob25n
DQoNCk5YUCBDb25maWRlbnRpYWwNCi0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQpGcm9tOiBC
b3JpcyBCcmV6aWxsb24gPGJvcmlzLmJyZXppbGxvbkBjb2xsYWJvcmEuY29tPg0KU2VudDogVGh1
cnNkYXksIERlY2VtYmVyIDMsIDIwMjYgNjoxNyBQTQ0KVG86IFR2cnRrbyBVcnN1bGluIDx0dXJz
dWxpbkB1cnN1bGluLm5ldD4NCkNjOiBTdGV2ZW4gUHJpY2UgPHN0ZXZlbi5wcmljZUBhcm0uY29t
PjsgTGl2aXUgRHVkYXUgPGxpdml1LmR1ZGF1QGFybS5jb20+OyBBa2FzaCBHb2VsIDxha2FzaC5n
b2VsQGFybS5jb20+OyBLYXJ1bmlrYSBDaG9vIDxrYXJ1bmlrYS5jaG9vQGFybS5jb20+OyBMdWth
cyBaYXBvbHNrYXMgPGx1a2FzLnphcG9sc2thc0Bhcm0uY29tPjsgQ2hyaXMgRGlhbWFuZCA8Y2hy
aXMuZGlhbWFuZEBhcm0uY29tPjsgTWFhcnRlbiBMYW5raG9yc3QgPG1hYXJ0ZW4ubGFua2hvcnN0
QGxpbnV4LmludGVsLmNvbT47IE1heGltZSBSaXBhcmQgPG1yaXBhcmRAa2VybmVsLm9yZz47IFRo
b21hcyBaaW1tZXJtYW5uIDx0emltbWVybWFubkBzdXNlLmRlPjsgRGF2aWQgQWlybGllIDxhaXJs
aWVkQGdtYWlsLmNvbT47IFNpbW9uYSBWZXR0ZXIgPHNpbW9uYUBmZndsbC5jaD47IFN1bWl0IFNl
bXdhbCA8c3VtaXQuc2Vtd2FsQGxpbmFyby5vcmc+OyBDaHJpc3RpYW4gS8O2bmlnIDxjaHJpc3Rp
YW4ua29lbmlnQGFtZC5jb20+OyBQaGlsaXBwIFN0YW5uZXIgPHBoYXN0YUBrZXJuZWwub3JnPjsg
ZHJpLWRldmVsQGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsgbGludXgta2VybmVsQHZnZXIua2VybmVs
Lm9yZzsgbGludXgtbWVkaWFAdmdlci5rZXJuZWwub3JnOyBsaW5hcm8tbW0tc2lnQGxpc3RzLmxp
bmFyby5vcmc7IFhpYW56aG9uZyBMaSA8eGlhbnpob25nLmxpQG54cC5jb20+DQpTdWJqZWN0OiBS
ZTogW1BBVENIIHY0IDEvM10gZHJtL3NjaGVkOiBFbGltaW5hdGUgTk9QIGRlcGVuZGVuY2llcyBh
dCBpbnNlcnRpb24gdGltZQ0KDQpPbiBUaHUsIDMgRGVjIDIwMjYgMTA6Mzg6MzMgKzAxMDANCkJv
cmlzIEJyZXppbGxvbiA8Ym9yaXMuYnJlemlsbG9uQGNvbGxhYm9yYS5jb20+IHdyb3RlOg0KDQo+
ID4gSSBndWVzcyBJIG5lZWQgdG8gY29tZSB1cCB3aXRoIGEgZGlmZmVyZW50IGJlbmNobWFyayBh
bmQgbG9vayBhdA0KPiA+IGRpZmZlcmVudCBtZXRyaWNzLiBMaWtlIChzb2Z0KWlycS9zLCBwb3dl
ciwgbm90IHN1cmUuDQo+DQo+IFdlbGwsIHRoZSB0aGluZyBpcywgaXQgcHJvYmFibHkgdmFyaWVz
IGJldHdlZW4gZHJpdmVycyBhbmQgZGVwZW5kcyBvbg0KPiBkaWZmZXJlbnQgZmFjdG9yczoNCj4N
Cj4gMS4gaG93IEhXIC0+IENQVSBzaWduYWxpbmcgd29ya3MsIGFuZCBob3cgbG9uZyBpdCB0YWtl
cyB0byBwcm9jZXNzDQo+ICAgIHRoZSBJUlEsIHNjaGVkdWxlIHRoZSB3b3JrIGFuZCBwdXNoIGEg
am9iIHRvIHRoZSBGVyByaW5nIGJ1ZmZlciAyLg0KPiBob3cgZGVlcCB0aGUgcmluZyBidWZmZXIg
aXMgMy4gaG93IGxpa2VseSB3ZSBhcmUgdG8gaGF2ZSBxdWV1ZVggLT4NCj4gcXVldWVYIGRlcHMg
d2l0aCBubyBvdGhlciBkZXBzDQo+ICAgICh5b3Ugc2VlbSB0byBwcm92ZSB0aGF0IHRoaXMgYWxt
b3N0IG5ldmVyIGhhcHBlbnMgb24gdGhlIGFtZGdwdQ0KPiAgICBzdGFjaywgYnV0IEknbSBzdXJl
IHRoYXQncyB0cnVlIG9uIHBhbmZyb3N0L3BhbnRob3IpLCBvciBldmVuIGhvdw0KPiAgICBleHRl
cm5hbC9pbnRlcm5hbCBkZXBzIGFyZSBvcmRlcmVkIGluIHRoZSBjaGFpbi9hcnJheSA0LiB3aGF0
IHRoZQ0KPiBVTUQgZG9lcyAoaW50ZXJuYWwgdGltZWxpbmVfc3luY29iaiwgZXhwb3J0L2ltcG9y
dCBTWU5DX0ZEDQo+ICAgIGRhbmNlcywgLi4uKQ0KDQpGb3Jnb3QNCg0KICA1LiBIb3cgYmVlZnkg
eW91ciBDUFUgaXMgPT4gSSd2ZSB0ZXN0ZWQgb24gYW4gcmszNTg4LCB3aGljaCBJIGd1ZXNzDQog
ICAgIGlzIG1vcmUgcG93ZXJmdWwgKG1vcmUgY29yZXMsIGhpZ2hlciBmcmVxKSB0aGFuIHRoZSBO
WFAgcGxhdGZvcm0NCiAgICAgWGlhbnpob25nIGlzIHRlc3Rpbmcgb24sIGFuZCBJIGRvbid0IHNl
ZSBzdWNoIGEgaHVnZSBkaWZmZXJlbmNlDQogICAgIGJldHdlZW4gd3JhcHBlZCBhbmQgdW53cmFw
cGVkICh+MS41JSBpbXByb3ZlbWVudCwgd2hpY2ggaXMgY2xvc2UgdG8NCiAgICAgdGhlIG5vaXNl
IHdlIHVzdWFsbHkgZ2V0IGJldHdlZW4gZ2xtYXJrIHJ1bnMpLiBUaGUgdGVzdHMgd2VyZSBkb25l
DQogICAgIHdpdGggYm90aCBkZXZmcmVxIGFuZCBjcHVmcmVxIGdvdmVybm9yIHNldCB0byBwZXJm
b3JtYW5jZSwgYW5kIFJQTQ0KICAgICBkaXNhYmxlZC4NCg==
