Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F57606A684
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 12:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Gpwxv7/5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5BA3510E953;
	Sun,  6 Dec 2026 12:39:33 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012067.outbound.protection.outlook.com [52.101.43.67])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E788B10E953
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 12:39:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ge57308qmhhhySNmN2UiNnDjq++5/6UHaMY9AP+kYQ9vi/+uwIJqF4aBZJrGEFdYSm9qzYHQNV19EvXv0ftR39MfF0N8PJxl5H1VZGXpULAjecdgvN5RmX/9/wCtVYKjwO6vJSMtzbM5XlvNeFkuNxTFBA94RICAoHY2p8CF/KB9cmQDmY96PjHlhN4HdVVosrGlm7hy8QSAqMG60zdsKqwSVeV/1l0YCeUye3Yb01ZCdoDgQTyC23zBWdSy3nxSfCEo00I2rYSs0EPvRnyAwOMfbQf7AXWOeb1vcqjOcrSZxJaxLBX36gKBSN+EOpi9iP606WEiJ7ZzbWSTEysjRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cBJLujhvOBEQ5GBVOSVIUSNXXZwY+p0eQhxoDMLISy0=;
 b=wkwQo+jx8d14MH/Y/8/MSDc9AMRMQDaTmAZBAW2iqnUMQ5k6/W2UH5EhRaxo7wd3fHyU6JqMhbSfwFFRF24fdj67IAsFWC3EJilwBIjMK0PIovym60Q+r/Q5XVqhQECqUy2RQQvFfdD1pq6JGc01RY9oLA7kLgFuypL/tQB1Kl1i0gWOHn6506gmoefur11cTVgNcPLT3iIeBrHtW2webtJsXXuXKY6I650YO385UNyx7PQCAR0VC5A+c+57dEGBAbQS+8BWOBye0Dm0TmCAaja9hbG75lI4syWgC8vOWq9lqXV+Z3CQswzsYubCpy5ETzlUrjxWnvnX0vjn8kUUYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cBJLujhvOBEQ5GBVOSVIUSNXXZwY+p0eQhxoDMLISy0=;
 b=Gpwxv7/5FvokWYDQgbVtnY04yeVyMUUFSqNPLZYw3lVyFwQc0fLRit70O2r9ogCaG6feeR6Xv5Cg3Kr7WpSsHfnNtqiuacZRdRdYxvbOvZvCgG74mu2gScTJekSWqFjuAajXnLLh0WKSgNaBIpQi7pBkVjUBe3x3MK2HSat2wGbHFrDQHXsrukSBoVvLJTG4ol6fPSlbi+XPvuw4fNDB9AeZTpjOS+mqjRN3voK29AVCznTJRP/Z1WcoRPoUDM5OClTnd/JSH6UM+QCQk08AK6+xIj13Imp8SVl5GMGzeLrba1RvZwiLhtdS7ZZIooliIbEc4+MihgbGLXdobyFUrA==
Received: from BN0PR08CA0015.namprd08.prod.outlook.com (2603:10b6:408:142::31)
 by IA0PR12MB7675.namprd12.prod.outlook.com (2603:10b6:208:433::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 12:39:22 +0000
Received: from BN3PEPF00022BD4.namprd03.prod.outlook.com
 (2603:10b6:408:142:cafe::73) by BN0PR08CA0015.outlook.office365.com
 (2603:10b6:408:142::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Sun, 6
 Dec 2026 12:39:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BN3PEPF00022BD4.mail.protection.outlook.com (10.167.248.102) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sun, 6 Dec 2026 12:39:21 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 04:39:07 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 04:39:04 -0800
From: <mhonap@nvidia.com>
To: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <sumit.semwal@linaro.org>
CC: <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <mhonap@nvidia.com>,
 <linux-cxl@vger.kernel.org>
Subject: [PATCH v2 1/9] vfio/virtio: Release vfio-pci-core state when legacy
 I/O setup fails
Date: Sun, 6 Dec 2026 18:08:35 +0530
Message-ID: <20261206123843.1727988-2-mhonap@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206123843.1727988-1-mhonap@nvidia.com>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BD4:EE_|IA0PR12MB7675:EE_
X-MS-Office365-Filtering-Correlation-Id: f9c97628-e504-46a6-0d56-08df5395f407
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261022075727099003|261021123027099003|261026121527099003|261021121427099003|261022105027099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: Agj8KVdX85RTYu5oKh5ipKaOz+EfA3v0CWtyFSxywvfdhE06S63m6QzFlIoUSODqSkADviHbf/Bp3LZFEfQeuMWAI1gSaReCCcvMT7PuazANpSIIiQVX8HfXwHK7XGCDtazbYb9DCawJYysNL1sryCdALo6/dZ2JGhh6uH1SeTTnYVJXiqheT++UV1pTjqK44N6ZcQtFevqwaxHb29dm5OwALA/kAnGfWG/KMFpoYc+Ym+iHiRpwqBBfN0mZAawDI6+5jMgko5hyZUJ9HAfufGBwFW3WrNZJ/MvrrnIg5HsQ3LEntMhczswFa+ptiAy8iFLiFreV0AmIbMOiB/ZpULahPz2xV5mVIU4lWVXssYPW1INxSQldNr7pRzQ+o1EGpfBO2KuF58RC/E9q4QJrgxBeEUDHGn+O+fqt7/OfQhVZDhfE+lmbjiqjledM9DxOPSFdplzaJolYrSnkYGjsDJy9HLSkdIX1s8Y4bTONU8Afd8Zj3CfwAOJiI4eA9OAFilrlRwXWplGg37V24moBVdHG8dlycfFibcdaO4ffnKN+MpnyaCNCs5kkaW0kU52cUQ0NBnTdX4bv+YN0W+STu72waHXY0HDjTkCC6CfBjGBkwK6edpnDZ1rEhAqNYTAwBlj3RYk2OX1qS3HI+gRXsVBw2yPMr82cXO9RnkhE3y308wTKplyt+pNFQX+72Yb832euYniRwbmXwqix400npg==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022075727099003)(261021123027099003)(261026121527099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: yxgv9xVSCxygiK3ugQKNOugygicBbWCueU2tcqITCqwjbzuUdcYhr2f2t7uTH6ZqWIHZDAEerP23pm/UrQagN/syBOLi5KbECphkpcFWhLg1SHdn3bek2ht75v+NGiZjw/O2/NzBtXf1AYs+d3ntHDdNACSu2HIvRBXSIueQxUwU5FqTkGf/ok+0CgRb23THRT/ku6YhT955aZdzLpstsnzupNCpTPq3G7nHSiob3ZnQO3iz6CAJKhz2itA/YRa/o0g6kJmWlRgAdVHin8it1FF5w8ePJLvCwKsra1uBtmnNZz6ail12C3fNJEGDpzjMxGUoMYjuRQ3Zfp2d/wzIIcu4knlgm/Z0u5vuQaM9jkKvlXKcXBXTIfYUdRrKch+5DpqF6lqI50u4sjiiq/wMmAk5l+c/zG4rZs/vaSw9XbvuU+j/FTgERpf56/8dydMw
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 12:39:21.7336 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f9c97628-e504-46a6-0d56-08df5395f407
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BD4.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7675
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Manish Honap <mhonap@nvidia.com>

virtiovf_pci_init_device() returns the error of
virtiovf_init_legacy_io() without undoing vfio_pci_core_init_dev(), and
vfio_init_device() does not call .release when .init fails, so the
mutexes vfio_pci_core_init_dev() initialized are never destroyed.

Call vfio_pci_core_release_dev() on that error.

Fixes: eb61eca0e8c3 ("vfio/virtio: Introduce a vfio driver over virtio devices")
Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/vfio/pci/virtio/main.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/vfio/pci/virtio/main.c b/drivers/vfio/pci/virtio/main.c
index 123ff5193812..f1ca774889f8 100644
--- a/drivers/vfio/pci/virtio/main.c
+++ b/drivers/vfio/pci/virtio/main.c
@@ -69,7 +69,10 @@ static int virtiovf_pci_init_device(struct vfio_device *core_vdev)
 	 * The vfio_device_ops.init() callback is set to virtiovf_pci_init_device()
 	 * only when legacy I/O is supported. Now, let's initialize it.
 	 */
-	return virtiovf_init_legacy_io(virtvdev);
+	ret = virtiovf_init_legacy_io(virtvdev);
+	if (ret)
+		vfio_pci_core_release_dev(core_vdev);
+	return ret;
 }
 #endif
 
-- 
2.53.0

