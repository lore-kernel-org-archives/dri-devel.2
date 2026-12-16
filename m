Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EFF1606A68B
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=IGDl7RJ1;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=GfZlCiGe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 042EB112394;
	Wed, 16 Dec 2026 07:17:56 +0000 (UTC)
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9BA4F1122F9
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:17:39 +0000 (UTC)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
 by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BG6rANq3233081;
 Wed, 16 Dec 2026 01:17:32 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=QxRk9Ny4pRIt5YjuDZTI17Jk+xqTbwweQtLK6lZd5
 fk=; b=IGDl7RJ1IYHdfsOC97lvo8fuKXzjfRtHC6ZZZ11pRb7/OQkP3zf1OYW5F
 89lzPt2FKLlrzAJv/hAgmzmD57HJGyFOky82h7fQ0qVp6GXE20GQF/1ufsMIxqz6
 vr1WH/wkPZSsosKkGbCMXvBZgOSgpUAHy0PxtIrcFQI9TiV7VKhwXvKZKGHMfVu5
 NSpyg5ZsE+BHGp/HKuEK9JHuhGrEOJaslCKzBZORNYuub+3HaRATPAVSX4XPlGuN
 Vr5RRdnsuN0+3lNibcA8NEhNrWr8faufUEdgyrCIek8Hq8Ww3P6yWbYli9ayHabu
 JWgP3s6QByKK8Eipt1JC7MX8Zx/Yw==
Received: from co1pr03cu002.outbound.protection.outlook.com
 (mail-westus2azon11010025.outbound.protection.outlook.com [52.101.46.25])
 by m0380145.ppops.net (PPS) with ESMTPS id 4jkgq1hqj2-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 01:17:32 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w5kL/g9Yfwe67LgWMCHWYteD9TJxc7AvmmjU/qD7/Rg89i2sP1q+4Y7/qZBznDLfoOD/a01gwD8fojCyaVl6rWwWDg35x5eoffAP7xosgiUtFRzGfsIlPOlaDD6J38qfhvxyF8DisOB6q/48BmoNWDSyk8Pmc6BXzP7qgb5pZkIypj24UmmUnbaSzD0cc5r2cR8xk/3yaPIjj5iqTRsuzvwXMyOi72ww9QGS+KgD6Pb56TIM45lRuk7UBKp52V8YN7k5N9zJpZq5VZ/5LGm62BTTAuU+oB7o7p6MmCJN7x1PImxi9r07Zq+/TuG+zXDlkcGB25WjEAYuOcT5uVcEFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QxRk9Ny4pRIt5YjuDZTI17Jk+xqTbwweQtLK6lZd5fk=;
 b=o7rS8SU5KOqMIuDRHk3cYt7RGuH9gZYFmz3zoNFalF8mHDEbY3sVEGiQIemC9pPph3Fd4FRnmyjm6brZHBiXZ5ZdPT86Fx8rLfxQmyz6sQRaB40pjfKb6oWoziGM8qTprGs8TM0Til49jYeIRxuisEfGjH94aocGucTEnob9LWQAqPuNIbkTig6JcsBSMBLoZayYv24Z00ROEuoIvf5C/lSWiA4t+hWWRbRaK+dE8ZQlZ7fxpsdOe1a6lXWKGc2tTE4fE/21YxsuJ5OWIUjIgSi0EZ0dhAoISpk6TO0+/syrk6/oswZlQNPjA7LliLC+QF0r+zSJQ0kKpBpekYCD4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=phytec.de smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QxRk9Ny4pRIt5YjuDZTI17Jk+xqTbwweQtLK6lZd5fk=;
 b=GfZlCiGeOKqyiAiJYSQ9W08uMMmgWxv8GhqRZHShes6OqFtk30pPRsFXxjUIMRjzjUOg1Eo+vL5pU5dcK2+7PjyNKe0poeaPaoZtvI2Dg6bYZC/X/x79/9226gtUqp1iFV+vmXm7jYR3azGhb0Bsp3QgdBJl3sEUkBLzx9790hg=
Received: from SJ0PR03CA0002.namprd03.prod.outlook.com (2603:10b6:a03:33a::7)
 by PH7PR10MB5770.namprd10.prod.outlook.com (2603:10b6:510:126::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 07:17:26 +0000
Received: from BY1PEPF000264B5.namprd02.prod.outlook.com
 (2603:10b6:a03:33a:cafe::8d) by SJ0PR03CA0002.outlook.office365.com
 (2603:10b6:a03:33a::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.8 via Frontend Transport; Wed, 16
 Dec 2026 07:17:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BY1PEPF000264B5.mail.protection.outlook.com (10.167.242.122) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 07:17:26 +0000
Received: from DLEE207.ent.ti.com (157.170.170.95) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 01:17:03 -0600
Received: from DLEE211.ent.ti.com (157.170.170.113) by DLEE207.ent.ti.com
 (157.170.170.95) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 01:17:03 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE211.ent.ti.com
 (157.170.170.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 16 Dec 2026 01:17:03 -0600
Received: from localhost (mz02jj9v.dhcp.ti.com [128.247.75.230])
 by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BG7H3k33099387;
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
Subject: [PATCH v3 02/10] drm/bridge: sii902x: Retry enabling TPI mode after
 reset
Date: Wed, 16 Dec 2026 01:15:46 -0600
Message-ID: <20261216071555.3538537-3-sen@ti.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216071555.3538537-1-sen@ti.com>
References: <20261216071555.3538537-1-sen@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF000264B5:EE_|PH7PR10MB5770:EE_
X-MS-Office365-Filtering-Correlation-Id: f35a368b-5eeb-4b5d-1ef3-08df5b44a333
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|7416014|82310400026|22082099003|18002099003|261022105027099003|10067099003|261021121427099003|261009221227099003|261009223027099003|261102123227099003|261026140227099003|261028144727099003|56012099006;
X-Microsoft-Antispam-Message-Info: 7N3328t9SVExr4dHFelNk/6x+eEx3NJXlXvZX/YrHTaitJhHZNruGX/3S+lpq0cNYXNHxkrpyigwvAbU6ncBW+7R/z1GRYoO0nhpRtHNGnzY3cPNU0TdUjiowzfQzjmT0hUwLA7t5Lp8zhY0kZpNRtjWcmB53n5n/u3+pmLrBc5WeH4YmO+zYzFa9S4yvOk87LRlFloWrkfju/Oiw14PN/PmaloiK7aCyClHhKulPsCwWirCABuEG1jTQwlRw10INtsbCM9b9AN7m8mTlJiJXow45VZPfUi46KUyxOxCBfeXhyIxz4/2Tc7ByAoS64o8dbKm2nAZJiQXgTYRUzTc47UohHCwIFAsV9lr7WpHmPshfjyTYpPXhz3pmF0gQrDBjjEU/w66Sq6pzhvGnrOZ82cFksXmEso2kbeb6USNrrwtWHiYL3NCmR8f8xTV70QXcPFoyAa4yjYzafojbvogFq8U7SwwPve4jA/HewNSheKFyrUUQRtg5AutR4S60qy2J+HbJuRgUC+a/jDr01l03kkJvNNc3JnXDMLnbLljXM+Qn4B+LBpes+sIY0Sg0ibmDHEvpYIKCkU5FheuoViFyUD2VKK9xArcXWYFAwONn4r0/l5bEEGuWv9xMBZB9p1lMXd0zepH6U9xtemDgfGPS4xidfluyP+GBwy4OzD/Rd87zKHzTGp7FLvfaQcJr18pUDF8QWD/ZxuWgHdvoN28Qg==
X-Forefront-Antispam-Report: CIP:198.47.23.195; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:lewvzet201.ext.ti.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(7416014)(82310400026)(22082099003)(18002099003)(261022105027099003)(10067099003)(261021121427099003)(261009221227099003)(261009223027099003)(261102123227099003)(261026140227099003)(261028144727099003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 7IqUxDpDp5IKjS5IrT0hiWCxXg+drwoHAIv8XiGiWmYh9dliEg4wOvq5B+pX5+90QA8Wn4N49CXqaHsjDnr3xVcm0UZ5z244szbkUZPrmaOYQTsm3SVyYuxLy0dS9KCdd91QXFqyOMEnI2MDar99S2+0w4CoBjPTQeKyVnf2BMhqrLfptoeFe/o/KgivPQa0n4Z8rsEYxzXtB9dGLg1o3EwMlPtvaZTkWMxEceAPxUb+4IBVHgpLxc/OZtqMZC5yi8qi8Vz2ejRPvyk+dJki9/+bfleRWRpv8t7lHjA10iJFCazkXJ/vtr3p+XBMAclbhDC+bhJNm6IZLycOlQo71NmT7NhfgcAKuxUmOlMNXt6cNmIajlX7DC58cPzVJuKMI9fM6FmUg0BhgnW8IJFtXmzfPvDMMklMehbzmMR1aQPGrafmRAiO2Shs7i5RBRdp
X-Exchange-RoutingPolicyChecked: DxSeZWSt/AM113Oxe37UGbZOVQGdckMPNF8zc2yilAVVwa35pQ0etnAuj8RjvKrAf/9WMrgSLQ76VUefql9/WWuYLWVmKz285RO1dJmz0F21GHZElppcxc2BGzjri1nZ1SiQLdBbQ5U48jYIvHa/e+nSnbGv1UpJYV+Y9HPf5eStV6U+TppIz8dPIp9AgUx0lWh1IyuoXvPyS2AH40vbSkPLik6FX2R3PF7grO4KDxhgGvYqyRg8NoKQsYPthQxRO6cbG7J5QJst+WxKh+D5AqBdCiYVXcFptJ6DYky9Twp+IP87bGOVrqLRxUjshD6xRWPxgCTYc6hGrH7llUfDCw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 07:17:26.2479 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f35a368b-5eeb-4b5d-1ef3-08df5b44a333
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.23.195];
 Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF000264B5.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB5770
X-Proofpoint-ORIG-GUID: EtYd4Wf-5xATrfP2HEgyGZJnA-EKJN0C
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfXyGXEaugmUd1f
 Iym2Haai+ICInUouLUIgwqWfDOOBARA0DOrJHHhOoGhPlrlkwO5/ycU4GmmThdh7HFhuGjOPKgw
 PXY6Pna3B1W3dZg6N4S946aPN1sa8Ck=
X-Authority-Analysis: v=2.4 cv=W5GtxhWk c=1 sm=1 tr=0 ts=6b223b0c cx=c_pps
 a=1s4lD5itHyb3CJ4oxNoLhg==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8 a=MIUJ3PdTthiylMR2uIYA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfX/Lh1wibiRDYs
 +rPvvhjJoqfI1u7VZRYluMzRD/IYFTIg25u2HkL24/Sj+4o0rjc+aOnbhgouOx297pJucXkLKBa
 wNkGU1ZrF+5ntHURzYf7oBKEVrWR6ZkDkT6b5tYdWhauLPsHqC9VOWr77lv9cl+kN59P32OBkxs
 F6H/Hzxl2V3/A4u6HLjnZE46Ch3OzgtQvjNt4259/0M95/G+hjKk7caTFvoK3Tdf0tUrCqjifls
 g+SQDJ+hSkE856GQ8GCxcIRkzVhbRmA59bYv3jO0zaOzmnLDdJcnusqIQZB60+KO6y9oNRSOz8A
 wnoOc2YTFVQsztR/YHXvLIy9kdsHIKih09lz/V4U6E4+/Q85zK3N0S+RdJq2XzBDLpKyEExH43P
 GqjOxsTs9NktZdNAyeJuECQJHa6Eb+/OOvHqHRXLmlxYnG2sl9wFd8+lNVR0ZXPCEv1qHtYKtuJ
 gvOK7DwX0qrwULbhmUw==
X-Proofpoint-GUID: EtYd4Wf-5xATrfP2HEgyGZJnA-EKJN0C
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 spamscore=0 adultscore=0 bulkscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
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

In certain combinations and spurious conditions, after RESET# goes high,
sil902x may not recognize a start condition until SCL has cycled through
a bit (six cycles in testing). Which meant that the first transfer after
 reset could get NACKed in the meantime.

Therefore add an additional TPI enable write retry if the first fails, as
it guarantees that the device has become stable after the subsequent data
propagation, without needing a timer.

Signed-off-by: Sen Wang <sen@ti.com>
---
 drivers/gpu/drm/bridge/sii902x.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/bridge/sii902x.c b/drivers/gpu/drm/bridge/sii902x.c
index 711877548397..f0e09174681f 100644
--- a/drivers/gpu/drm/bridge/sii902x.c
+++ b/drivers/gpu/drm/bridge/sii902x.c
@@ -1088,6 +1088,9 @@ static int sii902x_init(struct sii902x *sii902x)
 	sii902x_reset(sii902x);
 
 	ret = regmap_write(sii902x->regmap, SII902X_REG_TPI_RQB, 0x0);
+	/* The first transfer after reset is NACKed */
+	if (ret)
+		ret = regmap_write(sii902x->regmap, SII902X_REG_TPI_RQB, 0x0);
 	if (ret)
 		return ret;
 
-- 
2.43.0

