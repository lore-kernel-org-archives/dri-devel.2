Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08E5C606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 08:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=asaFXA7f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5FCEF10EA9A;
	Mon, 28 Dec 2026 08:25:47 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 033CB10ED0C
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 06:36:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Kz
 NTIY1RjuDwj9jxu8bxmZKYgVn19pjNB+Q3ej2trTo=; b=asaFXA7fxUEhlfYzjc
 pO40Zq4ezqpoTCBLMpS7PFIX6zXC4tBRfBEXN1azuhU3vEkltDIRwKD8HY6TZ72t
 UT/0jjqDv0FoXdPNbb78dz1O0+rxx/QfZb8lk0AwbP2g8fJ21p9lv+6C3qc5wad/
 4139j6bc69iIsSLMfm6/75a/w=
Received: from localhost.localdomain (unknown [])
 by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id
 _____wA3FRHQATJrxSJlRw--.7318S2; 
 Mon, 28 Dec 2026 14:29:36 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: lujianhua000@gmail.com
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH 2/4] drm/panel: novatek-nt36523: support the additional supply
 rails
Date: Mon, 28 Dec 2026 14:29:33 +0800
Message-ID: <20261228062933.1718-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <02-drm-panel-cover-20261228@163.com>
References: <02-drm-panel-cover-20261228@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wA3FRHQATJrxSJlRw--.7318S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZw48GF1fCF1UWr4fGw4kWFg_yoWrtw15pF
 4xXF9IyrZ5JFyIkrZrCFWIy3W5XF4xKa4fKrs7G3yrA3W5tFWUWr1kJFWrZF1Fyrn5JF1a
 yFWIyF18CF4DZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j2mhwUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xHb32syAdHqLAAA3x
X-Mailman-Approved-At: Mon, 28 Dec 2026 08:25:14 +0000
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: ShioUmiusi <i@seaslug.moe>

Panels in this family are not all powered from vddio alone. The vendor
dsi_panel_pwr_supply entries for the NT36523 describe four rails - vddio,
vdd, lab and ibb - enabled in that order, with a 20 ms settle after vddio
and after ibb. Enabling them in the wrong order, or leaving lab and ibb
unpowered, makes the panel stop answering DCS and the init sequence times
out with -110.

Add the three optional rails, enable them in the documented order, and tear
them down in reverse on disable and on a failed prepare. Existing DTs that
only describe vddio keep working: the new rails are optional.

Signed-off-by: ShioUmiusi <i@seaslug.moe>
---
 drivers/gpu/drm/panel/panel-novatek-nt36523.c | 83 ++++++++++++++++++-
 1 file changed, 81 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36523.c b/drivers/gpu/drm/panel/panel-novatek-nt36523.c
index 23a2ae0f1..4a168dd35 100644
--- a/drivers/gpu/drm/panel/panel-novatek-nt36523.c
+++ b/drivers/gpu/drm/panel/panel-novatek-nt36523.c
@@ -33,6 +33,9 @@ struct panel_info {
 	struct gpio_desc *reset_gpio;
 	struct backlight_device *backlight;
 	struct regulator *vddio;
+	struct regulator *vdd;
+	struct regulator *lab;
+	struct regulator *ibb;
 };
 
 struct panel_desc {
@@ -1006,22 +1009,66 @@ static int nt36523_prepare(struct drm_panel *panel)
 	struct panel_info *pinfo = to_panel_info(panel);
 	int ret;
 
+	/*
+	 * Power-up order and delays copied from the vendor dsi_panel_pwr_supply:
+	 * vddio (+20 ms), vdd, lab, ibb (+20 ms). The panel does not answer
+	 * DCS if the order is wrong; the symptom is the init sequence timing
+	 * out with -110.
+	 */
 	ret = regulator_enable(pinfo->vddio);
 	if (ret) {
 		dev_err(panel->dev, "failed to enable vddio regulator: %d\n", ret);
 		return ret;
 	}
+	msleep(20);
+
+	if (pinfo->vdd) {
+		ret = regulator_enable(pinfo->vdd);
+		if (ret) {
+			dev_err(panel->dev, "failed to enable vdd regulator: %d\n", ret);
+			goto err_vddio;
+		}
+	}
+
+	if (pinfo->lab) {
+		ret = regulator_enable(pinfo->lab);
+		if (ret) {
+			dev_err(panel->dev, "failed to enable lab regulator: %d\n", ret);
+			goto err_vdd;
+		}
+	}
+
+	if (pinfo->ibb) {
+		ret = regulator_enable(pinfo->ibb);
+		if (ret) {
+			dev_err(panel->dev, "failed to enable ibb regulator: %d\n", ret);
+			goto err_lab;
+		}
+		msleep(20);
+	}
 
 	nt36523_reset(pinfo);
 
 	ret = pinfo->desc->init_sequence(pinfo);
 	if (ret < 0) {
-		regulator_disable(pinfo->vddio);
 		dev_err(panel->dev, "failed to initialize panel: %d\n", ret);
-		return ret;
+		goto err_ibb;
 	}
 
 	return 0;
+
+err_ibb:
+	if (pinfo->ibb)
+		regulator_disable(pinfo->ibb);
+err_lab:
+	if (pinfo->lab)
+		regulator_disable(pinfo->lab);
+err_vdd:
+	if (pinfo->vdd)
+		regulator_disable(pinfo->vdd);
+err_vddio:
+	regulator_disable(pinfo->vddio);
+	return ret;
 }
 
 static int nt36523_disable(struct drm_panel *panel)
@@ -1051,6 +1098,14 @@ static int nt36523_unprepare(struct drm_panel *panel)
 	struct panel_info *pinfo = to_panel_info(panel);
 
 	gpiod_set_value_cansleep(pinfo->reset_gpio, 1);
+
+	/* Tear down in reverse order */
+	if (pinfo->ibb)
+		regulator_disable(pinfo->ibb);
+	if (pinfo->lab)
+		regulator_disable(pinfo->lab);
+	if (pinfo->vdd)
+		regulator_disable(pinfo->vdd);
 	regulator_disable(pinfo->vddio);
 
 	return 0;
@@ -1182,6 +1237,30 @@ static int nt36523_probe(struct mipi_dsi_device *dsi)
 	if (IS_ERR(pinfo->vddio))
 		return dev_err_probe(dev, PTR_ERR(pinfo->vddio), "failed to get vddio regulator\n");
 
+	/*
+	 * vdd / lab / ibb are entries 1..3 of the vendor dsi_panel_pwr_supply.
+	 * They are optional so that a DT which only describes vddio still
+	 * probes instead of failing outright.
+	 */
+	pinfo->vdd = devm_regulator_get_optional(dev, "vdd");
+	if (IS_ERR(pinfo->vdd)) {
+		if (PTR_ERR(pinfo->vdd) != -ENODEV)
+			return dev_err_probe(dev, PTR_ERR(pinfo->vdd), "failed to get vdd regulator\n");
+		pinfo->vdd = NULL;
+	}
+	pinfo->lab = devm_regulator_get_optional(dev, "lab");
+	if (IS_ERR(pinfo->lab)) {
+		if (PTR_ERR(pinfo->lab) != -ENODEV)
+			return dev_err_probe(dev, PTR_ERR(pinfo->lab), "failed to get lab regulator\n");
+		pinfo->lab = NULL;
+	}
+	pinfo->ibb = devm_regulator_get_optional(dev, "ibb");
+	if (IS_ERR(pinfo->ibb)) {
+		if (PTR_ERR(pinfo->ibb) != -ENODEV)
+			return dev_err_probe(dev, PTR_ERR(pinfo->ibb), "failed to get ibb regulator\n");
+		pinfo->ibb = NULL;
+	}
+
 	pinfo->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_HIGH);
 	if (IS_ERR(pinfo->reset_gpio))
 		return dev_err_probe(dev, PTR_ERR(pinfo->reset_gpio), "failed to get reset gpio\n");
-- 
2.43.0

