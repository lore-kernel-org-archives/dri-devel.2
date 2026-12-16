Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60ECC606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=pgxsPymm;
	dkim=pass (1024-bit key, unprotected) header.d=IMGTecCRM.onmicrosoft.com header.i=@IMGTecCRM.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-IMGTecCRM-onmicrosoft-com header.b=eKhihOpP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C6F2710EF1F;
	Wed, 16 Dec 2026 23:01:45 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8C0CC10EF1F;
 Wed, 16 Dec 2026 23:01:34 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BGMsBZe272007; Wed, 16 Dec 2026 23:01:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 dk201812; bh=0uSAnrXt9/663zrcp1uSHtwa768KzzDgvDYhXR5ECFE=; b=pgx
 sPymmhDEpWUH25NERD0akyIbTGkHHsLGqf289NF/i8RURos4q72KfQ5ZPAdNC1uz
 qDLr34jaTyZGkQ7GCJfBSmW+T51J3vg/ashPlL7KaB5pCu7qjzg5CfYt8le6aaaE
 b8jPzJRl1QiRp7TeI/XphEfgR9T3dYKfC1Z+M8q2KZ2jfoH2uoXadd8Rx/kY71m+
 07aS8pEIO/8mc009UysHme1/papIYswxwxe1kvEJxCho97Jy7V1NE+WTxgLztPI0
 a/mG/uXx91wUVuUFjfvzR7kYN7EUKiG/HKLN8v7GCGKPnH/RnWyQVVH4lkCTBF1D
 dnS55dIFB9ck3dNICKQ==
Received: from lo0p265cu003.outbound.protection.outlook.com
 (mail-uksouthazon11022121.outbound.protection.outlook.com [52.101.96.121])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jgwdwkqau-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT
 key_exchange=secp256r1); Wed, 16 Dec 2026 23:01:19 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PS7be+ZmWKfq8Mmvkt7/EdrzuxN+5pcEpGhXc4lZnBo+hupcKvqSuw1qS0udiBmDxqNcwu2FjVM8xplnwe8LvGJhQzv5KnEC4CuT/1Zscdo9LJfe89m5EyeyYRFWUe8mL/u8sK0lI6I1s0/FZgb1Qf8tk5Igrar/1aPLK9vJ1vWs7DHW1+RLavyl5mB432nhXchJ4ywzffc5GCx9pGIyXJFWwNyO3vM4NANR7v0uYnx7DKQdiswALxfnqOvpWP2VsniBkan2si0TjvEFOZ+GxJzJ5fo28r2Fa0l1kVChnJd3PwnU3sHyajO3JlVymxgz3FIHEpgztUNmxKbL7/Z4kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0uSAnrXt9/663zrcp1uSHtwa768KzzDgvDYhXR5ECFE=;
 b=BxWK7rX4p4DJGIh5cjJCuDLGF3PY+xo55Fhv0MrI+BishPdCSfcKFl9WO1UqBp5xfOrRWCbEVnKm7duxKoZPh6KivbV5J9POR9x4LymHRRqdBspBP2/xf99VDOlU1Z+W2uKEFUnI15zMv1j+oHt0t8nZ6QF5AOMhWDCvEOz8EKNZHjavx874vjsPrxVtz2jIES0nvPC1vYLnvXCI/gIReCJb2301yfRkbpx4hZ8i/4tFZlSr1D1IXWvTWMPXLcAxCtyKqM+Uw/SvQbIiCvayPCP8tK697Yidlci4SNMHYemXvHU0jq4nZUVxHNWeuzxrd8cwnZPF/56AvSMrUET/9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=imgtec.com; dmarc=pass action=none header.from=imgtec.com;
 dkim=pass header.d=imgtec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=IMGTecCRM.onmicrosoft.com; s=selector2-IMGTecCRM-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0uSAnrXt9/663zrcp1uSHtwa768KzzDgvDYhXR5ECFE=;
 b=eKhihOpPxAzAEfgBoAdQLxnjtF8Htvt+Jgn3ej/76YhdzMo85FcdgP1kp6N9RF1KRBGbb7eQGljhCddFT8IrMmz7Q9GI9QU99GPrvSjoFFCKfve+65iBrM0n/yw+AP1051GVh/P0eFfeGtZSACV5NuibDHE/mEC39VlaV9HdiJA=
Received: from LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:2ee::7)
 by CW1P265MB042154.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:301::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Wed, 16 Dec
 2026 23:01:16 +0000
Received: from LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM
 ([fe80::3ee9:8c49:ba94:4237]) by LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM
 ([fe80::3ee9:8c49:ba94:4237%6]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 23:01:16 +0000
From: Alessio Belle <Alessio.Belle@imgtec.com>
To: "ikerpedrosam@gmail.com" <ikerpedrosam@gmail.com>
CC: Luigi Santivetti <Luigi.Santivetti@imgtec.com>, "robh@kernel.org"
 <robh@kernel.org>, "simona@ffwll.ch" <simona@ffwll.ch>,
 "tzimmermann@suse.de" <tzimmermann@suse.de>,
 "mripard@kernel.org" <mripard@kernel.org>,
 "imagination@lists.freedesktop.org" <imagination@lists.freedesktop.org>,
 "palmer@dabbelt.com" <palmer@dabbelt.com>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>, "maarten.lankhorst@linux.intel.com"
 <maarten.lankhorst@linux.intel.com>, "troy.mitchell@linux.spacemit.com"
 <troy.mitchell@linux.spacemit.com>, "devicetree@vger.kernel.org"
 <devicetree@vger.kernel.org>, "aou@eecs.berkeley.edu"
 <aou@eecs.berkeley.edu>, "krzk+dt@kernel.org" <krzk+dt@kernel.org>,
 "spacemit@lists.linux.dev" <spacemit@lists.linux.dev>, "dlan@kernel.org"
 <dlan@kernel.org>, "conor+dt@kernel.org" <conor+dt@kernel.org>,
 "pjw@kernel.org" <pjw@kernel.org>, "airlied@gmail.com" <airlied@gmail.com>,
 "alex@ghiti.fr" <alex@ghiti.fr>, "linux-riscv@lists.infradead.org"
 <linux-riscv@lists.infradead.org>
Subject: Re: [PATCH v2] riscv: dts: spacemit: k1: add PowerVR GPU device node
Thread-Topic: [PATCH v2] riscv: dts: spacemit: k1: add PowerVR GPU device node
Thread-Index: AQHdjbFaAoOaPE/C8kOWIhp5niH/uQ==
Date: Wed, 16 Dec 2026 23:01:15 +0000
Message-ID: <73775b48a3db03cbc50de0137dd8a993a914772e.camel@imgtec.com>
References: <20261118-orangepi-gpu-v2-1-f68676f844eb@gmail.com>
 <d148927af0eecb9cbe564f53fbccfd9b0980daea.camel@imgtec.com>
 <CABdCQ=Mr+omm9wbGOAibk-U3Ceo=cjzn=dm-H09bMjCo0Rot2Q@mail.gmail.com>
In-Reply-To: <CABdCQ=Mr+omm9wbGOAibk-U3Ceo=cjzn=dm-H09bMjCo0Rot2Q@mail.gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=imgtec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LO0P265MB7076:EE_|CW1P265MB042154:EE_
x-ms-office365-filtering-correlation-id: 9e044370-5a6f-4ba2-5fa8-08df5bc87d15
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|7416014|366016|38070700021|22082099003|18002099003|10067099003|261022115727099003|261022105027099003|261026121527099003|261021121427099003|261028144727099003|261026140227099003|261102123227099003|261009223027099003|6133799003|4143699003|56012099006|3023799007;
x-microsoft-antispam-message-info: 969QHRds++SklTreR4PBdvDK8oLjkIUJxRppeS9C0EVJAqDdRQB0j1DY1JYKNrGTThuazTSdaZbFCMqDoAFg+SCCQ5HkLvWsPTBh4+S5w6UVXD/1tq0eO6qNgUaB1/80BK5D1U0d9+6KEeST2nMYsQiSuQk9B0zMWt/+XiRB11/MIePn74GnLPgelO7roCg3Yw1+Z8y+tLhJ6wYJleTynjKY42qWu0FWHSzbMivRmt/INoruTjU6Nlg5mvDJXZ6ZcwWV68J/MRiiZ1yxERSYuPjC3wUQ9xY2/wZWwEiMliu45kf97b3plnc1bOA7DZa/RPjTHynO2YG4/RgfIRURlcIIWvs3A27zatrz9TWJz46LTQuc+4T/W1v4tGRfOkXGsTmYWT88jkSTZ+z+un0Htj+Oa9cN57Tg9hPfMW8XcrYIfpSqPpSwCitiQcAZdqphpuJUswgrAlb3jfzSeD27qO9rFVvjqF7H3zSYMhE4UlsTKv44prPKoFlR/Z122XDEJ/hrzYigzfrQ6+Zjwn3knIaX+S+sxONZCPZM2QaeEqVDQGom6eAoRChn9+734El+jU/vDPLzukbSrr1FH9ZBJNt+p0V8A6fpDoE+pUwiGa+p38goZspLMTkQUK4NC7XYG3DbhqQuP2Rzi0bqmK6DcCmvQt1jWV6xGJP0FWD6jgQ=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(7416014)(366016)(38070700021)(22082099003)(18002099003)(10067099003)(261022115727099003)(261022105027099003)(261026121527099003)(261021121427099003)(261028144727099003)(261026140227099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(56012099006)(3023799007);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?SnFTZTgzUTNnVWpwdVplZ2VwNGxCMDR1MFdOd2tQaFpxdzU2KzkzL2txaHh6?=
 =?utf-8?B?SGFGekNHM3dGSS9TZGZyRUxlZGE4YXBYQ1ZSQk13THBGanE2ZFI5Z09YbEVs?=
 =?utf-8?B?cDNab3FhRUxZVUxNT1NFZW9vVGVRLzROb3FJYXgzNGFBT0lZN2o5ZXRVNzA4?=
 =?utf-8?B?V3VWQmsvTVo5S0pSaDVuZ1BTYUwrKy9VUy9XNFJUaHFkaGxPV05TSGVNekJX?=
 =?utf-8?B?ODBTV0dZWHNQUExOaWNraW1NOGZUdXJ5MXlJOEZmUlNDS0llTDRMYk5CejhQ?=
 =?utf-8?B?QUdJY1p4Y1J4KzBHVEkxSmUrQldITEdtZ0Y0UmVqc2N6YlJTaU1uSUZBS25P?=
 =?utf-8?B?bjVwNWp3TVZiZ25sUFYwV0oyRDVsRlpMZnhTZWVPR0ZYRXE4NHZ3UVEwQXhU?=
 =?utf-8?B?UHIxZmg1ZmxhYWJhSVZjQkc5QlFmYjBrbG1VT1QvNTM4b0xDakF6Y3FLM2Zx?=
 =?utf-8?B?eC80RStoVW42NUpZU3Jtem5nOFVlZDEzTHBTeUZUL2NlTU1EcVNPNFBHbk0z?=
 =?utf-8?B?RUtFWjBYaEJ1Y0xOQ2lsdVc2NUZ2R3lTUmd0QTVtQVROTmxkRnNvd3lJb1dr?=
 =?utf-8?B?bS80cFRsRUk3R0xsVkZaRm4raUFYOVR0MjBMMFc0aEU4a0dUc2J1VUtCc3ZU?=
 =?utf-8?B?SG5sUHNzNHVaUnNKVURDLzZJZjBDZmVFa2VvV1N1RU5sUmdpeERwSWdLamJs?=
 =?utf-8?B?Z01DNXZYOTNPaVBTc2daS0huZmltSllUc0pjQjJhOHBmTm4rOWtRMlJTb0NR?=
 =?utf-8?B?cjYyWEYvOUsycVNxUHorRVZUN0xyUE41ZG9KQzBsOTNnaTJXd290THM3ODFs?=
 =?utf-8?B?V3VDNDZ2OENwdGVpM1dmYURTN200RUxQYjhvRGtBVGZuZHp0d3VlOERmQWpx?=
 =?utf-8?B?VGJHV1dKKzJXeHF5aWp5dVNkbUh4VVYwZWNFNitpYkxmQi9xRmp3U3JTM0Z6?=
 =?utf-8?B?Q2FpZzZtbnRQUTZJVTd4RDljVTN4cEZDcmhHNzlYMnp0eVk0QVYxMXNEMmdq?=
 =?utf-8?B?KytieXhsYlBYZ09MNVVzMllWUFFVR2xYd2RUZzNvT3dnQjluTFlKYkIyS1BO?=
 =?utf-8?B?VGd1d2UyVlFOL0ZhNlhhVzNCK2FJQXcxU1RPQkMzTlNHK0xsckpxN2lkeFpE?=
 =?utf-8?B?Q0h1QkpnK0tnMkdESHU2M0pRTUE3Q2IvVVVDL0tNS1dFaHM1STcwMFRBcGVv?=
 =?utf-8?B?TkJsZklTeXJnNXorSXpiWWQzUm9IZm1LdGkrWjl3VXNBWTlvR1hmYVJsU1FL?=
 =?utf-8?B?cEtOTkJIWVBWc0FvRjB2VmdESWhyVmIzV3MxU0puZEVjSXp6dDdqRzhHbmpk?=
 =?utf-8?B?OVVSeERxc1VpcERvSEtNYWtWSEJVWklFUWpXaFRVekZuMUdMVVY3YnMzOCtl?=
 =?utf-8?B?V1hSU2pLZG9HK3BhYlJ6ZXJmNzhGNk56T0FJZTZnZmJKRTRDQ2FWYmF4L1hK?=
 =?utf-8?B?Mkc1c1JaSEhMRGd3R3lMbkxVZnZwQjNmNkhhSkNvbDdyc1Roa1hUeTdHR2I2?=
 =?utf-8?B?bFlYM2FCb2xmNXJjQjZ6T0wwTDF2b0RCL0dPZUcvRGhwaERxNlljeVJFeE1V?=
 =?utf-8?B?a2NyNm9zS2FHR29DNjJWR3hDN2VVZnVxc1E4TkdOL2NNQTRKTUZKVTRhZWVB?=
 =?utf-8?B?NGtTdTllQmtxSVZTUkJDMWJnVWF6VDl6aXZKSEl6SEswNzUwYTR4L1FrOHlu?=
 =?utf-8?B?TFoybjdmckhta1lDaXJ0NzNPdlZOYUtTUUtjV2k3UUtLaHdOM1dSVzJLbDlV?=
 =?utf-8?B?RGtRUmVhVlVZZy9TSUY1KzBlNFVLZ1g5MFBrN1RvVnk3aWR2TG1yNmJ0L0FV?=
 =?utf-8?B?THhQWCsyU09DMW9UaXB5dWJwQjBuNHZNajFJaGZ6OVY3YUpaa0VyQlg2bXFB?=
 =?utf-8?B?akJnSHdKRE5TU0doWm1EYTZBN0sreGUyZk50VGp5UlFLUk1KR3VWL1ZaTTZv?=
 =?utf-8?B?L1dVZ2JRc2J0dFZXUFhSVFJsVjJkZ0l2Y0FRa2NiZ210dGNheDIxbVI0YWRO?=
 =?utf-8?B?SHh3WWJSUGVOb2JER3JnYUFmT2RXcmRhRWZNaDFaSXVmWm13elMrT3lQWWpm?=
 =?utf-8?B?TzBPNkRmbXl2RXh2YUFkbHRkWmRJeHhrU3I0VUlFcDdremR3VzVQM3JDSzRp?=
 =?utf-8?B?ZGoxNGpxcWFxbmZjZEVsSXlJWTZQSWt4aGJZSU5iV2IrdWc2WXBxK1REK0JQ?=
 =?utf-8?B?RzR1Mno4eEFUVG1vRjB1UjNTdlp1V2VFQlh6NGZFVzgxa2g0T1ZUcWJ3cThN?=
 =?utf-8?B?QTFFaHg4ZFQ5cklubVUrVVBFcTZhcWxMakJoaU9pMWtsbHZGcGZCUENJd1Zp?=
 =?utf-8?B?MVVnNGFkYnNLQ2ppZi92RXdJeHZYcVFuMitjcDRQRExZMzNuUHFsTXZBbHp2?=
 =?utf-8?Q?I1BgA0NDGAIcW1gs=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <2E6AFE87F55B104A971D430E32CC6105@GBRP265.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: CmDscMDEqI5D8cq75CL9V5jE6LoL9UrZueD2AzyIJwp27fAUyOrZg6EW5UMJZkc3ZEOloyvACRkN6HpmYNzqBppse/6O3gtvjE2m1Zc5eCuo2wqNgU7BEvrmBSSOM4c94byhIr5TOu0PuTVhenn0UNBGcomsg87KPCMC9dL5K0+mL/wbswVngrP9lEneOXEW3hQW3+c/xF3nWl6UID49uzLMiyR7rKfhN/qXt61053MSboU6j9kH1qs652Yreuhw2IqwNF16ssgaSHjt4To1Go24jivgZrXMhJY3l0L97Kblhu1qMWnvb+pUY9atuDFh1BSOajNIfK8IXrNkLBygOA==
X-OriginatorOrg: imgtec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 9e044370-5a6f-4ba2-5fa8-08df5bc87d15
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 23:01:15.9509 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0d5fd8bb-e8c2-4e0a-8dd5-2c264f7140fe
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +hGo/9ZYmxSWr2EOX5JprYYmVkcWZ45B8nqIMMuZAkIPN4Hf8xTP9FMlU3vMk8pzwDmw8xdwPtVjCjSARz0aPapH/tksevx8TczwiDIgZcA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CW1P265MB042154
X-Authority-Analysis: v=2.4 cv=W6+txhWk c=1 sm=1 tr=0 ts=6b23183f cx=c_pps
 a=yq669X33ncfqIUuGGjZPqw==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=NgoYpvdbvlAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22 a=VwQbUJbxAAAA:8
 a=r_1tXGB3AAAA:8 a=VCaRT07pDvvdOr5E1YUA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-ORIG-GUID: fjWFrp6Fk3rvvMPkrcr2FNpTDVhe3fx4
X-Proofpoint-GUID: fjWFrp6Fk3rvvMPkrcr2FNpTDVhe3fx4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MSBTYWx0ZWRfX7QWHyRwBduwr
 GgA5AfGODoF0WajJUuVoWo6J1ZE3I86GakDSX3x/KIulaKytF79PEs+OcmUSErfRcCVp6q32DnR
 Q3/riymWuEXTOuY/r4uAQjConOsvYjwapd3FjxrsbYuR2AndOfkuoKYaWsU/KkMpcFS5Q1slfhE
 Wn8Vitq2ZkIY3hp9E7LQc/01/erqzp0HBriiHon/8vrT5go5rzVur7tRKrV6NYOstwjeFR8n3YV
 FM8AmLKprmZFFY7/BZEpP5q1Xe2dFL1ko7T/8FnBxzf4zgQuQADUSO9k2U8vtH8TMO6U6gdDxGw
 Utguj4p4VRyd54X2KtfgJbNdZOHnXxXKxZMx+MO73EW2zuXGlYmnsNegMBqzGRrOeJ6keB7InxL
 74ev4SvclC4I9W2YcyEGi0FSRCU4CFkzEv2ldU6otXQbrVailTaZWTHpLb53bEn3CDkw9hljhmv
 OjdO7iGoj9voJH8dF0Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MSBTYWx0ZWRfX38veGtnvfEhF
 WsMy/O+QCBEYlSX4J5ZBsFmqjbN/NxJXgX31p/vHiM0H6arFt0BWw4rcNe+gz7dH41+H4eiESyL
 OS0PkKsXVe8p9tgp7Z0zvLhilGAroOI=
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

SGkgSWtlciwNCg0KT24gTW9uLCAyMDI2LTEyLTA3IGF0IDIxOjEwICswMTAwLCBJa2VyIFBlZHJv
c2Egd3JvdGU6DQo+IEhpLA0KPiANCj4gRWwganVlLCAzIGRpYyAyMDI2IGEgbGFzIDE4OjE1LCBB
bGVzc2lvIEJlbGxlDQo+ICg8QWxlc3Npby5CZWxsZUBpbWd0ZWMuY29tPikgZXNjcmliacOzOg0K
PiA+IElzIHRoaXMgTWVzYSB2ZXJzaW9uIDwgMjUuMy4wIGFuZCBpZiBzbywgYW55IHBhcnRpY3Vs
YXIgcmVhc29uIGZvciB1c2luZyB0aGF0DQo+ID4gdmVyc2lvbiAob25lIHRoYXQgc3RpbGwgaGFz
IHRoZSAtZXhwZXJpbWVudGFsIHRhZyk/DQo+IA0KPiBIb25lc3RseSwgSSBkb24ndCByZWNhbGwg
dGhlIGV4YWN0IE1lc2EgdmVyc2lvbiBJIGhhZCBvbiBteSBpbml0aWFsIHRlc3QNCj4gc2V0dXAg
YW5kIEkgaGF2ZSBzaW5jZSByZWluc3RhbGxlZCB0aGUgc3lzdGVtLCBzbyBJIGNhbid0IGNoZWNr
IGl0IGFueW1vcmUuDQo+IEkgbGlrZWx5IGp1c3Qgd3JvdGUgYGltYWdpbmF0aW9uLWV4cGVyaW1l
bnRhbGAgb3V0IG9mIGhhYml0LiBIb3dldmVyLCB5b3VyDQo+IGVtYWlsIGdvdCBtZSBsb29raW5n
IGludG8gdGhpcyBhbmQgSSBlbmRlZCB1cCBlbmFibGluZyB0aGUgYGltYWdpbmF0aW9uYA0KPiBk
cml2ZXIgb24gTWVzYSAyNi4yLjggKG1vc3QgbGlrZWx5IGl0IHdhc24ndCBlbmFibGVkIGluIG15
IHByZXZpb3VzIHNldHVwDQo+IGVpdGhlcikuDQoNClRoYW5rcy4gSSB3YXMgY3VyaW91cyBiZWNh
dXNlIGluIHRoZW9yeSBub2JvZHkgc2hvdWxkIGJlIHVzaW5nIHRoZSBleHBlcmltZW50YWwNCk1l
c2EgZHJpdmVyIGFueSBtb3JlLg0KDQo+IA0KPiA+IERpZCB5b3Ugb25seSBkbyBsb3dlciBsZXZl
bCB0ZXN0aW5nIGxpa2UgYWJvdmUsIG9yIGFsc28gdHJpZWQgcnVubmluZyBjb21wbGV4DQo+ID4g
YXBwbGljYXRpb25zIGFuZCBwb3NzaWJseSBWdWxrYW4gQ1RTPw0KPiA+IERvIHlvdSBoYXZlIGEg
dnVsa2FuaW5mbyAtLXN1bW1hcnkgdG8gc2hhcmU/DQo+IA0KPiBJbml0aWFsbHkgSSBoYWQgb25s
eSB0ZXN0ZWQgdGhlIGxvdy1sZXZlbCBrZXJuZWwgYnJpbmctdXAgcGF0aC4gQWZ0ZXINCj4gZW5h
YmxpbmcgYC1EdnVsa2FuLWRyaXZlcnM9aW1hZ2luYXRpb25gIG9uIE1lc2EgMjYuMi44IGZvciBy
aXNjdjY0LCBJIHJhbg0KPiB1c2Vyc3BhY2UgdGVzdHMgb24gdGhlIGJvYXJkICh3aXRoIGBwb3dl
cnZyLmV4cF9od19zdXBwb3J0PTFgIG9uIHRoZSBrZXJuZWwNCj4gc2lkZSBhbmQgYFBWUl9JX1dB
TlRfQV9CUk9LRU5fVlVMS0FOX0RSSVZFUj0xYCBpbiB1c2Vyc3BhY2UpLg0KPiANCj4gSSBoYXZl
bid0IHJ1biBWdWxrYW4gQ1RTIGFuZCBXYXlsYW5kIFdTSSBzd2FwY2hhaW4gY3JlYXRpb24gY3Vy
cmVudGx5IGhpdHMNCj4gYSBudWxsLXBvaW50ZXIgZGVyZWZlcmVuY2UgaW4gTWVzYSwgc28gSSB0
ZXN0ZWQgcmVuZGVyaW5nIHVzaW5nIHRoZQ0KPiBoZWFkbGVzcyBzdXJmYWNlDQo+IGV4dGVuc2lv
bi4gQWxsIGJlbmNobWFyayBzY2VuZXMgKHZlcnRleCwgdGV4dHVyZSwgc2hhZGluZywgZWZmZWN0
MmQsDQo+IGRlc2t0b3AsIGN1YmUsDQo+IGNsZWFyKSBjb21wbGV0ZWQgY2xlYW5seSB3aXRob3V0
IEdQVSBoYW5nczoNCj4gDQo+IGB2dWxrYW5pbmZvIC0tc3VtbWFyeWAgZGV2aWNlIG91dHB1dDoN
Cj4gDQo+ICAgRGV2aWNlczoNCj4gICA9PT09PT09PQ0KPiAgIEdQVTA6DQo+ICAgYXBpVmVyc2lv
biAgICAgICAgID0gMS4yLjM1NA0KPiAgIGRyaXZlclZlcnNpb24gICAgICA9IDI2LjIuOA0KPiAg
IHZlbmRvcklEICAgICAgICAgICA9IDB4MTAxMA0KPiAgIGRldmljZUlEICAgICAgICAgICA9IDB4
MzYwNTIxODINCj4gICBkZXZpY2VUeXBlICAgICAgICAgPSBQSFlTSUNBTF9ERVZJQ0VfVFlQRV9J
TlRFR1JBVEVEX0dQVQ0KPiAgIGRldmljZU5hbWUgICAgICAgICA9IFBvd2VyVlIgQi1TZXJpZXMg
QlhFLTItMzIgTUMxDQo+ICAgZHJpdmVySUQgICAgICAgICAgID0gRFJJVkVSX0lEX0lNQUdJTkFU
SU9OX09QRU5fU09VUkNFX01FU0ENCj4gICBkcml2ZXJOYW1lICAgICAgICAgPSBJbWFnaW5hdGlv
biBvcGVuLXNvdXJjZSBNZXNhIGRyaXZlcg0KPiAgIGRyaXZlckluZm8gICAgICAgICA9IE1lc2Eg
MjYuMi44DQo+ICAgY29uZm9ybWFuY2VWZXJzaW9uID0gMS40LjMuMw0KPiANCj4gYHZrbWFyayAt
LXdpbnN5cyBoZWFkbGVzcyAtLXByZXNlbnQtbW9kZSBmaWZvYCByZXN1bHRzOg0KPiANCj4gICBb
dmVydGV4XSBkZXZpY2UtbG9jYWw9dHJ1ZTogRlBTOiAxNjIgRnJhbWVUaW1lOiA2LjE3MyBtcw0K
PiAgIFt2ZXJ0ZXhdIGRldmljZS1sb2NhbD1mYWxzZTogRlBTOiAxNjMgRnJhbWVUaW1lOiA2LjEz
NSBtcw0KPiAgIFt0ZXh0dXJlXSBhbmlzb3Ryb3B5PTA6IEZQUzogMTY0IEZyYW1lVGltZTogNi4w
OTggbXMNCj4gICBbdGV4dHVyZV0gYW5pc290cm9weT0xNjogRlBTOiAxNjMgRnJhbWVUaW1lOiA2
LjEzNSBtcw0KPiAgIFtzaGFkaW5nXSBzaGFkaW5nPWdvdXJhdWQ6IEZQUzogMTAzIEZyYW1lVGlt
ZTogOS43MDkgbXMNCj4gICBbc2hhZGluZ10gc2hhZGluZz1ibGlubi1waG9uZy1pbmY6IEZQUzog
NzcgRnJhbWVUaW1lOiAxMi45ODcgbXMNCj4gICBbc2hhZGluZ10gc2hhZGluZz1waG9uZzogRlBT
OiA1NSBGcmFtZVRpbWU6IDE4LjE4MiBtcw0KPiAgIFtzaGFkaW5nXSBzaGFkaW5nPWNlbDogRlBT
OiA1NSBGcmFtZVRpbWU6IDE4LjE4MiBtcw0KPiAgIFtlZmZlY3QyZF0ga2VybmVsPWVkZ2U6IEZQ
UzogNTUgRnJhbWVUaW1lOiAxOC4xODIgbXMNCj4gICBbZWZmZWN0MmRdIGtlcm5lbD1ibHVyOiBG
UFM6IDI5IEZyYW1lVGltZTogMzQuNDgzIG1zDQo+ICAgW2Rlc2t0b3BdIDxkZWZhdWx0PjogRlBT
OiA1NiBGcmFtZVRpbWU6IDE3Ljg1NyBtcw0KPiAgIFtjdWJlXSA8ZGVmYXVsdD46IEZQUzogMzQ0
IEZyYW1lVGltZTogMi45MDcgbXMNCj4gICBbY2xlYXJdIDxkZWZhdWx0PjogRlBTOiA4NDggRnJh
bWVUaW1lOiAxLjE3OSBtcw0KPiAgIHZrbWFyayBTY29yZTogMTc0DQo+IA0KPiBPbiBhIHJlbGF0
ZWQgbm90ZTogd291bGQgeW91IGJlIG9wZW4gdG8gYSBrZXJuZWwgcGF0Y2ggYWRkaW5nIHRoZQ0K
PiBTcGFjZW1pVCBLMSBHUFUgKEJWTkMgMzYuMjkuNTIuMTgyKSB0byBgUFZSX0dQVV9FWFBFUklN
RU5UQUxgIGluIHRoZQ0KPiBQb3dlclZSIERSTSBkcml2ZXI/DQoNClllcyBzdXJlLiBJbiBwYXJh
bGxlbCBJIHNlbnQgb3V0IGEgc21hbGwgZG9jdW1lbnRhdGlvbiB1cGRhdGUgdG8gY2xhcmlmeSB3
aGF0DQpleHBlcmltZW50YWwgbWVhbnMgKFsyXSkgYnV0IHRoZSB0d28gcGF0Y2hlcyBkb24ndCBu
ZWVkIHRvIGJlIGluIG9yZGVyLg0KDQpBcyBmb3IgbW92aW5nIHRvIHN1cHBvcnRlZCwgaXQncyBt
b3N0bHkgb24gdXMgdG8gdGhvcm91Z2hseSB0ZXN0IHRoZSBmdWxsIHN0YWNrDQp0byBlbnN1cmUg
bm8gbWFqb3IgY2hhbmdlcyBhcmUgcmVxdWlyZWQsIGluIHBhcnRpY3VsYXIgYXJvdW5kIHRoZSBV
QVBJLg0KDQpJIHdvdWxkbid0IGV4cGVjdCBwcm9ibGVtcyB3aXRoIEJYRSBvciBCWE0gKFNwYWNl
bWlUIEszIHZhcmlhbnQpIEdQVXMsIGJ1dCB3ZSdkDQpyYXRoZXIgYmUgc3VyZSBvZiB0aGF0Lg0K
DQpbMV0NCmh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2RyaS1kZXZlbC8yMDI2MTIxNS1leHAtaHct
c3VwcG9ydC1kb2MtdXBkYXRlLXYxLTEtM2EwNTQzY2FkNWY3QGltZ3RlYy5jb20vDQoNClRoYW5r
cywNCkFsZXNzaW8NCg==
