Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E20606A32E
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 05:16:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=UskR5RyR;
	dkim=pass (1024-bit key, unprotected) header.d=IMGTecCRM.onmicrosoft.com header.i=@IMGTecCRM.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-IMGTecCRM-onmicrosoft-com header.b=B2gcvPJo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 97DD310E6CC;
	Tue, 15 Dec 2026 05:16:00 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C41AE10E6CC;
 Tue, 15 Dec 2026 05:15:48 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BF5CU3E4048457; Tue, 15 Dec 2026 05:15:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 dk201812; bh=U+ifHRAqlfd3Z/LwJPnVu4cd6u3WxBmuZqRkSs552FE=; b=Usk
 R5RyRh0lQP/egkFydOMgOQylt4ewuaNMV8V38qkFo43bZN7FC2AfEAA7DXipyAZD
 aSoI/hBwpXGcV2ILrUcCO2JHRV1YTOZa6/zvq0h+spxaKmi6ctnayRYDkc+B2Ozn
 RNACTgSuCv+6rkber07Ta7L5qkvZHSSKuQjjlgZDMaYiu1ZQCKAQRTp7NrESRW0F
 NsYMgfUqhHlQyiImRIkRn3zMSUT6feHcHoCbfxDSX6Uy2w+414zRWSRAhk+WBGKk
 TXjp9mdRn1GUCOiSQT6Gf0BFA4212vGfq0Zm+rEgh15j1P+u6UiMdOXed5KJbpCW
 /JBAX63tURQV28XQt2w==
Received: from lo3p265cu004.outbound.protection.outlook.com
 (mail-uksouthazon11020135.outbound.protection.outlook.com [52.101.196.135])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jgwdwj42q-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT
 key_exchange=secp256r1); Tue, 15 Dec 2026 05:15:33 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GEyRNq8bd8DVKCnRATRBoZk2NuPFVE212937Uv+RTaoFw9gsVtkoffyJdLvjFyu5ONc6gDHu8/mZW9P+vxfsDIEIHuC+ZwBQZYqhJHS9UIxVIfd/KxJFyy9NnBuh8tw7DtmBtXwh9prkXHf2F9Z/aZVsFf/3CvXy2exanCT3fLEaDiAM9C7Xa4zfnBQKZBIaxdITk+H6i9CJxtrR++i5IaeCUk3KAmYrWjHyypzvtbPyulIcc3YSZ9wSxD/5z/t3cQOBazr1G/1lErNp2V3ywNiLiACBPG/GieSlnCLGy0WgXiMFUgJ6BlNjZfoqAsCxwUdTiZG6UUIU+WKLCMGcvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U+ifHRAqlfd3Z/LwJPnVu4cd6u3WxBmuZqRkSs552FE=;
 b=jxhQT/+9MvuZuSBa7aclA7fuYZM2uvOw3B0q/JsFonfFDH9JdFWNyH2l3K+IB1TUsuQpEOL3DnMlNlxxfBO+VcxQZjfAnfyLDtmr7L47wLNYYaEt/sDJ06DFn7DG8r/yDtfZ0RLuX69F5UQlj76XUL7nCRiQXwkBR1rN1lSx59apcW4sgqKectMLWUtvUWTIElBN4IzKrcOatclB/yJ/R/tC7xqgwcCA5JOhj4MIkilvUdVwnZlQo9JvpG4tiXKh+Q2tMLnC2Xr9ksnMzuQN47Vei0j+MDEGkKsb4COwdTgPsseiI6kpR9O7F4934pJryvVUs/+WBqGsNvzcl0BkYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=imgtec.com; dmarc=pass action=none header.from=imgtec.com;
 dkim=pass header.d=imgtec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=IMGTecCRM.onmicrosoft.com; s=selector2-IMGTecCRM-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=U+ifHRAqlfd3Z/LwJPnVu4cd6u3WxBmuZqRkSs552FE=;
 b=B2gcvPJotfU3XxmTSTJsq2lWjDbWGJy2Ifts3yu1m0V5er7JmaVEhtWCW27y14HGOh0n3m20u2FS7uK2L0V4MJMWLCHial/Tla4zvzhyhn/VJDatzhk5AyIX9+vavwTqRiEIB49lsjpGURClTLwCwl6BLInNwfdXW9R8m/yJfN8=
Received: from LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:4b5::14)
 by LODP265MB392269.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:4f4::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Tue, 15 Dec
 2026 05:15:30 +0000
Received: from LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM
 ([fe80::6b99:94f7:a14f:a722]) by LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM
 ([fe80::6b99:94f7:a14f:a722%4]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 05:15:30 +0000
From: Brajesh Gupta <Brajesh.Gupta@imgtec.com>
To: Luigi Santivetti <Luigi.Santivetti@imgtec.com>, "opensource@mtcoster.net"
 <opensource@mtcoster.net>, "tzimmermann@suse.de" <tzimmermann@suse.de>,
 "simona@ffwll.ch" <simona@ffwll.ch>,
 "airlied@gmail.com" <airlied@gmail.com>,
 Frank Binns <Frank.Binns@imgtec.com>, Alessio Belle
 <Alessio.Belle@imgtec.com>, "maarten.lankhorst@linux.intel.com"
 <maarten.lankhorst@linux.intel.com>, "mripard@kernel.org"
 <mripard@kernel.org>
CC: "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>,
 "imagination@lists.freedesktop.org" <imagination@lists.freedesktop.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3 0/2] drm/imagination: Zero padding field check for GPU
 info in dev_query IOCTL
Thread-Topic: [PATCH v3 0/2] drm/imagination: Zero padding field check for GPU
 info in dev_query IOCTL
Thread-Index: AQHdhuYd5wlMH0GW1EyBqk0f11/L/LddmMwA
Date: Tue, 15 Dec 2026 05:15:30 +0000
Message-ID: <a2f9ad51ab3fb9f8829cd72ba549b690d30dc281.camel@imgtec.com>
References: <20261208-dev_query_ioctl_fix-v3-0-faf5c5fa4cde@imgtec.com>
In-Reply-To: <20261208-dev_query_ioctl_fix-v3-0-faf5c5fa4cde@imgtec.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=imgtec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LOCP265MB8661:EE_|LODP265MB392269:EE_
x-ms-office365-filtering-correlation-id: bb93ff07-cf97-46cd-29e9-08df5a6a7004
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|7416014|376014|56012099006|261009223027099003|3023799007|38070700021|18002099003|22082099003|261022115727099003|261022105027099003|261102123227099003|261028144727099003|261021121427099003|261021123027099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info: IuP1K5MlkisqB2jlWGm4qhtxIn/bNypAGFLR+mXvI4leeNBNBvNT8snrA+3K4XFgiT2eQOnxEJquwBesaN7IFOdrYtRYCkh8zZkuhWgpZwBB3kBwm0ew6riJlaZifAep7GKNO8VswxTSCJjdKFFxoY7UmQpgnsAbq+BDUCQ7pgsWDwYtHM/MpZgJogDpktF4ytar7iYuUVZaJd8gSOkwR2qWh8Kw1FOLA5kziOTfv7e5t0GUSitC3J8303RWK1AV37OYYcyjKTR8qQNdQrqcFv2EbzewFmtr6u31+PDbS6IzgwBhZITGGzjDmubV6Qizb5VRvsgF/JI8pcLDnOf5bejcDphhWIdJceA8Lx64W7NFl5UWBNBHbyCngPgCOAKPVAT/mfXihxP8T/uzC2apkhxLSeM+EvEshBrpxqHzTvyOwx12DUy1V6jXydAaDGID0qetPjizMVhGni+xDpgJ0plGlL1kE432zo96mBZFXQWwmpAXtT1T006BJWfyjJ7GgjwvzmSAsACsbDA60AB+Uo1zo+E0LWKjppVr/6POCjlewYCmnVRMTu4JQLSqyrlpBUSlv5REdWCGbhv5ZvjoqkukZvYCWQiORxHwqJR24MxPAg+QHPp71BYdKWOfE6gtxQCjYAT0hupCbcXg6twuf2y6Lh605qAf4ign2EfGU/o=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(56012099006)(261009223027099003)(3023799007)(38070700021)(18002099003)(22082099003)(261022115727099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?V3pjc2g2cURrZWNYVzVrdEhIYW1lZzE4UmxwbGVoTWZVQldGSXVCTVBrM1No?=
 =?utf-8?B?cmlkbjNVTm9GQWZ4dUhjaTVDN3k4VStmRStkN1pkNWwxWEFPeitGVFdkU2ta?=
 =?utf-8?B?c1JsdXlFeW9TWjdjdXRIcUV4TEViNnRnc0JMOWlPSHFzVWVyRnczbE5obHMv?=
 =?utf-8?B?bVh1dUc3VGNjb2VLcmhsYlB0VFk4S2ltUzZYNFcrMGp4c0NXSzVzTHEwa21k?=
 =?utf-8?B?UzA1TW9jdGFTbjVhTXZpOEgzd1U3SnJUZGF2TkRQK0NLNTE5ZnlWVE9ab2Zh?=
 =?utf-8?B?MzZqYTh1Tk5aNUl5MXlUSkI0NDAvS1hmc3FwV0JFM1lhYXErWWRQbWM0L0tw?=
 =?utf-8?B?aXE3L3VzOGNzeWc2S0lYKzBSeHBOOXkvYzJmZVgwZWRNeHFKSEhPdHAwdGlW?=
 =?utf-8?B?amhsUVo2MGpWeGtKaGdIY0hweDhvMU82eE1RNERJS3VpK01Nd25xZWc0UHZz?=
 =?utf-8?B?TkFoUWQrR0RoZnh5UXNGSlczN3lvVGpydkM1TlpVMzB2bU1TR3ZCOWsxOVhU?=
 =?utf-8?B?Y2cyNzY5Qm44VnJKMnoyQTRlek8rcjMxYVRSSzdvbFZudXZYR1ZtcW1SVFMr?=
 =?utf-8?B?b1ZiL244SFpYZFpYa2JXT01WOWlIN0dNMm5zcEJhbXRvcEhFcEJhS05BRTJI?=
 =?utf-8?B?Q2NyK3J2MGc3SWNnSzJnM1JLOHBoV2duWkJmNXRMdDVDYTNXNzdSejBmMzJH?=
 =?utf-8?B?aUorOUFYc2JDcU5aWmpjWDdGMklkMjNhaFF1RkphdkFBVG1HN3hLYnQ4YnU4?=
 =?utf-8?B?MWVLNEw4TklNOVZCaUxqclMwc3JjdWNMTWg5ZXZvenJlbjE5SVEranJwRVp6?=
 =?utf-8?B?V1krRGpDVFZObW5za21oZE1KQVNZWXU1Mi9wc3c3bktvNXdJdnI0bVg2dGVz?=
 =?utf-8?B?VmNQcGpiRDBjZXhqWjRpRjljY2t3eVFUeHdFbk5tYWJMTWQyYUhDNXNWQmhx?=
 =?utf-8?B?QzBNOXo1SUR5VE1OMFZ6enU2T3gwNHd0bHVCZTlGSEc5Vmh5RnZWZEpQRUNX?=
 =?utf-8?B?YVJ6ZGlJQ0YvOUlJTXJ2elZXQjI2UHIwdmxPNEppSDR6YndRY2NRVHh3cFU3?=
 =?utf-8?B?Ujd5YXphbXE2bk1uZjNYT2loZGtQN0VUTXhLTUtETFNQV29yYkdETnl2bGcw?=
 =?utf-8?B?TnNsY3p3TGNQREhuMDlMWmIxRHFFdFo4Z3Z5U0dPd3RvN2picnVEWEtROHIx?=
 =?utf-8?B?OWZTbzJ6YU1zQlRUS3dCd1lPZzhaODVybTcwbVJTSEVZVE0yNGFMUFNlaG5W?=
 =?utf-8?B?Q2dLRTVDSGJ2UTlxbEhXdi91SmIwaHJHY3JpZWl4REJpOHNSSHJVNkxWd0Vj?=
 =?utf-8?B?V1NGNCtWUU1XZ3c2UGdHbS9qNzN4bFlxYjNZWU1oait1WGxCbU96T3NpMnlK?=
 =?utf-8?B?NFZKU2lBK0F3T3JvdHJGWUl4YjhEOTgrbitUM2xHVi8rMWVha0NqaTByRFZq?=
 =?utf-8?B?b1RDOU8vOVpDVy9qSCtSQUJoOGxOTEZRTlFmdFJ1OVY1SzdNV243QnFxNk5o?=
 =?utf-8?B?MEhoNmVidEUrMEg0WnlqWGNpZ2dCQ2d3VGFBRVBVcGIreVNEWEhNeFNpWjMz?=
 =?utf-8?B?VGtjbVdlRFU1TTBRUEs4Qm12bWVNamFaeDNxLy9kNUJYMjRKVDEydzlkTkdx?=
 =?utf-8?B?WmJyckNTcVptTGVYUWtDQVhCMDc1YVMzMzhsc2xBQTc1RGVmWEVkeldqaXgv?=
 =?utf-8?B?bW05RlJVYVVxQTNjS2VSSDAvKzNjWHMzVFRIRzJsSHR3SHNMSTJuVU85RjNN?=
 =?utf-8?B?MmtKcXBscTh3UzN6RGduT21xNUxoUnMvMmNKdUdRVEIrbmE1cVJVMkRsNDFY?=
 =?utf-8?B?dWN6Nko2VGgzU0c4QThBUGdvL3FQb1doWDM4cldFeDZ4aGpRQXdVaTc5Q0tw?=
 =?utf-8?B?MHJHNVN3bFQzNktjMGxOeXIzR0cvWFFlNDNydnlmSjk0bkpJelVjdkF4UkxT?=
 =?utf-8?B?NEEyRWxIMU9pcmZ6bWZ0Y0Y0bVFoNktHcEo4RHg0UlJKaUtVQ1pxb1BPcjZN?=
 =?utf-8?B?UG4rcEVTc2pBTisrb2IxNFpZRkdFeU5PMllUcDBqaHZSbWp5cDBYRlVpQloy?=
 =?utf-8?B?TVlzVk81RkxBOGxoUEdFUGFWOE52TTFIVUhWM29yWER3Z2k4WFhiK21PSVp5?=
 =?utf-8?B?Wm00Ry95blJXNU9HdXpXNlh2aGpubGxOSFdjMG1wZEkwYmRuajZvK1JSRnRM?=
 =?utf-8?B?VzVGcVZDeU15NnU0Q1hqZE8zdVFySWxpMTNhdi8wT2I4TXRXSXNjczJxK21F?=
 =?utf-8?B?cEJ1ZkcwUUJmN254Y3JhQldHS2svaFBJTG5wcGVzaTRlZE5reVllbncwOHF3?=
 =?utf-8?B?WmR4KzM4OUFvcythczMwa2ZuNGVaMDZYeDBiZFhzLzkrRXRqbVVud1N4d0Ra?=
 =?utf-8?Q?b9KTjbFSf9gsmfvs=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <E2D821F9FF0BAD4FB8B9D22B3397CEFE@GBRP265.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: EuTqjklAE6MuwDfeedv1JwY5BlIt+X201JI5G3+OoN10qka+GbwNLmQpUa7z6TmwHiQz6zfwxYvHh2lJQ7gscLXORF0jfGWN/aJtKivxlJu9o4Hda2FVX9+vVcCnbt9USRZ9Y7qsZ1JcBMoo7qfeJEnjfBhfg4mijj3Yn6CqvDoJLsSGRCo4hv+aG1+ASTJr+oQrfLefoVVZLM8VeDEzjKmbQdUpld4bo9A1ipLSODPTKY3KqoUNY63hNwJr14x338V/VhiCgNqvjAvIpiSbHgm4UF9spKFzTHn/C5SvkXvD0C1pu65ndvD/QzxzGFEZA2rUnX4Aold1sM8zDch3kg==
X-OriginatorOrg: imgtec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: bb93ff07-cf97-46cd-29e9-08df5a6a7004
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 05:15:30.2018 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0d5fd8bb-e8c2-4e0a-8dd5-2c264f7140fe
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 6eM8CuXUEuftZotqIf6g3Pplt8SwQQ46TZITTtlFwX2uHus+1mqDYefZsoZOPr5YhX3TLOAka5ndg1+zxGDAOd6zecFB3JsFpXTXuBM0kyA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LODP265MB392269
X-Authority-Analysis: v=2.4 cv=W6+txhWk c=1 sm=1 tr=0 ts=6b20ccf5 cx=c_pps
 a=w8SkH/wckVjs+Kret8kotw==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=NgoYpvdbvlAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22 a=bC-a23v3AAAA:8
 a=r_1tXGB3AAAA:8 a=xAjEb4lnaThDek9MR9wA:9 a=QEXdDO2ut3YA:10
 a=FO4_E8m0qiDe52t0p3_H:22 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-ORIG-GUID: b3QHlAiBJHhliG0zeCiZkUEu0nqVRsU1
X-Proofpoint-GUID: b3QHlAiBJHhliG0zeCiZkUEu0nqVRsU1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyMCBTYWx0ZWRfX37aJ+WpeZPSF
 fUIZ4tWPauNO6UydSxxyzhpS0pS+n3LZVQZKryPmKmPUwIwlQyElmQyI7o8WTGZxow2YNRdfdi4
 E+3Iin4DC8DmBThd9ztLhLV3cvZU3tFFX05g6fsGqiu2gE3i1gvpEypQEgLxqDewT0xlYzLlXk1
 qsuZSC/u6b6uMfRB5Q2iuUc196JgjMa0Uub4IaLvuRCwlwEb0vQz3lEeHVRX+w9SUphtyiIQAWx
 L1DABF+rDNrEIke0/3LsNDguN3KnwD2vN/y3DxX6GD2gF/VPWZZzE1SZFKpurCcJPoB0csT953x
 pNPDUQ2badkw0PO2qYhpx0T1of42l/QB6AXrw0ZkhlrUB9YYxGsAC5gvtsB6aiO+x4MyIdZyw2T
 4YPNIoixBYKy233N1PDFE8lTOrYcV6XJh+6uO7dS2Ar8NLScLAWjxFBQQeaifYRDXmG5AJ2naaW
 BsH649a+thGnPq8QRVw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyMCBTYWx0ZWRfXwlLsDWsC3bmH
 BtCwbDdm6qrHj77Jrn7C3XLi8rGs2vclzzQP0ZdTxsB5kk8cQpUkW8pdlUOAd8iBe1cZvKUuq/l
 6/XwI0B1AXFrl4bRW4OsQJpa+Krtj/g=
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

T24gVHVlLCAyMDI2LTEyLTA4IGF0IDEzOjAwICswNTMwLCBCcmFqZXNoIEd1cHRhIHdyb3RlOg0K
SGkgQWxsLA0KDQpJIGFtIHJlamVjdGluZyB0aGlzIHNlcmllcyBhbmQgd2lsbCByYWlzZSBhIG5l
dyBNUiBmb3IgdXBkYXRpbmcgZXhwZWN0YXRpb24gb24gDQp6ZXJvIHBhZGRpbmcgZmllbGQgcmVx
dWlyZW1lbnQgb24gaW5wdXQgcGFyYW1zIGZvciBvdXRwdXQgb25seSBJT0NUTHMuDQoNClRoYW5r
cywNCkJyYWplc2gNCg0KPiBVcGRhdGUgR1BVIGluZm8gdHlwZSBoYW5kbGluZyB1bmRlciBkZXZf
cXVlcnkgSU9DVEwgdG8gZW5mb3JjZQ0KPiB6ZXJvIHBhZGRpbmcgZmllbGQgZXhwZWN0YXRpb24u
DQo+IA0KPiBTaWduZWQtb2ZmLWJ5OiBCcmFqZXNoIEd1cHRhIDxicmFqZXNoLmd1cHRhQGltZ3Rl
Yy5jb20+DQo+IC0tLQ0KPiBDaGFuZ2VzIGluIHYzOg0KPiAtIEZpeCB3cm9uZyBjb21taXQgbWVz
c2FnZSBmb3IgdGhlIGNvbW1pdCBhZGRlZCBpbiB2Mi4NCj4gLSBMaW5rIHRvIHYyOiBodHRwczov
L3BhdGNoLm1zZ2lkLmxpbmsvMjAyNjEyMDgtZGV2X3F1ZXJ5X2lvY3RsX2ZpeC12Mi0wLTdhODc4
MzIzYzE4OUBpbWd0ZWMuY29tDQo+IA0KPiBDaGFuZ2VzIGluIHYyOg0KPiAtIFJlc29sdmVkIHRo
ZSBpc3N1ZSByYWlzZWQgYnkgU2FzaGlrbyByZWxhdGVkIHRvIEdQVSBpbmZvIGlucHV0IHJlYWRp
bmcuDQo+IC0gTGluayB0byB2MTogaHR0cHM6Ly9wYXRjaC5tc2dpZC5saW5rLzIwMjYxMjAyLWRl
dl9xdWVyeV9pb2N0bF9maXgtdjEtMS04NTNjYzAzODc0YjdAaW1ndGVjLmNvbQ0KPiANCj4gLS0t
DQo+IEJyYWplc2ggR3VwdGEgKDIpOg0KPiAgICAgICBkcm0vaW1hZ2luYXRpb246IFJlYWQgY29t
cGxldGUgaW5wdXQgc3RydWN0IGZvciBHUFUgaW5mbyBxdWVyeQ0KPiAgICAgICBkcm0vaW1hZ2lu
YXRpb246IEFkZCBwYWRkaW5nIGZpZWxkIGNoZWNrIGZvciBHUFUgaW5mbyBxdWVyeQ0KPiANCj4g
IGRyaXZlcnMvZ3B1L2RybS9pbWFnaW5hdGlvbi9wdnJfZHJ2LmMgfCA2ICsrKysrKw0KPiAgZHJp
dmVycy9ncHUvZHJtL2ltYWdpbmF0aW9uL3B2cl9kcnYuaCB8IDIgKy0NCj4gIDIgZmlsZXMgY2hh
bmdlZCwgNyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pDQo+IC0tLQ0KPiBiYXNlLWNvbW1p
dDogYzg4MDg0MDI3ZDBlOTIyZGQ5MjViOTZlNWEwZDE4NGJhMDRhOGY0Mw0KPiBjaGFuZ2UtaWQ6
IDIwMjYxMjAyLWRldl9xdWVyeV9pb2N0bF9maXgtMDhjOTI5YTUxNjQ0DQo+IA0KPiBCZXN0IHJl
Z2FyZHMsDQo+IC0tICANCj4gQnJhamVzaCBHdXB0YSA8YnJhamVzaC5ndXB0YUBpbWd0ZWMuY29t
Pg0KPiANCg0K
