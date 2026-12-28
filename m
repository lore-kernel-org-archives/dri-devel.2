Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E37EA606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 08:26:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bZGpJn1+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 49F5010ED4F;
	Mon, 28 Dec 2026 08:26:12 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1128C10ED0E;
 Mon, 28 Dec 2026 06:29:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=KU
 ftWlV79dMBqXnAob2g/ziC4WjxscRz3+ny3+Q2TOw=; b=bZGpJn1+xr91cBlNPo
 byLwY9ZGv/sFIT29xv85J/u8DIoMhXTIs5vXdbGQmFRvetHbvT46nz92u0SJFIP4
 S7cH4pQQXVNmGEFQGzIO2KP4mW2UL4O/HInQqhIUBjOkcEiVbquDr7s4/mN2KsbT
 aHOyrANPrVQH4v8ArLadln8ls=
Received: from localhost.localdomain (unknown [])
 by gzsmtp5 (Coremail) with SMTP id QCgvCgAniaCMATJrY0hnOQ--.52210S6;
 Mon, 28 Dec 2026 14:28:33 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: maarten.lankhorst@linux.intel.com
Cc: mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com,
 simona@ffwll.ch, robin.clark@oss.qualcomm.com, lumag@kernel.org,
 abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
 marijn.suijten@somainline.org, arpith99@gmail.com,
 hverkuil+cisco@kernel.org, gregkh@linuxfoundation.org,
 sakari.ailus@linux.intel.com, j@metarealtyinc.ca, i@seaslug.moe,
 arpit.saini@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH 4/13] drm/msm/dsi: start video mode after the panel has been
 initialised
Date: Mon, 28 Dec 2026 14:28:16 +0800
Message-ID: <20261228062827.1604-4-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <01-drm-msm-cover-20261228@163.com>
References: <01-drm-msm-cover-20261228@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: QCgvCgAniaCMATJrY0hnOQ--.52210S6
X-Coremail-Antispam: 1Uf129KBjvJXoWxWF4fuF17ZF1rJr4xWF47twb_yoW5tFWxpr
 WYg34YyrWkZFy2va9rAa1UAr15AFZagayrG3ykKw1fZw12va4UWrn7uFy3Kr90yFy8JF1Y
 qan2yF1UurW8AFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jv5l8UUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xLLz2syAZLgIgAA31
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

The DSI bridge starts video mode in atomic_pre_enable(), which runs before
drm_panel_prepare(). Panels that ask for qcom,mdss-dsi-lp11-init - and the
Novatek NT36523 in the Lenovo Y700 does - need the data lanes to stay in
LP-11 while they are reset and while their init sequence is clocked out in
LP mode. Starting the video stream first puts the lanes in high speed before
the panel is ready, and the panel never answers.

Move the host enable into atomic_enable(), which runs after the panel's
prepare(). pre_enable keeps doing the power-on and PHY setup only.

Signed-off-by: ShioUmiusi <i@seaslug.moe>
---
 drivers/gpu/drm/msm/dsi/dsi_manager.c | 47 +++++++++++++++++++--------
 1 file changed, 34 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/dsi_manager.c b/drivers/gpu/drm/msm/dsi/dsi_manager.c
index 199cbfb67..1e59c6b32 100644
--- a/drivers/gpu/drm/msm/dsi/dsi_manager.c
+++ b/drivers/gpu/drm/msm/dsi/dsi_manager.c
@@ -280,8 +280,6 @@ static void dsi_mgr_bridge_pre_enable(struct drm_bridge *bridge,
 {
 	int id = dsi_mgr_bridge_get_id(bridge);
 	struct msm_dsi *msm_dsi = dsi_mgr_get_dsi(id);
-	struct msm_dsi *msm_dsi1 = dsi_mgr_get_dsi(DSI_1);
-	struct mipi_dsi_host *host = msm_dsi->host;
 	bool is_bonded_dsi = IS_BONDED_DSI();
 	int ret;
 
@@ -297,26 +295,48 @@ static void dsi_mgr_bridge_pre_enable(struct drm_bridge *bridge,
 		return;
 	}
 
+	/*
+	 * Video mode is deliberately not started here.
+	 *
+	 * pre_enable runs before drm_panel_prepare(), which is where the panel
+	 * is reset and where its init sequence is sent. The vendor DT declares
+	 * qcom,mdss-dsi-lp11-init and
+	 * qcom,mdss-dsi-on-command-state = "dsi_lp_mode": the data lanes have
+	 * to stay idle in LP-11 while that happens.
+	 *
+	 * There is no per-phase LP-11 hold in this driver, and the only way to
+	 * keep the lanes out of high speed is to leave DSI_CTRL_VID_MODE_EN
+	 * clear. Video mode is therefore started in atomic_enable(), after the
+	 * panel is ready.
+	 */
+}
+
+static void dsi_mgr_bridge_enable(struct drm_bridge *bridge,
+				  struct drm_atomic_commit *commit)
+{
+	int id = dsi_mgr_bridge_get_id(bridge);
+	struct msm_dsi *msm_dsi = dsi_mgr_get_dsi(id);
+	struct msm_dsi *msm_dsi1 = dsi_mgr_get_dsi(DSI_1);
+	struct mipi_dsi_host *host = msm_dsi->host;
+	bool is_bonded_dsi = IS_BONDED_DSI();
+	int ret;
+
+	DBG("id=%d", id);
+
+	if (is_bonded_dsi && !IS_MASTER_DSI_LINK(id))
+		return;
+
 	ret = msm_dsi_host_enable(host);
 	if (ret) {
 		pr_err("%s: enable host %d failed, %d\n", __func__, id, ret);
-		goto host_en_fail;
+		return;
 	}
 
 	if (is_bonded_dsi && msm_dsi1) {
 		ret = msm_dsi_host_enable(msm_dsi1->host);
-		if (ret) {
+		if (ret)
 			pr_err("%s: enable host1 failed, %d\n", __func__, ret);
-			goto host1_en_fail;
-		}
 	}
-
-	return;
-
-host1_en_fail:
-	msm_dsi_host_disable(host);
-host_en_fail:
-	dsi_mgr_bridge_power_off(bridge);
 }
 
 void msm_dsi_manager_tpg_enable(void)
@@ -452,6 +472,7 @@ static const struct drm_bridge_funcs dsi_mgr_bridge_funcs = {
 	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
 	.attach = dsi_mgr_bridge_attach,
 	.atomic_pre_enable = dsi_mgr_bridge_pre_enable,
+	.atomic_enable = dsi_mgr_bridge_enable,
 	.atomic_post_disable = dsi_mgr_bridge_post_disable,
 	.mode_set = dsi_mgr_bridge_mode_set,
 	.mode_valid = dsi_mgr_bridge_mode_valid,
-- 
2.43.0

