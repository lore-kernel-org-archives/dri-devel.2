Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 428BC606A330
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 09:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=dwhLoGtA;
	dkim=pass (1024-bit key) header.d=IMGTecCRM.onmicrosoft.com header.i=@IMGTecCRM.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-IMGTecCRM-onmicrosoft-com header.b=XaFmtIqB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8E1A710E51A;
	Thu,  3 Dec 2026 09:23:35 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 261C610E51A;
 Thu,  3 Dec 2026 09:23:23 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6B38pT0K2120589; Thu, 3 Dec 2026 09:23:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 dk201812; bh=tuIno5YlY4RXAUVvX1pDpcKLlaOQTGYmN7Z1ltllRlc=; b=dwh
 LoGtAIpylCX9vCg+Qrd7U+q0eUq+ReYZmIdX5o3eSOMI4Ou9WBeQoUOGq7NqBNaw
 MSz+Mpt8IcMECgXPxBH75o/3/k9iZS+E2bTbJsBFafU/3oOIajPAykdwcCr4YA5P
 YSee8/P0BMrB0LR5WO6NKGkjNXk/MN1+6y2mCOaCFOyjZe01GRovfu91FtO7ywib
 Ugln5XfFDl+gBjFSEmUZOMIePSw/DAje8LR7M/npij3uG51qZ/D5x7fKz2UkATqP
 viUJ4XfTOsgMHYMIL43cdpk2fwNpni26uWmuVdQ8cvKEnPdQZ21095SGq2qQtNVn
 yNqlYGOZ7npkut7x6mg==
Received: from lo0p265cu003.outbound.protection.outlook.com
 (mail-uksouthazon11022112.outbound.protection.outlook.com [52.101.96.112])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jaud70axd-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT
 key_exchange=secp256r1); Thu, 03 Dec 2026 09:23:09 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bMTewQHSDxFHq0svUsJqMAdvhaWsPjjG/0kJ4+6vLtiPPJCE48bOBYy1QXYCiOuK6VUPtiDedqvfi7x0AIWYkLCdtalqm3Ljq4VvyYkxTv7aQhubgfQe2/F/94ki4M/IyVdL9WC9rdhIFLUIezblHletlzUk4xNh7NQR7mbhT9CTuFzWXfMd27O5ckMa/emE7m/dGlirz0SW/Q1QJHPL9Dg9WxG4ZruH/FFZPw5UPWBr3QAJwGR1b5vJFAA4kn3LkY9M29Hs7pcWmsVG2p/EZo/kEx/y3lx4dssjv4cBhRlj9bcv70U8t94t54RdFUdbyLkDr5jMHyR9/9rYz7XSyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tuIno5YlY4RXAUVvX1pDpcKLlaOQTGYmN7Z1ltllRlc=;
 b=nsOxdzNkl0gkSdKdeN0P1iWhs1u06xTp9u+Nnx6UEvEAtgKSns+CjfrT2XZjK33dyQ3nJGeL6P7wJuGCpMJLuKnvIE3nH/rZXWkfqXXfBdXmrUP16UBwOdVTcBt7kGLK22pNgOlrEyLrwpNfKsjaTguARpB7EEenWTuek0UvfQHMZujHkeXXrh8TcldguWnOhJOHI5S/ASSUkCRkN3/B+yqBhXJ80WvXNy7oJIG2T+WnhF8JpZ4QQ6K8gIODDSCoCx7ioeZm8GY+3vhBLs0Karmg5SmGZxdmYCpHv+fd7wENe7rr9qdjk2HwqojdjhmolOyOmBu6Xm15rxOPOxC7AA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=imgtec.com; dmarc=pass action=none header.from=imgtec.com;
 dkim=pass header.d=imgtec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=IMGTecCRM.onmicrosoft.com; s=selector2-IMGTecCRM-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tuIno5YlY4RXAUVvX1pDpcKLlaOQTGYmN7Z1ltllRlc=;
 b=XaFmtIqBYQ88Qu93lWsdke2l4VV6aUbTJKl8FBNhWApBvwHezqlUUlcmugiibjakbgvn+6TJk1cg9qZoWBbzSq9baw0UsMbSxqHvhFn+fa4aG/5Dzn87tEAnxfiOh9JSa4hZq3hQEmVJzxcXQK3dpfMedo68/wG6tpyrwzhlSS4=
Received: from LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:2ee::7)
 by LOAP265MB8432.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:473::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 09:23:06 +0000
Received: from LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM
 ([fe80::3ee9:8c49:ba94:4237]) by LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM
 ([fe80::3ee9:8c49:ba94:4237%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 09:23:05 +0000
From: Alessio Belle <Alessio.Belle@imgtec.com>
To: "shyckless@gmail.com" <shyckless@gmail.com>
CC: Luigi Santivetti <Luigi.Santivetti@imgtec.com>, "tzimmermann@suse.de"
 <tzimmermann@suse.de>, "imagination@lists.freedesktop.org"
 <imagination@lists.freedesktop.org>, "simona@ffwll.ch" <simona@ffwll.ch>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "airlied@gmail.com" <airlied@gmail.com>,
 "maarten.lankhorst@linux.intel.com" <maarten.lankhorst@linux.intel.com>,
 "mripard@kernel.org" <mripard@kernel.org>
Subject: Re: [PATCH v2 0/2] drm/imagination: Fix leaks in HWRT data set
 handling
Thread-Topic: [PATCH v2 0/2] drm/imagination: Fix leaks in HWRT data set
 handling
Thread-Index: AQHdgwfm6+Kh5llOl0OfKvMge54cxg==
Date: Thu, 3 Dec 2026 09:23:05 +0000
Message-ID: <b47718362d8a95ee13cbdcbbdb540b189597398c.camel@imgtec.com>
References: <20261121-pvr-hwrt-common-v2-0-9f53bdf954de@gmail.com>
 <7c3674188150b6c7e4da1a7a970c53b545e732e2.camel@imgtec.com>
 <CA+X8Sdhk57Mb+iazzBZinyzXeb3JupLWnim=3FCK097-PuBKpg@mail.gmail.com>
In-Reply-To: <CA+X8Sdhk57Mb+iazzBZinyzXeb3JupLWnim=3FCK097-PuBKpg@mail.gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=imgtec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LO0P265MB7076:EE_|LOAP265MB8432:EE_
x-ms-office365-filtering-correlation-id: 2e673e9d-f0af-47bb-2341-08df511f098a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|38070700021|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261102124527099003|261022115727099003|261021121427099003|261026140227099003|261026121527099003|261021123027099003|261009223027099003|22082099003|18002099003|4143699003|6133799003;
x-microsoft-antispam-message-info: u7xqyXgXg3M0T8nhDG8RMe6w3qW/fC26vBhJnqAcM4udAOs0+hajbqqBDu9tLmP3kiSsmcUjjUsncXkDzDxmxDjo+eyKjMiWG0WDG36mEIFQFkXF8sHSp0ayBT3VIVyGIp1yILxlMYYxR0YZubzjah/dGVEX3fZNEcUquixSSvHMzNyc+n3zOQYR3FOAA3S3SlEmczpyrEXkb9HlvVS2GYE+pZjKAJRg4TuUG1nFOndV+KUaJZlqWOJMfeRUUz+yhgjGSsL1ew8BKtp/Hmy2GhBB1Rh6GdpOO5xXg31OYSucCmJbUjf6RF4j5cu2jDZLgJ8EHQzv8KK67eAZeQQsLMjPe3SGy4L+vkL299Roa+FIZ4eSs36JgtluiVC42pVK1v9F074ylNMNGbKcJMpRgKEdDU3AunDZLZcVEpxKjb0YveSI8YFjsnjzYAuKSx9BFRlCBVTCUXLJOkhUuTv4mdA+aEuNF1q02vcp5wvsP/barobyRZPM6TGV9yhq16d6tRsGi5Mduwh5lq116a9jrIzLhxZTrrr1/BmZIy13rRlk2IKfu59zwzJ7QOHzBK6MVI/E6kQIGFHZEo4MfMIHppZ+yRy+x3JRs38hEeX7kJTz6+sCvYVonGaFLm+n67VyVXiS9IcK1WTmHVEz3Z7DsZ+5LsDubxG5u8ji4ROxp6w=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(38070700021)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261102124527099003)(261022115727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261021123027099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(6133799003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?N3lLc1c2S3FmSmpCWXRLNjBCYXhxb0Z3d3hVdjk3UVZ3eW1hTWRwbTVzMW9n?=
 =?utf-8?B?am9GUjFBSmo1S3JPVytZN0JCUDl2dVVCYkp4dytUdVZjemtaNndaMEZXeGFq?=
 =?utf-8?B?QWUwZ0c1M1ozS0U4ZG9qdGJZbWwyMXVKcy9tKzJJY011bkJCVTIvekZtTGtG?=
 =?utf-8?B?djBDTll2bTdjajJaa2tjcVR4SmtyZ3RsTXhGVG5PSnR1dkwxeHpibkIvYzlk?=
 =?utf-8?B?ckxrOWRpa3VPNjVUS04reVh1Rkl1aElxVk4rM0JNRG9TdGNjdTRqS3VPakxF?=
 =?utf-8?B?TU9Fc2t6Uk56QVNsb0xRTXVsWmR0dUJPQ21NdXAxVUJXU1NzbU1YTkU1U0lZ?=
 =?utf-8?B?djgvcWhoQlpsYVdPZjlUSHpQZXVYeEZjRVphL1RHWUI4NGQyYU1LWUttQWdE?=
 =?utf-8?B?cUdhZEowTndBWTl3anA5U0sxeTNORzRVdVVoVmc0VlBseXdaaXovbEFMUitI?=
 =?utf-8?B?N1BSUjlXYmV1bXpKOGUvN2t0ai9tdnR4YS9ReEYxS0JBRWt0Ymt0RFBiUG1x?=
 =?utf-8?B?ZzVQcUc4VDd0SUlrc1pKZjN2Z3Q2SU9XbHhsWENJSnJUVFY3NXFrWFo4dWVj?=
 =?utf-8?B?OFdrK21lMHNFeGErcnJkUFdVKzJXOFFPNG90eWVNTFBmOVM4YXRwY1FGdlpM?=
 =?utf-8?B?SkM3UGVRbGZ2R1BITHk1V0c1N3l2QzhiMGcvanEwVDJoM2RDZUpYTDFsamhX?=
 =?utf-8?B?NjFpWDlGTDc5SEtiWHoxTk96cUo3QkNJcTRIenhRdEt5akV1czRXRXFTS0da?=
 =?utf-8?B?NEkxK205eFhydUNETDF1Y0VxdHhFY2RsZWdCSlptSHREMmdNcTRkQ08yWlpx?=
 =?utf-8?B?aUpEODFGelRzVlZiS1kxZ2IxajltWG5uOVpoQkthOG5FLzFlUk8xeWMvMTRm?=
 =?utf-8?B?cUVQdFBqMnhGUVVjTm5adC9xbjFuVzdKNUZUUU0xYlZPa0M5WVhJYUtNdWxE?=
 =?utf-8?B?VnJiQ3o4ckNUN2ZYUGxyRjlPT3N1WnRTZFRweTFKT1BRZ3FYN1NJK1dtTXBo?=
 =?utf-8?B?bENCQWtTWjIrMy9abWZFWE84NlVWS1cwak54RnRHUHhDYU9ZblB1bFNWRENa?=
 =?utf-8?B?cDkyR254VFBhckJZbDhCK0w1SDExaUxnOW5RcVQzc2wyK0RpNllnQzhuQThI?=
 =?utf-8?B?eStJSTYxRVFjY1d0VTV5ZEV6dnBXVitFVzNMOHNWMTFyVDd4c2l5eTRsekRz?=
 =?utf-8?B?M0VrZkYzTW9TakNXMEJqYXFZZ1pQQUZYWG5sZi81UHVmcHRnM3hReldSYUFR?=
 =?utf-8?B?ODUxTE5RRFJLeXNYWkJvNjJYOU9WTmpNQjVDbTlVVzFzdVR3ZnNKZjZLTGI2?=
 =?utf-8?B?bkJPRStpUVZDV2RKbUdSc1c0RnNsWXZzbys5bERCWXNYWWdNNi90WnVBN3lj?=
 =?utf-8?B?T1JMenN3YXFXd3R5MFlXdk9pQ1JDbkI0akoyK1JRajRVcUhRWDZsaSsyM1NT?=
 =?utf-8?B?ck1Cd0czZ2ZLcHVJWHRlUUZqVjFySC95VXUvamNBSXE3TTUyYkw0ZndNeTdI?=
 =?utf-8?B?bm51Mjl5L1dXUmNuWTA5UFp6eEREbzBWeHJyNXUwWjFiUnpiRGtjdmNyWmt3?=
 =?utf-8?B?Vk5wUHdWZjk5RVlXa0xPQytoTHBNNXJyWHU2TTk4YlFWZ09sa0tzR3k3SVdz?=
 =?utf-8?B?eWM0RHVCWll2TkdUZHBBRnFNN2dLN3JHMDB6M3pOTVNRMzl5bmx2TlhjNlpn?=
 =?utf-8?B?UVk1V2YrVkJZV1V2ay9KYTdCd3p6bHVVclNpeEhGZFU3a3JKdlNneVVhSlkz?=
 =?utf-8?B?Wi9hTE56bTJSQTEremNwTEpQZ3RDcFJJSE1NcFdHc2RabnF4ZitTV3FKdy9w?=
 =?utf-8?B?MHFnTjFFTkd5MVhBT1FRSGdCS3FRbDhJN0JaRm9ucC85bWU1MlExTFRFbE96?=
 =?utf-8?B?bU5ja2w5SmlpVkd1dzNhOGNCRUV1VUdJOW1vMzRQd1pTc2lKY08yWlExTnJM?=
 =?utf-8?B?WHc1aloyNTZDNlNXeWo4TEZ6NGwycHJ6bDVuWjNCRWtHQlNRNWFPTmVBazda?=
 =?utf-8?B?eHUwdXdhTllrREh3VEN0SFYyRHlyeGUwbzRpSUFzYThLWmVONzlXSkdrL1BI?=
 =?utf-8?B?d01wRDlhbVdWWG1Bc29ySXJXbkkvcGlRT0VBZUxkRU5ZVkROY3YxVDVWZkxG?=
 =?utf-8?B?TmlSNTdvSncwUHZ5NFVsL0I3STZXbDVQbjUyeVhHbXU4UWhVQWJtOTVxT0dH?=
 =?utf-8?B?WVFKc2dmcmNNdm1Ia25OSnhtZVFtbnM4WStaemkveWtQckZCZWV1M1VoYkxh?=
 =?utf-8?B?KzdKTDVxUlBjNUNYMXpxK2JnSVpvbW9YbDlHa2krZkF0L0tNOW54OThHVWxU?=
 =?utf-8?B?eFVPeDJ1U2I2bUplQTR2aGhCaG5IeEdYYXFldVVzaHZlRk82RVlrVm84YzRQ?=
 =?utf-8?Q?XYy5Lv9Eu4/F2cuE=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <1AF7615E2647CC4A9D9E946A00C58E3C@GBRP265.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: aKlFraYftR2pGhhPuB4rW2mC0hAtVpurOum9AP8uaYDulxvy2ZZpivbfUC3Ithaxxw9kaJgNj6EFlGMfgl+i0tzZzhbzDM6w8Theq73zczXfS9XR8nQ6uBsy4QSQSk8z3HNWreesdQ16pZ6sQi3ZbHCW9dftcBamQk0nv192kUsrTwHtQvTtjpBiS/mcsgSFZMQ7F+flQxWCnvL9L+/L8D5ilCly2zi+wZ2byAbgfMnzefZlmkuDV2AG2d7uGPsm/Krf167L5KWROzbJRNiKISbMgYoDvf+/+AUxCB9Q1kiG6zL/+CEutPz5VzlUuaA4c7HSH5fi+NO28w01iS9Cdw==
X-OriginatorOrg: imgtec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e673e9d-f0af-47bb-2341-08df511f098a
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 09:23:05.5342 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0d5fd8bb-e8c2-4e0a-8dd5-2c264f7140fe
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: fRtln3gz5+1QCGcAWfQM7BHLY0cD70+8atJtyt8oys7K9LLHWmwYBzZlf+Z6garKYlN6Vk/ItDgqij3KqJjbdThE8c1c5Cg89ElFFAg4sBo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LOAP265MB8432
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNyBTYWx0ZWRfX2VXohmZ9+lUd
 cE6zArF3C/xGfV47Se/kRYZa3Ge/SC64WEWIZkAtLa4Z7DRyLioR0ylBZQ3ljxIn1Hup/OUVSuy
 r2pafYsqV8VQfe6HMQtu6Hu+WB0jnDU=
X-Proofpoint-GUID: ne3fQi4pzTbVbEZKHcgTklk_qNxPwsDo
X-Proofpoint-ORIG-GUID: ne3fQi4pzTbVbEZKHcgTklk_qNxPwsDo
X-Authority-Analysis: v=2.4 cv=f8fdl+yM c=1 sm=1 tr=0 ts=6b1134fd cx=c_pps
 a=c1Zv6bdii2rO34mVwq6zVA==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=NgoYpvdbvlAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22 a=bC-a23v3AAAA:8
 a=r_1tXGB3AAAA:8 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=W95sTInsH3c4UPqEUQMA:9
 a=QEXdDO2ut3YA:10 a=FO4_E8m0qiDe52t0p3_H:22 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNyBTYWx0ZWRfX4PPfOPZOXu7j
 RB6Mf6ihNH2fQaezoSVx1CuYntV5e3HAWQMSfNpZZsiwTH0kbdgTxyT/ogs3AFoOYfSR+wCz42N
 w9lS+6TWV2HcT0Y1FTjTwS0ykLyHtAE9hOMUe+ylLqu45bCSgwzwnNhrhMPuq/PEiTj+L89d+QJ
 9myj6LyR+twXbIBIXpl/9B2dQm4bxWTXFJrnL5r6fw5dwUwGzeqgceaZVjrXMjGddjPUJ7197Dc
 nZ74ieAnth7eoqJw0iQ7KGgJTPh9HhwwSXbBhNZnojxpQAnLTwLtaBsQWSxU+IMJ0xZ0PeRJBF7
 2jiclKQpo9Z2tZ7S6K8f1xA1xF2kZxCtV96wmxZ2Arg27PNZ+I8uA+784CiYE6Bj+wOPEI1uggj
 mINSIXoStW0CaON6DePY2aB38RZ7auxykGV264I9WJAjPJlNkRIIEH9pWNtaFsMcGnzqZMKEX5k
 xZY04yi7C2poDwbl/1A==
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksDQoNCk9uIEZyaSwgMjAyNi0xMS0yNyBhdCAxOTowOCArMDgwMCwgV29uZyBTdGV2ZSB3cm90
ZToNCj4gSGkgTHVpZ2ksDQo+IA0KPiBPbiBUaHUsIDIwMjYtMTEtMjYsIEx1aWdpIFNhbnRpdmV0
dGkgd3JvdGU6DQo+ID4gdGhpcyBzZXJpZXMgbG9va3Mgb2theSB0byBtZSAtIHRoYW5rIHlvdSEg
SSBiZWxpZXZlIHBhdGNoIDIvMiBtaWdodCBuZWVkIHRvIGJlDQo+ID4gcmViYXNlZCwgdGhlIGxp
bmUgeW91IGFyZSBjaGFuZ2luZyBnb3QgcmVjZW50bHkgcmVmYWN0b3JlZC4NCj4gDQo+IFRoYW5r
cyBmb3IgdGhlIHJldmlldy4NCj4gDQo+IEkgY2hlY2tlZCB0aGlzIGFnYWluLiBCb3RoIHBhdGNo
ZXMgYXBwbHkgY2xlYW5seSBvbiB0aGUgY3VycmVudA0KPiBkcm0tbWlzYy1uZXh0LCB3aGljaCBh
bHJlYWR5IGhhcyB5b3VyICJkcm0vaW1hZ2luYXRpb246IHN3aXRjaCB0bw0KPiBpbmxpbmUgaW5p
dCBvZiByb2d1ZV9md2lmX3J0YV9jdGwiLCBhbmQgYWxzbyBvbiBkcm0tbWlzYy1maXhlcyAoMS8y
DQo+IHdpdGggYSA0LWxpbmUgb2Zmc2V0KS4gMS8yIHdhcyBhbHJlYWR5IGJhc2VkIG9uIHRvcCBv
ZiB5b3VyIGNoYW5nZS4NCj4gDQo+IDIvMiBvbmx5IGNoYW5nZXMgdGhlIHR5cGUgb2YgaHdydC0+
bWF4X3J0cyBpbiBwdnJfaHdydC5oLCBmcm9tIHUxNiB0bw0KPiB1MzIuIEl0IGRvZXNuJ3QgdG91
Y2ggdGhlIHJ0YV9jdGwgaW5pdGlhbGlzYXRpb24gdGhhdCB5b3VyIHBhdGNoDQo+IHJld29ya2Vk
LCBzbyBJIGRvbid0IHRoaW5rIGEgcmViYXNlIGlzIG5lZWRlZC4gSWYgeW91IHNlZSBhIGNvbmZs
aWN0DQo+IG9uIGEgcGFydGljdWxhciBicmFuY2gsIHRlbGwgbWUgd2hpY2ggb25lIGFuZCBJJ2xs
IHJlc2VuZCBvbiB0b3Agb2YNCj4gaXQgd2l0aCB5b3VyIFJldmlld2VkLWJ5Lg0KDQpJIGNhbiBj
b25maXJtIHRoYXQgYm90aCBwYXRjaGVzIGFwcGx5IGNsZWFubHkgdG8gZWl0aGVyIGJyYW5jaCwg
b3IgYWZ0ZXIgbWVyZ2luZw0Kb25lIGludG8gdGhlIG90aGVyLiBJJ2xsIGFwcGx5IHRoZW0gdG8g
ZHJtLW1pc2MtZml4ZXMgdG9kYXkuDQoNClRoYW5rcywNCkFsZXNzaW8NCg0KPiANCj4gVGhhbmtz
LA0KPiBTdXl1YW4NCj4gDQo+IEx1aWdpIFNhbnRpdmV0dGkgPGx1aWdpLnNhbnRpdmV0dGlAaW1n
dGVjLmNvbT4g5LqOMjAyNuW5tDEx5pyIMjbml6Xlkajlm5sgMjM6NTHlhpnpgZPvvJoNCj4gPiAN
Cj4gPiBIaSBTdXl1YW4sDQo+ID4gDQo+ID4gdGhpcyBzZXJpZXMgbG9va3Mgb2theSB0byBtZSAt
IHRoYW5rIHlvdSEgSSBiZWxpZXZlIHBhdGNoIDIvMiBtaWdodCBuZWVkIHRvIGJlDQo+ID4gcmVi
YXNlZCwgdGhlIGxpbmUgeW91IGFyZSBjaGFuZ2luZyBnb3QgcmVjZW50bHkgcmVmYWN0b3JlZC4N
Cj4gPiANCj4gPiBSZWZlciB0bzoNCj4gPiANCj4gPiBodHRwczovL3BhdGNoLm1zZ2lkLmxpbmsv
MjAyNjExMDQtbWlub3ItaW1wcm92ZW1lbnRzLXYxLTEtY2M5NzYxMjg1MzhlQGltZ3RlYy5jb20N
Cj4gPiANCj4gPiANCj4gPiBUaGlzIHNlcmllcyBpczoNCj4gPiANCj4gPiBSZXZpZXdlZC1ieTog
THVpZ2kgU2FudGl2ZXR0aSA8bHVpZ2kuc2FudGl2ZXR0aUBpbWd0ZWMuY29tPg0KPiA+IA0KPiA+
IE9uIFNhdCwgMjAyNi0xMS0yMSBhdCAxNTo0NyArMDAwMCwgU3V5dWFuIFdhbmcgdmlhIEI0IFJl
bGF5IHdyb3RlOg0KPiA+ID4gUGF0Y2ggMSBpcyB2MSB3aXRoIHRoZSBGaXhlcyB0YWcgY29ycmVj
dGVkOiB0aGUgZXJyb3IgcGF0aCB0aGF0IHNraXBzDQo+ID4gPiBod3J0X2ZpbmlfY29tbW9uX2Z3
X3N0cnVjdHVyZSgpIGNhbWUgd2l0aCBmMWY1NWVkM2ZmZTQsIG5vdCB3aXRoIHRoZQ0KPiA+ID4g
Y29tbWl0IHRoYXQgYWRkZWQgdGhlIGlvY3RsICh0aGFua3MgdG8gdGhlIFNhc2hpa28gcmV2aWV3
KS4NCj4gPiA+IA0KPiA+ID4gUGF0Y2ggMiBmaXhlcyB0aGUgb3RoZXIgbGVhayB0aGF0IHJldmll
dyBwb2ludGVkIG91dDogdGhlIDMyLWJpdCBsYXllcg0KPiA+ID4gY291bnQgaXMgdHJ1bmNhdGVk
IGludG8gdGhlIDE2LWJpdCBtYXhfcnRzLCBzbyB0aGUgU1JUQyBhbmQgUkFBIG9iamVjdHMNCj4g
PiA+IGFsbG9jYXRlZCBmb3IgbGF5ZXJzID4gMSBjYW4gYmUgc2tpcHBlZCBvbiBkZXN0cm95Lg0K
PiA+ID4gDQo+ID4gPiBGb3VuZCB3aXRoIGEgc3RhdGljIGFuYWx5c2lzIHRvb2wgYW5kIGNoZWNr
ZWQgYnkgaGFuZC4gQ29tcGlsZSB0ZXN0ZWQgb24NCj4gPiA+IGFybTY0IChXPTEsIGFsbCBmaWxl
cyB0aGF0IGluY2x1ZGUgcHZyX2h3cnQuaCk7IEkgZG9uJ3QgaGF2ZSB0aGUNCj4gPiA+IGhhcmR3
YXJlLg0KPiA+ID4gDQo+ID4gPiBDaGFuZ2VzIGluIHYyOg0KPiA+ID4gLSAxLzI6IEZpeGVzIHRh
ZyBub3cgcG9pbnRzIHRvIGYxZjU1ZWQzZmZlNC4gTm8gY29kZSBjaGFuZ2UuDQo+ID4gPiAtIDIv
MjogbmV3Lg0KPiA+ID4gDQo+ID4gPiB2MTogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsLzIw
MjYxMTIxLXB2ci1od3J0LWNvbW1vbi12MS0xLTc4NGNlNDViNzgyYUBnbWFpbC5jb20vDQo+ID4g
PiAtLS0NCj4gPiA+IFN1eXVhbiBXYW5nICgyKToNCj4gPiA+ICAgICAgIGRybS9pbWFnaW5hdGlv
bjogRGVzdHJveSB0aGUgY29tbW9uIEZXIG9iamVjdCB3aGVuIEhXUlQgZGF0YSBzZXR1cCBmYWls
cw0KPiA+ID4gICAgICAgZHJtL2ltYWdpbmF0aW9uOiBEb24ndCB0cnVuY2F0ZSB0aGUgbGF5ZXIg
Y291bnQgaW4gbWF4X3J0cw0KPiA+ID4gDQo+ID4gPiAgZHJpdmVycy9ncHUvZHJtL2ltYWdpbmF0
aW9uL3B2cl9od3J0LmMgfCAyICsrDQo+ID4gPiAgZHJpdmVycy9ncHUvZHJtL2ltYWdpbmF0aW9u
L3B2cl9od3J0LmggfCAyICstDQo+ID4gPiAgMiBmaWxlcyBjaGFuZ2VkLCAzIGluc2VydGlvbnMo
KyksIDEgZGVsZXRpb24oLSkNCj4gPiA+IA0KPiA+ID4gDQo+ID4gDQoNCg==
