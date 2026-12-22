Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E83260A260E
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:44:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U2iXUBvB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9C95C10FADC;
	Tue, 22 Dec 2026 13:44:49 +0000 (UTC)
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com
 [209.85.128.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3761D10E3EB
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 13:44:37 +0000 (UTC)
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bd92ae9808so7010095e9.0
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 05:44:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797947075; x=1798551875; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
 b=U2iXUBvBUrL/NV6+M4GqsZujjuI5h24gY5QO+3glcEX7TTXFU0D2gAE44gGz9s1sEX
 Yb8xlGn4xkW2GPpwpcENnS0HNodf1Jx9OiP1aiBCiV8oq+ycfHfRuH0OYe/G/nCNviaD
 oHINFK7L7Z/+0+5LDGpq8Eg1sfdXuQPS0O5ZEjHMFLJsl+623BQuW0zDxrIiltNRJ2k7
 K0+vKgl8XRklCZtlfFVveIQCnrn9ECkfxOvMM26h6VX7LGp3SVGbmoCezibTGziIUBcS
 FhXfaV6teSxrnGTm7wSyY68VC2oFW6JyIA/uoP/ZkJTO0ihoqEKnmipNpfiCvlFk5anY
 dh7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797947075; x=1798551875;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
 b=okHKHjxSM+zzRQ2j1wXHAZI99C/w5wwUYRMq/GXd/ACRsoc+P4n/jgEmUIlffzEHX9
 JX1ZGiTGqrOxObMDgVo7TIxJxtdCplBQmNV4c8MNjn+NO0XqyKp93nDGWoUvMDXM8rWK
 AVrQ7R/S+9jlsCjMoFc9s7I4cR/fpBqSF5Bl5wKWAkg0vQinJuu6tM/f+zMcLtr7u/CZ
 2VLyKpnJSAj6gHUUTmzOx57nXJBsjFW0S0MlD317JCDITzmY9zD/4elRJQ7o4flkhXCA
 nJ0hDBGzdc6+OeFNG9Bfua4exZ1g1mgQHEHw8HuYzWgtrflqyY1JcisQfdfTc5pQnxMk
 l60A==
X-Forwarded-Encrypted: i=1;
 AL+hErHHsaWcIK9qMKlkZXiartPd4Gwnx7+mim4CLjtDnhnVjU3w1ityuHQocmzHK0K/mg92a29fT8Lz3gQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGwlj9W2Ro4qzCD99gD3XJcEZJAn3r5lJONxWNRRWPakv0K5STQ
 l7OHiZAIqS7BfNCsLygunJqRDe2ztLniaLfcCYAHrQJsHtYYrbWozhLy
X-Gm-Gg: AZFdTZe/F6rLjVTE7ISYgmIICp142NSZfIYEt/WhUHtljR9FwXKcAVT1YaiXSuC4M1q
 DMHoqgkgD9boiMOzmGCIrbZxMTXdw1QBJRInhkdTohI5oFZy3OdQkXYZxjp3W8Hg/X736zwcua/
 iUiwcESQN+m+Y6W5LnOFXZRpi49H/mk0Yd3DG3Qipsk1l9T6KE8o3S0EksukDweNLbMia1bp9J3
 J1oUecDwNQE+ctS/PIZXMIyewH7V0WV1eqnb5EUE1CO8YwPVEh8GR3H6JYNZ+uvdZ2URs34zOQ4
 vFEgKAS+4I+zSk4hL9Jk3QeU6SW3fY838HvnPpKZqxrWQDfL5lBQb/hzIgOEzCrjZm5O734t99x
 kvzx3Aj0i5GoA/COMoy2BPWp1cAqtC2ZUGP/rxgGGLT4D0YJ3xjwtyZE+kxXqU5WnrIidGd81an
 QRvrmsrapdt9Sk5QlEfsYuVjnA0FxqHiA5bjNZ29TwZyjNJZytpZ80dZRSpGVPLZILAsMvZ0efn
 E8PzgsMxwouozV2iH7m3YL5IW6VX3ze/+glKfTBx/5RzUhCvSLehXJlCPxe/cpiTN4pjKnGcy0w
 FzHhYGs7DeDPmIh82NbwR/ebrDtWbBI8AryZGCglmNt1jH6APw/cavEcXsb0Okfw3igTSIKRFgB
 msp/hngeQzQrmoZtwn3du
X-Received: by 2002:a05:600c:1d29:b0:4bd:cc48:2506 with SMTP id
 5b1f17b1804b1-4bdcf8cc1f5mr35984535e9.15.1797947075522; 
 Tue, 22 Dec 2026 05:44:35 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4effa7a9f11sm4957654f8f.15.2026.12.22.05.44.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 05:44:35 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Sidong Yang <sidong.yang@furiosa.ai>,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v13 01/08] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Tue, 22 Dec 2026 14:44:26 +0100
Message-Id: <20261222134433.120031-2-midgy971@gmail.com>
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

Add a per-SoC data structure carried in the OF match table, currently
holding only the NPU AXI address width, and use it for the per-core DMA
mask instead of a hardcoded 40-bit value.  No functional change: the
RK3588 AXI master is 40-bit.  This prepares for SoCs with a narrower
address width.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c | 7 ++++++-
 drivers/accel/rocket/rocket_core.h | 9 +++++++++
 drivers/accel/rocket/rocket_drv.c  | 6 +++++-
 3 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index d4c06ad4b..bacd4456d 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -7,6 +7,7 @@
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
 #include <linux/iommu.h>
+#include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/reset.h>
@@ -21,6 +22,10 @@ int rocket_core_init(struct rocket_core *core)
 	u32 version;
 	int err = 0;
 
+	core->soc_data = of_device_get_match_data(dev);
+	if (!core->soc_data)
+		return dev_err_probe(dev, -EINVAL, "missing SoC match data\n");
+
 	core->resets[0].id = "srst_a";
 	core->resets[1].id = "srst_h";
 	err = devm_reset_control_bulk_get_exclusive(&pdev->dev, ARRAY_SIZE(core->resets),
@@ -56,7 +61,7 @@ int rocket_core_init(struct rocket_core *core)
 
 	dma_set_max_seg_size(dev, UINT_MAX);
 
-	err = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(40));
+	err = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(core->soc_data->dma_bits));
 	if (err)
 		return err;
 
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 0b7e82ae7..97c028879 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -12,6 +12,14 @@
 
 #include "rocket_registers.h"
 
+/**
+ * struct rocket_soc_data - per-SoC configuration data
+ * @dma_bits: Physical address width reachable by the NPU's AXI master.
+ */
+struct rocket_soc_data {
+	unsigned int dma_bits;
+};
+
 #define rocket_pc_readl(core, reg) \
 	readl((core)->pc_iomem + (REG_PC_##reg))
 #define rocket_pc_writel(core, reg, value) \
@@ -43,6 +51,7 @@ struct rocket_core {
 	 * the devicetree.
 	 */
 	unsigned int index;
+	const struct rocket_soc_data *soc_data;
 
 	int irq;
 	void __iomem *pc_iomem;
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index e62a20ede..306962f0c 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -242,8 +242,12 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
+static const struct rocket_soc_data rk3588_soc_data = {
+	.dma_bits = 40,
+};
+
 static const struct of_device_id dt_match[] = {
-	{ .compatible = "rockchip,rk3588-rknn-core" },
+	{ .compatible = "rockchip,rk3588-rknn-core", .data = &rk3588_soc_data },
 	{}
 };
 MODULE_DEVICE_TABLE(of, dt_match);
-- 
2.39.5

