Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78B74606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:18:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=EeVjbKTY;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=ef6jEXmW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B1E77112451;
	Wed, 16 Dec 2026 07:18:33 +0000 (UTC)
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 433581123A3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:17:56 +0000 (UTC)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
 by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BG6r48D1681654;
 Wed, 16 Dec 2026 01:17:48 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=TtVvi511se+NZUD8ONxJH1Nu7er+szgjQJnbccTmK
 w8=; b=EeVjbKTYx8wvONO0BsM25CMTwTxivWA+c9OIoT4J2FCMKF9oizjgHol9l
 qhd16wBSTqBHsoM1/MSHp97Ys+svSAWfIlkD92yBswB9p0orxb4rKEwxjLwfAMPZ
 zkYpTiZdiuhzKk+q9zL6HtpOvOdKFLjfJfW04uV+JD7Vhco+LAZ92XU1jI/cIviD
 GfBkeHfI8/Ow1p8c2RVdbMQa9fPW+4AqiYYzMRxrZCdmAHY8nY/ug7FmDXH1/rHS
 2FV9COg3IftmG1eNBKBisj0yPBpEYAXboiGcMV4UDHtVp1f4uTjq5alkVoeXMUMn
 eB3fVBASeqS58Oh7U4amX6Saq6LSA==
Received: from sn4pr2101cu001.outbound.protection.outlook.com
 (mail-southcentralusazon11012009.outbound.protection.outlook.com
 [40.93.195.9])
 by m0384305.ppops.net (PPS) with ESMTPS id 4jkgq39r6s-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 01:17:48 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rmnbQA56jV3iW3bv6ZZwUlmSMAquQTrCQMIGuUrTPmmDHy/GP2CfhV/AD/pmX4AmaLjAtIBV4hO+sO/7+om9ogHjrcOBiwBf1GmDDeIRT2NIoiEypdDisKLLMJicwGH/OUTLbyQekzS6YQM2mDiIO+GYWuyd/oGWIYA4Dhuuk2PFYZpAITvKo2HRZXL0GZ0RKRQacHH7KAPo/8TbzP4bebQtZh6K4H7izV7kDMAFlEtDYLW04+nFIL6o0kz9rZTBwfjYF8h9ve7fueElkMcM89kA4GBvr1w6wjzWDr45W4Is5XEchRerhW160G7k+QrSIq8AJeGLXxRd7mikLQgeHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TtVvi511se+NZUD8ONxJH1Nu7er+szgjQJnbccTmKw8=;
 b=ULyozGAvfphxW00OhdKVw20zqNaAxRw4JQyh9SyPAySO0d1BDw34WCHvGLNZOl1MzitqYSgEUaW/UPLubaaa597UoZ9uvz4/xrU0W1SRN5bMC2aWbQa7Qp0eVI1zUDKb54pEa5jF+yDrXvxgQAL64+AR/8nOhylYOpcFT+OBLImyTycl6is6wK1RnHaraE30r0su/GjGxb6Uc9XXmGf59Ac8ZD6lRazyRIlqy2jvRhqG1XEwwOvEzK0LYIcMySUoXbQFSnFV1pJWE75reGEmixlZ0Pj1j+M4jy54ytlV27e0TCK8UukLuWBX1Utl/eOrvUO0k3Ed4s96lxMKQ+ZQCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=phytec.de smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TtVvi511se+NZUD8ONxJH1Nu7er+szgjQJnbccTmKw8=;
 b=ef6jEXmWi+Kbz6LSDP1CdkU0AZdfZqaOvq8C82GFeQpwWPHGxEIckoTCzsRp2npjUyG2uCGacwwyczeuerJBrd7B55wTefusWXy6nHLzkW6HXlOY8sPwcdAnAXJXXJ8g/KLItxe8Q25x2SzzSo082paSegWyK1ZCHE47KTneIVA=
Received: from MN0P222CA0029.NAMP222.PROD.OUTLOOK.COM (2603:10b6:208:531::34)
 by DS0PR10MB7405.namprd10.prod.outlook.com (2603:10b6:8:15e::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 07:17:43 +0000
Received: from IA0PEPF0000003A.namprd03.prod.outlook.com
 (2603:10b6:208:531:cafe::37) by MN0P222CA0029.outlook.office365.com
 (2603:10b6:208:531::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 07:17:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 IA0PEPF0000003A.mail.protection.outlook.com (10.167.249.71) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 07:17:42 +0000
Received: from DFLE207.ent.ti.com (10.64.6.65) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 01:17:03 -0600
Received: from DFLE205.ent.ti.com (10.64.6.63) by DFLE207.ent.ti.com
 (10.64.6.65) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 01:17:03 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE205.ent.ti.com
 (10.64.6.63) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 16 Dec 2026 01:17:03 -0600
Received: from localhost (mz02jj9v.dhcp.ti.com [128.247.75.230])
 by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BG7H3tr3099404;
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
Subject: [PATCH v3 10/10] drm/bridge: sii902x: Enter D3 while unplugged or in
 system sleep
Date: Wed, 16 Dec 2026 01:15:54 -0600
Message-ID: <20261216071555.3538537-11-sen@ti.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216071555.3538537-1-sen@ti.com>
References: <20261216071555.3538537-1-sen@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF0000003A:EE_|DS0PR10MB7405:EE_
X-MS-Office365-Filtering-Correlation-Id: 7a035a02-d35f-4228-791b-08df5b44acce
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|36860700016|82310400026|23010399003|22082099003|18002099003|261022105027099003|261021123027099003|10067099003|261026121527099003|261102123227099003|261028144727099003|261022075727099003|261021121427099003|261026140227099003|261009221227099003|261009223027099003|6133799003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: GUZe5siU+9ihfBrwEGQzrkoST/cauO8kG8HDiWAJeUZ/oSh8H5Ff5ecTPEtua/X+64ZuNWUH5vgb+iPzEJOPe1W27G1YxzhdADzQlo3gst0yiq8XovdBkpimsCiXwWLxGs5gnS1F3dJ5lqt1Eit7ixEYMGSir/GJ0GPNC9NShwin9QHMiOhoe29j8lwj8xKeWlLG7glMAsgWT/jU3p0urXuHtarI3m9TgiiWopu5MDizEaS0TFaPiwBqAm1UJiDzKHadzViEjkVX0V0itx1ct1xSKEPCA7CLDajAOqhxTfl2sNxrPx2t475yEyNCk6DTB8h0HCy7tKPBpqQItWPSsHpaGl9VrrnU0U+NhvZ/WRkg6LJcvP2FWX21/b7SoAYMbPb3pxISeU/bgytGW0y5KJZ4MF+OtN1mx4RY20ErslPJMPHqxOUj4KVLYFuU5rl1QWQA9WPw3Oo8nNgP92crekm7cBqUltF9BHHyRp0cN+JHNWq84u1JlS1Yq0YD6RqRqvdSKKd0JMISEwH+aPBp5RnEFTG0SJvRZfSLg627H53XeV8nvE3pbc61xozmzEm/TB96LTCGnf9AetjkCqW9kjhzcIcNX9dLnc6a2BLG06Fw82dD8EinPAb6X1zOb/luF2KDZSFqH4FHtEAuBxO3yEFA9dt6YDU55lImVH+qBAJCcxZ6ghg4plMJWHX4J1GJKn0lJmcNesEkkyfJiJZ5Xg==
X-Forefront-Antispam-Report: CIP:198.47.21.195; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet201.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(36860700016)(82310400026)(23010399003)(22082099003)(18002099003)(261022105027099003)(261021123027099003)(10067099003)(261026121527099003)(261102123227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261026140227099003)(261009221227099003)(261009223027099003)(6133799003)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: U3Ibpr3x54niDA4zy/xRKwCCzI6VFkARevVqdAKGYBlrfCA4/7XT/6X/V1i1xrnXly5VLr0ZSAePRGQ7e+nFLfx0EgD8gdUUHz7MOQSUFkKwWsOO5x3uBJYwOyWgNIek8N5MYpWXftt5CG8fml/n+YKHXHYLtURTA1db5084OxsuYXreFRF6+NSMnQImH6wBBR1llyNE04TMjsSYrd7XnUvlEuwemC8YQI0YsM75WZgq3yqAVsEVE4KFK+nbDi4f2ZV0XoKjsAWl9w+pxTTgVINQlMeO+rY3yipWXcvHmyLzyWQv5usyb73o+nrr32FAo9s3N5g+I8QeqkorqwXAqzWriYs3pDqjYTLGaIA6xq30STZxmtF+TA9d0ZGsdQ3u2Ze2w8WqB75Dr5nabRHzAjQL1FZHs19f9yewD0+KxX748+5d0eUyaVDnLxsYi+ll
X-Exchange-RoutingPolicyChecked: VqNUvq/T7FZ5z96Fg3NYPQ9Mj3Tb/55V0wHCwdQE59QFd3NTvquzgETnQlJpvMtHI6lSFn5De3kH/tsKqHDl7tSVwcG+IBiRNOdlZj4Ol1mZz5lu3WANR6iKYQ/kurq1WKnNRtxKv/Io44cOKTNeNe3JLLqxdr8o65LOqp0irx/76cF+NB76zWktYwSSo0/YwDltyG8V/0FWvMuxEb6uVJL1arkmhyQsru9Vq2AeWxzWFROJ3wPfGW3mOxjJxrR5HqYRwYoV2qNj6TbT350YDQbsEAyasNMUVAAhra6iEA6ayKCjDRP3dlTwlJPv2VZafZ+yieAm/cuj5FPIv62fww==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 07:17:42.3845 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a035a02-d35f-4228-791b-08df5b44acce
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.195];
 Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF0000003A.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB7405
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfX+BANdEh2awbp
 F+HYZ4usxRBEjU78rVpa+IaR8EPZKwG8GJ57rO0uRJdp7TdWwv/Pyt52U6l6HdB9TiPzn7xJCzB
 WbwYssH5nMvXc2eTQhT2QN2LZ1gzf20595Syn5BOrZHVZVkW6FumQfdSOzlhjhckhzFlCzHcvQ3
 qFnUd88YYpaK/rD/qqnyJr7zjTr9mutazZ6cbjCTvOK+t9nsy2sQuOLBK/99fOBpXRGzdIsyx0w
 JQXyjcGsaEpCmX+kbIrrrGsVCXnnz3RDNXhj7I3AMjgWMNJf/TOcEpTzzd6SEm0EkFRqVMvh1S1
 SF6a5fYoqRjSx2AmwuiORa9pyLMlrJ9CKaLoxV3TGAOPhcfXHh5WU/7ep0JT+wv49z93Q9rfS/Z
 afIl4WXWXpEEi10PAS2CXlcRoqMXUJSEYaOdbGcxrsT6k8CorZ7nkRpYpJvCAtVwWgEovmGWmQd
 nRA/HLJntjQo9yVwA0Q==
X-Proofpoint-ORIG-GUID: NushvsuPMUSf1VAv0FuP8Hw56VvZRIOL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfX35+aD4Oc1kvL
 veKKg63+C7TASRVYl39DctB+AkGrjFfp2BRzV0gFWK5ifQV5/6u9Y68RW+ksM7/JjLKc7Hm+1Rp
 G8DJ+nTKv1eIdnzm7bJwNGt9BRORgkQ=
X-Authority-Analysis: v=2.4 cv=eLaGH3p1 c=1 sm=1 tr=0 ts=6b223b1c cx=c_pps
 a=BFxEMT9/7ApEM+sm6hv7VQ==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22
 a=sozttTNsAAAA:8 a=p8CSDD9D4LgsclQuqNoA:9
X-Proofpoint-GUID: NushvsuPMUSf1VAv0FuP8Hw56VvZRIOL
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

The chip stays in D0 or D2 whenever it is powered. The Sii902x
also offers a lower power state, in two variants:

- D3 Hot, which can wake on receiver sense or hotplug
- D3 Cold, the lowest power state, wake on hotplug only

In both cases the I2C is off and only a hardware reset brings the chip
back. A sink plugged in while in D3 raises the hotplug interrupt, as
long as no sink was connected when the state was entered.

Therefore, when a reset GPIO and an interrupt are wired, enter D3 cold when
no sink is connected, and the bridge is disabled, and no audio stream is
open and hotplug detection is enabled. Conversely, exit D3 with a
reset if any aforementioned event happens.

Boards without a reset GPIO are unaffected.

Signed-off-by: Sen Wang <sen@ti.com>
---
 drivers/gpu/drm/bridge/sii902x.c | 192 +++++++++++++++++++++++++++++--
 1 file changed, 185 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/bridge/sii902x.c b/drivers/gpu/drm/bridge/sii902x.c
index 5e9f088b02d8..3022f23ce9f1 100644
--- a/drivers/gpu/drm/bridge/sii902x.c
+++ b/drivers/gpu/drm/bridge/sii902x.c
@@ -71,6 +71,7 @@
 #define SII902X_PWR_STATE_CTRL			0x1e
 #define SII902X_AVI_POWER_STATE_MSK		GENMASK(1, 0)
 #define SII902X_AVI_POWER_STATE_D(l)		((l) & SII902X_AVI_POWER_STATE_MSK)
+#define SII902X_AVI_POWER_STATE_COLD		BIT(2)
 
 /* Audio  */
 #define SII902X_TPI_I2S_ENABLE_MAPPING_REG	0x1f
@@ -182,6 +183,8 @@ struct sii902x {
 	struct device_link *link;
 	enum drm_connector_status hpd_status;
 	bool hpd_enabled;
+	bool enabled;
+	bool d3;
 	struct work_struct hpd_work;
 	u32 bus_width;
 
@@ -194,6 +197,7 @@ struct sii902x {
 		struct platform_device *pdev;
 		struct clk *mclk;
 		u32 i2s_fifo_sequence[4];
+		bool open;
 		/* Stream configuration, rewritten on system resume */
 		bool active;
 		u8 config_byte2;
@@ -274,6 +278,12 @@ static enum drm_connector_status sii902x_detect(struct sii902x *sii902x)
 
 	mutex_lock(&sii902x->mutex);
 
+	/* The chip does not answer in D3 */
+	if (sii902x->d3) {
+		mutex_unlock(&sii902x->mutex);
+		return connector_status_disconnected;
+	}
+
 	regmap_read(sii902x->regmap, SII902X_INT_STATUS, &status);
 
 	mutex_unlock(&sii902x->mutex);
@@ -373,6 +383,80 @@ static int sii902x_enable_tpi(struct sii902x *sii902x)
 	return sii902x_hpd_int_enable(sii902x);
 }
 
+/* Only a reset brings the chip out of D3 */
+static int sii902x_enter_d3(struct sii902x *sii902x, bool wakeup)
+{
+	unsigned int status;
+	int ret;
+
+	sii902x_reset(sii902x);
+
+	ret = sii902x_enable_tpi(sii902x);
+	if (ret) {
+		/* Leave the chip to sii902x_exit_d3(), which resets it again */
+		sii902x->d3 = true;
+		return ret;
+	}
+
+	/* The D3 Cold sequence clears pending interrupts after setting the source */
+	sii902x_clear_interrupts(sii902x);
+
+	/* A sink plugged in before the interrupt was cleared would not wake the chip */
+	if (wakeup) {
+		ret = regmap_read(sii902x->regmap, SII902X_INT_STATUS, &status);
+		if (ret)
+			return ret;
+
+		if (status & SII902X_PLUGGED_STATUS) {
+			schedule_work(&sii902x->hpd_work);
+			return 0;
+		}
+	}
+
+	ret = regmap_write(sii902x->regmap, SII902X_PWR_STATE_CTRL,
+			   SII902X_AVI_POWER_STATE_COLD);
+	if (ret)
+		return ret;
+
+	/* The chip stops answering on I2C as it enters D3, so the write is NACKed */
+	regmap_write(sii902x->regmap, SII902X_PWR_STATE_CTRL,
+		     SII902X_AVI_POWER_STATE_COLD | SII902X_AVI_POWER_STATE_D(3));
+	sii902x->d3 = true;
+
+	return 0;
+}
+
+static int sii902x_exit_d3(struct sii902x *sii902x)
+{
+	int ret;
+
+	if (!sii902x->d3)
+		return 0;
+
+	sii902x_reset(sii902x);
+	ret = sii902x_enable_tpi(sii902x);
+	if (!ret)
+		sii902x->d3 = false;
+
+	return ret;
+}
+
+/* Enter D3 while unplugged and idle, a hotplug interrupt wakes the chip */
+static void sii902x_idle(struct sii902x *sii902x)
+{
+	int ret;
+
+	if (sii902x->d3 || !sii902x->reset_gpio ||
+	    sii902x->i2c->irq <= 0 || !sii902x->hpd_enabled ||
+	    sii902x->enabled || sii902x->audio.open ||
+	    sii902x->hpd_status != connector_status_disconnected)
+		return;
+
+	ret = sii902x_enter_d3(sii902x, true);
+	if (ret)
+		dev_err(&sii902x->i2c->dev, "failed to enter D3: %d\n", ret);
+}
+
 static int sii902x_audio_decode_l0(struct sii902x *sii902x)
 {
 	int ret;
@@ -398,6 +482,8 @@ static void sii902x_bridge_atomic_disable(struct drm_bridge *bridge,
 	regmap_update_bits(sii902x->regmap, SII902X_SYS_CTRL_DATA,
 			   SII902X_SYS_CTRL_PWR_DWN,
 			   SII902X_SYS_CTRL_PWR_DWN);
+	sii902x->enabled = false;
+	sii902x_idle(sii902x);
 
 	mutex_unlock(&sii902x->mutex);
 }
@@ -480,6 +566,12 @@ static void sii902x_bridge_atomic_enable(struct drm_bridge *bridge,
 	if (connector->display_info.is_hdmi)
 		output_mode = SII902X_SYS_CTRL_OUTPUT_HDMI;
 
+	mutex_lock(&sii902x->mutex);
+	if (sii902x_exit_d3(sii902x))
+		dev_err(&sii902x->i2c->dev, "failed to exit D3\n");
+	sii902x->enabled = true;
+	mutex_unlock(&sii902x->mutex);
+
 	sii902x_set_video_mode(sii902x, &crtc_state->adjusted_mode);
 
 	if (connector->hdmi.funcs)
@@ -557,6 +649,8 @@ static int sii902x_bridge_attach(struct drm_bridge *bridge,
 		mutex_lock(&sii902x->mutex);
 		sii902x->hpd_enabled = true;
 		ret = sii902x_hpd_int_enable(sii902x);
+		if (!ret)
+			sii902x_idle(sii902x);
 		mutex_unlock(&sii902x->mutex);
 		if (ret)
 			return ret;
@@ -580,6 +674,13 @@ static void sii902x_bridge_detach(struct drm_bridge *bridge)
 {
 	struct sii902x *sii902x = bridge_to_sii902x(bridge);
 
+	mutex_lock(&sii902x->mutex);
+	sii902x->hpd_enabled = false;
+	/* sii902x_bridge_attach() writes the interrupt enable register */
+	if (sii902x_exit_d3(sii902x))
+		dev_err(&sii902x->i2c->dev, "failed to exit D3\n");
+	mutex_unlock(&sii902x->mutex);
+
 	if (sii902x->link) {
 		device_link_del(sii902x->link);
 		sii902x->link = NULL;
@@ -591,18 +692,27 @@ sii902x_bridge_detect(struct drm_bridge *bridge, struct drm_connector *connector
 {
 	struct sii902x *sii902x = bridge_to_sii902x(bridge);
 
+	/* Without the hotplug interrupt a plug in D3 is seen only by waking the chip */
+	mutex_lock(&sii902x->mutex);
+	if (!sii902x->hpd_enabled && sii902x_exit_d3(sii902x))
+		dev_err(&sii902x->i2c->dev, "failed to exit D3\n");
+	mutex_unlock(&sii902x->mutex);
+
 	return sii902x_detect(sii902x);
 }
 
 static void sii902x_bridge_hpd_enable(struct drm_bridge *bridge)
 {
 	struct sii902x *sii902x = bridge_to_sii902x(bridge);
-	int ret;
+	int ret = 0;
 
 	mutex_lock(&sii902x->mutex);
-	sii902x_clear_interrupts(sii902x);
 	sii902x->hpd_enabled = true;
-	ret = sii902x_hpd_int_enable(sii902x);
+	/* D3 is entered with the hotplug interrupt enabled */
+	if (!sii902x->d3) {
+		sii902x_clear_interrupts(sii902x);
+		ret = sii902x_hpd_int_enable(sii902x);
+	}
 	mutex_unlock(&sii902x->mutex);
 
 	if (ret)
@@ -614,11 +724,13 @@ static void sii902x_bridge_hpd_enable(struct drm_bridge *bridge)
 static void sii902x_bridge_hpd_disable(struct drm_bridge *bridge)
 {
 	struct sii902x *sii902x = bridge_to_sii902x(bridge);
-	int ret;
+	int ret = 0;
 
 	mutex_lock(&sii902x->mutex);
 	sii902x->hpd_enabled = false;
-	ret = sii902x_hpd_int_enable(sii902x);
+	/* In D3 the chip does not answer, sii902x_bridge_detect() wakes it */
+	if (!sii902x->d3)
+		ret = sii902x_hpd_int_enable(sii902x);
 	mutex_unlock(&sii902x->mutex);
 
 	if (ret)
@@ -919,6 +1031,11 @@ static int sii902x_audio_hw_params(struct device *dev, void *data,
 
 	mutex_lock(&sii902x->mutex);
 
+	ret = sii902x_exit_d3(sii902x);
+	if (ret)
+		goto out;
+	sii902x->audio.open = true;
+
 	ret = hdmi_audio_infoframe_pack(&params->cea, sii902x->audio.infoframe,
 					sizeof(sii902x->audio.infoframe));
 	if (ret < 0) {
@@ -961,6 +1078,8 @@ static void sii902x_audio_shutdown(struct device *dev, void *data)
 	sii902x->audio.active = false;
 	regmap_write(sii902x->regmap, SII902X_TPI_AUDIO_CONFIG_BYTE2_REG,
 		     SII902X_TPI_AUDIO_INTERFACE_DISABLE);
+	sii902x->audio.open = false;
+	sii902x_idle(sii902x);
 
 	mutex_unlock(&sii902x->mutex);
 
@@ -1203,6 +1322,14 @@ static int sii902x_hdmi_audio_startup(struct drm_bridge *bridge,
 
 	mutex_lock(&sii902x->mutex);
 
+	ret = sii902x_exit_d3(sii902x);
+	if (ret) {
+		mutex_unlock(&sii902x->mutex);
+		clk_disable_unprepare(sii902x->audio.mclk);
+		return ret;
+	}
+	sii902x->audio.open = true;
+
 	for (i = 0; i < ARRAY_SIZE(sii902x->audio.i2s_fifo_sequence) &&
 	     sii902x->audio.i2s_fifo_sequence[i]; i++)
 		regmap_write(sii902x->regmap,
@@ -1269,6 +1396,8 @@ static void sii902x_hdmi_audio_shutdown(struct drm_bridge *bridge,
 	sii902x->audio.active = false;
 	regmap_write(sii902x->regmap, SII902X_TPI_AUDIO_CONFIG_BYTE2_REG,
 		     SII902X_TPI_AUDIO_INTERFACE_DISABLE);
+	sii902x->audio.open = false;
+	sii902x_idle(sii902x);
 	mutex_unlock(&sii902x->mutex);
 
 	clk_disable_unprepare(sii902x->audio.mclk);
@@ -1356,16 +1485,30 @@ static irqreturn_t sii902x_interrupt(int irq, void *data)
 	struct sii902x *sii902x = data;
 	enum drm_connector_status hpd;
 	unsigned int status;
-	bool changed;
+	bool changed, woken;
 
 	mutex_lock(&sii902x->mutex);
 
+	woken = sii902x->d3;
+	if (woken && sii902x_exit_d3(sii902x)) {
+		mutex_unlock(&sii902x->mutex);
+		dev_err(&sii902x->i2c->dev, "failed to exit D3\n");
+		return IRQ_HANDLED;
+	}
+
 	status = sii902x_clear_interrupts(sii902x);
 	hpd = sii902x_hpd_status(status);
-	changed = (status & SII902X_HOTPLUG_EVENT) && hpd != sii902x->hpd_status;
+	/* While hotplug detection is disabled, hpd_enable() checks the status */
+	changed = sii902x->hpd_enabled &&
+		  (woken || (status & SII902X_HOTPLUG_EVENT)) &&
+		  hpd != sii902x->hpd_status;
 	if (changed)
 		sii902x->hpd_status = hpd;
 
+	/* Stay out of D3 after a wakeup, so a stuck INT# cannot loop */
+	if (!woken)
+		sii902x_idle(sii902x);
+
 	mutex_unlock(&sii902x->mutex);
 
 	if (changed)
@@ -1383,11 +1526,18 @@ static void sii902x_hpd_work(struct work_struct *work)
 	bool changed;
 
 	mutex_lock(&sii902x->mutex);
+	/* The hotplug interrupt reports changes while in D3 */
+	if (sii902x->d3) {
+		mutex_unlock(&sii902x->mutex);
+		return;
+	}
+
 	changed = !regmap_read(sii902x->regmap, SII902X_INT_STATUS, &status);
 	hpd = sii902x_hpd_status(status);
 	changed = changed && hpd != sii902x->hpd_status;
 	if (changed)
 		sii902x->hpd_status = hpd;
+	sii902x_idle(sii902x);
 	mutex_unlock(&sii902x->mutex);
 
 	if (changed)
@@ -1669,6 +1819,8 @@ static void sii902x_remove(struct i2c_client *client)
 {
 	struct sii902x *sii902x = i2c_get_clientdata(client);
 
+	if (sii902x->i2c->irq > 0)
+		disable_irq(sii902x->i2c->irq);
 	cancel_work_sync(&sii902x->hpd_work);
 	drm_bridge_remove(&sii902x->bridge);
 	i2c_mux_del_adapters(sii902x->i2cmux);
@@ -1677,9 +1829,24 @@ static void sii902x_remove(struct i2c_client *client)
 		platform_device_unregister(sii902x->audio.pdev);
 }
 
+/* Leave D3, so that whatever runs next finds the chip on I2C */
+static void sii902x_shutdown(struct i2c_client *client)
+{
+	struct sii902x *sii902x = i2c_get_clientdata(client);
+
+	if (sii902x->i2c->irq > 0)
+		disable_irq(sii902x->i2c->irq);
+	cancel_work_sync(&sii902x->hpd_work);
+
+	mutex_lock(&sii902x->mutex);
+	sii902x_exit_d3(sii902x);
+	mutex_unlock(&sii902x->mutex);
+}
+
 static int sii902x_suspend(struct device *dev)
 {
 	struct sii902x *sii902x = dev_get_drvdata(dev);
+	int ret;
 
 	if (sii902x->i2c->irq > 0)
 		disable_irq(sii902x->i2c->irq);
@@ -1689,6 +1856,13 @@ static int sii902x_suspend(struct device *dev)
 	mutex_lock(&sii902x->mutex);
 	if (sii902x->audio.active)
 		clk_disable_unprepare(sii902x->audio.mclk);
+
+	/* Resume resets the chip, so no hotplug wakeup is needed */
+	if (sii902x->reset_gpio && !sii902x->enabled && !sii902x->d3) {
+		ret = sii902x_enter_d3(sii902x, false);
+		if (ret)
+			dev_err(dev, "failed to enter D3: %d\n", ret);
+	}
 	mutex_unlock(&sii902x->mutex);
 
 	return 0;
@@ -1701,9 +1875,12 @@ static int sii902x_resume(struct device *dev)
 
 	/* The chip may have lost power during system sleep */
 	mutex_lock(&sii902x->mutex);
+	sii902x->d3 = false;
 	sii902x_reset(sii902x);
 	ret = sii902x_enable_tpi(sii902x);
 	if (ret) {
+		/* With a reset GPIO, the next sii902x_exit_d3() resets it again */
+		sii902x->d3 = !!sii902x->reset_gpio;
 		dev_err(dev, "failed to restore TPI mode: %d\n", ret);
 		goto out;
 	}
@@ -1751,6 +1928,7 @@ MODULE_DEVICE_TABLE(i2c, sii902x_i2c_ids);
 static struct i2c_driver sii902x_driver = {
 	.probe = sii902x_probe,
 	.remove = sii902x_remove,
+	.shutdown = sii902x_shutdown,
 	.driver = {
 		.name = "sii902x",
 		.of_match_table = sii902x_dt_ids,
-- 
2.43.0

