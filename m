Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44CB8606A688
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 12:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Dz73BWac
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5DEC010E3E6;
	Sun,  6 Dec 2026 12:39:30 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012008.outbound.protection.outlook.com [52.101.53.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1296E10E3E6
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 12:39:24 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NqsOdbnumA0pzi04+R6STjlKHfLPvBgp63/+x2FQ6jFlOMJxjzvuDxqLXXCmLnVf8MMyq+r0SrTByVGZaQSbWgjMf5LtrpniIW2Uo9ejgc1qZKZcG5ty+M/BtCutjzZffMd94DGHHvWpS93HzsVSTJGMN7lTuCnhma6XABzH/vk9bP/4skQ0FEYw7UuQauAO+7uucYYrM/XD13J2ifwcKB7JuSbD4VHf6Z4CkYxgtZDR6nqgGOYiaAyCu3jvLqAiysYRjTpKc/4zHkXPv030XPi4HdcjI+Bo1KQtAtxG1NDe890tpMp7Z+LfzlCOADxeUd+/6dLYLGsQ9RtPtVJ9ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qf/jT5oOL0Gyyg2RnsVtB2W7j+nYiefQ5t3IOPQsYlc=;
 b=hEOafNC10t3XFVEZ9mn8s3wTCFHgvcfYmfT4XgQkPoTMI5HA6Xu3yij9iuzsuOJMpR96zvhJEEYnyPIl/LFyFVRD6MpUSHYNdGh+2jTzr9HHkYeQcC9KQlI0hfv9DHJxKdxP5Elp/LY3xKy2DPjriWSPsz/IOr8bthSfuHzQputMAIrmERX0kTY2tU8H5IFa/q4LlKBJZMxImioXukhYJvC7g2SS78pewrv/phW08yQ7ozyyAlJNsTJShj3FcyRT9ymVha0plx8v6cgwbVOAMrf/1wJsmTTwJT6hCRXquiGIM7Zadj4FaqDsIoQ6epumQKwB3MvIZToDUU1rxmcp8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qf/jT5oOL0Gyyg2RnsVtB2W7j+nYiefQ5t3IOPQsYlc=;
 b=Dz73BWacs9hP36PYvyrmJe3+WIbhv97ys8iHbFtUnSCncM2derqrXPBbwyLzEoIILyxFN5iwMKFKKH4Ql642bBa9xvZrlI2gwPq9tcwYGQ3TJ0xUrlS2GM/coCpv58kXvHgKZ8mFGuOIeKZX8hL0k1m9UXXAs5GC5mdsPC8ZlirOwth0ZeW9Bij0M6EE0vjzH3IQCdXQmLYLpmSkrNWnppWo0pO2uWaRX+cW8bD3FYp3f+V1TdI6FFo8CdrL4IVFbE8Iz/abUZJaSQd3n7UQNjKb8JA42FfP4wyXZLM5v36zD/e1ldWx05Rqt0Onr3hZDObf7z4WJPL9s3uYfNB2yw==
Received: from BN9PR03CA0354.namprd03.prod.outlook.com (2603:10b6:408:f6::29)
 by DM6PR12MB4315.namprd12.prod.outlook.com (2603:10b6:5:223::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 12:39:18 +0000
Received: from BN3PEPF00022BDB.namprd03.prod.outlook.com
 (2603:10b6:408:f6:cafe::76) by BN9PR03CA0354.outlook.office365.com
 (2603:10b6:408:f6::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Sun, 6
 Dec 2026 12:39:18 +0000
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
 15.21.709.6 via Frontend Transport; Sun, 6 Dec 2026 12:39:18 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 04:39:04 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 04:39:00 -0800
From: <mhonap@nvidia.com>
To: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <sumit.semwal@linaro.org>
CC: <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <mhonap@nvidia.com>,
 <linux-cxl@vger.kernel.org>
Subject: [PATCH v2 0/9] vfio/pci: Per-BAR excluded ranges
Date: Sun, 6 Dec 2026 18:08:34 +0530
Message-ID: <20261206123843.1727988-1-mhonap@nvidia.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BDB:EE_|DM6PR12MB4315:EE_
X-MS-Office365-Filtering-Correlation-Id: c07eda9f-338c-4f51-77f9-08df5395f1e4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|23010399003|1800799024|36860700016|11063799006|261009223027099003|13003099007|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: ou/li90igtHdGrcBAhSVUq+cgwBBj8kGiBhaMUFqEtO7YLdbCF3vGNQvSx4LxIF8HmIOF4QPpQYnyWaTVk6QaFafYPo8In9NJReJtnjuOPcLZIEz8W79gJoUWl6rEroDUNgNEhZnyh7f1XWrE5a2Qwznkx0S/HDEheqXzyZNl60cdDrGzTz6xXISbo1Y5CGff+tfJ8DBRilTenh3oVBDe3aFMYFQGLNo/OfWrwSNR9WAme8cOBUagPLlIZpgWlHxagPWvnCoGIhrH7xfPS67Fl5GrpkNMKgL4yiPPY8xXxdQ9W4YxJ87lmdDqQOikBRMNkaiVtFp5K4lOd+k6wZt2so2pQJ2ubcfla07Iu784ohaI62pUicbJACiNo04tjyHYDq+kIcJSsPsysxotefrGdopylloBLrPvyP9ABrzUxpTL489PPRmVXZWpX56R4e++sg1tWYndKZt8NArhwTYr3HB+cFXdR6Np+Tgk025a31KMOvsd2i9cZQbxd8ldPnvIM+oEP6JZxloY9o1iGxp9zlLSx7VKyn/B4EBH1drywtXQJ53TXSSCfm4+ptQbWXdxeokFTxc92t232aMjHjD60+3Tvu0pSldFI5XgIjy/hpKDeX8q4x6vUfsbQY0E9dzUNLbiTIZfVQER13uZ7fr3ljMeiChCSt1YRJAKI7WHAQcuOkphZJiCAU7iDngVKeGuOUGrav8ZhfVS5/2aw/nAw==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(23010399003)(1800799024)(36860700016)(11063799006)(261009223027099003)(13003099007)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1yFBbju0wMtdqEXsmufI4gvFVeyBiwLaNgclg6/Fl+5FbUEUINOYWgiF5JYZtZawy4Bnl22EGUi34DFdMBX2lxUDxyy8ba+sADO8uyjTvaVNJnuBQcQBBOc1xPwBEWFvrp0hyFxyBZOyS20GEByrc98WTPvg/BoRNBTl091Oh6z1HrBzHq3CjZc9ys2+KF+zKerkrJJt5PxkHINbExmvm0oTfOZ0q9XnfHcba8KTsXkrcG8hll7RGYObojkMwGyvRcLJwg7jJCZK0gwjUFg9bIg4Qirjwv0jkRDixTI2OewVzd9i1iou3HEoJSu0RXRyATujGsmJ00Pcce45m+QcseP8pnynQy4Xo595SWQH/g0VdtAaFNq3jbUwrrhBcGJ6YuVBfSbLmN8KoWwJaS0kYZ7lpp119qc+0CLNjBdALS1voekHFO5IcEHpl7F9a0oN
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 12:39:18.1618 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c07eda9f-338c-4f51-77f9-08df5395f1e4
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BDB.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4315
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Manish Honap <mhonap@nvidia.com>

vfio-pci keeps the user away from one range of a BAR, the MSI-X table.
vfio-cxl needs the same for the HDM decoder registers of a CXL device,
and Piotr's xe RFC [1] for ranges of an xe BAR. Alex asked for one
generic interface [2]. This series adds it, with the MSI-X table as its
first user.

Patches 1 to 4 are fixes: two error paths that do not destroy the
mutexes vfio_pci_core_init_dev() initialized, and the two bugs Sashiko
found in v1.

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

Changes since v1 [3]:
- Patches 1-7 refactored and added Fixes tag as per review suggestions.
- Patch 8 reads the MSI-X table location once, at init, and a config
  read error fails the init with -EIO; patch 9 removes msix_offset and
  msix_size. A range added after registration gets -EBUSY.

Testing:
- Series applies cleanly to linux-stable v7.4-rc4 (b6a9fa34ce41)
- Tested with a passthrough ubuntu guest on VR-NVL72 system with
  running CUDA/UVM workloads in guest.

[1] https://lore.kernel.org/all/20261105153738.1938345-1-piotr.piorkowski@intel.com/
[2] https://lore.kernel.org/all/20261105085032.679881ff@shazbot.org/
[3] https://lore.kernel.org/all/20261202093250.1683744-1-mhonap@nvidia.com/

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

 drivers/vfio/pci/nvgrace-gpu/main.c |  22 ++--
 drivers/vfio/pci/vfio_pci_core.c    | 141 +++++++++++++++++++++---
 drivers/vfio/pci/vfio_pci_rdwr.c    | 165 +++++++++++++++++++---------
 drivers/vfio/pci/virtio/main.c      |   5 +-
 include/linux/vfio_pci_core.h       |  18 ++-
 5 files changed, 270 insertions(+), 81 deletions(-)


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.53.0

