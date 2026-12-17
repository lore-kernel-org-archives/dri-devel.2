Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A5E606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JfB8NxmV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC32610F005;
	Thu, 17 Dec 2026 18:36:37 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011010.outbound.protection.outlook.com [52.101.52.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EDF3710F005;
 Thu, 17 Dec 2026 18:36:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P/SqUCJiBCZmE/Q+MGGAaLGlt8ldPv+nemY/k0LAGDWBTGOIt2RvtOp0wpSpLXhLRnLjcBDznNiq78gnJEjgijB7wZF3TrQToJbTEu9If7z0Hjy8Sle3gq0AihRFeSKmcbE4vO/7NaJ88wOi7P+cfqi5H1syG/ZgDxz7at16weoV623K85/WdaGhAVoqoqEpEv/PofNExZCDi/hvMsnOW1DD1Q0i0eEje9cQPWUru2kdqqwUIOn7ydzx75QemHae+Jsh6IkAJBKE9/xrv+b/Q2Ms9wnGYLdpYfKEKZOs1JTs3ABm4EOvt/Rfv0O3Hn5IvZILLML9XyRa6oaPyDe4iQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HjhY5y/A9FVLGKmyqg0qdorFsLLq8pPTwN4UIAba+ag=;
 b=drvBnR0L5vBVvPk1TTRGDSYKFKKdIp8kp1ZkjVG7ET8hlEZ1cKnm1P3cQFEel0bgUEXJbmORe1+cWuMmtebOJmUZ7Sx6GtOUa3ii8k00XnhSMfnhuvfHzKEmYINOmkCKjq4A9YKApMz05QyZ9z81RdOTjUWXAl5ZdRHgkqsCsC0wMiY8J+x3fCPFTqAcsKwfBHMYX2EjP5XiOwwlAcg3vTUuqDyhNc1Dn031SOYLEY7hwAfIJ02PqzR/atZzN2BhL35wJi/ofzfVK6cY7fB/BkPhnoYn9taIrSGH68jumHYc53JDjzhWuleIuAdAs2CfMG/xxHCuZMLxg6RcmcJ0Fg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HjhY5y/A9FVLGKmyqg0qdorFsLLq8pPTwN4UIAba+ag=;
 b=JfB8NxmVn6AY63p4x+3Fiv2ZLPxcD3C1agxEFQPK18TwBsCWHkGojTY0zKRCt+yq76J1lEdBG7MgFlQ8xoiBX4ohu4CAsa+m5pKWzGUXqgLHUi9YqdeqrwgIc9BgCK8FT6J8Aw08yVozJq04iHjvJ05w3oLfhtIs+bXFN+QYKxzmWx+zupmlcLvSPYV05q0VrMV9SQbS74I0YSOxgUOG0GKkcUbu8xiaAdWsga4hwv5R7X3rST4yr3o7lEFsf1aU70C7sPxCV06PQYlI5hLmtpQWVYk9HphoCcr0/6Hr9bRyNNI5H0SMd96inyCn8iibw8ZbqzsUdYHYJRzvoUSpyg==
Received: from MN6PR12MB8568.namprd12.prod.outlook.com (2603:10b6:208:471::19)
 by SJ5PPF0529573EF.namprd12.prod.outlook.com
 (2603:10b6:a0f:fc02::987) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 18:36:24 +0000
Received: from MN6PR12MB8568.namprd12.prod.outlook.com
 ([fe80::f13:fa29:e7b3:4d3a]) by MN6PR12MB8568.namprd12.prod.outlook.com
 ([fe80::f13:fa29:e7b3:4d3a%4]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 18:36:24 +0000
From: Timur Tabi <ttabi@nvidia.com>
To: "lyude.paul@maintainer.cc" <lyude.paul@maintainer.cc>,
 "jedacev07@gmail.com" <jedacev07@gmail.com>, "dakr@kernel.org"
 <dakr@kernel.org>
CC: "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "nouveau@lists.freedesktop.org" <nouveau@lists.freedesktop.org>,
 "airlied@gmail.com" <airlied@gmail.com>
Subject: Re: [RFC PATCH 0/2] drm/nouveau/gr: Try R580 firmware on GV100
Thread-Topic: [RFC PATCH 0/2] drm/nouveau/gr: Try R580 firmware on GV100
Thread-Index: AQHdjjvvTCHMhZu71ECq1MwNEtiQxLdhgXOAgAAIKgCAAATzgA==
Date: Thu, 17 Dec 2026 18:36:23 +0000
Message-ID: <1a9e856de4e4334881e427d633b5b33d0d8528af.camel@nvidia.com>
References: <179726111635.85809.18138761194638772466@gmail.com>
 <7dabdca9f391926580a63ca7051897acafb255e8.camel@nvidia.com>
 <70cb2066-524e-404f-a08c-39e273b2a72e@gmail.com>
In-Reply-To: <70cb2066-524e-404f-a08c-39e273b2a72e@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.56.2-9 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN6PR12MB8568:EE_|SJ5PPF0529573EF:EE_
x-ms-office365-filtering-correlation-id: 76601d7c-97c4-4667-57b1-08df5c6ca72d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|10070799003|23010399003|366016|376014|1800799024|56012099006|4143699003|11063799006|261009223027099003|38070700021|22082099003|18002099003|261102123227099003|261026121527099003|261022113327099003|261022075727099003|261028144727099003|261022115727099003|261022105027099003|261021121427099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info: BRfmCcVC/FOQpkDoEVU8HcEI+tKcBjzuZrNdXkr+x+Ju9Qd4P215AywurGVY0KPy09ljltMsFmg38hZFHtYP6VDJ4ttE56f93VV+vyvKxxjLkw/XQw6nUmrEYtuoQ7j3dnvIGoCEQE8vko8RYHdXkioE8PwLxTpYmVGWPCqIYKw1tAQNHVVkPXGVz5ZP4f5CbMJ/sUpYDhEHmkFNl2bibVReYix+iU6HT8/lY3vWc9DnIZ2pHaGWyKtPgzYjpgJsTA+2AcAAeuox8c+FaRquWTl0ljDgfDqKaawd3zyRtYoJFZOd9+2n3E0E9DgShNMu3NmIZTcubpFU7V4nL5Qs79N6iCTVQ0SIOiQghQRSVYfNQoE22TcyCwX4whAIx6goRdap+DAaVljLVIUou5GMQF2dIm0Gvn8SpiAR8gwt6cA/WOpxNrBp066wOsnJ/6utzNFjNxLHvwnqm8BxogBXvEojfvFKL8oU7EdbSGuFYiyk1PuBYgmjAAVz+RjbXjJGhqjzZXXLIcAcHPibi2Tncto/R5fZ4WgrmCNecrVV1V53hmUlhE4kwY4rCvJrHtRgPnl4e/daazDPTPUkwNp5Z2egAqvTSsbHQI576TxkDQd+aAXj5OvVG50V1NGP558fK/7qygpQ3W+dcoWQOMbHpnhTWV0QZImdgabruUCWxcLnBPyZCm/iR15HAsXITm6LV2lTJxk2ZvXvpSlmPax4kXm3jm4DTZUiL1z7fNPbq/o=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN6PR12MB8568.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(23010399003)(366016)(376014)(1800799024)(56012099006)(4143699003)(11063799006)(261009223027099003)(38070700021)(22082099003)(18002099003)(261102123227099003)(261026121527099003)(261022113327099003)(261022075727099003)(261028144727099003)(261022115727099003)(261022105027099003)(261021121427099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?azBCRTJicWtKc083N2FZbDdnZmVCOWVaaDFET2pwcFpXVUpLaDlKYzVxWGxl?=
 =?utf-8?B?UzUweTdaeXMvU0FYVmNycko3QkN3VGtNcCtDNXFURld1Mm1ESFdHRFROZmds?=
 =?utf-8?B?Vy9iMjRTVG5teVlQR1paTUYxUWZXaEMySFYxalc1RWJNeTFZRXR3VCtRTEQz?=
 =?utf-8?B?NkF6enp2QVRCR3BNdlZ1aWZTdFkvWmpJVjMwdTl3cCtNUHhsY0RwUXNvdTBK?=
 =?utf-8?B?QTRaNm8wTnJjTkM4SVd6YnhkV3g3THRaZ3JRSVZLS2FnS0UzSjU3Vzl6aGM1?=
 =?utf-8?B?ZkVjdzdLMVlubUVzZU9TL2ZKdWxmdFdRYStIL3FEREZabHdpN1JXZHpzVUFj?=
 =?utf-8?B?ak11ZnZ3S0Y3Yk83VDMvd0o0NXdOdFFlaTM0c2I0dUNITytMbjZIaFZmbkMv?=
 =?utf-8?B?cEt4OHBENDg1dTM2eDFMTyt6MWpFMUczeGdWdzJTMlBVTCtJZTc1TDBhVjl0?=
 =?utf-8?B?Ly9zYW9wTFVhWGxoYkl6cXE0YmlLRUtzaUVWakE5a0VOMklHZGlHWlJ4WXB5?=
 =?utf-8?B?cWsxMm5Beno5OWhqODZWc2ZYQVhsY21sYktkejVsQTViMld3Mlo3SEJNZkhP?=
 =?utf-8?B?ZWd1aFFmNTRxTXZOaUhIZTN5Qm1DUFVXOEc4TWxYai9ZSHY0R05pNCtINkow?=
 =?utf-8?B?cStBU0g1VkJBME9COXczUXlrSzljczFTRHAwQTlxOUh0TDVGUmw0NWM2N0xp?=
 =?utf-8?B?VFBQcUhXN2xmMlAwVGRxR1N4ZU9JQ2pBMHVOZko1TEVPS1hGeTJiT29Ib29V?=
 =?utf-8?B?R3NUeFdPaWE3bmVaV1R1c01kMjduaWpRaTlkUnY3dm1CSGduM0dDSlRmRVFm?=
 =?utf-8?B?RWRjZkR1cVdCdE1BSHowREhEdzBNNXplenZvYlRpSVg2OW1lZXlabzhKZEc2?=
 =?utf-8?B?ZW95WTF2K08zeHNGT01WRmZiMWlrckJzbm1MNTZCaUgwdnJBN0tiWXcxWERQ?=
 =?utf-8?B?cXJINjRCQ1dPY0QwMDFWYzUzNHdHdWVnbkNDUHFBbGRydzQrS1pjZjlicTl3?=
 =?utf-8?B?V1NYc2lpSExYa0ZtYVMrZS9LMHVjVjFqU2N1dmdERXo2T3BFcVlPc1FyZitT?=
 =?utf-8?B?SmlTeW52ZHFxZUtxd3FNMGNabXlMZDV5UDR6Yy90VnJRcnlKMTRZYUZuSEg2?=
 =?utf-8?B?RVhYTW1CUVhkZElneGhHL1plSFI5ZVlwZStsb1ZUWUlqYnA5UjM2eDJVa05H?=
 =?utf-8?B?UnNLS3FRbXFqdnhtZDBJL0YwMkJBbTZBTm1ObkxsRjlvZE42clRiSlhxWVB0?=
 =?utf-8?B?RnVTOWJNRTV6Vm9LbWtNMklVNTh0a05neGNiZUlqbjN1Ylp6WTgzMGExWFJx?=
 =?utf-8?B?cUp5VU9yNzNDcXN4VDdML29NMnowQ282dnF4VXNqZ1RTcmN4QmpXVVBjZWZ5?=
 =?utf-8?B?QmhJS0tOamNrU210U2NqSUNTbm15ekYyY0lsd0psTnRDUThtZThMbnhRZzhm?=
 =?utf-8?B?czdKWjBHb0VmNTRUSVJTb3B5Z3UxVkQ3OGVCQ2FwK0dPajlZSUdzem9NODg2?=
 =?utf-8?B?R0l0NUdPaUxMRFByWUxjTTByK0ZmOFlySW1MQXN6NXNZUEMxK25oY0VqMWlx?=
 =?utf-8?B?QTdVRnRkaXZXcHBpQ0p4YnNvQzNRY2hzRUpwZENNNmpBNWhwQXFrdE5rMjc5?=
 =?utf-8?B?ZUpyTmRVaThPVW40dVVsVjU1V2lPZTNBK0owOVdIS3NVcnBkNlN0TlJ2dG5N?=
 =?utf-8?B?dHR0WWl6aVNVckhuRUFDbXRza1Ivc2lpWjdGMy92ZDJ6RW81WlpTRjdPc2c1?=
 =?utf-8?B?bjlmblNYWGZQeERUN0pZYys0bzNRaEFKbmRqTytQT2ptNW5xeUQ4UGZyMG5q?=
 =?utf-8?B?UjRaVktRWEdzeW51STF6elU0cm1razlTdmJ1bFM5bW9mZm9ER213UmxQdit0?=
 =?utf-8?B?S1Z6cFF2WXJOa3lRV3ROdWg1RzdpMVpPK1FMeUdUVHNWbkJaR1VKcUpja2dr?=
 =?utf-8?B?VjBiU211VTUrVEtXRkpCT3NZK29NLzcyL0praVppTHN6T0hxMy9RY0xjdEc0?=
 =?utf-8?B?MVZuZ29XU1VteDl5VHNIdHF1cHhsUU1ESGRQUkREalFuc2NnUEdYNzh5TUlK?=
 =?utf-8?B?UEUvTnArQTRITVQ0N3UzTDBEQks0dlQycTBSdTlYWHp2T2ZIVkNxSGVJZlpU?=
 =?utf-8?B?cU9yVkdFM0lpT2VZVElkQkZRUzZyUmdaUFNwWXc2Ui9OS2hjUHl6Y0FEdFg1?=
 =?utf-8?B?cVZHMEI1Nm8vTHZZNEMweG5qVGtLY1dPLzRDeDFSczJFQkFsOVpwNXJtbmd5?=
 =?utf-8?B?U3BIM2VCRG4xaTBIUVJXVSttVmhwYUlkZWVTQVVnTks1dnhmelc5dEdnMENi?=
 =?utf-8?B?RnUrRkFKZlN3bkhnYk9wUVR6Y3J1TmVDQ3EyQ0R5bVEzdXkxejJ5ZXJRYXBV?=
 =?utf-8?Q?EumlT1kr+n8uI1yW1gmS1epiIpWx71BvlHtNoJ1RBNGBp?=
x-ms-exchange-antispam-messagedata-1: tvx8a2ZeBT9sjg==
Content-Type: text/plain; charset="utf-8"
Content-ID: <10279576DC56194BB59AF2BC5FA5428B@namprd12.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN6PR12MB8568.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 76601d7c-97c4-4667-57b1-08df5c6ca72d
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 18:36:24.0480 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: RIRDkv9Fa8lyDDLb5xTvs0hQbT2E2tP3BtOnHAkbGoPtuX0cdD6UyS5tRLuygiuEJKhWPxuKrDbye9sUSCEbow==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF0529573EF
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

T24gVGh1LCAyMDI2LTEyLTE3IGF0IDE0OjE4IC0wNDAwLCBqZWQgd3JvdGU6DQo+IEhpIFRpbXVy
LA0KPiANCj4gVGhhbmtzIGZvciBnZXR0aW5nIGJhY2sgdG8gbWUuIEp1c3QgdG8gY2xhcmlmeSwg
SSdtIHRhcmdldGluZyB0aGUgDQo+IHN0YW5kYWxvbmUgRkVDUyBhbmQgR1BDQ1MgZmlybXdhcmUg
b24gR1YxMDAgaGVyZS4gTm91dmVhdSBkb2Vzbid0IHVzZSANCj4gR1NQLVJNIG9uIFZvbHRhLCB3
aGljaCBpcyB3aHkgSSB3ZW50IHdpdGggUjU4MCwgdGhlIGxhc3QgZHJpdmVyIGJyYW5jaCANCj4g
c3VwcG9ydGluZyBpdC4NCg0KQWgsIGluIHRoYXQgY2FzZSwgdmVyeSBsaXR0bGUgb2Ygd2hhdCBJ
IHNhaWQgYXBwbGllcyENCg0KPiBUaGUgdHdlbHZlIGZpbGVzIHdvdWxkIGFkZCBhYm91dCA4MyBL
aUIgdW5jb21wcmVzc2VkLiBUaGUgaW1hZ2VzIA0KPiBjdXJyZW50bHkgaW4gbGludXgtZmlybXdh
cmUgZGF0ZSBiYWNrIHRvIEF1Z3VzdCAyMDE3LCB3aGlsZSB0aGUgb25lcyBJIA0KPiBmb3VuZCBp
biA1ODAuMTk2LjExIGRhdGUgdG8gSmFudWFyeSAyMDI1Lg0KPiANCj4gV291bGQgTlZJRElBIGJl
IHdpbGxpbmcgdG8gcHVibGlzaCB0aG9zZSBpbWFnZXM/IEkgaGFkIGEgbG9vayBhdCANCj4gZXh0
cmFjdC1maXJtd2FyZS1ub3V2ZWF1LnB5LCBidXQgaXQgYXBwZWFycyB0byB0YXJnZXQgR1NQLVJN
LiBJcyB0aGVyZSBhIA0KPiBzZXBhcmF0ZSB0b29sIGZvciBleHRyYWN0aW5nIGZpcm13YXJlIGZv
ciBwcmUtVHVyaW5nIEdQVXM/DQoNCkFoLCB0aGF0J3MgYSBiaWcgcXVlc3Rpb24gdG8gYXNrIHJp
Z2h0IGJlZm9yZSBJIGdvIG9uIHZhY2F0aW9uLg0KDQpUaGVyZSdzIG5vIHN1Y2ggdG9vbCB0byBt
eSBrbm93bGVkZ2UuICBGb3IgcHJlLUdTUCBmaXJtd2FyZSwgc29tZW9uZSBlbHNlIGluIHRoZSBj
b21wYW55IGhhbmRsZWQNCnRoYXQgaW4gdGhlIHBhc3QsIGFuZCBJIGJlbGlldmUgdGhlIHByb2Nl
c3Mgd2FzIG1vc3RseSBtYW51YWwgYW5kIHJlcXVpcmVkIGxlZ2FsIGFwcHJvdmFsIGluDQphZHZh
bmNlLg0KDQpZb3UgbWlnaHQgYmUgYWJsZSB0byBoYWNrIHVwIHRoZSBzY3JpcHQgdG8gZXh0cmFj
dCB0aGUgaW1hZ2VzIHlvdSBkbyB3YW50LCBpZiB5b3UgY2FuIGZpbmQgdGhlbQ0KaW4gdGhlIG9w
ZW5ybSBzb3VyY2UgY29kZS4gIEknbSBjdXJyZW50bHkgbm90IGluIGEgcG9zaXRpb24gdG8gbG9v
ayB0aGF0IHVwLg0KDQpSZW1pbmQgbWUgYWZ0ZXIgdGhlIE5ldyBZZWFyLCBhbmQgSSB3aWxsIGhl
bHAgeW91IG91dC4NCg==
