Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45815606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 12:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WWOqGnoU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A17F310E98C;
	Sun,  6 Dec 2026 12:40:00 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010053.outbound.protection.outlook.com [52.101.61.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 770AF10E95F
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 12:39:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XdQS/YYxwK9iTjE5CvoMn6j5FhWJm2cJlKdb/oUaOGh2mknTzwbOc+bJHjXRhVJ/M9wSfqEs8xJpGvquJSNWvp0HO0nNHXeg8Pg1L+aSLQpaR2LF/ZRDqQAPhblbHWHCuBTZTgfIU4MbiIUauI3gYaRFxdNINwqAku/po+sHacPJSpS/flExusNztDac9dY/ukyZqMAGGEb2JMn1MQjXQ1dtmDy3kj1VbUTx0K4SMo2Wg4EdQ+Y3vFSeURezO9s7EMtGaWSY/G0uxZDkiTszxdOLMNHhZUIp732PsKEj4uxGV6OVVGsDzpcjmU4f0aE6a8J/lAATJyn3lcQJVqgVkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0KCX0WnvEQnQ103VgnZw451YTPQvunw+6Y5nGFCxM84=;
 b=m7DnKH4bYhwVO0/rSHhsasTcQUbXSkuHEo+A0gu8hzZ6AxmdXvKsn4Opl6DHy7YvF+orbhZNSNVXL9C9JSFeCQbGsQe0L2xImYes/cxQfHIrYTzyUZi1unvQzKVg6+8tp/fGEZc5arcH7ET7tSkd03PcQP/6rzXbNdhikBF6g2tBg8L8o5u19f06gU20s9bjKMo6+jDRo1x7beoqYadOzZJH0tZqCc4MghxWi+X4Jp1cV2rO0cKWnHR+CwI3sm/MuM/zaw4pmgqBh4nQMrq39Msjw0cYvL+UvXLUqc4B7/DGS6Y5acCsKWW1Awrk16er4XiOM1ukEseRakn+R3Td+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0KCX0WnvEQnQ103VgnZw451YTPQvunw+6Y5nGFCxM84=;
 b=WWOqGnoUYBaj5n4AzTVOlUA9lerOkUW3k68Rur2J9eC288pCbe5CdFaVsvrJmlWKnX9L/M+q1sw3BLEy3K16riPNTEI/C7jvUuhueKF9mp9s+gPrgawxdjK5bvYDhxulJvKacjdrU0U0Dco6FK4J9ruk2I6KOkh0wbLOWIIuaNLJht7jJsq7cbwoj7jpwTgLEmcoOUE0liaKxn2scrF3hP/33bwLKocuAXx70swXNsmNsJWkf9bolbtbCBFYAgCGI3jIijFnfCqlIzYPaK1+jLsdATNBmZnqJf+zvmJXs3KHzKXUKZHFv73t5NjoWIqVRsLfpsg4WghXbjHwZs+v+w==
Received: from BN9PR03CA0345.namprd03.prod.outlook.com (2603:10b6:408:f6::20)
 by LV1PR12MB999328.namprd12.prod.outlook.com (2603:10b6:408:3f8::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 12:39:49 +0000
Received: from BN3PEPF00022BDB.namprd03.prod.outlook.com
 (2603:10b6:408:f6:cafe::57) by BN9PR03CA0345.outlook.office365.com
 (2603:10b6:408:f6::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Sun, 6
 Dec 2026 12:39:48 +0000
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
 15.21.709.6 via Frontend Transport; Sun, 6 Dec 2026 12:39:48 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 04:39:34 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 04:39:30 -0800
From: <mhonap@nvidia.com>
To: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <sumit.semwal@linaro.org>
CC: <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <mhonap@nvidia.com>,
 <linux-cxl@vger.kernel.org>
Subject: [PATCH v2 8/9] vfio/pci: Add per-BAR excluded ranges and put the
 MSI-X table on them
Date: Sun, 6 Dec 2026 18:08:42 +0530
Message-ID: <20261206123843.1727988-9-mhonap@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BDB:EE_|LV1PR12MB999328:EE_
X-MS-Office365-Filtering-Correlation-Id: f3a37347-b8c7-4a5a-d77f-08df53960422
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|261009223027099003|22082099003|18002099003|56012099006|261021123027099003|261102123227099003|261026121527099003|261022105027099003|261026140227099003|261028144727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 402fFdrKZRIURc8Hpx8fyUj0JC9tKOlzpKkF49mbKB8R7gKhXra/b2RkNOeQ1wXMxLq2I1LX5ELJp42Mu8JuWRhjzL2IV8CTKd7cRQZGti5dLxgsC1EdFCeYAgs20R1yH31rmzDtVYk8GyDAytjA34rXkAV1VsZHUtYLcmLntOiwB2oe6ab13EASFXW7mTGTKz68jplJlOzNm09ohHaQhbNAUh2adhS9WoGWsWZt1AO5YoKDwGZ4xNYP0gcpLGKHd/vmLQDeSimqp2XIWW/+NDTVwfL7r2xIa+fbwSCPWP3rITJp1NFuC79lK7stSdqRDvcqrQByq59qNdNWvC4mPoerEGLgHGB7h5DKOcs3V0PAFHSlRpN0Me7+uRgmXOoKMO+Xmc8FeRnGz2xWn/hx1MbzsYlwjAXrrwS/sHDZZ4XZWpzHKgNQ9sMTA58NtDNyKmC8tyLO0SIF2Zpmzzxle2TmPBQ5KdISS7tSeLm/qLBzyrkiO4fP/K1dT9LrQBW0wgv9Zyt6FQeC6Ra93sdQcwVkR/SWlZkgRMAelTZZaoL8Htl8p+VRkxgY/7mGpvKGt0oz8jyO308KqtGmuIzdCEWewC+SU3MK/YYQ7LbKR361k+y9qO/tuOCa9ZISSxd6Zygt8EmaeAkbOm0CuFcGyYOzNkqP6RPmc7nGN3w3lJGKAfIcPXULjTi597vB9ND1YGT+VJ27h9dXPlmvn/VA/g==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261021123027099003)(261102123227099003)(261026121527099003)(261022105027099003)(261026140227099003)(261028144727099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: hpObnV4ioDiQbmH3/FIKB55YBRiaprjNf81fgowfjgVU9js4Y27ryoMvNQUN1Fu3nUAb4Nmy3Y65O8pttrB+bss3WQNGWGzy9ZSKS58jlItkN1Zq6jbrLdlAYmOa10PnjdZFKi+qzhi1G4fQ842EGD0DnZ1YexKpryjtb9gGvdd1CjsYlk/NvmN/PNZ/xJ4K0Fyzilm1Zi0RkFoJILqVeJv6oPEYOhYbLcPYhkE8Dexzh/gaQTTZOsR3nUbmLY5pBDZ/WA9TWPU1QL0Ab42ZLL1N8MKya4Y7m373dXni4Uv9Y+TBE1GuvdG/SQLhS/+WjtZPxBvHYkwNXlfluW1CXn5OKexRzX/wfw1+F5+S+0m6IeRu4clUJzlKGrsGTmmMoO+q/PNVwHIaH0/RgjbXIE9jXVWzqIUn38CA7a9LeKSceYEZNTj7oL6DhyzZbKbq
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 12:39:48.7732 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f3a37347-b8c7-4a5a-d77f-08df53960422
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BDB.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB999328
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

vfio-cxl will add the HDM decoder registers of a CXL device as a
second excluded range of a BAR.

Keep a sorted list of excluded ranges for each standard BAR, built in
vfio_pci_core_init_dev() and freed in vfio_pci_core_release_dev(). The
lists do not change while the device is registered, so readers take no
lock; a range added after registration gets -EBUSY and a warning. An
empty or overlapping range, or one past the end of the BAR, gets
-EINVAL.

Decode the MSI-X table location once, in vfio_pci_core_init_dev(),
instead of at each open, and put the table on the list of its BAR,
clipped to the BAR. A config read error fails the init with -EIO. A
table whose BIR or offset is outside the standard BARs gets a warning
and no range. The ROM BAR keeps its list on the stack.

Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/vfio/pci/vfio_pci_core.c | 136 +++++++++++++++++++++++++++----
 drivers/vfio/pci/vfio_pci_rdwr.c |  16 ++--
 include/linux/vfio_pci_core.h    |   2 +
 3 files changed, 127 insertions(+), 27 deletions(-)

diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
index 92887de0c83c..84d178d72bcf 100644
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
@@ -2165,6 +2149,117 @@ static void vfio_pci_vga_uninit(struct vfio_pci_core_device *vdev)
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
+ * Ranges on one BAR do not overlap and lie inside the BAR.
+ *
+ * Return: 0, -EINVAL for an invalid or overlapping range, -EBUSY once the
+ * device is registered with vfio, or -ENOMEM.
+ */
+static int vfio_pci_core_add_excluded_range(struct vfio_pci_core_device *vdev,
+					    int bar, u64 start, u64 size,
+					    u32 flags)
+{
+	const u32 valid = VFIO_PCI_EXCLUDE_READ | VFIO_PCI_EXCLUDE_WRITE;
+	struct vfio_pci_excluded_range *x, *pos;
+	struct range r, bar_range;
+	u64 bar_len, end;
+
+	if (WARN_ON_ONCE(refcount_read(&vdev->vdev.refcount)))
+		return -EBUSY;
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
@@ -2185,6 +2280,12 @@ int vfio_pci_core_init_dev(struct vfio_device *core_vdev)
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
 
@@ -2200,6 +2301,7 @@ void vfio_pci_core_release_dev(struct vfio_device *core_vdev)
 	struct vfio_pci_core_device *vdev =
 		container_of(core_vdev, struct vfio_pci_core_device, vdev);
 
+	vfio_pci_free_excluded_ranges(vdev);
 	mutex_destroy(&vdev->igate);
 	mutex_destroy(&vdev->ioeventfds_lock);
 	kfree(vdev->region);
diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c b/drivers/vfio/pci/vfio_pci_rdwr.c
index 66616dfbe63e..f4654b565da8 100644
--- a/drivers/vfio/pci/vfio_pci_rdwr.c
+++ b/drivers/vfio/pci/vfio_pci_rdwr.c
@@ -251,7 +251,8 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
 	struct vfio_pci_excluded_range x = {
 		.flags = VFIO_PCI_EXCLUDE_READ | VFIO_PCI_EXCLUDE_WRITE,
 	};
-	LIST_HEAD(excluded);
+	LIST_HEAD(rom_excluded);
+	struct list_head *excluded;
 	resource_size_t end;
 	void __iomem *io;
 	struct resource *res = &vdev->pdev->resource[bar];
@@ -288,7 +289,7 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
 			return -ENOMEM;
 		if (rom_start < end) {
 			x.range = DEFINE_RANGE(rom_start, end - 1);
-			list_add(&x.entry, &excluded);
+			list_add(&x.entry, &rom_excluded);
 		}
 
 		/*
@@ -300,23 +301,18 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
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
-	}
-
-	if (bar == vdev->msix_bar) {
-		x.range = DEFINE_RANGE(vdev->msix_offset,
-				       vdev->msix_offset + vdev->msix_size - 1);
-		if (list_empty(&excluded))
-			list_add(&x.entry, &excluded);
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

