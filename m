Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE2B0606A695
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=PEFHefKb;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=IiyQpI8F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2C07710E237;
	Wed, 16 Dec 2026 07:17:47 +0000 (UTC)
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D836D10E237
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:17:35 +0000 (UTC)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
 by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BG6qxw11681296;
 Wed, 16 Dec 2026 01:17:27 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=jk8zKEIDoHDFgXbs3LhWsaLxLzWpR5w+Itvf4FIqW
 Iw=; b=PEFHefKbo3z0uOhBBXQtyy96jtBEVXkDOHWs5yx9gTc8dPGbaA18r8Xo8
 tAcdLoNHxz4WzaWMx3UXSh0S545pREhFnKu/fnWF4BrZDdblwTUdwVqLOahWZ2pE
 VarwDvIooswqBS3JuUtuSpJgW9weK4cHqSJqvU6xSpJDMqg4HLbvTdtbGVVVK9Bv
 WoykM4VBh5Af1BCmvZ63lEHR1GN63DxT4fnKxVVX4dNqishtrvCk6yvAnKUfglg/
 bP3TUJIFV9cWZe0VgKRBMY1fl0ZzafTNLCakxJjNODnC3VLal8UIHmLd3bDBGr7P
 Onmbr6abipWV00JoVBe21+DIE8WXQ==
Received: from mw6pr02cu001.outbound.protection.outlook.com
 (mail-westus2azon11012014.outbound.protection.outlook.com [52.101.48.14])
 by m0384305.ppops.net (PPS) with ESMTPS id 4jkgq39r5n-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 01:17:27 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xBIB5eG4TuNFliX+s49aDlwEwBPeSmcpNbZBjl3g+vCnvIok4CCNmbCmo+0yrC+fIXR2Rsacfd+Lym53wFGWcS+oa5SHiWMP5+UQ41EAZgst1bnhVrtl94yNKP3zwPZ5fX5amcw26XfriRzAXGU3gX0O8BERP7lodMZ+5vxN2WXcyJg77L359M+6p+Dc3g0s1M6aDD+XteXKgrt34fk4xfcloUSuUG4wUkJzHF1JevHrSN7WBRn8MHXIkA0tYsnZ4pDJLw60wdcBmLyxC8EnAp/zN3V4v0EFR+dYfW/34XdZrdMHXuXQDTkvBFGhYSbo+gY+AczipN+8FpBzULLgLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jk8zKEIDoHDFgXbs3LhWsaLxLzWpR5w+Itvf4FIqWIw=;
 b=fMgQry2tnNSrpsvL/JygtC/IBk3e5BKqmCfCYbr20ibTFxHA+e5bmcwNxaps7TyYm6W+V9aphH1BkJW5Q+c4jk89jyNHZQMg71TX7we6U2Ma0vSFF30i24RcaT+dMld7LzdXpKb0n/4ooL21vkRiMeDlB2lQyxoueX+l2yGSwZ1HzMIvl37y7qmHPqBX4YnQ6dY0e2OdPsOf/iL7g7HZoXBmQ/z2CeVoSuxDmsNiF/1RK3fmCuqT0rLey+IVImMpp7PVg5YfBQcQ/UXndbl+eG13U18afxwtwyTZ/rtBaMPgf3NGkwPcO1p6LIqYLYhrmoPAmcIcKf8z4zzxfOevZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=phytec.de smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jk8zKEIDoHDFgXbs3LhWsaLxLzWpR5w+Itvf4FIqWIw=;
 b=IiyQpI8F1HXlJnBd/3t2fCxlb8kQvrTNIpUbOO2N2o1N1GTPh+TdEkJSs0wBH+PMN36jntFp5WG+I9J/HRRNmpLoNxytGJt7P3uywNOXzpqPn0qpBVL/jWn3RDTTIaMrMHJCkV7Z7rPyN93reFrs4Y3hdmtgFnfD6B3hGHWB7jU=
Received: from BY1P220CA0010.NAMP220.PROD.OUTLOOK.COM (2603:10b6:a03:59d::12)
 by CO6PR10MB5585.namprd10.prod.outlook.com (2603:10b6:303:144::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 16 Dec
 2026 07:17:25 +0000
Received: from BY1PEPF000264B2.namprd02.prod.outlook.com
 (2603:10b6:a03:59d:cafe::39) by BY1P220CA0010.outlook.office365.com
 (2603:10b6:a03:59d::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 07:17:25 +0000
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
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 07:17:25 +0000
Received: from DLEE206.ent.ti.com (157.170.170.90) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 01:17:03 -0600
Received: from DLEE208.ent.ti.com (157.170.170.97) by DLEE206.ent.ti.com
 (157.170.170.90) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 01:17:03 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE208.ent.ti.com
 (157.170.170.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 16 Dec 2026 01:17:03 -0600
Received: from localhost (mz02jj9v.dhcp.ti.com [128.247.75.230])
 by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BG7H24G3099381;
 Wed, 16 Dec 2026 01:17:02 -0600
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
Subject: [PATCH v3 01/10] drm/bridge: sii902x: Fix input_fmts leak for an
 unsupported bus width
Date: Wed, 16 Dec 2026 01:15:45 -0600
Message-ID: <20261216071555.3538537-2-sen@ti.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216071555.3538537-1-sen@ti.com>
References: <20261216071555.3538537-1-sen@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF000264B2:EE_|CO6PR10MB5585:EE_
X-MS-Office365-Filtering-Correlation-Id: 6098f12e-50cc-463b-a4d9-08df5b44a289
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|376014|1800799024|7416014|56012099006|261009223027099003|261009221227099003|18002099003|22082099003|261026121527099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 3lLEwUUCDOGehVmSUcRmWFQX+kuC8YLb87r9WuZ7aTCtpBdOQN7f0m68D/f8d6/28+Zm/ahjXzyyKXBfjsDPoW6oE3/PDILu2QF79jFyDqiDm3PTlQP1QzucX4Skya1sCVf6GlNuIoIH6Jy3FY+IQceGwft/whxvTYIwpijwW1M+s38iNeUtYHdhNTGCBcdAuylDApGyFxXYQIW23EJmsMqglQWNnfXMpgMXg1VVbNYmv8lefmJ6TV3EdCEnjMCdujuI1NWTBHCdm6iMak6LC0i6+O6M5pmqgDho8TM+7aKN4eaosTFzXAfXmcMy/EYCl1gMIocrnsZ4aUh8UEQsm7id2Y4al6orV59p/EYXrATE0aaQno5IR4QEjuOEc3ov6xKXhaMEwc+C9tW9z96hO5hgCNIdYuvSyrGmuXtI8qaetnqaWSJjoG4juZx48xnQz4auboZYBj6ewo7eA+f68qFTAAbfzYfHKH4OwrrmaZhcw8SXkjGBAz97MD0dJpkTUaqHj++HXDH9qgPVx4nl8mGuEkqdAhYnxI3X/jpcO659wcr7zNGnpBISLZk/ITPo9AlCtGCxONXWsTtvUV8EM8MEXp9SlryPm7eEunqcqPyKsZRC4mDTKRmAQaCcbjWZdl1j1K13k7r7VUAGNXyVopfGDJKHx40DOo+MK1M63rfJl5T/JIOROx61wV7J+oYKrzhZ6TG68ExI/dFWUuShQA==
X-Forefront-Antispam-Report: CIP:198.47.23.195; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:lewvzet201.ext.ti.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(376014)(1800799024)(7416014)(56012099006)(261009223027099003)(261009221227099003)(18002099003)(22082099003)(261026121527099003)(261021121427099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Ww4Sw2ep0qBaUjHnAsle8cPhI64B7KTiE1lRAEd/YP38ttJmuFmIt1mmcLducu6TqGs0NuYok3usY/dm32vA/huyNLrySUQHEhT3TMHrj5qikZtqMKad25oJCZDsVxmG6cHjrAVa2POwaokH4Q9W5nnOPP9x6ejs3xEn/Tzb9zLp5ZXARRkoj0bRZERaXhBH9fKY/ZwR7gOU4rK5smsDzZoA0ZChCk8KuYdWRinum0SE9Kz5FuuDIxS95J5db/qN/9nmBzNdEAcUnFCMj9nJ8n3HSc3q4ruoXuluPScO8J+yyZci119cPJwHaPzMsIPTFAAH6US36VbSnd23ZxFHxgMl5q2Agz7jdsKkX7/2o5e3iuVvlMzzPhAtkTW1M+PTHsml/jWOAshObsb5g2tjOhInlN19300ygMydL22VwC/Ywou3jU4rNn34y7z9onDc
X-Exchange-RoutingPolicyChecked: Gd/R89z3bkwWfgS4+C/gh7DtFoNRQQjFQ1UnaDK4LE6M38JNQAOfGp6vbxD7KWwtRwcjSNXoL6lKvQ5oBbv23dJ5MWWaKDShktQYBqZRWPQj2468wPrg6Fx1SrWOUf6pegzeQg69pYVu7+Jl8xbrI965C29+hdblEt4bmtx+sPDqc0gXov/gdXLNcRhLXJ5ccaUJl+8WLEcXeQg8/WR1ldwd7hnFpuPs9MfwTHNpmzPE/nfu8hrqSFri2aHM/fxzQxCDx9HWW+WdqPQRIpTuMtKlgB5n9vWxB2jviPHID8ZfDLfWjVguoIsi/yN/pzt4yavmMSx19/BjgFschoi0Qg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 07:17:25.1362 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6098f12e-50cc-463b-a4d9-08df5b44a289
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.23.195];
 Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF000264B2.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO6PR10MB5585
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfX/rrwlEurc64u
 KSAxUI5lio992WAgcqC92CJWB0+y0rAeUjyjU4zFDq/vXp6g572Lqjlj6BWRfFjyArSIAK3Hp0g
 khqjG+CKvSe9A4V0Bj8pcpILKiznbw4MFpNBWouJqe0GrOHxcjTCWm4QDssaDBrLbjuac1/uBGG
 RPwpyJ8h/kgEz3HppQqMWxkJ4xsY2X6VqSSjkahFj29HihmtcGURFU7fKjMDTf1TuZwUtaugcYG
 4lwkVkwejXBVQv0lojH4UER/zuQjb+2h25v5wi9vpoOZXD7zTZC4n9mEY4LiNHnhWPTR5Roaot7
 dMe92CF1Vhe/3fkh1xHgYokI0EW6xrhhFEBbrrlpOzomLBnFbJj6yXx7lfBE8fpnwBp93NUJrSl
 8YqtxaoRMDvcg0WpEN3GqNV91bT4Q8DiIbkhPKGJhawRkobcwRXnJHDzGIdbDnsJTQNOWUyirV9
 qxWIRzTC20S8K1C5vqg==
X-Proofpoint-ORIG-GUID: cCg5UetxoGvsvDkmJoz7guvnnC7n8sKa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfX4NvBlHRiPwbf
 XpHag2Er+cT8RCcSTTRNwXOE6LUkGJNkyu5piSPquQg+qAvoG1zUF44tY1fzqaut+jHvpouHamM
 JBTL88/LNsirGpdrrHkLJwVywqNIcvs=
X-Authority-Analysis: v=2.4 cv=eLaGH3p1 c=1 sm=1 tr=0 ts=6b223b07 cx=c_pps
 a=gI/9N9KNcdRJH0Veu/zMvA==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=JO0c4KVBI45Vx_aBYtMA:9
X-Proofpoint-GUID: cCg5UetxoGvsvDkmJoz7guvnnC7n8sKa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 clxscore=1011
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

sii902x_bridge_atomic_get_input_bus_fmts() returns NULL without freeing
the array it allocated when the bus width is not one of the predetermined
options {16, 18 or 24}.

As the binding allows only these values, it happens on every atomic check
with a device tree that does not follow it. Therefore free the array before
returning.

Fixes: d284ccd8588c ("drm/bridge: sii902x: Set input bus format based on bus-width")
Signed-off-by: Sen Wang <sen@ti.com>
---
 drivers/gpu/drm/bridge/sii902x.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/bridge/sii902x.c b/drivers/gpu/drm/bridge/sii902x.c
index 6eaf70aeb0e3..711877548397 100644
--- a/drivers/gpu/drm/bridge/sii902x.c
+++ b/drivers/gpu/drm/bridge/sii902x.c
@@ -497,6 +497,7 @@ static u32 *sii902x_bridge_atomic_get_input_bus_fmts(struct drm_bridge *bridge,
 		input_fmts[0] = MEDIA_BUS_FMT_RGB888_1X24;
 		break;
 	default:
+		kfree(input_fmts);
 		return NULL;
 	}
 
-- 
2.43.0

