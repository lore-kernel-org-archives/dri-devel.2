Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E3C7606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 07:49:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=NDhmgqps;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=anKGMSBi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 77D2710E079;
	Mon, 30 Nov 2026 07:49:19 +0000 (UTC)
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 20C5E10E079
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 07:49:08 +0000 (UTC)
X-UUID: 831bcfe2ec9211f1b9cf3d4034dccee2-20261130
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com;
 s=dk; 
 h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From;
 bh=bhyWJ2zN8C/P17wy2WPSIN7WT9uu76FnriCA01qSXLk=; 
 b=NDhmgqpstUWaiKKpxYCpwdPIqh6+HhFGcKegpGWMbcccbIA2q5G1NxVeRzv+h2PDU4FnW21/2a8tfIjzHTjwLMWEZbgvdSPT1CzzDmidek2i0CmpNDj7QTHWWfuuuXdPyJP7QBfXffAueHkxWsVvsEFThaaHqLkAlgTrKruzPes=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.21, REQID:70691577-107b-4704-9d35-e94a3daa5444, IP:0,
 U
 RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
 release,TS:0
X-CID-META: VersionHash:b0318ac, CLOUDID:d83e401a-ae4c-4a2b-b1c4-72e411efd0c9,
 B
 ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
 Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:n
 il,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 831bcfe2ec9211f1b9cf3d4034dccee2-20261130
Received: from mtkmbs11n1.mediatek.inc [(172.21.101.185)] by
 mailgw01.mediatek.com (envelope-from <ck.hu@mediatek.com>)
 (Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
 with ESMTP id 1831616558; Mon, 30 Nov 2026 15:49:03 +0800
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 15:49:02 +0800
Received: from SG2PR04CU009.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Mon, 30 Nov 2026 15:49:02 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QVfB8xjkdx4CDS/5l3N04eQMqhtLCSHvIN7e3/96u4qvGfcWWZbus4J9QbAQFqMyINbWxLlm7E28j0KVkVXgA/yZj6C1ty2WCF/PU6MNcUCcvMdE5x5vvBEHYYLli4TzDVfvd4Doly+S8U/ooGYja74LJzp0EJ38qjdtAZWMX40xh5TJYyLneiVuMDvthYfkkr2brnywuAfddeyFBVZwqur+zmHsH5DApbDkK2EtqNtuvge3a4hac5UuerYcOgxTCu5ChJlcF5lRZ/Rlk3seWXM0IJlsZXyw+pCBtajR6N33K0I8WIsK1LHwUGSX2SSZzPtVnPYBCotUSaroYPvy5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bhyWJ2zN8C/P17wy2WPSIN7WT9uu76FnriCA01qSXLk=;
 b=xvXuSH/7J1FHz7rpdX9LU9xTpDkXPuaEJy6MN2QnvEJ4gLAAOK0Sse0NOZ6kqJKxDPRuRp6Ozq7yTQkh0M4otbjbU/1GfHP4D9mh661Hxe56X/xBPaLREgOMKHaVJyFKYj6i6s8R9CpbEq5CTnOlUNU9TM4sCUicAll7kY+5cnZnb+q1fIluHA6NsIqllpDw+zvp0kZTA1GhBKbeyAeiwOjzlv8bjbTlmgrWrkTcrmIZyNEXUAvHrl9ibocKoyMou+kDA+0jhpNT0v8DzftxFbdoXh8gOUu0vErc2InHh6NIhdTRT2uzzW/JcsP/oGWpHUxoAuU1aiSpXpRjNjhEpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bhyWJ2zN8C/P17wy2WPSIN7WT9uu76FnriCA01qSXLk=;
 b=anKGMSBiH4feIlVqbNquCew/iz5xod1H0AuEgzKfS+7Vf5NCA9V927FrvY30AjM2DAbIdGi8W7VscZUzROjPgmVCXuvXrPI4ENxBopliiH2/ZTjr/UMKoGt8jSfP+p39ln8bvNTLbty1eceVeNKSUOHZZTHhXrkIyv71wjPzNSM=
Received: from KUYPR03MB9902.apcprd03.prod.outlook.com (2603:1096:d10:91::20)
 by SEZPR03MB7568.apcprd03.prod.outlook.com with HTTP via P2P;
 Mon, 30 Nov 2026 07:48:58 +0000
Received: from KUYPR03MB9902.apcprd03.prod.outlook.com
 ([fe80::9598:2e59:20dd:960b]) by KUYPR03MB9902.apcprd03.prod.outlook.com
 ([fe80::9598:2e59:20dd:960b%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 07:48:58 +0000
From: =?utf-8?B?Q0sgSHUgKOiDoeS/iuWFiSk=?= <ck.hu@mediatek.com>
To: "p.zabel@pengutronix.de" <p.zabel@pengutronix.de>,
 "chunkuang.hu@kernel.org" <chunkuang.hu@kernel.org>,
 =?utf-8?B?SGFuayBMaW91ICjmn7PngJrmj5op?= <Hank.Liou@mediatek.com>
CC: "simona@ffwll.ch" <simona@ffwll.ch>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>, AngeloGioacchino Del Regno
 <angelogioacchino.delregno@collabora.com>, "airlied@gmail.com"
 <airlied@gmail.com>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, =?utf-8?B?Sml0YW8gU2hpICjnn7PorrDmtpsp?=
 <jitao.shi@mediatek.com>, "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>, "matthias.bgg@gmail.com"
 <matthias.bgg@gmail.com>, "linux-mediatek@lists.infradead.org"
 <linux-mediatek@lists.infradead.org>
Subject: Re: [PATCH] drm/mediatek: dp: Disable HPD IRQ before cancelling
 debounce timer
Thread-Topic: [PATCH] drm/mediatek: dp: Disable HPD IRQ before cancelling
 debounce timer
Thread-Index: AQHdfVR1qg39ncgF6kGL7QMd0yStwLdGQ9mA
Date: Mon, 30 Nov 2026 07:48:58 +0000
Message-ID: <aa3bda8e03ca34d37f7677b0786623da17d1de1b.camel@mediatek.com>
References: <20261126-mtk-dp-hpd-irq-v1-1-0b8663980732@mediatek.com>
In-Reply-To: <20261126-mtk-dp-hpd-irq-v1-1-0b8663980732@mediatek.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.52.3-0ubuntu1.1 
x-ms-traffictypediagnostic: KUYPR03MB9902:EE_|SEZPR03MB7568:EE_
x-ms-publictraffictype: Email
client-request-id: a70ed4df-7308-42e0-bcb4-5c65f80306c0
request-id: 0973e109-bcb2-4c6d-af9c-08df4eb6641e
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|42112799006|366016|1800799024|376014|7416014|11063799006|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003;
x-microsoft-antispam-message-info: ghI4hYt6BE/AubiRa5nxx9TOxKeYSq/JoAD3WJYyy1xbTkPtUBOGM5UHplQxp+mlz/+qzcPBb586/Hby4UAO2MQwI4PAMq2GVCWJAwSFXqVw5PoN3mq8g1hztT9b0lh6zQgBSLMkdL6rV3yKWOOroKMoLIOIjEaM9A5+5keXUsrV/IvDfUzLHrGBBaK8sASwyz4ZXKK8JDq6q8uEBIY4SXZxe/7OJTZJJ8LduIRkGOZb14eDexjNmb3kZzilA/1UjAAt2jdrA01/yzQQh1Pn43nBUC9S6QKUxNO12aoOQZbpWtTYLP1V1mvwLdVrt0QAcRKMYOD21PH1GnekpQPdocjBoaSZQpygRL9RiBnDdRta9hpF9o7vrgDxPBZXknConTCUEbWiA7DKwvxR2AVx6TjMyqpoLNXuHyEteoBpGiykZpTvMuSirTXTBvT3JU02xBxsaN6UMMmEk7UpWWRpw30jlwHUmHKEBRTjsnuLNdeA4XAdCXyGXRvrpe24a91XBiOwpvgzoVkI5z2MaHTRBH0mQuP5+qB73RUsLMF35AbkGhtDMrfJKkVRNhFv6+x6oy6N7HulJPqJHBgy6KAA4gYPU9cth7WI4L2Tke0PsdqnkchUR/vLFVeLY86S8Z9ayctLAo5R0L7HNnH8O7qcqRQnbnESmMs6Cof4mUmGj/E=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(42112799006)(366016)(1800799024)(376014)(7416014)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?SUZhTHFLZWNxWlRxRWZ3RG1GbHRRRGZtSVY0dndXdEZuNVFSZ01nd1FYeStk?=
 =?utf-8?B?cXYrbStqVkU1Rmt0Q3VFdFpKRGxsbmFMUkFKSlJ1MjQySkNaVHQxb3oxS3dS?=
 =?utf-8?B?MlJScWM5dHhyUzRvb3BwVU5BRDQzdGFycE55MmtrSkRuZzlpZHNCSC80cCt5?=
 =?utf-8?B?TkhmWVBDMWpIaEVQYnA5MlM0TThCOUE5RE85U2pLd1pzc2pEU0dWdWlyajlm?=
 =?utf-8?B?UTlaSUJwZ0RIR1R3MGp3NVlMckplQ3lvVCtudWFiRk9KZ0FrSHR2OHN2QmUx?=
 =?utf-8?B?L0o4eXZrQnpEVUZuUzdIcm81WXdBTFAzeVE2SXNDK28zMlZIWFRMUkJJS1Jh?=
 =?utf-8?B?dkVQakt1TUI0QlExSU1YRFpOcDJFbllXSDZBNWJFUEo4QlpBbVpYbHFJVUI4?=
 =?utf-8?B?aHR4eGE1NWhKbXVVcWp6aHQrM2p1MnNweUlPVDBGZ3M0cTFwOEo2VThvdFBq?=
 =?utf-8?B?UXVqZUwxZkZNNnVFSWp4NVZPMkhKUEFZeHpyOUo0alorVU9WQndVRVZtQjg3?=
 =?utf-8?B?MHRnS1NhRDB1aUE2cC9tWldFcXZWMFhKR1Y5WkpCdEdjRnRRbWhwOFVNTmor?=
 =?utf-8?B?bjhZUVhEODhyUjZwcUltTWZ3V205d1B2ejF1YnNNT1NXWlZCNElHTnh2bFJl?=
 =?utf-8?B?c2swcVF4UE9RY2NSUkN3eXhBRFhoL2ZhMGI0R1RSbC9BcHZEQTNKVW4vaXBy?=
 =?utf-8?B?d3JIRGowWi93WTFpYmJUN2M2eHNQeDZRS1doOEE1YUc4dnduemNQblhqWFY2?=
 =?utf-8?B?dEtyWEUzTWVPT0RUR0Z0UDNHTmtCNXhiMUlxaGszYnFOQ1pwWk5HQ2JZWkh2?=
 =?utf-8?B?MTNac2R3OGd5REl5eWducUp5NHlvU2U2LzY5Z29oL2pnTFdtQWhGWEZUaHlS?=
 =?utf-8?B?dU1OWEMwbGxvUHlvejFrM3pqb1pDUHJFcWtLY2U2VEFmUU1sck04SU00U3Az?=
 =?utf-8?B?YzBlOHh5b29lWFN5OXJRNnV3K1RFV05YR0hKcE5vQmV0WU4wYVlpa1RBUTAr?=
 =?utf-8?B?aFF2U0crSlVubHJVeWd0aHBibkFzNkw0YTJiTnpTRlBVZG1TdUxiWVZybW5Q?=
 =?utf-8?B?VlZhTUoyaUcvZkRBVzJXVXAyLzg5aXZXVU4rdy9rR0ZXUmZoK1R1bmFzTVdY?=
 =?utf-8?B?Q0NhMHREV0NoVmIrY1NNamRSWXorQlF0OEU2bDFtcmorQUJ4cjgveGdvOWpH?=
 =?utf-8?B?VGZGUHBYRnlEZHIvNi95YXNQcVJhck4vYVpVS0NXVU1KeGRJR0VXelZyRjR2?=
 =?utf-8?B?Q3dyUm56UCtXeVZySTgyZ0V6ZmlYeXJ4dnh1eG1oR2JMZGRoaUZWSXMrY3Rl?=
 =?utf-8?B?WVZvZTgzVDFUKzAxWVFQNm00Z1FaMDlDRjlxSTMwK3JtOURHMURmdFd2SnEz?=
 =?utf-8?B?ZEhsV3gzN3FQYk5OUjdHT3RtZ0lGRzJoN3Zvb2RndlpwY3pQUnBUZmJXY1Fs?=
 =?utf-8?B?eU1kd0Y5c2lOWXgwcmpSa3V4ZmU0aTRuRXU2MEhmOWFjSHgwTzRPME1YWHRV?=
 =?utf-8?B?b3VBSS9xNkhtNWlqWlRFRS9zU3UwL2wvZzJUMXk2NmdvcXlKL1dZQ1J4U0JX?=
 =?utf-8?B?UTFVYmFHcnJHZHJBWnhSM0t5SU9CWjU1S0cyN1dQRnBsS2NBRHUvNUJDaWlX?=
 =?utf-8?B?M3BrcFhiZ2sxY01uM3IreXFxaXdsQ0VlRUorYkRQSkpRc3EwV0FQUUFvRGU3?=
 =?utf-8?B?VUVteC9xMVFTRW5PSk5wS1IzdlVjb1ZVb3ZvUGZPQ2dPdGNxQlhjU2JhcHVI?=
 =?utf-8?B?RVc0c29la0k3QUYwNktUdWFlaGprVjJacm5jWjIzZ1VaMU91b01sQXIxMHJG?=
 =?utf-8?B?d3AvSm5mUGhDWVB4NVJYNGhrRlhPb2pQL243QzZlQm5nZW5lYmMxV0hSWlJj?=
 =?utf-8?B?bVIwcUFKRjBublRGaHZpbWMyZHlUTk1sMDNia1MrMHlWU2FWeEhqMGM5OEVZ?=
 =?utf-8?B?d2xwUGFvMEcrVlJkZXBGMCtQSzk3VTF6Z0ZlV21QUzZVUkR5RElVZVBkNlJZ?=
 =?utf-8?B?TllPY1lzNkkvaldqWDUwUUljS1lITVgvOGRUZUtPVUhnTGJKZitxaVlxODdk?=
 =?utf-8?B?RUdFY2sxcEo1WXovRU1yR1ZJZklnNkQwMEQyeGF0UG9jMjB1TFJBUEozK0JN?=
 =?utf-8?B?MDhWSEl1aE1YSFEvaW1nYnhFM3lrRmZMSU1zSStGVW91WTJPMk9wUmhhVTFm?=
 =?utf-8?B?VC83TDdLWWVVZDlzall2bXkxSGJCV0k5YkJpWk93UUtUY1FoanRYZjY3bmV0?=
 =?utf-8?B?Nk5WcTdPZkFmQlNoVEovUng3VitheERVZHNsWkdhN2NTZ3RNU1ZQQnJGSjNx?=
 =?utf-8?B?MEFXSVVIVmRJNURTOHVYQVpmZ2J3S0l1Q1dFWEhtaktkeHYwa2JMdz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <417270039E1B734BB123F030E9DE93F7@apcprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Q9zyFH6W3gGTuQ9LF9Chdou9xWZ3gKipzYPTgW4DNGDg9EK6a33MHcn0PdD/1XNSbGhxuH1GaZ7ppCkXadmNT9c8q4GD477suyArOhVHmyFY10E6AaQupsSmdJoBVP4P4BJaAb/5bKWQX9zkJgkCjtHuCV3oJS9V7vHf9Or6dt80jB5YH938Td19FALYlDXmHi6I7zpatyqhQ6XifV45WasyzSkDhvfvDzKmRLd66ugHweuyCmqIteblRJEsswtzJBRkrggOCWps6pyUxEYzoFbKGjMZR/4dlRJu2HzJJq73WY/VGi7aBg0oMcr/4oshrIbs7TPUNgu9i7qDMhYy+Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: KUYPR03MB9902.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0973e109-bcb2-4c6d-af9c-08df4eb6641e
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 07:48:58.0568 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 7rPZmxNF9+uUbqg0fzmROHGgRCp0cjebYyrfi3QhfdZ6htJefaQCL1WPXUwYCbnkD2hsuAg+aXFp993HTTscJg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR03MB7568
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

T24gVGh1LCAyMDI2LTExLTI2IGF0IDExOjE1ICswODAwLCBIYW5rIExpb3UgdmlhIEI0IFJlbGF5
IHdyb3RlOg0KPiBGcm9tOiBIYW5rIExpb3UgPGhhbmsubGlvdUBtZWRpYXRlay5jb20+DQo+IA0K
PiBtdGtfZHBfcmVtb3ZlKCkgY2FuY2VscyBkZWJvdW5jZV90aW1lciB3aXRoIHRpbWVyX2RlbGV0
ZV9zeW5jKCksIGJ1dCB0aGUNCj4gSFBEIGludGVycnVwdCB0aGF0IHJlLWFybXMgaXQgZnJvbSBt
dGtfZHBfaHBkX2V2ZW50X3RocmVhZCgpIGlzDQo+IHJlcXVlc3RlZCB3aXRoIGRldm1fcmVxdWVz
dF90aHJlYWRlZF9pcnEoKSBhbmQgc3RheXMgZW5hYmxlZCB1bnRpbA0KPiBkZXZyZXMgcnVucyBh
ZnRlciAucmVtb3ZlIHJldHVybnMuIEFuIEhQRCBmYWxsaW5nIGVkZ2UgYmV0d2VlbiB0aGUNCj4g
dGltZXIgY2FuY2VsbGF0aW9uIGFuZCB0aGUgSVJRIHJlbGVhc2UgcmUtYXJtcyB0aGUgdGltZXIs
IHdoaWNoIGNhbg0KPiB0aGVuIGV4cGlyZSBhZnRlciB0aGUgZHJpdmVyIGhhcyBiZWVuIHVuYm91
bmQsIHdoZW4gdGhlIHN0cnVjdCBtdGtfZHANCj4gdGhhdCBlbWJlZHMgaXQgbWF5IGFscmVhZHkg
YmUgZnJlZWQuDQo+IA0KPiBEaXNhYmxlIHRoZSBJUlEgZmlyc3QsIHdoaWNoIGFsc28gd2FpdHMg
Zm9yIGEgcnVubmluZyBoYXJkIG9yIHRocmVhZGVkDQo+IGhhbmRsZXIsIHRoZW4gY2FuY2VsIHRo
ZSB0aW1lci4gRG8gdGhpcyBiZWZvcmUgdGhlIHJ1bnRpbWUgUE0gY2FsbHMgc28NCj4gdGhlIGlu
dGVycnVwdCBpcyBxdWllc2NlZCB3aGlsZSB0aGUgaGFyZHdhcmUgaXMgc3RpbGwgcG93ZXJlZC4N
Cj4gDQo+IEZpeGVzOiA0NjUyZTk1ZTdlYTYgKCJkcm0vbWVkaWF0ZWs6IGRwOiBBZGQgaHBkIGRl
Ym91bmNlIikNCj4gU2lnbmVkLW9mZi1ieTogSGFuayBMaW91IDxoYW5rLmxpb3VAbWVkaWF0ZWsu
Y29tPg0KPiAtLS0NCj4gRml4IHRoZSBvcmRlcmluZyBvZiB0aGUgSFBEIElSUSBkaXNhYmxlIGFu
ZCB0aGUgZGVib3VuY2UgdGltZXIgY2FuY2VsbGF0aW9uIGluIG10a19kcF9yZW1vdmUoKS4NCj4g
LS0tDQo+ICBkcml2ZXJzL2dwdS9kcm0vbWVkaWF0ZWsvbXRrX2RwLmMgfCA3ICsrKysrLS0NCj4g
IDEgZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pDQo+IA0KPiBk
aWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL21lZGlhdGVrL210a19kcC5jIGIvZHJpdmVycy9n
cHUvZHJtL21lZGlhdGVrL210a19kcC5jDQo+IGluZGV4IDk3NGM0ZmZmNi4uN2E1ZTM4MGZkIDEw
MDY0NA0KPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vbWVkaWF0ZWsvbXRrX2RwLmMNCj4gKysrIGIv
ZHJpdmVycy9ncHUvZHJtL21lZGlhdGVrL210a19kcC5jDQo+IEBAIC0yODY1LDEwICsyODY1LDEz
IEBAIHN0YXRpYyB2b2lkIG10a19kcF9yZW1vdmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRl
dikNCj4gIHsNCj4gIAlzdHJ1Y3QgbXRrX2RwICptdGtfZHAgPSBwbGF0Zm9ybV9nZXRfZHJ2ZGF0
YShwZGV2KTsNCj4gIA0KPiArCWlmIChtdGtfZHAtPmRhdGEtPmJyaWRnZV90eXBlICE9IERSTV9N
T0RFX0NPTk5FQ1RPUl9lRFApIHsNCj4gKwkJZGlzYWJsZV9pcnEobXRrX2RwLT5pcnEpOw0KDQpJ
biBub3JtYWwgZmxvdywgZGV0YWNoIGZ1bmN0aW9uIHdvdWxkIGRpc2FibGUgaXJxLg0KVGhlIG9u
bHkgY2FzZSB3aGljaCBkZXRhY2ggZG9lcyBub3QgaGFwcGVuIGJ1dCByZW1vdmUgaGFwcGVuIGlz
IHJlbW92aW5nIG10a19kcC5rbyBiZWZvcmUgcmVtb3ZpbmcgbWVkaWF0ZWstZHJtLmtvLg0KVGhl
cmUgYXJlIHN0aWxsIG1hbnkgcHJvYmxlbSBpZiB0aGF0IGNhc2UgaGFwcGVuLg0KU28gdGhlIHNp
bXBsZSB3YXkgdG8gcHJldmVudCBvdGhlciBidWdzIGluIHRoYXQgY2FzZSwgYWRkIGRldmljZSBs
aW5rIGJldHdlZW4gbXRrIGRwIGRldmljZSBhbmQgbWVkaWF0ZWsgZHJtIGRldmljZQ0KdG8gbWFr
ZSBzdXJlIGRldGFjaCgpIHdvdWxkIGV4ZWN1dGUgYmVmb3JlIHJlbW92ZSgpLg0KDQpUaGlzIGlz
IGEgc2FtcGxlIGNvZGU6DQoNCnN0YXRpYyBpbnQgbXRrX2RwX2JyaWRnZV9hdHRhY2goLi4uKQ0K
ew0KICAgICAgICAgIC4uLg0KICAgICAgICAgIGlmIChtdGtfZHAtPmJyaWRnZS50eXBlICE9IERS
TV9NT0RFX0NPTk5FQ1RPUl9lRFApIHsNCiAgICAgICAgICAgICAgICAgICBpcnFfY2xlYXJfc3Rh
dHVzX2ZsYWdzKG10a19kcC0+aXJxLCBJUlFfTk9BVVRPRU4pOw0KICAgICAgICAgICAgICAgICAg
IGVuYWJsZV9pcnEobXRrX2RwLT5pcnEpOw0KICAgICAgICAgICAgICAgICAgIG10a19kcF9od2ly
cV9lbmFibGUobXRrX2RwLCB0cnVlKTsNCiAgICAgICAgICB9DQogDQogICAgICAgICAgLyoNCiAg
ICAgICAgICAqIFRoZSBEUk0gZGV2aWNlIHVzZXMgdGhpcyBicmlkZ2UgdW50aWwgZHJtX2VuY29k
ZXJfY2xlYW51cCgpIGNhbGxzDQogICAgICAgICAgKiAuZGV0YWNoLiBNYWtlIGl0IGEgY29uc3Vt
ZXIgc28gaXQgaXMgYWx3YXlzIHVuYm91bmQgYmVmb3JlIHVzLg0KICAgICAgICAgICovDQogICAg
ICAgICAgaWYgKCFkZXZpY2VfbGlua19hZGQoYnJpZGdlLT5kZXYtPmRldiwgbXRrX2RwLT5kZXYs
DQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgRExfRkxBR19BVVRPUkVNT1ZFX0NP
TlNVTUVSKSkgew0KICAgICAgICAgICAgICAgICAgIHJldCA9IC1FSU5WQUw7DQogICAgICAgICAg
ICAgICAgICAgZ290byBlcnJfbGluazsNCiAgICAgICAgICB9DQogICAgICAgICAgcmV0dXJuIDA7
DQogICAgICAgICAgLi4uDQp9DQogDQpzdGF0aWMgdm9pZCBtdGtfZHBfYnJpZGdlX2RldGFjaChz
dHJ1Y3QgZHJtX2JyaWRnZSAqYnJpZGdlKQ0Kew0KICAgICAgICAgIGlmIChtdGtfZHAtPmJyaWRn
ZS50eXBlICE9IERSTV9NT0RFX0NPTk5FQ1RPUl9lRFApIHsNCiAgICAgICAgICAgICAgICAgICBt
dGtfZHBfaHdpcnFfZW5hYmxlKG10a19kcCwgZmFsc2UpOw0KICAgICAgICAgICAgICAgICAgIGRp
c2FibGVfaXJxKG10a19kcC0+aXJxKTsNCiAgICAgICAgICAgICAgICAgICB0aW1lcl9kZWxldGVf
c3luYygmbXRrX2RwLT5kZWJvdW5jZV90aW1lcik7DQogICAgICAgICAgfQ0KICAgICAgICAgIG10
a19kcC0+ZHJtX2RldiA9IE5VTEw7DQogICAgICAgICAgbXRrX2RwX3Bvd2Vyb2ZmKG10a19kcCk7
DQogICAgICAgICAgZHJtX2RwX2F1eF91bnJlZ2lzdGVyKCZtdGtfZHAtPmF1eCk7DQp9DQoNClJl
Z2FyZHMsDQpDSw0KDQo+ICsJCXRpbWVyX2RlbGV0ZV9zeW5jKCZtdGtfZHAtPmRlYm91bmNlX3Rp
bWVyKTsNCj4gKwl9DQo+ICsNCj4gIAlwbV9ydW50aW1lX3B1dCgmcGRldi0+ZGV2KTsNCj4gIAlw
bV9ydW50aW1lX2Rpc2FibGUoJnBkZXYtPmRldik7DQo+IC0JaWYgKG10a19kcC0+ZGF0YS0+YnJp
ZGdlX3R5cGUgIT0gRFJNX01PREVfQ09OTkVDVE9SX2VEUCkNCj4gLQkJdGltZXJfZGVsZXRlX3N5
bmMoJm10a19kcC0+ZGVib3VuY2VfdGltZXIpOw0KPiAgCXBsYXRmb3JtX2RldmljZV91bnJlZ2lz
dGVyKG10a19kcC0+cGh5X2Rldik7DQo+ICAJaWYgKG10a19kcC0+YXVkaW9fcGRldikNCj4gIAkJ
cGxhdGZvcm1fZGV2aWNlX3VucmVnaXN0ZXIobXRrX2RwLT5hdWRpb19wZGV2KTsNCj4gDQo+IC0t
LQ0KPiBiYXNlLWNvbW1pdDogZWJiN2E4ZGMxZTc0YzcwNWRhZmZlMTFjMmZhZjM4ZWMyNjI4Zjgz
OA0KPiBjaGFuZ2UtaWQ6IDIwMjYxMTI2LW10ay1kcC1ocGQtaXJxLTVmYzhiNmY3MmU2ZQ0KPiAN
Cj4gQmVzdCByZWdhcmRzLA0KDQo=
