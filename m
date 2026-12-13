Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51CEC606A338
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 18:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XZGgcp+L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B3EED10E7A7;
	Sun, 13 Dec 2026 18:57:06 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010065.outbound.protection.outlook.com [52.101.61.65])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 860C410E7CA
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 18:57:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WApzsNxGBkvVGuviyRrEiPtPuLHa/qg3ZR1B8qsxak0gcsyW7D73LyFxuKoO2a5A9stZ0WWpMhp3rBpmFV3IIa3OoL/4is4CMGYItxlsfJkMx7leOoCPnvVFsQLF42pN/NTLiVcFCJA7qgO3VJm0EfsgUofYnO6FFvHQn+BCwe4b8pD1Tx5WUSDYUyxB+kBcuVe1DzN7G2rmojFqplbnEpqA5ttB+s2gUixFV51DNIB2RpE/iz39jPX2yuwwUH/BmFc13C5QEqFI3kOpXMW77WiLYXUaQMQOhhcSYsblwQljGJJmkH6KaAJN9+4UL2JIVbZ/9Kp9Q6n8bRJCiIygQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0z9CKbVtdhnrH2hpp0zx/vHyO1OkeC8VQ5BofsKNkDw=;
 b=gq4XYjdPqcFIkXQjN3ywoHEqkwK1kUSnhk6gjVR8KQoYbH/MYuB1pj68ZNIuDKH+7tBLU+Qtka6ssGT7H6Eh3+zDyjv75mo0MXZwR/dzXagwdohYX6ubkAGWm4C/afJCoEMNtkwlUeAaI0pGVnbj6K7yrEDKj4dTBwjnMTmZybWVDbNPjkxsQh0+9JVMFfP/ir0awY7ylLz1SZpubRG3dTONXPHE03VQWtsL75gvGEcvyN+4Zm8jDVlYDSEaJgROEFE/lHdrDVnJ2SWwdS+cQzo4RJ3vYtGFgV+a6G65rEQuhw/kP4UP5Dr7sgmfw17Z5MgT8ZxB7NGehU7g2ZAOaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0z9CKbVtdhnrH2hpp0zx/vHyO1OkeC8VQ5BofsKNkDw=;
 b=XZGgcp+L8KHHld6N97/JLFBAYpjjPxrhSq/0yaC7WH5ASBz0H0j5o6Ujv5fAVauML5w1Q62WraWp38hZratO6t+NEhUs+/wZs6vDLxRzBZmVnHYwr1UGeVLxiFy3kANcDh9sRI53wfaTi6KstwT7VrzPZsoDGqyXXgYZ/LOCc+ZcCqsfl8PCbN30F68e4jNa6CkvN8Tu43i6/MbLfZJU6lp/Yy+zYuTg2i7dkqVjvzSUSLOtbdckn6HZucvTdKYHrGxkGnOLFfd0f1Xov3mx2CQf5tCP5OCSUE5No0JxMP/D+kCKh1u3VwS0f0Xt7KcRc57BHmyi8IHTkGN+mD+sjQ==
Received: from BN9PR03CA0598.namprd03.prod.outlook.com (2603:10b6:408:10d::33)
 by MW4PR12MB7263.namprd12.prod.outlook.com (2603:10b6:303:226::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 18:56:56 +0000
Received: from BN7PEPF000000A9.namprd05.prod.outlook.com
 (2603:10b6:408:10d:cafe::a2) by BN9PR03CA0598.outlook.office365.com
 (2603:10b6:408:10d::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Sun,
 13 Dec 2026 18:56:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN7PEPF000000A9.mail.protection.outlook.com (10.167.245.233) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 18:56:56 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 10:56:43 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 10:56:39 -0800
From: <mhonap@nvidia.com>
To: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <piotr.piorkowski@intel.com>,
 <sumit.semwal@linaro.org>
CC: <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-cxl@vger.kernel.org>, Manish Honap
 <mhonap@nvidia.com>
Subject: [PATCH v3 6/9] vfio/pci: Split the contiguous access out of
 vfio_pci_core_do_io_rw()
Date: Mon, 14 Dec 2026 00:25:54 +0530
Message-ID: <20261213185557.4160807-7-mhonap@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A9:EE_|MW4PR12MB7263:EE_
X-MS-Office365-Filtering-Correlation-Id: 8facac76-42ce-4329-b088-08df594adc01
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|22082099003|18002099003|10067099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261102130727099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 4Huf7OAxoa78WFRJA/oUk9Ml1jcoaKRqg6g5MaRXv3Ko72wx71NboJNUIKcPWwp8lVp37MwmFEpWuYKNhPRaaJESCnrl3FW5Mxj3PU8xIgrx+W1/iDzIxQYS5IUYKDQDRInB0/2n8AhyrlUtort1rjKQl8hKxqbbg1J/sfpj8Jh48C3iLmkqMhwaC0Y4OiiTqsoifIOzUYYgGNLJQO+5QCSbkMWvgNs7rvsUjrGHbfCwX6mN+IjNRMDnLyFgv0F5Zloooy3mLXJvY88DCNGNIPz4N/YeJFrzVBqPNu6YJzs/VG/0m/FxvrxIZMkGYqKJJk4NgcC2yb88wc6slLZ4wrZU2fRYXwIVrvO6V9bmXmI4Y0AmbrVXFMnGhn1yyqiurqDSa3GQf6WBpkgEdSuI6L+b/YsnknVF5blNo/CzRLWz//3s9t6Fz1Rs6irdRdBHC83fPilmCXOoVgq4qYzzIPtf5yLxggyH+DUYDeVTbJZ2J2+eq4rIOm/D5K9i7nZ5XreuSXlvJ4ETYeT/SA1Uj6C71NB2ZIb4lsrcA4pKp8/DQCxovUgUTw6mZCQ5AP4TJMtr33YSKRt6VLogg+5VqcKDndYeIYlhjqHxLU9HZ7TMMe6bhB19v8z8nsme6oV56fZoG15YUtBs/ZRXO6lV/hAp1Bdw37SP1aC6vJCDOM/KqlP7UrMynTuk9zMQYIklrPF5+gZI4kxS/lIePfNm2A==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102130727099003)(261009223027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: wZO84q+H5GXGqWLIt2AlLWgAfDozFgq5U7CXYwA4rXx2uKfN7JpzKr6U3aC61EJyk9VcKTOWRcU+XxL3FA2p/196msNyCO3eehU1F88VvV7tVrEk+vrku7UBHj/M+Vtp+DjX46OlzL7qK2P8pi1o9bQY01nIbkIQxP1GiCIz6xKh0HhygCQzSnctr1ALle1y/lUDEzmzD5PiNwt9noLXfGI1MCD7q2rgf3hm4MHtBsHlcSIN253M/kYv5ayPYq9EOZT0bEy1GORFQ23CAycyXPXcKs+4wTxxbq+qVVHzKlN8ve/cwfva1itxJkCxhHXs4VvFSZ4NW5Mc7YDVl2+o/d9gHEKXq6LUi7qTcjvASOHg9sKUksoTupt62b87fq5akU9iU63wWDLJZBzxlO+VEYpwKG0X2q8T2jSVMtvXZPLnYk7EWujrh6bloFgsrvKf
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 18:56:56.1741 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8facac76-42ce-4329-b088-08df594adc01
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF000000A9.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7263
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

Move the access loop into a static __vfio_pci_do_io_rw() that handles
one contiguous span. vfio_pci_core_do_io_rw() calls it for the bytes
around the excluded range and handles the range itself. With the loop
split out, a list of excluded ranges changes only
vfio_pci_core_do_io_rw().

No functional change.

Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/vfio/pci/vfio_pci_rdwr.c | 95 +++++++++++++++++++-------------
 1 file changed, 58 insertions(+), 37 deletions(-)

diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c b/drivers/vfio/pci/vfio_pci_rdwr.c
index 36ad643f7196..b5d54b818b29 100644
--- a/drivers/vfio/pci/vfio_pci_rdwr.c
+++ b/drivers/vfio/pci/vfio_pci_rdwr.c
@@ -126,68 +126,41 @@ VFIO_IORDWR(16)
 VFIO_IORDWR(32)
 VFIO_IORDWR(64)
 
-/*
- * Read or write from an __iomem region (MMIO or I/O port) with an optional
- * excluded range which is inaccessible.  The excluded range drops writes and
- * fills reads with -1.  This is intended for handling MSI-X vector tables and
- * leftover space for ROM BARs.
- */
-ssize_t vfio_pci_core_do_io_rw(struct vfio_pci_core_device *vdev, bool test_mem,
-			       void __iomem *io, char __user *buf,
-			       loff_t off, size_t count,
-			       const struct range *excluded, bool iswrite,
-			       enum vfio_pci_io_width max_width)
+/* Read or write a contiguous part of an __iomem region (MMIO or I/O port) */
+static ssize_t __vfio_pci_do_io_rw(struct vfio_pci_core_device *vdev,
+				   bool test_mem, void __iomem *io,
+				   char __user *buf, loff_t off, size_t count,
+				   bool iswrite, enum vfio_pci_io_width max_width)
 {
-	u64 x_start = excluded ? excluded->start : 0;
-	u64 x_end = excluded ? excluded->end + 1 : 0;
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
@@ -198,6 +171,54 @@ ssize_t vfio_pci_core_do_io_rw(struct vfio_pci_core_device *vdev, bool test_mem,
 
 	return done;
 }
+
+/*
+ * Read or write from an __iomem region (MMIO or I/O port) with an optional
+ * excluded range which is inaccessible.  The excluded range drops writes and
+ * fills reads with -1.  This is intended for handling MSI-X vector tables and
+ * leftover space for ROM BARs.
+ */
+ssize_t vfio_pci_core_do_io_rw(struct vfio_pci_core_device *vdev, bool test_mem,
+			       void __iomem *io, char __user *buf,
+			       loff_t off, size_t count,
+			       const struct range *excluded, bool iswrite,
+			       enum vfio_pci_io_width max_width)
+{
+	u64 pos = off, end = off + count;
+	ssize_t ret;
+	size_t len;
+
+	if (excluded && excluded->start < end && excluded->end >= pos) {
+		if (pos < excluded->start) {
+			len = excluded->start - pos;
+			ret = __vfio_pci_do_io_rw(vdev, test_mem, io, buf, pos,
+						  len, iswrite, max_width);
+			if (ret < 0)
+				return ret;
+			pos += len;
+		}
+
+		len = min(end, excluded->end + 1) - pos;
+		if (!iswrite) {
+			u8 val = 0xFF;
+			size_t i;
+
+			for (i = 0; i < len; i++)
+				if (copy_to_user(buf + pos - off + i, &val, 1))
+					return -EFAULT;
+		}
+		pos += len;
+	}
+
+	if (pos < end) {
+		ret = __vfio_pci_do_io_rw(vdev, test_mem, io, buf + pos - off,
+					  pos, end - pos, iswrite, max_width);
+		if (ret < 0)
+			return ret;
+	}
+
+	return count;
+}
 EXPORT_SYMBOL_GPL(vfio_pci_core_do_io_rw);
 
 ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
-- 
2.53.0

