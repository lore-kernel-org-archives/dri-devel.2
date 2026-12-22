Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22E90606A683
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 06:00:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=RThwTsHh;
	dkim=pass (1024-bit key) header.d=IMGTecCRM.onmicrosoft.com header.i=@IMGTecCRM.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-IMGTecCRM-onmicrosoft-com header.b=AJygsh6z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7270310E8C1;
	Tue, 22 Dec 2026 05:59:52 +0000 (UTC)
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com
 [185.132.180.163])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0A8E710E3E9;
 Tue, 22 Dec 2026 05:59:39 +0000 (UTC)
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
 by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BM4pdPN1679211; Tue, 22 Dec 2026 05:59:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 dk201812; bh=w7ZrlK2IGywkE4BqoNrWbISipKvB4RxdrsAwqJ9mdj4=; b=RTh
 wTsHhMoU7QB3MuiKtJO+jKiXQ0maBAa7Z6RR0sAjBzDWsafGxRhcGbU5zl9G1bTN
 7Ik64e3ZprA6OxNPFdL2kgV1NUskIHjVZVPgV6/+Wy3rLbogFo4e8ppk9+F9rrGA
 iGE/ec+2ibTXLk0FB+9tFth2sdZEZ/ESaqQZnHNX0KesrWff0uwZDjdFFunDwrYS
 S57r9+OCAVndcjFroLngjyNazwLeTWsXC/ukQui/42d0WnOdwJRIOZqkdClAwar7
 9SYbUOG94Ohg8KxFchit9MIeIVN0f7LlQqsAIvJ2adzY4RDdiKVxp3/H7RP2qD8e
 7r19CZbV9f5hleeH/OA==
Received: from cwxp265cu009.outbound.protection.outlook.com
 (mail-ukwestazon11021109.outbound.protection.outlook.com [52.101.100.109])
 by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jnjw121gn-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT
 key_exchange=secp256r1); Tue, 22 Dec 2026 05:59:21 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YOnTwcDjfRxt6sH1NinGlsa6ijchWsUEvk+pRgRBauGEQpdf6jotWIAcsg9m/nWKtYxAMCdB30p/OEkdWFIKxt7qoFOrxH3SOvqw/x9io9HpFREhKm8sh0XDwb255qdhM9AqEyxlnSJfAG5lDm/rlZ6kftzdk8ArwfYQ391K6XOesMXhdfCCZYudhvk0iasF0nnGK+msjX38OextnwaGVwgkX5NQfqN96ReIoknqG0CL0WVn8K9qpQzmM6J0C2ssuVUM2Y2nVJVnQ6d2HJzddbwwFfnBK5LbAx4e4tR416JVNA9eLA2KlbFYoaYcptXlEsa2ksPsnLRBaPT1JAqAUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=w7ZrlK2IGywkE4BqoNrWbISipKvB4RxdrsAwqJ9mdj4=;
 b=CBAOi47xS5M6FwhpxJze305TGuuFg2/NWYdRRKv4utiR2yFHHLoRnrriXeipb9kIYaEJi4ODDSAUNuXUvx893hp0y0kjuDeqzwKQBuX8KWf0qrJzSorHBqbNPyIotUzCuXB+4qL9nzhNURuIjgCmsUjHZFN20Yz+k6WuSmVLP+jqwfwPbyp55EsSHDkI2bTRXAkpKL8op5h9JOfv6vlF2jcdvwxf8oSP9x0xH2u/pEWw1fL/P+y8VP5w0u+ct1dncbj0DSe7eq99eWXd8wLDOWaB/agqKk+1nEwy3nPFAGMDGcTJIRIGB9zgBpGZhE262uEZMdfVpIRmKJPXbb8TlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=imgtec.com; dmarc=pass action=none header.from=imgtec.com;
 dkim=pass header.d=imgtec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=IMGTecCRM.onmicrosoft.com; s=selector2-IMGTecCRM-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=w7ZrlK2IGywkE4BqoNrWbISipKvB4RxdrsAwqJ9mdj4=;
 b=AJygsh6zFgou0RD9YcDabeL/VhoFOq0RRAL1SgmL78LizhbPp88VFkOErSiOlh0I74NvwDzPAL9vJSRHfLF6syW48yywo2bQUadwZcB5sNGVYwFrMDLhwkdVtP3KQtvDoEy/tToJBjmLFXjSs5D/FkqVcKjOPve4ovGF06S6V/I=
Received: from LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:4b5::14)
 by LO9P265MB7525.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:39f::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 05:59:18 +0000
Received: from LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM
 ([fe80::6b99:94f7:a14f:a722]) by LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM
 ([fe80::6b99:94f7:a14f:a722%4]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 05:59:18 +0000
From: Brajesh Gupta <Brajesh.Gupta@imgtec.com>
To: Luigi Santivetti <Luigi.Santivetti@imgtec.com>, "aou@eecs.berkeley.edu"
 <aou@eecs.berkeley.edu>, "tzimmermann@suse.de" <tzimmermann@suse.de>,
 "simona@ffwll.ch" <simona@ffwll.ch>, "pjw@kernel.org" <pjw@kernel.org>,
 "alex@ghiti.fr" <alex@ghiti.fr>, "airlied@gmail.com" <airlied@gmail.com>,
 Alessio Belle <Alessio.Belle@imgtec.com>,
 "maarten.lankhorst@linux.intel.com" <maarten.lankhorst@linux.intel.com>,
 Alexandru Dadu <Alexandru.Dadu@imgtec.com>,
 "mripard@kernel.org" <mripard@kernel.org>,
 "palmer@dabbelt.com" <palmer@dabbelt.com>
CC: "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "opensource@mtcoster.net" <opensource@mtcoster.net>,
 "imagination@lists.freedesktop.org" <imagination@lists.freedesktop.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v11 0/4] drm/imagination: Clean up MIPS firmware interfaces
Thread-Topic: [PATCH v11 0/4] drm/imagination: Clean up MIPS firmware
 interfaces
Thread-Index: AQHdkVbqZswAK6lNE02uEPpxwcQvbLdokHqA
Date: Tue, 22 Dec 2026 05:59:18 +0000
Message-ID: <8d25340f8186edf29c07723f741fee12bea6587e.camel@imgtec.com>
References: <20261221-b4-simplify-mips-pte-defs-v11-0-09670c55065e@imgtec.com>
In-Reply-To: <20261221-b4-simplify-mips-pte-defs-v11-0-09670c55065e@imgtec.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=imgtec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LOCP265MB8661:EE_|LO9P265MB7525:EE_
x-ms-office365-filtering-correlation-id: 7bdcd4b1-9daf-4a01-23cf-08df5ff0b76a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|7416014|1800799024|56012099006|261009223027099003|38070700021|921020|22082099003|18002099003|261026140227099003|261026121527099003|261102123227099003|261028144727099003|261022105027099003|261021123027099003|261022075727099003|261022115727099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info: rWFQn5cZdfhTCjhpGn3O2AbfeWinDeB9Ps0GuSUna8mZmFA5zEdbJeCpkUq4TquuZrbPbj1wj7G4QCzsx/y3I2Br+6ogGZxXUQ6n4DJ+oxVkESTlV5sGDlvxHHA+TJL4zu+9rpRP2Ivt+QU5y71LkOxIU7yknOgabxXQrVZ6FTLU9O2QMEJ8zR7mtmfNrumyFuew3yZFkQzwJ/nxIhg5zawSP5H0s5wd8Fq23XI1/0QE04mUNR9utXMvsEPoOCpy90CvxwDNKZ8MjAlbP9vRtOpOrYLgTt0LBMIDm2O/lXk3biT2KigEwoCoes4wyd1oUnFxqPnACGdfTaDbVlxVs90hIa8efBbhAm9OM/b/vM+Qh9pm9TBXbzO3BM7xAeH95rJSUM2wfpmzs1KV7al2Jsdb6lemNEpNtCrzXepWmdbwtHMXrkauBGFvG81WGOBwGS1PG7aHhO92StKQ3CqX3PkLU/C/cXfOCKlczVkY1WFeuTD9+H4x5+XYC9t2eBK04cBkHm0cPCxtEWuPRPeqU8n4EDfAnZXwNqg3kfdutdRmj7/5DYHTWnbfsZjsiodJvhVc1EGMEai6vys6rw/gBp+5F4A/po5cW9+nLkkh/7Rpu6fvz7r1oORxrgZfIYAQpK3TT4dMqCeVwqFZSQxrHrIpYyw47IYBd3ERhF5PyZPvg+QHGHIFF4idLODryMN2
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(56012099006)(261009223027099003)(38070700021)(921020)(22082099003)(18002099003)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261022075727099003)(261022115727099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NE1EMmpwRnpIRnhVYXNwQ0Y5aDJlM3lEeHd2V3BKeVhzcmNNdmw4TE5GWXVJ?=
 =?utf-8?B?VEJ2c3FxYVdVb0laTzhSa1JnMkU2SEdlMTQ1SGlIS2ZZa2xYelZSSlZKVGRm?=
 =?utf-8?B?VDFGblAvYVJHUDRLRjl2S05JNW5DZlBpK0xQWGppZEh2OGxadlRoc3dzNi9Z?=
 =?utf-8?B?RlRKYTZqL1FFUklSazBiakNEUlBMTk9BZjlNay9HbmErcGxEOEJrZGw4TGdG?=
 =?utf-8?B?VklmZ3p4Z1F1Z3E5RVRGYXZoc21zaGxqVGU1dEpJeVI3WHlUa2lRc0ZtWmEz?=
 =?utf-8?B?bXJzaU94NTFCUmV2TDExMkJWbUdFRGc5YnlBN1F3Um5ManpzOEEzVzdDYkdK?=
 =?utf-8?B?VmNpQkhYeGM4TDA0V0l4R2JiVWY4azdiU2RKTkp6MUFYZ2lyaEp5Z0NWek15?=
 =?utf-8?B?eXM0c0k4UmI0M2JEem1tMk9jc3ozTTUrbll2YmN1QWtFbU5wU01PdnpHa1k0?=
 =?utf-8?B?L1U2ZGozRXhBQzlnWUVodGdxUEpaMGNUUkxrcXUrdVlDMWpXNC9OM1N3RHhw?=
 =?utf-8?B?cHA0ZVZ5TXQ5bXFiTkJMTHVrRFhNV1RqL2NKenVJU09ibWxheTBiVjdhVHZN?=
 =?utf-8?B?aXoxS082Yko0YzQ0V29WQ1FleEUwVWpuNmlZWm1UdFc4TWJ6aXB4N2QxYVlH?=
 =?utf-8?B?RFpPNVN2Z1JobmhWcjRXUTZKek5HbG5uWTNIOC9jYzdpQ1c1YURVVnI3Ymkr?=
 =?utf-8?B?QWsrOEJpQy9MNHRGdTBrQUgxUmlxYzkwUnRjZDR5c0cvWVlwY0c2NGNMUHVK?=
 =?utf-8?B?dFRjeUppQzJoTmtHdUlZUUpwNFd1ZzliSC9rbkR3NkxuSld3ZWFodFMreDNj?=
 =?utf-8?B?MUs5aHRGRHJoOVF4aVIreHh3aUpZT251K3FxeC9BMGQvc2UwYUZMYXlyQ0Vu?=
 =?utf-8?B?dUd5QXY1a3RiSG9KaFkrZUcyZ0RYWUJ4OTM4MnpYck1vamZuM1NuRk1HYTRM?=
 =?utf-8?B?L2hGdU5kcDNsY2hKUFBlTlJ3NVNnOU1XOXVWdG9IRlF5SldHT3AzWElweW94?=
 =?utf-8?B?QVRCTGxQc1FIUWJNNHpvdkIvK25TbC8vcUtLbDNDNU44MHc2aWFnRXZnanBL?=
 =?utf-8?B?YWJ0YVVZRzVXNWMvTTdGeFJ4WGppcDhsTkhLa2M1eDd3QmNKYzlybHNCVGN6?=
 =?utf-8?B?cUlJcXpWeVNvT3Q5R08yQlVzeUdqZ0ViZmF4anp3T295TVNoU2h6MXl4VnRE?=
 =?utf-8?B?OElYM2NaQTB0Ky8vRldjSHNDbkFoYmFSZy9rdVN1eTNVVUE5QkN4TUR4QUN3?=
 =?utf-8?B?YWpKOTB4VnN3T0Z3M1dXVW9QbVdPbDY2c2l3ZjN1SEpuKytzS2RUTUZRdkgy?=
 =?utf-8?B?WTRXZmRXLzF5aENlbTdUOGxWZzZGbmRXblhxWFlpT1A4VVRycURVWUxKWW9Y?=
 =?utf-8?B?dXEyeVRpTTUxNVk2L3l0QnkybnpNbHRSNzVVeU5Bc210UW9kbi9Pc1MwcXpR?=
 =?utf-8?B?Z0pHM29MU0tieEhhb3FmQTFFK1p5ZW9UWk9JMXM0V1RVaXBrR1g0MWVHYTFi?=
 =?utf-8?B?UUhJbnArSlZhckk4NGJPeGN1K0s2bnVqaGJoM3dGRGVFbnlrNmtEQk1oM2Jr?=
 =?utf-8?B?cU9kc1RxeHlhYSs2WkpUSVJEeHdVL05oNWUyN1pNUHN1bG9LOUxOa2h3YW90?=
 =?utf-8?B?MG1jOTNnTlhmTmoyRHc0UU11RzFPbTc4WkxmSTNzeTA3cGFDMWU3R0ZDMWdm?=
 =?utf-8?B?SE9yd0JDSW9JZTFRK2dtNmIwdG0wVENPN21ONGpBMm02WVk0SmFJK0tLbmx5?=
 =?utf-8?B?dmZRdUR3OW54UU1UVzJZYklDSHFQRmc1NmdFa2pSdS83aTRTdCtaMWc1d25p?=
 =?utf-8?B?ako3aG1PK2NZRmdCb2VWMnB4bVpkb3F1TlBIQ28rcDh1cU15d1l3bUtERWp2?=
 =?utf-8?B?WGdVU2dHZUFxNk5sSGxYUUdBbHhnMFlhSE9yMWljakpqVTRXNHBqYm1UblNm?=
 =?utf-8?B?eGFTUnVmR1BwTlkvUVhhNXoyeUV3YU5UY25vRkMyTmE1RlZ0OFpQQ0xiekNG?=
 =?utf-8?B?b3lFMU04ekZLV3ZDWm9uRkxlYlVJbXlPTDdSeVRaclhRem5kdnVIK1dEWmE1?=
 =?utf-8?B?dnFlL3hXd1lmbG1nejRXSVBJVEoyUHViSjd2UUhwcDd5OEcvYUZHRGpUQzJi?=
 =?utf-8?B?N250VEw1TnBwQWp0cEF5YjRhcHlycXkzbTBRcFFQek9PWmFpWWN0MzFuNXR2?=
 =?utf-8?B?aHFIcWlGblV5SUp4TEpDZXN5NStqWXd1TEl1enIxcWZoSWE2UDV0NkZBQnFJ?=
 =?utf-8?B?aDJlMHNCcE10NERMRVFZTnZCN0owNHNGSHlVWFdqNFZRcWdzb0xTZWhyQUJH?=
 =?utf-8?B?OHJhNFhUWlBsaHpMRWhNbVRxclFuN3NiUFBKZ3dhVEpjSjY4K3BCdGJPS3R1?=
 =?utf-8?Q?rWAo54yZV0wgFJj8=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <DFB52E00B8E1C940856628A9A247411A@GBRP265.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: hA5JcxhZLYvIGqeu/YjO1a8chqqF7KFqUyMKLmev0rGJftPCIsD6zTuARJ3hiJ+NRQaNUXOQNWbK4kIfFGEazoAzNCgmSJKpx1LMEPTpldfYuq3hwtxr5PXdQ+MYWqDu9qM0asNTSFJQnAcsbI9adsf0q65ghbfYKalX6fjY3CxY0EdawCHX6nD7DiG/lbYWkBPa/QiQudMDg7r/u33RR8ny8cd4aeW+szpdpS2/ViNbLGgzV6eVjprCviXNlLFkRQwBghfsssqjcq/ME8bNNvNkmFUPM0nJtIBpCQDSsKkcXkxaI8ou5shCqEY47OIHsf53GShNQMnPKyPvkqlnCA==
X-OriginatorOrg: imgtec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 7bdcd4b1-9daf-4a01-23cf-08df5ff0b76a
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 05:59:18.3256 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0d5fd8bb-e8c2-4e0a-8dd5-2c264f7140fe
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: krAtwlkiirXcaNoFc/4AAkfGs/i2Kngn2Bt+VH0If2MBODDaQ4RcJ5r3OqQ4P1TBR61z8PfyLdKs+nz80Fx1JQccqsLKeDQQiX6bAZPi7Dc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO9P265MB7525
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNiBTYWx0ZWRfX+cykgqVbPh06
 CHlyfN2jPjcpfQcbcY06ma0C+VtvnXa+dH3YcycGo/xz4Aw0Umc8igerrxPaWaz5NZ+esFfnYD0
 QBV+sKNvcuqGen44E57glYiX9vl0ruwcHWjMnx86y6jHPg0hmazR4o88cWf7V5xb4FzEkDeT2Zr
 ZwoUYl9QcpYEEgrQW732CdVcl5+k7db0OkRiLp3XScsLDlJqDLt+WHbKzUa5NfIhqZr9wB7hZKT
 9C78ekbPRbbSqjpd2pS9SsH8CG5kcl1LlWgYYujIpalSrJoMZdhFCU3o9IYruHOBskMbBQNBuH2
 5/KUN7T6lUgN+7DGfENQp9ADfwwnBScRxeLkA+OgOPBAssSvcSRC1//ENmFmaxII0Nj+NIeyvNH
 w7/EuF7kF7JFqvy6ha0JP+XQhgl+yvziQ2v/g4m+Sn+ZwdSBaE+XTH9lBrX6MBBknwn6VTviZ1k
 PuCz9K6oPUamlfhgOtw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNiBTYWx0ZWRfX4tqLxqrLBDcd
 Pt2cbgtfcZbIqqT+76qdfHqOmM5MhevDegF1p4cTnoeF2E5w1ZRlcgUx6YF51f8k2gYRGD8XL8C
 8fnK9ivSRy5z1cdiz1gL+zBF9lLUYuk=
X-Proofpoint-GUID: neimcWYFR0FDCU1WXsKVQevnNPVg9nuY
X-Authority-Analysis: v=2.4 cv=Uuv2pOwB c=1 sm=1 tr=0 ts=6b2a11b9 cx=c_pps
 a=huDpiCfIbSrux5goTpZe+A==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=NgoYpvdbvlAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22 a=bC-a23v3AAAA:8
 a=r_1tXGB3AAAA:8 a=QyXUC8HyAAAA:8 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=_O3DOGVWAAAA:8 a=e5mUnYsNAAAA:8 a=Q73iy-BNswHG_qHRD-wA:9 a=QEXdDO2ut3YA:10
 a=FO4_E8m0qiDe52t0p3_H:22 a=t8nPyN_e6usw4ciXM-Pk:22 a=2TKV-7w1aU1AVAwN0oqT:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: neimcWYFR0FDCU1WXsKVQevnNPVg9nuY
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

T24gTW9uLCAyMDI2LTEyLTIxIGF0IDE2OjIzICswMjAwLCBBbGV4YW5kcnUgRGFkdSB3cm90ZToN
CkhpIEFsZXhhbmRydSwNCg0KRm9yIHRoZSBzZXJpZXMsDQoNClJldmlld2VkLWJ5OiBCcmFqZXNo
IEd1cHRhIDxicmFqZXNoLmd1cHRhQGltZ3RlYy5jb20+DQoNClRoYW5rcywNCkJyYWplc2gNCj4g
MS4gTGltaXRzIGFjY2VzcyB0byB0aGUgTUlQUyBmaXJtd2FyZSBpbnRlcmZhY2UsIGtlZXBpbmcg
aXRzIHN0YXRlDQo+ICAgIHdpdGhpbiB0aGUgcmVsZXZhbnQgaW1wbGVtZW50YXRpb24uDQo+IDIu
IEFsaWduIE1JUFMgZmlybXdhcmUgaGVhZGVycyB3aXRoIHRoZSBvdGhlciBwcm9jZXNzb3IgaGVh
ZGVycyBhbmQgYWRkDQo+ICAgICJfZndfIiBjb21wb25lbnQgdG8gdGhlIGhlYWRlcnMgZmlsZW5h
bWUuDQo+IDMuIEltcHJvdmVkIGxvZ2dpbmcgaW4gZXJyb3IgcGF0aHMuDQo+IDQuIFNpbXBsaWZ5
IE1JUFMgUFRFIGRlZmluaXRpb25zLg0KPiANCj4gU2lnbmVkLW9mZi1ieTogQWxleGFuZHJ1IERh
ZHUgPGFsZXhhbmRydS5kYWR1QGltZ3RlYy5jb20+DQo+IC0tLQ0KPiBDaGFuZ2VzIGluIHYxMToN
Cj4gLSBJbnRlbnRpb25hbGx5IHJlbW92ZSAjaW5jbHVkZSA8bGludXgvYml0ZmllbGQuaD4gZnJv
bSBmcm9tIHB2cl9md19taXBzLmMNCj4gLSBMaW5rIHRvIHYxMDogaHR0cHM6Ly9wYXRjaC5tc2dp
ZC5saW5rLzIwMjYxMjIxLWI0LXNpbXBsaWZ5LW1pcHMtcHRlLWRlZnMtdjEwLTAtN2ZkMTUxMjc2
NDFjQGltZ3RlYy5jb20NCj4gDQo+IENoYW5nZXMgaW4gdjEwOg0KPiAtIEFkZCAjaW5jbHVkZSA8
bGludXgvYml0ZmllbGQuaD4gdG8gcHZyX3ZtX21pcHMuYw0KPiAtIEZpeCB0aGUgcmVtb3ZhbCBv
ZiAjaW5jbHVkZSA8bGludXgvYml0ZmllbGQuaD4gZnJvbSBmcm9tIHB2cl9md19taXBzLmMNCj4g
LSBMaW5rIHRvIHY5OiBodHRwczovL3BhdGNoLm1zZ2lkLmxpbmsvMjAyNjEyMjEtYjQtc2ltcGxp
ZnktbWlwcy1wdGUtZGVmcy12OS0wLTE1NDVlOTRkMDc3YUBpbWd0ZWMuY29tDQo+IA0KPiBDaGFu
Z2VzIGluIHY5Og0KPiAtIFJlbW92ZSAjaW5jbHVkZSA8bGludXgvYml0ZmllbGQuaD4gZnJvbSBw
dnJfZndfbWlwcy5jIChieSBtaXN0YWtlLCB3aWxsIGJlIGZpeGVkIGluIHYxMCkNCj4gLSBMaW5r
IHRvIHY4OiBodHRwczovL3BhdGNoLm1zZ2lkLmxpbmsvMjAyNjEyMTgtYjQtc2ltcGxpZnktbWlw
cy1wdGUtZGVmcy12OC0wLWJkNWExODYwYTVmMUBpbWd0ZWMuY29tDQo+IA0KPiBDaGFuZ2VzIGlu
IHY4Og0KPiAtIFVwZGF0ZSB3aXRoIGZpeGVzIHJlcG9ydGVkIGJ5IFNhc2hpa28uDQo+IC0gTGlu
ayB0byB2NzogaHR0cHM6Ly9wYXRjaC5tc2dpZC5saW5rLzIwMjYxMjE2LWI0LXNpbXBsaWZ5LW1p
cHMtcHRlLWRlZnMtdjctMC1iNjA5YzQ2MmVkODRAaW1ndGVjLmNvbQ0KPiANCj4gQ2hhbmdlcyBp
biB2NzoNCj4gLSBVcGRhdGUgdGhlIHB2cl92bV9nZXRfcHRfcGh5c19hZGRycygpIHRvIHVzZSBQ
VlJfTUlQU0ZXX01BWF9OVU1fUEFHRVRBQkxFX1BBR0VTLg0KPiAtIFJlbW92ZSBpbmNsdWRlIGd1
YXJkcyBhcm91bmQgdGhlIGluY2x1ZGUgb2YgcHZyX3JvZ3VlX21pcHNfaW50ZXJuYWwuaC4NCj4g
LSBBZGRlZCAiUmV2aWV3ZWQtYnkiIHRhZy4NCj4gLSBMaW5rIHRvIHY2OiBodHRwczovL3BhdGNo
Lm1zZ2lkLmxpbmsvMjAyNjExMDktYjQtc2ltcGxpZnktbWlwcy1wdGUtZGVmcy12Ni0wLTY1MTUz
YmM5YTcxY0BpbWd0ZWMuY29tDQo+IA0KPiBDaGFuZ2VzIGluIHY2Og0KPiAtIEluY2x1ZGVkIGxp
bnV4L3R5cGVzLmggaW4gcHZyX3ZtX21pcHMuaCAoaXNzdWUgcmVwb3J0ZWQgYnkgU2FzaGlrbyku
IA0KPiAtIExpbmsgdG8gdjU6IGh0dHBzOi8vcGF0Y2gubXNnaWQubGluay8yMDI2MTEwMi1iNC1z
aW1wbGlmeS1taXBzLXB0ZS1kZWZzLXY1LTAtZDViY2Y3ZDk1YTFhQGltZ3RlYy5jb20NCj4gDQo+
IENoYW5nZXMgaW4gdjU6DQo+IC0gVXBkYXRlIGRvY3VtZW50YXRpb24gZm9yIHB2cl9md19kZXZp
Y2Ugc3RydWN0IChwb2ludGVkIG91dCBieSBTYXNoaWtvKS4NCj4gLSBMaW5rIHRvIHY0OiBodHRw
czovL3BhdGNoLm1zZ2lkLmxpbmsvMjAyNjEwMjktYjQtc2ltcGxpZnktbWlwcy1wdGUtZGVmcy12
NC0wLTk2NTYwNDFlMDQwYkBpbWd0ZWMuY29tDQo+IA0KPiBDaGFuZ2VzIGluIHY0Og0KPiAtIFVw
ZGF0ZSB0aGUgY29tbWl0IG1lc3NhZ2VzIHRvIGJldHRlciBkZXNjcmliZSB0aGUgY2hhbmdlcy4N
Cj4gLSBMaW5rIHRvIHYzOiBodHRwczovL3BhdGNoLm1zZ2lkLmxpbmsvMjAyNjEwMjYtYjQtc2lt
cGxpZnktbWlwcy1wdGUtZGVmcy12My0wLTU4NzA4N2Q4YTI4NEBpbWd0ZWMuY29tDQo+IA0KPiBD
aGFuZ2VzIGluIHYzOg0KPiAtIFNxdWFzaCBhIGNvbW1pdCB0aGF0IGFkcyAiX2Z3XyIgY29tcG9u
ZW50IHRvIHRoZSBNSVBTIGZpcm13YXJlIGhlYWRlcnMgZmlsZW5hbWUuIA0KPiAtIExpbmsgdG8g
djI6IGh0dHBzOi8vcGF0Y2gubXNnaWQubGluay8yMDI2MTAyMi1iNC1zaW1wbGlmeS1taXBzLXB0
ZS1kZWZzLXYyLTAtZWUyNDAyYzAzYTRiQGltZ3RlYy5jb20NCj4gDQo+IENoYW5nZXMgaW4gdjI6
DQo+IC0gcHJvcGFnYXRlIHRoZSBjb21taXQgdXBkYXRlIHRvIFBWUl9NSVBTRldfVExCX0dFVF9Q
QSgpLg0KPiAtIHJlbW92ZWQgdGhlIFJJU0MtViBncm91cCBmcm9tIHRoZSB0YXJnZXQgZ3JvdXAg
b2YgdGhpcyB1cGRhdGUuDQo+IC0gTGluayB0byB2MTogaHR0cHM6Ly9wYXRjaC5tc2dpZC5saW5r
LzIwMjYxMDE0LWI0LXNpbXBsaWZ5LW1pcHMtcHRlLWRlZnMtdjEtMC1iNGFkN2JiNjhlMjJAaW1n
dGVjLmNvbQ0KPiANCj4gVG86IEFsZXNzaW8gQmVsbGUgPGFsZXNzaW8uYmVsbGVAaW1ndGVjLmNv
bT4NCj4gVG86IEx1aWdpIFNhbnRpdmV0dGkgPGx1aWdpLnNhbnRpdmV0dGlAaW1ndGVjLmNvbT4N
Cj4gVG86IE1hYXJ0ZW4gTGFua2hvcnN0IDxtYWFydGVuLmxhbmtob3JzdEBsaW51eC5pbnRlbC5j
b20+DQo+IFRvOiBNYXhpbWUgUmlwYXJkIDxtcmlwYXJkQGtlcm5lbC5vcmc+DQo+IFRvOiBUaG9t
YXMgWmltbWVybWFubiA8dHppbW1lcm1hbm5Ac3VzZS5kZT4NCj4gVG86IERhdmlkIEFpcmxpZSA8
YWlybGllZEBnbWFpbC5jb20+DQo+IFRvOiBTaW1vbmEgVmV0dGVyIDxzaW1vbmFAZmZ3bGwuY2g+
DQo+IFRvOiBQYXVsIFdhbG1zbGV5IDxwandAa2VybmVsLm9yZz4NCj4gVG86IFBhbG1lciBEYWJi
ZWx0IDxwYWxtZXJAZGFiYmVsdC5jb20+DQo+IFRvOiBBbGJlcnQgT3UgPGFvdUBlZWNzLmJlcmtl
bGV5LmVkdT4NCj4gVG86IEFsZXhhbmRyZSBHaGl0aSA8YWxleEBnaGl0aS5mcj4NCj4gQ2M6IGxp
bnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmcNCj4gQ2M6IGltYWdpbmF0aW9uQGxpc3RzLmZyZWVk
ZXNrdG9wLm9yZw0KPiBDYzogZHJpLWRldmVsQGxpc3RzLmZyZWVkZXNrdG9wLm9yZw0KPiANCj4g
LS0tDQo+IEFsZXNzaW8gQmVsbGUgKDIpOg0KPiAgICAgICBkcm0vaW1hZ2luYXRpb246IExpbWl0
IGFjY2VzcyB0byB0aGUgTUlQUyBmaXJtd2FyZSBpbnRlcmZhY2UNCj4gICAgICAgZHJtL2ltYWdp
bmF0aW9uOiBNYWtlIHRoZSBNSVBTIGZpcm13YXJlIGhlYWRlcnMgYXJjaC1pbmRlcGVuZGVudA0K
PiANCj4gTWF0dCBDb3N0ZXIgKDIpOg0KPiAgICAgICBkcm0vaW1hZ2luYXRpb246IEltcHJvdmUg
c29tZSBsb2dnaW5nIGluIGVycm9yIHBhdGhzDQo+ICAgICAgIGRybS9pbWFnaW5hdGlvbjogU2lt
cGxpZnkgTUlQUyBQVEUgZGVmaW5pdGlvbnMNCj4gDQo+ICBkcml2ZXJzL2dwdS9kcm0vaW1hZ2lu
YXRpb24vcHZyX2Z3LmMgICAgICAgICAgICAgICB8ICAgNiArLQ0KPiAgZHJpdmVycy9ncHUvZHJt
L2ltYWdpbmF0aW9uL3B2cl9mdy5oICAgICAgICAgICAgICAgfCAgMTEgKy0NCj4gIGRyaXZlcnMv
Z3B1L2RybS9pbWFnaW5hdGlvbi9wdnJfZndfbWlwcy5jICAgICAgICAgIHwgIDc5ICsrKy0tDQo+
ICBkcml2ZXJzL2dwdS9kcm0vaW1hZ2luYXRpb24vcHZyX2Z3X21pcHMuaCAgICAgICAgICB8ICA0
OSAtLS0NCj4gIGRyaXZlcnMvZ3B1L2RybS9pbWFnaW5hdGlvbi9wdnJfZndfbWlwc19pbnRlcm5h
bC5oIHwgMzA1ICsrKysrKysrKysrKysrKysrKysNCj4gIC4uLi9kcm0vaW1hZ2luYXRpb24vcHZy
X2Z3X21pcHNfaW50ZXJuYWxfY2hlY2suaCAgIHwgIDM1ICsrKw0KPiAgZHJpdmVycy9ncHUvZHJt
L2ltYWdpbmF0aW9uL3B2cl9md19yaXNjdi5jICAgICAgICAgfCAgIDEgLQ0KPiAgZHJpdmVycy9n
cHUvZHJtL2ltYWdpbmF0aW9uL3B2cl9yb2d1ZV9taXBzLmggICAgICAgfCAzMzUgLS0tLS0tLS0t
LS0tLS0tLS0tLS0tDQo+ICBkcml2ZXJzL2dwdS9kcm0vaW1hZ2luYXRpb24vcHZyX3JvZ3VlX21p
cHNfY2hlY2suaCB8ICAzNSAtLS0NCj4gIGRyaXZlcnMvZ3B1L2RybS9pbWFnaW5hdGlvbi9wdnJf
dm1fbWlwcy5jICAgICAgICAgIHwgMTY0ICsrKysrKystLS0NCj4gIGRyaXZlcnMvZ3B1L2RybS9p
bWFnaW5hdGlvbi9wdnJfdm1fbWlwcy5oICAgICAgICAgIHwgICA0ICsNCj4gIDExIGZpbGVzIGNo
YW5nZWQsIDUxOSBpbnNlcnRpb25zKCspLCA1MDUgZGVsZXRpb25zKC0pDQo+IC0tLQ0KPiBiYXNl
LWNvbW1pdDogOTI3MjJjNDQ3MGJhMzQwN2FjZWFjYmU3ZWYxYTQ4OWFlNzI0NzdkNw0KPiBjaGFu
Z2UtaWQ6IDIwMjYxMDE0LWI0LXNpbXBsaWZ5LW1pcHMtcHRlLWRlZnMtZTJiZTFmNjEzZDE0DQo+
IA0KPiBCZXN0IHJlZ2FyZHMsDQo+IC0tICANCj4gQWxleGFuZHJ1IERhZHUgPGFsZXhhbmRydS5k
YWR1QGltZ3RlYy5jb20+DQo+IA0KDQo=
