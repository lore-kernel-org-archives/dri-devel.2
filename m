Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B529606A327
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:13:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=Z+Dn5X+J;
	dkim=pass (1024-bit key) header.d=IMGTecCRM.onmicrosoft.com header.i=@IMGTecCRM.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-IMGTecCRM-onmicrosoft-com header.b=L9ftR/DP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 71735112A48;
	Thu, 10 Dec 2026 12:13:05 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F913112897;
 Thu, 10 Dec 2026 12:12:53 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BA7Q1Ia3649116; Thu, 10 Dec 2026 12:12:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 dk201812; bh=r+cVlV2lX4AQO2ikfyFSrlqJx/cDvtA7bF6v4/aq1IU=; b=Z+D
 n5X+JitdGzfFWDCZHNQH7cWcXw5dfo+ilzhLIiwm0VK2QPAqY8+rTNUijGH+ySop
 hWcxYIIV5HeRsjYFEWgW9muSw+WQLMXpiSU3yud5yxofbJkhNNK99apWA1C5oCAc
 f5TrSNdcf9mqkmMGN5UHb5cwnCCuWd/A950MWAEKxxOGdV+XbTHiQkm58cqY4qnj
 FeQjYPyZTgC4PrXPfp+DqNlmPn+5vytYVdp68+SYaZV7gw6WkIMiOYUYa319pZSL
 jaDwLzGBkuaiTTynHBQ9CdxrLwWWgAMD33ONmbkiqvqScIx2Q/vlY9Y/5x32Asv+
 +SI0pIcaHfLCzf92flA==
Received: from cwxp265cu009.outbound.protection.outlook.com
 (mail-ukwestazon11021091.outbound.protection.outlook.com [52.101.100.91])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4je0ff27er-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT
 key_exchange=secp256r1); Thu, 10 Dec 2026 12:12:48 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NpdBRtQLLl/mJN//pB71ZomeB4/UWdkkftLgCKXD5L0IGI2cnPp2IuiZi9Mul5CY3riDTurCUHpkHuOi+fFuf3PlzRfHgE/lp/rNNhYjaE2MWrbiYE9ZQ+H5friwphrjfxVETbKSlzARCJeOfcaBwus/kt47hUPT28ebvCpTPEqTugEhO/yoK1J2HQHnWD+0ts5GiZdgQChSDZi3agcD+AX1pcjNuiimcV7pumlX/NvWmu86uT3Uyh801yGFnzvJX3dJA7mSzmu6asajpZmurtfq77Pby18BLjnDHAiyJSKUaitRxQbB55HS6rK7pIo4jHfdcpLpIsPEeoWT22o8RQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r+cVlV2lX4AQO2ikfyFSrlqJx/cDvtA7bF6v4/aq1IU=;
 b=px3q5wDpUDaFnhF7JkN8E6lBOj1RciDdWiROvAEBC4ePlZNkzcOtUh0Q/1PalhEzVTCyDkULjOjFPaWed1ujAIuTsj1mmvIFwtqkLXLfva3UGrPtw2hQChX3yIyBtIGm3kGPxlXgTMXfE3ahHcFj0MpKP3XBIjC9o5UdpYNrdZprrb6xSaS10x5FUKOGkpfme4p7Pm7DatYYMGlB5dQQZZfjazYwmIp2XYQVxZiI0MjvRXk4YI41wQWsoEq0LryJKpjwqcoqDCN3cg3WEzFwnv+HCs0V7hvANQ3zbXJk1fSb3CAsgyYYXhETKVvQG1y54TmjWGhtmNAD//mtVhKbtQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=imgtec.com; dmarc=pass action=none header.from=imgtec.com;
 dkim=pass header.d=imgtec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=IMGTecCRM.onmicrosoft.com; s=selector2-IMGTecCRM-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r+cVlV2lX4AQO2ikfyFSrlqJx/cDvtA7bF6v4/aq1IU=;
 b=L9ftR/DPIKiSgS53CUWUXVS35W2noj3GYDnUbqjjEkEaTZJLEp1y8QrZWByCu7XFpwicSj7kuDl004oPu+2BaQryIEIZ9IIcZnuabnkkWFBUjO8LFalRL4cDjvvfpPvd+0J/zrCSifwf/YPCIgeme4zRC6nphS/bjVKLTqsEgXo=
Received: from LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:2ee::7)
 by LOYP265MB1920.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:e2::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 12:12:47 +0000
Received: from LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM
 ([fe80::3ee9:8c49:ba94:4237]) by LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM
 ([fe80::3ee9:8c49:ba94:4237%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 12:12:46 +0000
From: Alessio Belle <Alessio.Belle@imgtec.com>
To: "ville.syrjala@linux.intel.com" <ville.syrjala@linux.intel.com>
CC: "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "imagination@lists.freedesktop.org" <imagination@lists.freedesktop.org>,
 Luigi Santivetti <Luigi.Santivetti@imgtec.com>
Subject: Re: [PATCH v4 14/20] drm/imagination: Use rcu_access_pointer() for
 dma_fence::ops
Thread-Topic: [PATCH v4 14/20] drm/imagination: Use rcu_access_pointer() for
 dma_fence::ops
Thread-Index: AQHdiJ/E5G5bRKUnmEO8wqpePVIE5A==
Date: Thu, 10 Dec 2026 12:12:46 +0000
Message-ID: <e2531279a9e62892d7e339f986319a43c92a8795.camel@imgtec.com>
References: <20261118214518.29317-1-ville.syrjala@linux.intel.com>
 <20261118214518.29317-15-ville.syrjala@linux.intel.com>
In-Reply-To: <20261118214518.29317-15-ville.syrjala@linux.intel.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=imgtec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LO0P265MB7076:EE_|LOYP265MB1920:EE_
x-ms-office365-filtering-correlation-id: f63c16fc-9521-4af7-592f-08df56b6e6cd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|56012099006|4143699003|22082099003|18002099003|10067099003|261026121527099003|261028144727099003|261022115727099003|261021121427099003|261022105027099003|261021123027099003|261102123227099003|261009223027099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info: dxBUkIx8vZkCp1VRQNt2mXtCujxuh65sdjAmHJemYx0soUBqUl/kH/3Kk2tTgbUbATii1c/d9QVSDEjBLoMT/kkpyy29RTZNg/M0vuqOvmKGNg+k8+DWLs6rlASD+1JeeawDo/QN9bcs7ta1K+2T9qiPzTGYCvH1kiD6DVk6KmBj7ayOpYrKchKQZXB2fj6P3LLtdQMzi6cf+HfL5KWkt6YWI0WEOqvi5I5OC3P8JPZH7TPx39393uHinrUBlXuMBJSFgb/Ajo5B3/MCCq6wtd9kZxHEkldDdLJq/pnB9ldD7/lk28j5QjCwhr3ITwWTKFG1s8GWE+h1yJ23rVgI9uXlkhas8ogiughu5/97UUfo9P1YcWjX6whK2sIS05jyyDGknnjnlO9EyCzHW8AYvrIp21/mQ8R5ndYdWH66aqUmyNS5BSER0BLsTPUfFBharBp/HNX/sdvl9RRf/raeDt+kY1DEeQs65ns6zWq8CRQIyftI6Iv3LyK+Wwvqx8torQWlPCBJcFh9CEJroPPSXHJ1yTih3EYe+3IsmzULAmYnYGbmyHfXZdG6VMJvTEgAIAKg/u1YsNRtwUUqI1bDMg+vDHcgZKFB8tJYOiwGwfF0af40Pc29QCtghUqBkq/45lZsF+8NpCod58Q7GaLcTwgUEpkUnh4qD/DzF9tdLKkjPklfZavHPrA8eB0g6Z8gmaFltbHQBnJqvGW6e5RxeK8NzPzrAjxxuRrNb25Ecbk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(56012099006)(4143699003)(22082099003)(18002099003)(10067099003)(261026121527099003)(261028144727099003)(261022115727099003)(261021121427099003)(261022105027099003)(261021123027099003)(261102123227099003)(261009223027099003)(261026140227099003)(38070700021);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VUIraTFiY0NybTNtTkxrTVp5VGgvNzF2NlZCd1pZajVVZXlNeWdUanVwRUVi?=
 =?utf-8?B?Y0R1UytQODlVNHA3SUZxK1FXR21EaGVNcTJnS3ZZUDBLUjRqbkYxbXNveVdj?=
 =?utf-8?B?VTF4N1lTRlRLVjNFL04yYVRSeVd1VnM5NUZ6djhyT3RTQlpaaWZQTG5OOGZy?=
 =?utf-8?B?NlFna2NpNU1YVTd0djJKdmo1TldVRmhOdEY4SVpCSy9VbzhPRUUzSStKc0Rs?=
 =?utf-8?B?VHk5SVdZSjRrMGxSeHJaRHBqRjBTd2lCR1g1Yk9tTk82anA4bVdyVUo0K3Bh?=
 =?utf-8?B?RHVuOHBpQ0lwUWR4YndacW5sMDF1eFowV3pMV2x0eCtNb0Rod2QydjB4OFI0?=
 =?utf-8?B?VmRkbDlxRFMweWg3RURUZWY1dzBaM2NlWUk0MjlmdGVNWTA5YkhpUng5dEov?=
 =?utf-8?B?TTIzcm15S2dHUmR0M0dlODEzSzFvZXNmS295Q05pam83RzhVcUNDVDNWa2hC?=
 =?utf-8?B?YnF4Zy9NL1Z5NHZMSlFEUzIvVmNhNkdIM25nR1IzVHB4WHFmaHhjMnFSOVFX?=
 =?utf-8?B?ODRvNjBTaEtBS2sxdXNQL1pBRk9lUlhYZmFXdU1YMGFUd1dWVk1tckxkTWM2?=
 =?utf-8?B?WkVmeDRoS3pvTU1ka1ROM3BqTUtMUWRNZUZPLzJWTXVwYXBMQUpmOTBzNlN5?=
 =?utf-8?B?enNEcjdhaVc2M2NESTNncm9vYTgvWDQ0am5jOURPdk9hRTJza2QwNkVsTCs0?=
 =?utf-8?B?emhwNXk4WjhzOS9EZmlSc2xRWHYxTk8ySUs0QUN4SG5RZDRBWW1KaElrVTJB?=
 =?utf-8?B?WXVLUG5zalJzSDhrNkpWY3QwMk1oeXIxbDRYdGt1SlNMRDhZZU1SaXl0aC9M?=
 =?utf-8?B?S2NXZFFjcmZEZUs1UVlsSnUzSHBLYklYdDM5ek14dVZram5JNVAyelkxSmY4?=
 =?utf-8?B?bURIZmxDeEVWK1Y0d0pqNXl4Z2VBdjMzUDRLZEczV1NLTFU0Q2pCdVRlMDVC?=
 =?utf-8?B?MFpYeUU4YXQxTDBQMU11WXAyZkZlaEZYOUJtR3VqVU1LMWJtSzU0YTdiRjlL?=
 =?utf-8?B?YndIVEZ2SnpURzV4NnVFTHhYSXhxVmJTUC9qU0NtZTdianZqWjZBZzJGa3hw?=
 =?utf-8?B?OHNXTFBrSnoxcTNJdFhVZTEyb3NMQ0tLelorS0tBeXZScU5mdTJ1KytacHM2?=
 =?utf-8?B?T3BIR2hqRjEvZktnbXBqenV2S1FUajVqRzd4YVdabjViOVozSzdrdUhjbGht?=
 =?utf-8?B?K25JNXM2bHlSTWMyZVNya2s2Q1k5aStMdGdoRFlHemZxUGFRMVZma0oyNFNy?=
 =?utf-8?B?K01DcDc3cU4zU1VneEk3QmVHQkdzQU1UVzBCSnUrYmdodUxjSHFsZmJsRFBL?=
 =?utf-8?B?OWtYM1U2d1hsaTFNQ2hTcHJvVy8vTGVSQ1laOS9yY2pGQWdTM2h5bytwQk91?=
 =?utf-8?B?Z2pySW5ySkJaWXJBa09sMUFqejA0cEhOVmdKNGt0bkhTZ0tNT0hQUDJJbVY2?=
 =?utf-8?B?YURNUVZFSlplSzFERU52aUVEVDcrcGkvMEh0UmxUbEpaZDNhR1ZKelYwUnJW?=
 =?utf-8?B?TVRXMTRLcDkwNVYrcXAyVCtkVmZBRlFBTWRxaG1OaWw4Y1RIbG1aOWQ1MTJ3?=
 =?utf-8?B?UzJjbFVSaG5SQm1PNmx0bUVTbksxaml0bXFEUmJob2RmeHVYck9aekUycFo1?=
 =?utf-8?B?TzVHWkZ3MENPMlBNUThvbEtNNmJRalpVckc1V0VSS0RCVThON0pxc2hCOHh1?=
 =?utf-8?B?MEZOWjV2NmpvNU5td3FaZ1F0alYrcUp3bWtPQW1MdXo0NkxTdHJ5eGlzbWpl?=
 =?utf-8?B?UHRwL2lUVjhhaWIweWFQQ2lqYVc0VlRJSHBuVXFORHlXQ2pmTFQ0SjJ4VUpC?=
 =?utf-8?B?OGtFVW0reUI5c0xMS2dXYzlMbTU3S093eWNKNUhxeENQZDFlTjl4bkwvWFVn?=
 =?utf-8?B?SUVua0t6M0JtS1dVQVd5dVZtZDZTSUh5ZWJBU2ZhWjNUNzFrSUlaQ0VzYTNa?=
 =?utf-8?B?TlBWalBlUkg1SEE4NTQ3YlJMRWZEU29ENXVXeEFEaHRCeHNOZUtreXFSOHB1?=
 =?utf-8?B?RXFPcEw1SkkvN3N0YUpna1JRMStETDVLMGFyeWkzNVpZQllRRitXSHpzMFZR?=
 =?utf-8?B?Y0JXNmdIWFNhRWV5NXhROEhvYnh6ajdySTVETFJVZllBLzZOcU9xTktDdkd6?=
 =?utf-8?B?VGg0YUxtQzRyNzFQbUxNVGZwaGpEbEFwa2ZnSEd5czhnWHU2S0NKL3VUemll?=
 =?utf-8?B?WUU5YzRkdDkvZ2Y1WkFockRoZVhqUm1LKzVObTNXd0QvZ1AxRmZJcWRYQjdV?=
 =?utf-8?B?OUN1UjZHMVp0bEQ0WjMwbWxOYTRnTFhmdHNMTmduQjJoK3pLSFF4Qm1BK1Ew?=
 =?utf-8?B?VktYVlRmVlR2d3pDaS9nc0grbVRVSDk2K0VsOGVocXpZc3o0SjBDZ1RHai9L?=
 =?utf-8?Q?x9nHC/k4NBOmZvas=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <434CAF2792ED6C479985FCAF74D9BBAB@GBRP265.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: MRmGbIacuFAsrSH+GmjyopiVu1QtpvY6iA2iiMWndKNfsg422vZjE/V8kemC4d/ts51EsoP+rds/sf4u7QgOrAgYeAkrVLBlDfGVigs9Ge1J33dE6L9ZqVb1YJnDCiPr5cluTg3MhbTB9sHh7/jy7Wu9oxeypVtcx0e2xYQgN+lvjnxDOlSdj/TBMv5J9Ffd+R5QXg82q0i1p2TKyvxpjQtEWeuOlnbabjiQPvJW5LcA6C/RTG+chHbPQtQa5XMz0JoZNPirTiy7zEHR/OOIuSnqOuxoGQJuhnWQmQxdp4DfE5Djaz1xNE2ZQmF8derU7fXS17X6WUfHHg5wUSoPXg==
X-OriginatorOrg: imgtec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: f63c16fc-9521-4af7-592f-08df56b6e6cd
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 12:12:46.5710 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0d5fd8bb-e8c2-4e0a-8dd5-2c264f7140fe
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: P5+/Op0ACrgml5AC2pmql3R2G4nVYBSP9WrlI4/sdVJNXNXjDts/WCnysjD4wPJ2WrzmJxZc0pzpbPhqA/GQ/6S34/DLGyPA3xvwsYvvTAk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LOYP265MB1920
X-Authority-Analysis: v=2.4 cv=dtZOmFg4 c=1 sm=1 tr=0 ts=6b1a9740 cx=c_pps
 a=Lcfs+WUxljFowDbilv2J1w==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=NgoYpvdbvlAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22 a=QyXUC8HyAAAA:8
 a=r_1tXGB3AAAA:8 a=e5mUnYsNAAAA:8 a=MTrn6wFgEsoM0sTCa9oA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OCBTYWx0ZWRfXxu1pUWD4vPFT
 du+bdFRdwH7WAKv/TIJGUg8/h+0ZyGK3EXCuCg/nQ1SoAJKXlVDBN/aLBVsQB5wt1+vXniQWZd2
 CQyvmZPDr3+LddS3yPl8gojmR6PkuJDLYv1RRN1WAzd9kIcknhv6NZJ1eQ+PIOoao2EoIU6F61G
 esA29VQY80ZyHm8KSPbW2C+J7wwFOAcQDm3X3CdgxlkubYnUwPJX463zYwd84OT/ESg0Stusqif
 vceB+gg+TcXI7tFtOv/SmcVqZB1lmsuo4AM80lTaXHXTv3wp4rQtP8KkfWALk2x+mXj1auU3UBQ
 KtRxZebsmfBVkGorZdouzap9h63TcUqyRH1Skiho3FHUSDegLh9M/4wS8b8HxvnVvjltRJzZwC8
 lSlm+sBihq0e233Xksqu9QHlSYJRdUlIVtf89+fWLA4lEV2vz/MT+jHitc9KJENzgMbd9N9MLjK
 L104ER+iHg/KCtfJSbQ==
X-Proofpoint-GUID: R4zOy7OsWH7T_BnhCzoYTCuX-O-wXB6O
X-Proofpoint-ORIG-GUID: R4zOy7OsWH7T_BnhCzoYTCuX-O-wXB6O
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OCBTYWx0ZWRfX+p42PoSki1U+
 Dc2bb2zMVdzW7KECXwt0BHeQhctncveiiK1WFlzHWFQCqYOu/0Yka/qLmAtD88XQOYf4JPlS8wJ
 hMseaxapyJXetiPiHEfmCQqccmBJu7s=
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

T24gV2VkLCAyMDI2LTExLTE4IGF0IDIzOjQ1ICswMjAwLCBWaWxsZSBTeXJqYWxhIHdyb3RlOg0K
PiBGcm9tOiBWaWxsZSBTeXJqw6Rsw6QgPHZpbGxlLnN5cmphbGFAbGludXguaW50ZWwuY29tPg0K
PiANCj4gZG1hX2ZlbmNlOjpvcHMgaXMgYW5ub3RhdGVkIF9fcmN1LCBidXQgdGhlIGRyaXZlciBj
b21wYXJlcyBhbmQNCj4gdGVzdHMgaXQgZGlyZWN0bHkuIFRoYXQgbWFrZXMgc3BhcnNlIGNvbXBs
YWluIGFib3V0IGNvbXBhcmluZw0KPiBwb2ludGVycyBmcm9tIGRpZmZlcmVudCBhZGRyZXNzIHNw
YWNlcy4gVGhlIGRyaXZlciBvbmx5IHVzZXMgdGhlDQo+IHBvaW50ZXIgdG8gaWRlbnRpZnkgdGhl
IGtpbmQgb2YgZmVuY2UgYW5kIG5ldmVyIGRlcmVmZXJlbmNlcyBpdCwNCj4gc28gdXNlIHJjdV9h
Y2Nlc3NfcG9pbnRlcigpIGZvciB0aG9zZSBjaGVja3MsIGFzIGRtYS1mZW5jZS5oIGRvZXMNCj4g
Zm9yIGl0cyBvd24gaWRlbnRpdHkgY2hlY2tzLg0KPiANCj4gTm8gZnVuY3Rpb25hbCBjaGFuZ2Uu
DQo+IA0KPiBDYzogQWxlc3NpbyBCZWxsZSA8YWxlc3Npby5iZWxsZUBpbWd0ZWMuY29tPg0KPiBD
YzogTHVpZ2kgU2FudGl2ZXR0aSA8bHVpZ2kuc2FudGl2ZXR0aUBpbWd0ZWMuY29tPg0KPiBDYzog
aW1hZ2luYXRpb25AbGlzdHMuZnJlZWRlc2t0b3Aub3JnDQo+IFNpZ25lZC1vZmYtYnk6IFZpbGxl
IFN5cmrDpGzDpCA8dmlsbGUuc3lyamFsYUBsaW51eC5pbnRlbC5jb20+DQoNClRoaXMgY291bGQg
aGF2ZSBhIEZpeGVzIHRhZyBhZ2FpbnN0IGY0Y2MzYWI4MjRkNiAoImRtYS1idWY6IHByb3RlY3Rl
ZCBmZW5jZSBvcHMNCmJ5IFJDVSB2OCIpIHRoYXQgYWRkZWQgdGhlIGFubm90YXRpb24sIGFuZCBt
YXliZSBnbyB0aHJvdWdoIGRybS1taXNjLWZpeGVzLg0KSW4gYW55IGNhc2UsDQoNClJldmlld2Vk
LWJ5OiBBbGVzc2lvIEJlbGxlIDxhbGVzc2lvLmJlbGxlQGltZ3RlYy5jb20+DQoNClRoYW5rcywN
CkFsZXNzaW8NCg0KPiAtLS0NCj4gIGRyaXZlcnMvZ3B1L2RybS9pbWFnaW5hdGlvbi9wdnJfY2Ni
LmMgICB8ICA1ICsrKy0tDQo+ICBkcml2ZXJzL2dwdS9kcm0vaW1hZ2luYXRpb24vcHZyX3F1ZXVl
LmMgfCAxNyArKysrKysrKystLS0tLS0tLQ0KPiAgMiBmaWxlcyBjaGFuZ2VkLCAxMiBpbnNlcnRp
b25zKCspLCAxMCBkZWxldGlvbnMoLSkNCj4gDQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9k
cm0vaW1hZ2luYXRpb24vcHZyX2NjYi5jIGIvZHJpdmVycy9ncHUvZHJtL2ltYWdpbmF0aW9uL3B2
cl9jY2IuYw0KPiBpbmRleCBlNDA4ZGY3NDg1M2QuLjkyZjA0MWI0MjA4YSAxMDA2NDQNCj4gLS0t
IGEvZHJpdmVycy9ncHUvZHJtL2ltYWdpbmF0aW9uL3B2cl9jY2IuYw0KPiArKysgYi9kcml2ZXJz
L2dwdS9kcm0vaW1hZ2luYXRpb24vcHZyX2NjYi5jDQo+IEBAIC0xOCw2ICsxOCw3IEBADQo+ICAj
aW5jbHVkZSA8bGludXgva2VybmVsLmg+DQo+ICAjaW5jbHVkZSA8bGludXgvbXV0ZXguaD4NCj4g
ICNpbmNsdWRlIDxsaW51eC9vdmVyZmxvdy5oPg0KPiArI2luY2x1ZGUgPGxpbnV4L3JjdXBkYXRl
Lmg+DQo+ICAjaW5jbHVkZSA8bGludXgvdHlwZXMuaD4NCj4gICNpbmNsdWRlIDxsaW51eC93b3Jr
cXVldWUuaD4NCj4gIA0KPiBAQCAtNjA4LDEwICs2MDksMTAgQEAgdm9pZCBwdnJfa2NjYl9mZW5j
ZV9wdXQoc3RydWN0IGRtYV9mZW5jZSAqZmVuY2UpDQo+ICAJaWYgKCFmZW5jZSkNCj4gIAkJcmV0
dXJuOw0KPiAgDQo+IC0JaWYgKCFmZW5jZS0+b3BzKSB7DQo+ICsJaWYgKCFyY3VfYWNjZXNzX3Bv
aW50ZXIoZmVuY2UtPm9wcykpIHsNCj4gIAkJZG1hX2ZlbmNlX2ZyZWUoZmVuY2UpOw0KPiAgCX0g
ZWxzZSB7DQo+IC0JCVdBUk5fT04oZmVuY2UtPm9wcyAhPSAmcHZyX2tjY2JfZmVuY2Vfb3BzKTsN
Cj4gKwkJV0FSTl9PTihyY3VfYWNjZXNzX3BvaW50ZXIoZmVuY2UtPm9wcykgIT0gJnB2cl9rY2Ni
X2ZlbmNlX29wcyk7DQo+ICAJCWRtYV9mZW5jZV9wdXQoZmVuY2UpOw0KPiAgCX0NCj4gIH0NCj4g
ZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9pbWFnaW5hdGlvbi9wdnJfcXVldWUuYyBiL2Ry
aXZlcnMvZ3B1L2RybS9pbWFnaW5hdGlvbi9wdnJfcXVldWUuYw0KPiBpbmRleCAyNGE4NjQ1YWE5
MTMuLmY4NmUzOWZjYjU3ZiAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL2ltYWdpbmF0
aW9uL3B2cl9xdWV1ZS5jDQo+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9pbWFnaW5hdGlvbi9wdnJf
cXVldWUuYw0KPiBAQCAtNCw2ICs0LDcgQEANCj4gICNpbmNsdWRlIDxkcm0vZHJtX21hbmFnZWQu
aD4NCj4gICNpbmNsdWRlIDxkcm0vZ3B1X3NjaGVkdWxlci5oPg0KPiAgI2luY2x1ZGUgPGxpbnV4
L292ZXJmbG93Lmg+DQo+ICsjaW5jbHVkZSA8bGludXgvcmN1cGRhdGUuaD4NCj4gIA0KPiAgI2lu
Y2x1ZGUgInB2cl9jY2NiLmgiDQo+ICAjaW5jbHVkZSAicHZyX2NvbnRleHQuaCINCj4gQEAgLTE5
Myw3ICsxOTQsNyBAQCBwdnJfcXVldWVfZmVuY2VfaXNfdWZvX2JhY2tlZChzdHJ1Y3QgZG1hX2Zl
bmNlICpmKQ0KPiAgCSAqIEN1cnJlbnRseSB0aGUgb25seSBkbWFfZmVuY2UgYmFja2VkIGJ5IGEg
VUZPIG9iamVjdCBpcyB0aGUgam9iIGZlbmNlLA0KPiAgCSAqIGUuZy4gcHZyX2pvYjo6ZG9uZV9m
ZW5jZSwgd3JhcHBlZCBieSBhIHB2cl9xdWV1ZV9mZW5jZSBvYmplY3QuDQo+ICAJICovDQo+IC0J
cmV0dXJuIGYgJiYgZi0+b3BzID09ICZwdnJfcXVldWVfam9iX2ZlbmNlX29wczsNCj4gKwlyZXR1
cm4gZiAmJiByY3VfYWNjZXNzX3BvaW50ZXIoZi0+b3BzKSA9PSAmcHZyX3F1ZXVlX2pvYl9mZW5j
ZV9vcHM7DQo+ICB9DQo+ICANCj4gIC8qKg0KPiBAQCAtMjQ2LDEzICsyNDcsMTMgQEAgc3RhdGlj
IHZvaWQgcHZyX3F1ZXVlX2ZlbmNlX3B1dChzdHJ1Y3QgZG1hX2ZlbmNlICpmKQ0KPiAgCWlmICgh
ZikNCj4gIAkJcmV0dXJuOw0KPiAgDQo+IC0JaWYgKFdBUk5fT04oZi0+b3BzICYmDQo+IC0JCSAg
ICBmLT5vcHMgIT0gJnB2cl9xdWV1ZV9jY2NiX2ZlbmNlX29wcyAmJg0KPiAtCQkgICAgZi0+b3Bz
ICE9ICZwdnJfcXVldWVfam9iX2ZlbmNlX29wcykpDQo+ICsJaWYgKFdBUk5fT04ocmN1X2FjY2Vz
c19wb2ludGVyKGYtPm9wcykgJiYNCj4gKwkJICAgIHJjdV9hY2Nlc3NfcG9pbnRlcihmLT5vcHMp
ICE9ICZwdnJfcXVldWVfY2NjYl9mZW5jZV9vcHMgJiYNCj4gKwkJICAgIHJjdV9hY2Nlc3NfcG9p
bnRlcihmLT5vcHMpICE9ICZwdnJfcXVldWVfam9iX2ZlbmNlX29wcykpDQo+ICAJCXJldHVybjsN
Cj4gIA0KPiAgCS8qIElmIHRoZSBmZW5jZSBoYXNuJ3QgYmVlbiBpbml0aWFsaXplZCB5ZXQsIGZy
ZWUgdGhlIG9iamVjdCBkaXJlY3RseS4gKi8NCj4gLQlpZiAoZi0+b3BzKQ0KPiArCWlmIChyY3Vf
YWNjZXNzX3BvaW50ZXIoZi0+b3BzKSkNCj4gIAkJZG1hX2ZlbmNlX3B1dChmKTsNCj4gIAllbHNl
DQo+ICAJCWRtYV9mZW5jZV9mcmVlKGYpOw0KPiBAQCAtMzM5LDcgKzM0MCw3IEBAIHB2cl9xdWV1
ZV9jY2NiX2ZlbmNlX2luaXQoc3RydWN0IGRtYV9mZW5jZSAqZmVuY2UsIHN0cnVjdCBwdnJfcXVl
dWUgKnF1ZXVlKQ0KPiAgc3RhdGljIHZvaWQNCj4gIHB2cl9xdWV1ZV9qb2JfZmVuY2VfaW5pdChz
dHJ1Y3QgZG1hX2ZlbmNlICpmZW5jZSwgc3RydWN0IHB2cl9xdWV1ZSAqcXVldWUpDQo+ICB7DQo+
IC0JaWYgKCFmZW5jZS0+b3BzKQ0KPiArCWlmICghcmN1X2FjY2Vzc19wb2ludGVyKGZlbmNlLT5v
cHMpKQ0KPiAgCQlwdnJfcXVldWVfZmVuY2VfaW5pdChmZW5jZSwgcXVldWUsICZwdnJfcXVldWVf
am9iX2ZlbmNlX29wcywNCj4gIAkJCQkgICAgICZxdWV1ZS0+am9iX2ZlbmNlX2N0eCk7DQo+ICB9
DQo+IEBAIC01MDgsNyArNTA5LDcgQEAgcHZyX3F1ZXVlX2dldF9qb2Jfa2NjYl9mZW5jZShzdHJ1
Y3QgcHZyX3F1ZXVlICpxdWV1ZSwgc3RydWN0IHB2cl9qb2IgKmpvYikNCj4gIAlpZiAoIWpvYi0+
a2NjYl9mZW5jZSkNCj4gIAkJcmV0dXJuIE5VTEw7DQo+ICANCj4gLQlpZiAoIVdBUk5fT04oam9i
LT5rY2NiX2ZlbmNlLT5vcHMpKSB7DQo+ICsJaWYgKCFXQVJOX09OKHJjdV9hY2Nlc3NfcG9pbnRl
cihqb2ItPmtjY2JfZmVuY2UtPm9wcykpKSB7DQo+ICAJCWtjY2JfZmVuY2UgPSBwdnJfa2NjYl9y
ZXNlcnZlX3Nsb3QocHZyX2Rldiwgam9iLT5rY2NiX2ZlbmNlKTsNCj4gIAkJam9iLT5rY2NiX2Zl
bmNlID0gTlVMTDsNCj4gIAl9DQo+IEBAIC03NTUsNyArNzU2LDcgQEAgc3RhdGljIHN0cnVjdCBk
bWFfZmVuY2UgKnB2cl9xdWV1ZV9ydW5fam9iKHN0cnVjdCBkcm1fc2NoZWRfam9iICpzY2hlZF9q
b2IpDQo+ICAJICogZG9uZV9mZW5jZSB0aGF0J3MgYmVlbiBpbml0aWFsaXplZCBlYXJsaWVyLg0K
PiAgCSAqLw0KPiAgCWlmIChqb2ItPnBhaXJlZF9qb2IgJiYgam9iLT50eXBlID09IERSTV9QVlJf
Sk9CX1RZUEVfRlJBR01FTlQgJiYNCj4gLQkgICAgam9iLT5kb25lX2ZlbmNlLT5vcHMpIHsNCj4g
KwkgICAgcmN1X2FjY2Vzc19wb2ludGVyKGpvYi0+ZG9uZV9mZW5jZS0+b3BzKSkgew0KPiAgCQly
ZXR1cm4gZG1hX2ZlbmNlX2dldChqb2ItPmRvbmVfZmVuY2UpOw0KPiAgCX0NCj4gIA0KDQo=
