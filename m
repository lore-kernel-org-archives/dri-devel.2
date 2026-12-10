Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 387DF606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:27:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=ilentx5v;
	dkim=pass (1024-bit key) header.d=IMGTecCRM.onmicrosoft.com header.i=@IMGTecCRM.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-IMGTecCRM-onmicrosoft-com header.b=FeAorori
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9347A10E2CA;
	Thu, 10 Dec 2026 12:27:33 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2C94510E2CA;
 Thu, 10 Dec 2026 12:27:22 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BA7Q1J13649116; Thu, 10 Dec 2026 12:27:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 dk201812; bh=np2Zvr83Ixwz3AH2i+cQOXu4tIDT3D2Q1ZW/pf4nKl4=; b=ile
 ntx5vEtlhw20eSkASSWBeSAcno/zhhkPZsbDHbRX6CpiZkjB7CpGoTgoIl5z2z+Y
 Fs+rHh523QDmWQVomcwOrQYNZh3AEoIP2wpKRFVsdFzWF9AlYNnbZ5zwrh1aUZOB
 hSSOPmPgo6wl+r8Je7fGvuAM2RyDvfvZHN4FeWdyHYMjPd5s6g5Yl88jmSff7jvl
 evOtToxu9k12ij2PB1tT53DVxWQDWcP24qzAfoK/R/XZxcNAGZ3hY4JmwU++nIbo
 czNB/fM9Cwp4uomPvRi1R4ZdrkRxNmm7UMWiP8LYslRDXua3C4o3fM31pJmz+HeJ
 Lrhc31EgEDWS/c1WfmQ==
Received: from cwxp265cu008.outbound.protection.outlook.com
 (mail-ukwestazon11020111.outbound.protection.outlook.com [52.101.195.111])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4je0ff27s2-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT
 key_exchange=secp256r1); Thu, 10 Dec 2026 12:27:08 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AeRCAnQN4RYSn6VVm0r+6ckRBTF1Tv+k87W00CX16FVPPAtwdAauTgc4B6Ib9dMb7TzJEPdxtKC3D+u1y4HPUZh4Rca9X9uHI/Q9D0PO2poZKX6Kjc2qw7Pz+7WO1vNcNXAHuXq8gJujZJ19Ohn2eg3Yt3Gdo3L4NOrsY/VMFJINP+s4JLjCA1JeRtBlesmEmNE1sHUnr4j/JckP4ynWRmYqDsN3S4RX8EKujirG462O+f2MPplJAr4EOEOCv1H7swW5Lh7ImgOdERuaMyuZkM6GKn1CF0X+7GglHU/CChX0yjUx9QGQveHl4oQF5NULPXLl7aB7IIaBaJJlhsGVqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=np2Zvr83Ixwz3AH2i+cQOXu4tIDT3D2Q1ZW/pf4nKl4=;
 b=LG6VBx+md5Fc5I6LBzOn1+8dP70A7zJ9yYPQYTwR7KIYyDTPKMm6MOocfqxtPpSsODVMS2QAZ/cPwjfzdzCygdgTdguxdy3sE5OQcFnBPI374UkXkbkt8fhGyrURcBeTDI7Tn4G7Lpq6cGLVicom3xzaTx9AtTwLA14Su/aLDhSycsh2Bq+F4ZpKYfu7d+PJgdPR6TAvSePa8e9wpStpskXTF4uzD6FF56PfgPO9KQ2aet40Je5GtJZc8aGEq8orSAhmLRY6BcmvSIAxXnDsNrZcTIuZD7M0O2DGHM7yllFLjT1MxveM4xsdQxgUaiSaq8dFlZPZqjgDXxIjroOcqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=imgtec.com; dmarc=pass action=none header.from=imgtec.com;
 dkim=pass header.d=imgtec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=IMGTecCRM.onmicrosoft.com; s=selector2-IMGTecCRM-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=np2Zvr83Ixwz3AH2i+cQOXu4tIDT3D2Q1ZW/pf4nKl4=;
 b=FeAororih16RX3KlIpNPA/gHpect+RUH9wzgW4hx2hPF2A17l3SrCe1QyhVZzYdEY0zHbXr7IIwA56cTJeNh0G+58+5cTur0LJckUJfKsEOHHD27sPjgrPg+w2wzb/zldLkF5ZmgYD1CExqfxS3fXmyqO9ZRc7eIPSZi3TNY7mU=
Received: from LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:2ee::7)
 by CWLP265MB5772.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1b2::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 10 Dec
 2026 12:27:05 +0000
Received: from LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM
 ([fe80::3ee9:8c49:ba94:4237]) by LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM
 ([fe80::3ee9:8c49:ba94:4237%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 12:27:05 +0000
From: Alessio Belle <Alessio.Belle@imgtec.com>
To: "gye976@gmail.com" <gye976@gmail.com>
CC: Luigi Santivetti <Luigi.Santivetti@imgtec.com>, "tzimmermann@suse.de"
 <tzimmermann@suse.de>, "imagination@lists.freedesktop.org"
 <imagination@lists.freedesktop.org>, "simona@ffwll.ch" <simona@ffwll.ch>,
 "opensource@mtcoster.net" <opensource@mtcoster.net>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "airlied@gmail.com" <airlied@gmail.com>,
 "maarten.lankhorst@linux.intel.com" <maarten.lankhorst@linux.intel.com>,
 "mripard@kernel.org" <mripard@kernel.org>,
 Brendan King <Brendan.King@imgtec.com>
Subject: Re: [PATCH] drm/imagination: Don't retry a failed unmap in
 pvr_vm_unmap_all()
Thread-Topic: [PATCH] drm/imagination: Don't retry a failed unmap in
 pvr_vm_unmap_all()
Thread-Index: AQHdiKHDRMvWz93hsUSGJk3mOsaCxA==
Date: Thu, 10 Dec 2026 12:27:05 +0000
Message-ID: <4b40967e490164aae89911c15208a4b90fa77fca.camel@imgtec.com>
References: <20261015-pvr-unmap-all-loop-v1-1-54c676d41269@gmail.com>
In-Reply-To: <20261015-pvr-unmap-all-loop-v1-1-54c676d41269@gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=imgtec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LO0P265MB7076:EE_|CWLP265MB5772:EE_
x-ms-office365-filtering-correlation-id: 92c6c6bb-56e0-4f28-0304-08df56b8e679
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|7416014|23010399003|366016|1800799024|261009223027099003|261021121427099003|261021123027099003|18002099003|261102123227099003|22082099003|56012099006|261026140227099003|261022115727099003|261022105027099003|261026121527099003|261028144727099003|10067099003|38070700021;
x-microsoft-antispam-message-info: hAGqIiLnGaNrpmESqqt2hDtwBPJSfCeakVzuG30giEPoGC6bTNOsgEuxwmrkjMz8duEP3Xix6ZJLhaZYNXs1hst4OJBtGu+NTbgh354bhQqdnzH6HXUDFUCcZN7MAmmc0folIWEhnK5J5fW8WAd5lI4nDBmVmidtFNpbg5ktjN43Xg2XJUO0VcqC5vuiV95K0Ey1iYJqwIF3eZAO5hSj6bT5hLHSxrfTkSLXS3aa6nXLy3X+4ODdriyh3C5wqzdSCgSySQBUSemhyKyh31ApGrWZMTvCFzr/u1x+yJRqSnWpVOmDG1oUtHPwhYyJAc5xKwqP1vFM0p+f+AtNnfFDWGQ51wXZqCW2XgIfQnW4+gX19J3dsZmENXxddqG1SCdQevRPFmNOQ2ibAh1XIncppRQOTXQ9CUNG5lIXasyFq63iLUMUScuQrzc8mjCK99B86p/urem7ywYOncAHBGaIwjc/QT7P4FcFC3P8fNdxfrGBOGR/bvmwXlERmbJKwNMrJCPwMo9VwVWVhR+uEWDgoKfQ6zKHRXFWCPSyykNCqApyu3imeYeTBERCyW13S0TrtugYA/+26MeoCWIDZksueNtMPthQBbx/9gFRdyH9oJJNUK43Q1swy9qPKQO4RSsIxg+ZcTu8OwtCWLyqRNMkscABtLqcdqHTmGjhmwFrJpg=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(261009223027099003)(261021121427099003)(261021123027099003)(18002099003)(261102123227099003)(22082099003)(56012099006)(261026140227099003)(261022115727099003)(261022105027099003)(261026121527099003)(261028144727099003)(10067099003)(38070700021);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?M253dEtvSmN3bHE2a2ZkeDNRaktvQi94eTNYZExxaWp3ZnlQWndZNkdxWTVY?=
 =?utf-8?B?OWFrVHBGSWdhZkZaMXZaU0FPaWVzM0NHaW1DL1R4NERYemh6RFRBbzJZaXpD?=
 =?utf-8?B?T0ZIclp0N29BTHZSTGh2cjZnZHVZK04yYzkrbWlCT0oxRTdERHExT2VsSXY3?=
 =?utf-8?B?N2c4cXVCQmlFTG1kSnpIZmJaakVWbGZPamxKOVB4Zjc3TDd5SEp4MThJNjFB?=
 =?utf-8?B?c0JVbUhxMGVtRElvVGdLN3BrcmhwRExBdFY2Wndad2lVUlBpZzhXbDd0eldH?=
 =?utf-8?B?dnJCK2MvYllmNXRDTlo2aUxrS21VenpMU01SaFRQQkp2ek9waTZERWNUTTUv?=
 =?utf-8?B?ZUpzL0ZOUmVsK0xYS3FwK1VwUVUzR3RFR0ZJdkdkSTJ1VDdFYyt3MzdYUDYz?=
 =?utf-8?B?UytFL2o0MTVvRTJLT0R0cWtoWENRbkZmWWkzMFVwQ1k2TUZ1TzZMTVlCQmFy?=
 =?utf-8?B?bWNvNWxYcGFWZHBHanZLcGsxdmE4UHJuMTlVWkhCNFpCckFwRHk1KzdTT09i?=
 =?utf-8?B?VGRkRGkvVEFBbkdqcG9iOEhFVnV6MnZhZmYzNnZhM3dVSGFpdENxV1BBT2VU?=
 =?utf-8?B?MDZ6MlJlRjRRQk83YTY5R2I3NTllVEtUVlhqWFhKVVVSbE4vdVduemw0RCs3?=
 =?utf-8?B?enVnUHV1L1A3SUFHeE5keFhnVDMrZkNTMHRBT21JVkJGZGJWRk5iTVhORlJn?=
 =?utf-8?B?NFBzRW9TazVEeFVwcTVUOGphajBJa3JUMUFhSjRhRERIVUN0L0ppMlhGVGRT?=
 =?utf-8?B?a1c1RXV5UE55YTNJVkcrQUJIZTZFVkNnTUxnTUxOZGJtaGRVK0tDejI1SkN4?=
 =?utf-8?B?MlZtbFBLZmt1MnRwelhvdzBLaytyN1c5T3hIbE1sdHRadVk2VmtkbGRHQi84?=
 =?utf-8?B?enljVWhhTWRvQ2pKdDBGK2d4bHozUjFsb2NpM0xxTDdqcjVySGpwa0t6SFRy?=
 =?utf-8?B?Vk8xdVR2MUtZS0RTQmhKWHNjVTJOMTh6VHhXQ0pYWjZPemM3TDBvTDRGbUpB?=
 =?utf-8?B?aUM3ak55cnh1dWI3UURUUDkzNE1xeng1TFFYUy9yQStVM05XM1I3Q0dEdE1V?=
 =?utf-8?B?UmgycHZLYWIrWlREQWhqbm9YN1hWU25sTEdwbWF4RURrblFNdWJ0YlE0bytZ?=
 =?utf-8?B?WFp6L2dPSXR1bmJVUGwwSFRHTXdXNCtZMXB0eFMzekRuZDNUZVFVemQyNGlP?=
 =?utf-8?B?OXd1akg4cS9qeTAyb3o4a25LT0tnOXR1WnJJYzQzaHZJOWx1ZDVVSGN0RGp1?=
 =?utf-8?B?akRVQmQrVnRGaFlSeloxK2FPSlJtaW1nU203b2pwcHJlb2VlOVNHRnM3b092?=
 =?utf-8?B?Y2cxTjFRMTBCRVBHSFVKYlJoUXhxS1lIeDZUV0hOTVVoOVloOElteUx6dkZC?=
 =?utf-8?B?cjhZOEF6REVMWlhid01pVnk3bDlhNC9NTjBwN0MyMnMvZ3FFWEF1Wm5haHps?=
 =?utf-8?B?dTV1NzFZUi9SSGRyMTdSdlhQdWdDaDNVK0hYWjlTb0lodlhxaUhtZktSTWp1?=
 =?utf-8?B?ZXMxUzRydFFkWGo0WVNDcEZ3N0NSL3V0RW9xTWJlVmVwUHIrckRHcFRqYVJo?=
 =?utf-8?B?a3JWbzNhaU5qQVBEQXFFL2E3M1BudXdxTHI3dHJpdC9DTm9nMUhkd05LZjRR?=
 =?utf-8?B?S2ROdko2Q1hHeGsramdMZmt1VWJNZjVOWkNMK2gxNEwxK2cvc05Xb0xzS0JV?=
 =?utf-8?B?eFFDVXhHbTQydHpiS1Q3akdySnZCcWtBWmYvRldVUTBHZ011Ti96QkQ2ajhM?=
 =?utf-8?B?b2o0a2hWeU9xQnRacG1YVFhkd1h3Qkk1WDMxWTRIK2RnRC9PdUZZekxUWkZk?=
 =?utf-8?B?OHdsSkhlb1JCaGRhMkJwQXgzdS85M0hUbnlSbkQvNzdIVVl6eWV5Skc5eDFG?=
 =?utf-8?B?SHRObVY2R0tLcTVxYWw0V3IydHJPNlNJQitnZk4vSk51WFFuaVBPVDNWUUhZ?=
 =?utf-8?B?OHh3QjFVZVlPbEpHUnlGbEFLWFQxMWZiYTBITElGZm5iY01OT0RHak5EUDNE?=
 =?utf-8?B?SDh5eW5PMFNsK0ZYL2JkSHlPQlFPNENLVUVYbGJwdTdiMkxCWExXN2Jtc3dV?=
 =?utf-8?B?OHJXcTVEUVQrL0h2MmJKNzNmVHJJbEVYMS95NkNpNkUzczZYdWMvbGcxNWtS?=
 =?utf-8?B?ME81QnJzRS8rcnd3bXRLZnNiVVZKZFBGTFE0NndubmtPbmN3V2UzazVIMmtU?=
 =?utf-8?B?WnhUdjFUWVBEVW9zQWUxekc1RmcrV2k5YmE4cjl0SHlhZDM3TmNOdDhnbGJy?=
 =?utf-8?B?QitIN2R6bHFTclBwSS8xY09rbXNKZTljQ0RUUDdZRkdrMy9nYmNtb3RKQXBs?=
 =?utf-8?B?ZFJ3Z05TMUZESVV3Vkp5N2RraHJWb0xDYUJLNUlmcWU1M0hMeUF1V2JNWS9i?=
 =?utf-8?Q?TksX9rVzyhAMAhxQ=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <F4BA64D78B2A4D4996622DA51B896D5C@GBRP265.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Vg0yjwWrvFBNysPZbNWZpSAuYi9EswTE2fyx6mtDL3M+wscHMCWujyelW1tK4jPvEOZNuQhw7eyuulg51IQQMzcpfUdt6mHTmcEzoNax9WuNPBmlZg/JiJpmsssdwvsRkIEmMh1SPjTXx4KR9+3iMWpa3hlbE5hpaQ910AHNsz1dq/Gk15VovfKy0iFnXXbHpDTuQaCsczu+ZdymvHWO14isyBObwtL6TtbHMDVz4eKGmKYpP2M/RqYFAj4SL6jUCjlSjhkMqZxyuErw61q6yvhEmiDRzCod76RuELnmPlTrVXdCvdaTLFlK1E77Pj7i/Sov08b+GtoSdxGih1VUTw==
X-OriginatorOrg: imgtec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 92c6c6bb-56e0-4f28-0304-08df56b8e679
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 12:27:05.0368 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0d5fd8bb-e8c2-4e0a-8dd5-2c264f7140fe
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 7hhKk5ADmrYPa1qMP19MzuNcBcabA890ElrTuGhE+1yq8QiL/gFY7ClX7yJS/U/tu2KJ77lz3lHx1EfCG9VEzxd/zde1K3bIP6a0cVPmxrc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWLP265MB5772
X-Authority-Analysis: v=2.4 cv=dtZOmFg4 c=1 sm=1 tr=0 ts=6b1a9a9c cx=c_pps
 a=k8t8RstfKGYyU8/8NkkDbA==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=NgoYpvdbvlAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=kLSyXLKFSiir8NQjxI4A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX4GhDyyQuoCwk
 ye2+z5wqJMXCaK7tZLXY4cI4bRismXZZRx09RQjXTKr7J1c3D0VteNrckOKP0v2j+63dUa5zTj4
 PVtQoTLgQiCVVqMpFaTMyYaUcZAbpsJEMmaqnesm0wGXVgs0VRfxwc0Hq/sMBrPC/XR4e77phxD
 6lcB8zhX2FhFWQyTFcxwTm5Bd9cOOngxqvRS0rCnpA6T1YjMDl5wTdPVr2UsktK8kEUtTPD/YwY
 KySHbkcAoaE2xsLFUvi96OhpQ8cmmqVdBGwA/LfD+MizdU/hnHDnHGI/NyuevDPu2HL0MylS3/p
 7V3ZMS5xnVpvlM+/NSOYPcEbpwtcaJJq4TiMrl2577wojNEF4IgD/W47/TYTJt9PfxmVQEt+6MK
 x9Ftd+vRdXi064gjkzTC+zGjlV6IzXKH5r9n1dKo2/zrE2tZPwF5rHWhv0V65lHTjT4bDQ5k95F
 LcIaQmSjG31wHyPE85g==
X-Proofpoint-GUID: QpB1zb_ObkhoEyNotsQ_u5iMkNFWzYwG
X-Proofpoint-ORIG-GUID: QpB1zb_ObkhoEyNotsQ_u5iMkNFWzYwG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfXx1/+g0X1PV4u
 UKT9E29+VOtKPOp5RKuYlKa6gqrfUD75i7RkrEnCqAoMF2ppbeYLWeGAfhCxhvKZ4JhPQX3QSnv
 +8sl8RxrHm92gBQ/SGzb2FuXWl623eE=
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

SGkgR3lleW91bmcsDQoNCk9uIFRodSwgMjAyNi0xMC0xNSBhdCAxODoxMCArMDkwMCwgR3lleW91
bmcgQmFlayB3cm90ZToNCj4gcHZyX3ZtX3VubWFwX2FsbCgpIHJlcGVhdGVkbHkgbG9va3MgdXAg
dGhlIGZpcnN0IFZBIGFuZCB1bm1hcHMgaXQuIFRoZQ0KPiBWQSBpcyByZW1vdmVkIGZyb20gdGhl
IHRyZWUgYXQgdGhlIGVuZCBvZiB0aGlzIHBhdGg6DQo+IA0KPiAgIHB2cl92bV91bm1hcF9hbGwo
KQ0KPiAgICAgcHZyX3ZtX3VubWFwX29ial9sb2NrZWQoKQ0KPiAgICAgICBkcm1fZ3B1dm1fc21f
dW5tYXAoKQ0KPiAgICAgICAgIHB2cl92bV9ncHV2YV91bm1hcCgpDQo+ICAgICAgICAgICBkcm1f
Z3B1dmFfdW5tYXAoKSAgIDwtIHJlbW92ZXMgdGhlIFZBIGZyb20gdGhlIHRyZWUNCj4gDQo+IElm
IHRoaXMgcGF0aCBmYWlscyBiZWZvcmUgZHJtX2dwdXZhX3VubWFwKCksIHRoZSBzYW1lIFZBIGlz
IGZvdW5kDQo+IGFnYWluLiBJZiB0aGUgZmFpbHVyZSBwZXJzaXN0cywgZS5nLiBtZW1vcnkgYWxs
b2NhdGlvbiBmYWlsdXJlIHVuZGVyDQo+IG1lbW9yeSBwcmVzc3VyZSwgdGhlIGxvb3AgbmV2ZXIg
dGVybWluYXRlcyBhbmQgdGhlIHRhc2sgaGFuZ3MuDQo+IA0KPiBBbHdheXMgYWR2YW5jZSB0byB0
aGUgbmV4dCBWQSwgd2hldGhlciBvciBub3QgdGhlIHVubWFwIHN1Y2NlZWRlZC4gQQ0KPiBWQSB0
aGF0IGZhaWxzIHRvIHVubWFwIGlzIGxlZnQgaW4gcGxhY2Ugd2l0aCBhIHdhcm5pbmcuDQo+IA0K
PiBGaXhlczogYTVjNGMzYmE5NWE1ICgiZHJtL2ltYWdpbmF0aW9uOiBIb2xkIGRybV9nZW1fZ3B1
dmEgbG9jayBmb3IgdW5tYXAiKQ0KPiBSZXBvcnRlZC1ieTogU2FzaGlrbyA8c2FzaGlrby1ib3RA
a2VybmVsLm9yZz4NCj4gQ2xvc2VzOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9yL3Nhc2hpa28t
b3V0Ym94LTE2NzE0NkBrZXJuZWwub3JnLw0KPiBDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZw0K
PiBTaWduZWQtb2ZmLWJ5OiBHeWV5b3VuZyBCYWVrIDxneWU5NzZAZ21haWwuY29tPg0KPiAtLS0N
Cj4gVGVzdGVkIHdpdGggdGhlIElHVCBwdnJfKiB0ZXN0cy4NCj4gLS0tDQo+ICBkcml2ZXJzL2dw
dS9kcm0vaW1hZ2luYXRpb24vcHZyX3ZtLmMgfCAxNSArKysrKysrKystLS0tLS0NCj4gIDEgZmls
ZSBjaGFuZ2VkLCA5IGluc2VydGlvbnMoKyksIDYgZGVsZXRpb25zKC0pDQo+IA0KPiBkaWZmIC0t
Z2l0IGEvZHJpdmVycy9ncHUvZHJtL2ltYWdpbmF0aW9uL3B2cl92bS5jIGIvZHJpdmVycy9ncHUv
ZHJtL2ltYWdpbmF0aW9uL3B2cl92bS5jDQo+IGluZGV4IGNiZGQxNWVkNzRmZC4uOGVhNmU4OGM4
YmQ3IDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vaW1hZ2luYXRpb24vcHZyX3ZtLmMN
Cj4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2ltYWdpbmF0aW9uL3B2cl92bS5jDQo+IEBAIC04ODcs
MjIgKzg4NywyNSBAQCBwdnJfdm1fdW5tYXAoc3RydWN0IHB2cl92bV9jb250ZXh0ICp2bV9jdHgs
IHU2NCBkZXZpY2VfYWRkciwgdTY0IHNpemUpDQo+ICB2b2lkDQo+ICBwdnJfdm1fdW5tYXBfYWxs
KHN0cnVjdCBwdnJfdm1fY29udGV4dCAqdm1fY3R4KQ0KPiAgew0KPiArCXU2NCBhZGRyID0gdm1f
Y3R4LT5ncHV2bV9tZ3IubW1fc3RhcnQ7DQo+ICsJdTY0IGVuZCA9IHZtX2N0eC0+Z3B1dm1fbWdy
Lm1tX3N0YXJ0ICsgdm1fY3R4LT5ncHV2bV9tZ3IubW1fcmFuZ2U7DQo+ICsJdTY0IHZhX2FkZHIs
IHZhX3JhbmdlOw0KPiArDQo+ICAJbXV0ZXhfbG9jaygmdm1fY3R4LT5sb2NrKTsNCj4gIA0KPiAt
CWZvciAoOzspIHsNCj4gKwlmb3IgKDsgYWRkciA8IGVuZDsgYWRkciA9IHZhX2FkZHIgKyB2YV9y
YW5nZSkgew0KPiAgCQlzdHJ1Y3QgcHZyX2dlbV9vYmplY3QgKnB2cl9vYmo7DQo+ICAJCXN0cnVj
dCBkcm1fZ3B1dmEgKnZhOw0KPiAgDQo+IC0JCXZhID0gZHJtX2dwdXZhX2ZpbmRfZmlyc3QoJnZt
X2N0eC0+Z3B1dm1fbWdyLA0KPiAtCQkJCQkgIHZtX2N0eC0+Z3B1dm1fbWdyLm1tX3N0YXJ0LA0K
PiAtCQkJCQkgIHZtX2N0eC0+Z3B1dm1fbWdyLm1tX3JhbmdlKTsNCj4gKwkJdmEgPSBkcm1fZ3B1
dmFfZmluZF9maXJzdCgmdm1fY3R4LT5ncHV2bV9tZ3IsIGFkZHIsIGVuZCAtIGFkZHIpOw0KPiAg
CQlpZiAoIXZhKQ0KPiAgCQkJYnJlYWs7DQo+ICANCj4gIAkJcHZyX29iaiA9IGdlbV90b19wdnJf
Z2VtKHZhLT5nZW0ub2JqKTsNCj4gKwkJdmFfYWRkciA9IHZhLT52YS5hZGRyOw0KPiArCQl2YV9y
YW5nZSA9IHZhLT52YS5yYW5nZTsNCj4gIA0KPiAtCQlXQVJOX09OKHB2cl92bV91bm1hcF9vYmpf
bG9ja2VkKHZtX2N0eCwgcHZyX29iaiwNCj4gLQkJCQkJCXZhLT52YS5hZGRyLCB2YS0+dmEucmFu
Z2UpKTsNCj4gKwkJV0FSTl9PTihwdnJfdm1fdW5tYXBfb2JqX2xvY2tlZCh2bV9jdHgsIHB2cl9v
YmosIHZhX2FkZHIsIHZhX3JhbmdlKSk7DQoNCkNvdWxkIHlvdSBtYW51YWxseSBmcmVlIHRoZSBW
QSBhcyBzdWdnZXN0ZWQgYnkgU2FzaGlrbyAoZXNzZW50aWFsbHkgd2hhdCB0aGUNCnNlY29uZCBo
YWxmIG9mIHB2cl92bV9ncHV2YV91bm1hcCgpIGRvZXMpIGlmIHRoaXMgZmFpbHM/IExlYXZpbmcg
dGhlIFdBUk5fT04gaXMNCmdvb2QuDQoNClRoZSBtaXNzZWQgdW5tYXBwaW5nIHN0aWxsIG5lZWRz
IGZpeGluZyAobm90IGp1c3QgaGVyZSkgLSB0aGF0IGNhbiBiZSBkb25lDQpzZXBhcmF0ZWx5Lg0K
DQpUaGFua3MsDQpBbGVzc2lvDQoNCj4gIAl9DQo+ICANCj4gIAltdXRleF91bmxvY2soJnZtX2N0
eC0+bG9jayk7DQo+IA0KPiAtLS0NCj4gYmFzZS1jb21taXQ6IGMzNDdmZWY1ZjhmODkyNzk4NWJk
Njc4MzUzMzFjZTRjZjdmZjQzYTQNCj4gY2hhbmdlLWlkOiAyMDI2MTAxNS1wdnItdW5tYXAtYWxs
LWxvb3AtOTlmZTJmMmI3ZTNmDQo+IA0KPiBCZXN0IHJlZ2FyZHMsDQoNCg==
