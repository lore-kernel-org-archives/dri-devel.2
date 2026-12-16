Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EDC4606A6A6
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=I+jDONWu;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=M1G+d7xC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA53F112259;
	Wed, 16 Dec 2026 07:17:51 +0000 (UTC)
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com
 [148.163.154.28])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 74A84112259
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:17:36 +0000 (UTC)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
 by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG6rBjr2848381; Wed, 16 Dec 2026 01:17:26 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=M7IGeyqH1BALiBuvHzaqekD/jy6W3MZLxy6mCqpGO
 Rs=; b=I+jDONWuHkdLbN6gqQch38jRzYoGFNIea+DJEph0I5qlllnkbUEaqbSF/
 DqJT7J6ckjYUZdAUqdwzAv7R9rS3oCUoCagsugAEMvCl1/q3NQxbdoPQZxll7Vh5
 UNmB5sDpCEQkHXRyLX0SSHBRc4AV9TOCeVOtB9+Z+iT+rM6ghHxJuvFwJqGH77Q2
 7MfkAL0SKxVSSmHNXE6YVsLL9j3HHa/BHVmsxqR/rVuQIzrgpO8lInyFXFPzu5fJ
 Ngm6YuMF7JVsWSnueG5dQutQN7hzOp6paMQBQp1iOqv/HDzjcR/T3TZLPZxaUn69
 xLjoZWmN3oF6KgBK91/WjRFlmTAug==
Received: from cy3pr05cu001.outbound.protection.outlook.com
 (mail-westcentralusazon11013043.outbound.protection.outlook.com
 [40.93.201.43])
 by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jkgqu1pth-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 01:17:26 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YM78ug1n2bGNrPzYSiJVh/Ns3PxQ3ZlulikRQEXt5d8NDnBU7CbMojCHlCyW2TI/f4SPdoji6yPyY70Wr39yLVIaX9XRmtZc59aAmf3zkEVuwR6FrJ962nDTnKDIsD/51IKXFGw0W3BZKAQmdGQQLhnItyzV3Qq/PjY2bsF3LFqRMfBtOqmB3eb9EgnljLN9fZJxovXby/H+H4wzLt8EtRQSIvdP0d9u8lKJ9FgJts3MhSw1tt+pu3i5SBjQFYmNS+cPbf7zrTlXatFeqpIQJRP+tm289fXcnmrY1txK2vFOMjUPBNLZtQTLEH2/1kdJnqjhWNUIP97szXPc5XJzDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M7IGeyqH1BALiBuvHzaqekD/jy6W3MZLxy6mCqpGORs=;
 b=bOR01VCce/0hFWXIvqyVjMdKh+hYiGm3BL0H6wBnXtwrx5xlzTkG+mtftk8qdjpkzRP8JFO1NWH7zBa7PPBF8bc2WHMePqcCgQmZo3M7ciJMgVYdoePbnIAP8XiFLiufpOiq3AsnzzzJ28ZP5E+q65G0X/FqzgDxXzzWCzl3sB5Cn/9s0XVTJgzcLHyHf0LnH3+NHcKouee4mAKKTywWFYMhd1wsLTu3DkSZoIZZ8vYSpusNF3myiUBMrmDtYV+Uars3n9M+UMCLL42l08Mi7HNF5TdPexR3qE3MhhDFkbkmMWksw/JM67+NZiyuhAIyOoc9A++wORIhAcJv37Hd3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=phytec.de smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M7IGeyqH1BALiBuvHzaqekD/jy6W3MZLxy6mCqpGORs=;
 b=M1G+d7xCommAgItCvp0d+qLbT+AKqp9CYeyzHxrkBdACTBhHR4t0iaemSE+GB6XO66LoZDw2SqfPiG/rU1uEjxquprqUqQ0SUJcRntJQQiSnQaFhCsi/7ly1YaZT1o3kGeaGzvbLqHqx51Yfr8ZPO75Bdwli20d14VXjGHm1NHI=
Received: from BN9PR03CA0801.namprd03.prod.outlook.com (2603:10b6:408:13f::26)
 by CH3PR10MB7701.namprd10.prod.outlook.com (2603:10b6:610:1a9::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 07:17:22 +0000
Received: from MN1PEPF00079400.namprd05.prod.outlook.com
 (2603:10b6:408:13f:cafe::76) by BN9PR03CA0801.outlook.office365.com
 (2603:10b6:408:13f::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 07:17:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 MN1PEPF00079400.mail.protection.outlook.com (10.167.249.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 07:17:22 +0000
Received: from DLEE212.ent.ti.com (157.170.170.114) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 01:17:03 -0600
Received: from DLEE203.ent.ti.com (157.170.170.78) by DLEE212.ent.ti.com
 (157.170.170.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 01:17:03 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 16 Dec 2026 01:17:03 -0600
Received: from localhost (mz02jj9v.dhcp.ti.com [128.247.75.230])
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BG7H3LC4011576;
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
Subject: [PATCH v3 06/10] drm/bridge: sii902x: Convert to DRM_BRIDGE_OP_HDMI
Date: Wed, 16 Dec 2026 01:15:50 -0600
Message-ID: <20261216071555.3538537-7-sen@ti.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216071555.3538537-1-sen@ti.com>
References: <20261216071555.3538537-1-sen@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN1PEPF00079400:EE_|CH3PR10MB7701:EE_
X-MS-Office365-Filtering-Correlation-Id: adf1ed75-6178-4cd2-9a2b-08df5b44a0b7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|376014|1800799024|7416014|56012099006|261009223327099003|261009220027099003|261009221727099003|261009223027099003|261009221227099003|18002099003|22082099003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|261022115727099003|261021121427099003|261102123227099003|261022105027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: yw3A1U4lBW9mff63Wz4EMAQDZrdGHQwtNMyP5bzWiFuNdDm4iBOZxBb4+NY82LGt/EJVAMT3LzVJhX0zEjCcSoirLH//BVgPMFc+8u/at/fGoWQtEATril1jE4JriQXeiqe6UiM/bqSu4NXkg+WJmlAv2W4xxmFe75J0DUaHzR/i5cTlf5gLOUJwDHI1CF4u3ytcG7AUPx9L1nrIyzNKE3lezEoFQ/hst4ZeeGoqU7MkoFnwE1WI+g74H9PvUJgYtcxajZAyXiFyyqeQ0LqOwDpdLtpXRfogJMtiGwK6rSENh87lF7r6eAaH7FzT1mo4z4ohfFflR4DH+ovk1dxKWjmArXVzCZOMEjuc/P4Y62fBFDuxDymQm+YEi33Iz8+XvQ2NoLWDrdRvxEyHiX/SbLD1IcWI7HoFtA9MYLVPycxFmXhLSAJWleITzyS6J81lvpLbI65BBoR4Ftlu2O606mckm6kr/jQGAx/3lYRfXBrgyAvLWKlbMm4jN6Vm7xJ/lkaI9mGTMnb3/5T7aasinm7+yipv79TKVDJzryZ9f97Pr1jtVMUKABB95NSiOLoPK7JuXE9/NORDyYSZcCAzEWAo8Dtb38UXPSfbLttqxbhHuUVp6TJzum5I5ZhRd3Rq53Vb8QABOjhZucXJ9IaeDe8OlP9C1dWArZ1fwUzMm6syBc1g3AoC08M/DxqLpWtdZMjJEv69+CZPORzum8ukrA==
X-Forefront-Antispam-Report: CIP:198.47.23.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:lewvzet200.ext.ti.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(376014)(1800799024)(7416014)(56012099006)(261009223327099003)(261009220027099003)(261009221727099003)(261009223027099003)(261009221227099003)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(261022115727099003)(261021121427099003)(261102123227099003)(261022105027099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: XFAV2swX3RZowy5dZID9ugmWhiY5hMrPl7MWZA9m00kmJs6M+/gIbU2hM8DZR+nQmWHT6p/+7bvCxyrQRa01Xjv0yQI/PK6ZKqbHN1Cr/tA6DCX/+6eNEavsZOZYVL3hDwMOGodD0Y0JQjJHS9JSMK2meh4PEcFYpbUedOk2fEZMLRBnRWBLZbRjTZrFQepzd/C87yy7LS5LqO2TQ7JLNY1fz9TL208ZJUF72t6ADam6nv1RKnDa7PPRdRnA/phWxcFBdSZCEWAdp7IEHcVe5Qqd2O+Shno1bzHPRAOt10ZRlsk+wlT9jTiV/IMUmY3gSgDeXNYpe+Wk8BhOwLsmHt/s/qCsbemiSmTs1ILkBJpvfYqRxK7yDCFgimMrFFtu4zBJ9Hl0AWkwN9tt0GEJpEza938AJPgAqyNxs7Q5/jYwIKDpu25k3tTvf2G4/cSY
X-Exchange-RoutingPolicyChecked: HVcgyCWc/biPJhV3Yh6RpEHZL0oiY+CibFX2KLqSnL5IE6fHbaOabsE7q4pMYJHSnXdIOd//FD6NO+5ADhU6od+QxlCtjX+gNcYiROcEKv3EIeL4i0ebPK4xO2UqccjCQEK2MGQmwdmDoaS71xD1DEohTKkFCCUHgvKep+q3JJrLn/ltZA/5XRqSylyPCLKmctAf4p1N15TgmiKFAtDq6ywvzRHp6KCjzV5elpJubwh6KFvBCghB7y4lmsX+Ou1idEPjZGOWYcsEXINbSOdQq0T8iiwwaLA00DMUX6LU3P7STczJ/Z70aBpmpXJcasIoRsKx70rsVn8qLGJo8Qfr4Q==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 07:17:22.1054 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: adf1ed75-6178-4cd2-9a2b-08df5b44a0b7
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.23.194];
 Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: MN1PEPF00079400.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB7701
X-Proofpoint-GUID: 60d_euhI_PCHwXILw8E0GHiVvww4SNIK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfX2qGID8SXliIa
 sf/gV1nn4Lp2Dj4To7pamd5rBOc7mUvUmkRYZ3f1p++3WJ7Bo1YXbz4FVXgt7mqKp+aIicu8qwU
 mqufvA9AAwgC0yd6wTev2i1MY3H34SE4jkJpeiQQDJOC9kNUPJp5IuixW17GGOVzAOHTuvX5LUu
 y68DnEIpEric4hJR2rLApFjMhRcCcKBekoHr/ujabzL89KVooAQcx9zLFS1OzHiS3Bf07FGZU9u
 4t1BMsnS2Ct8w/fHxg+Iuy2ksI8FvF2meJzmmHi5qdOpEPs4vcZai152b8cqd5BRnMXC9Ho7jMn
 SnG38RrJ2dutqYua05xEIsS+d3fXbYzjY2+klCkpGDaBwtDiN3h5pFk+Z52rE7SSf9U88YPtjmx
 UMBPADvMG/NLvEiNW/neqcCjr1B9DG8k45QKYQ1JDqEX89BzgnHttCnzwLZqd/IyTo8vU2Zd1kj
 zOfVQ26nlSJje7GiIow==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfX7JuEuVEOs/Vo
 t1GOT2Nhg4JNRh+aF2NHVKZnO43Pu8LbjF3X6HcxCEJcE5gQYzlrFUzjiea2Sg+C2J7StrH+Rdn
 iRLUan1/6Ts62scLqNsV++yBo+nAYZI=
X-Proofpoint-ORIG-GUID: 60d_euhI_PCHwXILw8E0GHiVvww4SNIK
X-Authority-Analysis: v=2.4 cv=e9GT2qp/ c=1 sm=1 tr=0 ts=6b223b06 cx=c_pps
 a=XNh4DmHdy4Cg7KTw7bneTw==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=sozttTNsAAAA:8 a=Nf3oyJ48Z7V--2qEAFkA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 suspectscore=0 impostorscore=0 priorityscore=1501 adultscore=0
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

When the display driver attaches the bridge with
DRM_BRIDGE_ATTACH_NO_CONNECTOR, the bridge still builds the AVI
InfoFrame reports the ELD from its own struct, which is currently empty.
The AVI InfoFrame ignores the sink's EDID, and ALSA gets an empty ELD.

Therefore use DRM_BRIDGE_OP_HDMI, and DRM_BRIDGE_OP_HDMI_AUDIO when audio
is described in dt, so that the bridge connector builds the InfoFrams from
its own state and registers the audio codec with the sink's ELD.

This patch adds the required callbacks for DRM_BRIDGE_OP_HDMI/AUDIO,
namely:

- hdmi_tmds_char_rate_valid
- AVI, HDMI and Audio InfoFrame write and clear
- hdmi_audio startup, prepare, shutdown and mute_stream

As well as the bridge vendor/product strings, and the Kconfig selects for
the helper.

Signed-off-by: Sen Wang <sen@ti.com>
---
 drivers/gpu/drm/bridge/Kconfig   |   2 +
 drivers/gpu/drm/bridge/sii902x.c | 247 +++++++++++++++++++++++++++++--
 2 files changed, 233 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/bridge/Kconfig b/drivers/gpu/drm/bridge/Kconfig
index c7da6b02d7b6..76dbabccbcd1 100644
--- a/drivers/gpu/drm/bridge/Kconfig
+++ b/drivers/gpu/drm/bridge/Kconfig
@@ -321,6 +321,8 @@ config DRM_SIL_SII8620
 config DRM_SII902X
 	tristate "Silicon Image sii902x RGB/HDMI bridge"
 	depends on OF
+	select DRM_DISPLAY_HDMI_STATE_HELPER
+	select DRM_DISPLAY_HELPER
 	select DRM_KMS_HELPER
 	select REGMAP_I2C
 	select I2C_MUX
diff --git a/drivers/gpu/drm/bridge/sii902x.c b/drivers/gpu/drm/bridge/sii902x.c
index 440539dfd0ea..3e793274d0a7 100644
--- a/drivers/gpu/drm/bridge/sii902x.c
+++ b/drivers/gpu/drm/bridge/sii902x.c
@@ -21,6 +21,7 @@
 #include <linux/regulator/consumer.h>
 #include <linux/clk.h>
 
+#include <drm/display/drm_hdmi_state_helper.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_bridge.h>
 #include <drm/drm_drv.h>
@@ -396,6 +397,10 @@ static void sii902x_set_video_mode(struct sii902x *sii902x,
 	if (ret)
 		goto out;
 
+	/* The HDMI connector helpers write the infoframes for the bridge connector */
+	if (!sii902x->connector.dev)
+		goto out;
+
 	ret = drm_hdmi_avi_infoframe_from_display_mode(&frame,
 						       &sii902x->connector, adj);
 	if (ret < 0) {
@@ -444,6 +449,9 @@ static void sii902x_bridge_atomic_enable(struct drm_bridge *bridge,
 
 	sii902x_set_video_mode(sii902x, &crtc_state->adjusted_mode);
 
+	if (connector->hdmi.funcs)
+		drm_atomic_helper_connector_hdmi_update_infoframes(connector, state);
+
 	mutex_lock(&sii902x->mutex);
 
 	regmap_update_bits(sii902x->regmap, SII902X_SYS_CTRL_DATA,
@@ -464,9 +472,16 @@ static int sii902x_bridge_attach(struct drm_bridge *bridge,
 	struct drm_device *drm = bridge->dev;
 	int ret;
 
-	if (flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR)
+	if (flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR) {
+		/* The bridge connector registers its own HDMI codec */
+		if (!IS_ERR_OR_NULL(sii902x->audio.pdev)) {
+			platform_device_unregister(sii902x->audio.pdev);
+			sii902x->audio.pdev = NULL;
+		}
+
 		return drm_bridge_attach(encoder, sii902x->bridge.next_bridge,
 					 bridge, flags);
+	}
 
 	drm_connector_helper_add(&sii902x->connector,
 				 &sii902x_connector_helper_funcs);
@@ -583,20 +598,6 @@ sii902x_bridge_mode_valid(struct drm_bridge *bridge,
 	return MODE_OK;
 }
 
-static const struct drm_bridge_funcs sii902x_bridge_funcs = {
-	.attach = sii902x_bridge_attach,
-	.atomic_disable = sii902x_bridge_atomic_disable,
-	.atomic_enable = sii902x_bridge_atomic_enable,
-	.detect = sii902x_bridge_detect,
-	.edid_read = sii902x_bridge_edid_read,
-	.atomic_create_state = drm_atomic_helper_bridge_create_state,
-	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
-	.atomic_destroy_state = drm_atomic_helper_bridge_destroy_state,
-	.atomic_get_input_bus_fmts = sii902x_bridge_atomic_get_input_bus_fmts,
-	.atomic_check = sii902x_bridge_atomic_check,
-	.mode_valid = sii902x_bridge_mode_valid,
-};
-
 static int sii902x_mute(struct sii902x *sii902x, bool mute)
 {
 	struct device *dev = &sii902x->i2c->dev;
@@ -966,6 +967,10 @@ static int sii902x_audio_codec_init(struct sii902x *sii902x,
 		return PTR_ERR(sii902x->audio.mclk);
 	}
 
+	sii902x->bridge.hdmi_audio_dev = dev;
+	sii902x->bridge.hdmi_audio_max_i2s_playback_channels = 2 * num_lanes;
+	sii902x->bridge.hdmi_audio_dai_port = SII902X_AUDIO_PORT_INDEX;
+
 	sii902x->audio.pdev = platform_device_register_data(
 		dev, HDMI_CODEC_DRV_NAME, PLATFORM_DEVID_AUTO,
 		&codec_data, sizeof(codec_data));
@@ -973,6 +978,209 @@ static int sii902x_audio_codec_init(struct sii902x *sii902x,
 	return PTR_ERR_OR_ZERO(sii902x->audio.pdev);
 }
 
+static enum drm_mode_status
+sii902x_bridge_hdmi_tmds_char_rate_valid(const struct drm_bridge *bridge,
+					 const struct drm_display_mode *mode,
+					 unsigned long long tmds_rate)
+{
+	if (tmds_rate < SII902X_MIN_PIXEL_CLOCK_KHZ * 1000ULL)
+		return MODE_CLOCK_LOW;
+
+	if (tmds_rate > SII902X_MAX_PIXEL_CLOCK_KHZ * 1000ULL)
+		return MODE_CLOCK_HIGH;
+
+	return MODE_OK;
+}
+
+static int sii902x_bridge_hdmi_write_avi_infoframe(struct drm_bridge *bridge,
+						   const u8 *buffer, size_t len)
+{
+	struct sii902x *sii902x = bridge_to_sii902x(bridge);
+
+	/* Do not send the infoframe header, but keep the CRC field. */
+	mutex_lock(&sii902x->mutex);
+	regmap_bulk_write(sii902x->regmap, SII902X_TPI_AVI_INFOFRAME,
+			  buffer + HDMI_INFOFRAME_HEADER_SIZE - 1,
+			  min_t(size_t, len - HDMI_INFOFRAME_HEADER_SIZE + 1,
+				HDMI_AVI_INFOFRAME_SIZE + 1));
+	mutex_unlock(&sii902x->mutex);
+
+	return 0;
+}
+
+static int sii902x_bridge_hdmi_clear_avi_infoframe(struct drm_bridge *bridge)
+{
+	struct sii902x *sii902x = bridge_to_sii902x(bridge);
+	u8 buf[HDMI_AVI_INFOFRAME_SIZE + 1] = { 0 };
+
+	mutex_lock(&sii902x->mutex);
+	regmap_bulk_write(sii902x->regmap, SII902X_TPI_AVI_INFOFRAME,
+			  buf, sizeof(buf));
+	mutex_unlock(&sii902x->mutex);
+
+	return 0;
+}
+
+static int sii902x_bridge_hdmi_write_audio_infoframe(struct drm_bridge *bridge,
+						     const u8 *buffer,
+						     size_t len)
+{
+	struct sii902x *sii902x = bridge_to_sii902x(bridge);
+
+	mutex_lock(&sii902x->mutex);
+	regmap_bulk_write(sii902x->regmap, SII902X_TPI_MISC_INFOFRAME_BASE,
+			  buffer, min_t(size_t, len,
+					SII902X_TPI_MISC_INFOFRAME_SIZE));
+	mutex_unlock(&sii902x->mutex);
+
+	return 0;
+}
+
+static int sii902x_bridge_hdmi_clear_audio_infoframe(struct drm_bridge *bridge)
+{
+	struct sii902x *sii902x = bridge_to_sii902x(bridge);
+	u8 buf[SII902X_TPI_MISC_INFOFRAME_SIZE] = { 0 };
+
+	mutex_lock(&sii902x->mutex);
+	regmap_bulk_write(sii902x->regmap, SII902X_TPI_MISC_INFOFRAME_BASE,
+			  buf, sizeof(buf));
+	mutex_unlock(&sii902x->mutex);
+
+	return 0;
+}
+
+/* The audio infoframe uses the only misc infoframe buffer, so no HDMI VSIF */
+static int sii902x_bridge_hdmi_write_hdmi_infoframe(struct drm_bridge *bridge,
+						    const u8 *buffer,
+						    size_t len)
+{
+	return 0;
+}
+
+static int sii902x_bridge_hdmi_clear_hdmi_infoframe(struct drm_bridge *bridge)
+{
+	return 0;
+}
+
+static int sii902x_hdmi_audio_startup(struct drm_bridge *bridge,
+				      struct drm_connector *connector)
+{
+	struct sii902x *sii902x = bridge_to_sii902x(bridge);
+	int i, ret;
+
+	ret = clk_prepare_enable(sii902x->audio.mclk);
+	if (ret) {
+		dev_err(&sii902x->i2c->dev, "Enabling mclk failed: %d\n", ret);
+		return ret;
+	}
+
+	mutex_lock(&sii902x->mutex);
+
+	for (i = 0; i < ARRAY_SIZE(sii902x->audio.i2s_fifo_sequence) &&
+	     sii902x->audio.i2s_fifo_sequence[i]; i++)
+		regmap_write(sii902x->regmap,
+			     SII902X_TPI_I2S_ENABLE_MAPPING_REG,
+			     sii902x->audio.i2s_fifo_sequence[i]);
+
+	sii902x_audio_decode_l0(sii902x);
+
+	mutex_unlock(&sii902x->mutex);
+
+	return 0;
+}
+
+static int sii902x_hdmi_audio_prepare(struct drm_bridge *bridge,
+				      struct drm_connector *connector,
+				      struct hdmi_codec_daifmt *fmt,
+				      struct hdmi_codec_params *hparms)
+{
+	struct sii902x *sii902x = bridge_to_sii902x(bridge);
+	u8 i2s_config_reg, config_byte2_reg, config_byte3_reg;
+	unsigned long mclk_rate;
+	int ret;
+
+	ret = sii902x_audio_get_config(&sii902x->i2c->dev, fmt, hparms,
+				       &i2s_config_reg, &config_byte2_reg,
+				       &config_byte3_reg);
+	if (ret)
+		return ret;
+
+	if (sii902x->audio.mclk) {
+		mclk_rate = clk_get_rate(sii902x->audio.mclk);
+		sii902x_select_mclk_div(&i2s_config_reg, hparms->sample_rate,
+					mclk_rate);
+	}
+
+	mutex_lock(&sii902x->mutex);
+
+	regmap_write(sii902x->regmap, SII902X_TPI_AUDIO_CONFIG_BYTE2_REG,
+		     config_byte2_reg);
+	regmap_write(sii902x->regmap, SII902X_TPI_I2S_INPUT_CONFIG_REG,
+		     i2s_config_reg);
+	regmap_write(sii902x->regmap, SII902X_TPI_AUDIO_CONFIG_BYTE3_REG,
+		     config_byte3_reg);
+	regmap_bulk_write(sii902x->regmap, SII902X_TPI_I2S_STRM_HDR_BASE,
+			  hparms->iec.status,
+			  min((size_t)SII902X_TPI_I2S_STRM_HDR_SIZE,
+			      sizeof(hparms->iec.status)));
+
+	mutex_unlock(&sii902x->mutex);
+
+	return drm_atomic_helper_connector_hdmi_update_audio_infoframe(connector,
+								       &hparms->cea);
+}
+
+static void sii902x_hdmi_audio_shutdown(struct drm_bridge *bridge,
+					struct drm_connector *connector)
+{
+	struct sii902x *sii902x = bridge_to_sii902x(bridge);
+
+	mutex_lock(&sii902x->mutex);
+	regmap_write(sii902x->regmap, SII902X_TPI_AUDIO_CONFIG_BYTE2_REG,
+		     SII902X_TPI_AUDIO_INTERFACE_DISABLE);
+	mutex_unlock(&sii902x->mutex);
+
+	clk_disable_unprepare(sii902x->audio.mclk);
+}
+
+static int sii902x_hdmi_audio_mute_stream(struct drm_bridge *bridge,
+					  struct drm_connector *connector,
+					  bool enable, int direction)
+{
+	struct sii902x *sii902x = bridge_to_sii902x(bridge);
+
+	mutex_lock(&sii902x->mutex);
+	sii902x_mute(sii902x, enable);
+	mutex_unlock(&sii902x->mutex);
+
+	return 0;
+}
+
+static const struct drm_bridge_funcs sii902x_bridge_funcs = {
+	.attach = sii902x_bridge_attach,
+	.atomic_disable = sii902x_bridge_atomic_disable,
+	.atomic_enable = sii902x_bridge_atomic_enable,
+	.detect = sii902x_bridge_detect,
+	.edid_read = sii902x_bridge_edid_read,
+	.atomic_create_state = drm_atomic_helper_bridge_create_state,
+	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
+	.atomic_destroy_state = drm_atomic_helper_bridge_destroy_state,
+	.atomic_get_input_bus_fmts = sii902x_bridge_atomic_get_input_bus_fmts,
+	.atomic_check = sii902x_bridge_atomic_check,
+	.mode_valid = sii902x_bridge_mode_valid,
+	.hdmi_tmds_char_rate_valid = sii902x_bridge_hdmi_tmds_char_rate_valid,
+	.hdmi_write_avi_infoframe = sii902x_bridge_hdmi_write_avi_infoframe,
+	.hdmi_clear_avi_infoframe = sii902x_bridge_hdmi_clear_avi_infoframe,
+	.hdmi_write_hdmi_infoframe = sii902x_bridge_hdmi_write_hdmi_infoframe,
+	.hdmi_clear_hdmi_infoframe = sii902x_bridge_hdmi_clear_hdmi_infoframe,
+	.hdmi_write_audio_infoframe = sii902x_bridge_hdmi_write_audio_infoframe,
+	.hdmi_clear_audio_infoframe = sii902x_bridge_hdmi_clear_audio_infoframe,
+	.hdmi_audio_startup = sii902x_hdmi_audio_startup,
+	.hdmi_audio_prepare = sii902x_hdmi_audio_prepare,
+	.hdmi_audio_shutdown = sii902x_hdmi_audio_shutdown,
+	.hdmi_audio_mute_stream = sii902x_hdmi_audio_mute_stream,
+};
+
 static const struct regmap_range sii902x_volatile_ranges[] = {
 	{ .range_min = 0, .range_max = 0xff },
 };
@@ -1220,8 +1428,15 @@ static int sii902x_init(struct sii902x *sii902x)
 
 	sii902x->bridge.of_node = dev->of_node;
 	sii902x->bridge.timings = &default_sii902x_timings;
-	sii902x->bridge.ops = DRM_BRIDGE_OP_DETECT | DRM_BRIDGE_OP_EDID;
+	sii902x->bridge.ops = DRM_BRIDGE_OP_DETECT | DRM_BRIDGE_OP_EDID |
+			      DRM_BRIDGE_OP_HDMI;
+	if (sii902x->bridge.hdmi_audio_max_i2s_playback_channels)
+		sii902x->bridge.ops |= DRM_BRIDGE_OP_HDMI_AUDIO;
 	sii902x->bridge.type = DRM_MODE_CONNECTOR_HDMIA;
+	sii902x->bridge.vendor = "SiI";
+	sii902x->bridge.product = "SiI9022";
+	sii902x->bridge.max_bpc = 8;
+	sii902x->bridge.supported_formats = BIT(HDMI_COLORSPACE_RGB);
 
 	if (sii902x->i2c->irq > 0)
 		sii902x->bridge.ops |= DRM_BRIDGE_OP_HPD;
-- 
2.43.0

