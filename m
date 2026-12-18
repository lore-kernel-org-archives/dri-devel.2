Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2935B60A2601
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:47:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=VtHS8RD8;
	dkim=pass (1024-bit key) header.d=IMGTecCRM.onmicrosoft.com header.i=@IMGTecCRM.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-IMGTecCRM-onmicrosoft-com header.b=JrJVxYgh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 828C71138C6;
	Fri, 18 Dec 2026 16:47:26 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DAF401138C9;
 Fri, 18 Dec 2026 16:47:14 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BIEMmKw439798; Fri, 18 Dec 2026 16:47:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 dk201812; bh=ZGbFnH/BWgmtPg53x8x9N9QLbM7ToGH+uCEz91dRY+E=; b=VtH
 S8RD84AUDdPRFmmnMOPDswWLAKkonpPw23ehIJdWJi1f2Vb/cy1G0CT00/nnXTG6
 NWzYufMoA2dwkl1Jo6g8ZWWmMqPxm/q9Hv7yjizOqMLo6U7FWvECkujqHctZzJV9
 By0Y7aeoz7R6SLZYYNfEKTiHd0OSg5RVWV8ngCuaPpQCkxRrWyJvEzoasmmzmqpS
 Rz+QguDzAqJPJUAjZQazMZyFYtNbaTIUXpY9G1r7lKYDarr1J2SwaZTQNsdIJ7YF
 VX33akACGHSI6LRJP3PnDhNPpuKOUFVSnGKZMaimstGjL9o6PFuPLYKIuRXMWNkm
 6/b3Xzl7Mb0E6dP6F+g==
Received: from cwxp265cu008.outbound.protection.outlook.com
 (mail-ukwestazon11020131.outbound.protection.outlook.com [52.101.195.131])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jgwdwn8jc-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT
 key_exchange=secp256r1); Fri, 18 Dec 2026 16:47:07 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JFj1SH3qkkI1slf+1qKb2JYSnKy1ceRYbXpKZgQFnfrfuJmeT7geVgvF3nVNMvxyv92BlGE6qFPveYnZzEqqV65lvJGnooQvz44KR6FezvCVjLGPs1mj+S1eDzG4LtemsWtKiR5QaLr9LweHC1d+Q4ewbCevEls12JM4yZkhVGK14V1IRfDX819720Z9Px7HJe+msxuNCiSP1+6J2fMEIUi5SXjj0uYeuYRSVOkLKMcMmg23mhnAB8mqrMCYkWXBdyQX296IfxEpWW6yfuHzdyIcZ/pTlGaCvYKmH1H9O4GRprqML14bF3wVkvF2tEkH6YFmZd69FZ284d2MPOXs6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZGbFnH/BWgmtPg53x8x9N9QLbM7ToGH+uCEz91dRY+E=;
 b=xRe7ehaUiY4iGCBIo08F/azJc6cUbPSo/X2c5juX0KOekY0fe0MAQASRNKP0P+lOBG58czIvzTpR8dIyIU5iDMWs9otdjFhLHUDu9r1T83ZBblBMrpEvd8NpRWXJ+3FhqcbOfflnxkHIp11ofncsTSawsFFK+xsfQR+iZnViXQDw0BjYzpd6OJNkbtn3wRfxvQOnZgAHzhkPv88pGBfGjoHjJrRL4i5K6ciS6nJwcopI93KzOiPo7K6JUzU3SoTy9ujDuI/T4lJ98TuoSosLY1mdy9knFB26dWlXH9rFv7v3wuQ/GghaNoj4I9TgaFONjoaUuKabsOJ1vA4srGG4yg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=imgtec.com; dmarc=pass action=none header.from=imgtec.com;
 dkim=pass header.d=imgtec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=IMGTecCRM.onmicrosoft.com; s=selector2-IMGTecCRM-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZGbFnH/BWgmtPg53x8x9N9QLbM7ToGH+uCEz91dRY+E=;
 b=JrJVxYghLn3QNVJyOJ+7sfzSo5ffCmUSBDvavOyFFiagNt/kNi+hchbKHmiVzFw4NMGA8cwMPRZarSI0Sk/M+uW5Y8riCUO0CphiwLebeLmneW4+kF88CHbA289NYaNgYcdixt5HvdwNBI5m/gnwb/dzSOq2DLGB2Mr0GhtnV9s=
Received: from CWLP265MB7087.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1fc::8)
 by CWLP265MB1763.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:5e::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.7; Fri, 18 Dec
 2026 16:47:05 +0000
Received: from CWLP265MB7087.GBRP265.PROD.OUTLOOK.COM
 ([fe80::a05d:838f:e345:fae4]) by CWLP265MB7087.GBRP265.PROD.OUTLOOK.COM
 ([fe80::a05d:838f:e345:fae4%5]) with mapi id 15.21.0755.006; Fri, 18 Dec 2026
 16:47:05 +0000
From: Alessio Belle <Alessio.Belle@imgtec.com>
To: "ipedrosa@redhat.com" <ipedrosa@redhat.com>
CC: Luigi Santivetti <Luigi.Santivetti@imgtec.com>, "tzimmermann@suse.de"
 <tzimmermann@suse.de>, "imagination@lists.freedesktop.org"
 <imagination@lists.freedesktop.org>, "simona@ffwll.ch" <simona@ffwll.ch>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "airlied@gmail.com" <airlied@gmail.com>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "maarten.lankhorst@linux.intel.com"
 <maarten.lankhorst@linux.intel.com>, "mripard@kernel.org"
 <mripard@kernel.org>
Subject: Re: [PATCH] drm/imagination: Add IMG BXE-2-32 as EXPERIMENTAL
Thread-Topic: [PATCH] drm/imagination: Add IMG BXE-2-32 as EXPERIMENTAL
Thread-Index: AQHdjw9q/VM1Ve8Z2UOrhDOOSLfVgg==
Date: Fri, 18 Dec 2026 16:47:05 +0000
Message-ID: <c5d7c6afa023890223d8d2d3f7a4569ba8d85861.camel@imgtec.com>
References: <20261218-b4-powervr-rogue-experimental-v1-1-9139831c19e9@redhat.com>
In-Reply-To: <20261218-b4-powervr-rogue-experimental-v1-1-9139831c19e9@redhat.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=imgtec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CWLP265MB7087:EE_|CWLP265MB1763:EE_
x-ms-office365-filtering-correlation-id: 97e860ac-1715-4849-1226-08df5d268c90
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|56012099006|6133799003|261009223027099003|38070700021|18002099003|22082099003|261102123227099003|261022075727099003|261022115727099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info: 4gZyhDfU+CGwxyq2dkhB3k0paXqsPFy6JH7xvbjoG5qOFqnmR/IFJQ/wpHCcxTwxz6iEI6WjzCecIDQmlQ2dFtMDRaDIhO/teQ2MeyEsTOFswT6ucndFXgEzOlNZl6nbBdS0ZUYKdt/qpb06HEQpCUe+C+jcOkidiYjsOXYDxYCKgJ8ag+apBnxPTBUB+x8SEa3HoukL/Z1gSwrLHevTlAwmlyL3+dqETZ9OMVo3n/feORx28iUYoIsqbFmqlwnIS6OFOcx0Is0NCAut9ujYm0GUW6EgCIJnXXhh7y3cnSqA9g2TyF4n7rqUof+0XoenzbivSdzquUFtNU4OI7CfVCbUfBMch/+5op+Q3FP7ihN2ANZOQfktzPG57q3hNdrhZrt8Qih4ORwZn13w1jrbMxk4plyu6iR0AFITaa5A2MEV74kH/Oe4afNCvA90l7KlQcM2iIml4IPDJNYvW/agjJkohwNbzY1tpmzSvq8odX6ce4i90szl++mfnjqMZouGANPeEyFUfm4tvzLn8r63VdefIm2ewldO2pEuT0Ox7cZlxVWSr/VmXzJahPBapWQ0WYz4d3WkW+CZEW1kdirwj0G0MPEYDeSqXSjdjJEixTBpfHwBLp8mDyKBcZil0r21PHdaetfD4Ct+M64as7ksHyHfUID7wV2I2TW0/oeZzzDtib9LcN4ySHCOrfunqWjKn8a86FblR1QzFRGWrHcByRUkTJLUwYoQ5FgHiw18ECk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CWLP265MB7087.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(56012099006)(6133799003)(261009223027099003)(38070700021)(18002099003)(22082099003)(261102123227099003)(261022075727099003)(261022115727099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VXU0NG1QZGVTWHZtNmRVUldCM1lIbDJFMjQxUm9VY0dIeFBtVUVhRTZwTWYx?=
 =?utf-8?B?enMwcDhNTzZMVnRUd1REYzFDTGtmMDJ5aURNRlVqWHNDMFQySVVwWDR6TGRs?=
 =?utf-8?B?UTBtMUx3bXc1N01ZVUhacm9UNThYb2JyZFErUXJ6VFBndHh1MXBJRGFQa0NE?=
 =?utf-8?B?ZjJqeVRwMzR1aEExYlJSbE45UkxvdmRvUnQ3VVVTUFVnUysvSmlEVUcvZ1JJ?=
 =?utf-8?B?MjV4anBEeVJRbGVkYW9VT0x1dkpPaEl6K0dRc0QvZ2ZubllhMVVVS1RrZVFk?=
 =?utf-8?B?VjRzWW9KbnRSNUZZN3lOL0o0WTRCNXQxTTZ5MjFrVGVMRDVZa0tpYnQrZi9S?=
 =?utf-8?B?YTlPU2RzRlJkUXlHV3Erd0VxK05EenB3STJwcXlrUzhUVHlBQmdyRkhFdmdH?=
 =?utf-8?B?UTNjV3QvU2FBYXdoeU5OZlE5ZGNNT0gwN3o5OTlPem1JNndwZk5IOFlsZGxE?=
 =?utf-8?B?VXYzTlFUcnFkMXRxbmJKL2w1U2NuVTJ2b05NcXBYQ2dQdDBybmd0ZHhZMjhP?=
 =?utf-8?B?OUJPbWJUbFpDSEM5dFk5aS93bmhPdzZaRExEQ2FXTkpYcnl5cHFNenFwa0dI?=
 =?utf-8?B?cXpqSWRQZUQvOWxhTTVHa3hUVkMxaHV4b3Vsdi9VL2ZSTi9rM05YSjRETmdU?=
 =?utf-8?B?bllJc2hPdlVmVjU2QkJPLzZGT2Q1RG4yLy9vQWkvZlAyL0I5dUZsQk9WZVVr?=
 =?utf-8?B?Qmg1THFCN1RkOEZ6eHdlckhSanpMOVlCNFlyc0NkalUvYWYrSGE3QitHeUFD?=
 =?utf-8?B?N1ZlVXNucTBCbjE0emwrVUJKMDJ3TzMyVy9XcVd5RHZhUThKS1pzV0JFOGNI?=
 =?utf-8?B?NjhJQnRRTWVBbXpGUWV6ZEk0Y25FQjRpL0hxRno0cjgwVFVrV2JaUUxDanZu?=
 =?utf-8?B?eSthUjJnTWM2bjNYUUdjVWZZcGkzN0s5Z3NlMmE0QmhSMW1wblE5YW1lc1FK?=
 =?utf-8?B?Tno1NXkwQXdqM000azNpczdhVjhqV1Z3WTNLUVJmSExRM0pGY2djTmpaU2xN?=
 =?utf-8?B?Vnc4bUFjenRKMTlGSVNGWWdBV0JydGR0OC93N1VQOUI1djNuRFg1djVYTCtO?=
 =?utf-8?B?dkhLWFJoSUtFanVPbFFJOEMwei9mdi83QTJ5Zk9uN0czMm5BN1hsQ25iakNx?=
 =?utf-8?B?OEZ3KzVuSHNnbC9kd2VuZnU3UjgxWXVSbDJlRFdtalJZb2tvem1HQUlURmRX?=
 =?utf-8?B?amNxcDVhQ2I3cDlCcFZBcXVqQjJ4Yk0zT1ZuTzlHa0tKdVlHQ0FjZVova2I5?=
 =?utf-8?B?cFhwRDNIWEV2c1pJdDUxTjdscTQ2WGdnTVoxMnorazZ6SjJnclpOT2NtblVm?=
 =?utf-8?B?N3E3L3hGM2FYVlgyZGtQWG5zYWJES3NpNHF3Yk9KRG1mRFVhcThycnVCYUZs?=
 =?utf-8?B?czF3WkNTc1JsZGFuZ2s3akNGMUJWaHJkUy8xZFlBYTdObTQ3K2NqQ01sUVY3?=
 =?utf-8?B?MlZEV1pObmxKV210Q2Q0OVh6a1lBMVdSTFp0QlV0czZmenpqMU9UbC93bm5Z?=
 =?utf-8?B?NEd1SjRDSjNheXJ6dnNZOWs1TitvaWZPa1p5cGh3R09nK2RFdERtTkI4Wk5G?=
 =?utf-8?B?U0NPNnZXSGpJa2FGNEFXSmhhOUV2WWFvV09JN2hGWlp6V00vOGdIOHZ4WEQ4?=
 =?utf-8?B?TmxUT2thcE9GU05qMzNBMDJvaksxOVkyVWF5RmNnai9WSmtkU1NPN1lJMXZB?=
 =?utf-8?B?RnA0eVJQUDdLbGpNU0VVc1ZVY2pmK2R5QWdzUmR0TmtnTVl0M3hRRGpZTFBV?=
 =?utf-8?B?N2o0Q1hyWVFXdWFGcnRmUFFRTit5aThvNHlFSmthRGJGNlUxb2pmemkrVlVG?=
 =?utf-8?B?RldrVkhkdFlCZmdlOXAybFV4ZTZSUk9jc3FkYUp5Q2JQdm42OUFVbjdnUlZX?=
 =?utf-8?B?aHV1c1dyL2xNenhlSzJBcVhuMzVOUEF3aG5NeXdBOGh5MmJ5YjRhYVRRUElv?=
 =?utf-8?B?ZWljUzBnbjlNaUJZTUxuYzZrTzl1SVd3S0JxRUtqZGtvNzM0WFpWNEdYV3dB?=
 =?utf-8?B?VTVmU245STBBZVVHcm9Cb2haNllLUVBQVE5xK3dWcmIwT090RnBrNzhzVk4z?=
 =?utf-8?B?UVNSdHduMUxrdU1SZzNJd25KZldONDBjTmUyc28zNDRWYWNJUDQ2Zy85aEs4?=
 =?utf-8?B?NDNjUHR3M0RKWDdLNitzRCszZzRhMEE4YzdIWjVxcVlFcjUySSsxN2VPamkr?=
 =?utf-8?B?ZTM5WWdUT0FsamJTY2dMQmhIKzJKU3k2Q3hSZEk5aHpYNWhWQUpFVExxL1Zo?=
 =?utf-8?B?TW9RVWliaGtEMUkreXdNZXZLYmMySmdsbVVTay9ZZEwrOExnQjFRV0ZKK0NC?=
 =?utf-8?B?U2VUNXFIeTZXeU5WeWNpb01zNzNqNE9EblRGR2FleGZpN2N5NDQ2cWlZbWR1?=
 =?utf-8?Q?/O0XUPoA+zKUeqp4=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <610D298AB3A83840BDF62D8449DE5B01@GBRP265.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: L+1Tg2hyLSeZ24PEpPwt6NKKJJRLoHOvn0Ukxwk59kBfoEg5dSN1tf/YBDJRvCqo035iZLEnD7ZJyje/FGX1JNHPB7rq3iMNlPm3Etr2YQM7uQOmexCh+dYQbVUpBxOTAPadfU+FUeElWt4/drE5BIsUyd7NCqkOpLB3hXOZl8yOoToCyvmOtkvvgmxuRG+Wl1UZWOHX2y222Gj37sEljyzu4ipQMx5O+Qp62eEcx7x/Cc4YvlIOgiHgbueOw/BeF7ImlGX4VcdT3QaZ9subokvS8wbmcIRY4mEIHGcfQSBiq3mlyUagsPO00wmcFduc8DSosjwx9fn+qy2s7sYCXA==
X-OriginatorOrg: imgtec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB7087.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 97e860ac-1715-4849-1226-08df5d268c90
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 16:47:05.7768 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0d5fd8bb-e8c2-4e0a-8dd5-2c264f7140fe
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: SNSXJKynLFc4yQM0yD5NKkYkIOvpUWqRLp8DHcCsCCOim+aS7mP5w+02jjv97E6TjiwB1W06pLexi/T3DC0Etk5GrPVmI9z5JzMTnwtQbQo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWLP265MB1763
X-Authority-Analysis: v=2.4 cv=W6+txhWk c=1 sm=1 tr=0 ts=6b25638b cx=c_pps
 a=C0xheSe4SKwE09bUeaQ0kA==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=NgoYpvdbvlAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22 a=20KFwNOVAAAA:8
 a=r_1tXGB3AAAA:8 a=srn2xXjojYwkMwsG2J8A:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-ORIG-GUID: ws-cB0DNbe_W1i8OKV8MXn4EOjyide08
X-Proofpoint-GUID: ws-cB0DNbe_W1i8OKV8MXn4EOjyide08
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2NiBTYWx0ZWRfX+0uvSoKEUppv
 X7q+0NIJ6wwpqwe7CiErifx7+uSXcPX4mVmLmyNomX+RXXBaf3qRZGg1HYVYzxlPgnhvhCfJEPe
 qz5MvDF3b+6Pjja9wJj9XMgZ6f1JkU03mSTGUNUbiccTcrWqLfs65IhVW0c7i3XIXyLXFJQb/Tv
 dBIkJfJyAl/KJcsuPLs7VUn7dmt1siM9Q7nlvj1S8l2OqCx/Qi1irdv6Z2p6byiZLra/2e8UEsn
 IFXbqu2VBr7M6SqDpd85fIYe1tZe3hQSAWz9y+agnlGUJbFnRqQNuv11PbhQzmbSZKJRDTyQiWX
 UOhLaosvODBXhOql14bwiy8Mf/Pdu+6cGdALW8ty/H93fl7edIKKZsx1s83J1gNvLfe4Qx+btMp
 0k91LS/XQCaRJSVemsEVWP9OlIV3Xjz02G3nS4njw2uky8rIj7diFvHkiLZtvasIYl0fTLpdapt
 w6y9OTeQQrGXL2IOnmw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2NiBTYWx0ZWRfXyBjbOlGtENPR
 ykz8lJ44WSx6gOZksISh1D+par3CE3E8LMBF3Zla9I2hSHyjlvlP3bILMQy9p3irilTHgyCG5In
 y6mcXWVVYBo14utNNhTtAXp/1d0KT2M=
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

T24gRnJpLCAyMDI2LTEyLTE4IGF0IDExOjIzICswMTAwLCBJa2VyIFBlZHJvc2Egd3JvdGU6DQo+
IEFkZCBzdXBwb3J0IGZvciB0aGUgSU1HIEJYRS0yLTMyIChCVk5DIDM2LjI5LjUyLjE4MikgZm91
bmQgaW4NCj4gU3BhY2VtaVQgSzEgU29DcyBhcyBQVlJfR1BVX0VYUEVSSU1FTlRBTC4NCj4gDQo+
IFRoaXMgYWxsb3dzIHRoZSBHUFUgdG8gYmUgcmVjb2duaXplZCBhbmQgdXNlZCB3aGVuIHVzZXJz
IHNldCB0aGUNCj4gZXhwX2h3X3N1cHBvcnQgbW9kdWxlIHBhcmFtZXRlci4NCj4gDQo+IFNpZ25l
ZC1vZmYtYnk6IElrZXIgUGVkcm9zYSA8aXBlZHJvc2FAcmVkaGF0LmNvbT4NCg0KUmV2aWV3ZWQt
Ynk6IEFsZXNzaW8gQmVsbGUgPGFsZXNzaW8uYmVsbGVAaW1ndGVjLmNvbT4NCg0KVGhhbmtzLA0K
QWxlc3Npbw0KDQo+IC0tLQ0KPiBBZGQgc3VwcG9ydCBmb3IgdGhlIElNRyBCWEUtMi0zMiBHUFUg
KEJWTkMgMzYuMjkuNTIuMTgyKSBmb3VuZCBpbg0KPiBTcGFjZW1pVCBLMSBTb0NzIGFzIFBWUl9H
UFVfRVhQRVJJTUVOVEFMLg0KPiANCj4gVGhpcyBwYXRjaCBhZGRzIHRoZSBJTUcgQlhFLTItMzIg
R1BVIHRvIHRoZSBsaXN0IG9mIHJlY29nbml6ZWQgR1BVcyBpbg0KPiB0aGUgUG93ZXJWUiBkcml2
ZXIuIEFzIEVYUEVSSU1FTlRBTCwgaXQgcmVxdWlyZXMgdXNlcnMgdG8gc2V0IHRoZQ0KPiBleHBf
aHdfc3VwcG9ydCBtb2R1bGUgcGFyYW1ldGVyIHRvIGVuYWJsZSBpdC4NCj4gDQo+IEltYWdpbmF0
aW9uIHdpbGwgcHJvbW90ZSB0aGlzIHRvIFNVUFBPUlRFRCBvbmNlIHRoZSBHUFUgaXMgZnVsbHkN
Cj4gdmFsaWRhdGVkLg0KPiAtLS0NCj4gIGRyaXZlcnMvZ3B1L2RybS9pbWFnaW5hdGlvbi9wdnJf
ZGV2aWNlLmMgfCAzICsrKw0KPiAgMSBmaWxlIGNoYW5nZWQsIDMgaW5zZXJ0aW9ucygrKQ0KPiAN
Cj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9pbWFnaW5hdGlvbi9wdnJfZGV2aWNlLmMg
Yi9kcml2ZXJzL2dwdS9kcm0vaW1hZ2luYXRpb24vcHZyX2RldmljZS5jDQo+IGluZGV4IDk5MjUw
OWQ5NWQyOC4uOTE4NmYzZGYxMGM2IDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vaW1h
Z2luYXRpb24vcHZyX2RldmljZS5jDQo+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9pbWFnaW5hdGlv
bi9wdnJfZGV2aWNlLmMNCj4gQEAgLTUzNiw2ICs1MzYsOSBAQCBwdnJfZ3B1X3N1cHBvcnRfbGV2
ZWwoY29uc3Qgc3RydWN0IHB2cl9ncHVfaWQgKmdwdV9pZCkNCj4gIAljYXNlIFBWUl9QQUNLRURf
QlZOQygzNiwgNTMsIDEwNCwgNzk2KToNCj4gIAkJcmV0dXJuIFBWUl9HUFVfU1VQUE9SVEVEOw0K
PiAgDQo+ICsJY2FzZSBQVlJfUEFDS0VEX0JWTkMoMzYsIDI5LCA1MiwgMTgyKToNCj4gKwkJcmV0
dXJuIFBWUl9HUFVfRVhQRVJJTUVOVEFMOw0KPiArDQo+ICAJZGVmYXVsdDoNCj4gIAkJcmV0dXJu
IFBWUl9HUFVfVU5LTk9XTjsNCj4gIAl9DQo+IA0KPiAtLS0NCj4gYmFzZS1jb21taXQ6IDlkMzk1
MTczOWQ3MWU2NzZhMWJlMTQ0ZGY4M2I2ZTNmY2I2ZWY3OGENCj4gY2hhbmdlLWlkOiAyMDI2MTIx
OC1iNC1wb3dlcnZyLXJvZ3VlLWV4cGVyaW1lbnRhbC1kNTEwYjNhZWFiNTQNCj4gDQo+IEJlc3Qg
cmVnYXJkcywNCg0K
