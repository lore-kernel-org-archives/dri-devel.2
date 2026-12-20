Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B74FA606A32F
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 23:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p7Uh3AjX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A6F5B10ED6D;
	Sun, 20 Dec 2026 23:14:14 +0000 (UTC)
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com
 [209.85.128.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 660D710ED52
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 23:13:15 +0000 (UTC)
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bdb38d83adso8083035e9.3
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 15:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797808394; x=1798413194; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
 b=p7Uh3AjXpz8M34X2xigCShxMacnuxoNhKZkDKmIl0gDa6ZXvfezztmvjtfXWmT2oCe
 TTSkDym/Sov6LvS9DJOqeI9F9YatozJCAKQTmevzQtZoIFGnGbylZSWU2r0/AzSEcFAp
 V/Hu/tRP773NgnKLcXFpSnVuzbkUoKm28WRY6xC5hvhtTo2om/zr9d9FTg/qwlv9Oy4T
 uBFT7lL45qBTUcUcgKBJzZGIniYs5KGswCV0LxYqeJzSYlauLanLEjpoj4zGv653UvOW
 1+ro+IcuYNpEIOpk97eKtNkQPk5dEKxJVdLKu0pc/2NUL65MtUjFlB+WE5zu0iVHojSA
 /NOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797808394; x=1798413194;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=EOe8gu7iOcwsuCmRbrUSuCTA0sIrkva34b1ZvqeEEVM=;
 b=AdkfNioLpS5Us6TXh5WHbsb4N0dwhcoFQM5bjSQV1gQzpT84+KUFs+zADjYPCGsbmN
 rN8foNfu+C6S0xCiiHlLmmtHw2ShZyWQ+bSNrl8V/DY1EZuvonApifz8dEwvsvuzyejZ
 tqv5mMYnYgToxdbpq6t2ofLCUfBjMO3BTpjK1UNzRGEzKLE86sW1Fnfn9+YCm3rRs6Bn
 59zk9B88sSOQxXD+GUvt7+pu/ouJU5Xn9eW0OlwHh8nDcNT4KodJI9QWjt/z2FtRmH2H
 sepCIYWOtk1n8QF/BTM/Cy0DGUuxLfyITp9vC93GrFfaKM2y3uJyLfc3C8uPOJWh7qDu
 bjTQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEt0z99j1j4sNUO8Fq+BfWyYWWYPtKZvVoej2Apo5ntURkF95+qQxVsT/WX9gYay6KunQeirG81yR0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEnU3H1Q9hPvw5/r+jznA7i2HUeXM0aeswnXlmluXijKSh5BdPs
 xwJlVZarVKgwUVin3b4sc270TN9YLaTRsdC1JCZfw+wtIG7pc77je3qH
X-Gm-Gg: AZFdTZeh8QF/UUIl4Fk6tBGpPTuueq1EM7g61WOuLIyo21VFUjfEeGaNJwAwiFNUan0
 EByIB9oD7hS+PdDgWwy5lF18JUj6VgWXc3Wj90RuByprrMqtMkt+LdwvbIe6iQlwuz8tpeFyQT5
 gU5PTO0vEG4NYxVJ0XSI1ctnEtN+p66bfk+KwYRlN1WZqrR2FFwPuvEUhb0CRIh9ctv5W28TKJ3
 BH0qlqZjcSETChYVgq9R8rXrPo/UC64Hha6a1MKF8OCwJbaeX6DSznKE2+CSrDQLdKVe6Q5FKCU
 qdofPC1Qtohf8ynuaiTw0MBOvzwAmeoLsJNiRIdkJRP3H1zbGoO+zAAYYDXCy5/v3/nwMEIuvLt
 xw0D9zbKV91LJ7UvjOUcuab4qLb1uoYyErPYnatpSRiRY/ju4nG/0VIRK52AA/9VKmg7kuoZsdn
 lsfnosyI94z+X+WrkVpbAPVSiGc4IgeCWk/PL641fpUbqKX4TRY9GEa94cnwUROIqJBteHtYkk5
 0zq9KhtY0TD3Cpz8UHFiSdkIAkqPEoH0ePQwX7mgwsHkXnVkzyHmr27BS6iWK5Gux5YZuzYcIu1
 vN6pTB/dFZRsM1RBACYwYRWJxEEcOLC0H4TC467aUsdi6F804TveXhUlK9L20bXfYqNtwVHwVvJ
 VGOXB3BZyfqgM3y4ZYMCNnZuk
X-Received: by 2002:a05:600c:6212:b0:4bd:a1a5:ec5e with SMTP id
 5b1f17b1804b1-4bdb2571d42mr82470225e9.29.1797808393720; 
 Sun, 20 Dec 2026 15:13:13 -0800 (PST)
Received: from debian.tailb81abf.ts.net
 ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 15:13:13 -0800 (PST)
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
Subject: [PATCH v9 05/13] accel: rocket: Introduce per-SoC rocket_soc_data
Date: Mon, 21 Dec 2026 00:13:00 +0100
Message-Id: <20261220231308.40951-6-midgy971@gmail.com>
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

