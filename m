Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E362606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 05:11:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=qTAVGmrt;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=dLPjIq+k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E6F1710E1F2;
	Thu,  3 Dec 2026 05:11:25 +0000 (UTC)
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 67E2D10E1F2
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 05:11:14 +0000 (UTC)
X-UUID: f31d0e4aeed711f1b9cf3d4034dccee2-20261203
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com;
 s=dk; 
 h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From;
 bh=By/Vf88leZacw7vqf+bTVpw439TqDc+CQ5RFMAcMriE=; 
 b=qTAVGmrt77eH2PIO8B8WD7oGYGPGAd7D4csj4o54e40b3jA1pnOrCcOZzfA7BUgMcboT3Ls2NdNLnod+Pq7J9lnp+MuCS0Re+1DlTHk+gNm+vjVbP9/j5JssxCGOnM/YJO0d6YJzL5iZ07dXhbVikUj30xgv8HvjG4IL/2p0O8M=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22, REQID:0cd5a378-8893-4e87-9614-88e7127951ca, IP:0,
 U
 RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
 release,TS:0
X-CID-META: VersionHash:d36851b, CLOUDID:4971ad76-1c6e-404f-bf00-77e7a2548c60,
 B
 ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|136|836|865|888|898,TC
 :-5,Content:0|15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:
 nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,AR
 C:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: f31d0e4aeed711f1b9cf3d4034dccee2-20261203
Received: from mtkmbs09n1.mediatek.inc [(172.21.101.35)] by
 mailgw01.mediatek.com (envelope-from <ck.hu@mediatek.com>)
 (Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
 with ESMTP id 1056250480; Thu, 03 Dec 2026 13:11:08 +0800
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 MTKMBS09N1.mediatek.inc (172.21.101.35) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 13:11:07 +0800
Received: from SI4PR04CU001.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Thu, 3 Dec 2026 13:11:07 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Co4llREL5pP0fBt5EDzazx96zv90hjmcj7nG8nVmfC+7RWlXAlNezbP9wtvFWEXka+Js3I+4vXockwHVVxb1aigmS3K54ZfV2Q2on1dcN3GQhcT8cIP2ODdshBDcGbEt2Pfkp92gtnoHyC8tAVW7hPKBTXyJt3LoMGri4PSYQDMUK9T7FevNNhrFL1YWzrBHtPqPih97DugFzky86q3jOAEChtTOmZBDfjV1M090mGE6Y+thZCQpSM0ZTWl/wH4g4GgHwCUW5o1AO914/TxuuE2VrQkvnpqM1gx6wvdvxy1NCEJZjtYz5TkjvQ7igsh5MSCRsnFCcI1I4Fz3CXTeBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=By/Vf88leZacw7vqf+bTVpw439TqDc+CQ5RFMAcMriE=;
 b=rCxwuyZ9VvsL3vZwvP+9dEDBfsVE5q8rTmOvmHQe+d+TzvSSzU3md2jeRym4QEjoWF8Wz/wAxFtSeoPHTQQcN39WuIBWfUm0rZU9z1sPhGdWK65X+IH30ehM6VkBogxzkwxaIpdXoa41E+itq0PEAibG2Jhii1OJaz592JzvSL4iRuIfD7pJ1oDX5SN3FgIdiy3opYcJQjjemtWJF+M4nzJ8FHtw39YEsztgl0tJhE0wokT5chBgx2+fmZImXuUyVKXW6MOjs60grvE/ex+Uj3M1cx45JxSoj4OmaPvSckGTPCLCq4WdMCT85+p7g360O0TUlFDlu+z/fgLgbOiApg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=By/Vf88leZacw7vqf+bTVpw439TqDc+CQ5RFMAcMriE=;
 b=dLPjIq+kGI8F4hw1x/bSCbCgTUHgshELnwz0WMjBBOVdqSgnSRwMqpAZG++gAjDNS5ToTZHaQagmLwjAzY3WtAEVMwQMBLiPN3PGG9ByYiFwkpVRdPtx/deAivEPVvODkj1deBSrj7eUnNre3WFYYYNf9QSM9oau5TKEx4F6Vfk=
Received: from KUYPR03MB9902.apcprd03.prod.outlook.com (2603:1096:d10:91::20)
 by PS1PPF62EEA9B1D.apcprd03.prod.outlook.com with HTTP via P2P;
 Thu, 3 Dec 2026 05:10:58 +0000
Received: from KUYPR03MB9902.apcprd03.prod.outlook.com
 ([fe80::9598:2e59:20dd:960b]) by KUYPR03MB9902.apcprd03.prod.outlook.com
 ([fe80::9598:2e59:20dd:960b%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 05:10:57 +0000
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
Subject: Re: [PATCH v2 33/46] drm/mediatek: Add support for Display Controller
 exDMA component
Thread-Topic: [PATCH v2 33/46] drm/mediatek: Add support for Display
 Controller exDMA component
Thread-Index: AQHdE4Zu6ojm/oFMIEiUcIhC1bleKrdLok0A
Date: Thu, 3 Dec 2026 05:10:57 +0000
Message-ID: <673a4635b8b7d541e85db60512deb3702ff6ecf2.camel@mediatek.com>
References: <20260714114414.184512-1-angelogioacchino.delregno@collabora.com>
 <20260714114414.184512-34-angelogioacchino.delregno@collabora.com>
In-Reply-To: <20260714114414.184512-34-angelogioacchino.delregno@collabora.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.52.3-0ubuntu1.1 
x-ms-traffictypediagnostic: KUYPR03MB9902:EE_|PS1PPF62EEA9B1D:EE_
x-ms-publictraffictype: Email
client-request-id: 3b408789-e768-4f26-830b-d667f392b556
request-id: 2ab913e6-2919-475e-75bc-08df50fbd0a2
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|7416014|376014|42112799006|366016|1800799024|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003;
x-microsoft-antispam-message-info: oQl9Yk+U3VNelNBQj35pqOSqT5YBkdjENZN0C0V77huiMrK+rKVr399OVQ50/29uXZxOL/e+7y6RJMMfPBg1cqqLJ0mDyZGDsoYzcEYecBHdl7HEVJo/xTH2a05PX4yqugEqcKxMEh5PPdXHYSsHStYB4deh/8PKfwPkaVv+63b6eg/es2ochZGS73+TPxF4Kq0E5Mecghxhs+JfDkJv4/0rxaSFid6OzrKQ9jtQOkleOFQeMQkLpL6VvTx+WRCGvjmDTpZRelOb2JKLPg22TVp37FQDQvQIyFrDnUtVUTPbI7QSFQgkCmSUyR/aQeq+qLdN823mCHiwv/2COie5FO5ZIc9ILV537ztCDgjvNfKRXbD0qxPWbohQ1buYiAXVOrYdnsBshzuImFs8bORe4NT1UWAHfmtdSHDmtavi2PL3QcJIhov1FDfOy2GxhET7aV1U4tm8/cwbdt0+xsOENAjNWzqRu4EiQUv5ec0jSeVX9oYWJ811KySB71gUXo7b3Q4isxNYOKI0KGYEQ3HrU8IogtfXYUi7hmhTNZNgg9GuhwhZzIyA36wfk+KNoaCfQA7n/703yX7bZhHhS1sMev9Cx2yxVLPMNcaLkvZayPkHao4+Bil0oKd8J/hv6nWJUTvjEQF5VxUh9+1PzAxRD2ZXuuOg4xPhPsZER2YTOXg=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(42112799006)(366016)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?UUFMbXFRSDVKcnZNbkZNRmZFM1htTHhhekxvZDRkZG5tUm1WL0tpYlFmZEsz?=
 =?utf-8?B?cW5hNjQrM0tIajc4c2pRUDE1V0l3cU5uc2MwQ3JtVDFrVFppeExxQ1NJamtr?=
 =?utf-8?B?bUlvWjhkanQ3STNPNVBMM3ZKRzlzTUxQQWcya1Y0WllQS3JpK0JHUFNaeGR5?=
 =?utf-8?B?a0tBVDA5ZVNwOGVDeFdOUnJsOEh5bmJDMXB0VHJIQSt0aVh2bXR6MXpJVnJU?=
 =?utf-8?B?Ylo4bTRzUThRdkREb1l4THpXZWROQXlJT3R6QlEvS0EzYjNZRzVDbWJMOFBj?=
 =?utf-8?B?eWpDUnJVeEVoZHZBckJyc0RBbjljOWVRbW12ZXdxSUIrR1RIbWtQRTRYdmVk?=
 =?utf-8?B?QlpYdlhUMFYyMWg1Q2RoWmp4RlBFbzMrbkVyT1dUdEtrSVdIVG5sUGtKeHZn?=
 =?utf-8?B?NXhyRG1zUkh2enRlWU5aQjIvR2o1UWRTNHpiTlJ6dE9wUGtMUGdBbkJsR0Zo?=
 =?utf-8?B?S215RG1aR3dUdUJsckVSaGswRVpOVVBCdVlQV29Ga0VnZjdRSlltRGpmUXB0?=
 =?utf-8?B?T0xrbDFkU3JjM2JhYTIyY2EwQXJtOUR0NVVtc0tIUXEvaFpLOTNPQWpTdXRZ?=
 =?utf-8?B?SDJlRXJMTHVsVWNuWEhsSEJ4RFZsdEhpNDlRcEdPbUhFK3UxUmlkZDlHbDMr?=
 =?utf-8?B?UmYxakZ5UHJrZlV3dFRXdGdFRmNaM2tWSFlXUWxVSm1uS0lDZE9mYVZwYXJ2?=
 =?utf-8?B?RkNPL2tUZE1hKytIblpVSFdWNWRuQ2F3WUsvU0pSZ1Q2M0pQV1J3NU9ZNXNS?=
 =?utf-8?B?cGNPeUR4STRZMmdsT25xcVU1NzNNZDJjTWYveVJ2K0pKUU5QR0poWmIrbTdW?=
 =?utf-8?B?V1ZWNGlHWlBpdFNLVFBpRVFuOWxUWXVqcHp3MHR0U1NPUnBTRm1hQ2tyd1VC?=
 =?utf-8?B?RHB1elR2SEE0NEtMQUlmczVrOHU3cjVtQi9ZejJiMFYxT0F6Wmg4R3lNcG92?=
 =?utf-8?B?TWQya3dUMkJsam5ZZW53N1dQYWtGd2puSEZ3TXMyQmFraUFaWUMwejZlQ3RF?=
 =?utf-8?B?V1hIT2ZEbFlKZHdiUmRHUnNVa295SzZNVG1KZCtiNGlTemJsR0F3MlFvWnBG?=
 =?utf-8?B?K3BYVHpLWDZaVmpONk1IbUJLemhNbjFkRVFYdzlvNmpleUFaZDNZQW13K3N4?=
 =?utf-8?B?MTBYUSthU0hMV3pHdHFnZWtkRlNnZnhDUWE0UWpoeTg4L3R3WGVCK3pyU2ox?=
 =?utf-8?B?bS83Qkt0RVFHNzNRYys3RkVZS0ZwMDE3Wi9RYTR4NHMxY3dScXN6T0hEemNi?=
 =?utf-8?B?aGhFczY0UEh5VlExTThMZmJHZ2ZwZkd2bnZVbUExOUZlZDkzaFpTK3JyVnQz?=
 =?utf-8?B?QWZKYk9qNWhkMHNWYmY2S3pqMGxPb2w4L2k1NWcxMlRQZ3IwSkpEMmp5YzZr?=
 =?utf-8?B?dTRUVkhNVmFtaXJIcWZpTXBxWTdkQW5GNktja3p3VngyZTF6a2hsaTFHdmJj?=
 =?utf-8?B?UzROTWpjL0ZNSUtuMG1VVWw1bEt2ZlkxLzZBbFdkdzU4VGUxRnY3bzVTd0M0?=
 =?utf-8?B?RHlsS2dVTUxDR1o5YTZqVU5Ualc1UHhTOTk0OVhoVXJPWlV1WENyQ1kyZVBV?=
 =?utf-8?B?V1lxcXNpOHovbnNIK0hBNHduZ3NHa1JWYlhFbUhKY1lMQkFNOVk0UnJaUFFO?=
 =?utf-8?B?di8veXpGd2NJQ0F1ZmVxUVp6Tk0zeTd2RVpMWSt2TmFzaEt3ak55Q0VwWFM5?=
 =?utf-8?B?L1NGZ01TM1Jud0ZvVy8yWWxCb2Zic1JyeXphemxCVXRDa3UwRWtYckZaSTQr?=
 =?utf-8?B?cGRSQUFhU2pqVm5qK09EMjhmQVUyY0p5YmptY0ZWNEQyM3FWUWVVQjJZa1BN?=
 =?utf-8?B?Q2Vka1FydGptL3d6SjhTcTJNTFNOSnhwQlVCTWlLckdwdVRqdzhQaDR6bFJK?=
 =?utf-8?B?S2RYMjlabE1RR3MyMk04RWsrTHZ4NkJOajU3dlEyWjNPNEJPYUFYanFhZm9a?=
 =?utf-8?B?NEd2eENkMlhIMFJvSDA1MlhBVkluZGYzM043Zm8yenZxN2s5bk5XTzBza1Nw?=
 =?utf-8?B?MmNrZ1plRkFCZ3pzRWZ5WEtwZzRmY2NTSlR3YlZHN0R1dFA0ZW81dTVPZ3dp?=
 =?utf-8?B?OEIrU0JMdjcwQlZmelp5QlJSa0pNV1NEQ3N5dEI1MVRzVlRQTlR1bVZEMSsz?=
 =?utf-8?B?bzZUdEdUU1NWbEhabnBGT0gydmZzMnFNUVBNWXJVNlEwZUhndWd2K0c1LzV6?=
 =?utf-8?B?Qmc0ZTdOUE5RUUE5L3UwRFZsUUdWbmVJWWVacUNnaDlZeW5SM1JNZWZpc3VT?=
 =?utf-8?B?QnFhVlgwRGgvOWlxUUFnM24vVmFsKzJWYTdGSGZTMHFjektWNHVMT0lFUXZB?=
 =?utf-8?B?OWQwQU12UkJHSUlSc0pHK2tmSkc2ejJjMGZsOVpBNGh3SW1WU0xvQT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <B0B7FF990C9BA8438EE5ED889F4E7485@apcprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: C2Is0QSUq0vtc3/Q1PMXXfWNeLtiyV3sQw3flPTtF4Efr2tSQrY/BCXFnwIZ4EikTuxrZYuV7ggzUoWwc82ggXI42t15GbCok75zDinYgwTsit343+NACiFBB/SBZeq/zbQfJvzaVL1bdeTQJXj1Y/I+8wquzb2D+PYxDO9IEdw5hygm9Tb8bFBujaUly4BI3QoO/zgOonC6R+A9OH0WpWwTLtMuk/k9hCdNrbphzXoALS50kM6brIG32k/TR7SfUzcZGPXo3x1F7oFCaVnr/sRhWcRS8Gavg7FNtmBHslWZ3SdI74xO80s60lgyMqF3J+CLQ6trU7w19vOyRtOcgw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: KUYPR03MB9902.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ab913e6-2919-475e-75bc-08df50fbd0a2
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 05:10:57.7159 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 6hQxB4CDmpvADyr5FxZeyqNOrSDAUiajSBxRcQPOTdzzg467vDqP3R1LCjQ259wh0OtORKziU88PN9ZPLtxFeg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PS1PPF62EEA9B1D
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCAyMDI2LTA3LTE0IGF0IDEzOjQ0ICswMjAwLCBBbmdlbG9HaW9hY2NoaW5vIERlbCBS
ZWdubyB3cm90ZToNCj4gQWRkIHN1cHBvcnQgZm9yIHRoZSBEaXNwbGF5IE92ZXJsYXkgZXh0ZW5k
ZWQgRE1BIGVuZ2luZSAoZXhETUEpIGFzDQo+IGZvdW5kIGluIHRoZSBNZWRpYVRlayBLb21wYW5p
byBVbHRyYSBNVDgxOTYsIEdlbmlvIFBybyA1MTAwIE1UODg5NCwNCj4gRGltZW5zaXR5IDk0MDAg
TVQ2OTkxIGFuZCBvdGhlcnMuDQo+IA0KPiBUaGlzIGlzIGEgRE1BIGVuZ2luZSBhbmQgaXRzIHB1
cnBvc2UgaXMgdG8gY29uZmlndXJlIHRoZSBEaXNwbGF5DQo+IENvbnRyb2xsZXIgdG8gcmVhZCBk
YXRhIGZyb20gRFJBTSBhbmQgYWxzbyBpbmNsdWRlcyBjb2xvciB0cmFuc2Zlcg0KPiBmdW5jdGlv
bnMgdG8gcHJvY2VzcyBwaXhlbHMgaW50byBhIGNvbnNpc3RlbnQgY29sb3IgZG9tYWluLg0KPiAN
Cj4gU2lnbmVkLW9mZi1ieTogQW5nZWxvR2lvYWNjaGlubyBEZWwgUmVnbm8gPGFuZ2Vsb2dpb2Fj
Y2hpbm8uZGVscmVnbm9AY29sbGFib3JhLmNvbT4NCj4gLS0tDQoNCltzbmlwXQ0KDQo+ICANCj4g
K3N0YXRpYyBjb25zdCBzdHJ1Y3QgbXRrX2RkcF9jb21wX2Z1bmNzIGRkcF9leGRtYSA9IHsNCj4g
KwkuY2xrX2VuYWJsZSA9IG10a19leGRtYV9jbGtfZW5hYmxlLA0KPiArCS5jbGtfZGlzYWJsZSA9
IG10a19leGRtYV9jbGtfZGlzYWJsZSwNCj4gKwkuY29uZmlnID0gbXRrX2V4ZG1hX2NvbmZpZywN
Cj4gKwkuc3RhcnQgPSBtdGtfZXhkbWFfc3RhcnQsDQo+ICsJLnN0b3AgPSBtdGtfZXhkbWFfc3Rv
cCwNCj4gKwkubGF5ZXJfY29uZmlnID0gbXRrX2V4ZG1hX2xheWVyX2NvbmZpZywNCj4gKwkubGF5
ZXJfbnIgPSBtdGtfZXhkbWFfbGF5ZXJfbnIsDQoNCkluIG10a19jcnRjX2luaXRfY29tcF9wbGFu
ZXMoKSwgdGhlIGNvbXBvbmVudCB3aGljaCBsYXllcl9uciA+IDAgd291bGQgZ2V0IGl0cyBibGVu
ZCBtb2RlLA0KYnV0IGV4RE1BIGRvZXMgbm90IHN1cHBvcnQgZ2V0X2JsZW5kX21vZGVzLg0KU28g
Zml4IHRoaXMuDQoNCj4gKwkuZ2V0X2Zvcm1hdHMgPSBtdGtfZXhkbWFfZ2V0X2Zvcm1hdHMsDQo+
ICsJLmdldF9udW1fZm9ybWF0cyA9IG10a19leGRtYV9nZXRfbnVtX2Zvcm1hdHMsDQo+ICt9Ow0K
PiArDQoNCltzbmlwXQ0KDQo+ICsNCj4gK3N0YXRpYyBpbnQgbXRrX2Rpc3BfZXhkbWFfcHJvYmUo
c3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldikNCj4gK3sNCj4gKwlzdHJ1Y3QgZGV2aWNlICpk
ZXYgPSAmcGRldi0+ZGV2Ow0KPiArCXN0cnVjdCBtdGtfZGlzcF9leGRtYSAqcHJpdjsNCj4gKwlp
bnQgcmV0ID0gMDsNCj4gKw0KPiArCXByaXYgPSBkZXZtX2t6YWxsb2MoZGV2LCBzaXplb2YoKnBy
aXYpLCBHRlBfS0VSTkVMKTsNCj4gKwlpZiAoIXByaXYpDQo+ICsJCXJldHVybiAtRU5PTUVNOw0K
PiArDQo+ICsJcHJpdi0+cmVncyA9IGRldm1fcGxhdGZvcm1faW9yZW1hcF9yZXNvdXJjZShwZGV2
LCAwKTsNCj4gKwlpZiAoSVNfRVJSKHByaXYtPnJlZ3MpKQ0KPiArCQlyZXR1cm4gZGV2X2Vycl9w
cm9iZShkZXYsIFBUUl9FUlIocHJpdi0+cmVncyksICJDYW5ub3QgZ2V0IHJlZyByZXNvdXJjZVxu
Iik7DQo+ICsNCj4gKwlwcml2LT5jbGsgPSBkZXZtX2Nsa19nZXQoZGV2LCBOVUxMKTsNCj4gKwlp
ZiAoSVNfRVJSKHByaXYtPmNsaykpDQo+ICsJCXJldHVybiBkZXZfZXJyX3Byb2JlKGRldiwgUFRS
X0VSUihwcml2LT5jbGspLCAiQ2Fubm90IGdldCBjbG9ja3NcbiIpOw0KPiArDQo+ICsjaWYgSVNf
UkVBQ0hBQkxFKENPTkZJR19NVEtfQ01EUSkNCj4gKwlyZXQgPSBjbWRxX2Rldl9nZXRfY2xpZW50
X3JlZyhkZXYsICZwcml2LT5jbWRxX3JlZywgMCk7DQoNClRoZXJlIGlzIG5vIG1lZGlhdGVrLGdj
ZS1jbGllbnQtcmVnIGluIGRldmljZSBub2RlLA0KYnV0IG10a19kZHBfd3JpdGUoKSB3b3VsZCBj
YWxsIGNtZHFfcGt0X3dyaXRlKCkgd2hpY2ggbmVlZCBzdWJzeXMgaWQuDQpTbyBub3cganVzdCB1
c2UgQ1BVIHRvIHdyaXRlIHJlZ2lzdGVyLg0KWW91IG1heSBuZWVkIGFkZCBtZWRpYXRlayxnY2Ut
Y2xpZW50LXJlZyBpbiBkZXZpY2Ugbm9kZSwNCm9yIG1vZGlmeSBtdGtfZGRwX3dyaXRlKCkgdG8g
Y2FsbCBjbWRxX3BrdF93cml0ZV9wYSgpLg0KDQpSZWdhcmRzLA0KQ0sNCg0KPiArCWlmIChyZXQp
DQo+ICsJCWRldl9kYmcoZGV2LCAiTm8gbWVkaWF0ZWssZ2NlLWNsaWVudC1yZWdcbiIpOw0KPiAr
I2VuZGlmDQo+ICsJcGxhdGZvcm1fc2V0X2RydmRhdGEocGRldiwgcHJpdik7DQo+ICsNCj4gKwly
ZXQgPSBkZXZtX3BtX3J1bnRpbWVfZW5hYmxlKGRldik7DQo+ICsJaWYgKHJldCkNCj4gKwkJcmV0
dXJuIHJldDsNCj4gKw0KPiArCXJldCA9IGNvbXBvbmVudF9hZGQoZGV2LCAmbXRrX2Rpc3BfZXhk
bWFfY29tcG9uZW50X29wcyk7DQo+ICsJaWYgKHJldCkNCj4gKwkJcmV0dXJuIGRldl9lcnJfcHJv
YmUoZGV2LCByZXQsICJGYWlsZWQgdG8gYWRkIGNvbXBvbmVudFxuIik7DQo+ICsNCj4gKwlyZXR1
cm4gMDsNCj4gK30NCj4gKw0KDQo=
