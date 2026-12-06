Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4522E606A32F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 12:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mAAq7QtD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A0C1D10E989;
	Sun,  6 Dec 2026 12:39:51 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013041.outbound.protection.outlook.com
 [40.107.201.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E3D1A10E95F
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 12:39:44 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kM2KYUe+iVVtMemeN1fRIm2aAFlckNqLm+naLFtTT+06ulMF/+Jh8u4ygFxHrQ2eBIZ0B35DBY1V2/nYzh2RIWszO8mCKE3DNiPWL98xLURDPBS4hhULODXOOhPn7fZSExBDczzK4hgsq5/vxb+k4bG4nfSKm86ThwoPJxLTtYK0q1rkikiI+mVOBOZCL9SYL2IvIY/RkFTstfCs1KJN9f4BMB1H5D1cVQ0U5stWURRCVpHQJUndHgBlwEkXtnthkiSax3cG4lUlno5MdOmi8bo44a0sop3qFTB6Vgyp61u4Gm5Op19Htie4gX6HbWrrEf4FIoK2YIK5gy0Jiq2/cQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PWAm0ythulrDMvga3fzoOmNS10gPIhl3Kwaw29Gap4Y=;
 b=lUJJNme7CkqoOHArPyAMYR03cvZem3iuZ3PYE9rDs+LjiFmZhsCA/TnvrurJNc44xjZKpO12oe9bug5FoMAmbYEfT2h5kRCGd9e/S5Q6wFmsWguZoNQu/jsY2b9NeLaS1DnpkvO9TLDIDTq8YV/wUpU1/2FSAUaoFj7ud/SyMZ7yA2428ua7ujnORZ4ggYXf7dQ2ULTm3JSL57ZUs1MElZBfzvBdwZ7dO5d1lBhHYAKQHI67E1CHaiWD8qqw6YkzV4jwsNLz/mPUc8WHqXQcsHvB/MdMxPDclRNA3Ks4+giY1LeBavygzkrWsDhOZWHzH8hVJrzzysABABPTVzyd5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PWAm0ythulrDMvga3fzoOmNS10gPIhl3Kwaw29Gap4Y=;
 b=mAAq7QtDnxN1vLb/18H0KpzlEj1W+VQnL9/hFr5eGXiJbvzHneMsMLT4l0zrbexBOpl60/M7M1yxexqZr21J8+XePeqpmlW7LdpG3qnk60i+R5h4CJF8PStmDONuEUT+YhhcOpDlRlZcsnTAU20iQoBCdqsm39iRIxWaWVGcGWpD//6OBHCb8swxyIO44yHSysQEJP3X+grPjVME/eF1CI/wjDY/ho4nWUrZo1R1ThlRRxzSqenphUIrHLQ7TDVrW8aS6A7xPtPiqnvVIzMaEJmwHz+vpjo6AAvf5lgbvCAbdna3nUK4jXr5kHF5eyrPAeFM5xv0t1W8xInYDfa3Nw==
Received: from BN9PR03CA0337.namprd03.prod.outlook.com (2603:10b6:408:f6::12)
 by DS0PR12MB8319.namprd12.prod.outlook.com (2603:10b6:8:f7::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 12:39:40 +0000
Received: from BN3PEPF00022BDB.namprd03.prod.outlook.com
 (2603:10b6:408:f6:cafe::3e) by BN9PR03CA0337.outlook.office365.com
 (2603:10b6:408:f6::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Sun, 6
 Dec 2026 12:39:39 +0000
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
 15.21.709.6 via Frontend Transport; Sun, 6 Dec 2026 12:39:39 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 04:39:26 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 04:39:23 -0800
From: <mhonap@nvidia.com>
To: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <sumit.semwal@linaro.org>
CC: <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <mhonap@nvidia.com>,
 <linux-cxl@vger.kernel.org>
Subject: [PATCH v2 6/9] vfio/pci: Split the contiguous access out of
 vfio_pci_core_do_io_rw()
Date: Sun, 6 Dec 2026 18:08:40 +0530
Message-ID: <20261206123843.1727988-7-mhonap@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BDB:EE_|DS0PR12MB8319:EE_
X-MS-Office365-Filtering-Correlation-Id: 9d67ccd5-7ee8-4123-4fa9-08df5395fec4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|22082099003|18002099003|10067099003|56012099006|261021123027099003|261102130727099003|261102123227099003|261026121527099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: wfBo6EiowxS/Ir+uLw2MiGdjX6au8zeE851EdnUunSlvjcr7SmCCX58dr807ZdeYPT/iPXWAM1+AJjmWgFH/iSGJl19HgrN1GpC5dXAxb2a2mAoHmYKmLtnMX8wxN4TfBb/lRy2s4dk/N8EI05iW4PLHVOTiSJSrEzzqcZNaEZxxLsUelE2W3o+TIUBoGWZSQBtXV6PkV8wgHAdbUNjCOkWObrR4Z6GVQDld+GvzlLR4PIprI5Gw7PCV2AXI9i0PlgdWKf645geA1H5rPOVXInqO6sfgLyYHAsFBBmuRbrB7IF0lp+1NLbT2XrxeLITxZ/ZD0lrBJOQJ7lhE3/OmTrQPc36SDOnWSNDyenYpb59UWvttWZ2mv5Z5i4Uby5xTCuRZdyDMzU0klufKJgprJm5tA52Nv6Wyei41z7AxsUTTZcYFM45GKOZSIpB40nNhCggA3kKGWl4oZI3LtVEAP2m6yOcBzubh1DSPPXY8mSC6oqvgEDQAmHtbn6tcrDmsxWZ0T9EDpDnf93M2amaMrkbJhCn0vYYCIk/l50I8BcywIf/Ro2itfoyIh0Qixp5WmCrVgG4I3AV7xdaZoFyOExI2pPA/4/yozvJfzLW47sM0l5ioMxvk94jzOGPxrPKdWT8XCDSUW/7GfOccp4OTL0KpiPdDayuEjGIN2ocQd5z3mGKpHNIcJmsNPHFTStvyhl4pLR1xMQFPQZHkVdPyuA==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261021123027099003)(261102130727099003)(261102123227099003)(261026121527099003)(261021121427099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: WJnxQDKTWEXaBBiIaM3fyDCfY8FJkrF10BdKxWaSwtzzTxFqtZwdo2MeNPXbjPn5clmHBpdZCatQ6mKZ1/JV+7Bj58EdmJ+D80UdW9mVbjMKMizo+7WyjItQxmrwSWaWZUswH1l8F0dJLpoUYHv1dTHXJ9YaQobhUyRQjWenIKa6zgs/SenKPcv1KrOOJ5/HzZeZu276ulixlUUZTd1KrJA6abHz7VnmCO8D7qa+UtL1sJq4i3duM378GeqFl8entwbaV0T8YcK/1jtq1FgETMG3pM2pPpOliFbRbjsG2wQSMIAusW0re7S6LvkPT9zsk+WSyCPxtcOUp0V/P8XAPxIYd7vcI/Pc5q40TcZcl9aKFhckFl3s+4Ft1bBqOVc6hQD7QxT648GkuhglFqQ5kUJd8t2v/rB2sjB0Z0ZAMACauoAcp8gMbw/jbSr6rbO1
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 12:39:39.7527 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9d67ccd5-7ee8-4123-4fa9-08df5395fec4
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BDB.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8319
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

Move the access loop into a static __vfio_pci_do_io_rw() that handles
one contiguous span. vfio_pci_core_do_io_rw() calls it for the bytes
around the excluded range and handles the range itself, so the loop
does not change when the range becomes a list.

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

