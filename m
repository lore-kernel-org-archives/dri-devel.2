Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BAC0606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:22:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=cODw6cwz;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=SRH+d4DG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7C7AA10E161;
	Mon,  7 Dec 2026 12:22:20 +0000 (UTC)
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com
 [148.163.154.28])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5F37910F2F6
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 12:22:08 +0000 (UTC)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
 by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7AQVfn101183; Mon, 7 Dec 2026 06:21:51 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=VeQS8PsnAvntvmPBtQpz5Rmau0yU+pWDTzHnfA8YO
 Qw=; b=cODw6cwz64ub/G7uh+KVtwWgO1WBoA82hhBK6oNLwMwVVsDbo0P2cnZy1
 Nwsmo5s0Z0CDYrAutxa/Vj4qo+bLf8TeA0+X1SjCdfdK2G48JBah+X0TRHxFDRMK
 3T0YXxZr9JRo2PRw9XHMCTiAF4Jq/NHbrQDov+5jnCqchHFGYMpGUeCULAFx2JCd
 d61ly/u6khmKGzlUDMNnRvJBTk3jzfzA97N+00l8MXIGMQ9iSKIsx2mXf5im0Dsj
 SjskrEp7fHwGMfWkia8rJ1xS/yWXJ86MviBvXneUHkYRjprx1GEwaQJ/YfBu6Gua
 IlnBXdzvlzXY+hRCvxVnm4bOp6soA==
Received: from ch5pr02cu005.outbound.protection.outlook.com
 (mail-northcentralusazon11012012.outbound.protection.outlook.com
 [40.107.200.12])
 by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jd2v9dame-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 07 Dec 2026 06:21:51 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t3WVgMdxG9FvekivtepLwybK26UMIKNPrrJlwA+Nyvc/atL0Yez0DboITW8cszMsGh0sFshf+0zTCjkKyabvRBa2yAOwpbEmwAS1CXwnVdZ2no66kyNYhSg0m9g40LxdWPBd9TfqCoAXSJXoNDxKyHy3AxHy/W5G5/aEShv+8sr7PE2WnOvGb2lxAyj0CCrTGBzKw6BKoZnP/kVgtY/hp23ELryxBKTzX77CLF9si9RcGMFKy7Q0X02NbgyTE+XuHnYeN4C4n3Ol6dFH+wQ7orPz4K29S4dYRS5yPfoajmGZALcgmc59+5Jt6kH+UXlpcB+UQVczX+ExQAt4WeGedQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VeQS8PsnAvntvmPBtQpz5Rmau0yU+pWDTzHnfA8YOQw=;
 b=UVZepVECgwHTwqdTDtGtkN3e+6b/Hd+ts02ab5hkAQ1KPss/5XzQLnjBNbIS4pgEMpsmmVCI3x+s1ImK0N6MkT0qRP7ND5VaZtfePGi9yjb/CnDq5QP6YmBX2RzwM0WIrFojzRGEHe0NUQaZx5iNd76xiD0wOyEZxxkL2dAb6Sa2zDerMlW9AqzigUuZER71xxorfa3dT99hEdD3XpK5beubWSbzlET4lNHsDkMAvQWcM3mWk8/co+MlhBD5aavinTs4e7of5mepsVuxQj9fNLhcXUoeqRoKK7osKojRzPZEAutaW9q0dwuHN7wP7x5ci9HDjaKbYvs32Y93Bq0GXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ti.com; dmarc=pass action=none header.from=ti.com; dkim=pass
 header.d=ti.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VeQS8PsnAvntvmPBtQpz5Rmau0yU+pWDTzHnfA8YOQw=;
 b=SRH+d4DGBqnOMbQ6H7tdwguVwXf0ps6XFkHvPgZRw79ny50SMzJy2gaAqVf176H1tpIPb5Ur61Hvtsl/9JFzAnQZOrA4hLG+UBd5Uyy6I/QjmJVsICSAaEbC/W4gHyD901qI0JHMyNOYNsZvA27dlyzTyK07pzC5/CoeNwy4q8M=
Received: from BN0PR10MB5285.namprd10.prod.outlook.com (2603:10b6:408:12e::15)
 by CH3PR10MB6739.namprd10.prod.outlook.com (2603:10b6:610:147::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Mon, 7 Dec
 2026 12:21:49 +0000
Received: from BN0PR10MB5285.namprd10.prod.outlook.com
 ([fe80::917d:ff20:de59:442a]) by BN0PR10MB5285.namprd10.prod.outlook.com
 ([fe80::917d:ff20:de59:442a%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:21:49 +0000
From: "Thakkar, Devarsh" <devarsht@ti.com>
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, Andrzej Hajda
 <andrzej.hajda@intel.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 Robert Foss <rfoss@kernel.org>, Laurent Pinchart
 <Laurent.pinchart@ideasonboard.com>, Jonas Karlman <jonas@kwiboo.se>,
 Jernej Skrabec <jernej.skrabec@gmail.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
CC: "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 2/3] drm/bridge: cdns-dsi: Fix stop-state at enable time
Thread-Topic: [PATCH v2 2/3] drm/bridge: cdns-dsi: Fix stop-state at enable
 time
Thread-Index: AQHdProAhUogB5gskUKdooKvMDYRWbdSDZsA
Date: Mon, 7 Dec 2026 12:21:49 +0000
Message-ID: <28fcf066-1918-4b96-96bd-89123cd76be9@ti.com>
References: <20260907-cdns-dsi-fixes-v2-0-96d9b116e9bc@ideasonboard.com>
 <20260907-cdns-dsi-fixes-v2-2-96d9b116e9bc@ideasonboard.com>
In-Reply-To: <20260907-cdns-dsi-fixes-v2-2-96d9b116e9bc@ideasonboard.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ti.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN0PR10MB5285:EE_|CH3PR10MB6739:EE_
x-ms-office365-filtering-correlation-id: 332c2025-4a87-4a5b-480f-08df545cab5a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|7416014|366016|23010399003|1800799024|921020|261026121527099003|38070700021|261009220027099003|10067099003|56012099006|261022075727099003|261021121427099003|261009223327099003|261102123227099003|261009221727099003|261009223027099003|261009221227099003|261028144727099003|261022105027099003|261026140227099003|18002099003|22082099003|4143699003|3023799007;
x-microsoft-antispam-message-info: P8yAJopUKJDFJR8rOIEKIHC0laCuAGlIUsB/ZonrcmFXtTZI2pm9jdkrxGXDs4NhBojTaICFS0AWqx3XAR3n4pYdUe9y5PP1mIR28OUAuMvYuIQQOdp+HiGK9Dcs+no593auOi41lNw3zky/qpSL2v9K+jX5KysEZGhzASq3FHV1hbnzVPAeDrfQyK9A01cveRaOkDjEPBQsngw3fxwmcBc7UwDdShPFx+PXZrTcUUmqepguSnb54RGhjJf5y7faIiCsiHFeBlC8Ejlf4VdyvQIl9iDtYjCAOJRSSL+SWFj7lzWO6XiJK9WR6ij35IgN/W1+iisGdNeqEyx9HzjKUOGejd/JcOr/T+XUaec7Sq+MHLHflYUXXjkqBcRrETU+c9YP9uszGY566Gl60RCnOq800VQ0HfT1GFN7fVlEo5HpMEwFyaUSAoggjMEHMQ+qsP3SEKD7/pb5lYSY7k+kVE54uk+q498tzz++OFoVedOI775+ihVjyjcGzQBUmFeAmR+QFDqHU9GgmVABi7SLBSQ7wV9/V7NPjK8HxdVMFlRmbK4yTMbgzTfwd+xfRZGC9mIqlqq/A0FyfJh+TN8scoK08Jp9xw/JWbE5P0TWHb76GrV32qn07Wly7Dnm+UYdEMBrxwaDZUMYWclKXGVYU9r1ErkFAvu7ZAbpbM3YStZn7bFZhvxtXKcyK5WaQwKwLL6N8iX2lymmBD81cbT8UVXmql+Dr49Npi1UqfzrYp/KwkBqoWenvszOW473Smkp
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB5285.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(921020)(261026121527099003)(38070700021)(261009220027099003)(10067099003)(56012099006)(261022075727099003)(261021121427099003)(261009223327099003)(261102123227099003)(261009221727099003)(261009223027099003)(261009221227099003)(261028144727099003)(261022105027099003)(261026140227099003)(18002099003)(22082099003)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Wi9uWDN6Zk5GaDF3UERuUm1CS1krYTFmTGFRcDdQOTlKRzJmSjFvTUlLNjIz?=
 =?utf-8?B?Unp0TkZuMEJ3Z0NYZ2NpWFl1K2w0OTRodkpTeDBxSFFwb2VYT1VWbk1zYzVV?=
 =?utf-8?B?SVpETjdZemJTdnErY005aDhoWGI5dTVUVnJmQ1FFZzhYQm9Jc1hocDJ3TThF?=
 =?utf-8?B?QTBNaUd2cnhERnltTzhQS0lsRmY0cGkrdzU0TERUc0ZOOXB2anEwVmJRR0d6?=
 =?utf-8?B?Tk1tdGhtVDNjNUxSQWd0SVZndmh3Q1pkMWo0V21NUGRpanRPTjhLeGZ4bnRT?=
 =?utf-8?B?RC9uRk90REV5ZVo1SE43bFRTSHJlWXpIQkhtZ2lrbjE0WEQxVllpNWRCZFUy?=
 =?utf-8?B?WHdpSnkzOWJKRStlRWFJeEZ0bDRZRGZXSzVRT0N3N283SzBZRFdQbWhKQ0ZG?=
 =?utf-8?B?cVpLN0lkclpEeWJVM1dhZmdNMGVBekRpcU5KT0M3NmNja3FuYW5vdWF3Z0Vk?=
 =?utf-8?B?anFSOTdjamk2a3J5KzhNTDlhNGVuWW9VODhoaXI3UUM3UmI0YlRoSEkrbkVn?=
 =?utf-8?B?bUlYcDMzOUkwNm1qTHI1Qmp4NmJGcStBNk85bzRNTG1qeklraGVabkVRc3ZO?=
 =?utf-8?B?MnRQelF0NXlBRGJNUHVnZFVjN1JPcCs5L245cUNEM1VDUkhzYkFtelRYSSsy?=
 =?utf-8?B?NGJvSVc0TzA1VXF5ODA1dnlBSG5vSHBmazkwWFU5OXg2bUIrZDJ0ckplTHZP?=
 =?utf-8?B?Z25yOGdNaHAxWHNzQU1HQkdVQ0NsdndHL2J5dHZyT3ZVdTdsM3lmb1JUSnhs?=
 =?utf-8?B?Mmw4dS9ydkpObC8vMEt6UFBVR21TZkpldDF0VWQ0RXdHMjA2bDJzL3JyQVpz?=
 =?utf-8?B?d0YzVnVCWS9SWXlJaXRNNzArMmpUZFpzWTZiVFcrLzJzZFdscXBWTm8xOVRm?=
 =?utf-8?B?aDNKVlVEL1BYU2k2OW1RRS82TFhVRkE3bkFuZ1ZOeSt4dTNCK0xSZUZGREY0?=
 =?utf-8?B?VzNJeUlLYStXNkdmV2pibmVCNlp0MU14NFJtUHJqaDB6V2NhRWhidnRPRjFp?=
 =?utf-8?B?dTNMSGlVYzlKNDRyb1RUNVNhTkZlT2NCdThHT2pvY2F3L2poMU15Y0dZY3ox?=
 =?utf-8?B?MDFYeG1WdWlQVHlkL1ZGRHZ6QndWMjM2SFgrL0FoY1g0NkpDSUo4YWQvS1FR?=
 =?utf-8?B?U2UxZm9adnJvNTRLVG5nRkRoa3BTOUQzZWR4ajArM2hac0tuem1VZjRDenk1?=
 =?utf-8?B?TVJhamp1VWM1N1VnRzMvcHJ1SCtEeTJ1V09JUm5ocEZ4OE0rc0poNTVPWmJt?=
 =?utf-8?B?YlpXMXZjNW1WcXRFaGdHZTBxOUwxT0twdjRlQkl0aTNSa1FZUUZuSmhVeCtF?=
 =?utf-8?B?SStBZVd5V0N1NnYwdnVMMVVDTzFxZnpCUCtlY0JxbXJoeHMxRTkxRVN4azg1?=
 =?utf-8?B?cU1lS0R2SEtiRDVNM01UVHMvN1FXTjN0MkIxQ2YzSjJpNkdSMmVUdFBqR2sx?=
 =?utf-8?B?VjAzenZHSXYyaE5TRDBycGljbEFJc0dvK2VqR1FTNURJWllrS2lvNUlpYmVD?=
 =?utf-8?B?elJFNDhmNm1QV25VNDRWTytyMlRaNG5qYldLbXVMMTM2d1cyb09QdXBoTXlH?=
 =?utf-8?B?aUorZWFicUdNblZJZzlGb1l2WVZHMFU2NFBDMHVUZUZqanBJQWpDcVkzU1Fv?=
 =?utf-8?B?cHBRRkpnSHZMd1ZJcDAzTkhVZHFlbXZLNUpyclBtL21RU0s5SE5Lc1B1MlJh?=
 =?utf-8?B?d1RJWXhWaGZNS2ZiYlBUY0FjQXFUTkpObkc1eGluOXRmcytYUkhWZmFYdDJk?=
 =?utf-8?B?TW8ySmdqQjJUY2k0NEk4Q29ROGplQUprVER5ZmJ6ODMzM2pXRVBlZVJ4ZVl3?=
 =?utf-8?B?YitYY1pIa2RhL055ZlVVV1lqcVp5UDZydnJCMmZPdmtiM01HV2RiWUw3WDFQ?=
 =?utf-8?B?Qm4veWk4OUtqcXFCQ0xkV2pPMEJKOHA2ZlRqYkZYZHg3VkUrSkVCYkIyR21N?=
 =?utf-8?B?U05sREhraVdvVWlMMkpublBuejJFRnMxZktGUHFyYWc2UklvOGpnTkxrbmJu?=
 =?utf-8?B?ajJ5dWtRL3ZtNWMwenlISXhRcWNYQklNa1BjalhNUnZ6RUdSWG4yTUdwMlRH?=
 =?utf-8?B?Tno1cnA1NlB6dGZla29wVFE0R01ZR0pNaTlNYVBsUEhiWFpVdnZBU08yRkx4?=
 =?utf-8?B?UWduK1hnbFA5SSsyM1BRZFVmVFRxRzVhK04vcHBleHNNOG1UWW9STk51Qkw4?=
 =?utf-8?B?UFBsRjBiRmdMRHdxaUtySkRXRTUzaktGeTZucHJVRFZzMFhKR0NrK1R6MUk2?=
 =?utf-8?B?Qk5aZ1hKNXBFM3VoajY2WmdQRGxXUEt4QXNXSlg0WnNLUk5BZ2sxM0x0Ym9P?=
 =?utf-8?Q?4bZtTbHjym9qRvT/PF?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <A6C24BF1C03E1B469B991B438500BD1E@namprd10.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: XZwtO3lF8ohLRoFkxhDUsiS7ejxqXGjsBnrCS97IxF0oKV0dpZ0061+Se3WhehA296sa9HR+PqoEhPUQ/j0C3nUpIgk+KC8ljRcCvVnyPCGMpwcRsb5fOcqXJhYH1ovLNIGnfAxyghOplT9WesOL+A1MRDfQb6xuM/ois0eiPNRTraDYvBmOVEDcpOA1VDTR+EMp/L07KAsTUiU81e8sCi231EP3eWpHZJ3mMV3iI5zJrQPtOYxsd3WjBrvEQGPSb+rXkF+sxkaFQC403L5fxqhXBAkBSLLRnL5/j/DpCvP9iLGs+RYiMPE3bg+GjGF/WjCLdwBC0JOTPFqhC6OhTA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB5285.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 332c2025-4a87-4a5b-480f-08df545cab5a
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 12:21:49.8036 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Hb/mJMw0TLTYxW6lQ+jQroWUqnW2LIW8IlBzSUgLxiRgYh3M1/wZVW3WdPydLIcx
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB6739
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOSBTYWx0ZWRfX75ZcBy3x939e
 dCwHpYOyMwEjVDcugTxK4nxhZG6A4KnJNSCD9Op6VWuAMV0ip+Q43TU6sz3JsmRvdzJUbaMeIox
 QmEkLTx21b7Nb/avWt0LCCaiXQswuns=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOSBTYWx0ZWRfX1v2Fv2APbnf7
 cTUEuTSQsE8KMmk+RK4z+CDL9YRGZmBkRD6oUAvmbpo0ic7xYAOKK5vreQYSmTJ53jEbYbRg3K5
 pu8Wy3SglSX+GmUMXnFdfWJ70VXS2z7WYiWrFfHKqoMHQnooDysE5bqls4CjwndIRCjuTrG1qkd
 K3JwMimNUtIRT7kpQKHWaLvSWTiFj3eA/mlDMs+BQByeHTi0TEZuaDE9UEC9uMvP1RKp4A59BA2
 Rt05CcO3sruakjt7LqvEJrGEtT/FLWdBUAgpeHZdtfGG2cCP8Xt/am/OpmdnJh0rYUbmS38mkeH
 ThVbcwO6PqMCzloVT5qt/gs/I/kf6nMUmEjrXRTCcTa+LEwQTCZqEOyM/qX9hrwuI6Z1lLy6AXZ
 f07vWuJWbPH9/3w6xgOCT+IEkd9Gni42n1vTOzAuSUOMW3Ah8OhDggLIXlN3MO0QDIkcDEiR4FL
 yxwgQ5tpndJ2/W2rC+w==
X-Authority-Analysis: v=2.4 cv=dsxOmFg4 c=1 sm=1 tr=0 ts=6b16a4df cx=c_pps
 a=dctP2Ni10a9Sh7weZd+SyQ==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22 a=P1BnusSwAAAA:8
 a=xhermxRYD6vOvnDvQdQA:9 a=QEXdDO2ut3YA:10 a=D0XLA9XvdZm18NrgonBM:22
X-Proofpoint-ORIG-GUID: ManawKEC4Kzs93lTYWIuK2kpMrc0zFmA
X-Proofpoint-GUID: ManawKEC4Kzs93lTYWIuK2kpMrc0zFmA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 malwarescore=0 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070039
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

SGkgVG9taSwNCg0KVGhhbmtzIGZvciB0aGUgcGF0Y2guDQoNCk9uIDA3LzA5LzI2IDE2OjQzLCBU
b21pIFZhbGtlaW5lbiB3cm90ZToNCj4gV2hlbiB1c2luZyBjb250aW51b3VzIGNsb2NrLCB0aGUg
Y2RucyBkc2kgZG9lc24ndCBrZWVwIHRoZSBjbG9jayBsYW5lcyBpbg0KPiBMUC0xMSBsb25nIGVu
b3VnaCB0byBzaWduYWwgYSBzdG9wIHN0YXRlLCBhbHRob3VnaCB0aGUgZGF0YSBsYW5lcyBhcmUN
Cj4ga2VwdCBoaWdoIGxvbmcgZW5vdWdoLiBUaGUgZGF0YSBsYW5lcyBtb3N0IGxpa2VseSBzdGF5
IGluIExQLTExIHVudGlsDQo+IHRoZXJlIGlzIGRhdGEgdG8gc2VuZCwgc28gdGhlIExQLTExIGR1
cmF0aW9uIGlzIG5vdCBkZWZpbmVkLg0KPiANCj4gV2hpbGUgc29tZSBEU0kgcGVyaXBoZXJhbHMg
c2VlbSB0byB3b3JrIGZpbmUgd2l0aG91dCBjb3JyZWN0IHN0b3Atc3RhdGUNCj4gb24gdGhlIGNs
b2NrIGxhbmUsIGF0IGxlYXN0IFhpbGlueCBELVBIWSBSWCBmYWlscyB0byBpbml0aWFsaXplIGlm
IGl0DQo+IGRvZXMgbm90IG9ic2VydmUgY29ycmVjdCBzdG9wLXN0YXRlLg0KPiANCj4gQWRkIGV4
cGxpY2l0IHN0b3Atc3RhdGUgaGFuZGxpbmcgdG8gdGhlIGRyaXZlci4gVGhpcyBpcyBub3QgZGVz
Y3JpYmVkIGluDQo+IHRoZSBkb2N1bWVudGF0aW9uLCBidXQgb2JzZXJ2aW5nIHRoZSBjbGsgYW5k
IGRhdGEgbGFuZXMgd2l0aCBhbg0KPiBvc2NpbGxvc2NvcGUsIHRoZSBzb2x1dGlvbiBpbiB0aGlz
IHBhdGNoIHNlZW1zIHRvIHdvcms6DQo+IA0KPiBTZXQgdGhlIEZPUkNFX1NUT1AgZmxhZ3MgZm9y
IGNsb2NrIGFuZCBkYXRhIGxhbmVzIGJlZm9yZSBzdGFydGluZyB0aGUNCj4gRC1QSFkgcG93ZXIg
dXAgYW5kIGluaXQgc2VxdWVuY2UsIGFuZCBkcm9wIHRoZSBGT1JDRV9TVE9QIGZsYWdzIGFmdGVy
DQo+IHRoZSBpbml0IGhhcyBiZWVuIGRvbmUsIGFuZCAxMDAgdXMgaGFzIHBhc3NlZC4NCj4gDQo+
IEZpeGVzOiBlMTkyMzM5NTVkOWUgKCJkcm0vYnJpZGdlOiBBZGQgQ2FkZW5jZSBEU0kgZHJpdmVy
IikNCj4gU2lnbmVkLW9mZi1ieTogVG9taSBWYWxrZWluZW4gPHRvbWkudmFsa2VpbmVuQGlkZWFz
b25ib2FyZC5jb20+DQo+IC0tLQ0KPiAgZHJpdmVycy9ncHUvZHJtL2JyaWRnZS9jYWRlbmNlL2Nk
bnMtZHNpLWNvcmUuYyB8IDE0ICsrKysrKysrKysrKysrDQo+ICAxIGZpbGUgY2hhbmdlZCwgMTQg
aW5zZXJ0aW9ucygrKQ0KPiANCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9icmlkZ2Uv
Y2FkZW5jZS9jZG5zLWRzaS1jb3JlLmMgYi9kcml2ZXJzL2dwdS9kcm0vYnJpZGdlL2NhZGVuY2Uv
Y2Rucy1kc2ktY29yZS5jDQo+IGluZGV4IDRiN2EzYmY1ODI1NS4uYjljODdmMTMxNzdhIDEwMDY0
NA0KPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vYnJpZGdlL2NhZGVuY2UvY2Rucy1kc2ktY29yZS5j
DQo+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9icmlkZ2UvY2FkZW5jZS9jZG5zLWRzaS1jb3JlLmMN
Cj4gQEAgLTYzNSw5ICs2MzUsMTYgQEAgc3RhdGljIHZvaWQgY2Ruc19kc2lfaHNfaW5pdChzdHJ1
Y3QgY2Ruc19kc2kgKmRzaSkNCj4gIHsNCj4gIAlzdHJ1Y3QgY2Ruc19kc2lfb3V0cHV0ICpvdXRw
dXQgPSAmZHNpLT5vdXRwdXQ7DQo+ICAJdTMyIHN0YXR1czsNCj4gKwl1MzIgdmFsOw0KPiAgDQo+
ICAJaWYgKGRzaS0+cGh5X2luaXRpYWxpemVkKQ0KPiAgCQlyZXR1cm47DQo+ICsNCj4gKwkvKiBT
ZXQgZm9yY2Ugc3RvcCBzdGF0ZSBvbiBhbGwgbGFuZXMgKi8NCj4gKwl2YWwgPSByZWFkbChkc2kt
PnJlZ3MgKyBNQ1RMX01BSU5fRU4pOw0KPiArCXZhbCB8PSBEQVRBX0ZPUkNFX1NUT1AgfCBDTEtf
Rk9SQ0VfU1RPUDsNCj4gKwl3cml0ZWwodmFsLCBkc2ktPnJlZ3MgKyBNQ1RMX01BSU5fRU4pOw0K
PiArDQo+ICAJLyoNCj4gIAkgKiBQb3dlciBhbGwgaW50ZXJuYWwgRFBIWSBibG9ja3MgZG93biBh
bmQgbWFpbnRhaW4gdGhlaXIgcmVzZXQgbGluZQ0KPiAgCSAqIGFzc2VydGVkIGJlZm9yZSBjaGFu
Z2luZyB0aGUgRFBIWSBjb25maWcuDQo+IEBAIC02NjEsNiArNjY4LDEzIEBAIHN0YXRpYyB2b2lk
IGNkbnNfZHNpX2hzX2luaXQoc3RydWN0IGNkbnNfZHNpICpkc2kpDQo+ICAJd3JpdGVsKERQSFlf
Q01OX1BTTyB8IERQSFlfQUxMX0RfUEROIHwgRFBIWV9DX1BETiB8IERQSFlfQ01OX1BETiB8DQo+
ICAJICAgICAgIERQSFlfRF9SU1RCKG91dHB1dC0+ZGV2LT5sYW5lcykgfCBEUEhZX0NfUlNUQiwN
Cj4gIAkgICAgICAgZHNpLT5yZWdzICsgTUNUTF9EUEhZX0NGRzApOw0KPiArDQo+ICsJLyogS2Vl
cCBzdG9wIHN0YXRlIGZvciBhdCBsZWFzdCAxMDAgdXMgKi8NCj4gKwl1c2xlZXBfcmFuZ2UoMTAw
LCAyMDApOw0KDQpDYW4gd2UgdXNlIGZzbGVlcChvdXRwdXQtPnBoeV9vcHRzLm1pcGlfZHBoeS5p
bml0KSBoZXJlID8NCg0KUmVnYXJkcw0KRGV2YXJzaA0KPiArDQo+ICsJdmFsICY9IH4oREFUQV9G
T1JDRV9TVE9QIHwgQ0xLX0ZPUkNFX1NUT1ApOw0KPiArCXdyaXRlbCh2YWwsIGRzaS0+cmVncyAr
IE1DVExfTUFJTl9FTik7DQo+ICsNCj4gIAlkc2ktPnBoeV9pbml0aWFsaXplZCA9IHRydWU7DQo+
ICB9DQo+ICANCj4gDQoNCg==
