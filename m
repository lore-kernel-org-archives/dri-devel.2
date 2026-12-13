Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6350606A68B
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 18:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PqbgcWox
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 32F3110E7C8;
	Sun, 13 Dec 2026 18:56:59 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012031.outbound.protection.outlook.com [52.101.43.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0121910E642
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 18:56:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h5lbZsmaB0S3lMsitsLM+42nZwHmOKVkC6X2iPIRiB8MKvlRPV5v2cEc57dPG9hf90TtB1fPW9N0rpr9LoTqWW0+8qOh5DfjbH+2+G75NaXCKUWzEGdizE8NBw/OZHi3c94wkWIW9xTQctL1KRAarJBqd+tryAOOLzG3GWrTLwaS3KLc10aSEd5Lg4xpRUNGQSU45pcAYZpnBVB/mzLo72q2xf0Kr7tZrGSHC+D45wKwQUz4r9mIFoTF6/jy/q73dtDQ3T3I5OYOQZWppRmgMw5bz3Zn+WouIPEWQmthwCU1cOoqjqdAIblwMzaFicF0zPEIsolBvj0mLNDiskuwLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kwrwYVQnEhQwOohR0F/YrQ3HfdOH4vzsZW8mt86HSAE=;
 b=lPa+1f5PO5WwNrdMVQuE9vTUMYgk69qkZg2cTIdyIOqcKJgcWfIiFpWPMREB9K/wmQc++EO/vPHvWjkv5xUwEZKGYTnUFavECa33Y7Xya4o41dqEPFJqNiTvF2lBWsNfdB+oOlviY/opUaieJGCg6bVrAw7Q7PjPXKQKbepxKj81j8pf9khZ1j6ghDY+fm/WhQfLzTyBdL4CbWkdvRjk5dkl4ygOxbn9b8mxgVK7hbJNrzojvWzBqXC9ccRNRobiQjt28Xp0gSmH4ObK05PSnOmhzGOkXtluwhY/Ak9KqL+UROV03+1hL083c6PG+n7/8ApfveGfm3UF5YFV+ylzrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kwrwYVQnEhQwOohR0F/YrQ3HfdOH4vzsZW8mt86HSAE=;
 b=PqbgcWoxBzqgfQi13rtLflO75YOweWNwkhuSRFr43hQzzzMnNZPkFxRHIlHQvpzpeZ3LRm9nrOLlyep98KSn4Yb7JSimA5d0DOIH5PQtFpB1uKcmnwdOQNvDnZ2tqCx255ZYXq/MpguBv3kf8rM4FhhSw2Q0NdDuuyxajJMnhYptIoCyRz52ginJrKTay/ik1ntOn7IHhVvOGASFtN6LRn2F+iGkYOSb5MpKvWmvzsHlxqe9t4rDYwUskSQ/koPah9xshcPx/qSO5b1mY869CP2GJnzNDG8Tb6rKqJJjT+DMVnReDQfEpAflzWHhuh50Uh52840quclBEZOOlWJx8Q==
Received: from CH0PR13CA0035.namprd13.prod.outlook.com (2603:10b6:610:b2::10)
 by MW4PR12MB7311.namprd12.prod.outlook.com (2603:10b6:303:227::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 13 Dec
 2026 18:56:44 +0000
Received: from CH2PEPF000166C0.namprd04.prod.outlook.com
 (2603:10b6:610:b2:cafe::32) by CH0PR13CA0035.outlook.office365.com
 (2603:10b6:610:b2::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Sun, 13
 Dec 2026 18:56:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CH2PEPF000166C0.mail.protection.outlook.com (10.167.252.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 18:56:43 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 10:56:25 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 10:56:21 -0800
From: <mhonap@nvidia.com>
To: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <piotr.piorkowski@intel.com>,
 <sumit.semwal@linaro.org>
CC: <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-cxl@vger.kernel.org>, Manish Honap
 <mhonap@nvidia.com>, Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: [PATCH v3 2/9] vfio/pci: Destroy the mutexes when
 vfio_pci_core_init_dev() fails
Date: Mon, 14 Dec 2026 00:25:50 +0530
Message-ID: <20261213185557.4160807-3-mhonap@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF000166C0:EE_|MW4PR12MB7311:EE_
X-MS-Office365-Filtering-Correlation-Id: f320829c-89af-4ada-7be4-08df594ad475
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|7416014|82310400026|18002099003|22082099003|10067099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261102130727099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: Ee/VTi5fTztnhLnWtFeDx4Zdm1Enj2eO66hf6rpGc0PMvNM4fVP0zexjU2BPHrFp0nuD1moP+aLtgl17NEGD16ALOS6ieteFovD9PLBTjCIYeEdn/lqmiDYeDRQLBqc99q/yvvEy3QEWeYxgcdjjLMBkPfNixCVCi+mff1hdRTYy3pvqZYoPE9uUb6moGJdEQm6wndEbbIHkQqCcdNQ4LME5B0BJFhAQfLiebfrgm+5ulAjUa7tgra/THd+JJ7uND/hXsDYP72qGg7Z1D3UHUOPWkwctlyCMsLKZS8HG2Eoxy7OWwxBquNUI7uv5U/a7EULx5nemQD6zM+GHK6Go20Lp1+VoYTEsVvP6UxtRLY3+lHXL43fNUYuF6o/U71sl1AjCJ4WSwDxISSH+sPBMNrmOzEkrQAgOYlEvVdSpWWq3TW8lXgVM+lxQJfJ2qCZOyN19v2lHIz4T33Or6o4lcZoxa1xWPphtHpaOnn1nPOofDym0IEhW/iBebA6vVPpKkgH5NbIZ5oBdkvUKoFrLCzw0XLEfRjmtWC8DppUxJXoa8nzOn3soJ2YMiXQJf+cAzZpuF4eRs9wqEKu8BkNfSEfi3e+ev2r7WEKAXwlYW70mevochxbx3iZiRNsNSFZwoUTVztPMONPHY3UgxN98xSt37pksc/CSDJsahrQUbDaVJG+cxnx6sNptY+1y2XD0XG/q/+216bdZKbii+edqnQ==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(7416014)(82310400026)(18002099003)(22082099003)(10067099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261102130727099003)(261009223027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: o09KB44LY8xNbSTXYgyqKfHDXbJsrd0RVmfoK5MUrIaHeSPqiUph7r1Zcu581LfHS0Rma258xqONVxbilBktxm6OcuFNd02HqoYmgD2SSs6QdaslRAkskYUQ+Cm907RTGRMacGUs2qN5VqXK7F8QQhch9FPm10bqOoOtTJQ4C4GDFPJFgwVtDCtFyjo0p/ttHNELZJvkRs4Twbbsw5IAfqjTveZiWTiWpaWbN8XbYvf45Qp+vt9fRu8H1oLSJ5d1bFDPr7GJmBiLWpPD8k4bOi79SGDmC6dVo3LkwKeWVl/rYsKjBRUsvcfRdrkta7902zBlbhcEamTaf12Iecm6fQax8eSN1EOVOXguaK0to3XFTaJxDOHPiS9lo/VgPN/c6MzxN9nYv4Xb6ptDoyK9ur2wsybUAUbaHQGHD5PkyDMkejRRG5Dl1/m1HVndjt/u
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 18:56:43.5291 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f320829c-89af-4ada-7be4-08df594ad475
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF000166C0.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7311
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

vfio_pci_core_init_dev() returns the error of pcim_p2pdma_init() after
it has initialized igate and ioeventfds_lock. vfio_init_device() does
not call .release when .init fails, so the two mutexes are never
destroyed.

Destroy them before returning the error. vfio_pci_core_init_dev() will
also decode the MSI-X table and leave through the same label when that
fails.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/vfio/pci/vfio_pci_core.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
index fcbb2da860e2..92887de0c83c 100644
--- a/drivers/vfio/pci/vfio_pci_core.c
+++ b/drivers/vfio/pci/vfio_pci_core.c
@@ -2181,12 +2181,17 @@ int vfio_pci_core_init_dev(struct vfio_device *core_vdev)
 	INIT_LIST_HEAD(&vdev->sriov_pfs_item);
 	ret = pcim_p2pdma_init(vdev->pdev);
 	if (ret && ret != -EOPNOTSUPP)
-		return ret;
+		goto err_destroy;
 	INIT_LIST_HEAD(&vdev->dmabufs);
 	init_rwsem(&vdev->memory_lock);
 	xa_init(&vdev->ctx);
 
 	return 0;
+
+err_destroy:
+	mutex_destroy(&vdev->ioeventfds_lock);
+	mutex_destroy(&vdev->igate);
+	return ret;
 }
 EXPORT_SYMBOL_GPL(vfio_pci_core_init_dev);
 
-- 
2.53.0

