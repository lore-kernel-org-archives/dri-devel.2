Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CFA0606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:47:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cadence.com header.i=@cadence.com header.a=rsa-sha256 header.s=proofpoint header.b=B69qTVsx;
	dkim=temperror header.d=cadence.com header.i=@cadence.com header.a=rsa-sha256 header.s=selector2 header.b=PyI7VDTi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D62910FC53;
	Tue,  8 Dec 2026 15:44:41 +0000 (UTC)
X-Greylist: delayed 2059 seconds by postgrey-1.36 at gabe;
 Mon, 07 Dec 2026 15:19:13 UTC
Received: from mx0a-0014ca01.pphosted.com (mx0a-0014ca01.pphosted.com
 [208.84.65.235])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 400E710E5B6
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 15:19:13 +0000 (UTC)
Received: from pps.filterd (m0042385.ppops.net [127.0.0.1])
 by mx0a-0014ca01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7CkiGk1642389; Mon, 7 Dec 2026 06:44:32 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cadence.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=proofpoint;
 bh=YFxJ0KNVk2z2dmPqk4ejsWlJOT2qgcVUhBTNFpl+doM=; b=B69qTVsxhVkl
 O7vbr+YdhGHTFpuSjwS7ML/IFLK9lglK07L0YUwGsd/AM+9hj4fA3qckxyld7nM4
 fVIasrXNka5qtXlKW9IgiZZxX37HGE9iXBz0QckmIEXafOIGB8zE7WFMvyRURCsG
 k7Udyc5TZYJ15BINN/fPWa4uAnq71i/CZbSmxuUm4l0Yr///CiEWe2cTCNXSiGRJ
 aCggi6rPjxGoDMZLBHk1ln+6i//z8JUZ8STwZS99DH1vi5a56Dqt5ailDI3N7Z4C
 ZHegh1QUtdc8aCW24Z+t99f+RvHmuC3ovIJGsFy/OigCaRWRk8vXbGLTJazmgecT
 0UwI+3+bEA==
Received: from bl2pr02cu003.outbound.protection.outlook.com
 (mail-eastusazon11011057.outbound.protection.outlook.com [52.101.52.57])
 by mx0a-0014ca01.pphosted.com (PPS) with ESMTPS id 4jcg1x0xbm-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 07 Dec 2026 06:44:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VNxY0cwP/vYIPzsyJp8chlc0rlaflXbBDSdoXE3Qdbkh45YhmGqBwMSNrlVVdCL5RFGjeu7fCKHO4R4c5Vt+HFTor/tGdQtjGkzCXrRpwclEQQW3uT49NdTPAPBSs1vAb6aQL2aoU5TZHVoSucATSG5xwQE1Rh4n2xGpb9woJYEThZuHQrrkr1ogoMDqSkMKhHromN2jHrZkhKaFCERLu2x5+JDMwh9rRCpavu9+eUbG5Xlf1Hy+ChMhkxHCGAC7OhQNGtdntCiSgRHz6MC4a1mwc9HXvV3RofZj6xzfUerfQ5yYhukiVBiC641+lTJMtYiz7dUZtNk0S09+brobgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YFxJ0KNVk2z2dmPqk4ejsWlJOT2qgcVUhBTNFpl+doM=;
 b=AgIiDRGpQDdSQPFWYlembJtResoniiCRNGutGRQQuC0vhdoP73jjvG8S7LopU4pRouxqgEBu4YZ9lgA21CbsCoNOpE8kgDlUKvTWJuom/TJgWQ/Aeqyh5j7luWK7ZzLyM9bUfWECxk/KctmWidmIoN+EEhJGGyE/EY2pjOvs6WooXXGoXTucWCZJj9q4dD/bM6SDp2zbB//bh2zxl67Ml933ibRol/V410MxMSsoPzkzS2tEZ2KZMXrWV3pNrYwc3jN4h0DBEfeGSiyHyOvCm+5kPoTkak54Qa2u3/8XfjaKcOGaLJyFoAeO6U7ggN04KilDIGJ2ZhPCPZI82U5RDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cadence.com; dmarc=pass action=none header.from=cadence.com;
 dkim=pass header.d=cadence.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cadence.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YFxJ0KNVk2z2dmPqk4ejsWlJOT2qgcVUhBTNFpl+doM=;
 b=PyI7VDTidiqWafslQ7WYl3NWnkUtL0CYm5xkYokEFPWIvFeQX6Nnv8/b9UPvdoo3WpDWNsH4R6+G6T2dbEowGIVFayYm0KSRXrT+IgKZbLDz1PRZaPiUMKH+Ige3tzsAxreJ02yUn7q32XBiNlzDPn/JnCGjTgTEU7CKqU9ZhIRW8KdaT78hxeuW3Qq8hvhmVbUbgIP+/2H0NJ9oI3HrEnhq8e1OMrnrMtHZ73B+7HqvB5EfYQScms7Bq/2a7V09SJ9bnlyQMnEWqWoHXjfok6yUssH4/iO0RCTh0HBldHVZ9QlbN/ixk1bv6EVds+ZoRsMcoJr4gGqzXPmfTpVMsQ==
Received: from DS0PR07MB11686.namprd07.prod.outlook.com (2603:10b6:8:28e::5)
 by LV9PR07MB11359.namprd07.prod.outlook.com (2603:10b6:408:2e6::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 14:44:29 +0000
Received: from DS0PR07MB11686.namprd07.prod.outlook.com
 ([fe80::1b48:3f69:7c6a:413e]) by DS0PR07MB11686.namprd07.prod.outlook.com
 ([fe80::1b48:3f69:7c6a:413e%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 14:44:28 +0000
From: Swapnil Kashinath Jakhade <sjakhade@cadence.com>
To: Benjamin Robin <benjamin.robin@bootlin.com>
CC: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, Tero
 Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Siddharth Vadapalli <s-vadapalli@ti.com>, Andrew Davis <afd@ti.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 "thomas.petazzoni@bootlin.com" <thomas.petazzoni@bootlin.com>,
 Chintan Vankar <c-vankar@ti.com>, Abhash Kumar Jha <a-kumar2@ti.com>,
 Thomas Richard <thomas.richard@bootlin.com>,
 Gregory CLEMENT <gregory.clement@bootlin.com>,
 =?utf-8?B?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>, Tawfik Bayouk
 <tawfik.bayouk@mobileye.com>, Vladimir Kondratiev
 <vladimir.kondratiev@mobileye.com>, "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>, "devicetree@vger.kernel.org"
 <devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>, "linux-phy@lists.infradead.org"
 <linux-phy@lists.infradead.org>,
 Dmitry Guzman <Dmitry.Guzman@mobileye.com>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>, Milind Parab
 <mparab@cadence.com>
Subject: RE: [PATCH v2 06/22] phy: torrent: fix `RX_DIAG_NQST_CTRL` register
 address
Thread-Topic: [PATCH v2 06/22] phy: torrent: fix `RX_DIAG_NQST_CTRL` register
 address
Thread-Index: AQHdgm80+XpkJHeSU0yn30ORFHlwhbdMua9ggAAw8wCABGN+AIAAWzzQ
Date: Mon, 7 Dec 2026 14:44:28 +0000
Message-ID: <DS0PR07MB11686B1D605E3E79C7AC798FFC5572@DS0PR07MB11686.namprd07.prod.outlook.com>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
 <DS0PR07MB11686704DF7F405A563D54C1FC54A2@DS0PR07MB11686.namprd07.prod.outlook.com>
 <h4JgwitLRBSdcLppi-K_Xw@bootlin.com> <1Gxpa8K2QaG14Y43brM5XQ@bootlin.com>
In-Reply-To: <1Gxpa8K2QaG14Y43brM5XQ@bootlin.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-dg-rorf: true
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cadence.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS0PR07MB11686:EE_|LV9PR07MB11359:EE_
x-ms-office365-filtering-correlation-id: 07b69330-8ed3-4a13-8c89-08df547098bf
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|7416014|23010399003|376014|1800799024|11063799006|4143699003|261009223027099003|261021123027099003|261021130227099003|261021135927099003|261021133027099003|261021121427099003|4133799003|22082099003|18002099003|261102123227099003|56012099006|261026130827099003|261022115727099003|261022113327099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261026135527099003|261028144727099003|10067099003|38070700021;
x-microsoft-antispam-message-info: M1CojlfpncFFRkO9iv6/ene4ZiKKOkR4QWJv6g0uyIk+iiIwsQAujsUzi/jY2z9msjeg4QYZxVJvwo7cK0JLQdSjV5JK5l9nYdexpWUgcMky6elxlsA0QTbewfwnZh6jwApGLMoN9qg9CrdBI/5J2uvb6qEujlmK4IAyMJy9eCrDZGdLqGJ8aAVVFqNnmUot9fUaYwERFkzY74RxxA1GEEGDpW76LOxU2fHLdUlLfpTSrm5a3JU5RjmMCiLp87x8RjSQtyVc/EMie8/IIrskXVHvg1exeBLXQxCA/gsgBTVLTNefXsl1M2HTRgTT8wTts9uqVtjlekebh4IxvzQYGF84rS7Vcl7tvGas0SVcOwditnMYTYgxybz8ihZsIcMiiKkfCgpC8MxpWpfyexzpguMAS9GPBbTX182t9PT1LwbONS64jRW2cpUN4Kys6jQN5cPr/NgSzxfOw8XAzED/u5jRDY4buOTgIVJ3N+oekXZpuumXxJXizRPUA3hd82Jq2NmheiXQdYH3CvV4DV5FZLKfxRXH4tGgtptqq/o+v0N5nhbT/Nlydx69QwMr25UHEhsaKkHfe617pxgvnTc19tLkWQMSztz4wD/JGlZlb2k/K01WPHw4b66C2+SaUR18w/oWIOYekOchbadkRDOkGrq3f23Y2pP8aBltH73577w=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR07MB11686.namprd07.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(7416014)(23010399003)(376014)(1800799024)(11063799006)(4143699003)(261009223027099003)(261021123027099003)(261021130227099003)(261021135927099003)(261021133027099003)(261021121427099003)(4133799003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026130827099003)(261022115727099003)(261022113327099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261026135527099003)(261028144727099003)(10067099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?RlVhNmxORGs2b3JkTDV6NlI2Z3hNM0tMNDZsYXhDRVZJNFJVcHJuakhiMEN4?=
 =?utf-8?B?RjdPWEI1bFJ1UUZhQnRJajJHWllWanEvbkJudDRNSWZPN2l3Ym5Gd05YSkxS?=
 =?utf-8?B?dy9pL2ExZHdGNVV2QjVtdWRMRWFpbmVUVzRFNVhJRkQwK0d4MVJNa2FLQVIv?=
 =?utf-8?B?ZCtXQ0grZ2luYlVqQ3UyeUJ4b2Vvd2lRVWJCbWdzcHZLYXhMMmc5dTBoWi91?=
 =?utf-8?B?NXg2ZWJ0aW95aGd4Uy9zN0tBUWlESXVJanc1bGJZVEZ6NWl6UjNSSlhoQ3By?=
 =?utf-8?B?bk14QTZIZzFYam5WY05VcFgvV0NkcGpMRHlkWDY4dXlvaXMxVCtwRzhQSWN4?=
 =?utf-8?B?a0NTQ2lSWVE2ejFaQjV6cDJsWkl1eFJhSWFOWVRSTGhnV2krbGR1ZnhDSFFG?=
 =?utf-8?B?bitRWXNraHRVUjN6TGJaSFZHdkMvWjc4UXVMS0p3YUFwTlJLb0JHT055bGRB?=
 =?utf-8?B?T2Zrd3dhbUhiSzRDZEo3bzFzVE5NQ3RJaVVQRGpDeUt0bDhiMDc5ZkxTd3Iz?=
 =?utf-8?B?ek42RDBxME1YdjNtaFNrZHBsVWdIYnE5Sll2Qm5HQ1JueGcrVGdSSXZkT1A1?=
 =?utf-8?B?SkFTY3Z0cEtMVmFJKzMvOFhraVBBSHVJWExxY1pJNGxVRmZRR2NFT1ZoYnNh?=
 =?utf-8?B?ZUNVNTBkNFpwSzFXeEhyZUdoL0JPc2QzakdEWlQ3NHNJUDhJaDNsSi9CQzYy?=
 =?utf-8?B?M2lSQnQ2cUFIM1NmWmZVTlNMdDhzMy9UR040R29xVitZd2hLZ1BIRk9qbzBN?=
 =?utf-8?B?TTZBUzRUT0N4Tkx0MUFjL3RKcEFWVzBVcXRNZTl6SWRiUUhBdzV0MnVMWk9h?=
 =?utf-8?B?eHBXLzJsKzhiRHlYRGxzUkYrTm92WXR6VUJHVE1vUDRNU1lzYkltMUJtczJB?=
 =?utf-8?B?UjU0UHJVdlZRL0lUVDlvZkk3dWZZOVJtQzl0REpkK083UW5pSktLVWdURHFw?=
 =?utf-8?B?eTRoOEZxcnZXaXdhd2R6WnpIaE1PV2oxSGRGcHBObGtpdysvNzlkSkg2T01j?=
 =?utf-8?B?QzBYWXVWckUzeVhNZkhtSTcwb01BU1pTbVVwRG9nSmlRSWZkWHJpSUVZeVJj?=
 =?utf-8?B?a29PRjBSVXMxS1dIOTlQMWF6SlhsVHFsMDRkL3kwZ3hqVDM2eFo1dC84WENR?=
 =?utf-8?B?b3lQZElLY3dteGdBb3BHVkZJeDNZSXFMZUkySjdDTVRGTmV3WTFyYUdmbDFi?=
 =?utf-8?B?TWdtdHZLK3UxODExRDQ1MHpUNmlUZlN6Y0Nkc0o2V3JBa0lPNUN6eDBqaU5I?=
 =?utf-8?B?clhmVUtlbllBcHJBUzI1K2JlS0tjYTFNcHZIYm5tb01BMnU5bnpoVXd0TFUy?=
 =?utf-8?B?N051cktmVFJtUVNZVHZVbEpSVmdlbkRaRWpTM0tLWUljMmt2MElVNS9yTERr?=
 =?utf-8?B?VWVRZGVlazA5NnVvVHJzcnhDdlZtN3RkeitJTHVTRVdURmNLOHZBWjlUcVdL?=
 =?utf-8?B?cmJrT1dmby9LVzVuTUsvTnI0Z09WMlcyS3I3U2JxbXVLQ015dlQ3ekdIaTBE?=
 =?utf-8?B?VWlUcVE0Z2srQUVhVEdGaHZVQUloOE1FVXVFSjZvVC93Zmh6VTdGUkJJTjFn?=
 =?utf-8?B?eisyMVFLODYvWjlGb1dHOFc1Z1QraXlnQ1FIUEpXc0hDT3RQalp0aVpBNHhw?=
 =?utf-8?B?QnZFK2RUK3BaT09PMVRxZitoSit1eW00NTh5cXRkSkxjdjhhZXRGcGd6dHlR?=
 =?utf-8?B?NkNGWXQxenpKSGRMYVBsNlZkSkRabTFVb2lLMDJ3TnNpT24zenVHSjR1ckdF?=
 =?utf-8?B?QlhJY2RHTDJCQnYwM0JrSWVNdG1rdE11UThPMzN3OEJMYlBIclNJYjFSNCt3?=
 =?utf-8?B?anZzU1VOakpPUStxUjkxcmZsd29FL243VjQxVDlmaG52NEdTZGlGNEZOdmNy?=
 =?utf-8?B?cDZ0Mm5RT29QWGVFb0x5K0J3ckh3bGQwU00yS3JrMDU5ak5wUjlEckpWSGdi?=
 =?utf-8?B?N3RZWGJzczhzWW43U1RZTGRPa2xxRHkwZXFXdm01RmlTWVdkK1J1b2FzTEYw?=
 =?utf-8?B?OFdtaTMzMno4ZUxxTmllRHJqMlh1TVBmZmdDSThwSUMrUktVa2dVY3NRY1Zx?=
 =?utf-8?B?N1U4UkFkS2o2Qi96VGZEakJwMVVtbnNIMXhUUmpXOHZmajcwV1JzNHRMaFNE?=
 =?utf-8?B?SmlDKy9Rb2txVTcyMmUxNXFqNG0ya3Z5SjVuc3U4YVpYcll3L2JGbTFpT3RP?=
 =?utf-8?B?czR1U3o0MFJaQWh0bHVvQU01ckVnRzJNaXB5My82RHIrUm9zN3FsL3JVQ1RX?=
 =?utf-8?B?UzU1RXNCSFE0L0IveEE4Z3hBb2pTUmUxZkVZbThrMDdZSGpSdUJtRGhZL0RW?=
 =?utf-8?B?NFUwRU9uWUtmMW9lTFlIVnQ2bkxMTm5SSHdvWkZZcDZvUmVOdFZLUT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: N3KrM12VDrxtwzc1dbLjiFYVjxCPAWEDsgJSp0BtBmIX8X/VbLZuatII2x1ASF7PQM3YytEWxlYNqc15TlITqDY4TLIIyFYbX6gEj+Hq+DtYgesCev6x1C+FT0OWRwnkm+mXp9AkL/ZtP81+xmz3j9MVbtzLhjCpkMH859ZlKjUPFiTvASw61tmmVTC6E+zUhotza4CBoDBpYH5LSiJ/Nftb73wWeeBKkxyzocZCwcVWCxrWILLcIfCN3LavlYqcndaOISAqx7V03IJ9+18jvMT6ZucvMLOVY+stq8s82TRq/Fb5weQP07gZ6rVTRzpYYFeUgkdPskpSV8WPVavayA==
X-OriginatorOrg: cadence.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS0PR07MB11686.namprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 07b69330-8ed3-4a13-8c89-08df547098bf
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 14:44:28.5074 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d36035c5-6ce6-4662-a3dc-e762e61ae4c9
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ZQnfOWZCM40SXm7Ros0EcX0RMljfX3vNVKFOMUS25jDgo6uuk6N4OHjl7+Hu0SHl5LJdFEuNy/YIOUcEaUYkSD5KuK7CjjS32LrC6PQtpcw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV9PR07MB11359
X-Proofpoint-ORIG-GUID: ZVvINOXu9g41RLe5eksVJi3IeOCr5s_f
X-Authority-Analysis: v=2.4 cv=QcLzLcbv c=1 sm=1 tr=0 ts=6b16c650 cx=c_pps
 a=bfgH+ppKqINVbCevKhl9Eg==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=Zpq2whiEiuAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=W8fx6O4W8wtO2w6lYej3:22 a=jPItpJ3sizTKmla2ehJN:22 a=uherdBYGAAAA:8
 a=P-IC7800AAAA:8 a=Br2UW1UjAAAA:8 a=sozttTNsAAAA:8 a=VwQbUJbxAAAA:8
 a=QyXUC8HyAAAA:8 a=KKAkSRfTAAAA:8 a=P1BnusSwAAAA:8 a=pGLkceISAAAA:8
 a=JvO64EORAAAA:8 a=JfrnYn6hAAAA:8 a=e5mUnYsNAAAA:8 a=SFNvCcIH4QIYACynO4UA:9
 a=QEXdDO2ut3YA:10 a=d3PnA9EDa4IxuAV0gXij:22 a=WmXOPjafLNExVIMTj843:22
 a=cvBusfyB2V15izCimMoJ:22 a=D0XLA9XvdZm18NrgonBM:22 a=Qz6KxWHdQ2_aS5WpiCfK:22
 a=1CNFftbPRP8L7MoqJWF3:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OCBTYWx0ZWRfXwfPiP1waQHjd
 vychpgSqrSreQ7Ao8LMubVMiKUb2sJZXn7OEswcBhzMsJ6030uMZG1NEmeaAlo6cDBNHCcujdN5
 9qT76YW2kxew4PNBxZtN+2APP9AdkYCbWHfSH4dTWwdxFnXiJj+6
X-Proofpoint-GUID: ZVvINOXu9g41RLe5eksVJi3IeOCr5s_f
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OCBTYWx0ZWRfXxGa22lxKBDBy
 BPUhggCboU4dehl/p2zw94Ix/PgERAprc9OppHgfgPe1aTJuGvtqrS1TyVeXnLxGrOQUh8oH1m5
 FMuVyeFMHw3HX566kaRVXihbFC6bmiN+zfv4fK6vKrWiF5OO6uOVNwO+6PaFlOYI1OuipJnlzFX
 B3Vs9KZraEgildhsALgfszOevewq0ejaSHnwlq6aKDDo2hv07dBMB0rIbbLVePFEapidCryMHUF
 YGyBJcvTxx+l3TYMdq+C+vZrhZiZZDDDo++6i+IZYO4or+KEXvb6Pz95B0VTowvtckR3SwtzHgZ
 8Qkpw2ijPqhLsthY+jvfzoOjFIhBP6hMpAOS7vynfvb5Jk2TIANMwa2V8xCpgAFx+DzBM+z3WeK
 4yLuaL+QJ+56xlx6aP461OmrIs0BMiiAcLLYkZlRs94OR+OcG4D7L5XRWV7bxvLFfPsPdjZ0Xx4
 b7CyMcikBv10/VjPDuQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_check_notspam policy=outbound_check
 score=0 priorityscore=1501 lowpriorityscore=0 impostorscore=0 bulkscore=0
 malwarescore=0 adultscore=0 spamscore=0 clxscore=1015 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070048
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogQmVuamFtaW4gUm9iaW4g
PGJlbmphbWluLnJvYmluQGJvb3RsaW4uY29tPg0KPiBTZW50OiBNb25kYXksIERlY2VtYmVyIDcs
IDIwMjYgMjozMSBQTQ0KPiBUbzogU3dhcG5pbCBLYXNoaW5hdGggSmFraGFkZSA8c2pha2hhZGVA
Y2FkZW5jZS5jb20+OyBNaWxpbmQgUGFyYWINCj4gPG1wYXJhYkBjYWRlbmNlLmNvbT4NCj4gQ2M6
IE5pc2hhbnRoIE1lbm9uIDxubUB0aS5jb20+OyBWaWduZXNoIFJhZ2hhdmVuZHJhIDx2aWduZXNo
ckB0aS5jb20+Ow0KPiBUZXJvIEtyaXN0byA8a3Jpc3RvQGtlcm5lbC5vcmc+OyBSb2IgSGVycmlu
ZyA8cm9iaEBrZXJuZWwub3JnPjsgS3J6eXN6dG9mDQo+IEtvemxvd3NraSA8a3J6aytkdEBrZXJu
ZWwub3JnPjsgQ29ub3IgRG9vbGV5IDxjb25vcitkdEBrZXJuZWwub3JnPjsNCj4gU2lkZGhhcnRo
IFZhZGFwYWxsaSA8cy12YWRhcGFsbGlAdGkuY29tPjsgQW5kcmV3IERhdmlzIDxhZmRAdGkuY29t
PjsgQW5kcnplag0KPiBIYWpkYSA8YW5kcnplai5oYWpkYUBpbnRlbC5jb20+OyBOZWlsIEFybXN0
cm9uZyA8bmVpbC5hcm1zdHJvbmdAbGluYXJvLm9yZz47DQo+IFJvYmVydCBGb3NzIDxyZm9zc0Br
ZXJuZWwub3JnPjsgTGF1cmVudCBQaW5jaGFydA0KPiA8TGF1cmVudC5waW5jaGFydEBpZGVhc29u
Ym9hcmQuY29tPjsgSm9uYXMgS2FybG1hbiA8am9uYXNAa3dpYm9vLnNlPjsNCj4gSmVybmVqIFNr
cmFiZWMgPGplcm5lai5za3JhYmVjQGdtYWlsLmNvbT47IEx1Y2EgQ2VyZXNvbGkNCj4gPGx1Y2Eu
Y2VyZXNvbGlAYm9vdGxpbi5jb20+OyBNYWFydGVuIExhbmtob3JzdA0KPiA8bWFhcnRlbi5sYW5r
aG9yc3RAbGludXguaW50ZWwuY29tPjsgTWF4aW1lIFJpcGFyZCA8bXJpcGFyZEBrZXJuZWwub3Jn
PjsNCj4gVGhvbWFzIFppbW1lcm1hbm4gPHR6aW1tZXJtYW5uQHN1c2UuZGU+OyBEYXZpZCBBaXJs
aWUNCj4gPGFpcmxpZWRAZ21haWwuY29tPjsgU2ltb25hIFZldHRlciA8c2ltb25hQGZmd2xsLmNo
PjsgVmlub2QgS291bA0KPiA8dmtvdWxAa2VybmVsLm9yZz47IE1hbml2YW5uYW4gU2FkaGFzaXZh
bSA8bWFuaUBrZXJuZWwub3JnPjsgUGhpbGlwcCBaYWJlbA0KPiA8cC56YWJlbEBwZW5ndXRyb25p
eC5kZT47IHRob21hcy5wZXRhenpvbmlAYm9vdGxpbi5jb207IENoaW50YW4gVmFua2FyIDxjLQ0K
PiB2YW5rYXJAdGkuY29tPjsgQWJoYXNoIEt1bWFyIEpoYSA8YS1rdW1hcjJAdGkuY29tPjsgVGhv
bWFzIFJpY2hhcmQNCj4gPHRob21hcy5yaWNoYXJkQGJvb3RsaW4uY29tPjsgR3JlZ29yeSBDTEVN
RU5UDQo+IDxncmVnb3J5LmNsZW1lbnRAYm9vdGxpbi5jb20+OyBUaMOpbyBMZWJydW4gPHRoZW8u
bGVicnVuQGJvb3RsaW4uY29tPjsNCj4gVGF3ZmlrIEJheW91ayA8dGF3ZmlrLmJheW91a0Btb2Jp
bGV5ZS5jb20+OyBWbGFkaW1pciBLb25kcmF0aWV2DQo+IDx2bGFkaW1pci5rb25kcmF0aWV2QG1v
YmlsZXllLmNvbT47IGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZzsNCj4gZGV2
aWNldHJlZUB2Z2VyLmtlcm5lbC5vcmc7IGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc7IGRy
aS0NCj4gZGV2ZWxAbGlzdHMuZnJlZWRlc2t0b3Aub3JnOyBsaW51eC1waHlAbGlzdHMuaW5mcmFk
ZWFkLm9yZzsgRG1pdHJ5IEd1em1hbg0KPiA8RG1pdHJ5Lkd1em1hbkBtb2JpbGV5ZS5jb20+OyBz
dGFibGVAdmdlci5rZXJuZWwub3JnDQo+IFN1YmplY3Q6IFJlOiBbUEFUQ0ggdjIgMDYvMjJdIHBo
eTogdG9ycmVudDogZml4IGBSWF9ESUFHX05RU1RfQ1RSTGAgcmVnaXN0ZXINCj4gYWRkcmVzcw0K
PiANCj4gRVhURVJOQUwgTUFJTA0KPiANCj4gDQo+IE9uIEZyaWRheSwgRGVjZW1iZXIgNCwgMjAy
NiBhdCAzOjAw4oCvUE0sIEJlbmphbWluIFJvYmluIHdyb3RlOg0KPiA+IE9uIEZyaWRheSwgRGVj
ZW1iZXIgNCwgMjAyNiBhdCAxMjo1MOKAr1BNLCBTd2FwbmlsIEthc2hpbmF0aCBKYWtoYWRlIHdy
b3RlOg0KPiA+ID4gPiBGcm9tOiBEbWl0cnkgR3V6bWFuIDxEbWl0cnkuR3V6bWFuQG1vYmlsZXll
LmNvbT4NCj4gPiA+ID4NCj4gPiA+ID4gVGhlIGFkZHJlc3Mgb2YgcmVnaXN0ZXIgYFJYX0RJQUdf
TlFTVF9DVFJMYCBpcyBkZWZpbmVkIGFzIDB4MDFFNS4NCj4gPiA+ID4gQWNjb3JkaW5nIHRvIHRo
ZSBkYXRhc2hlZXQsIHRoZSBjb3JyZWN0IGFkZHJlc3MgaXMgMHgwMUU2Lg0KPiA+ID4gPg0KPiA+
ID4gPiBGaXggdGhlIHJlZ2lzdGVyIGFkZHJlc3MgdmFsdWUgYnkgcmVwbGFjaW5nIGAweDAxRTVg
IHdpdGggYDB4MDFFNmAuDQo+ID4gPiA+DQo+ID4gPg0KPiA+ID4gQ291bGQgeW91IHBsZWFzZSBj
bGFyaWZ5IHdoaWNoIGRhdGFzaGVldCBpcyBiZWluZyByZWZlcmVuY2VkIGhlcmU/DQo+ID4gPiBU
aGUgZWFybGllciByZWdpc3RlciBvZmZzZXQgaXMgY29ycmVjdCAoYXMgcGVyDQo+ID4gPiBjZG5f
c2QwODAxX3QxNmZmY19wbWFzcGVjX3IxMzBfdjAuMjQucGRmKSBmb3IgdGhlIFRvcnJlbnQgKFNE
MDgwMSkgUEhZDQo+IGltcGxlbWVudGVkIG9uIHRoZSBUMTZGRkMgcHJvY2VzcyBub2RlLg0KPiA+
ID4gUmVnaXN0ZXIgb2Zmc2V0cyBtYXkgZGlmZmVyIHNsaWdodGx5IGFjcm9zcyBpbXBsZW1lbnRh
dGlvbnMgYmFzZWQgb24NCj4gPiA+IGRpZmZlcmVudCBwcm9jZXNzIG5vZGVzLCBzbywgdGhpcyBt
YXkgbmVlZCBhIHByb3BlciBoYW5kbGluZy4NCj4gPg0KPiA+IEkgaGF2ZSB0aGUgZm9sbG93aW5n
IHZlcnNpb25zLCBwcm92aWRlZCBieSBNb2JpbGV5ZToNCj4gPiAgLSBjZG5fc2QwODAxX3Q1Z19p
bnRncmd1aWRlX3IxMzBfdjIuOS5wZGYgKElQIFJldjogUjEzMCAtIERvYyBSZXY6IFYwLjExLA0K
PiA+ICAgIEp1bmUgMDEsIDIwMjMpDQo+ID4gIC0gY2RuX3NkMDgwMV90NWdfcG1hc3BlY19yMTMw
X3YwLjE0LnBkZg0KPiA+DQo+ID4gSSBoYXZlIG5vdCBjaGVja2VkLCB5ZXQsIHdpdGggRG1pdHJ5
IEd1em1hbiB3aHkgdGhpcyBmaXggd2FzIG1hZGU7IEknbQ0KPiA+IGdvaW5nIHRvIGFzayBoaW0u
DQo+IA0KPiBBZnRlciB2ZXJpZmljYXRpb24gd2l0aCBNb2JpbGV5ZSwgdGhlIFRvcnJlbnQgUEhZ
IGludGVncmF0ZWQgaW4gdGhlaXIgU29DIGlzIGFuDQo+IFNEMDgwMSwgVFNNQy01LCByZXYgMTAw
ICh2ZXJpZmllZCBieSByZWFkaW5nIHRoZSBpZGVudGlmaWNhdGlvbiByZWdpc3RlcnMpLg0KPiAN
Cj4gSW4gdGhlaXIgU29DLCBib3RoIGBibG9ja19vZmZzZXRgIGFuZCBgcmVnX29mZnNldGAgYXJl
IGVxdWFsIHRvIDEuDQo+IA0KPiBUaGUgdmFsdWUgMHgwYjk4IGlzIHJlYWQgYXQgb2Zmc2V0IDB4
MTAzY2Mgd2l0aCB0aGlzIHZlcnNpb24gb2YgdGhlIFRvcnJlbnQgUEhZLA0KPiB3aGljaCBtZWFu
cyB0aGF0IHRoZSBjb3JyZWN0IGFkZHJlc3MgZm9yIGBSWF9ESUFHX05RU1RfQ1RSTGAgaXMgMHgw
MUU2IGZvcg0KPiB0aGVpciBTb0MuDQo+IA0KPiBEbyB5b3Uga25vdyB3aGVuIHRoZSByZWdpc3Rl
ciBsYXlvdXQgY2hhbmdlZCBmb3IgYXQgbGVhc3QgdGhlc2UNCj4gcmVnaXN0ZXJzOiBgUlhfRElB
R19ERkVfQU1QX1RVTkVfNGAsIGBSWF9ESUFHX1JFRV9EQUNfQ1RSTGAsIGFuZA0KPiBgUlhfRElB
R19OUVNUX0NUUkxgPw0KPiANCj4gSW4gb3RoZXIgd29yZHMsIHdoYXQgaXMgdGhlIGNvcnJlY3Qg
bG9naWMgdG8gZm9sbG93IGZvciB0aGVzZSB0aHJlZSByZWdpc3Rlcg0KPiBhZGRyZXNzZXM/DQo+
IA0KPiBDb3VsZCB5b3UgYWxzbyBjb25maXJtIHRoYXQgdGhlIHJlZ2lzdGVyIGFkZHJlc3Mgb2Yg
YFJYX0RJQUdfU0lHREVUX1RVTkVgIGhhcw0KPiBub3QgY2hhbmdlZD8NCj4gDQoNCkFzIG1lbnRp
b25lZCwgVG9ycmVudCBQSFkgaGFzIGltcGxlbWVudGF0aW9ucyBhY3Jvc3MgbXVsdGlwbGUgcHJv
Y2VzcyBub2RlcywgYW5kIEkgYW0gbm90IGNvbXBsZXRlbHkNCmZhbWlsaWFyIHdpdGggdGhlIGRl
dmljZS1zcGVjaWZpYyBkaWZmZXJlbmNlcyBiZXR3ZWVuIHRoZW0uIEZvciByZWdpc3Rlci1sZXZl
bCBkZXRhaWxzIGFuZCBkaWZmZXJlbmNlcyBhY3Jvc3MNCm11bHRpcGxlIHZlcnNpb25zLCBpdCBp
cyByZWNvbW1lbmRlZCB0byBjb250YWN0IHRoZSBDYWRlbmNlIEhXIHRlYW0gdGhyb3VnaCB0aGUg
YXBwcm9wcmlhdGUgc3VwcG9ydCBjaGFubmVsLg0KDQpUaGFua3MgJiByZWdhcmRzLA0KU3dhcG5p
bA0KDQo+ID4gUmlnaHQgYWZ0ZXIgcmVjZWl2aW5nIHlvdXIgZW1haWwsIEkgY2hlY2tlZCBvbiB0
aGUgSjc4NFM0WEVWTQ0KPiA+IChUU01DLTE2LCByZXYgMTMwKS4gVGhlIGFkZHJlc3MgMHgwNTA3
ODNDQSAocmVnaXN0ZXIgb2Zmc2V0IDB4MDFFNSkNCj4gPiByZXR1cm5zIDB4MEI5OCwgd2hpY2gg
aXMgdGhlIGRlZmF1bHQgdmFsdWUgb2YgUlhfRElBR19OUVNUX0NUUkwuDQo+ID4NCj4gPiBTbyBp
dCBsb29rcyBsaWtlIHRoZSBwcmV2aW91cyBhZGRyZXNzIGZvciBSWF9ESUFHX05RU1RfQ1RSTCB3
YXMgcmlnaHQNCj4gPiBJIHdpbGwgZHJvcCB0aGF0IHBhdGNoIChhdCBsZWFzdCBpbiBpdHMgY3Vy
cmVudCBmb3JtKSBpbiB2My4NCj4gPg0KPiA+IEkgdHJpZWQgdG8gY2hlY2sgdGhlIGRlZmF1bHQg
dmFsdWVzIG9mIHRoZSBzdXJyb3VuZGluZyByZWdpc3RlcnMsIGJ1dA0KPiA+IG1vc3Qgb2YgdGhl
IGV4cGVjdGVkIHZhbHVlcyBkbyBub3QgbWF0Y2guIFdhcyB0aGUNCj4gPiBSWF9ESUFHX0RGRV9B
TVBfVFVORV80IHJlZ2lzdGVyIGRyb3BwZWQ/DQo+ID4NCj4gPiBEbyB5b3Uga25vdyB3aGV0aGVy
IGEgbW9yZSByZWNlbnQgdmVyc2lvbiBvZiB0aGUgdXNlciBndWlkZSBjYW4gYmUgc2hhcmVkPw0K
PiA+IEkgd2lsbCBhc2sgTW9iaWxleWUgKGFnYWluKSwgYnV0IHRoZXkgcHJldmlvdXNseSBzYWlk
IHRoYXQgaXQgaXMgdGhlDQo+ID4gbGF0ZXN0IHZlcnNpb24gdGhleSBoYXZlIGZvciBpbnRlZ3Jh
dGluZyB0aGUgVG9ycmVudCBQSFkgaW4gdGhlaXIgU29DLg0KPiANCj4gLS0NCj4gQmVuamFtaW4g
Um9iaW4sIEJvb3RsaW4NCj4gRW1iZWRkZWQgTGludXggYW5kIEtlcm5lbCBlbmdpbmVlcmluZw0K
PiBodHRwczovL3VybGRlZmVuc2UuY29tL3YzL19faHR0cHM6Ly9ib290bGluLmNvbV9fOyEhRUhz
Y21TMXlnaVUxbEEhRURPQU1IDQo+IFkxRXNBZzBRTkF3Ml9qNWl6QTNHWUU5dWduN3hBd2NoNDZZ
ZVNBOTlLRHdmLQ0KPiB6d21tUE42Rm1UX291NGFsdWZFTURFeThnMmR6UU1Od2N4ODhCOGckDQo+
IA0KPiANCg0K
