Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D2B606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 06:28:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=kLkz4aGH;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=BBlm/qp8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D649E10E15A;
	Mon, 14 Dec 2026 06:27:59 +0000 (UTC)
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E78B10E15A
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 06:27:48 +0000 (UTC)
X-UUID: 77dda204f78711f1b9cf3d4034dccee2-20261214
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com;
 s=dk; 
 h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From;
 bh=zo2yLWiTnsBUjQ/rjFrMIMNyZa3Cr6+NxkENCJyD6Mk=; 
 b=kLkz4aGH1cy/z749cFQzTQDxOFfJNJUNO1F/ZCIWJedO2zcWi09AkEQ9gQdUtx5SHKfihdTjpasdJjofpOE/JHOLPNU2YaMUjBhQp1Rp5K3hv9su+Es4CV+xcJIRAH1Xj965jQMObHH3O72iZrS8nlTu30Jjw4VMoeVzaQ3kk/0=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22, REQID:e9eec2f2-31f7-4232-a8a1-3dca7a36c686, IP:0,
 U
 RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
 release,TS:0
X-CID-META: VersionHash:d36851b, CLOUDID:bbe1c665-4590-48ff-b272-d50ba242e6dc,
 B
 ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|160|836|865|888|898,TC
 :-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,
 QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0
 ,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 77dda204f78711f1b9cf3d4034dccee2-20261214
Received: from mtkmbs09n1.mediatek.inc [(172.21.101.35)] by
 mailgw01.mediatek.com (envelope-from <ck.hu@mediatek.com>)
 (Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
 with ESMTP id 1663118963; Mon, 14 Dec 2026 14:27:42 +0800
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 MTKMBS09N1.mediatek.inc (172.21.101.35) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 14 Dec 2026 14:27:41 +0800
Received: from SI4PR04CU002.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Mon, 14 Dec 2026 14:27:41 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FqMpEyXnqyKiq1pvlAHGPR8Y79D4DsU4dkDL6e4g3bMOY1FOJBKrUQpp5e4WFBWM3QFU4uyMsl9OnUyjUaCz307IwypWNiGQgEjAD7oT+A37nbZaVvZnlgbvMMuPRF9zMN58o+MW7XrKsd1WlpoCYbTqmkT418UTSkMdttZsOhufGjULWFEK+x+va98sg4kiUuu4CTiTqtgodGz9clen7lzcolnAkmmmKvRKzZTxLqm9WrYWHPR6Vm4GUkjnq2nSJY7W4r1i8NezGHssGpR+jrXRGj7sLCVpYOY49tO9OKDj9YMXpA9aNTTU/tmCuTGRmmeVIJIjTdY8SV/q+SHKsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zo2yLWiTnsBUjQ/rjFrMIMNyZa3Cr6+NxkENCJyD6Mk=;
 b=oxL+bzjrjzGs7f/NlymL+ltWBFJr6gqFYYuGD16JtzntE3T/ERyJEBouzPHg032+WR+onbC7oy1ezeKvKhCpYiimmFGP1LmND6aQN80qvicGbQgNb79SmuChEWRv5kMWAiUjdPeSnyc9ZfcU50Bk/BYsDijcn0zEVCOHiwLt4HLsEIh98ebfw9MG3eAq1GduYAhqIhC5vbWyaUQ+FS+TNsRhhkZJ9Tfb248UrpZ2zsXJnCBpXNYAQnx5GQ8SyawodNVAmU3/yrvzjvevAJ3KMEMcXFrA6wcNpNNtw8731VrZOfnwHEApZt9KVvAPWf8GzOCsrAYUrXyYZWLb7KBqow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zo2yLWiTnsBUjQ/rjFrMIMNyZa3Cr6+NxkENCJyD6Mk=;
 b=BBlm/qp8H2yXjtPqIIkb4fS3m0KVyh8IGT6nctKKHwA//5lIaPCkE+wNv0D09bHkZRrtNb3CcLsY/BeK+oQ7wpWNek13H2yoC91Rr3ddGU5C78nx0VwzN3MDJKtxMIgMUB1yn5UzskuuwZ5Kl4M2b3ozQWmcc7pTj342Cq74oN0=
Received: from KUYPR03MB9902.apcprd03.prod.outlook.com (2603:1096:d10:91::20)
 by TYZPR03MB7895.apcprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 06:27:38 +0000
Received: from KUYPR03MB9902.apcprd03.prod.outlook.com
 ([fe80::9598:2e59:20dd:960b]) by KUYPR03MB9902.apcprd03.prod.outlook.com
 ([fe80::9598:2e59:20dd:960b%3]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 06:27:38 +0000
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
Subject: Re: [PATCH v2 43/46] drm/mediatek: Add Two-Dimension Sharpness
 Processor (TDSHP) driver
Thread-Topic: [PATCH v2 43/46] drm/mediatek: Add Two-Dimension Sharpness
 Processor (TDSHP) driver
Thread-Index: AQHdE4Z2ksyPftkagUqypyghuR+Ti7ddAV+A
Date: Mon, 14 Dec 2026 06:27:38 +0000
Message-ID: <74f73673e34027129d492f4e20e9c34448820789.camel@mediatek.com>
References: <20260714114414.184512-1-angelogioacchino.delregno@collabora.com>
 <20260714114414.184512-44-angelogioacchino.delregno@collabora.com>
In-Reply-To: <20260714114414.184512-44-angelogioacchino.delregno@collabora.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.52.3-0ubuntu1.1 
x-ms-traffictypediagnostic: KUYPR03MB9902:EE_|TYZPR03MB7895:EE_
x-ms-publictraffictype: Email
client-request-id: 63cb7120-a1bc-47f4-b6c9-6385bbdffcd7
request-id: 2a457788-cbdd-4310-4920-08df59ab594f
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|42112799006|366016|1800799024|7416014|376014|56012099006|5023799004|11063799006|4143699003|261009221727099003|261009221227099003|261009220027099003|261009223327099003|261009223027099003|6133799003|3023799007|18002099003|22082099003|261022075727099003|261028144727099003|261102123227099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261022115727099003|10067099003;
x-microsoft-antispam-message-info: CPjUIGH/W2RTfbTlgFOENjNOyJtQRXHGrprqIkOo/NzMBp1T/BbNOCSa7sJh0Eg0P7HBMFizx0MD8nQaqRTpjn46gzonzy0cm96RBcUS9Uc3iPhKuhbzJ8XPyI6976Tu0lsifTAuXElYQFFQCHFq5De2YTNezliFrmexdlIPBNmlE7yQr4voCTq7LNj1aB1oMAixmkH2AHzkq1OoyzPecJOI5qzjcZZpl5pBtAuIDvdcT7eRgNxzVCc2Xo04b16iICWvIZ8dbPc4VePnXdkYSyzeU9uorJEmbuBFdM8CLNwOeNZvRPdNgH4ZghQuz5+t5kysU/brTI+6ihWzNI5k5VXnMzSRQmA+L3gaVRy/cvEDh7iD2ZkYq/P/k9NPic2wE/HoEyeeF+VQtSlP8kN1zfvLPFdGoNUecfGAVXMjGzvCkj/bJ8L9Ey+XbdDoq0w9EE5QrbOEMuRHX5CDIhXPym8GMwZKZpR6pibO87CyLyu7Kj1nppmMq56SQkUHT2+SURrW0JOIz6GEUwNqjIebbhGzrWvpk0VyeClnGTOY8oFIiIL81zjQKt8wmiiDljhJSx1j62nlTRRzTibFv6ONRDlRTn4U12ohUGFRV7hyMSv26/P79/Q4nZVIQHdpI+LrOpo0by7o/hpZm7z3KOb8WBpud5C3yFq56P1+wuFGBZQ=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(42112799006)(366016)(1800799024)(7416014)(376014)(56012099006)(5023799004)(11063799006)(4143699003)(261009221727099003)(261009221227099003)(261009220027099003)(261009223327099003)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261022075727099003)(261028144727099003)(261102123227099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022115727099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?TDNJMm5XclZKVGJTdWp1OFV2aHZEZy92bGlUSCt4NS9lQ084SnY0dHpUZllK?=
 =?utf-8?B?UHJQOXdVUGMvSEhPajY4QWVGY29GK1NSWWhFYjExbEdmNzFyRHR0aVV2d0dk?=
 =?utf-8?B?N29Wc2IrVzlQNE5kNGxkdUhuRGRyMEQ5MmthUEdMMVY2OUllajAwY29qQ2hD?=
 =?utf-8?B?LzladW9LdWNlNzJXMXByOVpBcTMvc3c1TjA5RkhRbEQ4cXV3K3g1eThmUU9P?=
 =?utf-8?B?MUJFR1g5bHlpbmZYbzVVNFRUc1B4dEphUVJieHNDZVVyamhHVE5kWXpZczFq?=
 =?utf-8?B?UmFKa1IxOHdidFpKZG1LM2h4TWdNbmJvQXpHdWVRaXA4Z2hJbnc3RFpxeFpo?=
 =?utf-8?B?K2ZTdHhpR01pR1ZMd1lVQTIwN0FqNWRhYktldDFNWWpnakRXMFIzMkVLaVNS?=
 =?utf-8?B?bHFjVlRteDA5VXJjZFdtSytxMjdxZDd5Tm1ZbHRZOTFGUFRGb0JhVzMxRzRy?=
 =?utf-8?B?L3RaZnB2YUdCUllIRjJQZlBJMnNtRlZWNDFXTGhaS3NWVytHYzlDaTVpTXRH?=
 =?utf-8?B?dHowVXYrT1pvN1MrRWlrRlNOUVQwU3dIZ2VpSkl4ZjAyc1BqajloYkQ4Yi9l?=
 =?utf-8?B?QS9QN2tJTHRYSi9LZG1HQzZYLzVXeUNzS3lYUkFHdVYxM1lkM1B2bE9xbm80?=
 =?utf-8?B?cGxVT0ZnblhQN3R4dVZ6MHo1YkNkeWc0VUdkU2V1Nnh5VTl5WmJVaW5KUG1m?=
 =?utf-8?B?WkRTcFpaUDFERXVpbzErOEZ5ai81SnI5RUVqMlZ3YUhERFhQOG1nZEk2dHVK?=
 =?utf-8?B?R3ZqczkxeXYwc0QrNHlDcnBaWUdpVmFvOHpicmlOdlRyTjR6emtDa2ZzRDJ5?=
 =?utf-8?B?SUFsYkNFVnV6K1NKNDBvd2dIK1J5Q2pmK21mRlRGMGVuSVBhMmNVRElBaTlJ?=
 =?utf-8?B?UEhRMG9VQmthVVBORFRac2Jic3o3cmhIMjd0NlJTemg4Qmc0NFNqSUNhSEJ6?=
 =?utf-8?B?SmlrLzVtZTVCU0x2RFV5ZlM5REVPK3htSXhKRnZYOWFyamhBZ09ZVms3cnJ1?=
 =?utf-8?B?RVZLQTFxMmFnUi81ai8zOXErVXJRMWVxQ3A5cGZFcytCWllxZVV4cWVzT09M?=
 =?utf-8?B?Z0NZYlYrNDJYdVltVmwwSTRFa3ByL3gyN1E3MEROODJmQVNweE9Zcmo0dGsy?=
 =?utf-8?B?VGhzQ1BlUnhxZldmeTloaW94VmRCNHpzWFRjSy9LUlFUcjJ3Q3B0bWsxU1U3?=
 =?utf-8?B?MElWOUtVRURVTlhIQXcxcHJYOThTRUlaazJQUURoTVhmMkFXUWRWV1oyZGxu?=
 =?utf-8?B?cHNkVXFPYXZxM3J5REFlamUrNHVrUTFEMXh1VXBMNzdEc1BJM2VHWFJHUEFV?=
 =?utf-8?B?UXluOHpSemZqcTNWTWVJWGtnM25mZloxa1B3WEpJQWNQQ0lzejFYVFpQVVhu?=
 =?utf-8?B?cnNYTkVYcC9rZjQwalpHWU53TnZUSUZtbXhEaElqUmZHeGNxQ1J0aG43UVlQ?=
 =?utf-8?B?T0JoUWg2eVpxSUUxcWFwZVpVVFBqYWFzekxPS0w4U3J6Z2wzcGZ4bk1vb3pD?=
 =?utf-8?B?RnFVZGhkVlpvZ1d4WXVUZGlPczcvVE5sejZPVWs3V0RiSTNMYjh5T1V5V2oz?=
 =?utf-8?B?OGNURUt1bktQRm55WXVESTJ1VW1Ddkh3N1NFN2MvT1JPN0kxQXE3VTk3UGdC?=
 =?utf-8?B?aFMyT1NXbEQxL0JabjdzWFlnR3NVN0ljL05obFNabXYxZ1hQcWNmWDNVMlhG?=
 =?utf-8?B?MjlMTC9LV2ZEbzV5aUI2RXJCL0xteFpPWUlTSDBjb1QveElsejFWZVFaaHl4?=
 =?utf-8?B?Y3BKQ2o4QlFvMjhpTkJheHE3UjVEZkh3L3RkR2xKdVpzOEU2ajVvRUs5U3Zz?=
 =?utf-8?B?c1ppcXpVWkladUVJendzaUpRVDdLcVc3bWRhWTZQMll1Nml6VkdYUVUvQ0p3?=
 =?utf-8?B?SE5oUXZ0ZldzYmNWUVVNQmFvWjVNTU9rZC80d0UrZW14SjdGV0d2REFEUXZO?=
 =?utf-8?B?Q2dqODc0clVPRFdVNnFDRE1sbGYvVVByU3BabHpUYSsvN1hlb1dzNzV1K0NR?=
 =?utf-8?B?Qzdudld3elM2bmxnUVFXMVdWRzcycFFEVXE4V2p3VytRZUNWbW1hUGM0T0lG?=
 =?utf-8?B?VkZTQUpWakV0TkVHZGVFTUJQOGJQWURIWXNkVXNReUVqcWErclJmNkd4VmM2?=
 =?utf-8?B?NEt2ek5FYUtMUUY2U0pBWVd2UnA2ckJ0SlhmTWJlcFUzUjZkSVdwQjU5Z3Y3?=
 =?utf-8?B?L252UW9yeFdjZGxzTEFWNzgzUTRJNGx6M0Jhb0drdVM4bENReFBzc0JvazZh?=
 =?utf-8?B?VzVlY2Y5bTZOWVQwcjd5YjlEeDBQMGZJRkVSazRBTzErNnpVYXNsKzBxUi85?=
 =?utf-8?B?VG1FZmNIc0RpSUhObXJMU3ErM05maHlGVjdpTmQxOWxiRndpb3haZz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <12B8F6116F0BE2488617AE7663EF5BDF@apcprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: RKimumMUA5yNYkrT0zUk5+esG6T3PxW1qfZA46CVV8ijS72HRQElx0167tja8CPU/SorBlLyAtME8EVenpO7VGcIijRZwOSEH02f/4S5ovJDWoLUyaVBu9SCnHteWDeYS4J28/594lu1hXX7EgMCM72vltLSk7aHmV9bqJLzWPgl2gTeiPMh79sDkMUz59EOSSVLHJmtB6YWrGEI3OgnE910eeuaAIwqsEpNWQG30V7n1Ug2gZO8qVQGrE89H5or/8y50Znz1D14FH2yBxcnkjb1lqpKKNjBh92YVxJur8PP7M5b36o043/PXmapBpHUTCSLsWGn9CUXUcKq3QzKJA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: KUYPR03MB9902.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a457788-cbdd-4310-4920-08df59ab594f
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 06:27:38.1833 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: UfwO4Wq7VOQr5bXoJkHfK5ZA4XheT97GuMZuC6bNfBLWJTuLh0M22jpKJq9/9vCXCD/+406V9+r+G69nOtwO3Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR03MB7895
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
ZWdubyB3cm90ZToNCj4gVGhlIE1lZGlhVGVrIDJEIFNoYXJwbmVzcyBQcm9jZXNzb3IgKFREU0hQ
KSBpcyByZXNwb25zaWJsZSBmb3INCj4gcGVyZm9ybWluZyBpbWFnZSBzaGFycG5lc3MgYWRqdXN0
bWVudHMvZW5oYW5jZW1lbnRzIGluIGEgZGlzcGxheQ0KPiBwaXBlbGluZS4NCj4gDQo+IEV2ZW4g
dGhvdWdoIHRoaXMgaGFyZHdhcmUgYmxvY2sgc3VwcG9ydHMgYWRqdXN0aW5nIHRoZSBsdW1hIGFu
ZA0KPiBjb250b3VyIDJEIGhpc3RvZ3JhbXMsIGZyZXF1ZW5jeSB3ZWlnaHRpbmcsIGx1bWEtY2hy
b21hIGdhaW4gYW5kDQo+IG90aGVycywgdGhpcyBvbmx5IGludHJvZHVjZXMgYSBiYXNpYyBjb25m
aWd1cmF0aW9uIHdoaWNoIGFsbG93cw0KPiB0byBieXBhc3MgVERTSFAgcHJvY2Vzc2luZyBpbiBh
biBlZmZvcnQgdG8gZm9yd2FyZCB0aGUgZGF0YSBmcm9tDQo+IHRoaXMgYmxvY2sgdG8gb3RoZXJz
Lg0KPiANCj4gVGhhdCBpcyBuZWNlc3NhcnkgYmVjYXVzZSBzb21lIGNvbXBvbmVudHMgY2Fubm90
IGJlIGNvbm5lY3RlZA0KPiBkaXJlY3RseSBpbiBzcGVjaWZpYyBwaXBlbGluZXM7IGZvciBleGFt
cGxlLCBpbiBNVDgxOTYvTVQ2OTkxDQo+IHBpcGVsaW5lcywgd2hlbiBEaXNwbGF5IFJlc2l6ZXIg
KFJTWikgYW5kIENvbG9yIENvcnJlY3Rpb24gKENDT1JSKQ0KPiBjb21wb25lbnRzIGFyZSByZXF1
aXJlZCwgaXQgaXMgbmVjZXNzYXJ5IHRvIHBhc3MgdGhyb3VnaCBURFNIUCBhcw0KPiBkaXJlY3Qg
Y29ubmVjdGlvbiBiZXR3ZWVuIFJTWiBhbmQgQ0NPUlIgaXMgbm90IHBvc3NpYmxlIGR1ZSB0byBI
Vw0KPiBsaW1pdGF0aW9ucy4NCj4gDQo+IFNpZ25lZC1vZmYtYnk6IEFuZ2Vsb0dpb2FjY2hpbm8g
RGVsIFJlZ25vIDxhbmdlbG9naW9hY2NoaW5vLmRlbHJlZ25vQGNvbGxhYm9yYS5jb20+DQo+IC0t
LQ0KDQpbc25pcF0NCg0KPiAtLS0gL2Rldi9udWxsDQo+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9t
ZWRpYXRlay9tdGtfZGlzcF90ZHNocC5jDQo+IEBAIC0wLDAgKzEsMTY3IEBADQo+ICsvLyBTUERY
LUxpY2Vuc2UtSWRlbnRpZmllcjogR1BMLTIuMC1vbmx5DQo+ICsvKg0KPiArICogTWVkaWFUZWsg
VHdvLURpbWVuc2lvbiBTaGFycG5lc3MgUHJvY2Vzc29yIChURFNIUCkNCj4gKyAqDQo+ICsgKiBD
b3B5cmlnaHQgKGMpIDIwMjUgTWVkaWFUZWsgSW5jLg0KPiArICogQ29weXJpZ2h0IChjKSAyMDI2
IENvbGxhYm9yYSBMdGQuDQo+ICsgKiAgICAgICAgICAgICAgICAgICAgQW5nZWxvR2lvYWNjaGlu
byBEZWwgUmVnbm8gPGFuZ2Vsb2dpb2FjY2hpbm8uZGVscmVnbm9AY29sbGFib3JhLmNvbT4NCj4g
KyAqLw0KPiArDQo+ICsjaW5jbHVkZSA8bGludXgvY2xrLmg+DQo+ICsjaW5jbHVkZSA8bGludXgv
Y29tcG9uZW50Lmg+DQo+ICsjaW5jbHVkZSA8bGludXgvbW9kdWxlLmg+DQo+ICsjaW5jbHVkZSA8
bGludXgvb2ZfZGV2aWNlLmg+DQo+ICsjaW5jbHVkZSA8bGludXgvb2ZfcGxhdGZvcm0uaD4NCj4g
KyNpbmNsdWRlIDxsaW51eC9wbGF0Zm9ybV9kZXZpY2UuaD4NCj4gKyNpbmNsdWRlIDxsaW51eC9w
bV9ydW50aW1lLmg+DQo+ICsjaW5jbHVkZSA8bGludXgvc29jL21lZGlhdGVrL210ay1jbWRxLmg+
DQo+ICsNCj4gKyNpbmNsdWRlICJtdGtfZGlzcF9kcnYuaCINCj4gKyNpbmNsdWRlICJtdGtfZGlz
cF9vdmwuaCINCg0KVXNlbGVzcywgZHJvcCBpdC4NCg0KPiArI2luY2x1ZGUgIm10a19kcm1fZHJ2
LmgiDQo+ICsNCj4gKyNkZWZpbmUgRElTUF9SRUdfVERTSFBfRU4JCQkweDAwMDANCj4gKyMgIGRl
ZmluZSBESVNQX1REU0hQX1REU19FTgkJCUJJVCgzMSkNCj4gKyNkZWZpbmUgRElTUF9SRUdfVERT
SFBfQ1RSTAkJCTB4MDEwMA0KPiArIyAgZGVmaW5lIERJU1BfVERTSFBfQ1RSTF9FTgkJCUJJVCgw
KQ0KPiArIyAgZGVmaW5lIERJU1BfVERTSFBfUFdSX1NDTF9FTgkJCUJJVCgyKQ0KPiArI2RlZmlu
ZSBESVNQX1JFR19URFNIUF9DRkcJCQkweDAxMTANCj4gKyMgIGRlZmluZSBESVNQX1REU0hQX1JF
TEFZX01PREUJCQlCSVQoMCkNCj4gKyNkZWZpbmUgRElTUF9SRUdfVERTSFBfSU5QVVRfU0laRQkJ
MHgwMTIwDQo+ICsjZGVmaW5lIERJU1BfUkVHX1REU0hQX09VVFBVVF9PRkZTRVQJCTB4MDEyNA0K
PiArI2RlZmluZSBESVNQX1JFR19URFNIUF9PVVRQVVRfU0laRQkJMHgwMTI4DQo+ICsNCg0KW3Nu
aXBdDQoNCj4gZGlmZiAtLWdpdCBhL2luY2x1ZGUvbGludXgvc29jL21lZGlhdGVrL210ay1tbXN5
cy5oIGIvaW5jbHVkZS9saW51eC9zb2MvbWVkaWF0ZWsvbXRrLW1tc3lzLmgNCj4gaW5kZXggZDY3
NDJjYTM5ZDg2Li5lMzNjYjViMjYzOGMgMTAwNjQ0DQo+IC0tLSBhL2luY2x1ZGUvbGludXgvc29j
L21lZGlhdGVrL210ay1tbXN5cy5oDQo+ICsrKyBiL2luY2x1ZGUvbGludXgvc29jL21lZGlhdGVr
L210ay1tbXN5cy5oDQo+IEBAIC0xMDksNiArMTA5LDggQEAgZW51bSBtdGtfZGRwX2NvbXBfdHlw
ZSB7DQo+ICAJTVRLX0RJU1BfUE9TVE1BU0ssDQo+ICAJTVRLX0RJU1BfUFdNLA0KPiAgCU1US19E
SVNQX1JETUEsDQo+ICsJTVRLX0RJU1BfUlNaLA0KDQpUaGlzIHBhdGNoIGlzIHJlbGF0ZWQgdG8g
VERTSFAsIHNvIG1vdmUgTVRLX0RJU1BfUlNaIHRvIHRoZSBwYXRjaCByZWxhdGVkIHRvIHJlc2l6
ZXIuDQoNClJlZ2FyZHMsDQpDSw0KDQo+ICsJTVRLX0RJU1BfVERTSFAsDQo+ICAJTVRLX0RJU1Bf
VUZPRSwNCj4gIAlNVEtfRElTUF9XRE1BLA0KPiAgDQoNCg==
