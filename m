Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32158606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=gq0vmWcG;
	dkim=pass (1024-bit key) header.d=IMGTecCRM.onmicrosoft.com header.i=@IMGTecCRM.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-IMGTecCRM-onmicrosoft-com header.b=XcqVrQvy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 92FBA10E209;
	Thu, 10 Dec 2026 12:14:25 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3E4FE10E209;
 Thu, 10 Dec 2026 12:14:14 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BA5mAID3468218; Thu, 10 Dec 2026 12:14:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 dk201812; bh=45/7/+322ntSJ/TNtMv4QIreTWWT4SsStkMwmFcjkTY=; b=gq0
 vmWcGPs5NupYq+CXND3rFY/Y5sBkMvp8NSDI+vXCAtqMAfcmwN46IpmkxcJt6juY
 4nJB1Vhy1mdDbvDkGtXR7wL03Q5Bin7yPyIAkuGy3lvxVr0fd3GJs+UqgY+yrwkE
 2YVQbkBum5R3F5pywNXwIuoEHqrDAl9SG+JKlm/tOfC1H9cHYXrMxHs87Tjk5X99
 z1k9LvX5GElawrTFpNrOFsd95k+5o7HUbJ+EYhp/hV58l0O2J0YBUg8mtOmcGyqe
 xEsCmE7F/Qft6uR3Fnkl4mrV1d+tEtD7eXcrzXNocJP++LQBh2YU4nFT/8tckZmB
 JXefXTHJAguIyAd8U1g==
Received: from cwxp265cu009.outbound.protection.outlook.com
 (mail-ukwestazon11021087.outbound.protection.outlook.com [52.101.100.87])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4je0ff27fy-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT
 key_exchange=secp256r1); Thu, 10 Dec 2026 12:14:07 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P+fTx5BINs1XrgVKy8uXjFu7jJsqA1D0iQs71Chq0tlmhlxtZpSj4rDHmzBRE8EDAD/M3BqKzhDwqJm2zBjTolKBrWXT97pRxHMAgUyMQVyRf4l4iKJOX8k4ojWOImEpuPPDOD334st7V2gPXvSGaBIhDDausxdQq1froQr1t9jgSr5rfU00fPR+tUDNMPOifeYc2H2jzDaviN6jbWkY0H3k6sX9XNt1TA3IVLQPJajwcB9uwmipMmHvrgMDPprSCILTIOVnE6CNgrxEQt5eiMbSjqfskGc5elQiRLhlGZ+LAzr7x3LuQdD8gKM6bKL9es9ykwWdPOYuS8Bljr2EXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=45/7/+322ntSJ/TNtMv4QIreTWWT4SsStkMwmFcjkTY=;
 b=bBnTIPhPaQp5XBGRU78o6QEmDfW6cLUexS4+BjdlVLFUkqdVIxpRsCsDGteIh+O4kcC6EutUPBA4fgoSE/3zTNUDs3jW4DN7C/6ivLq/sXB2DhB+wPey9eLT/h+tSCzjQq4/NMxDWt7yDzKDtnRhPvV0P58hQ1ZRPn3dfesG9G3F1l5I2qjeRaVXQPs7FtJiLMdOhxod2nwCU/5BBztrqKd7FZW0kYfSF/SN2rGWmYgnx4imJ7PUS5ejCQx5jaORAvF+x5zaA6ph38+RaoWg2HDm54uidNZ2r1qzu2LzaWxGwgxPdcERmcMMKpbTShyu5b3611u7u7Gr2tEtTjx3Kw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=imgtec.com; dmarc=pass action=none header.from=imgtec.com;
 dkim=pass header.d=imgtec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=IMGTecCRM.onmicrosoft.com; s=selector2-IMGTecCRM-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=45/7/+322ntSJ/TNtMv4QIreTWWT4SsStkMwmFcjkTY=;
 b=XcqVrQvyGkEI9VQgo/w6k1If9iKM4RDz1eqct0TXflTouF+21XOkkeyQJX743jPQ70eaSHq8lmX7CeFj/03/dsCnkpYyP9uyeE6ze7W2e+6i5J/iAE/N8zbHb3c3kqs1A0TJbQdglluJxFkFCpT0Tkpra7RzFUcvDnhxzleZ9+Q=
Received: from LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:2ee::7)
 by LOYP265MB1920.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:e2::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 12:14:06 +0000
Received: from LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM
 ([fe80::3ee9:8c49:ba94:4237]) by LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM
 ([fe80::3ee9:8c49:ba94:4237%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 12:14:06 +0000
From: Alessio Belle <Alessio.Belle@imgtec.com>
To: "ville.syrjala@linux.intel.com" <ville.syrjala@linux.intel.com>
CC: "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "imagination@lists.freedesktop.org" <imagination@lists.freedesktop.org>,
 Luigi Santivetti <Luigi.Santivetti@imgtec.com>
Subject: Re: [PATCH v4 17/20] drm/imagination: Fix kernel-doc for
 pvr_mmu_op_context anonymous structs
Thread-Topic: [PATCH v4 17/20] drm/imagination: Fix kernel-doc for
 pvr_mmu_op_context anonymous structs
Thread-Index: AQHdiJ/0RYFkTBeSFUW+REfC0B0ADg==
Date: Thu, 10 Dec 2026 12:14:06 +0000
Message-ID: <55e665b8d326087c5a4500a82034566fac040a83.camel@imgtec.com>
References: <20261118214518.29317-1-ville.syrjala@linux.intel.com>
 <20261118214518.29317-18-ville.syrjala@linux.intel.com>
In-Reply-To: <20261118214518.29317-18-ville.syrjala@linux.intel.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=imgtec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LO0P265MB7076:EE_|LOYP265MB1920:EE_
x-ms-office365-filtering-correlation-id: 5c4eb9e5-458c-4ecb-76af-08df56b71683
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|56012099006|4143699003|22082099003|18002099003|10067099003|261026121527099003|261028144727099003|261022075727099003|261022115727099003|261021121427099003|261022105027099003|261021123027099003|261102124527099003|261102123227099003|261009223027099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info: LLoR2ZV8+SWzuu/HvfOZTojAOS54tIUZw1RGak+xUd1+lF5XPEevheqQcYBWb6vAH8yPMtunK3vwCyeFSvMTgCr/5wff4I+kMOG3R7NxSvMolVkwzehdwmqx6Pp6Hg5uabUG0DnExp/n2S8HnVy0TjXHrxyfTcInOm6pFFtM6ushhuWjR8xkU+rRc06sgvvqtd0xUvE9CfInmoMcdnY/ofTabScwnc4nTzDlOIG1r0ountinvgYVIds6pFEg7OShe0IbKE6E0DbrFBcsdwOSJ91wTyURBrmblfaL47ZlLjb/rXm/xoIAEYL0XWgCBJ3U3PqgGYM7+wsZlWPLnhSNfuJjMoY5BjjfwDY0RoqIGZBvcbh4NvAWaziq4p44DLl3w0G/0BzhhGrouoYgw0rGoIrcIkMqs/nHmnM0pq+3FMaeiOHaV54a73r3CCklBaNwIAiju9wp+Ivpem9TvDXtL3oySRVsp+epelNUrRlgcNX9bqn5OioYv9ceOvLHYS6YHMGkJ/0hxNxyQMtXmsMR8ZCVITudt9apTYhd74cOyOlI0TqcRFlISvmQkEXPHf2BDj3lUtnaTijN6BUfXXMb2Bh+jqlRz4udo6zNOB84xlaxLDrE1G9Iwf6vZMWAGqObWRLIGkWhm41zIHc5Tja2XXbA4a46pLjMmQpQPDLdtW9uFoV1H3F8Fd+lMIFXiRWj5cqM7XODgS1K3Lb7s9+SCmgI0YtGYvnm3aM6XiGB7zA=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(56012099006)(4143699003)(22082099003)(18002099003)(10067099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022115727099003)(261021121427099003)(261022105027099003)(261021123027099003)(261102124527099003)(261102123227099003)(261009223027099003)(261026140227099003)(38070700021);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?L2Fxb01Yd25lN0s0b2ZZN05McW01NHE1VVZwT0JyMGJmVFhEeStjMmEvNlpo?=
 =?utf-8?B?N1RJOE9PNkw5SjNDM25WOFRFTGJQcVAwOTFod05zMk5LUkppNXg1cXVZREFy?=
 =?utf-8?B?MjlRMzcvZ1MyaUx6MUI0SnNVQ0lrUStEWmkxMHpiOU1hd1Rzd2g1alcrd3Jn?=
 =?utf-8?B?Q1BjR3NibzhwdmhQWkhJUmpqUTA1dGlpOWJnQ2hMcEFTTTNROXR0bVZiMkNa?=
 =?utf-8?B?amFnQ0VjUGNSZU9QbU1oZzkxNlpFK1ViSmtUR051WTU5eTY5S3Iza1BMYjNZ?=
 =?utf-8?B?eWpzeUIreTdOQlFwcFZteERBNDVxd3VlQVFSajc2OFhnN1d3SkduVGpWc0Rx?=
 =?utf-8?B?cHdDQVYrMmp6RFd1Vnp2c01oYXJBdkJNZmJmZWxQbnVWVkM3cUJTR0VFMkd4?=
 =?utf-8?B?eWVtL29nWllXS3VEbVpiWUYvVnBpTzVBWUxqVmdINXlHVFR4cm8wUXMvQmQ1?=
 =?utf-8?B?VGpCN0tQMTlhZi96RG0yQWNxSVJ5emQ1bmMvR3dYREZtTWpOdXJnRWtpWHVo?=
 =?utf-8?B?S0FsbnVpQUE3SlFOemJ5cEVneC8vMkw3dDJlWVJhOUZMSlBWUTA1Z04wRnNr?=
 =?utf-8?B?Mi9uUklIa0E0K1VNMXdVVTk2eWFQZG15UjU0eGNqSDh2K2VnczhxQjhXWXNa?=
 =?utf-8?B?clNXVklkak1aL2JXbEVuYXNsTjlzM0ZqNlNhemlKQ2tMMWJTY2FpcFY1TG5i?=
 =?utf-8?B?b0VqbGU5UUk5cmdvdm9VOENFRThaZzFRVVBSZDI3R0Q2VWozRVhra3lGQjFO?=
 =?utf-8?B?V2NwTGdyQ2RnZ2lUT3k3L1Zha1NESDFtZloya0podkI4QUx2Z09ON2tINGJP?=
 =?utf-8?B?UFA1bW5vWXNGOGswM2UxQzhkU2w1SWlqYTFiMTBBQ1BRc1R0RlRaNTducWJG?=
 =?utf-8?B?MVhBU09iN1BDU0ZzN1gyS0JvM01GWkhkbEJaeVRHNHlKR2ZoR3BLbWZoSzBI?=
 =?utf-8?B?VHlGUWxGZEVYQllnL2dmMGsrR2RUQkZVSUdObGt2YUZyb012eVFsU3pONktz?=
 =?utf-8?B?eG1SV2U5ZS84ZXY2bEtvRzZHemIwK2hQOVdINWsrZ3ozL3ZFSFkzWUpPMmIr?=
 =?utf-8?B?ZCtKVGg2OTZ2RjBPN1pvNlpBMXpGQVgzVmovSXpDR0k2V2NjeWNzbzNWVlA2?=
 =?utf-8?B?QnJ2T1BQeldmV2pHbXhvNVhFenhhV0xyZzllUGpHMXQ3ZVhsNllkb0xsNWds?=
 =?utf-8?B?Z08wMnkvYzdlNUQ5WERtZHNJNlFrUFZrVTdEazJZRXdPem14ZzlaN1NZMWFM?=
 =?utf-8?B?ZjdJSFdpUjRuUEdIY05PS3NrUURGMExxaGxrbnB1bkNSaElwcWx1ZzBncDcy?=
 =?utf-8?B?UXhHMHZaaEJ3M05Qalg2WFBIM1Nrcy9jZFVKUlpIYmRzYzJ2NTJ4aDY2dGhR?=
 =?utf-8?B?Y000RFFHenVhRVlWSDNvdEhKQjBUVDAwVnlvcmdpNzFJVHJENWJwS1liRDBn?=
 =?utf-8?B?aHJjMlFUbVQ0S3FMTUg4cXhDcWZyUURxeFhSWU1uZ3RjdzJ5bFJRNkY4NGhD?=
 =?utf-8?B?SnhoRjZiT0x3blBnZGtjNkNvdjU0elF4WEJrTWhkbzJuZ3lQeXJnRzRxNGtF?=
 =?utf-8?B?T250QzFhb0FYcEhsTkxORTZZVDBqNFhwcHV6VHFzd2p1NkRxRFVHc1NiaWxr?=
 =?utf-8?B?dzdudFcyYlozVGFoQlZjOHJkVk5nR0ZhZkZVck1aSjlYbDMxK0VKbmVoaERO?=
 =?utf-8?B?dUI2Qjh6RmRtb3BPY2Zpci9SRHgybFR1dUg0aXk4SXZsNGFHem8zZXBPYnk3?=
 =?utf-8?B?ZmhGM25kUnNqcWNESnJVYVJMeG5wbWQvQzdDenpITUp1RmNsQVNKQjZBR1pq?=
 =?utf-8?B?Mno5WUQ3TmRTNTRzUTQ2aFdsTEtnS3IyTTdQZ0R0eFp5M3R2K1VtS0U2SzlV?=
 =?utf-8?B?NmRINW9XZENxVE9JUkFCdWlLRnJtSXIvNVVncGdwM29pbG8zNExmVlBRU1pj?=
 =?utf-8?B?emZCRy9ZNzQvam5zbU1OMDIxMkxBdnJDZ25FQ2Ntc2ZqbVlNN1ZFYmNuYTRy?=
 =?utf-8?B?cS8vK2dQWDdXaTNnMTgxTXh5QVJaNjhEZXdIZVVQdXR1b3JSTFJDbFErSXBM?=
 =?utf-8?B?TGNLWWZHSS9HR0FsamxxTS80ZmM2T2hFeTRnN2FMeEk3NUxMYnppWEZqQzd4?=
 =?utf-8?B?ejhiblI4M3dzd0wwVlZlTU51RjFXNlhLL2J0czVjSUxZZlpta0JkRW9Ma094?=
 =?utf-8?B?NFpVeFZpVHBrYTB0Vkk0YUcwK3BWUURIbER2bitTS0tEMzdJZTFFaVV3VGNO?=
 =?utf-8?B?NzRtenVqeE1kR2FKZkwrSm1ibU0vQjVCUE5OQWNuS3lKMVhvMGFzbTJDWjkz?=
 =?utf-8?B?N2VvNnp4djBCVENMdUpiNkRvUEhDd3o5YkpsL0hGYzVrRkpSbkNleXQ4ZmNI?=
 =?utf-8?Q?9AZje9JGRMPdr4as=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <E68602AE1EDEAE4EADEBDE73CAF6C601@GBRP265.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: YcNOj3RuSBdNWy8xy7T8sV6LlosGQW6QP5RTbmY4Ixsk08DxcxFQvtH0lW/62p2Ow+Vl1kvYz+7IsVXZzFhaVvwsyuhC7sUHlQ976vHGr7pjRFO+9KKFXkmRvUCRDYUtj0o+WXQQgyXGY2Hi3bS7zcwk3LbIjQvFaKuPnWpbXv4pD5e8x+MfbJfBMSUe0mKkopCZuykvnCsC1o5LGnPOrZTeFFHHK+Wr2gCgYI598gHFhC3wC3QpCWNzrTuzdOq4vM4jas3hDqvWKJlKfAE5rT83UmpX2w6TMkqLewLIwCkNF4eqYimmAr2OaUm1LM5Kin6WEu6pHewVn9vySwuyjQ==
X-OriginatorOrg: imgtec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c4eb9e5-458c-4ecb-76af-08df56b71683
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 12:14:06.6304 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0d5fd8bb-e8c2-4e0a-8dd5-2c264f7140fe
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 6cFqFND/H+JyM8ijX4zWLHHWVCxW741ZRaCGE8n0/RZk/yC76N+/BAs97DI7CMZwbZlgcqsXjALjjRu4BOMGl74e2gd2KuEAKjNS842nQJQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LOYP265MB1920
X-Authority-Analysis: v=2.4 cv=dtZOmFg4 c=1 sm=1 tr=0 ts=6b1a9790 cx=c_pps
 a=6G4BBgnMSzTrM2KJNYNWeg==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=NgoYpvdbvlAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22 a=QyXUC8HyAAAA:8
 a=r_1tXGB3AAAA:8 a=e5mUnYsNAAAA:8 a=ElqqIlHIeu0LXQKixecA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OCBTYWx0ZWRfX5zbKQpwI9KgO
 fJgokg4sTRm+0kxJKq5h/1QXi7JEGJaDjBi+ScYykA9GGoYDU2qPEESwNlfY2NgjIBdd6K9MC8c
 PzTOMdLfczpn4mPQhn9oSq0TD5TGtzPMiMu8lqnQPqI2b2PAg520ye0F53BAz/qxR9/CqhFAQ+5
 wWJWwA37quMNWAwsXTtd2jZ6Qs/iX0VKYu2IcnjWVPJldbLXDyuhnUztVU6r79nwlilGqoUWZtZ
 CjSZ+9DNRjUR2dWtWZbNbjzHNg+Kx1NJAOAdTKW1hxq09vOy024qS79C1cfXahu85noocdaxAXK
 j4xQnMTEhI293L2aUhT8mQNP/jvDQv3MES1Bs/bnU5MDz4lLAAxUm6f4az2p1p6LFKG5iwumlwG
 69AjTls6zdFcY6KYnf2g3lqKuyuz6ezvH+SMk2x9X/s064XhIFfDveJ1aLqFv8iPVy/5UkB0ShS
 rKL2qw7xMd//byPf+HQ==
X-Proofpoint-GUID: MkZC1Gv20e1yLEQ6RytISXtkfQ89Cxxq
X-Proofpoint-ORIG-GUID: MkZC1Gv20e1yLEQ6RytISXtkfQ89Cxxq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OCBTYWx0ZWRfX/bNolqpOYYJN
 QogowYtm8kJ9LqFqdUJJfSK/QpWb2eHhGHES7Ivm+XI6ae7mincLWgl46rtfwPeewPueVO/vu5f
 QvW5+ztX6qOzJntlvDCHUqTiA2oXbhg=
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

SGkgVmlsbGUsDQoNCk9uIFdlZCwgMjAyNi0xMS0xOCBhdCAyMzo0NSArMDIwMCwgVmlsbGUgU3ly
amFsYSB3cm90ZToNCj4gRnJvbTogVmlsbGUgU3lyasOkbMOkIDx2aWxsZS5zeXJqYWxhQGxpbnV4
LmludGVsLmNvbT4NCj4gDQo+IFc9MSBidWlsZHMgd2FybiBiZWNhdXNlIHN0cnVjdCBwdnJfbW11
X29wX2NvbnRleHQgZG9jdW1lbnRzIHRoZQ0KPiBtZW1iZXJzIG9mIGl0cyBhbm9ueW1vdXMgbWFw
IGFuZCB1bm1hcCBzdHJ1Y3RzIHdpdGhvdXQgdGhlIHN0cnVjdA0KPiBuYW1lIHByZWZpeC4gVXNl
IEBtYXAuPG1lbWJlcj4gYW5kIEB1bm1hcC48bWVtYmVyPiBzbyBrZXJuZWwtZG9jIGNhbg0KPiBt
YXRjaCB0aGVtLg0KDQpXPTEgYXMgaW4gc3BhcnNlIGJ1aWxkPyBJIGRvbid0IGdldCB0aGlzIG9y
IHRoZSBvbmUgZnJvbSB0aGUgcHJldmlvdXMgcGF0Y2ggZnJvbQ0Kc3BhcnNlLCBidXQga2VybmVs
LWRvYyBkb2VzIHJldHVybiB0aGVzZSBhbmQgb3RoZXIgc2ltaWxhciB3YXJuaW5ncywgdGhhdCBj
YW4gYmUNCmZpeGVkIGFub3RoZXIgdGltZS4NCg0KPiANCj4gQ2M6IEFsZXNzaW8gQmVsbGUgPGFs
ZXNzaW8uYmVsbGVAaW1ndGVjLmNvbT4NCj4gQ2M6IEx1aWdpIFNhbnRpdmV0dGkgPGx1aWdpLnNh
bnRpdmV0dGlAaW1ndGVjLmNvbT4NCj4gQ2M6IGltYWdpbmF0aW9uQGxpc3RzLmZyZWVkZXNrdG9w
Lm9yZw0KPiBTaWduZWQtb2ZmLWJ5OiBWaWxsZSBTeXJqw6Rsw6QgPHZpbGxlLnN5cmphbGFAbGlu
dXguaW50ZWwuY29tPg0KDQpBcGFydCBmcm9tIHBvdGVudGlhbGx5IGNsYXJpZnlpbmcgVz0xIC0+
IGtlcm5lbC1kb2MsDQoNClJldmlld2VkLWJ5OiBBbGVzc2lvIEJlbGxlIDxhbGVzc2lvLmJlbGxl
QGltZ3RlYy5jb20+DQoNCkRvIHlvdSB1c3VhbGx5IGFwcGx5IHBhdGNoZXMgZnJvbSB0aGlzIGtp
bmQgb2Ygc2VyaWVzIHlvdXJzZWxmIG9yIGNhbiB3ZSBwaWNrDQp0aGVtIHVwIG9uY2UgdGhleSBh
cmUgcmV2aWV3ZWQ/DQoNClRoYW5rcywNCkFsZXNzaW8NCg0KPiAtLS0NCj4gIGRyaXZlcnMvZ3B1
L2RybS9pbWFnaW5hdGlvbi9wdnJfbW11LmMgfCAxMiArKysrKystLS0tLS0NCj4gIDEgZmlsZSBj
aGFuZ2VkLCA2IGluc2VydGlvbnMoKyksIDYgZGVsZXRpb25zKC0pDQo+IA0KPiBkaWZmIC0tZ2l0
IGEvZHJpdmVycy9ncHUvZHJtL2ltYWdpbmF0aW9uL3B2cl9tbXUuYyBiL2RyaXZlcnMvZ3B1L2Ry
bS9pbWFnaW5hdGlvbi9wdnJfbW11LmMNCj4gaW5kZXggNDk0NDM2ZTY3M2JmLi5jMmUxYmZmYTAx
NGMgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9pbWFnaW5hdGlvbi9wdnJfbW11LmMN
Cj4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2ltYWdpbmF0aW9uL3B2cl9tbXUuYw0KPiBAQCAtMTM4
OCwyNCArMTM4OCwyNCBAQCBzdHJ1Y3QgcHZyX21tdV9vcF9jb250ZXh0IHsNCj4gIAkvKiogQG1h
cDogRGF0YSBzcGVjaWZpY2FsbHkgZm9yIG1hcCBvcGVyYXRpb25zLiAqLw0KPiAgCXN0cnVjdCB7
DQo+ICAJCS8qKg0KPiAtCQkgKiBAc2d0OiBTY2F0dGVyIGdhdGhlciB0YWJsZSBjb250YWluaW5n
IHBhZ2VzIHBpbm5lZCBmb3IgdXNlIGJ5DQo+ICsJCSAqIEBtYXAuc2d0OiBTY2F0dGVyIGdhdGhl
ciB0YWJsZSBjb250YWluaW5nIHBhZ2VzIHBpbm5lZCBmb3IgdXNlIGJ5DQo+ICAJCSAqIHRoaXMg
Y29udGV4dCAtIHRoZXNlIGFyZSBjdXJyZW50bHkgcGlubmVkIHdoZW4gaW5pdGlhbGlzaW5nDQo+
ICAJCSAqIHRoZSBWTSBiaW5kIG9wZXJhdGlvbi4NCj4gIAkJICovDQo+ICAJCXN0cnVjdCBzZ190
YWJsZSAqc2d0Ow0KPiAgDQo+IC0JCS8qKiBAc2d0X29mZnNldDogT2Zmc2V0IGludG8gQHNndCBv
ZiB0aGUgc3RhcnQgb2YgdGhlIG1hcHBpbmcuICovDQo+ICsJCS8qKiBAbWFwLnNndF9vZmZzZXQ6
IE9mZnNldCBpbnRvIEBtYXAuc2d0IG9mIHRoZSBzdGFydCBvZiB0aGUgbWFwcGluZy4gKi8NCj4g
IAkJdTY0IHNndF9vZmZzZXQ7DQo+ICANCj4gIAkJLyoqDQo+IC0JCSAqIEBsMV9wcmVhbGxvY190
YWJsZXM6IFByZWFsbG9jYXRlZCBsMSBwYWdlIHRhYmxlIG9iamVjdHMNCj4gKwkJICogQG1hcC5s
MV9wcmVhbGxvY190YWJsZXM6IFByZWFsbG9jYXRlZCBsMSBwYWdlIHRhYmxlIG9iamVjdHMNCj4g
IAkJICogdXNlIGJ5IHRoaXMgY29udGV4dCB3aGVuIGNyZWF0aW5nIGEgcGFnZSBtYXBwaW5nLiBM
aW5rZWQgbGlzdA0KPiAgCQkgKiBmdWxseSBjcmVhdGVkIGR1cmluZyBpbml0aWFsaXNhdGlvbi4N
Cj4gIAkJICovDQo+ICAJCXN0cnVjdCBwdnJfcGFnZV90YWJsZV9sMSAqbDFfcHJlYWxsb2NfdGFi
bGVzOw0KPiAgDQo+ICAJCS8qKg0KPiAtCQkgKiBAbDBfcHJlYWxsb2NfdGFibGVzOiBQcmVhbGxv
Y2F0ZWQgbDAgcGFnZSB0YWJsZSBvYmplY3RzDQo+ICsJCSAqIEBtYXAubDBfcHJlYWxsb2NfdGFi
bGVzOiBQcmVhbGxvY2F0ZWQgbDAgcGFnZSB0YWJsZSBvYmplY3RzDQo+ICAJCSAqIHVzZSBieSB0
aGlzIGNvbnRleHQgd2hlbiBjcmVhdGluZyBhIHBhZ2UgbWFwcGluZy4gTGlua2VkIGxpc3QNCj4g
IAkJICogZnVsbHkgY3JlYXRlZCBkdXJpbmcgaW5pdGlhbGlzYXRpb24uDQo+ICAJCSAqLw0KPiBA
QCAtMTQxNSwxMyArMTQxNSwxMyBAQCBzdHJ1Y3QgcHZyX21tdV9vcF9jb250ZXh0IHsNCj4gIAkv
KiogQHVubWFwOiBEYXRhIHNwZWNpZmljYWxseSBmb3IgdW5tYXAgb3BlcmF0aW9ucy4gKi8NCj4g
IAlzdHJ1Y3Qgew0KPiAgCQkvKioNCj4gLQkJICogQGwxX2ZyZWVfdGFibGVzOiBDb2xsZWN0cyBw
YWdlIHRhYmxlIG9iamVjdHMgZnJlZWQgYnkgdW5tYXANCj4gKwkJICogQHVubWFwLmwxX2ZyZWVf
dGFibGVzOiBDb2xsZWN0cyBwYWdlIHRhYmxlIG9iamVjdHMgZnJlZWQgYnkgdW5tYXANCj4gIAkJ
ICogb3BzLiBMaW5rZWQgbGlzdCBlbXB0eSBhdCBjcmVhdGlvbi4NCj4gIAkJICovDQo+ICAJCXN0
cnVjdCBwdnJfcGFnZV90YWJsZV9sMSAqbDFfZnJlZV90YWJsZXM7DQo+ICANCj4gIAkJLyoqDQo+
IC0JCSAqIEBsMF9mcmVlX3RhYmxlczogQ29sbGVjdHMgcGFnZSB0YWJsZSBvYmplY3RzIGZyZWVk
IGJ5IHVubWFwDQo+ICsJCSAqIEB1bm1hcC5sMF9mcmVlX3RhYmxlczogQ29sbGVjdHMgcGFnZSB0
YWJsZSBvYmplY3RzIGZyZWVkIGJ5IHVubWFwDQo+ICAJCSAqIG9wcy4gTGlua2VkIGxpc3QgZW1w
dHkgYXQgY3JlYXRpb24uDQo+ICAJCSAqLw0KPiAgCQlzdHJ1Y3QgcHZyX3BhZ2VfdGFibGVfbDAg
KmwwX2ZyZWVfdGFibGVzOw0KDQo=
