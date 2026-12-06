Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A33606A683
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 12:39:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UxcF2ZYF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 89E7010E977;
	Sun,  6 Dec 2026 12:39:47 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012046.outbound.protection.outlook.com [52.101.53.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E8BE310E977
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 12:39:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JiXXnb81NJ9xRZknZppOLt9GXkj9sdP/gA87+J5JesDmLDB42SYOtuzO7zV+rMRnK5kAh+01LMDcJDmwH0Yerg/z95DKItFPE/6QIkyQZwoYWGHbJ3rYKwzdRlCeGDY5kbijM2xBJgMz7a6HTYGvLRyZ8CdPKYLe8ouuX/5cbjkGvqvgQl0vzYo6Oggtf7Sd9oDK7wTh+Z5fl9KG/9VRl6s9HoSugNi7Q9Dfc5n2GJQ784QjnWteBG56Qehb9ZcpsIj8AxAXrSwP1dyW33NMB90ftEOPDRTP8JR3gxTfuPC1ii/IwkHDMMhlHQ3FDysk8NXY/DkvLekZtrgEjrKKUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8vnlAVK7VqgnS+YHB++RUUxK8gzBVXzwcvLN/cP7eTY=;
 b=pZ6iSe0rS/UzbY41sSGNnRvpR1otHMx9X2fCdQvTCjVnAtjH756xqkTn46KumTdSJtDCFL6HGar3VRTqagGAwYosqRaaQ2b4N/gTQ2SnxlAOOHJCoAAyGnAlrBsRSezHYs7Rs/ldAACHO9QHXQDcPiVbx7pixvaFaSSjf/bABHqPslzUHqNYii8NbEe5yQR9Nm11/z0rvWrSsi2btodFOgFLfQXIZFnR+aOBHZKoPxMyu9DMAbfzOZ3qAzWeV5APYndEJcq0ZKFhb2veyYfehpXKEPGBIftaZnviEj/JoqwXU/Do4jw2PFt+zFMXetaMAiPnkrr3GQVQ5KtgGaRxdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8vnlAVK7VqgnS+YHB++RUUxK8gzBVXzwcvLN/cP7eTY=;
 b=UxcF2ZYFNL82gZmrjhS0p7Vjm6O5H/UrvZVnIWKuoc60t8oG9z1mDiqGUQLy7Ntr5d/oeYTBPONIE3BbejuMyKVkU7c9SNx1VnUjOjV2AY9YFbdXVDCApYu33YYP2CBcgyHzd5g/tDaq35iAsXSOugYTFhoG1CTjUE/k666IL5RW998PBI3MWIeW+xTzifsNY1SYcr0L9qgqEs2ZC1i5Y2M5Bfh+0fy876DLhn6a21zSLAylNrERfzKxF+Qx8deDLQHcKty8Reog3E2vwswDQVeC91ijIOe6bPjQRe3FO8lNAaEx5zHc+oTzq8Ywbe3KTl/fg1FomB7GuE4loicqbg==
Received: from CH0P223CA0002.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:116::21)
 by DS0PR12MB329683.namprd12.prod.outlook.com (2603:10b6:8:4e9::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 12:39:36 +0000
Received: from DSM2EPF0000000C.namprd02.prod.outlook.com
 (2603:10b6:610:116:cafe::19) by CH0P223CA0002.outlook.office365.com
 (2603:10b6:610:116::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Sun, 6
 Dec 2026 12:39:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 DSM2EPF0000000C.mail.protection.outlook.com (10.167.23.6) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sun, 6 Dec 2026 12:39:36 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 04:39:23 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 04:39:19 -0800
From: <mhonap@nvidia.com>
To: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <sumit.semwal@linaro.org>
CC: <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <mhonap@nvidia.com>,
 <linux-cxl@vger.kernel.org>
Subject: [PATCH v2 5/9] vfio/pci: Pass the excluded range of
 vfio_pci_core_do_io_rw() as a range
Date: Sun, 6 Dec 2026 18:08:39 +0530
Message-ID: <20261206123843.1727988-6-mhonap@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000C:EE_|DS0PR12MB329683:EE_
X-MS-Office365-Filtering-Correlation-Id: 505ad676-c895-4e61-50fe-08df5395fc83
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|23010399003|1800799024|36860700016|11063799006|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: WBzGb0EaMYu19SVY51ArwYK8ja/FaSp8VLqfatBE4vLgWovuQicA71K+dt9gdaKCJZT3NwcJKf1ZF7BlGJ6XiP+b6zO45V3Nfm3cmkDDcG2ZEpl9jvFiI63sqw9h5OFxUyqT3dg7OdlmtNGpsHhZJNmqKk12EKQliGCsg7Wan+ny4dYec2zYnL6u7hS9qsvdBbkgrOPc2yVHsljbENakwVsAnG35guM9rEmjdKwIIdu2Vi0XpgurgG/zN0oEpPwVAiF0jmoh8zo8fK8YBkm15UUOMGOFc4jvE/CDVvqd7F2LQdWYU+TdY1hJF9Wl1uN9p8OTPwEtt0KxvG6Z9YSq76LWyyvICaO9CUw/7sLVXnioWEZq+f82v4vIIbuwp8rZU8j6zdq3NIC7ZXR8e15IfKQ/fvePEU9bISaBR9YvY1AkrsN43o4UarXVnokI1MS1cIPYntnfsxsY05rRCRd4ZIwor8PDvTrFo1Zd17Ta/Mu9lg1A1h78qT5zecO0OWy/wV4V2rViXmASOoXnyJ/XN+XVea8/4hdYOV3BbrCrhtuKtmtpY17H7269qUGwBNOm5Cu9mtmQ38NbY1glp5lL6vZs3JUNjrTOjql15tTCYLYdf/zVu33TpL5B/x5MwDjj1qHpo0sQdfwZofT0c2qPG4dybGgbTYpPxppxQ8fk3K+DSxaRAnqplMycIlcm3OEUtVibo5oVg24OWhYt+hghtg==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(23010399003)(1800799024)(36860700016)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Mz8M0o5k7HYpdDmGwYW0AgHeTqxih/+2xBGl3T2WFOcBuZhnYvRN9fQlpSSQQcGCNtT8ouda4PgsXPnAeX9vingmjNfTWlfK93XmVPklKiL4JMyVp8c72P8iXmM3L2Ds/fegAVqiWe+rwvMAKyJZvwblDTbkqVeAWpYY+nNIsbRKKgnTVAJfdZ9Djf3Zmih1t5NpWjc4ftCUcvre1mDxB6Qri2PHvLEgqIGY9i10p6EG/t+dJ2El+CpjZSiAA0z/8qMT2u4sxhuozkX2B2Fw4Q82h7FJZ5EkCqHmWlg9hFRZtEkrBYMh4kzl4x1tOvP7R3kfv3xkmMUsqHcWLlbTWW1bg3PNpSUlcJZg9Y6VxCYtir9wWzbZuTB1meOnrp6Jue+fmE8iYP3uC3vyml95UV2FMgZ/HcAD97htDfybsq2tPIJDgPxRM6tITb8TO1w2
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 12:39:36.0330 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 505ad676-c895-4e61-50fe-08df5395fc83
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: DSM2EPF0000000C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB329683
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

A BAR of a CXL device can hold the HDM decoder registers as well as
the MSI-X table, so vfio_pci_core_do_io_rw() will need more than one
excluded range. Replace x_start and x_end with a struct range, or NULL
for none.

No functional change.
Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/vfio/pci/nvgrace-gpu/main.c |  4 ++--
 drivers/vfio/pci/vfio_pci_rdwr.c    | 34 ++++++++++++++++++-----------
 include/linux/vfio_pci_core.h       |  5 +++--
 3 files changed, 26 insertions(+), 17 deletions(-)

diff --git a/drivers/vfio/pci/nvgrace-gpu/main.c b/drivers/vfio/pci/nvgrace-gpu/main.c
index 40bdb83cd8e4..31e68cd35ba1 100644
--- a/drivers/vfio/pci/nvgrace-gpu/main.c
+++ b/drivers/vfio/pci/nvgrace-gpu/main.c
@@ -788,7 +788,7 @@ nvgrace_gpu_map_and_read(struct nvgrace_gpu_pci_core_device *nvdev,
 		done = vfio_pci_core_do_io_rw(&nvdev->core_device, false,
 					      nvdev->resmem.ioaddr,
 					      buf, offset, mem_count,
-					      0, 0, false, VFIO_PCI_IO_WIDTH_8);
+					      NULL, false, VFIO_PCI_IO_WIDTH_8);
 		if (done < 0)
 			ret = done;
 	}
@@ -929,7 +929,7 @@ nvgrace_gpu_map_and_write(struct nvgrace_gpu_pci_core_device *nvdev,
 		done = vfio_pci_core_do_io_rw(&nvdev->core_device, false,
 					      nvdev->resmem.ioaddr,
 					      (char __user *)buf, pos, mem_count,
-					      0, 0, true, VFIO_PCI_IO_WIDTH_8);
+					      NULL, true, VFIO_PCI_IO_WIDTH_8);
 		if (done < 0)
 			ret = done;
 	}
diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c b/drivers/vfio/pci/vfio_pci_rdwr.c
index 5cd033b78093..36ad643f7196 100644
--- a/drivers/vfio/pci/vfio_pci_rdwr.c
+++ b/drivers/vfio/pci/vfio_pci_rdwr.c
@@ -127,17 +127,19 @@ VFIO_IORDWR(32)
 VFIO_IORDWR(64)
 
 /*
- * Read or write from an __iomem region (MMIO or I/O port) with an excluded
- * range which is inaccessible.  The excluded range drops writes and fills
- * reads with -1.  This is intended for handling MSI-X vector tables and
+ * Read or write from an __iomem region (MMIO or I/O port) with an optional
+ * excluded range which is inaccessible.  The excluded range drops writes and
+ * fills reads with -1.  This is intended for handling MSI-X vector tables and
  * leftover space for ROM BARs.
  */
 ssize_t vfio_pci_core_do_io_rw(struct vfio_pci_core_device *vdev, bool test_mem,
 			       void __iomem *io, char __user *buf,
-			       loff_t off, size_t count, size_t x_start,
-			       size_t x_end, bool iswrite,
+			       loff_t off, size_t count,
+			       const struct range *excluded, bool iswrite,
 			       enum vfio_pci_io_width max_width)
 {
+	u64 x_start = excluded ? excluded->start : 0;
+	u64 x_end = excluded ? excluded->end + 1 : 0;
 	ssize_t done = 0;
 	int ret;
 
@@ -204,7 +206,7 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
 	struct pci_dev *pdev = vdev->pdev;
 	loff_t pos = *ppos & VFIO_PCI_OFFSET_MASK;
 	int bar = VFIO_PCI_OFFSET_TO_INDEX(*ppos);
-	size_t x_start = 0, x_end = 0;
+	struct range x, *excluded = NULL;
 	resource_size_t end;
 	void __iomem *io;
 	struct resource *res = &vdev->pdev->resource[bar];
@@ -224,20 +226,25 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
 	count = min(count, (size_t)(end - pos));
 
 	if (bar == PCI_ROM_RESOURCE) {
+		size_t rom_start;
+
 		/*
 		 * The ROM can fill less space than the BAR, so we start the
 		 * excluded range at the end of the actual ROM.  This makes
 		 * filling large ROM BARs much faster.
 		 */
 		if (pci_resource_start(pdev, bar)) {
-			io = pci_map_rom(pdev, &x_start);
+			io = pci_map_rom(pdev, &rom_start);
 		} else {
 			io = ioremap(pdev->rom, pdev->romlen);
-			x_start = pdev->romlen;
+			rom_start = pdev->romlen;
 		}
 		if (!io)
 			return -ENOMEM;
-		x_end = end;
+		if (rom_start < end) {
+			x = DEFINE_RANGE(rom_start, end - 1);
+			excluded = &x;
+		}
 
 		/*
 		 * Certain devices (e.g. Intel X710) don't support qword
@@ -257,12 +264,13 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
 	}
 
 	if (bar == vdev->msix_bar) {
-		x_start = vdev->msix_offset;
-		x_end = vdev->msix_offset + vdev->msix_size;
+		x = DEFINE_RANGE(vdev->msix_offset,
+				 vdev->msix_offset + vdev->msix_size - 1);
+		excluded = &x;
 	}
 
 	done = vfio_pci_core_do_io_rw(vdev, res->flags & IORESOURCE_MEM, io, buf, pos,
-				      count, x_start, x_end, iswrite, max_width);
+				      count, excluded, iswrite, max_width);
 
 	if (done >= 0)
 		*ppos += done;
@@ -336,7 +344,7 @@ ssize_t vfio_pci_vga_rw(struct vfio_pci_core_device *vdev, char __user *buf,
 	 * to the memory enable bit in the command register.
 	 */
 	done = vfio_pci_core_do_io_rw(vdev, false, iomem, buf, off, count,
-				      0, 0, iswrite, VFIO_PCI_IO_WIDTH_4);
+				      NULL, iswrite, VFIO_PCI_IO_WIDTH_4);
 
 	vga_put(vdev->pdev, rsrc);
 
diff --git a/include/linux/vfio_pci_core.h b/include/linux/vfio_pci_core.h
index 2f3fa2787737..d311534b185d 100644
--- a/include/linux/vfio_pci_core.h
+++ b/include/linux/vfio_pci_core.h
@@ -18,6 +18,7 @@
 #include <linux/uuid.h>
 #include <linux/notifier.h>
 #include <linux/pm.h>
+#include <linux/range.h>
 
 #ifndef VFIO_PCI_CORE_H
 #define VFIO_PCI_CORE_H
@@ -196,8 +197,8 @@ void vfio_pci_core_disable(struct vfio_pci_core_device *vdev);
 void vfio_pci_core_finish_enable(struct vfio_pci_core_device *vdev);
 ssize_t vfio_pci_core_do_io_rw(struct vfio_pci_core_device *vdev, bool test_mem,
 			       void __iomem *io, char __user *buf,
-			       loff_t off, size_t count, size_t x_start,
-			       size_t x_end, bool iswrite,
+			       loff_t off, size_t count,
+			       const struct range *excluded, bool iswrite,
 			       enum vfio_pci_io_width max_width);
 bool __vfio_pci_memory_enabled(struct vfio_pci_core_device *vdev);
 bool vfio_pci_core_range_intersect_range(loff_t buf_start, size_t buf_cnt,
-- 
2.53.0

