Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A83D606A31C
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 15:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=STOoFDdk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 15A0810EC09;
	Sun, 29 Nov 2026 15:26:01 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010063.outbound.protection.outlook.com [52.101.201.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3E5D010EC06
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 15:25:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yy9JCuxc6evRQsKikJF0p+b3X8ptH8fNcjX7k+INtrD1t7vn1msiam5eKNdxIjEpeP6LZ23WPGJYK72EEqqam35qg3tUp8sht7wGNezj5oRTPINf0P1k/xHyGYCqIuzf7BZwiYFTPawcvQU3/q11h02BxV389VqdldDqtQ3ueQDfu1HGl8Ap6ZXsT/eQMqJIJ32Ik146PrNRp0QYHx+v80IDCsPTSdmIHh9qO32vVKdfgHFUGd0leyFi7zxQohhJXp+5xBAmBqaVupT4mzWQY9taQh6vS7EbM8Fxx6yBujmmr8Ry1yUeZF4lyu/oRd/yWeIS7YZ1jxI0+h4pBlozlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lriVuoxM1nHooAG2gTYWIKhfotiWtKz5EPW9FbPEIIE=;
 b=JcfNes2VCgHEATm/0fMtB3TGzB3ljlZndocmlzEMDjdivZ8CrlzoVcnW1EYPCyV6pW8EKgzWmDSYFA7G9s42mhi9QHEzMArltmMox6QNAsGh4jPuv5r+4BMXVVlu5kxNCzz5fpbFThMlyGR3ZP/zTXYw0e6ewMzpfqnJk2ebJycojJQe/OopkwGM60uGmFN9HMLSeTr6/9xpdrzc0NUbFLgSinYpRyrPX62K6biNhnLPZtV6MulGC5WgO32rGTVE1IBB0iDbgByV0ffqcjgsMIQLVKjzndx29ZGRUxTnUQETIIfLZxfROjtVzl7hQ14aofa7o0nVLdIR9PZ+X9ouMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lriVuoxM1nHooAG2gTYWIKhfotiWtKz5EPW9FbPEIIE=;
 b=STOoFDdkkHCAS22xTMw9lOR7ZmokYgnZ+vYiUb2XZmtx1HNv5v8cnb+DpNYnVCWgnnp5ELarcY9zZvMkBOZsO1LMhlB20vexaB7Z7l+Ol+A3XA+nHW4WfmZBcrPNJePl5U470Zo28BN1xKrJ2vBxZH9VUqt/pf4A41HSQLww9FFjeAvKP22+Yn/xVWCm6uD1d1e6voBefScllTNNo1NDqVVae4Dd2RyJZZxLCxGcxBpxh4aTzTna3lkhtund0p2EGVtZ/kJ+qxX5tXERRYrKLC8qht+W3YkAY3ke+2JWoSKkD3PPqxAC62Y/r//C1PoroE+CPMX9vN6aRkDdbi4a7w==
Received: from CH0P223CA0019.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:116::7)
 by CH3PR12MB8354.namprd12.prod.outlook.com (2603:10b6:610:12f::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 15:25:47 +0000
Received: from LV8PEPF0000005B.namprd02.prod.outlook.com
 (2603:10b6:610:116:cafe::30) by CH0P223CA0019.outlook.office365.com
 (2603:10b6:610:116::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 15:25:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 LV8PEPF0000005B.mail.protection.outlook.com (10.167.245.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 15:25:47 +0000
Received: from rnnvmail202.nvidia.com (10.129.68.7) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 07:25:33 -0800
Received: from rnnvmail202.nvidia.com (10.129.68.7) by rnnvmail202.nvidia.com
 (10.129.68.7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 07:25:33 -0800
Received: from [192.168.122.1] (10.127.8.10) by mail.nvidia.com (10.129.68.7)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport;
 Sun, 29 Nov 2026 07:25:29 -0800
From: Edward Srouji <edwards@nvidia.com>
Date: Sun, 29 Nov 2026 17:25:09 +0200
Subject: [PATCH rdma-next v2 2/3] RDMA/mlx5: Move dma-buf MR init out of
 ODP-only compilation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261129-mlx5-pinned-revocable-dmabuf-v2-2-830a412a3369@nvidia.com>
References: <20261129-mlx5-pinned-revocable-dmabuf-v2-0-830a412a3369@nvidia.com>
In-Reply-To: <20261129-mlx5-pinned-revocable-dmabuf-v2-0-830a412a3369@nvidia.com>
To: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, "Sumit
 Semwal" <sumit.semwal@linaro.org>, =?utf-8?q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>
CC: <linux-rdma@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, Edward Srouji <edwards@nvidia.com>, "Chiara
 Meiohas" <cmeiohas@nvidia.com>, Yishai Hadas <yishaih@nvidia.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795965921; l=6774;
 i=edwards@nvidia.com; s=20251029; h=from:subject:message-id;
 bh=a7L2Ouyn0h3P5x8oSJGbgZbrDQWCPxM1zjZCjEe8T/s=;
 b=jPQdL4EfJocOgGUyxYazCS54anaa5r0+J7lCSUOws3mpsX/UVSbOInsCnM0Zu3jC1Q65gjqMo
 dZY6M/1vZTMAjiqeTjvFLxkFEBmcwSsM1kljM1gIVWpuZkNmdgxTv2C
X-Developer-Key: i=edwards@nvidia.com; a=ed25519;
 pk=VME+d2WbMZT5AY+AolKh2XIdrnXWUwwzz/XLQ3jXgDM=
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005B:EE_|CH3PR12MB8354:EE_
X-MS-Office365-Filtering-Correlation-Id: 514f80bb-9179-4a0b-5730-08df4e2d0b01
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|1800799024|36860700016|7416014|376014|261009223027099003|22082099003|18002099003|10067099003|260925022911599003|260925021911599003|260925021311599003|56012099006|11063799006|261102123227099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: Fxo4mY4rDHq0c1eyPMnVgdGpfiWBM+iwQuED2jkWJIMfdRfV5622kWEwIJHL/wXi44gZ0mgWumBh1BCXimD1gPf5N0zCyzjUhs+7mbLLIbj/zuYa6D79mdK9/sKygTo5nTkaftzEsxya5JWHJIIeXILJNmJpiZdUBThkfKRXdTohKtpxHzvjlYT3kvI0B1CKKRTJb6rlDYIdvuhLC2qJFkBvhAqqt4YZjkcT4apfzpFtQ+nIdpfvcdre1SEDJk5Pc1GyfxeBuOUyMT/853ujEFA5tIAXSIdkbgr+Go3303b5VsbLlOYO3asSpFc5N/co8mjafz2WPGVyGbmGG1fn3gyuaVsdux7S0n0BT7e9nspHrDTLHTmmUGjC563gaym2W1GE2C5T9VGIJaG2PFAkEm3fUfhjqZ8lgQHp+zVi73QyzQd0iHn+pDOczdcDz+JXEdpkRswTHFiBx1qKRNAQLdG+SHsHOtWO9ofqo/T66x61PyDrt8zSlJXjbbqKxMNBwJuVZLjp6UDdT+sKW4tq2APhdD3mz0Ovs+NsVo+NloSPdwiNgp9NOKrymAcS4J8fvSgtCRlRFE7Q0UuSb6KRPWlAH0obZEd68V7Tlemd759uB3igOsGNFJfRudpUB4UEqZH4WwGln0av85JvTiUD316aQsFFFQ5uhDiYlnRDNSiQEh3jSKeWP2Ug3zhUsLOT3vn4DoOqk30JItX9zqKq4g==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(1800799024)(36860700016)(7416014)(376014)(261009223027099003)(22082099003)(18002099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(56012099006)(11063799006)(261102123227099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: p3YB/6tRDTjj313O1JMP+xriYNnIVh8JLlrtDZYCYnZHKfQofiWnT9jKzPlX8qaTz0Sc3gwecNlEU/gURr5/Cs46NmWVpNxJ69CWhMuSYjYZUiBAJgqRKBgpkq38ASzLVHRxfg8upzF4iz6xjjNNbwuKYzSDbHRwbCFNYRoOR70l5ZtfJKo+bkqZbot62V0HIw32CSmZ43Si+fP1Y85aQENS9iRtP5KD7fKddMTFyVFrkDd5c0XltS2CUVlfRsFjWqQrC3K+KdF3a//T/IbDK+McYAz8T5yZ5KgW7zue2NPlAxlJzJzvgSmnz8S78fbcwoNEf7Lt/SiqewPSh+8/zzKQt5cTGfcj4E5hcwYrsibAV7JErJtKq4njjZ/jq2/L1lNSjNKYEIkqowpHPDOj6qE2obgYR+5uj5ARSbYB2BCz052PK2pnbsgF58Z8/tLO
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 15:25:47.3373 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 514f80bb-9179-4a0b-5730-08df4e2d0b01
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF0000005B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8354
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

From: Chiara Meiohas <cmeiohas@nvidia.com>

dma-buf MR creation currently lives in odp.c, which is only built
under CONFIG_INFINIBAND_ON_DEMAND_PAGING, even though it has no actual
dependency on ODP. Move it into mr.c, which is always built.

This is a preparatory patch for the next commit, with no behavioral
change of its own.

Signed-off-by: Chiara Meiohas <cmeiohas@nvidia.com>
Signed-off-by: Yishai Hadas <yishaih@nvidia.com>
Signed-off-by: Edward Srouji <edwards@nvidia.com>
---
 drivers/infiniband/hw/mlx5/mlx5_ib.h |  7 ++---
 drivers/infiniband/hw/mlx5/mr.c      | 61 ++++++++++++++++++++++++++++++++++++
 drivers/infiniband/hw/mlx5/odp.c     | 59 ++--------------------------------
 3 files changed, 65 insertions(+), 62 deletions(-)

diff --git a/drivers/infiniband/hw/mlx5/mlx5_ib.h b/drivers/infiniband/hw/mlx5/mlx5_ib.h
index 462166c34d78ae7d3d93f6362e047ebf886e0ac3..2f0c0a108177d213f34d1772784667d15348aae5 100644
--- a/drivers/infiniband/hw/mlx5/mlx5_ib.h
+++ b/drivers/infiniband/hw/mlx5/mlx5_ib.h
@@ -1500,7 +1500,6 @@ int mlx5_ib_advise_mr_prefetch(struct ib_pd *pd,
 			       enum ib_uverbs_advise_mr_advice advice,
 			       u32 flags, struct ib_sge *sg_list, u32 num_sge);
 int mlx5_ib_init_odp_mr(struct mlx5_ib_mr *mr, struct ib_pd *pd);
-int mlx5_ib_init_dmabuf_mr(struct mlx5_ib_mr *mr, struct ib_pd *pd);
 #else /* CONFIG_INFINIBAND_ON_DEMAND_PAGING */
 static inline int mlx5_ib_odp_init_one(struct mlx5_ib_dev *ibdev) { return 0; }
 static inline int mlx5r_odp_create_eq(struct mlx5_ib_dev *dev,
@@ -1532,12 +1531,10 @@ static inline int mlx5_ib_init_odp_mr(struct mlx5_ib_mr *mr, struct ib_pd *pd)
 {
 	return -EOPNOTSUPP;
 }
-static inline int mlx5_ib_init_dmabuf_mr(struct mlx5_ib_mr *mr, struct ib_pd *pd)
-{
-	return -EOPNOTSUPP;
-}
 #endif /* CONFIG_INFINIBAND_ON_DEMAND_PAGING */
 
+int mlx5_ib_dmabuf_mr_update_pas(struct mlx5_ib_mr *mr, u32 pdn, u32 flags);
+
 extern const struct mmu_interval_notifier_ops mlx5_mn_ops;
 
 /* Needed for rep profile */
diff --git a/drivers/infiniband/hw/mlx5/mr.c b/drivers/infiniband/hw/mlx5/mr.c
index 50c5f39c080f85f0cbefb886fb346e099ec07309..3c59cfbbbd19f2c2acf51848b94e8301b66811ae 100644
--- a/drivers/infiniband/hw/mlx5/mr.c
+++ b/drivers/infiniband/hw/mlx5/mr.c
@@ -916,6 +916,67 @@ static const struct dma_buf_attach_ops mlx5_ib_dmabuf_attach_ops = {
 	.invalidate_mappings = mlx5_ib_dmabuf_invalidate_cb,
 };
 
+int mlx5_ib_dmabuf_mr_update_pas(struct mlx5_ib_mr *mr, u32 pdn, u32 flags)
+{
+	struct ib_umem_dmabuf *umem_dmabuf = to_ib_umem_dmabuf(mr->umem);
+	int access_mode = mr->data_direct ? MLX5_MKC_ACCESS_MODE_KSM :
+					    MLX5_MKC_ACCESS_MODE_MTT;
+	unsigned int old_page_shift = mr->page_shift;
+	unsigned int page_shift;
+	unsigned long page_size;
+	int err;
+
+	dma_resv_lock(umem_dmabuf->attach->dmabuf->resv, NULL);
+	err = ib_umem_dmabuf_map_pages(umem_dmabuf);
+	if (err) {
+		dma_resv_unlock(umem_dmabuf->attach->dmabuf->resv);
+		return err;
+	}
+
+	page_size = mlx5_umem_dmabuf_find_best_pgsz(mr_to_mdev(mr), umem_dmabuf,
+						    access_mode);
+	if (!page_size) {
+		ib_umem_dmabuf_unmap_pages(umem_dmabuf);
+		err = -EINVAL;
+	} else {
+		page_shift = order_base_2(page_size);
+		if (page_shift != mr->page_shift && mr->dmabuf_faulted) {
+			err = mlx5r_umr_dmabuf_update_pgsz(mr, flags, pdn,
+							   page_shift);
+		} else {
+			mr->page_shift = page_shift;
+			if (mr->data_direct)
+				err = mlx5r_umr_update_data_direct_ksm_pas(
+					mr, flags);
+			else
+				err = mlx5r_umr_update_mr_pas(mr, flags,
+							      pdn);
+		}
+	}
+	dma_resv_unlock(umem_dmabuf->attach->dmabuf->resv);
+
+	if (err) {
+		mr->page_shift = old_page_shift;
+		return err;
+	}
+
+	mr->dmabuf_faulted = 1;
+	return 0;
+}
+
+static int mlx5_ib_init_dmabuf_mr(struct mlx5_ib_mr *mr, struct ib_pd *pd)
+{
+	struct mlx5_ib_dev *dev = mr_to_dev(mr);
+	u32 pdn;
+
+	if (mr->data_direct)
+		pdn = dev->mdev->data_direct->pdn;
+	else
+		pdn = to_mpd(pd)->pdn;
+
+	return mlx5_ib_dmabuf_mr_update_pas(mr, pdn, MLX5_IB_UPD_XLT_ENABLE);
+}
+
 static struct ib_mr *
 reg_user_mr_dmabuf(struct ib_pd *pd, struct device *dma_device,
 		   u64 offset, u64 length, u64 virt_addr,
diff --git a/drivers/infiniband/hw/mlx5/odp.c b/drivers/infiniband/hw/mlx5/odp.c
index e4978feccbe47e000d6c082f9a4ed2e9e43d663c..dee2cb9e469a23c5d2ae4753e7557ed0dcb063b9 100644
--- a/drivers/infiniband/hw/mlx5/odp.c
+++ b/drivers/infiniband/hw/mlx5/odp.c
@@ -844,53 +844,15 @@ static int pagefault_implicit_mr(struct mlx5_ib_mr *imr,
 static int pagefault_dmabuf_mr(struct mlx5_ib_mr *mr, size_t bcnt,
 			       u32 *bytes_mapped, u32 flags, u32 pdn)
 {
-	struct ib_umem_dmabuf *umem_dmabuf = to_ib_umem_dmabuf(mr->umem);
-	int access_mode = mr->data_direct ? MLX5_MKC_ACCESS_MODE_KSM :
-					    MLX5_MKC_ACCESS_MODE_MTT;
-	unsigned int old_page_shift = mr->page_shift;
-	unsigned int page_shift;
-	unsigned long page_size;
 	u32 xlt_flags = 0;
 	int err;
 
 	if (flags & MLX5_PF_FLAGS_ENABLE)
 		xlt_flags |= MLX5_IB_UPD_XLT_ENABLE;
 
-	dma_resv_lock(umem_dmabuf->attach->dmabuf->resv, NULL);
-	err = ib_umem_dmabuf_map_pages(umem_dmabuf);
-	if (err) {
-		dma_resv_unlock(umem_dmabuf->attach->dmabuf->resv);
-		return err;
-	}
-
-	page_size = mlx5_umem_dmabuf_find_best_pgsz(mr_to_mdev(mr), umem_dmabuf,
-						    access_mode);
-	if (!page_size) {
-		ib_umem_dmabuf_unmap_pages(umem_dmabuf);
-		err = -EINVAL;
-	} else {
-		page_shift = order_base_2(page_size);
-		if (page_shift != mr->page_shift && mr->dmabuf_faulted) {
-			err = mlx5r_umr_dmabuf_update_pgsz(mr, xlt_flags, pdn,
-							   page_shift);
-		} else {
-			mr->page_shift = page_shift;
-			if (mr->data_direct)
-				err = mlx5r_umr_update_data_direct_ksm_pas(
-					mr, xlt_flags);
-			else
-				err = mlx5r_umr_update_mr_pas(mr, xlt_flags,
-							      pdn);
-		}
-	}
-	dma_resv_unlock(umem_dmabuf->attach->dmabuf->resv);
-
-	if (err) {
-		mr->page_shift = old_page_shift;
+	err = mlx5_ib_dmabuf_mr_update_pas(mr, pdn, xlt_flags);
+	if (err)
 		return err;
-	}
-
-	mr->dmabuf_faulted = 1;
 
 	if (bytes_mapped)
 		*bytes_mapped += bcnt;
@@ -952,23 +914,6 @@ int mlx5_ib_init_odp_mr(struct mlx5_ib_mr *mr, struct ib_pd *pd)
 	return ret >= 0 ? 0 : ret;
 }
 
-int mlx5_ib_init_dmabuf_mr(struct mlx5_ib_mr *mr, struct ib_pd *pd)
-{
-	struct mlx5_ib_dev *dev = mr_to_dev(mr);
-	u32 pdn;
-	int ret;
-
-	if (mr->data_direct)
-		pdn = dev->mdev->data_direct->pdn;
-	else
-		pdn = to_mpd(pd)->pdn;
-
-	ret = pagefault_dmabuf_mr(mr, mr->umem->length, NULL,
-				  MLX5_PF_FLAGS_ENABLE, pdn);
-
-	return ret >= 0 ? 0 : ret;
-}
-
 struct pf_frame {
 	struct pf_frame *next;
 	u32 key;

-- 
2.49.0

