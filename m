Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76CC5606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 09:21:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=JjGuXPLg;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=E1amqiMQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D302D1120D2;
	Wed,  9 Dec 2026 09:21:29 +0000 (UTC)
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7286C1120D2
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 09:21:18 +0000 (UTC)
X-UUID: df1bd078f3b111f1a7aecdb2598be72c-20261209
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com;
 s=dk; 
 h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From;
 bh=lFE+U+FnHMxIRvA1yUNiTKfag7dU6JwIsMqBv2K7OlM=; 
 b=JjGuXPLgcYzm498dgP0gvQWQVA8GDrACaPsJ+sTQg5CCp7XlFfhya2D/tyc7BNeZ9JOPQl2vFPZRo83qE8tz/mIZLzyWrtRI7BzP5LF2iaMkHynUS59bE3PpxjxgPmjBr952fMw6wQmxTn3O5iNQkHcvJbBdnIugW3C+aFujK44=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22, REQID:19f56e45-f7cb-4796-8a27-153af595d09e, IP:0,
 U
 RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
 release,TS:0
X-CID-META: VersionHash:d36851b, CLOUDID:99442d64-7e64-4e67-a26d-1a92a2376b47,
 B
 ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
 Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:n
 il,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: df1bd078f3b111f1a7aecdb2598be72c-20261209
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by
 mailgw02.mediatek.com (envelope-from <ck.hu@mediatek.com>)
 (Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
 with ESMTP id 2033792099; Wed, 09 Dec 2026 17:21:10 +0800
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 mtkmbs11n2.mediatek.inc (172.21.101.187) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 17:21:09 +0800
Received: from SI4PR04CU002.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 9 Dec 2026 17:21:09 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wcdL1yvcG4fsQ5x92U0AvLMuAhXeQWqDUL5R8H+I5fDxBkENmSI+O7rGNaglkWdCtQF8ZyB3mGsaNFzjrpprN17mXILihYKSgR4TvGW/wX/SmVXRq3f0jFVU6/nSmNgBrvVG0o4Zsan9e4TdkymnCX1rLvVblkYqFN/w8UnOXdzm71rS1xC1N0ehxELSaswhXE6ci0TnbOZxbmenVbkAPg/m/dB9P1PI95TIMF5JO2Ma6A4dzC2hnS6BH+wr/Wdo1PRDkeGfvn/39i+ikDlCAw3fV2WxcnqU3EzluJOAlLImY5xrP4eP+sGJVHq6i48gSD07gJ4CFjMU/OdarxEBpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lFE+U+FnHMxIRvA1yUNiTKfag7dU6JwIsMqBv2K7OlM=;
 b=lL+4V9DdZI1MIPcmYlw2P2ojYXGR/ZRWNpYhyrWvuUEfVrLXgHX04AKPKOnnZhh7ieK/DcYbeJMps97EnHuQHtl6EDWGRdSHZ7tqMfNE5u4tLHkZKvojgZHGzeSbZFRvGtqKwNPD1SOJsiNAOJju3b5Y9IlMHKji57gZY0vfJqjB9gacccBX5G8ndev/gy+cDZ7yziNN3WPXqavD6xFPXUfw1v43rIp/8obGb5eoJgdPDGVoiMoHVav7hK5zZmysD538IxtZHK2/PO72kDC/wdA6BWSbpXSrXTDBUw+Vvf0kPI81V9PvkMyET5mvUif5e0rrQQOygVTxmpTgsaPFxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lFE+U+FnHMxIRvA1yUNiTKfag7dU6JwIsMqBv2K7OlM=;
 b=E1amqiMQ0T5GUmLLQhuvipJpVvFitkWY6PXYFc5xOQzzQftj5r4iKus9qAG8slZFQWWoNsXG5rWpZ4bmXR+17wolpEx1aCJbWV9gu3NC8aFI/rd03wfnGtMd/1toZsKKT/FlnEhtybh0CgmRbVfIu/95F3GfhNARNEP5GTAKQ/s=
Received: from KUYPR03MB9902.apcprd03.prod.outlook.com (2603:1096:d10:91::20)
 by SI4PR03MB9842.apcprd03.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 09:21:06 +0000
Received: from KUYPR03MB9902.apcprd03.prod.outlook.com
 ([fe80::9598:2e59:20dd:960b]) by KUYPR03MB9902.apcprd03.prod.outlook.com
 ([fe80::9598:2e59:20dd:960b%5]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 09:21:06 +0000
From: =?utf-8?B?Q0sgSHUgKOiDoeS/iuWFiSk=?= <ck.hu@mediatek.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 "chunkuang.hu@kernel.org" <chunkuang.hu@kernel.org>
CC: "robh@kernel.org" <robh@kernel.org>, "tzimmermann@suse.de"
 <tzimmermann@suse.de>, "simona@ffwll.ch" <simona@ffwll.ch>,
 "mripard@kernel.org" <mripard@kernel.org>, "kernel@collabora.com"
 <kernel@collabora.com>, "linux-mediatek@lists.infradead.org"
 <linux-mediatek@lists.infradead.org>, "maarten.lankhorst@linux.intel.com"
 <maarten.lankhorst@linux.intel.com>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "conor+dt@kernel.org" <conor+dt@kernel.org>,
 "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
 "krzk+dt@kernel.org" <krzk+dt@kernel.org>, "p.zabel@pengutronix.de"
 <p.zabel@pengutronix.de>, "airlied@gmail.com" <airlied@gmail.com>,
 =?utf-8?B?SnVzdGluIFllaCAo6JGJ6Iux6IyCKQ==?= <Justin.Yeh@mediatek.com>,
 "matthias.bgg@gmail.com" <matthias.bgg@gmail.com>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
 =?utf-8?B?SmFzb24tSkggTGluICjmnpfnnb/npaUp?= <Jason-JH.Lin@mediatek.com>
Subject: Re: [PATCH v2 38/46] drm/mediatek: Enable bring-up of
 multi-controller CRTC paths
Thread-Topic: [PATCH v2 38/46] drm/mediatek: Enable bring-up of
 multi-controller CRTC paths
Thread-Index: AQHdE4ZvwMEzlKT2qUyMMP5noL5f/LdVVi6A
Date: Wed, 9 Dec 2026 09:21:06 +0000
Message-ID: <17aec3bcd6ace7f32b4196cd7d4beac7893f4057.camel@mediatek.com>
References: <20260714114414.184512-1-angelogioacchino.delregno@collabora.com>
 <20260714114414.184512-39-angelogioacchino.delregno@collabora.com>
In-Reply-To: <20260714114414.184512-39-angelogioacchino.delregno@collabora.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.52.3-0ubuntu1.1 
x-ms-traffictypediagnostic: KUYPR03MB9902:EE_|SI4PR03MB9842:EE_
x-ms-publictraffictype: Email
client-request-id: 3fa34a9c-b28f-4e9c-97c2-5c216f871ef4
request-id: 12f6cb51-2b44-4aec-44c5-08df55d5c0fd
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|42112799006|366016|1800799024|7416014|376014|11063799006|4143699003|6133799003|18002099003|22082099003|10067099003|56012099006|261026121527099003|261102123227099003|261021121427099003|261009223027099003|261021123027099003|261022075727099003;
x-microsoft-antispam-message-info: 2Y1BhM1qIGTfuLLdv9vW/qXtC1o1s+yvT9mEXfPzBMExO88cJBUabWxxQMHoUOgU3DAcaJC0DwDMYO20TM0JRWcnQtzw1H0eEBRAQ1BxFuoaSC9DTLamdoPns7GSXUsz20R6b1ewAnSd1NoKAxSngqDeHvMHRs47xGQ8V1DlT4UHVCSsv9j5BeqaEQ+X3Ed+odIBuBEAglvHcxryFZhOHcMO6lv7xJsuUdAyn/Kb5kYAk/aDI8r9dp7HOVOyK+MyCxbD4iNXExB9xvCY1EqFPXCpfO+WjeD+FtmMRW1dcT/ao8qktzb9Gcwt3v8/yYTToR5vtZdULFauz4OIM+JHjC2eTRL+CL3FY52CvFQd8ktXXu5D8UiXrDarLzDl+6oAPkkhddb0ra+CdtZQY+CyCHq7SygJmUBGqDLZwWYt2ru0F4b8n67xmhrdsdsvm5x5zoUViGg3rJGKfoGPaPAx2i9XVXHr6CQseGXdTVbBP4hd+2H9ddlpPR7Pnyv1xibi0udQuw8tgYPzBLhaHkUuHEGyoE/hqBI+U0CHA4oMZb5xc1tjFUlpPZSUaL3oFRBv03A+/uF871WxLpdzKsgSgqFIZsclElcYAkncI2PsaNeTtA8DRzF7oiBxV+oE8Ji0PwxMD3lRlhIPbRZL62+Ck8aJ903xnNar73LpspMNfDc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(42112799006)(366016)(1800799024)(7416014)(376014)(11063799006)(4143699003)(6133799003)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261021121427099003)(261009223027099003)(261021123027099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?bkRLazZuL3NyUzBhbXdaODNRd0hqc2hBK3FnSU5DUHBUMDR2RzJEcFZSdGZY?=
 =?utf-8?B?dmtYelRnanRxQjJMRSs0V0FwbmhITFMzNmI2RUhyRzh0WVVEMm9LTFU3TjJB?=
 =?utf-8?B?UjkrQ0JGR1B5aVNGdEhBLzN2RUZGTEQ2WUYwTWY0VDVhbHFvZG1pQWc0cFNj?=
 =?utf-8?B?bGU3SE52SUZBOUl2Ym5aa3dPSFFQWE9ZdWFIaU5IRzRScWFqMjR0cFZQYnJO?=
 =?utf-8?B?ckFVWGlrSVk4aHFGVDhMWlZaSjZGa1RWcjcvd2Y1VXA3TDZYVTZURlVoMmRz?=
 =?utf-8?B?S0xDMXpZUnpWOStpempUSkl1dTNqcW93UWlCOWY4VGVkQUR4cmJBZXp6eTB5?=
 =?utf-8?B?bzhFalBtblZOTlMrVEZSazBGbWVwdlVnRDJDdjV0SWJ6eHRCN2FVVGpEWE5p?=
 =?utf-8?B?bFp3blRmckRkbkRiODQ5VUVvSHVDS0NWWmJuR1BqWHdTcGpqdE8zWHNLUm80?=
 =?utf-8?B?VUVrQ3hVTm5ZTjdBbXZqenhiUTZlUjhNc2FSZ1p3dkp6MGlqZ1V4eXdidUY4?=
 =?utf-8?B?Z3lITEtuWmhubG9KMU90N2lsSm9IalB4UVhWZXNkVHZISWtibmtnbUZiZ292?=
 =?utf-8?B?Z1pzNk1qNm5rU3dNZzFLYThTS3VHZHpRL21uSGNGczc2RmNYOWpmM1YxYUlF?=
 =?utf-8?B?T2h6RThLaEpkWWNaeUxlK0dTL0hES1lFVTIranNOY2NVUEFvMzZRR2NpUVAr?=
 =?utf-8?B?RVZDKzI4NVdCcys0a3UyMEZ6WlI3MjJmVWlXK0VBMjVpd0poRHYxcGtiNGlI?=
 =?utf-8?B?SVZjc0Nzd2c5MFcrMnlyZnF4bzEwRWJ0YXExVDBrcm9rR011QjQ0ZnZCK3N2?=
 =?utf-8?B?aTMyN3ZrSmxEek1sR0pkSVhBWGk4OFdKd3dVUGp4U1F5ODNEUUNLRjNkSjhZ?=
 =?utf-8?B?TXd1c2lmREdNcWpWK0JhbVVUZmFrUWVHalorN1pGTzk2Y290MHRZU3BSRThp?=
 =?utf-8?B?dmNYaDhRRGZPUTN1dENHNUJWRzIwekt6bDlpNk0vWmZwOWFWdlFLVTJYTDJk?=
 =?utf-8?B?emV3K1kyb3lKUDYwY3dvcGxkZTVmSDVDR1kvcEovYnhjS25Ud2lIdklRV2F2?=
 =?utf-8?B?QmNicFMwbVRla20yQ1FpV2c3SU9pUnJTS0xMZnRpaDNXN3R2enBLSFowSWZR?=
 =?utf-8?B?SnR4UklZc3FDS2ZOdkJ2Q0pEM1JZeFk1d2ZXdmlXQlRRNXJnMGhMaDhQS0lJ?=
 =?utf-8?B?Y1MrWnFuU1ZSRWJvQ1ZzTFYrZjdsL01nb0pycXRKUWtsSEVSME1mSGd1MW9J?=
 =?utf-8?B?S05aM2FMMy9PcTl1K2FwVjZyUmxpMWxzYkxYT0swZk1uWDgvdGxGbVJlYW8y?=
 =?utf-8?B?anZmalpGWmlBMUFEN01rb1dvZ0djTVhhYU5jQTFFUmRwcmFJczc0MFgyR0I1?=
 =?utf-8?B?VEkwcTVhMUc4T1VnVVEwbFNCSHdNMTFWcjNpZFEwVEJxWUp5RklFbU5XaUJC?=
 =?utf-8?B?U0RFKzE1OHFjNnFGTmZZTXhlbW9BNFBtVDIxVE12ck9nSDhDWUsyVW5CTnBG?=
 =?utf-8?B?Q0dtY0xnK1BKVnRWM2RPVHExcFNpM1ZBRFVUMVlSQVhNeVZSYkZUdkN3K0tM?=
 =?utf-8?B?aVBxeTdBc2xJWVB0dks2NEtwNlV3VzUrd1lWaHQ1YnFndjBQUlFmdGgvd2l2?=
 =?utf-8?B?NnR0VmgyajhzSkxVamp1TTgzOVZCZnFTcTV0eFN0b2FNZHB2eDBSVjBTZ1No?=
 =?utf-8?B?cXBDYUVtN0NPcHEwcEtuWkROcnpBNk1rYVlkcVBlZGZGSElSUkJEMzlESlJm?=
 =?utf-8?B?L2xuT3VjbVRuREhTMGZrMFNkUVlzamJ4RVQ4QUVVRVlISFJWR1kyVCtLUVVi?=
 =?utf-8?B?akk3R2ViSHlsUlQyTExJWG85R0NGSUFmSzJaQjRIS0ZsYll4MVltSHNXeW05?=
 =?utf-8?B?Qlk5N1lTcnYzWk9GWHZ2emliYjI2aTJMNjVENmw2ejcvTUY2L3VaVzlLZUIw?=
 =?utf-8?B?UlVEQVRNcVBPWFBKU0MzMTc5U0RmbXZYR0JSWG5LbnIrZFI3Q3VsaUoyeWRi?=
 =?utf-8?B?eXk3aUMwTTlZSGV6UXZhRkhhSUhXMmRnSCswakdZNHdqVDdsODcyTEk0VU14?=
 =?utf-8?B?SlM0eE50MG1qWjFMQU85NlZpb1lraTh5SmkwbmVmTE9OZEZOSUVXaWJRT3hx?=
 =?utf-8?B?dXJpZE9SdytOUEdDaFFLb1FlTzBoNFJlRHNoYlVkL2RrU0dyU1RJOVl0dTFs?=
 =?utf-8?B?anVSaVpRZFpHME1nd2RVTzFEdW9KWDJ0aEF2N1R1dlY3VXJPVnpqSnlUVDd2?=
 =?utf-8?B?Rkh4R05IRHdmbjBPOGJFbStuVklmTmwwSUt2M3dwZDNCMUNDRXhWckVzWGJN?=
 =?utf-8?B?WXI1TWJGRVh2VGFWeDVCUVU0S2FCVjBpd0twK3lzeG5sSFR3THQrQT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <EF55E67E1A65F8408838F145DF345EDE@apcprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: KHveGm/xVZQ+K7A4TykuPYfEFzealQOGhnr7zI3hZPncsvbjU8HVZCysttJU30lCkfQBpGmwDDE90kI5T2EbNVRxuSaBu3TQTqUw9yAw19E9uRULX1Sx8kmZwVSIglsYY5vDHR/70z9Yhuxt9ZQ6dDMzlN+kqcnZhgN5J2C1Ai174vcdjHOZGV+Wv/q0WLyXX88RNBqP6mNUcJ3Ytka7/HQoOCVjmlAGhfYPBa6BsP3ZrXR7qMPT/3bsp8tI4Wl8Hty+MB0QW/CSpq2/x+UvUxN99MavdXWejOinBe7Tqr7An3v8lN2syLCuAEJdBB9R3raxUNrCy7pf+drXOIQ8fg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: KUYPR03MB9902.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 12f6cb51-2b44-4aec-44c5-08df55d5c0fd
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 09:21:06.3987 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: mKUPDqviplvf8liEhlBt60zb1/7c8Bz6+KYVgVv7Gk7YdtSuA/5gO9LpJb982y70Jq7qy90JtUKgV0Vj+6YRIQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SI4PR03MB9842
X-MTK: N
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
	SPF_PASS,UNPARSEABLE_RELAY autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCAyMDI2LTA3LTE0IGF0IDEzOjQ0ICswMjAwLCBBbmdlbG9HaW9hY2NoaW5vIERlbCBS
ZWdubyB3cm90ZToNCj4gSW50cm9kdWNlIHN1cHBvcnQgZm9yIGFjdGF1bGx5IGJyaW5naW5nIHVw
IGEgZnVsbCBjcnRjIHBhdGggdGhhdA0KDQphY3R1YWxseQ0KDQo+IGZlYXR1cmVzIG11bHRpcGxl
IGRpc3BsYXkgY29udHJvbGxlcnM6IHRoaXMgZW5hYmxlcyBhY3F1aXNpdGlvbg0KPiBhbmQgd3Jp
dGluZyB0byBtdWx0aXBsZSBNTVNZUyBhbmQgTXV0ZVggaW5zdGFuY2VzIHRvIGNvbm5lY3QgdGhl
DQo+IG11bHRpcGxlIGRpc3BsYXkgY29udHJvbGxlcnMgYW5kIGVuYWJsZSB0cmlnZ2VyIHNpZ25h
bHMgZnJvbSB0aGUNCj4gdmFyaW91cyBoYXJkd2FyZSBzdWItY29tcG9uZW50cyBhdCB0aGUgc2Ft
ZSB0aW1lLg0KPiANCj4gVGhpcyBjdXJyZW50bHkgb25seSB3b3JrcyBmb3IgcmF0aGVyIHJhcmUg
ZGlzcGxheSBwaXBlbGluZXMgdGhhdA0KPiBjYW4gbWFrZSB1c2Ugb2YgbXVsdGktY29udHJvbGxl
ciB3aXRob3V0IERpcmVjdExpbmsgYXJjaGl0ZWN0dXJlLg0KPiANCj4gVGhpcyBjaGFuZ2UgaXMg
YWxzbyB0aGUgZmluYWwgcHJlcGFyYXRpb24gdG8gaW50cm9kdWNlIHN1cHBvcnQNCj4gZm9yIGhh
bmRsaW5nIERpcmVjdExpbmsgRGlzcGxheSBDb250cm9sbGVyIHBhdGhzLCBmb3VuZCBpbiB0aGUN
Cj4gTWVkaWFUZWsgS29tcGFuaW8gVWx0cmEgTVQ4MTk2LCBHZW5pbyBQcm8gNTEwMCBNVDg4OTQg
YW5kIGFsc28NCj4gaW4gdGhlIERpbWVuc2l0eSA5NDAwIE1UNjk5MSwgRGltZW5zaXR5IDk1MDAg
TVQ2OTkzIFNvQ3MuDQo+IA0KPiBTaWduZWQtb2ZmLWJ5OiBBbmdlbG9HaW9hY2NoaW5vIERlbCBS
ZWdubyA8YW5nZWxvZ2lvYWNjaGluby5kZWxyZWdub0Bjb2xsYWJvcmEuY29tPg0KPiAtLS0NCg0K
W3NuaXBdDQoNCj4gQEAgLTQ4Nyw0NCArNTcwLDcyIEBAIHN0YXRpYyB2b2lkIG10a19jcnRjX2Rk
cF9od19maW5pKHN0cnVjdCBtdGtfY3J0YyAqbXRrX2NydGMpDQo+ICB7DQo+ICAJc3RydWN0IGRy
bV9kZXZpY2UgKmRybSA9IG10a19jcnRjLT5iYXNlLmRldjsNCj4gIAlzdHJ1Y3QgZHJtX2NydGMg
KmNydGMgPSAmbXRrX2NydGMtPmJhc2U7DQo+ICsJc3RydWN0IG10a19kcm1fcHJpdmF0ZSAqcHJp
djsNCj4gKwlzdHJ1Y3QgbXRrX211dGV4ICptdGtfbXV0ZXg7DQo+ICAJdW5zaWduZWQgbG9uZyBm
bGFnczsNCj4gKwl1OCBtdXRleF9pZHg7DQo+ICAJaW50IGk7DQo+ICANCj4gKw0KDQpSZWR1bmRh
bnQgYmxhbmsgbGluZS4NCg0KPiAgCWZvciAoaSA9IDA7IGkgPCBtdGtfY3J0Yy0+ZGRwX2NvbXBf
bnI7IGkrKykgew0KPiAgCQltdGtfZGRwX2NvbXBfc3RvcChtdGtfY3J0Yy0+ZGRwX2NvbXBbaV0p
Ow0KPiAgCQlpZiAoaSA9PSAxKQ0KPiAgCQkJbXRrX2RkcF9jb21wX2JnY2xyX2luX29mZihtdGtf
Y3J0Yy0+ZGRwX2NvbXBbaV0pOw0KPiAgCX0NCj4gIA0KPiAtCWZvciAoaSA9IDA7IGkgPCBtdGtf
Y3J0Yy0+ZGRwX2NvbXBfbnI7IGkrKykNCj4gLQkJaWYgKCFtdGtfZGRwX2NvbXBfcmVtb3ZlKG10
a19jcnRjLT5kZHBfY29tcFtpXSwgbXRrX2NydGMtPm11dGV4KSkNCj4gLQkJCW10a19tdXRleF9y
ZW1vdmVfdHJpZ2dlcihtdGtfY3J0Yy0+bXV0ZXgsDQo+ICsJZm9yIChpID0gMDsgaSA8IG10a19j
cnRjLT5udW1fY29udHJvbGxlcnM7IGkrKykNCj4gKwkJbXRrX211dGV4X2Rpc2FibGUobXRrX2Ny
dGMtPm11dGV4W2ldKTsNCj4gKw0KPiArCWZvciAoaSA9IDA7IGkgPCBtdGtfY3J0Yy0+ZGRwX2Nv
bXBfbnI7IGkrKykgew0KPiArCQlzdHJ1Y3QgbXRrX2RkcF9jb21wICpjb21wID0gbXRrX2NydGMt
PmRkcF9jb21wW2ldOw0KPiArDQo+ICsJCXByaXYgPSBtdGtfY3J0Y19nZXRfY29tcF9wcml2KG10
a19jcnRjLCBjb21wKTsNCj4gKwkJbXV0ZXhfaWR4ID0gbXRrX2NydGNfZ2V0X2NvbnRyb2xsZXJf
bWFwX2lkeChtdGtfY3J0YywNCj4gKwkJCQkJCQkgICAgcHJpdi0+ZGF0YS0+bW1zeXNfaWQpOw0K
PiArCQltdGtfbXV0ZXggPSBtdGtfY3J0Yy0+bXV0ZXhbbXV0ZXhfaWR4XTsNCj4gKw0KPiArCQlp
ZiAoIW10a19kZHBfY29tcF9yZW1vdmUobXRrX2NydGMtPmRkcF9jb21wW2ldLCBtdGtfbXV0ZXgp
KQ0KPiArCQkJbXRrX211dGV4X3JlbW92ZV90cmlnZ2VyKG10a19tdXRleCwNCj4gIAkJCQkJCSBt
dGtfY3J0Yy0+ZGRwX2NvbXBbaV0tPnR5cGUsDQo+ICAJCQkJCQkgbXRrX2NydGMtPmRkcF9jb21w
W2ldLT5pbnN0X2lkLA0KPiAgCQkJCQkJIG10a19jcnRjLT5kZHBfY29tcFtpXS0+bXR4X3RyaWdf
aWQpOw0KPiAtCW10a19tdXRleF9kaXNhYmxlKG10a19jcnRjLT5tdXRleCk7DQo+ICsJfQ0KPiAr
DQo+ICAJZm9yIChpID0gMDsgaSA8IG10a19jcnRjLT5kZHBfY29tcF9uciAtIDE7IGkrKykgew0K
PiAgCQlzdHJ1Y3QgbXRrX2RkcF9jb21wICpjb21wID0gbXRrX2NydGMtPmRkcF9jb21wW2ldOw0K
PiAgCQlzdHJ1Y3QgbXRrX2RkcF9jb21wICpuZXh0ID0gbXRrX2NydGMtPmRkcF9jb21wW2kgKyAx
XTsNCj4gKwkJc3RydWN0IGRldmljZSAqbW1zeXNfZGV2Ow0KPiArDQo+ICsJCXByaXYgPSBtdGtf
Y3J0Y19nZXRfY29tcF9wcml2KG10a19jcnRjLCBjb21wKTsNCj4gKwkJbXV0ZXhfaWR4ID0gbXRr
X2NydGNfZ2V0X2NvbnRyb2xsZXJfbWFwX2lkeChtdGtfY3J0YywNCj4gKwkJCQkJCQkgICAgcHJp
di0+ZGF0YS0+bW1zeXNfaWQpOw0KPiArCQltdGtfbXV0ZXggPSBtdGtfY3J0Yy0+bXV0ZXhbbXV0
ZXhfaWR4XTsNCj4gKwkJbW1zeXNfZGV2ID0gcHJpdi0+bW1zeXNfZGV2Ow0KPiAgDQo+IC0JCWlm
ICghbXRrX2RkcF9jb21wX2Rpc2Nvbm5lY3QoY29tcCwgbXRrX2NydGMtPm1tc3lzX2RldiwgbmV4
dCkpDQo+IC0JCQltdGtfbW1zeXNfaHdfZGlzY29ubmVjdChtdGtfY3J0Yy0+bW1zeXNfZGV2LA0K
PiArCQlpZiAoIW10a19kZHBfY29tcF9kaXNjb25uZWN0KGNvbXAsIG1tc3lzX2RldiwgbmV4dCkp
DQo+ICsJCQltdGtfbW1zeXNfaHdfZGlzY29ubmVjdChtbXN5c19kZXYsDQo+ICAJCQkJCQljb21w
LT50eXBlLCBjb21wLT5pbnN0X2lkLA0KPiAgCQkJCQkJbmV4dC0+dHlwZSwgbmV4dC0+aW5zdF9p
ZCk7DQo+ICANCj4gLQkJaWYgKCFtdGtfZGRwX2NvbXBfcmVtb3ZlKG10a19jcnRjLT5kZHBfY29t
cFtpXSwgbXRrX2NydGMtPm11dGV4KSkNCj4gLQkJCW10a19tdXRleF9yZW1vdmVfdHJpZ2dlciht
dGtfY3J0Yy0+bXV0ZXgsDQo+ICsJCWlmICghbXRrX2RkcF9jb21wX3JlbW92ZShtdGtfY3J0Yy0+
ZGRwX2NvbXBbaV0sIG10a19tdXRleCkpDQo+ICsJCQltdGtfbXV0ZXhfcmVtb3ZlX3RyaWdnZXIo
bXRrX211dGV4LA0KPiAgCQkJCQkJIG10a19jcnRjLT5kZHBfY29tcFtpXS0+dHlwZSwNCj4gIAkJ
CQkJCSBtdGtfY3J0Yy0+ZGRwX2NvbXBbaV0tPmluc3RfaWQsDQo+ICAJCQkJCQkgbXRrX2NydGMt
PmRkcF9jb21wW2ldLT5tdHhfdHJpZ19pZCk7DQo+ICAJfQ0KPiAtCWlmICghbXRrX2RkcF9jb21w
X3JlbW92ZShtdGtfY3J0Yy0+ZGRwX2NvbXBbaV0sIG10a19jcnRjLT5tdXRleCkpDQo+IC0JCW10
a19tdXRleF9yZW1vdmVfdHJpZ2dlcihtdGtfY3J0Yy0+bXV0ZXgsDQo+ICsJcHJpdiA9IG10a19j
cnRjX2dldF9jb21wX3ByaXYobXRrX2NydGMsIG10a19jcnRjLT5kZHBfY29tcFtpXSk7DQo+ICsJ
bXV0ZXhfaWR4ID0gbXRrX2NydGNfZ2V0X2NvbnRyb2xsZXJfbWFwX2lkeChtdGtfY3J0YywgcHJp
di0+ZGF0YS0+bW1zeXNfaWQpOw0KPiArCW10a19tdXRleCA9IG10a19jcnRjLT5tdXRleFttdXRl
eF9pZHhdOw0KPiArCWlmICghbXRrX2RkcF9jb21wX3JlbW92ZShtdGtfY3J0Yy0+ZGRwX2NvbXBb
aV0sIG10a19tdXRleCkpDQo+ICsJCW10a19tdXRleF9yZW1vdmVfdHJpZ2dlcihtdGtfbXV0ZXgs
DQo+ICAJCQkJCSBtdGtfY3J0Yy0+ZGRwX2NvbXBbaV0tPnR5cGUsDQo+ICAJCQkJCSBtdGtfY3J0
Yy0+ZGRwX2NvbXBbaV0tPmluc3RfaWQsDQo+ICAJCQkJCSBtdGtfY3J0Yy0+ZGRwX2NvbXBbaV0t
Pm10eF90cmlnX2lkKTsNCj4gKw0KPiAgCW10a19jcnRjX2RkcF9jbGtfZGlzYWJsZShtdGtfY3J0
Yyk7DQo+IC0JbXRrX211dGV4X3VucHJlcGFyZShtdGtfY3J0Yy0+bXV0ZXgpOw0KPiArDQo+ICsJ
Zm9yIChpID0gMDsgaSA8IG10a19jcnRjLT5udW1fY29udHJvbGxlcnM7IGkrKykNCj4gKwkJbXRr
X211dGV4X3VucHJlcGFyZShtdGtfY3J0Yy0+bXV0ZXhbaV0pOw0KPiAgDQo+ICAJcG1fcnVudGlt
ZV9wdXQoZHJtLT5kZXYpOw0KPiAgDQoNCltzbmlwXQ0KDQo+ICtzdGF0aWMgaW50IG10a19jcnRj
X2luaXRfbXVsdGlfY29udHJvbGxlcl9wcm9wZXJ0aWVzKHN0cnVjdCBkZXZpY2UgKmRldiwNCj4g
KwkJCQkJCSAgICAgc3RydWN0IG10a19jcnRjICptdGtfY3J0YykNCj4gK3sNCj4gKwlzdHJ1Y3Qg
ZHJtX2NydGMgKmNydGMgPSAmbXRrX2NydGMtPmJhc2U7DQo+ICsJdW5zaWduZWQgbG9uZyBjb250
cm9sbGVyc19tYXNrID0gMDsNCj4gKwlzdHJ1Y3QgbXRrX2RybV9wcml2YXRlICpwcml2Ow0KPiAr
CXVuc2lnbmVkIGludCBpLCBqLCBrLCB6Ow0KPiArDQo+ICsJZm9yIChpID0gMDsgaSA8IG10a19j
cnRjLT5kZHBfY29tcF9ucjsgaSsrKSB7DQo+ICsJCXU4IGNvbnRyb2xsZXJfaWQgPSBtdGtfY3J0
Yy0+ZGRwX2NvbXBbaV0tPmNvbnRyb2xsZXJfaWQ7DQo+ICsNCj4gKwkJaWYgKGNvbnRyb2xsZXJf
aWQgPiBNVEtfRElTUF9DT05UUk9MTEVSX01BWF9DT05UUk9MTEVSU19OVU0pIHsNCg0KY29udHJv
bGxlcl9pZCA+PSBNVEtfRElTUF9DT05UUk9MTEVSX01BWF9DT05UUk9MTEVSU19OVU0NCg0KPiAr
CQkJZGV2X2VycihtdGtfY3J0Yy0+bW1zeXNfZGV2LCAiQmFkIGNvbnRyb2xsZXIgSUQgJXVcbiIs
DQo+ICsJCQkJY29udHJvbGxlcl9pZCk7DQo+ICsJCQlyZXR1cm4gLUVJTlZBTDsNCj4gKwkJfQ0K
PiArDQo+ICsJCWlmICghKGNvbnRyb2xsZXJzX21hc2sgJiBCSVQoY29udHJvbGxlcl9pZCkpKQ0K
PiArCQkJbXRrX2NydGMtPm51bV9jb250cm9sbGVycysrOw0KPiArDQo+ICsJCWNvbnRyb2xsZXJz
X21hc2sgfD0gQklUKGNvbnRyb2xsZXJfaWQpOw0KPiArDQoNClJlZHVuZGFudCBibGFuayBsaW5l
Lg0KDQo+ICsJfQ0KPiArDQo+ICsJbXRrX2NydGMtPmNvbnRyb2xsZXJfaWRtYXAgPSBkZXZtX2tt
YWxsb2NfYXJyYXkoZGV2LCBtdGtfY3J0Yy0+bnVtX2NvbnRyb2xsZXJzLA0KPiArCQkJCQkJCXNp
emVvZigqbXRrX2NydGMtPmNvbnRyb2xsZXJfaWRtYXApLA0KPiArCQkJCQkJCUdGUF9LRVJORUwg
fCBfX0dGUF9aRVJPKTsNCj4gKwlpZiAoIW10a19jcnRjLT5jb250cm9sbGVyX2lkbWFwKQ0KPiAr
CQlyZXR1cm4gLUVOT01FTTsNCj4gKw0KPiArCWRldl9pbmZvKGRldiwgIkJyaW5naW5nIHVwICVk
IERpc3BsYXkgQ29udHJvbGxlcnMgZm9yIENSVEMgJXVcbiIsDQo+ICsJCSBtdGtfY3J0Yy0+bnVt
X2NvbnRyb2xsZXJzLCBjcnRjLT5iYXNlLmlkKTsNCj4gKw0KPiArCS8qIFNob3J0Y3V0OiBpZiB0
aGlzIGlzIGEgc2luZ2xlIGNvbnRyb2xsZXIgcGlwZWxpbmVzLCBhdm9pZCBpdGVyYXRpbmcgKi8N
Cj4gKwlpZiAobXRrX2NydGMtPm51bV9jb250cm9sbGVycyA9PSAxKSB7DQo+ICsJCW10a19jcnRj
LT5jb250cm9sbGVyX2lkbWFwWzBdID0gbXRrX2NydGMtPmRkcF9jb21wWzBdLT5jb250cm9sbGVy
X2lkOw0KPiArCQlyZXR1cm4gMDsNCj4gKwl9DQo+ICsNCj4gKwlwcml2ID0gY3J0Yy0+ZGV2LT5k
ZXZfcHJpdmF0ZTsNCj4gKw0KPiArCWZvcl9lYWNoX3NldF9iaXQoaSwgJmNvbnRyb2xsZXJzX21h
c2ssIE1US19ESVNQX0NPTlRST0xMRVJfTUFYX0NPTlRST0xMRVJTX05VTSkgew0KPiArCQlmb3Ig
KGogPSAwOyBqIDwgbXRrX2NydGMtPmRkcF9jb21wX25yOyBqKyspIHsNCj4gKwkJCXN0cnVjdCBt
dGtfZHJtX3ByaXZhdGUgKmNvbnRyb2xsZXJfcHJpdjsNCj4gKw0KPiArCQkJaWYgKG10a19jcnRj
LT5kZHBfY29tcFtqXS0+Y29udHJvbGxlcl9pZCAhPSBpKQ0KPiArCQkJCWNvbnRpbnVlOw0KPiAr
DQo+ICsJCQkvKiBGaW5kIHRoZSBtYXRjaGluZyBDb250cm9sbGVyIElEJ3MgbW1zeXMgZGV2aWNl
ICovDQo+ICsJCQlmb3IgKGsgPSAwOyBrIDwgcHJpdi0+ZGF0YS0+bW1zeXNfZGV2X251bTsgaysr
KSB7DQo+ICsJCQkJY29udHJvbGxlcl9wcml2ID0gcHJpdi0+YWxsX2RybV9wcml2YXRlW2tdOw0K
PiArDQo+ICsJCQkJaWYgKGNvbnRyb2xsZXJfcHJpdi0+ZGF0YS0+bW1zeXNfaWQgPT0NCj4gKwkJ
CQkgICAgbXRrX2NydGMtPmRkcF9jb21wW2pdLT5jb250cm9sbGVyX2lkKQ0KPiArCQkJCQlicmVh
azsNCj4gKwkJCX0NCj4gKwkJCWlmIChrID09IHByaXYtPmRhdGEtPm1tc3lzX2Rldl9udW0pDQo+
ICsJCQkJY29udGludWU7DQo+ICsNCj4gKwkJCW10a19jcnRjLT5jb250cm9sbGVyX2lkbWFwW3pd
ID0gbXRrX2NydGMtPmRkcF9jb21wW2pdLT5jb250cm9sbGVyX2lkOw0KPiArCQkJeisrOw0KPiAr
DQo+ICsJCQkvKg0KPiArCQkJICogSWYgdGhpcyBpcyBhIG11bHRpLWNvbnRyb2xsZXIgcGF0aCwg
bGluayB0aGUgZm9sbG93ZXINCj4gKwkJCSAqIHdpdGggdGhlIGxlYWRlciBjb250cm9sbGVyIHRv
IG1ha2Ugc3VyZSB0aGF0IGFueSBjYWxsDQo+ICsJCQkgKiB0byBSdW50aW1lIFBNIGFjdHMgb24g
Ym90aC4NCg0KTmVpdGhlciBtbXN5c19kZXYgbm9yIG11dGV4X2RldiBoYXMgZG8gcG0gcnVudGlt
ZSBmdW5jdGlvbi4NClJlbW92ZSB0aGVzZSBkZXZpY2UgbGluayBvciBpbXBsZW1lbnQgdGhlc2Ug
cG0gcnVudGltZS4NCg0KUmVnYXJkcywNCkNLDQoNCj4gKwkJCSAqLw0KPiArCQkJaWYgKGNvbnRy
b2xsZXJfcHJpdi0+bW1zeXNfZGV2ICE9IG10a19jcnRjLT5tbXN5c19kZXYpDQo+ICsJCQkJZGV2
aWNlX2xpbmtfYWRkKGNvbnRyb2xsZXJfcHJpdi0+bW1zeXNfZGV2LA0KPiArCQkJCQkJbXRrX2Ny
dGMtPm1tc3lzX2RldiwNCj4gKwkJCQkJCURMX0ZMQUdfUE1fUlVOVElNRSk7DQo+ICsNCj4gKwkJ
CWlmIChjb250cm9sbGVyX3ByaXYtPm11dGV4X2RldiAhPSBwcml2LT5tdXRleF9kZXYpDQo+ICsJ
CQkJZGV2aWNlX2xpbmtfYWRkKGNvbnRyb2xsZXJfcHJpdi0+bXV0ZXhfZGV2LA0KPiArCQkJCQkJ
cHJpdi0+bXV0ZXhfZGV2LA0KPiArCQkJCQkJRExfRkxBR19QTV9SVU5USU1FKTsNCj4gKwkJCWJy
ZWFrOw0KPiArCQl9DQo+ICsJfQ0KPiArDQo+ICsJcmV0dXJuIDA7DQo+ICt9DQo+ICsNCg0KDQo=
