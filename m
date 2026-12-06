Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A784606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 12:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=km4TES/Y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B8E0E10E95F;
	Sun,  6 Dec 2026 12:40:04 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011028.outbound.protection.outlook.com
 [40.93.194.28])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 28F8310E98B
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 12:39:58 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h6EX/eMqRRzUvAxyr7D8VWiWUZ3nkCTjJsSfXTTEadM4jG33cCSN4l8G85vKp0S+GbHizM95geNTCPkqu9C+A7R1TndP0nO0HXwWlaeUgJ/BMPXLkEjimjYuhGCMvRzSV1iFkHZqcKJ1umfrnwe0I/pfsa5x39ePmAWoRMU0eEGE1j0QECO0aHzpCUryiNJjBYLhHDnYvFBdtNiCzlyZmFQujxa+y9GPn35dIkCE9v85rFz3qrVP+5Fh77uqAB65i3oE5jnHfVZx96Rr7ZgIdu+/ODdS0ivr5rLihFo2tsOWv6zeD/7cZ33ozYy8F3S5ftaoGiF7pLzjTQ+46PGORQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vMa4mo1K88I9G7yY9DPXJCdg+IuyNVxuSyOB/jDYwcI=;
 b=lqfTmgtQ+Qzg60MCJkN4INmaOfctpx6uefGLveCMD/OVoM+ZQ4hvTVB5+H94fhE0BHOS/lnojwyTRy1L4pUgNK7YtZyFTO78XKkjnTKSk1LzpJdokIEsekTXXZ+oq4kPQOOlrrRq1p31WCYsngap83+wjc+O+2FtE3M4TCtSz634ufmpZNuPOnAvp9kSXJPFhqN4zrHAUrWy1QvXyS5AWZ6z4THzxvRJJ4ik8DyifNLqKlclpwC8Df9wrzMjy2IUyfqR0UXaUyP3AaQqr4dJ1LyhYzTKyiPC3Nx1dj4+SKYrsHNjNf6+AWlMi27Uv58cMR9NxN7Ovml0J8m3D04v3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vMa4mo1K88I9G7yY9DPXJCdg+IuyNVxuSyOB/jDYwcI=;
 b=km4TES/YpiFXjESa+fWcWi9GH+hFh72uq4HGdwVmsZqcFhWYHwp/BWnOkX9bxzHwOB5n7SuEsCIgy2FGp2XDOXCvsZnUrH00iG5Lx8iQdaFc03QZiXhL20tOlM0azotwSB7nGZbspt+0tFEQYdBScDbvyylHcRwg8mq1EQeowrqoLRZAPV0lJbuT5I5rL+ciiCWWOajwRcYBnEvWtkD9czuBrYwhuRbwZCfOvp3xe2kGOpXLbYz7om4uG/lj6mbc91QCAamogCFDdW5fHLb+KZljBGzD/7B+5KzbynyC4MVQKbeVW2jV3CEf7TmWYKTIaR7g0XX+chrEqF1eW4byfw==
Received: from DS7PR03CA0203.namprd03.prod.outlook.com (2603:10b6:5:3b6::28)
 by SJ2PR12MB9088.namprd12.prod.outlook.com (2603:10b6:a03:565::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Sun, 6 Dec
 2026 12:39:52 +0000
Received: from DSM2EPF0000000D.namprd02.prod.outlook.com
 (2603:10b6:5:3b6:cafe::5e) by DS7PR03CA0203.outlook.office365.com
 (2603:10b6:5:3b6::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Sun, 6
 Dec 2026 12:39:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 DSM2EPF0000000D.mail.protection.outlook.com (10.167.23.7) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sun, 6 Dec 2026 12:39:52 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 04:39:38 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 04:39:34 -0800
From: <mhonap@nvidia.com>
To: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <sumit.semwal@linaro.org>
CC: <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <mhonap@nvidia.com>,
 <linux-cxl@vger.kernel.org>, Alex Williamson <alex@shazbot.org>
Subject: [PATCH v2 9/9] vfio/pci: Refuse ioeventfds over write-excluded ranges
Date: Sun, 6 Dec 2026 18:08:43 +0530
Message-ID: <20261206123843.1727988-10-mhonap@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000D:EE_|SJ2PR12MB9088:EE_
X-MS-Office365-Filtering-Correlation-Id: 4b87a259-06aa-4fa6-8bfd-08df53960637
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|1800799024|82310400026|23010399003|56012099006|10067099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: 5eAgvPE41cIzwEp3XSHISm1a4qVzu+Uhzzs6STTJXPKFRL0EC5EpiuvBn8Ky6GoKxtRyntAn2F15dBwVhWSoTIDlbUMmxWvammNwWVqQMUD5JbDToXLe5XRQnbmBhq4U05FWwWB/7L9XND4HBVocXkOKSPupXh9h7sg+miUsD9+BOeFaQ65QiSz8On1SJWyOL4YCAf91oKsYoyBn/qNqOQ9HMI6CAfc6/5N7zEu8tU+U9anS8hzZYOl/krbvsZPD87LT8DGkzFKXOcfHySdCZT7Hf24K2UB78wosK6bk5/MPmmKJMBbl6tebz4DGwq1ssENdABqgEkwmI+aRQlacFk4aJcoGcmN9aS75tt0/YMYGya8Gk1dzlvSlLfVBgLbUcEvKMY1kXiEmwLEwPHTBvqkNf4qsx5V0lIcLyFw3/5dG2kK34Jq1YpuEKPGBmd4ZFoqhHnFTJwjhMFyNulhSK6mYDnIJWcGrysGQXf9Ro+mx7ax8DVQ8pfPDFZVHPYSvG0BESOd/vq3qBEz1gMX/sCLF+56pMqJNUL2suvUHFkMWE6yduSdMUcdHbio1W597jnyTpqLOnkoZ3tzx1e+vxnOeRkke2gCQCIjxU4kFASa/DqBR3I4z9PZS9NJR+DKuWq1vjUybh7KNDowZuTLD3Ft+5xbSHf6IQ5t+RJJflQxo4DVmR5HReuPRPJWhxnuuqegSUZ2adRo9bkyhYqVZKA==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(1800799024)(82310400026)(23010399003)(56012099006)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: O5Q6BdgpN72IgUk2lkwAE5p2tbfE3y5reh9/d1awbAQNDLOrzaNlTCyTWUdVlQzmBR4zo8mA2UeBNtYULqMyH3ddshXBg7aukkUNFF2bzbWrlZUWe22ACvUy3mPnEiRgiNhUn0XJjdYksJP2HhSb9T8GODLN893HFK+rhRsOe7Y/tHsvPtW2K7dOwiG6aIhoxbWQ3/an6jWVUQ/JtSByw7lTAQH+61xZeSX1S9oYLzVM6B4Nt2Pp7OmEUYKOae/XRmIqGUaSDXR4GnzI/ciKw/wE1XRN1Qk3OaPsRYVPskPlOu5MUy3uLgiusHUO5P/sbtSK/kXlx/Fl/9YKdxGfXKVREVaURis6xBiBmclxZDlc9Y/+3wFRnFiwE0iJKt8nqEIwxDZNK42FAwJmgvcfcicTTIX3Rrq2lPw9+LpAeZuEhu5qx0cbs1QOwDdcdu2r
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 12:39:52.3104 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b87a259-06aa-4fa6-8bfd-08df53960637
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: DSM2EPF0000000D.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9088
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

An ioeventfd writes the BAR directly when it fires, past the excluded
ranges that vfio_pci_bar_rw() honors. Refuse one that overlaps a range
excluded from write with -EINVAL. This replaces the open-coded MSI-X
test, the last reader of msix_offset and msix_size, so remove them.

Suggested-by: Alex Williamson <alex@shazbot.org>
Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/vfio/pci/vfio_pci_core.c |  2 --
 drivers/vfio/pci/vfio_pci_rdwr.c | 20 ++++++++++++++++----
 include/linux/vfio_pci_core.h    |  2 --
 3 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
index 84d178d72bcf..00ea415e4b5d 100644
--- a/drivers/vfio/pci/vfio_pci_core.c
+++ b/drivers/vfio/pci/vfio_pci_core.c
@@ -2242,8 +2242,6 @@ static int vfio_pci_exclude_msix_table(struct vfio_pci_core_device *vdev)
 	offset = table & PCI_MSIX_TABLE_OFFSET;
 	size = ((flags & PCI_MSIX_FLAGS_QSIZE) + 1) * 16;
 	vdev->msix_bar = bir;
-	vdev->msix_offset = offset;
-	vdev->msix_size = size;
 
 	if (bir >= PCI_STD_NUM_BARS ||
 	    offset >= pci_resource_len(pdev, bir)) {
diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c b/drivers/vfio/pci/vfio_pci_rdwr.c
index f4654b565da8..c334ed98ba0e 100644
--- a/drivers/vfio/pci/vfio_pci_rdwr.c
+++ b/drivers/vfio/pci/vfio_pci_rdwr.c
@@ -451,6 +451,20 @@ static void vfio_pci_ioeventfd_thread(void *opaque, void *unused)
 	vfio_pci_ioeventfd_do_write(ioeventfd, ioeventfd->test_mem);
 }
 
+static bool vfio_pci_bar_range_excluded(struct vfio_pci_core_device *vdev,
+					int bar, u64 start, u64 len, u32 flags)
+{
+	struct range r = DEFINE_RANGE(start, start + len - 1);
+	struct vfio_pci_excluded_range *x;
+
+	list_for_each_entry(x, &vdev->excluded_ranges[bar], entry) {
+		if ((x->flags & flags) && range_overlaps(&x->range, &r))
+			return true;
+	}
+
+	return false;
+}
+
 int vfio_pci_ioeventfd(struct vfio_pci_core_device *vdev, loff_t offset,
 		       uint64_t data, int count, int fd)
 {
@@ -470,10 +484,8 @@ int vfio_pci_ioeventfd(struct vfio_pci_core_device *vdev, loff_t offset,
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
diff --git a/include/linux/vfio_pci_core.h b/include/linux/vfio_pci_core.h
index d8e6dd6c6a2c..bbefe3c6af1a 100644
--- a/include/linux/vfio_pci_core.h
+++ b/include/linux/vfio_pci_core.h
@@ -118,8 +118,6 @@ struct vfio_pci_core_device {
 	struct vfio_pci_region	*region;
 	u8			msi_qmax;
 	u8			msix_bar;
-	u16			msix_size;
-	u32			msix_offset;
 	u32			rbar[7];
 	/* Flags only modified on setup/release - bitfield ok */
 	bool			has_dyn_msix:1;
-- 
2.53.0

