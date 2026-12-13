Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC5C606A32D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 18:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CwiqQGWJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D04AA10E7F6;
	Sun, 13 Dec 2026 18:57:17 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012064.outbound.protection.outlook.com
 [40.93.195.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 35FEA10E7D8
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 18:57:11 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sptBrRMTDhaRUTqfoHrH1xno6TMQI5LTBOpx9mMP/qhBuM2R7CUIQQ2r/Zpb7vbV+dPLyPtD7d+3ku+V9v2DpllxKyQRNGgNALlfcTuR4e6bb6TsTZfibH/RC1X82hw30uF1zW1l93+55WB3MNVIEO9NHW5KxqdWndjdt6NL4oe/tbtO3ARSk+phP2jVkQ78+dwqla+etW4zsTk9RXbkXrzL2lpvcd63KrpPwuBMKKmDovSMklMug8n5dwdeWNl1bS1i5A9IYjDIfK0RZc6qo5dRBGA5HLag/Ql0C5G0fQDiC1Jy4hV55Omm+fej6wNq+0Gc9bPbL4tkGzlovr+VLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5IoNeVT7nuZSp8sauGhiUWHRTwo8dl3puLqC0Qe+Pr0=;
 b=SxQovX7NgnlRSDK0Se6+WsU1f6kKPmlrAymDDAFBRIB2kejBwL5MV1aXYe9BEihNT8y+qoO1EcIb0pqH5nOeyAcXJoYPB5AW0Xhd4RgU9l2Tn6dv+GKxJJOCGwUm1JgLRedEY0I5k7+zseuRN2d477c0k+FHQUmpECSxms1nEDl3+EdTAGJYWuckrbQTMnK948rzBKbutJEV0N1+JH6hi7I+Vyg0T2wr1vjLEKqVmU5/g6bfrDd0y6SXZHgXfMOhEHLQYYJZ4NDjIuiExCLdSvgEvM7NMjmwhk5kaVGCzPxkgDGje7bOezEbtB3mggUv+xKXE0jVPtTWoFO4VEVKpw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5IoNeVT7nuZSp8sauGhiUWHRTwo8dl3puLqC0Qe+Pr0=;
 b=CwiqQGWJ4o7OAWycGIqBrvCGxuvVZLqV0Onsd/g7cre4B7lWzcwAJDzRFvADqIAcU3pHP28nv8E1LPUqC8Q7KuJHOrL7ktEdbveQoXceGRgynQ0Wg9plBr9kmPNn3U9tccr8S30kCOEG06ckWHUEdCP/RjvHnnrbIan96xNtnO4iKgxIWqbxwOZy/vWufXpeJBFjuckyDxn6a2azGcY23/TwBZE8O6WcutguGweSLjKDnPZAn5ikOdVaYxPKKAxKWvwb08dpgupXgEbd3QF67iLpfv96EgcJR3EgS1FvApUaPKIZn93ocOpMkbPzm/9JL2znP0tZZ9YKf4fZhIPwjQ==
Received: from CH0PR03CA0344.namprd03.prod.outlook.com (2603:10b6:610:11a::35)
 by SN7PR12MB7156.namprd12.prod.outlook.com (2603:10b6:806:2a7::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 13 Dec
 2026 18:57:04 +0000
Received: from CH2PEPF000166BE.namprd04.prod.outlook.com
 (2603:10b6:610:11a:cafe::5) by CH0PR03CA0344.outlook.office365.com
 (2603:10b6:610:11a::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Sun, 13
 Dec 2026 18:57:04 +0000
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
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 18:57:04 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 10:56:51 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 10:56:47 -0800
From: <mhonap@nvidia.com>
To: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <piotr.piorkowski@intel.com>,
 <sumit.semwal@linaro.org>
CC: <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-cxl@vger.kernel.org>, Manish Honap
 <mhonap@nvidia.com>
Subject: [PATCH v3 8/9] vfio/pci: Add per-BAR excluded ranges and put the
 MSI-X table on them
Date: Mon, 14 Dec 2026 00:25:56 +0530
Message-ID: <20261213185557.4160807-9-mhonap@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF000166BE:EE_|SN7PR12MB7156:EE_
X-MS-Office365-Filtering-Correlation-Id: 2310efd3-3a4b-47af-0811-08df594ae0b6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|11063799006|56012099006|261009223027099003|18002099003|22082099003|261028144727099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261022115727099003|261026121527099003|261026140227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: MYpt4OFt8miqUf5SRv11O+IUrc+ZX13Nqwa8r+x9xLJ6CLudBOqVFAxUIb283t20fXzOSKG1w8oeh1huofNJoYB3Hwqex/8U4ZJlAJBn+/BoAd/7I7x/YDdvWPJC/N6mHvlZsCZvVbfVa/heOyZZL5RPRjldnMUhiNCK/wPiQb5u7+utqOCQ47z9NPP6pmO8UA738z0ae8JMmdyiu18cNkXcSoKR9UHcKIS5h30Ncmml+uSt53MHrNLkV19+QpmAVB7vT3dGs//wx6Titnj4i3uSumOKPPPZIDODqCkjpf11jQPW88TyRibw6n3K2mfapKay9ZgW+EYYuuD2a9rrLz95+lhYa4UubCOXxuPwJhIWhc7R9abJRBd7jqGGIJFBMeeLhPW6oOy6DBeH8hUldcPILk9DOu1uJwWEZ0n/uif9M4SMhQM3aKcVI69CYu7LzItjr3fIgaD4RJuGvjOk+PzYiHnEE4GLtKTWC9psPN+edYS3DGMTR/AyCs4JdxovwZGSjE8FIG9J7cMcizutUO/1f43+HkRNQ3g23IsiekUPQqNfO2qSgkYSlSy2JonVYc9i8GnCWhwIrlTM6my/Aktu/W+sT03BiMGykmFEMhSRU1qjWGBs/BumFkk1rc++s1iorxbfTHeO3oPjKm/kIPACnW3C6QgDZi0c3qM/4klOrifzRm2HibJ11l+dTAGDuM3LNjVWrDScIAmbgXdFhQ==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261028144727099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261022115727099003)(261026121527099003)(261026140227099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: g9fIPEoOf/Ca15ECyiiXHLea53T0U7zAS0BRD/5NdnX34foA7Y/7yRZhkibOZzTjghi3AHSn14Vaeehs/zjc7CfNkUquNrD+9d7gER6NI55ZQ9/Ic1iXJIicvuDSN9U6HzEmwp4+LV0jX+8CdFTYpFg565NwnO533m38t11Jrr2js9c75xJOUrcxsuGUQyEbgjwy9fjD5eYtA1/bnwZUxPeJo2sIlQbOphic24x6erT/LI8Zw1KvkN4oLzm2fvBztAlmvX/VcwYe/+lo8X3woT2gR3vyyx7GjqTN/oGUsviuzHh5qFOoNKvE69pZ/HRRvq8Ct7rIaXj4OMS2UHU2kLYdl86TJIYZYhMFAHCc0VUPpaodZuZPZFJisUqZzkD9QaQg443VyZGUK4KpUZFjwHv9ynsyaPaBOOxit17zZ6jj+wfHnoFJLUskZl4w8C3a
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 18:57:04.1180 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2310efd3-3a4b-47af-0811-08df594ae0b6
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF000166BE.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7156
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

vfio-cxl will add the HDM decoder registers of a CXL device as a
second excluded range of a BAR.

Keep a sorted list of excluded ranges for each standard BAR, built in
vfio_pci_core_init_dev() and freed in vfio_pci_core_release_dev(). The
lists do not change while the device is registered, so readers do not
take a lock; a range added after registration gets -EBUSY and a
warning. An empty or overlapping range, or one past the end of the
BAR, gets -EINVAL.

Decode the MSI-X table location once, in vfio_pci_core_init_dev(),
instead of at each open, and put the table on the list of its BAR,
clipped to the BAR. A config read that fails or returns all ones fails
the init with -EIO. A table whose BIR or offset is outside the standard
BARs gets a warning, and vfio-pci does not add a range for it.
excluded_ranges[] covers only the standard BARs. The ROM BAR keeps its
list on the stack, because its excluded range starts at the end of the
ROM image, which pci_map_rom() finds in the ROM headers on each call.

Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/vfio/pci/vfio_pci_core.c | 146 +++++++++++++++++++++++++++----
 drivers/vfio/pci/vfio_pci_rdwr.c |  16 ++--
 include/linux/vfio_pci_core.h    |   2 +
 3 files changed, 137 insertions(+), 27 deletions(-)

diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
index 92887de0c83c..79def4c7b253 100644
--- a/drivers/vfio/pci/vfio_pci_core.c
+++ b/drivers/vfio/pci/vfio_pci_core.c
@@ -580,7 +580,6 @@ int vfio_pci_core_enable(struct vfio_pci_core_device *vdev)
 	struct pci_dev *pdev = vdev->pdev;
 	int ret;
 	u16 cmd;
-	u8 msix_pos;
 
 	if (!vdev->disable_idle_d3) {
 		ret = pm_runtime_resume_and_get(&pdev->dev);
@@ -629,22 +628,7 @@ int vfio_pci_core_enable(struct vfio_pci_core_device *vdev)
 	if (ret)
 		goto out_free_zdev;
 
-	msix_pos = pdev->msix_cap;
-	if (msix_pos) {
-		u16 flags;
-		u32 table;
-
-		pci_read_config_word(pdev, msix_pos + PCI_MSIX_FLAGS, &flags);
-		pci_read_config_dword(pdev, msix_pos + PCI_MSIX_TABLE, &table);
-
-		vdev->msix_bar = table & PCI_MSIX_TABLE_BIR;
-		vdev->msix_offset = table & PCI_MSIX_TABLE_OFFSET;
-		vdev->msix_size = ((flags & PCI_MSIX_FLAGS_QSIZE) + 1) * 16;
-		vdev->has_dyn_msix = pci_msix_can_alloc_dyn(pdev);
-	} else {
-		vdev->msix_bar = 0xFF;
-		vdev->has_dyn_msix = false;
-	}
+	vdev->has_dyn_msix = pdev->msix_cap && pci_msix_can_alloc_dyn(pdev);
 
 	if (!vfio_vga_disabled(vdev) && vfio_pci_is_vga(pdev))
 		vdev->has_vga = true;
@@ -2165,6 +2149,127 @@ static void vfio_pci_vga_uninit(struct vfio_pci_core_device *vdev)
 					      VGA_RSRC_LEGACY_MEM);
 }
 
+/**
+ * vfio_pci_core_add_excluded_range() - Exclude a BAR sub-range from read and write
+ * @vdev: vfio PCI device
+ * @bar: BAR index, below PCI_STD_NUM_BARS
+ * @start: offset of the range in @bar
+ * @size: length of the range in bytes
+ * @flags: VFIO_PCI_EXCLUDE_* accesses the range is excluded from
+ *
+ * Ranges on the BAR do not overlap and are contained within the BAR.
+ *
+ * Return: 0, -EINVAL for an invalid or overlapping range, -EBUSY once the
+ * device is registered with vfio, or -ENOMEM.
+ */
+static int vfio_pci_core_add_excluded_range(struct vfio_pci_core_device *vdev,
+					    u8 bar, u64 start, u64 size,
+					    u32 flags)
+{
+	const u32 valid = VFIO_PCI_EXCLUDE_READ | VFIO_PCI_EXCLUDE_WRITE;
+	struct vfio_pci_excluded_range *x, *pos;
+	struct list_head *next;
+	struct range r, bar_range;
+	u64 bar_len, end;
+
+	if (WARN_ON_ONCE(vfio_device_try_get_registration(&vdev->vdev))) {
+		vfio_device_put_registration(&vdev->vdev);
+		return -EBUSY;
+	}
+
+	if (bar >= PCI_STD_NUM_BARS || !flags || (flags & ~valid))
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
+	next = &vdev->excluded_ranges[bar];
+	list_for_each_entry(pos, &vdev->excluded_ranges[bar], entry) {
+		if (range_overlaps(&pos->range, &r))
+			return -EINVAL;
+		if (pos->range.start > start) {
+			next = &pos->entry;
+			break;
+		}
+	}
+
+	x = kmalloc_obj(*x);
+	if (!x)
+		return -ENOMEM;
+
+	x->range = r;
+	x->flags = flags;
+	list_add_tail(&x->entry, next);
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
+	vdev->msix_bar = 0xFF;
+	if (!pdev->msix_cap)
+		return 0;
+
+	if (pci_read_config_word(pdev, pdev->msix_cap + PCI_MSIX_FLAGS, &flags) ||
+	    pci_read_config_dword(pdev, pdev->msix_cap + PCI_MSIX_TABLE, &table) ||
+	    PCI_POSSIBLE_ERROR(flags) || PCI_POSSIBLE_ERROR(table))
+		return -EIO;
+
+	bir = table & PCI_MSIX_TABLE_BIR;
+	offset = table & PCI_MSIX_TABLE_OFFSET;
+	size = ((flags & PCI_MSIX_FLAGS_QSIZE) + 1) * 16;
+	vdev->msix_bar = bir;
+	vdev->msix_offset = offset;
+	vdev->msix_size = size;
+
+	if (bir >= PCI_STD_NUM_BARS ||
+	    offset >= pci_resource_len(pdev, bir)) {
+		pci_warn(pdev, "Invalid MSI-X table location (BIR %u, offset %#llx)\n",
+			 bir, offset);
+		return 0;
+	}
+
+	/*
+	 * Keep the MSI-X excluded range within the BAR, so that an MSI-X
+	 * table that overhangs the BAR does not fail device init.
+	 */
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
@@ -2185,6 +2290,12 @@ int vfio_pci_core_init_dev(struct vfio_device *core_vdev)
 	INIT_LIST_HEAD(&vdev->dmabufs);
 	init_rwsem(&vdev->memory_lock);
 	xa_init(&vdev->ctx);
+	for (int bar = 0; bar < PCI_STD_NUM_BARS; bar++)
+		INIT_LIST_HEAD(&vdev->excluded_ranges[bar]);
+
+	ret = vfio_pci_exclude_msix_table(vdev);
+	if (ret)
+		goto err_destroy;
 
 	return 0;
 
@@ -2200,6 +2311,7 @@ void vfio_pci_core_release_dev(struct vfio_device *core_vdev)
 	struct vfio_pci_core_device *vdev =
 		container_of(core_vdev, struct vfio_pci_core_device, vdev);
 
+	vfio_pci_free_excluded_ranges(vdev);
 	mutex_destroy(&vdev->igate);
 	mutex_destroy(&vdev->ioeventfds_lock);
 	kfree(vdev->region);
diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c b/drivers/vfio/pci/vfio_pci_rdwr.c
index ea014e981d1f..1cd91cd00daf 100644
--- a/drivers/vfio/pci/vfio_pci_rdwr.c
+++ b/drivers/vfio/pci/vfio_pci_rdwr.c
@@ -249,7 +249,8 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
 	struct vfio_pci_excluded_range x = {
 		.flags = VFIO_PCI_EXCLUDE_READ | VFIO_PCI_EXCLUDE_WRITE,
 	};
-	LIST_HEAD(excluded);
+	LIST_HEAD(rom_excluded);
+	struct list_head *excluded;
 	resource_size_t end;
 	void __iomem *io;
 	struct resource *res = &vdev->pdev->resource[bar];
@@ -286,7 +287,7 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
 			return -ENOMEM;
 		if (rom_start < end) {
 			x.range = DEFINE_RANGE(rom_start, end - 1);
-			list_add(&x.entry, &excluded);
+			list_add(&x.entry, &rom_excluded);
 		}
 
 		/*
@@ -298,23 +299,18 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
 		 * worked reliably for years before qword access is enabled.
 		 */
 		max_width = VFIO_PCI_IO_WIDTH_4;
+		excluded = &rom_excluded;
 	} else {
 		io = vfio_pci_core_get_iomap(vdev, bar);
 		if (IS_ERR(io)) {
 			done = PTR_ERR(io);
 			goto out;
 		}
-
-		if (bar == vdev->msix_bar) {
-			x.range = DEFINE_RANGE(vdev->msix_offset,
-					       vdev->msix_offset +
-					       vdev->msix_size - 1);
-			list_add(&x.entry, &excluded);
-		}
+		excluded = &vdev->excluded_ranges[bar];
 	}
 
 	done = vfio_pci_core_do_io_rw(vdev, res->flags & IORESOURCE_MEM, io, buf, pos,
-				      count, &excluded, iswrite, max_width);
+				      count, excluded, iswrite, max_width);
 
 	if (done >= 0)
 		*ppos += done;
diff --git a/include/linux/vfio_pci_core.h b/include/linux/vfio_pci_core.h
index c13d3e5ef6b1..d8e6dd6c6a2c 100644
--- a/include/linux/vfio_pci_core.h
+++ b/include/linux/vfio_pci_core.h
@@ -152,6 +152,8 @@ struct vfio_pci_core_device {
 	struct notifier_block	nb;
 	struct rw_semaphore	memory_lock;
 	struct list_head	dmabufs;
+	/* Set before registration and freed at release: readers take no lock */
+	struct list_head	excluded_ranges[PCI_STD_NUM_BARS];
 };
 
 #define VFIO_PCI_EXCLUDE_READ	BIT(0)
-- 
2.53.0

