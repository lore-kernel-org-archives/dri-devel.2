Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D24AD606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:18:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=VTd1ZSaJ;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=jr82dTBf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 17035112434;
	Wed, 16 Dec 2026 07:18:05 +0000 (UTC)
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 53C9E1122EF
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:17:38 +0000 (UTC)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
 by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BG6qxt91681266;
 Wed, 16 Dec 2026 01:17:30 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=vjiSTHuzlqdfJQ9NnDWHRW28pvzS2NTRXKJxngMea
 cM=; b=VTd1ZSaJimoOJZCrV7bhWAWDVRt45wrDkJr4eeUrYAK4maiLyjy532EzM
 zMaDUEsobiKsl72cDeLPUMDyTSh2p9i+qllJhRRhhzea1Bag9G2KSJL5igPzvdnI
 dewujH0AGFvxOAYKUCaI1kgrLbFBruHPvukSf6gg9DCnkkF0Y8G5rwpUYVMNgpvB
 0CjrYW5XXJSDBUOhYIBw62YzJVpaznLF5iRHU7hFMTDfz3XxDSgxDuYKQVgLzD7M
 mRqCMxWdFXiZwCfzb1ry9mja/jC+Fv7/yzddTlbdhVLB6k2cglCOitUpLVKNOVDw
 gXdxuGQqNtczNHIudqC8ZyLgpi/5g==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11013061.outbound.protection.outlook.com
 [40.107.201.61])
 by m0384305.ppops.net (PPS) with ESMTPS id 4jkgq39r5x-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 01:17:30 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qGfRQoGtJ1quxP4nFGxTOEhofypXvWIHKKRmkO6UN/8XrqH2EAkQt4TqL7q+z00OBtAe66KLlu76hskMxpAnUW9tOTj5wmz2x5+tIFojVtfkXLAzUIxmmaRPCAQxp67Hy1fZJF2FOTnuTw8sGVlrLR0/P/VbDbuFIM9Jr9S8+RGXhQuY49bgzLYtoyjRYvPbsm+vpOyCpn6PxVMPFcuT9OH8Nrd2Lf3gq3UnO96evZVmUL7Uuv4vhhUry8z3aflJHA2MJf9k4VZX0MKRJi8//u+FwghJWkXAKf3RScJ3Fw3w+PKOHAqf0v/NQQtsMPge/O9NalE+ksnt4LlWhb1XPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vjiSTHuzlqdfJQ9NnDWHRW28pvzS2NTRXKJxngMeacM=;
 b=ciyBPt7jQjYuoWi5ny2iDb832V1fZXJGJnnFcV90PM1i2sq58cUtUG3B8zRmlbOP8ll8UwxoansdIKDcN1DALpHzb9119HUXad6OejnnOAu65qFGcDdpzETFWdXw+Mj2gVOAh2AkFbUJaRj/uGrVoPQD11ItQdAysDBz6FdTSF4t1rL3dPXbCWz/gkbPJ/bjiYx2XljMQNy9WRVyGuwRfQfdnCUKRlmgN2EY2xSDRmq9PVRJc+ygKFNFOJU2DGOn0MiYS4QRNHdd1zixC8ktaHv06RUOltHNkjnvsOZlTvs+ON/ykNMnclnJSZ7vEIroWC81HTDuJbEpMUrmEmVJ7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=phytec.de smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vjiSTHuzlqdfJQ9NnDWHRW28pvzS2NTRXKJxngMeacM=;
 b=jr82dTBfOOMI5ArtnvmQskS9j+lREmwvP40ey2L5WeYYpmK0fyetuXmXL1MZxtbYoJ2Gr5E+aJieabMDEYPituH84DbYPBi/1oPRps6j6AlhCQiIcwA4mNuCSUrY+EL7aTAUsWN7lUyCrNxc0GUd+987v3sZnzdQJM5i6iwp17U=
Received: from BY1P220CA0010.NAMP220.PROD.OUTLOOK.COM (2603:10b6:a03:59d::12)
 by PH0PR10MB4599.namprd10.prod.outlook.com (2603:10b6:510:39::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 07:17:26 +0000
Received: from BY1PEPF000264B2.namprd02.prod.outlook.com
 (2603:10b6:a03:59d:cafe::39) by BY1P220CA0010.outlook.office365.com
 (2603:10b6:a03:59d::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 07:17:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BY1PEPF000264B2.mail.protection.outlook.com (10.167.242.118) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 07:17:26 +0000
Received: from DLEE202.ent.ti.com (157.170.170.77) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 01:17:03 -0600
Received: from DLEE215.ent.ti.com (157.170.170.118) by DLEE202.ent.ti.com
 (157.170.170.77) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 01:17:03 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE215.ent.ti.com
 (157.170.170.118) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 16 Dec 2026 01:17:03 -0600
Received: from localhost (mz02jj9v.dhcp.ti.com [128.247.75.230])
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BG7H30M4011583;
 Wed, 16 Dec 2026 01:17:03 -0600
From: Sen Wang <sen@ti.com>
To: <dri-devel@lists.freedesktop.org>
CC: Sen Wang <sen@ti.com>, <linux-kernel@vger.kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>, Dmitry Baryshkov <lumag@kernel.org>, "Luca
 Ceresoli" <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 "Laurent Pinchart" <Laurent.pinchart@ideasonboard.com>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Wadim Egorov <w.egorov@phytec.de>, "Devarsh Thakkar" <devarsht@ti.com>
Subject: [PATCH v3 09/10] drm/bridge: sii902x: Implement hpd_enable and
 hpd_disable
Date: Wed, 16 Dec 2026 01:15:53 -0600
Message-ID: <20261216071555.3538537-10-sen@ti.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216071555.3538537-1-sen@ti.com>
References: <20261216071555.3538537-1-sen@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF000264B2:EE_|PH0PR10MB4599:EE_
X-MS-Office365-Filtering-Correlation-Id: 25c51cc6-3417-4a69-5f34-08df5b44a365
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|376014|1800799024|7416014|56012099006|261009223027099003|261009221227099003|18002099003|22082099003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|261021121427099003|261102123227099003|261022105027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: tU3b5LV4L1a4XUMriooS0lsnIGfqNp2nN0qcKPboVvDzViuPdsrFC+4GixSSHik/SZ3Rtlquv3YtSCbR6pzZwK1yOpfRH1cYXu5rLUAiL+JDro7bHHD5gEUWO2JxQ3uiE5ewzXQsvmW4ce1y5OdiGX2Szh8upAjgBnAXsZldM5g5+7p+frhyqZOskzMFDR3LdgG1Sg89pO+eWV+SyTltLM1zXqqdRxrDhAzR11Pcn5xPhzOvpg3DdnBXlwsZdjQ9BKgB6tBEWvXiHT1rt+MsmqU8P8mMZ8JytjrBfoemNF3Zj2sboAqaomF5JN+id+4vOYAR0pflP/7oSKQZlFpx+XWHNe/kly/sSDlDEHFn4VYJlnJ7gI4kevu80Cr8ODOEo6Gz/ZzQVLZS0tJHC5h0g2Z3T2PWTXErcshItXiP/GjlfLCVYCA26dWu1TCveEK+/cvYztl/2a0+Dh4+Y6JziDeTr68aCrvlZSm6tBI4mkftn9lS3V34rBjZXeGExdQjnImgcVmvyzycA0e7Axr+x9TYXcLjQ+cnUWNLX3SdW45OlPzKTc4jhG2D/SvHsTnFAHJqf1t3JN70am5ECUIzut3po3AuZeCL8k+KnzFbH2U0vy4uSzArWodSLYKmcPhaF3unJ9GAXL7pn4eY20tAPSqGoXzwmDwLh7AUQqxDBYKIVNuO07eFfXJ/xWgj1DOez1ZJ2c7ll7rhLoTccm3EVw==
X-Forefront-Antispam-Report: CIP:198.47.23.195; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:lewvzet201.ext.ti.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(376014)(1800799024)(7416014)(56012099006)(261009223027099003)(261009221227099003)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(261021121427099003)(261102123227099003)(261022105027099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: AMzHIjDqHg+TiLxR/ECKL7RDrTp3bcqC5VoMvDOKclSOypATgw5KZhUobnh+31X6ji9QGzzJGs60zBNhphuevaU/HXLzp2EOGCxN/QbhC7n4ZjXwicAo32zIBF4L51KQZZQYZ5yMHMAbsvY9mhbxTKEraVx9qHpufZPvYA8la6EV0CzZyt17SAeB+egRttiLNZFdIB/k4VAmc8/M4GEjCgNY6b3u3wVZsVGq5B/Y6ioqfQh5waex5y1MOmVQe2sM7QnXEXB0TytX5lqNy+m9cVRMW2+NGj/PSYzHX6bdiAP74RX78HAs7X2DWE8+Z2pQz/Dx3HH98cfrMSwa0JTty4NpxnMzGVY2WMbu2KuN8Fqf07UmhvNODmWZk4FDNDKfjY3/k3ii1jwo0FBwmwzH9tSfVofX/WiBWdwZPBl9VLpsLrKLVPD2/vRsvC0w1Y1g
X-Exchange-RoutingPolicyChecked: anYQckyqCHLyJD7xWKD/kp8ekWxQicKplrwfq52xc2SXj/xPk0AZ5rCo5mrqRAGlABHxMUIkGkF+7rEO+kUV3qRLL0t3dDXu9LzZRhqXCV7KlnBBFT161ccp7Fqab5NG/n9oZ3E75CXokjUv8yAQBdETuhE0aHagUJ1A0PZe3tVs8ULx42mTrF5j8ug0r5bdev7HDOb9Koi6aOAApDdKeOKEHvIiTX/gjOzpjmTesrkD85dKvis9qDpUn9rs5ZqyNEnGv5eYP5rpyA43pecVThWS5fXMRZDwT7gBX1wvaNplODQ8CO5luiCo9nRfWMKwEs/X/wcSMeWBbL5Aza5epQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 07:17:26.5740 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 25c51cc6-3417-4a69-5f34-08df5b44a365
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.23.195];
 Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF000264B2.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB4599
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfX0+eCgLOJn8fE
 6aLAtBMzyvv4OmENrf/m3VivaezJjpH2xfgJz1Emc8UmzOXzrQ3l9lzvBakpLvmMnQYNRoNgtGq
 DdB5fXTnaYrxvsl2Z+fqucOG1LMsIqVwjnGw9n+rHwAl9w9ok00YXmIXz+1IQahNIoarTI8Q2yI
 bx37rKTFB5raUc3tYtBL6aC3XRIR1IxLi5G+TUtnefkPFm/SH97IOJbboEwWNynJuVtV3UIFPl3
 +bgk7BACK03ZvJl1qGtG1AcLcdzwIrPe4nlRnhT4lkuvDXPdoLzaszbkVE6K4zYbpfx5+gTpC96
 5Avkr67lWNRrR+nYT4zYLzSYcrgkPH9v/3BS/tEA/xzYzw86pTf7IGYPWupYKh5Qx+S01Td5ItK
 LprguRi7LVIwOZ+3D9g8GETXKDnIOj9GDuWcLKGTTS/31vaN2Os4SZ980ssjsxd5Bw/zWXDiwBM
 Y6Xasi30tWB3gSrxTfQ==
X-Proofpoint-ORIG-GUID: zz4bcKdZ8bIiCCPCKQfHhVBls0dtIGSS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfX83yXrsReXhJX
 YM+3XmXLMbB9BJCxUBZ9GGq0+lIzJkOxOBLslvtZsz8KqyJvyu7kQ3l8goxGQ3NPsJKVXPAEHvm
 RxwHDXhEuFw/SdwY4n07RXEYu9eoIfA=
X-Authority-Analysis: v=2.4 cv=eLaGH3p1 c=1 sm=1 tr=0 ts=6b223b0a cx=c_pps
 a=6O9SViV89A8ZJb2Gg0v8VA==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=dLFIes7ecAIjSMvWfSMA:9
X-Proofpoint-GUID: zz4bcKdZ8bIiCCPCKQfHhVBls0dtIGSS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 clxscore=1015
 impostorscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0 adultscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160028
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver sets DRM_BRIDGE_OP_HPD when an interrupt is wired, but keeps the
hotplug interrupt enabled, whether DRM hotplug detection enabled or not.

Therefore only enable the hotplug interrupt when DRM has hotplug detection
enabled. drm_kms_helper_poll_disable() and drm_kms_helper_poll_enable()
then can turn it off across system sleep, and turn it back on only after
the display state has been restored on resume. A connector created by
the driver itself does not get hpd_enable calls, so enable the
interrupt when that connector is attached.

Nevertheless, an edge case arises when the interrupt is disabled during a
plug or unplug, in such case interrupt won't reach DRM and hpd_enable
clears the pending event, results in a monitor plugged during system sleep
remains unreported.

As such, compare the current connection status with the recorded one from
a work item when hotplug detection is enabled, or on resume for the
driver's own connector, and report it if it changed.

Signed-off-by: Sen Wang <sen@ti.com>
---
 drivers/gpu/drm/bridge/sii902x.c | 89 +++++++++++++++++++++++++++++---
 1 file changed, 82 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/bridge/sii902x.c b/drivers/gpu/drm/bridge/sii902x.c
index 832d78f9c447..5e9f088b02d8 100644
--- a/drivers/gpu/drm/bridge/sii902x.c
+++ b/drivers/gpu/drm/bridge/sii902x.c
@@ -181,6 +181,8 @@ struct sii902x {
 	struct i2c_mux_core *i2cmux;
 	struct device_link *link;
 	enum drm_connector_status hpd_status;
+	bool hpd_enabled;
+	struct work_struct hpd_work;
 	u32 bus_width;
 
 	/*
@@ -349,6 +351,12 @@ static unsigned int sii902x_clear_interrupts(struct sii902x *sii902x)
 	return status;
 }
 
+static int sii902x_hpd_int_enable(struct sii902x *sii902x)
+{
+	return regmap_write(sii902x->regmap, SII902X_INT_ENABLE,
+			    sii902x->hpd_enabled ? SII902X_HOTPLUG_EVENT : 0);
+}
+
 static int sii902x_enable_tpi(struct sii902x *sii902x)
 {
 	int ret;
@@ -362,11 +370,7 @@ static int sii902x_enable_tpi(struct sii902x *sii902x)
 
 	sii902x_clear_interrupts(sii902x);
 
-	if (sii902x->i2c->irq > 0)
-		return regmap_write(sii902x->regmap, SII902X_INT_ENABLE,
-				    SII902X_HOTPLUG_EVENT);
-
-	return 0;
+	return sii902x_hpd_int_enable(sii902x);
 }
 
 static int sii902x_audio_decode_l0(struct sii902x *sii902x)
@@ -547,10 +551,18 @@ static int sii902x_bridge_attach(struct drm_bridge *bridge,
 	if (ret)
 		return ret;
 
-	if (sii902x->i2c->irq > 0)
+	if (sii902x->i2c->irq > 0) {
 		sii902x->connector.polled = DRM_CONNECTOR_POLL_HPD;
-	else
+
+		mutex_lock(&sii902x->mutex);
+		sii902x->hpd_enabled = true;
+		ret = sii902x_hpd_int_enable(sii902x);
+		mutex_unlock(&sii902x->mutex);
+		if (ret)
+			return ret;
+	} else {
 		sii902x->connector.polled = DRM_CONNECTOR_POLL_CONNECT;
+	}
 
 	ret = drm_display_info_set_bus_formats(&sii902x->connector.display_info,
 					       &bus_format, 1);
@@ -582,6 +594,39 @@ sii902x_bridge_detect(struct drm_bridge *bridge, struct drm_connector *connector
 	return sii902x_detect(sii902x);
 }
 
+static void sii902x_bridge_hpd_enable(struct drm_bridge *bridge)
+{
+	struct sii902x *sii902x = bridge_to_sii902x(bridge);
+	int ret;
+
+	mutex_lock(&sii902x->mutex);
+	sii902x_clear_interrupts(sii902x);
+	sii902x->hpd_enabled = true;
+	ret = sii902x_hpd_int_enable(sii902x);
+	mutex_unlock(&sii902x->mutex);
+
+	if (ret)
+		dev_err(&sii902x->i2c->dev, "failed to enable HPD interrupt\n");
+
+	schedule_work(&sii902x->hpd_work);
+}
+
+static void sii902x_bridge_hpd_disable(struct drm_bridge *bridge)
+{
+	struct sii902x *sii902x = bridge_to_sii902x(bridge);
+	int ret;
+
+	mutex_lock(&sii902x->mutex);
+	sii902x->hpd_enabled = false;
+	ret = sii902x_hpd_int_enable(sii902x);
+	mutex_unlock(&sii902x->mutex);
+
+	if (ret)
+		dev_err(&sii902x->i2c->dev, "failed to disable HPD interrupt\n");
+
+	cancel_work_sync(&sii902x->hpd_work);
+}
+
 static const struct drm_edid *sii902x_bridge_edid_read(struct drm_bridge *bridge,
 						       struct drm_connector *connector)
 {
@@ -1249,6 +1294,8 @@ static const struct drm_bridge_funcs sii902x_bridge_funcs = {
 	.atomic_enable = sii902x_bridge_atomic_enable,
 	.detect = sii902x_bridge_detect,
 	.edid_read = sii902x_bridge_edid_read,
+	.hpd_enable = sii902x_bridge_hpd_enable,
+	.hpd_disable = sii902x_bridge_hpd_disable,
 	.atomic_create_state = drm_atomic_helper_bridge_create_state,
 	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
 	.atomic_destroy_state = drm_atomic_helper_bridge_destroy_state,
@@ -1327,6 +1374,26 @@ static irqreturn_t sii902x_interrupt(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
+/* Report a connection change that raised no interrupt, e.g. during system sleep */
+static void sii902x_hpd_work(struct work_struct *work)
+{
+	struct sii902x *sii902x = container_of(work, struct sii902x, hpd_work);
+	enum drm_connector_status hpd;
+	unsigned int status;
+	bool changed;
+
+	mutex_lock(&sii902x->mutex);
+	changed = !regmap_read(sii902x->regmap, SII902X_INT_STATUS, &status);
+	hpd = sii902x_hpd_status(status);
+	changed = changed && hpd != sii902x->hpd_status;
+	if (changed)
+		sii902x->hpd_status = hpd;
+	mutex_unlock(&sii902x->mutex);
+
+	if (changed)
+		sii902x_hpd_report(sii902x, hpd);
+}
+
 /*
  * The purpose of sii902x_i2c_bypass_select is to enable the pass through
  * mode of the HDMI transmitter. Do not use regmap from within this function,
@@ -1589,6 +1656,7 @@ static int sii902x_probe(struct i2c_client *client)
 	}
 
 	mutex_init(&sii902x->mutex);
+	INIT_WORK(&sii902x->hpd_work, sii902x_hpd_work);
 
 	ret = devm_regulator_bulk_get_enable(dev, ARRAY_SIZE(supplies), supplies);
 	if (ret < 0)
@@ -1601,6 +1669,7 @@ static void sii902x_remove(struct i2c_client *client)
 {
 	struct sii902x *sii902x = i2c_get_clientdata(client);
 
+	cancel_work_sync(&sii902x->hpd_work);
 	drm_bridge_remove(&sii902x->bridge);
 	i2c_mux_del_adapters(sii902x->i2cmux);
 
@@ -1615,6 +1684,8 @@ static int sii902x_suspend(struct device *dev)
 	if (sii902x->i2c->irq > 0)
 		disable_irq(sii902x->i2c->irq);
 
+	cancel_work_sync(&sii902x->hpd_work);
+
 	mutex_lock(&sii902x->mutex);
 	if (sii902x->audio.active)
 		clk_disable_unprepare(sii902x->audio.mclk);
@@ -1656,6 +1727,10 @@ static int sii902x_resume(struct device *dev)
 	if (sii902x->i2c->irq > 0)
 		enable_irq(sii902x->i2c->irq);
 
+	/* The bridge connector checks the status from hpd_enable instead */
+	if (sii902x->connector.dev)
+		schedule_work(&sii902x->hpd_work);
+
 	return ret;
 }
 
-- 
2.43.0

