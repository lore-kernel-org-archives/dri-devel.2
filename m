Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5ACA606A32C
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 15:25:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=uhlF7oA8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ECAAD10E875;
	Sun, 29 Nov 2026 15:25:53 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012058.outbound.protection.outlook.com
 [40.93.195.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A507110E875
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 15:25:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fYQuWmkSvr07Eug+0NFkHa7nRun6O3kwWqBvAo/pvnnzkiVPkne8mkJB38+2IuwR4Vc1JqzyoUKT8/WmHW9k1s1AmZ2y2omLqtjf3cMzf8QlzvNYE8Ss1Dj2EgjRKWvc4vmY/wSdOdU+rBCq8g/jCgwLTw2JOLc3TIBbPxvK5UUI0Xq7g/tshu/xp+mKbsF8slEuJlv3Y7dSrpVZ1rzyVyNLxnuMTDeieaQuEVtj/MMrdix6rxE4mgwvMNo0ZX3MxV4jXectag+VtDdV3d5/DkArlFD5zvl54LxuzjVbZbPzhmqL+mepRPujxGuOnSlDVh+6djtjlAIdE49ZgS+ppw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ONmucdfjBjLmengY2Oiz22ocYRAdgsxnY/oDNeSNZQM=;
 b=w+FPR16DJ5CwZFojHLDAbHk8sTi8MBiiAasMii645rm2Cpqsxi1dOeBCcQxeypocEYCU9TRXIU7Ayd13/Z/X9bpgfhudnNUx8Vdsaq+9lO+Zxe9rnxtclKknT8ivNYZk6IiwwEowfnkqLQJ63oZ4TkWtrJvCtl1qqGZJFK6w2s1JDxUkn5ewDY1xWVcYb5XQYlcVVwvQhSgMheiRn5xepvlS3y0nZ7rPLtkUxfnt9pqG/6xpbadprzEDtm3l44zmDMi+yEyPcoMyQYWiiM+AWbgdxYQI7VcfwBHAmPX8phv94HbBRAgO+UuPHI4UGD2AW4YdywMtLWcoHW8KNvt9Aw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ONmucdfjBjLmengY2Oiz22ocYRAdgsxnY/oDNeSNZQM=;
 b=uhlF7oA80g9UNx4rRbLzLa2mXzuZekeFgxJKPk0Ik/BwE6UU4dOLCXn2oqzaGGa8DdxLSxwnDfxdyGCXhoZ2wqD/nFOtIv5Ey5romGkS41ywFNeYueP9BdkZeA7JJdhAGLssJZbC6gFbKzhQO/tJxwpZcSb1ddnrgh332AaXZq0uGge+VCxjMcvahhv++JIxkVu6PHMn0jUQXAqxdq1YQGOWZUUicqe7/yL7pLtACg+vzWRotZF6fCmYzGzmHbtWjRVHXP4b7Q74WI0TUxL26Jp2HUl8R7lngjfsjSqABZBEvk0AI9j5+UIOsBg/fdt4D1zQOyv3GDSi2tJGyBaT+A==
Received: from BYAPR07CA0090.namprd07.prod.outlook.com (2603:10b6:a03:60::18)
 by CH3PR12MB9394.namprd12.prod.outlook.com (2603:10b6:610:1cf::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 15:25:40 +0000
Received: from SJ5PEPF000001E8.namprd05.prod.outlook.com
 (2603:10b6:a03:60:cafe::af) by BYAPR07CA0090.outlook.office365.com
 (2603:10b6:a03:60::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 15:25:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 SJ5PEPF000001E8.mail.protection.outlook.com (10.167.242.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 15:25:39 +0000
Received: from rnnvmail202.nvidia.com (10.129.68.7) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 07:25:25 -0800
Received: from rnnvmail202.nvidia.com (10.129.68.7) by rnnvmail202.nvidia.com
 (10.129.68.7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 07:25:25 -0800
Received: from [192.168.122.1] (10.127.8.10) by mail.nvidia.com (10.129.68.7)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport;
 Sun, 29 Nov 2026 07:25:22 -0800
From: Edward Srouji <edwards@nvidia.com>
Subject: [PATCH rdma-next v2 0/3] RDMA/mlx5: Support pinned revocable
 dma-buf import
Date: Sun, 29 Nov 2026 17:25:07 +0200
Message-ID: <20261129-mlx5-pinned-revocable-dmabuf-v2-0-830a412a3369@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANNDDGsC/42NQQqDMBBFryKz7pQkatGuvEdxEZOxDmgiiQ0W8
 e4NnqDLz3///QMiBaYIz+KAQIkje5eDuhVgJu3ehGxzBiXUQ0rV4DLvNa7sHFnMA2/0MBPaRQ+
 fEUtJrRCq1WNLkBVroJH3S/+CkCF0tG/Q52riuPnwvY6TvID/PpJEgboylmRV6rqhziW2rO/GL
 9Cf5/kD6qObZNQAAAA=
X-Change-ID: 20261128-mlx5-pinned-revocable-dmabuf-31e90029af9e
To: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, "Sumit
 Semwal" <sumit.semwal@linaro.org>, =?utf-8?q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>
CC: <linux-rdma@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, Edward Srouji <edwards@nvidia.com>, "Chiara
 Meiohas" <cmeiohas@nvidia.com>, Yishai Hadas <yishaih@nvidia.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795965921; l=2772;
 i=edwards@nvidia.com; s=20251029; h=from:subject:message-id;
 bh=3fJkBx3jC6Ym2MEcrqwea69gZvl+FJM9R6IUpX5m4BI=;
 b=alFJHoMVJ3TbaMsKC1dLIbo0NJ+KdSLEs5Cq5ksIVo8LgrvoXLrbEBQMzmk1N/2KMOX0VyseI
 Wh0Zzm+ClaBChdlcxWCMoe2hSSk7o89CFZgFIMPSHhmayuPvgeyXaQF
X-Developer-Key: i=edwards@nvidia.com; a=ed25519;
 pk=VME+d2WbMZT5AY+AolKh2XIdrnXWUwwzz/XLQ3jXgDM=
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001E8:EE_|CH3PR12MB9394:EE_
X-MS-Office365-Filtering-Correlation-Id: aa70c667-5bf3-4c3a-e2c6-08df4e2d0684
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|7416014|376014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|261102130727099003|261009223027099003|18002099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info: Lm4MfO+91dziE0FA3PKO0etqq7cAeqF9ht4Re/zuf9JYhvkO020fCgnrH6Rw42+P6CPhbhbObm9lWzn3vciJ7mxkluq4MwC3xhBQprieybQeTlE3MruJYuKRNBwn0u6b7sgvAUkwNftqQS4UFQr7rp+116mLfSRAJOtukPwFsHFBgw/lmaRDEM+fJ6yMm+NvVU8b4djr233HrEQdNqM/lZ8cJCfW2LAjEmrCkP5hi6fgwk7N/L6A2yLrQgtpT6bgP7DMgmTPpnlrwrH5CwFcnxx9zMgj9eu41DHnoqAdFmHbXdIPFNOGweN/xWisl7wS/n4jJxDBu3kdCXPJCp3DgLs6UoaXBQmeWF2ineB+MgEIMGS0oxZqDYueaNVT2iEvlkbsMXAUnxWPG6yX36bAsEBnGyYiXrQPKMQsWH7/SMiQwbj59sSTZrLjb2ZI/gEleRfNpy1CSQ3qdWQPPMPLPUTtVE5hbn18xGQ6+FgWUkJ4bIhQdAC06UvvCoxOeggiM6krYbFvYLfV0jVOMIU4ee0vHZUlUOdcd6BqRMArvnA76Cu3e7uwuZOgz82U5AJpekcvXXZZH5Kz99tMSBtC94PD9hwZmDSi0US6l8HiA86TEDxQbnTSiRCQ86unN8ZqgvoKSgOsUgN+xLowZjLTGwTxoo2GVga0bkfswR2Jo39uU9EUEEVSMdB8lkXuB7Vb+v65TnWksfPSmv6HxI/h7Q==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261102130727099003)(261009223027099003)(18002099003)(11063799006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 4cRgOGSi2mQLis4DXxd2srKSHvmfOK8yHftQcz6foZNlC451xiKTKxEYRhZY1R9e83nDcmmAv4Jeu3fH4LRMAhKXLxVYp9pumLItUyVPMYgPbfeOznfJ2nDxsI33Y3DCqzWOpgtXZivB296aGpc6zu5yaeR1nqYbCYgXA97/LExLc41R2Wn+ggnRIRAnrLwUaoQIC8hNK8uD3IJh06aWRK+QVsj4RZN43HTw3yDCTy9cmr7cR/AUAiALjm+wYjaLcSO23cYSWOoMm6qrbVHbTmIGQcTjOdeO0iO+MCS+FpVCJ4JAP74j86BaLenr84DzsBUJBK7xtca2vwKz54sxz9Ary+8oWaDoCNKDYyAa434x4rrcJbq+/lqfiLTRhrOECHHowaU+JEbV3eP/hsnCKHmGcPPWdFq4oJPQVkx3TRyGH7NW0k6wopG/enSLEyey
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 15:25:39.9367 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: aa70c667-5bf3-4c3a-e2c6-08df4e2d0684
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001E8.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9394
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

Today mlx5 imports every dma-buf as movable. The mkey is sized for the
worst case, one entry per PAGE_SIZE of the dma-buf, and an invalidation
zaps the mkey and relies on ODP page faults to map it again. This makes
dma-buf MRs depend on CONFIG_INFINIBAND_ON_DEMAND_PAGING, and wastes
translation entries for exporters that never move their memory, such as
when GPU or device memory is registered for peer-to-peer DMA.

Exporters of PCI BAR memory, VFIO and the uverbs dma-buf export, do not
move the memory, but they must be able to take it away on a reset or a
memory-disable. The dma-buf core supports this with pinned revocable
attachments (dma_buf_attach_revocable()), and irdma already imports
dma-bufs this way, see commit 4707bf5f6c86 ("RDMA/irdma: Add support for
revocable pinned dmabuf import").

This series adds the same support to mlx5:

- Patch 1 lets the uverbs dma-buf export accept pinned importers that
  can handle a revoke.

- Patch 2 moves the dma-buf MR init out of the ODP-only odp.c into mr.c,
  with no functional change.

- Patch 3 makes mlx5 try a pinned revocable import first. When the
  exporter grants it, the buffer cannot move, so the mkey is sized
  exactly to its mapping. Otherwise mlx5 falls back to the existing
  movable import, which is the only case that still requires ODP. On a
  revoke the mkey is disabled with a UMR, so the device stops accessing
  the buffer before the exporter takes the memory away.

Signed-off-by: Edward Srouji <edwards@nvidia.com>
---
Changes in v2:
- Rebase on top of wip/leon-for-next, adapting to the mlx5 device
  helper renames (mr_to_dev(), mr_to_mdev() returning the core device).
- The WARN_ON(!page_size) in alloc_cacheable_mr() that Sashiko reported
  on v1 is fixed separately for rdma-rc:
  https://lore.kernel.org/linux-rdma/20261129-mlx5-no-warn-page-size-v1-1-02b15ebaea8c@nvidia.com/
- Link to v1: https://lore.kernel.org/r/20261128-mlx5-pinned-revocable-dmabuf-v1-0-a4cde143a58e@nvidia.com

---
Chiara Meiohas (2):
      RDMA/uverbs: Permit dma-buf export to work with pinned importers
      RDMA/mlx5: Move dma-buf MR init out of ODP-only compilation

Yishai Hadas (1):
      RDMA/mlx5: Try pinned revocable dmabuf import by default

 drivers/infiniband/core/uverbs_std_types_dmabuf.c |  14 +-
 drivers/infiniband/hw/mlx5/mlx5_ib.h              |   7 +-
 drivers/infiniband/hw/mlx5/mr.c                   | 188 ++++++++++++++++++++--
 drivers/infiniband/hw/mlx5/odp.c                  |  59 +------
 4 files changed, 186 insertions(+), 82 deletions(-)
---
base-commit: a8671ee9bde18105775c2307bc71b0933bd24ed4
change-id: 20261128-mlx5-pinned-revocable-dmabuf-31e90029af9e

Best regards,
-- 
Edward Srouji <edwards@nvidia.com>

