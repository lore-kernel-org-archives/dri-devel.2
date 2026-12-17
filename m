Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB00606A683
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 00:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NvAnaJvG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 763F010EA75;
	Thu, 17 Dec 2026 00:17:59 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3A71510EA75
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 00:17:52 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-490d59c3edaso78580f8f.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:17:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797466671; x=1798071471; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vAEE95hut1QPKAMuBump/Jle8gF6xFgnz9MIPSQSC1Q=;
 b=NvAnaJvG7zBJDr6TZbkDsUYjaZsjfIVBhvE8qehJ3K2QPE+h3CPccfQRsIMcY4W2SZ
 oZcU1VXYKehD486zemI3xpU1/8FO9D4lmosMza4Jb+5P3OaHm2hbdw2b0RF5nIzZ5CV3
 CgMXciec52npQjDwEwDztGjTRqIoWxr7LiAqmIKB/4qkp7rglbjS1oL1kzvAEvvfFy7d
 n5Dp21VkCrbL0HgtaHUSLkSSsgf0nIBEVZ3N++rNPpQA/oaNS3y0D7LMax9rN9HNGRDx
 5wb9FEnIG/A27X8ZmJV+GiCfjOUIlIeDyH6js9tD+X6LhtdonrB/PYofDAPZ4S8XWCR1
 5NkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797466671; x=1798071471;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vAEE95hut1QPKAMuBump/Jle8gF6xFgnz9MIPSQSC1Q=;
 b=xLIWpjMaso+T2zrx8nc6lKXyYhXA108YUzNd9VbX0IywcHs/ytvKznhYvrP/6P8XJO
 J7PcUJ9ijkcx+8NOL5hOlg30/tR1Xaz8OYoARYVzdy2Pa5DGTf2vXEg+HrNySDMkqPvD
 Eqs2dyfyRz5fDzy1p9ITqSAMCDn2Q1qjYj/rJbJK8o0nhJGUYUYMBDalUn3CfeXQ/KY+
 wSl2Uexn4hLkRX4B6OxmcygYVXJZ8KvrqH2nVNLQZ/PyikIKeDVSPm2knTLPFa5AmnpW
 7FuuDnDBQ0ZQR0OosUXvzhMsKqG6HDnu5K2Vb+ekNbDb+zk0p3scHwfQ35vNqftFt3gZ
 FiHQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFiUsW3E/glJj6ZaCLYhCCiUwnYuH20YajiEpNoXTUhbZdMJrO3lB6TLuZJkoItzxcS6LEoZcVdgA4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH8ggv29rs47Nc1NQN/0cmAIAcjQzuynkKCBqXtwBdoNXB7nCWF
 +m++bk6HZjHDT6XhBRDjQ2BodZ8TtNUTrmYoneNIskvqr6vSZsQc2iFS
X-Gm-Gg: AZFdTZedEIoiA6vkv9i3amCMH4XBkfdzBun4l+h11EaOK6zWOryPneIfqZguKeyDB1U
 9FpgO7sqeVxiHWPaed1jdT2JRKJagldjlaTjauF4/Jb/4hRTrTmoQddFo0V254ySbMiQbJ+O6Ca
 lsHRSfxWRHSjIikx3OUUd8Gi8BJXP+jonUtqyhrVx7UBZuHG26E3UV8KP4lfU4eX6OlFFaW4WD5
 /KLXZS8dOAXJ6FbUdVcQ7D1QMlpPgrUyuUGPh6+YIvvdhJIj3T0w2hnasJ+EdwjsFG32aUtvQaZ
 +vb47paUNrkXVUS2Nz4TwzlTJPrZoebTnN421xrM6ViRE3ry7FkHs6ZEwUUXJMpehQIBBAVFTvf
 /xmcZ4ok5+Qj8nG0mNY025FFStfk2s0cWyBOHjgaDkZaoRILp4iDxyANcT4zU8deNlwQER7IHDV
 yW1TKpgm0pOXZy1OKdYG0RP1k5B4iVay9TvRnKpTB4HWQUkkyr01osPZtb/Sjg+24KbVounyce4
 v81k8w24RoaPZscH2u3sZeDH08lTHN3a1Ks84areF/cxZ95bqh9q24HMiydUfJPaGsMxKiUiFMX
 QhzI/KHl8bX8aTH/MVFtgSri0YYh6NQHWxPjMyQRY+0ystTPFLAeotBeSRNy+rC9/qIvdbLJ/l5
 LFpgPtAv+S46V0vESJ2Gas3l0
X-Received: by 2002:adf:ff88:0:b0:4ab:1d39:92cb with SMTP id
 ffacd0b85a97d-4ec1af38b6cmr251335f8f.2.1797466670533; 
 Wed, 16 Dec 2026 16:17:50 -0800 (PST)
Received: from debian.tailb81abf.ts.net
 ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 16:17:50 -0800 (PST)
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
Subject: [PATCH v8 13/13] iommu: rockchip: Keep RK3568 v2 IOMMU page tables
 below 4 GiB
Date: Thu, 17 Dec 2026 01:17:35 +0100
Message-Id: <20261217001735.3242899-14-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On RK3568 the v2 IOMMU page walkers fetch the DTE/PT through a 32-bit
bus, so the page tables themselves must live below 4 GiB; with the
generic v2 ops (no GFP_DMA32) they are allocated above 4 GiB on boards
with more than 4 GiB of RAM and the first translation faults (BUS_ERROR).
The PTEs can still carry a 40-bit PA (per Simon Xue), so only the table
allocation and the DMA mask need constraining.

Select the ops through the match table instead of overriding them in
probe: the RK3576 and RK3588 DT nodes list "rockchip,rk3568-iommu" as a
fallback compatible, so an of_device_is_compatible() check in probe
would downgrade those SoCs to the RK3568 ops as well.  List
"rockchip,rk3576-iommu" and "rockchip,rk3588-iommu" explicitly (plain
v2 ops) alongside "rockchip,rk3568-iommu" (RK3568 variant: GFP_DMA32 and
a 32-bit DMA mask): of_match_device() picks the highest-specificity
compatible, so each SoC gets the right ops.  Matching on the IOMMU
node's own compatible also covers RK3566 boards, which share the
rk356x device tree nodes.

Fixes: 2a7e6400f72b ("iommu: rockchip: Allocate tables from all available memory for IOMMU v2")
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b1..53f74fbec 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -1370,13 +1370,39 @@ static struct rk_iommu_ops iommu_data_ops_v2 = {
 	.gfp_flags = 0,
 };
 
+/*
+ * RK3568 variant: the page walkers fetch the DTE/PT through a 32-bit
+ * bus, so the page tables must live below 4 GiB (GFP_DMA32) and the DMA
+ * mask is kept at 32 bits for the same reason.  The PTEs themselves can
+ * still carry a 40-bit PA (see rk_mk_pte_v2).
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
 	},
-	{	.compatible = "rockchip,rk3568-iommu",
+	/*
+	 * The RK3576/RK3588 nodes list "rockchip,rk3568-iommu" as a fallback
+	 * compatible.  of_match_device() picks the highest-specificity
+	 * match, so listing the SoC-specific compatibles explicitly keeps
+	 * them on the plain v2 ops.
+	 */
+	{	.compatible = "rockchip,rk3576-iommu",
 		.data = &iommu_data_ops_v2,
 	},
+	{	.compatible = "rockchip,rk3588-iommu",
+		.data = &iommu_data_ops_v2,
+	},
+	{	.compatible = "rockchip,rk3568-iommu",
+		.data = &iommu_data_ops_v2_rk3568,
+	},
 	{ /* sentinel */ }
 };
 
-- 
2.39.5

