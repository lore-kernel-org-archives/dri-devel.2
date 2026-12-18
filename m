Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81AC86087617
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S/19QOt2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DBCCF113AE7;
	Fri, 18 Dec 2026 23:12:49 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C1230113AC8;
 Fri, 18 Dec 2026 23:12:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 446D462490;
 Fri, 18 Dec 2026 23:12:33 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797635553;
 b=yXArr9vJmXaQFxxofLk2xIutUP+h3hO9h4m27FmGav3Dra338AyyVMs9nZK4dsX0w19R
 cNZsxz5x79BKWXjbHPT4YJpBVujiitl8PmVERKEeGlaDoq3sHPWb46x1V92l9lGw6+hG8
 +fT5yMMbwoxyN4lpfUSenNYX0zFnVfH4kaa0WF6ES4KzgGZM3oATWbqjCynZXsPXevJFY
 IUPUh+dxrJO7zHdFxMyXigiC0m+sxpZ55g03eoeIljPvxu5m54FqJos3swK2Afg7DnZsg
 JbSqWYlokXCLdvWvBgq7n+5vJJI3gFhtyxnn4vjqn8J9dLIe4+B26BAYG+GKtjfHIxA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797635553;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=9hz9SEAX3JGwXqCC+8IxhtS8k5/IOrxnRiYNGUuOuyE=;
 b=1V5e6uc6cdEdPYNhiNbFpKu5qdgUskRo7eVl3LoiSjvDksWCm/vwtKvURTFlWcoeiQe8
 8+YKWFEs/W1+X+ddJCvByLNtVlzIFtPqXOE++/DHAc/yxPNMVP9+9wL8mkeQm6IiWYVoh
 5esJsghxa11NTJc0qQkPjjSaxB7UVo8KIbE2qP2GQdeWA0asAPIv45+JDysNGMcUlIK/x
 yD1fuNLa+LZuIT9eTS4YDkcQdrPgCaOMtugaBkMoWJ0H6LtbnQRZ7fE3wz8PXhDGT1sJK
 /B1MfY0IKTF4Mwhdk+278QVJbtCA4URwupnpBxdjz7ortXE+odVvwxOyRn7RX56DF+w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id A379A1F000DC;
 Fri, 18 Dec 2026 23:12:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797635552;
 bh=9hz9SEAX3JGwXqCC+8IxhtS8k5/IOrxnRiYNGUuOuyE=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=S/19QOt2ymSE7BblX+moS9SlHcTm1Okz92iAr/tBr7YCKyk7uC9zWPCZlkiK4llyG
 O+0VPJhDBHS9QH5+MWSxFmXrZyU9wQSnXeXs66Dy3dw5Apf/2lJMPF+txZChWtBOHC
 m0Q+RQfyv6E7UEeTZrg+kPb6KG3KUMFdlfCvEzNQZFxaig3XmTtAoA6Gh8YJ83n8P7
 GxQMn3lwqNgXFg0chu5ihe3Mq3UY6kUJwOHHfLhfcoTsp7ln1X3GUh4W0s7PJ/wlvx
 OxaDE7WB08pTHYY6TOvEswEXUvnPnvG8CVFDYazYnLE/+895A0T9I+hmM/ZMsyVc7f
 xyZzmh6AgPNpg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 3051655566;
 Fri, 18 Dec 2026 23:12:17 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:11:39 +0200
Subject: [PATCH v16 13/70] clk: qcom: clk-cbf-8996: vote the CPU rail level
 of the fabric rate
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-cpr3-gfx-v16-13-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jordan Crouse <jordan@cosmicpenguin.net>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>, 
 Jon Hunter <jonathanh@nvidia.com>, 
 Romain Gantois <romain.gantois@bootlin.com>, 
 Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>, 
 Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Ulf Hansson <ulfh@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>, 
 Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, mfd@lists.linux.dev, 
 linux-clk@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4804;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ajRsRfmnqDX9mPgUV8veKpSZ4q9gtQQt1qsyfaiTCWA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb2qBDwee9wCC2uy00+64QLi8slvMf1g52cgV
 OwkNTvaKuaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9qgAKCRCLPIo+Aiko
 1T0+B/wJ/QwdSf3rw67CmLTkrkkVNi8e4VmBZVkN0XGM+EYIPNcwpS/qlTojRDEi6fwOS7qKsSe
 LqZUOpvFO1bLpHhhOOobyVIm+TOOxZ5bh+BNuI0rlzS7frPS9qe3xL+qwTP+flBMVXcXHTnqwuo
 KVHQV8McV6slpQp9871Fcj7JazfnOn62ABlmnC+8XJFChIqih2Fv9fSJDdzFR06yngywf/iLbez
 Hh9WExNAuPcY/JGONyp1dUqiRXoviJ5PVJJAboCs4MYNva5n7fLykk7cxRwl2Yw5lkYo4Mjj7k0
 uAf2E+xM+AwsAdJ6GPuUbzziBmW92EkmRwrkQaNJWsjo80je
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The CPU bus fabric runs from the CPU rail, but nothing tells the CPU CPR
which level the fabric rate needs, so the rail can drop below what the
fabric runs at.

When the CBF has a power domain, vote the level of the OPP of its rate at
probe and around every rate change: before going faster and after going
slower.

Not every part runs the fabric at the same rates: speed bins 1 and 2 of
MSM8996 stop at 1305.6 MHz, below the rate the PLL is started at. Filter
the OPP table with the speed bin fuse and cap the clock at its highest
rate. All MSM8996Pro speed bins share one table, which is not filtered.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/clk/qcom/clk-cbf-8996.c | 127 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 127 insertions(+)

diff --git a/drivers/clk/qcom/clk-cbf-8996.c b/drivers/clk/qcom/clk-cbf-8996.c
index 1bedd14aa3b0..3a4de1d8efdc 100644
--- a/drivers/clk/qcom/clk-cbf-8996.c
+++ b/drivers/clk/qcom/clk-cbf-8996.c
@@ -9,7 +9,10 @@
 #include <linux/interconnect-provider.h>
 #include <linux/of.h>
 #include <linux/module.h>
+#include <linux/nvmem-consumer.h>
 #include <linux/platform_device.h>
+#include <linux/pm_domain.h>
+#include <linux/pm_opp.h>
 #include <linux/regmap.h>
 
 #include <dt-bindings/interconnect/qcom,msm8996-cbf.h>
@@ -207,6 +210,126 @@ static struct clk_regmap *cbf_msm8996_clks[] = {
 	&cbf_mux.clkr,
 };
 
+struct cbf_msm8996_vote {
+	struct device *dev;
+	struct notifier_block nb;
+};
+
+/* A rate above the table keeps the highest level */
+static int cbf_msm8996_vote_rate(struct device *dev, unsigned long rate)
+{
+	struct dev_pm_opp *opp;
+	unsigned int pstate;
+
+	opp = dev_pm_opp_find_freq_ceil(dev, &rate);
+	if (IS_ERR(opp)) {
+		rate = ULONG_MAX;
+		opp = dev_pm_opp_find_freq_floor(dev, &rate);
+	}
+	if (IS_ERR(opp))
+		return PTR_ERR(opp);
+
+	pstate = dev_pm_opp_get_required_pstate(opp, 0);
+	dev_pm_opp_put(opp);
+
+	return dev_pm_genpd_set_performance_state(dev, pstate);
+}
+
+/* Raise the rail before going faster, lower it once slower */
+static int cbf_vote_notifier_cb(struct notifier_block *nb, unsigned long event,
+				void *data)
+{
+	struct cbf_msm8996_vote *vote = container_of(nb, struct cbf_msm8996_vote, nb);
+	struct clk_notifier_data *cnd = data;
+	unsigned long rate;
+
+	switch (event) {
+	case PRE_RATE_CHANGE:
+		if (cnd->new_rate <= cnd->old_rate)
+			return NOTIFY_DONE;
+		rate = cnd->new_rate;
+		break;
+	case POST_RATE_CHANGE:
+		if (cnd->new_rate >= cnd->old_rate)
+			return NOTIFY_DONE;
+		rate = cnd->new_rate;
+		break;
+	case ABORT_RATE_CHANGE:
+		if (cnd->new_rate <= cnd->old_rate)
+			return NOTIFY_DONE;
+		rate = cnd->old_rate;
+		break;
+	default:
+		return NOTIFY_DONE;
+	}
+
+	return notifier_from_errno(cbf_msm8996_vote_rate(vote->dev, rate));
+}
+
+static int cbf_msm8996_set_speed_bin(struct device *dev)
+{
+	u32 supported_hw, speedbin;
+	int ret;
+
+	/* All MSM8996Pro speed bins run the fabric at the same rates */
+	if (of_device_is_compatible(dev->of_node, "qcom,msm8996pro-cbf"))
+		return 0;
+
+	ret = nvmem_cell_read_variable_le_u32(dev, NULL, &speedbin);
+	if (ret == -ENOENT)
+		return 0;
+	if (ret)
+		return ret;
+
+	if (speedbin >= BITS_PER_TYPE(supported_hw))
+		return -EINVAL;
+
+	supported_hw = BIT(speedbin);
+
+	return devm_pm_opp_set_supported_hw(dev, &supported_hw, 1);
+}
+
+static int cbf_msm8996_vote_init(struct device *dev, struct clk *clk)
+{
+	struct cbf_msm8996_vote *vote;
+	struct dev_pm_opp *opp;
+	unsigned long max_rate = ULONG_MAX;
+	int ret;
+
+	if (!dev->pm_domain)
+		return 0;
+
+	ret = cbf_msm8996_set_speed_bin(dev);
+	if (ret)
+		return ret;
+
+	ret = devm_pm_opp_of_add_table(dev);
+	if (ret)
+		return ret;
+
+	opp = dev_pm_opp_find_freq_floor(dev, &max_rate);
+	if (IS_ERR(opp))
+		return PTR_ERR(opp);
+	dev_pm_opp_put(opp);
+
+	ret = clk_set_max_rate(clk, max_rate);
+	if (ret)
+		return ret;
+
+	ret = cbf_msm8996_vote_rate(dev, clk_get_rate(clk));
+	if (ret)
+		return ret;
+
+	vote = devm_kzalloc(dev, sizeof(*vote), GFP_KERNEL);
+	if (!vote)
+		return -ENOMEM;
+
+	vote->dev = dev;
+	vote->nb.notifier_call = cbf_vote_notifier_cb;
+
+	return devm_clk_notifier_register(dev, clk, &vote->nb);
+}
+
 static const struct regmap_config cbf_msm8996_regmap_config = {
 	.reg_bits		= 32,
 	.reg_stride		= 4,
@@ -324,6 +447,10 @@ static int qcom_msm8996_cbf_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	ret = cbf_msm8996_vote_init(dev, cbf_mux.clkr.hw.clk);
+	if (ret)
+		return ret;
+
 	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_simple_get, &cbf_mux.clkr.hw);
 	if (ret)
 		return ret;

-- 
2.47.3


