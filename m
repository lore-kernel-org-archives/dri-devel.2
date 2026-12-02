Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB90606A682
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:34:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sUi3CSuy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9672811200C;
	Wed,  2 Dec 2026 09:34:06 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012008.outbound.protection.outlook.com [52.101.43.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC2A211200C
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 09:33:59 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YsTKv+EHoLob1KuA13k7Aq77SN2Ox47wBlD9V5zRU/4YvQYjLbsejx8mSh2c4n57XJTk3zdX6RV+q1vBByJZ0kLFdjvtvGg+xSRk30iJSG1TkHg7bdQ6vcnoX6QtacvDZjKy3dAhBgwjBqmfOrhmYk+vTyAwpPcJpxx0QEsgTOUNnpjIsQNv2y2L8gB4j9tBDNrXyp4iNf0E7fCbJVyrzJUXz41ihkiz6/k8N8/TiRprBsS1qoaw2WrjoEHu7swEPdznnrw17aXti2mNG96GB8h7EzcqehOhyOwasq6gAJxS0mvEf0n7N4Frw/9Q5z01tzOuu6C75NfXwWjGc6B3FA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Blfd85W9G+QReL969TrDbifCQnsPDJmJRNF293aABGI=;
 b=jN4Lba2IqO1fDz+9HAsijxhlHT3d7iDnLravSYUnIm70H01wSKQCp5DuHN9J4+nes+e11Q4giOz8SqLulZ43iqSia8OIwVbAidMXjweL0oXmWxxb27VaLwklSBs8tYu59ajfYJpca0d9pD8WlZqjr3lgVgq8+BVocFga+r+rOwqVt45LOXYFTYL86z18HoCy9zwKQ9+JJEnWYRAZqgIfr5Fc4FtKoD07CwkbX/3rb1a674gwWybEunPVpg7GYQeavNskPrt6r3ps++CSu0dRyCYUnBHdnJGEAYOsEwP59ov4vgzoEFmP3eNOWzRQ1ZcZ8F4idYr7kJluiXj5EFvsDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Blfd85W9G+QReL969TrDbifCQnsPDJmJRNF293aABGI=;
 b=sUi3CSuy2aaQUElmLiwiz6KGqwTWQP0Q1tYSEhNOqiJ66MzPkejRq0eIh9yJQ7YyIHoKd3I+ZaNlcXPR75Qs4DqqU25RrqdFCu52/mLZk24qV4uqmYO+8coWiXjTGkh9ox6d+uSJ4XE9snJJhqZeteNzNS3zzXaNjBRtPYDYxZDGN6kkLWC8EqfehvqCQVxs4kbbpqUrddcHjSwuI8Zeyt4aLtC2qskPVFSVdsQ1lmvkqImuVrqDBs0XaExvDGOsNiH3LHaPi8wmDCkCWefgJ16N2ths4jFk7UagvuOde1UExY4FfVTquojECA9VnDTlhzUPE2EiGJH250uJo/8PVw==
Received: from BY3PR04CA0029.namprd04.prod.outlook.com (2603:10b6:a03:217::34)
 by PH7PR12MB6812.namprd12.prod.outlook.com (2603:10b6:510:1b6::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:33:56 +0000
Received: from MW1PEPF0001888F.namprd03.prod.outlook.com
 (2603:10b6:a03:217:cafe::90) by BY3PR04CA0029.outlook.office365.com
 (2603:10b6:a03:217::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 09:33:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 MW1PEPF0001888F.mail.protection.outlook.com (10.167.249.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 09:33:55 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 01:33:37 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 01:33:33 -0800
From: <mhonap@nvidia.com>
To: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <sumit.semwal@linaro.org>
CC: <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <mhonap@nvidia.com>,
 <linux-cxl@vger.kernel.org>, Alex Williamson <alex@shazbot.org>
Subject: [PATCH 5/5] vfio/pci: Refuse ioeventfds and dma-buf exports over
 excluded ranges
Date: Wed, 2 Dec 2026 15:02:50 +0530
Message-ID: <20261202093250.1683744-6-mhonap@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: MW1PEPF0001888F:EE_|PH7PR12MB6812:EE_
X-MS-Office365-Filtering-Correlation-Id: fa2321d0-406d-42b2-fbb3-08df505762c3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|18002099003|22082099003|11063799006|10067099003|56012099006|261026121527099003|261102123227099003|261021121427099003|261021123027099003|261102130727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: Q7er1vzh1sS08jJDxW8YnANvCzAwdd5sOCnn7liaRINIYECUYbESSja+UjLzmtuDmAHwV1nqypDWhQgV57R0259Kt0qkf7dVEbEYkJFSQasQlPNWpxrgX8DFb++WJwnITb6ZDgKhqv589LzOwbsgZNKKDfugQPO1uk2Qqq0gG/HLbQdQTD5Pu68J1mgtgb8FovzmHTmbNwAH11Qqo3mOLfn7ibmNgllNsQNBjskbSS0QKnxRxRjXUrO0HEhK58baLR/BflpfMvwn/v5ejcKCHUk0bC0KiiQRkdVDjwIkESaDGs7ZtglYLcuXJJhP1rEQ2PhrNj5gK9FXIL3OLRicN3D1nG8a2LWikI0/vTsgVyAhNLqhkxqVWUbCBflorrfo4N5iqmueyoFdBpK/WZLBc9uEB7jScXunqvfuATuKJ40PPvHuoOkSRy/v4Fr6bHolYmp4p9cp7c9sp5rRFLzDnaHPtyGV53t2G+Gm3UUgNwOFFsKRiRsFkneSFhHqe11oDSd+wcBKw+G+lQcyeEtb4nt0p+ltDuhkDh1C4bNz518MFq5u8A3thsteFXtdidFvo7ElUDs4igAl02kwZzy0EtJuz6+wBKWTz6Aq2trzNP97YLMHm7rTV+dU5sETCHli6xzYOR5RErtxkho6Mfx3nNUKPww7kUxq7Acp064mIlRn+aY4BBWeVoW/2m/59wQD
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(18002099003)(22082099003)(11063799006)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261021121427099003)(261021123027099003)(261102130727099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: cEZjw4HLdjZIFftE+jEadGy3MK3TZCQ42SPMIAB7ura2GhcWGnzUwH8/JIuHL+KoEXGe9yZmYplgheL0IEcN94Tz0WesCTBuklItN2GUn9AY1SPr9eqzK744F7WjsZhaCodYNSt5B7y9hkzNa9Z83tGPevzZUtmW+SkYSnqdSgKvE1edd3uVApoPhpEf7vjEjjZ4MzrR8r6USNb/7El4U88rEDzlM68hBewBAJp48GdDfkWOoVExnwVtSrpxY+TPpFD7MaigoPT2hwWQ8lGdOdTijQs2JhUskHo49np14F8HCbvCr38fEst5R7mKjAS9z23dMmVpXYBNpUxMnhkmQS1AGmMRoVmq0q74Vomujj8ftLOvhZY7daNJba5aIGWvj98zXRTCztki9uV1ZJyp4mVNa1ozOJgumTZzkbv4C1WHKzLUIdRe8velSSQzv54U
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:33:55.8230 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fa2321d0-406d-42b2-fbb3-08df505762c3
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: MW1PEPF0001888F.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6812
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

vfio_pci_bar_rw() keeps the excluded ranges of a BAR off the device, but
two other paths can reach BAR MMIO without it.

An ioeventfd writes the BAR directly when it fires, through
vfio_pci_core_iowriteN(). Refuse an ioeventfd whose range overlaps a
write-excluded range. This replaces the open-coded MSI-X test: the MSI-X
table is a write-excluded range, and the BAR length test already refuses
the part of a table past the BAR.

A dma-buf export of a BAR range lets an importer map it for DMA, which
reaches a range that the BAR keeps off mmap. Refuse an export whose
ranges overlap an mmap-excluded range in validate_dmabuf_input(), so the
dma-buf follows the same rule as mmap.

Suggested-by: Alex Williamson <alex@shazbot.org>
Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/vfio/pci/vfio_pci_core.c   |  4 ++--
 drivers/vfio/pci/vfio_pci_dmabuf.c | 10 ++++++++--
 drivers/vfio/pci/vfio_pci_priv.h   |  3 +++
 drivers/vfio/pci/vfio_pci_rdwr.c   |  6 ++----
 4 files changed, 15 insertions(+), 8 deletions(-)

diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
index 0b9da823456e..5d54d624982f 100644
--- a/drivers/vfio/pci/vfio_pci_core.c
+++ b/drivers/vfio/pci/vfio_pci_core.c
@@ -988,8 +988,8 @@ static int vfio_pci_for_each_slot_or_bus(struct pci_dev *pdev,
 	return walk.ret;
 }
 
-static bool vfio_pci_bar_range_excluded(struct vfio_pci_core_device *vdev,
-					int bar, u64 start, u64 len, u32 flags)
+bool vfio_pci_bar_range_excluded(struct vfio_pci_core_device *vdev, int bar,
+				 u64 start, u64 len, u32 flags)
 {
 	struct range r = DEFINE_RANGE(start, start + len - 1);
 	struct vfio_pci_excluded_range *x;
diff --git a/drivers/vfio/pci/vfio_pci_dmabuf.c b/drivers/vfio/pci/vfio_pci_dmabuf.c
index 7d1d34029b95..6f28cc285e78 100644
--- a/drivers/vfio/pci/vfio_pci_dmabuf.c
+++ b/drivers/vfio/pci/vfio_pci_dmabuf.c
@@ -193,7 +193,8 @@ int vfio_pci_core_get_dmabuf_phys(struct vfio_pci_core_device *vdev,
 }
 EXPORT_SYMBOL_GPL(vfio_pci_core_get_dmabuf_phys);
 
-static int validate_dmabuf_input(struct vfio_device_feature_dma_buf *dma_buf,
+static int validate_dmabuf_input(struct vfio_pci_core_device *vdev,
+				 struct vfio_device_feature_dma_buf *dma_buf,
 				 struct vfio_region_dma_range *dma_ranges,
 				 size_t *lengthp)
 {
@@ -207,6 +208,11 @@ static int validate_dmabuf_input(struct vfio_device_feature_dma_buf *dma_buf,
 		if (!len || !PAGE_ALIGNED(offset) || !PAGE_ALIGNED(len))
 			return -EINVAL;
 
+		if (vfio_pci_bar_range_excluded(vdev, dma_buf->region_index,
+						offset, len,
+						VFIO_PCI_EXCLUDE_MMAP))
+			return -EINVAL;
+
 		if (check_add_overflow(length, len, &length))
 			return -EINVAL;
 	}
@@ -260,7 +266,7 @@ int vfio_pci_core_feature_dma_buf(struct vfio_pci_core_device *vdev, u32 flags,
 	if (IS_ERR(dma_ranges))
 		return PTR_ERR(dma_ranges);
 
-	ret = validate_dmabuf_input(&get_dma_buf, dma_ranges, &length);
+	ret = validate_dmabuf_input(vdev, &get_dma_buf, dma_ranges, &length);
 	if (ret)
 		goto err_free_ranges;
 
diff --git a/drivers/vfio/pci/vfio_pci_priv.h b/drivers/vfio/pci/vfio_pci_priv.h
index 6def038cb213..a969ae3025c9 100644
--- a/drivers/vfio/pci/vfio_pci_priv.h
+++ b/drivers/vfio/pci/vfio_pci_priv.h
@@ -55,6 +55,9 @@ struct vfio_pci_excluded_range {
 	u32			flags;
 };
 
+bool vfio_pci_bar_range_excluded(struct vfio_pci_core_device *vdev, int bar,
+				 u64 start, u64 len, u32 flags);
+
 #ifdef CONFIG_VFIO_PCI_VGA
 ssize_t vfio_pci_vga_rw(struct vfio_pci_core_device *vdev, char __user *buf,
 			size_t count, loff_t *ppos, bool iswrite);
diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c b/drivers/vfio/pci/vfio_pci_rdwr.c
index 04aed725325c..e620798f9007 100644
--- a/drivers/vfio/pci/vfio_pci_rdwr.c
+++ b/drivers/vfio/pci/vfio_pci_rdwr.c
@@ -475,10 +475,8 @@ int vfio_pci_ioeventfd(struct vfio_pci_core_device *vdev, loff_t offset,
 	if (pos + count > pci_resource_len(pdev, bar))
 		return -EINVAL;
 
-	/* Disallow ioeventfds working around MSI-X table writes */
-	if (bar == vdev->msix_bar &&
-	    !(pos + count <= vdev->msix_offset ||
-	      pos >= vdev->msix_offset + vdev->msix_size))
+	if (vfio_pci_bar_range_excluded(vdev, bar, pos, count,
+					VFIO_PCI_EXCLUDE_WRITE))
 		return -EINVAL;
 
 	io = vfio_pci_core_get_iomap(vdev, bar);
-- 
2.53.0

