Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03B8E606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:16:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C97qT1Oq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 06E6710F369;
	Mon, 21 Dec 2026 09:16:15 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 55A0110F39D
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:15:48 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bd88ecdb6cso34596925e9.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 01:15:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797844547; x=1798449347; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
 b=C97qT1OqOHK8UPX7CIwP7B1VqC6vo8UzzwHMDvtso47QKpipWkgxDEiz+lCMMhXEN7
 Qt7rczBfNnXlwnjV5pXnSLBRJ3dVdHGJ0+cAQgsICVi7sjgqz4b6nD7nf/SvJsp738Dx
 8DQVQYWA7hcci/+m8NjQA9qWqEWorBjGrTzS7qIAEuFifbCOumQyikBDVQbuS2WRzIEb
 d3K8tw8xPyC8ke9oqPBlDRHJEzjbrUTiZz/WoErYcofjzALlktfW8xF9AH58f/BExyQP
 zJIiN7mjVx93dZ8NIg9WDujxzlPtsdbTQS5wo43lR8FMIKJjqwvmMMZUOgvNteO4AGJl
 r4bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844547; x=1798449347;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
 b=to6Wd8KKEJj21dpJIGQwtkbEHojSxjZvrnJtg5j7tNRq5I28tVvSlsiRL7g9CGiMRi
 09+pfg7bkjo2PlUlKgxgghfUtGK6NaClNFn1cLsi+j7qM4KU4IuZYs0bZbn4EXHIM4KR
 1tm4OF7/V81wEuxjlDF2139/+EHKvOUs1cULO4e8ix4WtCcHR3qRfsbR+AoF9qOPByHh
 mMGHaNww18Ae1mAhETB4lUjStpV7Dz4OxDd4lYzYOU4D5BYJ0jWAVe9ftpqkgHDYJfb4
 RV9+JBqwVTx3sP6h+D1/oDmeoohfGDgzSa63Jx61aT+/ZnSQlDLDZP6muexbKbUtLh3L
 iCtg==
X-Forwarded-Encrypted: i=1;
 AL+hErF0s8sG485onJwcn3TPi5IG5NDFBCNTSh8VVDou6QF/u2e0UH4fuO8SM6UafHNJXnGrchi/IMquLZY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEkL1Vm7fBcmSBJE9o8bHdPM7mWOYTDNYn3i5O6rflrhZVKX+Tf
 8Z6UVuouqu/XQ/2zZJyC2XAX3fAIcj01g9dwqcEt5kEpWexWBnl3EYIDkA558ezp
X-Gm-Gg: AZFdTZdg8IAseXtExWp+THO3OkO5xZ7EbwRiJTIiI+2Sn4umVYsBwf3BtrmBRn8C2Cn
 Qnllc4Ymrg2PqslolP3ketVQawnExABSj3lVZahjjt/kUi9wvHp0GSTD4gRgeopvSrPbhoCjC0y
 rdq7/s/qvghQ+AtuVBKnybS2NmiZmgm99cM16VGeCVI8reNQxf8S5P8tMYbfOm2AUGjwg19skE7
 +m5WQjmhMFZuAkvqP56hRKS+fkO7VNEZeTrmvCEODTsrOE7HPeXpYrMC5Vtk/ZRfMQrzegiUhLc
 0qvmRGwLcqVfeg1NVWqoIb9PCa2DBusxfVhsrQD5MSnIeLMWWnzYfqut1y+fZTPeM9WPEwmFi01
 WL1VJW2TzZp3EXJ5gxJXrrw/BBj/iuocsM65KcWzPkUykc8Apn+kPV/iXeuqcOmfAzcCQQ/0mz6
 DT6FP+sAdelPHviTNAjKlskZuzelhV0J2U8rkBb3v5a2IDlHo3nEc/s5OG+TUr4CUmQ832F3Fnh
 Rmo5YHqH6N0WswZDm+v6SLigjquVfz+tjzaImboMeoYh3/qdIywco8OC+5XqVszkEiDVWUcy/gA
 hUDd8I/GyNWwPMlq+T925xcvtOZm0ldhss1i+R26yv0lwd+o0HZbu/DRnO7W88lu5B+/XGWx3AM
 3S3PpkM09wuT/Fs0fa/1+
X-Received: by 2002:a05:600d:818d:b0:4bd:c53b:cd06 with SMTP id
 5b1f17b1804b1-4bdc53bd040mr24244215e9.29.1797844546717; 
 Mon, 21 Dec 2026 01:15:46 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efce5163f6sm6658054f8f.46.2026.12.21.01.15.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:15:45 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v10 09/09] iommu: rockchip: Keep RK3568 NPU IOMMU page tables
 below 4 GiB
Date: Mon, 21 Dec 2026 10:15:38 +0100
Message-Id: <20261221091538.17135-10-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091538.17135-1-midgy971@gmail.com>
References: <20261221091538.17135-1-midgy971@gmail.com>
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

On RK3568 only the NPU and ISP MMUs (an earlier v1.0 revision, DT
compatible rockchip,rk3568-npu-iommu) have page walkers that fetch the
DTE/PT through a 32-bit bus, so their page tables must live below
4 GiB; with the generic v2 ops (no GFP_DMA32) they are allocated above
4 GiB on boards with more than 4 GiB of RAM and the first translation
faults (BUS_ERROR).  The PTEs can still carry a 40-bit PA, so only the
table allocation and the DMA mask need constraining.

The v2 MMUs behind rockchip,rk3568-iommu (VOP, VPU, ...) support 40-bit
DTE/PT addresses and keep working above 4 GiB (verified with Fluster
video decode on an 8 GiB RK3568, per Jonas Karlman; confirmed by Chaoyi
Chen @ Rockchip), so rockchip,rk3568-iommu stays on the plain v2 ops.

Select the ops through the match table instead of overriding them in
probe: the RK3576/RK3588 DT nodes list "rockchip,rk3568-iommu" as a
fallback compatible, so an of_device_is_compatible() check in probe
would downgrade those SoCs too.  List "rockchip,rk3576-iommu",
"rockchip,rk3588-iommu" and "rockchip,rk3568-iommu" explicitly (plain
v2 ops) alongside the new "rockchip,rk3568-npu-iommu" (GFP_DMA32 and a
32-bit DMA mask): of_match_device() picks the highest-specificity
compatible, so each IOMMU revision gets the right ops.

Fixes: 2a7e6400f72b ("iommu: rockchip: Allocate tables from all available memory for IOMMU v2")
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b1..0f982923d 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -1370,13 +1370,47 @@ static struct rk_iommu_ops iommu_data_ops_v2 = {
 	.gfp_flags = 0,
 };
 
+/*
+ * RK3568 NPU/ISP MMU (v1.0 revision): the page walkers fetch the DTE/PT
+ * through a 32-bit bus, so the page tables must live below 4 GiB
+ * (GFP_DMA32) and the DMA mask is kept at 32 bits for the same reason.
+ * The PTEs themselves can still carry a 40-bit PA (see rk_mk_pte_v2).
+ * The v2 MMUs (rockchip,rk3568-iommu, e.g. VOP/VPU) support 40-bit
+ * DTE/PT and stay on the plain v2 ops.
+ */
+static const struct rk_iommu_ops iommu_data_ops_v2_rk3568_npu = {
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
 	},
+	/*
+	 * The RK3576/RK3588 nodes list "rockchip,rk3568-iommu" as a fallback
+	 * compatible.  of_match_device() picks the highest-specificity
+	 * match, so listing the SoC-specific compatibles explicitly keeps
+	 * them (and rockchip,rk3568-iommu itself, the v2 revision used by
+	 * VOP/VPU/...) on the plain v2 ops.  Only the NPU/ISP MMUs
+	 * (rockchip,rk3568-npu-iommu, v1.0 revision) have the 32-bit
+	 * DTE/PT fetch limit and get the constrained ops.
+	 */
+	{	.compatible = "rockchip,rk3576-iommu",
+		.data = &iommu_data_ops_v2,
+	},
+	{	.compatible = "rockchip,rk3588-iommu",
+		.data = &iommu_data_ops_v2,
+	},
 	{	.compatible = "rockchip,rk3568-iommu",
 		.data = &iommu_data_ops_v2,
 	},
+	{	.compatible = "rockchip,rk3568-npu-iommu",
+		.data = &iommu_data_ops_v2_rk3568_npu,
+	},
 	{ /* sentinel */ }
 };
 
-- 
2.39.5

