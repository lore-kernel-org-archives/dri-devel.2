Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E701606A327
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 18:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CVK0V8zg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 510E210E0A6;
	Sun, 13 Dec 2026 18:56:40 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011037.outbound.protection.outlook.com [52.101.52.37])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 686CD10E0A6
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 18:56:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Fwd3R5eGS2Q7v11rWGDbHdf9UMhBCYeFKKU659nU7RNU/XppQt4ia0SHfMwg2uF+2ZSXRonnwJ+7UUSUd0QnNoWVUE+p3AB0ZU9SFmJcdavmaIhDcXlXnyE8FoeOhFTxhLXUesL4DmPv/LYmUIRgFl8/VeazB7/adAhwXtTpb3a0tYK+rNZFWz2KRIJ2+AQ/EwCVUAxJIL+ZehJIyxaF/MF+KspJ3ARN8ItaKSLE8uirrYTACiFwZj/o0F+AacXFMVEZilyCSBBKjTQ8cTjq1xdhau6udXILYh607PXLGE+G+KGTgIT8+SYIM206bif3bmufazPqhxheNosmVj8Hjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VRy3FB+TVrACHVo8C+8G3gmtPK7R/1tpwUf8MnsQdbs=;
 b=EtUWwS0+nBzhB4IO8kVM7pWzeS97TxJKEOXBXo24ZTJqiw4AxLAPz04n4NipiBicn5Oj4rU5Ggtp3xDbIs8lbHcLbw17EaVqzcqrv4VWzIpE6bZYmJBh7dnlFjkd0gxvOzpLpXrutZNCS5o35ijD52kPcdpLuNf+QeJMT3bbdOzVzH17EFv8sy94W5gRPpNvfAxK/usgeSW/MDK5eIAsrmP1N8C8D5P4gSOJm0gqlR7QjeNbX8B8w2pYux3c3muoHIJmUDTFRb0P3w5rcsO5Y7QEkqENqZD0WZ0minF9XevhDjGfab/pTarbnv24/fBkh0oZUHp4WlecjQfiebWiVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VRy3FB+TVrACHVo8C+8G3gmtPK7R/1tpwUf8MnsQdbs=;
 b=CVK0V8zgsjwaaWPcvlc1RdVlaJ1BR+eTFUL2fKC4vJAQYYL9Z6nvCajRrX4c+EMIIBJaIvekSC2xKi0sSuQgzuJlTBFHmYkr9i5wPbc/BcCuoMCD80U8+zQ58t2C73DoBmuEMXxbDQBqY9h4KBa+jqV+2uNtPmF1LkXwVg/I/fW6nhpJRJWOFtQdEwXaWBivywC78o3BJYI677C85eAPOraoIr0d2wdd/cFGbS2IVT36znUoiJoEFOGHsuzuUitP7dwZMk7F9G3F2zTcdsawbAk2sFOx//pcE9zH/lnCnCPkRkbnLkITKr9fQllG9o4TOLjXt+yLT6tQ3eEZUaBfvA==
Received: from CH0PR03CA0363.namprd03.prod.outlook.com (2603:10b6:610:119::32)
 by DS8PR12MB949492.namprd12.prod.outlook.com (2603:10b6:8:449::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 18:56:27 +0000
Received: from CH2PEPF000166BD.namprd04.prod.outlook.com
 (2603:10b6:610:119:cafe::12) by CH0PR03CA0363.outlook.office365.com
 (2603:10b6:610:119::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Sun, 13
 Dec 2026 18:56:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CH2PEPF000166BD.mail.protection.outlook.com (10.167.252.7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 18:56:27 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 10:56:16 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 10:56:12 -0800
From: <mhonap@nvidia.com>
To: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <piotr.piorkowski@intel.com>,
 <sumit.semwal@linaro.org>
CC: <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-cxl@vger.kernel.org>, Manish Honap
 <mhonap@nvidia.com>
Subject: [PATCH v3 0/9] vfio/pci: Per-BAR excluded ranges
Date: Mon, 14 Dec 2026 00:25:48 +0530
Message-ID: <20261213185557.4160807-1-mhonap@nvidia.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166BD:EE_|DS8PR12MB949492:EE_
X-MS-Office365-Filtering-Correlation-Id: 33b3e5d3-4071-46e6-3ea7-08df594acafb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261021121427099003|261021123027099003|261022105027099003|261026121527099003|261026140227099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info: sOWPKCk/EKXHNeq6BzDzbi+/yT9E8cqaYDZY1hltL+hFVs+evE10EaegSfWPgh5fs/KOzru+Pck1k/xlxvjEidz9tcPJp0eObHU/FpKVPbcJIeOZlrv9fQD+C+lBUwI1Ubqq3A0Qfwt0QUKV8oIy6MaETD2maYn3OO2F95caDcETeQSLA9eWhM8eBmiAOlISMw9GYo4XJOgKbUV8WEXRULSZ2/FIpvtH/gEw0VfwVIJ6feQuTc33X1t40UlMKxj8zcB+BIt7xYEfLUU7U+9nibyB9oLYFOd8iqad2XSeHN/s2a+s8Q+rB8hznsg7q+6N7KjrA8pbjcmnNwJlxHBg6nGH8PBX+lmJwHJPKUT2+g/ovxvfrB5RggTyQ20xViVn/+cdWcrhjc79oknCC8VEvLzjTRG8HsEZGvzTpxIgo5xbes199rOTY4u0PK9Y2azglET/KRHpPxgu5CxmoH583Jrz39BBq0O7QnqdHDFjqq1FYOInulLppSwCjdDPfsOJes/84ak7VNwq/pNxYmvTeuSokB/c0IOf4uN78cyfQune/GDEbizvj1Q1IQqogTzNfzTS1Pdebnaki5byD6lpn2tBHPncdk0wTZe3tdBSZfAwDt9UFMEzJ0sQ8b4CrWyKknuRV1dwTovVHzTxYfeykLqYvnlOHvfbZLZ1VbyAhx8mgKnnW6dg4skmeNrg+tF20uQ4qRH18j7wlDRx96qn/Q==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026121527099003)(261026140227099003)(11063799006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: MRxQfYw0I6ySrwTWq2nVOjwyqARr5SVSFxxACTXaDu9wdxAvSksIvgj3r3DngeTwksRG4jW/3SEJYRQvJeA6i3mxtUCKITDHoTBn/rs5NGu4iZUqfcCiCXN7EBcJB+/9qomhoKmPOSt1PL+r0W35MdVxTr6+9gx5gmmJCVawgwbjCuBriM5m0605j+F/y4bJPR55kzJznf5D9DE+e6E1jQzSj6nlDfzrEJD5JH9+nyVW2znauqoNCHokoZDhWHLNAKDQqXA3h96aYxmcdH0Pnx/9wzHnO04nBlpt+bMe0UNtS3DO9YFTqbimqVBzNhZB/EvanSdtdE4e8ihnEe1uQzeO+MbF4wOaTl5rEjvl/2RroudWSw1tE1n+oujZvX8v9eCnRuFyziHZ12sdkJ0WuPmDxCREXDwTro8vIhVKY3/YkHRussq1BkbLPEb5HYne
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 18:56:27.6676 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 33b3e5d3-4071-46e6-3ea7-08df594acafb
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF000166BD.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS8PR12MB949492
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Manish Honap <mhonap@nvidia.com>

vfio-pci does not let the user access one range of a BAR, the MSI-X
table. vfio-cxl needs the same for the HDM decoder registers of a CXL
device, and Piotr's xe RFC [1] for ranges of an xe BAR. Alex asked for
one generic interface [2]. This series adds it, with the MSI-X table as
its first user.

Patches 1 and 2 release what vfio_pci_core_init_dev() set up on two
error paths, which patch 8 needs. Patches 3 and 4 fix the two bugs
Sashiko found in v1.

Patches 5 to 7 turn the excluded window of vfio_pci_core_do_io_rw()
into a sorted list of ranges, each excluded from read, write or both.
No functional change.

Patch 8 adds a list for each standard BAR, fixed while the device is
registered, and puts the MSI-X table on it. The table location is read
once, at init, instead of at each open.

Patch 9 refuses ioeventfds over write-excluded ranges, in place of the
MSI-X test.

The vfio-cxl series adds the HDM decoder registers, and the mmap and
dma-buf exclusion with them.

Changes since v2 [3]:
- 1/9, 2/9:
  - Fixes tags dropped
  - Reviewed-by added; the messages name the later users of the error
    paths (Yishai, Jonathan).
- 3/9:
  - simpler fix (Alex).
- 4/9:
  - The message gives the alignment rule of vfio_pci_core_do_io_rw()
    and the one-dword limit of an I/O Request (Richard).
- 7/9:
  - size_t loop variable
  - the loop runs under a NULL check of the list instead of after an
    early return (Jonathan)
  - the MSI-X block moves into the non-ROM branch, so patch 8 only
    replaces it (Alex).
- 8/9:
  - the message says why the ROM BAR keeps its list on the stack
  - kernel-doc wording
  - the registration helpers instead of refcount_read()
  - u8 bar
  - a comment on the clip of the table (Alex, Sashiko)
  - the insertion point in its own variable
  - the message says that a config read returning all ones also fails
    the init (Richard).
  - Blank line before the trailers (Jonathan).
  - Patch order unchanged: Alex asked to keep the steps from v1 [4].

Changes since v1 [5]:
- Patches 1 to 7 reworked after review, with Fixes tags added.
- Patch 8 reads the MSI-X table location once, at init, and a config
  read error fails the init with -EIO; patch 9 removes msix_offset and
  msix_size. A range added after registration gets -EBUSY.

Testing:
 - Tested with a passthrough ubuntu guest on VR-NVL72 system with
   running CUDA/UVM workloads in guest.

[1] https://lore.kernel.org/all/20261105153738.1938345-1-piotr.piorkowski@intel.com/
[2] https://lore.kernel.org/all/20261105085032.679881ff@shazbot.org/
[3] https://lore.kernel.org/all/20261206123843.1727988-1-mhonap@nvidia.com/
[4] https://lore.kernel.org/all/20261211165312.4db7b52b@shazbot.org/
[5] https://lore.kernel.org/all/20261202093250.1683744-1-mhonap@nvidia.com/

Manish Honap (9):
  vfio/virtio: Release vfio-pci-core state when legacy I/O setup fails
  vfio/pci: Destroy the mutexes when vfio_pci_core_init_dev() fails
  vfio/nvgrace-gpu: Return 0 for a successful resmem access
  vfio/pci: Refuse ioeventfds at an unaligned BAR offset
  vfio/pci: Pass the excluded range of vfio_pci_core_do_io_rw() as a
    range
  vfio/pci: Split the contiguous access out of vfio_pci_core_do_io_rw()
  vfio/pci: Take a list of excluded ranges in vfio_pci_core_do_io_rw()
  vfio/pci: Add per-BAR excluded ranges and put the MSI-X table on them
  vfio/pci: Refuse ioeventfds over write-excluded ranges

 drivers/vfio/pci/nvgrace-gpu/main.c |   8 +-
 drivers/vfio/pci/vfio_pci_core.c    | 151 +++++++++++++++++++++++---
 drivers/vfio/pci/vfio_pci_rdwr.c    | 163 +++++++++++++++++++---------
 drivers/vfio/pci/virtio/main.c      |   6 +-
 include/linux/vfio_pci_core.h       |  18 ++-
 5 files changed, 269 insertions(+), 77 deletions(-)


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.53.0

