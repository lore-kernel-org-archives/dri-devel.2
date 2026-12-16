Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D3EF606A33E
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:48:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FW2GEqOa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 94B8110E97A;
	Wed, 16 Dec 2026 14:48:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0106C1129D6
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 14:48:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D4A65410DC;
 Wed, 16 Dec 2026 14:48:13 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797432493;
 b=qNvl+2ai9GUqc2D57ijKaCpt31q9uX31S1qdcnSiF7TxWSyR2A3Zch7xsXWHhGnUTxtM
 uITBfiTdwcZfeN6d44y/QgIseNr++gOxHWt8KiVQXygV3KKoeS3NlXbvAQDOHF4NBia1O
 Jtmx64jyJaF23tY2VEZa5gaCDugdy5cez3QzONCglBeEiM8ee8CL+fPLT2hVKWa8wRKLq
 BuIdBgwevIS0NN0I3cyhZifM6AYlIEYtMmIBfCsSpBXjzV0PQEzWbWJE0vmUVcM/P9n0e
 eot2pR0Ii0ekH0Tt6S7dfoO/xfiFiesyXX/qm29IO2sPriFD9SdVWvUgGl6yGnephJQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797432493;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=2QSuLMCSqX4R61p3w9dHwNi+ODOtIHORGtfZuTrIF0A=;
 b=Htzvjknfr5RfSjyAuGM0liVJMtr4+/vUCZdRcSESeeaLCxp19mBV9hiq/ZtHPrA4qpcz
 iUmjbX7ekEI1tV03cWjgdOreKR9VoOSFNEYmmUSY3FhMrUWxpC15U/fMTHVRhMJpYEFz4
 iM7HNJf+EgCaOcwNTyqdpeZvsWH/N3m0gM6MsYqK2n756cVUGPTlTGe101eYDtvzM48yn
 Qc6ENCXLm5PaVNUG7MjWAxeiD0Kq4GKQcnBkre6pqBfwPbx8kuU86UkMuO/oU9McPRJSm
 lQHUtq/TCw13gkZ/sgvawfPuTmVOec9SNcPc3qoNVk2tnN4uLYyj63kgbwrxn+EgiQA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 470211F01567;
 Wed, 16 Dec 2026 14:48:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797432493;
 bh=2QSuLMCSqX4R61p3w9dHwNi+ODOtIHORGtfZuTrIF0A=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=FW2GEqOadHUnz3TIlMPCmfgMsHl3EJ8z8kJfzDFy2QFtSA9EupLbpdxKKIwUajV0S
 pbOZOLkLGM2bRrDlMiTfF1E5vQHBef2F1jayJV5VEVuXKWayDKJP5gAEPmRiBWMWh6
 hu8LYtFbqp++uibB/nxCYWsH2Ny/pozjbnxO138pqHoC54XFdz6YvQ9DZ/1GT2OEDj
 FKvU9W2AuPr2YnG1z8Dih14xMJYFnLXc+7T2WwOc7P5qgbbWiKYUU3BQvy5Nnm8x+t
 fChLnnvTRPpYJDugs1ljq7RngyecGCOVdNos87xn8w/8iEBaGVm1boCZ63i97wIDWx
 dHrsOYwKNLdKQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 7A81E54770;
 Wed, 16 Dec 2026 14:48:10 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Wed, 16 Dec 2026 16:47:42 +0200
Subject: [PATCH v2 06/11] drm/sun4i: set the panel orientation on the connector
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-drm-panel-orientation-v2-6-10f900a0d5c8@oss.qualcomm.com>
References: <20261216-drm-panel-orientation-v2-0-10f900a0d5c8@oss.qualcomm.com>
In-Reply-To: <20261216-drm-panel-orientation-v2-0-10f900a0d5c8@oss.qualcomm.com>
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
 Purism Kernel Team <kernel@puri.sm>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, linux-sunxi@lists.linux.dev, 
 linux-tegra@vger.kernel.org, Romain TISSERAND <romain.tisserand@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1758;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=59b32dMRmysM9FCriXURgCMUcNvQ/axq3EctBkNckms=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIqSkZZv22Ul6r+PGUeIMhEEJkUb1Y6/xL21O8
 7u7PpVFHEGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayKkpAAKCRCLPIo+Aiko
 1atXB/9Hs2IN/3IIBD77yx8j4boBjysm4izNofABT2ZqOF/+FQ7EurCkQGTBCtf99/QToB8uet+
 R0lWBeKER/9NmXWNVr15RDoULWrdsu6BD7fHGP1fTiYI1RHz+hvljbDo1nnTD7Tr9j3FE1seYJV
 g6udBbplvPkXK0HDgkoKXLlSBnL+lCQzULSYNVaH+MDCxx2JuoyPScP6c1JPLEdMqI0mdAO1pPt
 Be6ED1E89d/qmkiH8nAtdrcOiQauVArVofUw7SaxfAQUrHGOsiHlyS5L5tgt/zy3HcBJi3rsVxH
 LuJK8G5aP2xfAJfc1KnJjfBOG2tp+ZTmVlhHolXgb/qgEyDL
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The panel is used directly, without the panel bridge, so nothing sets
its orientation on the connector apart from the workaround in the
get_modes() of some panel drivers, which runs too late.

Acked-by: Chen-Yu Tsai <wens@kernel.org>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/sun4i/sun4i_lvds.c | 7 +++++++
 drivers/gpu/drm/sun4i/sun4i_rgb.c  | 7 +++++++
 2 files changed, 14 insertions(+)

diff --git a/drivers/gpu/drm/sun4i/sun4i_lvds.c b/drivers/gpu/drm/sun4i/sun4i_lvds.c
index d4c391532bfb..dcca8b949138 100644
--- a/drivers/gpu/drm/sun4i/sun4i_lvds.c
+++ b/drivers/gpu/drm/sun4i/sun4i_lvds.c
@@ -153,6 +153,13 @@ int sun4i_lvds_init(struct drm_device *drm, struct sun4i_tcon *tcon)
 			goto err_cleanup_connector;
 		}
 
+		ret = drm_connector_set_orientation_from_panel(&lvds->connector,
+							       lvds->panel);
+		if (ret) {
+			dev_err(drm->dev, "Couldn't set the lvds panel orientation\n");
+			goto err_cleanup_connector;
+		}
+
 		drm_connector_attach_encoder(&lvds->connector,
 						  &lvds->encoder);
 	}
diff --git a/drivers/gpu/drm/sun4i/sun4i_rgb.c b/drivers/gpu/drm/sun4i/sun4i_rgb.c
index 0376ea158107..e5b8812bf3ed 100644
--- a/drivers/gpu/drm/sun4i/sun4i_rgb.c
+++ b/drivers/gpu/drm/sun4i/sun4i_rgb.c
@@ -245,6 +245,13 @@ int sun4i_rgb_init(struct drm_device *drm, struct sun4i_tcon *tcon)
 			goto err_cleanup_connector;
 		}
 
+		ret = drm_connector_set_orientation_from_panel(&rgb->connector,
+							       rgb->panel);
+		if (ret) {
+			dev_err(drm->dev, "Couldn't set the rgb panel orientation\n");
+			goto err_cleanup_connector;
+		}
+
 		drm_connector_attach_encoder(&rgb->connector,
 						  &rgb->encoder);
 	}

-- 
2.47.3


