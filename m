Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34956606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:23:51 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8E01410E52D;
	Wed, 30 Dec 2026 10:23:50 +0000 (UTC)
Received: from bg5.exmail.qq.com (bg5.exmail.qq.com [43.154.155.102])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA62A10E1E2
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 10:23:46 +0000 (UTC)
X-QQ-mid: zesmtpip3t1798626193t343aff00
X-QQ-Originating-IP: i0LOM5HyPhgKT36fLGlq9plUDz6U+6sXe6SKgnzkjx0=
Received: from [192.168.30.32] ( [localhost]) by bizesmtp.qq.com (ESMTP) with 
 id ; Wed, 30 Dec 2026 18:23:11 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 14061390854402557062
EX-QQ-RecipientCnt: 25
From: Xilin Wu <sophon@radxa.com>
Date: Wed, 30 Dec 2026 18:22:55 +0800
Subject: [PATCH 2/5] drm/bridge: simple-bridge: keep CH7218A powered for
 HPD
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-b4-ps786-dts-v1-2-75d7b44a4204@radxa.com>
References: <20261230-b4-ps786-dts-v1-0-75d7b44a4204@radxa.com>
In-Reply-To: <20261230-b4-ps786-dts-v1-0-75d7b44a4204@radxa.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6576; i=sophon@radxa.com;
 h=from:subject:message-id; bh=Mtsf6s1a+HHZBOeijYUIrHE967PvkJ3D6srQlaOUGu8=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNkmt9t3shoL/224cHlFZ3T/v/o3Zm2b/ynOffUzInqJF
 fPWRdc0OkpZGMS4GGTFFFkU4hnmslfmXnsqVqoHM4eVCWQIAxenAEwk+j0jw7vA46E7LlSdmHk0
 1+BXut6Suya/Kl+knl4l7md+LdS92IWRYaeBWfGCjQzf+1n5HR8rKP4U8GyJZvopx/jUwGcHl/o
 ZZgA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: ODtB0FO9e+PvkoUdw4XhVPeDUyfuefXhxKLwbIENPDiFcauJqMtaSIf/
 RowwbHTUvFqZewcWbHmQ8jsLsAf5rWbTL4NK7xhha2xbw8TpzZtOIPXWB9NX7okl6v5uB2B
 eqex4GKh1ynJxQ8zHHG2pVVHkhYJJZz57EdBdJvjQPu2Oen4yQyzXnMT8pLSQ77bzOmwOzT
 z/z+m7vaTsI1FDlNZEU+NWGX2pfaFJpcQ4+92kWxrG5zlaDFuwpDz7SuAGW8ok7MF2gx+0W
 87MYOEtVQnmR/RdZ1Gz4S2b56sPZ8fxgbDcvYDfT0dbMownHe4MiKF5n1mgUWPAYSCEnjLo
 FtWDISusamP+5M5JGIDqZTBLe/367WR4inqkNG+44x+sz4mXGb1rWpbfCuiv+UlDwUqA2/o
 qywZxLoHxxBKZPyBmhNx0ht+F3Lz95w3E9reFbfDCyp3JtTf89GAsSZBsZ9lSHAYzc8Z8PO
 +ZSkcDdsiAW3D5fsWjzdeE4ej6BgA78pDGpjdvhz0Mf9qaQ15Be6d1h5dnflMeMdnUsOYc8
 WoZrRHFma6YkhvhdUrIeDS1wkDFYaWAVulczSV34PE0zmB88knlALBqzwkV6pWJJWjLjFVW
 uC2wpu5wCmqm7Ff2w1Nr7BJnC6XvzfpZD1ZSX/uTmHi5f6Bex676zhDngZk6PbmJJZbAOry
 AeZF3gx8JmbH1/i70XyK1QoRmzUasY2QsOfqSJbU28jfkp/7dSyu7qD88l7Hp220nFQfVTa
 iBpaNYCSv7mk4aJOkHHQ6L2hvXPeyw/+RhNaELvh4jgj1yTWjH8OpINPsA2IPn2BogxJup8
 EM6r+YB5vvX68E4dyVD8YJFxN59b3ZzRqA/mf7qrsMyRubrXC6SzMGx8xwqC4JkkX776JI4
 PTaEHOQzbaIDkkmu8lyPTCCWzmdiI+GvUwTaVAulGpXD68zO+HLMTuJjiUXebbvQYpQ7BbD
 JI7eiQhebgycOR0S4u4vrBsFxvN9Mw5k2nzPWnybk9fNXXv7tU4lMHuEdr1lg5IyWdhrygS
 wqznq11HjjGiax2+OZqr15U8Hw09TFupwEP2U/xA==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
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
when the display is blanked. Drop the supply in late suspend, after
the display controller has stopped using the bridge, and restore it
in early resume before the controller probes the sink.

Fixes: f146c6086b79 ("drm/bridge: simple: add Chrontel CH7218A")
Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 drivers/gpu/drm/bridge/simple-bridge.c | 114 ++++++++++++++++++++++++++++++++-
 1 file changed, 111 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/bridge/simple-bridge.c b/drivers/gpu/drm/bridge/simple-bridge.c
index a1a1d8c4c035..fcbf48ca7cc2 100644
--- a/drivers/gpu/drm/bridge/simple-bridge.c
+++ b/drivers/gpu/drm/bridge/simple-bridge.c
@@ -11,6 +11,7 @@
 #include <linux/of.h>
 #include <linux/of_graph.h>
 #include <linux/platform_device.h>
+#include <linux/pm.h>
 #include <linux/regulator/consumer.h>
 
 #include <drm/drm_atomic_helper.h>
@@ -23,6 +24,7 @@
 struct simple_bridge_info {
 	const struct drm_bridge_timings *timings;
 	unsigned int connector_type;
+	bool needs_power_for_hpd;
 };
 
 struct simple_bridge {
@@ -33,6 +35,7 @@ struct simple_bridge {
 
 	struct regulator	*vdd;
 	struct gpio_desc	*enable;
+	bool			hpd_vdd_enabled;
 };
 
 static inline struct simple_bridge *
@@ -138,6 +141,9 @@ static void simple_bridge_enable(struct drm_bridge *bridge,
 	struct simple_bridge *sbridge = drm_bridge_to_simple_bridge(bridge);
 	int ret;
 
+	if (sbridge->info->needs_power_for_hpd)
+		return;
+
 	if (sbridge->vdd) {
 		ret = regulator_enable(sbridge->vdd);
 		if (ret)
@@ -152,6 +158,9 @@ static void simple_bridge_disable(struct drm_bridge *bridge,
 {
 	struct simple_bridge *sbridge = drm_bridge_to_simple_bridge(bridge);
 
+	if (sbridge->info->needs_power_for_hpd)
+		return;
+
 	gpiod_set_value_cansleep(sbridge->enable, 0);
 
 	if (sbridge->vdd)
@@ -167,10 +176,52 @@ static const struct drm_bridge_funcs simple_bridge_bridge_funcs = {
 	.atomic_disable = simple_bridge_disable,
 };
 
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
+	if (sbridge->vdd && !sbridge->hpd_vdd_enabled) {
+		ret = regulator_enable(sbridge->vdd);
+		if (ret)
+			return ret;
+
+		sbridge->hpd_vdd_enabled = true;
+	}
+
+	ret = gpiod_set_value_cansleep(sbridge->enable, 1);
+	if (ret)
+		simple_bridge_disable_vdd(sbridge);
+
+	return ret;
+}
+
+static void simple_bridge_power_off(void *data)
+{
+	struct simple_bridge *sbridge = data;
+
+	gpiod_set_value_cansleep(sbridge->enable, 0);
+	simple_bridge_disable_vdd(sbridge);
+}
+
 static int simple_bridge_probe(struct platform_device *pdev)
 {
 	struct simple_bridge *sbridge;
 	struct device_node *remote;
+	int ret;
 
 	sbridge = devm_drm_bridge_alloc(&pdev->dev, struct simple_bridge,
 					bridge, &simple_bridge_bridge_funcs);
@@ -195,9 +246,11 @@ static int simple_bridge_probe(struct platform_device *pdev)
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
@@ -208,6 +261,21 @@ static int simple_bridge_probe(struct platform_device *pdev)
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
@@ -279,6 +347,7 @@ static const struct of_device_id simple_bridge_match[] = {
 		.compatible = "chrontel,ch7218a",
 		.data = &(const struct simple_bridge_info) {
 			.connector_type = DRM_MODE_CONNECTOR_HDMIA,
+			.needs_power_for_hpd = true,
 		},
 	}, {
 		.compatible = "mstar,tsumu88adt3-lf-1",
@@ -322,11 +391,50 @@ static const struct of_device_id simple_bridge_match[] = {
 };
 MODULE_DEVICE_TABLE(of, simple_bridge_match);
 
+static int simple_bridge_suspend_late(struct device *dev)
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
+	ret = simple_bridge_disable_vdd(sbridge);
+	if (ret)
+		gpiod_set_value_cansleep(sbridge->enable, 1);
+
+	return ret;
+}
+
+static int simple_bridge_resume_early(struct device *dev)
+{
+	struct simple_bridge *sbridge = dev_get_drvdata(dev);
+
+	if (!sbridge->info->needs_power_for_hpd)
+		return 0;
+
+	return simple_bridge_power_on_for_hpd(sbridge);
+}
+
+/*
+ * Keep the bridge powered until the display controller is quiesced, and
+ * restore power before it resumes HPD handling and AUX transfers.
+ */
+static const struct dev_pm_ops simple_bridge_pm_ops = {
+	LATE_SYSTEM_SLEEP_PM_OPS(simple_bridge_suspend_late,
+				 simple_bridge_resume_early)
+};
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

