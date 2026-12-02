Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E601606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:34:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=j7dcCRs+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 020E310E4E9;
	Wed,  2 Dec 2026 09:33:59 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012047.outbound.protection.outlook.com [52.101.43.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C93710E4E9
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 09:33:52 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iShEXBD2ORRe+jfp2FaPQ3b43WfuewDxeJbX9vPB1AfFeSmISWuJ9AZ+Mq8cJoBK9TWLkcKprki1XOKKExpQ6Xx/S7Za+iROSzXtc6g0spvMqAsE6X6/lDGmNZRGegYzRjjCjiY9pjKftERZoOrDfj5hiGdoY6WibLUehF8qHY/f9hk2HjVCX/y8r2Q2J9/PuM6DtcP2ejAOGtfT6waPWhs8vssL7Txmo0ZIwzbpuw0lNj4Wg067NQwSAGK1AznlgsJyjgAiQ3N3PqzbDsyqLT6G79YL3HWv/G58huitoP/mxFUUtic4y+cFBLGGLjsthxyZ9CKSGNxNwpz+z2CFQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U/Z62T3bnIcP4tgW+dFesxh8yh4mY9zmxSKfuvcBZJA=;
 b=P8xG8xKdufP0Uf7dD+gZes/+c80VMdFDVpMDnU1w2Wpf1+GWxXyxHVotB+Yu+G6LZzDFLu6IZCR/p49/WSqYQZGx+EAyGZHBIKUpZhAnWSc9mpjeimeeQM45Oe6RDm0gp0MtiC68bP85jh3mjLooQwVD6/T26hpczsLKi2y/3S3aPszMmJ7O91SPAUVMFUfJZ3Np2W4Il/rgRWF9/UMCNbyMSDmazNj2jA2TKeGnIHX6Vi/1krd8zK6LWlP4EhJZV6Z7d+1GwA05afAhUCN7DtA3ObHDLIrAZv+nSxwsRJjMdfQ0+Qngrn5juip9elO0ixXX/2QiRZgWvvsE0LLB+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=U/Z62T3bnIcP4tgW+dFesxh8yh4mY9zmxSKfuvcBZJA=;
 b=j7dcCRs+2BrS9fag5fa6gh6+v56B9N62Dum6sUDSiHGctFuQz6+S10hga4ObLn0UKoLqs1yGAUav/S0R62oaq/u/B/2qiDtNUAt/QpNPYb+oc8yYZMDSirYdcO4uocgDIM1fjB72NRGxHJid6xeo60vEpHseduS5jAh0UrRdsVa0ICnrmWyiog0IPIBkP/TDjt1YCEdYfJXi/gf1CA/7NAqcrbxHKJbGTSjd/5DYrKihuHDxp7kuO0R+4gaXLuVGWfjXhLTBmaZP9wWNEgigQ+BnjWohkKaYvPnpk24IDh0JWqtfPBhpALgriUKsNFiwjSX4rAMUyXovH0Y0udEPcA==
Received: from PH7P220CA0161.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:33b::20)
 by SJ2PR12MB8064.namprd12.prod.outlook.com (2603:10b6:a03:4cc::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:33:47 +0000
Received: from PH7PEPF0000000E.namprd21.prod.outlook.com
 (2603:10b6:510:33b:cafe::74) by PH7P220CA0161.outlook.office365.com
 (2603:10b6:510:33b::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 09:33:47 +0000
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
 15.21.709.2 via Frontend Transport; Wed, 2 Dec 2026 09:33:47 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 01:33:29 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 01:33:26 -0800
From: <mhonap@nvidia.com>
To: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <sumit.semwal@linaro.org>
CC: <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <mhonap@nvidia.com>,
 <linux-cxl@vger.kernel.org>
Subject: [PATCH 3/5] vfio/pci: Add per-BAR excluded ranges and put the MSI-X
 table on them
Date: Wed, 2 Dec 2026 15:02:48 +0530
Message-ID: <20261202093250.1683744-4-mhonap@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: PH7PEPF0000000E:EE_|SJ2PR12MB8064:EE_
X-MS-Office365-Filtering-Correlation-Id: 1b8409fc-0e52-4fcc-1ff1-08df50575de7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|11063799006|5023799004|22082099003|18002099003|10067099003|56012099006|261026140227099003|261102123227099003|261026121527099003|261028144727099003|261022105027099003|261009223027099003|261021121427099003|261022075727099003|261021123027099003|261022115727099003|261102130727099003;
X-Microsoft-Antispam-Message-Info: TMpLM7Mmlxk9qVdKL4JjNmLkXnFAn9VQXTOLOLSlzlCdxP+yKh+lAvaKy+aNpp5zu69kAhK2RDwbijFKo8J7bk0eoYM7z4goqVjjLZry9LLuy/8drIM/lnv6mvLcfenLDqMmfa7X61urmqsHR3vNtrEkwXo62J+pLOON74Fn18fhTg1KduX73nvzL5rvKlrFcN54K0r8Gr+7ie9BZkZ3VQ63MWHLd1Ue8lFSGWh+hZHXmwYTV7R2HJPVZZWcCGWtc2Q5WHMITMqOgdPSzi4qK8YnvUVuQavfdcirQUN9YTUPihIgUSR4dqPKgWiSAhem++b8zwg+eBXZV0bRWfaxZxbGd1FYQdHCWVj9U3P87clkOuFpBM+L2+0tjm5AcHXQ/E47GS9UXWUAJUXih7nSv1+iCpTEyutE9y/kjzbeQzOhukuK2/vVUquxhHqJxiOoVXiBdfXViSK4Ou4QRb/Z5RCoIpUvZdi0v9jKTdIeKlKT/PEqjj7qtNraOq+ceCaREYs0xMN7cLAxyKaw0F1ACrD89hZiSxi8YEutaW6RIsvvdqLaVV/2GNPQvdrp4Yd6SZUW+CJQBC4E3zGRGdKQ0EAoP4pOYpeGJrg967TliHwFx9WGOoPjulgJgSwEJSdAakI4ujdyh7bZBXut6G78ihsj9ccRlgXsPzSMNpKMCU7PUBr1W6gGtAQBs5X3vTyU2BgK01qy2Ah4qqLYTkVU8A==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(11063799006)(5023799004)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261102123227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261009223027099003)(261021121427099003)(261022075727099003)(261021123027099003)(261022115727099003)(261102130727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: B8ioi/WrSwEJBeTcy5t0oVKMrpUdAkY3QeNgHTc4s0o5ITMauAQnwg+iSLTqAHcSGw7t2Xri/XN/cG+TdhRiZDWeRJlpcoqew8O4FfscgbVGD8IwPMFRft77qIx61JhUpjsIDPkQ7YFV1uCokMa7SL8vuATpd9AAL8RsorGNDHnZZlYMdLFApejYB1bRwxOraGfvip+Vl9VnK0VD29Kc1GdYgl9VE1Rr9x49h35cAgbnpYK9L3Ytfu/qxLuNhNWXXBpUdzKvG8504YsmOGpBC2+PhWF7MDUKoHffdVmPAvZO4JEr69S7TNvXTQ+hCeoZvt4S9qcB/G0W9aEMRQ63+h06TchLpOjiKa1BaKyk7r93H3jvPdngHiaKSwCcls2dAAwiCVEUlzyCmcjvu18B/Xw9qQL9GO2ZSTiODXW1uJCTSMrlaysbFCDxekxclUlo
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:33:47.6408 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b8409fc-0e52-4fcc-1ff1-08df50575de7
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: PH7PEPF0000000E.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8064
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

vfio_pci_bar_rw() fills reads with 0xff and drops writes for one range
of a BAR, the MSI-X table. vfio-cxl will add the HDM decoder registers
of a CXL device as a second range, so a BAR can then hold more than
one excluded range.

Keep a list of excluded ranges for each standard BAR in struct
vfio_pci_core_device, sorted by start. Each entry holds a struct range
and flags that say whether mmap, read or write is excluded. Adding a
range that is empty, overlaps another range or ends past the BAR fails
with -EINVAL. The lists are built in vfio_pci_core_init_dev() and freed
in vfio_pci_core_release_dev(). They do not change while the device is
registered, so readers take no lock.

vfio_pci_bar_rw() walks the list in order, so one access can cross
several ranges. The bytes outside the ranges go to the device as before.
The ROM BAR has no list and keeps its own range past the ROM image.

Put the MSI-X table on the list, excluded from read and write. Only the
part of the table inside its BAR is added. If the table BIR or offset
does not point inside a standard BAR, nothing is added, a warning is
printed and the device still opens. An MSI-X table inside a standard
BAR behaves as before.

Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/vfio/pci/vfio_pci_core.c | 106 ++++++++++++++++++++++++++++++-
 drivers/vfio/pci/vfio_pci_priv.h |  11 ++++
 drivers/vfio/pci/vfio_pci_rdwr.c |  43 ++++++++++---
 include/linux/vfio_pci_core.h    |   2 +
 4 files changed, 153 insertions(+), 9 deletions(-)

diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
index fcbb2da860e2..ec09d58405fd 100644
--- a/drivers/vfio/pci/vfio_pci_core.c
+++ b/drivers/vfio/pci/vfio_pci_core.c
@@ -2165,6 +2165,107 @@ static void vfio_pci_vga_uninit(struct vfio_pci_core_device *vdev)
 					      VGA_RSRC_LEGACY_MEM);
 }
 
+/**
+ * vfio_pci_core_add_excluded_range() - Exclude a BAR sub-range from user access
+ * @vdev: vfio PCI device
+ * @bar: BAR index, below PCI_STD_NUM_BARS
+ * @start: offset of the range in @bar
+ * @size: length of the range in bytes
+ * @flags: VFIO_PCI_EXCLUDE_* accesses the range is excluded from
+ *
+ * Ranges on one BAR do not overlap and lie inside the BAR.
+ *
+ * Return: 0, -EINVAL for an invalid or overlapping range, or -ENOMEM.
+ */
+static int vfio_pci_core_add_excluded_range(struct vfio_pci_core_device *vdev,
+					    int bar, u64 start, u64 size,
+					    u32 flags)
+{
+	const u32 valid = VFIO_PCI_EXCLUDE_MMAP | VFIO_PCI_EXCLUDE_READ |
+			  VFIO_PCI_EXCLUDE_WRITE;
+	struct vfio_pci_excluded_range *x, *pos;
+	struct range r, bar_range;
+	u64 bar_len, end;
+
+	if (bar < 0 || bar >= PCI_STD_NUM_BARS || !flags || (flags & ~valid))
+		return -EINVAL;
+
+	bar_len = pci_resource_len(vdev->pdev, bar);
+	if (!bar_len)
+		return -EINVAL;
+
+	bar_range = DEFINE_RANGE(0, bar_len - 1);
+
+	if (!size || check_add_overflow(start, size - 1, &end))
+		return -EINVAL;
+	r = DEFINE_RANGE(start, end);
+
+	if (!range_contains(&bar_range, &r))
+		return -EINVAL;
+
+	list_for_each_entry(pos, &vdev->excluded_ranges[bar], entry) {
+		if (range_overlaps(&pos->range, &r))
+			return -EINVAL;
+		if (pos->range.start > start)
+			break;
+	}
+
+	x = kmalloc_obj(*x);
+	if (!x)
+		return -ENOMEM;
+
+	x->range = r;
+	x->flags = flags;
+	list_add_tail(&x->entry, &pos->entry);
+
+	return 0;
+}
+
+static void vfio_pci_free_excluded_ranges(struct vfio_pci_core_device *vdev)
+{
+	struct vfio_pci_excluded_range *x, *tmp;
+
+	for (int bar = 0; bar < PCI_STD_NUM_BARS; bar++) {
+		list_for_each_entry_safe(x, tmp, &vdev->excluded_ranges[bar],
+					 entry) {
+			list_del(&x->entry);
+			kfree(x);
+		}
+	}
+}
+
+static int vfio_pci_exclude_msix_table(struct vfio_pci_core_device *vdev)
+{
+	struct pci_dev *pdev = vdev->pdev;
+	u64 offset, size, bar_len;
+	u32 table;
+	u16 flags;
+	u8 bir;
+
+	if (!pdev->msix_cap)
+		return 0;
+
+	pci_read_config_word(pdev, pdev->msix_cap + PCI_MSIX_FLAGS, &flags);
+	pci_read_config_dword(pdev, pdev->msix_cap + PCI_MSIX_TABLE, &table);
+	bir = table & PCI_MSIX_TABLE_BIR;
+	offset = table & PCI_MSIX_TABLE_OFFSET;
+	size = ((flags & PCI_MSIX_FLAGS_QSIZE) + 1) * 16;
+
+	if (bir >= PCI_STD_NUM_BARS ||
+	    offset >= pci_resource_len(pdev, bir)) {
+		pci_warn_once(pdev, "Invalid MSI-X table location (BIR %u, offset %#llx)\n",
+			      bir, offset);
+		return 0;
+	}
+
+	bar_len = pci_resource_len(pdev, bir);
+	size = min(size, bar_len - offset);
+
+	return vfio_pci_core_add_excluded_range(vdev, bir, offset, size,
+						VFIO_PCI_EXCLUDE_READ |
+						VFIO_PCI_EXCLUDE_WRITE);
+}
+
 int vfio_pci_core_init_dev(struct vfio_device *core_vdev)
 {
 	struct vfio_pci_core_device *vdev =
@@ -2185,8 +2286,10 @@ int vfio_pci_core_init_dev(struct vfio_device *core_vdev)
 	INIT_LIST_HEAD(&vdev->dmabufs);
 	init_rwsem(&vdev->memory_lock);
 	xa_init(&vdev->ctx);
+	for (int bar = 0; bar < PCI_STD_NUM_BARS; bar++)
+		INIT_LIST_HEAD(&vdev->excluded_ranges[bar]);
 
-	return 0;
+	return vfio_pci_exclude_msix_table(vdev);
 }
 EXPORT_SYMBOL_GPL(vfio_pci_core_init_dev);
 
@@ -2195,6 +2298,7 @@ void vfio_pci_core_release_dev(struct vfio_device *core_vdev)
 	struct vfio_pci_core_device *vdev =
 		container_of(core_vdev, struct vfio_pci_core_device, vdev);
 
+	vfio_pci_free_excluded_ranges(vdev);
 	mutex_destroy(&vdev->igate);
 	mutex_destroy(&vdev->ioeventfds_lock);
 	kfree(vdev->region);
diff --git a/drivers/vfio/pci/vfio_pci_priv.h b/drivers/vfio/pci/vfio_pci_priv.h
index 4e7162234a2e..6def038cb213 100644
--- a/drivers/vfio/pci/vfio_pci_priv.h
+++ b/drivers/vfio/pci/vfio_pci_priv.h
@@ -2,6 +2,7 @@
 #ifndef VFIO_PCI_PRIV_H
 #define VFIO_PCI_PRIV_H
 
+#include <linux/range.h>
 #include <linux/vfio_pci_core.h>
 
 /* Special capability IDs predefined access */
@@ -44,6 +45,16 @@ ssize_t vfio_pci_config_rw_single(struct vfio_pci_core_device *vdev,
 ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
 			size_t count, loff_t *ppos, bool iswrite);
 
+#define VFIO_PCI_EXCLUDE_MMAP	BIT(0)
+#define VFIO_PCI_EXCLUDE_READ	BIT(1)
+#define VFIO_PCI_EXCLUDE_WRITE	BIT(2)
+
+struct vfio_pci_excluded_range {
+	struct list_head	entry;
+	struct range		range;
+	u32			flags;
+};
+
 #ifdef CONFIG_VFIO_PCI_VGA
 ssize_t vfio_pci_vga_rw(struct vfio_pci_core_device *vdev, char __user *buf,
 			size_t count, loff_t *ppos, bool iswrite);
diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c b/drivers/vfio/pci/vfio_pci_rdwr.c
index 68008f28bcbe..04aed725325c 100644
--- a/drivers/vfio/pci/vfio_pci_rdwr.c
+++ b/drivers/vfio/pci/vfio_pci_rdwr.c
@@ -212,6 +212,38 @@ static ssize_t vfio_pci_excluded_range_rw(struct vfio_pci_core_device *vdev,
 	return before + len;
 }
 
+static ssize_t vfio_pci_excluded_ranges_rw(struct vfio_pci_core_device *vdev,
+					   int bar, bool test_mem,
+					   void __iomem *io, char __user *buf,
+					   loff_t pos, size_t count,
+					   bool iswrite,
+					   enum vfio_pci_io_width max_width)
+{
+	u32 want = iswrite ? VFIO_PCI_EXCLUDE_WRITE : VFIO_PCI_EXCLUDE_READ;
+	struct range access = DEFINE_RANGE(pos, pos + count - 1);
+	struct vfio_pci_excluded_range *x;
+	ssize_t done = 0, ret;
+
+	list_for_each_entry(x, &vdev->excluded_ranges[bar], entry) {
+		if (!(x->flags & want) || !range_overlaps(&x->range, &access))
+			continue;
+
+		ret = vfio_pci_excluded_range_rw(vdev, test_mem, io, buf + done,
+						 access.start,
+						 range_len(&access), &x->range,
+						 iswrite, max_width);
+		if (ret < 0)
+			return ret;
+
+		done += ret;
+		access.start += ret;
+		if (access.start > access.end)
+			break;
+	}
+
+	return done;
+}
+
 ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
 			size_t count, loff_t *ppos, bool iswrite)
 {
@@ -277,15 +309,10 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
 			done = PTR_ERR(io);
 			goto out;
 		}
-	}
-
-	if (bar == vdev->msix_bar) {
-		u64 start = vdev->msix_offset;
-		struct range x = DEFINE_RANGE(start,
-					      start + vdev->msix_size - 1);
 
-		done = vfio_pci_excluded_range_rw(vdev, test_mem, io, buf, pos,
-						  count, &x, iswrite, max_width);
+		done = vfio_pci_excluded_ranges_rw(vdev, bar, test_mem, io,
+						   buf, pos, count, iswrite,
+						   max_width);
 	}
 
 	if (done >= 0) {
diff --git a/include/linux/vfio_pci_core.h b/include/linux/vfio_pci_core.h
index e472777afc16..baac2eaeb929 100644
--- a/include/linux/vfio_pci_core.h
+++ b/include/linux/vfio_pci_core.h
@@ -152,6 +152,8 @@ struct vfio_pci_core_device {
 	struct notifier_block	nb;
 	struct rw_semaphore	memory_lock;
 	struct list_head	dmabufs;
+	/* Set before registration and freed at release: readers take no lock */
+	struct list_head	excluded_ranges[PCI_STD_NUM_BARS];
 };
 
 enum vfio_pci_io_width {
-- 
2.53.0

