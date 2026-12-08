Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF062606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 18:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Fqi7rba6;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=SFP28K77
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2FAE610E7B3;
	Tue,  8 Dec 2026 18:12:22 +0000 (UTC)
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8FF6510E7B3
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 18:12:09 +0000 (UTC)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
 by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B8I6pJk2500457;
 Tue, 8 Dec 2026 12:11:52 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=FI1cqK4icino8NQaYwfpEhVrFiMldJBn5VjFRZ7Ff
 S0=; b=Fqi7rba6Yax5GeRwmiO9QEa3TymLDWqQJLIMhAWU2UXIQGy0rd4yemZlj
 bPUaZnDfyr2g4IBdV+41EWbPSsHZL+m6yPai8CDVrrJQLYC1270fBzxrC1IdYcNa
 CtZy53Rt3u1Mc6jnP2IXcjIUffK9gZbac/Rw61jp/5h6Nb7xsjkBMNyDSJVUKt1U
 f2UqnMwD74M35TRDEIpzEuiA0vmWcUL06EEf8xtkx4EtkcrrHAYctf7Kfhi3Ojnf
 Tk5CaOY1hFE4cg4/nHIOVCLd3doeM8fuBaLlA+hn0QLATF3TLcvn8B108aV6AKUq
 glchcgIqgT4LdqbQ92vaG2WjBlpTw==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11013042.outbound.protection.outlook.com
 [40.107.201.42])
 by m0384305.ppops.net (PPS) with ESMTPS id 4je8cwckvq-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 12:11:51 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O7HfOp9IO3kawh6pIFQco6NYuWOj8l6Sdi12B+6wGajAh6F9095DHc3lQhqQKGUcBxB8uq25exkUjvfdliex3+mVnelyos9/zPhr/gabqfzrMmv1oonfyhCwm+t67hE4yZ+OJ00Rgr+xKG12ahGdERCTleQKHsXEjM/CZF1R3PQSMP9yyj794XAMhudhBf4hzpT94+8cFDD349gwLjeW/ioSoCShXQNwggMqeBi8l8SEg9Z/83BSLblDmFDLaUhEcM3shwy57lRwjNxb7JVeE5udHvn4R8lf9T8lWwnzYDdd66lWCkY9quxA7R2Sq8IvK5PEDAQxotJgrO5wc1S0Ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FI1cqK4icino8NQaYwfpEhVrFiMldJBn5VjFRZ7FfS0=;
 b=jgLkL8D7IchDLu5FEZyfY24asbdehRllAASMGQLLYSFUSvwsCEfwCDmq2K1rda58jtpUYBTVeW0cPEcNTSUAao6kcKiJ3Dg/GuIaMhn0RQSovlsaZ3nT/oTbtBN33s7EXlguw8h1sZVXZ15OXruVZuDjS5T1vJqpEAzcgPAKQHF+CEdF/XWxRV7/EwdjqWpyEIhWddScpUtWRREONaeUbmqEfkEUPigfysX7usgvbSATLGYTpWA00uPMoWnlp4GLzAhvz2ZQ6YEJftBG5nbc0yY0ZsU3xNBciyxq7dAuzKdm9c2tNTsVTGj7MRlHBTvkXdt55j1vA8k5e39T9TpTGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FI1cqK4icino8NQaYwfpEhVrFiMldJBn5VjFRZ7FfS0=;
 b=SFP28K77yEowRUDnKLKp2HxR4M+d6yUNPEG1Xus2OBCOASnftMBZxAcTRcsVCh3oEGvc0f7RGE5/KS4R89nE4PsdeStzOeA9nCwpEKiB30LJkQxqXGPVH0/cgkJg62sKbdaF9IdSzvDZu8+DmCGt4tbJZWk4a6Paf2R0Ghp5pLg=
Received: from MN2PR06CA0029.namprd06.prod.outlook.com (2603:10b6:208:23d::34)
 by SJ1PR10MB5977.namprd10.prod.outlook.com (2603:10b6:a03:488::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 18:11:42 +0000
Received: from BL4PEPF000003F1.namprd04.prod.outlook.com
 (2603:10b6:208:23d:cafe::ad) by MN2PR06CA0029.outlook.office365.com
 (2603:10b6:208:23d::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Tue, 8
 Dec 2026 18:11:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 BL4PEPF000003F1.mail.protection.outlook.com (10.167.249.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 18:11:36 +0000
Received: from DLEE212.ent.ti.com (157.170.170.114) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 12:11:04 -0600
Received: from DLEE210.ent.ti.com (157.170.170.112) by DLEE212.ent.ti.com
 (157.170.170.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 12:11:04 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 8 Dec 2026 12:11:04 -0600
Received: from [10.249.35.225] ([10.249.35.225])
 by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B8IB3iG731491;
 Tue, 8 Dec 2026 12:11:03 -0600
Message-ID: <919e5c25-2075-4f42-8796-18eb0807dfa2@ti.com>
Date: Tue, 8 Dec 2026 12:11:02 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 08/22] phy: cadence-torrent: replace regmap with
 readw/writew
To: Benjamin Robin <benjamin.robin@bootlin.com>, Nishanth Menon <nm@ti.com>,
 Vignesh Raghavendra <vigneshr@ti.com>, Tero Kristo <kristo@kernel.org>,
 "Rob Herring" <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>,
 Siddharth Vadapalli <s-vadapalli@ti.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>, Neil Armstrong
 <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, "Jernej
 Skrabec" <jernej.skrabec@gmail.com>, Luca Ceresoli
 <luca.ceresoli@bootlin.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Vinod Koul <vkoul@kernel.org>, "Manivannan Sadhasivam" <mani@kernel.org>,
 Swapnil Jakhade <sjakhade@cadence.com>, "Yuti
 Amonkar" <yamonkar@cadence.com>, Philipp Zabel <p.zabel@pengutronix.de>
CC: <thomas.petazzoni@bootlin.com>, Chintan Vankar <c-vankar@ti.com>, "Abhash
 Kumar Jha" <a-kumar2@ti.com>, Thomas Richard <thomas.richard@bootlin.com>,
 Gregory CLEMENT <gregory.clement@bootlin.com>, =?UTF-8?Q?Th=C3=A9o_Lebrun?=
 <theo.lebrun@bootlin.com>, Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
 <linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-phy@lists.infradead.org>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
 <20261202-phy-cadence-torrent-ng-v2-8-0b493387347b@bootlin.com>
Content-Language: en-US
From: Andrew Davis <afd@ti.com>
In-Reply-To: <20261202-phy-cadence-torrent-ng-v2-8-0b493387347b@bootlin.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003F1:EE_|SJ1PR10MB5977:EE_
X-MS-Office365-Filtering-Correlation-Id: 028b7398-8605-4bf5-7293-08df5556b31c
X-LD-Processed: e5b49634-450b-4709-8abb-1e2b19b982b7,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|82310400026|36860700016|23010399003|1800799024|4143699003|6133799003|261009223027099003|18002099003|921020|22082099003|261028144727099003|10067099003|56012099006|261026140227099003|261102123227099003|261021121427099003|261026121527099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: xyKF7yfaim9EdtttqQH++Q6QUq0wCnb5uSVYO1MOeqc7x3UxPYCbpGsHOK3tMQoE1zRrqBnQand8uawKOIUiDoynD3fE8o2RmPIkeo9d4D6m5N5sEOSl79NwzQKKC/qlS6mgU9wngR/EOzRCBkTZYc77thg3zLPNtrPfw0BaSQprqHB07PsVSQCxu7fRuMmMsQ+Cw6xfDw9nkQYWTQ1Y7zkPjAXl4wHLnlLOxQxqytl4tQ5nqbl/D5v3NJsW6heS8BA4ZRBVEmCaUvMFIOHxKXXiNZYlvx0mk0QxXltHTsScsUo6ruMqnAl5vp9YqfCYJj+1PqvYev0SFciY7jJhZalxdmRz1SLxlIHF2jNkFNvSczJn9dHWlnzryvduXFPsEgQXRaoKud2mWV8Gadsh9A7StYbB8W4J4qDkGTdlWK/WNALShrJgTuUm2z2iKAPfIrGvjULB45NvxcE+NVrcKKfjGH4E8fqjrHDdx6kGjHGzV/KvCEGX0I6ZxBwuRhx/zCHflAd3yW4NAXUs+AGinDJCp+bjq6JS+4HA3lvmV7Z08ZVrD/NkNiktnscRlMV0a2XqS2uI6giq+AQLKFps6FZmTxOMNtUtgUfCm+ElGKL7/hA/X7yNVPSYbeJJtcC5KpXyMthsRLhRZCP2Qr/zNpYLBTU+dpTRIl+cznASP8LAIHWaH2TDkvFU0EgBfhpLh0yoMNiEWVH+2yL2uiOVfLL/F4ebYYMQvhNXkTiZCaLG8Y9V6e77Y9tbRd7gOeir
X-Forefront-Antispam-Report: CIP:198.47.23.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:lewvzet200.ext.ti.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(23010399003)(1800799024)(4143699003)(6133799003)(261009223027099003)(18002099003)(921020)(22082099003)(261028144727099003)(10067099003)(56012099006)(261026140227099003)(261102123227099003)(261021121427099003)(261026121527099003)(261022105027099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 5k33rFg4NnBYK67AOdqG869T9UVGtadCDbwTptUWtGlMMu64gjtSKJ8CnVtqqDP0q0spU59I894ZWAz65PVz7KF5VIFMkuwGSUPwzzC+NrforeAqxVHGb/wzOY6nwumQMkkIa7P3PlYn3u16w1OXWOWTJTU2GVu1OU8XBMmpWb9zGu4gEB/O6Du6F5U7n10v0NsR5Ws+XrG8YNMu+iO21sS2+1P5HwEOkbj+FwwAPqduNrpiod6btIrzr3znwd/B1GRgzAgZN/hHVLwMb5OcwGEvcogXlwiZJD4642d8O/qoBOq63eZTlWld34NEUj4vOStsYqHXtQXBu3eV5vkFclA3LHPeL5j/2bsmaKUlUaMcNBqu59iMOQzBLXKRg/qpjZwiVf7AdDr++Ul8uYqtdCId3f8VYKexwQ7oWb6ZWhugqthqvNm4gv6annOH+es5
X-Exchange-RoutingPolicyChecked: WMELFLc3e7MCafb2NpA2d+Qvac6mf2Mgiz23sp7zb4Qe3RZkEV1B1LxM++U+H8MLVnn2EfLQQLeJA43vv1fLT8u6CKGKKISeoLarn4T+jhEs77XwYkhjVpO43mSHgjb8KaGMVizTRDsOjPTNMFIok6A4EgU03a+wGvdd5wuCExGF+iavB19C84bNrS9ztj56utDL7Ozc2RLxLdBfhAKW1iicpDV5WRSWfCMmnrWL7CzEsxjIndbkWVSHZUGgm8rG0GxUCpyH9U3uN5bYrBxGEy51sicw6ODnLev4l/y1y3BHZ+vHOxqLTefm7zEaFn3WiFuvakLYYjfagblYHmq0wg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 18:11:36.9589 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 028b7398-8605-4bf5-7293-08df5556b31c
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.23.194];
 Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BL4PEPF000003F1.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR10MB5977
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2NSBTYWx0ZWRfXw+igSn7qvEbJ
 5Yxm6D3CeBDl5JJFhd09NTeOZ/xEQp15aNdfqmbX13mb2YoSLlWEFJ+ImXAf9sZx2eaS4Bh9upa
 dPAyGBUIvaRbjTdJXVXm3jHsPF2i+MI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2NSBTYWx0ZWRfX6DvgxtuX8lZh
 64eNCkNnjNiB+UvkfygMNGqHZM/BRpnylGBwFoaQv32mcR9igzbCZzfl2Th6gO256XR1GqQdTyh
 5oi654xi71sTczWPWV0y+GjmyRZ8Z1/XrGePOad13uGMj4Tx/6KIryXlPTywLj97wbmjp6uAUUp
 V+p3fHXnqFzj2pPXm3jT3MNz2q5wL6LyYPG5QStlZrf8pZ9d7Pyp9mCoTs/znORYnXxKQcUcnZR
 zQaKNuD18iB7t66On4U74xbrBwh85SN/ScFaNV0U1/RBgAgg3NV77RsV7r/zcN1GwqV75yK7mIC
 68nTpDMYsM1sn73AiW1BPHUFKrBwY8wqZTUJCuIuj2no3qbFmShentJH7TdGFCD9l8uQDgCLpTr
 9HR/XhlnYfBJWoaqeLncRJ/EEwAAEgOBvKihIRsJTipM8ndBYeiYXJPqp7kmsvPP8npRfgmOEmU
 PUDCfzqH8dAgwaC4KxQ==
X-Proofpoint-ORIG-GUID: OTWywW1wOYFME2kj380dFox19C3y5Pxm
X-Authority-Analysis: v=2.4 cv=AZIkjHXG c=1 sm=1 tr=0 ts=6b184867 cx=c_pps
 a=MKhdtnkEmnO/r5iZxkZDBQ==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22 a=P-IC7800AAAA:8
 a=58Gngjauyl4Owbwzio8A:9 a=QEXdDO2ut3YA:10 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-GUID: OTWywW1wOYFME2kj380dFox19C3y5Pxm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080065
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 9:08 AM, Benjamin Robin wrote:
> Drop the regmap and regmap_field abstractions in favour of direct
> memory-mapped access to the PHY registers. The 16-bit CDB register
> blocks and the 32-bit DisplayPort PHY registers are all placed at fixed
> offsets (initialized from compatible configuration), so the regmap layer,
> its configuration tables and the custom read/write callbacks only add
> unnecessary indirection.
> 

While I welcome a good philosophical debate on the line between
"useful abstraction" and "unnecessary indirection", regmap is well
established to be in the former.

You may save a few lines by re-implementing all the same helpers
and doing raw read/writes directly, but you lose standardization.
Regmap can handle the fixed offsets you mention just the same.

Andrew

> Introduce two helpers to describe the register map:
> 
> - struct tp_reg_base, describing a register block (its __iomem base,
>    the register-offset shift and the block offset), used for whole
>    register accesses;
> - struct tp_reg_field, describing a single register bit-field (its
>    address and mask), used for the read-modify-write field accesses.
> 
> Add the matching low-level helpers tp_reg_read()/tp_reg_write(),
> tp_reg_set_bits()/tp_reg_clear_bits(), tp_reg_field_read()/
> tp_reg_field_write() and tp_reg_dptx_read()/tp_reg_dptx_write(), which
> use readl()/writel() for the 32-bit DisplayPort registers. Regmap-based
> polling (regmap_field_read_poll_timeout) is replaced by
> readl_poll_timeout().
> 
> Each access is traced with dev_dbg to aid validation of the driver.
> 
> Set up the blocks and fields in tp_reg_bases_init() and
> tp_reg_fields_init(), replacing the previous devm_regmap_* and
> regmap_field_alloc() calls. The refclk clock structures are now embedded
> in struct tp_data, removing the need to allocate regmap structures.
> 
> No functional change intended.
> 
> Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
> ---
