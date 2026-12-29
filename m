Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2406A606A689
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:15:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H6IFHkIj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 81BD810F7A9;
	Tue, 29 Dec 2026 16:15:00 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A9EFA10E673;
 Tue, 29 Dec 2026 16:14:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 316A74046D;
 Tue, 29 Dec 2026 16:14:54 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798560894;
 b=CfLObjLlomqy+nuQhLRFNKFkQKoaDY3q6RqizUVfPSX+0wuYQgFUUoWNptL9DlUcJtA9
 6L8E+hNXFwvsFe6+QWMQZDHGkKQEuXVSOjqCZz2pyLNGMBewIUws421UtdCGVghk8bpVI
 qI8khWMNP4uN1U/w3JEYTU+4OZbr/jdpVx7CVFMLO5J+a/F18XudqECCefdNTeoytKCsJ
 lJqTvetYFmJ0HCgBy6uEqcScUWYBeuKaIEAA/BJC0460SyKRISAhScSilFG603nKCMcjX
 FoINkhY+Ta8AEBscX28fPj6CJ2R/+O8EIDMh5tRIJ0qrvqnQHB+qb1bSOaxv90+3RmQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798560894;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=tFD85rGu7SHKQaQU2BEF8L24OhYjV7MnbzXLvQAdwtU=;
 b=waf9HiHbfRhEL6r0USY+blxjEeP6KIbHhFuRprnlEarcfmSygikjzWC1UnRaCnFLQUip
 iJysb2JmYY4SW3VvYtAIsc/cVs3873ggajAwm9rQvEcZ1D05VXcJVuQsN+9xHToCBekjb
 WhGTmDMMRMFVIqtgTjMx3vRE0TWY9gZWMz1apkp44MPRA5u2lGcE+1c6fNCYAmbO27hQ+
 p+vY4fcvRPFpPnV7U5Vebz/Ef8QRBG0s161jyA77tBAh5QR8GJpWS43bV+9rngEtoL3qx
 mSHhA4mom58HkwkBPCabViWq8/OHBf8DN5J17XC42pxFYc63THnVldZNrqS3V3MQj8w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 4C0C91F000DB;
 Tue, 29 Dec 2026 16:14:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798560894;
 bh=tFD85rGu7SHKQaQU2BEF8L24OhYjV7MnbzXLvQAdwtU=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=H6IFHkIjmnZ9Zqiln+xG/795UIl0EHxOthmsl7igh5NxwI+xVem6wzaBL74yF+G6H
 SfDLj7AjcpWn7OB0YflUgkXW18qD8nHmbxSc8GzosGIlhVK3FCCVwrTNMklDwOVOTO
 gjLLBwNovBL6pn1TjEFeP5jh22JJAKUpJhsjtu5dA1Ufj8Lvx2o2I0r7mv5b1YHWrx
 OHJK//pzDT805FWb8H6C5uGRemRlPHkVlNr/S1f9ckFmbThQFRX4ufV3pKR3p3mgfD
 SjeAWGbf8rXz/m4Intv/hPcNrHUUrccuSErY4C7t9TlBZ2hNpLdZxxSFI0zrrSUYJW
 VYZUlP7sdP+cg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id CA99F58735;
 Tue, 29 Dec 2026 16:14:52 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:14:27 +0200
Subject: [PATCH v2 02/10] drm/bridge-connector: attach the DP subconnector
 property
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-drm-msm-bridge-connectors-v2-2-24c961ad07cc@oss.qualcomm.com>
References: <20261229-drm-msm-bridge-connectors-v2-0-24c961ad07cc@oss.qualcomm.com>
In-Reply-To: <20261229-drm-msm-bridge-connectors-v2-0-24c961ad07cc@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: Phong LE <ple@baylibre.com>, Francesco Dolcini <francesco@dolcini.it>, 
 Russell King <linux@armlinux.org.uk>, 
 Douglas Anderson <dianders@chromium.org>, 
 Chun-Kuang Hu <chunkuang.hu@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, linux-arm-msm@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, platform-driver-x86@vger.kernel.org, 
 linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2436;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=oeMowZGUF4mqLJIW6Pkdjo0DKTjjDWjmq9ztDEwAsFE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM9xub+hJfGUePzDW4rXTL2Orz/SFiyu6r0oF9
 LmRjPbP5DCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPcbgAKCRCLPIo+Aiko
 1a8xB/9F8VUppoXzHDS2Nt+aoh13hL7KjCuM8nB+L1eDoeR/WhiaUZmryuV1g8LXADA6wFkB4JQ
 5iPSe/2Z45myWEp+E+55FurbzQK62ODlhgnC8lNNvs8HRvuaOY6ub8xeTFoEcg1EyCDzeHJ1cvt
 +gZHJLahVZwwBXESrjXmPqdWsi+WhEgHDuLyofc3Gy6lGzfv054590VDQeaegn5biQxGKSdyJwI
 mMaZEW/81RUZpAP3hyxEZVTdQDRm96DnMxQdIV/bW0vtuuAtF8ccrrZHYIor+Xas60Eu3qHE5+/
 QOp+1ECH2UWku6cUaXCGJdYXYg/tBGP4g0UU3aUzyG65jNXA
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

DisplayPort connectors can expose the subconnector property, describing
the attached dongle. While i915 and amdgpu drivers already provide this
property, bridge-based DisplayPort connectors don't expose it.

Attach the DP subconnector property from drm_bridge_connector_init()
whenever the resolved connector type is DisplayPort, and drop the
open-coded attachment from the msm code, pushing other DP drivers
towards adding support for the property.

The msm DP code attached it to every non-eDP output, including the HDMI
connector of a DP-to-HDMI bridge, which the connector type check now
skips.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/display/drm_bridge_connector.c |  4 ++++
 drivers/gpu/drm/msm/dp/dp_drm.c                | 11 +----------
 2 files changed, 5 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/display/drm_bridge_connector.c b/drivers/gpu/drm/display/drm_bridge_connector.c
index a30938ec1a3e..e2f7f7733e96 100644
--- a/drivers/gpu/drm/display/drm_bridge_connector.c
+++ b/drivers/gpu/drm/display/drm_bridge_connector.c
@@ -1148,6 +1148,10 @@ struct drm_connector *drm_bridge_connector_init(struct drm_device *drm,
 	    IS_ENABLED(CONFIG_DRM_DISPLAY_HDCP_HELPER))
 		drm_connector_attach_content_protection_property(connector, true);
 
+	/* The DP subconnector property applies to DisplayPort only. */
+	if (connector_type == DRM_MODE_CONNECTOR_DisplayPort)
+		drm_connector_attach_dp_subconnector_property(connector);
+
 	ret = drm_connector_attach_encoder(connector, encoder);
 	if (ret)
 		return ERR_PTR(ret);
diff --git a/drivers/gpu/drm/msm/dp/dp_drm.c b/drivers/gpu/drm/msm/dp/dp_drm.c
index 1e2ba6db8f16..fdbfb026e0ca 100644
--- a/drivers/gpu/drm/msm/dp/dp_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_drm.c
@@ -379,14 +379,5 @@ int msm_dp_bridge_init(struct msm_dp *msm_dp_display, struct drm_device *dev,
 struct drm_connector *msm_dp_drm_connector_init(struct msm_dp *msm_dp_display,
 					    struct drm_encoder *encoder)
 {
-	struct drm_connector *connector = NULL;
-
-	connector = drm_bridge_connector_init(msm_dp_display->drm_dev, encoder);
-	if (IS_ERR(connector))
-		return connector;
-
-	if (!msm_dp_display->is_edp)
-		drm_connector_attach_dp_subconnector_property(connector);
-
-	return connector;
+	return drm_bridge_connector_init(msm_dp_display->drm_dev, encoder);
 }

-- 
2.47.3


