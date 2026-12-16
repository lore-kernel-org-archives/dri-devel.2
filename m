Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E457F606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=d2qG0wAP;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=UP+Xlj3m
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D53911245B;
	Wed, 16 Dec 2026 07:18:13 +0000 (UTC)
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com
 [148.163.154.28])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2E342112318
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:17:55 +0000 (UTC)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
 by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG6rJsk2848595; Wed, 16 Dec 2026 01:17:48 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=cBSYGRAvjhYq2fE6CzYd+7tb5+Dp62W5cYPDI7xsX
 dY=; b=d2qG0wAP13OudPX8zh23bJpUUsaBzjaLOB8WYLDtIe5lNP+0IcgoYBe2v
 P86eUgKHJUGtnxm35Atm/xWIi7rLAyOj0tNVG5WU3RW83iUTi8e9NHNDtXsVsBBt
 S4sMp8WhQK+mqkAFq/SvAPV2j3vBBDz9E+lDzvdjLv9UfxMFBI0NjpiCnC9zIWXK
 drt/MDNg9HE/wocnAicO4bV90OyQ2kps2IGZOBwX54LZ+wugf8zh9ASViLvmYTjq
 YOD0HSHFgmqKRnM9r7xl1XFCfMne7w5yWC+Kve3bcCaiDDEtF382YwmKOO7jq/J5
 pUDbfHUkStpngEzVLKAJ9t5l7RQ7A==
Received: from ph7pr06cu001.outbound.protection.outlook.com
 (mail-westus3azon11010071.outbound.protection.outlook.com [52.101.201.71])
 by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jkgqu1puu-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 01:17:47 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BG3v3MIZCft3LwvJLEAauCx8exZ2kX1vGt2O2a0xQlcYltSCf0UNkvpeSK08pgHnOxmJW4WRV1V+l+My73FJEZhCOQLjTqgQRXkLhIiu2fOVqRka1FeJLbROMg/hJz5+r9anXgK9S3/sVDDF8/wbO3W9NWn95rUvRnAd2ZzTkpBkNixVdCAXa2xBH0U3fVextGhrg7bz6a7l26iy8VlApXFxyXghLy0ugIkPyfl8uHAoHjC5jXjAeUd9hXr4J1oXT1vHxAwCOOpK8cx0CkBoe2JdNbdjJpx9Df1qFoueSJH6zkWdpxrcTLYhsukbwNj36ZYFiYRAG/qQEhWPEx9S8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cBSYGRAvjhYq2fE6CzYd+7tb5+Dp62W5cYPDI7xsXdY=;
 b=pqwwLRjy8DJ3yrCudSdjmwFAX/Tl1MZ7hR5fIyOuy5MBKbMWguNTtGcHuvyM018BzjJJbn8epGcmjdsDAVmwn4NEfQv2yORHtJ+EBjn0d6bS7ErW0fQICdWX4atapoIveh5crV3KU+M87FaGG3EooZpdBQ+nMBfyzaY+b/G8lrDX+iTcqtw0iXo54Evcp9mQSJbZnvownLqhdML+pqpUJtBFIvbdV+2683gDCeXL0GcroAxiREiBmuSu8RGJ57tZz6B87IFd8FgtnPZMyZXuCsX1SfxOD+t5wP+te5fFa2et1frsCXuEDuaw6rTNt7ZytgGXi+IkuMyufuX2L3ocRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=phytec.de smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cBSYGRAvjhYq2fE6CzYd+7tb5+Dp62W5cYPDI7xsXdY=;
 b=UP+Xlj3m2AwoUkIU1GOqdmWfQj6nicW0PBkFTdmufEcqf+L0Ug5b6ixIgKLD0D1XnXVwm6LEmWZsgxtBMB8mNDR474oCeha/FoUo2vIYubAPg+sFnTJO+j/2atNuuWt/GNv6PZ+to5p5ulUlhafPcso3x5+aYVBmuZFGtwwvhPw=
Received: from PH7P222CA0025.NAMP222.PROD.OUTLOOK.COM (2603:10b6:510:33a::19)
 by PH8PR10MB6597.namprd10.prod.outlook.com (2603:10b6:510:226::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 16 Dec
 2026 07:17:41 +0000
Received: from PH2PEPF00048917.namprd05.prod.outlook.com
 (2603:10b6:510:33a:cafe::52) by PH7P222CA0025.outlook.office365.com
 (2603:10b6:510:33a::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 07:17:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 PH2PEPF00048917.mail.protection.outlook.com (10.167.243.73) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 07:17:40 +0000
Received: from DFLE208.ent.ti.com (10.64.6.66) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 01:17:03 -0600
Received: from DFLE200.ent.ti.com (10.64.6.58) by DFLE208.ent.ti.com
 (10.64.6.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 01:17:03 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE200.ent.ti.com
 (10.64.6.58) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 16 Dec 2026 01:17:03 -0600
Received: from localhost (mz02jj9v.dhcp.ti.com [128.247.75.230])
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BG7H3s94011571;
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
Subject: [PATCH v3 04/10] drm/bridge: sii902x: Extract helpers for power state,
 interrupts and audio
Date: Wed, 16 Dec 2026 01:15:48 -0600
Message-ID: <20261216071555.3538537-5-sen@ti.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216071555.3538537-1-sen@ti.com>
References: <20261216071555.3538537-1-sen@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH2PEPF00048917:EE_|PH8PR10MB6597:EE_
X-MS-Office365-Filtering-Correlation-Id: e5276885-368f-4844-8b58-08df5b44ab8d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|7416014|23010399003|82310400026|376014|56012099006|261009223027099003|261009221227099003|6133799003|3023799007|18002099003|22082099003|261028144727099003|261102123227099003|261021121427099003|261022105027099003|261021123027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: +rfQXNon7AsUbUN+v24SSSOScyY03uAO3d24CNmHSHnO1UkY1ScQRTvH1AwvVAgUveeTdcDlJYfL2o/6WHcxuHUcrukbdy7AsnuFCsbTdxmi5I5XkATA/icBGZwbnXnPvr8he3ZhgoL9QQpa8zxUNyqFgwZXFrVeu9mPjPC6Ryd97bNmqRv2jrgOZ512m+JPNG2VFZtx/bqbN/SgHwLpTYcwzSCb+PpXPquUIodnkUU+h4OW1pKaMfo7uxURGUcsmeTjfwc5L+gtDVAZ2esm6iuF4Lk1c5Wr5xntxoXDh4dq5rzO6TIOl5fnC9/OHg1vA5onv4imTs/XC1ZAzK9gzvSDOHfEJB2X5HubnSkTz1VLOtFNQUsyTH9xduAF2BwRMx8KsMxfoCOvONhux5i4toL6PCWnq8eD2ccSU7NlFtpIDylOWGYiXlH+1DAy9jg68ISxac4XLaPT2P/h1+or4RMYW5bQAgfC6FRSYpHU6x3Srnj1oj1mj5qpyiOtUo1h3+XMkFUjjYeAX59QP0vrgVS89I8C7Ka8bkk0C9V3pXTrS1kPVXm1Z/L5BRyWFrE8U3N/2H+9v9QCS0ObFMjU7bgrekCwId8sepl0Qd7PvqXvxyB5PQUFqgHRvAfsGCJz9JrKvQ9vG1J6bJrpe8kIaQKPFtodoig8Vv+99hf1usUaayvOKwwiTyMOBU2vyQw5hHj/6jtfy1i4Gh7C/ldsng==
X-Forefront-Antispam-Report: CIP:198.47.21.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet200.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(7416014)(23010399003)(82310400026)(376014)(56012099006)(261009223027099003)(261009221227099003)(6133799003)(3023799007)(18002099003)(22082099003)(261028144727099003)(261102123227099003)(261021121427099003)(261022105027099003)(261021123027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Zh5wAScEc8kqDYyCuM9m5r0jgIHXjD/rZdrtiAD/yVEG9n7Spo+3ALRvCAAyjAvrX0rEo+8qVb5S+Iy3jIoVnQUpYkkiK7VZAfvqUknIrns7Ic9fCm6YMl+mK8VTYpi4ZxO40Qj3a3DMxhTd3D+88rFonvuppHL7JddjGYvq8HmtxVCGqBzPd2JWaxj/1QEsKcY32kQ0ggFxpSUSIFcijteljKjn1sTypcq2DOHDhApmURO8nCt1kLqRYqJaRe7/u6DZlyQAyBgyDTPbBLLPKL0YKEQDSN/4e7d4C+IPZuIOM8f4QUCOME1QlORCEb0wdaGZmQeutEQTyN0cqK0xx8i0FsCKTQIY0YVUNj07cZ3X3Phb9mfdpIehx9TB+sLVUClDQmZD6EE2ggA5zecTpTc03gpHZ0Bi1H7zg0aiiA+V+FXkyXRM+/tHk8Q0bMhq
X-Exchange-RoutingPolicyChecked: VSnXxeixi+uzracjeHMmK4BFsFfIcr2I5lTdRxrHRtgWlNd3Dva3Cd6Mn8R0UJwTsnj2ORxuarKF8y1YdY1vfxFi/W3JnQ2nncOGXLKisiuasaqPumGvnnnu5xJx5TChkTmsyKa3owiMR5/EKfXnTgE5A38se8byx7suPFggCuyDTWwzBROIfTN/4P5WuXENpq7H++N/xufMBNEveDzo2TVXcEHS3c72UykK56cuSaOIVXydE50R6KTNeM7y92/EuPD2gDEdY/nWtnILBqB4rL5odb79D+Pw4J+T3apDuEG0rPjdy2AiFSRIR8Sf17KMUWxkE9/Exwh7BkBtrGJO0Q==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 07:17:40.2966 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e5276885-368f-4844-8b58-08df5b44ab8d
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.194];
 Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: PH2PEPF00048917.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR10MB6597
X-Proofpoint-GUID: HgRuSKZTodiZyoMkWwE34ubUFvB9JPQy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfX3zHBfbCN1Zco
 MuYofOxpEyFkdleupBCilvzrDCiH16XuwoOtf1WRmpqG8fepgehMESdLYkTB9G5fi/psGxEtFEM
 BGH+pJNmcVrK6DyKaE5MJ9S21p9EvHUMAr37ZA6rwBgItLAMTQwyfO2ZUGTpFM70ORWQKHB89JE
 HRlxN7bobUnJ0aIJnDIqgBDAWpTb/NNIdT03fSiqLhgblqA2Y68YBBSv8fnA/jZC2Za4ir+V4VM
 hT/CPL/vE6DgFdsnXB4dRRnM1gPQ7IcwUR4mqozA2Gw0ZjWIjaHLiSc6JNaBqkVqFpuhFHfAaAN
 Avm4WKGCeVMbnmxb96kNNyEqN/ZBZon2923gXrocI6WsfxOmdesDZsglG601avgS6jbuELa/VeL
 BNxUik9XeFXjKFlcJbaCtusdSH4DBXoqI5xY8LDeZ1caw2qJDK2P359u8v6YsjMj/jtbCuk7OGv
 oSFU/XCaXjUCaGn51qQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfXyEWc383WQL9B
 66ukr/1k4DFqNMr/ivhOU7kn6os8VPGTqunwZDtrDt4rdrT1j8lrKPx2e5Fcj9+gbkLyUAsjypH
 i9JzY/fWdcKaY41FTG3DO0okeYxlBpU=
X-Proofpoint-ORIG-GUID: HgRuSKZTodiZyoMkWwE34ubUFvB9JPQy
X-Authority-Analysis: v=2.4 cv=e9GT2qp/ c=1 sm=1 tr=0 ts=6b223b1b cx=c_pps
 a=zi9RuwRnjJAIHZVcFFhnlA==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=sozttTNsAAAA:8 a=n3j7UlXqhBFLthlrhKwA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160028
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

Add few helpers to clean up the code and of which will be used in the
subsequent patches of this series.

The helper functions are:
- sii902x_set_power_state()
- sii902x_clear_interrupts()
- sii902x_audio_decode_l0()
- sii902x_audio_get_config()

Signed-off-by: Sen Wang <sen@ti.com>
---
 drivers/gpu/drm/bridge/sii902x.c | 92 +++++++++++++++++++++++---------
 1 file changed, 66 insertions(+), 26 deletions(-)

diff --git a/drivers/gpu/drm/bridge/sii902x.c b/drivers/gpu/drm/bridge/sii902x.c
index 52111dae16be..949efca64fe7 100644
--- a/drivers/gpu/drm/bridge/sii902x.c
+++ b/drivers/gpu/drm/bridge/sii902x.c
@@ -321,6 +321,39 @@ static const struct drm_connector_helper_funcs sii902x_connector_helper_funcs =
 	.get_modes = sii902x_get_modes,
 };
 
+static int sii902x_set_power_state(struct sii902x *sii902x, unsigned int d_state)
+{
+	return regmap_update_bits(sii902x->regmap, SII902X_PWR_STATE_CTRL,
+				  SII902X_AVI_POWER_STATE_MSK,
+				  SII902X_AVI_POWER_STATE_D(d_state));
+}
+
+static unsigned int sii902x_clear_interrupts(struct sii902x *sii902x)
+{
+	unsigned int status;
+
+	if (regmap_read(sii902x->regmap, SII902X_INT_STATUS, &status))
+		return 0;
+
+	regmap_write(sii902x->regmap, SII902X_INT_STATUS, status);
+	return status;
+}
+
+static int sii902x_audio_decode_l0(struct sii902x *sii902x)
+{
+	int ret;
+
+	ret = regmap_write(sii902x->regmap, SII902X_IND_SET_PAGE, 0x02);
+	if (ret)
+		return ret;
+
+	ret = regmap_write(sii902x->regmap, SII902X_IND_OFFSET, 0x24);
+	if (ret)
+		return ret;
+
+	return regmap_write(sii902x->regmap, SII902X_IND_VALUE, 0x02);
+}
+
 static void sii902x_bridge_atomic_disable(struct drm_bridge *bridge,
 					  struct drm_atomic_commit *state)
 {
@@ -350,9 +383,7 @@ static void sii902x_bridge_atomic_enable(struct drm_bridge *bridge,
 
 	regmap_update_bits(sii902x->regmap, SII902X_SYS_CTRL_DATA,
 			   SII902X_SYS_CTRL_OUTPUT_MODE, output_mode);
-	regmap_update_bits(sii902x->regmap, SII902X_PWR_STATE_CTRL,
-			   SII902X_AVI_POWER_STATE_MSK,
-			   SII902X_AVI_POWER_STATE_D(0));
+	sii902x_set_power_state(sii902x, 0);
 	regmap_update_bits(sii902x->regmap, SII902X_SYS_CTRL_DATA,
 			   SII902X_SYS_CTRL_PWR_DWN, 0);
 
@@ -607,19 +638,18 @@ static const struct sii902x_sample_freq {
 	{ .freq = 192000,	.val = SII902X_TPI_AUDIO_FREQ_192KHZ },
 };
 
-static int sii902x_audio_hw_params(struct device *dev, void *data,
-				   struct hdmi_codec_daifmt *daifmt,
-				   struct hdmi_codec_params *params)
+static int sii902x_audio_get_config(struct device *dev,
+				    const struct hdmi_codec_daifmt *daifmt,
+				    const struct hdmi_codec_params *params,
+				    u8 *i2s_config, u8 *config_byte2,
+				    u8 *config_byte3)
 {
-	struct sii902x *sii902x = dev_get_drvdata(dev);
 	u8 i2s_config_reg = SII902X_TPI_I2S_SD_DIRECTION_MSB_FIRST;
 	u8 config_byte2_reg = (SII902X_TPI_AUDIO_INTERFACE_I2S |
 			       SII902X_TPI_AUDIO_MUTE_ENABLE |
 			       SII902X_TPI_AUDIO_CODING_PCM);
 	u8 config_byte3_reg = 0;
-	u8 infoframe_buf[HDMI_INFOFRAME_SIZE(AUDIO)];
-	unsigned long mclk_rate;
-	int i, ret;
+	int i;
 
 	if (daifmt->bit_clk_provider || daifmt->frame_clk_provider) {
 		dev_dbg(dev, "%s: I2S clock provider mode not supported\n",
@@ -683,6 +713,28 @@ static int sii902x_audio_hw_params(struct device *dev, void *data,
 		}
 	}
 
+	*i2s_config = i2s_config_reg;
+	*config_byte2 = config_byte2_reg;
+	*config_byte3 = config_byte3_reg;
+
+	return 0;
+}
+
+static int sii902x_audio_hw_params(struct device *dev, void *data,
+				   struct hdmi_codec_daifmt *daifmt,
+				   struct hdmi_codec_params *params)
+{
+	struct sii902x *sii902x = dev_get_drvdata(dev);
+	u8 i2s_config_reg, config_byte2_reg, config_byte3_reg;
+	u8 infoframe_buf[HDMI_INFOFRAME_SIZE(AUDIO)];
+	unsigned long mclk_rate;
+	int i, ret;
+
+	ret = sii902x_audio_get_config(dev, daifmt, params, &i2s_config_reg,
+				       &config_byte2_reg, &config_byte3_reg);
+	if (ret)
+		return ret;
+
 	ret = clk_prepare_enable(sii902x->audio.mclk);
 	if (ret) {
 		dev_err(dev, "Enabling mclk failed: %d\n", ret);
@@ -744,16 +796,7 @@ static int sii902x_audio_hw_params(struct device *dev, void *data,
 	if (ret)
 		goto out;
 
-	/* Decode Level 0 Packets */
-	ret = regmap_write(sii902x->regmap, SII902X_IND_SET_PAGE, 0x02);
-	if (ret)
-		goto out;
-
-	ret = regmap_write(sii902x->regmap, SII902X_IND_OFFSET, 0x24);
-	if (ret)
-		goto out;
-
-	ret = regmap_write(sii902x->regmap, SII902X_IND_VALUE, 0x02);
+	ret = sii902x_audio_decode_l0(sii902x);
 	if (ret)
 		goto out;
 
@@ -958,13 +1001,12 @@ static irqreturn_t sii902x_interrupt(int irq, void *data)
 {
 	struct sii902x *sii902x = data;
 	enum drm_connector_status hpd;
-	unsigned int status = 0;
+	unsigned int status;
 	bool changed;
 
 	mutex_lock(&sii902x->mutex);
 
-	regmap_read(sii902x->regmap, SII902X_INT_STATUS, &status);
-	regmap_write(sii902x->regmap, SII902X_INT_STATUS, status);
+	status = sii902x_clear_interrupts(sii902x);
 	hpd = sii902x_hpd_status(status);
 	changed = (status & SII902X_HOTPLUG_EVENT) && hpd != sii902x->hpd_status;
 	if (changed)
@@ -1102,7 +1144,6 @@ static const struct drm_bridge_timings default_sii902x_timings = {
 static int sii902x_init(struct sii902x *sii902x)
 {
 	struct device *dev = &sii902x->i2c->dev;
-	unsigned int status = 0;
 	u8 chipid[4];
 	int ret;
 
@@ -1131,8 +1172,7 @@ static int sii902x_init(struct sii902x *sii902x)
 	}
 
 	/* Clear all pending interrupts */
-	regmap_read(sii902x->regmap, SII902X_INT_STATUS, &status);
-	regmap_write(sii902x->regmap, SII902X_INT_STATUS, status);
+	sii902x_clear_interrupts(sii902x);
 
 	if (sii902x->i2c->irq > 0) {
 		regmap_write(sii902x->regmap, SII902X_INT_ENABLE,
-- 
2.43.0

