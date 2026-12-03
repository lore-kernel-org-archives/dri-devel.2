Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B52C6606A32D
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:00:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=p1AN3Jt0;
	dkim=pass (1024-bit key, unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=9/xgTawW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0AC24112D07;
	Fri,  4 Dec 2026 07:59:48 +0000 (UTC)
X-Greylist: delayed 1453 seconds by postgrey-1.36 at gabe;
 Thu, 03 Dec 2026 11:42:46 UTC
Received: from mx19-00a35602.pphosted.com (mx19-00a35602.pphosted.com
 [66.159.255.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5248A10E141
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 11:42:46 +0000 (UTC)
Received: from pps.filterd (m0510869.ppops.net [127.0.0.1])
 by mx19-00a35602.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3Ab4ql268620; Thu, 3 Dec 2026 15:17:40 +0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae; h=
 cc:content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 sel1; bh=HC2kFLj+hfelsqIznziPegcBh1bzqWCYPoXpCRTPS/o=; b=p1AN3Jt
 0KUKzsW7sqMJWXAzti0LEy2zOFgOH+H1oCqHM4uNrTFPYl9XBZcvdLkiFE6kKTUE
 HHoNhXhvydpSBpWz0fYyV7Ebw7+TLX9Gs8iFcrThdbfCrWhYmdN70NHF4YCCSv3e
 oiJxAcKlh560tFvsO49L/K0PlzrLmadblb+LeDQSXWkF6uetXCRfwXkmf0KYwjzf
 c55TkTndDGH2joqDgXi2typb3tuBeM/uXQwnmURYOx7JUXRcSuUlurgNbbv1ACUB
 Fj6TvlW24Y2Qv7OdO9yPRMfPD1YripjpkXGFIr33iP8oDl5yodoBLpoorFQgxZzc
 t1nULeZkWlLY2gQ==
Received: from dxzp273cu001.outbound.protection.outlook.com
 (mail-uaenorthazon11021101.outbound.protection.outlook.com [40.107.54.101])
 by mx19-00a35602.pphosted.com (PPS) with ESMTPS id 4ja832h0a3-2
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 03 Dec 2026 15:17:40 +0400 (ZP4)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HaKD96vZG7BHdFOAcTVAKXApNBPqd+OyuW152tYm03/rWEXLuxozTEV7jzarFLU85seqTyUBl5vrPj0p5d66k57IpLNWSI9jXqNdAKiLDmhcDOFJp/SWDWy0whD2xJlI6V56fV37dYy9ukDGI6Vw3w/7GYBoyze+rwktOWO2L10L0JEfIbSlebV8JJdqq5GXrn5fvfzP4dUZHc2/QRXEYNtKGQpn8V/E2t4bEc3xfgqWAQuqpqWSTZBWJ3UPOjAkdaRAH2ODPOVdiz3UzUY9Z45MSSfJcNOpQgHCz4J+do4elUNjxc1jmxvP0/5sJQqVt4WwODsNYJ0vQUkOybMh7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HC2kFLj+hfelsqIznziPegcBh1bzqWCYPoXpCRTPS/o=;
 b=ensvTq687urKRl54XxHErHxNv0m0JY8dkJud0Ug/qVDaqBobArDnnJ3w71COSdVGGLuoUeZDJaf8sGwsSp7kpZEJ1HyVYjYyOgH5JrAWQFxoo3/u2TAmqJAHxMJkKPxiuVU3Vp2nCxmOXedC3RN83rZHoeBlCH1KFiOguBlMTgc5vElTVEXgbAr/zMVkK0cM69UUF9/cAfOFbl6Y5l4mllfXCExKVBVXtd7FuxTRKshzyyuqHPTb47NXPjAZmh8snksaFHu0B7OkmoaY+waPL/UuEEKSwxC+t3mtADBw11N4UdqpGpukiEaH0JCDYlnHxJI5Ns+LV4i7UPWnPW0FIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mbzuai.ac.ae; dmarc=pass action=none header.from=mbzuai.ac.ae;
 dkim=pass header.d=mbzuai.ac.ae; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HC2kFLj+hfelsqIznziPegcBh1bzqWCYPoXpCRTPS/o=;
 b=9/xgTawW20sgRH40foaMGDPQFmnlzR2KkBgWKgBQpOq4tqpHhcUBuci8P7VK9L9DHYCy4YgJyNuSqvHF9aLgdFDKpP3sPcYZ0x94IgBGIDCWCtrSJTPRqjIoqO2VlC6Sz7/k1WmI8Rq+7Lu0vnPZ0VKWUW2cbhEPsfi6Wt0XyR8=
Received: from DX1P273MB1081.AREP273.PROD.OUTLOOK.COM (2603:1086:300:55::12)
 by DX5P273MB2696.AREP273.PROD.OUTLOOK.COM (2603:1086:300:d2::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 11:17:38 +0000
Received: from DX1P273MB1081.AREP273.PROD.OUTLOOK.COM
 ([fe80::7ba0:b068:fce3:c8c3]) by DX1P273MB1081.AREP273.PROD.OUTLOOK.COM
 ([fe80::7ba0:b068:fce3:c8c3%6]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 11:17:37 +0000
From: Arina Kharlamova <Arina.Kharlamova@mbzuai.ac.ae>
To: Icenowy Zheng <zhengxingda@iscas.ac.cn>
CC: Arina Kharlamova <Arina.Kharlamova@mbzuai.ac.ae>, Jianmin Lv
 <lvjianmin@loongson.cn>, Qianhai Wu <wuqianhai@loongson.cn>, Huacai Chen
 <chenhuacai@kernel.org>, Mingcong Bai <jeffbai@aosc.io>, Xi Ruoyao
 <xry111@xry111.site>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Philipp
 Stanner <pstanner@redhat.com>, Bjorn Helgaas <bhelgaas@google.com>,
 =?utf-8?B?S3J6eXN6dG9mIFdpbGN6eemHjHNraQ==?= <kwilczynski@kernel.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH] drm/loongson: Do not add a devres action on every resume
Thread-Topic: [PATCH] drm/loongson: Do not add a devres action on every resume
Thread-Index: AQHdgR4M0ACPa2wQTkWq8dbFi5de7bdJTusAgAHemoA=
Date: Thu, 3 Dec 2026 11:17:37 +0000
Message-ID: <BD607E9B-E199-4669-AA48-F29A84DA0E08@mbzuai.ac.ae>
References: <20261201-s2p-d60-v1-1-d88cf22132ab@mbzuai.ac.ae>
 <943081d16341165cb34ccbc5b3d0f966c6369d44.camel@iscas.ac.cn>
In-Reply-To: <943081d16341165cb34ccbc5b3d0f966c6369d44.camel@iscas.ac.cn>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mbzuai.ac.ae;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DX1P273MB1081:EE_|DX5P273MB2696:EE_
x-ms-office365-filtering-correlation-id: 3115e294-df25-4a4c-cd6b-08df512f09cb
x-ld-processed: c93272d3-1b07-4b3d-a3b6-19b34a973915,ExtFwd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|786006|23010399003|366016|1800799024|10070799003|376014|7416014|38070700021|10067099003|56012099006|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|22082099003|18002099003|4143699003|11063799006|5023799004|6133799003;
x-microsoft-antispam-message-info: Zw1O5nhRzaWNZ38MHCY4KnqZsSYb+YNSk+3PVX4HTyeoHHStD8Gz12kabWi03KgpCTteKDj7pgG9OMkepNlkIZjBgP6WaCdD+sIlwsz0EiM/lRXsSXO2Dd3brXfcAnrEou4xNrv5rQRu5SwIga9WQRNaukpwXB5oEJmt7X/f3zmDpJyoXGz04erTYsN8KrqnOw35kwX4fBb1LKMamM9n33h8jVIgTdnKiHDbT8ETgcTjblF25BILwfzmAniAv5gnptVmzfAuTdYBiKGl56HLySc+QSTVdfi502nx8LlBGtuWJtYCQBbnHtv31ECdbe9QSaR5SxFXikNRHkuGojjiIJTEmTEG8nTxU98r7GerHr9M9m7NXlVxMLRwNW/IVIceQX1h+oV8w5zyjiyGeKgoQjl2kiBG5D/EpvCMt/lrrjJZ02RLV0vALZwNsJ0Q/YZqnKlVMZoWpyx2ytNRf5/dCPeqQC0mExLAiEOTuM3q0u2qPnFfOC8XGKNK3lrh7V4VviQNKDSdzdL2IclgTD60cLJ7PpbkMN5P5cOV3UlgqRg/3YIQZsmb41CnaDm24j35vEjYFJvuwE7tLPIhS2frNefRGDOkMgVWO1aWeZgKlHqENgBzvuo0xNKY4B46DyhEBPRq9PhfYbmMZX4xkP0xr05s9Eu0Pa3KII/alwKB36d7GAd3ojR0EI+anK5Ft6rsjfkvETwiqNC8fLrjzZzwz8f1Mv49IO53lw6zkKmIJE0=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DX1P273MB1081.AREP273.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(786006)(23010399003)(366016)(1800799024)(10070799003)(376014)(7416014)(38070700021)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006)(5023799004)(6133799003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ZXRXR0JrcXJXVEZXdXhXclY3dGczN2YzWUNMdzI2NUhFbUNjRURxVmF2Zm5L?=
 =?utf-8?B?aHUvUjRHc3VOQlJUNnUrZ3c1aHVPRHhkeGU1cjhZRkFuM0dPUE83bDVkSHpv?=
 =?utf-8?B?SUNmemFKUVozL2k4MXd6VENiVkNSb05xN1N4OXA2S3lGMXNKa3lZRlU5aUhj?=
 =?utf-8?B?SlNVSmg2MTRLYUxpQVlQU0ZXL2UxR1pnR1hlaW5WUURnZmxwM0JWekN3Q0NN?=
 =?utf-8?B?QnIra2tMSUdwUXRKbFhWNjI5Z04yYkZ5UDVIeUc1RGtaSjhJdEpXd3Jla3Aw?=
 =?utf-8?B?eUJveWhPKzd3aGF6RkM1NlBSdDVXbEs2aEtYa1dSU29kRDdMMWJmSmZxL2Zl?=
 =?utf-8?B?Ylc1WlhEYzlpa05BdkhuWk1nWUtoK3dNVzBXWURpZGQ5cGNjdjNiRzZwOVNC?=
 =?utf-8?B?NmVueU1QTW9uL0h6UUNxWVpCUmhTb2hqN1JjY0lQRU1NR0I0T1hYUmtoNHFJ?=
 =?utf-8?B?YzBGR1FMQnk4d3Rvc3I3VGRDZE95a2N6L1hBbnBvQlMwZHVRTjV6OEpvc3hw?=
 =?utf-8?B?Qmd1TG5KbDJDdjdlclZoSWxwdXFOWEN3VTc0L3l0UUYza21mV1A4dVNhWFUr?=
 =?utf-8?B?K2tlbVR2YkNnVGRqZXM0Y0c2bXhXRlM2RHFsTm1QNVljWFo3Y3o1V2Q2cDF4?=
 =?utf-8?B?MTROa2tobERvOXljS0czSDlyRVhUaTZSM3Y2U0tQSUpOWENCTG1oaGRJcXdl?=
 =?utf-8?B?d3BDSXZXSDY5TitqRS9nMTVRNGlNZ0ZEcWtSRGpkUjVTZGx5VXg2UlFHY2xx?=
 =?utf-8?B?Z2QxZlhyc1Z1R3BIanQydE96bE5HZ2xyUHpQTGtKYlA4RVBYa3hRaFhsd0Yv?=
 =?utf-8?B?MmRPOUVwbUo5UXUxMkkxeGF0SGV4dWdLV0o3d3M1YkFqTEZDamRvN3ZDRUxW?=
 =?utf-8?B?dG9NRVBFczFWZGFTamtONHphd3ZWWFNXUXZIaFN3a1pjZWhoeC8yKzcyRnd6?=
 =?utf-8?B?bTJMYk9GMGdpSHFqYzRsSTJyVGkzNExaZ1pCZnBmaGtCMUdMRG5YUzM0QjlP?=
 =?utf-8?B?WWNFSDZUK0JKemtFRzlZL1d5YlN1L25Wa1I3S0YveW9UZDZNU1NtSjUxSHR3?=
 =?utf-8?B?TmxpNGxTRUtNMWlaQ2JMaDdNQlFBeEc3RWNNcEVwMWdWYWFvdnhJOG9PejY5?=
 =?utf-8?B?MGkwdkFNK09XYWpac1hQK3NDby9oVWRMWXJ6V3phY2phQy83Uzc0SDBJYm9h?=
 =?utf-8?B?UWQwbXBTOCtCZnRTcXEvNHhOd1d1Q1d3VTV0UU10Y3hzam1remFnS2ZSckFN?=
 =?utf-8?B?NllGd0ZlTmgrdEJXeFJIT05aUHRxcURpZXFXT2tscmJpMUdIbi80VUU2akZ6?=
 =?utf-8?B?OThMYVVZQVFGckc2SzM0b3VZT2ZvalVOelRwUm5EekJKWkl6WFpmTDQxN0Vq?=
 =?utf-8?B?VHZNS3Vua1ZSTjNRaGlORVVBb2EzbkxHdlJwM2tPM3hJcG1TWFRwN1hkRmFG?=
 =?utf-8?B?SmppTXd5R1ZsMzkxd2k4dWdCTTh5U28rZTZOWVlTOTk2ZFdldU9HYWo4K0N1?=
 =?utf-8?B?WkZ6YUZjQ1R1TUZHbFpwdGUwWEdNdDE1TmFRNTgxcCtUK3MwbXJCRUZuaXNk?=
 =?utf-8?B?S3FjazVNMkZJV2pMQnZ4WGZRVS8wWFhQWGh5R3ZqY2dudVRSVWp4UkJDUzlt?=
 =?utf-8?B?UFlLMTRNS1VXeHJzdTJMWTQ2a3l6ZUJOemtteUtkUjJxeDAzSllRMzEvRTMv?=
 =?utf-8?B?RHlqSHpmY0ZRU2RsK1kweEZVSG5OQll3V0lIQ3B5WjBiLzl2cGgvVWFueDE2?=
 =?utf-8?B?LzdXUDhoem9ZQkhVWkZUVGJiOUt5R0RpTzlBdGF3bFlWYmNKeVVUaUtNMzNE?=
 =?utf-8?B?cHpseS8zQm1xUEtSd3MvZ2lrMDdxSC94T2RFN0dCeWRrRzFvM1RQa0w1RWZn?=
 =?utf-8?B?Y0plV29PS2R0bUs5Z0JISXhIc3o1VjVBM0pqSzlWOWRrRDUvUStNOHprMGs0?=
 =?utf-8?B?SS9EVjM0UVZBdURibXFqN3lLRk9xOHFyM2R6L01FeXRqODR0VUs4VUhkUm4r?=
 =?utf-8?B?MVQrQUxIVnRWUmNCd3BVRHpmNFRjWnpXN0ZSMWZsL0N6dDV6MUc4blR6a0pF?=
 =?utf-8?B?SmFYWkZrcVZkMDZkajVHSSs2SjhRZm1aK3hBR3IyaytNK001TUV0Mm1ZTldI?=
 =?utf-8?B?SExoQTUyeG9waVM4RlcwZXlkWGM3eEVxT0ZNRzQ0TEY0M202ZXQ4aHV0UFNu?=
 =?utf-8?B?Q010V1JpY0hZVzdkTlNORG0xeUtmMTdNL1BBdkUyZENyS2ViQ3BpdnFBOWpR?=
 =?utf-8?B?THZieVNBM3hCd3dlbHRselJaV0RDYnVLSWI4MWtta3p5R09HM2dLVS9iTVFZ?=
 =?utf-8?B?ajl3RlIyQVRlR28rVDJOQ2NaN0xIZktyT3FTSUdhK2kwUVNkYVlicGljbXdl?=
 =?utf-8?Q?es+XPGoMAasnezewuOAZdBuGus/o6wGnd3/hqcgH/OZIv?=
x-ms-exchange-antispam-messagedata-1: 2qDtixJXSmjbGEXuNZOLsDSUD+Z0J4tDtYA=
Content-Type: text/plain; charset="utf-8"
Content-ID: <D60DA4BD68750F429ECD2A0752F008C9@AREP273.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: W/BN/97IbRY7VjtvKB92gr9R3zKWTFap6ye5EE6sfSfMvZzIKxIQKmQQAJLyTVAQM/rWRn85zNY4vrLgjmx+yEkw6HukmfoZfdervvIRGux2cx5cn10qtrSFpC8MrPjPQDGa1QRxrMspU+iA4X5HO4hyjv2JiKpdjLmJBo+ghf6vUQ4vL4Qu3Tx8xRZmHqaVtxvBH/QdV1vTpNzPV+bXIKCMQAYzW3I424KHq8ACFkqD9YWlLJmMU07IOWaH1a1CCA6MeyuP0EGlkO1Hx3v9Wa83rXtaiSH0epE8eu2Wh7n8W42dGw7aD0luPrlm6Uyv1VvBTm9fFgWQRQKf28lYcA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: p1bF/oJ4jzmch/F4LM5EIf1fimW0ZnlGrAvYZyiq4r6XxkieKZbmUS+ag2DjDIoCab/WS04PuqGF5Dj1I5sqDVJRUXREMJd3AGM5eWkULHZi/VQCoBPnW3+UvwHLF3BAybgKZ6asTlV1gwYa98VDVm6gnWvGO3dNyfC8HGbwpMxwrNTxmDjbfdWgnmgm/tHmUbMhVfl3y3pz9emDnYLWFs8uHae9a/i3Y6jpkRrNl9HVISOi6aSXlyaXHDA0lhJqQG9S+dTHFw4GPyCaYiZsCt6Re1sy8neCxfkjMsSWCSP6vq3czOvIQRjHqFwgZTe8FdajvX7FO6a7yud4DmugXAiWYS29W4DOB9hYFEUr9RTwvVzyHNIM+JQxZsQyimy8/3Fn8IttXHmJ9xBKa4QxrvCKFOSGcGF6mEeKxyzVJCKcJTEW1MFOe1km+ljogUbWcEQvCtJrZSUiTLUYH16aQ+fc6EH8KGgoz5SFQo2x0H5zAoMFtMfSdYJ82jjCANy82gB0ypl2Ey59HCj5r3t/0CC66s29kR40P5iUp27euTViAzPESswfs2E341P7YDChyTf5lrlRG8MoB5ZB9WnwdYix9EBaX6Fkk2GIvRtOG2LZPUH/QzdkeJD2imFOEpuQ
X-OriginatorOrg: mbzuai.ac.ae
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DX1P273MB1081.AREP273.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 3115e294-df25-4a4c-cd6b-08df512f09cb
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 11:17:37.9411 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c93272d3-1b07-4b3d-a3b6-19b34a973915
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: FWFJMwMmCni7Kz2TR72I/BwaZh6pJTgx/DyKieunQSDP0GzTdR6pggvsJqX/hbuVunM61wYuHtQmnfx/HRAjf/w1y5P4VqsZHvOU5wcFHr0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DX5P273MB2696
X-Authority-Analysis: v=2.4 cv=VOxIDNPX c=1 sm=1 tr=0 ts=6b114fd4 cx=c_pps
 a=0ajVydvDK9s4Y5wAGL+7iw==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=K6VQkKHIHxrc2ZUh:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10 a=aQvQCa7QHqIA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=QdMwLR48cosC4d8wL4pC:22 a=1OPiFu0_GU543GzHaBlU:22
 a=VwQbUJbxAAAA:8 a=ICHJC5Nm2qbf0fV-sPIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: TZMLk_ipCJ2WLDg8SJGuwuxjEcjwNpX_
X-Proofpoint-ORIG-GUID: TZMLk_ipCJ2WLDg8SJGuwuxjEcjwNpX_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NCBTYWx0ZWRfX3SWxij4neEsx
 IKRELwzHQ7d55ORJSiFjdIj8m0+xywO2yPiXdy2ZKtXmtXfBSxxzdSlIWXiY5aDRQwXjG1bc2+u
 EXpoP6kO4qG5oOxbs814jiVLciIinBu0ukMDpR2g7k1KDLyL2L6NBvdbdYw6m5OaYLoKh94JDmu
 MjUr/sP+4tOcWpG1Vo1Izvgoc/CNHuBBJmugpl1geGXd6FNchpSLnE+isOaSwtVp6UWN2BwZM1i
 NJb29Jjhck+rcUpEl5ssQzDx9fOqqBd+4ZN5nLZ7BJoFsLTKce9Or9ZA05FqrraHCzpcLLA2pLP
 Mlks+Zp4XRhLq5+S33VEmEeQAPeRyzYe35KLc+GGhojZAhwSlm5ROk7hqbugIFZoCe3+7wFTLKu
 Qzr2eluwYR4Io4ntlfweccXGfyhGI9AAwCDWmIy0sXGNJwPhMe2fUTVv89sTDoGLtXSgRN4nUnF
 wb8zolFHH8WTJYC6u7Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NCBTYWx0ZWRfXyBGF1+fKlQqV
 toxdIdynUwe7IvDuNLbUWC+l8bNlIoC30/AGUPqX6jPbXTWQwv4ETspSozvYVC0cCm21Eav3lj3
 Pjou7kgeTcP6tBb3JDdfOYuRbGmMsYE=
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11984
 signatures=596817
X-Proofpoint-Spam-Reason: orgsafe
X-Mailman-Approved-At: Fri, 04 Dec 2026 07:59:46 +0000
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

SGkgSWNlbm93eSwNCg0KPiBXaWxsIHRoaXMgbGVhZCB0byAtRUlPIHdoZW4gdGhlIGRldmljZSBp
cyBlbmFibGVkPyBUaGUgJiYgb3BlcmF0b3Igd291bGQNCj4gcmV0dXJuIHRoZSBmYWxzZSBpZiB0
aGUgZmlyc3QgY29uZGl0aW9uIGlzIGZhbHNlLg0KDQpOby4gV2hlbiB0aGUgZGV2aWNlIGlzIGFs
cmVhZHkgZW5hYmxlZCwgIXBjaV9pc19lbmFibGVkKCkgaXMgZmFsc2UsIHNvDQp0aGUgJiYgc3Rv
cHMgdGhlcmUsIHBjaV9lbmFibGVfZGV2aWNlKCkgaXMgbm90IGNhbGxlZCBhbmQgdGhlIHdob2xl
DQpjb25kaXRpb24gaXMgZmFsc2UsIHNvIHdlIGRvIG5vdCByZXR1cm4uIC1FSU8gaXMgcmV0dXJu
ZWQgb25seSB3aGVuIHRoZQ0KZGV2aWNlIGlzIGRpc2FibGVkIGFuZCBwY2lfZW5hYmxlX2Rldmlj
ZSgpIHRoZW4gZmFpbHMuDQoNCldpdGggfHwgaXQgd291bGQgYmUgdGhlIG90aGVyIHdheSByb3Vu
ZDogcGNpX2VuYWJsZV9kZXZpY2UoKSB3b3VsZCBydW4NCmV4YWN0bHkgd2hlbiB0aGUgZGV2aWNl
IGlzIGFscmVhZHkgZW5hYmxlZCwgd2hpY2ggaXMgdGhlIGV4dHJhIGVuYWJsZQ0KdGhlIHBhdGNo
IHJlbW92ZXMuDQoNClRoYW5rcywNCkFyaW5hDQoNCg0KPiBPbiAyIERlYyAyMDI2LCBhdCAxMDo0
NCwgSWNlbm93eSBaaGVuZyA8emhlbmd4aW5nZGFAaXNjYXMuYWMuY24+IHdyb3RlOg0KPiANCj4g
VGhpcyBNZXNzYWdlIElzIEZyb20gYW4gVW50cnVzdGVkIFNlbmRlcg0KPiBZb3UgaGF2ZSBub3Qg
cHJldmlvdXNseSBjb3JyZXNwb25kZWQgd2l0aCB0aGlzIHNlbmRlci4NCj4g5ZyoIDIwMjYtMTIt
MDHkuoznmoQgMDI6NTYgKzA0MDDvvIxBcmluYSBLaGFybGFtb3ZhIHZpYSBCNCBSZWxheeWGmemB
k++8mg0KPiA+IEZyb206IEFyaW5hIEtoYXJsYW1vdmEgPGFyaW5hLmtoYXJsYW1vdmFAbWJ6dWFp
LmFjLmFlPg0KPiA+IA0KPiA+IGxzZGNfcG1fc3VzcGVuZCgpIGRpc2FibGVzIHRoZSBQQ0kgZGV2
aWNlIHdpdGggcGNpX2Rpc2FibGVfZGV2aWNlKCkgYW5kDQo+ID4gbHNkY19wbV9yZXN1bWUoKSBl
bmFibGVzIGl0IGFnYWluIHdpdGggcGNpbV9lbmFibGVfZGV2aWNlKCkuIFNpbmNlDQo+ID4gY29t
bWl0IGY3NDhhMDdhMGI2NCAoIlBDSTogUmVtb3ZlIGxlZ2FjeSBwY2ltX3JlbGVhc2UoKSIpIHRo
ZSBtYW5hZ2VkDQo+ID4gdmFyaWFudCByZWdpc3RlcnMgYSBuZXcgcGNpbV9kaXNhYmxlX2Rldmlj
ZSgpIGRldnJlcyBhY3Rpb24gb24gZWFjaA0KPiA+IGNhbGwsIHNvIGV2ZXJ5IHN1c3BlbmQgYW5k
IHJlc3VtZSBjeWNsZSBsZWF2ZXMgb25lIG1vcmUgYWN0aW9uIG9uIHRoZQ0KPiA+IGRldmljZS4g
V2hlbiB0aGUgZHJpdmVyIGlzIHVuYm91bmQsIGFsbCBvZiB0aGVtIHJ1bjogdGhlIGZpcnN0IG9u
ZQ0KPiA+IGRyb3BzIHRoZSBlbmFibGUgY291bnQgdG8gemVybywgdGhlIG5leHQgb25lIHRyaWdn
ZXJzIHRoZSAiZGlzYWJsaW5nDQo+ID4gYWxyZWFkeS1kaXNhYmxlZCBkZXZpY2UiIHdhcm5pbmcs
IGFuZCBlYWNoIGZ1cnRoZXIgb25lIG1ha2VzIHRoZSBjb3VudA0KPiA+IG1vcmUgbmVnYXRpdmUu
DQo+ID4gDQo+ID4gVGhlIGRldmljZSBpcyBhbHJlYWR5IG1hbmFnZWQgZnJvbSBsc2RjX3BjaV9w
cm9iZSgpLiBVc2UgdGhlIHBsYWluDQo+ID4gcGNpX2VuYWJsZV9kZXZpY2UoKSBpbiB0aGUgcmVz
dW1lIHBhdGggc28gdGhhdCBpdCBvbmx5IGJhbGFuY2VzIHRoZQ0KPiA+IHBjaV9kaXNhYmxlX2Rl
dmljZSgpIGRvbmUgYXQgc3VzcGVuZC4gbHNkY19wbV9yZXN1bWUoKSBpcyBhbHNvIHRoZQ0KPiA+
IC5yZXN0b3JlIGNhbGxiYWNrLCBhbmQgLnBvd2Vyb2ZmIGRvZXMgbm90IGRpc2FibGUgdGhlIGRl
dmljZSwgc28gb25seQ0KPiA+IGVuYWJsZSBpdCB3aGVuIGl0IGlzIGRpc2FibGVkLg0KPiA+IA0K
PiA+IEZpeGVzOiBmNzQ4YTA3YTBiNjQgKCJQQ0k6IFJlbW92ZSBsZWdhY3kgcGNpbV9yZWxlYXNl
KCkiKQ0KPiA+IENjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnDQo+ID4gU2lnbmVkLW9mZi1ieTog
QXJpbmEgS2hhcmxhbW92YSA8YXJpbmEua2hhcmxhbW92YUBtYnp1YWkuYWMuYWU+DQo+ID4gLS0t
DQo+ID4gRm91bmQgYnkgY2hlY2tzIGRlcml2ZWQgZnJvbSB0aGUgc3BlYzJwYXRjaCBrZXJuZWwg
QVBJIHNwZWNpZmljYXRpb25zLA0KPiA+IHdpdGggdGhlIGhlbHAgb2YgYW4gQUkgY29kaW5nIGFz
c2lzdGFudCAoQ2xhdWRlKTsgSSByZXZpZXdlZCB0aGUNCj4gPiBhbmFseXNpcyBhbmQgdGhlIGZp
eC4NCj4gPiAtLS0NCj4gPiBkcml2ZXJzL2dwdS9kcm0vbG9vbmdzb24vbHNkY19kcnYuYyB8IDIg
Ky0NCj4gPiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkNCj4g
PiANCj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL2xvb25nc29uL2xzZGNfZHJ2LmMg
Yi9kcml2ZXJzL2dwdS9kcm0vbG9vbmdzb24vbHNkY19kcnYuYw0KPiA+IGluZGV4IDVhMTNkZjMx
ZWI5MC4uZTViN2IzNGQ3MzllIDEwMDY0NA0KPiA+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9sb29u
Z3Nvbi9sc2RjX2Rydi5jDQo+ID4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2xvb25nc29uL2xzZGNf
ZHJ2LmMNCj4gPiBAQCAtNDI4LDcgKzQyOCw3IEBAIHN0YXRpYyBpbnQgbHNkY19wbV9yZXN1bWUo
c3RydWN0IGRldmljZSAqZGV2KQ0KPiA+IA0KPiA+IHBjaV9yZXN0b3JlX3N0YXRlKHBkZXYpOw0K
PiA+IA0KPiA+IC0gaWYgKHBjaW1fZW5hYmxlX2RldmljZShwZGV2KSkNCj4gPiArIGlmICghcGNp
X2lzX2VuYWJsZWQocGRldikgJiYgcGNpX2VuYWJsZV9kZXZpY2UocGRldikpDQo+IA0KPiBXaWxs
IHRoaXMgbGVhZCB0byAtRUlPIHdoZW4gdGhlIGRldmljZSBpcyBlbmFibGVkPyBUaGUgJiYgb3Bl
cmF0b3Igd291bGQNCj4gcmV0dXJuIHRoZSBmYWxzZSBpZiB0aGUgZmlyc3QgY29uZGl0aW9uIGlz
IGZhbHNlLg0KPiANCj4gU2hvdWxkIGl0IGJlIGAocGNpX2lzX2VuYWJsZWQocGRldikgfHwgcGNp
X2VuYWJsZV9kZXZpY2UocGRldikpYCBpbnN0ZWFkPw0KPiANCj4gVGhhbmtzLA0KPiBJY2Vub3d5
DQo+IA0KPiA+IHJldHVybiAtRUlPOw0KPiA+IA0KPiA+IHJldHVybiBsc2RjX3BtX3RoYXcoZGV2
KTsNCj4gPiANCj4gPiAtLS0NCj4gPiBiYXNlLWNvbW1pdDogMjVmYWVjOWNlNjFjMDFmYjQ1YWJm
ODEyYTIyMmM1YjQzYzNjZDVjNQ0KPiA+IGNoYW5nZS1pZDogMjAyNjExMjktczJwLWQ2MC04Nzdl
NGQxZjk3ZGUNCj4gPiANCj4gPiBCZXN0IHJlZ2FyZHMsDQo+ID4gLS0gDQo+ID4gQXJpbmEgS2hh
cmxhbW92YSA8YXJpbmEua2hhcmxhbW92YUBtYnp1YWkuYWMuYWU+DQo+IA0KPiANCj4gDQoNCg==
