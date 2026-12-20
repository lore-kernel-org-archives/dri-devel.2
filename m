Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 376AC606A32F
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 23:14:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rEjCBKTv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2EECB10ED77;
	Sun, 20 Dec 2026 23:14:20 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0A75D10E087
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 23:13:23 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4ed488691d9so1646100f8f.1
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 15:13:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797808401; x=1798413201; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
 b=rEjCBKTvahyd2K24ncjZoYF9O5qF4ii3v2wgzlgRV/jcoltliJAOrHxQ2ZpzbhJklG
 0wgBzK1XOWD05X9pbAetlDvRUDQd8GpLVY+fqSKrSxkP93FG6vWiFzPOdXPvkQcvbypW
 zJkWx2550FadtYRl0XPbRn4p4UwBIEbovxQC5cjHX9ySxzD5gxuo3tHtWSlfJZDFN6sD
 W1M+hEoFRXqfdGP8olJ1Lb/2QW9hZZcJYSZHY94wRg+7AzHFqYNRv07riD/9bULLRdWG
 zr1Ek4kPIzd5NZ20CfTaXnUO9wnms45VQRhHzXhFTqigmF15gx73nRUeSkKvGPfPjaYq
 15aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797808401; x=1798413201;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
 b=F6Sa6LEWlxadrF0zhctgvfa80PfTsL7MtYLKNXBczPOOl2H7MKQujlBZcdoBHbdfof
 sER3tacqoPBie23MbiXQxkH9Kf1urLz+lmfzgN0ts3aBE5Lz04i54TrMmqZ4JlXoK/U4
 UxuuGzqfpSftvGQg8ax/kB4GjgX4tRTZy/3EumLH8CJ70cYtM/cdstC3uFKaWRAOHxTk
 KW2gNHBoLrMDeHW8AlPmkJCPs+7lW+0Jqo2ux0nSxVe+xuk5W3Xf1RhoxVd7hPig/iFG
 3+gdTnu8hNCsrl45AZiupHmpXJVXAvIz+hR0MPX/IFFQy5dO4fjyx4REc8o2ojjZj5AI
 9ojQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGZT9Fktvm/Xh4yCa0bhBc4F8tnxRHzGiU/B4TCtlx5iAj6aDk2qr7fjzIgEU1OsYSYeYwtpjyYB2A=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFj38PYpEup7V+3rjTnZ4O264vdS/e7cn5qGc1hXHYV3A4Myo6Z
 BTPx2CerEm/N81azSr5oTsaHM7qBHZck+JoPjqnlS+StZqBmU7eliFBP
X-Gm-Gg: AZFdTZdbQKkarEvjE23JQidIookSFrpf3CRnjK4bGxiebx9zjrU54/YbXaUpo9Yk6uB
 RRYFeTtCmjHoPtSoFndsV+EdQ/CX6Hut8xdBBhd8X5kO+Mel/btVgcowGPsQyd93qo+ksSN45bu
 bJlDNAAdEH58m6tYljFCpYxXtKoQbgGekzgUZfbRccTXioq25BCT+tIoAYgiBFZajAj5B+RtqnY
 WdUFYs7E3n88x8LP+lWBZuqTYGg3hGPWmBlYnth/41fP9lGdb344H0wSitf2DhF8tuheY4cqyFE
 ck9tXRzQ87E531MsnnH3KlgdifZZea1RSh6qk6t51elxg11obOqN1QB9THI/HfitkC3TXnA8/t9
 qG24wIeY02ow8iC9LYdZI72ZDjpY70uySsZbjvrUF7HEcOsrGxX7zAwhihZPD7T5UX+gyqwIFty
 jnEK3DFxCxC8wSCcO+DPFtGGQ20LKG5Wi5M4FUwvCtAvoRmWFvJPoW5PmsTaXVGpY1zQnmmcSBC
 IdswKNENI3iuu+QALyFig0msTxk2rHlq9+rYbKkV/2a9Q/89YOCYOsdDgW9A5BBxLceE46NWJDO
 YaqCoi4pPGrtFdJA+EKRcUbohQ/IAZfgaFuHKaid53xAjyxhTb5dj9ZskpH4EeWNVrUuggReK4h
 OD+4vsngwqEqH9v9tum831RCWjkPiJsNS2dv+8N6QNhXdoQ==
X-Received: by 2002:a05:6000:491e:b0:4ef:d993:2441 with SMTP id
 ffacd0b85a97d-4efd99324b9mr1696094f8f.38.1797808401431; 
 Sun, 20 Dec 2026 15:13:21 -0800 (PST)
Received: from debian.tailb81abf.ts.net
 ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 15:13:20 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v9 13/13] iommu: rockchip: Keep RK3568 NPU IOMMU page tables
 below 4 GiB
Date: Mon, 21 Dec 2026 00:13:08 +0100
Message-Id: <20261220231308.40951-14-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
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

