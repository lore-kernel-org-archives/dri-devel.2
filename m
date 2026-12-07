Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91EAE606A333
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=XsUczbb8;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=MAWRdlh5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F172B10E37F;
	Mon,  7 Dec 2026 12:39:54 +0000 (UTC)
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com
 [148.163.154.28])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DBB0A10E37F
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 12:39:42 +0000 (UTC)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
 by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7AQUi8101042; Mon, 7 Dec 2026 06:39:25 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=j0fOiMqa8Bi5X81iXEGeavomgdxn1zzQQbWw1bCvx
 fw=; b=XsUczbb8SdjuAp8zfAYX8EnlKcKNMeplaBgfgor5c/r1TA1x5wJW+sPEM
 VUzmjxC6CwZs54GqvAdYfjarme6Z6l8o3GiQr/mzhaySY/4qEqry/uFkFWAfHWlm
 TD2nmi341qPk/e6GD9QTSpid7guTgLUd8Ly7j3agI1YRIUlSz+2gGVeg7drUdOYD
 A5FmlhQvZXosqXgUOm8sMVGT70+F7EsY70AVEYCFuUki4DU7iNyB23stHx4epZXX
 1hqqX5Z5xd5sGIDHybLYcgvKJJQOwZyDTlFmnx6ffsaZNqmf6X+bTiJ2dOZVjZE1
 HaUhCXaqWJrPCYIJpuZsRmZON/usQ==
Received: from bn1pr04cu002.outbound.protection.outlook.com
 (mail-eastus2azon11010002.outbound.protection.outlook.com [52.101.56.2])
 by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jd2v9dd0n-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 07 Dec 2026 06:39:25 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=btNWe27LsHqD7g5iqxE13hKv0+pNY455GMbhEJ0KYsfgMgct03YmlhOAtGqQ0zcsXB8IXBWApSL4wO6x3pfcHpuimB+Xnqi6AHzDKzsIvck9UNd2RSuNL2yRqOpNcNkaaZ2/elhqXyQaitrx9l5W9vvDtLMBUQoRG69b07xS0zMUBuzzphj0cDM9EbhcbPH1kUZNeh+qbfjAX6Q2DxTY7ckOvvYHJbQPW5ERDWsvi5KxCx3TqVN5+P/ZYGhep461Qs9FAVk1430pLNHCsZAL+v8xlbRVt8vxHfbaIRdtkjfFTxw0efRtAoBntOeACtiITYaumTp2/Y8untO8vFa4VQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j0fOiMqa8Bi5X81iXEGeavomgdxn1zzQQbWw1bCvxfw=;
 b=mao5jC+wsWvGbRaMgLSZFCuKJs452SQAkfW9KsUvlhmLIiReXe/SShsSRdlyM52G0Iy9L9PGeIj3ZDs5NsFR7FfXZcW6U3hBrBDdIiPnBCxWYtLXjgId3n3EC4DvPx5UsETYxUi73ZFh/psV8fa/XZkgl8KC3gej3hRT7BXwSZauiaC4Nai22Nn8Ak+D0x6kYjRThqfPGDeqozNImzYbyEqpz9hpZtOPKmbBkjKKjItDR8KGgVD8V4wGxdpwUYNkGaynV6t1SdQ9g0o3DazXoLbd59PkCyJZFLiy8ie/7UWkcNamFhwOMHSkedPX7/uGJzVfNDtmK0tnDdeLP4m6hQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ti.com; dmarc=pass action=none header.from=ti.com; dkim=pass
 header.d=ti.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j0fOiMqa8Bi5X81iXEGeavomgdxn1zzQQbWw1bCvxfw=;
 b=MAWRdlh5gMmJqbpsWnjgGUPZ0i4oqJLSsoJcsG99grxypr6w1/XxS0Bc8VNi5qvteBQSPw8qKGCAMWl5gj5syzyXq+L8q+Tn3JvyDnk3LkeK1TZQ4i09MtvbJGRZjGjUOA0xFQ94G9Doi8zjXiqek09UMXJV90HCrMyrAsvXRLU=
Received: from BN0PR10MB5285.namprd10.prod.outlook.com (2603:10b6:408:12e::15)
 by SJ0PR10MB4719.namprd10.prod.outlook.com (2603:10b6:a03:2d1::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:39:23 +0000
Received: from BN0PR10MB5285.namprd10.prod.outlook.com
 ([fe80::917d:ff20:de59:442a]) by BN0PR10MB5285.namprd10.prod.outlook.com
 ([fe80::917d:ff20:de59:442a%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:39:23 +0000
From: "Thakkar, Devarsh" <devarsht@ti.com>
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, Andrzej Hajda
 <andrzej.hajda@intel.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 Robert Foss <rfoss@kernel.org>, Laurent Pinchart
 <Laurent.pinchart@ideasonboard.com>, Jonas Karlman <jonas@kwiboo.se>,
 Jernej Skrabec <jernej.skrabec@gmail.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
CC: "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 3/3] drm/bridge: cdns-dsi: Fix mode and bus flags
Thread-Topic: [PATCH v2 3/3] drm/bridge: cdns-dsi: Fix mode and bus flags
Thread-Index: AQHdProDR0RPFG0zvUaqkpVN+SXZiLdSEoKA
Date: Mon, 7 Dec 2026 12:39:23 +0000
Message-ID: <d7f42a31-e533-4a4c-9667-d82f35e14c72@ti.com>
References: <20260907-cdns-dsi-fixes-v2-0-96d9b116e9bc@ideasonboard.com>
 <20260907-cdns-dsi-fixes-v2-3-96d9b116e9bc@ideasonboard.com>
In-Reply-To: <20260907-cdns-dsi-fixes-v2-3-96d9b116e9bc@ideasonboard.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ti.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN0PR10MB5285:EE_|SJ0PR10MB4719:EE_
x-ms-office365-filtering-correlation-id: 9ef4cff2-e883-4487-4147-08df545f1f30
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|7416014|23010399003|376014|1800799024|4143699003|261009221227099003|261009220027099003|261009223327099003|261009223027099003|261009221727099003|261021123027099003|261021121427099003|921020|22082099003|18002099003|261102123227099003|56012099006|261022105027099003|261026140227099003|261026121527099003|261028144727099003|10067099003|38070700021;
x-microsoft-antispam-message-info: hZWk3Ztp0xpUllZAlIDUQPlSuL2+9VVR0gJq5G9Cszj6okZCF/tSVq53MGMK8J3K+M0i7ZjYWfE3DPKhoIEFzofxrpgV3gaWigWt9JwbXsl7Rn+tAzEgdHl8Kl8Y9sf2XJ6rPdRkhnV1ImEalMBtKLBKrTF23z5suaslxPpnUmy7RenSbTDx1wdOM32w6Se4QFLB3Aq4Cbo9P1hKEfS8v60ackCzKonpa6HEHm4BN5zsWvG/GiukZkf8RkLZZPS5OOMzOA1jWd4n3Pa7YVGuqNg8Hz2uqvUUFy4KUP3rujA5tKfqkYBCZ/Jmuhz7KvwVZu5dwMHnAUbO73nsyHHDpJ0d8/LyBkjVUEWY793qHSkGF4mSOEbxabINxuP5ks2RmE6VSNQgC9hmEVccow7Uc+8RUjro00K2dtiCdAtJ4DYtqtZpZlcyX8W/dPBOCeL689iZ2+XQOov2w2arKiGC5ys/Oss+btk2GoYAf3AoqjyX1cJII/mBnH65PT4yigl7xTahPtbXTwWZHhh+KjL/wp5rnlw4HFdHuezRFaIqcgBOtV+18TBGRGPrXdYPBd0TQpHpY2mbjJUduYcyo/gH3FpGh94JJI3E5rWJSB/xT4Icl8GNONO74LT/Sv4TJMuMxEFEABeMB8eACF/Oixv7CXX1sehz3Eqv6OviICz6WwimWvtZFUuKk0DMwQNjW0+5BJnZiCGV0K1eTARasKwEYGMg5+tSY5OSGmWeOLRfZ00c/vsrSzcdeTOyEYaNQnfw
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB5285.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(7416014)(23010399003)(376014)(1800799024)(4143699003)(261009221227099003)(261009220027099003)(261009223327099003)(261009223027099003)(261009221727099003)(261021123027099003)(261021121427099003)(921020)(22082099003)(18002099003)(261102123227099003)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?YS9KZ1kvZFNvd2lnZFg3dkNQd0YvbStBdVhFckg0enRMZlk5S29OQjlKNTlZ?=
 =?utf-8?B?S09vNFJ5QXliVUNna0h3VnN2MkxGNjlCSjR2ZGkxVlZsTjBEUThiRTAwZ1FK?=
 =?utf-8?B?dk5XbjdBaXE5N01DWkNFWW4vdHRZQzVLY2QxWnF6THhRQncvVTNGVVNva05D?=
 =?utf-8?B?ZHZ6Q0JTaVg2czdsZUU1ZWN5NmJRVmZyUThpNzVoUFF1UnR1KzhkWStHTWlP?=
 =?utf-8?B?NmkyNHp5Unl0MnhRM1FUSTdmTThjRlpJMnlaTEhlTkdzckJXZlpaRVcycks4?=
 =?utf-8?B?NUl4RGlodlpxTjBBaUd6eUxsTzBrMnlOa3pEQVAwOVluRnFCTHJvaUFDUmFU?=
 =?utf-8?B?dHRCU2xJL2xDcGlZamFaL05pVkVKYTRsNW1IWCtYcEcrenBHM1NKQTJQbHdS?=
 =?utf-8?B?YzZ1YzdncEp4K1JBZ3Qyb082RzlDbkRwcElvLzByN1lvRE52b0RnTS9tZG51?=
 =?utf-8?B?Yk4rSGlYMEl3VHM0VDZ0aHhteXJ3UG1yUExOZ3FkNDk5MVdsUzJXRzRJUndM?=
 =?utf-8?B?d1hseDZLc0xUWndCWU1JMk1wZi9qeGZPcU90N0JVOTRTMk1yakZhWFpPam1p?=
 =?utf-8?B?U3drM3FMMExzenc3ZFAvZjFWZm5jdUF5VFRuTzZnNFVXZW1uS2lhOTg1NjAw?=
 =?utf-8?B?dXd2OERleE56SHd5emZZOXplMkJKTWI2TXdnTTFzeTNKK0ZIZzhqdzhOZ1JL?=
 =?utf-8?B?bENsZ2hycUQ4TDFPc1lDMzNucWNCQzJOakRMbDRtb3dpWWxiQlRWU1RrekVU?=
 =?utf-8?B?WmlZZDBxMjYrckdvWWJCVGNhaFhmU3c1NEdpa3A3RmRNdmljQS9lanVxQ3ps?=
 =?utf-8?B?dzRGcGNRVW5XSmE1eTdJdXhDTjdvTURvMW5HOFFWejNleWFLci9DMllJUERw?=
 =?utf-8?B?Z3JkQklzTlNIYS9vMW5YaUZhekh5ZThmYlB2Sk1RYmMza002aEw0OFdJVVpo?=
 =?utf-8?B?RTVicjJOZ0l5S25qQUpzLzVlQ2hsd21LR1pDendnN0JQMzIxRk5JL1Iwb2J0?=
 =?utf-8?B?MTUxN3ZZdjdSWXo4dUtIemdUMW1ySkQyaE1YUW93Uis1ZE9wN1dicGthS0Mr?=
 =?utf-8?B?RnlJakhqdTRYZTRxSjA3bUtZZk5rbGNpSTVrdFA5SWl0US9UeHFKbVd6NWV2?=
 =?utf-8?B?dzFIVlRocVVOdVBJK1gvYVpnK0FyUStEZjErSVJ6T1pRSUN0U25aM25UdXNT?=
 =?utf-8?B?TndsMzBzazdGaWZrTFhQampteCttNHlBT2U0OWc2K05iODR3dHJucWdDMWZj?=
 =?utf-8?B?QlRlTU84eDJRNUVTTFZjK0ZaY09INDBLd3VGQ0xwR29wUDBBUUFWQUQyRkVm?=
 =?utf-8?B?OU1KWDNGV0xNZURWWlpYS01BM3lCeVVHR0ZZRXFKV2MreUtzOVg2ZmF2S0lw?=
 =?utf-8?B?bUI5dXVGc3ZwM2ViL3dYV2VCTCtWcnpEQU1KR0s1MW9xYnlGL1Irb3ZYd3JR?=
 =?utf-8?B?dzBveDYvaERwOUIyYzhEcHJwc3JtQzc5SlFydHRNWVZpakxLU09GVlYvVWhV?=
 =?utf-8?B?V296c3EzOTd2WTAwamxiL3dhblF5OGs0NkNnZWRRaHM0KzFzWmNHM21lSEts?=
 =?utf-8?B?N0hJdWoyZXg3ak9iMjc0ekFxZHNrZUJaN1lYNTkzeXU4Z1JITGdnUXVUL0dr?=
 =?utf-8?B?cmpUamdVeTR2MFNFTjcrSmN0T0J6S1JQRkdUem5kYUc4RGhhd3NCZk5wQ3JB?=
 =?utf-8?B?YUFVTGZ2V0lxVU5KVkV3V04vZzI5MURVN2xMKzdKWFNCbC9USWgzZFZ3VGtt?=
 =?utf-8?B?c2VJdmM2Q0xoaEFjQlQzU2o4d05OcHNLdFByYUNlSFY1YlhIblk0Z0wwdEJp?=
 =?utf-8?B?YlBUM1R0QmI4ZjVlZWcrZ2FLdGRIalVzSC9yM2o1THQrL2Y1U0RFQmFNRXVK?=
 =?utf-8?B?TlNzUk00L21XRUxWcjhZc1plQ21KUk5wMEdlRDZ4Z3FIRlZWdnMrMnp0cmM5?=
 =?utf-8?B?Smtva2Z1RVdpbTRrWlFLWUhBQW83SDhRYVpBUXVITjBJWnY5TFdTYlRpMndl?=
 =?utf-8?B?ZVBjN29WM0owQ3JjNnhuSkFhZ2JjcWRpTi8yMGNBWjRiQ3d0UC9KNUNmQzNV?=
 =?utf-8?B?bmJwci9pc3REQk04dDBVK2ZZWEs4M25hTHBQalU1U1RkQ0lSbGlpbGUwd2JK?=
 =?utf-8?B?WEF0MFRBRkJBVlVKU2pkUE5YWWVuTkxhOWk3TVVQZTJzL0tWaEdUUXNIQnRT?=
 =?utf-8?B?UzRpQTNpZVkvamF3MXQ2RjRhSGkxN1JQMjZHQ1o0QW8rU2F2UlRpdlEwRVEy?=
 =?utf-8?B?d3hsOU9qLzNGR1pZVEdESkw4VEJuWEFOZE5TcXZXaURFVFBLWmplY2crZ3lL?=
 =?utf-8?Q?ULczRDEJg4QpiTP4oP?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <34C2C4C3E75E4840B8DF57AB8CFBA333@namprd10.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: dX4xtlv6GMsFWfK/IiFPKjGCrTLQwa6Yim8yUVR/9/2J3jrIRmiRykYIiI/xP7D6cUKemZ+P5vYvucHs7DQYoG200W/gdLkD38Bleik7xdaq44Y8f/0Utc6jhWeoA8+Vl3oRSFDCN3S/nCf6WQkvbIJeQc0s3ZZnNzJ/osiorgGuVA2l1ygw/pqflge31tiR5/3V98vJ7a4vmiLkooeGC0LDoCbQLx/qpi1TcT5R7OgC9Lvkd+iTt3NegS8BZIB4EUSr2FOC1caJisDM6yKHDfHvNhrAeA3ws7wBpHRGm2h7QNnfI+AAPCAjrPILvImHe2fPMKBDIgCEDMoumfhbJQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB5285.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9ef4cff2-e883-4487-4147-08df545f1f30
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 12:39:23.1566 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Dm+adV3Zwc+MDxIXfleUQDK6CwWUs2UQGwfgk7Qx9dQj2QaLWvodrgy4glA9SeU/
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB4719
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX7d1HO3CGV+En
 hn2ahPQKgk2EOHh0RQHoHXaGwWACoo62b3NHlKVUwKOArG5t1jzpxB/usk0Xw1RI0VKZsRMyl8a
 24JqjWyhzbmovIiAuZKVMiVuxclgA9A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfXyNUDQOG6+NPX
 bfjrSUdkdvdxoxoxS6ovkPx8NtjKRAAqZvK34Nfi0mqNXGSQ+bhtY7jAeAMZeMnARVhCfTks3Bc
 +KUgdpYyPxvaMgPA7pv/NeBtKuyhIFOfFIEPvDJXXLrjJye9Jjoa+gAzyBSpN0yKDw1ryuHC4mM
 4wwKPbuY62iA5kmvgj0iaDoluyZ4CaypqMSVGCVlniO6omF8SKh/matAX74wbJUYz4f0QarOu3C
 LdI/30/ZOoFKRNs5RGnnT/qO0k5Z1kvmZtVIW69d60sfxCHrJNjyye6k8RKfhdjOY5jM0C56n06
 9T8jOlflg9z2WRc70e0B5Mp6O6JC2KUt4Xhf8xGhK2yr7h5+BdeF/nkaLH/OY93w6nbkuAvq9M7
 XKS9dPp8LMG+ocIZ/P7QPJkWMsp/TNXBSvPsYpwu9s4LHh52/VyuiwhxwxKYXowLIrlA/CKT1tM
 K1EvxG/A+AYLGNT2HBA==
X-Authority-Analysis: v=2.4 cv=dsxOmFg4 c=1 sm=1 tr=0 ts=6b16a8fd cx=c_pps
 a=l7cXxZGRKbMfBYROU17HtA==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22 a=P1BnusSwAAAA:8
 a=C1Gh-oF_YPuM3TaQaFoA:9 a=QEXdDO2ut3YA:10 a=D0XLA9XvdZm18NrgonBM:22
X-Proofpoint-ORIG-GUID: SLKbyMkzVdnqAS2sXsNLZtYNrO40KwwD
X-Proofpoint-GUID: SLKbyMkzVdnqAS2sXsNLZtYNrO40KwwD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 malwarescore=0 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040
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

SGkgVG9taSwNCg0KVGhhbmtzIGZvciB0aGUgcGF0Y2guDQoNCk9uIDA3LzA5LzI2IDE2OjQzLCBU
b21pIFZhbGtlaW5lbiB3cm90ZToNCj4gVGhlIGRyaXZlciBhZGp1c3RzIHRoZSBmbGFncyBpbiBh
ZGp1c3RlZF9tb2RlIHRvIGZvcmNlIHRoZSBzb3VyY2UgdG8NCj4gc2VuZCBuZWdhdGl2ZSBzeW5j
cy4gSG93ZXZlciwgY2Rucy1kc2kgYWxzbyByZXF1aXJlcyBERSBoaWdoLCB3aGljaCBpcw0KPiBu
b3QgaGFuZGxlZCBhdCBhbGwuDQo+IA0KPiBBZGQgdGhlIGNvcnJlY3QgREUgaGlnaCwgYWxvbmcg
d2l0aCBleHBsaWNpdCBkcml2ZSBmbGFncywgdmlhDQo+IGJyaWRnZV9zdGF0ZS0+aW5wdXRfYnVz
X2NmZy5mbGFncy4NCj4gDQo+IEFsc28gbWFrZSB0aGUgbW9kZSBmbGFncyBtb3JlIHJvYnVzdDog
aW5zdGVhZCBvZiBwYXNzaW5nIHRoZSBmbGFncw0KPiBmb3J3YXJkIHdpdGggY29ycmVjdGVkIGgv
diBzeW5jcywganVzdCBzZXQgdGhlIGZ1bGwgZmxhZ3MgdmFyaWFibGUsIGFzDQo+IHRoZXJlJ3Mg
bm8gcmVhc29uIHRvIHBhc3MgYW55IGZsYWdzIGZyb20gdGhlIGNvbm5lY3RvciBzaWRlIHRvIHRo
ZQ0KPiBzb3VyY2UuDQo+IA0KPiBGaXhlczogZTE5MjMzOTU1ZDllICgiZHJtL2JyaWRnZTogQWRk
IENhZGVuY2UgRFNJIGRyaXZlciIpDQo+IFNpZ25lZC1vZmYtYnk6IFRvbWkgVmFsa2VpbmVuIDx0
b21pLnZhbGtlaW5lbkBpZGVhc29uYm9hcmQuY29tPg0KPiAtLS0NCj4gIGRyaXZlcnMvZ3B1L2Ry
bS9icmlkZ2UvY2FkZW5jZS9jZG5zLWRzaS1jb3JlLmMgfCA4ICsrKysrLS0tDQo+ICAxIGZpbGUg
Y2hhbmdlZCwgNSBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQ0KPiANCj4gZGlmZiAtLWdp
dCBhL2RyaXZlcnMvZ3B1L2RybS9icmlkZ2UvY2FkZW5jZS9jZG5zLWRzaS1jb3JlLmMgYi9kcml2
ZXJzL2dwdS9kcm0vYnJpZGdlL2NhZGVuY2UvY2Rucy1kc2ktY29yZS5jDQo+IGluZGV4IGI5Yzg3
ZjEzMTc3YS4uZWJhYTA2MDAyNWE5IDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vYnJp
ZGdlL2NhZGVuY2UvY2Rucy1kc2ktY29yZS5jDQo+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9icmlk
Z2UvY2FkZW5jZS9jZG5zLWRzaS1jb3JlLmMNCj4gQEAgLTk2Nyw5ICs5NjcsMTEgQEAgc3RhdGlj
IGludCBjZG5zX2RzaV9icmlkZ2VfYXRvbWljX2NoZWNrKHN0cnVjdCBkcm1fYnJpZGdlICpicmlk
Z2UsDQo+ICAJc3RydWN0IHZpZGVvbW9kZSB2bTsNCj4gIAlsb25nIHBjbGs7DQo+ICANCj4gLQkv
KiBjZG5zLWRzaSByZXF1aXJlcyBuZWdhdGl2ZSBzeW5jcyAqLw0KPiAtCWFkanVzdGVkX21vZGUt
PmZsYWdzICY9IH4oRFJNX01PREVfRkxBR19QSFNZTkMgfCBEUk1fTU9ERV9GTEFHX1BWU1lOQyk7
DQo+IC0JYWRqdXN0ZWRfbW9kZS0+ZmxhZ3MgfD0gRFJNX01PREVfRkxBR19OSFNZTkMgfCBEUk1f
TU9ERV9GTEFHX05WU1lOQzsNCj4gKwkvKiBjZG5zLWRzaSByZXF1aXJlcyBuZWdhdGl2ZSBzeW5j
cywgYW5kIERFIGhpZ2ggKi8NCj4gKwlhZGp1c3RlZF9tb2RlLT5mbGFncyA9IERSTV9NT0RFX0ZM
QUdfTkhTWU5DIHwgRFJNX01PREVfRkxBR19OVlNZTkM7DQo+ICsJYnJpZGdlX3N0YXRlLT5pbnB1
dF9idXNfY2ZnLmZsYWdzID0gRFJNX0JVU19GTEFHX0RFX0hJR0ggfA0KPiArCQkJCQkgICAgRFJN
X0JVU19GTEFHX1BJWERBVEFfRFJJVkVfUE9TRURHRSB8DQo+ICsJCQkJCSAgICBEUk1fQlVTX0ZM
QUdfU1lOQ19EUklWRV9QT1NFREdFOw0KDQpDb21taXQgbXNnIHNheXMgb25seSBhYm91dCBERV9I
SUdIIChhbmQgdGhhdCBtYXRjaGVzIHRoZSBjb250cm9sbGVyDQpkb2N1bWVudGF0aW9uIHRvbykg
YnV0IGFib3ZlIGNvZGUgYWxzbyBzZXRzIFBJWERBVEEgYW5kIFNZTkNfRFJJVkUgdG8NCnBvc2l0
aXZlIGVkZ2UsIGlzIHRoYXQgdG9vIGEgaGFyZCByZXF1aXJlbWVudCBmb3IgY2FkZW5jZSBEU0kg
PyBJZiBzbywNCmNvdWxkIHBsZWFzZSB5b3UgcG9pbnQgdG8gZG9jdW1lbnRhdGlvbiBhcyB3ZWxs
ID8NCg0KUmVnYXJkcw0KRGV2YXJzaA0KPiAgDQo+ICAJLyoNCj4gIAkgKiBUaGUgRFBIWSBQTEwg
aGFzIHF1aXRlIGEgY29hcnNlbHkgZ3JhaW5lZCBjbG9jayByYXRlIG9wdGlvbnMuIFNlZQ0KPiAN
Cg0K
