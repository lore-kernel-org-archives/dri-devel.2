Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09206606A330
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 18:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=aVQ9O7I3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6EA3410E9BA;
	Fri,  4 Dec 2026 18:00:40 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010055.outbound.protection.outlook.com [52.101.46.55])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D9CD710E390
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 18:00:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MiTHJtIZtpg5MAj8f8IUVnaqOgxpKTd+k1JDAYa54ZoHMIib3jXERA/421YUXgka6z3fmLJD+szJXcArxfm5SKcNttpxLtNWcIFGFklbUAYevNcFd5YwBIwdC4sqKwr8v8LIejXjIKxj+kFx5tuZuJ+obARmp7ER27/Lp0GM+0lPljY5/hRir7iSLISZ3Bb/yu3nFjwmd4ZCKaSPM1i1L2Xevni4jps6ioX/pObRf+bB8WckU9L/0uozGyp7g2KxPWoPJmdjKb6zbWWWXQ3au/ZfroNVuqPdGuuhJFp5N8lejINQunOaLenn6LwVY4ZlTVdyquLqDWCvTqp9jNPjYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l/BBeVe8FncffDNVoeaBnEMbxco/mtpPja+lKic1z1E=;
 b=p8PVdUd2NT91ytbruAICmJg7vQ3e+NULRTqoLe5zYU8rI49iq/DeuvNiJFqKHD66Svv2e7AJIlab6+ikLZXpKVQUfOgON2ocivxqL+1FOtYByTAIT/iAcTmoPuuPUML+/po5Az98XrvGdlaJwLprq7XAf6knCXbHviKxZ/dzOJNddIQB6qNYbzs94PQ9Z7OgTFPR/pIVXkdZtwd0obV8Sxo3mnROjnUnZYpnpMKqvtit8bumWg16WwVwuq13KfgD6XsUGDkFWne5vC31bf6pwdnwq6q8sHCRL8b2wP09kVvro1e08dMkZZP4aP4KUUkXLasLZ+R34fJJcJkgrDN/sg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l/BBeVe8FncffDNVoeaBnEMbxco/mtpPja+lKic1z1E=;
 b=aVQ9O7I3Wxh5CzcXM/3KU12l+MnUp53i7uGS70fOCQeSTMlfpB270glL/+GsAuYYXk0FQaZK9dlMwYbMbGK/JJrLpLA4wzVPkBX7PyINlPqzwunCaSAOjnGv4ph85EO5E3o9Td/mP0/7NDXsf4mVen5VUY/u1PLvBaHvQhsOsDuy954F5x0tTSFO7q5GGoSCAsIZXLMr4Zziu8Buz/12aivT5zaFas1HNLIXBqpnss42Q+kOyPwhuFcZlLKO/Yt0iZ2ubpdNMYitlynp7FcX+4nJ5CKKSFb89Z/9s7CersKUkVMOaKQdTy3jEhbQeKUugvCdwVKpq6tRmQuUUxksmw==
Received: from MN6PR12MB8568.namprd12.prod.outlook.com (2603:10b6:208:471::19)
 by SJ0PR12MB7083.namprd12.prod.outlook.com (2603:10b6:a03:4ae::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 18:00:24 +0000
Received: from MN6PR12MB8568.namprd12.prod.outlook.com
 ([fe80::f13:fa29:e7b3:4d3a]) by MN6PR12MB8568.namprd12.prod.outlook.com
 ([fe80::f13:fa29:e7b3:4d3a%4]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 18:00:23 +0000
From: Timur Tabi <ttabi@nvidia.com>
To: "mbkchelofficialdev@gmail.com" <mbkchelofficialdev@gmail.com>,
 "nova-gpu@lists.linux.dev" <nova-gpu@lists.linux.dev>,
 "rust-for-linux@vger.kernel.org" <rust-for-linux@vger.kernel.org>
CC: Alexandre Courbot <acourbot@nvidia.com>, "lossin@kernel.org"
 <lossin@kernel.org>, "ojeda@kernel.org" <ojeda@kernel.org>,
 "a.hindborg@kernel.org" <a.hindborg@kernel.org>, "simona@ffwll.ch"
 <simona@ffwll.ch>, "tmgross@umich.edu" <tmgross@umich.edu>,
 "boqun@kernel.org" <boqun@kernel.org>, "daniel.almeida@collabora.com"
 <daniel.almeida@collabora.com>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>, "tamird@kernel.org" <tamird@kernel.org>,
 "work@onurozkan.dev" <work@onurozkan.dev>, "bjorn3_gh@protonmail.com"
 <bjorn3_gh@protonmail.com>, "airlied@gmail.com" <airlied@gmail.com>,
 "aliceryhl@google.com" <aliceryhl@google.com>, "gary@garyguo.net"
 <gary@garyguo.net>, "dakr@kernel.org" <dakr@kernel.org>
Subject: Re: [PATCH] gpu: nova-core: firmware: use ENODATA for empty TLV values
Thread-Topic: [PATCH] gpu: nova-core: firmware: use ENODATA for empty TLV
 values
Thread-Index: AQHdgjq+AApbD+XADUyxD90XJ5F5wLdNLjKA
Date: Fri, 4 Dec 2026 18:00:23 +0000
Message-ID: <178d20a7c94e0b951a2c66631dff05301ae5545e.camel@nvidia.com>
References: <20261202085352.74465-1-mbkchelofficialdev@gmail.com>
In-Reply-To: <20261202085352.74465-1-mbkchelofficialdev@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.56.2-9 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN6PR12MB8568:EE_|SJ0PR12MB7083:EE_
x-ms-office365-filtering-correlation-id: 579a298d-0596-4446-a574-08df52307832
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|7416014|23010399003|366016|1800799024|11063799006|22082099003|18002099003|56012099006|261028144727099003|261022105027099003|261026140227099003|10067099003|261026121527099003|38070700021;
x-microsoft-antispam-message-info: 6MDYeQ+ASqrVXdEWDgyPEhzuBv2vDkjvdMbTb+/4icunHkoID66op/m0YjDhN2PLUewO97tn0QaZdBf+IFeO3jYF6LhAe5Trq9sfqC9EvbWWIitt5PNHuPCRBeoRwZF/w+1a4ZuF1aH9zidSi3c+jxqQrh0kWm6+SUDYeJPhM3K4cG18c3FZQvnXwU5y4yw9/K/wEyy6VkIeEjCxDEzBidhCQ4inHCM7AiFza/9sZO7Wc/zu0xp5kcUK7bcDU+XLnkyxkrhuxZsu3vhh00YcSoFg71fargfvx8djRYeAQDr0yacpRa4qp9+vXH9EQExX5tXGTPTh3/Pv7gydqK5xkNwBHrAlTK29gm/c9Jkdi5QSk63ZEIVXUhRLJlRwefK7YlHtk3LeYVu6bhd6hf6U2Uxb27OS9HSVNaNjwAZmThaBmyfIsj3SO7L1x0UY6EXenqSRfMNBIPZwghCNT4eDl+uHaeb9QAaYe/CEi9X9AjdnoZ1TVa17SS5dVIhqdWf86z9qxB7m8mmlzUr2AGwMTpcDkgOuW/QJ9uUJlsGWOjIBeshsEFq+XEsGpzzmdbGpbwPnEu5voaYnLvAj6d+FAo/j7YrO3atBFYp3q0CtP02v3IKKwXQdeeIT3w3/x7LibJi4/7xlU57xAT88VRYpNqFTnLKks+JNKcv1mgdz20QYdedqxZEpAqtrC9COPlVa3kU1ulbgQPNPK3WVSd9njnu8dk66Dw802yuJPZAiG0E=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN6PR12MB8568.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(11063799006)(22082099003)(18002099003)(56012099006)(261028144727099003)(261022105027099003)(261026140227099003)(10067099003)(261026121527099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?WXh6MjAxWHZ4N0tPMWxQSXBnd29PRTRiZjIwWkFJS2FKVCsxQVVSVVNpcjZM?=
 =?utf-8?B?RUNVdDNmU0NiRVY4M0hHUjREQnU0bVg3Z1hjc3lMdi85YXUxZ0FRSTJDOGtO?=
 =?utf-8?B?Q1VXNGdhZVgrdU9SdkxHTDFMcWVSbW00TE03a2tWV3RsaU5RQ0JMYXFRQmFv?=
 =?utf-8?B?V1VzazhaVDVrUUpuL3VuMWJPTElVY3gzWEI2MTV6L0F3RVFpSG9UWnh4Z3dL?=
 =?utf-8?B?YWRSd1pnd3EzNC9aY0EwTTJ3emdiZWl2bk5uNTJTajYxZXhZQkhibllzeU95?=
 =?utf-8?B?N0I3eGp4M2J6emNEeE9mQmlGYXgwL2Vra0dDT3JXZllpTWlxWG9UamNJQ2Zl?=
 =?utf-8?B?Vml3cXlSQWQyYUdFb204bm53dWh2Y1crUTQ5UXhBdnlrTS95bWFTRE9GT2lN?=
 =?utf-8?B?d3JVL3FRZFNFSEpuZy9BZTZBZWpLQklpTlpaMXN5YitOazJLYmJpdEMrQTRt?=
 =?utf-8?B?WCtFbldhOFZKVXkxdkJKWlBuWjZQSXBSaGJsbXppdlQ1UjFNdS9qbWFaenEy?=
 =?utf-8?B?cXBuNzViNnR6dEZqV1JaSUJDQWtQVXY2TS9LcWZybEtyMldUanluaGc0TFFz?=
 =?utf-8?B?cHd2RDJ2Ym5vUE1OVHBuSzVwT2UvYlhTR1dZUm45OTBLeER5bW02dEZGK2hG?=
 =?utf-8?B?NUs2bXRpN1BkdWtYTS92UzFYend6QzFJUFdmRW1kMm9OeVlobzdXcityYjVm?=
 =?utf-8?B?VUw2Vk9kMnFCdmRONmdIL2JTT2lQUEdYdnhLdHIxQXBuWjhyLzcvcC8xZlNN?=
 =?utf-8?B?SUVKK2lZV3I4amJlcW93VWVNOHZRZ2VUdnZsZklYbVcxUDlUOElKTUVzQ0pD?=
 =?utf-8?B?TTJuYjFOcG1UeHFvYWdWS1AwRXEyemkyVDBMNlFkN2VSYkdFTnFoc2Zsa3lC?=
 =?utf-8?B?N0ppQVVObFRlbDVCdDJ2WjNtM0hoblZCU0dJRVNkWlloTjloRnBiVHNFcHpz?=
 =?utf-8?B?QVZRaE5qWUY5dmpmcXRNUHpNcHRacFhVOFdhMXNMYXVsdytSd0p0NEdXQy9V?=
 =?utf-8?B?RTFpQjBCM3Y1ZXhPc2p6U3Z5aDA0UklKQmRxaEFlOXREeTBYMXFJZnpuZ1lE?=
 =?utf-8?B?NmVrTG9qbVk5V1pEV3hjb1JQQVFRV3piekRYaEhhekM3bTl3eFdTTDhXa01x?=
 =?utf-8?B?dE9wKzF0ejNrSmRURE5RandrZVVmeVczTExuRktsN3kybUtHRUpnL1hreUJm?=
 =?utf-8?B?L0RBMERTb2hrak42VHN2VlVYcGNUcjZlcE5qalBncTNIc09wVEk5QlBTUG9u?=
 =?utf-8?B?ZWdtVXBtT0hzcGp2SFkzV0VyS1p3QjZDeWZTRHdWbW43RUQ2aVZkajhVT2Ir?=
 =?utf-8?B?SzVzT2FQYit3cVdxaDNkVi9KZFltRWx3MzBHRHdIb0FxYzBBVXlqTEVxUlhn?=
 =?utf-8?B?QnE4eVB0dzE2MUtkSk5VNVJnczZ6T2JBN25Xa3psOFM5a2FhVzJvMjV6WHNB?=
 =?utf-8?B?S0ZKb05QSmxHaXNtKzY0a2V2TmFxVE14OENwdVVDUzQzSGl5NDdqWkRxRU5E?=
 =?utf-8?B?Uit6cVdyc0VaNkhKdEc0NWliL1ZYcU5yWDdPU3BDOWwzUkNkREdQMG9ONFdZ?=
 =?utf-8?B?bG94MnNpYy9yeE9YUDRrWVVROHR0K0k3cVdrSWxkM1UraUpPY0tVVldnQjZi?=
 =?utf-8?B?NnlTdzZLdmZqdHN3MDhqYlc1NjB5MUFQdGI3UTNoekdTbHJYbHY5Tzd2MEEz?=
 =?utf-8?B?TkNob2hLRUJ0Z2xJSU9SVUk1bVAvbm9uZyt0S09qajdZK3FGOFhIZmorTUF2?=
 =?utf-8?B?OXVtelloRjZvOXNnRk1IbDJtYnJMU2tTbVZsS1VOSHVuVUxJKytxRWhzd0JP?=
 =?utf-8?B?eG9XYXIwemZBZzlmUHNZRit3ZzFUdWZrRjc2Zlh6MVBiOGM1ZWJJQXd0WnZ6?=
 =?utf-8?B?QUJxZ2I2M0Q1RW5mUVp6TjVqMzR4OE5aUzJZaWc4U0piZnpUb0ZwOUZIb2tj?=
 =?utf-8?B?U2lZc2haRm5wWEJpTzErNDhUV0I2eWhkUjJNWUFqOURsWGlkQ2wrVEVOY1hL?=
 =?utf-8?B?SGxjSFlKU2RFUnFPUGsxY0lud2NSVk9UYW9MemNnMHNLdmdhbzNVTDZWaDg3?=
 =?utf-8?B?d1BhcTEyaldybytXb1lwSGkzYVNXMkRoUUhFQ05sWjBmRVp5YmQwZjVQbm1s?=
 =?utf-8?B?b1JkaWMza2dWVlphY2RTOHA5a1JReXBBcVZ1bkIwSHUwcytxeVVoSnFYT01v?=
 =?utf-8?B?SHBJbFdlRVFzd1M0bCswb3k1c2VkYk9OVmVTekxsVjlJY2JFSm1NNDN5aXVT?=
 =?utf-8?B?SHdGdnNVYUtpdjQ0UW1WRnhac3RIbWFQOU1Na3crRkVtVWMydEtNRVN2Y1Vm?=
 =?utf-8?B?VkVqOGtFaEZ5S0Vsdk5aUkdyR2tJZ3hLL1pOZFQrZEZHZXZ5bzVTZz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <083491FD75A95744BDA690FEB78A64EE@namprd12.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN6PR12MB8568.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 579a298d-0596-4446-a574-08df52307832
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 18:00:23.7961 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: IVVjybdO4vtolxo83M4TJnBDbaEANHfmN9R84T9P5XHSYodymdz5lxpFwtnR5Yte1IAzIdtHkJlvQZcHjdZ2lQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB7083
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCAyMDI2LTEyLTAyIGF0IDEwOjUzICswMjAwLCBJdmFuIFR2ZXJkb2tobGViIHdyb3Rl
Og0KPiBUbHY6OmdldF9ieXRlcygpIHJldHVybnMgRUlOVkFMIHdoZW4gYSB0YWcgaXMgcHJlc2Vu
dCBidXQgaXRzDQo+IHZhbHVlIGlzIGVtcHR5LCB3aXRoIGEgVE9ETyB0byB1c2UgRU5PREFUQSBv
bmNlIGF2YWlsYWJsZS4NCj4gDQo+IEVOT0RBVEEgaXMgbm93IGRlZmluZWQgaW4gcnVzdC9rZXJu
ZWwvZXJyb3IucnMsIHNvIHJldHVybiBpdCBpbnN0ZWFkDQo+IGFuZCB1cGRhdGUgdGhlIGRvYyBj
b21tZW50IGFjY29yZGluZ2x5Lg0KPiANCj4gU2lnbmVkLW9mZi1ieTogSXZhbiBUdmVyZG9raGxl
YiA8bWJrY2hlbG9mZmljaWFsZGV2QGdtYWlsLmNvbT4NCg0KQWNrZWQtYnk6IFRpbXVyIFRhYmkg
PHR0YWJpQG52aWRpYS5jb20+DQoNCg==
