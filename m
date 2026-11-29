Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF76606A31C
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 15:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UgySVaDh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E6C5710EC06;
	Sun, 29 Nov 2026 15:26:00 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011013.outbound.protection.outlook.com [52.101.52.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 14ED410E87E
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 15:25:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rUCU0eq/lxqA7obWbAnIaA/dD0fLD54TdwLa9wkh56Aqtd5lxWkjGP3tKSDfhk9X6ichp/pcsuSLk1tqrAk/aKKMlPK9BwqbQE2nKoqPCuHev5aLvOs99spx4tOoC5TkIvBzTAPRlqFFrO/Tv4hAPlFDHrF3U/wwIZnvGfshMcc4KWuxL4kPnD4yTjxphQD9EeKzEbbzIwzMKiICPZLAicBjUHmuORdFwWl8F27ivGVyKCx/5QZX0B5OIbh9Wa3eHRp8Y4tNq3RqzICQYImgnaJw3B+m5OvYdjUZdN1nCNIus5Zjc+2+k8fHbtLeYILQk9XhzvsNaIx6qt1FLpU18g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8WnGjwJ/2T71p5H4fFtWy+N1wap41gK+UvObz4LpTwg=;
 b=oEPDxsVSyCtOKbe53vpA2OE6YzWvh05gvAViJR5YBe07n/pS3VdDQOM9RAZRvr5S5k489eRsES8zH/vqvobX3MtaiU6GY8u/h7r7COgpG761mBkZWYiw4wbKUpFVr9618ciUiBsi3sPg9KnU3+fjAB8BpNfGUTlVzaG209vpq7oeH8tijjDCc86dp5H3OTZOvQY5PTxt1WHAbXrqccvBrlDObAKkBwJ0n9XrMliE4hzx37HVZGgRbcc7GdlLwoYV//cHq9jSLYSn92eftCGdNp1uWrfTRI/9wmna/dvzTTR5/doo5fwKhlYMZqvzxWoK9WncEmMu2RquebXxzSAc5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8WnGjwJ/2T71p5H4fFtWy+N1wap41gK+UvObz4LpTwg=;
 b=UgySVaDhRw60VgckmhRbqe9NVy/HBk9zEuLPVQbMcHG82ZuAiMKORzwlnwSVhHK3+8LXLDW0aujHP3t7cDX+RUaa53YfZ37d6VI/RL06WFcyALkxkCvddxczcLRnofd1gLAuDdKOlLtKLDPRKyvtsjrzvMjaazjRH68W6bW4QB1/kfvTn2DuMVe3iI5CCxN3VF+u/qEjbSbLy3yAuUlFXbZr9xBEoYRetkey4/BGqz4q1LAIRsRyvmDoXy9tDex0BjoiliYr8uzRm+/gSQae0vDe7ab3NtbiVTERArPqZA1tDq0f5LnVW+qMdistHiHHLAp/Z5EDONsUI49kWRVf3A==
Received: from CH0P223CA0016.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:116::34)
 by DS0PR12MB8527.namprd12.prod.outlook.com (2603:10b6:8:161::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 15:25:42 +0000
Received: from LV8PEPF0000005B.namprd02.prod.outlook.com
 (2603:10b6:610:116:cafe::39) by CH0P223CA0016.outlook.office365.com
 (2603:10b6:610:116::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 15:25:42 +0000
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
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 15:25:42 +0000
Received: from rnnvmail202.nvidia.com (10.129.68.7) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 07:25:29 -0800
Received: from rnnvmail202.nvidia.com (10.129.68.7) by rnnvmail202.nvidia.com
 (10.129.68.7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 07:25:29 -0800
Received: from [192.168.122.1] (10.127.8.10) by mail.nvidia.com (10.129.68.7)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport;
 Sun, 29 Nov 2026 07:25:26 -0800
From: Edward Srouji <edwards@nvidia.com>
Date: Sun, 29 Nov 2026 17:25:08 +0200
Subject: [PATCH rdma-next v2 1/3] RDMA/uverbs: Permit dma-buf export to
 work with pinned importers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261129-mlx5-pinned-revocable-dmabuf-v2-1-830a412a3369@nvidia.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795965921; l=2285;
 i=edwards@nvidia.com; s=20251029; h=from:subject:message-id;
 bh=/3oGGvz1DG3IInjf/JmW06oy2zIdND2YGgaQOcvEjjs=;
 b=AqhX7r9pA59jXJgo9JBij+V8492t/2kmpk6mkNT6Uo3Y4FK0qq/+zngPNh/oz28pfTibnS+1B
 xrr7WcroiMFBN3QKiKiAPCdZZRyvdChd+dWZUtCaUbV9u8SxALzpiFj
X-Developer-Key: i=edwards@nvidia.com; a=ed25519;
 pk=VME+d2WbMZT5AY+AolKh2XIdrnXWUwwzz/XLQ3jXgDM=
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005B:EE_|DS0PR12MB8527:EE_
X-MS-Office365-Filtering-Correlation-Id: 79ae1017-d586-40b2-a73d-08df4e2d0801
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|7416014|23010399003|1800799024|18002099003|22082099003|261021121427099003|10067099003|56012099006|11063799006|261102123227099003|261026140227099003|261102130727099003|261026121527099003|261028144727099003|261009223027099003|261022105027099003|261009223327099003|261021123027099003|261009221227099003|261009221727099003|261009220027099003;
X-Microsoft-Antispam-Message-Info: 4tDj2ZiGx02SYizCJZ7f6boS5s+Y5OMw+op7VEctEyD/ZNQgffe5EECCgBDHngAXeNT34g6Z/3/AOkn6LM8LlukQ576XK/klaq5qZKPqs7g1TSgtyF8ZtYQIkoOnnboFh3i8jE/sa6nS66jeEpE8IPjPD7cMyNyK+JB9SXqUwHp5F5WdtffRb8F7syPLVDUkjOOStanAQ6AP7KGHdsqDn7d/DfN9nxuX28VxbQm7BJUyf5AQm9Hd14M8ivo7zvLb6aupQgJT5sz77PS3b90apAacKFU5eWnakP6QN/RJgnRgXMJfrHh0kvj4MHPuJNcANb51R+XHsh0b5fGMUsmruqpQGVIa/rbK65u1XofNRU30Pr3cxbKq1gI7ULEIXBHXFxJAWmvc9sOs13NpCughaMXFJBRMjcWlvhP4bW1/mIEHbF0t18b2ZUUXY+/cnytKmxZmawAFjSAXG4EMaRM8ndl84gA+hDDpbf6AesYf6mjmhHYKVFkK2/vg0N/QK5mfUg6KmStBxIsCUh0LATttGuLeERgNktN2xQMAKytoFsqfciyBtgJA5s6S4v7liPwWPtP7wy+Jj5FEqBAHj82LkmyWOOW3GS/5YLl61lzarpWCNzCTX5r156ah55mSxQ4FtJCjcs5xqdhVNUi+EGFN3yM2lMTdO4wKNOSMAwav8erfgzGW/S2BYmSjepJHODr1
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(7416014)(23010399003)(1800799024)(18002099003)(22082099003)(261021121427099003)(10067099003)(56012099006)(11063799006)(261102123227099003)(261026140227099003)(261102130727099003)(261026121527099003)(261028144727099003)(261009223027099003)(261022105027099003)(261009223327099003)(261021123027099003)(261009221227099003)(261009221727099003)(261009220027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Ta63DHlxDjYe/q8sCSWdD/ixPL3lBfXil/cOUjAyx83DSZ7jTEOmIbqZAlHxE5enQoX7z1Xb6+OXSbJx+vQl0/+CA6LvTL14xtPyOY5iVA++kgFryoGDfBYqo1eoFEdHZBKlkUAERnbnpLezKvyYG2dp6f2yyjVsbBvmWkB2FWjyyt2lAF8JbgFAIu5i9Szq7nSDDT84FLCGGJTY/t1rPKoQYGwXgXp92jNvkcQ/c0m80R0CsvkaCkEhSHCKEg8OgJmuHoXCqDcW7vQIoui88DXJRw4lfl4CfJDB9W8WDVEb23B5XR1KaaK4Cffxm/r4Z3Zueg6gQ7epaX7UEsOw7P3AISA3BhFlymJdNhqMtL3fPWJlWgLA+utBoY/6B1uYbfbqwQ1tgOuXDyr2ikF1q+z1xgYxrLrbqVKf+D4Tw9HhIKtmNCUXmHZKwLCbmXbq
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 15:25:42.3000 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 79ae1017-d586-40b2-a73d-08df4e2d0801
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF0000005B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8527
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

Till now the uverbs dma-buf export path (used to export PCI based
memory regions, e.g. device memory) has rejected pinned importers,
unconditionally failing .pin since it had no way to distinguish
importers that can handle a revoke from those that can't.

Using dma_buf_attach_revocable() it can tell the difference between
pinned importers that support the flow described in
dma_buf_invalidate_mappings() and those that don't.

Thus permit compatible pinned importers: drop the hardcoded-failing
.pin/.unpin and gate admission in .attach on revocability instead.

This follows the same approach taken in commit 6ffe939bf94fb ("vfio:
Permit VFIO to work with pinned importers").

Signed-off-by: Chiara Meiohas <cmeiohas@nvidia.com>
Signed-off-by: Yishai Hadas <yishaih@nvidia.com>
Signed-off-by: Edward Srouji <edwards@nvidia.com>
---
 drivers/infiniband/core/uverbs_std_types_dmabuf.c | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/drivers/infiniband/core/uverbs_std_types_dmabuf.c b/drivers/infiniband/core/uverbs_std_types_dmabuf.c
index 8d8c997a48834cfd6a8c4c6ba867cc996a2406eb..4de527af01d265effdc042e186693b52b0c1ccec 100644
--- a/drivers/infiniband/core/uverbs_std_types_dmabuf.c
+++ b/drivers/infiniband/core/uverbs_std_types_dmabuf.c
@@ -18,6 +18,9 @@ static int uverbs_dmabuf_attach(struct dma_buf *dmabuf,
 	if (!attachment->peer2peer)
 		return -EOPNOTSUPP;
 
+	if (!dma_buf_attach_revocable(attachment))
+		return -EOPNOTSUPP;
+
 	return 0;
 }
 
@@ -54,15 +57,6 @@ static void uverbs_dmabuf_unmap(struct dma_buf_attachment *attachment,
 	kref_put(&priv->kref, ib_uverbs_dmabuf_done);
 }
 
-static int uverbs_dmabuf_pin(struct dma_buf_attachment *attach)
-{
-	return -EOPNOTSUPP;
-}
-
-static void uverbs_dmabuf_unpin(struct dma_buf_attachment *attach)
-{
-}
-
 static void uverbs_dmabuf_release(struct dma_buf *dmabuf)
 {
 	struct ib_uverbs_dmabuf_file *priv = dmabuf->priv;
@@ -99,8 +93,6 @@ static const struct dma_buf_ops uverbs_dmabuf_ops = {
 	.attach = uverbs_dmabuf_attach,
 	.map_dma_buf = uverbs_dmabuf_map,
 	.unmap_dma_buf = uverbs_dmabuf_unmap,
-	.pin = uverbs_dmabuf_pin,
-	.unpin = uverbs_dmabuf_unpin,
 	.release = uverbs_dmabuf_release,
 };
 

-- 
2.49.0

