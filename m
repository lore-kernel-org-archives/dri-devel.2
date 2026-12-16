Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D32606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:18:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=ZbBa7mdc;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=VXMMNxAL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 052FC1123CB;
	Wed, 16 Dec 2026 07:17:57 +0000 (UTC)
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B120112314
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:17:40 +0000 (UTC)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
 by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BG6qxp91681313;
 Wed, 16 Dec 2026 01:17:33 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=IbSqu2jwiM3pqLyHk9Jg35j5JDcwmi14RHJiQ6eIt
 iw=; b=ZbBa7mdcurkEvtI3goAf8TUjjA+SZEvdeSlET5S5Zw378VLwi7fsEQ1YM
 cBaM4Q06rTQfPnAozzm0tprSo6SkbCOdOMoBYGqvRu9KP0EjY5L1aHCt0iv/9aGr
 mt0JlLkxJxLd137HXbqopi5fD8OV18uhXSYlP0aTZY644G/NjQnZrNPA/vR75Y+O
 qVXwv2Q3JwO1yN2k3dS+Ov8z/4ZdNtIkwvCZrHObgW6vjHUNW2LSB0vbDEq02abD
 1/yBwGlBaXYoTYqgcO7oxJ3NsWxc/Pxq3lzFziIz1xZifbYZLs7f4GxdoSIriblD
 W17J6yp52b8fvFSV4g0x2Wbx4D8Hg==
Received: from mw6pr02cu001.outbound.protection.outlook.com
 (mail-westus2azon11012069.outbound.protection.outlook.com [52.101.48.69])
 by m0384305.ppops.net (PPS) with ESMTPS id 4jkgq39r61-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 01:17:32 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fS2fKR9RwHLKBzgDTq736arU9orCufwCb4v08pqUrawaarvYt9GMu8czAX+B0vcpcYs+x80Vyze1A/8D8X4AUmnpwThxcX49w4UXZDPzaN3hlTWncieaMGHl4uUCu6vRYW3t3jnQn4Sxxha6u9ycVcY7yj4IAyWUfHjrv6mS9cAvxPuNWzjkDXvFV6Jn3ZbTd5mjUJ6nOr/0DryPE0gVI9R7xb1+S8U8sEGWpM+njlttSTYN6miCJ+qRWm56lFM8YTxvG3+oRS4o+V418GX3pCORO4tqWdoQ542E328aMbidAH2Gj2+C5GOV711BLNDoGiFs6JMZch5ErIKF36oDjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IbSqu2jwiM3pqLyHk9Jg35j5JDcwmi14RHJiQ6eItiw=;
 b=zWTjs4AKIIfbXC+4idYgD71wM0mHDO40wESLim9KcBSGZphTyzsGxIIQeJ0RdM/3yzzbsDB6+lP3UKiVH6C3nbCJcsYo+Zzxs6u3BQ9R/V3ofyRXlrFMjEOQDLXZeD23td8eKK2zFQ7dBf8gqnxHMo9N14IGKZuoQY/11wwbq2NfvHKNbNacyKthHnKJGimA/0kNnWnuXyXFUyih4qGN+qYVUJNkhAc5c9XOsEDDeMlxmYVIrrWT/UIm2CyGx/QcfdstL53Evg3dv/dWhA1vI05QjeDMUg67/ngLUpPIrTv96juLdgc2ve+EzkIwr/QDBg1plpatC6zn/sD2gxhOuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=phytec.de smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IbSqu2jwiM3pqLyHk9Jg35j5JDcwmi14RHJiQ6eItiw=;
 b=VXMMNxALt9f1Ou5rA3ZxwLmvqnBb6cfNifjmvOLu4l26chibRdd24gB3hsGfHrukjb7JNUdJUhEYoawwQoYMGkGvkMRg29cRLJrloQePHsNXIjvzPoVDG8OPNzpKV1cpYPJQpgO/jnkbjczNKFhimWQv6y805wCsV8NNzBgA2cM=
Received: from SJ0PR03CA0006.namprd03.prod.outlook.com (2603:10b6:a03:33a::11)
 by IA4PR10MB8400.namprd10.prod.outlook.com (2603:10b6:208:567::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 16 Dec
 2026 07:17:27 +0000
Received: from BY1PEPF000264B5.namprd02.prod.outlook.com
 (2603:10b6:a03:33a:cafe::94) by SJ0PR03CA0006.outlook.office365.com
 (2603:10b6:a03:33a::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.14 via Frontend Transport; Wed,
 16 Dec 2026 07:17:26 +0000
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
Received: from DLEE205.ent.ti.com (157.170.170.85) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 01:17:03 -0600
Received: from DLEE203.ent.ti.com (157.170.170.78) by DLEE205.ent.ti.com
 (157.170.170.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 01:17:03 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 16 Dec 2026 01:17:03 -0600
Received: from localhost (mz02jj9v.dhcp.ti.com [128.247.75.230])
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BG7H3824011580;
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
Subject: [PATCH v3 07/10] drm/bridge: sii902x: Adds initial system pm support
Date: Wed, 16 Dec 2026 01:15:51 -0600
Message-ID: <20261216071555.3538537-8-sen@ti.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216071555.3538537-1-sen@ti.com>
References: <20261216071555.3538537-1-sen@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF000264B5:EE_|IA4PR10MB8400:EE_
X-MS-Office365-Filtering-Correlation-Id: c4cfd7fe-ceac-42e8-63c4-08df5b44a37f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|82310400026|36860700016|23010399003|1800799024|56012099006|261009223027099003|261009221227099003|18002099003|22082099003|261102123227099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: NnIQ+AJPSXovnQU8hqsMgFWZphNCGtkDEjU021qm3BuFvVd/8UEkRPh4KqWXOJ4S4W33lpkI5uW6AUqlL+nNGdkyl59k9yzNnh6WpVPyOTxy8jNtcBzeQegXoMxsEa1L/Q35CUnRzOv65j0XyaEs20R3kAWCN0txZPp5HRVICp8Im6Ps+x0T6xB3qERQ94khxhkKQgznxzJAvJcjT6F054OctRhungia70s8p1/hHy5nCIbay+74r7i88YMbagcKZbOyzmHFqitXop3byQx3W/2C7pWjr/oJ3M4tBPHakVuWEsJWDyD3tPsPoX8C9fcEBM8cQ+4P2ci/mg6h5kqrZLpkRySMH1Iz7T/9Pb+Aft4htunAuNLmdbMs1IAyFwXA0wIM0Z6FEZtHNc3QeOvcU14e1YE1lY9sQxNaiIh50sATtU5+sPaaPmLc3IwROwe2QnjoE3iCOtGJ6urcKQsCeKCypaqJeoAz2JFBoxlOWl/d1Bzn9Uq1u5sZDEQAWo8lP3Doj90YoRS5IJWMvSs5Z9jVikZ3Ht8LQSL0oE6aFBJYJWOYahMQYC8PU63ZD+lS1HOfRrsOCcUZHpvENdFT09y+9Hc0Nos2CvGpDcxpqHofS5cGYAfyOgtmgR/M9VIlcrC0tL9R5S2i1jg8dEO/K2xUy0tKxFjyY5E/XDedImjq4FQBlFKCU+zprzM+JDGJJ4941q6+JWIzzvvexZIFew==
X-Forefront-Antispam-Report: CIP:198.47.23.195; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:lewvzet201.ext.ti.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(7416014)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(56012099006)(261009223027099003)(261009221227099003)(18002099003)(22082099003)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1A+AH1nK2skd4j9IuWAUca3YT3mdaBkNwmpOHuT3UI8MniNPufrs7uen5w7C5qawYDTCCucKOQkHjeKdSO0XY9u+uylLWgq9fOc56HKFRGDwdiT5n4eqNTVnOYtYUmiaNinaFt7FVwcr2vxPgiiRQxbTNudA8mUmMjgfbipqhI2nH7Wi7gQQxEYZ2qNlHcQd7qSMStJxPy3LDKUPM/4BXYhXSxyOpeHeZg7g9sTQP/NQmvyHtVkF0yYHPB1fEo++YYspazcVzhk/HG89PAl6QrwFyVXGWHX66QjlhOdmcvUOhNm/488jUEkrd/k0lcVlrdNeSMjBZjDumA2DLPIxoDM/3yDXbEp90m5Um8ba5YNqJLHV2tFt0IlFRQBGoBzTFwtqiNctmH/V9sJlM9bHD93eH7HRKWYshDe6gGynuEaaCSOS+SJ9aumC+8oldCJ0
X-Exchange-RoutingPolicyChecked: Qp4KFZgAyb7Wz7W7eik7rHyWxKOaxG9yTsrdFIG/xVl66iBgkEB4tScedh85N/ctbz3USG1ABL+OlGFtBrTup2oB6W5MfkoX519NMPW73k9ooUsFoNBBcwdNEsPOcrb3ys9oH/2X75n2naMZ8SpJBSOV8Pq8ocxcxd2o7y0sb3JvshJWyqcoEJYVmGMTzxK7CUuR7lfTAoklzw4HGPWAJoxim4OPbEMClPEjx8dyDLXJnIHLFQZ3FNHlspMhsuCgzC7wU4URRo1lSIpvf7FM4Avb+hK8Azd6F/Y+IFFE243STURWrLaLdFLYZLMJn3Jq8Xh/3iW0vDxrzETNsd7OTw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 07:17:26.7526 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c4cfd7fe-ceac-42e8-63c4-08df5b44a37f
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.23.195];
 Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF000264B5.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR10MB8400
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfX1Rdb6wFsCk5i
 DkfAhf6Qr41QOt0P6erHzPmIQhZZW1O9+a7H5cqosmBANMyR7vZzWMXFrI6m+0DSG1l4g4rc9Uz
 lYZiFUAb1kaBviGTuubwE53RF8ndLNYYyg+pHnWDGKItMTNdf62/xaChSLkBtHIj3jXkWAD4qya
 EVnlL/tajrVlSmrS0EBVUpMvftVY0a8ZYE8vGnYaP095CmwKyXo3yTujmlSbMt40ZYsI8cNQQsH
 U6iFTGHNwj54S2iyWV6yh9e16owe25YJNXesZIEjfY0s73BqMq4sP96FMV2BIc7pFZ7SV78bH/A
 Bp8OVqyMjK5V4ovC5jn9/lOlQnOEQEvVsWZ9NKvNCnEGy2uqZNEzBhC6f1+3yB+b0ijvCWV0PYy
 3O6/Hfq+6/gFEtsM+318gDXWNxJYPkT5uONOJYNHqB3H+dtDvfZE9GlsMN6lmOR950+KbmxfUxn
 pgu+mnKOLd9qit9A+aA==
X-Proofpoint-ORIG-GUID: jsphCqCgiQKUgWAS1BWJIXUPAmsDPXHI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfX5u/4vL/MFO8u
 AeH06ijkySb77LIsOyRnayFysMVLoRchXicqKzlIVGMvic447B/muc3guJBUEJTc1xzgEzEOIm8
 uMvGc3BC1p6oAVWucmsvYsbsldRfKrk=
X-Authority-Analysis: v=2.4 cv=eLaGH3p1 c=1 sm=1 tr=0 ts=6b223b0c cx=c_pps
 a=fm8IUWXzr0h7QqFIpCBYEQ==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=Ns8SFrB5b1GsOeoqqs0A:9
X-Proofpoint-GUID: jsphCqCgiQKUgWAS1BWJIXUPAmsDPXHI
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

This patch add initial system pm support via sii902x_suspend/resume().

The Sii902x can lose power during system sleep. The device comes back
from deep sleep with its registers at reset values: TPI mode is off,
the hotplug interrupt is disabled and the bridge enable that the display
controller replays on resume does not take effect, and the display stays
blank.

Therefore reset the chip, restore TPI mode and re-enable the hotplug
interrupt during resume, with the interrupt disabled across suspend.

Also add a stateless device link from the DRM device to the bridge so that
the display controller resumes after the bridge and re-enables it on a
chip that is up and running again.

Signed-off-by: Sen Wang <sen@ti.com>
---
 drivers/gpu/drm/bridge/sii902x.c | 101 +++++++++++++++++++++++++++----
 1 file changed, 89 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/bridge/sii902x.c b/drivers/gpu/drm/bridge/sii902x.c
index 3e793274d0a7..f9a9ff82761c 100644
--- a/drivers/gpu/drm/bridge/sii902x.c
+++ b/drivers/gpu/drm/bridge/sii902x.c
@@ -179,6 +179,7 @@ struct sii902x {
 	struct drm_connector connector;
 	struct gpio_desc *reset_gpio;
 	struct i2c_mux_core *i2cmux;
+	struct device_link *link;
 	enum drm_connector_status hpd_status;
 	u32 bus_width;
 
@@ -340,6 +341,26 @@ static unsigned int sii902x_clear_interrupts(struct sii902x *sii902x)
 	return status;
 }
 
+static int sii902x_enable_tpi(struct sii902x *sii902x)
+{
+	int ret;
+
+	ret = regmap_write(sii902x->regmap, SII902X_REG_TPI_RQB, 0x0);
+	/* The first transfer after reset is NACKed */
+	if (ret)
+		ret = regmap_write(sii902x->regmap, SII902X_REG_TPI_RQB, 0x0);
+	if (ret)
+		return ret;
+
+	sii902x_clear_interrupts(sii902x);
+
+	if (sii902x->i2c->irq > 0)
+		return regmap_write(sii902x->regmap, SII902X_INT_ENABLE,
+				    SII902X_HOTPLUG_EVENT);
+
+	return 0;
+}
+
 static int sii902x_audio_decode_l0(struct sii902x *sii902x)
 {
 	int ret;
@@ -463,6 +484,20 @@ static void sii902x_bridge_atomic_enable(struct drm_bridge *bridge,
 	mutex_unlock(&sii902x->mutex);
 }
 
+/*
+ * Make the display controller suspend before and resume after the bridge, so
+ * that the chip is set up again before the bridge is re-enabled on resume.
+ */
+static void sii902x_add_drm_link(struct sii902x *sii902x, struct drm_device *drm)
+{
+	struct device *dev = &sii902x->i2c->dev;
+
+	sii902x->link = device_link_add(drm->dev, dev, DL_FLAG_STATELESS);
+	if (!sii902x->link)
+		dev_warn(dev, "failed to create device link to %s\n",
+			 dev_name(drm->dev));
+}
+
 static int sii902x_bridge_attach(struct drm_bridge *bridge,
 				 struct drm_encoder *encoder,
 				 enum drm_bridge_attach_flags flags)
@@ -479,8 +514,14 @@ static int sii902x_bridge_attach(struct drm_bridge *bridge,
 			sii902x->audio.pdev = NULL;
 		}
 
-		return drm_bridge_attach(encoder, sii902x->bridge.next_bridge,
-					 bridge, flags);
+		ret = drm_bridge_attach(encoder, sii902x->bridge.next_bridge,
+					bridge, flags);
+		if (ret)
+			return ret;
+
+		sii902x_add_drm_link(sii902x, drm);
+
+		return 0;
 	}
 
 	drm_connector_helper_add(&sii902x->connector,
@@ -510,9 +551,21 @@ static int sii902x_bridge_attach(struct drm_bridge *bridge,
 
 	drm_connector_attach_encoder(&sii902x->connector, encoder);
 
+	sii902x_add_drm_link(sii902x, drm);
+
 	return 0;
 }
 
+static void sii902x_bridge_detach(struct drm_bridge *bridge)
+{
+	struct sii902x *sii902x = bridge_to_sii902x(bridge);
+
+	if (sii902x->link) {
+		device_link_del(sii902x->link);
+		sii902x->link = NULL;
+	}
+}
+
 static enum drm_connector_status
 sii902x_bridge_detect(struct drm_bridge *bridge, struct drm_connector *connector)
 {
@@ -1158,6 +1211,7 @@ static int sii902x_hdmi_audio_mute_stream(struct drm_bridge *bridge,
 
 static const struct drm_bridge_funcs sii902x_bridge_funcs = {
 	.attach = sii902x_bridge_attach,
+	.detach = sii902x_bridge_detach,
 	.atomic_disable = sii902x_bridge_atomic_disable,
 	.atomic_enable = sii902x_bridge_atomic_enable,
 	.detect = sii902x_bridge_detect,
@@ -1369,10 +1423,7 @@ static int sii902x_init(struct sii902x *sii902x)
 
 	sii902x_reset(sii902x);
 
-	ret = regmap_write(sii902x->regmap, SII902X_REG_TPI_RQB, 0x0);
-	/* The first transfer after reset is NACKed */
-	if (ret)
-		ret = regmap_write(sii902x->regmap, SII902X_REG_TPI_RQB, 0x0);
+	ret = sii902x_enable_tpi(sii902x);
 	if (ret)
 		return ret;
 
@@ -1391,13 +1442,7 @@ static int sii902x_init(struct sii902x *sii902x)
 		return -EINVAL;
 	}
 
-	/* Clear all pending interrupts */
-	sii902x_clear_interrupts(sii902x);
-
 	if (sii902x->i2c->irq > 0) {
-		regmap_write(sii902x->regmap, SII902X_INT_ENABLE,
-			     SII902X_HOTPLUG_EVENT);
-
 		ret = devm_request_threaded_irq(dev, sii902x->i2c->irq, NULL,
 						sii902x_interrupt,
 						IRQF_ONESHOT, dev_name(dev),
@@ -1530,6 +1575,37 @@ static void sii902x_remove(struct i2c_client *client)
 		platform_device_unregister(sii902x->audio.pdev);
 }
 
+static int sii902x_suspend(struct device *dev)
+{
+	struct sii902x *sii902x = dev_get_drvdata(dev);
+
+	if (sii902x->i2c->irq > 0)
+		disable_irq(sii902x->i2c->irq);
+
+	return 0;
+}
+
+static int sii902x_resume(struct device *dev)
+{
+	struct sii902x *sii902x = dev_get_drvdata(dev);
+	int ret;
+
+	/* The chip may have lost power during system sleep */
+	mutex_lock(&sii902x->mutex);
+	sii902x_reset(sii902x);
+	ret = sii902x_enable_tpi(sii902x);
+	if (ret)
+		dev_err(dev, "failed to restore TPI mode: %d\n", ret);
+	mutex_unlock(&sii902x->mutex);
+
+	if (sii902x->i2c->irq > 0)
+		enable_irq(sii902x->i2c->irq);
+
+	return ret;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(sii902x_pm_ops, sii902x_suspend, sii902x_resume);
+
 static const struct of_device_id sii902x_dt_ids[] = {
 	{ .compatible = "sil,sii9022", },
 	{ }
@@ -1548,6 +1624,7 @@ static struct i2c_driver sii902x_driver = {
 	.driver = {
 		.name = "sii902x",
 		.of_match_table = sii902x_dt_ids,
+		.pm = pm_sleep_ptr(&sii902x_pm_ops),
 	},
 	.id_table = sii902x_i2c_ids,
 };
-- 
2.43.0

