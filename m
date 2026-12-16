Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B832F606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=qdMOkmNr;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=DL34s8cm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 222EC112457;
	Wed, 16 Dec 2026 07:18:13 +0000 (UTC)
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CED241122F9
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:17:54 +0000 (UTC)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
 by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BG6rEvB3233141;
 Wed, 16 Dec 2026 01:17:47 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=proofpoint-05-2026; bh=tcdmLIHZKg15+
 Z9WHLlL3C3RZPQ7n1QfZfKIMi01FdE=; b=qdMOkmNrDCaqURf9UMHBYvCTySyOW
 1FWD2RnN0G7zjiNvbbWwh8DH3bP67WuDBDLKqVodiMl/4drLmHsf6Dl8rkl1jfBz
 F7b5ACIqgYwXGzOMnZCSdOs/XeI5kjGb/xm10rjYvk8dDBZuj8gKB4SSKl7hrOct
 fE1KrR/BcTl5Af4V7tZzNkVRUJF0QS5uL+h9DCQLcM3YHnXd42Thtp+7zHzkVXZZ
 6L7cX8/Kzc2bOppcPNuoX934ANuaRDRoBllUKG2HMv7niADJPkqVvcwkEjhDyJ/g
 qeVwuGqpstwn332+bOWNsb1MByfCCuLOIfl8L71JwNiyvKTv3CBqSAqrA==
Received: from ph0pr06cu001.outbound.protection.outlook.com
 (mail-westus3azon11011040.outbound.protection.outlook.com [40.107.208.40])
 by m0380145.ppops.net (PPS) with ESMTPS id 4jkgq1hqjv-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 01:17:47 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m5imcuCpzPrmBlWZP/mcIvTkSUO0S5DlYiwb85g/1TvcN1rreaVLLNjWfeknvpqjuhZbylpaqcXuDEWu1tzfustaTMJ0Bx7PKUFvD2r9EIioEIRiEwQDzL0d3809mQxGdnDI6ar+FfnXUzHuOxR3g07LX+2QhSv/6i9YNVEZtE7ueoQnuYzMLzpQY8NXYX98aNoL6CIFxKS8L+HX2q0uBxAASC/hOoo/CD+IUokpjy4Eg948BycHVF0vO2RnE9b6XK22lDPbKPxF33rgzTcyY1ldHPH6A/L25kUChdN+TAxiA64Z2iV7TGkNoFCYbM+PCVjI+AKn4GMdHP+PZCyUVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tcdmLIHZKg15+Z9WHLlL3C3RZPQ7n1QfZfKIMi01FdE=;
 b=BOLFxsUkhGesWuUR1v0xWZlndOPYTj0VXff4IOyIp3jootQuGiX4SCowLrbM8zfYK649nrStEqmQ3GxPd608cVYGqSfp5b8WFVfy9d8di2bYvQYGwVF+ZP9GvYq1gE3l6hWhZmelywn27k+3CsVtNVxCRGX0wXdWvLzN09TOo8fc43NZ6cUBFDEkFQwg+TsHByhaa/955TDeSm0Yg+VuVJ8t7BVOz/g/D642xnnu4odFUs2kSyC0ZqPoXXEIjNt7pG2q0nB166hPfBMnhofRI/cnOm/Bhto2YpkZG1txs4cgRd16W7Dm276/D5yqpsw9ch8yF4jRzt9RjJvu5MUuHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=phytec.de smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tcdmLIHZKg15+Z9WHLlL3C3RZPQ7n1QfZfKIMi01FdE=;
 b=DL34s8cmnXxDysiN6aT9291nmCTbLiv4ddHgJl9kKpYsua5jWgrGkYNTsFHJVULT01QP3+Bl2qSxz9okNPvDSEMnwOlTBarfd/zzj9Crz71QLrfhel1ILeUuO10E22naOfN/U8LhF8N3qDyvUgKlnwmjNLBooISRIiBKI4EyzJA=
Received: from MN2PR04CA0010.namprd04.prod.outlook.com (2603:10b6:208:d4::17)
 by IA1PR10MB7516.namprd10.prod.outlook.com (2603:10b6:208:44f::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Wed, 16 Dec
 2026 07:17:42 +0000
Received: from IA0PEPF00000038.namprd03.prod.outlook.com
 (2603:10b6:208:d4:cafe::35) by MN2PR04CA0010.outlook.office365.com
 (2603:10b6:208:d4::17) with Microsoft SMTP Server (version=TLS1_3,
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
 IA0PEPF00000038.mail.protection.outlook.com (10.167.249.69) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 07:17:40 +0000
Received: from DFLE206.ent.ti.com (10.64.6.64) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 01:17:03 -0600
Received: from DFLE210.ent.ti.com (10.64.6.68) by DFLE206.ent.ti.com
 (10.64.6.64) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 01:17:03 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE210.ent.ti.com
 (10.64.6.68) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 16 Dec 2026 01:17:03 -0600
Received: from localhost (mz02jj9v.dhcp.ti.com [128.247.75.230])
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BG7H2hO4011542;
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
Subject: [PATCH v3 00/10] drm/bridge: sii902x: Add HDMI helpers and power
 management
Date: Wed, 16 Dec 2026 01:15:44 -0600
Message-ID: <20261216071555.3538537-1-sen@ti.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF00000038:EE_|IA1PR10MB7516:EE_
X-MS-Office365-Filtering-Correlation-Id: f691f1c5-a411-4286-7379-08df5b44abd3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|7416014|376014|82310400026|18002099003|10067099003|261021121427099003|261021123027099003|261022113327099003|261022105027099003|261009221727099003|261009221227099003|261009220027099003|261009223327099003|261022075727099003|261009223027099003|261026140227099003|261028144727099003|261102123227099003|6133799003|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info: /BRPrB1GafZkbHF4MeRki2CGfrACN2jnZU/nRq4ykVi/s2Gt1jCeV9RZi82an/A6EEvQV3oo4i5l1uDljOzybdc6dkBP7fCynugJnuhhf90ABnr7bWhRUCjUH7lTYbvTqSqfL+IfvzQw1L/bfn4ulSEN626kM1//YfSoGrLz42Lpzk+WlC2b42oWmmejK4PhaO6KzNAk1KVACri1dYnjvZK+tX6jMEHLlQoPwng3qK2WQWfPXXnuDahhuR3MqwYCWMMY8k3FTzDPmn5YJBr7ABUKk4hEmEd/L/1Xeixb8ZWJLP3e87fIjzSl5OhXrwapKBohwGSaymA+8Z3OZOM4GFTLtJFi2gaJIQZSJCIdDDwGU6uBfD1/T+qOaDHkb/sQ6EqdGWMIHe475XYeWDDn2DBeB78hXtGKoy0B1CM3486nMh2m0G4vC/8dydRlW7SRDKNjiRqjrSO1WE3gIhZbfh2MYRywteyaE72MGCCKfLo6/VXyHqCqcmkc+ut6lsmgPVwTZ4wfCJ7aT6ZohuFqJRfXh0+rtd+am0UBHcbuNPv4hgxsSUMiIsE4myInwISnCxlQVmr2hVou5vZRYkehjko7EE67uimBpJynrhsvYmqnMhJGMceRug1SVvSieCZPO2LCnCIBfvYA5H6EhvFbGQ==
X-Forefront-Antispam-Report: CIP:198.47.21.195; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet201.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(7416014)(376014)(82310400026)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261022113327099003)(261022105027099003)(261009221727099003)(261009221227099003)(261009220027099003)(261009223327099003)(261022075727099003)(261009223027099003)(261026140227099003)(261028144727099003)(261102123227099003)(6133799003)(56012099006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Wbs56xiZj6aC9YdK7g5dVPKYfJ5ZeCPlipymLprG0kSvCD6ATI2z3o76Bdod3dCJueYQWYx1ZRZjwkt2AbGEQZnuuaGXB/1wS8blGmvjBtfUakoqVuymYETlx99b2oDVWMt478tV/x1OAtzHG/tAP8fgpCzoLkssHtSuhNC52clet/HTNZiCDontkpeqx2+EnKkcg48u5D8IeSiZH47bPkRpZzyom0wI79hS+/kfBHCQlKYJi6WWMG5WeeGUZ3WYGP+jyg9dz3V1FMnoXEXjEzWEZf/MosxBumTHa5R3oWu0385vYf3/YZMF8OMYSFodNxbO7b+3BPFuGof0iDraTc+c90/HmXngNr/buucQYypFBfx9SlZSPBuNd5aKszOD9EOTRW+f98aDwJczxcBoCVBt6kDMoOQNKSBiae9XDvymMbPQSJjfGRgDLqeGkQUg
X-Exchange-RoutingPolicyChecked: nmqD3Zwv6cTFqyLpxvK5rfdcRv0aB45hEqpwtsQEFBKdeJQN+9h5owE3Ubxl48qShNNxWugNDLW39QQab4+X23twxdfqrhY1R5GG2NUikZXVIWh3FWAtsIVY02rLN2zBXAyQe01lrXTcJy8pXJ9wkddNhQNGfXY4xEOqZ6v/lyVtd0dEkM/uYC/yE85QeTAQ82WUYY4UaD0MduZrHq2soZfPicC8rMikigEUfDH9TIyUH6ON57JslilCfF+FsPkgHAtxCMRdM+QuThos/g/e8v7uWxXHKZISybpWOaG184LAMex/67v9xpYlfeC60ngB7zHL2vVa6sVnjIrsgBunsw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 07:17:40.7333 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f691f1c5-a411-4286-7379-08df5b44abd3
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.195];
 Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000038.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB7516
X-Proofpoint-ORIG-GUID: jkFK84WVP0WU8oc9zLDxxdbUrvWM7xbb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfXxIGxkRc70BkU
 J+sLmCqcXn1j+SI0F5itqrUjkO4XSMCzWOyTaneoeKrpzq4kOb0Phj+7m24T2l59BVMVo+KtQms
 PRl+H8ZZiAizz94HdUW6VPSgFquYfDc=
X-Authority-Analysis: v=2.4 cv=W5GtxhWk c=1 sm=1 tr=0 ts=6b223b1b cx=c_pps
 a=SygfnsF0+onPdWEB+AKh+Q==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22
 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8 a=FClljh1oxXukOt96otYA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfX4a38xjZfyn8s
 jANOJk4TBFrOKNsn8O3ck7sRLf5Idnt6W33X96BbjLOuZdo9D65+IQjjkau28e+R42mVY+wPJPp
 C6xPHh1YAtDU7EzQCVetc8ExVZtu/UgvUaHP+7w1iooArOA8np7yntWEcxqjsp3ENK6Iu6R/KYv
 46xr/P41RNDOrlBsSRou4w9HLji+DVF8G2FwQ6kicZwVSJk/V41cLIVEgOFqTIJ8/v4pBf7LYA2
 LdiDGDOSgn7xag1RKcMErx8ye6kYyBP3judj+O94vjwsjx7beyTGa65g44VwQO92Ps/Js/qP9KK
 tx+QMAKcKsoOk6wdkcOR1YDoaN8Ui8R1eosovWW6EHnfteGMrviDl3YIzeQgA0OQRT20zOQjuXu
 cnV04pip6nvh1KAZ/TupGWnd+xbRaIWtPVSKLUGyPjYFL8IllKDiAFbY5USXj3roNafaB/bgOS9
 d11YTId1QXb+EADkBmg==
X-Proofpoint-GUID: jkFK84WVP0WU8oc9zLDxxdbUrvWM7xbb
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series converts the sii902x driver to the HDMI connector helpers,
adds system suspend and resume support, and puts the chip in its lowest
power state (D3 cold) while no sink is connected, with some prerequisites.

  Patch 1 is a minor bugfix found during development.

  Patch 2-5 is the preparation, to tidy up reset and hotplug events,
  as well as abstracting helpers and change video mode flow.

  Patch 6 converts the bridge to DRM_BRIDGE_OP_HDMI.

  Patch 7 and 8 implements the system suspend pm.

  Patch 9 implements hpd_enable and disable, so that patch 10 could
  implement and enable D3 power state which depends on it.

Tested on the SK-AM62x (tidss, bridge connector) with an HDMI monitor,
also with each patch triaged to ensure standalone functionality.

Changes in v3:
- Rework of the single suspend/resume patch into a series.
- Convert to the HDMI connector helpers first, so that the audio
  infoframe and the video mode are written again on the next enable
  instead of being saved and restored.
- Report hotplug only on a status change, which fixes the black screen
  seen after resumes.
- Implement hpd_enable and hpd_disable.
- Use D3 Cold while unplugged and in system sleep, as discussed in v2.
- Retry the TPI enable write after a reset.
- Link to v2: https://lore.kernel.org/all/20260401013758.4149091-1-sen@ti.com/

Changes in v2:
- Save and restore TPI mode and the interrupt enable on suspend and
  resume, reset the chip when TPI mode was lost, and restore the audio
  registers and mclk when audio was active.
- Link to v1: https://lore.kernel.org/all/20260211211018.149916-1-sen@ti.com/

Sen Wang (10):
  drm/bridge: sii902x: Fix input_fmts leak for an unsupported bus width
  drm/bridge: sii902x: Retry enabling TPI mode after reset
  drm/bridge: sii902x: Report each connection change once
  drm/bridge: sii902x: Extract helpers for power state, interrupts and audio
  drm/bridge: sii902x: Program the video mode from atomic_enable instead
  drm/bridge: sii902x: Convert to DRM_BRIDGE_OP_HDMI
  drm/bridge: sii902x: Adds initial system pm support
  drm/bridge: sii902x: Restore audio configuration on system resume
  drm/bridge: sii902x: Implement hpd_enable and hpd_disable
  drm/bridge: sii902x: Enter D3 while unplugged or in system sleep

 drivers/gpu/drm/bridge/Kconfig   |   2 +
 drivers/gpu/drm/bridge/sii902x.c | 911 +++++++++++++++++++++++++++----
 2 files changed, 797 insertions(+), 116 deletions(-)


base-commit: 851a478fa1ef6e63f5260d8fa6b228d9ca893952
-- 
2.56.1
