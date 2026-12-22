Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE340606A33A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:34:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=smScrjLo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CEFF710EF9B;
	Tue, 22 Dec 2026 12:34:17 +0000 (UTC)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com
 [209.85.221.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7FD4010E513
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 12:33:53 +0000 (UTC)
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4ef23c94113so763889f8f.1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 04:33:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797942832; x=1798547632; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
 b=smScrjLoRFf+5l0ibOezJ6oEXL91WkHETZSUev7EPNamXHi2iNmokxS6kcv90ljyH/
 C2QeXfZKAUPE93Yywb4sogGg38E6JzbBiVmR4vcqqmqtZkTG98VfrowKOgehrVovf9VW
 JgrmFe5+Mo+63iCgxys8dN5V76rhAXZ2Gypmhhb+hPzQo3/JvDE/AkXt0NRlLs49/82e
 Ob6qePQZ4hU8MTw45dstswAvSqJx+q6cLXzwD01bvo2Lac4VrrtSOBqs9mlgDIzqTSBH
 5qLdntDXfntQaibQBkcEeq/l/fL8nEx1+m/Ou5me7kOKtw7MzLrW1JX1FXO9yC7ITEYz
 xchg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797942832; x=1798547632;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
 b=u3xPWV98DxJRfr5zkzzVzkPf7gILwxkQzxv+vekKSCzrj2++y73GdO1ppSQ5DMTs2n
 clxNKuooLXvRxtlolGOjUrmYF7vKjYS5qdOKT1pBaww6xG4PyAtsDBhZCulcq/Pxm80V
 0fB1qVgD2TVZ6XXu9aBd/vaL++j+F4Kk/BQPIvsy95h2dewQ4dgsNM0HBq+DmUM4tnpa
 hgkZ992mleGrKVDiqtZ+Nnt2o9rfeY6nYJf5ezl/OsF/3F898K+1Uf5LW7EevQQRLNy+
 5Hn9UU81efkjEI9d6Ad1FrjEvcKEZL2Bv2GCcRyd3oyUjOlz6eZ77fr4yxxWiwh53HvO
 lZvA==
X-Forwarded-Encrypted: i=1;
 AL+hErE8BA3I2yjV+YrkWf4zov6xfR23va+BHXU6AVZX45Pa22UxmAAUJexZnJCH2/O7S3arl6DdvLfF7So=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFxjJJ7xwC3RHZNgKktrrI9We1wL7ulMaqLhn2zTTVCKPg20eXX
 scVY7TV9tSj4GG/0i8AXFlmjQZq6u1F87McqFPy6Edfvhk9BVI8MFNv7
X-Gm-Gg: AZFdTZd2OoGmbt+dq2/3S+bYCpUaUQv3BPmp1UJCypNv+XwFuOB5XY0ijlL+aex6i58
 tBbLXoaTVwlIjZzx3/k4cAgNOwBVWOblVqICb8N20ikTb6slrna80MEVpaWnlDatjFCGFLWUScb
 /WI1dLl/ni6RF6Q+hofiR1qF/uNVA2Hl+iqOyCRu4aEsi3r0ppLdfMjTrWmrYjnkNVExU1zXAJd
 jw7XBpk+PJoFvv3ZLFYbmTYeScOwYj4xBxMLg7ybIpKKjlBl/HMKYjUMS/yTr6MAnE3at3udo1e
 TCXXoDVK15gPC43qfKCSN10NIiDF6sQm903lI1jdjR6Giunfk0CgMS1Eak9LjiCfVS6IG9geF5P
 bzClkEakxBBhjrBJFDqWgjOcLBKK8nbSYBJbtvSvKhizBmVC+DhxWPxKUjRKlsYKVJpfaha07tT
 KKPPanGwQtQcIkBGn+y8Y+H+IT0E2cXymWeIMeX2seTimuyy3bTIPlEKaDpb2qrVY6TdULbiU4C
 l2Jlz0Ktl9yvm+OUPOEuTbOd9uU2GWpeWvITVC/EyySitO34aF6iMk2DU+w5y0cltCcep5DaHI9
 ncP4Wp9wHSGgBLKP3kApxkNTMxKehq0R0Cr4W5+KdM0M94/iK8V12dtPNd98lvS9xmXaqY4+p8K
 Qj77tz0f75G33YQOWPg2mvw8wyRLArmtsbhUJ9Eyquw==
X-Received: by 2002:a05:6000:2311:b0:4f1:384d:e03c with SMTP id
 ffacd0b85a97d-4f1384de2a7mr1402947f8f.18.1797942831835; 
 Tue, 22 Dec 2026 04:33:51 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efa786d8b7sm18859168f8f.12.2026.12.22.04.33.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 04:33:51 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Sidong Yang <sidong.yang@furiosa.ai>,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v12 09/09] iommu: rockchip: Keep RK3568 NPU IOMMU page tables
 below 4 GiB
Date: Tue, 22 Dec 2026 13:33:41 +0100
Message-Id: <20261222123341.89205-10-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123341.89205-1-midgy971@gmail.com>
References: <20261222123341.89205-1-midgy971@gmail.com>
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

