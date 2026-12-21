Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34DC6606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PJVJNOJe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 994A610F5A2;
	Mon, 21 Dec 2026 11:58:01 +0000 (UTC)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com
 [209.85.128.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE21110F586
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:57:13 +0000 (UTC)
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bd84544573so30810115e9.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 03:57:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797854232; x=1798459032; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
 b=PJVJNOJeR00gEyJzyacunBd0hv9ewJ5Ch31VgBkbTmaACvoeWb96aK/klLnrHn4ePS
 uOUIS2oZqZSP3DTFHZxLQtWRKUDJY3hdz96oL4t26zKkLkT6M2TmubbCpgYcwCYTPd6l
 xdghGRb4mbDT/vTuDT+0HcQdpGTKmou7NhbkHgXbNJAMW5C/K9Xg2GXikLm/1S2s6sJ/
 957D0Dh5282Mezi4Ra518ROLV9lVeZPRugcf/8bZiMujnmNxW0IzbIZsfM1AnwF9QauY
 tLdfWwzOAlMb9yyLKO9cbND+Zh/lgeqYWmWdiThN+o6fI6irbRslUpyC72dmXiBe/Q+C
 kj+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797854232; x=1798459032;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
 b=eMlDdiAH+E4EL6Xpp1yaKcwGP0ZkI42lInMQk26dY8eP1Rx2wkk6jyCYtPGAay0NLe
 vcEeAzzzpYIY7MgfitIZT7hVaa/169UEDHvVVUtyQc/NIeDO9sIG0BmoE+3lqJ4mfCp4
 A8M+ktvMfRum3lGNmw36y1y7WaK6JYGzgCL+9R6MArpT9fqpiKPObbBL4ZfZNmPl/bTn
 qwXBPgpkd6Z2laNRXWXiFCO/gvFua7TMeGsKJjqFhPWwA94qJ+ejQzN99yyLIhJHF37c
 yPXxPXSI0TCKAbkWJH0tj7VOugoajjIZD8q/YKrLcnE37YqZIHvmatoPK9AquMlhtB4K
 cG8w==
X-Forwarded-Encrypted: i=1;
 AL+hErHc1OtOF0o/z2rtkHtGjv35Ksn+p3kENKJwJcw9dg178js1SimZEfZg+/OtJhvyV+uXG7FwvEEEM3s=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHYCGU1rpVzzAuTZNQOYTUGDsvFVmdDhMQyCDVoEzzK+OXsGvYo
 S/v3nqVGw4tS5I3BJrOJzlJGTWMTRqPtjFFTIBW4/wKq7AUyQFjGIC8uGL88K5Ou
X-Gm-Gg: AZFdTZf+N/JijI8t6w0MxkJRs6LzhK3JxWydiYQtcTkzhuj79Tv+WOxCm5goxVajdBB
 L4tAcdu/R0z6j2YfirldsL+R3B/N4tezPN0OCRjwxPSsYwxBK046j/L1lBNZGRlrjuKgMn+wjRR
 Dg5MjWbXo8R1j8HExd2IN8Toyf/yTVDZXz5FirfpzQZVIfUBZgJuHucnESCEFwKepbg/nVbnyi1
 kE1elaqcuf6SELbr/eaOTngS84DBi1mF1DqFW3FeJpajlIEOMIUPbvPsrrbvdieO3irG8QrlEUS
 +2lrPS6wO0bY0AP+8Jxj1IHSLt0AuQw5iXH3I+lxhtpQzHFWPTfSZi0rr1KTHwfEE7WYT1Cn0wJ
 3ZBZuG+6V36YBeLOGyeDtQLRGyLfwek3gI93gjyXiPJiyKOMssWLfZynQG/e8mDGa2QJhLYTgXd
 gdazRMN1bBnHxjR3lTzLzlT99ZTuJhF/Cd6TmZoDQFxp2V6YOee8GE/Ec6wJKpKKe5JfXa9fV3S
 FmtVBvRrQR7r5hIURfE3ApV1lA65X2vaOxVjlPIg1QAAMSnu1dcbw6TXkIysfixZldvg6aR/+mH
 I0u1o3A3Cu2XiH7lPGQMfmKLjlDgCIe8FUC77uBRAJWybUgVYlgsOpKjBRAB1w3wH2s/PJ/V68H
 OQI9WydZnT4pZM5nogCTQ
X-Received: by 2002:a05:600c:3ba8:b0:4bc:39e5:cdd1 with SMTP id
 5b1f17b1804b1-4bdb253d6c3mr106783895e9.5.1797854231919; 
 Mon, 21 Dec 2026 03:57:11 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb101cc59sm181775315e9.4.2026.12.21.03.57.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 03:57:11 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Sidong Yang <sidong.yang@furiosa.ai>,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v11 09/09] iommu: rockchip: Keep RK3568 NPU IOMMU page tables
 below 4 GiB
Date: Mon, 21 Dec 2026 12:57:02 +0100
Message-Id: <20261221115702.99742-10-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115702.99742-1-midgy971@gmail.com>
References: <20261221115702.99742-1-midgy971@gmail.com>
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

