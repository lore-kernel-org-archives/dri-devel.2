Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4FC606A329
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 09:38:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=e0mqqqrK;
	dkim=pass (1024-bit key, unprotected) header.d=IMGTecCRM.onmicrosoft.com header.i=@IMGTecCRM.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-IMGTecCRM-onmicrosoft-com header.b=m7Q6mpx+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 36B3C10E081;
	Tue, 15 Dec 2026 09:38:04 +0000 (UTC)
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com
 [185.132.180.163])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 540FC10FCF5;
 Tue, 15 Dec 2026 09:37:52 +0000 (UTC)
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
 by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BF5duq9036409; Tue, 15 Dec 2026 09:37:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 dk201812; bh=fe2fVG2kso9z8HzlGVP6+qoi74qEnZCluyNueHkGcmw=; b=e0m
 qqqrKy++qsE32/s+E0Jm7h46trey0efuLajv0yu5g3w4UN8GHqU5H2f7JhA3TRSP
 mMXCoK6W3jXpAy2WqQd/hfKrV7px6Q/WSqoE8qd6LIjDhJe9xPE05l9IhW9i69Lv
 vYL6Cg54g9z+JNnA8o0ymXzY+JcTdgbP70DyQGkkH1QOcrhPekJj1nNqexY0bAUq
 PNhSAP5fWy067SEoG/TcsDGjbQa5fyaO/g6fiYBAbkfS41SKikHb6I069hKkankR
 5qlA/WDkIj68xTnzkfCCfKnbei0lzReWlbfRNJfyUSIh5aSkUr/kMFBrLl2oNiaV
 9gy/uZOm/zdJNtwHeaw==
Received: from cwxp265cu010.outbound.protection.outlook.com
 (mail-ukwestazon11022112.outbound.protection.outlook.com [52.101.101.112])
 by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jgy80ah5w-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT
 key_exchange=secp256r1); Tue, 15 Dec 2026 09:37:36 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aj3xh5L0Wo/EYxU4GsZcre0OLYk75D7AjCnZK8DgYfcU341TuDdLlByFqwVBoNmpl7gO2rV0hiP0MbUy5uHnyNpH1rtbZDMrXinBgY7gpjNNlP4jPB6GIX8zV320e7gIpfnCBHcE426CUCF353h+GOgX/pxHqSKM879liDm7s9wWocNGGA6jxB3k33Tv4aShqLBquWgiGQI4PAUyOeEKbC9SXCT5z92U/VEdxeZaYdrcPcQFjOFGOo9C7NT9IsAK7K7b0dQpOjL/eovHBcoqfkQUEUJarqHNZ+JgCO02Xks55+hFZKKsdpAq8OMLnWH2P4HVea27nPo4NNjfSPGrtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fe2fVG2kso9z8HzlGVP6+qoi74qEnZCluyNueHkGcmw=;
 b=xV930zqi/dmMqU1eO1zrL0TpR+b0FJDxcjnIxHcW1H5o2g6Eohn9zWnZayN+gVRtDMb0jS0G8aNmSPPfZcofiHWWz5LkSNYHjWCuJ9n3MMXQPLfkDF+D42t6zuwDcU6peD5wXLA4DOlfAeGC/Btp27zS5A5i/s5Lgwyq658heTLMKT0H523w3jv5LPH5E6OBZ1yg1cvtGCagLxGX3D6ERKeHKyueGWnBJcGuw4FzYDBf+qb93Lvp8M3DeV65Ng+SS2vXyYr1D2pE9K76LKmzDbzT51rvC9VavtF1jYBNx+pGrAm40C642NFTTqYjbtugnrd/cNkQjb9xkh5IY7ebOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=imgtec.com; dmarc=pass action=none header.from=imgtec.com;
 dkim=pass header.d=imgtec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=IMGTecCRM.onmicrosoft.com; s=selector2-IMGTecCRM-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fe2fVG2kso9z8HzlGVP6+qoi74qEnZCluyNueHkGcmw=;
 b=m7Q6mpx+qcGwPzs0uCX0SlrDWb+rl1TKwxIg8Aewtt1ETAocGY/+eqQt0HeMA88ar0eZ23ljxR+a1rVvStg9rEgboUATIchCcRwgnM80020ylShVWEvqCpiDi6xf89FeWAeBE4oZYZbMqp144jzwj8XZhcOpNYtFvLkVs2y4M9w=
Received: from LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:4b5::14)
 by LOVP265MB8919.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:488::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 09:37:33 +0000
Received: from LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM
 ([fe80::6b99:94f7:a14f:a722]) by LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM
 ([fe80::6b99:94f7:a14f:a722%4]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 09:37:32 +0000
From: Brajesh Gupta <Brajesh.Gupta@imgtec.com>
To: Luigi Santivetti <Luigi.Santivetti@imgtec.com>, "tzimmermann@suse.de"
 <tzimmermann@suse.de>, "simona@ffwll.ch" <simona@ffwll.ch>,
 "airlied@gmail.com" <airlied@gmail.com>, Alessio Belle
 <Alessio.Belle@imgtec.com>, "maarten.lankhorst@linux.intel.com"
 <maarten.lankhorst@linux.intel.com>, Alexandru Dadu
 <Alexandru.Dadu@imgtec.com>, "mripard@kernel.org" <mripard@kernel.org>
CC: "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "imagination@lists.freedesktop.org" <imagination@lists.freedesktop.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 0/5] drm/imagination: Use arch-independent names for
 shared firmware defs
Thread-Topic: [PATCH 0/5] drm/imagination: Use arch-independent names for
 shared firmware defs
Thread-Index: AQHdjHfohT2SQq6ozU+mME//0Tin2w==
Date: Tue, 15 Dec 2026 09:37:32 +0000
Message-ID: <d935d98f6ae3a4d07f920a21a58808a7a1df80bf.camel@imgtec.com>
References: <20261209-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v1-0-29dcdbe2042b@imgtec.com>
In-Reply-To: <20261209-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v1-0-29dcdbe2042b@imgtec.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=imgtec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LOCP265MB8661:EE_|LOVP265MB8919:EE_
x-ms-office365-filtering-correlation-id: bc12c50f-6e8c-483c-1d56-08df5a8f0b56
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|56012099006|38070700021|22082099003|18002099003|261102123227099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|261026140227099003|261022115727099003|10067099003|261028144727099003;
x-microsoft-antispam-message-info: YXkurBtGG03UgRhT2+lutpwRzX9/yu9SGXgCbh1+EUG3A7zAI99zcSD6QR96MrRn6lF13mfuUik92C/WEaHQVMzZir8cGrjNmwgjJqPMxcAXyQjkB+vUpdEWatdNKihNrVKdHkNQg+dB+7W2zjainvK2oRBsVfL8xHz0botgf8T6CNtEidf1ulZ5e1gA6srcn32AvaQqYJWCxwR3EfyALP4utTUXqm3l5Mf0YjHA+zmKUj1TiSgpHae0c9i5+SV1Z6B2h0HW6TcBYkdQVQnUiu8k2BuYYZzP4ijng+sY+tPvFdg+PLofu2H3Fibm87lNQzbJDfEwk3B5hsVShhuceiFy+GR0x52E2WruzK0nvyNSsxAJqCOut96EWogAp/y11/vRQ/AVDCriU/NLGWMFDaImrXT+Wy1Hw2bN6m7RQVRHDxdHqYrVIFCHg6YmGo+Blj+J3VnNStiGtaDh7594riJu+FL4X3qQaYpLoXlp4ED1Tn7Q8To/US/yZGnLnEr5fNR1FZtXLy5iwt7QSOgj1csPX3Nqp+YTOjk3XVgySUE1XwuYldNbNFJFrpH0JgM55ak197uvN3NVvAsHBLBfNMa1SQo+NGII9jtiDrAgK07R8P6gkn9WZQHAxxtzfiqiipM13oVd1zv79fELy2SoPL5Km1gIrVALHctfjWUgtcSIWQrR8EqeBAB0HWqpDGVBdCpYCorGewHURNI3oOqTvZ3ywvm+yiTAjPpTu201TWk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(38070700021)(22082099003)(18002099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(261026140227099003)(261022115727099003)(10067099003)(261028144727099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?bTNKbVdrY2tES0hHeEN2QXFCM0g5RWpwRmFSdGpzSVQxMWlzc05CWXZFR1g4?=
 =?utf-8?B?VE5zSVBuZ1IzeDdVdWUzY2VkSktZNEJEVlh3ZzExenY0Y2FlUHJVL0ZmalVL?=
 =?utf-8?B?U09xLzRQT3RWR00vMVdqM0RyVFF6dzdpcHVPaSt4dWdZYzluZDRBS0NieWph?=
 =?utf-8?B?bWMwVWxvdmNQb0o0L0U5b1NTdFdLUFRkSU9hRUdiV2crS08zQ25vVDhiQ1BE?=
 =?utf-8?B?eCtJZDh5R2ZTUk1QNFA1QS9CbDhxejZNK0wraGF3d3lrZktYeTZieS9TR2Rq?=
 =?utf-8?B?TklZMi9OMzlRaWFGbjQ1cWdPZ3RTSDYrdzQyemhOdUJmV3Z5WnFpYmRqM3RH?=
 =?utf-8?B?MHA4Y3NkdVdhWStxOWtMY0J5cFVJTE1PZjdhTVJPNDdSalBzMDBsNHFsamp5?=
 =?utf-8?B?WnZJajJrMTJLQUhFN1dDdnlqRm94eG1Wb3ZYYWRmTEx3N0g4Vzhkai9ZNlho?=
 =?utf-8?B?WWxmUnE5T3lrTXlacWx5ZGxUMUNBZUhUQS9wekMwelhuZmdIUGFNcWRCbE5N?=
 =?utf-8?B?Q0VDWllKZ0E0Y0ZvQjVtTmNTT1dxZkRNdVRWRzVINjlYbkpHdXdoTTlFWDFp?=
 =?utf-8?B?Q2d6N2dQSWE3ZzAya3BLZGYwMU5ldFhBTFFlWWJlb1VVbHlDd0NLakdaY0Ex?=
 =?utf-8?B?R2hDSWtTYWtEeW9pR0h0a3R3Z2VSUjEzaFd1anZSVDg2YWVGaDBLSXZQNm5v?=
 =?utf-8?B?VDl3Nm8zT0o5RTVoUC9pZlAzUjdUWU85T25zckF5UUVPUXhOT21SQjErK3Q0?=
 =?utf-8?B?RDFyWkJpL0J2djZwaVQrczVpV2dtTHpyM0Z1MFlyUjhXc3JZT2NtczhDRTRQ?=
 =?utf-8?B?Q2VWS05laWkycnVhNHc2OVYxN1hsTlEza1d4TUd2emsxVURkNC9TYjBZLzRk?=
 =?utf-8?B?a256TjRDYmZVQ3BHcTNKeFBpZ0VLUDliWis3UFlVK1ZEMW1MeVowN25GbENa?=
 =?utf-8?B?emlKZys3dGhGR1dGMytWWWlSdGJNdW9RblRsTlhNRXBpeE8waGtOeXNPUElk?=
 =?utf-8?B?cmRSNzVKNEEvVUZnUWl5SWtIQmw5VmY0WWhJOVREc2MxQWtzbVA4dFhDTlFI?=
 =?utf-8?B?a0RoaUx4MVk3VVFzaGNsR0dVN1FJb2kwZkUwd29jd0lKdjhGTmdTb1B4ZlBC?=
 =?utf-8?B?MDJ6eGhuYmdQRWZ2cHg0U0V1cXAvcjZqQzdQWkJuQTZRSk5BMTJBWjZWeDM1?=
 =?utf-8?B?dU5kbFYzeUZxaWpNWDlkRVh6Zi9UY2xaOStZcXZ2UlZUc3E5Y1RqQ0wyUXRo?=
 =?utf-8?B?clhyaWhZZmxZbm9QN0tGQnEzbVN6RjVPdGZoOHNZVzhqUEx4VzlwRDM2NHZP?=
 =?utf-8?B?KytYdUFwOE5Rbm5RS05rT3F2elVQY0hHOXRIUi9XNEliVng0V1RIekl2NzJR?=
 =?utf-8?B?NWd0VVRmZUpQVVpqV0hTRVVVM01neThRMnZ0eWZTYXc2cTBnRmx2STRDQWtP?=
 =?utf-8?B?d0xGeWExd3BrVlcrTHJaVkpJQStyQ1RkMVZKZGI2QVBzQzQrejZhR1dGQkdo?=
 =?utf-8?B?RnQ2eE1uUXd4bmlzNEVWcnpVOVc3ZzFzUHlWNG81ODJCNGZvV0oxUHd2K2JK?=
 =?utf-8?B?dVpYMGF0UHQ4SjlhM0hHbXZSK2RkTFJ1K1pWdFpBSDU2VnZGa2ZITVdQdTh6?=
 =?utf-8?B?RGs0T0ZrTGpHRE10TW5YaE56MVJFU3hWdGppZGpOQzY0aWtubVJwRll4aVZh?=
 =?utf-8?B?OEd5ZmtnVzRaYUt5THBNSlJieG5GczJ1NlFkanZ4Z25UaHI5RjRvTDJNTXRX?=
 =?utf-8?B?c0pBRDQwbDZHejhveXV4SGUycEZTeEdQd0VHQ1VMN2FoWk50aWJmVjdRSEEy?=
 =?utf-8?B?STFUKzFlNm5aMmw2UHdHSTdob0FEbjNxQS91NFlEL0FTRjQraERkd3FReElY?=
 =?utf-8?B?VFllbHNYMmxMdHlmVXo0QUllbUJaQVhpSWZHQjZlRm1rVTE4bW8vNUNodTVN?=
 =?utf-8?B?YUUyeUhqT3d2QzFUMUJwWk9ITDRnSGtPazl2U21DMjRIdnU3QUJ1RXdxSDBV?=
 =?utf-8?B?ZFYrMzBCUjYzU2M2OW9MeXJhU1grelJXZ3F2dFBEM0J6WHlSRnE3eUtBRm9B?=
 =?utf-8?B?MDhlaHdtb2tCUE9WMVR6S1NtTVhiZG1NMktXbFB1UUVKL0Y1dkE4SnBkUnpx?=
 =?utf-8?B?VjN3cmZTUnY3SkdiQlhkUVpaRkllbGgwdG52ZnJoeDhCUFBLWm1Mc1hDUFgy?=
 =?utf-8?B?QjJsWnNYa3loU2RBUW04MHE2V3Y4bWhsdWI5ZDBhREl3MnFwN2dBVDZEcFF4?=
 =?utf-8?B?VHdSdkw4WUVIZ1ZPU0plRFBLR0RvdG1LZnFBSyt0VnFreDRIOEZtNWdWcTBY?=
 =?utf-8?B?ZU9OTTNDYnRuS3NMaWtZZXAzYUdOWWFEWmdOajJZMkg0NkN1ZEcvbkMrWVZL?=
 =?utf-8?Q?CHAlInYDmZwk04yw=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <02D1DEDC83E9AC4E9040FADC4827C051@GBRP265.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: hRCX5ux1SB0J3FL8XD1kI8oF/a096fWGS075yjrQoJ873YKjt58GJyRxzcVzYIQtB5U8e3eGnjgLT0Z+uqPezhxmvD6wbn4uYuQjVwemlW3DuaNncSd1bmmU5tIHzJZD1PxWi4vy3cJgz2CBS+NmrQj7K5O9Mt6c9ofzWtfvcEa5qgzDTDie+4ce7KYECiLpM4wQUSi2UEuMrfFdrxpOc+FIoZ6UfgAyJypYg1jjuaJAQ6zo5M8YP9iHwIPdN586T0bfZfIaX9Nr164j3SF7i7jdnT5InQ6Rz9YbPX4xyNCBa3AYhQEcS1PiK3FW4sbX6/VXtcWUS6OusT58qdCU4Q==
X-OriginatorOrg: imgtec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: bc12c50f-6e8c-483c-1d56-08df5a8f0b56
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 09:37:32.6097 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0d5fd8bb-e8c2-4e0a-8dd5-2c264f7140fe
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: GQneGx+YbreCa06Upy11AKXS/2X79FcppbgyIudIIP4gge1T2wsXkqhY5wTpbHzuA8tnW4mWZxb100Vz+xpDKIIxgdvvoBMUTvtqMbZA70o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LOVP265MB8919
X-Authority-Analysis: v=2.4 cv=UfLE26SN c=1 sm=1 tr=0 ts=6b210a60 cx=c_pps
 a=Rr5CgEMkGsINQ5T+6TumnQ==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=NgoYpvdbvlAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22 a=r_1tXGB3AAAA:8
 a=SLYIIxkTqpCMgSYCYmwA:9 a=QEXdDO2ut3YA:10 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-GUID: j-vF-k4BjIKwvnKFWFB90spkJiSlQhtB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX79vqQw/M4r6j
 rovowG4nrJjoIIkkLFcO9hnHLIHp1WkEUTbtg0C4ZKC6AScSXVBKcSxFQuzdcsOou3YHADLwyDj
 TU24QIJzLTcreT8WRBTIwpHkoDoT9kLWnXjm1hdtmYwWmmIyUtKi5b13O2vVs7AMFS8hOHKGN7v
 /W8N2TdHf0pSTRGk9ET81nahtO/6l3Q4J3CGXYC8ES2HTztsu5qIgSx83M9K2c3VSjsHzn8PVDI
 LhuGBCXUkwiCPoChwbfwOZIkGBHzER7aDzK3n2WRTXAuRfgB53B6dyQ19sk0hNT9rdoI6ge9yTo
 AhueLx+tSfhN+I7/ahOECdh6sgf29Te2+0a72fz47nNQNkjHo6fqsRe/W0eeTG3pcCPNt5S+btP
 f1E8ksA6vL3gcs80xraJU2ZImLXFKGbt4QXfp7Vt+9Mehah0jy6R6WDkLRuOY0vd0wYmge4NpLi
 1BrpEh3YfUjkYPI+jng==
X-Proofpoint-ORIG-GUID: j-vF-k4BjIKwvnKFWFB90spkJiSlQhtB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX9UvN/ORiReyT
 eltFVOCghfXsO7/SuLoVVYkv22Obwf9xgakWtcxavG4LPDvqo9vkcUqiW6LskMji+WlAAdtwLV0
 iHYXFf7UpjvXnM7zS65GWbA22Q2evkY=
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

T24gV2VkLCAyMDI2LTEyLTA5IGF0IDEwOjMwICswMjAwLCBBbGV4YW5kcnUgRGFkdSB3cm90ZToN
CkhpIERhZHUsDQoNCkZvciB0aGUgc2VyaWVzLA0KDQpSZXZpZXdlZC1ieTogQnJhamVzaCBHdXB0
YSA8YnJhamVzaC5ndXB0YUBpbWd0ZWMuY29tPg0KDQpUaGFua3MsDQpCcmFqZXNoDQoNCj4gVGhp
cyBzZXJpZXMgcmVuYW1lcyB0aGUgZGVmaW5pdGlvbnMgc2hhcmVkIGFjcm9zcyBhcmNoaXRlY3R1
cmVzIHRvIGFuDQo+IGFyY2hpdGVjdHVyZS1pbmRlcGVuZGVudCBmb3JtYXQuIA0KPiANCj4gU2ln
bmVkLW9mZi1ieTogQWxleGFuZHJ1IERhZHUgPGFsZXhhbmRydS5kYWR1QGltZ3RlYy5jb20+DQo+
IC0tLQ0KPiBBbGVzc2lvIEJlbGxlICg0KToNCj4gICAgICAgZHJtL2ltYWdpbmF0aW9uOiBNYWtl
IGNvbW1vbiBmaXJtd2FyZSBpbnRlcmZhY2UgaGVhZGVyIGFyY2gtaW5kZXBlbmRlbnQNCj4gICAg
ICAgZHJtL2ltYWdpbmF0aW9uOiBNYWtlIHJlc2V0IGZyYW1ld29yayBoZWFkZXIgYXJjaC1pbmRl
cGVuZGVudA0KPiAgICAgICBkcm0vaW1hZ2luYXRpb246IE1ha2UgZmlybXdhcmUgbG9nZ2luZyBp
bnRlcmZhY2UgaGVhZGVyIGFyY2gtaW5kZXBlbmRlbnQNCj4gICAgICAgZHJtL2ltYWdpbmF0aW9u
OiBEcm9wIHJlbWFpbmluZyBSb2d1ZSBwcmVmaXhlcyBmcm9tIGZpcm13YXJlIGRlZmluZXMNCj4g
DQo+IEFsZXhhbmRydSBEYWR1ICgxKToNCj4gICAgICAgZHJtL2ltYWdpbmF0aW9uOiBwdnJfcm9n
dWVfZndpZl9kZXZfaW5mby5oIHJlbmFtZSB0byBiZSBtb3JlIGdlbmVyaWMNCj4gDQo+ICBkcml2
ZXJzL2dwdS9kcm0vaW1hZ2luYXRpb24vcHZyX2NjYi5jICAgICAgICAgICAgICB8ICAgIDQgKy0N
Cj4gIGRyaXZlcnMvZ3B1L2RybS9pbWFnaW5hdGlvbi9wdnJfY29udGV4dC5jICAgICAgICAgIHwg
ICAgNCArLQ0KPiAgZHJpdmVycy9ncHUvZHJtL2ltYWdpbmF0aW9uL3B2cl9kZXZpY2VfaW5mby5j
ICAgICAgfCAgICAyICstDQo+ICBkcml2ZXJzL2dwdS9kcm0vaW1hZ2luYXRpb24vcHZyX2Z3LmMg
ICAgICAgICAgICAgICB8ICAgNDIgKy0NCj4gIGRyaXZlcnMvZ3B1L2RybS9pbWFnaW5hdGlvbi9w
dnJfZncuaCAgICAgICAgICAgICAgIHwgICAgNyArLQ0KPiAgZHJpdmVycy9ncHUvZHJtL2ltYWdp
bmF0aW9uL3B2cl9md190cmFjZS5jICAgICAgICAgfCAgIDI4ICstDQo+ICAuLi4ve3B2cl9yb2d1
ZV9md2lmX2NvbW1vbi5oID0+IHB2cl9md2lmX2NvbW1vbi5ofSB8ICAgIDYgKy0NCj4gIC4uLnJf
cm9ndWVfZndpZl9kZXZfaW5mby5oID0+IHB2cl9md2lmX2Rldl9pbmZvLmh9IHwgICAgNiArLQ0K
PiAgLi4uX3Jlc2V0ZnJhbWV3b3JrLmggPT4gcHZyX2Z3aWZfcmVzZXRmcmFtZXdvcmsuaH0gfCAg
IDE2ICstDQo+ICAuLi4ve3B2cl9yb2d1ZV9md2lmX3NmLmggPT4gcHZyX2Z3aWZfc2YuaH0gICAg
ICAgICB8IDE2MTggKysrKysrKysrKy0tLS0tLS0tLS0NCj4gIGRyaXZlcnMvZ3B1L2RybS9pbWFn
aW5hdGlvbi9wdnJfcm9ndWVfZndpZi5oICAgICAgIHwgICAgMiArLQ0KPiAgLi4uL2dwdS9kcm0v
aW1hZ2luYXRpb24vcHZyX3JvZ3VlX2hlYXBfY29uZmlnLmggICAgfCAgICAyICstDQo+ICBkcml2
ZXJzL2dwdS9kcm0vaW1hZ2luYXRpb24vcHZyX3ZtX21pcHMuYyAgICAgICAgICB8ICAgIDggKy0N
Cj4gIDEzIGZpbGVzIGNoYW5nZWQsIDg3MyBpbnNlcnRpb25zKCspLCA4NzIgZGVsZXRpb25zKC0p
DQo+IC0tLQ0KPiBiYXNlLWNvbW1pdDogYzg4MDg0MDI3ZDBlOTIyZGQ5MjViOTZlNWEwZDE4NGJh
MDRhOGY0Mw0KPiBjaGFuZ2UtaWQ6IDIwMjYxMjA5LXByZXAtZGRrb3BzcmMtMjU3NC1kcm9wLXJl
bWFpbmluZy1yb2d1ZS1wcmVmaXhlcy0zZmIyNDk3YmI1M2YNCj4gDQo+IEJlc3QgcmVnYXJkcywN
Cj4gLS0gIA0KPiBBbGV4YW5kcnUgRGFkdSA8YWxleGFuZHJ1LmRhZHVAaW1ndGVjLmNvbT4NCj4g
DQoNCg==
