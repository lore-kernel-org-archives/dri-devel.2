Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2F26606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 12:17:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=Bl8jkCqU;
	dkim=pass (1024-bit key, unprotected) header.d=IMGTecCRM.onmicrosoft.com header.i=@IMGTecCRM.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-IMGTecCRM-onmicrosoft-com header.b=dyizY3fc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04595113374;
	Fri, 11 Dec 2026 12:17:16 +0000 (UTC)
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com
 [185.132.180.163])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 276831131FA;
 Fri, 11 Dec 2026 12:17:03 +0000 (UTC)
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
 by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BB8Q7qT2372579; Fri, 11 Dec 2026 12:16:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 dk201812; bh=D6rHpt6P6TtUJhPGUoLr4ujkO8Hzh2R262seRsa6kgI=; b=Bl8
 jkCqUPOVlCCuLVdfkmlmXJKujwhQsoi4aamky3GDD5ECSJYZU5ldft+d3ICtoa+2
 ZL3V7VLmyRBmXPSHVNFnWvkIMbMo0cLxb/X7xbAM+Nbp28hWy7jto6RuUZMsdGqY
 9RUI8uaSKKkv0e2arAURPGcxsUN43QhmVjAaFmoFWi8FukpN6CYNjFe3GZN+U9R3
 HHQph4I+AyyHlcJtC4wOHYjTg83R82WMzWO/epKSFUSB9mrKYzW1Me/PdGSfsanA
 tLfMcr/U8pr9mcC/TmJP0m1dmHOveuNqTqvCz1Maa8TRlWo9z1L3i2bajWTTIpla
 pZCrUk+HiQ2u/wLRc+g==
Received: from cwxp265cu010.outbound.protection.outlook.com
 (mail-ukwestazon11022116.outbound.protection.outlook.com [52.101.101.116])
 by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4je0ffkdex-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT
 key_exchange=secp256r1); Fri, 11 Dec 2026 12:16:51 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pS65hju7ILG2AVL0uhAVVuJz4JgqjyHN7rRV7xT1VHT/tTnLI8FzILnXmU3y897fAV6AfLDYLp56rSO4cq8rCfS9kMhGMeud7BiPIiGLPwHYinyh9ZCTSxyrkfoR4BHBSGqX7I/C8uuIhq1MqnNq3ADWJa7nLB1nuqCbMsZPmOa5LA1ckHxxofZr69cSOF8aUzqNGH1Zjnwl9yW0k8cjoXUTx2rjUexSFJtixGqX5FvU0cgwg0DhPtEX9QErdZScO3i3N2aEV9NP/mDlIjTr3fsJjQNaiJ8Hjefxkdz5rs1zUMlaKqSDP6sA6uiz5dT86vuGvRwt1kOVonEGPU1Bpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=D6rHpt6P6TtUJhPGUoLr4ujkO8Hzh2R262seRsa6kgI=;
 b=et4Iy4Diu0WLFC2lzWHGKah78gPwvATPqgVe0N4vRINBZ6318w0gW1FfOFPwFQFImmrmUmiX6t4a3IFXh/55dFH2lV9M+FLUGFQIKEOpSu3DmX6cAxamEna8AtNYpUOkm/NJVgpCIC4DQxl/iqGu1qC5Ftg641n44gohlpWJ2Jz4ZbS28rlML7Gxwpx0cvNtNitaorv5nxJykFU/+F8INCT4OfNxTh3Mx1WzqPTJ2QjATpS+lUHY1xtSP4uUVOmmXy0RyEX1On9XXV7vnKw/Lghn7bqav9DsoH5+8qSxtqI/il33Mjbg2pBI4sa/IDLL6DUuxLwyA8i6qief3sjNRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=imgtec.com; dmarc=pass action=none header.from=imgtec.com;
 dkim=pass header.d=imgtec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=IMGTecCRM.onmicrosoft.com; s=selector2-IMGTecCRM-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=D6rHpt6P6TtUJhPGUoLr4ujkO8Hzh2R262seRsa6kgI=;
 b=dyizY3fcXiv3GvtcnygplRd9urehGmiD36lppewk6EFln7SHmpO8RETpvHDbpn6p5WsccAuP6QGgNCqinf6GDID/Aqdz68ivTpS2ehjp7EEa+7qc0srMQOw3PK7A0oVuqqMxnlvDY1psD54fPoN/2cbQeL1Wdogl4fJXubI4sH8=
Received: from LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:2ee::7)
 by LOVP265MB8659.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:4a6::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 12:16:46 +0000
Received: from LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM
 ([fe80::3ee9:8c49:ba94:4237]) by LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM
 ([fe80::3ee9:8c49:ba94:4237%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 12:16:46 +0000
From: Alessio Belle <Alessio.Belle@imgtec.com>
To: "geert+renesas@glider.be" <geert+renesas@glider.be>
CC: Luigi Santivetti <Luigi.Santivetti@imgtec.com>, "robh@kernel.org"
 <robh@kernel.org>, "tzimmermann@suse.de" <tzimmermann@suse.de>,
 "anh.nguyen.pv@renesas.com" <anh.nguyen.pv@renesas.com>,
 "imagination@lists.freedesktop.org" <imagination@lists.freedesktop.org>,
 "simona@ffwll.ch" <simona@ffwll.ch>, "marek.vasut+renesas@mailbox.org"
 <marek.vasut+renesas@mailbox.org>, "linux-renesas-soc@vger.kernel.org"
 <linux-renesas-soc@vger.kernel.org>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>, "conor+dt@kernel.org"
 <conor+dt@kernel.org>, "mripard@kernel.org" <mripard@kernel.org>,
 "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
 "krzk+dt@kernel.org" <krzk+dt@kernel.org>,
 "maarten.lankhorst@linux.intel.com" <maarten.lankhorst@linux.intel.com>,
 "kuninori.morimoto.gx@renesas.com" <kuninori.morimoto.gx@renesas.com>,
 "airlied@gmail.com" <airlied@gmail.com>
Subject: Re: [PATCH/RFC 3/3] arm64: dts: renesas: r8a779h0: Add GPU node
Thread-Topic: [PATCH/RFC 3/3] arm64: dts: renesas: r8a779h0: Add GPU node
Thread-Index: AQHdQP0e+t3otZXMUUaWu4FaeunH6LdYUP+A
Date: Fri, 11 Dec 2026 12:16:45 +0000
Message-ID: <a8021430d156c9f64d2fa058dc3a8bdad878146c.camel@imgtec.com>
References: <cover.1789028076.git.geert+renesas@glider.be>
 <2eb9d054023049e1aa282c141981a39de4d4abe6.1789028076.git.geert+renesas@glider.be>
In-Reply-To: <2eb9d054023049e1aa282c141981a39de4d4abe6.1789028076.git.geert+renesas@glider.be>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=imgtec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LO0P265MB7076:EE_|LOVP265MB8659:EE_
x-ms-office365-filtering-correlation-id: a1caa13b-39e9-4e79-84bb-08df57809fe7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|7416014|376014|23010399003|366016|1800799024|4143699003|6133799003|261009223027099003|261021121427099003|22082099003|56012099006|261022105027099003|261102123227099003|18002099003|261026140227099003|261028144727099003|261022115727099003|261026121527099003|261022075727099003|10067099003|38070700021;
x-microsoft-antispam-message-info: ktwXB0b3MqTchOFkLNjHR2uBib4GIUFVgv85QWYpYWU4K3ZjbaUzA8t5nnxUArEuw3mIkRUfqtaUi2gcCPHKwYhPOHECUOVNX7jNgfBCi59AhRTkwc89aWcaIgLqpD6PgGakNhRMb85k3DyqKHcp60gOgm6FYueiFxn5dC5kEzoRkUNiPgNHaVlIFR4OG/xTPu5yd+SQvx/mPRdjOlHq5imvAnol6wjSqkstezh+5Ou5HxXE0vTM8Rfp+P9+RvDGATAS9af+LJOZuhrYQ3OMaXE69agy2PUnqnTyufxiO5bH+YVq7O7FxskpFA/xTCeLDidP0QVauD0i0Jc6O44JWay5P52BODM/uDhD/yu9zXB5ELasrUzF/fcFF39SkQhs7jdOffB0QcXy4t9ntYPeAbGn68BP+/ySyoxx4shFWzqtLAJFbStxfCqolCUVsnyqFdcNECzxCg6S4pqvQ9dg6KmvJVAYz9wvoR5SXnCTzIbmlUTET7Io7lZxGLmRmmlBDk7EBSjT07M0jJad3d+kZzKhJeXEQ7XV7EtXcI7TW8fx2/l8Uy7DOvsSq0LkOA9IpbBkJqeNIclWO1hCxMiqNEDgaHv/e/pHKbQO6DhxJqyEGDCT30kALiq510SSydyF62z6CEdmohIefX9l7LVGqsOPnywRS2FJ8+OcZSw+4/w=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(4143699003)(6133799003)(261009223027099003)(261021121427099003)(22082099003)(56012099006)(261022105027099003)(261102123227099003)(18002099003)(261026140227099003)(261028144727099003)(261022115727099003)(261026121527099003)(261022075727099003)(10067099003)(38070700021);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?RTJnaktqZStBTGc4djc0aDhZRGUrZmR3amJzWi9GRTZxUTFhUzdRREFaTGdB?=
 =?utf-8?B?Skx5aXpZdWRKTFFGeVBsdjN6Ynl5SExSZkNpbmVLSmphTDBHaFNzSys5a2JN?=
 =?utf-8?B?UUdtaXR3b0tobGxHN1hrNFZFZEk4U0NpdzE3SStoazFBSjV2UDB2MkpIY2JB?=
 =?utf-8?B?di8yK1lNM0xHMGNvSysrK2dvYXlJVThRVmdTc1pTV2FiZGlkUVl0U3llVEpE?=
 =?utf-8?B?VW5UWWVYY0tUdjZwQ1FNTENQSUFzRWJ0NEc1NkxveVRpZnpKVHhpb1J3dUJ4?=
 =?utf-8?B?ZU0vZXdORFpremVnWDl5NndhZ0VpQkZMYzZGZlVkK3IzQ24yQnMyR0s0UFFW?=
 =?utf-8?B?NitxdmFlQmFPUEUzVXdKRlhkdXlqK3N0UE1ES1MvLzlpU0YxYlYzZXVnNmtI?=
 =?utf-8?B?SDJhV0Q5N0prbDlpdGtWSURuSlM3b242emRKMS94Uk9uYTJiZVJ5Z3gxTjJK?=
 =?utf-8?B?NkVucU9LYUJZU1lrc01oU2dGT2FoREJrRWZjTmNjTS83aE1YUWdmN2I2Ulhp?=
 =?utf-8?B?SWgycjJhekxhbUY4SVEvOExlMWNJazlXSUVTZG1SNjZVeFVsVDVMWFNINlJE?=
 =?utf-8?B?YXF6ME11bGh1RG9Gc01EemhNbXMzWHE3TFBIZ2t5SThxaTVET1VXMUZDNmwz?=
 =?utf-8?B?a29CQ3ZNZjd5QUo2dTZKbnBOMUxWRjBvMytsZWpQK29rWTNTaVBOVzRPQzIv?=
 =?utf-8?B?d3BlUitWRWNSd2IwYU1FaHN4Y1NHaHpndXFFMGRnTXVLT0FBMm1EY2lpQmF3?=
 =?utf-8?B?MlFpM2U0WkFqdXduUnRmejJ5blBpcy9pNjFKRHp0b3UxQXdrNm1GK3djT2xx?=
 =?utf-8?B?QkkwUDBtUlBhanZUS3pSZVozMmZ2RExNVlNFOXBFb2pveVFBdEh0angreW02?=
 =?utf-8?B?b0FrNkFRaXpYc01GeFozRVN6eG45M2ljWWRMbCs0aEg1SHJNL0Zxcnp3T1JE?=
 =?utf-8?B?L3dYKzg1a0pDZnhkcTY5TWIrOVk3dHJWaHJDWm8yZGtmZHlHWUJIL2lBM0ZY?=
 =?utf-8?B?MUtzY3BiNC9mNHRQQVgwekwrWmxzbVNyWVF5V0tWZFArSmZwTUx4ME5QZXpM?=
 =?utf-8?B?cWZvc1NDM0RwKzNaK3hNY2JjdUZOK05Dc2diNm1iNkpzN2lNZWlQU0RldWgx?=
 =?utf-8?B?T1JpdVlJSW9RaktjaDhtNEx3aU5YMDVxWXRydHFpRVAzczlFZjZiWi83Qk5v?=
 =?utf-8?B?djY2QzRmMkxFRXR4YzFDMDZTRDhQR1dKNEswdDhYOU9RT0tsM0kxcjJ1TUdC?=
 =?utf-8?B?eGVZb1FITmkrakRacVp4enM2NmlEYlB2K0dGbVBmZEhzRnl4bDdCalBUOGZQ?=
 =?utf-8?B?b25HVmFDVWtNU0s3VTlmN1VCcmVaZGdEK0VmVVhhc01YaUlXRG14Y2hWVnpS?=
 =?utf-8?B?NTkyaW1JYm10cDUrdUFuazBNSE1CdXlDMHg0em52SzFDRlFYbkxYTDgxOWFt?=
 =?utf-8?B?UFNNcmtpcUJhamJ3cnJUQzFSeWpUdXp5Zy9UL3dWYjZ1WGY5MUlnR0pRQjNW?=
 =?utf-8?B?N3VvN0lwRnVaZXpXeFk3TkIyeExkUnhRRm1reFlKWUJ4RWVRTEJMRTR4YlZE?=
 =?utf-8?B?ckNhV1pBa1F0bll4MVZRejU1TWRqMEtpVjRYajBmL0R4S3VMMnA5YkNETitB?=
 =?utf-8?B?cDBEenBrdWlQc3BGMUE0ZHlzdHFBVlQ2VmRFcmpzL0paajVWcEp0QzFjRTk0?=
 =?utf-8?B?NWwzZm1jdTU3TzR4YWVvaE1QWXJEQVR0dEtPN2JCbk1RTnlPdFJTbFV0dENK?=
 =?utf-8?B?OHVISEZSNmRhRXpBN1BrbHMybUtQM1NPY1lZV1hOVkxSMEJwK2lVZVMwUzhC?=
 =?utf-8?B?RXV1eHdHaDBnSUdXd0RBQmRnb3QzV1ZoYk1ZN0F6dUNRUGM0bFYxWHVIT2Zp?=
 =?utf-8?B?L0VZYW1JN05CV0FVVFlWSmJ3cm9iZmFubHVPeDZTWXJWMUJodFRPWXRORWlD?=
 =?utf-8?B?N1JqTUQ3b1dvMkozalVRS0pTc1laRFhSSHNsbDhpMjhYNjdRd2FuWWV2MGor?=
 =?utf-8?B?OG9BVlVqakwrYmFYODUwZkdVTlpDR1RCY3A5M2Z0dGpLanJlSmdyS0k1eDQ5?=
 =?utf-8?B?YzZRU1lqUnBSZmtreUFNTnROcWVpMGVKN3ZwTExlUERpV2RKQS9qcEtscWRF?=
 =?utf-8?B?NUREc1VxNHp1ZlhWQTZ3bmNBVTE4YXdQc2tGdHdETDVlVHFFQzV5MWVWaTlj?=
 =?utf-8?B?TWp5YVJyWGRFYXg4QXA4Q0EvTGw1U2RRZHk0RUFNbTdPVUJsQ3FvcitRRGVE?=
 =?utf-8?B?ZCt3ZVZNelZMTXpxdGppTk9Cb3pRZit1dDJYd3NPRVFFZE5jbFp1RkpESjVJ?=
 =?utf-8?B?b1cwQmRSd1h0dU41TnhDOHBqbzlSRmJMV3dVRjFjcERHMk1aQUlZV3p6aEpq?=
 =?utf-8?Q?TjvFVDZE9DdpJrhY=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <9EE8BC8A91B7F94A90D631071C31E2F5@GBRP265.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: cOb7SiFugpcUOOnWNSKwlo7JyyPxRPohjCTdwawfdlhlewKfBDC19necixuVfoqX0Exc2WQ627Jxn05YJQkx33Q0oSIotG5n96BXoCAvQwfkILdW49ZFfKyea/c5FpEbQUogm19mhGwiJmTosqf0f+F3dee0PFmoPE+Bo+Ia+m7Q5OYk1zxCq8LKmGg9SOFXJp3Jcf1uJnUBhOMLCB6crtrK8HwBgI7M9DA7CameF2fuLEQMBjt4YvEPCxzPk1osktQmhU5tsxCXofEkgSuOQ+jbbqTK9bTE9dibMSaAGKRnskDbFhDOoEoGNh5/xdj4nqG41QaxAkXgKJa6R/dgYg==
X-OriginatorOrg: imgtec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: a1caa13b-39e9-4e79-84bb-08df57809fe7
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 12:16:45.9929 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0d5fd8bb-e8c2-4e0a-8dd5-2c264f7140fe
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 7LR8grB7erW0vOH0aHww8jFXeGUGRuj9nse58Y/v8UdSjkkPo3hftgKabwSjzK6XyZTQmYbpCE6YYXWQRdwiC2WJ+/Niv8G2KGZkIyFbaKg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LOVP265MB8659
X-Proofpoint-GUID: GWrsCUKAYq36wTnZYEkSoSidbO4_3Eim
X-Proofpoint-ORIG-GUID: GWrsCUKAYq36wTnZYEkSoSidbO4_3Eim
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0OCBTYWx0ZWRfXykJHJUdVVrZH
 juyfuyXtwq89LP8XEnJoIlKlij9TECuZK4trFHUIVq2UwG+glfHPetvqBuH5o7YN0+VDjA7UmuR
 VqQz3tZzl9LnDhAtpgaBn1CN/KAeHrNLORRXKk32k7sS1lMkviqejR2i9s/NrzgKbSoOdEeSfp5
 satk8bOZY87D1GmV7Ql/mDW1d6kMrSCbDpXH/HQs648GxmxIKdTU1HGuiU3F6GKuBvpx05zmsN+
 or5R+etZTbgNkFy6u5tt5y8Ngq1Fvq7vp1mkM3dwf+In1bc1dfGyzCSzgGe9BpFcqxPCaRnbNcW
 P10usM98BK53yRKkw7eXTF6ijIJddU2zZGbjFpCtLN19Ngf8abheo9WSO3Xx6LQdCnyJdT+7CF1
 k2qi4i0APDm1papxFjD2Zt/qXCmNjkr/MK/nKN6e+kW0FQdp7LXYjhS/WmmUM7qZdGCTVBWS/a0
 RcmQ+17MrWq4+eg8pyA==
X-Authority-Analysis: v=2.4 cv=G6uJgNk5 c=1 sm=1 tr=0 ts=6b1be9b4 cx=c_pps
 a=81Yf6olBxobXKiR6zWkFJA==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=NgoYpvdbvlAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22 a=qwdJVcx-AAAA:20
 a=VwQbUJbxAAAA:8 a=yC-0_ovQAAAA:8 a=ddXX6SxIgQELkqLkTFIA:9 a=QEXdDO2ut3YA:10
 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0OCBTYWx0ZWRfXyG+dluHRIeli
 F2zfYasgymDatqXbzDaM+VeiW4YEtw7PkotKlonF3fF7fvsEl6/Ijz7mUu9BQn5WvFNDwh5Jdar
 FH2hAXsiLmmXqB5czHfyZ4KdALW4OGE=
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgR2VlcnQsDQoNCk9uIFRodSwgMjAyNi0wOS0xMCBhdCAxMDoxOSArMDIwMCwgR2VlcnQgVXl0
dGVyaG9ldmVuIHdyb3RlOg0KPiBBZGQgYSBkZXZpY2Ugbm9kZSBmb3IgdGhlIEltYWdpbmF0aW9u
IFRlY2hub2xvZ2llcyBJTUcgQlhTLTQtNjQgR1BVLg0KPiANCj4gU2lnbmVkLW9mZi1ieTogR2Vl
cnQgVXl0dGVyaG9ldmVuIDxnZWVydCtyZW5lc2FzQGdsaWRlci5iZT4NCj4gLS0tDQo+IFRJIEsz
IEo3MjFzMiB1c2VzIHRoZSBzYW1lIEdQVSwgYW5kIGZpcm13YXJlIGlzIGF2YWlsYWJsZSBpbiB1
cHN0cmVhbQ0KPiBsaW51eC1maXJtd2FyZS4gIFRoZSBmaXJtd2FyZSBpcyBsb2FkZWQsIGJ1dCBm
YWlscyB0byBib290Og0KPiANCj4gICAgIHBvd2VydnIgZmQwMDAwMDAuZ3B1OiBbZHJtXSBsb2Fk
ZWQgZmlybXdhcmUgcG93ZXJ2ci9yb2d1ZV8zNi41My4xMDQuNzk2X3YxLmZ3DQo+ICAgICBwb3dl
cnZyIGZkMDAwMDAwLmdwdTogW2RybV0gRlcgdmVyc2lvbiB2MS4xIChidWlsZCA2OTc2NzAyIE9T
KQ0KPiAgICAgcG93ZXJ2ciBmZDAwMDAwMC5ncHU6IFtkcm1dICpFUlJPUiogRmlybXdhcmUgZmFp
bGVkIHRvIGJvb3QNCg0KU29ycnkgaXQgdG9vayBhIHdoaWxlIHRvIGNvbWUgYmFjayB0byB0aGlz
IG9uZS4gVGhlIERESyBwb3J0IGZvciB0aGlzIHBsYXRmb3JtDQp1c2VkIGJ5IFlvY3RvIChbMV0p
IGRvZXMgdGhlIGVxdWl2YWxlbnQgb2YgYWRkaW5nIHRoaXMgdG8NCnJvZ3VlX2F4aV9hY2VfbGlz
dF9pbml0KCkgKHR5cG8gaW4gZnVuY3Rpb24gbmFtZSksIHRoYXQgZ2V0cyB0aGUgR1BVIHdvcmtp
bmc6DQoNCiAgICByZWdfdmFsIHw9DQogICAgICAgIFJPR1VFX0NSX0FYSV9BQ0VfTElURV9DT05G
SUdVUkFUSU9OX0RJU0FCTEVfQ09IRVJFTlRfV1JJVEVfRU4gfA0KICAgICAgICBST0dVRV9DUl9B
WElfQUNFX0xJVEVfQ09ORklHVVJBVElPTl9ESVNBQkxFX0NPSEVSRU5UX1JFQURfRU47DQoNClRo
ZSBHUFUgcmVnaXN0ZXIgaGFzIGEgc2ltaWxhciBiaXQgZm9yIFdSSVRFTElORVVOSVFVRSB0aGF0
IGlzIG5vdCBzZXQsIHBsdXMgYQ0KY291cGxlIGZpZWxkcyBmb3IgQXhDQUNIRV9OT05fU05PT1BJ
TkcgdGhhdCBhcmUgaW5zdGVhZCBzZXQgaW4gdGhlIERESyBwb3J0IGJ1dA0KdGhhdCBkb24ndCBz
ZWVtIHRvIG1hdHRlciAoPykuDQoNCk5vdywgdGhlIGRldmljZSB0cmVlIHJlcG9ydHMgZG1hLW5v
bmNvaGVyZW50IGZvciB0aGUgR1BVLCB3aGljaCB0aGUgZHJpdmVyDQp0cmFuc2xhdGVzIHRvIHVu
Y2FjaGVkIHdyaXRlY29tYmluZSBDUFUgbWFwcGluZ3MuDQoNCklzIHRoaXMgY29tYmluYXRpb24s
IHVuY2FjaGVkIHdjICsgQVhJIGNvaGVyZW50IGFjY2Vzc2VzIGRpc2FibGVkLCB3aGF0IHlvdQ0K
d291bGQgZXhwZWN0IGhlcmU/IElzIHRoZSBzZWNvbmQgcGFydCBkdWUgdG8gc29tZSBub24tc3Rh
bmRhcmQgb3IgY3VzdG9tDQppbnRlZ3JhdGlvbiBvZiBBQ0UgTGl0ZSwgZ2l2ZW4gdGhhdCBvdGhl
ciBwbGF0Zm9ybXMgZG9uJ3Qgc2VlbSB0byBuZWVkIGl0Pw0KDQo+IC0tLQ0KPiAgYXJjaC9hcm02
NC9ib290L2R0cy9yZW5lc2FzL3I4YTc3OWgwLmR0c2kgfCAyMSArKysrKysrKysrKysrKysrKysr
KysNCj4gIDEgZmlsZSBjaGFuZ2VkLCAyMSBpbnNlcnRpb25zKCspDQo+IA0KPiBkaWZmIC0tZ2l0
IGEvYXJjaC9hcm02NC9ib290L2R0cy9yZW5lc2FzL3I4YTc3OWgwLmR0c2kgYi9hcmNoL2FybTY0
L2Jvb3QvZHRzL3JlbmVzYXMvcjhhNzc5aDAuZHRzaQ0KPiBpbmRleCAwYzljYTBmOTBiYWRjMDk2
Li5hYzY2NjU1NjhiZDgzYTEyIDEwMDY0NA0KPiAtLS0gYS9hcmNoL2FybTY0L2Jvb3QvZHRzL3Jl
bmVzYXMvcjhhNzc5aDAuZHRzaQ0KPiArKysgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL3JlbmVzYXMv
cjhhNzc5aDAuZHRzaQ0KPiBAQCAtMTg3Myw2ICsxODczLDI3IEBAIGl0czogbXNpLWNvbnRyb2xs
ZXJANDAwMDAgew0KPiAgCQkJfTsNCj4gIAkJfTsNCj4gIA0KPiArCQlnc3g6IGdwdUBmZDAwMDAw
MCB7DQo+ICsJCQljb21wYXRpYmxlID0gInJlbmVzYXMscjhhNzc5aDAtZ3B1IiwNCj4gKwkJCQkg
ICAgICJpbWcsaW1nLWJ4cy00LTY0IiwgImltZyxpbWctcm9ndWUiOw0KPiArCQkJcmVnID0gPDAg
MHhmZDAwMDAwMCAwIDB4ODAwMDAwPjsNCj4gKwkJCWludGVycnVwdHMgPSA8R0lDX1NQSSA0NjQg
SVJRX1RZUEVfTEVWRUxfSElHSD4sDQo+ICsJCQkJICAgICA8R0lDX1NQSSA0NjUgSVJRX1RZUEVf
TEVWRUxfSElHSD4sDQo+ICsJCQkJICAgICA8R0lDX1NQSSA0NjYgSVJRX1RZUEVfTEVWRUxfSElH
SD4sDQo+ICsJCQkJICAgICA8R0lDX1NQSSA0NjcgSVJRX1RZUEVfTEVWRUxfSElHSD4sDQo+ICsJ
CQkJICAgICA8R0lDX1NQSSA0NjggSVJRX1RZUEVfTEVWRUxfSElHSD4sDQo+ICsJCQkJICAgICA8
R0lDX1NQSSA0NjkgSVJRX1RZUEVfTEVWRUxfSElHSD4sDQo+ICsJCQkJICAgICA8R0lDX1NQSSA0
NzAgSVJRX1RZUEVfTEVWRUxfSElHSD4sDQo+ICsJCQkJICAgICA8R0lDX1NQSSA0NzEgSVJRX1RZ
UEVfTEVWRUxfSElHSD47DQo+ICsJCQljbG9ja3MgPSA8JmNwZyBDUEdfTU9EIDA+Ow0KDQpEVEIg
Y2hlY2sgcGFzc2VzIGJ1dCB5b3UgbWlnaHQgc3RpbGwgd2FudCBzb21ldGhpbmcgbGlrZSBbMl0g
Zm9yIHI4YTc3OWgwPw0KDQpbMV0NCmh0dHBzOi8vZ2l0aHViLmNvbS9yZW5lc2FzLXJjYXIvcmNh
ci1nZngvYmxvYi9WNE14L3YxLjAuMC9nZnhkcnYvR1NYX0tNX1Y0TS50YXIuYnoyDQpbMl0gaHR0
cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsLzg3OHE1MnZ1NHEud2wta3VuaW5vcmkubW9yaW1vdG8u
Z3hAcmVuZXNhcy5jb20vDQoNClRoYW5rcywNCkFsZXNzaW8NCg0KPiArCQkJY2xvY2stbmFtZXMg
PSAiY29yZSI7DQo+ICsJCQlwb3dlci1kb21haW5zID0gPCZzeXNjIFI4QTc3OUgwX1BEX0EzM0RH
QT4sDQo+ICsJCQkJCTwmc3lzYyBSOEE3NzlIMF9QRF9BMjNER0I+Ow0KPiArCQkJcG93ZXItZG9t
YWluLW5hbWVzID0gImEiLCAiYiI7DQo+ICsJCQlyZXNldHMgPSA8JmNwZyAwPjsNCj4gKwkJCXN0
YXR1cyA9ICJkaXNhYmxlZCI7DQo+ICsJCX07DQo+ICsNCj4gIAkJY3NpNDA6IGNzaTJAZmU1MDAw
MDAgew0KPiAgCQkJY29tcGF0aWJsZSA9ICJyZW5lc2FzLHI4YTc3OWgwLWNzaTIiOw0KPiAgCQkJ
cmVnID0gPDAgMHhmZTUwMDAwMCAwIDB4NDAwMDA+Ow0KDQo=
