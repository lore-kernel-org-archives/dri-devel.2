Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F85606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 23:32:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QgDavQZT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F4A410E8E1;
	Fri, 25 Dec 2026 23:31:59 +0000 (UTC)
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com
 [209.85.221.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5BAEF10E8BB
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 23:31:42 +0000 (UTC)
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-491f34b4e0fso1743268f8f.2
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 15:31:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798241501; x=1798846301; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nD87Q+d8yq4bFbPiJxM56wAMCU/3e+vGGZ5hYbO3oN4=;
 b=QgDavQZTpzoyUqW75lBVkrA/J6o6OKXlB6XOW3XscI5CnzfjJjOxw4o9VTeA3zxWHk
 EJVC04XoeJdj3PuY+p2QaC4EBaB74frSy0jVjaxhQ4jY4gv5OeeBCP+BtK/JjF/eyIes
 XmvpZK5oydFEhYFY0rQUNq9nsyxRS4BW7tE7piQ3vV5T+cUGbN7mGGpBd3EVcKKqguto
 dhaZeVGbBlcT/fNMxN983YTtuIX42Yi/ICX3/jnVws/stw6ZzwbPqg63UntSaUMvcr9J
 jNdnlvITF32ZxDNRTmOaY1t3o4o+5JB0bMRaEQFZEB84yXiv+rZFhJbfkC7mTOk0JHIt
 3/Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798241501; x=1798846301;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=nD87Q+d8yq4bFbPiJxM56wAMCU/3e+vGGZ5hYbO3oN4=;
 b=LUlHb8UBrTW0bW5fIzcf6OKRpU0Mszj9AaW4SHCl3iBftrLpSHsumEksNs7CV0jNum
 fcwscmfeJ128VAmrnzxuCieQkVwc38WPNxSKTPLomngowjHWl+5ALBjIHaHjuuEUmKon
 vL/p66DAtpX/BAlk6lE2FfasulINWQkysAGRl28CAqzTO4uiiqUJ5EuGeWehvYxTzbV8
 GxPv1JINEvfj5QY0fD4YMZl869nmqY+g4OVmMTeXn6556gVS2szGczzUy8yZSCJCFV+s
 WIz8YOqpGcGzLQx9h+ffe8cQjMNDB3mDqJUaRfOVANAJnsrOaWzWxP10g8VpdNYEhDnw
 sU0w==
X-Forwarded-Encrypted: i=1;
 AL+hErHHaWh7OPXb/cz3jAXuyXbXxeEEo6ASO3Rbht0yvH5G7LGWQl4QfNCWzGYOHgLFajuXxD9rXAYnYFk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF8jp6UHnRzJw4pFogiIcEWHIAdLVIhK51WzSKnp/osNVHK1j2V
 mspSSD8ONAz+0qCy6PIHVghqeajW+E/TiSbI4iZdttsyxEGMwNUne3vfDuNr
X-Gm-Gg: AZFdTZdJ1yDYXCnHgK3+nv5BDtnfI2IWB1TzD7vsAnhuyPUCWjvm7OFsCHotIAM8XuJ
 QqGT8VxY6dK94ki9no659MQTcvGtdCitKCnCkvQ6dL9tP7CzFyckv2HN7bpzwR5r+VbfXPulmog
 J97N7LyWQEsMlxqV9beIwGFwy31LJVojx/WGNv1yLsDLDg75Ptpr57LDyZSjlOSYC43Hg70ljC8
 rwalxcQQmgqXXUB/zo1bc00KJfclV4AkI8G1k3l6HZxCBrP4fSSyBoJ7zgl9A2/amEQ3rctLNu5
 ZlgEyLV5MgR1QrWN/mtlM9nzzKN9rDDKCrSsDZKNSoKU27sLhGdD/YiGgtKtEvieWVRBK9NwSwC
 ooHxExx1FoeeOTlA23vLl+qvtV6DO+9bOLX8ZAQa0nP+CqnMwkPqpT6F4dJAZYvdcDfdoyG1xvO
 8xOp2IDPpvZQ+cF7UrhLvqT8wmzepJ1RYGWrdpdWF8ZUqlPWp4uXW1JpbM0Ppw5rDP+cHTlsoSx
 26U4w3bGdfW7n5eLFsw7gh9fJA9XEiTvqbj3KmUL2gFSFhUnH6sbuDkE4wi2HQ4j8dJ9hiSgQP/
 VGkTAEmAqtpKpmHIGVmVnX2/hu7PDBbkwwVe63wD+Pf3JBKPi/jQZI67/8RWcscdi6CmNefp+NK
 rAX05tLYoIxgKF71dJQ==
X-Received: by 2002:a05:600c:8b74:b0:4bd:c7e8:ae1f with SMTP id
 5b1f17b1804b1-4bdcf89132emr204648585e9.6.1798241500610; 
 Fri, 25 Dec 2026 15:31:40 -0800 (PST)
Received: from gm-5411 ([193.207.99.255]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb104a8f0sm435265315e9.12.2026.12.25.15.31.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 15:31:39 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
 Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Douglas Anderson <dianders@chromium.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 2/2] drm/msm/dp: support eDP panels and bridges without aux-bus
Date: Sat, 26 Dec 2026 00:31:27 +0100
Message-ID: <20261225233127.23390-3-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225233127.23390-1-gianfranco.mariotti94@gmail.com>
References: <20261225233127.23390-1-gianfranco.mariotti94@gmail.com>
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

msm_dp_display_get_connector_type() currently treats a controller as eDP
only when an aux-bus/panel child node is present in DT. Boards that wire
a non-aux-bus eDP panel or an eDP-to-LVDS bridge (such as nxp-ptn3460)
to port@1 are therefore configured as external DisplayPort: the PHY is
put in PHY_SUBMODE_DP instead of PHY_SUBMODE_EDP, eDP mode bring-up is
skipped, and external DP bridge ops are registered instead of
msm_edp_bridge_ops.

Check the downstream DT graph from port@1 during probe using
of_drm_find_panel() and of_drm_find_and_get_bridge(), walking past
transparent DRM_MODE_CONNECTOR_Unknown bridges (such as the QMP combo
PHY drm_aux_bridge or redrivers) to find the endpoint connector type
without allocating a panel_bridge early. Treat DRM_MODE_CONNECTOR_eDP
and DRM_MODE_CONNECTOR_LVDS endpoints as eDP, and only populate the DP
AUX bus when an available aux-bus/panel child exists.

Fixes: d8f177ba1b98 ("drm/msm/dp: Add support for determining the eDP/DP mode from DT")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 140 ++++++++++++++++++++++++----
 1 file changed, 124 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 0fa1bdfc6c59..ada0bbd8b347 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -8,6 +8,7 @@
 #include <linux/uaccess.h>
 #include <linux/debugfs.h>
 #include <linux/component.h>
+#include <linux/of_graph.h>
 #include <linux/of_irq.h>
 #include <linux/phy/phy.h>
 #include <linux/delay.h>
@@ -15,6 +16,7 @@
 #include <drm/display/drm_dp_aux_bus.h>
 #include <drm/display/drm_hdmi_audio_helper.h>
 #include <drm/drm_edid.h>
+#include <drm/drm_panel.h>
 
 #include "msm_drv.h"
 #include "msm_kms.h"
@@ -1177,23 +1179,127 @@ static int msm_dp_auxbus_done_probe(struct drm_dp_aux *aux)
 	return msm_dp_display_probe_tail(aux->dev);
 }
 
-static int msm_dp_display_get_connector_type(struct platform_device *pdev,
-					 const struct msm_dp_desc *desc)
+static bool msm_dp_display_has_aux_bus_panel(struct device_node *node)
 {
-	struct device_node *node = pdev->dev.of_node;
-	struct device_node *aux_bus = of_get_child_by_name(node, "aux-bus");
-	struct device_node *panel = of_get_child_by_name(aux_bus, "panel");
-	int connector_type;
-
-	if (panel)
-		connector_type = DRM_MODE_CONNECTOR_eDP;
-	else
-		connector_type = DRM_MODE_SUBCONNECTOR_DisplayPort;
+	struct device_node *aux_bus;
+	struct device_node *panel;
 
+	/* Match of_dp_aux_populate_bus() availability lookup semantics. */
+	aux_bus = of_get_child_by_name(node, "aux-bus");
+	panel = of_get_available_child_by_name(aux_bus, "panel");
 	of_node_put(panel);
 	of_node_put(aux_bus);
 
-	return connector_type;
+	return panel;
+}
+
+static int msm_dp_display_get_downstream_type(struct device_node *node)
+{
+	struct device_node *prev_node;
+	struct device_node *remote;
+	int type = DRM_MODE_CONNECTOR_Unknown;
+	int hops = 0;
+
+	if (!of_graph_is_present(node))
+		return DRM_MODE_CONNECTOR_Unknown;
+
+	remote = of_graph_get_remote_node(node, 1, 0);
+	if (!remote)
+		return DRM_MODE_CONNECTOR_Unknown;
+
+	prev_node = of_node_get(node);
+
+	while (remote) {
+		struct drm_panel *panel;
+		struct drm_bridge *bridge;
+		struct device_node *next_remote;
+
+		panel = of_drm_find_panel(remote);
+		if (!IS_ERR(panel)) {
+			type = panel->connector_type;
+			drm_panel_put(panel);
+			break;
+		}
+
+		bridge = of_drm_find_and_get_bridge(remote);
+		if (!bridge) {
+			/*
+			 * Hop 0 is the controller's direct port@1 target, which
+			 * devm_drm_of_get_bridge() requires to probe. Beyond
+			 * hop 0, the preceding bridge is already registered, so
+			 * an unregistered remote is a passive/non-bridge node.
+			 */
+			if (hops == 0)
+				type = -EPROBE_DEFER;
+			break;
+		}
+
+		type = bridge->type;
+		drm_bridge_put(bridge);
+		if (type != DRM_MODE_CONNECTOR_Unknown)
+			break;
+
+		if (++hops >= 8) {
+			type = -EINVAL;
+			break;
+		}
+
+		next_remote = of_graph_get_remote_node(remote, 0, 0);
+		if (!next_remote || next_remote == prev_node) {
+			of_node_put(next_remote);
+			next_remote = of_graph_get_remote_node(remote, 1, 0);
+			if (!next_remote || next_remote == prev_node) {
+				of_node_put(next_remote);
+				next_remote = of_graph_get_remote_node(remote, 1, -1);
+			}
+		}
+		if (next_remote == prev_node) {
+			of_node_put(next_remote);
+			next_remote = NULL;
+		}
+
+		of_node_put(prev_node);
+		prev_node = remote;
+		remote = next_remote;
+	}
+
+	of_node_put(remote);
+	of_node_put(prev_node);
+
+	return type;
+}
+
+static int msm_dp_display_setup_connector_type(struct msm_dp_display_private *dp)
+{
+	struct platform_device *pdev = dp->msm_dp_display.pdev;
+	struct device_node *node = pdev->dev.of_node;
+	int bridge_type;
+
+	if (msm_dp_display_has_aux_bus_panel(node)) {
+		dp->msm_dp_display.connector_type = DRM_MODE_CONNECTOR_eDP;
+		dp->msm_dp_display.is_edp = true;
+		return 0;
+	}
+
+	bridge_type = msm_dp_display_get_downstream_type(node);
+	if (bridge_type < 0)
+		return dev_err_probe(&pdev->dev, bridge_type,
+				     "failed to resolve downstream bridge\n");
+
+	/*
+	 * Treat eDP panels and eDP-to-LVDS bridges (e.g. nxp-ptn3460,
+	 * parade-ps8622) as eDP on the controller side.
+	 */
+	if (bridge_type == DRM_MODE_CONNECTOR_eDP ||
+	    bridge_type == DRM_MODE_CONNECTOR_LVDS) {
+		dp->msm_dp_display.connector_type = DRM_MODE_CONNECTOR_eDP;
+		dp->msm_dp_display.is_edp = true;
+	} else {
+		dp->msm_dp_display.connector_type = DRM_MODE_CONNECTOR_DisplayPort;
+		dp->msm_dp_display.is_edp = false;
+	}
+
+	return 0;
 }
 
 static void __iomem *msm_dp_ioremap(struct platform_device *pdev, int idx, size_t *len)
@@ -1328,12 +1434,13 @@ static int msm_dp_display_probe(struct platform_device *pdev)
 
 	dp->msm_dp_display.pdev = pdev;
 	dp->id = desc->id;
-	dp->msm_dp_display.connector_type = msm_dp_display_get_connector_type(pdev, desc);
 	dp->wide_bus_supported = desc->wide_bus_supported;
-	dp->msm_dp_display.is_edp =
-		(dp->msm_dp_display.connector_type == DRM_MODE_CONNECTOR_eDP);
 	dp->hpd_isr_status = 0;
 
+	rc = msm_dp_display_setup_connector_type(dp);
+	if (rc)
+		return rc;
+
 	mutex_init(&dp->plugged_lock);
 
 	rc = msm_dp_display_get_io(dp);
@@ -1361,7 +1468,8 @@ static int msm_dp_display_probe(struct platform_device *pdev)
 	if (rc)
 		goto err;
 
-	if (dp->msm_dp_display.is_edp) {
+	if (dp->msm_dp_display.is_edp &&
+	    msm_dp_display_has_aux_bus_panel(pdev->dev.of_node)) {
 		rc = devm_of_dp_aux_populate_bus(dp->aux, msm_dp_auxbus_done_probe);
 		if (rc) {
 			DRM_ERROR("eDP auxbus population failed, rc=%d\n", rc);
-- 
2.50.1

