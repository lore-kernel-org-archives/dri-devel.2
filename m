Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21C49606A684
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 06:45:50 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5851D10E323;
	Thu, 31 Dec 2026 06:45:49 +0000 (UTC)
X-Greylist: delayed 73302 seconds by postgrey-1.36 at gabe;
 Thu, 31 Dec 2026 06:45:42 UTC
Received: from bg1.exmail.qq.com (bg1.exmail.qq.com [114.132.65.219])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 268FF10E157
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 06:45:41 +0000 (UTC)
X-QQ-mid: zesmtpip4t1798699503t045198c1
X-QQ-Originating-IP: PBVS57U8pewdt73/2ckCVgxycuF8reBmNQyXcE6WGGQ=
Received: from [192.168.30.32] ( [localhost]) by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 31 Dec 2026 14:45:00 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 4524809507546982640
EX-QQ-RecipientCnt: 25
From: Xilin Wu <sophon@radxa.com>
Date: Thu, 31 Dec 2026 14:44:31 +0800
Subject: [PATCH v2 2/5] drm/bridge: simple-bridge: keep CH7218A powered for HPD
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-b4-ps786-dts-v2-2-c78590cc480e@radxa.com>
References: <20261231-b4-ps786-dts-v2-0-c78590cc480e@radxa.com>
In-Reply-To: <20261231-b4-ps786-dts-v2-0-c78590cc480e@radxa.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Songjun Li <lisongjun@radxa.com>, Stephen Chen <stephen@radxa.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=9336; i=sophon@radxa.com;
 h=from:subject:message-id; bh=Rgc2YCSRH0znM4MfZOJtaukElZI0F/09Y+BJ6xvPvnI=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNmmPx9ryNpGbhLbeWnf1oSLER1bFhhMiTz9TsUytlH0Q
 +3vS47+HaUsDGJcDLJiiiwK8Qxz2Stzrz0VK9WDmcPKBDKEgYtTACbi9J3hn9o+Y02FVb8kDySf
 y1bX5FmafSFUU0WygdHiQrb38XORbowMHVd0RG0igjzFUkVl1sxSttwhF7exW+T0/mBr/en82xU
 5AA==
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: NJUpruR5GkPls3cegVRLbL80DB4AvpmpIzR0BLnj5IzXHDKmQuKH0I45
 eujV4zAkDrOmBb896jL4PxEsL+eSeBZA0a+PfRibdi/mAYesYXI2OUyipHlHe64NEm6B0Am
 4Hpwcn9fAO2utjksc0nSXcuZPkgCq9lGVuPPVShBin093JfpxwpETKMXD1m7UTwCeHoGRox
 a/aBVJsC8jZYEaruJnj8jHTQEuy6HVTHkmp7kYe3RfP6uRqk3bokBP3zdx87ZssZY0gkQhm
 hittTSh6AiqZEK20UNFJZnuodyUqIs4GcPUtmnOes4FgTfiMksxdwiGPp8Mecvx6gEUI98l
 CVk05CPtr9kHoVdukeRSu55wfgPy2s+sUCnzESdNBVkVA0qmkgItPqkXNnmrR/eJHgnw5Qv
 LBIgd1tirCarSzdP0gQNn7TNqVRos5z0YmVJVDUhPNYJRwa6ImFsueZkEbZlCUF1uxIrJiL
 Mg8Pl2Rj4lFpIEd32wvmQgUp/CCTafIbV7lfyzdW3rL9uQLC45nLL+OuNrHtndMsRP64na5
 ohooeQJkxwreTdnFxhI93FRrHYQKBMT9z4THwFEs9ISwTL7piiCl4NCXZ0ebeyaNobvBIor
 9vmHt04YgrSY1PgnmecsjkjktRlroA06cKD+sTh5quX71Zr0VFf48iCQrrEs8FLXsZl7tz6
 aqVaJ7GaO/ZqoqVde+dZW6wBfCEo5pkqCT9GQ++TKzEA+YuJQS1LahvYByC4gNIIdtrzeNQ
 sJJ1ZUK11WA0HHBrta7Nls1TyCkWWvhKGaHKPig7fWq/TWshDb/5e6xcJy6QScCeM3xGEqQ
 TsZ8Iy1OlLGg/uMflntk8xRA3WQ4c19u3zhuoaFMpPVNQIk6s95dhkp0WZO/sRVbnJhJmPw
 Sp+Lm4yBFhQNjpoZUNHwWT4+00jACnZyRsCjR8fjjwqo9B39LMiXtntgGEL9Lj4nlu6yuUw
 4L7CiYY0WdsaRWiVFyAyhmzhHkvYXcRcNPIHgWWKGdfKVC6AV5dSnWEcXEC3GqLQiW8EiVO
 erIh7djf0p0nV/9MPYXigmvCm/+mU0Cjo+7kb54fLdHJq6iPhKb6GzBbRwY29N73z/Z1BmJ
 A==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-RECHKSPAM: 0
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The CH7218A needs power to signal HPD and respond to DisplayPort AUX
transactions. On the Radxa DragonStation 6, the display remains
disconnected when the bridge supply is first enabled at modeset time.
The source needs to detect the sink before it can select a mode.

Power the CH7218A before registering the bridge and keep it powered
while the output is blanked. Use the regular system sleep callbacks
so that GPIO expanders and regulator suppliers on an I2C bus are
still accessible when the bridge powers down and back up.

Link the display controller to the bridge so it suspends first and
resumes after the bridge. If power-up fails on resume, retry it on
the next atomic enable without taking a second regulator reference.

Fixes: f146c6086b79 ("drm/bridge: simple: add Chrontel CH7218A")
Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 drivers/gpu/drm/bridge/simple-bridge.c | 152 +++++++++++++++++++++++++++++++--
 1 file changed, 147 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/bridge/simple-bridge.c b/drivers/gpu/drm/bridge/simple-bridge.c
index a1a1d8c4c035..107a98803a06 100644
--- a/drivers/gpu/drm/bridge/simple-bridge.c
+++ b/drivers/gpu/drm/bridge/simple-bridge.c
@@ -11,11 +11,13 @@
 #include <linux/of.h>
 #include <linux/of_graph.h>
 #include <linux/platform_device.h>
+#include <linux/pm.h>
 #include <linux/regulator/consumer.h>
 
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_bridge.h>
 #include <drm/drm_crtc.h>
+#include <drm/drm_device.h>
 #include <drm/drm_edid.h>
 #include <drm/drm_print.h>
 #include <drm/drm_probe_helper.h>
@@ -23,6 +25,7 @@
 struct simple_bridge_info {
 	const struct drm_bridge_timings *timings;
 	unsigned int connector_type;
+	bool needs_power_for_hpd;
 };
 
 struct simple_bridge {
@@ -31,8 +34,12 @@ struct simple_bridge {
 
 	const struct simple_bridge_info *info;
 
+	struct device		*dev;
+	struct device_link	*link;
 	struct regulator	*vdd;
 	struct gpio_desc	*enable;
+	bool			hpd_vdd_enabled;
+	bool			hpd_powered;
 };
 
 static inline struct simple_bridge *
@@ -101,6 +108,16 @@ static const struct drm_connector_funcs simple_bridge_con_funcs = {
 	.atomic_destroy_state	= drm_atomic_helper_connector_destroy_state,
 };
 
+static void simple_bridge_detach(struct drm_bridge *bridge)
+{
+	struct simple_bridge *sbridge = drm_bridge_to_simple_bridge(bridge);
+
+	if (sbridge->link) {
+		device_link_del(sbridge->link);
+		sbridge->link = NULL;
+	}
+}
+
 static int simple_bridge_attach(struct drm_bridge *bridge,
 				struct drm_encoder *encoder,
 				enum drm_bridge_attach_flags flags)
@@ -108,10 +125,18 @@ static int simple_bridge_attach(struct drm_bridge *bridge,
 	struct simple_bridge *sbridge = drm_bridge_to_simple_bridge(bridge);
 	int ret;
 
+	/* Restore HPD before the display controller resumes sink detection. */
+	if (sbridge->info->needs_power_for_hpd) {
+		sbridge->link = device_link_add(bridge->dev->dev, sbridge->dev,
+						DL_FLAG_STATELESS);
+		if (!sbridge->link)
+			return -EINVAL;
+	}
+
 	ret = drm_bridge_attach(encoder, sbridge->bridge.next_bridge, bridge,
 				DRM_BRIDGE_ATTACH_NO_CONNECTOR);
 	if (ret < 0)
-		return ret;
+		goto err_detach;
 
 	if (flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR)
 		return 0;
@@ -124,12 +149,63 @@ static int simple_bridge_attach(struct drm_bridge *bridge,
 					  sbridge->bridge.next_bridge->ddc);
 	if (ret) {
 		DRM_ERROR("Failed to initialize connector\n");
-		return ret;
+		goto err_detach;
 	}
 
 	drm_connector_attach_encoder(&sbridge->connector, encoder);
 
 	return 0;
+
+err_detach:
+	simple_bridge_detach(bridge);
+	return ret;
+}
+
+static int simple_bridge_disable_vdd(struct simple_bridge *sbridge)
+{
+	int ret;
+
+	if (!sbridge->hpd_vdd_enabled)
+		return 0;
+
+	ret = regulator_disable(sbridge->vdd);
+	if (!ret)
+		sbridge->hpd_vdd_enabled = false;
+
+	return ret;
+}
+
+static int simple_bridge_power_on_for_hpd(struct simple_bridge *sbridge)
+{
+	int ret;
+
+	if (sbridge->hpd_powered)
+		return 0;
+
+	if (sbridge->vdd && !sbridge->hpd_vdd_enabled) {
+		ret = regulator_enable(sbridge->vdd);
+		if (ret)
+			return ret;
+
+		sbridge->hpd_vdd_enabled = true;
+	}
+
+	ret = gpiod_set_value_cansleep(sbridge->enable, 1);
+	if (ret) {
+		simple_bridge_disable_vdd(sbridge);
+		return ret;
+	}
+
+	sbridge->hpd_powered = true;
+	return 0;
+}
+
+static void simple_bridge_power_off(void *data)
+{
+	struct simple_bridge *sbridge = data;
+
+	gpiod_set_value_cansleep(sbridge->enable, 0);
+	simple_bridge_disable_vdd(sbridge);
 }
 
 static void simple_bridge_enable(struct drm_bridge *bridge,
@@ -138,6 +214,14 @@ static void simple_bridge_enable(struct drm_bridge *bridge,
 	struct simple_bridge *sbridge = drm_bridge_to_simple_bridge(bridge);
 	int ret;
 
+	if (sbridge->info->needs_power_for_hpd) {
+		/* Retry if the supply or the enable GPIO failed on resume. */
+		ret = simple_bridge_power_on_for_hpd(sbridge);
+		if (ret)
+			drm_err(bridge->dev, "Failed to power on bridge: %d\n", ret);
+		return;
+	}
+
 	if (sbridge->vdd) {
 		ret = regulator_enable(sbridge->vdd);
 		if (ret)
@@ -152,6 +236,9 @@ static void simple_bridge_disable(struct drm_bridge *bridge,
 {
 	struct simple_bridge *sbridge = drm_bridge_to_simple_bridge(bridge);
 
+	if (sbridge->info->needs_power_for_hpd)
+		return;
+
 	gpiod_set_value_cansleep(sbridge->enable, 0);
 
 	if (sbridge->vdd)
@@ -163,6 +250,7 @@ static const struct drm_bridge_funcs simple_bridge_bridge_funcs = {
 	.atomic_destroy_state = drm_atomic_helper_bridge_destroy_state,
 	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
 	.attach		= simple_bridge_attach,
+	.detach		= simple_bridge_detach,
 	.atomic_enable = simple_bridge_enable,
 	.atomic_disable = simple_bridge_disable,
 };
@@ -171,12 +259,14 @@ static int simple_bridge_probe(struct platform_device *pdev)
 {
 	struct simple_bridge *sbridge;
 	struct device_node *remote;
+	int ret;
 
 	sbridge = devm_drm_bridge_alloc(&pdev->dev, struct simple_bridge,
 					bridge, &simple_bridge_bridge_funcs);
 	if (IS_ERR(sbridge))
 		return PTR_ERR(sbridge);
 
+	sbridge->dev = &pdev->dev;
 	sbridge->info = of_device_get_match_data(&pdev->dev);
 
 	/* Get the next bridge in the pipeline. */
@@ -195,9 +285,11 @@ static int simple_bridge_probe(struct platform_device *pdev)
 	/* Get the regulator and GPIO resources. */
 	sbridge->vdd = devm_regulator_get_optional(&pdev->dev, "vdd");
 	if (IS_ERR(sbridge->vdd)) {
-		int ret = PTR_ERR(sbridge->vdd);
-		if (ret == -EPROBE_DEFER)
-			return -EPROBE_DEFER;
+		ret = PTR_ERR(sbridge->vdd);
+		if (ret == -EPROBE_DEFER ||
+		    (ret != -ENODEV && sbridge->info->needs_power_for_hpd))
+			return dev_err_probe(&pdev->dev, ret,
+					     "Unable to retrieve vdd regulator\n");
 		sbridge->vdd = NULL;
 		dev_dbg(&pdev->dev, "No vdd regulator found: %d\n", ret);
 	}
@@ -208,6 +300,21 @@ static int simple_bridge_probe(struct platform_device *pdev)
 		return dev_err_probe(&pdev->dev, PTR_ERR(sbridge->enable),
 				     "Unable to retrieve enable GPIO\n");
 
+	platform_set_drvdata(pdev, sbridge);
+
+	/* HPD must work before the first modeset and while the output is off. */
+	if (sbridge->info->needs_power_for_hpd) {
+		ret = devm_add_action_or_reset(&pdev->dev, simple_bridge_power_off,
+					       sbridge);
+		if (ret)
+			return ret;
+
+		ret = simple_bridge_power_on_for_hpd(sbridge);
+		if (ret)
+			return dev_err_probe(&pdev->dev, ret,
+					     "Failed to power on bridge\n");
+	}
+
 	/* Register the bridge. */
 	sbridge->bridge.of_node = pdev->dev.of_node;
 	sbridge->bridge.timings = sbridge->info->timings;
@@ -279,6 +386,7 @@ static const struct of_device_id simple_bridge_match[] = {
 		.compatible = "chrontel,ch7218a",
 		.data = &(const struct simple_bridge_info) {
 			.connector_type = DRM_MODE_CONNECTOR_HDMIA,
+			.needs_power_for_hpd = true,
 		},
 	}, {
 		.compatible = "mstar,tsumu88adt3-lf-1",
@@ -322,11 +430,45 @@ static const struct of_device_id simple_bridge_match[] = {
 };
 MODULE_DEVICE_TABLE(of, simple_bridge_match);
 
+static int simple_bridge_suspend(struct device *dev)
+{
+	struct simple_bridge *sbridge = dev_get_drvdata(dev);
+	int ret;
+
+	if (!sbridge->info->needs_power_for_hpd)
+		return 0;
+
+	ret = gpiod_set_value_cansleep(sbridge->enable, 0);
+	if (ret)
+		return ret;
+
+	sbridge->hpd_powered = false;
+	ret = simple_bridge_disable_vdd(sbridge);
+	if (ret)
+		simple_bridge_power_on_for_hpd(sbridge);
+
+	return ret;
+}
+
+static int simple_bridge_resume(struct device *dev)
+{
+	struct simple_bridge *sbridge = dev_get_drvdata(dev);
+
+	if (!sbridge->info->needs_power_for_hpd)
+		return 0;
+
+	return simple_bridge_power_on_for_hpd(sbridge);
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(simple_bridge_pm_ops, simple_bridge_suspend,
+			       simple_bridge_resume);
+
 static struct platform_driver simple_bridge_driver = {
 	.probe	= simple_bridge_probe,
 	.driver		= {
 		.name		= "simple-bridge",
 		.of_match_table	= simple_bridge_match,
+		.pm		= pm_sleep_ptr(&simple_bridge_pm_ops),
 	},
 };
 module_platform_driver(simple_bridge_driver);

-- 
2.56.1

