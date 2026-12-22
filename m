Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CBF7606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=Z14SnJ+R;
	dkim=pass (1024-bit key, unprotected) header.d=IMGTecCRM.onmicrosoft.com header.i=@IMGTecCRM.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-IMGTecCRM-onmicrosoft-com header.b=DKeAhEtW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C2FAA10E94A;
	Tue, 22 Dec 2026 16:10:30 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 994C910E94A;
 Tue, 22 Dec 2026 16:10:19 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BMG22GZ2756105; Tue, 22 Dec 2026 16:10:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 dk201812; bh=dL5K8vK3gKNoPW0PxA6bGUg1xZrzaP6MX2eXtPMGxvk=; b=Z14
 SnJ+RPdN0oHzpwNd+ofJ4sFTAjRzq4UINWpzBMHs4DHwijZxpESjXZj3LUysbEUA
 b8BUbgAjLxDuadJxX8QAnmLZWx7+YpvHe9cmMuUdbVei/3ly3BiKGSvDSrLI3253
 AvgKShNKgxi/6AIVb9jfCQOqIJCi/vvYJkPAVm+BK4TuwVJEqXSB00T2DpIjDttz
 KNMPBVO+PjVHCEjrvfdf4qgnzqh+DS6irsZtzxzLj1t1yhkOWASIomRzBb6ATmog
 KrIWMRtMdasTafjY5Zv6DTlkle+Q74GceV9g8FytDYmwQn/I8nTvtdJ5oydECzyp
 yD+/NTROCrZNLPs+KZg==
Received: from lo3p265cu004.outbound.protection.outlook.com
 (mail-uksouthazon11020141.outbound.protection.outlook.com [52.101.196.141])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jnh2wj51p-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT
 key_exchange=secp256r1); Tue, 22 Dec 2026 16:10:05 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hc3Khx/3uZeMb70T7Zdhunscai88iQOWV+dQ0Mk7NVjbIT7LCl7hVEyfM9zN2ll1bLaPHYxGmnBLd0lqgRHUMed2f7oYaA9mZdNsq0gXxDMvZdzFvMaU3xPHRWFGwb+MNhiD7h+aFnDAO3GOF3cuK7Wr4ImjkAkq3a8vmZSGUiSg1z2ELNJO0YxhBWixyGoSAhRPAphSUWQN5FaX0ETwKB+vBbQAYW1gqA0SDZTl2bKEHEQdKwDIHFoldMjKSyqd4PePp9uIvZge7T3ETGHQwyr3TxcO5OJhBnmQZG+VEBJdzd3TuQUJ9ViqGeFdUZyvY/9qu6LsfwL9/DfcIYE9GQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dL5K8vK3gKNoPW0PxA6bGUg1xZrzaP6MX2eXtPMGxvk=;
 b=mmEMFfJCo9jf0OKg4m/kqgXG2bzZ5HkGU/pGSyPUDZtcZpkCkDiWY5gHi1HgQpL+fzqRfGAjPqs5PK0ljTTfKKeZ6cSEutsLrptjbYGNC9ZOoHKdJfo8/L1oamkYGrcaUKcr4njDKxCDppQUwCUv4U3vpU5RoMv0DkvZfveOKDmpME6mHTxiokJeLcXE7+UcAjHwrgon5kIcWE7KTf1sa3ntgSBb1lrDzhuDJNIPoJVBn74aTUc3e84NhfBowFEdp2rO81o0YHbuPHmv8PaXPiUSQ//YaS0o1OwshzVgwBRDQQMJzqSSnE3TrzH0vXjGuUsuG35nZ7chZbuaGHK5RA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=imgtec.com; dmarc=pass action=none header.from=imgtec.com;
 dkim=pass header.d=imgtec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=IMGTecCRM.onmicrosoft.com; s=selector2-IMGTecCRM-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dL5K8vK3gKNoPW0PxA6bGUg1xZrzaP6MX2eXtPMGxvk=;
 b=DKeAhEtWQmkk/LFyS/JvkjcwjamQC+5XwxYW9/4lR5dVrbHzq0QaEi32f2gUsqZo+8oUQNK/lGpwhd6DvrbQLDnkqbWgPVOgek5yEUDLMLVbKgEEGUci629ZxSy9DT6zrEW4icO8AhJqxCRvroE8nH0Mw0XRRerq3ntxUvvXbkw=
Received: from LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:4b5::14)
 by LO6P265MB6062.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:2a8::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 16:10:02 +0000
Received: from LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM
 ([fe80::6b99:94f7:a14f:a722]) by LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM
 ([fe80::6b99:94f7:a14f:a722%4]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 16:10:02 +0000
From: Brajesh Gupta <Brajesh.Gupta@imgtec.com>
To: Luigi Santivetti <Luigi.Santivetti@imgtec.com>, "aou@eecs.berkeley.edu"
 <aou@eecs.berkeley.edu>, "tzimmermann@suse.de" <tzimmermann@suse.de>,
 "simona@ffwll.ch" <simona@ffwll.ch>, "gustavoars@kernel.org"
 <gustavoars@kernel.org>, "pjw@kernel.org" <pjw@kernel.org>, "alex@ghiti.fr"
 <alex@ghiti.fr>, "airlied@gmail.com" <airlied@gmail.com>, Alessio Belle
 <Alessio.Belle@imgtec.com>, "maarten.lankhorst@linux.intel.com"
 <maarten.lankhorst@linux.intel.com>, Alexandru Dadu
 <Alexandru.Dadu@imgtec.com>, "mripard@kernel.org" <mripard@kernel.org>,
 "palmer@dabbelt.com" <palmer@dabbelt.com>, "kees@kernel.org"
 <kees@kernel.org>
CC: "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "linux-riscv@lists.infradead.org" <linux-riscv@lists.infradead.org>,
 "opensource@mtcoster.net" <opensource@mtcoster.net>,
 "imagination@lists.freedesktop.org" <imagination@lists.freedesktop.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "linux-hardening@vger.kernel.org" <linux-hardening@vger.kernel.org>
Subject: Re: [PATCH v10 0/6] drm/imagination: Commonize firmware segment
 loading
Thread-Topic: [PATCH v10 0/6] drm/imagination: Commonize firmware segment
 loading
Thread-Index: AQHdki7lafEjsr7SwEmRyxsFW1amIg==
Date: Tue, 22 Dec 2026 16:10:02 +0000
Message-ID: <d97af6ca7d0abe0a43579b440a351e178871fb98.camel@imgtec.com>
References: <20261222-b4-commonize-fw-segment-loading-v10-0-75e4b50c48e6@imgtec.com>
In-Reply-To: <20261222-b4-commonize-fw-segment-loading-v10-0-75e4b50c48e6@imgtec.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=imgtec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LOCP265MB8661:EE_|LO6P265MB6062:EE_
x-ms-office365-filtering-correlation-id: 25008bed-b08d-4a42-8f1b-08df604608e5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|10070799003|366016|23010399003|376014|7416014|22082099003|18002099003|921020|38070700021|10067099003|261021121427099003|261022115727099003|261021123027099003|261022075727099003|261102123227099003|261009223027099003|56012099006;
x-microsoft-antispam-message-info: Nmvn/+Zf6xjQBWxjZMh1oofocTDhzoX72g1HFzZ0kgp8FZLpYKYJRS1o4XPwqYgimNyZIwRtx5NFssB9d06GRt1y6oawoDev5z/iORdy9bjVbpaz/ahnaRlWEMZE/weqgx8jZHoQQqt26qu1kpIcYL9oJ4N8BajVcDzhDzGAEULw9DdoQhoHtyjGA51MBOE5qqFmstzCyKW2ojsKEkUUYnEJKuGsCYSFSNWx723P+HN6AWn8WrodVOQ94EhtKJK82qszCsmsK6sTraO9SXZA0h+9z+qagVM+vPQf8TX/NgvjNe68UKOr7PN7nHTVtECeGP65lCBumRu5WYCovhTqPdnmoISCJVggVrvIEFoFbyjoJFmgSD/IdCeOxEz7jmJ01hINd5UBXLl19fym9eFD3TFKB+Zggu4WF1LTLO0jpU/QHeZqCNlCalCpI5hUQneIeFUIhp02N4XCdWVGXMc9mevt17tVuTtCBUYuADRel6el8GltZrUPIBdIbqwN/uiw4pm6AaEKYLzmi4eElDRx2vI/XVIJNadHZrEan7kITMrTnGMp7pTguWrqJ6/xoAl9yLnc6sY6mD3Yu9jW4eSxuay+P7Tnyl9Urjoek5LHLBbq5G2ykm7LxLMJgPti8G9Zk5JiRc7b+tE9nx7HtnrxvdmgsM/s7dONRPWiBh915bhqvGwBE20sgj1sV7W4LGxi
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(10070799003)(366016)(23010399003)(376014)(7416014)(22082099003)(18002099003)(921020)(38070700021)(10067099003)(261021121427099003)(261022115727099003)(261021123027099003)(261022075727099003)(261102123227099003)(261009223027099003)(56012099006);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?R1I1ZjJWMERqK0JXbmF6Um5MeFdldVM5OHB6a291Ri9NSkN2OUk1L3JNRm9X?=
 =?utf-8?B?cnNqWGMxbzRrdktmM3g3bnNnbkFqQW91V3Rtb3VsOG5ZM3QrRHZlcUxDc3FN?=
 =?utf-8?B?RWUvQWhsT3drQ1VtMDZVUjN4NUFwMzZlQjFCNUNuVU50UFd6SnVXVGljYlZL?=
 =?utf-8?B?aDNKUDUwRjk3QVJzeFhQQ2JxSC9zSnJLMitEOUcxQzlveURCcmNpUFBFb25R?=
 =?utf-8?B?Z2pGTVlQajhRTVJYOGFBeUJVbGIwSXNnT1c5L0ord2FSY3BNZEVqZDN5d1Mv?=
 =?utf-8?B?Q1pqaFhkajBONjBRbFRDUkYrVWZnMU1zVE81NWx3VklUdEcxeHFzNWwrU3pm?=
 =?utf-8?B?U0JiaWFvZm9IV1ZWUEpxVDVrWFZUL1VETUZaZTRTRVoxRXdsSzJxaVU5VkN0?=
 =?utf-8?B?K2h5WHhoaEVvTGJiNCs4NTRRM1FNd0VRRU1QNCs1MWFLbmdJUXdpWmVDVUVV?=
 =?utf-8?B?cFZRNVpqNHRTV3VNVjdJVUw2c1o1QmRXYnFzVVpjSHFpSC9Qb3V6elRBOUFC?=
 =?utf-8?B?ZytXMm9sTHJ0aU9WQnJzdTJNQzF0SmNIcExPeE02L2ZwZkM2UXB5NGdJeUtZ?=
 =?utf-8?B?ZGVZamxycWVkWS84THpiN2VvOW90Mm44Q2JDMmFzam1JT2x4ZEFYeG0vWXBR?=
 =?utf-8?B?V2x3Z2FJblVNay9md1RBM3poL2s1TkUwYkZsRjlRN2NBQ2J6bkxIS1VMTEVz?=
 =?utf-8?B?dkJRaEFxZzZRcE9Icy8vSlhIYit1TTFBN2xXd1kwZGtiM1ZSOWpQZkI5ZG4x?=
 =?utf-8?B?V1l1Y2x4eGZlNWR0Y2RRbXIySEtCMEd0eG12NG1EY2NBU043cXM0VW9DbEZ4?=
 =?utf-8?B?ek13aTM1ZUYyY1YyVFY3a0FvZWFuSjFGZ3BBSEZiaElBbjlVRkxyN1JIcGFP?=
 =?utf-8?B?SndoRDl4UGlPOFRRR09MMVVLVVRNZ2k4OWc0cmMvUFZUbHdPUm5KMHdmeUpB?=
 =?utf-8?B?WDlrVG16WGdIVzF1WS80NitIWnFmb0pGV0I1WVpwSkVOdDZST0FESjczVm5n?=
 =?utf-8?B?aVE3c3FYb3I0NUNaN3kzNFhpUVpVd0k2dGJsbnJadUNGTmFxQlZpeDFGazBw?=
 =?utf-8?B?amRVZlh6a3JhS1RSaXpuUjlER3NJdmxDMUhFdVh3aDUreHo4UEVYVGF2d2dT?=
 =?utf-8?B?RjRoZjRndGtzSUxwaFhpRDU2VVRyL29CS1IxSDNUWkt6ZUp3UUlaMTROeE5h?=
 =?utf-8?B?S3ZxbklOT2VOOHduOUdGRUM2V0xMT05GRTQrVTV6eTBhYW5oMmZib1E0cmdt?=
 =?utf-8?B?N1pKYzVEOThPQ2sveUEyVURscys3L0M4cFFrSWROWHUwU3VTTEVMbjF0T0hK?=
 =?utf-8?B?MFNyQWpxZnkveURQUDk4OUdkdVFHcDRBcFpyVUR4dHF2a1BDbjFqb2lvWGRU?=
 =?utf-8?B?d3psV1BvNHk1WERTaXRJSERZTmdYT1psUk9Tdjg2WlUzNTh4RU4vbzNlMThR?=
 =?utf-8?B?Tm82QmJyUjVhSlV3Q1ZWYkhrU3YwTzFwUW9SQkl2U2dIVWh4b2tXZXlqamJ5?=
 =?utf-8?B?cjdRUnBPRkUrZFhTUHQ0NzhxR2VyRkFSalMrcFkrY24wOTVhNUpUL1lPOWNV?=
 =?utf-8?B?UjB2dnZUdXRNTFJMYnNGNmF5L21mQXVuNE4xNEtzRkNQbURMSXFTMTZGcHpJ?=
 =?utf-8?B?Qm9wdm01OThCUXp3M2hHNTh1OUFpdGpkVC9zUkwzaGVIMnN4aEdub29aZnhi?=
 =?utf-8?B?RVZOdHh2TnBFbzVhcnc1SHFJQTNlMy9ZQ1JQUjJUa1JOcjRyRWpMeUNTNC9u?=
 =?utf-8?B?WU5UZkhEZkZ2WmdoT3ZPK1pLN00zcGdBZ1VGVjFhWFVsdW5EdTA4SEd1b0N4?=
 =?utf-8?B?NjhQNTJQNitKRU1BbjR4K21QWEpGVU5jaTlwT0tZR2JOV1EyTTErRkVtQk5E?=
 =?utf-8?B?VzIvR2FackFCZk5zYzFNYmQzc3IxKzNmdW5MSTduSk9WRi9PWDR1TWgwL1Vs?=
 =?utf-8?B?dXNySitOZUdyOS9oUU5YRkp3bm5CZTdrbTgxejBqZmdkUjNPcHFHenFEbW9U?=
 =?utf-8?B?c1lYaDhUaFdSdVpPV2lmWlNlQ1QvM0Vaa3dzY3c2TzFvWngxUS92M05VTXRo?=
 =?utf-8?B?dlNacnVocVVHQ09uc3Q3RFdEbmJTNk1lakR1RnZPTm5hMnBxY2Z2cjNzV1Jx?=
 =?utf-8?B?SHh6bkREeXBFTThrRkRNRFVjU3dyNXRSeFRwaWd2bkhLTWQ4SlJWaWc5SGlo?=
 =?utf-8?B?cVpvdUZiVHhFWnhZRVpPa0hSalkwV2dici8rV1k4VklSZ2VEUE9SWjFIcVdW?=
 =?utf-8?B?SEk3cW1MRDIwUkExbTJXSUhzQ0V6ZTJVMitYVFZ3QkhSWVgvQ0lwOFFFdVN6?=
 =?utf-8?B?WmM2MDdIYUpLcElaeGozR29lMGc4R1dNdXdDeVFYaXpzUCtJTkh0cjk2bVZh?=
 =?utf-8?Q?+BZcDHTGgSu4d91NE9Hl+l9wIRs76AbV6K194X7xbaBhy?=
x-ms-exchange-antispam-messagedata-1: upmSAEFJXmOE1U4HiCjZmdTOISZQ95ZDuj4=
Content-Type: text/plain; charset="utf-8"
Content-ID: <59CB25D400249E4E94B4201C20DFF72A@GBRP265.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Cil78SM6Si6qEZBqm26WiyCijitIjags42GifSGkG/nqKNihLlodw9N4dZ2cpAV0KAzeNkb3azccnPvmTZxjLFbtjYgp0WXsDDAG78EOHnbzY1e+9Lf/1VXEpUD3N7/HvYCYEaL0MmN0b49v+TNvcrGabAVk5FP/wHhlcggp86w4QJuhL8B0O19IgkGNc44cUXLZ6sFbEZBiU6TYc1K44zqF9eHbjcnDzJdaZ3nMAMVW7B3Yh/NwiB+Jxqc8kDcvAGADnu+pY2l3zp973+T8YvHLXnTnAyaVwNc1rKyTqF96VTTRozQKjAsdNnsu89t2hu0DKnK6zJ1mzTH9xnwC7g==
X-OriginatorOrg: imgtec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 25008bed-b08d-4a42-8f1b-08df604608e5
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 16:10:02.2921 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0d5fd8bb-e8c2-4e0a-8dd5-2c264f7140fe
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: JwbAGYnOVBroAp0EtLxrH5P8oVzS5+1pDVkjj8Jp5BxWuUdvedn43RW7f/WlKseRNwIFtErELlPsfMFUB2+YdpZyf5XdS8EVdWi3Xej+OJQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO6P265MB6062
X-Proofpoint-ORIG-GUID: hwFFk4Kgiu71-en5bVFiaz-GFstXHQLj
X-Authority-Analysis: v=2.4 cv=KdNHIgYD c=1 sm=1 tr=0 ts=6b2aa0df cx=c_pps
 a=24TVNYqU5DZ3pqMZOJjwaw==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=NgoYpvdbvlAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22 a=bC-a23v3AAAA:8
 a=r_1tXGB3AAAA:8 a=Xm-aJeLt4EJOVUroGTMA:9 a=QEXdDO2ut3YA:10
 a=FO4_E8m0qiDe52t0p3_H:22 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0OCBTYWx0ZWRfXyjgBzT8t/uXU
 qhbixY9U6edSR5snugi4Onim9VwnoL8QF0F89HpDSKKcumNlydkaKnnnjbzKNzKqz4B7VZDkTMa
 zTM9XKIICoxu0ZZSRBknxtdRaHH1Lao3mVqySbnup+luN0n1cdEI50UNpPd5/M/xr1CKN/2oMA1
 vQGGihzqkuewyF6uOEYg9Y9lUSLn/+zgx+Qu38E0N7JAya1Q8LXy3yC8yyiaceceg2Gg0ChmH6G
 Yl+Uw7dR3FNNo4SO0GZYDxxOKSLWLyOxda7Wtwv9xFoJ6/UEODodLUZJcChgbj23TTHwdNLNcRS
 uAGf8+fDqorWWtpCIAwVntH6mndw/dwpMSlXw1wbn1kbRK2tbjIeSWntn0PwHyyPhawQRZDwIWW
 Wo7fsDTmfT4T4zi5P47wn54GpF0yJ0T/Ak3DXFprieJm63QUEnqvVsG4F/Jn+XKyV1060JOAb+t
 XTIxHARME2ZsVTaQkRg==
X-Proofpoint-GUID: hwFFk4Kgiu71-en5bVFiaz-GFstXHQLj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0OCBTYWx0ZWRfX2hinEqoWmiVP
 vVoNPa1D6h3dpNMZCtDQJqOxa5O/D4IT/BEuf5n3fHEp7ECyZogrRq8vIdfRjEN9JDPzUmfkVOc
 PGENrKdUIG+gfX5O27t/+qP3xgd8m6M=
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCAyMDI2LTEyLTIyIGF0IDE0OjU1ICswMjAwLCBBbGV4YW5kcnUgRGFkdSB3cm90ZToN
CkhpIEFsZXhhbmRydSwNCg0KRm9yIHRoZSBzZXJpZXMsDQoNClJldmlld2VkLWJ5OiBCcmFqZXNo
IEd1cHRhIDxicmFqZXNoLmd1cHRhQGltZ3RlYy5jb20+DQoNClRoYW5rcywNCkJyYWplc2gNCj4g
LSBDbGVhbiB1cCBhbmQgcmVmYWN0b3IgdGhlIFBvd2VyVlIgZmlybXdhcmUtbG9hZGluZyBwYXRo
Lg0KPiAtIFJlbW92ZSBkdXBsaWNhdGlvbnMgaW4gc2VnbWVudC1sb2FkaW5nIGxvZ2ljIGFuZCBy
ZW1vdmVzIHRoZSBmaXJtd2FyZSANCj4gICBibG9iIGFmdGVyIHByb2Nlc3NpbmcuDQo+IC0gU2F2
ZSBmaXJtd2FyZSBtZXRhZGF0YSBhdCBydW50aW1lIGluIGEga2VybmVsLWludGVybmFsIGZvcm1h
dC4NCj4gLSBGaXggdGhlIHNpemVzIG9mIGZpcm13YXJlIGhlYWRlciBmaWVsZHMuDQo+IC0gUmVt
b3ZlIGR1cGxpY2F0ZSBHUFUtYWRkcmVzcyBoZWxwZXIgZnVuY3Rpb24uDQo+IC0gSW1wbGVtZW50
IGEgZGlyZWN0IGxvb2t1cCB3aGVuIGNvbmZpZ3VyZWluZyB0aGUgc2VnbWVudCBNTVUuDQo+IA0K
PiBTaWduZWQtb2ZmLWJ5OiBBbGV4YW5kcnUgRGFkdSA8YWxleGFuZHJ1LmRhZHVAaW1ndGVjLmNv
bT4NCj4gLS0tDQo+IENoYW5nZXMgaW4gdjEwOg0KPiAtIFJlYmFzZSBvbiBsYXRlc3QgZHJtLW1p
c2MtbmV4dA0KPiAtIExpbmsgdG8gdjk6IGh0dHBzOi8vcGF0Y2gubXNnaWQubGluay8yMDI2MTIy
MS1iNC1jb21tb25pemUtZnctc2VnbWVudC1sb2FkaW5nLXY5LTAtODE0ZDJmNDJiOGE3QGltZ3Rl
Yy5jb20NCj4gDQo+IENoYW5nZXMgaW4gdjk6DQo+IC0gVXBkYXRlIHRoZSBjYXN0IG1lbnRpb25l
ZCBieSBTYXNoaWtvIGluIHB2cl9md19pbmZvLmMuDQo+IC0gUmVtb3ZlICNpbmNsdWRlICJwdnJf
ZndfaW5mby5oIiBmcm9tIHB2cl9md19tZXRhLmMgKFN1Z2dlc3RlZCBieSBTYXNoaWtvKS4NCj4g
LSBMaW5rIHRvIHY4OiBodHRwczovL3BhdGNoLm1zZ2lkLmxpbmsvMjAyNjEyMTgtYjQtY29tbW9u
aXplLWZ3LXNlZ21lbnQtbG9hZGluZy12OC0wLWJiYjg3OTFiMmRmYkBpbWd0ZWMuY29tDQo+IA0K
PiBDaGFuZ2VzIGluIHY4Og0KPiAtIFVwZGF0ZSB0aGUgZGVzY3JpcHRpb24gZm9yIHB2cl9md19s
b2FkX21ldGFkYXRhX2FuZF9kZXZpY2VfaW5mbygpLg0KPiAtIExpbmsgdG8gdjc6IGh0dHBzOi8v
cGF0Y2gubXNnaWQubGluay8yMDI2MTIxNy1iNC1jb21tb25pemUtZnctc2VnbWVudC1sb2FkaW5n
LXY3LTAtYzExNGY0YjYxNzI0QGltZ3RlYy5jb20NCj4gDQo+IENoYW5nZXMgaW4gdjc6DQo+IC0g
UmVtb3ZlIHRoZSBwYXJ0aWFsIGltcGxlbWVudGF0aW9uIGFyb3VuZCBwdnJfZXhwX2Z3X3N1cHBv
cnQuDQo+IC0gTGluayB0byB2NjogaHR0cHM6Ly9wYXRjaC5tc2dpZC5saW5rLzIwMjYxMjEwLWI0
LWNvbW1vbml6ZS1mdy1zZWdtZW50LWxvYWRpbmctdjYtMC0wZmEyOTU2MzRiZmNAaW1ndGVjLmNv
bQ0KPiANCj4gQ2hhbmdlcyBpbiB2NjoNCj4gLSBSZWJhc2Ugb24gYSBtb3JlIHJlY2VudCBkcm0t
bWlzYy1uZXh0Lg0KPiAtIExpbmsgdG8gdjU6IGh0dHBzOi8vcGF0Y2gubXNnaWQubGluay8yMDI2
MTIwOS1iNC1jb21tb25pemUtZnctc2VnbWVudC1sb2FkaW5nLXY1LTAtYmFhMTJiMDRlZDIwQGlt
Z3RlYy5jb20NCj4gDQo+IENoYW5nZXMgaW4gdjU6DQo+IC0gVXNlIGFuIGFscmVhZHkgZXhpc3Rp
bmcgZnVuY3Rpb24gdG8gZGVjb2RlIGZpcm13YXJlIGJ2bmMgaW5zdGVhZCBvZiBQVlJfR1BVX0lE
XyBtYWNyb3MuDQo+IC0gRml4IHN0cmF5IGNsb3NpbmcgcGFyZW50aGVzaXMgaW4gc29tZSBwdnJf
ZndfaW5mby5jIGRybV9lcnIoKSBtZXNzYWdlcy4NCj4gLSBNYWtlIHB2cl9md19zZWdtZW50X2Rl
c2NzIHN0YXRpYyBhbmQgbW92ZSB0aGUgc3RydWN0IHB2cl9md19zZWdtZW50X2Rlc2MgZGVmaW5p
dGlvbiBpbiB0aGUgLmMgZmlsZS4NCj4gDQo+IC0gTGluayB0byB2NDogaHR0cHM6Ly9wYXRjaC5t
c2dpZC5saW5rLzIwMjYxMjA3LWI0LWNvbW1vbml6ZS1mdy1zZWdtZW50LWxvYWRpbmctdjQtMC01
NGYyYjRlMTE0ZjJAaW1ndGVjLmNvbQ0KPiANCj4gQ2hhbmdlcyBpbiB2NDoNCj4gLSBSZW1vdmUg
SUQgZmllbGQgZnJvbSBwdnJfZndfc2VnbWVudCB1bnRpbCBpdCdzIGFjdHVhbGx5IG5lZWRlZC4N
Cj4gLSBSZXN0b3JlIHRoZSBvcmlnaW5hbCBvcmRlciBvZiB0aGUgZnVuY3Rpb24gY2FsbHMgaW4g
cHZyX3JlbW92ZSgpLg0KPiAtIExpbmsgdG8gdjM6IGh0dHBzOi8vcGF0Y2gubXNnaWQubGluay8y
MDI2MTIwNC1iNC1jb21tb25pemUtZnctc2VnbWVudC1sb2FkaW5nLXYzLTAtODRiNDQzNWZiNjM0
QGltZ3RlYy5jb20NCj4gDQo+IENoYW5nZXMgaW4gdjM6DQo+IC0gVW5wbHVnIHRoZSBEUk0gZGV2
aWNlIGJlZm9yZSBmcmVlaW5nIGZpcm13YXJlIG1ldGFkYXRhIChpc3N1ZSBwb2ludGVkIGJ5IFNh
c2hpa28pLg0KPiAtIExpbmsgdG8gdjI6IGh0dHBzOi8vcGF0Y2gubXNnaWQubGluay8yMDI2MTIw
Mi1iNC1jb21tb25pemUtZnctc2VnbWVudC1sb2FkaW5nLXYyLTAtNDVmZDUxNTNjMDQwQGltZ3Rl
Yy5jb20NCj4gDQo+IENoYW5nZXMgaW4gdjI6DQo+IC0gQWRkZWQgc21hbGwgdXBkYXRlcyB0byB0
YXJnZXQgc29tZSBTYXNoaWtvIHJlbWFya3MuDQo+IC0gTGluayB0byB2MTogaHR0cHM6Ly9wYXRj
aC5tc2dpZC5saW5rLzIwMjYxMTI1LWI0LWNvbW1vbml6ZS1mdy1zZWdtZW50LWxvYWRpbmctdjEt
MC02OTY1N2ZhNTJhYzNAaW1ndGVjLmNvbQ0KPiANCj4gLS0tDQo+IEFsZXNzaW8gQmVsbGUgKDEp
Og0KPiAgICAgICBkcm0vaW1hZ2luYXRpb246IEF2b2lkIGxvb3AgaW4gY29uZmlndXJlX3NlZ19t
bXUoKQ0KPiANCj4gQWxleGFuZHJ1IERhZHUgKDIpOg0KPiAgICAgICBkcm0vaW1hZ2luYXRpb246
IEZpeCBzaXplIG9mIEZXIGhlYWRlciBtZW1iZXJzDQo+ICAgICAgIGRybS9pbWFnaW5hdGlvbjog
U2F2ZSBtZXRhZGF0YSBmcm9tIGZpcm13YXJlDQo+IA0KPiBNYXR0IENvc3RlciAoMyk6DQo+ICAg
ICAgIGRybS9pbWFnaW5hdGlvbjogUmVtb3ZlIGdldF9md19vYmpfZ3B1X2FkZHIoKQ0KPiAgICAg
ICBkcm0vaW1hZ2luYXRpb246IFJlbGVhc2UgZmlybXdhcmUgYWZ0ZXIgaW5pdA0KPiAgICAgICBk
cm0vaW1hZ2luYXRpb246IEdlbmVyYWxpemUgRlcgc2VnbWVudCBsb2FkaW5nDQo+IA0KPiAgZHJp
dmVycy9ncHUvZHJtL2ltYWdpbmF0aW9uL01ha2VmaWxlICAgICAgIHwgICAxICsNCj4gIGRyaXZl
cnMvZ3B1L2RybS9pbWFnaW5hdGlvbi9wdnJfZGV2aWNlLmMgICB8ICA2NCArKy0tDQo+ICBkcml2
ZXJzL2dwdS9kcm0vaW1hZ2luYXRpb24vcHZyX2RldmljZS5oICAgfCAgMTUgLQ0KPiAgZHJpdmVy
cy9ncHUvZHJtL2ltYWdpbmF0aW9uL3B2cl9mdy5jICAgICAgIHwgNTQyICsrKysrKysrKy0tLS0t
LS0tLS0tLS0tLS0tLS0tDQo+ICBkcml2ZXJzL2dwdS9kcm0vaW1hZ2luYXRpb24vcHZyX2Z3Lmgg
ICAgICAgfCAxODIgKysrKysrLS0tLQ0KPiAgZHJpdmVycy9ncHUvZHJtL2ltYWdpbmF0aW9uL3B2
cl9md19pbmZvLmMgIHwgMzQ5ICsrKysrKysrKysrKysrKysrKysNCj4gIGRyaXZlcnMvZ3B1L2Ry
bS9pbWFnaW5hdGlvbi9wdnJfZndfaW5mby5oICB8ICAxNiArLQ0KPiAgZHJpdmVycy9ncHUvZHJt
L2ltYWdpbmF0aW9uL3B2cl9md19tZXRhLmMgIHwgMTE4ICsrKy0tLS0NCj4gIGRyaXZlcnMvZ3B1
L2RybS9pbWFnaW5hdGlvbi9wdnJfZndfbWlwcy5jICB8ICA0NCArLS0NCj4gIGRyaXZlcnMvZ3B1
L2RybS9pbWFnaW5hdGlvbi9wdnJfZndfcmlzY3YuYyB8ICA0MyArKy0NCj4gIGRyaXZlcnMvZ3B1
L2RybS9pbWFnaW5hdGlvbi9wdnJfZndfdXRpbC5jICB8ICAxNyArLQ0KPiAgMTEgZmlsZXMgY2hh
bmdlZCwgNzYyIGluc2VydGlvbnMoKyksIDYyOSBkZWxldGlvbnMoLSkNCj4gLS0tDQo+IGJhc2Ut
Y29tbWl0OiBhNTk4NmYxODg1YzNjMzBkMmI5MjNlZDIwYmMwZGVmNzMwYjBjNGU0DQo+IGNoYW5n
ZS1pZDogMjAyNjExMjUtYjQtY29tbW9uaXplLWZ3LXNlZ21lbnQtbG9hZGluZy0xODhkODdmZjVl
YzcNCj4gDQo+IEJlc3QgcmVnYXJkcywNCj4gLS0gIA0KPiBBbGV4YW5kcnUgRGFkdSA8YWxleGFu
ZHJ1LmRhZHVAaW1ndGVjLmNvbT4NCj4gDQoNCg==
