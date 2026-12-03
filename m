Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7650E606A32D
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 05:38:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=MV33TlyK;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=UpY1bV/8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E097A10E06E;
	Thu,  3 Dec 2026 05:38:18 +0000 (UTC)
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9327710E06E
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 05:38:07 +0000 (UTC)
X-UUID: b50cc600eedb11f1b9cf3d4034dccee2-20261203
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com;
 s=dk; 
 h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From;
 bh=Z10gfTgsrrVZJUIVxTegLH3q6Oa3TnjxfaTaCRM5AD0=; 
 b=MV33TlyKOeA1FLD9ZCAv6ihL3u3c134SI43H5daY2IO0KaF/TtaALEUTWqkroHd0vb4SLljPuO2Q29guxidy3iyBTKoyB8aVffnQDdkXdB+HQcilOf8SY6QcyVz3rYIyUzxlr1uuVr25Gvv3WcEiczfrXobXCSCCxcx7IwtsBNc=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22, REQID:3f794a45-cdfb-4ed9-b54d-9ad3cde93f86, IP:0,
 U
 RL:12,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
 :release,TS:12
X-CID-META: VersionHash:d36851b, CLOUDID:78a3ad31-f289-4656-bb36-27baf4489f11,
 B
 ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
 Content:0|15|50|99,EDM:-3,IP:nil,URL:99|11|97|83|106|80|1,File:130,RT:0,Bu
 lk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:
 0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULN
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: b50cc600eedb11f1b9cf3d4034dccee2-20261203
Received: from mtkmbs09n2.mediatek.inc [(172.21.101.94)] by
 mailgw01.mediatek.com (envelope-from <ck.hu@mediatek.com>)
 (Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
 with ESMTP id 179596108; Thu, 03 Dec 2026 13:38:02 +0800
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 mtkmbs13n2.mediatek.inc (172.21.101.108) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 13:38:01 +0800
Received: from SI4PR04CU001.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Thu, 3 Dec 2026 13:38:01 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kivTcR1xI9zGy6EumFKD6A4+BR3m7g1ZEeykC3rw94FStdKPHL6ydStWaWkwiF+Yx2mM5Keqr7ehOKU6ZngTHCVlPVhIxmMWG1xRa5UQ88WlpLjSjkHq+0DnVGSE04htTkQXeCK9HDbup2NpBeEoz8vAAZTIwd3xQXmjdQs5XxgPU66h1oPBSH80sFs5U1SlAm0ejdP0AFrzUG6yRAAbNbYnBA0jFZLyuGxYcG7wOnhUB09O+gwP+8LGcr3udMFu2YGuNBsFc9O16P81sRHuobXp0zgv6dv3YGzLQo50H6E+8dOyfZCjZWwRzyou1wQc+eP6R79ORMKRtAaUUrUsZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z10gfTgsrrVZJUIVxTegLH3q6Oa3TnjxfaTaCRM5AD0=;
 b=aopZoKK9N+wtmhaN2/Xl8KykyRQNpafLF91q0Od4pyoIJRP3OPz7f1KYXqwcpXuVRLRpyJtiy8JU0fWWUOrqwQQJ9NADYgSe0joN/ckT1Gk4f02qWQzr+PReGMJl7hfv41i3GWHBfs8eRTU0vWRBr4NU7D0/BlTZ7GSjAn+zylMpHd5dSxdYmQAgVM/qJh2m+D1vwQNlRfgQz50jG4dg6ySBKK9McpGYnLKfwKl9L+VLQgzajo/gX/ONF+xMdlWr1RoZKM+mzZDZjr+rTJGrJMkkeEG5iuYQeFCkTw7AcZKgQUQ8vGoZMzBkuu4bAK2Nb2zWaKZ5/fHDIagUd9igGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z10gfTgsrrVZJUIVxTegLH3q6Oa3TnjxfaTaCRM5AD0=;
 b=UpY1bV/8869zNYg3XCCHs/oGghaTB0XIj7ayiXWNIgEp5zExRBzDNE3OYx2HL3p0lg3KkQUFydi3EKbyHjfovv7hdBgEpHjfVTFtLlTG/eu0yUJMD8mKz0RKd+HFZXrIf9OSi5s5ETNrUM0EtMbhDKBG2DKQTe1k+VYHJAMfkIs=
Received: from KUYPR03MB9902.apcprd03.prod.outlook.com (2603:1096:d10:91::20)
 by SEYPR03MB8077.apcprd03.prod.outlook.com with HTTP via P2P;
 Thu, 3 Dec 2026 05:37:52 +0000
Received: from KUYPR03MB9902.apcprd03.prod.outlook.com
 ([fe80::9598:2e59:20dd:960b]) by KUYPR03MB9902.apcprd03.prod.outlook.com
 ([fe80::9598:2e59:20dd:960b%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 05:37:52 +0000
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
Subject: Re: [PATCH v2 34/46] dt-bindings: display: mediatek: Introduce MT8196
 Output Processor
Thread-Topic: [PATCH v2 34/46] dt-bindings: display: mediatek: Introduce
 MT8196 Output Processor
Thread-Index: AQHdE4ZltfCBbSj950mPaoLZvy3asbdLqdKA
Date: Thu, 3 Dec 2026 05:37:52 +0000
Message-ID: <e40b8d111872a6d1a9db6176e96af7c9f9d4627f.camel@mediatek.com>
References: <20260714114414.184512-1-angelogioacchino.delregno@collabora.com>
 <20260714114414.184512-35-angelogioacchino.delregno@collabora.com>
In-Reply-To: <20260714114414.184512-35-angelogioacchino.delregno@collabora.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.52.3-0ubuntu1.1 
x-ms-traffictypediagnostic: KUYPR03MB9902:EE_|SEYPR03MB8077:EE_
x-ms-publictraffictype: Email
client-request-id: ea19471d-fb98-47db-9f82-661e565d0d27
request-id: d366382a-1525-4946-c81b-08df50ff92f1
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|42112799006|1800799024|366016|376014|7416014|4143699003|6133799003|22082099003|18002099003|3023799007|4133799003|11063799006|261022113327099003|10067099003|5023799004|56012099006|261026121527099003|261026135527099003|261026140227099003|261028144727099003|261026130827099003|261022075727099003|261102123227099003|261022115727099003|261021121427099003|261021123027099003|261009223027099003|261021133027099003|261021135927099003|261021130227099003|261022105027099003;
x-microsoft-antispam-message-info: PTqB++NDBxFEwwqQakUz/ERVPkdO09EWrLlr0xuMxJPq+NQFliMOp4JSgeS4t+cA5iEsUYAjw07T+siG7fQPydE6can5iiYKV5EYBu1whi5VebhcqHJqhQbrgyldbXl/S3dtJhBiU5W3np9TIPsCdmvKgec1t99Us5nylMkgN8Q0hOUHlRPLTZEqDENGgB9ciH9CYkS4IAH3GRpbt5W/5ivJbleyBAFhFA2bpfnHrzRmrhEkS95Mvs9fy/tS+VZSRGXO/YYX5hqAnK7emhvGOfaZ+1hMUzA8kLV8wsbChkTFBbdDLSQcYDhIjd0BcAJcrJUqiRFsPcdmej0PHNuRvu2zKW1B0ENZjzrehB8H9g/cL0uHWK7ew0axGGZHWEBz/2LJA2GYW97/n6Y71v3baaBTkmWklHmEVMJD8u9Q3wUwy/QzDyryj1wdGWpXmSHifwl9uetrb2myakywXk2GKiJmWC6Ck7u2fum6ifooCGphrFcAgclkh4CuQ0Nkoz5p7CDReBcc+b/67L1w0f3aDBuU0uwlwE2hx23xGUBhnsHStMUooO49uMvXlBdUPSxYShVk0hG+BJNfivwCb+yPsc48wRDlPH//vq2CLc88OtTvxMjsNPswFN/9WJvHnw21
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(42112799006)(1800799024)(366016)(376014)(7416014)(4143699003)(6133799003)(22082099003)(18002099003)(3023799007)(4133799003)(11063799006)(261022113327099003)(10067099003)(5023799004)(56012099006)(261026121527099003)(261026135527099003)(261026140227099003)(261028144727099003)(261026130827099003)(261022075727099003)(261102123227099003)(261022115727099003)(261021121427099003)(261021123027099003)(261009223027099003)(261021133027099003)(261021135927099003)(261021130227099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VTlUd2xsRVlDK2tlaWh2NytxcDZFbzMwTnhNbFJIYkRJMTJoRzV0Ui9MR0Fq?=
 =?utf-8?B?S09WWlhBS05QamJJdkp6QVJqMUpsRWlIZGRUSWkrb28ya1N5TjB6MVE4Q2dY?=
 =?utf-8?B?dWhQSThndyt5emlRUWI2NFdiZEhlVkJ2bjhzN09vaDFKVi83RThITU5kMmxL?=
 =?utf-8?B?WUNBL0tmUU91cW9MTkNmR3ZBZGNLRWE4VXRDMzIwSEowVlhISjZwNkxYRklj?=
 =?utf-8?B?dWY2WEQwU2p6enV4Z1Mvd09oeHhyVkFpdzRpem0wNzk0L2hpTzJRWWFoOXZD?=
 =?utf-8?B?cStMbGhmN1BENEljK05MRWh2SGJ4OFkrSlhyeUJUUVRtcFdlakNLcTI3VFVH?=
 =?utf-8?B?SkNOYnVwTTBKR0sxUmRSQk8vTzBWK1dXeHV4cUR6eHFKWGhaR1UrQVk3ekdh?=
 =?utf-8?B?M1hLdGdhWmVBdThDSmhrOXhqeGRzTllHOXRJdmN6R1VzOWo4ZkdVaDZIMm41?=
 =?utf-8?B?MEhheFB3TjdYS3MyOWwwdTZkNE5XMW8zaUptOHVNQTNzRVM2V29qZ2NGMDY3?=
 =?utf-8?B?MnpVdWVKNGk1SUJXdFNUalVaVkExTjBJSVJLK2wzNGpnY3FyeEZHeWw2MndD?=
 =?utf-8?B?Mm5IcnRkOGhBZUc3VjVSa05LSUtWTkdacEEwemQ1dUk2d3l4TklOcy9aUERF?=
 =?utf-8?B?RkxTTTNodEVZOXl6WlczNGJtQlA4RkJ1dkUySDFoK2xzd3ZVb0ZDVklCNWZ0?=
 =?utf-8?B?QzREZXlubE5GditWcDNUMHN5UW05K3RTY2ZmcTArVUVBaWNpZEo4OWZvb2V6?=
 =?utf-8?B?SzVtUHBXRGF2ZmM4MGRUZkJMenZiVUt1Qkl4R2JiemNuc0ZML01HV1Vqb1hX?=
 =?utf-8?B?RG5KQThKNHZUcHJuRXRwZG13RWp0bUpETWdxYlV1clVrSHVRZTB5b2t3VGE0?=
 =?utf-8?B?aUFEUGFpWWtvbnFpM0VUTzhvMFczbXlISWF1N0pGa3JmNEdlakd6K0owVDkv?=
 =?utf-8?B?eTRCN3djZnRyU091UGVSRTVGcTE1Zy9tVlRsVDQ2ODZsVU1XZjNROTFEa3cr?=
 =?utf-8?B?WWpNeUw4K1pFbXZuekxTOWprMmJCRzd0MnM2SXB4OUNFMDF1ZGtZOXBJWUdl?=
 =?utf-8?B?TTdQYU1UWXZXTGlLZ0s2NnRvQ2dKR0VYRTZENkhLaEFZV3ZHMTVOWTV2S1VU?=
 =?utf-8?B?Y3N3VEVsTzloa1JkVWpLYytWZ0wyeHEvcjBwVzUwekJ3UTlsNTMzOGVHQkky?=
 =?utf-8?B?VWJ3SWNTYUNkZGw0RktHVTdmRjRSN21sV014UU1zaEh3LzhjYURMVmo4bEVq?=
 =?utf-8?B?VmlaKzZGR0Y4RVZaWk43dEJHdDAyTjBKVGRadlBSdEgybVd1YzNzdHB4N3FS?=
 =?utf-8?B?bkRHVTZTbm1JWWJGUDExN1NqTThyTytPeEJFbkZBai9MWmIwNFAxU3pnamdx?=
 =?utf-8?B?SzIydlFwbnB2SG9qVGVwMUZuaENiN3R6UkxCRW9PemtBakZjams4NXZuWE5Q?=
 =?utf-8?B?Y2QvN3RlQ3JqNndqSUFLeVRUNDBHcXJlZ3M3bDJDNXZET0VDODdkejBmSmY1?=
 =?utf-8?B?NnA2MVNxMkZFTHdkOE80ekp6cEoxMnhCME1IZjAyODM5aUtTcnB5ZzlkY0lK?=
 =?utf-8?B?ejJZUXlGdU9Bd3kwVWh0aEVzM1FNeUVqekNqNXdhQTBjS09xZFRHRHl1MWlr?=
 =?utf-8?B?N2VjQm1tYU44Z2VqRVhOWDIzeTNyUmk0N1JnVmhmNkpUUldpR0ppNU5VY21h?=
 =?utf-8?B?UDhFcWV6bGo1UGtUKzlvVkw1L1dhdjFETWNERlJOM2E4cGRmMnY2RHA3Z1pj?=
 =?utf-8?B?eXNTZWpFOVh2aXZDUTdXdVpGYTBJb0ZDT2RsMVFobHFhV1JDUWRhemxnYlhw?=
 =?utf-8?B?RWFPMHFtVHNjeWp5SzFQZnFRdHNNaTR2U3ZMZEtjQzYyQkdKT2Y0eXN5WXRO?=
 =?utf-8?B?VGZSZ3pveElyVlBZQm96Z3VhUUZONUEvZm9waVh5ZWY1cEh0WVVYVUdaSjZY?=
 =?utf-8?B?RzY5am5UckJuZ2hwUlVXcEU0Q0RkMVlxSUMzRU9zTDFaK2x6ZWYzZVNRbTZy?=
 =?utf-8?B?Umkxdmkxa2wyWGRta05MdkVINE9KZkhMWkh3QjJMMTVZUWYzK1QrYTRhQmIy?=
 =?utf-8?B?RVJibFcvUmJJSk5XZGRXaGJVU0J0MkozbU1mWEhXRGNiN3lJL2kvb1JHNkow?=
 =?utf-8?B?N1dwTzYvQjNiNWxsMDRVRWpaeXI1T1Y1ejltREU4M2QwZzBDQWU4V3FnNnhP?=
 =?utf-8?B?L0N5bURjWE1aM3hiZ3B3TXdWQmN3N0Q1cmtFUGk1d2YxVUw4RkRLc1lwcENC?=
 =?utf-8?B?WUt4bXA4eWxKNXNHYWI5RXVKa0ZDa0N2SXdKeEFyNlRCMjFLdE1kYW1MUzcw?=
 =?utf-8?B?UTJZMnFVVDVCVXVvWFdRWlJ1NTFpNjFJWXRqaTV4MW1wbkFCelhDdz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <362C00C5E0E04F4E83F2D6A89B4310A0@apcprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: CasQce1BhlXj1Gn4U5sSwJWhd4tAcfcTlfBToyEt8RW3xK1/AAb6iuddOlWP2QYSRiU6NzVY4iQp62RZ9wu0BHOC6HZYqX355E1b9HymjOWEEXG75PLwdQLJJBVymHTe60EKrht/xkM39aF/d++GiWXzisvEx7ZgOjTOSmT6s2p8s0btdkHPqjk7oeYViAhTzQ2QhSLW6ZSKbxKTAc1lBbO0bsZvB8zjcLE8RnmXkbWWe8zosLSFvia6H4fnYj90KEwcENsPfBSRFYWgrkDrlhwlhFBb1925z6JSLNiOlCb+lOWM/Q+nuPK0cQD12jyfC37S/J2KOAGU+6u7jmUtBg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: KUYPR03MB9902.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d366382a-1525-4946-c81b-08df50ff92f1
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 05:37:52.1565 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: j7G5ckVEeSplUOh5qr7nehNxs9cEt32OxPZDlyTryOA52X3DuEGqv0kax0392IQ8pexztxEb8X8vn8hNk7BBxQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR03MB8077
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCAyMDI2LTA3LTE0IGF0IDEzOjQ0ICswMjAwLCBBbmdlbG9HaW9hY2NoaW5vIERlbCBS
ZWdubyB3cm90ZToNCj4gQWRkIGRvY3VtZW50YXRpb24gZm9yIHRoZSBPdmVybGF5IE91dHB1dCBQ
cm9jZXNzb3IgSVAgZm91bmQgaW4NCj4gdGhlIG5ld2VyIEdlbmVyYXRpb24gU29DcyBsaWtlIE1U
ODE5NiwgTVQ4ODk0LCBNVDY5OTEsIGFuZCB0aGVpcg0KPiB2YXJpYW50cy4NCj4gDQo+IFNpZ25l
ZC1vZmYtYnk6IEFuZ2Vsb0dpb2FjY2hpbm8gRGVsIFJlZ25vIDxhbmdlbG9naW9hY2NoaW5vLmRl
bHJlZ25vQGNvbGxhYm9yYS5jb20+DQo+IC0tLQ0KPiAgLi4uL21lZGlhdGVrL21lZGlhdGVrLG10
ODE5Ni1vdXRwcm9jLnlhbWwgICAgIHwgMTA3ICsrKysrKysrKysrKysrKysrKw0KPiAgMSBmaWxl
IGNoYW5nZWQsIDEwNyBpbnNlcnRpb25zKCspDQo+ICBjcmVhdGUgbW9kZSAxMDA2NDQgRG9jdW1l
bnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2Rpc3BsYXkvbWVkaWF0ZWsvbWVkaWF0ZWssbXQ4
MTk2LW91dHByb2MueWFtbA0KPiANCj4gZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24vZGV2aWNl
dHJlZS9iaW5kaW5ncy9kaXNwbGF5L21lZGlhdGVrL21lZGlhdGVrLG10ODE5Ni1vdXRwcm9jLnlh
bWwgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvZGlzcGxheS9tZWRpYXRlay9t
ZWRpYXRlayxtdDgxOTYtb3V0cHJvYy55YW1sDQo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0DQo+IGlu
ZGV4IDAwMDAwMDAwMDAwMC4uN2RlZmZiYTQ2NDA0DQo+IC0tLSAvZGV2L251bGwNCj4gKysrIGIv
RG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2Rpc3BsYXkvbWVkaWF0ZWsvbWVkaWF0
ZWssbXQ4MTk2LW91dHByb2MueWFtbA0KPiBAQCAtMCwwICsxLDEwNyBAQA0KPiArIyBTUERYLUxp
Y2Vuc2UtSWRlbnRpZmllcjogKEdQTC0yLjAtb25seSBPUiBCU0QtMi1DbGF1c2UpDQo+ICslWUFN
TCAxLjINCj4gKy0tLQ0KPiArJGlkOiBodHRwczovL3VybGRlZmVuc2UuY29tL3YzL19faHR0cDov
L2RldmljZXRyZWUub3JnL3NjaGVtYXMvZGlzcGxheS9tZWRpYXRlay9tZWRpYXRlayxtdDgxOTYt
b3V0cHJvYy55YW1sKl9fO0l3ISFDVFJOS0E5d01nMEFSYnchbkx6RTVJNkxHR0VkNHY0dzYycU5M
OEQtdHNrSXFYdXl0OVdwc3V6di13RFg1VFo0aHdwZlV4SG5BenJiT05QU3FRYkpMY1lTeHRzOFFq
UzdrMEIwUDhUWlF4aEckIA0KPiArJHNjaGVtYTogaHR0cHM6Ly91cmxkZWZlbnNlLmNvbS92My9f
X2h0dHA6Ly9kZXZpY2V0cmVlLm9yZy9tZXRhLXNjaGVtYXMvY29yZS55YW1sKl9fO0l3ISFDVFJO
S0E5d01nMEFSYnchbkx6RTVJNkxHR0VkNHY0dzYycU5MOEQtdHNrSXFYdXl0OVdwc3V6di13RFg1
VFo0aHdwZlV4SG5BenJiT05QU3FRYkpMY1lTeHRzOFFqUzdrMEIwUDZDTzhlVFkkIA0KPiArDQo+
ICt0aXRsZTogTWVkaWFUZWsgRGlzcGxheSBPdmVybGF5IE91dHB1dCBQcm9jZXNzb3INCj4gKw0K
PiArbWFpbnRhaW5lcnM6DQo+ICsgIC0gQW5nZWxvR2lvYWNjaGlubyBEZWwgUmVnbm8gPGFuZ2Vs
b2dpb2FjY2hpbm8uZGVscmVnbm9AY29sbGFib3JhLmNvbT4NCj4gKw0KPiArZGVzY3JpcHRpb246
DQo+ICsgIFRoZSBNZWRpYVRlayBEaXNwbGF5IE92ZXJsYXkgT3V0cHV0IFByb2Nlc3NvciBoYXJk
d2FyZSBoYW5kbGVzIHRoZQ0KPiArICBwb3N0LXN0YWdlIG9mIHBpeGVsIHByb2Nlc3NpbmcgaW4g
dGhlIGxheWVyIG92ZXJsYXlpbmcgcHJvY2VzcyBhbmQNCj4gKyAgaXMgYWxzbyBjYXBhYmxlIG9m
IHBlcmZvcm1pbmcgZ2FtbWEgY29ycmVjdGlvbiwgZW5zdXJpbmcgdGhhdCB0aGUNCj4gKyAgcGVy
LXBpeGVsIHZhbHVlcyBhcmUgd2l0aGluIHRoZSBleHBlY3RlZCBsdW1hIHJhbmdlLg0KPiArICBJ
ZiBhbiBpbnN0YW5jZSBvZiB0aGlzIGhhcmR3YXJlIGlzIGNvbmZpZ3VyZWQgYXMgbGFzdCBzdGFn
ZSwgaXQgaXMNCj4gKyAgYWxzbyBjYXBhYmxlIG9mIGdlbmVyYXRpbmcgVkJsYW5rIChGcmFtZSBE
b25lKSBldmVudHMgd2hpY2ggY2FuIGJlDQo+ICsgIHRoZW4gZGlzcGF0Y2hlZCBlaXRoZXIgdmlh
IGFuIGludGVycnVwdCAodG8gdGhlIENQVSkgb3IgdGhyb3VnaCBhDQo+ICsgIEdsb2JhbCBDb21t
YW5kIEVuZ2luZSAoR0NFKSBFdmVudCwgaW50ZXJuYWxseSBzZW50IHRvIHByb2dyYW1tYWJsZQ0K
PiArICBDb21tYW5kIFF1ZXVlIChDTURRKSBFbmdpbmUocykgZm9yIG9mZmxvYWRpbmcgcHVycG9z
ZXMuDQo+ICsNCj4gK3Byb3BlcnRpZXM6DQo+ICsgIGNvbXBhdGlibGU6DQo+ICsgICAgY29uc3Q6
IG1lZGlhdGVrLG10ODE5Ni1kaXNwLW91dHByb2MNCj4gKw0KPiArICByZWc6DQo+ICsgICAgbWF4
SXRlbXM6IDENCj4gKw0KPiArICBjbG9ja3M6DQo+ICsgICAgbWF4SXRlbXM6IDENCj4gKw0KPiAr
ICBpbnRlcnJ1cHRzOg0KPiArICAgIGRlc2NyaXB0aW9uOiBPcHRpb25hbCBWQmxhbmsgZXZlbnQg
aW50ZXJydXB0DQo+ICsgICAgbWF4SXRlbXM6IDENCj4gKw0KPiArICBwb3dlci1kb21haW5zOg0K
PiArICAgIG1heEl0ZW1zOiAxDQo+ICsNCj4gKyAgcG9ydHM6DQo+ICsgICAgJHJlZjogL3NjaGVt
YXMvZ3JhcGgueWFtbCMvcHJvcGVydGllcy9wb3J0cw0KPiArDQo+ICsgICAgcHJvcGVydGllczoN
Cj4gKyAgICAgIHBvcnRAMDoNCj4gKyAgICAgICAgJHJlZjogL3NjaGVtYXMvZ3JhcGgueWFtbCMv
cHJvcGVydGllcy9wb3J0DQoNCkFkZCBkZXNjcmlwdGlvbi4NCg0KPiArDQo+ICsgICAgICBwb3J0
QDE6DQo+ICsgICAgICAgICRyZWY6IC9zY2hlbWFzL2dyYXBoLnlhbWwjL3Byb3BlcnRpZXMvcG9y
dA0KPiArDQo+ICsgICAgcmVxdWlyZWQ6DQo+ICsgICAgICAtIHBvcnRAMA0KPiArICAgICAgLSBw
b3J0QDENCj4gKw0KPiArICB0cmlnZ2VyLXNvdXJjZXM6DQo+ICsgICAgbWF4SXRlbXM6IDENCj4g
Kw0KPiArcmVxdWlyZWQ6DQo+ICsgIC0gY29tcGF0aWJsZQ0KPiArICAtIHJlZw0KPiArICAtIGNs
b2Nrcw0KPiArICAtIGNsb2NrLW5hbWVzDQoNCmNsb2NrLW5hbWVzIGlzIHJlcXVpcmVkIGJ1dCBw
cm9wZXJ0aWVzIGhhcyBubyBjbG9jay1uYW1lcy4NCg0KUmVnYXJkcywNCkNLDQoNCj4gKyAgLSBw
b3J0cw0KPiArDQo+ICthZGRpdGlvbmFsUHJvcGVydGllczogZmFsc2UNCj4gKw0KDQo=
