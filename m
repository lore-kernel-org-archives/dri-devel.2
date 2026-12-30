Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CAAD606A335
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 09:16:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Dc5CrgM0;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=TkJX5w46
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC06810E28C;
	Wed, 30 Dec 2026 09:16:23 +0000 (UTC)
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A75D410E28C
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 09:16:12 +0000 (UTC)
X-UUID: a4e2b738043111f2b9cf3d4034dccee2-20261230
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com;
 s=dk; 
 h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From;
 bh=Ngi8ANw6iRZEPSJk6LlqlmJPN0r4kWuwmayMjvLoAx8=; 
 b=Dc5CrgM0w0rNuWrvKPhFr8ROdh31SZ0KkF0VtuR4c1N0VQioOq1cP7pXvcG9zEoaAEvEfm6VRygRy/GTYHroNuMh4+laNIvYsW3d0JIVUSVYSbSXLb0wyeRGUeyq6UQ/9JNoxBMUnPzXXD6sS54K1IYfixmoqC6oW3Did+5CdKo=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22, REQID:9c8046be-eda1-4e42-bdea-0add72dae819, IP:0,
 U
 RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
 release,TS:0
X-CID-META: VersionHash:d36851b, CLOUDID:3ee1fb00-939f-4514-b022-6f581702227d,
 B
 ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|160|836|865|888|898,TC
 :-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:99|1,File:130|132|133,RT:0,Bulk:n
 il,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BR
 E:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: a4e2b738043111f2b9cf3d4034dccee2-20261230
Received: from mtkmbs09n2.mediatek.inc [(172.21.101.94)] by
 mailgw01.mediatek.com (envelope-from <ck.hu@mediatek.com>)
 (Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
 with ESMTP id 733829341; Wed, 30 Dec 2026 17:16:06 +0800
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 30 Dec 2026 17:16:05 +0800
Received: from SG2PR04CU009.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 30 Dec 2026 17:16:05 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XIPJz65uZ2Gq5TABZ3XJzT8TUAefZIXCV/zUT59xdqBhO76KTPKv6qBRWnDi/Ldoh8AS7oyF7i+c34r5kSi6MlC+Yv+BOEcMAQPFAMl6RG2aWx7MrLw31k/GypI1fMK+zXklqCCl+t1NwwwK3wv7MepQUU7twDQ/FObVTLqqOQQWyEYiKmp7OhJqQo6NfXNNJi2F5J3rdw8LvDMX/wlju654d7Dfpnxl9Sz3ApLu1vHN9qZ9d/Ufar9XW09t7pgcczN+h5jS9Kthhd/e+dkj+EBC6K/5OZvrW+Ne1Z+L5NlMf36fS0Cwmq0+MMmLWzkQoE7jhVa42pQuRFhNmurOFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ngi8ANw6iRZEPSJk6LlqlmJPN0r4kWuwmayMjvLoAx8=;
 b=BZvJS1Kf/M7L2K+oLLSkXFJfxJZa7zpIyHN/ykBmQuyi/589dTTWsQZgA8B04tm1KTGaENWpmVj1jACBVY4DR6Evyfoe8aBy6BTnHPpsJiauzYPHcac/FB5h+MJs0pkIWI1NakUhIYLs4ZQ3/H2ow/U1rSS6ywboBMjZr4Q71px8vSMe/jmPkDSDp6T+2ab0S01r10oQf1lxz8DJSra5i8sbvYSgSo2cGXluQMohdxRNRyh50bHm9E30+zKfMn3WA5F0MyTShYyEW9gc7HKuV0fLZw7jwqssFPVLIRgFyLGp74s4ym22Xw11wBe7+ehZsGzFy9dg6j3rpo53UUNXfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ngi8ANw6iRZEPSJk6LlqlmJPN0r4kWuwmayMjvLoAx8=;
 b=TkJX5w46o4xCajO3VwRX0/YNDM03Ypw1MibH/N2UztfPHBvnQzm5AzylKJL9+KD/7liBo/e9vTcR/642rtE/yqL5wiHbHfS5RckS4G0rBnJIXIushlSofxHMYw3dY0Lmn7CnfCK16h8mKhg8xJmWO3++o8BsEJc8izwwGIhuu+s=
Received: from KUYPR03MB9902.apcprd03.prod.outlook.com (2603:1096:d10:91::20)
 by SI2PR03MB6759.apcprd03.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 09:16:02 +0000
Received: from KUYPR03MB9902.apcprd03.prod.outlook.com
 ([fe80::9598:2e59:20dd:960b]) by KUYPR03MB9902.apcprd03.prod.outlook.com
 ([fe80::9598:2e59:20dd:960b%3]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 09:16:02 +0000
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
Subject: Re: [PATCH v2 46/46] drm/mediatek: mtk_drm_drv: Fail init only if all
 paths are invalid
Thread-Topic: [PATCH v2 46/46] drm/mediatek: mtk_drm_drv: Fail init only if
 all paths are invalid
Thread-Index: AQHdE4ZoZyihhryG802GBxq/uHA50Ld2VbmA
Date: Wed, 30 Dec 2026 09:16:01 +0000
Message-ID: <77524bbff47f419bd958ccb6859d1b5e2779b8f5.camel@mediatek.com>
References: <20260714114414.184512-1-angelogioacchino.delregno@collabora.com>
 <20260714114414.184512-47-angelogioacchino.delregno@collabora.com>
In-Reply-To: <20260714114414.184512-47-angelogioacchino.delregno@collabora.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.52.3-0ubuntu1.1 
x-ms-traffictypediagnostic: KUYPR03MB9902:EE_|SI2PR03MB6759:EE_
x-ms-publictraffictype: Email
client-request-id: ee58e7a3-0808-4ebb-a4cb-428cafd9c76c
request-id: 84d389ec-d923-4c99-7301-08df6655863b
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|42112799006|376014|7416014|366016|1800799024|5023799004|11063799006|56012099006|4143699003|261009223027099003|3023799007|22082099003|18002099003|261022105027099003|261102123227099003|261028144727099003|261021123027099003|261026140227099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info: 4wWDnESJfaadxmQwAMBd7CWjvYVHb8vGTtZJV2Y17ENB93lQe35XrSIVhMPubitsJmZpWWQqVmm2G9s+R5/MJqVfTfX8lQdrHsNAEhlqiNDDvpAPE/8dx8lKbM9DFWsfHADtPq65MI8bLGYYRzIEYWxIUDTdNObh8uMpGxvKf8TILSUlZ72SMREC9VAFIWITUq63Lv/65yhiMW9BQES4x/qnQJ/YqEXi4zW7fvGCGAGDw75iAKBz4lIRMqUfScr/sbxH0HjS7oaMrBsnOotUgBPG6y7OxIawJ9dn1DPzr77YdSO7IVNemAerJyQ+8YchLtVNH4IhgUaLqcF3zWkGmuItyY3WwCTJryBUUxMEk/gX5PGrc4Yfs3RQ6lZyrtatUNzGp0+7SjfAHPA0ZP5sR/9UbOKvVd+ZkIfNCuGmkJ9PnOaRSJEONcDqsJ15J0m8q8tLwgGkkW7ePTN9ZPLp05BndPR72MFSGPckGWbZEFY09KVyEpCdPgEltwAUS3gyaKf9Qz6OpDkZV1fLvvAMTpIcRfh40TthwhaA+0DbWGKgoiGNtT4AUM+RcSp3fiYpvmmtnQzambJ5nmrx1yoG4uIArb3CtHPgOgaB3LK+tx+pqf/78le7d64X0zVX1/Ib
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(42112799006)(376014)(7416014)(366016)(1800799024)(5023799004)(11063799006)(56012099006)(4143699003)(261009223027099003)(3023799007)(22082099003)(18002099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021123027099003)(261026140227099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?MjNheUtqVi92YWdjM0ZWRkNwb05EejNaanRqMTNvK2Zzc2tvaWpRc08ydHAx?=
 =?utf-8?B?RjVMS3BtNGM5WUwwa04ySTczUFliY2tZaFNranNSaHA3cmRoVGJDTUtiYURu?=
 =?utf-8?B?QlNxVExvaVFFWTE1SG4wSURuRFRRdzVGZDJpNGpKa2VyK2JqZjZrVS9iemJ5?=
 =?utf-8?B?ZjltOUZ5VGdGdUF6NWNac0RiSWVGSktKTTJtMTlhVmszc0pGVlNFaENyRmc2?=
 =?utf-8?B?UC9UU0pLTGhGdDBBSXNWOTU1dGRxa3YwMzZPUUVKQzNETDA4QnlNQWlsQldh?=
 =?utf-8?B?Z24zNFJlaUlqN0lsYm52cnFiT2JHVytRUWtJTjYzcE5TOVZERHBzU1gySHZW?=
 =?utf-8?B?NVMxUnBpNUFKRVEwVmVYMkVQaC9jNmo2VEY3aTUvZXhTTldVdlFORk9nWEJP?=
 =?utf-8?B?VERPeWp4QWdCdlMwc0N2di9Yek5EdU82VTZTZXZCcmt0eS9sY3MrbU9TN3Ux?=
 =?utf-8?B?cjBqUHlETHZpL1hvTEE2TXVQZTg4RGRpbmRHc1lDbk84d01MUGRxSG9jbVpF?=
 =?utf-8?B?OWo2V1p4NHlGaXl5TlZrcXFZUXFGQ0hBZm1hS0R6VW1DeGN1SzJtYmx2VGxV?=
 =?utf-8?B?UzFUeS85NGQyY1N2bkhpZjdmUGFzb1Fxckc2VG42SDhJNXpJYktUL0g2VXg3?=
 =?utf-8?B?bTZNSUxqcExsd0RNa1RST3dQdy9qQ3RVeHQxbjRRYkhrcTE4ZTMzaXdKTUwy?=
 =?utf-8?B?M0ZCUC9YQnlYVTYxNEFFNjRKRm1LeFdWK3hxUnk3MkVxNmh6alVjU1N0TmRI?=
 =?utf-8?B?bDhiQTJqd3pUR3BpZzJURHppMmUvZHNHQ3RMZWl3MlRQb29waHYvOTdFZUxR?=
 =?utf-8?B?WGIyVGJKM0pCWkl0bXEvTlhVWTdtTnlaQ3AwNk4rb3dGcnNmcm5ncjE5UmhG?=
 =?utf-8?B?cUJDbnhCb2hqZWtWKzQzOHlta1ErQ1dZR2hoaHluNmpEK0dPWDlkcHZKYi9m?=
 =?utf-8?B?VzhPOGxyLzFXbGt0Uzl0N2NWanpLdHpSSk5vVml1dnFpL0xZSjFSREJOVjVQ?=
 =?utf-8?B?L0JMTm5iNElLSkV3bVVhS3FTVmtVRWpXekZRRE5wL2lHNVZteU12dlFkRUJy?=
 =?utf-8?B?d2sySi9kRHdFR01yQi9NM0srTTREL3ZmMGxWamx3R3ZYTCtjeWp1TGFFdmo4?=
 =?utf-8?B?ZGxwU1VXcnNsNXI5bzQvTFFYV0xzdHRzUlNEbEFOZDBjcm85dncweUlrVkpJ?=
 =?utf-8?B?Nmsvc2tiKzNMbzdaK3RzaEplbVVIUDNOWnJlUEc5TlVpcVNXNXYrNjR5QWdB?=
 =?utf-8?B?TG9DQUQ4ZHo3QkpvZzcvaWRheDdPWTBzL0lhcE1XanRMRVo5bEJSa1E4SjRG?=
 =?utf-8?B?SEp5SVVXTWxDZXM3aEpZQS80M1RPZm9hcEp0ekhxY3MzYXZOWUNDZjFCQ1dN?=
 =?utf-8?B?NzhGd1prSHU5QmVVSGQvMG81djM5dmpQVXpYRjBTWUptUWNvaHovelJaaW9j?=
 =?utf-8?B?VUdjVTlIaWV5R2MzVWxsZjIyUG8yZ3I0TWpjVmJjWVhvOGZEbnVHenpXWU5v?=
 =?utf-8?B?bE5USWNMSnBmYjhONVJ2L3M4RUczcSsyR0dsV1g3R1doclkxcERpaWVkOHdp?=
 =?utf-8?B?ZWh2REljM25oSHI2dEdFVmhhd2NsUFBFRTJHdTV2eDQwam55MXNzbXMxTzhx?=
 =?utf-8?B?a1BtZDZEQUNRNUhIYmxjeVprbXo3Vm9qQ0h0TTdTMFRid0VoSWNxZndZRUxu?=
 =?utf-8?B?UHpuUDJlWEJ3MURsY2tyNnh6cVJ0UDR0aEJoNGRTcU5Db3ZtZHl6TnhZaHdW?=
 =?utf-8?B?Y3R1WWhlMjVvVVpkZVFjR09NaHc1RDNqS1RQY3NoSHdQdVhFd2o2enY3WHR1?=
 =?utf-8?B?YTFFTHFNK2JCc3V4NUo0YmFQYW9CYzhza21rWHRvSEdtVndXZW9JbmlDUjVV?=
 =?utf-8?B?QXpkdDFic1hKZHpyOVRCZk5HdG1QVkt3eVJIUmV6bVhLcmM5b0Nrdnh2MWhs?=
 =?utf-8?B?RmpoZlBUdHNmWHJLMlpUdGVudjlKTS80aCthU1pWQUJ5cjZtL2ZZU2dWNHBU?=
 =?utf-8?B?WFVQU3BXOURKOHJNeW81eVFVNGJ0UUZrRUl2QzNHeFYyZjI4ZEdlSDR2KzZw?=
 =?utf-8?B?ZXFYN1B1ZGdpSzJxV1ZXV3E2YU1teVlDd21OT2tLM0JTSmE2S01xUXZaRzN3?=
 =?utf-8?B?c3psQm5nRkVpNlVQdFFpbWJraGVrdW4wcVZ3MTNac3hwNVNxNWtZNmZoTTll?=
 =?utf-8?B?eEZ1ZmY4QVBCM2VFemJQcFJZYk5YSjRWUjcrUTBBUytQdjdxZ1RPak45cWFO?=
 =?utf-8?B?S3pBbVRuZzhteDZ5TVZmcUtjOHNtRW1DQnJ6QU0wMmswQmpWOUE4K1hURm8v?=
 =?utf-8?B?U1hyQ3pPMk14T0lXMVpIZ0pNdlFZUmtNZGxveVJWZjNTTkludm1Kdz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <53BF1DC89D030E4EA438ECCF46CFDFA9@apcprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: FkR6Byk1OlNh/5V8QmDrWjUSfMe088Z2XvTuKS2WQq3KIuQETqdS6Mlau2fx0gbMwTW3pNKgNuFiaRYvQi0sTFQqEXsKpQpEMn4LPVksuIl0bYY5f5lYLAovuLvtWT5fvXlyNqPX8Le0TSBsBCt44bj+YU5LnTBhuHdijOspITgMy2N17SOChptEMcZolYx7Fv9L7n2x2XC0EasSfK1U7/aLKEQnUv/aYb4oi6AR5rCmEMPa5cfr6zFXGfSUhNZGm2FPtSKx5Trcfdk+MxgzL4qNJXIVBLde+aXSKrxRWGG/j11T+cYtVg3GAoWVDgVmEnEYL+B5zib97yyHMcYEPg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: KUYPR03MB9902.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 84d389ec-d923-4c99-7301-08df6655863b
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 09:16:01.9879 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: O5tzmgQKSZ1Akd2LwfaKeld1/7j9haUQLykxmupNKShNKRqMmS4AkbnRq3qOBDjnq9ZH3WqNOH7DICmhH//YNA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SI2PR03MB6759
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
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCAyMDI2LTA3LTE0IGF0IDEzOjQ0ICswMjAwLCBBbmdlbG9HaW9hY2NoaW5vIERlbCBS
ZWdubyB3cm90ZToNCj4gVXAgdW50aWwgbm93LCBpZiBub3QgYWxsIGRpc3BsYXkgY29udHJvbGxl
ciBwYXRocyB3ZXJlIHZhbGlkLCB0aGUNCj4gZHJpdmVyIHdvdWxkIGZhaWwgcHJvYmluZyBhbmQg
cmVmdXNlIHRvIGJpbmQgY29tcG9uZW50czogd2hpbGUNCj4gdGhhdCB3YXMgYSBnb29kIGlkZWEg
YmVmb3JlLCBub3cgdGhhdCBtZWRpYXRlay1kcm0gZ2FpbmVkIG11Y2gNCj4gbW9yZSBmbGV4aWJp
bGl0eSwgaXQgaXMgZmluYWxseSBwb3NzaWJsZSB0byBncmFjZWZ1bGx5IGhhbmRsZQ0KPiB0aGlz
IHNpdHVhdGlvbiBhbmQgcmVnaXN0ZXIgb25seSB0aGUgdmFsaWQgcGF0aHMgd2hpbGUgbGVhdmlu
Zw0KPiB0aGUgaW52YWxpZCBvbmVzIHVucmVnaXN0ZXJlZCwgd2l0aG91dCBhbnkgY3Jhc2guDQo+
IA0KPiBDb3VudCBob3cgbWFueSBvdXRwdXQgcGF0aHMgYXJlIGZvdW5kLCBhbmQgdGhlbiBjb3Vu
dCBob3cgbWFueQ0KPiBoYXZlIGZhaWxlZCBwcm9iaW5nOiBpZiB0aGVyZSBpcyBhdCBsZWFzdCBv
bmUgdmFsaWQgcGF0aCwgYXZvaWQNCj4gZXJyb3Jpbmcgb3V0LCBzbyB0aGF0IGF0IGxlYXN0IHNv
bWUgb3V0cHV0cyB3aWxsIGp1c3Qgd29yay4NCj4gDQo+IE9mIGNvdXJzZSwgYW55IHBhdGggZmFp
bGluZyBpcyBub3QgYSBjbGVhbiBzaXR1YXRpb24gYW5kIG11c3QgYmUNCj4gcmVzb2x2ZWQ6IGlu
IHRoaXMgY2FzZSwgZnVuY3Rpb24gbXRrX2NydGNfY3JlYXRlKCkgc3RpbGwgcHJpbnRzDQo+IGVy
cm9yIG1lc3NhZ2VzIHNvLCBldmVuIHRob3VnaCBzb21lIG91dHB1dCB3b3JrcywgdGhhdCB3aWxs
IG5vdA0KPiBnbyB1bm5vdGljZWQsIGFzIGEgcXVpY2sgY2hlY2sgaW4ga21zZyB3aWxsIHNob3cg
dGhlIGVycm9ycyB0aGF0DQo+IG1hZGUgYSBjZXJ0YWluIHBhdGggbm90IHRvIHJlZ2lzdGVyLg0K
PiANCj4gU2lnbmVkLW9mZi1ieTogQW5nZWxvR2lvYWNjaGlubyBEZWwgUmVnbm8gPGFuZ2Vsb2dp
b2FjY2hpbm8uZGVscmVnbm9AY29sbGFib3JhLmNvbT4NCj4gLS0tDQo+ICBkcml2ZXJzL2dwdS9k
cm0vbWVkaWF0ZWsvbXRrX2RybV9kcnYuYyB8IDIwICsrKysrKysrKysrKysrKysrKy0tDQo+ICAx
IGZpbGUgY2hhbmdlZCwgMTggaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkNCj4gDQo+IGRp
ZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vbWVkaWF0ZWsvbXRrX2RybV9kcnYuYyBiL2RyaXZl
cnMvZ3B1L2RybS9tZWRpYXRlay9tdGtfZHJtX2Rydi5jDQo+IGluZGV4IDgyZDg0NGI2YWJmNy4u
N2M5Y2I1MDkwOWM4IDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vbWVkaWF0ZWsvbXRr
X2RybV9kcnYuYw0KPiArKysgYi9kcml2ZXJzL2dwdS9kcm0vbWVkaWF0ZWsvbXRrX2RybV9kcnYu
Yw0KPiBAQCAtMzk0LDYgKzM5NCw4IEBAIHN0YXRpYyBpbnQgbXRrX2RybV9rbXNfaW5pdChzdHJ1
Y3QgZHJtX2RldmljZSAqZHJtKQ0KPiAgCXN0cnVjdCBtdGtfZHJtX3ByaXZhdGUgKnByaXZfbjsN
Cj4gIAlzdHJ1Y3QgZGV2aWNlICpkbWFfZGV2ID0gTlVMTDsNCj4gIAlzdHJ1Y3QgZHJtX2NydGMg
KmNydGM7DQo+ICsJaW50IG51bV9mYWlsZWQgPSAwOw0KPiArCWludCBudW1fcGF0aHMgPSAwOw0K
PiAgCWludCByZXQsIGksIGo7DQo+ICANCj4gIAlpZiAoZHJtX2Zpcm13YXJlX2RyaXZlcnNfb25s
eSgpKQ0KPiBAQCAtNDYwLDE1ICs0NjIsMjkgQEAgc3RhdGljIGludCBtdGtfZHJtX2ttc19pbml0
KHN0cnVjdCBkcm1fZGV2aWNlICpkcm0pDQo+ICAJCQlpZiAoIXByaXZfbi0+ZGF0YS0+b3V0cHV0
X3BhdGhzW2ldLmxlbikNCj4gIAkJCQljb250aW51ZTsNCj4gIA0KPiArCQkJbnVtX3BhdGhzKys7
DQo+ICsNCj4gKwkJCWRldl92ZGJnKGRybS0+ZGV2LA0KPiArCQkJCSAiW0NUUkwlZC1DUlRDJWRd
IFBhdGggTGVuOiVkLCBDb250cm9sbGVyIE9yZGVyOiV1XG4iLA0KPiArCQkJCSBqLCBpLCBwcml2
X24tPmRhdGEtPm91dHB1dF9wYXRoc1tpXS5sZW4sDQo+ICsJCQkJIHByaXZfbi0+ZGF0YS0+b3V0
cHV0X3BhdGhzW2ldLm9yZGVyKTsNCj4gKw0KPiAgCQkJcmV0ID0gbXRrX2NydGNfY3JlYXRlKGRy
bSwgaSwgaiwNCj4gIAkJCQkJICAgICAgcHJpdl9uLT5kYXRhLT5jb25uX3JvdXRlcywNCj4gIAkJ
CQkJICAgICAgcHJpdl9uLT5kYXRhLT5udW1fY29ubl9yb3V0ZXMpOw0KPiArCQkJaWYgKHJldCA9
PSAwKQ0KPiArCQkJCWJyZWFrOw0KPiAgDQo+IC0JCQlpZiAocmV0KQ0KPiAtCQkJCWdvdG8gZXJy
X2NvbXBvbmVudF91bmJpbmQ7DQoNCkluIG10ODE3My1ldmIuZHRzIFsxXSwgdGhlIERTSSBpcyBk
aXNhYmxlZC4gU28gd2hlbiBtdGtfY3J0Y19jcmVhdGUoKSB3b3VsZCBmYWlsIGZvciBmaXJzdCBw
YXRoIChpID0gMCkuDQpJbiB0aGlzIHBhdGNoLCBoZXJlIGp1c3QgY29udGludWUgdG8gY3JlYXRl
IGNydGMgZm9yIG5leHQgcGF0aCAoaSA9IDEpIGFuZCB0aGlzIHBhdGNoIHdvdWxkIGJlIGNydGMg
MC4NCkJ1dCBpbiBtdGtfZmluZF9wb3NzaWJsZV9jcnRjcygpLCB0aGUgbmV4dCBwYXRoIChpID0g
MSkgd291bGQgcmV0dXJuIEJJVCgxKSwNCnNvIHRoZXNlIHR3byBmdW5jdGlvbiB1c2UgYXN5bmNo
cm9ub3VzIGluZGV4Lg0KUGxlYXNlIGZpeCB0aGlzLg0KDQpbMV0gaHR0cHM6Ly9naXQua2VybmVs
Lm9yZy9wdWIvc2NtL2xpbnV4L2tlcm5lbC9naXQvdG9ydmFsZHMvbGludXguZ2l0L3RyZWUvYXJj
aC9hcm02NC9ib290L2R0cy9tZWRpYXRlay9tdDgxNzMtZXZiLmR0cz9oPXY3LjQNCg0KUmVnYXJk
cywNCkNLDQoNCj4gKwkJCW51bV9mYWlsZWQrKzsNCj4gIAkJfQ0KPiAgCX0NCj4gIA0KPiArCWlm
IChudW1fZmFpbGVkID09IG51bV9wYXRocykgew0KPiArCQlkZXZfZXJyKGRybS0+ZGV2LCAiTm8g
dmFsaWQgRGlzcGxheSBDb250cm9sbGVyIHBhdGghIEdvaW5nIG91dC5cbiIpOw0KPiArCQlyZXQg
PSAtRU5PREVWOw0KPiArCQlnb3RvIGVycl9jb21wb25lbnRfdW5iaW5kOw0KPiArCX0NCj4gKw0K
PiAgCS8qIElHVCB3aWxsIGNoZWNrIGlmIHRoZSBjdXJzb3Igc2l6ZSBpcyBjb25maWd1cmVkICov
DQo+ICAJZHJtLT5tb2RlX2NvbmZpZy5jdXJzb3Jfd2lkdGggPSA1MTI7DQo+ICAJZHJtLT5tb2Rl
X2NvbmZpZy5jdXJzb3JfaGVpZ2h0ID0gNTEyOw0KDQo=
