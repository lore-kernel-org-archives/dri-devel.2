Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84BF1606A323
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:34:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Zsi7ZDAa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB54F11200A;
	Wed,  2 Dec 2026 09:33:56 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010056.outbound.protection.outlook.com [52.101.46.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C0112112005
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 09:33:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r/PsApb1vJ7p3w4/MO+PeQjk6xnDQicKzpGduYnYvBwY4THtXYdk7sSsiLnDOWDJjfc79cVye8NKBXsToDlglGbj9usPAK6h47lT7zq6f4BgeDrcAiqaJF0CQlUeoR9tOiU1NloLnRYNf3YxYyNKwleFlIVmqgw8jpj9bQ6Pl7Tp/vpeuUepn82wTD5n2vr/dcmqR0xcESdN320wxEDeiZI1dW+d4S+nlXR3iwX/G3nh6H8TZ5BYsK45XjRs/pnveJlvH2LGCi9XXnoNr9Cdf1ILjSGRAA7a14XQR7R62MKzo92vWwLOkd/g8VcaPmcDP5k1b1WNkYYOMUCl02X0hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PLfksBG6N/5iVNO0R9yWWkozlhtRHG+7fGnNUGoz4+Q=;
 b=vwKEX1ipxy7hsRnv9wAD79wAkmVaKC5Az/+2H0sSSOVe+ZmRZLLlzJy4kiHRf2FxLG6hukQE97kXvW8gBts4b2GTsok3f5zKjDVMic2Y1yP6bdT20VcveoPcvI7BYZZ7lz0JJwOB1eh6lnBUnoySfUaL5PTAqQG3U0zgEtBHPAWhv5AdqUsYuPf3JQN6v/IS4lSSWJ+rNPqNr9vEtsTlnGdjPhKf4A73tt5XbrIvcijDhW4PPThfJrNlVFF1gjF6wPtSYzsOiGXMtyq2j5iJU/v5miMl0I0qpX9NpX6c8I4WZ92of+lAjsxvKmsBbZPUCp2ZS/6CcsX0i0W6yQBzbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PLfksBG6N/5iVNO0R9yWWkozlhtRHG+7fGnNUGoz4+Q=;
 b=Zsi7ZDAae51yDmnTmwUzFG5vPajeXCAsgq6Qt3xd4JinmRGgfXNCDro/S0P23QXDlNj48F9QNdGHAhKbdH+2XAWlhIWkWNdHdwuKmtryA2w49I+ILrTMZY4mYwkw31eB35619LRvKOyuXlFqa3/lhzOsahLxONdNgiblveRBFEXPYitrqGnpXAjbtrIwXRVPzyrOh5QYkgluk/ZjzY4hpO4iG8zEFgdQ4SdeiZsOvO0ytNP9GaUnNQLeecFtvKLKygVYf6fYdLZ4Yls6iF+YDu97clwaoBPOjf6X7HMmuGvEDBdb1fPB1zMjx8RqWTe/kT8CokPUCzCuUnIUpDRiJw==
Received: from PH7P220CA0157.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:33b::23)
 by CYXPR12MB9279.namprd12.prod.outlook.com (2603:10b6:930:d5::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:33:44 +0000
Received: from PH7PEPF0000000E.namprd21.prod.outlook.com
 (2603:10b6:510:33b:cafe::3c) by PH7P220CA0157.outlook.office365.com
 (2603:10b6:510:33b::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 09:33:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 PH7PEPF0000000E.mail.protection.outlook.com (10.167.243.100) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Wed, 2 Dec 2026 09:33:44 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 01:33:26 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 01:33:22 -0800
From: <mhonap@nvidia.com>
To: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <sumit.semwal@linaro.org>
CC: <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <mhonap@nvidia.com>,
 <linux-cxl@vger.kernel.org>
Subject: [PATCH 2/5] vfio/virtio: Release vfio-pci-core state when legacy I/O
 setup fails
Date: Wed, 2 Dec 2026 15:02:47 +0530
Message-ID: <20261202093250.1683744-3-mhonap@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202093250.1683744-1-mhonap@nvidia.com>
References: <20261202093250.1683744-1-mhonap@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF0000000E:EE_|CYXPR12MB9279:EE_
X-MS-Office365-Filtering-Correlation-Id: 919706bb-596f-4e0d-1a96-08df50575bff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|82310400026|376014|22082099003|10067099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: aL8RNJpApEchmFHCgrvXuQzC2HEn7v7DIYB/fHuKuFY/e/S7kZ6Rsfe8XgBmW1oGxZPme+uPEOcWZI6KRecrsOPI5Hu5NOowwpewSz+m2PFodbiCKSlZB9cM0FOuJ5ZmXtW4zfniIqm8vmedVMgmaoNQyx1xp5MsyF1wDdxVRJM+hfS+cEHl7p9DXev39uz19kUaGqz7MeYxH56+58XJzMhTvtHgng8l4VN1+fpcHiM+eYCXqUPTdVXV3zIhnmcQLfFdVBL8Z9hJImPsmENGvFAjGc56Dm3mZLQqYGmy1mboXmrZIErKxGYBJ5W1dbFYiEISPJKJhVtNhCyvODnxCt+iY9ifxxz2RbRRGzpN2lI3Rd/7jbsGp4300DUWsEiO4OY17Pw7CctwW8qUYb64VwkZpU8Jw2/G2Ev9OfaZgrDJN3QXWLk9pyFF/FXTNg51gEKOTaWYIh1MxW/uV4UXemRBRU6eDGcXOXyOnwXn5SG1Zpr/UwMO0OkANK9r0xZHzZ0RBUYNmYxFcyJcBG4IIDveWj00IDeGMtyG2hi8UhjQLrnAhqZwm2TEvFSPH1EP+Pt0M5Yn1yBqtObtGUX+ZyExTEOo6GC6CoxNXMgSZi1iqNyRebTUXwGGBhz1Klu5dNADv2+UeukL7QQMRyDAy19b2M1/Sw0JsRummdzAuNTQa5cDM/uE7ciwOPorFAtC4nk6eQ3+LABJbD6czVB8qQ==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(82310400026)(376014)(22082099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: fmaMnMNcnymmf+N0tfPljg3vUEQP0Rqs1T+qnv1lZZVSWYA/uenApvUdxtVEm63UjFlpyMjUqRhEx9oka4lBG+EQzo1rxUl7iilJixSeo3HGRd4TETlWblg4722RcufODT/ZBJguXlxQo1gwBFdNPHki+IVmUYdQgFHOY9dw+Dwh7xc692RuRcG+GCAHHmNFJexPKvmTku88THEYw8ZIxWtTVQy6TG8HxM1bp1NZ9/XuTheVzE91HZx1Dc/muU07hVwHexJrgJeqzEneUEcb9F/bboI6INQjfMTEGgsaZu/BZ16zHc9Lh5xy0pxyYSuS06LnnXar2srIrsGvLyCoQbDVheZj1cExd8vtkAMLJMNcTM6So8f5MUS00DpHY9qZCgtAz9L1svZT2fN8QzpVWUZkvzly2VPMQxN5lEc7FqMjH4AR07xn2TXlIo4rnQqp
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:33:44.4871 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 919706bb-596f-4e0d-1a96-08df50575bff
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: PH7PEPF0000000E.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR12MB9279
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Manish Honap <mhonap@nvidia.com>

virtiovf_pci_init_device() returns the error of virtiovf_init_legacy_io()
without undoing vfio_pci_core_init_dev(). vfio_init_device() does not
call .release when .init fails, so the state vfio_pci_core_init_dev()
set up is not released.

Today that state needs no freeing. vfio_pci_core_init_dev() is about to
allocate an excluded-range entry for the MSI-X table, which would leak on
this path. Call vfio_pci_core_release_dev() when
virtiovf_init_legacy_io() fails.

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

