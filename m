Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46BBE606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:18:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=KRIJZh4c;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=skdllR+Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 91DC311244F;
	Wed, 16 Dec 2026 07:18:33 +0000 (UTC)
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com
 [148.163.154.28])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 68A5D112335
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:17:53 +0000 (UTC)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
 by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG6rEZt2848435; Wed, 16 Dec 2026 01:17:45 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=iRCWXf7pIXRM5OYTe2SH+WdeXO/ma1X0ZMfdp1zmR
 iA=; b=KRIJZh4cac8Lt8ITb8OSRhQ8S7GHA14PCMaizQAgLluQhOpWkcCObENuc
 OgMykgHiGPL5x9nYRthTaW8AGDQDxd0bl29rp/34tZuepvDdmRAJr8Y9yKaj6rN/
 twm66shfeCe8rUGRXdffN9DWRIKeddBoldiDeV9nb5Im4PiQJVJLU5ubqdxSiiDa
 OHt0I37QVHy3/BTC5RJMDyCnFpmvpTHk5p82ANQW5Z7uii/NXUBnwQpV9SL5fRcS
 9NNTeZVZtYFCPQlCGQqVhdXu1xkUx+nVZpHEwQjJAtkqIiMIYobGdvB5uEnPSWIS
 Kgc0Tl6osWrIVw9CaRIwl8OeqnzMA==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11013016.outbound.protection.outlook.com
 [40.107.201.16])
 by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jkgqu1pur-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 01:17:45 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r0x5hYaZ8MPwgcCMZiAP9bSP2Wap5qgfVBGl+Ucbj+MjfPVeWgxPh5daKbsxbsUBEKZCHk6FhaudXQnfSi/Xf3h0exqW6sR7pCpBr4zhX3YDlPMUV3ptRtAOlKXup/TzcuWPs4ymuvLxxNfA2uafXoK7chbp3gR3ESlmDyxaK3EHPJiV3kCuuqkv/5Oc68f7MK3lvfW74jwTswi+JJ8A1VgsTYhH4BPplABoZJppoqCoKGeWec0TxArgGhr+O4yAd5wZJRwQVx21NIGG/bo7idSId3rnr3AMeALxCYCIz26KE3LznwI4BkLU/hgIpVxdazQ2bfgiFRjvzfdlgA+/AA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iRCWXf7pIXRM5OYTe2SH+WdeXO/ma1X0ZMfdp1zmRiA=;
 b=mqiOMo6zGR1dWR2FRnxGz2qf5yLt9rAGEeqFaNKUAOKrWT6ylj75l704y+8i+U1pCrc+qcaFzwAtTloDb1sCNwD4IKiww4kJ33zdLH/lRf7WFdNtQ+iABGarYO0LRDYXKW819sRzVLPUQ6y6X20LfP3FJ3hTY1bvjURhKzyGXSdpC3SOcLVcrZ/2JVwkieqTSs8rs7Dp0s/LtyWnCb7Uyk/CbdDlTJTRnVFf3UtCQVcLXhIK3REyM9mpGhbLX1H0t4htsJ7MigzJ72ZNmoLN9OWkZcsAulRgEwE0ujl69y/jUQpWdqYjhBfn5rH5k3ud7DPLrwdZzBRxmcC19gug2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=phytec.de smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iRCWXf7pIXRM5OYTe2SH+WdeXO/ma1X0ZMfdp1zmRiA=;
 b=skdllR+ZfTGc9gxGwMS4YcwKLAFq+bUGRJFMDQN9PHIE/ed+fhpZYqHLHjrDqll9hSuxlx6frngom7+Jr+808oyRb6ONGYOlxwwlTOYCbUiEujM+3B8pzHDBQF5vCoYmDwb26nZYrL0KjdBx+GBvLA+fm65HplPUxOlF52dQRPg=
Received: from BL1P223CA0014.NAMP223.PROD.OUTLOOK.COM (2603:10b6:208:2c4::19)
 by DM4PR10MB6861.namprd10.prod.outlook.com (2603:10b6:8:106::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 07:17:42 +0000
Received: from IA0PEPF0000003E.namprd03.prod.outlook.com
 (2603:10b6:208:2c4:cafe::18) by BL1P223CA0014.outlook.office365.com
 (2603:10b6:208:2c4::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 07:17:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 IA0PEPF0000003E.mail.protection.outlook.com (10.167.249.75) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 07:17:41 +0000
Received: from DFLE202.ent.ti.com (10.64.6.60) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 01:17:03 -0600
Received: from DFLE208.ent.ti.com (10.64.6.66) by DFLE202.ent.ti.com
 (10.64.6.60) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 01:17:03 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE208.ent.ti.com
 (10.64.6.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 16 Dec 2026 01:17:03 -0600
Received: from localhost (mz02jj9v.dhcp.ti.com [128.247.75.230])
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BG7H3sP4011568;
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
Subject: [PATCH v3 03/10] drm/bridge: sii902x: Report each connection change
 only once
Date: Wed, 16 Dec 2026 01:15:47 -0600
Message-ID: <20261216071555.3538537-4-sen@ti.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216071555.3538537-1-sen@ti.com>
References: <20261216071555.3538537-1-sen@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF0000003E:EE_|DM4PR10MB6861:EE_
X-MS-Office365-Filtering-Correlation-Id: 4dcb7e4a-0492-47a1-ab96-08df5b44ac1c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|7416014|376014|82310400026|22082099003|18002099003|261009220027099003|261009223327099003|10067099003|261022075727099003|261021121427099003|261021123027099003|261009221727099003|261009221227099003|261102123227099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info: pxSjKyEChjkNpMe3tUO2UCylMmb6+MKHqLxe1AgjmbDhOi+6NQ4N/7nm2SzwMOx8fUuGob8ID+z9Nl8EioYGLtLOBSxC9EtQQoJdzSpf0K8c4FbAemhYoHrA7LKYI69NS+rZRShEGl1yoPRR6sttrP9KGgv6Yt9jsh0LfVCguL62jRf2FA9twpLEJEPZXh8/Ue7dM4vTafkQ39ODwOAp4UkfpSs3defPPt4kLX5KovdJmnY2gs0x+xPlTYm5PecU9FsrXo1kJDv7htVX6dZGzAi6fSNOXWgeMCjINn7xIHblgFbuAJwypBVHKchlD8aGZuRTHqQZl8QxVw/sbYZeaDC6nqpRwW84ygLBaOHP8SYfkRsjYF69x83WNEBrMMNNDJ/GmhLcKAzr2ELa2LbM+SGCfw1GvvDBsHXE9LQi2zcPAQ0S7Wn0ZuZc+5nI2B/V4sKPaQTq+1mdgf1+9NbDrSqTWoeoFymXUUkeUW+APYZnYTjfKpleOssjKYlUdtPt2SPBdVTBfk+xetVK9QGNMujtWcX/f9use0VX7H0LUtja2CcnuyKAjgt229gQ5LB0UV3veV+gkCcNJ7WD1TT/CF5IETVgYXzWer5xotaqrIsaLWMu9zjOY1nL4BF0CuxJsCgLnuuMyLBWGDrMlz7EP38x1OqiFzyXrb39XxBKDGoAV3xbNLvh0H4o+EXcPRntdCsrRXYQcBvx+Mg2bSztvA==
X-Forefront-Antispam-Report: CIP:198.47.21.195; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet201.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(7416014)(376014)(82310400026)(22082099003)(18002099003)(261009220027099003)(261009223327099003)(10067099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009221727099003)(261009221227099003)(261102123227099003)(261009223027099003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: +2WZcm2aztbZYGZyu2ouxU0eQDTCa1NSUamJ4nKXO8p01AdDYiSNjrsi6kT1/RJNFmt1MI9Wm6UH5lH9rSWD9PpO2CDGrQhlJdYO4ccxAPH4MMgngGDtjZ7pejjqxDUgAG3InN/DX4GnxbxQ4FM/Ty+wGzbRi2bJ39l6zqtFH1EDGp84/2tuyism11+3KS69D0NX9AKKYrtxJJ+AjvK0hBO2ToRarfLFjUgcDx7wUCYOgc2mPm4bqJIbjmYY8XyNGc7l9BlJvFnIpGfyWGWcCxhHLi4Tz+OCQNV0lh+EcHa2lQFns9O24HW2dLkC8UpxzVWnO6h8IJfEJuezRGB0SB8GTYrJlnY/5K1Xz0gj3W7BZGTmBJdWRlSK4yWfdDb+3a6xp+L78fcKXygZsfi3aAhPMBlLGXqi5j/aVFiqb3i7TSOCcuMqkIAmrwW1Ng/t
X-Exchange-RoutingPolicyChecked: BjtR2r0dPXIVpA1+TX4cHBYmT45wDZi+GRcqDy+UYxz0FpFqfTbd3WayGwM81q1Iqw/XKIAGq95zPZ9TpmU2xsCOeAS7MfVgCxg/WpzxRuRwKHdkE9FoGYXWV7A5UIa2+Qe2y5IBnaFjKdqbpAVoVb/mdOl/SBvAQKf6gUTUsz/GYewJ7mnkAc7MXWtTX58KmWnXlshsS5TAb8rSJg7m89nifIdk1o8uC/XIuZxQuWFVv6lqOpj0+0Lw/eytRpXnGVY7MvyY7RkrzIkK+djV1EeJ1Ggp1oSMpIM5wYpQksT89sjlWdbWN4lHsYI7Li1IIDqQvbfN+KKmnuJcTrCluA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 07:17:41.2234 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4dcb7e4a-0492-47a1-ab96-08df5b44ac1c
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.195];
 Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF0000003E.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR10MB6861
X-Proofpoint-GUID: FDBLw5JqWnAlEaqKwTGiSp6vsokNzV4k
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfX0oX+5SzczF9+
 vxC8/tAhHzl02oJtpB6cT6JiMijETilOMM7NTQUpW0vy5Ezr0I+FtWxGmWh9mwoK9ivAd64FEXM
 cCks6aZUCluFejo+kbq/r69se6O0d7uPYu0IMFFBlWnZsOxu4tTLmvJsLWnoqStewZ1k2pAvB7T
 xyd9MqvrB3XWkHZJINALN4zMrZ1KA0Rp0Eeh9K4/JkMW+e5P8MbwxTIL4BA36wuFwGsGHMVb7v0
 c+u1bFpodYl4RUOege552sVF5qHh4BVev+yBUrih/+vFi/sz9vRj+JBjfYQCp7/SN3iyZP9PeZo
 iiqH7JbHpr2wFPk1yCFzyKRu1WmDDg44ZUW8RplZIEiOYYoIOT+HItDtOqGKP8tmtpU6ibK7R/E
 DCpg5J1Bdr/f+3qL3K7NPX43DLJavcS9CPSdDz5VcxeKHUudvNW+dtQM0z2hSQi8zYiQ/ef0ix2
 KdNLPjzNZh7dN0y4IDQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfXzDD91I3n+lp4
 wTn/JmS7JhfMS6KQvECEmts06gAtDvINeKF/S8m3mu6VsL+5C71ltmij/41Az8nRUm7bgQJstr5
 RWBJkfdINaZ8i/m37wqd2PO17Id6VFg=
X-Proofpoint-ORIG-GUID: FDBLw5JqWnAlEaqKwTGiSp6vsokNzV4k
X-Authority-Analysis: v=2.4 cv=e9GT2qp/ c=1 sm=1 tr=0 ts=6b223b19 cx=c_pps
 a=+8K2uRBjRfMG8L7NFMG7mA==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=sozttTNsAAAA:8 a=utxtnsO8xGl3L71Gu3QA:9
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

The hotplug interrupt handler currently reports duplicate hotplug event,
including scenarios like duplicate connection status as last reported
when it gets setup after poweroff in the case of system suspend,
as well as duplicate reports of each event twice, via
drm_helper_hpd_irq_event() and via drm_bridge_hpd_notify().

Therefore, record the connection status at probe and report only changes of
it once, either through drm_bridge_hpd_notify(), or through
drm_helper_hpd_irq_event() for the connector the driver creates itself,
which has no hotplug callback.

Signed-off-by: Sen Wang <sen@ti.com>
---
 drivers/gpu/drm/bridge/sii902x.c | 35 ++++++++++++++++++++++++++------
 1 file changed, 29 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/bridge/sii902x.c b/drivers/gpu/drm/bridge/sii902x.c
index f0e09174681f..52111dae16be 100644
--- a/drivers/gpu/drm/bridge/sii902x.c
+++ b/drivers/gpu/drm/bridge/sii902x.c
@@ -178,6 +178,7 @@ struct sii902x {
 	struct drm_connector connector;
 	struct gpio_desc *reset_gpio;
 	struct i2c_mux_core *i2cmux;
+	enum drm_connector_status hpd_status;
 	u32 bus_width;
 
 	/*
@@ -935,24 +936,44 @@ static const struct regmap_config sii902x_regmap_config = {
 	.cache_type = REGCACHE_NONE,
 };
 
+static enum drm_connector_status sii902x_hpd_status(unsigned int status)
+{
+	return (status & SII902X_PLUGGED_STATUS) ? connector_status_connected :
+						   connector_status_disconnected;
+}
+
+static void sii902x_hpd_report(struct sii902x *sii902x,
+			       enum drm_connector_status hpd)
+{
+	if (!sii902x->bridge.dev)
+		return;
+
+	if (sii902x->connector.dev)
+		drm_helper_hpd_irq_event(sii902x->bridge.dev);
+	else
+		drm_bridge_hpd_notify(&sii902x->bridge, hpd);
+}
+
 static irqreturn_t sii902x_interrupt(int irq, void *data)
 {
 	struct sii902x *sii902x = data;
+	enum drm_connector_status hpd;
 	unsigned int status = 0;
+	bool changed;
 
 	mutex_lock(&sii902x->mutex);
 
 	regmap_read(sii902x->regmap, SII902X_INT_STATUS, &status);
 	regmap_write(sii902x->regmap, SII902X_INT_STATUS, status);
+	hpd = sii902x_hpd_status(status);
+	changed = (status & SII902X_HOTPLUG_EVENT) && hpd != sii902x->hpd_status;
+	if (changed)
+		sii902x->hpd_status = hpd;
 
 	mutex_unlock(&sii902x->mutex);
 
-	if ((status & SII902X_HOTPLUG_EVENT) && sii902x->bridge.dev) {
-		drm_helper_hpd_irq_event(sii902x->bridge.dev);
-		drm_bridge_hpd_notify(&sii902x->bridge, (status & SII902X_PLUGGED_STATUS)
-								? connector_status_connected
-								: connector_status_disconnected);
-	}
+	if (changed)
+		sii902x_hpd_report(sii902x, hpd);
 
 	return IRQ_HANDLED;
 }
@@ -1094,6 +1115,8 @@ static int sii902x_init(struct sii902x *sii902x)
 	if (ret)
 		return ret;
 
+	sii902x->hpd_status = sii902x_detect(sii902x);
+
 	ret = regmap_bulk_read(sii902x->regmap, SII902X_REG_CHIPID(0),
 			       &chipid, 4);
 	if (ret) {
-- 
2.43.0

