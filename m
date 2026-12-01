Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99BD0606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 08:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=Zxi2Eff6;
	dkim=pass (1024-bit key, unprotected) header.d=IMGTecCRM.onmicrosoft.com header.i=@IMGTecCRM.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-IMGTecCRM-onmicrosoft-com header.b=jtkfEVZ3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0EDA610F639;
	Tue,  1 Dec 2026 08:30:47 +0000 (UTC)
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com
 [185.132.180.163])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 24E5A10F63A;
 Tue,  1 Dec 2026 08:30:34 +0000 (UTC)
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
 by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6B16iQDt855937; Tue, 1 Dec 2026 08:30:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 dk201812; bh=3GVzkDZKkldpiGqo+j0kPt6/+vAV++Qi0goL/6TVbD4=; b=Zxi
 2Eff6SpbWVpXM8SwiF3evum6b7QxZ6tBkxFR3HQ7ZPVze/4ACu3Keio+a4tWOQqa
 Y+6K44+abWTXuKofJ4ieJccmH9LlqkDzuf7W5g3fh0PhUmqYVkyivqtRmiflc2Cm
 T1QCTvpL+e8GXz6CT5oY1HVLHM9THVe1Wowily5GfAZcIrKZj/P/vWFcgF7y9zaF
 aypHtM0t0A/0Fch8zajjYy9X+aV/bjtJYhS4o7kSvq/CDqVft3c9CeAZoFhqvrVo
 fcNWhrFJwdggoV6TqB+g4h+EoPV0e4Qw4nwFkHD5lNgDvHqnmuUINvE6T/QrCztV
 QxnI2a/BBi76PLtqAoA==
Received: from lo0p265cu003.outbound.protection.outlook.com
 (mail-uksouthazon11022124.outbound.protection.outlook.com [52.101.96.124])
 by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4j7qwyj86y-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT
 key_exchange=secp256r1); Tue, 01 Dec 2026 08:30:05 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l1qiYh3huhhIFJ18w8MAoU6hjYhY1dOsbmtswCNtT8c3mNQJS1cnY/XCH2dGjEixlnWl+htsUkkLtmboAPiDD7ymrk1+Ur8O9WSmHVBZxdFbN28KfBKStd7SEAIqIF3z2b9Ex/aavVzctlh1EYt5Z1InyHcgTBJwpclAKK36GirFoyMuG3UaS2WToNyuEwwqcbEjcUnzkActVZmiPkCGNQdpNufqRCNHWEaHHxf3fPPxFYvpwZF3Bk3kDd/4jdK2/zg9vmcMs81f0fMtW3QlLaLPRHCyGIymNMNhLojfC34XQniz71+ot/dO7pJFMQYuco4qxVZdgBIe6aJmG05HPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3GVzkDZKkldpiGqo+j0kPt6/+vAV++Qi0goL/6TVbD4=;
 b=n+21ac7JRFjufkKSZqvm7fJoKYa0uQzRhhjMaf2VeshIjcQucrW1YWkOVci3omVZyh/3mjsFHGgkksKhvoOiTQDD+CxBa6HY2gXHCk72zRNWi0le1Fyp8sEtL+DWfQX8eFh7WYpeRrX/glHRXt2Rqzdwd4/uPWDj7WU/pxlqGKH+7FRUu6n8PBPwl0UaspRrUIhBvhXEJ02lYJ/Oj/LX2K76VVnG+CWCVglC9PNV6GKpfZQqE5nn/cO9U8hLO5hb1nw8KlqSLzHfMVVxXFT9PpOq5+kz6Hu0LVplv5TiHc6puHhCIJhl2/VS5zDvcKkIcdTLq746pTVDoYgikwvJIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=imgtec.com; dmarc=pass action=none header.from=imgtec.com;
 dkim=pass header.d=imgtec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=IMGTecCRM.onmicrosoft.com; s=selector2-IMGTecCRM-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3GVzkDZKkldpiGqo+j0kPt6/+vAV++Qi0goL/6TVbD4=;
 b=jtkfEVZ3pdxSlRw8M0Qtnph6stxOD62Qgi6AFKlV/TgH5bzUBXGuF1tLJ1cs6E/UblcUfoAi/G9C48plMyJmNaMbZN/uveSiP9/m/7vlvXt6VPdXVvtpqphFUVr9jWPz4qHgXN1hHojTrZ4NGrBgILL0Iyfjz/amb+7YBe+4Q20=
Received: from LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:4b5::14)
 by CWLP265MB3219.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:be::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 08:30:01 +0000
Received: from LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM
 ([fe80::6b99:94f7:a14f:a722]) by LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM
 ([fe80::6b99:94f7:a14f:a722%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 08:30:01 +0000
From: Brajesh Gupta <Brajesh.Gupta@imgtec.com>
To: Luigi Santivetti <Luigi.Santivetti@imgtec.com>, "palmer@dabbelt.com"
 <palmer@dabbelt.com>, "tzimmermann@suse.de" <tzimmermann@suse.de>,
 "simona@ffwll.ch" <simona@ffwll.ch>, "dlan@kernel.org" <dlan@kernel.org>,
 "troy.mitchell@linux.spacemit.com" <troy.mitchell@linux.spacemit.com>,
 "liangbaihui@linux.spacemit.com" <liangbaihui@linux.spacemit.com>,
 "airlied@gmail.com" <airlied@gmail.com>, "aou@eecs.berkeley.edu"
 <aou@eecs.berkeley.edu>, Alessio Belle <Alessio.Belle@imgtec.com>,
 "maarten.lankhorst@linux.intel.com" <maarten.lankhorst@linux.intel.com>,
 "pjw@kernel.org" <pjw@kernel.org>, "alex@ghiti.fr" <alex@ghiti.fr>,
 "mripard@kernel.org" <mripard@kernel.org>
CC: "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "linux-riscv@lists.infradead.org" <linux-riscv@lists.infradead.org>,
 "gye976@gmail.com" <gye976@gmail.com>, "imagination@lists.freedesktop.org"
 <imagination@lists.freedesktop.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "spacemit@lists.linux.dev"
 <spacemit@lists.linux.dev>
Subject: Re: [EXTERNAL] Re: [PATCH v3] drm/imagination: re-check firmware idle
 state before runtime suspend
Thread-Topic: [EXTERNAL] Re: [PATCH v3] drm/imagination: re-check firmware
 idle state before runtime suspend
Thread-Index: AQHdfk4VihR+NZLITkCoA2xp/xJ1+7dGSsQAgAE1nwCAAF9OgA==
Date: Tue, 1 Dec 2026 08:30:01 +0000
Message-ID: <d4b0c3136af2d17ac77a718799f9b0cd1dbd6f30.camel@imgtec.com>
References: <20261127-img-pm-autosuspend-v3-1-3a65ee22d9b2@linux.spacemit.com>
 <d16e334b07ae9a1ee986767ed36f20e681e84382.camel@imgtec.com>
 <DN91Y65ZK8JR.11KRIFRFF04PT@linux.spacemit.com>
In-Reply-To: <DN91Y65ZK8JR.11KRIFRFF04PT@linux.spacemit.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=imgtec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LOCP265MB8661:EE_|CWLP265MB3219:EE_
x-ms-office365-filtering-correlation-id: c6658d48-c527-471e-503f-08df4f854b06
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|7416014|376014|366016|23010399003|1800799024|4143699003|261009223327099003|261009223027099003|261009221227099003|261009220027099003|261009221727099003|18002099003|22082099003|3023799007|921020|10067099003|56012099006|261021121427099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261022115727099003|261022075727099003|261102123227099003|38070700021;
x-microsoft-antispam-message-info: F21P2hcaETma14lOd9lg4awXhzuaS1L1rnVfxQeNl9Yh6vXF3L9piUXC7RvvSQg9ascqTerqMUPgOdi81WaS0O4NRJ+Lb/6g78NIgdNvwtRPThRdNIurPQMN6WJugmHYgiIbs8+4TlitYG5LdBtSsU45mhtSmGzD58pjYxDYcX/Jpr2rU1ik7PutREsdzWdEjknWjTebQHmC6DndV01UYR4rkQAbR1bC9DNHNcL2djPzI8XNrnCV5AZoFQi1/dkRlHRgDPW1IfgqHnZy28z4v12Pqgf/auNB4RGwTyXb0NSz2gnrNY5CGFU3VTs9bjhyZDY0QMXn9siMg86gJwICglZOwinUr24tSfbTmAbBw7EJpaqDDdUZ5pakMppCgXa6Oi2YR91jNpDTp9LBGURMYYPcSgaThP4opIJkmRBC/kh0r6yUbDGBMooxlmjcoSWz8NtXAhQk3JI4c/rQ+kG4wYxe4Q7hNOdzsjEAYHQRMKIj6RVK0YgGlebhGjPM+pICxyS9IDVYny3TgTjiuv3hfB6GNDKV5+slAwk8a2QuGLUmU/xaUBIup23YSHVhEr7vWSTjdsP94vDPEUtSc7atGo5TAX6x1fRylHE2y7FUANV5Bo8oIo+1gs0qvdBKv523ilRhlhTZNxVEWDfRr5VRQrVuGcgbbKZA+jkf/QbMkkT6uC1xYt24VZiaWfFwbb/fOkSIOgGLf0ypBBWkhAai+I8qo0OQhToCbYvr2WZ1vIRDLiGMRH8yhsZ9KbmgxA49
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(4143699003)(261009223327099003)(261009223027099003)(261009221227099003)(261009220027099003)(261009221727099003)(18002099003)(22082099003)(3023799007)(921020)(10067099003)(56012099006)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022115727099003)(261022075727099003)(261102123227099003)(38070700021);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?N2Y5NVF6MDEyd1NFaWVLdnJ4N25JbFlPamUyYlpPRmFLTmJvcXp2TVpWSVRP?=
 =?utf-8?B?U0ZpMjhPbU9LYUhQd0lCWitWUDNLTE5Ua2llbnMzcVZ6ekxXN2hUV2NYTEtM?=
 =?utf-8?B?bnpUY2ZZRERTbEhNOWFadlF5ZG1nY2Q4a0hlazY5NlZheU1VSnFYNGphdzgv?=
 =?utf-8?B?ZlNST2V6dXRjaGVtZDVyTG5CK1lESzJXVDlGVlFBSS84a251VFNPUkJtdXM1?=
 =?utf-8?B?UmRTeUdGVm9rQzdjK2VXK1owL3lMTThmQVNqeFVmZ3lTVURyOG4xQ08wUXp0?=
 =?utf-8?B?WVpSTjNxK25wZFVFK1ZJTWVGOFNCMk5JOTM3bExSMTRQTzJiVXErQUoxNXZ0?=
 =?utf-8?B?dVRxSnVKTEpyRkZyT2ZNbFgrdjRuVTVoNDJqN2VaRSszWXpSUkFod1V4MDd4?=
 =?utf-8?B?WWJNem5QdlBWb0xDQWd3SCt6L1NyZHJZT0ZYdGtxZ1FjQUw1UHRTUlFIZVJU?=
 =?utf-8?B?Y2g4SzNWemtNSHdNcXp5THRUZFc0SWtwTnhBeGh1d1JTbXdyZWh5OGY1R2ti?=
 =?utf-8?B?bWc4VXpyRi9TV3FZckxXK0Q3YW16WTMrdHR2cVV5djROaVhVR2pCcld4TmM1?=
 =?utf-8?B?S2M2aXNXdGVDSFR5cW8xMXhEbmxManRscXg2MTdBN2YyQVVUTDBYaXM0M3Zo?=
 =?utf-8?B?dnpFcGlHcG5qNGNxaXZiOHFvNWZFUGtJZXVYZ2xYMTJBSTE1cHFHQzMxcmFT?=
 =?utf-8?B?WFR1aUpNNktWaldlUGZkeDRkRXVGTGxHeWtkRktXTmxSNU1uSjNHR0VWZG1u?=
 =?utf-8?B?V24rTTZ3d1crZ2xRUWRsNStNUHVtS3B1S20vZXpwQS9jTjlkaGVqVGtBa3Q3?=
 =?utf-8?B?OGlQUFc2amxGOEQrRHBnT05GazBNVnZuTTlheXdmTVJqb3AvVEdPRlAvbThG?=
 =?utf-8?B?cy92a0EySVpSQ0tmYm5yWk5pWW54eU4vTmdIMnA0NG1KQk9DVkJNQVhmcGpH?=
 =?utf-8?B?d0N0RnVFOFhBeG9TRC8wM016RXZoOGZQZ1lwbjNCWDBTL29COVZOQmVhV1pi?=
 =?utf-8?B?dUIzNUhPbjF4VzkzR1Qzay9WWXZiSXBGQndtcUNZMmU1VkFkZHBXcktaUVF3?=
 =?utf-8?B?amswbnFhODBwRTZ0c2RSa0FkVnp4UmFqcGhydFFBenNwRTQ3S1NBaUF6OFFP?=
 =?utf-8?B?OUtkTytSVFBiNHMycForcGNIb0xJSklEMGVtNnRDUjRibmQzNlZMSHZLMDJS?=
 =?utf-8?B?VWRqTVhtbW5weFcxcGdIdWN5Y0NUZmFIMTc2cFIvS3N0ZmcvWENmVU1UNDJ5?=
 =?utf-8?B?RWx1UUdjeU5wYm5UQjJyZlBFOWZGU0N4VzNualFnWFZma09yVGpvUUZFYmZN?=
 =?utf-8?B?WGRYSGVxS2FzODhJYTkwTW45NmY5Z1N6Q003aUhqSDhQYStVYnVCaXIzbENm?=
 =?utf-8?B?aU9oUzZQSDVFWnpyMzJuM002b0pjb3BCN2ZqQnFESEs5Vm5KNVRtVUZoOVow?=
 =?utf-8?B?aWF0NWlheGxPL2dZMWpCWE00ZlM5QzFkRTdRTGtBZEpsSHpLakFndTVRdTB3?=
 =?utf-8?B?bGYzL0pJR2wyaWZVT0RaV1B3LzQ3eTROdk5BazRyUG1TSVJUNnRaRVA2d0hY?=
 =?utf-8?B?RklYVDFwUmJEc3hRam1yL0pyb1Q0YUJ3RE1xMUJYRVl0RVNEa3V3OU83MFpM?=
 =?utf-8?B?RGJMd05jOUxXUnRzTmgrbE1OZWdQM3E5SU5QQmM4bms4bXFxUFdqSmVvSnhp?=
 =?utf-8?B?TjRoZDNPZThjRkl2TG9pSEprbzIzM2x2dEhLMlQ5MVdlYmxwV2xJMlVPckhY?=
 =?utf-8?B?WDREWHJvSTE2REUxNWRiUXhEYjRtdnA1KytpTk5mbTNSdExCa3FSd1NMYURr?=
 =?utf-8?B?TUxxMHJZSmhMTXZsdHBHL2pQc0d5eFJjcGFPdTA2UFllYzQxZ3dTL01XNEl1?=
 =?utf-8?B?a1AybW9hZmEwakJRTDhZckpINnBpRGQzTStUN3gwdXNTaWdjRkp3RW56NExK?=
 =?utf-8?B?b3hTN2RRZlQvM2orSzlZd3M1dk41ZTdxUmx4QktYNTVndVRnakJNMFdGUnBr?=
 =?utf-8?B?ZjlMRTdSb1pNSzBONUlPaXByWVZYNlNlWE9sOFg5VVB5NVdnSFNPK1dIVGRS?=
 =?utf-8?B?cGxnM1U1d1lrb1RHTTkzWGhzNjJRR01mUzA3VHVlaHNSUGlJNUpwZ3RBSTZx?=
 =?utf-8?B?WVZ1a2lnWXBsTE8wZEZ6VU9RVDVBMUNPN3VhT21ldEVXMEVRK081ZmtFcEtZ?=
 =?utf-8?B?cXNpaXRxOU5lN3VlanJxZEJtUzZNM3FkbFQzWDB0bXB1S2VSWFp3WW5OTThN?=
 =?utf-8?B?bGw0ZEYySHNLdVBmZFdLVHpGOFB2aVJVak1MVC9wVlpyOTFucmJ4WlhvM2pE?=
 =?utf-8?B?UVkzQ0N6b3RYVXY1MmpRcGdVT0s1Q29oZys0aUNXOFVoMVJVSnpoRHdpQTdk?=
 =?utf-8?Q?3vWX2/jRbRRoUiAA=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <17D9F4E452F67447B0A605B676C7091A@GBRP265.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: lJcQqN+s/zKJQC0QIR3E0P6aJasHvgqBuRoiHKrb0kzbOtbkL1Gd1CF7n5sNPBJzLufEHn1p3+XGEk2cGo4RoKI8kfpPoxgvhQ/OZsatNK7NyxxtpfhH7hSstxQcQpjD4hzwHgm3QcYL6lwvxMwBb5QzElBGWrenkxRw8jztu8BQUZXkDhKJfXykbDsd/z6z1X2lN7NL6y5B2B/VkEzC+h3iUwIV7yHIbs3wH/ne/7P1uL0l59qZz5D0Zv3zyU4+lO/6GylmcYQ6ym/7iAQjk0LfxHfjrzx2DSHf/Rjifud5K7Lm1nJQO5HP8DoZMFq+F49kZkHI+fUac7SPpzZlHg==
X-OriginatorOrg: imgtec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: c6658d48-c527-471e-503f-08df4f854b06
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 08:30:01.7631 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0d5fd8bb-e8c2-4e0a-8dd5-2c264f7140fe
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: fl+tQdqPh1YjO1/Kno4u7BG3V9VCdCJ7DT+ONkY8GuFkmQ8lkruWt+SwG2fsGAvuj7ngLFsXNHi3e0vIDBLoe4IQVUyDjVwTBTmFWqX7pwo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWLP265MB3219
X-Authority-Analysis: v=2.4 cv=O8OsLx9W c=1 sm=1 tr=0 ts=6b0e858d cx=c_pps
 a=sYRcsskwpDRM/ZCgS4Nj5g==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=NgoYpvdbvlAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22 a=Rl9cUcc3BivhW_jByNMA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzMyBTYWx0ZWRfXxMsc/ADMlgsN
 WbhUV3gnZ+KVVVIieSTWIemBKn/M0XZe7DqhGQvbfNJt+3uIGsuTWSPwekQMl+yLJrTzOfJHSS/
 XgVEN932a5JTRi4YuEu96Bh2/4rL344=
X-Proofpoint-ORIG-GUID: Pb_fd-QP454iYL1KZcBgxFVO0zmgyc_P
X-Proofpoint-GUID: Pb_fd-QP454iYL1KZcBgxFVO0zmgyc_P
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzMyBTYWx0ZWRfX6/nkGHXkFLxi
 SD/gdcJOBnmgm1L7xfMg6Up5GUzCv92LyuXc6Kx/T5etL7+NDP0IcThB3z4vrolkjMFmDyKIHum
 xK3+Dmfey+ka5zlc/93qIEDH9VhEjS/hzd8LC222OAnbdU5x/70lHf/bH7/HngTGxcC/4liUYsl
 rEuWXbGN8Ueic5C/WoG6TjViE4YNAweHdkq5+VahoPYW9WtdPd6MGh12eE+7LKxadkO5MP2cnFp
 IaZt/hpsp2n/Ncg0txsubiL47aNUyheqt5lJUs+qcvki59IfZpy23G8Xd09GAebrlaxFaaZz9bC
 AfT1n74crJQ/xQeYQ0RWzuHwZIcF6vpDmu08zZlZsKrL1mtLCnIXVaniq7U15cXZIRFx4QpPZN8
 f+V4Rpj6snsRz61Yp74apWdYlgaVoAQD8HWuuGxgKY3XCy6o2ys3jzTOgY3RvM6ozwB7Thr2a81
 /TO7D3xVTSVAYC6zIuQ==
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCAyMDI2LTEyLTAxIGF0IDEwOjQ4ICswODAwLCBCYWlodWkgTGlhbmcgd3JvdGU6DQpI
aSBCYWlodWksDQo+ICoqKiBDQVVUSU9OOiBUaGlzIGVtYWlsIG9yaWdpbmF0ZXMgZnJvbSBhIHNv
dXJjZSBub3Qga25vd24gdG8gSW1hZ2luYXRpb24gVGVjaG5vbG9naWVzLiBUaGluayBiZWZvcmUg
eW91IGNsaWNrIGEgbGluayBvciBvcGVuIGFuIGF0dGFjaG1lbnQgKioqDQo+IA0KPiBIaSBCcmFq
ZXNoLA0KPiANCj4gVGhhbmtzIGZvciB0aGUgcmV2aWV3Lg0KPiANCj4gT24gTW9uIE5vdiAzMCwg
MjAyNiBhdCA0OjIwIFBNIENTVCwgQnJhamVzaCBHdXB0YSB3cm90ZToNCj4gWy4uLl0NCj4gPiA+
IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vaW1hZ2luYXRpb24vcHZyX2Rydi5jIGIvZHJp
dmVycy9ncHUvZHJtL2ltYWdpbmF0aW9uL3B2cl9kcnYuYw0KPiA+ID4gaW5kZXggNWM5NjVlZjAy
NzQuLmJmNzBjZDVjNmRmIDEwMDY0NA0KPiA+ID4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL2ltYWdp
bmF0aW9uL3B2cl9kcnYuYw0KPiA+ID4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2ltYWdpbmF0aW9u
L3B2cl9kcnYuYw0KPiA+ID4gQEAgLTE0NjksMTkgKzE0NjksMjQgQEAgc3RhdGljIHZvaWQgcHZy
X3JlbW92ZShzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwbGF0X2RldikNCj4gPiA+ICAJc3RydWN0
IGRybV9kZXZpY2UgKmRybV9kZXYgPSBwbGF0Zm9ybV9nZXRfZHJ2ZGF0YShwbGF0X2Rldik7DQo+
ID4gPiAgCXN0cnVjdCBwdnJfZGV2aWNlICpwdnJfZGV2ID0gdG9fcHZyX2RldmljZShkcm1fZGV2
KTsNCj4gPiA+ICANCj4gPiA+ICsJcG1fcnVudGltZV9kaXNhYmxlKGRybV9kZXYtPmRldik7DQo+
ID4gPiArDQo+ID4gPiAgCVdBUk5fT04oIXhhX2VtcHR5KCZwdnJfZGV2LT5qb2JfaWRzKSk7DQo+
ID4gPiAgCVdBUk5fT04oIXhhX2VtcHR5KCZwdnJfZGV2LT5mcmVlX2xpc3RfaWRzKSk7DQo+ID4g
PiAgDQo+ID4gPiArCXB2cl9wb3dlcl9kZXZpY2Vfc2h1dGRvd24ocHZyX2Rldik7DQo+ID4gPiAr
DQo+ID4gV2UgY291bGQgcG90ZW50aWFsbHkgZHJvcCB0aGUgaW50ZXJmYWNlIHB2cl9wb3dlcl9k
ZXZpY2Vfc2h1dGRvd24gYnkgcmVhcnJhbmdpbmcNCj4gPiBjb2RlIGFzIGZvbGxvd3MgKHBsZWFz
ZSBjaGVjayBteSBvdGhlciBjb21tZW50cyBmaXJzdCBmb3IgdGhpcyBvbmUpOg0KPiA+IA0KPiA+
IHBtX3J1bnRpbWVfZGlzYWJsZShkcm1fZGV2LT5kZXYpOw0KPiA+IA0KPiA+IGlmICghcG1fcnVu
dGltZV9zdGF0dXNfc3VzcGVuZGVkKGRldikpIHsNCj4gPiAJaW50IGVyciA9IHB2cl9wb3dlcl9k
ZXZpY2Vfb2ZmKHB2cl9kZXYpOw0KPiA+IAlpZiAoIWVycikNCj4gPiAJCXBtX3J1bnRpbWVfc2V0
X3N1c3BlbmRlZChkZXYpOw0KPiA+IAllbHNlDQo+ID4gCQlkcm1fZXJyKGRybV9kZXYsICJGYWls
ZWQgdG8gcG93ZXIgdGhlIGRldmljZSBvZmYgKCVkKVxuIiwgZXJyKTsNCj4gPiB9DQo+ID4gcG1f
cnVudGltZV9lbmFibGUoZHJtX2Rldi0+ZGV2KTsNCj4gDQo+IEFncmVlZCwgd2lsbCBpbmxpbmUg
aXQsIGFuZCBrZWVwIHRoZSBkcm1fZGV2X2VudGVyKCkvZHJtX2Rldl9leGl0KCkgcGFpcg0KPiBp
bnNpZGUgcHZyX3Bvd2VyX2RldmljZV9vZmYoKSBhcyBzdWdnZXN0ZWQgYmVsb3cuIA0KPiANCj4g
PiBQbGVhc2UgYWRkIGZvbGxvd2luZyBjb21tZW50IGZyb20gdGhlIGRlc2NyaXB0aW9uIHRvIHRo
ZSBjb2RlIGFzIHdlbGwuDQo+ID4gIlBvd2VyIG9mZiBiZWZvcmUgZGVzdHJveWluZyB0aGUgam9i
IGFuZCBmcmVlLWxpc3QgSUQgYXJyYXlzLCBzaW5jZQ0KPiA+IHRoZSBJUlEgaGFuZGxlciBjYW4g
c3RpbGwgcHJvY2VzcyBmaXJtd2FyZSBjb21tYW5kcyBkdXJpbmcgc2h1dGRvd24NCj4gPiBhbmQg
bG9vayB1cCBmcmVlLWxpc3QgSURzLiINCj4gDQo+IFdpbGwgYWRkLg0KPiANCj4gPiA+ICAJeGFf
ZGVzdHJveSgmcHZyX2Rldi0+am9iX2lkcyk7DQo+ID4gPiAgCXhhX2Rlc3Ryb3koJnB2cl9kZXYt
PmZyZWVfbGlzdF9pZHMpOw0KPiA+ID4gIA0KPiBbLi4uXQ0KPiA+ID4gK3sNCj4gPiA+ICsJc3Ry
dWN0IGRybV9kZXZpY2UgKmRybV9kZXYgPSBmcm9tX3B2cl9kZXZpY2UocHZyX2Rldik7DQo+ID4g
PiArCXN0cnVjdCBkZXZpY2UgKmRldiA9IGRybV9kZXYtPmRldjsNCj4gPiA+ICsJaW50IGlkeDsN
Cj4gPiA+ICsJaW50IGVycjsNCj4gPiA+ICsNCj4gPiA+ICsJaWYgKHBtX3J1bnRpbWVfc3RhdHVz
X3N1c3BlbmRlZChkZXYpKQ0KPiA+ID4gKwkJcmV0dXJuOw0KPiA+ID4gKw0KPiA+ID4gKwlpZiAo
IWRybV9kZXZfZW50ZXIoZHJtX2RldiwgJmlkeCkpIHsNCj4gPiA+ICsJCWRybV9lcnIoZHJtX2Rl
diwgIkRldmljZSBpcyB1bnBsdWdnZWQsIGNhbm5vdCBwb3dlciBpdCBvZmZcbiIpOw0KPiA+ID4g
KwkJcmV0dXJuOw0KPiA+ID4gKwl9DQo+ID4gPiArDQo+ID4gPiArCWVyciA9IHB2cl9wb3dlcl9k
ZXZpY2Vfb2ZmKHB2cl9kZXYpOw0KPiA+ID4gKwlkcm1fZGV2X2V4aXQoaWR4KTsNCj4gPiA+ICsJ
aWYgKCFlcnIpDQo+ID4gPiArCQllcnIgPSBwbV9ydW50aW1lX3NldF9zdXNwZW5kZWQoZGV2KTsN
Cj4gPiA+ICsNCj4gPiA+ICsJaWYgKGVycikNCj4gPiBDaGFuZ2UgdG8gJ2Vsc2UnIHBhcnQgb2Yg
dGhlIGlmIGNvbmRpdGlvbi4NCj4gPiANCj4gDQo+IFRoaXMgb25lIGdvZXMgYXdheSB3aXRoIHRo
ZSBpbmxpbmluZyBhYm92ZSDigJQgdGhlIGZ1bmN0aW9uIGlzIHJlbW92ZWQuDQo+IA0KPiA+ID4g
KwkJZHJtX2Vycihkcm1fZGV2LCAiRmFpbGVkIHRvIHBvd2VyIHRoZSBkZXZpY2Ugb2ZmICglZClc
biIsIGVycik7DQo+ID4gPiArfQ0KPiA+ID4gKw0KPiA+ID4gIGludA0KPiA+ID4gIHB2cl9wb3dl
cl9kZXZpY2Vfc3VzcGVuZChzdHJ1Y3QgZGV2aWNlICpkZXYpDQo+ID4gPiAgew0KPiA+ID4gQEAg
LTM3OCwxNSArNDIyLDE5IEBAIHB2cl9wb3dlcl9kZXZpY2Vfc3VzcGVuZChzdHJ1Y3QgZGV2aWNl
ICpkZXYpDQo+ID4gPiAgCWlmICghZHJtX2Rldl9lbnRlcihkcm1fZGV2LCAmaWR4KSkNCj4gPiA+
ICAJCXJldHVybiAtRUlPOw0KPiA+ID4gIA0KPiA+ID4gLQlpZiAoUkVBRF9PTkNFKHB2cl9kZXYt
PmZ3X2Rldi5pbml0aWFsaXNlZCkpIHsNCj4gPiA+IC0JCWVyciA9IHB2cl9wb3dlcl9md19kaXNh
YmxlKHB2cl9kZXYsIGZhbHNlLCB0cnVlKTsNCj4gPiA+IC0JCWlmIChlcnIpDQo+ID4gPiAtCQkJ
Z290byBlcnJfZHJtX2Rldl9leGl0Ow0KPiA+ID4gLQl9DQo+ID4gPiArCWlmIChSRUFEX09OQ0Uo
cHZyX2Rldi0+ZndfZGV2LmluaXRpYWxpc2VkKSAmJiAhcHZyX3Bvd2VyX2lzX2lkbGUocHZyX2Rl
dikpIHsNCj4gPiBDaGVjayBmb3IgUkVBRF9PTkNFKHB2cl9kZXYtPmZ3X2Rldi5pbml0aWFsaXNl
ZCkgY2FuIGJlIGRyb3BwZWQgZnJvbSB0aGUNCj4gPiBjb25kaXRpb24uDQo+IA0KPiBJJ2QgcmF0
aGVyIG5vdCBkcm9wIGl0IGFzLWlzOiBwdnJfZndfZmluaSgpIGNsZWFycyBpbml0aWFsaXNlZCBh
bmQgdGhlbiBmcmVlcw0KPiBmd2lmX3N5c2RhdGEgKHB2cl9mdy5jOjU2Niw1OTMpIHdpdGhvdXQg
TlVMTGluZyB0aGUgcG9pbnRlciwgc28gb24gdGhlIHByb2JlDQo+IGZhaWx1cmUgcGF0aCAocHZy
X2RldmljZV9pbml0KCkgLT4gZXJyX3BtX3J1bnRpbWVfcHV0IC0+IHBtX3J1bnRpbWVfcHV0X3N5
bmNfc3VzcGVuZCgpKQ0KPiB0aGlzIHdvdWxkIGJlIGEgTlVMTCBkZXJlZiBvciBhIHVzZS1hZnRl
ci1mcmVlLg0KPiANCj4gSG93IGFib3V0IG1vdmluZyB0aGUgZ3VhcmQgaW50byBwdnJfcG93ZXJf
aXNfaWRsZSgpIGluc3RlYWQ/DQpUaGF0J3Mgb25lIG9wdGlvbi4gQW5vdGhlciBvbmUgaXMgdG8g
c2V0IHBvaW50ZXIgdG8gTlVMTCBhZnRlciBjYWxsaW5nIGludGVyZmFjZQ0KcHZyX2Z3X29iamVj
dF9kZXN0cm95IG9yIHB2cl9md19vYmplY3RfdW5tYXBfYW5kX2Rlc3Ryb3kuDQoNClRoYW5rcywN
CkJyYWplc2gNCg0KPiANCj4gPiA+ICsJCS8qDQo+ID4gPiArCQkgKiBUaGUgZmlybXdhcmUgaGFz
IG5vdCBkcmFpbmVkIHRoZSBHUFUgeWV0LiBSZWZyZXNoIGxhc3RfYnVzeSBzbw0KPiA+ID4gKwkJ
ICogdGhlIFBNIGNvcmUgcmVzY2hlZHVsZXMgdGhlIGF1dG9zdXNwZW5kIGFuZCByZXRyaWVzIHRo
aXMgY2FsbGJhY2sNCj4gPiA+ICsJCSAqIHVudGlsIHRoZSBmaXJtd2FyZSBiZWNvbWVzIGlkbGUu
DQo+ID4gPiArCQkgKi8NCj4gPiA+ICsJCXBtX3J1bnRpbWVfbWFya19sYXN0X2J1c3koZGV2KTsN
Cj4gPiA+ICsJCWRybV9kZXZfZXhpdChpZHgpOw0KPiA+ID4gIA0KPiA+ID4gLQllcnIgPSBwdnJf
ZGV2LT5kZXZpY2VfZGF0YS0+cHdyX29wcy0+cG93ZXJfb2ZmKHB2cl9kZXYpOw0KPiA+ID4gKwkJ
cmV0dXJuIC1FQlVTWTsNCj4gPiA+ICsJfQ0KPiA+ID4gIA0KPiA+ID4gLWVycl9kcm1fZGV2X2V4
aXQ6DQo+ID4gPiArCWVyciA9IHB2cl9wb3dlcl9kZXZpY2Vfb2ZmKHB2cl9kZXYpOw0KPiA+IGRy
bV9kZXZfZW50ZXIgYW5kIGRybV9kZXZfZXhpdCBjYW4gYmUgbW92ZWQgdW5kZXIgdGhlIGludGVy
ZmFjZQ0KPiA+IHB2cl9wb3dlcl9kZXZpY2Vfb2ZmIHRvIHNpbXBsaWZ5IHB2cl9wb3dlcl9kZXZp
Y2Vfc3VzcGVuZCBpbnRlcmZhY2UuDQo+IA0KPiBXaWxsIGRvLCB0b2dldGhlciB3aXRoIHRoZSBp
bmxpbmluZyBhYm92ZS4NCj4gDQo+IFRoYW5rcywNCj4gQmFpaHVpDQoNCg==
