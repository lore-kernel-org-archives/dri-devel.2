Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C97CE606A331
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 17:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mMUkq5Pz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 40B9C10F022;
	Thu, 17 Dec 2026 17:49:56 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013003.outbound.protection.outlook.com
 [40.107.201.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 60DA510F022;
 Thu, 17 Dec 2026 17:49:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bDRpfe1BnVicO27S7dr2p4rwlHJHGz+hNVupwFBJwqQPXRMQXd0mHcGivVb22ZYmTptxbz5+QYAvw1vcNd7D0mJ2F5z1sCCqHteVLzhuFHvE8fWPnIQJ2rDufCWf2KStdJlEsnGeJGNSUT+B+n6sLpWNGckk1ifE09fedAJpPsqtlm3WFsFSeEHTBNHRViyKbM03UoBBtnZ6Q2wczAjr2ClGMtpJ4FOFW9HaUtK0tqsY/19Zmjfm2gh2SGlstsCYEE/8Y80vW7nyii8HuTWksYJKslTBbqqY5FYAoFb/6gE3JgM3CogfEVhPFWK+Ctx3OH+7VQn6HIolo3Hfjidecg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rlbcPPdxGqXPQDwy/kRHtr4TyOKcZyA5i62Szfp2dEQ=;
 b=u5+yfvciOd7yxhJxtYoKcT5K1mpW5CDQ1gRxLWT553NxYQxFnlVD2jSgGPDH5qzzyf+yoGYjrq8/hoedNaKU4TpRRUPhts7gnDivGv16zz5G/GWlMN97ts0jwgCgKM2BUD3WYaJmYUxAizKuGCU8Ky6UzYkxGfUG0N2svAt1V7k+JRhv1/mPoNuN9SrbIckLroHo7oLi4SkID/cMhw6D05MVSWuuO2tmC3cBXJGiTfS9Jrwfz/PJSZOBvDf28BFIVjkk1uQgdSp4qgcMkAfS8aKhjELkhuG/yaKU3wEO6nCWnCjqT+qeTpITIqYW4CEWzOGl2KWNB84W/PkPEYnUfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rlbcPPdxGqXPQDwy/kRHtr4TyOKcZyA5i62Szfp2dEQ=;
 b=mMUkq5Pz2ZW/f+/7oyhtg4ZL3cSPzjuR+wqOvC1MerZMKkL39Eo7eBqGF3IU4lJANZuiM+t3xBt0sPjiyYDyLaMNUYkMIVX9Xx+Q/3ZTATaLYXMRKoUApjnOoGhE9gjHMUVqwKLFY/wGSno8KjuXLfOiw9LkO2t0N1zkMOYKbgWk7LOLJ0SVU0EYWZumaIc9vZRsziGsOjMrgymK+C8YWuGOiRV8EuF/lH4L241R2P8LK/lW8D4LIj+30rKw9Ej1mEYtWqg8UGDmoOjlpppzEQRspS6twioU0LZOKmGQaZHRK6cp/yNH5M11lZ/+hSN1MQmTim7Ian7LZ6LbaA3pcg==
Received: from MN6PR12MB8568.namprd12.prod.outlook.com (2603:10b6:208:471::19)
 by SJ2PR12MB8874.namprd12.prod.outlook.com (2603:10b6:a03:540::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 17 Dec
 2026 17:49:31 +0000
Received: from MN6PR12MB8568.namprd12.prod.outlook.com
 ([fe80::f13:fa29:e7b3:4d3a]) by MN6PR12MB8568.namprd12.prod.outlook.com
 ([fe80::f13:fa29:e7b3:4d3a%4]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 17:49:28 +0000
From: Timur Tabi <ttabi@nvidia.com>
To: "lyude.paul@maintainer.cc" <lyude.paul@maintainer.cc>,
 "jedacev07@gmail.com" <jedacev07@gmail.com>, "dakr@kernel.org"
 <dakr@kernel.org>
CC: "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "nouveau@lists.freedesktop.org" <nouveau@lists.freedesktop.org>,
 "airlied@gmail.com" <airlied@gmail.com>
Subject: Re: [RFC PATCH 0/2] drm/nouveau/gr: Try R580 firmware on GV100
Thread-Topic: [RFC PATCH 0/2] drm/nouveau/gr: Try R580 firmware on GV100
Thread-Index: AQHdjjvvTCHMhZu71ECq1MwNEtiQxLdhgXOA
Date: Thu, 17 Dec 2026 17:49:28 +0000
Message-ID: <7dabdca9f391926580a63ca7051897acafb255e8.camel@nvidia.com>
References: <179726111635.85809.18138761194638772466@gmail.com>
In-Reply-To: <179726111635.85809.18138761194638772466@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.56.2-9 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN6PR12MB8568:EE_|SJ2PR12MB8874:EE_
x-ms-office365-filtering-correlation-id: 3f468354-77ea-42c5-9e03-08df5c6618bd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|10070799003|366016|376014|22082099003|18002099003|38070700021|10067099003|261022115727099003|261026140227099003|261026121527099003|261022075727099003|261021135927099003|261021121427099003|261022105027099003|261102123227099003|261028144727099003|6133799003|56012099006|5023799004|11063799006;
x-microsoft-antispam-message-info: oYtOoAJFVVmCOVMVBwqruNukVUdU0H5Tx/wxjOscm3mC5kYqQltzX1UK27p7Yh9o8grNSV6WTT2lHFpswZlfAlBTjdJpaYYQBiukBjAgoGIQWtHfEMjKYkrAStgO8AKy6HLJtBVJUMQmfZTl8SrzsMDfrn2udhV12aXSkneyUb1PSVrOeg9sRNRfMn6bf8SkatzXM9l6P0kkd24Iwxdd4X8EnpVPOIQuJTw4TPVZJ0kl5f8PNDMm0WomXEKdyTKJsKI6SmX+dSiuBJDKUy1+BoaiRHC6n8CIFr1q7bWoIHv16yRvCNFqZY/f9yQWa8oKPjuKafqhFwLm+qhbE20Nx4aNIlhjoWX3i6ESfVjQgnK6tFwCxdwRZpVs+8YBYWkP6YbrsTsMrX6e3zsb+39v6zntGa6IbNlhS69ZmxFBIm5NDSHzb4mAN8L6OsE58SsoEnZjSnT6+EjtRhxr2ddyFH0/25GkJ6WXsymR7IHxFXfrUmEKAwi1jGlcGtJJ3RgGrYfH2NRGEAP3qA3tUaTTvOTZB8SH/AlTEdSuYYA+LUtJyX+A5Dczj6qP3iHzyn0EKs1zpG8hoA4PAam+IPmbLbkn6HVvAM4atf8ztxatfBtMgkqB5nJlv05FxxAe0IZL/8o7HQcL8mP7HSzhAB+WprAIQ7rilcLKYc9H+sOHg07GrH0Kz7yhYEdCxW79sUSKXt3uuJFqaMIEHtwxKFN2XW9qzG0oUoOQL6+ZJ6SNlq4=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN6PR12MB8568.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(10070799003)(366016)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261022115727099003)(261026140227099003)(261026121527099003)(261022075727099003)(261021135927099003)(261021121427099003)(261022105027099003)(261102123227099003)(261028144727099003)(6133799003)(56012099006)(5023799004)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?MDFFL0s1bHZOa1NWUFRnUlhKTmtQQ2lJZDhDQ1dCekR1a0c5QmhnT0k3cEJh?=
 =?utf-8?B?K3NGdWZpSDRFT3J5ZnNrS0hmeFZoUzIrUWZKOUNieDgyendzQ1JOY1BkcXF4?=
 =?utf-8?B?bVFNZThqVHZhU3dQMisyOFlnb05zMXlwTktwcEZZVHRRNlh2eDRiOG11SDhx?=
 =?utf-8?B?aGlUU0swdE9XVStGTWlnbmNUSFRTZlp6UTRMTnVrMkp3dFlyem5adjk5M0Qw?=
 =?utf-8?B?d0M3YTkyY1p5NnFGQ2paa0RpeXJiWVdZVDFWVStRNnptMm15TnI1a2VPbE9R?=
 =?utf-8?B?R213OFp5UnE4SHR0YkpKdjc2aVlqcWRmK3FUeHY4S3pIajVnYW1iRmx4dkRR?=
 =?utf-8?B?dGRYTTZzenRlRVNYbG4ra2JhWXdUUkdEMGRFbnBWdGpEWlJtcEJxb0NaQlor?=
 =?utf-8?B?a1JYcitlWjk5OUZtZ2pPakpzTkxJWlpITkxQZ3dKdmIwQm9Ebm9Bc2FtQkph?=
 =?utf-8?B?b0FoaTByUEZ4dUFINi8wamxHL096YzdYYzgvbGx3dGRZemRLcUc5aFUvbTlr?=
 =?utf-8?B?TnhZaXk0ME8wQ0dNQ0U4RzdnWlRhNXAybjVjTUtyd2Y1cGhEcTJBVlVVUm5U?=
 =?utf-8?B?MEVrODlOa0d2VUlQS2FHc29kMlVQaDNzNXlyalRJRStrckFuSSs3d29pbVhF?=
 =?utf-8?B?WDNvSmZrZ0JiVkdLZjdNR3FzdlcyV0l2S3ZvWVo1QlhFY3IrYVNxcmVGb29N?=
 =?utf-8?B?Wi8wbE9zaXArSmZyMDFENkhkT0ltNVg3QjBVUFM5NkV4Vi9mZ2U1bFRtZFNV?=
 =?utf-8?B?M0x6V3FSZFZPRzhxMThneklrY3Blb1QxbzZvcndTWDlwR0NZQWpiZUtEemM5?=
 =?utf-8?B?VFFQNjB4cklVSmxmeDhXWVQ5RlA2NW9XTVpsZTZUeDQ0cGVFVlo4Zno2ckgx?=
 =?utf-8?B?NXJiUzRNUWFCVlR1b0ZRTmxleGFpcHEvamp6dXM0VWlPTWJ3WXdMVlFoS21W?=
 =?utf-8?B?TytHblZ1dUUveHFxK2NFdlJPb0ZCZnJxZS93ZFg1dE1JdDdDb0M0Uk9vZ1J3?=
 =?utf-8?B?RERaRGtVdEIzeEpMZHIrQTdQemY1K2lOWGVzeGhGTEpqVUMxSlV0KytFOTM2?=
 =?utf-8?B?ZlBxVUFCanBzWDhuNmJwU3lQekZRb3E2TzA4Q3o2QVNZbVIrTVllcERwL2VL?=
 =?utf-8?B?dDN2dko0b1JrdnhwQmhmU3pLd1ZRRVYxQVZPc0NQYmIxWXd2cXUzZFoxZkFz?=
 =?utf-8?B?UnFLb01FVGIyRzBGWDJSTTREOHJ0Zm96V0szS3hNb3MxSUN5TmpHRk96R3BB?=
 =?utf-8?B?U2J5RDhDQmdPN3lKTWU4TDFjbVMrZmRSekw2c3B3WWx0R1NwUCt5MUI5Tkdu?=
 =?utf-8?B?ZmJjcUtqVDlhN2NnOWhtVGtzYm9nOGZMZ05MUDBUSWZ2UVUra1FBV2RKTHZE?=
 =?utf-8?B?eEtldDNURE5vYTRRZ253aTZTdnVFQ2hSMnJZOEN6eVBJcW1CNm1vc2Y5bzh1?=
 =?utf-8?B?ODNrS3dFVGdiekgwV1JZakRxZ09oemdtUWlIMWUxWUh5RmdmaVlJc2hQYnlW?=
 =?utf-8?B?NE5hTE5wNTZEbFFaYlRTNDRUQTZhU3JqWXloZ2RuTlFxWE9icHNDMDdycnhC?=
 =?utf-8?B?QjF3VVYzRFZvZlpDeUF6aU5JUS80TjExbkFrNlRDNVNZZ3hDQmZuTUYxVGNQ?=
 =?utf-8?B?NXBxVU1VOC9WandlcmpuZHZ6K25DdGkwbnFuRk1JYUdzYlpDT0I4LzJtUnJY?=
 =?utf-8?B?di9PcHpiamdlQS9RR3NNdEl6bm8zYXU5bmQyQnRpMXlyUG5PdHNmWnFBVGZQ?=
 =?utf-8?B?cDJWNkZRZlRTVWNpamVpV1VXcFNZakxaV3VtR1VEbWh3dzg4ZUQ2c3RYcm5T?=
 =?utf-8?B?QU9lY3dFVVlCcy82UzhRbmhJZTVQU0oyODVQMXRrVThzUHJ6M3dOYlhidGVV?=
 =?utf-8?B?RUdYYkoxdmhCWWFzVjBtcVhiVmVaWFppYmlCcHVDeFRMR3dNMzNjRUtBS2hp?=
 =?utf-8?B?cGU2RDJJZ29DV0NXTzh0N05sOVQxMVR2WXMrampwclNkNDJoR0xxaGJqMFA3?=
 =?utf-8?B?U2RpZW5DZWtTU1lPS1Y5dWx2NzJZNENRNlpKQ3dFZzRTY1l1RkZHd1BCM3M0?=
 =?utf-8?B?dzJWbGhiUjVTQWo1dWRma05kNEoxYWk0RnpYOGwwckxZeHVYNkxCYnN2eVhF?=
 =?utf-8?B?SEpFeVJZTDM2VEtSdFJUbCtoT2s3eXRyTHFSSzVLV1hEQXJwWXN4RjJWMXl3?=
 =?utf-8?B?MVJtMkM3RDVRK25PdE96VEtwdnRTODZvWVJmSTJtSHRwVzVQYnpIV29WWWJi?=
 =?utf-8?B?MDA1dTJIVFVrS3g4TnQ5dG1TM0hXZldzK3dGN2RiKzE3MXZieTUzWFBJbzBP?=
 =?utf-8?B?T1VZQW5HZ1NKdERIMi8wNEtXMU1nZ1JMc0pnUnM0eGZqdDB0TWQ2NkVKMnp2?=
 =?utf-8?Q?pp9gL3gd61rJqVKbJSmx1+tZGs9AtlsriCtQERmT9eIqJ?=
x-ms-exchange-antispam-messagedata-1: 4NgpDwzybEXDjA==
Content-Type: text/plain; charset="utf-8"
Content-ID: <9B9AB394E1FFE349B82F835E16D70850@namprd12.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN6PR12MB8568.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f468354-77ea-42c5-9e03-08df5c6618bd
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 17:49:28.0759 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: USC0KVyX1yckOH97ftKfIAF7vKFrFW8NRBzcxjxuIf3so1U23C1kjRHfcetXx7wdP8vvn2feW5UZm+s7t+eE6w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8874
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCAyMDI2LTEyLTE0IGF0IDExOjExIC0wNDAwLCBqZWRhY2UwNyB3cm90ZToNCj4gSGkg
THl1ZGUgYW5kIERhbmlsbywNCj4gDQo+IFdvdWxkIHlvdSBiZSBvcGVuIHRvIHNoaXBwaW5nIHRo
ZSBHVjEwMCBncmFwaGljcyBmaXJtd2FyZSBmcm9tIE5WSURJQQ0KPiA1ODAuMTk2LjExIGFsb25n
c2lkZSB0aGUgY3VycmVudCBmaWxlcz8gSXMgdGhlcmUgYSBwcmVmZXJyZWQgbmFtaW5nDQo+IHNj
aGVtZSBmb3IgYSBzZWNvbmQgc2V0LCBhbmQgY2FuIE5WSURJQSBwdWJsaXNoIGl0IGluIGxpbnV4
LWZpcm13YXJlPw0KDQpTbyBJJ20gdGhlIHBlcnNvbiByZXNwb25zaWJsZSBmb3Igc3VibWl0dGlu
ZyBmaXJtd2FyZSBpbWFnZXMgdG8gbGludXgtZmlybXdhcmUsIGFsdGhvdWdoDQp0ZWNobmljYWxs
eSBJJ3ZlIG1hZGUgYWxsIHRoZSB0b29scyBhdmFpbGFibGUgZm9yIGFueW9uZSB0byBkbyB0aGF0
LiAgSXQgd291bGQgYmUgdXAgdG8gdGhlDQpsaW51eC1maXJtd2FyZSBtYWludGFpbmVycyBpZiB0
aGV5IHdhbnQgdG8gYWNjZXB0IGltYWdlcyBmcm9tIHNvbWVvbmUgb3V0c2lkZSBOdmlkaWEuDQoN
ClRoZXNlIGltYWdlcyBhcmUgYWJvdXQgOTBNQiBjb21iaW5lZCwgc28gd2UgYXJlIHZlcnkgaGVz
aXRhbnQgdG8gdXBsb2FkIG5ld2VyIGltYWdlcyB1bmxlc3MNCnRoZXJlIGlzIGEgcmVhbGx5IGNv
bXBlbGxpbmcgcmVhc29uLiAgVGhlIHdheSBMaW51eCBjdXJyZW50bHkgaGFuZGxlcyBmaXJtd2Fy
ZSB3b3VsZCBtZWFuIHRoYXQNCnRoZXNlIGltYWdlcyB3b3VsZCBhbHNvIG5lZWQgdG8gYmUgb24g
dGhlIGluaXRyZCwgd2hpY2ggaXMgYWxyZWFkeSBnb3R0ZW4gdG9vIGJpZy4NCg0KS2VlcCBpbiBt
aW5kIHRoYXQgdXBkYXRpbmcgTm91dmVhdSB0byB1c2Ugc29tZXRoaW5nIG5ld2VyIHRoYW4gcjU3
MC4xNDQgaXMgYSBsb3QgbW9yZSB3b3JrIHRoYW4NCnlvdSB0aGluay4gIFllcywgeW91IGNhbiB1
c2UgQUkgdG8gYXV0b21hdGUgbW9zdCBvZiBpdCwgYnV0IHRoZXJlIGFyZSBhbGwgc29ydHMgb2Yg
aGlkZGVuDQpnb3RjaGFzIGluIHRoZSBHU1AtUk0gZmlybXdhcmUgaXRzZWxmIHRoYXQgbmVlZCB0
byBiZSByb290ZWQgb3V0IHZpYSBleHRlbnNpdmUgdGVzdGluZy4NCg0KSGF2aW5nIHNhaWQgdGhh
dCwgSSB3b3VsZCByZWNvbW1lbmQgdGhhdCB5b3UganVtcCB0byByNjEwIGlmIHBvc3NpYmxlLiAg
VGhpcyBpcyB0aGUgbGFzdCB2ZXJzaW9uDQpvZiBHU1AtUk0gdGhhdCBkb2Vzbid0IHVzZSB0aGUg
bmV3IEdNQ0FQSS4gIA0KDQpEYXZlIEFpcmxpZSBoYXMgdG9sZCBtZSB0aGF0IGhlIGhhcyBhIGhh
Y2tlZC11cCB2ZXJzaW9uIG9mIE5vdXZlYXUgdGhhdCBzdXBwb3J0cyByNjEwLiAgSQ0KaGF2ZW4n
dCB0cmllZCBpdCwgYnV0IGlmIHRoZSBjb21tdW5pdHkgd2FudHMgdG8gbW92ZSBOb3V2ZWF1IHRv
IGEgbmV3ZXIgdmVyc2lvbiB0aGFuIHI1NzAsIG15DQpvcGluaW9uIGlzIHRoYXQgaXQgcmVhbGx5
IHNob3VsZCBiZSByNjEwLCBub3QgcjU4MC4NCg==
