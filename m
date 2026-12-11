Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63A38606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=h1cFoC7F;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=jAKzRnYV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C09D211329D;
	Fri, 11 Dec 2026 09:34:00 +0000 (UTC)
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D58F811329D
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:33:49 +0000 (UTC)
X-UUID: f65c5b32f54511f1a7aecdb2598be72c-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com;
 s=dk; 
 h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From;
 bh=26k8yaCg8vsAhFP/JgC9YXjdcFfuUBWkzF3k0VOuGB8=; 
 b=h1cFoC7Fj8Qwy7bs6+3xCa+UUV5v/F7pwUhL1R2NdeSiflpG6qwku5zawFdtmmylcuDXiQhmZEGsHZEvL7Cib4DPIWaqReEgwwriM/0N/0xzHK+hcP8tY3fYiTkX0Q935yl4Q2kLYgWL2KVedLFz1MpBNk04LZygHyyM0Z+wU1I=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22, REQID:b16ff3b6-0b07-49cc-a130-43e215c68f25, IP:0,
 U
 RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
 release,TS:0
X-CID-META: VersionHash:d36851b, CLOUDID:1452accc-f14d-4915-b97a-72e083d17f88,
 B
 ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|136|836|865|888|898,TC
 :-5,Content:0|15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk
 :nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,
 BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: f65c5b32f54511f1a7aecdb2598be72c-20261211
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by
 mailgw02.mediatek.com (envelope-from <ck.hu@mediatek.com>)
 (Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
 with ESMTP id 1982967395; Fri, 11 Dec 2026 17:33:45 +0800
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 mtkmbs11n2.mediatek.inc (172.21.101.187) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 17:33:44 +0800
Received: from SG2PR04CU009.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 11 Dec 2026 17:33:44 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N7keYWF6lwMsCz5Fv3yocl93/zRbK593DavTD8q/NvEI72WZm7flFzvAu3fuYlSsyqswFj1yhl3C8hWlaAE5zOJybTmJxxfh/Q2Ehgc0xUeJcnsUcMl9h8GpwfKIA/reKGvdVliChcBY0Lkr4V/IByf2M+fly1tDFRzpNm7nozyhCOsobDabjAGaDT4UeHyItV5id35R/OaE9rT15S9WIlALFCwyH8Dh2WJmDC2zFHR6rMzgFFZmSKF1VU6YeXrRjoUfeLUCUiZVyh/CEB2KwckiB7MzAIUxSjs3rm0V9MskerrMj79XWvsCUU/LH5V+kVkGi2G6RnnsHQdJYhpHvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=26k8yaCg8vsAhFP/JgC9YXjdcFfuUBWkzF3k0VOuGB8=;
 b=mgs3gSCyqM+qP8S8mdQbH16+o0CjQzVfgxrxtzLT4qG5tCj8x9DC1Dt8IITaCunzlp7+sDCUAzX7MBLqbR9espmoWLb/UZm/KusM51Lhifmzt4pHlOkVCaBasIVe0gKdxV+AmSQCz18C3/xOZEo0S+x9WOn/38hW+fyCqL8sdcrQpf+VCcqN7wD6APGJVj434lY7JUSs3WsXX9u+9vpMGtivsQqYr37arZYq95HtS1bYynLQ6IGsh/Whi7Wqng5/JA1eZ0eLNfXuLddBe7iSt8fdVQbqUixDC0kggcNrzGRffI9IG8Z0vkSsv2wHCCDQsemJ17SbODottcGu9ZW7Vg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=26k8yaCg8vsAhFP/JgC9YXjdcFfuUBWkzF3k0VOuGB8=;
 b=jAKzRnYVu66iifOBSdUDwwLoZDBzb02GRysxXa3mTy6nFwsnPtv036lXh7gGDwt47zAuB56S04gJ6pnsb4uI5AXF31l41pk0oi1GAj8LYmrndd3OCA1MXt5WPMHiobgVLCtAd/UKPAysPW53uXN1ByRqH38Ix9MiVSeDpPu/p6o=
Received: from KUYPR03MB9902.apcprd03.prod.outlook.com (2603:1096:d10:91::20)
 by SEYPR03MB6649.apcprd03.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 09:33:35 +0000
Received: from KUYPR03MB9902.apcprd03.prod.outlook.com
 ([fe80::9598:2e59:20dd:960b]) by KUYPR03MB9902.apcprd03.prod.outlook.com
 ([fe80::9598:2e59:20dd:960b%3]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 09:33:35 +0000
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
Subject: Re: [PATCH v2 40/46] drm/mediatek: Support registering disp
 controller device subnodes
Thread-Topic: [PATCH v2 40/46] drm/mediatek: Support registering disp
 controller device subnodes
Thread-Index: AQHdE4ZmA3ubvBxfyUyQNYNs3Hyh8rdYflUA
Date: Fri, 11 Dec 2026 09:33:35 +0000
Message-ID: <3530c4dcee2bd48bf5fa6c1f1644644a396b6342.camel@mediatek.com>
References: <20260714114414.184512-1-angelogioacchino.delregno@collabora.com>
 <20260714114414.184512-41-angelogioacchino.delregno@collabora.com>
In-Reply-To: <20260714114414.184512-41-angelogioacchino.delregno@collabora.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.52.3-0ubuntu1.1 
x-ms-traffictypediagnostic: KUYPR03MB9902:EE_|SEYPR03MB6649:EE_
x-ms-publictraffictype: Email
client-request-id: df2e0b24-3526-482a-8d71-b9f61661d7ea
request-id: c70f5b50-cb11-4c97-0807-08df5769d44d
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|42112799006|366016|1800799024|7416014|376014|5023799004|11063799006|18002099003|56012099006|4143699003|22082099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261102123227099003|10067099003|261009223027099003;
x-microsoft-antispam-message-info: +mrRTyj6SmRDD/lZklanHc95U3yCJ3neoGSLsVGasVnsA+qHZdoD8VN8FcrbKQ3ugSQdwzjGiva8/JiqvKxr/JYGKvuDcF+TZN5tcCe27uKCtQsWwksWBo753TLqVsuB+B7qnXj3lMRaPGNkxI5u9bCBMf7ek1SGiXp4nAjx7gWNI2w1d3Acka+SQWKO6u5OQNAYzPWBy/7oRMLWRsyCDRtSghW169luGxqh63tLbUrmx9glfwQsrZJZZxOBVuaCpTao7VOW0moQ4tE8W2IHPUgz2lY+82sh3lFihSaKlKvCpPCcWZvjRafCL+P4jrETTfiVg3A0o8wVMjwH/X1Rq8izuhivvVPb4xXL+fn1V7uT9IahHb8tTd7M5wgTdORPxAwNIaPMXJujvM9ohUsrvLxTzxZYrT5Cd9GdKsiPDpeb3AIpbffzieNElvcNRHoJMFtwG7sEck7cnrnXeHAohEHeyoeQGBD+QteSekFshGPuDt/kW0aHE4Vy5nUsCZQJJddt4E+46MK+03jE1lk+Vqo1J4z9defqVWGr1/awqCbQOthhIY5tDnxwWg7Wuo8NakBS+fZkBpq5r7AZcWcX11Vr1kPSFCg/Zn3kYPkCMoDuPOx5s76ra6JQL8i3YK487uw6G9Mwj0ztMVbS1u3AdQPbW+rCMQc/tHAMR92DIAg=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(42112799006)(366016)(1800799024)(7416014)(376014)(5023799004)(11063799006)(18002099003)(56012099006)(4143699003)(22082099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261102123227099003)(10067099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?c0hFMGdSQTN1d2lTS1JoMEtjWTN4UTd3UGhpb1NIUXVta0tuRUJSS3dFR2lI?=
 =?utf-8?B?cEZyekJUeURYQW1xNUJiS1V3TERMbWNkb3ZaajBXUVdSYWRYam1SN01RUGEx?=
 =?utf-8?B?cFZuNUxTMXUxNGcwVWF0NzZiRzZzYmdPNFBvR1MzNHBwL2NJTkRNWUlzS0xs?=
 =?utf-8?B?WFdmM2wyZ3FacXExYkdNT2xOeFZ2OWUvdkVNUCtFQTA5eXQ4MEJ1ZGRObUJz?=
 =?utf-8?B?bUsyQjlaT2doajFLQXk5cDFPbFhiWGcxbHllMmk2VmhWVG9UVTM4S1c5T1Ra?=
 =?utf-8?B?OExCNjkranNoVG9zMEpTQklaUEg1L3VpR1VSdWZkQVk4eTcxTnBiOHhmRStM?=
 =?utf-8?B?UXpOTkxrMEdXNXQxZlhsTkVFMDVxOUZlK09EbjRQTHVkN29uRlgrS2pwOWlN?=
 =?utf-8?B?MU1rb2pJcGpIMWhYUzNEU3lmUmRwVldRbWpWS1d6bTdndjE2SDR3aTNPaXJE?=
 =?utf-8?B?a01PeGZMTVJ1YnN5QmM4NEJXeWpQOEJwNnBtRW0vc3g4NFU1ZjRySmxSQUs2?=
 =?utf-8?B?dDJkaWdyNWVGeC9MMW8rVEhYT0hRV1MyS2hFR2pxdmxYODBwbStxUnBLMExN?=
 =?utf-8?B?TW1OQkY5ZDliUlZvcXZjTkxFK1JzREhxbE5icnd0L0pxU1FMSXZwUVkzcWNu?=
 =?utf-8?B?MmNJdVNHa3VjQlkycG5VVTU3YUtrNDNBZEI2Z3JRTW93cndIcVErOTdnL3Za?=
 =?utf-8?B?Yks4QnRleW1KZGJpMHFEU2VsUytWVFBuNjhLL0xWZHpZYWVpenJZVzg5eVJU?=
 =?utf-8?B?aEpGaVlsSFRHZ0tBWS9GU2tnY2JNMlI4QVBWbU5ndkJBS0NtaG1rTFQ0b3R3?=
 =?utf-8?B?OG9kN01ZWEpuQUtSdG9iSjB6T3lGMlR3WVdMaWxMNnAvMXdRd2RwVjFvck0y?=
 =?utf-8?B?VUlKOWwvSVp5bDREY0pHNWFmY0VQcXF2RmZuSy9Rd1VLRk5WWHhWNVZWbEJj?=
 =?utf-8?B?Vk9wRWs0Z3VtM3F4eUtiWlhwK1Nta1RiUFhhcVlBWm9mT2pZVmF6eEpFcWxl?=
 =?utf-8?B?NEpDSEJZUGdOdEJLRWNqejBKZ3pNS3dBQ1hXMm9Bb1d1OE1Zd1pmOFlrWHZp?=
 =?utf-8?B?Q2gvRFEvWW00cFloS2s4aCtIemxwdzFhVktFOGs3SWluYkJOSHBnNnluU3ZW?=
 =?utf-8?B?azdtYjNIQlVjZWZQUmxXR2FSRnpOaDVGNHd6dmUyK1h2cVRSWGJnSUhvc3V5?=
 =?utf-8?B?RXpMaGtnWG56RDVxWVp2VGFrN3ZMRmNQeEwxNDJzZG03RFRwK3lldHNPcmg1?=
 =?utf-8?B?NmloTDN2dGMxRnRzT2piTjZadFV0Q3B6RmRjbkNUd3FscnZTa3dnSFh5NnJX?=
 =?utf-8?B?K2sySHVVOTdISHJ0dmptWXgrVU5FU1o2TXpxR0ttdm15Ti9SQUdJcjNDeVNM?=
 =?utf-8?B?Wk1JK0Q2UmZ6OHJlTFZTVk5VOXZLTklLZ2NFRnl4bXMyelBVWlRMbDZmdDNL?=
 =?utf-8?B?dWhKbWFTYW5ZODFuZ1ViRGo4ai9JQm16YlRjV1RmMUZOREU5K1pnQytiRjA1?=
 =?utf-8?B?SmROY25ubXhKbGJRd20yR2F1bjZHektJYnZyUFFvQy9zbStEYnptR3o5MWpS?=
 =?utf-8?B?anVtS3U0RUZET1dkMUd3SHBPUlJpY0tpa1BYWGR2RmtEckhCR0xIcHE3Z21k?=
 =?utf-8?B?VmhKUUg4TGI0cnVQc0V4Z3ZkTHB4L0JtSEF3R3VwekdNeXg0dExyR0EwcXBl?=
 =?utf-8?B?eGJDMGhIN1BkU3VpMUFvNVdaUDJIVGlseTZkVWF4aTNFQjZuR0xlTXFpZ3Iv?=
 =?utf-8?B?QzdQeGplRW5rU3NFRnkyaUxkcENaOUx2azdLcTdoRXNPaVZyRS9DOFVKZ1By?=
 =?utf-8?B?NHBBaVBFQ2FwRTM4UU1PMGgxYVB6WTlDS2hxZGxmUHd3THJlYnJHOWJTS3FI?=
 =?utf-8?B?eDliZkNzOGtGQzl3UTVtNXczQ0lTMTBFekZoTW9JY2hCTUdXTVJBYUxNa1hU?=
 =?utf-8?B?ektmTUxVQTBLQXFmNzJGVFVhV0lQRmdTTG9za1c3NkxBRklWWG92ZFgwdU5V?=
 =?utf-8?B?S3VzMTZyZUZGNy9LY1NxRTl4WFlwK0ZFZkdhd3VObG1VeGVPWk0vYnlYUFpX?=
 =?utf-8?B?Rzk5VksxNng3aTVyMEh6VTdiN0c0TXVTQkdwd3NBV2ZDMHMvV0JmbXpVUGRu?=
 =?utf-8?B?SDRuN1NYeEd1cW9nZyt0NVJselF4NnVXeXZ5cml1TU56VkQrQ0VHTWY4OVlY?=
 =?utf-8?B?bkNlR1N0VXRTbmNWM1k2Q01SUFpLZXBOeFlYYWpzd1VMNElsS0E2UVY4TWRH?=
 =?utf-8?B?K0hTSTRzblpidEFZUGdCN3ZhMldwYk5zTDBPdlZZNEFQR0UzUGtjbXFrdzlh?=
 =?utf-8?B?akdwbk5taDVRRkZ0MDk0bHNIcUw4OVE3dkc1aXMxSDFpcU12blR1QT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <03F1F66865979F41B653775F54A4F79D@apcprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: LNAyA4UXZhfakO5JJTlHCD6bUmfMoUjHP5rKXpW3GAb367BRxh5oqMy+a2G8x/piNes9hI+JayXehQMf+vDjaf9rVTPIVA0xI7PGI6T4qTOF7pGKLg1ePDkjoG0P8rf/RiS9G3PkmaxFDcfvoncLun/dp+Fm9EI70wnIZtToPMjwW1kEkJFpw9utXXeW56IsDTmyMEAvl/4KIrnMvBS8Qkbfw35uCX8lx0WwX27M8dZ8iEQsZNjeOXVZvgitwIvYwAWwEEeo/BZ+bQJoiunxmaRNAx6peE6nh9UeTfYyQ3dCUEpFcA2EjSr2im0cDa0x8k3rH5bR3Hjw6Lma7v3CLA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: KUYPR03MB9902.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c70f5b50-cb11-4c97-0807-08df5769d44d
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 09:33:35.4383 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 6sKO0N9cpWl9ypz0/IXEizu/8Jbvpc3+78liOFKAHr8B+GpnIBoTocTnl2Qsm0bKMnHeHnEZBrD61XlOgWIE3w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR03MB6649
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCAyMDI2LTA3LTE0IGF0IDEzOjQ0ICswMjAwLCBBbmdlbG9HaW9hY2NoaW5vIERlbCBS
ZWdubyB3cm90ZToNCj4gSW4gb3JkZXIgdG8gaGF2ZSBhIGNvcnJlY3QgZGVzY3JpcHRpb24gb2Yg
dGhlIGhhcmR3YXJlIGluIHRoZSBTb0MNCj4gZGV2aWNldHJlZSwgbG9vayBmb3IgRGlzcGxheSBD
b250cm9sbGVyIFN1YnN5c3RlbSBzdWItY29tcG9uZW50cw0KPiBkZWNsYXJlZCBhcyBzdWJub2Rl
cyBvZiB0aGUgZGlzcGxheSBjb250cm9sbGVyIGl0c2VsZjsgdG8gcmV0YWluDQo+IGNvbXBhdGli
aWxpdHkgd2l0aCB0aGUgb2xkZXIgZGV2aWNldHJlZXMsIGFsc28ga2VlcCBsb29raW5nIGZvcg0K
PiBzdWItY29tcG9uZW50cyBpbiB0aGUgbWFpbiAvc29jIG5vZGUgbGlrZSBiZWZvcmUuDQo+IA0K
PiBTaWduZWQtb2ZmLWJ5OiBBbmdlbG9HaW9hY2NoaW5vIERlbCBSZWdubyA8YW5nZWxvZ2lvYWNj
aGluby5kZWxyZWdub0Bjb2xsYWJvcmEuY29tPg0KPiAtLS0NCg0KW3NuaXBdDQoNCj4gKwlmb3Jf
ZWFjaF9jaGlsZF9vZl9ub2RlKHBoYW5kbGUsIG5vZGUpIHsNCj4gKwkJcmV0ID0gbXRrX2RybV9y
ZWdpc3Rlcl9zaWJsaW5nKGRldiwgcHJpdmF0ZSwgbm9kZSwgJm1hdGNoKTsNCj4gKwkJaWYgKHJl
dCAmJiByZXQgIT0gLUVBR0FJTikNCj4gKwkJCWdvdG8gZXJyX25vZGU7DQo+ICsJfQ0KPiAgDQo+
IC0JCQkJaWYgKHJldCkgew0KPiAtCQkJCQlvZl9ub2RlX3B1dChub2RlKTsNCj4gLQkJCQkJZ290
byBlcnJfbm9kZTsNCj4gLQkJCQl9DQo+IC0JCQl9DQo+IC0JCX0gZWxzZSB7DQo+IC0JCQlyZXQg
PSBtdGtfZGRwX2NvbXBfaW5pdChkZXYsIG5vZGUsICZwcml2YXRlLT5obGlzdCwNCj4gLQkJCQkJ
CXByaXZhdGUtPmRhdGEtPm1tc3lzX2lkLA0KPiAtCQkJCQkJY29tcF90eXBlLCBjb21wX2luc3Rf
aWQpOw0KPiAtCQkJaWYgKHJldCkgew0KPiAtCQkJCW9mX25vZGVfcHV0KG5vZGUpOw0KPiAtCQkJ
CWdvdG8gZXJyX25vZGU7DQo+IC0JCQl9DQo+IC0JCX0NCj4gKwkvKg0KPiArCSAqIEFmdGVyIHRo
ZSBwcmV2aW91cyBsb29wLCBpdCBpcyBleHBlY3RlZCB0byBoYXZlIGFsbCBvZiB0aGUgZGlzcGxh
eQ0KPiArCSAqIGNvbnRyb2xsZXIgc2libGluZyBmdW5jdGlvbiBibG9ja3MgcmVnaXN0ZXJlZCBh
bmQgYWRkZWQgdG8gdGhlIGxpc3QuDQo+ICsJICoNCj4gKwkgKiBJZiBub3RoaW5nIGdvdCByZWdp
c3RlcmVkIHRoaXMgaXMgYSBsZWdhY3kgZGV2aWNldHJlZSB3aXRoIERJU1ANCj4gKwkgKiBzaWJs
aW5ncyBsb2NhdGVkIHVuZGVyIHRoZSAvc29jIG5vZGUgaW5zdGVhZCBvZiBiZWluZyBjaGlsZHJl
biBvZg0KPiArCSAqIHRoZSBtYWluIERpc3BsYXkgQ29udHJvbGxlciBub2RlLg0KPiArCSAqLw0K
DQpGb3IgbmV3IGRldmljZXRyZWUsIGFkZCBjaGVja2luZyB0byBwcmV2ZW50IHRoZSBsZWdhY3kg
c2VhcmNoLg0KDQpSZWdhcmRzLA0KQ0sNCg0KPiArCWZvcl9lYWNoX2NoaWxkX29mX25vZGUocGhh
bmRsZS0+cGFyZW50LCBub2RlKSB7DQo+ICsJCXJldCA9IG10a19kcm1fcmVnaXN0ZXJfc2libGlu
ZyhkZXYsIHByaXZhdGUsIG5vZGUsICZtYXRjaCk7DQo+ICsJCWlmIChyZXQgJiYgcmV0ICE9IC1F
QUdBSU4pDQo+ICsJCQlnb3RvIGVycl9ub2RlOw0KPiAgCX0NCj4gIA0KPiAgCWlmICghcHJpdmF0
ZS0+bXV0ZXhfbm9kZSkgew0KPiAgCQlkZXZfZXJyKGRldiwgIkZhaWxlZCB0byBmaW5kIGRpc3At
bXV0ZXggbm9kZVxuIik7DQo+IC0JCXJldCA9IC1FTk9ERVY7DQo+IC0JCWdvdG8gZXJyX25vZGU7
DQo+ICsJCXJldHVybiAtRU5PREVWOw0KPiAgCX0NCj4gIA0KPiAgDQoNCg==
