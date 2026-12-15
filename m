Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BE3606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sj1gQ4zl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 90B8A10F9FA;
	Tue, 15 Dec 2026 10:44:21 +0000 (UTC)
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com
 [209.85.221.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 32FCC10FD73
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:43:46 +0000 (UTC)
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-491971ac844so446413f8f.2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797331424; x=1797936224; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VQDd4jdSzkblMcyuHYMzhd00S2byRVn1+ktUjOx9XFE=;
 b=sj1gQ4zl+k+lM7QbtccIJ88gcxcXe4leir+5fK/l8DvbAqhMAwdkh8vgr1w49yZEtB
 oApUjwnXzdwU9WVcbNdZOFR/FZW6eBvMujDB0MSg+srz13xmijgCIpSmXRqpnSxmcZP6
 z+PV6kzFiRUpu5Yt5AS7IWG1El+VEGP6AgnzI9hI7vvvPYoPtEpNb/6pdoTZndBFq8KV
 SdL79YuZg6SsDU/+6sr7YTUb3xVFvnyBkfvJ/HT3yWdcm6biS1zgMy8Fvu9K5fvU5Sjm
 ytgiu5aZ74ZqQHGJfJsrcW1Evp8Le5ayPjMXWqJjycSReVFgZMZ6CjQmedUTw1aCheRO
 S/WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797331424; x=1797936224;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VQDd4jdSzkblMcyuHYMzhd00S2byRVn1+ktUjOx9XFE=;
 b=fz6rdpx51K79KG1FED48UBaU6q2cvIy8yMw62PmhDCDwDcr7qBCsmoJSCA+wHl7zHv
 lex8CUc8cGhl5wRXshQ5LBxfIZpnEovbR6hMXLrlCOYJkdsudpNfWm7WduIuIG41ELQF
 xNqK6Hs4ZWJawvyIRHr+0EMC6pNLjI0qC2hVDYacZPpOnLgEvub82ExCnZrNGpMixfFG
 N8h+1GUFapqzm5mGvPmuvgFRhM7i3PteJI+BEnBHk0Y8UzeoL7jAPfNmtxDXahXA4ayY
 W0zxhGhfil2SKVYQP5pL6FBVnly2qNR7ymuRxR1JeMkVEuavO9paCRJWa+4UVx1CIBoM
 THqg==
X-Forwarded-Encrypted: i=1;
 AL+hErEbPSxqxnaCYfTo9TQS0lR9GiSt/LyyPiVtbOCBVQjy/1Yr9htSV50S9FuXXKEKBva0IjciXWhQkj0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGcnaSSxu4VxuRnZXYhk7Ac/1r0MTxAIFAvEOSUltiK2cWI+LzV
 qJKVJKZhGFljm5n4NTiehf3aPnbtPddGlFp5X+W/sphaRjJGt/1P3jiO
X-Gm-Gg: AZFdTZe2kmN6w+PNTBPa5zUBO4p/SIOKX3VJz9ocQe9y9+WF+lXK8VJivQ9WRxGnDAj
 EbrsUfmJ9Lukwz/v/d9Ob5QZuhTLwBTooKCC17ZOiDMtiAALWZKN4C19ddVDfed/IuV4fa60csE
 2fqSj0fimMCCXJzh+iufC98BnJnf/Yo+Sb7uhMKQBeGWkUpuDARnAtg3jaNzWB8/VxqcM8NiKrf
 s9pBVNcw57gfp1rKS7puPNww9f8hFQpS3wpSCmtEZa6g9Fy51sH+k1CzQhWf8nLt96js2jeP3Zc
 BzJOOBF2EEimg7bkBZp+tcbUM7iEDa/j1XsCuekYww0jVTEglHuAuSRQoyXJYMvVy4/zYwo0c3W
 onF+SWcqf0tnx+inM7thanb2cvGqL66swXEgcKow0KRPZCQEPLTavgfhZnrZVBLHLBGBljre2m1
 EXboh39mHCZBxmQmiTbdidIqObplvJvZyWRlGSUkq2vGj7MSg+bUT5XhWc5T8vYk1LUeuhZUHJ3
 4Mc0SKtfu9EReR4Uiz0wL1+kNTL0KqShX934m01hBuDbxAKD15btZ4hEILNepqO3tkvY87O1U4f
 uaVm+dUm8J0blJ/CM7Z5l4sOX2MHsRkWviKB5jgHqxdKoR4XnOGLIpcG3LA6nNjykktk53it4ZA
 =
X-Received: by 2002:a05:6000:490d:b0:48e:870:7791 with SMTP id
 ffacd0b85a97d-4e55a212aadmr17942163f8f.26.1797331424413; 
 Tue, 15 Dec 2026 02:43:44 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 02:43:43 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org,
 joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 14/15] iommu: rockchip: Use a 32-bit DMA mask for RK3568 v2
 IOMMUs
Date: Tue, 15 Dec 2026 11:43:31 +0100
Message-Id: <20261215104332.1959585-15-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Midgy BALON <midgy971@gmail.com>

The RK3568 MMU page walkers are 32-bit AXI masters. With the generic
v2 ops (40-bit DMA mask, no GFP_DMA32) the page table is allocated
above 4 GiB on boards with more than 4 GiB of RAM and the walker cannot
fetch the DTE, so the first translation faults (BUS_ERROR). Select
32-bit ops on RK3568 machines; RK3576/RK3588 keep the 40-bit v2 ops.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b1..c967d4b64 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -1214,6 +1214,9 @@ static const struct iommu_ops rk_iommu_ops = {
 	}
 };
 
+static struct rk_iommu_ops iommu_data_ops_v2;
+static struct rk_iommu_ops iommu_data_ops_v2_rk3568;
+
 static int rk_iommu_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -1233,6 +1236,13 @@ static int rk_iommu_probe(struct platform_device *pdev)
 	iommu->num_mmu = 0;
 
 	iommu->rk_ops = of_device_get_match_data(dev);
+
+	/* The RK3568's MMU page walkers are 32-bit; keep their page tables
+	 * below 4 GiB so the walker can fetch the DTE on >4 GiB boards. */
+	if (iommu->rk_ops == &iommu_data_ops_v2 &&
+	    of_machine_is_compatible("rockchip,rk3568"))
+		iommu->rk_ops = &iommu_data_ops_v2_rk3568;
+
 	if (!iommu->rk_ops)
 		return -ENOENT;
 
@@ -1370,6 +1380,21 @@ static struct rk_iommu_ops iommu_data_ops_v2 = {
 	.gfp_flags = 0,
 };
 
+/*
+ * RK3568 variant: the MMU page walkers are 32-bit AXI masters, so the
+ * page table itself must live below 4 GiB.  On boards with more than
+ * 4 GiB of RAM the generic v2 ops allocate the DTE above 4 GiB and the
+ * walker cannot fetch it, so the first translation faults (BUS_ERROR at
+ * the faulting IOVA).
+ */
+static struct rk_iommu_ops iommu_data_ops_v2_rk3568 = {
+	.pt_address = &rk_dte_pt_address_v2,
+	.mk_dtentries = &rk_mk_dte_v2,
+	.mk_ptentries = &rk_mk_pte_v2,
+	.dma_bit_mask = DMA_BIT_MASK(32),
+	.gfp_flags = GFP_DMA32,
+};
+
 static const struct of_device_id rk_iommu_dt_ids[] = {
 	{	.compatible = "rockchip,iommu",
 		.data = &iommu_data_ops_v1,
-- 
2.39.5

