Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B724F606A329
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 18:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XcyTAzhq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2D17010E642;
	Sun, 13 Dec 2026 18:56:55 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012034.outbound.protection.outlook.com [52.101.43.34])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 338C010E7A7
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 18:56:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d25ffrkAwfv1/DmhXHNVob7fKhKD+V+q34XsxQ6Bg21EIu8YYqR6TO9rkI07/WNWOhFNZX1mBIFFgXDxVu221CxivFsxHyu+VeTKFmmGQoI+786h4/svbm0rUdlCoxX950lN/msrSSik9FBuMoK4dCKf59wFpzWmDG44kLDGOjTTpQ5NTzG8xbSTDVBfvgptOKB5KwBoteIe/HXMlIiVvFnQfQbzNkZZcVNf0acOYPNdysVWzWOC8+MYelo551EULdD5blzv0XPXD6fsM4TS3Bf33tfWGA6Ez29b/81W2ltQqFbB2HHnAQJQ+kHn9tXC6ADXLYZFQCucsGVoGjxPKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LTkp/FkYPH7hNIITlRg3FxX2zCNYSvo/hW3bSVxzjbc=;
 b=j8LfJVLZHS8lNTroyUegbBIY+eRFEWpaiOGz4NKCDuDNTk9hZ/eQzvhhu0WbAMhAtiympaz6sTSsBEBtvth4qAqIPJObIiNoTpwVdwSgfv+qjB2CJq90fhsr8lEJwjvGY8cS+wCyONFf2VEqKmISTTvkn+4xU7ux8JFVgyvrDg27m1jKql+XpPghwO/wrUoL/FCxv2VrYlwfYAO42Ej3Qb1QRph1at9fIuz/JsYp5yywrOG0oc17te2q3CBf+LWeYxjJ8WzyYu2nUuYRnKnZCnrncdE4n+CIjlStGaFyJFg4XFkVmBojQSKO/xlnqtqEp6Afg0PW75inS/f8NFChnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LTkp/FkYPH7hNIITlRg3FxX2zCNYSvo/hW3bSVxzjbc=;
 b=XcyTAzhqs0wdnEZ7pYifQvsCauVAGthz61QMgaFO4DU9N1XzRuQXKxYNemLtcdxEdJsoUMcuSlbi+G+NaLU9+PWPXKNTBUtNjvUAp70dGM/oXKDhdscV0SWYFYkUm0gM3JpKiKjlrE7grMO4J8W9I8mPdTOQFoOqf+rOuoqJnOLJAgQQD7K55ml9jaUTK0JHA1ea9+YJwKB1XvpsIGBjaCgmlWWHBGFayymkA9g9ZeHspgz5gTUS0jXj/nRbUgp07EIkYqnZmnXrnOCEtAFKi6tck6qcEe8GKKRTItzeyq7SatW4CKvtkWuq4sQBVYafu+cwYzUlf6gilLViFGsZgg==
Received: from BN0PR04CA0025.namprd04.prod.outlook.com (2603:10b6:408:ee::30)
 by SA1PR12MB5638.namprd12.prod.outlook.com (2603:10b6:806:229::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 18:56:43 +0000
Received: from BN7PEPF000000A4.namprd05.prod.outlook.com
 (2603:10b6:408:ee:cafe::66) by BN0PR04CA0025.outlook.office365.com
 (2603:10b6:408:ee::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 18:56:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN7PEPF000000A4.mail.protection.outlook.com (10.167.245.228) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 18:56:43 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 10:56:30 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 10:56:26 -0800
From: <mhonap@nvidia.com>
To: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <piotr.piorkowski@intel.com>,
 <sumit.semwal@linaro.org>
CC: <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-cxl@vger.kernel.org>, Manish Honap
 <mhonap@nvidia.com>
Subject: [PATCH v3 3/9] vfio/nvgrace-gpu: Return 0 for a successful resmem
 access
Date: Mon, 14 Dec 2026 00:25:51 +0530
Message-ID: <20261213185557.4160807-4-mhonap@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213185557.4160807-1-mhonap@nvidia.com>
References: <20261213185557.4160807-1-mhonap@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A4:EE_|SA1PR12MB5638:EE_
X-MS-Office365-Filtering-Correlation-Id: 4714ff81-1a85-43c1-5181-08df594ad45a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|23010399003|1800799024|36860700016|11063799006|261021121427099003|261021123027099003|261022075727099003|261022105027099003|261009223027099003|261026121527099003|261026140227099003|22082099003|18002099003|56012099006|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: ugddMhMm97H1UGOPTFszKXE+/U6uwOFKPk6TUm/ApWO+jVlViLS48PWtqlgWGwgpCGsMScbTrSJWNBUAuf15eC5CfnIS7VbIPFcxktcaYkJTLaKdcssLkDh0OBgMdHBzjerT35B+e9WMagE2aAZ8KLw32gdmZmHXHd7TtxRQpQa/eC+LW1wV3zj2kAYgcxa/MGIz1EkdUUFA/MnyTT4aV9NauabU+TGH2HTlF7BU6URWqC+GURiFMyu7yTUD5jhJwUtpexbUzacIGzneQlwbmaTLPff2VbXw/EQ7wocYaON8xIdZkb/yUu3wOpMRB2CUnViN6l4v1NXfTbngae6IAmlRggS7ua8MnN7zkJyPBPh7bseb+Y1maZZqhERvM3dI6hNzg0l3y8XOmwdF2LCuH2yyfkWNGdAiQXjEebvgPlW0DCo6lTy30LH4F6+FrfQRFCqGxITjuz0dwgfk1xht32Nu7cD3iqqhv2GUaKJx2v6/Ead2n9rPX1dVSAtRxPdsS8aeVBqm7hbpOvsTzsO2bZsnUqrXSm81At7aEfZIW1r+L26cuPgny/5UXiKqmipgodtrMZQqJA1dwsw4iQMisukhuhcdLSNML2CDmBAuP8Ntb0f4Cik8H3yV33tctrE6KV9bTt6duiXlPDOVn/2prZyYcpQbp5eZMwCnSQBOfK3l9zXXY3c/fiPgbJLjpiwhls5zLflugVAQ/I5mf07iPQ==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(23010399003)(1800799024)(36860700016)(11063799006)(261021121427099003)(261021123027099003)(261022075727099003)(261022105027099003)(261009223027099003)(261026121527099003)(261026140227099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6PgRZTlFJJyCUCpo+KYb450AJbMBxb52Tbcn6UThcqN+mVAZuuOivhriNQgytBeC/vg/42e+5mfT6zT0ZLsQT+T96q+vdIEo6JhiAWcnFKGl3+JzSZ4qXFOM6hz8eCrj/TFGhokA++CUt+j2rzgC2OZXlon3Hn4p1R52Bgty/LAKkncZfqTHcliEWXEpo4ujj5xGhXPzSu0jW3hGicY/cwdAPCYUpAipoE/ErjcnibjJZjGz9IngnveVNn3iCBh2GUcDEQL/LgXhAo1B43QZa/UhJj/joMmJ05jrIj/PjeY8adlJudDvvBJ2FOi/3z3st64zd5fgdiFPfMFroNtTutgmUENTNCozj8Xxc028wAifibyC1Si1L0ZmS/uECxNv/ORzhHskofu6wae/hj4lOHMZBt3fZ4Up0q+7B/vQUykxXamk/1fxmGGbADykYPdL
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 18:56:43.3200 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4714ff81-1a85-43c1-5181-08df594ad45a
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF000000A4.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB5638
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Manish Honap <mhonap@nvidia.com>

Sashiko review and code analysis show that a pread() or pwrite() that
runs from resmem into the padding returns short, and that read() and
write() of resmem do not advance the file position. For resmem,
nvgrace_gpu_map_and_read() and nvgrace_gpu_map_and_write() return the
byte count from vfio_pci_core_do_io_rw(). Their callers return any
nonzero value at once, as a short read or write that does not advance
*ppos.

Return 0 on success, as the usemem path does.

Fixes: 701ab935859f ("vfio/nvgrace-gpu: Add vfio pci variant module for grace hopper")
Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/vfio/pci/nvgrace-gpu/main.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/vfio/pci/nvgrace-gpu/main.c b/drivers/vfio/pci/nvgrace-gpu/main.c
index 5ddec340b73b..994ff2227bb9 100644
--- a/drivers/vfio/pci/nvgrace-gpu/main.c
+++ b/drivers/vfio/pci/nvgrace-gpu/main.c
@@ -790,7 +790,7 @@ nvgrace_gpu_map_and_read(struct nvgrace_gpu_pci_core_device *nvdev,
 					     0, 0, false, VFIO_PCI_IO_WIDTH_8);
 	}
 
-	return ret;
+	return ret < 0 ? ret : 0;
 }
 
 /*
@@ -928,7 +928,7 @@ nvgrace_gpu_map_and_write(struct nvgrace_gpu_pci_core_device *nvdev,
 					     0, 0, true, VFIO_PCI_IO_WIDTH_8);
 	}
 
-	return ret;
+	return ret < 0 ? ret : 0;
 }
 
 /*
-- 
2.53.0

