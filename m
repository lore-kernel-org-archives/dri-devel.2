Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BCC7606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 13:07:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=1hY9M/he
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A89B010EEF8;
	Thu, 24 Dec 2026 13:07:12 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 70AD210EEF8
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 13:07:06 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4efc9afdbe8so1853792f8f.1
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 05:07:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1798117625; x=1798722425; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UOjQtywWiQsijcDmg5wdsU1IgPyVQWp1k6RKBTjODL4=;
 b=1hY9M/heyorjOIy4tLnaLiTAf4QerQjCSDJcsJjzPpb2NyOyWMAgldwzdSOzqGtR+P
 Cktqcd91TuvANZS8BZTuzv8I1K15LlRkET0rVL+NBwxAqAnEbCkCfMRCceQyJWPvoEVL
 l8t6uYX0IKqd4DaWJB8OQaQr0YLFp3ub5MIpdAVwsgSVNODwGS02bh6vzpWZ1VuBC/Kd
 qmaPk+SKO4asxKVox4AK7uh7L+evDDJCwE0EYFgMrhbwBQPtKlLGrROK5sB42bFgNnkI
 XCZNYYGEAL4Tkzr2z4oLl3binN2/LRsZEPeGoU5rc1yu8Rd3Bfct7R0FcICYCDDsWoiG
 s1gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798117625; x=1798722425;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UOjQtywWiQsijcDmg5wdsU1IgPyVQWp1k6RKBTjODL4=;
 b=uHxYswtdaLhoOMUshSn7dd7QmymtWLqYGYvY1g6e4p4+ml4A9yaU2Scy34R3UGnbVR
 jcOaX/5w8oxOUEN4xGN9DFqnjeecn/CuHAPtu866bS4NVxsXutuNnbzvifdewccCE8gm
 MIz+GcGtD4Hs3YKpFO5KTuwQIgxPhta4PxNERDxWjrsP+D7/IIv8rY+xq3FLwKuOgDvo
 qXz0HDGf3nZHwmmGpR6PV0wR1fW2hVNVNHbF7NM7br3TD5rQW6FUCoZWlJJY5LKPiB+q
 OBBqNIdENxfHiRw3bcRGijKCLHKtxl0h1YRPihlWvvM36AoxElbyXmro8ufFfC/4kUjC
 sU9A==
X-Forwarded-Encrypted: i=1;
 AL+hErE1NLSq59oU+b4VdHbJ9UTGizo9Obmk68HBcEdSrZEJTu80HHCGXWk9+0KVAHpIZKIeHI/FoLj6SHU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEIPQD7on19l8/yhAz4RPwg+6GGNl45rfZbVkrSm13+NIGIN7wI
 qwqyY7u68dDTBKas0Cvz0nfUA6yQ8X0Jz0kv8P++rHR0ahgnFRmIaYIABxN4MKy6Gp0=
X-Gm-Gg: AZFdTZdx8QBzbOHxLVwSli1ICEtnDPHkHUYvPbR5CaTAhO/g1kLPnWf5/OOkfC5fpT3
 zZjyjjEq9jp+hjSwRG3iIHrV7GuDTz3RuPzZzuBIYAM5A7I2e51o/1vXc8QVPK0N/fOY9o8EGed
 wbnN54X+lorUezb343pQH9GloaPOn5Zcak7VEomir2MLFRCxsOJbw5IQFKRYy9NA5IrXuKwHtMd
 GDXenYj54R3Nm9WRmYq1IEoqnD6WjAUAncvZvWmpWtlIGMA2qHUZ9tLcUsus2+EEQ83BbQ6eb7w
 wNNVdZJDk9B+PGGsi0o4tXyylbLxFTTdYFYwDIOv4GFBak5yFI85Do22DicdlGZHBQkmNVWuZGO
 e0/weB/zAPTCm/Mgy5MjXuI0P5HxhQ3MfgdO96MGpnweXcQZAl/aKvPFy065VSy/vFW4Kj6lT/N
 M48zRZInDihzr8E/j8ltuXPUh49r5/eU4Ae5uMr+IECWijUN4VKC5V1Jt4Q/c+KadPbGH47mipg
 BCNzj5i8SHn2dj7LxdyEzUamsCMYfkugxbcEXIbNweg+DJU5ByvKx3C/KJ6b9AlPo61KKaNEZod
 l9Fm+7haPQodToGmxOHID/TBbQyFSXRCxdGihq6w9vsy3cGv8voJvjGXDNBIpAzMiHU=
X-Received: by 2002:a05:6000:2ac8:b0:4ee:af0c:4239 with SMTP id
 ffacd0b85a97d-4effbcc9060mr10364049f8f.33.1798117624722; 
 Thu, 24 Dec 2026 05:07:04 -0800 (PST)
Received: from alchark-surface.localdomain ([5.194.92.14])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0a61d2a20sm15678455f8f.7.2026.12.24.05.07.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 05:07:04 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 24 Dec 2026 17:06:47 +0400
Subject: [PATCH 2/6] phy: rockchip: samsung-hdptx: Manage the PHY supplies
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-rk3576-hdmi-supplies-v1-2-de2670cf7eb9@flipper.net>
References: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
In-Reply-To: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 dri-devel@lists.freedesktop.org, Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4807; i=alchark@flipper.net;
 h=from:subject:message-id; bh=deU7KKZPPIAOenQgq2lgkaH8pW8NxjhLA06/AgYoSvQ=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTrSrw+OWHzTIPVm+97me7ld9myT9c5ue7EjbkCvNx1i
 dUfQ6xaOyayMIhxMViKKbLM/bbEdqoR36xdHh5fYeawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyMdYx0jBi5OAZjqyM8M/+O6uQ/cVyw65VAu6sZ7osfnpup/wQPZjXFc2Xcap33js2D4zbZkZTh
 D3ryVfc8PGvv3tHinZCxWXTQpZ9XeY4tnN3f5MAMA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PHY supplies have so far only stayed on because boards mark them as
always-on or boot-on, or because the regulator driver failed to report
them as enabled. Once a supply rail is reported correctly and nothing
holds it, the unused regulator cleanup switches it off, even while the
PHY drives a display. On RK3576 EVB1 this cuts the PHY's 0.75V rail
under an active HDMI link: the display loses its signal for good, and
the system locks up once the display gets switched off.

Get the supplies at probe, and keep them enabled while the PHY is in
use, i.e. runtime resumed along with its clocks. Besides the PHY core,
the clock framework resumes the PHY around its callbacks, so this also
covers the PLL being used as a clock regardless of the PHY ops,
including rate changes on an unprepared clock.

Additionally keep the supplies enabled while the PHY is initialized, for
consumers which depend on them even while the PHY sits idle, such as the
HDMI controller, without keeping the PHY clocks running for them.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c | 47 ++++++++++++++++++++++-
 1 file changed, 46 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c b/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
index 515646f9cb64..dbfa7e8e53c9 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
@@ -20,6 +20,7 @@
 #include <linux/pm_runtime.h>
 #include <linux/rational.h>
 #include <linux/regmap.h>
+#include <linux/regulator/consumer.h>
 #include <linux/reset.h>
 
 #define GRF_HDPTX_CON0			0x00
@@ -418,6 +419,7 @@ struct rk_hdptx_phy {
 	struct clk_bulk_data *clks;
 	int nr_clks;
 	struct reset_control_bulk_data rsts[RST_MAX];
+	struct regulator_bulk_data *supplies;
 
 	/* clk provider */
 	struct clk_hw hw;
@@ -430,6 +432,11 @@ struct rk_hdptx_phy {
 	unsigned int lanes;
 };
 
+static const struct regulator_bulk_data rk_hdptx_phy_supplies[] = {
+	{ .supply = "avdd-0v75" },
+	{ .supply = "vddio-1v8" },
+};
+
 static const struct lcpll_config rk_hdptx_frl_lcpll_cfg[] = {
 	/*                                |              pms             |      sdm       |      */
 	/*         rate, lcen, pien, cken, mdiv, mdafc, pdiv, rdiv, sdiv, deno, nsig, num, sdcn, */
@@ -2200,7 +2207,29 @@ static int rk_hdptx_phy_validate(struct phy *phy, enum phy_mode mode,
 	return rk_hdptx_phy_verify_dp_config(hdptx, &opts->dp);
 }
 
+/*
+ * Consumers may depend on the PHY supplies beyond the PHY being in use, so
+ * keep the supplies enabled while the PHY is initialized as well.
+ */
+static int rk_hdptx_phy_init(struct phy *phy)
+{
+	struct rk_hdptx_phy *hdptx = phy_get_drvdata(phy);
+
+	return regulator_bulk_enable(ARRAY_SIZE(rk_hdptx_phy_supplies),
+				     hdptx->supplies);
+}
+
+static int rk_hdptx_phy_exit(struct phy *phy)
+{
+	struct rk_hdptx_phy *hdptx = phy_get_drvdata(phy);
+
+	return regulator_bulk_disable(ARRAY_SIZE(rk_hdptx_phy_supplies),
+				      hdptx->supplies);
+}
+
 static const struct phy_ops rk_hdptx_phy_ops = {
+	.init      = rk_hdptx_phy_init,
+	.exit      = rk_hdptx_phy_exit,
 	.power_on  = rk_hdptx_phy_power_on,
 	.power_off = rk_hdptx_phy_power_off,
 	.set_mode = rk_hdptx_phy_set_mode,
@@ -2480,6 +2509,7 @@ static int rk_hdptx_phy_runtime_suspend(struct device *dev)
 	struct rk_hdptx_phy *hdptx = dev_get_drvdata(dev);
 
 	clk_bulk_disable_unprepare(hdptx->nr_clks, hdptx->clks);
+	regulator_bulk_disable(ARRAY_SIZE(rk_hdptx_phy_supplies), hdptx->supplies);
 
 	return 0;
 }
@@ -2489,9 +2519,19 @@ static int rk_hdptx_phy_runtime_resume(struct device *dev)
 	struct rk_hdptx_phy *hdptx = dev_get_drvdata(dev);
 	int ret;
 
+	ret = regulator_bulk_enable(ARRAY_SIZE(rk_hdptx_phy_supplies),
+				    hdptx->supplies);
+	if (ret) {
+		dev_err(hdptx->dev, "Failed to enable supplies: %d\n", ret);
+		return ret;
+	}
+
 	ret = clk_bulk_prepare_enable(hdptx->nr_clks, hdptx->clks);
-	if (ret)
+	if (ret) {
 		dev_err(hdptx->dev, "Failed to enable clocks: %d\n", ret);
+		regulator_bulk_disable(ARRAY_SIZE(rk_hdptx_phy_supplies),
+				       hdptx->supplies);
+	}
 
 	return ret;
 }
@@ -2557,6 +2597,11 @@ static int rk_hdptx_phy_probe(struct platform_device *pdev)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to get resets\n");
 
+	ret = devm_regulator_bulk_get_const(dev, ARRAY_SIZE(rk_hdptx_phy_supplies),
+					    rk_hdptx_phy_supplies, &hdptx->supplies);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to get supplies\n");
+
 	hdptx->grf = syscon_regmap_lookup_by_phandle(dev->of_node,
 						     "rockchip,grf");
 	if (IS_ERR(hdptx->grf))

-- 
2.56.1

