Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E65606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 06:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=JE8dPPK5;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=Hn60+6eh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0199810E291;
	Mon, 14 Dec 2026 06:35:03 +0000 (UTC)
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD7BE10E291
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 06:34:50 +0000 (UTC)
X-UUID: 72e77260f78811f1a7aecdb2598be72c-20261214
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com;
 s=dk; 
 h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From;
 bh=zmi2jtPHr3ZMRBFTQxcSfJKXG1C7t8t+z96DYAafe0M=; 
 b=JE8dPPK5JpZNKtBg8UH8eyb3ojl/0BscntjT/V7tt+VV/u4wYhOm+Let4vzfySazjQRtQZ45q+ksgAcUsNULIpyl5DOXCd6diK/9h2BjInKy9YVCdxDD9UlHD93NqH9xzIqR+gKeAu7QtO66elHgqkuosGdmhYg3I/AkQFbvX4E=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22, REQID:46183808-5ef5-4389-b288-1c573e1ae459, IP:0,
 U
 RL:12,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
 :release,TS:12
X-CID-META: VersionHash:d36851b, CLOUDID:6846899a-4fbc-4ebf-95b0-5460bde843a1,
 B
 ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|160|836|865|888|898,TC
 :-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:11|97|83|106|99|80|1,File:130|132
 |133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:
 0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULN
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 72e77260f78811f1a7aecdb2598be72c-20261214
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by
 mailgw02.mediatek.com (envelope-from <ck.hu@mediatek.com>)
 (Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
 with ESMTP id 686165829; Mon, 14 Dec 2026 14:34:44 +0800
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 mtkmbs11n1.mediatek.inc (172.21.101.185) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 14 Dec 2026 14:34:42 +0800
Received: from SI4PR04CU001.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Mon, 14 Dec 2026 14:34:42 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CutenNaYlBxmGt0+SY7FtoS9sxYcuNKp8wGyC49EWq5kmm9+6HEAVRKQyHYXxLGPReuTD/VrCtz9XoVUw7RRINHl9Lkd8Mo6YUtogJtzYduFuCYGgL0UVgDsVpT6jt2LgklVIYRTkOkVKYQbuIuFfgoD3vuvLBxAqYMut/5K2tBilx8MZpMmjPwCvyWeZRYYJo97/coSv/wXmCvQA/T7OxFciQlOYk9q0OgW5YejJljqZUEdjgzxlzOe/BRyVYLSo3P3oWt1Og27o+Sdq8srERHnPG0jnFauQnGJw4tyShugWIUJa3/NYNxoxvYszIOpgfgNy0g5H2CG92qCKOvUsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zmi2jtPHr3ZMRBFTQxcSfJKXG1C7t8t+z96DYAafe0M=;
 b=JzrfT8IbMgasNZlPB85qzG4B27OxnKA9+QgbpGDRzrw+AB8wM0UM7vYgJ24Vayb2/5wuz4E4y0Rb5hawPiAV9nN/74+lhDn50oRxqwt+G7Gd2SzYu67IT/heFpYPwPTUUDAKzevlxDVcREXkp8rRvhVG3UpluEgJuqd6a84htl9NA4XWTWaCnT5ZMaHk7Dq3PlK1lOjEBz+KofiprHChrVN2vZ5JwWISdJcLspiRDaf+ujwhKYFYE2Qd/wndi3MlB4b4a+zJG4vONtZpev5+K+K67moqDZhZ+CmZOng06immkMDsW98/Mj6hQbf/0bO9KUXNDYd3Y8MsJw9EAysCvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zmi2jtPHr3ZMRBFTQxcSfJKXG1C7t8t+z96DYAafe0M=;
 b=Hn60+6ehVQyiSxKwl9XwGMbzDsGzln+SRu/r2WMf4GMQ0+ySUD7s/cpOPwNNjgYC9OD9lbkGb81OlyPBzSBaSiv/IbbNxBC5tXyTpGDSXILQex//thbAPlgLr87LGwyFQRf+Et7MZrWDBVetDmx8HD+bjVJjdHHFyY0IV34LcCA=
Received: from KUYPR03MB9902.apcprd03.prod.outlook.com (2603:1096:d10:91::20)
 by TYZPR03MB8802.apcprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 06:34:39 +0000
Received: from KUYPR03MB9902.apcprd03.prod.outlook.com
 ([fe80::9598:2e59:20dd:960b]) by KUYPR03MB9902.apcprd03.prod.outlook.com
 ([fe80::9598:2e59:20dd:960b%3]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 06:34:39 +0000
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
Subject: Re: [PATCH v2 44/46] dt-bindings: display: mediatek: Introduce MT8196
 Image Resizer
Thread-Topic: [PATCH v2 44/46] dt-bindings: display: mediatek: Introduce
 MT8196 Image Resizer
Thread-Index: AQHdE4ZvolojfjLFv0iDMGEr1GBTx7ddA1UA
Date: Mon, 14 Dec 2026 06:34:38 +0000
Message-ID: <6c0044bc5baa143391ebc2b1421eb4d2d9c9d96d.camel@mediatek.com>
References: <20260714114414.184512-1-angelogioacchino.delregno@collabora.com>
 <20260714114414.184512-45-angelogioacchino.delregno@collabora.com>
In-Reply-To: <20260714114414.184512-45-angelogioacchino.delregno@collabora.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.52.3-0ubuntu1.1 
x-ms-traffictypediagnostic: KUYPR03MB9902:EE_|TYZPR03MB8802:EE_
x-ms-publictraffictype: Email
client-request-id: 60a52324-452e-4a58-b035-4e2aae13de53
request-id: a1f1ce11-88e3-427f-3983-08df59ac5415
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|42112799006|366016|10067099003|56012099006|261102123227099003|261028144727099003|261009223027099003|261021133027099003|261022105027099003|261022113327099003|261022075727099003|261021121427099003|261021130227099003|261021123027099003|261021135927099003|261022115727099003|261026121527099003|261026130827099003|261026140227099003|261026135527099003|6133799003|22082099003|18002099003|4143699003|11063799006|4133799003|3023799007;
x-microsoft-antispam-message-info: ExOLWnArVfMY/7SlnRmPyr3i1z3jOjnzYlppS0bd3OKTlDG3+nW6lK7AUjv4jPi8xhPqsLcyg5meMt48jOeTVVtKn0rVsH9CHnIzooCoqDrW5xkLywH90AueH4fJxmW8XbOJVPXWs80xUzXQq51s8qRMvJgfnnRxb8k4HXckDzkwE7rE/xp6A37SDKhCzT65+XovI4JSlrnSvq3WTdbqkF5gVRHXVsQFnjA+nlNsW+Qoo4hgd7LzzEXhZVLD57zC/wwT3IrvlM/QFea28P5K121lDXK7jT8LVDQUaxXPmRBgl6WikuUypf3CxIG92FDy6yTEYaADdbgKJvbyQMBTussWvPd7nknxOVaeJIITz+SdrxOpdaCy8yWnvom991HZIVdwlZmv21MGT6A8gJxUg5joBHv+H1jEhOFiVzxye3nXB2x6J3+gZlLwz/sEdAY0hx1uQ/fFW/lBD2RcIw5GL19iBEtQMsZ1dXw51BMi41tz5dERKe+DgWH+bP2pqlINWetRGK0Aq20g7W0UvvEyoGp0HNP4bROq8jlKLFEZXjOZELOnxoMJCG1Jcf06wJmgNG2QxHS/OTMV0WpTNmUqNrshV0zkgCoaLxbM4pFUetoMASfGMqGAR2G8eVQTqf4K
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(42112799006)(366016)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261009223027099003)(261021133027099003)(261022105027099003)(261022113327099003)(261022075727099003)(261021121427099003)(261021130227099003)(261021123027099003)(261021135927099003)(261022115727099003)(261026121527099003)(261026130827099003)(261026140227099003)(261026135527099003)(6133799003)(22082099003)(18002099003)(4143699003)(11063799006)(4133799003)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NkF6bUxwZVpWZzh2TjNjM1NTNnFLVmhEdEc5U2RJeDR5d1NQUXN1azR4NzRJ?=
 =?utf-8?B?MWtoejhkRy9qcTZDRmRrcG1YTHFUQ05Bc0FGTTJac0RDKzZoc1NseEl0Q0hX?=
 =?utf-8?B?ZVIxcUpGeDRvTGx1SWpaTzJVRkYvNHNTRG9ubm0yYjcrMmVnUnNodk1Rc1lM?=
 =?utf-8?B?c0lNK01Bc0ZmdVN1OER0eSt4bXpCUlBjdE1QUjl0disyQnV0N1RnNVIxVmpa?=
 =?utf-8?B?L08wSFVQMVJsNmYxWjhkQjgyS0dlMEdHbVJpNTZjMW9oL3paWURnc0xXQzhw?=
 =?utf-8?B?aGNRRGJ1VE1jbTdYOFhFaGFJd0c1MXIzd0tYWW5LcCtYYmRQamNkZks3QTJr?=
 =?utf-8?B?czlPaVdNbTlESXFGemdpWkRXR0F4Z1JFWTBXNFZmcjJTd3RtUThJUHp3VHYr?=
 =?utf-8?B?THViUnIwM2tEZXF6bXVJclVzNS9LVDlBTExGUC95cnhMVjNDMFhmVjRvdUd4?=
 =?utf-8?B?bnZ3WVFaU1c3UjFwZ1NPc1FTaFlGcnFjNy9peW1YdFdUbTh3QjI0ejBaaTFv?=
 =?utf-8?B?NjZHbSt4aGJwdjVMME1jNUh5NWEzZy9Wd2FGZlg4VkU4ZytwZUFSZ3FqY1I1?=
 =?utf-8?B?U29tMmRUczZIWkFxdmJxV3VOMnk5d0ZlTm5pRjMzZjFDSk1iTERWbDEra0Nq?=
 =?utf-8?B?LzloY3VmckRINzdXK0QyL3FsOHA2RjlJZEkreWh6L2xnLzNPWWtjVGRoMXk5?=
 =?utf-8?B?RWJqMVNWUEJPQnBnQTBpYnJ4aGlMVzVXK2M1Rk9jVEdUK1RlV3QwRHJ0Um9Q?=
 =?utf-8?B?WWZ3TU1TejVWRHFGd2R0dXV1MkdodG52SHIxZHMrTmMvQjllbTNkamxRcmV4?=
 =?utf-8?B?NW9ISjRrWmdJb2NPQnMrOXZBWm4xcXF0ZUZMbzJjOERFM1Bia252eG0wNUdm?=
 =?utf-8?B?RzhTRzNHK3djOHlidHh4a0tnVjl0MExER2kxa29aTkRwY243QjRLL2tSYWU4?=
 =?utf-8?B?NzlGdFh6TGJJbW1Ed0pKQlFXWFVVTXFqNjcvOTBoalZVY0ppeU5MWC80aDE3?=
 =?utf-8?B?d2JpQU02aVF2NXRFZEk2NXRsYWN1OWZJMVgxejJtMitFYlJyb1ZYejQ2SlhP?=
 =?utf-8?B?WmY4MEU5NEFvbUtGODNQUUowbWRVdWIrZ3NMM2RqdzZ4RkdFUG1HMzlxbllS?=
 =?utf-8?B?eFVGZ08zZkR4YkdmRC9iZzA5UHpBcGo2VmdhNmc3SUVSVmFMa0RDdklTSm15?=
 =?utf-8?B?MTZ3ZWMrUkVzMVNzWWRzZ01rbC9iSWVseXZkVUppNy9LZHBlakNOZTQ3Yldx?=
 =?utf-8?B?b1NNNGZZMmNySkRINTZIL1J2TXZwVlAxMXFjaVo3SnVZaVhDVktSVFZpV01D?=
 =?utf-8?B?Y2VqT3FKcGJZcEVSbkhhQm1RMm9iaTVSRHRQbkRIZ0hpYVdyWWdhNUpQaHYz?=
 =?utf-8?B?REpITVF3bVdaNkd5ZVZOTjllcXpTTWpNSmQ2UmNyY05ONEdnS1I1ZGt1UEly?=
 =?utf-8?B?REJHeXhQNVp5NjR2SEgzWUl5Q3JKelpscXdENHE0YjkvdExQQjNKQU1JdGtz?=
 =?utf-8?B?YUxjTjRPS0k2YXJ6VjlaeUFDZUZGb1NtdTFIU2swQ2E0N2RINngwWTY1ZGRG?=
 =?utf-8?B?bCt3anBsb1BlbHAwQWFCVnk2MGtMVjZiMjgyU3VJRWR4c2g4VEFjbHV0VVly?=
 =?utf-8?B?VmY3WGlDWmYzbGdsL0orbkNMbjZaWDZMVTk4NUQ3azVtbDVXaXkzYURFVC9I?=
 =?utf-8?B?LzhabUd3ZmdYT29LTUFWQlFsaVREcWNyN1pRSkY2MDQwUDZpQjBGZkJZNUlX?=
 =?utf-8?B?Wm5jdEIza3BINFBHRm1GS05IbjlrT2QxcFdVSGUzK2I5YklQblU4M3laTlpw?=
 =?utf-8?B?eTJLbm9FL1lVYXFnR2Mva29uVlgrU1dJdFVwNzQxclZycERhaGdBRE5UUVUr?=
 =?utf-8?B?VjdEQ3ZtSWR1YXp3YlZtbTl5b2cxdzJ1U0tHa2x0VkxBRDhYbDNRUmJRVFJT?=
 =?utf-8?B?SVFnUzlIQU9SeGJiald2ZmpWb0JyUnQ3NjZ0Q0JYVVQ3Y3l4LzV3Nno3TnlI?=
 =?utf-8?B?dWljSnhnQ2hhUDk1Tm5JWi9QVjcvL1c4REIvQ0hqSURiZjI0amlPakVoenY5?=
 =?utf-8?B?UEtTbGNqVm5ibFB2Q2s2TWJlY0g3U0Z5THo2QzZsd01oaUxCdVVEUVBMbThm?=
 =?utf-8?B?WFlOY3ZTT3JHMXNSY0hkNmlEVkN5Mk9mUXVmNVNvN1NlUUJQb1dSOTRHeEZT?=
 =?utf-8?B?RC9PSzU5NVd0dHhGYXB6TEJjSHdYZ1AwVVZ4QmFGVXhVZ3N4SlFudUlDYzJV?=
 =?utf-8?B?UFF5aXJ2UThLaXdRN01GQzhqV2J2NHM4VlBYd1pIZFNBaDJtSHMvU3cwNTk4?=
 =?utf-8?B?Y3RrNXgwUkEwUTJiMFlQUzZIcFlVMXEwK1E3SkxReFJNZVdza1RxZz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <03D129E15B75EE4F812D3AC98CE6C825@apcprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: FRYQuZ06kEf4HL56CSlwxzbl5BQB7wuecLT+Z6nU2UFBvf6Gn8072VbZqlrvQVeJQUPYgWR3AYJ66CWCnMdAqkYcX4LiX04PWFiLqQOiJEoEieep5kxELTfR2X8zu+JsYNYmhBWNk1XCb9Kbzhzoy1AtIzlPcYjpM56airZ2lutMgFq/fyyhc2WwmzWm+h7D19mU1fUWujZj7XbMWrfvX8oEy/5qx9RMZe55WxSfpMzydwDU653XNiE5TDXGCZoo/QJ7ODN4q7oMhVVWG2Yfub7i092AWTQXkCyTHqicYr5RugMUpu+z4ZAyz2YUUXBMyVtVTc0ifWbSaPOrvZUUOA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: KUYPR03MB9902.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a1f1ce11-88e3-427f-3983-08df59ac5415
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 06:34:38.9633 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: JZT0JnrOpM1a92kvJF+6JpMFZdbiU3VGXG5w5uUTsFGTZFjOoIp9yo5Fgy7QkDxc5ju3ptHrfphsRdwt1tDSuQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR03MB8802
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
ZWdubyB3cm90ZToNCj4gQWRkIGRvY3VtZW50YXRpb24gZm9yIHRoZSBJbWFnZSBSZXNpemVyICJS
U1oiIFNjYWxlciBibG9jayBmb3VuZA0KPiBpbiB0aGUgTVQ4MTk2IFNvQyBhbmQgaXRzIHZhcmlh
bnRzLg0KPiANCj4gU2lnbmVkLW9mZi1ieTogQW5nZWxvR2lvYWNjaGlubyBEZWwgUmVnbm8gPGFu
Z2Vsb2dpb2FjY2hpbm8uZGVscmVnbm9AY29sbGFib3JhLmNvbT4NCj4gLS0tDQo+ICAuLi4vZGlz
cGxheS9tZWRpYXRlay9tZWRpYXRlayxtdDgxOTYtcnN6LnlhbWwgfCA5NyArKysrKysrKysrKysr
KysrKysrDQo+ICAxIGZpbGUgY2hhbmdlZCwgOTcgaW5zZXJ0aW9ucygrKQ0KPiAgY3JlYXRlIG1v
ZGUgMTAwNjQ0IERvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9kaXNwbGF5L21lZGlh
dGVrL21lZGlhdGVrLG10ODE5Ni1yc3oueWFtbA0KPiANCj4gZGlmZiAtLWdpdCBhL0RvY3VtZW50
YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9kaXNwbGF5L21lZGlhdGVrL21lZGlhdGVrLG10ODE5
Ni1yc3oueWFtbCBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9kaXNwbGF5L21l
ZGlhdGVrL21lZGlhdGVrLG10ODE5Ni1yc3oueWFtbA0KPiBuZXcgZmlsZSBtb2RlIDEwMDY0NA0K
PiBpbmRleCAwMDAwMDAwMDAwMDAuLmEzNDg0NjcxZGIzMw0KPiAtLS0gL2Rldi9udWxsDQo+ICsr
KyBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9kaXNwbGF5L21lZGlhdGVrL21l
ZGlhdGVrLG10ODE5Ni1yc3oueWFtbA0KPiBAQCAtMCwwICsxLDk3IEBADQo+ICsjIFNQRFgtTGlj
ZW5zZS1JZGVudGlmaWVyOiAoR1BMLTIuMC1vbmx5IE9SIEJTRC0yLUNsYXVzZSkNCj4gKyVZQU1M
IDEuMg0KPiArLS0tDQo+ICskaWQ6IGh0dHBzOi8vdXJsZGVmZW5zZS5jb20vdjMvX19odHRwOi8v
ZGV2aWNldHJlZS5vcmcvc2NoZW1hcy9kaXNwbGF5L21lZGlhdGVrL21lZGlhdGVrLG10ODE5Ni1y
c3oueWFtbCpfXztJdyEhQ1RSTktBOXdNZzBBUmJ3IWhKTW1XWmdGMFlIampiRnpIUXZlcEM5bDdP
X0VpbjBUWE51cDc5WUNfRVhCZEY5VHhFZWl3YjlxQm04R3ZsMzJ5VVBSVGFacmkxaHdTRmg5WTdz
Wm5zQWtFbXdXJCANCj4gKyRzY2hlbWE6IGh0dHBzOi8vdXJsZGVmZW5zZS5jb20vdjMvX19odHRw
Oi8vZGV2aWNldHJlZS5vcmcvbWV0YS1zY2hlbWFzL2NvcmUueWFtbCpfXztJdyEhQ1RSTktBOXdN
ZzBBUmJ3IWhKTW1XWmdGMFlIampiRnpIUXZlcEM5bDdPX0VpbjBUWE51cDc5WUNfRVhCZEY5VHhF
ZWl3YjlxQm04R3ZsMzJ5VVBSVGFacmkxaHdTRmg5WTdzWm5pVTZVU2ZhJCANCj4gKw0KPiArdGl0
bGU6IE1lZGlhVGVrIERpc3BsYXkgSW1hZ2UgUmVzaXplciAoUlNaKQ0KPiArDQo+ICttYWludGFp
bmVyczoNCj4gKyAgLSBBbmdlbG9HaW9hY2NoaW5vIERlbCBSZWdubyA8YW5nZWxvZ2lvYWNjaGlu
by5kZWxyZWdub0Bjb2xsYWJvcmEuY29tPg0KPiArDQo+ICtkZXNjcmlwdGlvbjoNCj4gKyAgVGhl
IE1lZGlhVGVrIERpc3BsYXkgSW1hZ2UgUmVzaXplciAoUlNaKSBpcyBhIGhpZ2ggZmlkZWxpdHkg
c2NhbGVyIGJsb2NrLA0KPiArICB3aXRoIGZpbHRlcnMgYW5kIHNpZ25hbCBlbmhhbmNlcnMsIHJl
c3BvbnNpYmxlIGZvciBwZXJmb3JtaW5nIGRvd25zY2FsaW5nDQo+ICsgIG9yIHVwc2NhbGluZyBv
ZiBhIGZyYW1lLg0KPiArDQo+ICtwcm9wZXJ0aWVzOg0KPiArICBjb21wYXRpYmxlOg0KPiArICAg
IGNvbnN0OiBtZWRpYXRlayxtdDgxOTYtZGlzcC1yc3oNCj4gKw0KPiArICByZWc6DQo+ICsgICAg
bWF4SXRlbXM6IDENCj4gKw0KPiArICBjbG9ja3M6DQo+ICsgICAgbWF4SXRlbXM6IDENCj4gKw0K
PiArICBwb3dlci1kb21haW5zOg0KPiArICAgIG1heEl0ZW1zOiAxDQo+ICsNCj4gKyAgcG9ydHM6
DQo+ICsgICAgJHJlZjogL3NjaGVtYXMvZ3JhcGgueWFtbCMvcHJvcGVydGllcy9wb3J0cw0KPiAr
DQo+ICsgICAgcHJvcGVydGllczoNCj4gKyAgICAgIHBvcnRAMDoNCj4gKyAgICAgICAgJHJlZjog
L3NjaGVtYXMvZ3JhcGgueWFtbCMvcHJvcGVydGllcy9wb3J0DQoNCkFkZCBkZXNjcmlwdGlvbi4N
Cg0KPiArDQo+ICsgICAgICBwb3J0QDE6DQo+ICsgICAgICAgICRyZWY6IC9zY2hlbWFzL2dyYXBo
LnlhbWwjL3Byb3BlcnRpZXMvcG9ydA0KPiArDQo+ICsgICAgcmVxdWlyZWQ6DQo+ICsgICAgICAt
IHBvcnRAMA0KPiArICAgICAgLSBwb3J0QDENCj4gKw0KPiArICB0cmlnZ2VyLXNvdXJjZXM6DQo+
ICsgICAgbWF4SXRlbXM6IDENCj4gKw0KPiArcmVxdWlyZWQ6DQo+ICsgIC0gY29tcGF0aWJsZQ0K
PiArICAtIHJlZw0KPiArICAtIGNsb2Nrcw0KPiArICAtIGNsb2NrLW5hbWVzDQoNCmNsb2NrLW5h
bWVzIGlzIHJlcXVpcmVkIGJ1dCBub3QgaW4gcHJvcGVydGllcy4NCg0KUmVnYXJkcywNCkNLDQoN
Cj4gKyAgLSBwb3J0cw0KPiArDQo+ICthZGRpdGlvbmFsUHJvcGVydGllczogZmFsc2UNCj4gKw0K
DQo=
