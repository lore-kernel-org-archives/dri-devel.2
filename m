Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9208606A322
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:18:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=niEjh6Dc;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=VeMfOclL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 12F1A112335;
	Wed, 16 Dec 2026 07:18:05 +0000 (UTC)
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 884AB112306
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:17:52 +0000 (UTC)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
 by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BG6r0k51681388;
 Wed, 16 Dec 2026 01:17:44 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=hnOqe06bcEL+7r+mKv8Zzm/iOfxS497tyZHpLZ+CO
 sc=; b=niEjh6DcupGEvGiWemsQJoIsxNmDGAkuqUK+OZk6qZ6rlPCa55bdro22N
 zY8s5ATayM7FIGfHIBZtJjO+vkAMYmkS3JX4thXjMFoM3QTibqh9erKkhlDt/AlP
 bJZJkKS+5xmZA5yj/EtscWphRhdXXkrjUNhPrGCyU3VjQgl1ZNM8SB7LX4fyPUOG
 ZFMv7RaUQZ2j+QxiAWBL8RJ3/XbWXXtoLS52Ch0UqQifZlJlC4kM3dJ0AGnSCJyF
 UUhtZSn9TmPfSAR+7bRnt/0hGB5g4KVaB5SaD4L5Y0QHoYFS55zAU3JhPny70RmV
 l2G6CrhyVyBnFsJKIsOGhZrICs5pA==
Received: from sa9pr02cu001.outbound.protection.outlook.com
 (mail-southcentralusazon11013007.outbound.protection.outlook.com
 [40.93.196.7])
 by m0384305.ppops.net (PPS) with ESMTPS id 4jkgq39r6g-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 01:17:44 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oOmy/75zUV3JTWwqjfp3UdqiBXOW12JB33itRMJyjwOGjoP9iGaGyVq8VMl6T0QA6szwTChfOQ/VojyumtCPDCigohohdGtuwrJjlE0jWn0CAu1K41+kO9cEpBLsUb7cMQ4JVCcKBw1hyC3iVGcKUMOHoSlTLzTsSEOdviWgoQL+kXShYglKZgebdqa4GtM7SGlACS+Z4+huWWxcWcGK68dc47pNUVarf96KVV9gx6D2loXYttT+0Wo2DDSwodZrZ429v3jj+m1hh18kFT7VYEG9TbGZKyzR3XEiX05HOxSl+x2c+kFcuwFwqXX/dVlPraZ20fPsrsC0Z6qTT0pLXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hnOqe06bcEL+7r+mKv8Zzm/iOfxS497tyZHpLZ+COsc=;
 b=FVZlBldQ4SLSoXZCNQ5gK6MZOYpzyfLBXsbupUcieyEOYwehhC/exSUaDc8cW8Ym1KhyiB1Ceg044Mjdss9DtPRXjveS31jvW8OtYlPLlBt/7hFeVMzal7adJIWmE3IUo6ONgJa37El0j0F5mhFljRXqahFV6uCl+MD+T0Qt/kmcMyQwG1yh1mZI99N3byn9XTkSkmHYpvnj4FJCO4Pwhfs0skbYpVVUGHCUzMLYAm4QmukeQ5Eu57rt0CrltpEZs7s1zqBnRBABFZ81Q4/yBFBn6jWjZ6BTmEKphxICHsEqB3O67BclCuhshNbxsrKCMe2Ie55Ncddcoq2O2nZKgg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=phytec.de smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hnOqe06bcEL+7r+mKv8Zzm/iOfxS497tyZHpLZ+COsc=;
 b=VeMfOclLRKoTp0j6yfVdebbrtc7FNSg2nmNY8jlFnOe0IE4ZnY0osl/s0R3BzGq84Ma0YllPizztf565Oc8sY6OgVFbb8Blrjfe8qKfT5VmJZwkUy3r5+hoh45c7bucAFiGf5IJkfb0RgPaHm8n/8LBGsXcLLdJT4KzszNYQbFg=
Received: from PH8P220CA0055.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:2d9::23)
 by DM3PPFBBE6F5DB9.namprd10.prod.outlook.com (2603:10b6:f:fc00::c45)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 07:17:42 +0000
Received: from PH2PEPF00048913.namprd05.prod.outlook.com
 (2603:10b6:510:2d9:cafe::5b) by PH8P220CA0055.outlook.office365.com
 (2603:10b6:510:2d9::23) with Microsoft SMTP Server (version=TLS1_3,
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
 PH2PEPF00048913.mail.protection.outlook.com (10.167.243.69) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 07:17:40 +0000
Received: from DFLE206.ent.ti.com (10.64.6.64) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 01:17:03 -0600
Received: from DFLE210.ent.ti.com (10.64.6.68) by DFLE206.ent.ti.com
 (10.64.6.64) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 01:17:03 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE210.ent.ti.com
 (10.64.6.68) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 16 Dec 2026 01:17:03 -0600
Received: from localhost (mz02jj9v.dhcp.ti.com [128.247.75.230])
 by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BG7H3qb3099391;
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
Subject: [PATCH v3 05/10] drm/bridge: sii902x: Program the video mode from
 atomic_enable instead
Date: Wed, 16 Dec 2026 01:15:49 -0600
Message-ID: <20261216071555.3538537-6-sen@ti.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216071555.3538537-1-sen@ti.com>
References: <20261216071555.3538537-1-sen@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH2PEPF00048913:EE_|DM3PPFBBE6F5DB9:EE_
X-MS-Office365-Filtering-Correlation-Id: e81d7ede-41c7-4e50-78c2-08df5b44ab98
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|376014|23010399003|1800799024|7416014|18002099003|22082099003|261009221227099003|10067099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: 6bJB5iODE/fInz1zYjSzoQYbKu7K+XKO8znALKI1UPNzBM6j4ZXjshSSYlbL3bu73gvtChxVZslrzcLv10vP4dWSYTPNfv0u6cBFeQxYavJMt2i8f4doLm7o9kGDt2l/+gKkMQe7RG0riFOSTryNjrSgptYOD8F2D3wFFNIdE4e0HrEIzO//Hu6A2UaTYxPPN/NNw6VVnS5IKNJ5qG2Jcg16jDEfhJbL2iXTlBtvbOWgjWxrRr9sUoZp1mBqAqBO6MbE8nltMzZz0DPqP5vDJkL4kWdjiI8VsdavzC8pz182Gy1qljlQSKG6DiTNNgYjwmD1gxNszQ6Y3x+AaTHDvB73NaJkNHBNFRkunY1gEES86w+AeLKfPrkLt0Dkk/oJHptcBzQPqkgaHmows/Y6F3DM0Yj/7BfJcBEqe2G9+VZON6OlG+4JtcQWw+kCKnCrc6NmooQ4bpsP38j7wYRGz4zil3gEFDFWW/RG6xR07sZ2aL2Mq4zBpl0E5FqBeAvRwHPSj/56HSEi20EnUly64uajy18DJZ4NtqEd72bzLMyJqo4fq8nCNPiysTOeCPwfl0sHOPYbUE/pKh0LpH+2vyZubKfQYuy4m12PLmo52EbgXN/rYvsrrtUC+eb+qIznhdE+nh+lli116K3Qk8LUso/vAHgmDw8d6m66+iX8uuK0Aa3ShmyCRWaRuCWsOzq12wI/IoRZ1OtYmaxeQBHAcA==
X-Forefront-Antispam-Report: CIP:198.47.21.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet200.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(376014)(23010399003)(1800799024)(7416014)(18002099003)(22082099003)(261009221227099003)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Vr5sQ2zY9b4EY1t638vCTvobgSUmkbVLjSCx+rjBD4ISuvTt68rOuLoLt5+WkeQdtc/yTdHmjM8Li2fGFNeS7sW/bd8IBHUVHGJlqVbVARxWEyhRySckPJhUrdimF6o6H4V+lIgQtpebyMHvlPMctfmuD8pT08CmL+sEGjXeACnnkeeCzCt7B6tfDi4x3ONo5nZHW6VpCTep2up+NtRAoemXTUnjC4QSoQf2P8hmFfXdgycYTwWQWglDqzq/o5jRW4WRVHJ7IRc+91lbnteQ6a+czNLpviIgmUjEBQxbQUc+us5lZbQnLVZ7mhfpA6PxWRm8wMnBwx4Lng4jH8l9Vi0KIO0mtfZqYP6UYlqe/VwsKPFdmi1cd9Wk1H0lOSAwFAcoVkcYruboKS7D7S7HOdUW/7U2WHUERT/RCjOr4ca+oMq3dVNSN9OJ+JQ/WNaq
X-Exchange-RoutingPolicyChecked: iQ+j/Rufeu0GJMy/scnxreSJALdBKIH1C+T84bFh2oY4D1VDRhefw3EjPVMZNUSJPX2MlK09LBX/GQ9d6Ex2xFz9WUxLo59raiXjF5Jj14GgyxCae3yTVOM6fjdXgC7gvNbnxStWZvxx/pRyLVCJLBaO/ud8BOzYU+U4gaOgjVYdcVJndMGwAeDcYx1kkOs3OEUFTqyWMO5YGA15itgHPVWlYafbA6UGLyQYtU0eoWfjwvkepLpFTyOfBZuK6Wvi2Vw3tTpe6qVPipRNu//XkcfjbM+mGge18FyHDKzXbUNUiiqQZijPbiXht9i4zQ6icaKNx0MXXQwUNo+EFBEMQA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 07:17:40.3631 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e81d7ede-41c7-4e50-78c2-08df5b44ab98
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.194];
 Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: PH2PEPF00048913.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPFBBE6F5DB9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfX5U9Ci57eAv+R
 adXMujsimy2lFNzSI52A0UuXFPZpz5BhpccsOLJkoKRtgiSRR/m0NhrlB9ydKuTrmakphN9OODm
 9/UwaR7TRMHDbu7VbSmoQKr/2iFChQESkHqRfwr6hiem8GDvFBCrQYsNJMR3GHiTmNuPnMvYV2x
 H7lculZbycswiDHXtbhK4KpT+YY2iddJH/KrNnNeX77Zx1A6MQSPF+Tl2kRBMETRsxg7nqPmau5
 6IqvyGyciHfodWt7Ov1a1bdep2WeVSwVcu+bxOO2/ih1+SVWFM3Vw2sLUC2orwDjpwhv3DNHWEr
 LR3QTalskmmAFmn7CYE1zAqy/WJ1843vYwJzcgWBlUu7Y52f5ouKUSB8IyqRvNuzfGNnU4Ty13b
 e/WQcW3j4nyIYnKxJnya38CjPw8PKFIfDoOgsv4L35e66YQUoPaLCcLJ6IQgZf8iGTVjxTDMzM3
 bCKkOMi8inoOItvopDg==
X-Proofpoint-ORIG-GUID: t8MH6EjhlKOVZzSo6D0adwutMaO0svOA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfX+1HfhYJLAKdU
 IMJhV7qiTtsIuvSdcPekeuM6Zt8O/LGzjiXa088Ihm3rz9YomMBaUO8DH8RNSp9wmjtljE09NVw
 EvAvO5kV6Do+ceqluPkagNJOnY0vAVU=
X-Authority-Analysis: v=2.4 cv=eLaGH3p1 c=1 sm=1 tr=0 ts=6b223b18 cx=c_pps
 a=B1kIKGfTVomdQYahC0fm5g==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22
 a=sozttTNsAAAA:8 a=V23ZUSDXTHRKUHnBgIAA:9
X-Proofpoint-GUID: t8MH6EjhlKOVZzSo6D0adwutMaO0svOA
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

The driver writes the video timing and the AVI infoframe from the
deprecated mode_set callback, before atomic_enable runs. The HDMI connector
helpers need the atomic state to write infoframes, and later pm changes
need the chip set up again before any register is written for a mode
change.

Therefore write the video mode from atomic_enable instead. The register
writes and their order are unchanged.

Signed-off-by: Sen Wang <sen@ti.com>
---
 drivers/gpu/drm/bridge/sii902x.c | 66 +++++++++++++++++++-------------
 1 file changed, 39 insertions(+), 27 deletions(-)

diff --git a/drivers/gpu/drm/bridge/sii902x.c b/drivers/gpu/drm/bridge/sii902x.c
index 949efca64fe7..440539dfd0ea 100644
--- a/drivers/gpu/drm/bridge/sii902x.c
+++ b/drivers/gpu/drm/bridge/sii902x.c
@@ -368,33 +368,9 @@ static void sii902x_bridge_atomic_disable(struct drm_bridge *bridge,
 	mutex_unlock(&sii902x->mutex);
 }
 
-static void sii902x_bridge_atomic_enable(struct drm_bridge *bridge,
-					 struct drm_atomic_commit *state)
+static void sii902x_set_video_mode(struct sii902x *sii902x,
+				   const struct drm_display_mode *adj)
 {
-	struct sii902x *sii902x = bridge_to_sii902x(bridge);
-	struct drm_connector *connector;
-	u8 output_mode = SII902X_SYS_CTRL_OUTPUT_DVI;
-
-	connector = drm_atomic_get_new_connector_for_encoder(state, bridge->encoder);
-	if (connector && connector->display_info.is_hdmi)
-		output_mode = SII902X_SYS_CTRL_OUTPUT_HDMI;
-
-	mutex_lock(&sii902x->mutex);
-
-	regmap_update_bits(sii902x->regmap, SII902X_SYS_CTRL_DATA,
-			   SII902X_SYS_CTRL_OUTPUT_MODE, output_mode);
-	sii902x_set_power_state(sii902x, 0);
-	regmap_update_bits(sii902x->regmap, SII902X_SYS_CTRL_DATA,
-			   SII902X_SYS_CTRL_PWR_DWN, 0);
-
-	mutex_unlock(&sii902x->mutex);
-}
-
-static void sii902x_bridge_mode_set(struct drm_bridge *bridge,
-				    const struct drm_display_mode *mode,
-				    const struct drm_display_mode *adj)
-{
-	struct sii902x *sii902x = bridge_to_sii902x(bridge);
 	struct regmap *regmap = sii902x->regmap;
 	u8 buf[HDMI_INFOFRAME_SIZE(AVI)];
 	struct hdmi_avi_infoframe frame;
@@ -442,6 +418,43 @@ static void sii902x_bridge_mode_set(struct drm_bridge *bridge,
 	mutex_unlock(&sii902x->mutex);
 }
 
+static void sii902x_bridge_atomic_enable(struct drm_bridge *bridge,
+					 struct drm_atomic_commit *state)
+{
+	struct sii902x *sii902x = bridge_to_sii902x(bridge);
+	const struct drm_connector_state *conn_state;
+	const struct drm_crtc_state *crtc_state;
+	struct drm_connector *connector;
+	u8 output_mode = SII902X_SYS_CTRL_OUTPUT_DVI;
+
+	connector = drm_atomic_get_new_connector_for_encoder(state, bridge->encoder);
+	if (WARN_ON(!connector))
+		return;
+
+	conn_state = drm_atomic_get_new_connector_state(state, connector);
+	if (WARN_ON(!conn_state || !conn_state->crtc))
+		return;
+
+	crtc_state = drm_atomic_get_new_crtc_state(state, conn_state->crtc);
+	if (WARN_ON(!crtc_state))
+		return;
+
+	if (connector->display_info.is_hdmi)
+		output_mode = SII902X_SYS_CTRL_OUTPUT_HDMI;
+
+	sii902x_set_video_mode(sii902x, &crtc_state->adjusted_mode);
+
+	mutex_lock(&sii902x->mutex);
+
+	regmap_update_bits(sii902x->regmap, SII902X_SYS_CTRL_DATA,
+			   SII902X_SYS_CTRL_OUTPUT_MODE, output_mode);
+	sii902x_set_power_state(sii902x, 0);
+	regmap_update_bits(sii902x->regmap, SII902X_SYS_CTRL_DATA,
+			   SII902X_SYS_CTRL_PWR_DWN, 0);
+
+	mutex_unlock(&sii902x->mutex);
+}
+
 static int sii902x_bridge_attach(struct drm_bridge *bridge,
 				 struct drm_encoder *encoder,
 				 enum drm_bridge_attach_flags flags)
@@ -572,7 +585,6 @@ sii902x_bridge_mode_valid(struct drm_bridge *bridge,
 
 static const struct drm_bridge_funcs sii902x_bridge_funcs = {
 	.attach = sii902x_bridge_attach,
-	.mode_set = sii902x_bridge_mode_set,
 	.atomic_disable = sii902x_bridge_atomic_disable,
 	.atomic_enable = sii902x_bridge_atomic_enable,
 	.detect = sii902x_bridge_detect,
-- 
2.43.0

