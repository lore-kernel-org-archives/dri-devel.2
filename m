Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E707606A684
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=CCyiQG/h;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=KIz3jmS1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B02F10EAC3;
	Wed,  2 Dec 2026 05:43:33 +0000 (UTC)
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com
 [148.163.154.28])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 02E0010EAC5
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 05:43:21 +0000 (UTC)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
 by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B22uh2t2309077; Tue, 1 Dec 2026 23:42:53 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=proofpoint-05-2026; bh=BM7TFG3BeucDQ
 Yjx5g0ZuTyjfacdI+w7iZ8I8N+str4=; b=CCyiQG/h+pqMoDb3vMmtaBSP9mhFM
 M0LzGmAa+Mmj65pAA5/We363AX8kXtRvPBpZxqse2a+jkBAYcDxHPY0GlQWdJxmu
 /EXOylhHfZ1MTjQJmIkQGNx0TbtPmpG/3DAeS0ThLhTPPKad2SWv8SK4UHNV6eY9
 6b/7HFigYQOVonKEuSJiMc+/r9kmxDCGWRmRgTaGL+33zQu1PWhPTO3TcxNnXXK8
 1m5109JFRq83tMtMxkDjFiEQynQp6ds5DTofyosf+PieZ/d8Hijm5MnugV5MK+p3
 qduFPpw/uOET0kmKh4IZgNcqNy5tKdAulUAjvrqgCssOibH7copwMoH+w==
Received: from bn8pr05cu002.outbound.protection.outlook.com
 (mail-eastus2azon11011029.outbound.protection.outlook.com [52.101.57.29])
 by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4ja2sjuagx-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 01 Dec 2026 23:42:53 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PgG+VJxSoxwnWOK/tiEJ+4UROsxu28YbnzZo3VvO9ntk/vGLdlHhKdozXZofTk9TnrNHo+UtUXXidUKIjTLUJi4U7riZ2QYWq+ZLmzY8hYgZiPW4QNgWn44SVWhQggWXDiKgOGIPwVTAcEr3fF9mcTh68KphllxVbaCTB4NNtUY3UfKc/hm9O+sNtYK62B2TaVPpWsnqoEavGyLh2+SpzNuvu8nKR6Yp0fE6i+QPJX7V/TxWnCbaHFbLU00emjnHHr8K7cz5zF4+f33SF+syfoAf4/2Z83Cx5JIH873PuNIbdGIhXtx7C1XIoQyV1Nd6RncdcAjIwHZr7NkvVHyMvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BM7TFG3BeucDQYjx5g0ZuTyjfacdI+w7iZ8I8N+str4=;
 b=l6F43DW7mPGHcKkX4982vsXKNqU4wrja17bsgXAoD1binQ4yzhdfjOCHfO3kaGQQ3CGgQR5Ef94fZlnNSxaUsui/I/EEoHJ8s3gFN6dot0JqDZYva9Uxe3oGGFWJOLTbDQsM0NJPcU6TtQcVrHnCbmERf67vFChbcBe/a+R/mC1jRkkRTdEu6dMjjmdP3LBCWUQcGCjfSV9tmws9L8+ukAlsgjd7WM/EHVVIiMECBdc51+7EQqg/4EXAiHXYyPXQDMaGrYWNrOBOqmBwszi96+XaPjg7pdKWxfEOJ7Mkog8Ghi647LJJuSOrKlOkxPepBTEEAdduGJD1liiDCLnAbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=bootlin.com smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BM7TFG3BeucDQYjx5g0ZuTyjfacdI+w7iZ8I8N+str4=;
 b=KIz3jmS1QgIis+ipeCoNt79iw5NcRSeKu1VlZfDJjjI3ff4IWd2ZBh1HqjhODALrsJnNMYefx7b2WeLcujRjI4GA9hRIjPHxETHgGipyRzrB1WNr8v6VfitSJtBl5jEjNRwSo9lYGQgV5yEzjWO4Kaoh1h1KoZBZwBht1K/qx4o=
Received: from BN9PR03CA0507.namprd03.prod.outlook.com (2603:10b6:408:130::32)
 by DS6PR10MB428640.namprd10.prod.outlook.com (2603:10b6:8:4b6::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 05:42:49 +0000
Received: from BN7PEPF00000093.namprd03.prod.outlook.com
 (2603:10b6:408:130:cafe::54) by BN9PR03CA0507.outlook.office365.com
 (2603:10b6:408:130::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Wed, 2
 Dec 2026 05:42:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BN7PEPF00000093.mail.protection.outlook.com (10.167.245.71) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 05:42:47 +0000
Received: from DLEE212.ent.ti.com (157.170.170.114) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 23:42:31 -0600
Received: from DLEE200.ent.ti.com (157.170.170.75) by DLEE212.ent.ti.com
 (157.170.170.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 23:42:31 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE200.ent.ti.com
 (157.170.170.75) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 23:42:31 -0600
Received: from uda0543015.dhcp.ti.com (uda0543015.dhcp.ti.com [10.24.50.243])
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id
 6B25gPQV726099; Tue, 1 Dec 2026 23:42:26 -0600
From: Abhash Kumar Jha <a-kumar2@ti.com>
To: <andrzej.hajda@intel.com>, <neil.armstrong@linaro.org>, <rfoss@kernel.org>,
 <mripard@kernel.org>, <tzimmermann@suse.de>, <airlied@gmail.com>,
 <simona@ffwll.ch>, <devarsht@ti.com>, <u-kumar1@ti.com>,
 <sjakhade@cadence.com>
CC: <linux-kernel@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <Laurent.pinchart@ideasonboard.com>, <jonas@kwiboo.se>,
 <jernej.skrabec@gmail.com>, <s-jain1@ti.com>, <y-d@ti.com>,
 <tomi.valkeinen@ideasonboard.com>, <benjamin.robin@bootlin.com>
Subject: [PATCH v5] drm/bridge: cdns-mhdp8546: Add suspend resume support to
 the bridge driver
Date: Wed, 2 Dec 2026 11:12:07 +0530
Message-ID: <20261202054207.4042368-1-a-kumar2@ti.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF00000093:EE_|DS6PR10MB428640:EE_
X-MS-Office365-Filtering-Correlation-Id: 917043ed-cf0c-4ef3-2bf0-08df503718e0
X-LD-Processed: e5b49634-450b-4709-8abb-1e2b19b982b7,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|376014|7416014|23010399003|82310400026|921020|10067099003|56012099006|261021123027099003|261028144727099003|261102123227099003|261021121427099003|261026121527099003|261021135927099003|261022105027099003|261022075727099003|261026140227099003|261009223027099003|18002099003|13003099007;
X-Microsoft-Antispam-Message-Info: jrgdo6qG14OxNzjEKfFN8tFVZoIv1FzU4jSoqxu37HjPAAi+Lbrb+5XYea/KLnSnrZAqawVBfSNDQ3C9u3QGatRNUSQWwyX5CtYY+EJmy8OsMLiy61Id4M+r/W0U3qsmX9dEpu6hVd68Z1O7RHQOYhHPHtLSB1QC87TBLvXthTdWJSnrb0oYJhg65Q8mM772z8XCL3zZ/GoCa3eU28xA0zIglCw9JOaYm0XcfuBx3K2eGA/h2p0EAfQL4P4dZlh0UzCGEamkxk2XwYknMSfkiy1+f4IWg7m4pKDXdxW2hHJhGdThttOgWfP9B+PNUegaeIzAgS3WGKGL/qmdM5ijsO/jeBv5DwApPKdaFjVTFoXFZ3U1+xpm/T4J/ANJRgcB9cykVpjJQreRm13/YXaHO93BXzdm+OXzY3k4i8mTUe/MqS2Pq0+0p2Zbvv4DLpn3khfFLTSJYerQ2kANtAkUEZpvfOglQG4vXQClXGXGn60NyRyi4VdMtEQ9mngNWi19tb/Z8ERfo6fglnkISx7XxMG3BHbZAkhKqnvpAKS3rObKHpkYNOBn/KdoY88G7wydMvubm0/05Va4XDkGU6v3hV/MX1Fa227qbAcUwL/JEgMMBenfwr+5AjRs1JEMA+3eZdmoM78g1wRJxKgVO1LqzranN0rSKBFh3h9vMrRQWqYyZYPy4Io4MhMVxKZiqTXF
X-Forefront-Antispam-Report: CIP:198.47.23.195; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:lewvzet201.ext.ti.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(376014)(7416014)(23010399003)(82310400026)(921020)(10067099003)(56012099006)(261021123027099003)(261028144727099003)(261102123227099003)(261021121427099003)(261026121527099003)(261021135927099003)(261022105027099003)(261022075727099003)(261026140227099003)(261009223027099003)(18002099003)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 7iaFPqPqPsYb3Wkaa9PT4eJU8CJH9IWyzpI2Im8LyGr/7hRCnc8zSBj3HWm5fS24yp6dAJzU23v3VOIItqqz8hZATn76//3tAcwcot5XEHgm3Bp/4Ok6lfxD7KU2Lxs7UXy5WXzYR3XvjicywV9GncGyTg73+/agRKpl0TMk12lkeefpUfEL2AZ5fYSPWlYdiOyI7TceGlWHI8DNC5tVx8hcJCEkj6PN56mrRKGPqD+XHTS0n/pYeHNR7hiPRky95zkF2bIy74i0+DvX2LF88C5+h4AlHKgQSCQj1trBs0kyFhJH18/bI4s94bI4f3dySmHT80qCJplUdehezDWa8CsTd/s+iJg1PHA6kvmqTwJlgLekKRzHbxNUvRastUnP6cw3szNT1sbzEswM6LmTrLj938MorvUfQE/2v4z6ueiXS1emusad3qwVi81AVIGP
X-Exchange-RoutingPolicyChecked: D9wb5eYgeWsBJy0QaJW3/K+HexNH9Vt9KZIKl+tTqQHql/sel4s5HZeq/xIldzofUgBDu2PY0VeJTty05iRQY9x8cWZLw8YZ9UxDmSvNFlAS4jh8zg5hPY/gCj4/gc3bNK60pJGPu5hG7LMZY26YlSjn6Y1MWpnc5rbtYL+CR/Q9FVfHsipNsO6Uets5kljaSEhh8hPRj03cdJkVNhMN50jL/TBGzibl9TL9l9ETx5xniJ8dJAgeK5me3S/ZTgSXyzZpxubLYFy+dzNkLBsR0j4iYW8LapXfjawX1NA+mMsAVzcdUDoUxGr7Eu9rYHnFeaq47/eCLAdASGo0YvTtUA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:42:47.9507 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 917043ed-cf0c-4ef3-2bf0-08df503718e0
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.23.195];
 Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF00000093.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR10MB428640
X-Proofpoint-GUID: C25ERKyZYB_K0ciIDjka5TUCFKHk7TUy
X-Authority-Analysis: v=2.4 cv=XsFvqlF9 c=1 sm=1 tr=0 ts=6b0fafdd cx=c_pps
 a=rDMf0xV6zgmXoNUq+bKLQg==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8
 a=Ulq6-dYwfl6apTyr8yYA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyMiBTYWx0ZWRfXyuYtOF+FuPLr
 5IBnUPDMlRO+zx7s+UZnFzD5SMtAbeKs3ZP12YuTeJaX3XSAVuAiByvLVoj531sndAHJ2oan+84
 jBU+OubsDtu/Mge5vymnoD2G362kzewb4Jx6q3u5YmNgbPhCo50drrTeCxurjDNYHQRV6/vvA3q
 SxU6NBPa/ef5hkj/soppGR5ewhFIwWmq1yrybGbkLQ3NLmUTHH+C56XUz632X3b9Ct9n8C7oa4u
 27XUf3AGySD5gNn8ffvk1JXqXIK5yAw1zi+7t5AdJuIHbKOnDh5Jr4nC4V7nwuSAWjWV/8M69sF
 nUJxdMDKf5NClvQYgG4SWb/J5eKnxvctcsKwyglMxTgkwP/8ev56TAhvYvnyw4UqWyHGM/d0Y7a
 wFU1muHXaEVUUN8+12NVDyba4T7RBtS2sKPwmVVgOhmaYyWVF5h03owYNsTy6eMbsGZFibsgYiv
 VAXGCIB9fwbSkLTybug==
X-Proofpoint-ORIG-GUID: C25ERKyZYB_K0ciIDjka5TUCFKHk7TUy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyMiBTYWx0ZWRfX+Yw7RwZZtXX9
 D5dO1GVeAnE+N7AlODPV32SFUAeMggTmyL0BhH14VDV6fzeeI44zBhNtmrGBuTsvfjguY+dc/Pm
 7+5bg9HqemaXjuJb5DfQvOEMV9F/YT0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 impostorscore=0 phishscore=0 spamscore=0
 clxscore=1015 priorityscore=1501 adultscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020022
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add system suspend and resume hooks to the cdns-mhdp8546 bridge driver.

While resuming we either load the firmware or activate it. Firmware
is loaded only when resuming from a successful suspend-resume cycle.

If resuming due to an aborted suspend, loading the firmware is not
possible because the uCPU's IMEM is only accessible after a reset and the
bridge has not gone through a reset in this case. Hence, activate the
firmware that is already loaded.

Use the KEEP_ALIVE register to determine if there is a firmware already
running or not and load the FW accordingly.

Signed-off-by: Abhash Kumar Jha <a-kumar2@ti.com>
---
Hi,

This patch depends on the following patch which adds phy_power_on/off
in probe and remove.
-https://lore.kernel.org/all/20261124101747.2432344-1-a-kumar2@ti.com/

Changes in v5:
- Removed the no_hpd check to fix the build error.
- Mask HPD interrupt in the bridge during suspend.
- Enable HPD and schedule hpd_work if stopping the firmware fails in suspend.
- Evaluate the sink state at the end of resume by scheduling hpd_work.
- Link to v4: https://lore.kernel.org/all/20261126060532.2379444-1-a-kumar2@ti.com/

Changes in v4:
- Use LATE_SYSTEM_SLEEP_PM_OPS for the pm_ops.
- Replace genpd_notifier callback with reading the KEEP_ALIVE register
to determine if FW is already running in the bridge
- Link to v3: https://lore.kernel.org/all/20260601095041.3042950-1-a-kumar2@ti.com/

Changes in v3:
- Register genpd_notifier callback only when genpd is available.
- Mark mhdp->powered_off = false after resume is successful.
- Use SIMPLE_DEV_PM_OPS instead of SET_SYSTEM_SLEEP_PM_OPS.
- Set mhdp->hw_state appropriately in error paths.
- Link to v2: https://lore.kernel.org/all/20260205085233.81678-1-a-kumar2@ti.com/

Changes in v2:
- Fixed defined but not used [-Wunused-function] warning for suspend and resume calls.
- Link to v1: https://lore.kernel.org/all/20260129112016.2448037-1-a-kumar2@ti.com/

Thanks and Regards,
Abhash

 .../drm/bridge/cadence/cdns-mhdp8546-core.c   | 139 +++++++++++++++++-
 1 file changed, 138 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/bridge/cadence/cdns-mhdp8546-core.c b/drivers/gpu/drm/bridge/cadence/cdns-mhdp8546-core.c
index 86e850a4752dc..080bc2ea6f68f 100644
--- a/drivers/gpu/drm/bridge/cadence/cdns-mhdp8546-core.c
+++ b/drivers/gpu/drm/bridge/cadence/cdns-mhdp8546-core.c
@@ -12,7 +12,6 @@
  *
  * TODO:
  *     - Implement optimized mailbox communication using mailbox interrupts
- *     - Add support for power management
  *     - Add support for features like audio, MST and fast link training
  *     - Implement request_fw_cancel to handle HW_STATE
  *     - Fix asynchronous loading of firmware implementation
@@ -2258,6 +2257,143 @@ static void cdns_mhdp_hpd_work(struct work_struct *work)
 	drm_bridge_hpd_notify(&mhdp->bridge, cdns_mhdp_detect(mhdp));
 }
 
+static int cdns_mhdp_resume(struct device *dev)
+{
+	struct cdns_mhdp_device *mhdp = dev_get_drvdata(dev);
+	unsigned int keep_alive, keep_alive_inc;
+	unsigned long rate;
+	int ret;
+
+	ret = clk_prepare_enable(mhdp->clk);
+	if (ret)
+		return ret;
+
+	rate = clk_get_rate(mhdp->clk);
+	writel(rate % 1000000, mhdp->regs + CDNS_SW_CLK_L);
+	writel(rate / 1000000, mhdp->regs + CDNS_SW_CLK_H);
+	writel(~0, mhdp->regs + CDNS_APB_INT_MASK);
+
+	ret = phy_init(mhdp->phy);
+	if (ret) {
+		dev_err(mhdp->dev, "Failed to initialize PHY: %d\n", ret);
+		goto disable_clk;
+	}
+	ret = phy_power_on(mhdp->phy);
+	if (ret < 0) {
+		dev_err(mhdp->dev, "Failed to power on PHY: %d\n", ret);
+		goto phy_exit;
+	}
+
+	/*
+	 * The KEEP_ALIVE register is incremented at every scheduler loop of the
+	 * firmware. If it changes between reads, the firmware is still running
+	 * (e.g. the suspend was aborted) and only needs to be activated. If it
+	 * does not change, the bridge lost power and the firmware must be loaded
+	 * again.
+	 */
+	keep_alive = readl(mhdp->regs + CDNS_KEEP_ALIVE) & CDNS_KEEP_ALIVE_MASK;
+	ret = readl_poll_timeout(mhdp->regs + CDNS_KEEP_ALIVE, keep_alive_inc,
+				 (keep_alive_inc & CDNS_KEEP_ALIVE_MASK) != keep_alive,
+				 2000, 2 * CDNS_KEEP_ALIVE_TIMEOUT);
+	if (ret) {
+		ret = cdns_mhdp_load_firmware(mhdp);
+		if (ret)
+			goto phy_off;
+
+		ret = wait_event_timeout(mhdp->fw_load_wq,
+					 mhdp->hw_state == MHDP_HW_READY,
+					 msecs_to_jiffies(1000));
+		if (ret == 0) {
+			dev_err(mhdp->dev, "%s: Timeout waiting for fw loading\n",
+				__func__);
+			ret = -ETIMEDOUT;
+			goto phy_off;
+		}
+	} else {
+		ret = cdns_mhdp_set_firmware_active(mhdp, true);
+		if (ret) {
+			dev_err(mhdp->dev, "Failed to activate firmware (%pe)\n",
+				ERR_PTR(ret));
+			goto phy_off;
+		}
+
+		spin_lock(&mhdp->start_lock);
+		mhdp->hw_state = MHDP_HW_READY;
+		cdns_mhdp_bridge_hpd_enable(&mhdp->bridge);
+		spin_unlock(&mhdp->start_lock);
+	}
+
+	/*
+	 * A hpd interrupt while suspended is lost. Schedule the HPD work
+	 * to re-read the sink state and notify DRM of any change.
+	 */
+	spin_lock(&mhdp->start_lock);
+	if (mhdp->bridge_attached)
+		schedule_work(&mhdp->hpd_work);
+	spin_unlock(&mhdp->start_lock);
+
+	return 0;
+
+phy_off:
+	phy_power_off(mhdp->phy);
+phy_exit:
+	phy_exit(mhdp->phy);
+disable_clk:
+	clk_disable_unprepare(mhdp->clk);
+
+	return ret;
+}
+
+static int cdns_mhdp_suspend(struct device *dev)
+{
+	struct cdns_mhdp_device *mhdp = dev_get_drvdata(dev);
+	unsigned long timeout = msecs_to_jiffies(100);
+	int ret;
+
+	ret = wait_event_timeout(mhdp->fw_load_wq,
+				 mhdp->hw_state == MHDP_HW_READY,
+				 timeout);
+	if (ret == 0) {
+		dev_err(mhdp->dev, "%s: Timeout waiting for fw loading\n", __func__);
+		return -ETIMEDOUT;
+	}
+
+	/*
+	 * Mask HPD interrupt so that hpd_work cannot be queued again
+	 * once it is cancelled and the clock is gone.
+	 */
+	cdns_mhdp_bridge_hpd_disable(&mhdp->bridge);
+	synchronize_irq(platform_get_irq(to_platform_device(dev), 0));
+	cancel_work_sync(&mhdp->hpd_work);
+
+	spin_lock(&mhdp->start_lock);
+	mhdp->hw_state = MHDP_HW_STOPPED;
+	spin_unlock(&mhdp->start_lock);
+
+	ret = cdns_mhdp_set_firmware_active(mhdp, false);
+	if (ret) {
+		dev_err(mhdp->dev, "Failed to stop firmware (%pe)\n", ERR_PTR(ret));
+		spin_lock(&mhdp->start_lock);
+		mhdp->hw_state = MHDP_HW_READY;
+		cdns_mhdp_bridge_hpd_enable(&mhdp->bridge);
+		/* HPD may have changed while masked, so re-read the sink state. */
+		if (mhdp->bridge_attached)
+			schedule_work(&mhdp->hpd_work);
+		spin_unlock(&mhdp->start_lock);
+		return ret;
+	}
+
+	phy_power_off(mhdp->phy);
+	phy_exit(mhdp->phy);
+	clk_disable_unprepare(mhdp->clk);
+
+	return 0;
+}
+
+static const struct dev_pm_ops cdns_mhdp_pm_ops = {
+	LATE_SYSTEM_SLEEP_PM_OPS(cdns_mhdp_suspend, cdns_mhdp_resume)
+};
+
 static int cdns_mhdp_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -2464,6 +2600,7 @@ static struct platform_driver mhdp_driver = {
 	.driver	= {
 		.name		= "cdns-mhdp8546",
 		.of_match_table	= mhdp_ids,
+		.pm = pm_sleep_ptr(&cdns_mhdp_pm_ops),
 	},
 	.probe	= cdns_mhdp_probe,
 	.remove = cdns_mhdp_remove,
-- 
2.34.1

