Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13FF9606A689
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OXkY4++l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C77B10EFE5;
	Tue, 22 Dec 2026 13:44:49 +0000 (UTC)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com
 [209.85.128.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 502D410E92B
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 13:44:43 +0000 (UTC)
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bd882d75dcso7602615e9.0
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 05:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797947082; x=1798551882; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
 b=OXkY4++lJoHSRxlT4KKXTZPCp2R8zEXye8fi9/+tdoaWFt3W7Eyec4hzo+5Dhq8OAf
 IPZs5pJzWuBist09HxLrkW1Zi25GzGaGwYW7T9lR2CUWe1RmdM2Ie+WzpD9yEF3r4nws
 c0uYdZiAZ0KS/3WyHSP2mS44EUtNMtcAeJRNHwAMYIE9LtI6IzQ8ypXsDpJyb4Sx0CqQ
 zPnaVyaHw6lMWK9fnZdyuKm5v0wX2ld70DAb7qJlV9DmjE7r3cp36j8qBDI7nz6/66j9
 HuiRcim5C0RBgSR4Qm1dQbdtuNs3JdEhSeEZEa1suh08Du02eglQv0lvXdK4ZwmI3djW
 puvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797947082; x=1798551882;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=F3tVAhh9lE40ZoB7JXk7Uw4nrKKrs+ThbZUM5yg5BPU=;
 b=HRZod2m6a1/6dPvJ3DhpDVjnjKhL6PH3cuUye1GOE9VHmxNrDP0YGWffkZPuYYT2aZ
 TPDaoIhFCUZ2nyEFoPkAPzbCLVX3Q1myzvLIZGDYluIFheGD+OlGQ3t3M6izTyW3mZYn
 E2/wVX8PWu2qTNZThCi6atOj5bOKifb/9VGZEuL24tD/80yjEQJ6mTvMlEI76Nkj4Hkw
 VO9Hxf68h3TbCPeeqrExPKiiBY3WXosWAk5TCcuXH6rYkeQjEJVjriWYEBmO1HqcjLrv
 z9b9g8GOiOZ6j1/qA1aUAnn8zhmfmLaR1Mjp8tYpCycGwaiyvKfiY7g3ykCMq68szSun
 EMQQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGKYohvDdyXxjmThaXb7UfE5LCRpUyTFv3BiJhftEyTZSguiMdwPtR9kjWB65pTZJWvCiTzYD1YFGo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHArl1a3Z8Vf8dNKA5Q85C9appy01VxQ4io6bQrPT0oVTuPUebA
 RpWXdVTkZJCQPe3najT1CrpGRpvbKoDgIQIDAf+RcJwXvSlw7W2aE2eQ
X-Gm-Gg: AZFdTZdjz72NVj1+jONZ9qHTCRrBZH7hLqUyM5iVMIDnlaYbU7aSXobs1rMLy7JV5fl
 zOPA07PpsiSv8nim8wSwqMGPvfyrvSfksIbo+c1u7ylh5pTEqxGIJzIUPv7MH5eSZ/zCZnBNMri
 nYeyH6a9nfYp9GFIdob1YXk4wghj7CnRLdWSF7fHt3XKgZU+tSLMTWe5gGg4ujuIs3EedLsfrC9
 I+TZdaLDkwvFIUu9HStt0gd4PLmss7sXwOZ7jXHJw84M+MjNepocCMfbJeSKq9DTdnk502/2xpN
 QnKfChyAT3XFK/epOpzXnluRII1fmj0q1wAJan1eBW9xOGA8VbIW4MamayQNepsrmjr6sI9hbsw
 jAFN9G1b62LBPT3FJkc/zoPo6+lwJPWJPss07dgTABs/Srg8o67YyKdhreo9goYijGkItHaIly5
 FuHiHYklcWgsWLZjyqK7arwcc9jyGF0jXZpbbnTPQx6s0gypK5qjAE/mUsRfHtQY3RAh7ABu3ix
 /JrJQnBxn6d93cRQF83FKM3H57jTMiRqluOwo9Nxaag8RScmW9KphR8CnhuvlCOk1/dXF3adtIs
 jLdW82nEY3zpVNRVGS5KUsvtT7KB6RgnOsJ+DfU9y/ZZhYhZkS/gY5QjlGY5NkqffuY2CND7cd1
 QcCrxMIQj0pZN5SV9DcOC
X-Received: by 2002:a05:600c:1489:b0:4bd:99c8:ffbe with SMTP id
 5b1f17b1804b1-4bdccf54b92mr51684265e9.7.1797947081519; 
 Tue, 22 Dec 2026 05:44:41 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4effa7a9f11sm4957654f8f.15.2026.12.22.05.44.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 05:44:41 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Sidong Yang <sidong.yang@furiosa.ai>,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v13 08/08] iommu: rockchip: Keep RK3568 NPU IOMMU page tables
 below 4 GiB
Date: Tue, 22 Dec 2026 14:44:33 +0100
Message-Id: <20261222134433.120031-9-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222134433.120031-1-midgy971@gmail.com>
References: <20261222134433.120031-1-midgy971@gmail.com>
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

