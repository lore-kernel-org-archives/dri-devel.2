Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2957E606A697
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:46:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=bMhkhXNz;
	dkim=pass (1024-bit key) header.d=IMGTecCRM.onmicrosoft.com header.i=@IMGTecCRM.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-IMGTecCRM-onmicrosoft-com header.b=QHoe4NXT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7E38C1138BE;
	Fri, 18 Dec 2026 16:46:17 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0323B1138BE
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 16:46:05 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BIEMmKt439798; Fri, 18 Dec 2026 16:45:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 dk201812; bh=A3XJ8tqq9T+Wtyzh3l2LG0b7ckS2yc1ax8k6rufFKcQ=; b=bMh
 khXNzUc76okzTpnOw3O74EsKt+MxS1wWduLNq+g8bQKyqHt7h2bU39mkw7rYNWA7
 56vEgx1QDPdlWrPsJQ4t/+JZVhusO+ueuDQTiTV4Y7HFTX4lxoR4e4qZAEFZ0uRC
 8qKejgmYt8TA37MQ2FVJH7clq3l99luPSsxTmU/7/ofDmKbRE9/z6V6RYiGbw1ui
 Gn9v8FENochKkA2v6N4pe02SE6YHRZVyuot5W0j4T+LJi1ju6OQZw8YN6Bs/3pMB
 8GU+SBT0dK4kAF+IwaiOnbQ5xKZmSIvd4n3Scz9dDHbTAR4LbYoCigK1WycpqjRn
 h7rUhIqybYLYctw6HZQ==
Received: from lo3p265cu004.outbound.protection.outlook.com
 (mail-uksouthazon11020107.outbound.protection.outlook.com [52.101.196.107])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jgwdwn8hm-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT
 key_exchange=secp256r1); Fri, 18 Dec 2026 16:45:56 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uoXtKANEgFFrMizf/yjzvowWS0RvEE8LwzTDdJvezy15QeVKuq1j8d0rUsrIKL9+gHdIA3pzckVnrma1hMb5aQkHfGoiCJexxq7oBaEhL5Fxn/X+J0g9zekYlx7qRVDVUcjpggFPf32ONuc6ao7Scm2nw01ydB/7rk05Lf/9nUzMdpmoHR87EMJUsFk4s53C/yeVtXbxMMSlMilrPy6HKgjKKIG/NWzJ25KCgjBhoLLidZ5RD3/8n6cKZwPc3WOUWv/fUp6dlAFOsZwn7RTY7SMoY6xWSryJWeeX4Ywz+lV2HTsqUEzjljRCawoea351xS3AHDl4X3a/DoOAe8UCaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=A3XJ8tqq9T+Wtyzh3l2LG0b7ckS2yc1ax8k6rufFKcQ=;
 b=DdKO1GilBroY8R5DVNkJ5OddIibPJXCJTMLRvOtw7+RFDSrhnp6UMQCWp+jhr3rlpaAborMYEZruAVm0GqZMNyAljLK/FaA1uvpXVd2DdHI4RCrClhyU1XvEsG+6hvmy+pGXk1OIacQRUVUl7xEvZT62bDOJ3MsYR1d8pAmy1Mhtt3BvC1Qvt910MaaKSkwro43X73CUsZ90HUKNUYbMWxdhzQU8KBmLYDqeZjk6nh4CSWMRLa/suYorsyYe5s15nl6H+zfqNayftXk/IEBGxMXWoH1+lv+vtaOkcVp0LK752aFzOPeaQV1q21ymqawd8aseuyg2jpLQiTKhcISMBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=imgtec.com; dmarc=pass action=none header.from=imgtec.com;
 dkim=pass header.d=imgtec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=IMGTecCRM.onmicrosoft.com; s=selector2-IMGTecCRM-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=A3XJ8tqq9T+Wtyzh3l2LG0b7ckS2yc1ax8k6rufFKcQ=;
 b=QHoe4NXTQKwwz8NmQxF+1TOO1u8FAvdHXKw3cRTEiUTDN4ycG7iTkwjs/tfBmGnmPUMSuAMvFjEPxaTQJ9JmbiVkHdOP4ATefO8GL+82uXV8WU03S+DxhrXwKKZMcWSS2p8FZ/fqFpOxspJj9hDCpeswFOWxlJ/8bFbr5Iqtho0=
Received: from CWLP265MB7087.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1fc::8)
 by CWLP265MB1763.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:5e::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.7; Fri, 18 Dec
 2026 16:45:54 +0000
Received: from CWLP265MB7087.GBRP265.PROD.OUTLOOK.COM
 ([fe80::a05d:838f:e345:fae4]) by CWLP265MB7087.GBRP265.PROD.OUTLOOK.COM
 ([fe80::a05d:838f:e345:fae4%5]) with mapi id 15.21.0755.006; Fri, 18 Dec 2026
 16:45:54 +0000
From: Alessio Belle <Alessio.Belle@imgtec.com>
To: "ipedrosa@redhat.com" <ipedrosa@redhat.com>
CC: "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
 "sashiko-bot@kernel.org" <sashiko-bot@kernel.org>
Subject: Re: [PATCH] drm/imagination: Add IMG BXE-2-32 as EXPERIMENTAL
Thread-Topic: [PATCH] drm/imagination: Add IMG BXE-2-32 as EXPERIMENTAL
Thread-Index: AQHdjttXQmo2PNlSW0Cj/73wknlreLdi4uGAgAAd5YA=
Date: Fri, 18 Dec 2026 16:45:54 +0000
Message-ID: <efa9f832b1e5b54f7e7c22ae3a9c548e9ff4729e.camel@imgtec.com>
References: <20261218-b4-powervr-rogue-experimental-v1-1-9139831c19e9@redhat.com>
 <sashiko-outbox-277330@kernel.org>
 <afd7a230-05fc-4ffc-9fc0-c5c0b8f6ca75@redhat.com>
In-Reply-To: <afd7a230-05fc-4ffc-9fc0-c5c0b8f6ca75@redhat.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=imgtec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CWLP265MB7087:EE_|CWLP265MB1763:EE_
x-ms-office365-filtering-correlation-id: 01b10b69-7f2b-4427-5200-08df5d2661f3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|56012099006|4143699003|261009223027099003|38070700021|18002099003|22082099003|261028144727099003|261026140227099003|261022075727099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info: trHXh5R5lYHdVS5rs7+oN0KoWMxUN2YtFnauAlhL3g3u03frVuahqfiqgvJSKd17T4b4uw6wf22BnsAqH751tuqSdbq8L4tmDx8jpPy4CAave8R6N6BV7rOsMW2Ldm9Zi9/ojBhxOfRpQGQUXl7JXEcN9cblINqSnHyaMxIMUeiSexXb3iWxR4uL8i9bMvePXkWi1W8B7WRxyyg+wX0+vZoqJUjGaY74a0f7p2MESGkzE5KGOYR2Q6OHcE1T3MoHmIe+Ssjh1LeARuyUd8dW3bMdtcLaOyUmcwXufe3rrGXRwIvxVr71Ttkp+Khy6nomxdkWtIDdoTohjSkNaYJjohrD+O87Tr+xSn/1CgNDwJ6G+CTSe+Xb2dygTVbqtJYGv4Nv6xewHEVquKmdsVEVuaLLFntQSYE7N6zfVHWn9UH9lmYNipZ8mCJHZWl0A0KT4mBW1sbp45+bXeBv0keGBQNgvNbKQxhkc9l8Ym0PDolvWTuHa7VD8zsjiMcc6B/1hUFcllDk5b6qJqQhrkM7Rp3esi2wr3yRVlcZJRker4h57IGsdibE8b62IqM5tmyuuQZex7eOEh2SsrauQ6RP5+VXBbUh0xmYQAi4VqGPT2xbCiGrWd7bHp27CG1m8R6TPrH3MmSTSzy8ayVUWOWvqaduQAXpUuVEM/3ey0lPMFpgaJaTOLjM5fPomp0blIUAfCwjpIJ78kj7V2/FdrtaeTSt7OUVQizddDYFrj/Kklc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CWLP265MB7087.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(56012099006)(4143699003)(261009223027099003)(38070700021)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?TGlYN2F6VlMxLzVPUithcERHd3hzbjlmWmpMZEh1dFUzRFFzZnNwM1BiaHYv?=
 =?utf-8?B?ZHVGbGZOU1l6dVZIaXRxOEh6TDRZU3JWdUt1bUtqQVVQcVpJd2tWamIvOXBE?=
 =?utf-8?B?d3grZWlYSmJtVlFNMzNjZlQrNTlWRGVhUTcxT09OZGtGUkx6bDRDVThxRzBy?=
 =?utf-8?B?MEJzM200MkVaVHc0U3RHNEp3clk0REJhUERRWUJvb2Y4ZlYwL0tZRzZJS3Z6?=
 =?utf-8?B?djJBZHNXT1JveC95UTZnekY4b3NaVWE4LzNrTkhvREUvUWw3aUhySitIL0pi?=
 =?utf-8?B?Ty9oQjYxOGIwNFdGQjlMS3JlcklOMGhVSWltcGM4aHg2cHh2cnJSNVBsTFc3?=
 =?utf-8?B?NkVOYjZ5RFY1R0dtQW1OY3h1dmUyOCsxbmxtZitWbEprdFU3OHVhc0tNY1Az?=
 =?utf-8?B?Tmo0SDR1NXhQa2Z6QlVnUGFaYjFhRGZwOGs3MEFLeXkzMC83UjlVM3gyZUhp?=
 =?utf-8?B?aEZzVk4weFpvZXAzeHMrYTQ5VXZMMGdPWFBVWUYybWZXeWd5MjFhY3VRRlhR?=
 =?utf-8?B?NVRscHo5bHYzMGkxMW9acXFGMlBXck1kQzNXMWVzcTVUblNnUTYzQ1J5L2Ez?=
 =?utf-8?B?dkZWRy9kcVZrb0Vsam9XUWszcEduUFd5SjdLT2FVOGJETUZmS3pPRmR0ZWtU?=
 =?utf-8?B?VHpNWnBBajg0RU1JeEdEdHRiUUJ5TjlDTFhXcU1NUWZkV1VCZGRKUDZKUU1Q?=
 =?utf-8?B?Qmo2YUdhZTl2eU9jUlY4NXZoSUNQY2t5dG1vZlhYWm13RmFMeHhrWklUcEJZ?=
 =?utf-8?B?b0h4aGxDYjBJYStucEJ5SnpqTTZBQUhiM1A2R1k5UVY2T0Z5RmIzN0Z2enJH?=
 =?utf-8?B?UUNHYzdYd0hzdWYyd281VnZPMHo3YkcwYnlReHBacVNsWUlhZXJUYU5jL3Mw?=
 =?utf-8?B?U1NkZlIwcUZtMk00cWxxK00yR1NSSGplWEQzdVl3eWd0b0hsNVBkV1VqaFc2?=
 =?utf-8?B?cG5ybzNKVnJjZ3E0Vko2ZHVXUUx4RlQxZmpDUysxUjFnYTdyQ2lvOWlubjlE?=
 =?utf-8?B?emJISVplaXhubEZqZDNoMmpxazRDY1R6bDQ0K21qaWZ2dlhBS0ZSdWlHYmtR?=
 =?utf-8?B?b0hQekpWOHgwbjhIYXVZQlI4V3Y2N1lIUmF4bU5mU0w5Y09LNmlRR1pyTzBv?=
 =?utf-8?B?dXlBYVZyeWZCVXNQRzJmc3VHcWhVdDNnTUZRbGVYQU1VbkFuU21uZUFmMlRO?=
 =?utf-8?B?R3AwT0NTM3g1L2pZVlhzTWxzZlUzR0cwaHZOU2JwVUNTdWx2dzg1NVkxejZP?=
 =?utf-8?B?dlVhY0FldUVOT0UrRlpJWlFDRUhwSVRjVzZMNFZZeHFhVDlnL3dVdm5WN0la?=
 =?utf-8?B?Y1lmRTZsK2NQK05Jcy9IMTdmK2RYUjc2cEdPZWM2YkJneTBIbjYrbFdkWlNu?=
 =?utf-8?B?ejlSQUtocTRDVlVQRkRicDNTenF4bDlkR3QvUGhwWFY5M3I1aHJqOHdlU3ZD?=
 =?utf-8?B?ejVVRkJBNDUrVVR4UkVXbnRnOENhRGFPNTExZGhBcTUyZ3ZmaW5sYVRFQjBn?=
 =?utf-8?B?RG1mWmtEMHFsVEdrT1ZqL2hXbk83ZVp3MUdhRi9ac2gwazA0bjE3YWh5bHdu?=
 =?utf-8?B?ZTk0VSs0RmdCazZod0RLbG82YVp0TkRKcTd4NFdqc0NpL1RibkI5K1FaNVA3?=
 =?utf-8?B?NUpadnhUMmtiZGU3T1ZVaXVoSi9IVlpQdkJseXFqN3IrdC9Oc2QzUFNkODJO?=
 =?utf-8?B?WWtsTFdBb1l6aThTQkxyRnI2cmlGaTlZK3pESk5pNnFxTFZvYjQ3UE9kcEZi?=
 =?utf-8?B?cTdRM1hMRktxUDMxZmZyQUZ0ZnlWZGFMc3JkellsSTB2QnhKUlY0TXBqOW4v?=
 =?utf-8?B?cHIvenlDODQ1S1lYVVdzTTMvMXIvdWlWSXZ0dlBFanVmbnI1SlpBS0lDUXlB?=
 =?utf-8?B?ckdSVVBaOEUvNmlDWGU1ZEttSEoxWWZDWXpISTdDM0E4aWEwMFdOUGUvR05O?=
 =?utf-8?B?ZE52c2NvaXlKckhaUEt0QzA5bGJDWmxzNEtpbS9Za2sxdlMxLzZXeDh6ZDF1?=
 =?utf-8?B?UHR6UWtMV2J5M3VSZTNsNGJtVSt3Z2xBeWtIaVdlNVZiUUFTaVFVY2JWdmRl?=
 =?utf-8?B?MUNGMlV1MjFkSU9XU29EZ3dPK2d5d0VOdmZ3TUJYZUY1bVhkK1dYaStTbHJa?=
 =?utf-8?B?RjRpZDJnOTJzYzV5anRET3FTb2s4cjFscFdFWG0rMXZ6RjNsTDNIV0JPNjE0?=
 =?utf-8?B?Q2dKYUFyRW9RRmE4UVJzWG5ZNTZkQjZVMTE2MjN1cXNnUmVNZndhTGdQRmdJ?=
 =?utf-8?B?cEJIWkIwKzJOcG1nVmpLUGRwcmg1S2lFc1UwQXJkb3k1dFloOFRXMTFlTE15?=
 =?utf-8?B?UTBLUnJxMGUwTS9ObU1lY01lczhUME5Calpta0lnMGxzeDlzclU3VjRwLzNZ?=
 =?utf-8?Q?FRsCXhpZEu+Dfuy8=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <CD1B82436F6936458637D0A001C7A8E8@GBRP265.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: JfZHgC8PWQGJz9c1PsWn8FVfTzatE53DwSV4Ycm3VYRY8IOUVL/9ZbWNv8gVVqeark8j3ssHvbvrk6U9f4OdSQymxzOoDUwn5a8/Olww4nOVeJlcxnxeeDpmOfUio4ZymgYPRulVRN+DcgQNx8FredlbCwRWEZrS88YIVdGVSvFsTuS/7Yue6d2DnC0SNjuH7AQ8J2AKwKRpHFOTsXUY6/bM+xLoc8DSLinbfZx18FhGg+J08oL3WmjW0zlG423hpupT6SzuKaiuffHxoRnIsVU5cgCKvlVsGTCzubBwJ8IMTXrmM9+8YI3Ca/7oxBEM56tnErcM6eYX7Aeug07Y7w==
X-OriginatorOrg: imgtec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB7087.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 01b10b69-7f2b-4427-5200-08df5d2661f3
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 16:45:54.3212 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0d5fd8bb-e8c2-4e0a-8dd5-2c264f7140fe
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +qb8Xtv43pagcbPSR1gMoqggNdw+sQ9V0i/0TKkgXSBWvWbdbSIFo4UAg2a3ZHYcrpgtYC6M5coIzA0W9oAmahAqYqe/TJX24lkqxyDAmdw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWLP265MB1763
X-Authority-Analysis: v=2.4 cv=W6+txhWk c=1 sm=1 tr=0 ts=6b256344 cx=c_pps
 a=k03N3sm8qWlSgGeJ0GcUtQ==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=NgoYpvdbvlAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22 a=20KFwNOVAAAA:8
 a=VwQbUJbxAAAA:8 a=WaxHBEQvZCq9onI4VjUA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: zVIAzzkx1OvnF8WB7D4zery8KCJT3V_N
X-Proofpoint-GUID: zVIAzzkx1OvnF8WB7D4zery8KCJT3V_N
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2NiBTYWx0ZWRfX50tu1gGYgCrg
 g3eGZCWqkk7MK4VnoajPqWUYQOoR/UVbKGPpTG39upxK3jqOZg8vTv6ge218PlxoaRSllHWEdp2
 k+Gojdi0NgsEIeQqsh8JyOZA+NQQV6Mt6y++NvjEmL94DZWz0Mcxyz5fUfo1eiJojCCx3NW3CE2
 o1kfbOrrhl1unyyW+YIkly6M+PAqrpd8Uu/zUZKmCANKP+XQ/LWuJztvpVC8kVejhB+5Jq3BmFC
 hsTBuqZFkzgPU/bgSXQbjVtUuKU9ZfAlT4pA1eg3a86riq+JLehXs6etNGqcyyBmvcVNqoRyhkR
 ao+5+uTD7GAMprMXtxMREG9lVuRr+1iRAx7un99ehhBm4a7vHN6QcuV+QKM4KWgpkmtBFfag0C0
 +fS5HtbDpk1rGC7PpceZ4PuDXkP7phwmOw52x+dav+3CotcXSsHA3TbNhR6NoKncaMWYJg4/mbA
 99dTt72mow7nlrfW/tA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2NiBTYWx0ZWRfX3Ac+pZ0llaXw
 tEC251dj0bwaMPYlLbC9iKU+9+S7qvs/ncP70Z3lL2/oqAdSWvWeMrXk8/331D5c+Iec9wvl3lL
 2DrxRA4BZUV5E8asp98DdcfLLjtYFVI=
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

SGkgSWtlciwNCg0KT24gRnJpLCAyMDI2LTEyLTE4IGF0IDE1OjU4ICswMTAwLCBpcGVkcm9zYUBy
ZWRoYXQuY29tIHdyb3RlOg0KPiBPbiAxOC8xMi8yNiAxMTozMywgc2FzaGlrby1ib3RAa2VybmVs
Lm9yZyB3cm90ZToNCj4gPiBXaGVuIGV4cF9od19zdXBwb3J0IGlzIGVuYWJsZWQsIHB2cl9yZXF1
ZXN0X2Zpcm13YXJlKCkgcmVxdWVzdHMNCj4gPiBwb3dlcnZyL3JvZ3VlXzM2LjI5LjUyLjE4Ml92
MS5mdyB2aWEgcHZyX2J1aWxkX2Zpcm13YXJlX2ZpbGVuYW1lKCkuIEV2ZXJ5DQo+ID4gb3RoZXIg
QlZOQyBsaXN0ZWQgaW4gcHZyX2dwdV9zdXBwb3J0X2xldmVsKCkgaGFzIGEgbWF0Y2hpbmcNCj4g
PiBNT0RVTEVfRklSTVdBUkUoKSBlbnRyeSBpbiBwdnJfZHJ2LmMuDQo+ID4gDQo+ID4gV2l0aG91
dCBpdCwgbW9kaW5mbyBvbWl0cyB0aGUgZmlybXdhcmUgcGF0aCwgc28gaW5pdHJhbWZzIGdlbmVy
YXRvcnMgd2lsbA0KPiA+IG5vdCBidW5kbGUgdGhlIGJsb2IgYW5kIHByb2JpbmcgZnJvbSBhbiBp
bml0cmFtZnMgZmFpbHMgaW4NCj4gPiBwdnJfcmVxdWVzdF9maXJtd2FyZSgpIHdpdGggLUVOT0VO
VC4NCj4gDQo+IFlvdSdyZSBhYnNvbHV0ZWx5IHJpZ2h0LCBJJ3ZlIGFkZGVkIHRoZSBtaXNzaW5n
IE1PRFVMRV9GSVJNV0FSRSBkZWNsYXJhdGlvbiBmb3IgdGhlIEJYRS0yLTMyIEdQVSAoMzYuMjku
NTIuMTgyKSB0byBwdnJfZHJ2LmMuIFRoZSB1cGRhdGVkIHBhdGNoIG5vdyBpbmNsdWRlczoNCj4g
DQo+IE1PRFVMRV9GSVJNV0FSRSgicG93ZXJ2ci9yb2d1ZV8zNi4yOS41Mi4xODJfdjEuZnciKTsN
Cj4gDQo+IEknbGwgaW5jbHVkZSB0aGlzIGluIHRoZSBuZXh0IHJldmlzaW9uIG9mIHRoZSBwYXRj
aCBzZXJpZXMuDQoNClRoZXJlJ3Mgbm8gbmVlZCB5ZXQgLSB0aGF0IHdpbGwgYmUgcGFydCBvZiBt
b3ZpbmcgdGhlIGNvcmUgdG8gZnVsbHkgc3VwcG9ydGVkLg0KVGhlIHBhdGNoIGxvb2tzIGdvb2Qg
YWxyZWFkeSBhcyBpdCBpcy4NCg0KVGhhbmtzLA0KQWxlc3Npbw0KDQo=
