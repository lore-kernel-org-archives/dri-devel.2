Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A1AD606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 08:42:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=QSpTE/iK;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=ZH+z7LDX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F64D10FE36;
	Thu,  3 Dec 2026 08:42:07 +0000 (UTC)
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 55FE010FE36
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 08:41:56 +0000 (UTC)
X-UUID: 6304b010eef511f1b9cf3d4034dccee2-20261203
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com;
 s=dk; 
 h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From;
 bh=kXSXr/yWewrC7v92OjWR36xWdhcp1/LzR+rq/6LOVyI=; 
 b=QSpTE/iKMvXkeFWxEtDTEuVKgTLm8bZbOTxQ8pZQ3orYPYNqPqmtPMUkl7hCkT4tjuxj09BLe+xOcCpM2ok8LYaTh6PWwLhLqj62VJ8bc8G9D1K9D/rJ/540NuB5/m2Y+nBQ1pT34x38jFyadgjS5S1w3jSKbbaVRdskj+zw6fw=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22, REQID:62575bb1-a332-4b58-8f2a-a498fa26ca59, IP:0,
 U
 RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
 release,TS:0
X-CID-META: VersionHash:d36851b, CLOUDID:e7a6677d-e552-4142-bb0e-5c768bfd3be3,
 B
 ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|136|836|865|888|898,TC
 :-5,Content:0|15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:
 nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,AR
 C:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 6304b010eef511f1b9cf3d4034dccee2-20261203
Received: from mtkmbs13n1.mediatek.inc [(172.21.101.193)] by
 mailgw01.mediatek.com (envelope-from <ck.hu@mediatek.com>)
 (Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
 with ESMTP id 469813713; Thu, 03 Dec 2026 16:41:52 +0800
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 mtkmbs11n1.mediatek.inc (172.21.101.185) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 16:41:50 +0800
Received: from SG2PR04CU009.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Thu, 3 Dec 2026 16:41:50 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nt5t+/ZwmGy5pcKoUJ295k1TC8XlD48pv6HF3eVOAGb87jIXudl1jas1kbPF7giMAEfyC7DKM7ppL0+7PkdAA5OQB7wIJSYC9LRSq7nutHhvz/VFTlpqloi6jIiF2gkcLOC4DxXszoMNqPwjqUYQ5kdIFsu0lST3roCj/ntD9Cu7l7QS+14dCNTndsW0hFPGqbpBHc4Sz001hB0pseSl1zo/mkZFy3UQJ9v13o293fgPeCxRI7UU/xwFIP7n8kHguN8foponoInadSJ1wOcByus2GtTz+GjWwsFwitEwdRQQcFBoL9DX9hr1c46SuMIFiYseOcKOcWiNY9wJf0kP9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kXSXr/yWewrC7v92OjWR36xWdhcp1/LzR+rq/6LOVyI=;
 b=O+chty8ScQ5sYX2SJsjL3a987py9+GkqRK1KTEig4vt7D37hP62S5G6dYDaHu5o/nz6sygQ1lX0AqQgTDxYwtD7xeSNONyPkFYOylfiEgVzhWRsfHaitftDtKl9wH+PBVelKVjV1iFymZhnDF+kUpiqk0dnA7LYm5bq8z44QxPpHXj5XgmNxENIa8aGTBCazwBboIAEMfbcURvJd/CycoqGtCzu9zS8NuDjD+Yj4WBNFxiM5LPLs4pF90YgkFO2ZvhiJkKO1mKjzDmrnrae8Ix+yhp8uiD5MxFwS+04QKR4vU7i6yk2AIljbF4IUejDcDbRWGxwZnHSVvPoQeOwwbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kXSXr/yWewrC7v92OjWR36xWdhcp1/LzR+rq/6LOVyI=;
 b=ZH+z7LDXhGzzDEZEDW0d3cKk73m0XdgHBslxxj6h6hQ0la8c0A41He/Is6X6HOaDxWmidnhg6+W1kvloOExahrp9Yqkdr+qeY/Ji1Je7JrLVnaRBc4uEkLxNMVNqoydNXgGQvgJcNg7ve7GgaZieXcq090MB8MnlWxFFEGV7b8g=
Received: from KUYPR03MB9902.apcprd03.prod.outlook.com (2603:1096:d10:91::20)
 by SEYPR03MB7536.apcprd03.prod.outlook.com with HTTP via P2P;
 Thu, 3 Dec 2026 08:41:46 +0000
Received: from KUYPR03MB9902.apcprd03.prod.outlook.com
 ([fe80::9598:2e59:20dd:960b]) by KUYPR03MB9902.apcprd03.prod.outlook.com
 ([fe80::9598:2e59:20dd:960b%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 08:41:46 +0000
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
Subject: Re: [PATCH v2 35/46] drm/mediatek: Add support for Display Output
 Processor component
Thread-Topic: [PATCH v2 35/46] drm/mediatek: Add support for Display Output
 Processor component
Thread-Index: AQHdE4ZvOaAp7bOCkEeLjb63NjnujLdL3TSA
Date: Thu, 3 Dec 2026 08:41:46 +0000
Message-ID: <a552f2a33e25226f57c99a2db9edfa0ce76a75d2.camel@mediatek.com>
References: <20260714114414.184512-1-angelogioacchino.delregno@collabora.com>
 <20260714114414.184512-36-angelogioacchino.delregno@collabora.com>
In-Reply-To: <20260714114414.184512-36-angelogioacchino.delregno@collabora.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.52.3-0ubuntu1.1 
x-ms-traffictypediagnostic: KUYPR03MB9902:EE_|SEYPR03MB7536:EE_
x-ms-publictraffictype: Email
client-request-id: 9f5289ac-dd22-4be4-ad43-44fdf6e7e23f
request-id: f1ff0682-ff34-44ba-6dd4-08df511943f1
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|7416014|1800799024|42112799006|366016|56012099006|261022105027099003|10067099003|261026140227099003|261021123027099003|261022075727099003|261102123227099003|261028144727099003|261021121427099003|261009223027099003|22082099003|18002099003|11063799006|4143699003|5023799004|3023799007;
x-microsoft-antispam-message-info: c1QFmO3aq2ZhwbZrgZD8QDik+lRwSVOggQcZO5l+Mal5l6A5RCbFsbOvz+OqYejHsFVvaeYtNtf6VswN54dcPrtTdMt3AqCre4jJyrxKc8rN+Nxyyeb+z2Hy+trdgLUYP0/1DUb+0F2GuLiJXGB6W4rDtZ8QlZWPy6uj9a+8HrMhy1YXeFdryxOnWBvMenZpT6nYyrWBcMns++TqGMaYqTEASzymn/jWegEop66BURXhypOpvQlBD6AVFAYhifLP7zS//LVqQ3A7mGU0PXD+KodyvqGCk/1cygm0J4m3hUirLwG0zP4rHIO3Zn8tPwwP28Kp9w90BfyEqA28nqxez+nMh6+wKQD4kjYu5Zy8MyRmFLKZ9LyVnhHEYqYYkRS2oYx6D2moWjZ6kPyCEq4CKgEXHR7UkZIeRYfFNJrfrGfP3/iT/l1UYfPUlhaXnOFJCwwWksiEzFT7XLwJgXAciWjAutNZdp2z+grH5NAfJSo8hmHrOygRiMMDtsGP6ZxEFVCqovKyl8/QdLZdQtJI986sPurdRIV961g96E32Wn4oRhIVFqXEljTe8TlK3mBTq/ZrGnyiHwlipa7y+4Y0edRpicAOpHQu2tVEp2aH5frf6Btwd3Mor+lYyciCRGO/ZyEPEpoqntQP+nDcztp+fqzoSTjNOZVR/hC4e6QWDoc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(1800799024)(42112799006)(366016)(56012099006)(261022105027099003)(10067099003)(261026140227099003)(261021123027099003)(261022075727099003)(261102123227099003)(261028144727099003)(261021121427099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(4143699003)(5023799004)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?MEZSTGlRRWdoUytFOHBZbzJIU0FWbFpzRTc5NU8vTTZEdURKaU9DQWtNWjhp?=
 =?utf-8?B?SFBGYkw3Ym9YdFlxWkpCOXlZck90eVhRY0JHZUwvNnVZZXdZVFNha3JpeUZa?=
 =?utf-8?B?RWZ0RFRaUllxR1pVNGF4RUpIc2FIVklSQko4NUo3Mkh2VmszbnpZVittTk1q?=
 =?utf-8?B?dU5VbmFpVWozVVIvQ0xtcTNXWW1XdHVjWUtwWGZNc2lQME9OSlBjcTREMUpv?=
 =?utf-8?B?TGlkZG1pWXVmMWxwaDFnUyt2VFp3OHZwR3pmRG5uOVJPL1BXTFJvdldNSXNt?=
 =?utf-8?B?NmMycUdUSUppUlFUTEdMK3haeHVjdml3TkhDMEZhUWFON2czdkhPWkxhM3pk?=
 =?utf-8?B?Y0F3Y1hhY1BwbE1lNy9tVndpU2pqSnNKS3N2ZmFUZEtoUWE4b2VkSVpuaUpV?=
 =?utf-8?B?Zm4ySGY3WUs5T0F6TVZRN2RCNGtseGtmRkhjbnZwaWNZQXNweVpxdWI2RWpD?=
 =?utf-8?B?cURpY1d4aGpJb1cwVFAwb25lWEFPQ0p5d0U4ODF4S1JhRXgxb2J3N1Eza1FG?=
 =?utf-8?B?NHFmZU9qRXpuNFEycFpkWGJXTGlrbjhUU21TMGI3bmhGUDdpYW5qeDRJL3Ay?=
 =?utf-8?B?N1AxK2xSbXRwM2k3b1ZNV0Rsek1UQUo3dStVUnlWeEl0VEhmMWFSOG9XSkJC?=
 =?utf-8?B?dmJlcUxjdjBSbUZTTFpkRmxncytLcUtxZEc2RXU2Q3h4RFRCdHR2SGZPY25m?=
 =?utf-8?B?MXQ0dXlpelkraEo0SGdaUDJST3FuQUttRjRMQXdBSndQb2FLRVlSN0kzRnBr?=
 =?utf-8?B?YXVGNnZwL1JHSjlGVlZQRTZYdlA5NStvNkNqMGVHOXplSkhPd3c3YmF3WGtn?=
 =?utf-8?B?UU5qVktlYjVlUGhsNWpSeCtVeFFCa0Z6OXd1ekVFWU9Mb2FHVVdRZlAzL2NJ?=
 =?utf-8?B?ZGtxQndFSGYra0xWanlmalJEZ1o4Z0hLODRKRHZtUXVoTmNmWDRhYVIyQ21o?=
 =?utf-8?B?WVpMRGV2YjJtV3ZuMUkvdEpFRmFYM3kzSVhvOWFKdDl3cHZlTjZMRzdDd0Vs?=
 =?utf-8?B?MjRDaUc1VStIYS96WVBUNDVQREdPZFh6QmdaUzFUTmNrS0hiSGJwWE9IbTRD?=
 =?utf-8?B?ditrUWhqU0ZiRnpBVnIvdTM3dWxCSmI0TDZXOHRubFJMWUZWNXBJZllpdGpE?=
 =?utf-8?B?OUE0WlEyaGlPbVBmcTRxWnhPb0crcDdyZlk5Wml4YUg4Rld6Yjc0Mkl2Q0hl?=
 =?utf-8?B?aTVpMTd0OVAycGdZRmx4MHlPaWlTZ1JseWJIR21uUjB1QTZEY1h3Zy9KMStw?=
 =?utf-8?B?Wk9PUGdYWkJXVnhZdGtSTTVNOEJTOVloRG1URStxSkFPM1h2K3NtelB5Z283?=
 =?utf-8?B?WW9aMnNaSDBZRnFVQ2lnbVVEMFQ0ZlNDQVFmNXYvcHVxQkVGdGk5bUZEOE1I?=
 =?utf-8?B?ZTYvckcybklvMVhJYXpYSmFFOG9xZ05mblBQZXp1Qm9TdElTQ3IwdEVHWmlG?=
 =?utf-8?B?VVU2R1o4RExRSzlsdDJNOVFuTENMeVQ1eDNnbTFiaGRpd0lQYlV2YTZWeEJr?=
 =?utf-8?B?Z3E1TXoramdqYUZhNzRmdGg5NmVJMkFyenY2QmxrcUorSW9jYTNabUhvY25T?=
 =?utf-8?B?RmQrVE5UOUl3L3dHdmRhUnpvTXVzTUpWRmFPazhGbXJCTVU4SGdqQW5yUmlu?=
 =?utf-8?B?aFBaUGYxeHJaWTliUEdRQmZsUEpVRy9DTHAycGZXekN3bUdNUzgzMmJYdi9a?=
 =?utf-8?B?cnhGUXR4a3RCL00zZVdjSXlWYlE3dUN4ZGNoZU8vUDJ6SkYzQmNuQ2hDVm1Q?=
 =?utf-8?B?ZmRXN2M1cys3NGUwbWJCcld0WHB4Y2M3YjJ4TE8xZDI3elVjUXNvUjVFUzQ3?=
 =?utf-8?B?dTZNSnQ0bjVJU0p6V0syOCtSSHV4V3M5anF2Y3pkWXVnWXBmY2dBZDFhWWZP?=
 =?utf-8?B?Zmxodmt4UDNkdGl1bVJ1b1BXcS9DcXZuc0xIa3RHZm1sMHNPajVXZGNENDZG?=
 =?utf-8?B?SnpFVzlKRG9SdWFHMHJ5blBoYUxtamRkN0U2bGZkeUpvQ0tvVjlnbmk3Sk5o?=
 =?utf-8?B?YTloTzdBVDNLekFWMVVKZnBEMVRnSlA0Tk01SGlFVDBVbUlRRER5S0txTFpQ?=
 =?utf-8?B?SWRwQVpUY1hJQVpIeWRJZ24wZTAxZWdZRTFRV25rYTd5SHdOallPeGFLanA2?=
 =?utf-8?B?OGFGdHpOaTJWNHVzT0VHTWFBV0cyekYwT3BnZkNnSGxGSUpFc3EzVzRWbEZr?=
 =?utf-8?B?SE43VmdES1VrVFJuc2pQTEVYRTY3VmltNi81T0Z6QjAvYUZFSWhmZEJEWjVN?=
 =?utf-8?B?Y0F4d29yZlVSWWxXUVBpZ3loUkNDMW1mNHdKR0xtZHpVWXNIQUhjNmJNSWcw?=
 =?utf-8?B?U0pnRU9oQitZQmQ5Y1dkU0VRdU9FdWZGN09pTndxSDl3aENpQXlKdz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <3ACA40D2E0B71D4591A7BC2EA0227376@apcprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Z60RB1rPEXfdIvj5dLFzeebt6q+Y/EZ8j7LdErhwyjhgCuqWly9YjsCHKs09Ntt+LOzwxDHqPN4crTgsZcQuVPnSnnoeGt4fRqKMsgrRbYmbYsogttzjhJ7Moz+s7nF5WlYsFx4z4hCZCYlj0fgECenYInbKIgBoly35FbPnuq6lKz1HvX3KSHWizKsAkPQhntrKK1Lrwq4Q0Kh429lKrfSg7FEcemVUJJdXuSr3ceiWkX3ZGhL3JrR928Vm3LatgB3SVNthkk5jgtvVXzQvNOLOU7t28fhhoO/9HbRBnaK8Q0tEWDBKFr3NsizSCj07ohNsntH3GICJ8K0sHU6gFQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: KUYPR03MB9902.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f1ff0682-ff34-44ba-6dd4-08df511943f1
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 08:41:46.5264 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 0XNn1on65Ty1C6Od+fYigSinTd6pzlB+q7ruf4agCsLcdkvGgRJ0W6bZaLfGHvcHQf7gaykpx1XCakhNde9tKA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR03MB7536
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
ZWdubyB3cm90ZToNCj4gQWRkIHN1cHBvcnQgZm9yIHRoZSBEaXNwbGF5IE91dHB1dCBQcm9jZXNz
b3IgaGFyZHdhcmUgY29tcG9uZW50LA0KPiBmb3VuZCBpbiB0aGUgTWVkaWFUZWsgS29tcGFuaW8g
VWx0cmEgTVQ4MTk2LCBHZW5pbyBQcm8gNTEwMCBNVDg4OTQsDQo+IERpbWVuc2l0eSA5NDAwIE1U
Njk5MSBhbmQgb3RoZXJzLg0KPiANCj4gVGhpcyBoYXJkd2FyZSBoYW5kbGVzIHRoZSBwb3N0LXN0
YWdlIG9mIHBpeGVsIHByb2Nlc3NpbmcgaW4gdGhlDQo+IGxheWVyIG92ZXJsYXlpbmcgcHJvY2Vz
cyBhbmQgaXMgYWxzbyBjYXBhYmxlIG9mIHBlcmZvcm1pbmcgZ2FtbWENCj4gY29ycmVjdGlvbiwg
ZW5zdXJpbmcgdGhhdCB0aGUgcGVyLXBpeGVsIHZhbHVlcyBhcmUgd2l0aGluIHRoZQ0KPiBleHBl
Y3RlZCBnYW1tYSByYW5nZS4NCj4gDQo+IFNpZ25lZC1vZmYtYnk6IEFuZ2Vsb0dpb2FjY2hpbm8g
RGVsIFJlZ25vIDxhbmdlbG9naW9hY2NoaW5vLmRlbHJlZ25vQGNvbGxhYm9yYS5jb20+DQo+IC0t
LQ0KDQpbc25pcF0NCg0KPiArc3RhdGljIGludCBtdGtfZGlzcF9vdXRwcm9jX3Byb2JlKHN0cnVj
dCBwbGF0Zm9ybV9kZXZpY2UgKnBkZXYpDQo+ICt7DQo+ICsJc3RydWN0IGRldmljZSAqZGV2ID0g
JnBkZXYtPmRldjsNCj4gKwlzdHJ1Y3QgbXRrX2Rpc3Bfb3V0cHJvYyAqcHJpdjsNCj4gKwlpbnQg
cmV0Ow0KPiArDQo+ICsJcHJpdiA9IGRldm1fa3phbGxvYyhkZXYsIHNpemVvZigqcHJpdiksIEdG
UF9LRVJORUwpOw0KPiArCWlmICghcHJpdikNCj4gKwkJcmV0dXJuIC1FTk9NRU07DQo+ICsNCj4g
Kwlwcml2LT5yZWdzID0gZGV2bV9wbGF0Zm9ybV9pb3JlbWFwX3Jlc291cmNlKHBkZXYsIDApOw0K
PiArCWlmIChJU19FUlIocHJpdi0+cmVncykpDQo+ICsJCXJldHVybiBkZXZfZXJyX3Byb2JlKGRl
diwgUFRSX0VSUihwcml2LT5yZWdzKSwgIkNhbm5vdCBnZXQgcmVnIHJlc291cmNlXG4iKTsNCj4g
Kw0KPiArCXByaXYtPmNsayA9IGRldm1fY2xrX2dldChkZXYsIE5VTEwpOw0KPiArCWlmIChJU19F
UlIocHJpdi0+Y2xrKSkNCj4gKwkJcmV0dXJuIGRldl9lcnJfcHJvYmUoZGV2LCBQVFJfRVJSKHBy
aXYtPmNsayksICJDYW5ub3QgZ2V0IGNsb2Nrc1xuIik7DQo+ICsNCj4gKyNpZiBJU19SRUFDSEFC
TEUoQ09ORklHX01US19DTURRKQ0KPiArCXJldCA9IGNtZHFfZGV2X2dldF9jbGllbnRfcmVnKGRl
diwgJnByaXYtPmNtZHFfcmVnLCAwKTsNCj4gKwlpZiAocmV0KQ0KPiArCQlkZXZfZGJnKGRldiwg
Ik5vIG1lZGlhdGVrLGdjZS1jbGllbnQtcmVnXG4iKTsNCj4gKyNlbmRpZg0KPiArDQo+ICsJcHJp
di0+aXJxID0gcGxhdGZvcm1fZ2V0X2lycV9vcHRpb25hbChwZGV2LCAwKTsNCg0KT25seSBzb21l
IG91dHByb2MgaGFzIGludGVycnVwdD8NClNvIG9uZSBwaXBlbGluZSBtYXkgaGF2ZSBtdWx0aXBs
ZSBvdXRwcm9jPw0KSWYgb25lIHBpcGVsaW5lIGhhcyBvbmx5IG9uZSBvdXRwcm9jLCB3aGVyZSBp
cyB0aGUgaW50ZXJydXB0IG9mIHRoZSBwaXBlbGluZSB3aG9zZSBvdXRwcm9jIGhhcyBubyBpbnRl
cnJ1cHQ/DQoNClJlZ2FyZHMsDQpDSw0KDQo+ICsJaWYgKHByaXYtPmlycSA+IDApIHsNCj4gKwkJ
cmV0ID0gZGV2bV9yZXF1ZXN0X2lycShkZXYsIHByaXYtPmlycSwgbXRrX291dHByb2NfaXJxX2hh
bmRsZXIsDQo+ICsJCQkJICAgICAgIElSUUZfTk9fQVVUT0VOLCBkZXZfbmFtZShkZXYpLCBwcml2
KTsNCj4gKwkJaWYgKHJldCkNCj4gKwkJCXJldHVybiBkZXZfZXJyX3Byb2JlKGRldiwgcmV0LCAi
RmFpbGVkIHRvIHJlcXVlc3QgaXJxXG4iKTsNCj4gKwl9DQo+ICsNCj4gKwlwbGF0Zm9ybV9zZXRf
ZHJ2ZGF0YShwZGV2LCBwcml2KTsNCj4gKw0KPiArCXJldCA9IGRldm1fcG1fcnVudGltZV9lbmFi
bGUoZGV2KTsNCj4gKwlpZiAocmV0KQ0KPiArCQlyZXR1cm4gcmV0Ow0KPiArDQo+ICsJcmV0ID0g
Y29tcG9uZW50X2FkZChkZXYsICZtdGtfZGlzcF9vdXRwcm9jX2NvbXBvbmVudF9vcHMpOw0KPiAr
CWlmIChyZXQpDQo+ICsJCXJldHVybiBkZXZfZXJyX3Byb2JlKGRldiwgcmV0LCAiRmFpbGVkIHRv
IGFkZCBjb21wb25lbnRcbiIpOw0KPiArDQo+ICsJcmV0dXJuIHJldDsNCj4gK30NCj4gKw0KDQo=
