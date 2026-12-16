Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C058606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:18:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=ZusVx91e;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=WDDiWCSr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B16AC112306;
	Wed, 16 Dec 2026 07:18:32 +0000 (UTC)
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C714D112314
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:17:55 +0000 (UTC)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
 by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BG6qxpD1681313;
 Wed, 16 Dec 2026 01:17:48 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=cf3qEfVonJQQNH4S8R7mqbRCtpGS9KIIT4Tjj6waN
 i8=; b=ZusVx91eEc6znHn+YHM8IreEeXUwpbHdyDWscAd1xC2jg89mJ/DpTjGKX
 KNIV+PuFbFwwEFkwdusieqkE22iA4MEZry5XDxE0sJYu4kMRiNAaisSIvUlAGhVK
 TyJ4HeeF0wxq1T/YJDa++8Qa2w00FSxxjezfIWLQ0URAOgy1/k7xm+5Pvyf4fKjT
 UWdwdzCmHNX45fV3W7e7ZxS6UqL+TK84/Lc0Ti59+mWDllu4uIH2u61S+3bDIsSy
 epkJExwp12yDmOu6MGqYYDczeod0tphWbV+aUcVVscQs36gHWPSn7bP8kdTEvDoj
 ei9wiINTfkC7lhGDv+xY560x62IVw==
Received: from sj2pr03cu001.outbound.protection.outlook.com
 (mail-westusazon11012038.outbound.protection.outlook.com [52.101.43.38])
 by m0384305.ppops.net (PPS) with ESMTPS id 4jkgq39r6r-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 01:17:48 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uzZHEDuu4CzPxrN/fFO7rxM6Du+kNl0Ul4Nnp849gcfLc5MxZPEKB+ijSs5Sv8TZK4e1/qpYTpts+/S+CiK+z3An9Lvv8i8WGsQXFD19cQneYs1qOCko0a7Jv3DDoqRabeUi3DL93XZyvyYp2Q7UethUO7hON13qPK/k0GmJzg//h/ouk+/6rrVv+BAV9QmAuxCtHE4PfFVB4MR+qmjQxLQNPZER5lBsNB6FoAXmsVD8CbB70OPdOSFx1WHCGP4V4WJs9CRwhBZ9ECik4nKLFC3HHVicYujJvUeKok3WjZOvSmg4B7e1nU6H+vl6BMUr8Nwvdbb8hRxACXKgYTnjeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cf3qEfVonJQQNH4S8R7mqbRCtpGS9KIIT4Tjj6waNi8=;
 b=Rp9ygN1xV3dkR2JgjOTPieoMGGV/+4SYvCwzGPWOas/BacL1vSs1fA3ddpk1tE6afMMwTJyNrXsohr5H7UglL9gbAFxBjZX1UhfR+8WgRri73sQdZV6eIvmhYs03+e2WYl1M9crysbOzEsxK4Kp1NhCam3fWo0Zx5teQ+u1LQZqIL9JGyUmpmfNgTQqTGah2OJDqNHWlKd1Ol9Y6G0OPTUkXnQ4BH6NPu7Qut7vu2Dkvw73FPBedr2rSpYytd9LSo4JE+Dvt8RRL24HXJsL1e0m4Mb9PXXJPbtQydrGXDgMytSxS2am0KaV4URyhz0hHn6OKi8SkWkHiZbVpjgqLwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=phytec.de smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cf3qEfVonJQQNH4S8R7mqbRCtpGS9KIIT4Tjj6waNi8=;
 b=WDDiWCSr2HtfiZ5OLBD45VZZI6KpPTt0m2z4D3roQwXsVrP/mWWcC8bur5HQ0K8xRmUYpenuNVwgZeTLpf1UAu65pv3edRAjmuUtJVdLlb7hMeNXnv+0FhpcWK31oSgJHHsL27+GZ1rFY7JQLnwbkSnuMJYTWEVyeA8OrShVjIc=
Received: from BL8PEPF000000A9.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:20f:fc04::6e8) by IA5PR10MB998092.namprd10.prod.outlook.com
 (2603:10b6:208:603::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 07:17:44 +0000
Received: from IA0PEPF00000039.namprd03.prod.outlook.com
 (2603:10b6:20f:fc04::166) by BL8PEPF000000A9.outlook.office365.com
 (2603:10b6:20f:fc04::6e8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed,
 16 Dec 2026 07:17:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 IA0PEPF00000039.mail.protection.outlook.com (10.167.249.70) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 07:17:42 +0000
Received: from DFLE204.ent.ti.com (10.64.6.62) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 01:17:03 -0600
Received: from DFLE202.ent.ti.com (10.64.6.60) by DFLE204.ent.ti.com
 (10.64.6.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 01:17:03 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE202.ent.ti.com
 (10.64.6.60) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 16 Dec 2026 01:17:03 -0600
Received: from localhost (mz02jj9v.dhcp.ti.com [128.247.75.230])
 by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BG7H3uR3099396;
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
Subject: [PATCH v3 08/10] drm/bridge: sii902x: Restore audio configuration on
 system resume
Date: Wed, 16 Dec 2026 01:15:52 -0600
Message-ID: <20261216071555.3538537-9-sen@ti.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216071555.3538537-1-sen@ti.com>
References: <20261216071555.3538537-1-sen@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF00000039:EE_|IA5PR10MB998092:EE_
X-MS-Office365-Filtering-Correlation-Id: adba1b0b-a593-41cf-e188-08df5b44acdc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|376014|1800799024|7416014|56012099006|6133799003|18002099003|22082099003|261026121527099003|261026140227099003|261021130227099003|261026135527099003|261022113327099003|261026130827099003|261021133027099003|261021121427099003|261021135927099003|261022115727099003|261022105027099003|261021123027099003|261028144727099003|261022075727099003|261102123227099003|261009223027099003|261009221227099003|10067099003;
X-Microsoft-Antispam-Message-Info: m/YwNxsEkT9SOwfgeRIDyzgfQtNi8jqhzoX204ZmYSsveuxbXjkUh29k6ttF8n+Vsb5AFHowoIlgo/UodA858ihPgcpxZjVyAIR5pqrzfGedt/5SNgTTjmzpuGJao6sfkecmmGVk3dHbxlYn3rw993NjYlToLPTRlgXcHT7wevYxlNyUkma+Ak4WOyy9QPdint6noB70tAMYEasR6VJlanaZNbtGwAjas9hVGf2AZZZV7qczO7q6+1uutR63tKpp0pvZ/q0Jc5N/bzZBT13g7S08TItcTzadt84UAWT8uWkvFmKMR4BqjvhD3yB/n1ttmkzHkgAFTJruJpEi179k6kZNRXUR7jM3uqeDvh6fvPoOMluzYDjiIK49pvOOiHn+vAMDPS2OZ9uU6rZKQ7REia2h7Dd+gN8CY/aup9spMGEHPV1j91E/7kxA/VvsEDcmUqEI+wuNx+BIq8eka61bZZUQzwHoCwdQkB9juMJWkzGFYaoNIjg2cor0cMB3Catmn/bC6MIpAOpcLBhRRfqWkxR27MXdxBMGsa+6jcP8RdmAORZImMu1PbcmVLSNJFJs23FoXf2ig7HfH8oGYKquV0da1LQggnHm6Ont4C5orUCis8AT7g1Vq6Q3CXD1o32lKdoM4OwLHVvMy+c1RGD2H6BShhTWQpvBa4XOJDxdm0wHrKS/P7A+r5dTR3NbnZFSRa7y8EFh+eh4htlXfdLiVQ==
X-Forefront-Antispam-Report: CIP:198.47.21.195; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet201.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(7416014)(56012099006)(6133799003)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261021130227099003)(261026135527099003)(261022113327099003)(261026130827099003)(261021133027099003)(261021121427099003)(261021135927099003)(261022115727099003)(261022105027099003)(261021123027099003)(261028144727099003)(261022075727099003)(261102123227099003)(261009223027099003)(261009221227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Er/f0MxceYNDf6iaom+va8fe767u9YSfKCLY/rwm/pOFIjMl90OYi0DWuw3RV+Y+NjsIzAfPQOvICCdZC1Ni0cg9y2hqXH3b4Jv0d/aYzw+iiw9QKRJRzks5D/5UPv1e4d0clr7vlYPHqJ02iaQtKWnDXOkqwN+oItuHemj5FhAcnB+grdRb1vA9ckD88oBNRwaxF57UUW32zwjOSuP+gkfGt5aQx5mU6C7qWTvXDdLtBJNe09vqoH1m2a7uFzhrZQPFr8bGuSqb32+O1rGaN0v4kugcv8S2mwwiBcl4AtJeguUAe2ZY/lzBV+VPce+BAi+I6xYv/T0CJoycpGkVYHoBYJXp6wEFm8BKxh2Mx6eR7GD3nDsNDsqblNCfh72+JYrTkGqM6vyJE6G9rVUPmB5DMGDKhYAPU53osbaqoqTQswWcKDb858fQXMUaCdWu
X-Exchange-RoutingPolicyChecked: Vl36VXuPn2jveiBBcdgbGJiQMyyIBAPQm9rgW/gJvqnQyGso3ChTm7A4tKQutzWc+KBwje50dK3QUz8DeM9ge5KiVhBOShyDcCcd6vUC2uFeWlnv1c+DFteuezvfMT5D6ZxwWr7DiR/rPKlk2y5uF34zua3jd5PqZol6QGsBkfr0CKczUiKocTmA/8UJ0Mai48qormzTx0g8t8Dl117OchRQIK8h9cBZrFKx9tG/2VzU6S9oEiBP08buumpDLbpbi8f5VeL1CXLRXd8AezEl7+Xt1vtCwenokKp9WOsxwxhc6iTaoVmOLyNPgdI98JyOJeqCufp1EasDNW9T1sr2bw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 07:17:42.4821 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: adba1b0b-a593-41cf-e188-08df5b44acdc
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.195];
 Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000039.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA5PR10MB998092
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfX8x7YqhRS1GSB
 Z+3RPNXmARtkRtLeFUcHry7WTWzumXrlo10ERkLb2QTn3bENDTm0lrmBo7Xu0WdWJrIkKGSwOVS
 3zTm4jh2qBb/DrZlSdlX1ehz+ze+k3CamJElLujiHX02ID4alQC/rZaF90sOSmg48Lkwq96S1Po
 vF2Yb3jVGrzzg6kQ6VEFRFdOnBqAzJtFEe/B26IZ44LvYha/3HLcMkxp7QJnlqLK2QHxGHgkPiQ
 4EnHEVcw1CHrO7MPifdHSgPnOvAzJ4+nDO1t0xBpuKnYwE8WUUh8wTNYh9EeNvIr6XAY3HDtPu/
 qE2/Ga2r3MO6NQYqnHuIeMIZgIxtqdtGRWIpn/8jLeZVqDYfL4ITQkkoquvw3f5BHj8ba56IiaE
 rm7xUIKlRvgI8RQfp0qANR4ZezhZEI09SV0Ileq5mTmJf07gYea19Ffoj8sI7lYjkQ8incuFI7K
 0TLloJ1Y25bpCXvBP7Q==
X-Proofpoint-ORIG-GUID: 9DHAFoIwYYyC1vX8jwKk2O-pMdU8p_v6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfXwArKG0OHIbEX
 UaZ3YfGNpmch/7wKlOX6gsAXXc3EFKQBquJ8BKdkfHnoxOxDUUpl7RdtBTQ/wFljvCrG1nWhfuR
 OLZzkH44syPiqvli4o42ck6L7VTDsnM=
X-Authority-Analysis: v=2.4 cv=eLaGH3p1 c=1 sm=1 tr=0 ts=6b223b1c cx=c_pps
 a=MTA8SzjkfSP6DqtUeP+PaQ==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22
 a=sozttTNsAAAA:8 a=kW__7Kt5GstjsImsn9gA:9
X-Proofpoint-GUID: 9DHAFoIwYYyC1vX8jwKk2O-pMdU8p_v6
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

When the chip lose power during system sleep, an audio stream that was
running at suspend resumes without the proper I2S input, audio
configuration and channel status setup. Platforms whose PCM driver
supports SNDRV_PCM_INFO_RESUME only get a trigger on resume, so the
codec prepare and hw_params callbacks do not run again to reprogram the
chip.

Keep the stream configuration in the driver when it is programmed,
write it from sii902x_audio_write_config() in the hdmi-codec hw_params
callback, in hdmi_audio_prepare and on resume, and gate the audio mclk off
across suspend for an active stream.

Also, hdmi_audio_prepare now returns errors from the register writes
instead of ignoring them.

Signed-off-by: Sen Wang <sen@ti.com>
---
 drivers/gpu/drm/bridge/sii902x.c | 157 +++++++++++++++++++++----------
 1 file changed, 106 insertions(+), 51 deletions(-)

diff --git a/drivers/gpu/drm/bridge/sii902x.c b/drivers/gpu/drm/bridge/sii902x.c
index f9a9ff82761c..832d78f9c447 100644
--- a/drivers/gpu/drm/bridge/sii902x.c
+++ b/drivers/gpu/drm/bridge/sii902x.c
@@ -192,6 +192,14 @@ struct sii902x {
 		struct platform_device *pdev;
 		struct clk *mclk;
 		u32 i2s_fifo_sequence[4];
+		/* Stream configuration, rewritten on system resume */
+		bool active;
+		u8 config_byte2;
+		u8 i2s_config;
+		u8 config_byte3;
+		u8 strm_hdr[SII902X_TPI_I2S_STRM_HDR_SIZE];
+		u8 infoframe[HDMI_INFOFRAME_SIZE(AUDIO)];
+		int infoframe_len;
 	} audio;
 };
 
@@ -659,6 +667,9 @@ static int sii902x_mute(struct sii902x *sii902x, bool mute)
 
 	dev_dbg(dev, "%s: %s\n", __func__, mute ? "Muted" : "Unmuted");
 
+	sii902x->audio.config_byte2 &= ~SII902X_TPI_AUDIO_MUTE_ENABLE;
+	sii902x->audio.config_byte2 |= val;
+
 	return regmap_update_bits(sii902x->regmap,
 				  SII902X_TPI_AUDIO_CONFIG_BYTE2_REG,
 				  SII902X_TPI_AUDIO_MUTE_ENABLE, val);
@@ -786,15 +797,60 @@ static int sii902x_audio_get_config(struct device *dev,
 	return 0;
 }
 
+static int sii902x_audio_write_config(struct sii902x *sii902x)
+{
+	struct sii902x_audio *audio = &sii902x->audio;
+	int i, ret;
+
+	ret = regmap_write(sii902x->regmap, SII902X_TPI_AUDIO_CONFIG_BYTE2_REG,
+			   audio->config_byte2);
+	if (ret)
+		return ret;
+
+	ret = regmap_write(sii902x->regmap, SII902X_TPI_I2S_INPUT_CONFIG_REG,
+			   audio->i2s_config);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < ARRAY_SIZE(audio->i2s_fifo_sequence) &&
+	     audio->i2s_fifo_sequence[i]; i++) {
+		ret = regmap_write(sii902x->regmap,
+				   SII902X_TPI_I2S_ENABLE_MAPPING_REG,
+				   audio->i2s_fifo_sequence[i]);
+		if (ret)
+			return ret;
+	}
+
+	ret = regmap_write(sii902x->regmap, SII902X_TPI_AUDIO_CONFIG_BYTE3_REG,
+			   audio->config_byte3);
+	if (ret)
+		return ret;
+
+	ret = regmap_bulk_write(sii902x->regmap, SII902X_TPI_I2S_STRM_HDR_BASE,
+				audio->strm_hdr, sizeof(audio->strm_hdr));
+	if (ret)
+		return ret;
+
+	if (audio->infoframe_len > 0) {
+		ret = regmap_bulk_write(sii902x->regmap,
+					SII902X_TPI_MISC_INFOFRAME_BASE,
+					audio->infoframe,
+					audio->infoframe_len);
+		if (ret)
+			return ret;
+	}
+
+	return sii902x_audio_decode_l0(sii902x);
+}
+
 static int sii902x_audio_hw_params(struct device *dev, void *data,
 				   struct hdmi_codec_daifmt *daifmt,
 				   struct hdmi_codec_params *params)
 {
 	struct sii902x *sii902x = dev_get_drvdata(dev);
 	u8 i2s_config_reg, config_byte2_reg, config_byte3_reg;
-	u8 infoframe_buf[HDMI_INFOFRAME_SIZE(AUDIO)];
 	unsigned long mclk_rate;
-	int i, ret;
+	int ret;
 
 	ret = sii902x_audio_get_config(dev, daifmt, params, &i2s_config_reg,
 				       &config_byte2_reg, &config_byte3_reg);
@@ -818,56 +874,28 @@ static int sii902x_audio_hw_params(struct device *dev, void *data,
 
 	mutex_lock(&sii902x->mutex);
 
-	ret = regmap_write(sii902x->regmap,
-			   SII902X_TPI_AUDIO_CONFIG_BYTE2_REG,
-			   config_byte2_reg);
-	if (ret < 0)
-		goto out;
-
-	ret = regmap_write(sii902x->regmap, SII902X_TPI_I2S_INPUT_CONFIG_REG,
-			   i2s_config_reg);
-	if (ret)
-		goto out;
-
-	for (i = 0; i < ARRAY_SIZE(sii902x->audio.i2s_fifo_sequence) &&
-		    sii902x->audio.i2s_fifo_sequence[i]; i++)
-		regmap_write(sii902x->regmap,
-			     SII902X_TPI_I2S_ENABLE_MAPPING_REG,
-			     sii902x->audio.i2s_fifo_sequence[i]);
-
-	ret = regmap_write(sii902x->regmap, SII902X_TPI_AUDIO_CONFIG_BYTE3_REG,
-			   config_byte3_reg);
-	if (ret)
-		goto out;
-
-	ret = regmap_bulk_write(sii902x->regmap, SII902X_TPI_I2S_STRM_HDR_BASE,
-				params->iec.status,
-				min((size_t) SII902X_TPI_I2S_STRM_HDR_SIZE,
-				    sizeof(params->iec.status)));
-	if (ret)
-		goto out;
-
-	ret = hdmi_audio_infoframe_pack(&params->cea, infoframe_buf,
-					sizeof(infoframe_buf));
+	ret = hdmi_audio_infoframe_pack(&params->cea, sii902x->audio.infoframe,
+					sizeof(sii902x->audio.infoframe));
 	if (ret < 0) {
 		dev_err(dev, "%s: Failed to pack audio infoframe: %d\n",
 			__func__, ret);
 		goto out;
 	}
 
-	ret = regmap_bulk_write(sii902x->regmap,
-				SII902X_TPI_MISC_INFOFRAME_BASE,
-				infoframe_buf,
-				min(ret, SII902X_TPI_MISC_INFOFRAME_SIZE));
-	if (ret)
-		goto out;
+	sii902x->audio.infoframe_len = min(ret, SII902X_TPI_MISC_INFOFRAME_SIZE);
+	sii902x->audio.config_byte2 = config_byte2_reg;
+	sii902x->audio.i2s_config = i2s_config_reg;
+	sii902x->audio.config_byte3 = config_byte3_reg;
+	memcpy(sii902x->audio.strm_hdr, params->iec.status,
+	       sizeof(sii902x->audio.strm_hdr));
 
-	ret = sii902x_audio_decode_l0(sii902x);
+	ret = sii902x_audio_write_config(sii902x);
 	if (ret)
 		goto out;
 
 	dev_dbg(dev, "%s: hdmi audio enabled\n", __func__);
 out:
+	sii902x->audio.active = !ret;
 	mutex_unlock(&sii902x->mutex);
 
 	if (ret) {
@@ -885,6 +913,7 @@ static void sii902x_audio_shutdown(struct device *dev, void *data)
 
 	mutex_lock(&sii902x->mutex);
 
+	sii902x->audio.active = false;
 	regmap_write(sii902x->regmap, SII902X_TPI_AUDIO_CONFIG_BYTE2_REG,
 		     SII902X_TPI_AUDIO_INTERFACE_DISABLE);
 
@@ -1166,19 +1195,22 @@ static int sii902x_hdmi_audio_prepare(struct drm_bridge *bridge,
 
 	mutex_lock(&sii902x->mutex);
 
-	regmap_write(sii902x->regmap, SII902X_TPI_AUDIO_CONFIG_BYTE2_REG,
-		     config_byte2_reg);
-	regmap_write(sii902x->regmap, SII902X_TPI_I2S_INPUT_CONFIG_REG,
-		     i2s_config_reg);
-	regmap_write(sii902x->regmap, SII902X_TPI_AUDIO_CONFIG_BYTE3_REG,
-		     config_byte3_reg);
-	regmap_bulk_write(sii902x->regmap, SII902X_TPI_I2S_STRM_HDR_BASE,
-			  hparms->iec.status,
-			  min((size_t)SII902X_TPI_I2S_STRM_HDR_SIZE,
-			      sizeof(hparms->iec.status)));
+	sii902x->audio.config_byte2 = config_byte2_reg;
+	sii902x->audio.i2s_config = i2s_config_reg;
+	sii902x->audio.config_byte3 = config_byte3_reg;
+	memcpy(sii902x->audio.strm_hdr, hparms->iec.status,
+	       sizeof(sii902x->audio.strm_hdr));
+	/* The HDMI connector helpers write the audio infoframe */
+	sii902x->audio.infoframe_len = 0;
+
+	ret = sii902x_audio_write_config(sii902x);
+	sii902x->audio.active = !ret;
 
 	mutex_unlock(&sii902x->mutex);
 
+	if (ret)
+		return ret;
+
 	return drm_atomic_helper_connector_hdmi_update_audio_infoframe(connector,
 								       &hparms->cea);
 }
@@ -1189,6 +1221,7 @@ static void sii902x_hdmi_audio_shutdown(struct drm_bridge *bridge,
 	struct sii902x *sii902x = bridge_to_sii902x(bridge);
 
 	mutex_lock(&sii902x->mutex);
+	sii902x->audio.active = false;
 	regmap_write(sii902x->regmap, SII902X_TPI_AUDIO_CONFIG_BYTE2_REG,
 		     SII902X_TPI_AUDIO_INTERFACE_DISABLE);
 	mutex_unlock(&sii902x->mutex);
@@ -1582,6 +1615,11 @@ static int sii902x_suspend(struct device *dev)
 	if (sii902x->i2c->irq > 0)
 		disable_irq(sii902x->i2c->irq);
 
+	mutex_lock(&sii902x->mutex);
+	if (sii902x->audio.active)
+		clk_disable_unprepare(sii902x->audio.mclk);
+	mutex_unlock(&sii902x->mutex);
+
 	return 0;
 }
 
@@ -1594,8 +1632,25 @@ static int sii902x_resume(struct device *dev)
 	mutex_lock(&sii902x->mutex);
 	sii902x_reset(sii902x);
 	ret = sii902x_enable_tpi(sii902x);
-	if (ret)
+	if (ret) {
 		dev_err(dev, "failed to restore TPI mode: %d\n", ret);
+		goto out;
+	}
+
+	if (sii902x->audio.active) {
+		ret = clk_prepare_enable(sii902x->audio.mclk);
+		if (ret) {
+			sii902x->audio.active = false;
+			dev_err(dev, "failed to enable mclk: %d\n", ret);
+			goto out;
+		}
+
+		ret = sii902x_audio_write_config(sii902x);
+		if (ret)
+			dev_err(dev, "failed to restore audio: %d\n", ret);
+	}
+
+out:
 	mutex_unlock(&sii902x->mutex);
 
 	if (sii902x->i2c->irq > 0)
-- 
2.43.0

