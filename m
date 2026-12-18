Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20CC5606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:39:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=G457AZcV;
	dkim=pass (1024-bit key, unprotected) header.d=IMGTecCRM.onmicrosoft.com header.i=@IMGTecCRM.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-IMGTecCRM-onmicrosoft-com header.b=GWnBoJ7S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 81373113897;
	Fri, 18 Dec 2026 16:39:29 +0000 (UTC)
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com
 [185.132.180.163])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 89913113897;
 Fri, 18 Dec 2026 16:39:17 +0000 (UTC)
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
 by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BI7nbFO4051173; Fri, 18 Dec 2026 16:39:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 dk201812; bh=Gg5sLxdkQWt/ntZWEB2FtPXTNaib+n7IxnR7PLrGIsE=; b=G45
 7AZcVM79dXPq91Cu9UgzivqbYQAocuCcdQzcAVTr3s16IKl+F3kAkp4rwM6lk3iB
 f7dirNE1F4NDZ0bqPoVlbdPQSjP0Ye+OoUxxRAbPwNt0vbgFtI1PWIGItNOlGkC8
 pxY5mynNoFydbObKGsFn4HaJISZJ8DegehpmQHU9rgbx5+GiWMFSNTucaTmcaIwt
 KNvrKi4dcXboRhPN4z6ALZ7V9jAaeUsBts/5uBvWJos1tGOLfIyxQn7nuFOiZal/
 MdD3vvVcbMZkjbMx8CMHCZcRsxTX8JBFsheH55j8Ge2Yv+a/0FABiFLe1XSENURG
 6z2SHJl7Ifh/YPAHCcQ==
Received: from lo3p265cu004.outbound.protection.outlook.com
 (mail-uksouthazon11020095.outbound.protection.outlook.com [52.101.196.95])
 by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jgy80drck-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT
 key_exchange=secp256r1); Fri, 18 Dec 2026 16:39:02 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t6rPcKAv/d8AOnC5/fcrejlQ/Wo4onWEGWzAEFzNG9ie2taOR8p/fdgpptVNHNZpCE3W2PcJqHINWcMhHbEReeQ1pWyTK5cvzVW3AWrAGDaCP4fUpER7akHZWdiYdLKrxPDIZNREACh4n4eKvnAOHDTWF66ZSMQqLdbOhn++bfoGgu598IdFR9oEH8uCkoLMoh/uA522tAkcSBTCsW8kApWFfM4/8pzBP4TfpZKoVQis1zP1oSh1p+TvCLlG+oscbZOX6/FuaXoGqorAU0I3bFWPXwmbCKV9YW6VxhevqyJjorW8dohyrtlZOB9FC4W4DCqLGptgC3gac3Xj4jf8CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Gg5sLxdkQWt/ntZWEB2FtPXTNaib+n7IxnR7PLrGIsE=;
 b=Id50ZSkIKAb20iBWAZEiHD0oZIc8U4Jmg6hHTVm1kud8eFe4a5MKnYbAjH4zphnWlFpH+nJLX8qkfPzpZE6qhttAT41U/meFwrjKevSRkedYt25LhrlHveu1aLLFIpd+NQD1/tDagaGCxI+pvrniAJaUMDT+5E4wZ+NbhhQv6uNVPqyng0Ho+uUDC8vCtOL6PrisyD38KowQqQDycWfZ15wPq9lZSAqi2508YJB6PZPGFnHklzZ/O/Spl/vDROu4ka+kSFS38echz6F0nJ9aJnD/bBvTUTdLMDWUeiORLOLiidEDIHmi/YPqtmGcGaTemJHBsg/p2MD2C2Thiqj/+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=imgtec.com; dmarc=pass action=none header.from=imgtec.com;
 dkim=pass header.d=imgtec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=IMGTecCRM.onmicrosoft.com; s=selector2-IMGTecCRM-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Gg5sLxdkQWt/ntZWEB2FtPXTNaib+n7IxnR7PLrGIsE=;
 b=GWnBoJ7SaVOO4uZAbKKAFIss8Uqga9m6Iq5Nilta8hYx7gooTuJAHn0aiE6i2INVPbZeFsjADTUqmkdKGONmUUdWoGBFFV/1yvcoHafImbo20I6078J9yAny5/JvHkvxdQPwTP/ml/7tTkk2kLCYoHIPcoU3YNB0Tv2h1SF/GxA=
Received: from CWLP265MB7087.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1fc::8)
 by LO5P265MB9338.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:4c9::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 16:39:00 +0000
Received: from CWLP265MB7087.GBRP265.PROD.OUTLOOK.COM
 ([fe80::a05d:838f:e345:fae4]) by CWLP265MB7087.GBRP265.PROD.OUTLOOK.COM
 ([fe80::a05d:838f:e345:fae4%5]) with mapi id 15.21.0755.006; Fri, 18 Dec 2026
 16:38:59 +0000
From: Alessio Belle <Alessio.Belle@imgtec.com>
To: "alastair@d-silva.org" <alastair@d-silva.org>
CC: "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "imagination@lists.freedesktop.org" <imagination@lists.freedesktop.org>,
 Luigi Santivetti <Luigi.Santivetti@imgtec.com>
Subject: Re: [RFC] drm/imagination: Separate firmware path for open-source
 PowerVR firmware
Thread-Topic: [RFC] drm/imagination: Separate firmware path for open-source
 PowerVR firmware
Thread-Index: AQHdjw5IlHTbbDYHmkuk5KYNufVJRw==
Date: Fri, 18 Dec 2026 16:38:59 +0000
Message-ID: <11b415a001c0106df23d7fde87beb303f065b55e.camel@imgtec.com>
References: <20261130015737.01BFA42A36@www.nmnhosting.com>
In-Reply-To: <20261130015737.01BFA42A36@www.nmnhosting.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=imgtec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CWLP265MB7087:EE_|LO5P265MB9338:EE_
x-ms-office365-filtering-correlation-id: a8014ec5-2066-4a9f-9f1d-08df5d256ae3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|261009223027099003|38070700021|22082099003|18002099003|56012099006|261022115727099003|261021121427099003|261028144727099003|261026140227099003|261022075727099003|261102123227099003|261026121527099003|10067099003|261022105027099003;
x-microsoft-antispam-message-info: w25HD0fd9ArdibHDN6YOY00ajMtzVUhAus3p04E6tUo61tU8ewVWYg8snab5EU1FzpRlZ/9n08eSyuzEUr5bmSI0533kAj1E+s+1qqZEb/fMRVCnQQiGg/8z7UTJba3owSbMbNzM+Psby9olDoeorPgCxDaj6Mw2yW21TNp8cWI4lEj1w/8IddhgMsCWaLabr18A43cUcWKDe3jU4fwQANQP8J7gTdd70Exn7kTrNUp7eWhhyUB9kX+gCVihc77cvlT27NUD4wsrWjnF9hWiAK0ZnxWlv5Yd70x0RUArjaRGp+B1pCVDjf10f9lY/oyCwGyNqwM+VaNx0GY4OcwgEDh+qBqJYStUpxBa3ywTlDkIj1zQFl5MXSq6qVPKkgDIUcoYBGtQ3yhTYjb29eZfV77rnQ5er+dn7Mia0AxOiUkKtkqdqs4suttK+9AhRqEQ6Bz+UncOT0ehzGSq/JKW2zPs+gzMTFoaf9mVR1bjrw7xcbVsZGrqT5qxUn5//HNTTpkvsCuWZAyS29c5HjSZoXwmU1z4P3sweiERF5Vl7mfuF2sF0cmcsOWeDJNlzykyvR6zMzkbnvNSLXFvoB/amGhHlsDBpemNQFAd5HjIPbxD6V4IOsF6cL1+8vY65dYYCRVUgTfXpP3sYPwG8KJPx2yEmkITSiq1rGPlG4dlOqQ=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CWLP265MB7087.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(261009223027099003)(38070700021)(22082099003)(18002099003)(56012099006)(261022115727099003)(261021121427099003)(261028144727099003)(261026140227099003)(261022075727099003)(261102123227099003)(261026121527099003)(10067099003)(261022105027099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?OHhRdVlhWTdselF1dHEwTnV1WUJhbmw3SEV6MzlEUjBLbWk5OHV1UERHa1Rp?=
 =?utf-8?B?dW5YclltS0VVZ1NqTzJGb0hQcDhoYzFNRjhybzNRRjUvQWplNXJ6U2htSHZC?=
 =?utf-8?B?OGpLdmxzWEY3cDViZEVsOWxOcU50QlNyY3prVUIzaTNWSTJVYXZGSXJycHVW?=
 =?utf-8?B?SWRwMlI3VUordjNnNlhsUllYb1JaZjYvQWJyeWx5bzlRakNZb05BblpNS2pa?=
 =?utf-8?B?enZxeCtrKy9Gc0ZDWndoanF6UUVhMU9FUXFpaSszVFlvLzlsZytRb3U3cE1w?=
 =?utf-8?B?Rkp1eDZkUG84aHU4Ni9FdzcwelBXMGNDME9Fa0Y4UXNJaU1GRnhKanFSTlNC?=
 =?utf-8?B?b2JoMm9VUUNXUXIvL1k1SGNyOGN5SlZjVG5wQ1lZbmd4eGNNYkhsQUJQQlZK?=
 =?utf-8?B?SGJFRUFXbDFBK2hHdEVIWGJOdDRrT0ZnV1RDZWlUTjVMZktIMGg0YXdsVlJZ?=
 =?utf-8?B?dHZwa3NvWjNmU0pmb0RwWERqbnRsdllKMWFvNGI3bFdSTy9GMVdnais0ellI?=
 =?utf-8?B?aUNyWXR4R1lYSkdnVnBZS0d4RUt0QnVCdHFnTmlCRUdORUpFTGRkWnN6LzNt?=
 =?utf-8?B?SWVKMVhvVWRwM0JJZThzZENJZ3pnTXNuNTRaYWprZWZGOXBPZnJvdThTNTFE?=
 =?utf-8?B?OHFDL2hNZVJ1U0N2bmtoNllzUkdQRzlodTRIelVNK1pXRzdzYS9vYjN0aTY3?=
 =?utf-8?B?SkRwM0VwVlppY0tZNW9vQlQ5UEorSW5RcWZxb1JKRGVham1qVy9xZ1hjU0NC?=
 =?utf-8?B?WDEyd0liYmlHUm5SQU41cklick1oMnd5UDQrdjdJa1A2cHJaMkJsSE9wa1hz?=
 =?utf-8?B?emhJZEpwL1hEM1dVY1MxNndEckZPODRoemNBUmhEbndaOTBibzg3eXdselJM?=
 =?utf-8?B?U3U4c3VLV0JIWlV2NlZ0NGM2aEtMQmNLMk1FdXRWRVdNRW13aFlvUndqOVdR?=
 =?utf-8?B?QlhqY2RGYVN0ZHh5N0I2YmlqM0JSWTZINHdiLzN2cm9iV25DY2p6cXFFU3p6?=
 =?utf-8?B?cXpNeEp6aXg5SGRzSy8vWnFQUHZKV2NGTHJjNEwvbVN2MjhBbmU5WVpmRmRE?=
 =?utf-8?B?ZlpSLzRIUFZ4VmhZMWl1L0wrVjlrd2hXbHBCNHJERHp1cmw1K2U2TXBSdEFU?=
 =?utf-8?B?VVZZYXQ1TDRnaWdyZ1NmS2ZueUY5YU1qbEFiWUxHVVhaaGk1NVh4WWxiUzB0?=
 =?utf-8?B?SDhNbmRSSXJROGtlRWtWQUdwdExHdzg1N0ExaVM4dGpBL1lSU0MzRGRpcEMz?=
 =?utf-8?B?czFwamlMNFRXMDVwSFJILzIrSktIN1oxODR0UjFSN2dDLzMyZjRWYTlxL1ZG?=
 =?utf-8?B?Q2FiWFFaQmpyUi9PblBucENmZUh6REc4cmZsRFBNd0lVQ1JiUG52bm9VaGNh?=
 =?utf-8?B?UjBGM2pQOE81YUtmQzcwZnBqZlNkK0U4VjV6c21pYlIvL0dQbTNkZWdRUTVD?=
 =?utf-8?B?RldvSVZoNHlJY0d1ZVMxeHBTaHRhR0lyNis5a1BmVC9rMkVMTUwyNlNpUEkv?=
 =?utf-8?B?aDlKbk0xS3RyUS9GT2RXTWxYT3ErSG95R3FtenVMdDE1dVY5emVPZ0hVb2Vi?=
 =?utf-8?B?bFE2YTdmYjhjRllxL2NoOUd4UGtDR1Nrb1JiQ1pCZ0VsVmpCMllKc2djQjEz?=
 =?utf-8?B?Tm9xZ3lRUHBybUdDYS9CamFjY0ZxaXpVYkVZWjBoNGRnalF0UWFhRm05cTh0?=
 =?utf-8?B?SzZDVWVGcUphK010UFdzYzMvbUthL0p6SG9GYzl6QjQyTWFxRmlwM29teEMr?=
 =?utf-8?B?blJQMUtkNHFHVGxXYjErTFlxbXB6M3o3aENyRStqQmk1Y0NGK1E2MFo4TjJK?=
 =?utf-8?B?WlIwVzl0eG1lWEJXeVBESFVrMXJ2Mlg0bTdIMmg2QlN0eWhCeURCbEtoOXlV?=
 =?utf-8?B?TVhVV1pqZnROOTlBZ2tpRWlmWUYwNkpIU0tqblFQa0ZOSWIzUmdIbDM3TktE?=
 =?utf-8?B?d1d0WHNVR1ZiQTdWMDhRSWtDaGRPL1psSDBhMWp3MGNqUjU4cDhrMnU4K3pw?=
 =?utf-8?B?ZWlMTTJUUjNSaXUwVjR0TVlJSmpUOVRSeC9HTlRHYzJUNVc1a01hRHNZQkJi?=
 =?utf-8?B?ZWV2aUFTNnU5cEFROS9TZ00zRlJSZ1VPSFhVbU54cjZvUjQwWEVHN29EMXJZ?=
 =?utf-8?B?RmhUTDlUUDFjQ1hUTi9DckNNT01CSE1EQWNIVU1FTXZ0Ni8vSWRXYUphaEEz?=
 =?utf-8?B?VUtNenplTERxd0U2Y1JqRWExeGJUZEtGNXN6Mm9pU1l0c0lUcTQ1ck9TRDkv?=
 =?utf-8?B?NnpuN1ZHOXBnV3BVYnlvSTZoYkdCMnhCZHNhK29OeXNaTWJuNTJNWjdEWWZw?=
 =?utf-8?B?N05Vd1VveGhNWVdnUzZOaEt2QTU2d3dmZWwzTHVuaVRrKzMycEhEamxGZ09Q?=
 =?utf-8?Q?AATdrwmgGOq0qFWU=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <A721C3D19EFE7C4798D6CEF41C5FC165@GBRP265.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: cxibuXmMJ9obCDZrUQCeKE4fY/etE6opwQj+6mizkKYrutwJDU+GXV2amgktkpXDrQcdl5RTpLe6nolroNcylNciSTEihG89bPSJutmnLk3QtpgSXZ36H7vNbaiVr8pkZH+J2OEdGpluX+WehcO2Q7F2fPv+en7zRhqjICkp/3h6h7qplXWqq9k1tSy47DifQX1kQF0Yk1Br5Tt9gx83XkL9TAgORkAMangYDX2+s+hIMZbknS/AQw+ObRrayPrBF2jDlip+Ki9mviUdJHtdxfFzfF1U/JoKWvFXSfUQRvZIgqJqrASZAkx6mvFYq+rgQkWhrgL8fz7B8cfB65dzow==
X-OriginatorOrg: imgtec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB7087.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: a8014ec5-2066-4a9f-9f1d-08df5d256ae3
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 16:38:59.7614 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0d5fd8bb-e8c2-4e0a-8dd5-2c264f7140fe
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 9spbdLjLKz/5MnhkO/3DBdzSs9dlEZ4+IhQ6h1DGY4uS/iRC3T1SDVHbDIYl/C8WluKl8vHNiZMIOL+p+6KkDoaMzsPfBOy9y2UVYgcN6+U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO5P265MB9338
X-Authority-Analysis: v=2.4 cv=UfLE26SN c=1 sm=1 tr=0 ts=6b2561a6 cx=c_pps
 a=EwQ7Dc7xCR1g40m7zX1oug==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=NgoYpvdbvlAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22 a=e5mUnYsNAAAA:8
 a=p0WdMEafAAAA:8 a=NEAV23lmAAAA:8 a=He3b7PtYdYqbHbctMtUA:9 a=QEXdDO2ut3YA:10
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-GUID: SUdU4jz61GS6uL6SqJI9S8jZ2_5IS6hT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2NiBTYWx0ZWRfX62M7TFgZ3Yyf
 MWX841HQYSrEgGhZWz4BFlmwkl/jIslsJPhE7/iUSTwNWH3WPE7I7eO4GIwQxtlwFKC8KtN/XgY
 45xM7bL6wRqc0x35NBOrRUvSOqhzPb9y+UxsPo9DC11+qR+zzNZxU8nBSJ4n/IraMDWsCXvGYpF
 TZ85wJ2drreZdC2Rziw2EsHjMAsyh3Qxusg2U8rko6uMh9LFvbj7bl761KNnqTWQAGyiOXUSoUU
 73Qr9kDR4DXnFtQx7UBD+ohR1Kaa40Ct9qK0+o4r26EAPI0zk3uR5t1QqBVCzX2vbM7aELlNJT+
 Iw1x5Fh+kL58mzGExNmxdfZqUod7OlplDaPU6LQC0gYaEnZbqL+bJBGoerp9HMhzDJfLk7DJrxz
 WaC+AuY85D9RNSx4RhEdRg9Nqqv3U2OFNABvxsCpqicXgypEmLtIvrrWwkqOBOFhi/SkwF7kUzN
 6onT0cWUyRWDk+T97Wg==
X-Proofpoint-ORIG-GUID: SUdU4jz61GS6uL6SqJI9S8jZ2_5IS6hT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2NiBTYWx0ZWRfXzwM30I+lebut
 veA/wko5G5mOL4ja0stqAChWVuCClzmvkVYylq2kOq7PjZ5NVr1EF4G6sd9cGvBrI+sPYSN9pgt
 ErZadPPQfdZYjXZqwM1ZtejVlHmxQgo=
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQWxhc3RhaXIsDQoNCk9uIE1vbiwgMjAyNi0xMS0zMCBhdCAxMjo1NyArMTEwMCwgQWxhc3Rh
aXIgRCdTaWx2YSB3cm90ZToNCj4gSGkgYWxsLA0KPiANCj4gSSBhbSB3b3JraW5nIG9uIGEgY2xl
YW4tcm9vbSwgb3Blbi1zb3VyY2UgKEdQTC0zLjAtb3ItbGF0ZXIpIGZpcm13YXJlDQo+IHByb2pl
Y3QgZm9yIFBvd2VyVlIgUm9ndWUgTUlQUyBHUFVzICh0ZXN0ZWQgb24gQlhNLTQtNjQgTUMxLCBC
Vk5DDQo+IDM2LjU2LjEwNC4xODMsIEFsbHdpbm5lciBBNzMzKSBbMV0uIEl0IGJ1aWxkcyB0d28g
ZmlybXdhcmVzOg0KPiANCj4gICAxLiBBIGRyb3AtaW4gZmlybXdhcmUgaW1wbGVtZW50aW5nIHRo
ZSB1cHN0cmVhbSBgcG93ZXJ2cmAgQUJJDQo+ICAgICAgKHBhc3NlcyBWdWxrYW4gY29tcHV0ZSwg
M0QsIFpMUywgTVJULCBhbmQgVFFfM0QgdGVzdHMgd2l0aCBNZXNhKS4NCj4gICAyLiBBbiBleHBl
cmltZW50YWwgdmVuZG9yLW5ldXRyYWwgY29udHJvbC1wbGFuZSBmaXJtd2FyZSB3aXRoIGl0cyBv
d24NCj4gICAgICBEUk0gZHJpdmVyIGFuZCBNZXNhIHdpbnN5cywgcmVzZXJ2aW5nIHRoZSB0b3At
bGV2ZWwgYGxpYnJlZ3B1L2ANCj4gICAgICBuYW1lc3BhY2UgKGBsaWJyZWdwdS9saWJyZWdwdV9y
b2d1ZV88YnZuYz4uYmluYCkuDQoNCk1lc2EgYW5kIERSTSBhbHJlYWR5IGFyZSBtb3N0bHktdmVu
ZG9yLW5ldXRyYWwgY29tbW9uIGluZnJhc3RydWN0dXJlLCB3aXRoIHRoZQ0KcmVzdCBiZWluZyBz
cGVjaWZpYyB0byBIVyBpbXBsZW1lbnRhdGlvbnMgYW5kIGRpZmZlcmVudCBlbm91Z2ggdG8gbWFr
ZSBzaGFyaW5nDQpjb21wbGljYXRlZCAoaW5jbHVkaW5nIGNvb3JkaW5hdGluZyB3aGVuIGNvbXBh
bmllcyBhbmQgbWFpbnRhaW5lcnMgaGF2ZQ0KZGlmZmVyZW50IHBsYW5zLCBwcmlvcml0aWVzIGV0
Yy4pLg0KDQpBcyBmYXIgYXMgSSBjYW4gc2VlIGZyb20gdGhlIHJlcG9zaXRvcnkgbGlua2VkIGJl
bG93LCB0aGlzIHNlZW1zIHRvIGJlDQpyZWltcGxlbWVudGluZyBhIHN1YnNldCBvZiB3aGF0IGFs
cmVhZHkgZXhpc3RzLCBjdXJyZW50bHkgZm9yIGEgc3BlY2lmaWMgUG93ZXJWUg0KR1BVIG9ubHku
IEl04oCZcyBub3Qgb2J2aW91cyB3aGF0IHZhbHVlIHN1cHBvcnRpbmcgdGhpcyB1cHN0cmVhbSBi
cmluZ3M7IGl0IGRvZXMNCmJyaW5nIGFkZGl0aW9uYWwgdGVzdGluZyBidXJkZW4sIHdoaWNoIHdl
IGRvbuKAmXQgaGF2ZSB0aGUgY2FwYWNpdHkgZm9yLA0KZXNwZWNpYWxseSB3aGVuIHRoZXJlIGlz
IG5vIGV2aWRlbmNlIHRoaXMgd2lsbCBiZSBtYWludGFpbmVkIGluIHRoZSBtZWRpdW0gdG8NCmxv
bmcgdGVybS4gSSB0aGluayB0aGUgZWZmb3J0IHdvdWxkIGJlIGJlc3Qgc3BlbnQgaW1wcm92aW5n
IHdoYXQgaXMgYXZhaWxhYmxlLg0KDQo+IA0KPiBUbyBzdWJtaXQgdGhlIGRyb3AtaW4gYmluYXJ5
IHRvIGBsaW51eC1maXJtd2FyZWAgd2l0aG91dCBjb2xsaWRpbmcgd2l0aA0KPiBJbWFnaW5hdGlv
bidzIGBwb3dlcnZyL3JvZ3VlXzxidm5jPl92MS5md2AgbmFtZXNwYWNlLCBJIHByb3Bvc2UgYQ0K
PiBzZXBhcmF0ZSBmaXJtd2FyZSBwYXRoIGluIGBkcml2ZXJzL2dwdS9kcm0vaW1hZ2luYXRpb24v
cHZyX2Z3LmNgOg0KPiANCj4gICAtIGBwb3dlcnZyL2xpYnJlZ3B1L3JvZ3VlXzxidm5jPl92MS5m
d2ANCg0KInBvd2VydnIvKiIgaXMgZm9yIGZpcm13YXJlIGJpbmFyaWVzIHJlbGVhc2VkIGJ5IElt
YWdpbmF0aW9uIG9ubHkuIEFueSB0ZXJtIHRoYXQNCnJlbGF0ZXMgdG8gSW1hZ2luYXRpb24sIFBv
d2VyVlIgb3IgcHJvZHVjdCBuYW1lcyBzaG91bGQgYWxzbyBub3QgYmUgdXNlZCwgdG8gbm90DQpj
cmVhdGUgYW55IGNvbmZ1c2lvbiBvbiB3aGVyZSB0aGVzZSBiaW5hcmllcyBtaWdodCBjb21lIGZy
b20gYW5kIHdoYXQgbGV2ZWwgb2YNCnN1cHBvcnQgaXMgcHJvdmlkZWQuDQoNCj4gDQo+IEV4cGVj
dGVkIHJlc3VsdDogb3Blbi1zb3VyY2UgYW5kIHByb3ByaWV0YXJ5IGZpcm13YXJlcyBjb2V4aXN0
IGNsZWFubHkNCj4gaW4gYGxpbnV4LWZpcm13YXJlYCBhbmQgZGlzdHJpYnV0aW9uIHBhY2thZ2Vz
LiBUaGUgYHBvd2VydnJgIGRyaXZlciBjYW4NCj4gZmFsbCBiYWNrIGJldHdlZW4gcGF0aHMgb3Ig
c2VsZWN0IG9uZSB2aWEgYSBtb2R1bGUgcGFyYW1ldGVyLg0KPiANCj4gQmVmb3JlIHNlbmRpbmcg
cGF0Y2hlcywgZG9lcyB0aGlzIHBhdGggY29udmVudGlvbiBsb29rIHJlYXNvbmFibGUgdG8gdGhl
DQo+IFBvd2VyVlIgYW5kIERSTSBtYWludGFpbmVycz8gRmVlZGJhY2sgb24gd2hldGhlciB0aGUg
dmVuZG9yLW5ldXRyYWwNCj4gZmlybXdhcmUgZGlyZWN0aW9uIGlzIGFsc28gb2YgaW50ZXJlc3Qg
aXMgd2VsY29tZS4NCg0KV2UgYXJlIG5vdCBpbnRlcmVzdGVkIGluIG1lcmdpbmcgc3VwcG9ydCBm
b3IgdGhpcmQgcGFydHkgZmlybXdhcmUuIElmIHRoZXJlDQppc24ndCBhbHJlYWR5IGZpcm13YXJl
IGF2YWlsYWJsZSBmb3IgYSBHUFUsIG9yIGZvciBzdXBwb3J0IGZvciBhbHJlYWR5IHJlbGVhc2Vk
DQpvbmVzLCBhbnlvbmUgY2FuIG9wZW4gcmVxdWVzdHMgZm9yIHRoZW0gdmlhIG91ciBHaXRsYWIg
ZmlybXdhcmUgcmVwb3NpdG9yeSBhdA0KWzFdIChmb3IgQlhNLTQtNjQgMzYuNTYuMTA0LjE4MyBp
biBwYXJ0aWN1bGFyLCBzZWUgWzJdKS4gT25jZSB0aGUgd2hvbGUgc3RhY2sNCmhhcyBiZWVuIHRo
b3JvdWdobHkgdGVzdGVkIGZvciBhIGdpdmVuIEdQVSwgZmlybXdhcmUgYmluYXJpZXMgZm9yIGl0
IHdpbGwgYWxzbw0KYmUgdXBzdHJlYW1lZCBhbmQgbWFpbnRhaW5lZCBhdCBbM10uDQoNClsxXQ0K
aHR0cHM6Ly9naXRsYWIuZnJlZWRlc2t0b3Aub3JnL2ltYWdpbmF0aW9uL2xpbnV4LWZpcm13YXJl
Ly0vdHJlZS9wb3dlcnZyL3Bvd2VydnINClsyXSBodHRwczovL2dpdGxhYi5mcmVlZGVza3RvcC5v
cmcvaW1hZ2luYXRpb24vbGludXgtZmlybXdhcmUvLS93b3JrX2l0ZW1zLzEyDQpbM10gaHR0cHM6
Ly9naXRsYWIuY29tL2tlcm5lbC1maXJtd2FyZS9saW51eC1maXJtd2FyZS8tL3RyZWUvbWFpbi9w
b3dlcnZyDQoNClRoYW5rcywNCkFsZXNzaW8NCg0KPiANCj4gWzFdIGh0dHBzOi8vZ2l0aHViLmNv
bS9MaWJyZUdQVS9saWJyZWdwdQ0KPiANCj4gQmVzdCByZWdhcmRzLA0KPiBBbGFzdGFpcg0KDQo=
