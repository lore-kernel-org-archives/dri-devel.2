Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA0B4606A335
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jIcFCl2/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F4D3112005;
	Wed,  2 Dec 2026 09:33:55 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011018.outbound.protection.outlook.com
 [40.93.194.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 707EF112002
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 09:33:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E70LqytwMdsLaXN2E9zQDc17+JRU3raoDSa81+3stWUna2+Ji0CKURfMj4hN3javX83liBkmtgGu+VPGfn9R7YWqjBuR7i7FL8VE0s6/nDkOdDQWXl92mRFS4noQGXSa2rRuH6Z8ANXKDGK9z7K23OgCSqsApkz0zGArEQVdZbFaJNvfEivQJ9s2UY7MmbeooCuh6Vxk4ts+D29LvAjFPXFnQIUl5MD0EZHF3t9YMQKdsv9u53uL6wn5mGUVbdwUtgNc3zusNTM3mkZ/Gj0FMAE+j7aQGkTsMrQzaKGqHOD7YeIY2OnT/HdnpRtwUP2Ico4SdyMAAc5C5pvCKImJrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2l1O6m2l7BIh950F3CI+XyDXyn6/YYJR1Ic90iiA8yM=;
 b=p/Blbue32e7XoDibozEQfCKP+BTYJ8CCBPb7pOr/b7DZ4m1AKyNmN8y9vEFUE3itUx3z7FvED0t8KKsaIeEFFTM9ouehbcsbipfql9RTZ4mSEgrRmisL/GYdZc6czJds3cGwXhy5oQky8zQKuFkl2a3NMkm0ou5AohOd9VCNndRsZzoi00LbzKn8ChToWL4PH/Wnl22+lwqAmYSgzJkHqgkvdGxRjupR7fKbgorOZoWirPlebNgAl8lj3uRgK36Nb13jOaBqU3np/aqWHqEPK20OFciAhiZ9hbC5k7dTWlW2HbPKw+vZxOBuI7Pzot2Iu/RqB6Qr18JPw9BTrcFcsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2l1O6m2l7BIh950F3CI+XyDXyn6/YYJR1Ic90iiA8yM=;
 b=jIcFCl2/JBV4WoBo6pX1mQsP9nH1WaYjr0nv4cotia5wlmi5nM3lQIel9+rGcDdVrQgQCL2Uz/6nOT4KunnXnu2hACqHUiGbBKj8p1Bok3Vd3D/k0ff6PNnopoKmuBSYOHG40tKMrKv9kt3f3TCpXGi8j+pJCbBBPbD6OG4z+QAhL4yNqUg0NIzczsQZCHq4wxYxq0hGlKFycG8Ah4Q+7T7apjVVWPgW7hrWhzx9IlbSAt0zCu+bOC6Gqzyv/P1KT3ZFyJzxK0I+0guAl6+wQ2LE3h2Bv5rnQjqX7EDRJMn25Lh/AcFJz8ZjHaSSKo0CNtrDZTl+uVLxiBQedJe1jw==
Received: from PH7P223CA0015.NAMP223.PROD.OUTLOOK.COM (2603:10b6:510:338::11)
 by SA1PR12MB6704.namprd12.prod.outlook.com (2603:10b6:806:254::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:33:41 +0000
Received: from PH7PEPF0000000F.namprd21.prod.outlook.com
 (2603:10b6:510:338:cafe::48) by PH7P223CA0015.outlook.office365.com
 (2603:10b6:510:338::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 09:33:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 PH7PEPF0000000F.mail.protection.outlook.com (10.167.243.102) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Wed, 2 Dec 2026 09:33:40 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 01:33:22 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 01:33:18 -0800
From: <mhonap@nvidia.com>
To: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <sumit.semwal@linaro.org>
CC: <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <mhonap@nvidia.com>,
 <linux-cxl@vger.kernel.org>
Subject: [PATCH 1/5] vfio/pci: Move the excluded windows out of
 vfio_pci_core_do_io_rw()
Date: Wed, 2 Dec 2026 15:02:46 +0530
Message-ID: <20261202093250.1683744-2-mhonap@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: PH7PEPF0000000F:EE_|SA1PR12MB6704:EE_
X-MS-Office365-Filtering-Correlation-Id: 73576650-27b5-4621-07b3-08df505759df
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|1800799024|376014|36860700016|11063799006|18002099003|261009223027099003|22082099003|260925021911599003|56012099006|10067099003|260925022911599003|260925021311599003|261102130727099003|261021123027099003|261102123227099003|261026121527099003|261021121427099003|261028144727099003|261022105027099003|261022075727099003|261026140227099003|261022115727099003;
X-Microsoft-Antispam-Message-Info: YOVn+eDnJtsllRn9BqaETOp4VGJC1HJDRqwkDB8vVjgnuIZLNV8aqZ3u8LVQezshE344ZhGGn0ROmBn2VZ4zdMsy+xYL9JY1+YBlLCEX+VWaweRZO2mP1tbCE+ev6zhLLoUhUf5Wm/Cd+GeCcjjX/+JkG9PGWf4NR32o4mGnhl7uepeBTs0FHVECynQWMWAkn4L8VRn9+4ZXOLWwVamzlVH/Lptr+yWq0z8D90ZWA+JM17FWIKHFv7YSycPjCGBd+1pirMwRYFCbemDMG2ir4o7A/Yvind7fek2n8lo/+ejEvKTSB1b60rK67dcJJOyXHMUbRB1giS8AZ7AglOHDxVTmlAoorWC1igbJS6WmuNC3xXUJYWNUMjmMrLcQk1F7iHAA9YsdDXIZ+IFCZ2D1L3VL27JVoILSvsaeiFoW3RJHe2V7FxeTAzzUUmzZ3kICOW+ZsviRi3DUWKdZdh7Q4JX3GvPD/invLmLhFBdF/gd84OiL8hLjm5ZGTgLPZRT41iNeUqGwFXWriSnstV675drsEIpEtEmso7zwnkzGK4eWfPvhQ7+9lfwQwfhki3Fslbusx+Q8KFvrH6s2Yjfva8aDzvZL5ECebcjRMvRTKr0z4cxb4sEym4BdDh+gpA4yA66UyKnuCw3ldsPNSLcaWJhhSeAU4VZI9nqYiKQJoOmvdY4nH+V2BMqkBk+O2nRn/C3kBVKKKhCKs5mEOtbyNw==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(1800799024)(376014)(36860700016)(11063799006)(18002099003)(261009223027099003)(22082099003)(260925021911599003)(56012099006)(10067099003)(260925022911599003)(260925021311599003)(261102130727099003)(261021123027099003)(261102123227099003)(261026121527099003)(261021121427099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026140227099003)(261022115727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: cV9W91TCOo8evT3aJTIB1c32NBzK5Xgoz98WQpjOLOm/y7sIF79XbqQbAfqrYkaNtrKe1D+kuN3Vfqn3XQGV+hJAMc0QB3r7ByNZ0yBtxo8GSLsWb+VhQpYpV0XYBKWCcU5UU/gWAcOpYfJu3XoJU7sYDpcSwAz/vOCzvjvCXLwwWiTJR4VqwkQpALjatBDU4FN5OkWdbQxovBItAVGmcIPeEic7yGMQxNunfBs3s0iA8EJndwHYCj7v5j3QwzWlNF0at5tRQx4+rHilaDfo2Sic62Kn0odzJA0tfFfJoVC5Cb2PozDxf6oD9z99n+n03iwYhB5f8/AyGaKYd81lY8Z2cdXJc8d2+LhteR8sCAeQwHMyf0QdvU7tNGSs6K5OJFlk+PSyme8sT3m034afnRtKdNE7UdlmzUpbJdG6TeYY3gtoFqBLbwlLYpeUcMx9
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:33:40.9586 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 73576650-27b5-4621-07b3-08df505759df
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: PH7PEPF0000000F.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6704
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

vfio_pci_core_do_io_rw() fills reads with 0xff and drops writes in one
excluded window given by its caller. vfio_pci_bar_rw() sets it to the
MSI-X table or to the part of a ROM BAR past the ROM image.
vfio_pci_vga_rw() and nvgrace-gpu pass an empty window.

The next patch for vfio-cxl series puts the MSI-X table on
a per-BAR list of excluded ranges, and a BAR can then have more than one
such range (CXL component register region range)

Add a helper in vfio_pci_bar_rw() that sends the bytes before a range to
the device in a call of their own, so no device access runs into the
range, and fills or drops the bytes of the range. Use it for the MSI-X
table and for the ROM BAR past the ROM image. Remove the window
arguments from vfio_pci_core_do_io_rw() and its callers.

No functional change.

Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/vfio/pci/nvgrace-gpu/main.c |   4 +-
 drivers/vfio/pci/vfio_pci_rdwr.c    | 115 ++++++++++++++++++----------
 include/linux/vfio_pci_core.h       |   3 +-
 3 files changed, 76 insertions(+), 46 deletions(-)

diff --git a/drivers/vfio/pci/nvgrace-gpu/main.c b/drivers/vfio/pci/nvgrace-gpu/main.c
index 5ddec340b73b..432f6b9c2842 100644
--- a/drivers/vfio/pci/nvgrace-gpu/main.c
+++ b/drivers/vfio/pci/nvgrace-gpu/main.c
@@ -787,7 +787,7 @@ nvgrace_gpu_map_and_read(struct nvgrace_gpu_pci_core_device *nvdev,
 		ret = vfio_pci_core_do_io_rw(&nvdev->core_device, false,
 					     nvdev->resmem.ioaddr,
 					     buf, offset, mem_count,
-					     0, 0, false, VFIO_PCI_IO_WIDTH_8);
+					     false, VFIO_PCI_IO_WIDTH_8);
 	}
 
 	return ret;
@@ -925,7 +925,7 @@ nvgrace_gpu_map_and_write(struct nvgrace_gpu_pci_core_device *nvdev,
 		ret = vfio_pci_core_do_io_rw(&nvdev->core_device, false,
 					     nvdev->resmem.ioaddr,
 					     (char __user *)buf, pos, mem_count,
-					     0, 0, true, VFIO_PCI_IO_WIDTH_8);
+					     true, VFIO_PCI_IO_WIDTH_8);
 	}
 
 	return ret;
diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c b/drivers/vfio/pci/vfio_pci_rdwr.c
index df8848087681..68008f28bcbe 100644
--- a/drivers/vfio/pci/vfio_pci_rdwr.c
+++ b/drivers/vfio/pci/vfio_pci_rdwr.c
@@ -12,6 +12,7 @@
 
 #include <linux/fs.h>
 #include <linux/pci.h>
+#include <linux/range.h>
 #include <linux/uaccess.h>
 #include <linux/io.h>
 #include <linux/vfio.h>
@@ -126,66 +127,41 @@ VFIO_IORDWR(16)
 VFIO_IORDWR(32)
 VFIO_IORDWR(64)
 
-/*
- * Read or write from an __iomem region (MMIO or I/O port) with an excluded
- * range which is inaccessible.  The excluded range drops writes and fills
- * reads with -1.  This is intended for handling MSI-X vector tables and
- * leftover space for ROM BARs.
- */
+/* Read or write from an __iomem region (MMIO or I/O port) */
 ssize_t vfio_pci_core_do_io_rw(struct vfio_pci_core_device *vdev, bool test_mem,
 			       void __iomem *io, char __user *buf,
-			       loff_t off, size_t count, size_t x_start,
-			       size_t x_end, bool iswrite,
+			       loff_t off, size_t count, bool iswrite,
 			       enum vfio_pci_io_width max_width)
 {
 	ssize_t done = 0;
 	int ret;
 
 	while (count) {
-		size_t fillable, filled;
-
-		if (off < x_start)
-			fillable = min(count, (size_t)(x_start - off));
-		else if (off >= x_end)
-			fillable = count;
-		else
-			fillable = 0;
+		size_t filled;
 
-		if (fillable >= 8 && !(off % 8) && max_width >= 8) {
+		if (count >= 8 && !(off % 8) && max_width >= 8) {
 			ret = vfio_pci_iordwr64(vdev, iswrite, test_mem,
 						io, buf, off, &filled);
 			if (ret)
 				return ret;
 
-		} else if (fillable >= 4 && !(off % 4) && max_width >= 4) {
+		} else if (count >= 4 && !(off % 4) && max_width >= 4) {
 			ret = vfio_pci_iordwr32(vdev, iswrite, test_mem,
 						io, buf, off, &filled);
 			if (ret)
 				return ret;
 
-		} else if (fillable >= 2 && !(off % 2) && max_width >= 2) {
+		} else if (count >= 2 && !(off % 2) && max_width >= 2) {
 			ret = vfio_pci_iordwr16(vdev, iswrite, test_mem,
 						io, buf, off, &filled);
 			if (ret)
 				return ret;
 
-		} else if (fillable) {
+		} else {
 			ret = vfio_pci_iordwr8(vdev, iswrite, test_mem,
 					       io, buf, off, &filled);
 			if (ret)
 				return ret;
-
-		} else {
-			/* Fill reads with -1, drop writes */
-			filled = min(count, (size_t)(x_end - off));
-			if (!iswrite) {
-				u8 val = 0xFF;
-				size_t i;
-
-				for (i = 0; i < filled; i++)
-					if (copy_to_user(buf + i, &val, 1))
-						return -EFAULT;
-			}
 		}
 
 		count -= filled;
@@ -198,17 +174,55 @@ ssize_t vfio_pci_core_do_io_rw(struct vfio_pci_core_device *vdev, bool test_mem,
 }
 EXPORT_SYMBOL_GPL(vfio_pci_core_do_io_rw);
 
+static ssize_t vfio_pci_excluded_range_rw(struct vfio_pci_core_device *vdev,
+					  bool test_mem, void __iomem *io,
+					  char __user *buf, loff_t pos,
+					  size_t count, const struct range *x,
+					  bool iswrite,
+					  enum vfio_pci_io_width max_width)
+{
+	size_t before = 0, len, i;
+	ssize_t ret;
+
+	if (pos < x->start) {
+		before = min_t(u64, count, x->start - pos);
+		ret = vfio_pci_core_do_io_rw(vdev, test_mem, io, buf, pos,
+					     before, iswrite, max_width);
+		if (ret < 0)
+			return ret;
+		if (before == count)
+			return before;
+		pos += before;
+		buf += before;
+		count -= before;
+	}
+
+	if (pos > x->end)
+		return before;
+
+	len = min_t(u64, count, x->end - pos + 1);
+	if (!iswrite) {
+		u8 val = 0xFF;
+
+		for (i = 0; i < len; i++)
+			if (copy_to_user(buf + i, &val, 1))
+				return -EFAULT;
+	}
+
+	return before + len;
+}
+
 ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
 			size_t count, loff_t *ppos, bool iswrite)
 {
 	struct pci_dev *pdev = vdev->pdev;
 	loff_t pos = *ppos & VFIO_PCI_OFFSET_MASK;
 	int bar = VFIO_PCI_OFFSET_TO_INDEX(*ppos);
-	size_t x_start = 0, x_end = 0;
 	resource_size_t end;
 	void __iomem *io;
 	struct resource *res = &vdev->pdev->resource[bar];
-	ssize_t done;
+	bool test_mem = res->flags & IORESOURCE_MEM;
+	ssize_t done = 0, ret;
 	enum vfio_pci_io_width max_width = VFIO_PCI_IO_WIDTH_8;
 
 	if (pci_resource_start(pdev, bar))
@@ -224,20 +238,21 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
 	count = min(count, (size_t)(end - pos));
 
 	if (bar == PCI_ROM_RESOURCE) {
+		size_t rom_len;
+
 		/*
 		 * The ROM can fill less space than the BAR, so we start the
 		 * excluded range at the end of the actual ROM.  This makes
 		 * filling large ROM BARs much faster.
 		 */
 		if (pci_resource_start(pdev, bar)) {
-			io = pci_map_rom(pdev, &x_start);
+			io = pci_map_rom(pdev, &rom_len);
 		} else {
 			io = ioremap(pdev->rom, pdev->romlen);
-			x_start = pdev->romlen;
+			rom_len = pdev->romlen;
 		}
 		if (!io)
 			return -ENOMEM;
-		x_end = end;
 
 		/*
 		 * Certain devices (e.g. Intel X710) don't support qword
@@ -248,6 +263,14 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
 		 * worked reliably for years before qword access is enabled.
 		 */
 		max_width = VFIO_PCI_IO_WIDTH_4;
+
+		if (rom_len < end) {
+			struct range x = DEFINE_RANGE(rom_len, end - 1);
+
+			done = vfio_pci_excluded_range_rw(vdev, test_mem, io, buf,
+							  pos, count, &x, iswrite,
+							  max_width);
+		}
 	} else {
 		io = vfio_pci_core_get_iomap(vdev, bar);
 		if (IS_ERR(io)) {
@@ -257,12 +280,20 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
 	}
 
 	if (bar == vdev->msix_bar) {
-		x_start = vdev->msix_offset;
-		x_end = vdev->msix_offset + vdev->msix_size;
+		u64 start = vdev->msix_offset;
+		struct range x = DEFINE_RANGE(start,
+					      start + vdev->msix_size - 1);
+
+		done = vfio_pci_excluded_range_rw(vdev, test_mem, io, buf, pos,
+						  count, &x, iswrite, max_width);
 	}
 
-	done = vfio_pci_core_do_io_rw(vdev, res->flags & IORESOURCE_MEM, io, buf, pos,
-				      count, x_start, x_end, iswrite, max_width);
+	if (done >= 0) {
+		ret = vfio_pci_core_do_io_rw(vdev, test_mem, io, buf + done,
+					     pos + done, count - done, iswrite,
+					     max_width);
+		done = ret < 0 ? ret : done + ret;
+	}
 
 	if (done >= 0)
 		*ppos += done;
@@ -336,7 +367,7 @@ ssize_t vfio_pci_vga_rw(struct vfio_pci_core_device *vdev, char __user *buf,
 	 * to the memory enable bit in the command register.
 	 */
 	done = vfio_pci_core_do_io_rw(vdev, false, iomem, buf, off, count,
-				      0, 0, iswrite, VFIO_PCI_IO_WIDTH_4);
+				      iswrite, VFIO_PCI_IO_WIDTH_4);
 
 	vga_put(vdev->pdev, rsrc);
 
diff --git a/include/linux/vfio_pci_core.h b/include/linux/vfio_pci_core.h
index dc25f737fe93..e472777afc16 100644
--- a/include/linux/vfio_pci_core.h
+++ b/include/linux/vfio_pci_core.h
@@ -197,8 +197,7 @@ void vfio_pci_core_disable(struct vfio_pci_core_device *vdev);
 void vfio_pci_core_finish_enable(struct vfio_pci_core_device *vdev);
 ssize_t vfio_pci_core_do_io_rw(struct vfio_pci_core_device *vdev, bool test_mem,
 			       void __iomem *io, char __user *buf,
-			       loff_t off, size_t count, size_t x_start,
-			       size_t x_end, bool iswrite,
+			       loff_t off, size_t count, bool iswrite,
 			       enum vfio_pci_io_width max_width);
 bool __vfio_pci_memory_enabled(struct vfio_pci_core_device *vdev);
 bool vfio_pci_core_range_intersect_range(loff_t buf_start, size_t buf_cnt,
-- 
2.53.0

