Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2DD3606A680
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:16:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SkEv9ebn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8CCE510F442;
	Mon, 21 Dec 2026 09:16:09 +0000 (UTC)
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com
 [209.85.208.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3D01010F39D
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:15:54 +0000 (UTC)
Received: by mail-lj1-f169.google.com with SMTP id
 38308e7fff4ca-3b02ef6d489so1935771fa.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 01:15:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797844552; x=1798449352; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
 b=SkEv9ebnwcWTlvO+Rpzxwwu+uzQxVpepjTf94aHwmMyFshszrL/eQPjqDHDfVd9/IJ
 JT2PNpIKJKOAhYI+RtlL3BSkxcUGP8jQA5ukZri3aIWjHadGFu2Oro9RKuWWA0K0Q4hK
 ZZfHDbOj4PN+ViwC1y/zFqaGqiguJOshOWYp4pN/fDqL6JK/FXk2Kgf4U3gwYCifKvW6
 +tLLnShoVIIQm2THPYKgMrxyV7+MYJM9krsnn0zWGgtYhjtdsFQ9PJahu6I93mgeXBYe
 KudcJwqGCPSDRaz7uXyo7+G+yY3nCxdEHXTEYfM8UcjOPs7aKi4yAkcbTr58xWSfINoO
 d1pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844552; x=1798449352;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
 b=IZ4+4IGcR0+lPC3S54s1iibBZbzvdtxe74mAYVwTnTRkfCVTR4flRpM5u6S9BU/Fs8
 4KaV4yqgilqeO5sZA2Wigp0CKyRsZxoD+cZaTZ4nxwD+2hA//+pd7IJT5hw3RkJeZmm3
 3r/WN98HC9XFvKiS+IM8ABKcbnS2Xs8RgdB9MG87KSMG+cyYtMDFbINskfhj9OxObtto
 ph2+NzcaeUuMA3uYGwqirkLoy1GaXqmBNRt26NvLgYiAJHzKJVyTG2+CBpcyfTwMdDOo
 AfN7wftjMj6FrsIKM9jFOD9GObXfMHjWjYpGEX09Z3kPTATk/0QW8+dVUIbhOYrz1FAt
 IofA==
X-Forwarded-Encrypted: i=1;
 AL+hErHFy/ksNjWcg9IFXWZd8Yc/VpOsIDXrxtO3yuwJfA24LUmyzxHyfOq4JP0LC0r7kpDgMOU4Ua//vZc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGVmw0Nj/bdNNeyAF4MqbHhZK1eCuiv4ZbwZkSa0skOygcY3641
 6vmh+HD2farfVYtFVyiftV7tEAgrBuN77O+z3LvJF1afkUCF7qB6J5+ocbmHrtLD
X-Gm-Gg: AZFdTZe9nKnl3BRa25E6SmORt7KL6wy+YtzzD+qbQTcQhGjXpqjGnMTSx+tFdlyZA9V
 hMtOAqcTtySX6mECCV1SPAiDR3NPDUF4UfJBqgPJiI6h5Nvv2wOhSBdjScnT+6tEcUKIzpwE8IL
 Lbw+DThonZEfpbWPDMA1iKGTVKywYGuz2CxdzQTmpz/dXxWAhjH5I17U95xdpqIXm1TivTIBsCE
 vgkIEysgZhwJ9bWn0VuGXpJB8XwOQdJ9TSCpkalTxCZCahUTzs8thDhzyDOStwUe2GszstBhxG7
 KEPRmTNP0I9HTX8W+vQZdARg4Wmq/UVxS7uIfqercOPzaK1UzF8jdjFtbznvKcaCqqrtvpb+p/A
 m2RLteHeDoAG/qaUf2wQokckFk52HBgvf23agE0p/t71MWTXJRyk/6M2v4HKTK3ttg6Dpq5XotX
 /LnU6D6/+JjU6U3nYWizrOLAg8SF0f02wBIgVIWHmzQ43N2FQBERoyjnH/6cm4Wwp5g+P53qst2
 kpN4Myh0QVLvWC28c5YtORY/aobcF1bcc+ha0c5q3rCskRcJBBQG00jz8gJUjDsov81BcSeLt6G
 rrCi5zPdC00/BIrMWwD/gtCu+DAjWm2+6G5+TnrP4yxaF6qvNGnjVQRMcyrxlAvLOEbj3zzAewq
 MZ17S9ljolosxd81zTZCy
X-Received: by 2002:a05:6000:2dc5:b0:4ef:d91d:1d15 with SMTP id
 ffacd0b85a97d-4efd91d1de5mr2995638f8f.55.1797844541626; 
 Mon, 21 Dec 2026 01:15:41 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efce5163f6sm6658054f8f.46.2026.12.21.01.15.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:15:41 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v10 03/09] accel: rocket: Add RK3568 SoC support
Date: Mon, 21 Dec 2026 10:15:32 +0100
Message-Id: <20261221091538.17135-4-midgy971@gmail.com>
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

The RK3568 has a single core of the same NVDLA-derived NPU IP as the
RK3588, with a 32-bit AXI master.  Add rk3568_soc_data and its
compatible.

Unlike the RK3588, the RK3568 NPU's compute clock is a PVTPLL managed by
TF-A via SCMI; leave its rate to the device tree (assigned-clocks) and
later to devfreq with an OPP table, as on the other SoCs, instead of
changing it at probe time.  The NPU works correctly at the 200 MHz
assigned in the device tree, with the power domain doing the power-up
and NoC de-idle, so no driver-side clock kick is needed.

Powering on and de-idling the NPU NoC are left to the power domain
(genpd), which performs them when the IOMMU supplier is resumed, so the
driver does not poke the PMU directly.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_drv.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index c2de13f6f..ac38dcde7 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -253,12 +253,18 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
+static const struct rocket_soc_data rk3568_soc_data = {
+	.num_cores = 1,
+	.dma_bits = 32,
+};
+
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
 };
 
 static const struct of_device_id dt_match[] = {
+	{ .compatible = "rockchip,rk3568-rknn-core", .data = &rk3568_soc_data },
 	{ .compatible = "rockchip,rk3588-rknn-core", .data = &rk3588_soc_data },
 	{}
 };
-- 
2.39.5

