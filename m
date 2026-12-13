Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C20606A330
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 18:57:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=T7Nh/85u
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A8DB010E7E3;
	Sun, 13 Dec 2026 18:57:13 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010055.outbound.protection.outlook.com [52.101.85.55])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0ECB210E7D8
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 18:57:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z68oRfLcnQ4kKGHL0oRkscpk1xKfZoORSeakhXX9xgb1k/QyQY9OXu4EwlYPMgp6Jv96NCD+1BZlcYxiDXoVoW1ZAVU41EmqU346md7WXiQbaBjzQyoKrQ/2A9likbybEc1rTr1FQOL0TnurkGfx6H/sR2AhtsDmnFw3WFAZxe8JiXVKhvEOizHHltYcDTDhJOrdAVDUgCf7W7uaa9A2mft9YWgMi+bjR/8/bhryGYxvZZ8h6Wm99TgG8vRbtQkSBRrxtbGO3VXVy7NEqgg6olzqpGvLvZlYvH/t+Ylko2YpN9h/wgC/QVXtZFghyCFV1wR2iw678pPcQBb6SOc1NQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qnYJPtXLwj7iXU316JCwOcBIpTEt3RPg53w7eJec3u4=;
 b=sTrIorLoQPghJHaE/+CtQcnc7gQ8kOwxp0bTyHJanJSzUgTmb3P3DIK9jke3oORiHFI0MIon3+sBXep5Q+ESMlfDAR6rfKL7GxtKtS9GA9edq8EJ1WbgbmO8rFtpGneXlPQG22hL7DMVBKW7BZopRVR8wiOn0+oXWguVs7UenF5kRq3H50kLbCpZ57u/EwSnYKty3R/CHv2wnjm3RKY2pDFmD8VmmKei1ehqni4Q+sRWCZVLtekv7Br2cyK7fV9GbDrogPtALrTJfRmwaRrn2O5CL1mGh+DYxrnaKYRdAf40aGk0S60hNiXWO4xt1J3JVXfWiJuD/a+gAKSf7O6w1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qnYJPtXLwj7iXU316JCwOcBIpTEt3RPg53w7eJec3u4=;
 b=T7Nh/85useHRRwju6s4IE/v8xkwIMQ3dHNPHSI5f3Y7KASfZDPyNOsLBWpJOo3PS1flenoR7xCpXEzUom15fKyJVYchgbP//fp85SjPhcblJ1UWdmQRc8eX2ORD7/cluuif48GDJnMSawW5iDXdPoVB8I1rA3H60zJkO5TXhPmn8kVwMjNUhkosjUrsQwMui5dBFiYxNkSSi7wbRsdgacZtVzoNkEpP/YP73bvxa6ifYIQhsvXJIjFjhMwMjlqzjqJSpovx7nQ7uUmFh+8UM2Dbs79I4Lm7SnD+76wrG8fMtMfFBWV0TGKwyCnbk/M22o7xYStDbh2FKiMywwbyZbw==
Received: from CH0PR03CA0343.namprd03.prod.outlook.com (2603:10b6:610:11a::14)
 by LV0PR12MB999093.namprd12.prod.outlook.com (2603:10b6:408:32e::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 13 Dec
 2026 18:56:59 +0000
Received: from CH2PEPF000166BE.namprd04.prod.outlook.com
 (2603:10b6:610:11a:cafe::96) by CH0PR03CA0343.outlook.office365.com
 (2603:10b6:610:11a::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 18:56:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CH2PEPF000166BE.mail.protection.outlook.com (10.167.252.8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 18:56:59 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 10:56:47 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 10:56:43 -0800
From: <mhonap@nvidia.com>
To: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <piotr.piorkowski@intel.com>,
 <sumit.semwal@linaro.org>
CC: <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-cxl@vger.kernel.org>, Manish Honap
 <mhonap@nvidia.com>
Subject: [PATCH v3 7/9] vfio/pci: Take a list of excluded ranges in
 vfio_pci_core_do_io_rw()
Date: Mon, 14 Dec 2026 00:25:55 +0530
Message-ID: <20261213185557.4160807-8-mhonap@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF000166BE:EE_|LV0PR12MB999093:EE_
X-MS-Office365-Filtering-Correlation-Id: 13d98e02-718c-4044-b6b4-08df594addb4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|22082099003|18002099003|10067099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: kbcirQTRRS2HIG9ZrEb48Z3pPKZtjnkgCvQgYptAN7YOOzEHXutRm9N43GOBl9zWguIm8j8tURqy/JRk4S2H/GlxU0rNxjUpWraektWJ35mAxh1NL8SA1WNh2tTuWq2g62F16eLvi0oTAfd8Oq8q3SO87ZPKO16Mn2DZ42vR2bb/uQMhzI8tuhJs+ytomgp5DwhmmjrUwOkOtim1DJufmIjDbqmE7YcqOn/yMVCtUXZaA/seR2LSnDKs3J3YJQqA84v61snhKyZkb1pfH2IDl/p4SWfqY7W6W8T+Z2fp2pFbUlWFp1U3LSqEjWALuvWgs8fZf9JyLWBJqOLW2dxiOgpPAmdpV8m/vihNb/M9dK8BTyeMvb0Ai/2HJMgK7TEP2SyYfjyXRfK64JCZN6Zee7W4nNxjVS8nftHF6bjiHreBGt2whSeFbAVZYP7mNsTo0US0/i2cgGFf/GQ8DIlMrzN3U/KXZGBtqOwAn/s0wBmrKyILdmlAdAvkL6LNcv/tFHdFvZi4BEqZ4JzNIScwVmD8HErH8drEfEQime/hatOF9OxuqhmWNCk45plGuo5BQc5LUsQ0N5aGWjEN7OEZ6Wnbgiv8PlvbvDWZaZq4T7G8+h1xotFM2eYHHchDOr40druTE4rZ75W15Cvfz7vQwlADk72I0i2qRfbdp56gtojzBy1/fHIs72aUA4ms1kJ2m5hcgQcCtiKF+fPo7BaknQ==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 25lfVETakgknG7hK8uYZGp4G9zy4r1QgWe1vtraaXwoBy5I/IxweXkWynm//lJte21nQfEodfF7vnk6d168y+I7d2h5rxaNC3elbzBnuK6XCmuQ3KD8XG8JD4eUlPX1iLVJHfKXJkJELUCQ7rX0DzrUuTrMhWremJFSXsoq48wCMFoWvFKvDntTPOMNidT3lFU0mbpztMo8317SWyac783E5z8zvpOYKDc3+hKHuECZZQQFsgPCVJ6jQRR/ZhtE/UjCyKG5wziqUq4YgzmzUEE5oR2En4tVypV0iNABZo8UTcN1+nU97mDOigMgvlbw49yFlFutz3v1yxrd+jK/uyptwnF5DRbAjKV962zOzSd1jQNS8ikPhftWB14f6+bervHKUn6hyljKyO+bYgAjctMDEjPhjdz+CWYMeD+8bVD+8sn/8w+T/podyrbEr95hG
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 18:56:59.0471 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 13d98e02-718c-4044-b6b4-08df594addb4
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF000166BE.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB999093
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

vfio-cxl will exclude the HDM decoder registers of a CXL device from
writes only, in a BAR that can also hold the MSI-X table.

Take a list of struct vfio_pci_excluded_range, sorted by start, in
place of the single range. Each entry says whether reads, writes or
both are excluded. vfio_pci_bar_rw() passes a one-entry list built on
the stack; VGA and nvgrace-gpu pass NULL.

No functional change.

Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/vfio/pci/vfio_pci_rdwr.c | 85 ++++++++++++++++++++------------
 include/linux/vfio_pci_core.h    | 11 ++++-
 2 files changed, 64 insertions(+), 32 deletions(-)

diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c b/drivers/vfio/pci/vfio_pci_rdwr.c
index b5d54b818b29..ea014e981d1f 100644
--- a/drivers/vfio/pci/vfio_pci_rdwr.c
+++ b/drivers/vfio/pci/vfio_pci_rdwr.c
@@ -172,42 +172,61 @@ static ssize_t __vfio_pci_do_io_rw(struct vfio_pci_core_device *vdev,
 	return done;
 }
 
+static int vfio_pci_fill_reads(char __user *buf, size_t len)
+{
+	u8 val = 0xFF;
+
+	for (size_t i = 0; i < len; i++)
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
-			if (ret < 0)
-				return ret;
+	if (excluded) {
+		list_for_each_entry(x, excluded, entry) {
+			if (!(x->flags & flag) || x->range.end < pos)
+				continue;
+			if (x->range.start >= end)
+				break;
+
+			if (pos < x->range.start) {
+				len = x->range.start - pos;
+				ret = __vfio_pci_do_io_rw(vdev, test_mem, io,
+							  buf + pos - off,
+							  pos, len, iswrite,
+							  max_width);
+				if (ret < 0)
+					return ret;
+				pos += len;
+			}
+
+			len = min(end, x->range.end + 1) - pos;
+			if (!iswrite) {
+				ret = vfio_pci_fill_reads(buf + pos - off, len);
+				if (ret)
+					return ret;
+			}
 			pos += len;
 		}
-
-		len = min(end, excluded->end + 1) - pos;
-		if (!iswrite) {
-			u8 val = 0xFF;
-			size_t i;
-
-			for (i = 0; i < len; i++)
-				if (copy_to_user(buf + pos - off + i, &val, 1))
-					return -EFAULT;
-		}
-		pos += len;
 	}
 
 	if (pos < end) {
@@ -227,7 +246,10 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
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
@@ -263,8 +285,8 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
 		if (!io)
 			return -ENOMEM;
 		if (rom_start < end) {
-			x = DEFINE_RANGE(rom_start, end - 1);
-			excluded = &x;
+			x.range = DEFINE_RANGE(rom_start, end - 1);
+			list_add(&x.entry, &excluded);
 		}
 
 		/*
@@ -282,16 +304,17 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
 			done = PTR_ERR(io);
 			goto out;
 		}
-	}
 
-	if (bar == vdev->msix_bar) {
-		x = DEFINE_RANGE(vdev->msix_offset,
-				 vdev->msix_offset + vdev->msix_size - 1);
-		excluded = &x;
+		if (bar == vdev->msix_bar) {
+			x.range = DEFINE_RANGE(vdev->msix_offset,
+					       vdev->msix_offset +
+					       vdev->msix_size - 1);
+			list_add(&x.entry, &excluded);
+		}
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

