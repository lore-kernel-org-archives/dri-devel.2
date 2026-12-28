Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBEFA606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:21:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=W5uhphBd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 28F1910F4AC;
	Tue, 29 Dec 2026 10:21:17 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D7DD10E730
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 16:13:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=vz
 dVWGpz5GCJAWJv7W+qPHXPSouBrvw/a5m+9c5ivaM=; b=W5uhphBdhtS9DRAH9O
 T2RNZnlW0EyK6N4PcpmaPkFP25vUBo63ReSfmcQx6IQAUQoqx/GZzHtumHq8BKH5
 wDFS64SkmxkljYuXzIrzhYCRx+XhVPT+VqCWK4tdtIRArxQ0PMGKIBki8WMuIl2i
 G/8difVG9zvE3GwRSs39VUg0M=
Received: from localhost.localdomain (unknown [])
 by gzsmtp2 (Coremail) with SMTP id PSgvCgDn7ySXijJrUsSENg--.20901S2;
 Tue, 29 Dec 2026 00:13:12 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: lujianhua000@gmail.com
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v2 1/1] drm: panel-novatek-nt36523: keep initialized power
 rails
Date: Tue, 29 Dec 2026 00:13:10 +0800
Message-ID: <20261228161311.31474-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-v2-02-drm-panel-cover-20261228@163.com>
References: <river-v2-02-drm-panel-cover-20261228@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PSgvCgDn7ySXijJrUsSENg--.20901S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZr1DWFW5WF43ZF1fWFy5CFg_yoWrZrWfpF
 4xGr9IyrZ7XFyFkrZrCFsFv3W5Za1xtFy3KFs3G3yrA3WavFWUXw1kJF45ZF4Fyr4kJFsI
 yF4xtF18Ca1qvFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uduc_UUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xgwNGsyipgeEQAA3z
X-Mailman-Approved-At: Tue, 29 Dec 2026 10:20:10 +0000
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

Signed-off-by: River Zhou <riverzhou2000@163.com>

---
 drivers/gpu/drm/panel/panel-novatek-nt36523.c | 89 +++++++++++++------
 1 file changed, 60 insertions(+), 29 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36523.c b/drivers/gpu/drm/panel/panel-novatek-nt36523.c
index 01e7bd278..4037b8f11 100644
--- a/drivers/gpu/drm/panel/panel-novatek-nt36523.c
+++ b/drivers/gpu/drm/panel/panel-novatek-nt36523.c
@@ -36,6 +36,8 @@ struct panel_info {
 	struct regulator *vdd;
 	struct regulator *lab;
 	struct regulator *ibb;
+	/* Set after the first successful panel init. */
+	bool rails_kept;
 };
 
 struct panel_desc {
@@ -1007,44 +1009,66 @@ static void nt36523_reset(struct panel_info *pinfo)
 static int nt36523_prepare(struct drm_panel *panel)
 {
 	struct panel_info *pinfo = to_panel_info(panel);
+	bool keep_rails = pinfo->rails_kept;
 	int ret;
 
 	/*
-	 * Power-up order and delays copied from the vendor dsi_panel_pwr_supply:
-	 * vddio (+20 ms), vdd, lab, ibb (+20 ms). The panel does not answer
-	 * DCS if the order is wrong; the symptom is the init sequence timing
-	 * out with -110.
+	 * s2idle resume bug on Y700 (2026-12-24): the vendor power-up order
+	 * enables lab/ibb successfully at boot, but after nt36523_unprepare()
+	 * disables them, regulator_enable(ibb) times out on resume
+	 * ("ibb: Enabled check timed out") because PM8150L's IBB never
+	 * reports VREG_OK again through this driver.  The panel then never
+	 * gets its reset/init sequence and the screen stays black (backlight
+	 * is independent).  Disabling the rails (r4) instead garbles the
+	 * display, so LAB/IBB are definitely required.
+	 *
+	 * Keep the exact boot configuration: once the panel has initialized
+	 * once with all rails at their original (unchanged) voltages, retain
+	 * those rails across unprepare and do not re-enable them on resume.
+	 * This changes no voltage/current setting and no register sequence.
+	 * Only the first successful prepare ever touches the regulators.
 	 */
-	ret = regulator_enable(pinfo->vddio);
-	if (ret) {
-		dev_err(panel->dev, "failed to enable vddio regulator: %d\n", ret);
-		return ret;
-	}
-	msleep(20);
-
-	if (pinfo->vdd) {
-		ret = regulator_enable(pinfo->vdd);
+	if (keep_rails) {
+		dev_info(panel->dev,
+			 "reusing retained panel power rails across unprepare\n");
+	} else {
+		/*
+		 * Power-up order and delays copied from the vendor dsi_panel_pwr_supply:
+		 * vddio (+20 ms), vdd, lab, ibb (+20 ms). The panel does not answer
+		 * DCS if the order is wrong; the symptom is the init sequence timing
+		 * out with -110.
+		 */
+		ret = regulator_enable(pinfo->vddio);
 		if (ret) {
-			dev_err(panel->dev, "failed to enable vdd regulator: %d\n", ret);
-			goto err_vddio;
+			dev_err(panel->dev, "failed to enable vddio regulator: %d\n", ret);
+			return ret;
 		}
-	}
+		msleep(20);
 
-	if (pinfo->lab) {
-		ret = regulator_enable(pinfo->lab);
-		if (ret) {
-			dev_err(panel->dev, "failed to enable lab regulator: %d\n", ret);
-			goto err_vdd;
+		if (pinfo->vdd) {
+			ret = regulator_enable(pinfo->vdd);
+			if (ret) {
+				dev_err(panel->dev, "failed to enable vdd regulator: %d\n", ret);
+				goto err_vddio;
+			}
 		}
-	}
 
-	if (pinfo->ibb) {
-		ret = regulator_enable(pinfo->ibb);
-		if (ret) {
-			dev_err(panel->dev, "failed to enable ibb regulator: %d\n", ret);
-			goto err_lab;
+		if (pinfo->lab) {
+			ret = regulator_enable(pinfo->lab);
+			if (ret) {
+				dev_err(panel->dev, "failed to enable lab regulator: %d\n", ret);
+				goto err_vdd;
+			}
+		}
+
+		if (pinfo->ibb) {
+			ret = regulator_enable(pinfo->ibb);
+			if (ret) {
+				dev_err(panel->dev, "failed to enable ibb regulator: %d\n", ret);
+				goto err_lab;
+			}
+			msleep(20);
 		}
-		msleep(20);
 	}
 
 	nt36523_reset(pinfo);
@@ -1052,9 +1076,14 @@ static int nt36523_prepare(struct drm_panel *panel)
 	ret = pinfo->desc->init_sequence(pinfo);
 	if (ret < 0) {
 		dev_err(panel->dev, "failed to initialize panel: %d\n", ret);
+		if (keep_rails)
+			return ret;
 		goto err_ibb;
 	}
 
+	if (!keep_rails)
+		pinfo->rails_kept = true;
+
 	return 0;
 
 err_ibb:
@@ -1099,7 +1128,9 @@ static int nt36523_unprepare(struct drm_panel *panel)
 
 	gpiod_set_value_cansleep(pinfo->reset_gpio, 1);
 
-	/* Tear down in reverse order */
+	/* Tear down in reverse order only before the first successful init. */
+	if (pinfo->rails_kept)
+		return 0;
 	if (pinfo->ibb)
 		regulator_disable(pinfo->ibb);
 	if (pinfo->lab)
-- 
2.43.0

