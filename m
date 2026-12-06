Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0A7B606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 12:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EugIzKK9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0894510E988;
	Sun,  6 Dec 2026 12:39:58 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012023.outbound.protection.outlook.com [52.101.53.23])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8E64610E988
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 12:39:51 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Gy4utDxWpC3h/yh/QM7dM0igVVK8t2nF5hCu8m9hzzOg0S3Wg5en86VxI7x9wOIS9YjqIDzYGRFq89Yfyhb7IcyFAaY9PB8PX5ZVFZLGsCfjZp8q6c18QP5nbYdW8LH25/4MSGH2jEDjRiBE90oaOqYwABcW9b5/I8lkv/COZHFovF4gKx2Ge47ltVEbNKSSuxkUc+HbcRKbzrFeCrtY/SQ4fGU34wZmmc+6t/EDSZSE5HSWan+jxtkYRfrQdHDRMpkUOg+bfx6I0VwSD/UlIMqrbcR+31PXneSclJc45MzaX249U+c+GCNq1LA+aRHWoxeNFRpf2N4b+dT7pvlUtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VXW4QYFh7i2HhWwvpXyCev13txg5/5cy8sIHPwAwE3Q=;
 b=gY9FocwNRJuwi41et+8hzEBRqXKDdO9c6YPJL0Ih0cahDiePX4c7XWvEko5uByAgX6aQIyUR31woKQmw7Lomaa/+emK3T5lpsNHR5EliNXYD9MD6ijlkucrnP+BJNUz8/cxSCaicdjEqqPr6mo8OGhz+u41nskK8DgGepZwPqqqjiDhyCd2V+3oWUGiZiPqgb01wIZ/4iBZ4iudYDx7aNvKoAlcstDfSQPfJtmiMVTHCk/IG5qsHZRyU8sbeVMEYs+4RVJ2iKEdLQdbFe5J/NejrXCPYV2QxAx0SMFLC1Uz3NcnwL67RfFdkIRYcTFbSBwClEMYgduRga9XFST6HRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VXW4QYFh7i2HhWwvpXyCev13txg5/5cy8sIHPwAwE3Q=;
 b=EugIzKK9ctXaiIiJYZxIUKKJFPp6MDvVBnJxX0JUdHimsImADA2rSDIcgeStOtvpJ9VlFw8hTeoHMYRWiCysV80FxKfJHxRx+GClcsFs2b6GsfSgKrEOziAK9kXtn1dc0Bohn/MEZUijNmOu5fjTPLj/TPUoKCjhOhD2IZ9j/x8nGm7RLQ7NO3vId9m7YGUVI/4O795rsaF9G5gznlx78EBJpvoDNiSZx6Lau2FL3j8nwiC17i/ce5hFaXoCcpy0dOG7Q4DQr4dT7VJRfeW2nbg7LnQLU+T7baEeevI3UhrASTGgGAkxBOXmTvfpKROl4WATh0LlAIGar/agcLZ8HA==
Received: from BN9PR03CA0337.namprd03.prod.outlook.com (2603:10b6:408:f6::12)
 by SN7PR12MB8792.namprd12.prod.outlook.com (2603:10b6:806:341::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 12:39:45 +0000
Received: from BN3PEPF00022BDB.namprd03.prod.outlook.com
 (2603:10b6:408:f6:cafe::3e) by BN9PR03CA0337.outlook.office365.com
 (2603:10b6:408:f6::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Sun, 6
 Dec 2026 12:39:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BN3PEPF00022BDB.mail.protection.outlook.com (10.167.248.106) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sun, 6 Dec 2026 12:39:45 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 04:39:30 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 04:39:27 -0800
From: <mhonap@nvidia.com>
To: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <sumit.semwal@linaro.org>
CC: <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <mhonap@nvidia.com>,
 <linux-cxl@vger.kernel.org>
Subject: [PATCH v2 7/9] vfio/pci: Take a list of excluded ranges in
 vfio_pci_core_do_io_rw()
Date: Sun, 6 Dec 2026 18:08:41 +0530
Message-ID: <20261206123843.1727988-8-mhonap@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BDB:EE_|SN7PR12MB8792:EE_
X-MS-Office365-Filtering-Correlation-Id: 31b64506-747a-4dea-2ef8-08df5396020e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|18002099003|22082099003|10067099003|261102123227099003|56012099006|261026121527099003|261021123027099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: kwpkYELQhttZiDdF7e1CcDF3e++Gm+X3jSz9padZJBBT4d+/XDoOuGdyXdRXoZwGNyxKAf7+bBFENPxzauryxhVxYXeF8q59PmCTVyBjsRhGPpM5iCyeoYfd+BQBHIZGR8TOWNxEVz4jFGj9i7h+n6HLZYtx5u5hQCl1Gb0MJSH3H6Ct1rkpT8psJv2xMwjkcvpo/mFLH0V57pFmQDQagEUgkZxi7mx8XoHQSHEe0McpymY5Hh692j4zTflQdJTk88ko+HOMl8yaPrGrtA5XCs8v+DfeCICQtIuxM0M2uzLjIsSpBoyIj94VR2xx+ajHgi5v/xxBDHrNSk07wyUDeEeF857cKbr3TIxGxhXyhwBffjnM0SHJolci5Wtu58bLOQi3N3YTWy1KwGDSXNAO3MgLXPwPH7Lu8ORH/ybpIdTeDmNLSgEcfxxgnj+Ei+J79/xyJuOzeLahjZ+HV9HWk9puxnCt0TbHVohrIbLcYOS76hRfrLfhL9X5ELLHZSyfhZLEBg6vG83DIF8TlYq0a10zAF+QjRK99K7vaUF/ne8NtFoJVdwpdRrq2e1U9J++XArFqZZCwou6gFeTWyMN7llUV7hUZlZx2e9Nmbc5RRyALi+ALsj5qNN1mdYm008sHAW7jnYTXsOWnuQXrzxWuXy0m7dLwT+YoN2vXF7Nc6KS+DxgSNTJ42LvWbJnAx5p2PhE+i1KfYmrhowlJKkQDA==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: HTMyr2v+b0gNZy0AScCal+rC1mIExIrLhKp2yyKmMZb6W6ZfvR/9TCQxtG27ldxegMD8HgXoRqkgbzWWc+/0+X0yNrUQR/kA9r5guofdhPiYnCZKkfFLFYO4Hh+aoCEvjjIXq0WimG4qJWYoRq5lekA+a/r+wMYCLXfzg0+bEG46hKD/DWSwWOqbOtlAX0/Kiz16Z+i/NPk5fcm2xRjI/6sFcuMZhX6RmdM33suq+xtYA+D/21+uak1dzRpY+LYc5CnYRqAua4kRXrcVN7J8pgXVfAWfjEfEMF8Fzmprhr6cJ5XRDONoS4W/StIpUWcaErlJkEIcZ4aBCK6PWF4Q8RwN7mEZCz3zRhsHkGSCuIH+Gpkuf8phiCaUzmWQydF7mFOY8Q3MCbxD3hLu9oJkY/VjS4499O8hMc3c+AFjoRXmT5U2CGxi59dAF6VDIJkq
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 12:39:45.2750 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 31b64506-747a-4dea-2ef8-08df5396020e
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BDB.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8792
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

vfio-cxl will exclude the HDM decoder registers of a CXL device from
writes only, in a BAR that can also hold the MSI-X table.

Take a list of struct vfio_pci_excluded_range, sorted by start, in
place of the single range. Each entry says whether reads, writes or
both are excluded. vfio_pci_bar_rw() passes a one-entry list built on
the stack; VGA and nvgrace-gpu pass NULL.

No functional change.
Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/vfio/pci/vfio_pci_rdwr.c | 71 +++++++++++++++++++++-----------
 include/linux/vfio_pci_core.h    | 11 ++++-
 2 files changed, 58 insertions(+), 24 deletions(-)

diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c b/drivers/vfio/pci/vfio_pci_rdwr.c
index b5d54b818b29..66616dfbe63e 100644
--- a/drivers/vfio/pci/vfio_pci_rdwr.c
+++ b/drivers/vfio/pci/vfio_pci_rdwr.c
@@ -172,40 +172,61 @@ static ssize_t __vfio_pci_do_io_rw(struct vfio_pci_core_device *vdev,
 	return done;
 }
 
+static int vfio_pci_fill_reads(char __user *buf, size_t len)
+{
+	u8 val = 0xFF;
+	size_t i;
+
+	for (i = 0; i < len; i++)
+		if (copy_to_user(buf + i, &val, 1))
+			return -EFAULT;
+
+	return 0;
+}
+
 /*
  * Read or write from an __iomem region (MMIO or I/O port) with an optional
- * excluded range which is inaccessible.  The excluded range drops writes and
- * fills reads with -1.  This is intended for handling MSI-X vector tables and
- * leftover space for ROM BARs.
+ * list of excluded ranges, sorted by start and not overlapping.  A range
+ * excluded from the access drops writes and fills reads with -1.  This is
+ * intended for handling MSI-X vector tables and leftover space for ROM BARs.
  */
 ssize_t vfio_pci_core_do_io_rw(struct vfio_pci_core_device *vdev, bool test_mem,
 			       void __iomem *io, char __user *buf,
 			       loff_t off, size_t count,
-			       const struct range *excluded, bool iswrite,
+			       struct list_head *excluded, bool iswrite,
 			       enum vfio_pci_io_width max_width)
 {
+	u32 flag = iswrite ? VFIO_PCI_EXCLUDE_WRITE : VFIO_PCI_EXCLUDE_READ;
+	struct vfio_pci_excluded_range *x;
 	u64 pos = off, end = off + count;
 	ssize_t ret;
 	size_t len;
 
-	if (excluded && excluded->start < end && excluded->end >= pos) {
-		if (pos < excluded->start) {
-			len = excluded->start - pos;
-			ret = __vfio_pci_do_io_rw(vdev, test_mem, io, buf, pos,
-						  len, iswrite, max_width);
+	if (!excluded)
+		return __vfio_pci_do_io_rw(vdev, test_mem, io, buf, off, count,
+					   iswrite, max_width);
+
+	list_for_each_entry(x, excluded, entry) {
+		if (!(x->flags & flag) || x->range.end < pos)
+			continue;
+		if (x->range.start >= end)
+			break;
+
+		if (pos < x->range.start) {
+			len = x->range.start - pos;
+			ret = __vfio_pci_do_io_rw(vdev, test_mem, io,
+						  buf + pos - off, pos, len,
+						  iswrite, max_width);
 			if (ret < 0)
 				return ret;
 			pos += len;
 		}
 
-		len = min(end, excluded->end + 1) - pos;
+		len = min(end, x->range.end + 1) - pos;
 		if (!iswrite) {
-			u8 val = 0xFF;
-			size_t i;
-
-			for (i = 0; i < len; i++)
-				if (copy_to_user(buf + pos - off + i, &val, 1))
-					return -EFAULT;
+			ret = vfio_pci_fill_reads(buf + pos - off, len);
+			if (ret)
+				return ret;
 		}
 		pos += len;
 	}
@@ -227,7 +248,10 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
 	struct pci_dev *pdev = vdev->pdev;
 	loff_t pos = *ppos & VFIO_PCI_OFFSET_MASK;
 	int bar = VFIO_PCI_OFFSET_TO_INDEX(*ppos);
-	struct range x, *excluded = NULL;
+	struct vfio_pci_excluded_range x = {
+		.flags = VFIO_PCI_EXCLUDE_READ | VFIO_PCI_EXCLUDE_WRITE,
+	};
+	LIST_HEAD(excluded);
 	resource_size_t end;
 	void __iomem *io;
 	struct resource *res = &vdev->pdev->resource[bar];
@@ -263,8 +287,8 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
 		if (!io)
 			return -ENOMEM;
 		if (rom_start < end) {
-			x = DEFINE_RANGE(rom_start, end - 1);
-			excluded = &x;
+			x.range = DEFINE_RANGE(rom_start, end - 1);
+			list_add(&x.entry, &excluded);
 		}
 
 		/*
@@ -285,13 +309,14 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
 	}
 
 	if (bar == vdev->msix_bar) {
-		x = DEFINE_RANGE(vdev->msix_offset,
-				 vdev->msix_offset + vdev->msix_size - 1);
-		excluded = &x;
+		x.range = DEFINE_RANGE(vdev->msix_offset,
+				       vdev->msix_offset + vdev->msix_size - 1);
+		if (list_empty(&excluded))
+			list_add(&x.entry, &excluded);
 	}
 
 	done = vfio_pci_core_do_io_rw(vdev, res->flags & IORESOURCE_MEM, io, buf, pos,
-				      count, excluded, iswrite, max_width);
+				      count, &excluded, iswrite, max_width);
 
 	if (done >= 0)
 		*ppos += done;
diff --git a/include/linux/vfio_pci_core.h b/include/linux/vfio_pci_core.h
index d311534b185d..c13d3e5ef6b1 100644
--- a/include/linux/vfio_pci_core.h
+++ b/include/linux/vfio_pci_core.h
@@ -154,6 +154,15 @@ struct vfio_pci_core_device {
 	struct list_head	dmabufs;
 };
 
+#define VFIO_PCI_EXCLUDE_READ	BIT(0)
+#define VFIO_PCI_EXCLUDE_WRITE	BIT(1)
+
+struct vfio_pci_excluded_range {
+	struct list_head	entry;
+	struct range		range;
+	u32			flags;
+};
+
 enum vfio_pci_io_width {
 	VFIO_PCI_IO_WIDTH_1 = 1,
 	VFIO_PCI_IO_WIDTH_2 = 2,
@@ -198,7 +207,7 @@ void vfio_pci_core_finish_enable(struct vfio_pci_core_device *vdev);
 ssize_t vfio_pci_core_do_io_rw(struct vfio_pci_core_device *vdev, bool test_mem,
 			       void __iomem *io, char __user *buf,
 			       loff_t off, size_t count,
-			       const struct range *excluded, bool iswrite,
+			       struct list_head *excluded, bool iswrite,
 			       enum vfio_pci_io_width max_width);
 bool __vfio_pci_memory_enabled(struct vfio_pci_core_device *vdev);
 bool vfio_pci_core_range_intersect_range(loff_t buf_start, size_t buf_cnt,
-- 
2.53.0

