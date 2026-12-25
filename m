Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D26C60A260F
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 04:22:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ERAWoLp6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 037CF10E262;
	Fri, 25 Dec 2026 04:22:19 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 35ADF10E133
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 04:22:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1747541E52;
 Fri, 25 Dec 2026 04:22:11 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798172530;
 b=hq204zflzK7m9Wo2x4TSP4rAj1MiM8DG0Sd/SP2F2xqYZstr6ZlPJMSpNTSQcHu7o2zn
 K8LZ2cqNby/NVdfRHx4/dmSkc0FEVgwAG60pbpJOqSANZKJvQse+d3HNxnQY8EQVlXtK2
 Tn+P4bbr8u2AX9R8vRId7uqPk0jWriWP6fJ5TQ/gV8YajnUjyfpN6AoPr6lOMPJlsU7Wh
 eJg16v5pBkHDZkBJR0yG+y6ntI9JDx2iFNjHBZ4WZjxn0TFLaVHhHyfXTiHKphhDy02gx
 jaTAtgjDYIcTA+e959Yqv2NdSFW8CpfXwWfpmj364KtxMk4bV/hj/hTHAeLGK1V4fTw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798172530;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=o6IU+zrveUa5JnHxHSBmhLJNSq6VoA4wqs6REXsuK5k=;
 b=MR3G6sgCkZEcysp6om4ATDNIxe4EC8lPLTGKAl9dB4jAtHNpeDdQa1z8UxnO50DUHlZ/
 QKpjUyCDycGIB8iEQ2yn+XZqAfWlSAjdk+psCWG+9Qy9SJfdU1Z2jBPw/bDdeb96QuYf7
 Me9TtsR+W9YGkd40VmJkrL6hHZ7aApT3hyyRH+PmuKjPpD+yaWCOz4LwXPxQh9nHRAjUc
 xQlZ54RywXabx6OFRtR0cwjpwF+QLsdYwp/FZD+YXSfob6sjxhePbvUaiWT9NHelicu5b
 WKnr+X1MB8ApvqSRuRsV1OBWHuksQQ2WGUnC3WQXeyT+gknJ1x5/64RXKDGd4wBOeaA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id BEDE61F008B5;
 Fri, 25 Dec 2026 04:22:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798172530;
 bh=o6IU+zrveUa5JnHxHSBmhLJNSq6VoA4wqs6REXsuK5k=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=ERAWoLp6aow7CHWvr1sb2elghzfL+MnyphL/C8vfWS5raFNDjX8vKm4Q+qqaDOBSn
 Ei/Y0G3uMrZmK5U/jGu75j2ut72LU3k1rt/INncxfrMnwcWNNbdO++xNWRGyWfxxlv
 DOK5frcpIwZn/mTUiYc0JKhOOIeWwWrHpfEuAT9JafHwox9+DvOLXsw7srpKTkeZJc
 +wuJRFu3Yq027W/M75U66tLo+HWaHZNRlFb54rxBB3ysCwUR770nT0xrBMXgFDQCwj
 V6ov8VT6TZRcNjRTem/AW8mBJL7S8bBuwgYt9FQHXtnGn1oOpKtB4XV4j3CPfz7rH4
 10tKCK/7p9BJw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 1F487577F7;
 Fri, 25 Dec 2026 04:22:04 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Fri, 25 Dec 2026 06:21:42 +0200
Subject: [PATCH v3 05/16] drm/stm: lvds: set the panel orientation on the
 connector
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-drm-panel-orientation-v3-5-48775405e7c5@oss.qualcomm.com>
References: <20261225-drm-panel-orientation-v3-0-48775405e7c5@oss.qualcomm.com>
In-Reply-To: <20261225-drm-panel-orientation-v3-0-48775405e7c5@oss.qualcomm.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
 Kyungmin Park <kyungmin.park@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Stefan Agner <stefan@agner.ch>, 
 Alison Wang <alison.wang@nxp.com>, Paul Kocialkowski <paulk@sys-base.io>, 
 Yannick Fertre <yannick.fertre@foss.st.com>, 
 Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>, 
 Philippe Cornu <philippe.cornu@foss.st.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Mikko Perttunen <mperttunen@nvidia.com>, 
 Jonathan Hunter <jonathanh@nvidia.com>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Douglas Anderson <dianders@chromium.org>, Ondrej Jirman <megi@xff.cz>, 
 Javier Martinez Canillas <javierm@redhat.com>, 
 Igor Reznichenko <igor@reznichenko.net>, Michael Walle <mwalle@kernel.org>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Jagan Teki <jagan@edgeble.ai>, Jianhua Lu <lujianhua000@gmail.com>, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Purism Kernel Team <kernel@puri.sm>, 
 Jagan Teki <jagan@amarulasolutions.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, linux-sunxi@lists.linux.dev, 
 linux-tegra@vger.kernel.org, Romain TISSERAND <romain.tisserand@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1143;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=t3EXLB7udPcX/lTY8omjUMkFlxwCBDDvwvVqGz4CjoE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLe9fT0+iA7p86lIvdCN8OcY4cUpEIvcch4z8C
 ng6Vx5fuhuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay3vXwAKCRCLPIo+Aiko
 1YjAB/9rEZGWBbWF5JSKeFZAHS0YRlDdFGcngG4ssSZYUcYlL2jT/0MA1kQnV0RivRQ3QtTCw3j
 pD97SEMlThWj0K82Cmflp84z2BLWeuk1xrXCp2aSlQin22DsW5T6zavft89i3h/thU9VeQUbGkb
 ZYO74razBUi+/ddB1Q4rp7iY98ZcmN78lPEvZE/POmPcFq70oORYHgVOTqUz7R2/p+957vptQUQ
 UlwSQlHihA4+LCOxs+BqGoAMsBQYlzEZqWpL9YyBJVS155ZHBDe5Zp+Qh+Uevt0toptoai6dbDS
 CrKWHoGrbiGLQ5GmeICTxcnEOb1TykqICy6JI2ZnLlEts46o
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The panel is used directly, without the panel bridge, so nothing sets
its orientation on the connector apart from the workaround in the
get_modes() of some panel drivers, which runs too late.

The existing drm_connector_attach_encoder() error path leaves the
connector on the list as well; that is a separate fix.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/stm/lvds.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/stm/lvds.c b/drivers/gpu/drm/stm/lvds.c
index e72a64f14f47..a5fe398eeaac 100644
--- a/drivers/gpu/drm/stm/lvds.c
+++ b/drivers/gpu/drm/stm/lvds.c
@@ -975,6 +975,13 @@ static int lvds_attach(struct drm_bridge *bridge, struct drm_encoder *encoder,
 
 	drm_connector_helper_add(connector, &lvds_conn_helper_funcs);
 
+	ret = drm_connector_set_orientation_from_panel(connector, lvds->panel);
+	if (ret < 0) {
+		drm_err(bridge->dev, "Failed to set panel orientation: %d\n", ret);
+		drm_connector_cleanup(connector);
+		return ret;
+	}
+
 	ret = drm_connector_attach_encoder(connector, encoder);
 
 	return ret;

-- 
2.47.3


