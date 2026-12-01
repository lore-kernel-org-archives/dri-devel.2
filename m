Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C0E7606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 03:19:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Y4VDs1Yn;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=AIHyfRID
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C08AF10E162;
	Tue,  1 Dec 2026 03:18:57 +0000 (UTC)
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F321D10E0D0
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 03:18:45 +0000 (UTC)
X-UUID: e77bc0aced3511f1a7aecdb2598be72c-20261201
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com;
 s=dk; 
 h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From;
 bh=0xT4LkiUzuiMHGaZJse8fOrVoSYiYM8QBeSotJcQ8Jg=; 
 b=Y4VDs1YndYQICS8S0J6jm8I252eiV3XfbmOfJz2LWj0ezcMwjJBh8vGUI6puFDRVqCixi4fghfc1q2Drspbjgn4xBXRIINF5S10Qtqw4rClY1sh0X6LNAq7fQZMMMB152mMPArWJ59tbqQ8JHypywYBkH1XJnZMmloe3YwUoa3M=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.21, REQID:95300b09-0786-48f2-880f-caefeea653e6, IP:0,
 U
 RL:12,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
 :release,TS:12
X-CID-META: VersionHash:b0318ac, CLOUDID:d05d0467-4b51-4c95-bb1b-80ac6aad9c96,
 B
 ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
 Content:0|15|50|99,EDM:-3,IP:nil,URL:99|11|97|83|106|80|1,File:130,RT:0,Bu
 lk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:
 0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULN
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: e77bc0aced3511f1a7aecdb2598be72c-20261201
Received: from mtkmbs11n2.mediatek.inc [(172.21.101.187)] by
 mailgw02.mediatek.com (envelope-from <ck.hu@mediatek.com>)
 (Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
 with ESMTP id 289742529; Tue, 01 Dec 2026 11:18:39 +0800
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 mtkmbs13n2.mediatek.inc (172.21.101.108) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 11:18:38 +0800
Received: from SG2PR04CU009.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 1 Dec 2026 11:18:38 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qA8O6zAAFWY7zevOoq2WKX6koVJp7/dxxAffq+Ji7AGdHGvB+mVT5IObAhQUW7zMOAdD85pc6mydnsxFjxhysYdLt77w7mrI7Y3azPmsMZVi1fb3ZagrYw+CAuDmtGm/gXWDsDsFf3btIoUW5PN0iO0teYreVbKLDQWw7lcJgfprWgPIsgxyzjZInkwSQv09JGGOJ/cbYjAESOPpKK535KLPs4sF+3CQeSQ0SntatgsuRcBJ29grMenom/J57Zj9McSYdZCeBcYG67K1zLsFSjDVL4ev8H5DJPTUv9coyuXmZELSWkkx8D+xHWKQavCwf1z+ErLdmWqmh5LPDEdDWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0xT4LkiUzuiMHGaZJse8fOrVoSYiYM8QBeSotJcQ8Jg=;
 b=he0g4a7HqQS9vcX/pJw1tWFEqUjSyHrV+nhrvj6iqnycdVV9k9IcfSqLsvsuhG6UHPVjtO+9WJgrtyP83o9CjRqJL+3WzPgJDY7FIFJ3Dq2PNKHMvKsmwhv26e7F8DFtsbZH0XnsRUCpNrmJQ+RXANguiRqpEUHCOXRAnHVPqQuhBi6UXSs4Q21Zpz+tjaKei/1eFtV6WYz530ZCFtmKAMzSxZdhsy/ukKtXXnT795ms1lKRwFbKvaoU9Wx8nJwuqZLVDYaZo5flxBQfxxGbbJEimdc+b1JSpX6QYx7empohLtroQw98vj4lVKrsHenwdbYFZS3rioVQrcLIiy42eQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0xT4LkiUzuiMHGaZJse8fOrVoSYiYM8QBeSotJcQ8Jg=;
 b=AIHyfRID09RsizqJoxKOSYMhmv1jmHx7xxYnLJfOEPhdhvHxWR8bEt43WFTvrX6RSeZCD3ugnrCnVIjNKjznOszVe1nT/A6Tlv69UQIMUhIZSFfVru85mXFUXEwebkALwnWxF7QExrdPPNueg0YbPdmO3W6DOy/KcINJj7G6aOQ=
Received: from KUYPR03MB9902.apcprd03.prod.outlook.com (2603:1096:d10:91::20)
 by KUZPR03MB10241.apcprd03.prod.outlook.com with HTTP via P2P;
 Tue, 1 Dec 2026 03:18:36 +0000
Received: from KUYPR03MB9902.apcprd03.prod.outlook.com
 ([fe80::9598:2e59:20dd:960b]) by KUYPR03MB9902.apcprd03.prod.outlook.com
 ([fe80::9598:2e59:20dd:960b%5]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 03:18:35 +0000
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
Subject: Re: [PATCH v2 32/46] dt-bindings: display: mediatek: Introduce MT8196
 extended DMA Engine
Thread-Topic: [PATCH v2 32/46] dt-bindings: display: mediatek: Introduce
 MT8196 extended DMA Engine
Thread-Index: AQHdE4ZpSCJkEnGpz0WWX5x9ZN2LubdIXj4A
Date: Tue, 1 Dec 2026 03:18:35 +0000
Message-ID: <f90c681b525bbd0af17ed0043f5c74c15f8cbe0f.camel@mediatek.com>
References: <20260714114414.184512-1-angelogioacchino.delregno@collabora.com>
 <20260714114414.184512-33-angelogioacchino.delregno@collabora.com>
In-Reply-To: <20260714114414.184512-33-angelogioacchino.delregno@collabora.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.52.3-0ubuntu1.1 
x-ms-traffictypediagnostic: KUYPR03MB9902:EE_|KUZPR03MB10241:EE_
x-ms-publictraffictype: Email
client-request-id: 66f11591-d75c-49a1-9323-cbe8fe1818e3
request-id: c2112ec3-c819-4ed8-ef8f-08df4f59c961
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|42112799006|376014|7416014|10067099003|56012099006|261026130827099003|261026121527099003|261026140227099003|261026135527099003|261028144727099003|261021121427099003|261021135927099003|261021133027099003|261021123027099003|261021130227099003|261022113327099003|261022115727099003|261022075727099003|261022105027099003|261102123227099003|261009223027099003|18002099003|22082099003|4143699003|11063799006|6133799003|4133799003|3023799007;
x-microsoft-antispam-message-info: apdCAgoya8AT05RR3FnDueFpmcbuiWNiN5MPJpoZ73vxVt9/Kv7zBoPSzoPJ0UUQBZB4alSM00cCdN20XKSct/khmOotaVtUm7Ek1Yo12mLF8hC/VsUkHa3OWvvHILhIqVgIBBWxhSboi2GBImjHsY9YpEFKGd3OhkiDgEQ8NU63QMtrlgctTI41H6HC+VBNe9T4xXCL9aP9cw/GzBs//N1ig7qjH00F/x0Mw6Swi7TCaC3OUIrOk8enAM40mj14O3xdFNJxDQeIbTpyp7HQMpbf4lwNqGGTASuqxorquvmORzDv23RnlhcgJcy/xshxZ5A8NYu396CXOjEbZAU0O7iE+MdvFa6sEYF7g9UUpXGykwD3SazvQjrAlu4G37JNTb/sf8wexm3S1XV6fz4EawtSLV79oAOqJBJhRrv695fdLK7crx3Q+9Ka78oaSLRj+I2TO4LJFk+o7uDpAzt23eOnVt9JJW0djLrNI+OfCXOIJc0cMJZp7ISaOtODpYn+LBB+5o5W7iEzmwmNob/6mRTm9ViHM4GmRdrXk6s6CmIHB+EpdDtiHjouFRG/Inv2+30SkJvpgHBxDvQhdAJhk/yZ1vwRfWUyo9PrBxBolBtYcO3le410/XOoqGaVpW3i
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(42112799006)(376014)(7416014)(10067099003)(56012099006)(261026130827099003)(261026121527099003)(261026140227099003)(261026135527099003)(261028144727099003)(261021121427099003)(261021135927099003)(261021133027099003)(261021123027099003)(261021130227099003)(261022113327099003)(261022115727099003)(261022075727099003)(261022105027099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(11063799006)(6133799003)(4133799003)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?T3BmUzljRXB4ZzUrQisvT1dVcEpOK3VaT2JIbDYxWmd3cDRseTZieFRoaFpR?=
 =?utf-8?B?QStYbUVaRm9oVU54UjRoUFN5VFliVDN3OVA1SHJ0ck1DdS9uNnFkSUh5aFVX?=
 =?utf-8?B?engvVlNHbmVJNTN4VWkxOGdPdGtWbjJkN2dJOXNpQmVLSm1vWjBlcnRiTlBm?=
 =?utf-8?B?Z01QSHU1TlZmZEpGb2FaT2xLTCtPS0ZadWtZVVZuRlBMNkZRTlRKQXlHY3ZS?=
 =?utf-8?B?bEgrOXh2em1LblRrL0F6RUNtYkhDOVJSaEFlOWFDSDliN1ZZVXZMbTFqWkk0?=
 =?utf-8?B?OEx4cVQzQ1RiWm1XNTREMkJoYjQxelNGMWpraFh4SFRhYkVjOWJCekxVTnJE?=
 =?utf-8?B?RktzRnlKYkQvemE4Q2NObDV1STNVd2x4SSt4Z0FXdUlDbUZXbzZTQ3lMdXQw?=
 =?utf-8?B?dEZwS0twWFpERnQvMlF5bzBtUm1MZUcvaVRZSEZHaWF1UnM2RE9GWXRHc2sw?=
 =?utf-8?B?ek9lZ09ta0c3cXVoN1JtZ1NFQTVtOStBTzZ4T2w5TXp6RlpHSFZUV2djRUNP?=
 =?utf-8?B?b1JCQWkvSFNkK1I1NEZwb3dOTmZ0ek9OZHlycmwyUW1Hck1GZ0VzTHJvdFlN?=
 =?utf-8?B?bHBXTUxRdC9DZXM4emZibUFFdlVEZGNOeGZjd1U3TTZUbE1mUDFSMlRhbVZ2?=
 =?utf-8?B?d2ZMdHBDMEdOb3ExTXRnVm1jSktBcHBPQVdKVEU0SGZLTXEzeS9pYjYwOFU3?=
 =?utf-8?B?bjV3Q1lBZUFLaVJKcWtDYk5SdTg4aXFwT2FUUTFaTzRaV0RtazBlQUYvYnlV?=
 =?utf-8?B?K3JxQ2NtTjk5OVVYeGVSM3RISDhpRkZWaFloT1g4Z2lsTXlBLy9ENmdZQ2NV?=
 =?utf-8?B?c2liam5GU3dPbXJaQ25KS2JMOEgvY1NHSFZjYmczQ0tlNVY1T0pJTlBiRVhT?=
 =?utf-8?B?U3d5c1RoN2tVWTBkaVVEL3FFYXZNOE5ZM2JIcVZmYlFpa25OVzZkN1NnN2tB?=
 =?utf-8?B?bUw0UHZocVAwdDBsK2NDSmp1aGNjV2JScDQrU1dCM3JmdmptaDZXemFrZncz?=
 =?utf-8?B?ZFJ5N0tsdlNjTXNBK293czl4bFExS0VlTVBacXJwTnZWTHBPazY1emF4TGFo?=
 =?utf-8?B?L0lLWnY3ZEMwVjVaT0dBL3VVbjFBcGhTeFZvcFowOVh2TFFuRFRkaXA0Vzh3?=
 =?utf-8?B?bnJpMDQ4SEx0TURvS2xtTUo4WXVCVkcrTkpqWHpkbVBPYVRtNjZGQTM3ZHJo?=
 =?utf-8?B?R1VUeWNRejJLdHNYWkczTUd1RGZmejI0OUdIRkV0RWRDUGY2MkRQbmd2K1F6?=
 =?utf-8?B?MDFLL3FRcUM1SEtvdVBoSHQwTk1XMGROYVZnUjQvL0ZIWTlMeWtYajVHcFNS?=
 =?utf-8?B?M04xbXJVSEtDRWs5N3p1NW5USHAzS3RidmRHS0FCcXpUVTA3dEorelZGdS9Z?=
 =?utf-8?B?blJYYWNJdGNCQlJ1a0Z5VjZZOWFXaThLR0NvN24vNHVGbEdjdDhKWHBRaW1S?=
 =?utf-8?B?SGsyMklrRlBxTEo0WkxoUDlRenFRUWU4QzlEVDhJc0Jqa2Z4WmozakppVFgy?=
 =?utf-8?B?V3orRWdJVkVrVHNSaW5EUHBJSDRZUHJHOFp0aHFyT1FNNWl1NUxDT3NLTVg1?=
 =?utf-8?B?TnVwaDRYSytNUGhxYjJJVDVqWnlISExzNWdYSXlNN1h1dGVzMW5MZE9CQ1dF?=
 =?utf-8?B?S05EZmk5dWMxdE9vKzAyWlA0OStnRzhUalAvZGZ2Vk5PVGdZR3dSUG5rWGRx?=
 =?utf-8?B?eEprQStqQnFGTmxWMFBLMVlxK1VRZlRFbmJabnlXditWWUlmNEV5NmJBSTRh?=
 =?utf-8?B?UVZRb0lmMUxwYjdsd2pCOUVsUE02Q0RJR3l6SjZQTitXOWJNV005V09VaEYv?=
 =?utf-8?B?N0UrRW00WXNZSDNkblJJMHQ0TDNabUx5K2htSGZUVVB5MXVEUkNsVEpSVXZC?=
 =?utf-8?B?UTFnMlp2T0pEeEFKTmpsMnlNSm9GZFdnei91NURZMkZ0cm5WWGloT0xrd0pE?=
 =?utf-8?B?VFZkcDdKVG5TM0RXMVBKbnUxb2ZrQXdkVjJYRDdqaWViOWE0VnQ2d1kyb0lx?=
 =?utf-8?B?Y2tjRWdscXZQbW5DQThDWHg3SFBBa3ZJQUxFU2FWb0xWNnJJaHRXWUN4dHlZ?=
 =?utf-8?B?Q0w5L3BmVmI2Q2NjWnJ1NWtEWGI3QXRPKzJHVG8xOC83eDVuTWkvaWdnbmJ4?=
 =?utf-8?B?ZEJnTFV6TWZaQnNPc2RpdFp0dExtdVoyR2xXWHZRSlFWT2UrZ1lFQmdBT3py?=
 =?utf-8?B?Tkh4L1FGNTBuNHBkS1JmUFI4SERPYzhBMzFwQkNoZVgreGNRNzc5aE5rZU56?=
 =?utf-8?B?T0ZGdHl2SDRPNWVoRHZEYUNLY3ZjZkV0Nkg0QTlYaXM3cHd2LzVBWVpHN0la?=
 =?utf-8?B?ekJGdkRSRkR1SjNRWHFFOWUrdXV3ZE5QazY2NXFBa3Boc1hKMWJhZz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <2650EF620F5A874B9C15FB3AEC36F363@apcprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: BGrocQu8TsOQPgOSaycgmhyfGE3kpw0u7P7JRtD7Kgyk4QCWqBarsilcKD/3SnNpddnJvZPMKNAu4A+t4BnVP4LV4BrnTGcWZQFk/YtG3rz0dg35E4OXBRAJicjV2221yGY6n7f/3+WPQKJKEROHd7o26U4nSHq+BzjUFgZb2ak6I9f3ZU9tsq2BUV41zQXgTPFtYHe5mlTIuAzudOsdYwk7ntBIjUJ8fPaflEaghKJLm2I0DYtIX/RgxJke/20ezA0GUtLBdf+Un38qTMSNe431ySha6x9sZvzFnEZuMGlUChBMFkF/j1rUJlVmS2gxeN0LQuoEONG4ypQ3vOA6Aw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: KUYPR03MB9902.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c2112ec3-c819-4ed8-ef8f-08df4f59c961
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 03:18:35.8860 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: JgiVtOFM/qpgbRB3YSyRxIidbEeNpNNvBgzOcmtKlUNN3AxODpZ7gWLxA+W0oh91UlCUKPUaR7CwqTLTrwjKLQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUZPR03MB10241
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
ZWdubyB3cm90ZToNCj4gQWRkIGRvY3VtZW50YXRpb24gZm9yIHRoZSBleHRlbmRlZCBETUEgRW5n
aW5lIChleERNQSkgSVAgZm91bmQgaW4NCj4gdGhlIG5ld2VyIGdlbmVyYXRpb24gU29DcyBsaWtl
IE1UODE5NiwgTVQ4ODk0LCBNVDY5OTEsIGFuZCB0aGVpcg0KPiB2YXJpYW50cy4NCj4gDQo+IFNp
Z25lZC1vZmYtYnk6IEFuZ2Vsb0dpb2FjY2hpbm8gRGVsIFJlZ25vIDxhbmdlbG9naW9hY2NoaW5v
LmRlbHJlZ25vQGNvbGxhYm9yYS5jb20+DQo+IC0tLQ0KPiAgLi4uL21lZGlhdGVrL21lZGlhdGVr
LG10ODE5Ni1leGRtYS55YW1sICAgICAgIHwgMTA0ICsrKysrKysrKysrKysrKysrKw0KPiAgMSBm
aWxlIGNoYW5nZWQsIDEwNCBpbnNlcnRpb25zKCspDQo+ICBjcmVhdGUgbW9kZSAxMDA2NDQgRG9j
dW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2Rpc3BsYXkvbWVkaWF0ZWsvbWVkaWF0ZWss
bXQ4MTk2LWV4ZG1hLnlhbWwNCj4gDQo+IGRpZmYgLS1naXQgYS9Eb2N1bWVudGF0aW9uL2Rldmlj
ZXRyZWUvYmluZGluZ3MvZGlzcGxheS9tZWRpYXRlay9tZWRpYXRlayxtdDgxOTYtZXhkbWEueWFt
bCBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9kaXNwbGF5L21lZGlhdGVrL21l
ZGlhdGVrLG10ODE5Ni1leGRtYS55YW1sDQo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0DQo+IGluZGV4
IDAwMDAwMDAwMDAwMC4uZDU2YmNkMmYyYjJlDQo+IC0tLSAvZGV2L251bGwNCj4gKysrIGIvRG9j
dW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2Rpc3BsYXkvbWVkaWF0ZWsvbWVkaWF0ZWss
bXQ4MTk2LWV4ZG1hLnlhbWwNCj4gQEAgLTAsMCArMSwxMDQgQEANCj4gKyMgU1BEWC1MaWNlbnNl
LUlkZW50aWZpZXI6IChHUEwtMi4wLW9ubHkgT1IgQlNELTItQ2xhdXNlKQ0KPiArJVlBTUwgMS4y
DQo+ICstLS0NCj4gKyRpZDogaHR0cHM6Ly91cmxkZWZlbnNlLmNvbS92My9fX2h0dHA6Ly9kZXZp
Y2V0cmVlLm9yZy9zY2hlbWFzL2Rpc3BsYXkvbWVkaWF0ZWsvbWVkaWF0ZWssbXQ4MTk2LWV4ZG1h
LnlhbWwqX187SXchIUNUUk5LQTl3TWcwQVJidyFncnVuQk9nanpoZmxrWXoxV0Z0S2VDRHB5UVd6
Wk1NQldsTDhydHdUUERNWWJDa3BPUjNMZjJSQmdFeFZvY1AyVHZfNW91NElXcUpGbVBQYkZmSnNI
bnRab3hrbSQgDQo+ICskc2NoZW1hOiBodHRwczovL3VybGRlZmVuc2UuY29tL3YzL19faHR0cDov
L2RldmljZXRyZWUub3JnL21ldGEtc2NoZW1hcy9jb3JlLnlhbWwqX187SXchIUNUUk5LQTl3TWcw
QVJidyFncnVuQk9nanpoZmxrWXoxV0Z0S2VDRHB5UVd6Wk1NQldsTDhydHdUUERNWWJDa3BPUjNM
ZjJSQmdFeFZvY1AyVHZfNW91NElXcUpGbVBQYkZmSnNIcUNvRVJjVSQgDQo+ICsNCj4gK3RpdGxl
OiBNZWRpYVRlayBEaXNwbGF5IE92ZXJsYXkgZXh0ZW5kZWQgRE1BIChleERNQSkgRW5naW5lDQo+
ICsNCj4gK21haW50YWluZXJzOg0KPiArICAtIEFuZ2Vsb0dpb2FjY2hpbm8gRGVsIFJlZ25vIDxh
bmdlbG9naW9hY2NoaW5vLmRlbHJlZ25vQGNvbGxhYm9yYS5jb20+DQo+ICsNCj4gK2Rlc2NyaXB0
aW9uOg0KPiArICBUaGUgTWVkaWFUZWsgRGlzcGxheSBPdmVybGF5IGV4dGVuZGVkIERNQSAoZXhE
TUEpIEVuZ2luZSBoYXJkd2FyZSBpcyB1c2VkDQo+ICsgIHRvIGNvbmZpZ3VyZSB0aGUgRGlzcGxh
eSBDb250cm9sbGVyIHRvIHJlYWQgdGhlIGRhdGEgZnJvbSBEUkFNIHRvIHBlcmZvcm0NCj4gKyAg
bGF5ZXIgb3ZlcmxheWluZy4NCj4gKyAgVGhpcyBoYXJkd2FyZSBhbHNvIGluY2x1ZGVzIGNvbG9y
IGNvbnZlcnNpb24gZnVuY3Rpb25zIHRvIG91dHB1dCBwaXhlbHMNCj4gKyAgcHJvY2Vzc2VkIGlu
dG8gYSBjb25zaXN0ZW50IGNvbG9yIGRvbWFpbi4NCj4gKw0KPiArcHJvcGVydGllczoNCj4gKyAg
Y29tcGF0aWJsZToNCj4gKyAgICBjb25zdDogbWVkaWF0ZWssbXQ4MTk2LWRpc3AtZXhkbWENCj4g
Kw0KPiArICByZWc6DQo+ICsgICAgbWF4SXRlbXM6IDENCj4gKw0KPiArICAiI2RtYS1jZWxscyI6
DQo+ICsgICAgbWF4SXRlbXM6IDENCg0KVGhpcyBkZXZpY2UgaGFzIG5vIGlvbW11cz8NCg0KPiAr
DQo+ICsgIGNsb2NrczoNCj4gKyAgICBtYXhJdGVtczogMQ0KPiArDQo+ICsgIHBvd2VyLWRvbWFp
bnM6DQo+ICsgICAgbWF4SXRlbXM6IDENCj4gKw0KPiArICBwb3J0czoNCj4gKyAgICAkcmVmOiAv
c2NoZW1hcy9ncmFwaC55YW1sIy9wcm9wZXJ0aWVzL3BvcnRzDQo+ICsNCj4gKyAgICBwcm9wZXJ0
aWVzOg0KPiArICAgICAgcG9ydEAwOg0KPiArICAgICAgICAkcmVmOiAvc2NoZW1hcy9ncmFwaC55
YW1sIy9wcm9wZXJ0aWVzL3BvcnQNCg0KQWRkIGRlc2NyaXB0aW9uLg0KDQo+ICsNCj4gKyAgICAg
IHBvcnRAMToNCj4gKyAgICAgICAgJHJlZjogL3NjaGVtYXMvZ3JhcGgueWFtbCMvcHJvcGVydGll
cy9wb3J0DQo+ICsNCj4gKyAgICByZXF1aXJlZDoNCj4gKyAgICAgIC0gcG9ydEAwDQo+ICsgICAg
ICAtIHBvcnRAMQ0KPiArDQo+ICsgIHRyaWdnZXItc291cmNlczoNCj4gKyAgICBtYXhJdGVtczog
MQ0KPiArDQo+ICtyZXF1aXJlZDoNCj4gKyAgLSBjb21wYXRpYmxlDQo+ICsgIC0gcmVnDQo+ICsg
IC0gIiNkbWEtY2VsbHMiDQo+ICsgIC0gY2xvY2tzDQo+ICsgIC0gY2xvY2stbmFtZXMNCg0KRHJv
cCB0aGlzLg0KDQpSZWdhcmRzLA0KQ0sNCg0KDQo+ICsgIC0gcG9ydHMNCj4gKw0KPiArYWRkaXRp
b25hbFByb3BlcnRpZXM6IGZhbHNlDQo+ICsNCj4gDQoNCg==
