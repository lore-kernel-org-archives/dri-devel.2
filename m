Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4904D606A329
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 01:55:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=TjLNMvP+;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=DNcqbW8T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A708810E46D;
	Mon, 14 Dec 2026 01:55:15 +0000 (UTC)
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE21710E46D
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 01:55:03 +0000 (UTC)
X-UUID: 5ce6258cf76111f1b9cf3d4034dccee2-20261214
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com;
 s=dk; 
 h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From;
 bh=3coeTEWnGF6AkMBy0/+SkLamCyAwonj5WetQRcVy7oM=; 
 b=TjLNMvP+ytBp3Tk2uFz8pKt4VJXdIxLoHzFDTTuNCs08K7qcHnIH/uU5IwR/QSM/p3EYH1UDvz10HBOQDvgDi1pZWuRyh+VmhJhGaNniYq6sGLu8M8qe8al42NOyRbzABFpg/lbMjAgnAqdTkpmdgbUv1VAcF9R5D0EV+iQjMnc=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22, REQID:0df7747c-6dd1-4771-96c9-739f660aec10, IP:0,
 U
 RL:12,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
 :release,TS:12
X-CID-META: VersionHash:d36851b, CLOUDID:ad65c2cc-f14d-4915-b97a-72e083d17f88,
 B
 ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|160|836|865|888|898,TC
 :-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:99|11|97|83|106|80|1,File:130|132
 |133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:
 0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULN
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 5ce6258cf76111f1b9cf3d4034dccee2-20261214
Received: from mtkmbs10n2.mediatek.inc [(172.21.101.183)] by
 mailgw01.mediatek.com (envelope-from <ck.hu@mediatek.com>)
 (Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
 with ESMTP id 1333580539; Mon, 14 Dec 2026 09:54:56 +0800
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 mtkmbs11n2.mediatek.inc (172.21.101.187) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 14 Dec 2026 09:54:55 +0800
Received: from SG2PR04CU010.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Mon, 14 Dec 2026 09:54:55 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Kvk/pZk7h4ohgaYjtW9clqTZrrb64YuEXff5hjBjerjad+XG+IadSjirT3EqG3UT57fGsZq6I8lQi/spt6phxAC8bOgClKoenOO5B7rcL8UmgNMyEk0hxHsvE8zVmMX21pUHj7HUGVB4hccVd2VrwANlin59hC89s1tuRhAZI4O0txDtZ8WRA57y5sNN0PbBSjLKp1hc592+DlZ8/5oH5PkQ/lRNaybAFonFEMQv4OoX0F5725BreobfKUvNEuxkCdsOvNvAj9D3v76PST79T2nxPPkhMqLKhEgqIN1zCM14KN3Uw56cAeD4gchGs9Tdg/YalYuO+dq2CBBtRrW5zQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3coeTEWnGF6AkMBy0/+SkLamCyAwonj5WetQRcVy7oM=;
 b=I4onWJSn1y6aqy0PNNt+3nS4fjt0wp0TIbpvSC3cjabvezbrGYVGzwyuI2pUA2ZcPg8W2p/TlAj3Mq8kVQV0Pi99oiu4nvyJrlJTG6Znl/Q3097bXQKgxS9j6vNHdypILokAhIzzKNSKtPJ7ls8Jcmg/+ivjxiFNBR9F6PcbFi5hlmaAiUZuIVyCe6rVy3Qdcgopctzi5h0YwX00kIKZf/we9QeZwWRkBCdMWtXJiOAiiOg8NGtDfjRmLQTH20I7JuiUGALDsuVPebs2YOQeJzNQxTZz+UqlNtc2o6brePrhr/0pTwPJ54CFSlei0/o21ydkihtypokbWaS3FbCLUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3coeTEWnGF6AkMBy0/+SkLamCyAwonj5WetQRcVy7oM=;
 b=DNcqbW8TLn2z7lFUTOztrtlW0xr6MBqtrVPrDjsPp0TGnfITb1WWOonPIAewqj5Jx1bLb/Ske+vlMHralfK8wPoUNshMJwg4W9RcrvtUMmYybH8g2FQRlxdsjDKFdJRtCELSKDhbMS+Um4+N5h72pSMKxco1PK715/cMxBnP/cU=
Received: from KUYPR03MB9902.apcprd03.prod.outlook.com (2603:1096:d10:91::20)
 by TY2PPFAA908F62E.apcprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 01:54:51 +0000
Received: from KUYPR03MB9902.apcprd03.prod.outlook.com
 ([fe80::9598:2e59:20dd:960b]) by KUYPR03MB9902.apcprd03.prod.outlook.com
 ([fe80::9598:2e59:20dd:960b%3]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 01:54:51 +0000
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
Subject: Re: [PATCH v2 42/46] dt-bindings: display: mediatek: Introduce MT8196
 2D Sharpness Processor
Thread-Topic: [PATCH v2 42/46] dt-bindings: display: mediatek: Introduce
 MT8196 2D Sharpness Processor
Thread-Index: AQHdE4Z1MuS9my/NrUaCRRv0+TQOsLdctSmA
Date: Mon, 14 Dec 2026 01:54:51 +0000
Message-ID: <dafcb8abc807f3664f24c9a160ea0131e4aac49c.camel@mediatek.com>
References: <20260714114414.184512-1-angelogioacchino.delregno@collabora.com>
 <20260714114414.184512-43-angelogioacchino.delregno@collabora.com>
In-Reply-To: <20260714114414.184512-43-angelogioacchino.delregno@collabora.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.52.3-0ubuntu1.1 
x-ms-traffictypediagnostic: KUYPR03MB9902:EE_|TY2PPFAA908F62E:EE_
x-ms-publictraffictype: Email
client-request-id: 44b9ad34-4479-4f11-b92d-8bf61969bf24
request-id: fb29ab47-24de-4470-b184-08df59853e07
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|42112799006|376014|7416014|1800799024|56012099006|11063799006|4143699003|261009223327099003|261009221227099003|261009220027099003|261009223027099003|261009221727099003|6133799003|3023799007|22082099003|18002099003|261102123227099003|261028144727099003|261026121527099003|261026135527099003|261026130827099003|261026140227099003|261022113327099003|261022105027099003|261022075727099003|261021121427099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261022115727099003|10067099003;
x-microsoft-antispam-message-info: XwIPA8EmKN1LTjt4l2Hdlv6LxzoGUHTq1e7uJ64GnJAa4yfSwShy+e8y/NrwOHB/9Rqi2QU90NftgayFJCn1Mr/gVWr5SlcOuMrUCW0ZznmxKBQxgevnzxF7a6qLJwdKJWAmf6oMEPKotzyXWl0mQt81S6wJIbhT22okvhGrNwpTEIy6B+fo7aFAF6FeUiaEKDXbYdMTv14XZtUYBfIuTOqLZu9Ne3TMzvDoXFPsZYLeEC6/vmj1DKgWEhOyw0XN8hHdushawzMphLFv4lOGOoziDwC5uOEOUraNtiTDPrzpmzw1qnQtZuBF93JXXaDl5TjwHDuhGK4qrkDEDhvGyS9kTR5LUcVIiui2E6J3+n68QTI3ApGf5AqZRh/R0wCXriDDPC/7Uce6+BKsCNAG5r3qmLQ69JQuI92cor6lKwacHPUAETlfcvAfNRAtQlWsDFpkjHG1mUFrkgeVZvvPx9nACCFpJUcEwn2iUQ28ZkFuiFciQEDoskpNw9iuUfGE3pilzPkcmVzXTIE81J8wYkQmUBpT/p+inpWE4kDa9guViEFztQzQTKZgYzwBEv8v8+6kELSA3UQcYNV68iCZSJj+1AkcF8IyMrick1Klazk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(42112799006)(376014)(7416014)(1800799024)(56012099006)(11063799006)(4143699003)(261009223327099003)(261009221227099003)(261009220027099003)(261009223027099003)(261009221727099003)(6133799003)(3023799007)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026135527099003)(261026130827099003)(261026140227099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261022115727099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?YnRBQ0VyczVKMXBaS0czMUg4NjhuemJoOFlaZWU5VWVKMmhLRWpiZHEyRFJ5?=
 =?utf-8?B?bjRnSjR5Y2tCZDgyVy9RekU5aUlMRmt6bWlzOGJlV0VGSWswTlZkdmxwVk92?=
 =?utf-8?B?M3VFMHNsMHlDUFZxU0hHbmExc3ZOaGFCeUxPbWVTbGdBZkp3RHpUSHhRKzRv?=
 =?utf-8?B?b3hUMmNXditpRGdSOXZ0dFRUYUZIb2NtOUR5amRMTjUzYjhBdndUSng1ZUYv?=
 =?utf-8?B?N2crZXo4Z1htVFZCWEFsd25HU2VnT253dXl6M3lMcGQ5Q3QrbUdrNCtaOFRx?=
 =?utf-8?B?TnJMMXBJeE5wSWp2YlUyc3lmd3JYMWgwa25ZTkFvYjl3VjVZS1g0Q0FGQWdm?=
 =?utf-8?B?dmVYNUhqQmttcTJSUWxiNlpINzl0OGJJTGR1eHk5VFk5Z21OU3pCb0hrcXM2?=
 =?utf-8?B?V0dJZkExNWExVmNPR3g5VHZOMlhYSVRHVFh0WU51S3BGdFhLNkIwdmpuS3Jj?=
 =?utf-8?B?QXJPNVJCQjd5V29nNzB0OXRUc2RwNHZ0NzlpeG15NXl1ZWdOM3hPZ2JpQUJ5?=
 =?utf-8?B?aFFFNGhhclZvZDRxTzdONGpERG1yc3BSWHRtMkV3SjcxN25sSXBKTGlPOU9G?=
 =?utf-8?B?VlZNNUJydlNQc25jdDc4a01XY1BxRWwyUjUxZng2ZnJKWGNnb29WMWUvemxR?=
 =?utf-8?B?dnVHVzliVmVhaFNaNFVTdHFOYmdjWnlJMGdUY2J3V1Aralo1enVPMTVXRE5O?=
 =?utf-8?B?NlVOM1liV1o0b2FsRCtXUFFYWlBkdUcwR3c2SEwxdkFDamxFZXZsNGVGS3Az?=
 =?utf-8?B?RHVFS1dLamNONjkwWFVHR3pNdUNDZ0crQXpEZWR2MmdOc3Q2aDZYTnJ1RHEx?=
 =?utf-8?B?M3VHT2M4dTRyVGU4S0ZNYkhEdUpaNndDK0ZOV3VhaUhMUm5lQk5HSjF0Vlda?=
 =?utf-8?B?dG1MZDQxbHh2QnVUN2wxWGczUEpxcnhZS2FFY1dqTXRHbVNUczdsTSs3WWtu?=
 =?utf-8?B?bzZMUkxwR1EvRTJJL1I1U3VURUlUQk5ZUjZ2TVlNbXcvR09Ma0FDNHYya0U0?=
 =?utf-8?B?bmlKVWxVakg4Z1Y5bmdXd2FKbkx6cWpSZUpSZzdJWGNsbitybjhuZzY5UWw0?=
 =?utf-8?B?ZTAyd2djaEtwVWNzZS8wdElEelVoNW9OTHc3UkQwSVFVZ3VNTGJyMWcxOS9t?=
 =?utf-8?B?VjRlTmdTTnNQUGtOWmE0b29td244bW80Q2hDZTdnMjhpcE1SVVJ3SUc2aXFm?=
 =?utf-8?B?Y0lHNFdzYkVsYTNESXUrUjdOVGt0V1p1aGY4ZjZaZ2QvaVZ6M0JVcHBvRy9J?=
 =?utf-8?B?dGJHNjJZNUtHYmVmdkl2UzE0TWcyS1QxSVBYTHhEWXgrTklWcnpsUm9mSDBC?=
 =?utf-8?B?NHYveHIwbUI1bHVHNmVSamk4VVZCSTcvUWNmdTBjTDlJNDIzL2hTeWhmVTFF?=
 =?utf-8?B?bFhoQlZJSjRieThuNGg5S0llSVFyRHNRanRHbFFXUnUwVmtWZUpUbWt6UWNM?=
 =?utf-8?B?V0dVMVhId0tlYjdjY2dpaVFhMmwrNEZOZFgrL0swZFZsemFpcTBkUUZicEpr?=
 =?utf-8?B?RjNvc1drYUlJWjBSRjhON3RueXVBUFMxT2ExdlhDM1VNOFpnQTBpMDlNa3RJ?=
 =?utf-8?B?cStvNmc4OCtDUzlLSVZHTFJaQ1BJMHkxQVM1Q3B5UFhiQlJPaHlYK1g1N1hN?=
 =?utf-8?B?RVREV2ZnQnN5N3NiaEpIYkhDTTZBWHdNR3lxQ21tTUc0ZUprVWE2WmQ4U0li?=
 =?utf-8?B?cWZOZXBkemlMZ01oZldRQWwzcnllUlk3Y1FtbXFpa094RC9kYXZmQU8yT1Nh?=
 =?utf-8?B?WDFJcXdlbDBRbHhrZ2NoT0w5OTFsN0hSZFhxWnZtbjJ3ZVJPV0lvTGIrWE0y?=
 =?utf-8?B?TmZuSHRZR2JVK1l1dW5oMHNUT0VJK05QQnVQOHdSYk5yZlhSNGlDSDNIMDBX?=
 =?utf-8?B?TGNvMVJVYW9EK3BTbGhTSGNTRzNCUEo0T0JBdm93TmtSK2hPRHZQbmZUdkJr?=
 =?utf-8?B?R2R5SWFReTNyakl4VmkwbTFRQXR3Z3gxRTBrc2x2NHNWV09rTzhjM3M3ODFa?=
 =?utf-8?B?STRISjVIYU16THh1ZWRaemJPVDVldGk1dWFGZW9sck9kZmtCTUFqQVNLYWJD?=
 =?utf-8?B?cU5qalhPNmx0d045SGxoUGxUeGFIV1I3ZEhzWnVheTNUcUliWXE3OERRMExt?=
 =?utf-8?B?SE14TThYMHBLRDhINUJkdnFMek9CWkJ0ODFDSHIrNDJwOWxHeVQ1cURMWDY0?=
 =?utf-8?B?MWRnV0JJWlpCVytpZW1TSHFnZVpSa1ZXbngyNWJMcGpaVXF2cDI4Q09ZUGFw?=
 =?utf-8?B?aXd6R3p1LzNMSGFqU3FybUtTdGlJaVBUMmovazI1cEpyaG9tMEZmRlBLSS9r?=
 =?utf-8?B?T3ZNWG10S2VVK0hvN1ZWQnJCVTZxUzNIQ3NpbThyRFVlM2VEOW45Zz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <814C72CCE31A0646B5B7D39E536BF30E@apcprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: MI8hllxWDWWsFaEzU+7B67tlBzFg2n0lwIM2Tmpl/3MpmWi3jF3cxf7IFJZMX+5tBrBzdr6iKNedI48NKctjpt0C8CU/kbdH4kcH+yBE1KsiAJLeU3IYnfx++WhiL6j8IBbrXBMVaPQaDAEG7+hxI5qfb1cFhqqHYSkiSq35QV8ds6LihDOqvv3mCoaXaOBaOY23a104TOhpGSLgtNc3v0pkWOCH/5ECK9XDC61T+YARYyHYlCJex+d3tSxgncQ19kO9Ub5AISuXpT539a422L+uDi5rEun9fUOUjY+wESvBZlFKEt8ZsdKjIsjxIspEiRLqoilyxez90xbbA2TPmQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: KUYPR03MB9902.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fb29ab47-24de-4470-b184-08df59853e07
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 01:54:51.5854 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: O2+2m39yhfg4ErhwDSWKLPy/au9+gEDhpOUHgfE1lcKy3qq4N3Y30D+4zdd2kVt6ZnwY8iABLDiw8xsguL0TUQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY2PPFAA908F62E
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
ZWdubyB3cm90ZToNCj4gQWRkIGRvY3VtZW50YXRpb24gZm9yIHRoZSBUd28tRGltZW5zaW9uIFNo
YXJwbmVzcyBQcm9jZXNzb3IsIG9yDQo+ICJURFNIUCIsIGZvdW5kIGluIG1hbnkgTWVkaWFUZWsg
U29DcyBpbmNsdWRpbmcgTVQ4MTk2IGFuZCBpdHMNCj4gdmFyaWFudHMuDQo+IA0KPiBTaWduZWQt
b2ZmLWJ5OiBBbmdlbG9HaW9hY2NoaW5vIERlbCBSZWdubyA8YW5nZWxvZ2lvYWNjaGluby5kZWxy
ZWdub0Bjb2xsYWJvcmEuY29tPg0KPiAtLS0NCj4gIC4uLi9tZWRpYXRlay9tZWRpYXRlayxtdDgx
OTYtdGRzaHAueWFtbCAgICAgICB8IDk4ICsrKysrKysrKysrKysrKysrKysNCj4gIDEgZmlsZSBj
aGFuZ2VkLCA5OCBpbnNlcnRpb25zKCspDQo+ICBjcmVhdGUgbW9kZSAxMDA2NDQgRG9jdW1lbnRh
dGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2Rpc3BsYXkvbWVkaWF0ZWsvbWVkaWF0ZWssbXQ4MTk2
LXRkc2hwLnlhbWwNCj4gDQo+IGRpZmYgLS1naXQgYS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUv
YmluZGluZ3MvZGlzcGxheS9tZWRpYXRlay9tZWRpYXRlayxtdDgxOTYtdGRzaHAueWFtbCBiL0Rv
Y3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9kaXNwbGF5L21lZGlhdGVrL21lZGlhdGVr
LG10ODE5Ni10ZHNocC55YW1sDQo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0DQo+IGluZGV4IDAwMDAw
MDAwMDAwMC4uY2NkNmE4NDQzNDQzDQo+IC0tLSAvZGV2L251bGwNCj4gKysrIGIvRG9jdW1lbnRh
dGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2Rpc3BsYXkvbWVkaWF0ZWsvbWVkaWF0ZWssbXQ4MTk2
LXRkc2hwLnlhbWwNCj4gQEAgLTAsMCArMSw5OCBAQA0KPiArIyBTUERYLUxpY2Vuc2UtSWRlbnRp
ZmllcjogKEdQTC0yLjAtb25seSBPUiBCU0QtMi1DbGF1c2UpDQo+ICslWUFNTCAxLjINCj4gKy0t
LQ0KPiArJGlkOiBodHRwczovL3VybGRlZmVuc2UuY29tL3YzL19faHR0cDovL2RldmljZXRyZWUu
b3JnL3NjaGVtYXMvZGlzcGxheS9tZWRpYXRlay9tZWRpYXRlayxtdDgxOTYtdGRzaHAueWFtbCpf
XztJdyEhQ1RSTktBOXdNZzBBUmJ3IW1mU0o3RktYS254blFpSnJJeUdBbnZqeUpfNFVMMTdJSkk4
NVZiQTFvNFoyX20xdk94Y2tfZlM0SkNXcDhrQ1NOa19GRkttM3pMLVBFb0E0WWFlLUQ1ZFdYYnl1
JCANCj4gKyRzY2hlbWE6IGh0dHBzOi8vdXJsZGVmZW5zZS5jb20vdjMvX19odHRwOi8vZGV2aWNl
dHJlZS5vcmcvbWV0YS1zY2hlbWFzL2NvcmUueWFtbCpfXztJdyEhQ1RSTktBOXdNZzBBUmJ3IW1m
U0o3RktYS254blFpSnJJeUdBbnZqeUpfNFVMMTdJSkk4NVZiQTFvNFoyX20xdk94Y2tfZlM0SkNX
cDhrQ1NOa19GRkttM3pMLVBFb0E0WWFlLUQyOWVwdFhlJCANCj4gKw0KPiArdGl0bGU6IE1lZGlh
VGVrIERpc3BsYXkgVHdvLURpbWVuc2lvbiBTaGFycG5lc3MgUHJvY2Vzc29yIChURFNIUCkNCj4g
Kw0KPiArbWFpbnRhaW5lcnM6DQo+ICsgIC0gQW5nZWxvR2lvYWNjaGlubyBEZWwgUmVnbm8gPGFu
Z2Vsb2dpb2FjY2hpbm8uZGVscmVnbm9AY29sbGFib3JhLmNvbT4NCj4gKw0KPiArZGVzY3JpcHRp
b246DQo+ICsgIFRoZSBNZWRpYVRlayAyRCBTaGFycG5lc3MgUHJvY2Vzc29yIChURFNIUCkgaXMg
cmVzcG9uc2libGUgZm9yIHBlcmZvcm1pbmcNCj4gKyAgaW1hZ2Ugc2hhcnBuZXNzIGFkanVzdG1l
bnRzL2VuaGFuY2VtZW50cyBpbiBhIGRpc3BsYXkgcGlwZWxpbmUuDQo+ICsgIFRoaXMgaGFyZHdh
cmUgYmxvY2sgc3VwcG9ydHMgYWRqdXN0aW5nIHRoZSBsdW1hIGFuZCBjb250b3VyIDJkIGhpc3Rv
Z3JhbXMsDQo+ICsgIGZyZXF1ZW5jeSB3ZWlnaHRpbmcsIGx1bWEtY2hyb21hIGdhaW4gYW5kIG90
aGVycywgd2l0aCBhZGFwdGl2ZSB3ZWlnaHRzLg0KPiArDQo+ICtwcm9wZXJ0aWVzOg0KPiArICBj
b21wYXRpYmxlOg0KPiArICAgIGNvbnN0OiBtZWRpYXRlayxtdDgxOTYtZGlzcC10ZHNocA0KPiAr
DQo+ICsgIHJlZzoNCj4gKyAgICBtYXhJdGVtczogMQ0KPiArDQo+ICsgIGNsb2NrczoNCj4gKyAg
ICBtYXhJdGVtczogMQ0KPiArDQo+ICsgIHBvd2VyLWRvbWFpbnM6DQo+ICsgICAgbWF4SXRlbXM6
IDENCj4gKw0KPiArICBwb3J0czoNCj4gKyAgICAkcmVmOiAvc2NoZW1hcy9ncmFwaC55YW1sIy9w
cm9wZXJ0aWVzL3BvcnRzDQo+ICsNCj4gKyAgICBwcm9wZXJ0aWVzOg0KPiArICAgICAgcG9ydEAw
Og0KPiArICAgICAgICAkcmVmOiAvc2NoZW1hcy9ncmFwaC55YW1sIy9wcm9wZXJ0aWVzL3BvcnQN
Cg0KQWRkIGRlc2NyaXB0aW9uLg0KDQo+ICsNCj4gKyAgICAgIHBvcnRAMToNCj4gKyAgICAgICAg
JHJlZjogL3NjaGVtYXMvZ3JhcGgueWFtbCMvcHJvcGVydGllcy9wb3J0DQo+ICsNCj4gKyAgICBy
ZXF1aXJlZDoNCj4gKyAgICAgIC0gcG9ydEAwDQo+ICsgICAgICAtIHBvcnRAMQ0KPiArDQo+ICsg
IHRyaWdnZXItc291cmNlczoNCj4gKyAgICBtYXhJdGVtczogMQ0KPiArDQo+ICtyZXF1aXJlZDoN
Cj4gKyAgLSBjb21wYXRpYmxlDQo+ICsgIC0gcmVnDQo+ICsgIC0gY2xvY2tzDQo+ICsgIC0gY2xv
Y2stbmFtZXMNCg0KY2xvY2stbmFtZXMgaXMgcmVxdWlyZWQgYnV0IG5vdCBpbiBwcm9wZXJ0aWVz
Lg0KDQpSZWdhcmRzLA0KQ0sNCg0KPiArICAtIHBvcnRzDQo+ICsNCj4gK2FkZGl0aW9uYWxQcm9w
ZXJ0aWVzOiBmYWxzZQ0KPiArDQoNCg==
