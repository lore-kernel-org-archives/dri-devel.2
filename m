Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2011606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 07:13:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JW4pgfZh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OHxmlxbv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2778E10F9BF;
	Tue, 15 Dec 2026 07:13:37 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 53F1410F896
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:13:21 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF3Gc2c3215926
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:13:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 y/cgxZXQycS4RA7T6hSxHOD6ynai7FeeGjyBzOb7Sco=; b=JW4pgfZh4gVwtVPU
 ez+7MGVxOYF7RVzcx++jJ3PWBRe1xJ+KLe/jbfuFSfDr1QzgOR7m/QpqErKcRsuU
 bLTor7tGVoClLFMFx59xoS7CHlFg7Mu8cme3XYcleAHpolawxgag1nmrZUu2sV8C
 FJI2UTyppqDVf+oxvlCm+S3AYYzXIp26SL/BfXB1fkSeke/1sZYGphctyxSy3igM
 SDrB7ismVpkkdZ9j1xfo4weK4kw+l4rwOoa1Uc3ukXRrz3l8n4ig1uh/U4/gg7Dd
 osJ/fpE0oN1DNEyBrpR6w5VU/3P/aMr6VszaDuwecHn2bahJHNnEafX7jDExoXey
 Z8Uw6g==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gsv1s-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:13:20 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b57ee0749fso444622a91.1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 23:13:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797318800; x=1797923600;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=y/cgxZXQycS4RA7T6hSxHOD6ynai7FeeGjyBzOb7Sco=;
 b=OHxmlxbvvDbktxllO14XKF6FKclh5CMa49qVZAANOAlCzAwcBtpe3FIeLrbhPPMV+1
 PagFskyZgvYJnJDKWp/YOmUGsg5nyO6EngkJo2CWEMhvoXdrrfe5MZjEXn1w9cNZMyCG
 x1qVOWKulK48BKvMnSHUNSikimw7mHA+05ULZm6O/6FKAqjldheOSEt1i2tLis3C3D+u
 pBgOGYt/wK2QlwFCpHL2pgXCAisDMPcW7toEoo9NOYb+2kaegJTX1cgAnCvX450YuIMc
 IWijNf/21SEfVCPHlOmkoSHGMhsBJDi+tSIz0AWO/sKdNRZsuQuQr5Md65jXXCyK8UNl
 UZFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797318800; x=1797923600;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=y/cgxZXQycS4RA7T6hSxHOD6ynai7FeeGjyBzOb7Sco=;
 b=aEJ5WwyDT1Smkzo1xz9RsCP3t6cnNJorTb1ePFJV5kFew/uWUELbxXQ26I4HsFOwUa
 BBr2I/yAq5h04j+8vOsktFQcv0bBwUp+sJYODeJnybSaVfXhgnI/78VHiJp8w+ZP5Cku
 bLnMIp2ce/8GLpzT7RrihmEbt9CPGcbwveSvT9j5qGErdOZf78C08esFhFGscZzmhr3x
 6bznkAukKpAAQ4kaXD6U0tUJKMH6a3eQrVQqXcBGVx3h4XH2lIHCz/zDL26oEoCp7th/
 5KRz7+cxFzPgIMVGJZ4xm0LHf8FdQ6lE34A5BCtTdBSlv4NlTlB8b6BjMaXWUGjLbWZX
 UJig==
X-Gm-Message-State: AB4q+uGy7f6fc7yIqfhnzCjSoAHIz5pgisefqWkYjhYs7p6dyshaPQKm
 WQU0wU4Mg1OzCGxgrUeVUc5GSr+bET4e5l5Mo0LZR8MgmbdFoi5VkU7MjGMNHlKnHw3tc0ZBs7z
 GEPPRNBMIslE/GQQodgKRsxhLU85GZOMoVBcdJlTQY9e4EK0VffcWVQBEGijuZeTL7BVGQ24=
X-Gm-Gg: AZFdTZfK7ySHm4vkNF6qIqI6sLVjyWGk8Ni+PAnQnnxRsQPbIQekk6ptgZh2IGaVcHA
 8J04NwylWGC5HvL8TrPzIlQzSgMW5Y0Mn4c+E+GAao5muvxlFM/wjpG9TVjiY9o6T8bVZMxz74Q
 i60MY1dLEJ1yK/f8zhwipO6nYqlWcabX3iqy9YI2G8vdJ36vM0kPOFETqZiFxSdynquHCQnSBRi
 +vfZzr9lGzXsEEyXNKsoAIZkmIwXOSqahwKN8FbMzfWJq6RDhOyMDkC6DzfXRKFghYVPM9AR/Xi
 pOMXFSnQC+cHROU0v6BrpQgCydVjPYqx/SwgB4V8ZGLhNBxjFg+zR5rGixzeqzh/FqAnq2QErZX
 vrDZrmuSMEdBRLVxy8rEqSCL08jSsFYOfWy1L5f80reYNz30+v3CSStxDvtwQiSJtIhU8pDTN3X
 Ao
X-Received: by 2002:a17:90b:5388:b0:3a8:a1f6:3b32 with SMTP id
 98e67ed59e1d1-3b8ea02cac5mr6564524a91.38.1797318799726; 
 Mon, 14 Dec 2026 23:13:19 -0800 (PST)
X-Received: by 2002:a17:90b:5388:b0:3a8:a1f6:3b32 with SMTP id
 98e67ed59e1d1-3b8ea02cac5mr6564485a91.38.1797318798978; 
 Mon, 14 Dec 2026 23:13:18 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934dbbe5esm1995588a91.16.2026.12.14.23.13.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 23:13:18 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:42:44 +0530
Subject: [PATCH v3 2/4] drm/bridge: Add a driver for the Parade PS195
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-mahua-hdmi-v3-2-be6111fdcc8e@oss.qualcomm.com>
References: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
In-Reply-To: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
To: Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 Nabige Aala <nabige.aala@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797318777; l=8574;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=L36W6aeeC5mAtsDXsxNxRNQQvSB1drMInXZs7QGFBCQ=;
 b=m4Fgh+7dPQXVDXdNCOOO9LJMG/mVkGE4Z0LjxiroPGmSJZcqorK1Nv/zixZFUysiD9K8n1v6h
 7gE4ucc52iXA0WYngpn8koFlChDgzm0ZRe4XHpL1tuET44kWQ+p8Rqr
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX8j05Ls5EyV2P
 vcQAiENDkoTwt90M2ONU+izbDDOd2a9rMSvCjSb8S7BaNb0RlcvCElU24bC+0HKdFDoZEWmmJPh
 3CPtMJAaMlCFUJf0Bv0YDd17MzbajWA=
X-Proofpoint-ORIG-GUID: 7BE7rE3e89cSEiZn5I9pdfKIyTR_nPLo
X-Proofpoint-GUID: 7BE7rE3e89cSEiZn5I9pdfKIyTR_nPLo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX/6hnBqEGWbXa
 QgZYobPsVs38QJDZ3PwzlSCVF5X2TF+sbcD5/0QzZATdvpGid6Jl9BnjBlt7tpWIuwddmZ0r+Mt
 e+kEKYaTD72B1MdTV1AUnRFcZDHF2oS/6iSC9BfTGgSz2bhaBghkLGcgFeYFTYbi0PpjEIVwRlN
 GWGBv+S9TbbTm0A14M5SxF+vJ/lMf6YPE0NsZKGDH2RdMgVx015SLzP/c0IO1sknQFBS5rilZgp
 ZsWare6fuLqlukk527f3fzoc88Vd2x7K7GhXoqoq9NjHnjNRurh/PocfiGRc2Gzu6/4SJ97qVIY
 rNVM3oXQsgy8Nan8hRBeMrh3RJiIoXkSrQAylVnog7+TVEU4kZODWK5ol7jItJH/ReGKtF6rLkb
 Ma50DkmVuInqzuqef3+uWfuFlCZDQkd5eh521y5rI+/u+Dz+6gKe2pb6YUGNHcYvvw/597xn3li
 YS71Lt+9hg30phNUetg==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b20e890 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=e5mUnYsNAAAA:8 a=cm27Pg_UAAAA:8 a=_PMkZo2J1_9kd9osg98A:9
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150028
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

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

The Parade PS195 is a DisplayPort to HDMI converter that runs firmware
from external SPI flash. Add an I2C bridge driver to sequence its power
supplies and optional reset GPIO.

Keep the bridge powered for AUX and HPD handling between modesets. Use
late suspend and early resume to order power transitions around the
display controller.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 MAINTAINERS                           |   1 +
 drivers/gpu/drm/bridge/Kconfig        |  10 ++
 drivers/gpu/drm/bridge/Makefile       |   1 +
 drivers/gpu/drm/bridge/parade-ps195.c | 204 ++++++++++++++++++++++++++++++++++
 4 files changed, 216 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 150ba2a70fe6..71ef05a690df 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -8769,6 +8769,7 @@ M:	Mahadevan P <mahadevan.p@oss.qualcomm.com>
 L:	dri-devel@lists.freedesktop.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/display/bridge/parade,ps195.yaml
+F:	drivers/gpu/drm/bridge/parade-ps195.c
 
 DRM DRIVER FOR PARADE PS8640 BRIDGE CHIP
 R:	Douglas Anderson <dianders@chromium.org>
diff --git a/drivers/gpu/drm/bridge/Kconfig b/drivers/gpu/drm/bridge/Kconfig
index 43f4e0cc9bd2..7df3eef264bb 100644
--- a/drivers/gpu/drm/bridge/Kconfig
+++ b/drivers/gpu/drm/bridge/Kconfig
@@ -273,6 +273,16 @@ config DRM_OF_DISPLAY_MODE_BRIDGE
 	  It exists for compatibility with legacy display mode parsing, in order
 	  to conform to the panel-bridge framework.
 
+config DRM_PARADE_PS195
+	tristate "Parade PS195 DisplayPort to HDMI converter"
+	depends on OF && I2C && REGULATOR
+	select DRM_KMS_HELPER
+	help
+	  Enable support for the Parade PS195 DisplayPort to HDMI converter.
+	  Its firmware handles the display protocol; this driver controls
+	  the power supplies and reset input.
+	  When built as a module, the module is called parade-ps195.
+
 config DRM_PARADE_PS8622
 	tristate "Parade eDP/LVDS bridge"
 	depends on OF
diff --git a/drivers/gpu/drm/bridge/Makefile b/drivers/gpu/drm/bridge/Makefile
index 15cc821d85b7..425722c7becb 100644
--- a/drivers/gpu/drm/bridge/Makefile
+++ b/drivers/gpu/drm/bridge/Makefile
@@ -23,6 +23,7 @@ obj-$(CONFIG_DRM_MEGACHIPS_STDPXXXX_GE_B850V3_FW) += megachips-stdpxxxx-ge-b850v
 obj-$(CONFIG_DRM_MICROCHIP_LVDS_SERIALIZER) += microchip-lvds.o
 obj-$(CONFIG_DRM_NXP_PTN3460) += nxp-ptn3460.o
 obj-$(CONFIG_DRM_OF_DISPLAY_MODE_BRIDGE) += of-display-mode-bridge.o
+obj-$(CONFIG_DRM_PARADE_PS195) += parade-ps195.o
 obj-$(CONFIG_DRM_PARADE_PS8622) += parade-ps8622.o
 obj-$(CONFIG_DRM_PARADE_PS8640) += parade-ps8640.o
 obj-$(CONFIG_DRM_SAMSUNG_DSIM) += samsung-dsim.o
diff --git a/drivers/gpu/drm/bridge/parade-ps195.c b/drivers/gpu/drm/bridge/parade-ps195.c
new file mode 100644
index 000000000000..6f92681497be
--- /dev/null
+++ b/drivers/gpu/drm/bridge/parade-ps195.c
@@ -0,0 +1,204 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Parade PS195 DisplayPort to HDMI protocol converter
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/delay.h>
+#include <linux/gpio/consumer.h>
+#include <linux/i2c.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/pm.h>
+#include <linux/regulator/consumer.h>
+
+#include <drm/drm_atomic_state_helper.h>
+#include <drm/drm_bridge.h>
+
+/* Enable the supplies in this order and disable them in reverse. */
+static const char * const ps195_supply_names[] = {
+	"vdd09",
+	"vdd12",
+	"vdd33",
+};
+
+struct ps195 {
+	struct drm_bridge bridge;
+	struct device *dev;
+	struct regulator_bulk_data supplies[ARRAY_SIZE(ps195_supply_names)];
+	struct gpio_desc *reset_gpio;
+	bool powered;
+};
+
+static void ps195_disable_supplies(struct ps195 *ps195, unsigned int count)
+{
+	int ret;
+
+	while (count) {
+		count--;
+		ret = regulator_disable(ps195->supplies[count].consumer);
+		if (ret)
+			dev_err(ps195->dev, "Failed to disable %s: %d\n",
+				ps195->supplies[count].supply, ret);
+
+		/* Allow discharge before disabling the next rail. */
+		if (count)
+			usleep_range(1000, 2000);
+	}
+}
+
+static void ps195_power_off(struct ps195 *ps195)
+{
+	if (!ps195->powered)
+		return;
+
+	gpiod_set_value_cansleep(ps195->reset_gpio, 1);
+	ps195_disable_supplies(ps195, ARRAY_SIZE(ps195->supplies));
+	ps195->powered = false;
+}
+
+static int ps195_power_on(struct ps195 *ps195)
+{
+	unsigned int i;
+	int ret;
+
+	if (ps195->powered)
+		return 0;
+
+	gpiod_set_value_cansleep(ps195->reset_gpio, 1);
+	for (i = 0; i < ARRAY_SIZE(ps195->supplies); i++) {
+		ret = regulator_enable(ps195->supplies[i].consumer);
+		if (ret) {
+			dev_err(ps195->dev, "Failed to enable %s: %d\n",
+				ps195->supplies[i].supply, ret);
+			goto err_disable;
+		}
+
+		/* Allow the rail to settle before continuing. */
+		usleep_range(2000, 3000);
+	}
+
+	gpiod_set_value_cansleep(ps195->reset_gpio, 0);
+	ps195->powered = true;
+
+	return 0;
+
+err_disable:
+	ps195_disable_supplies(ps195, i);
+	return ret;
+}
+
+static void ps195_power_off_action(void *data)
+{
+	ps195_power_off(data);
+}
+
+static int ps195_suspend(struct device *dev)
+{
+	ps195_power_off(i2c_get_clientdata(to_i2c_client(dev)));
+	return 0;
+}
+
+static int ps195_resume(struct device *dev)
+{
+	return ps195_power_on(i2c_get_clientdata(to_i2c_client(dev)));
+}
+
+static const struct dev_pm_ops ps195_pm_ops = {
+	/* Keep AUX and HPD available until the display controller suspends. */
+	LATE_SYSTEM_SLEEP_PM_OPS(ps195_suspend, ps195_resume)
+};
+
+static int ps195_bridge_attach(struct drm_bridge *bridge,
+			       struct drm_encoder *encoder,
+			       enum drm_bridge_attach_flags flags)
+{
+	return drm_bridge_attach(encoder, bridge->next_bridge, bridge, flags);
+}
+
+static const struct drm_bridge_funcs ps195_bridge_funcs = {
+	.atomic_create_state = drm_atomic_helper_bridge_create_state,
+	.atomic_destroy_state = drm_atomic_helper_bridge_destroy_state,
+	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
+	.attach = ps195_bridge_attach,
+};
+
+static int ps195_probe(struct i2c_client *client)
+{
+	struct device *dev = &client->dev;
+	struct ps195 *ps195;
+	unsigned int i;
+	int ret;
+
+	ps195 = devm_drm_bridge_alloc(dev, struct ps195, bridge,
+				      &ps195_bridge_funcs);
+	if (IS_ERR(ps195))
+		return PTR_ERR(ps195);
+
+	ps195->dev = dev;
+	i2c_set_clientdata(client, ps195);
+
+	ps195->bridge.next_bridge = of_drm_get_bridge_by_endpoint(dev->of_node, 1, -1);
+	if (IS_ERR(ps195->bridge.next_bridge))
+		return dev_err_probe(dev, PTR_ERR(ps195->bridge.next_bridge),
+				     "Failed to get output bridge\n");
+
+	for (i = 0; i < ARRAY_SIZE(ps195->supplies); i++)
+		ps195->supplies[i].supply = ps195_supply_names[i];
+
+	ret = devm_regulator_bulk_get(dev, ARRAY_SIZE(ps195->supplies),
+				      ps195->supplies);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to get supplies\n");
+
+	ps195->reset_gpio = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_HIGH);
+	if (IS_ERR(ps195->reset_gpio))
+		return dev_err_probe(dev, PTR_ERR(ps195->reset_gpio),
+				     "Failed to get reset GPIO\n");
+
+	/*
+	 * Firmware drives DP HPD and services AUX, including EDID reads,
+	 * before a modeset. Keep the bridge powered while the system is
+	 * awake, including when no monitor is connected.
+	 */
+	ret = ps195_power_on(ps195);
+	if (ret)
+		return ret;
+
+	ret = devm_add_action_or_reset(dev, ps195_power_off_action, ps195);
+	if (ret)
+		return ret;
+
+	ps195->bridge.of_node = dev->of_node;
+	ps195->bridge.type = DRM_MODE_CONNECTOR_HDMIA;
+
+	return devm_drm_bridge_add(dev, &ps195->bridge);
+}
+
+static const struct of_device_id ps195_of_match[] = {
+	{ .compatible = "parade,ps195" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, ps195_of_match);
+
+static const struct i2c_device_id ps195_i2c_ids[] = {
+	{ "ps195" },
+	{ }
+};
+MODULE_DEVICE_TABLE(i2c, ps195_i2c_ids);
+
+static struct i2c_driver ps195_driver = {
+	.probe = ps195_probe,
+	.driver = {
+		.name = "parade-ps195",
+		.of_match_table = ps195_of_match,
+		.pm = pm_sleep_ptr(&ps195_pm_ops),
+	},
+	.id_table = ps195_i2c_ids,
+};
+module_i2c_driver(ps195_driver);
+
+MODULE_AUTHOR("Mahadevan P <mahadevan.p@oss.qualcomm.com>");
+MODULE_DESCRIPTION("Parade PS195 DisplayPort to HDMI bridge driver");
+MODULE_LICENSE("GPL");

-- 
2.34.1

