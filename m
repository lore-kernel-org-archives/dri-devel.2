Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F22D606A693
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 04:22:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jHPM8hn1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 09E5510E4A3;
	Fri, 25 Dec 2026 04:22:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A47BD10E0FE
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 04:22:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8017440693;
 Fri, 25 Dec 2026 04:22:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798172528;
 b=c5zf8An/E9vBgE4ROYcPXtLlxPE1D6qaSI6ufa7VU+wZI94XdeHsY5rsRwTDHzwwc4AZ
 dBCFAAppSW6voF1j03iSQTiNcBqC4xIFEwEyhFgdiVzhlUfF6pNVmoGh86mbPxXnzZsX0
 D+YydDKQhMC4/LIN1bK+K6Cylm/T5w2OgnwuN+l+jYurCBCBkKHsKd/dH5NsNvEOF9kxK
 KRWz9EfMc+xZYgBdr6TCk6gIM3zFm8aQ5bG2/y3YhSKxYAdFzdl2M7C/PXX2/28rwHFrV
 v4O7PVjLKnr7opQsKrIjRcDHvfROAoqPEYWWS5+aoAlyiueTs4xzbnXeiupTKf9OUHg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798172528;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=+uN0AEqVb1O21Es50X03VHKlg1PYVCi37YTaCxROiS0=;
 b=1cZvH1uzyJ+mZCAYHG7qPrspxqZpZN3Jjb6LykjIdqAHSHcShOiqd1b8kE+jhXqm9fYj
 5+kh0yI8fJSkLb1g0pQB4LjSTl7mVk2BxqujLA1PprR4fx4m/rQ/gZIMiBOm1mugZFpnR
 OGlToGjLIDykhbh4oe7RuzjJYi9rUHQUVEWubSQzn9D5vL+Jaot70SBMfpAvUNukRtPqs
 KADfxjizJIFZf5OaOnjlcok3e/fsy2XB4CDzDg8xsMvr3WpOepen6XAj3hludwR4zqYIk
 U9//XhtzZkBgHdiNmIBwooA90t25NBt/veThBd37MlrQx0XR6bq7AVwbIHhiOE6Yk9A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id CCB0F1F00AEB;
 Fri, 25 Dec 2026 04:22:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798172528;
 bh=+uN0AEqVb1O21Es50X03VHKlg1PYVCi37YTaCxROiS0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=jHPM8hn140CCE+PEvWJ2raPEpGPVT6VS9p8n+akYZ+QENYJ51BU/5CNa+zfCrIe8y
 1VHR1hUF8zdzjYQv2l3mQSajAiTJcn8B9iDSCQmobXKgsNiAlJzWfp5ew1mAIMcKVb
 9augRDvwFozStO96aQ67WU/Qh3UrSieXVGT/WxFUU/2uRax17FwAQ7I+ptG+S6T8ds
 FSs5gJpt56tmsa/KIWcu7W6gpBbRJnPKUBvwlGPQQfB6qpHM08hA0e9eNaj47VrkoM
 ken+01Zu8luVQq0Js/IU0T6nvIKkvWrbmvtDZtnyc7KHhTgSZyIkNL7cCnv1+aa/yi
 4SuTsiCr1FF+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 615B7577FB;
 Fri, 25 Dec 2026 04:22:04 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Fri, 25 Dec 2026 06:21:43 +0200
Subject: [PATCH v3 06/16] drm/sun4i: set the panel orientation on the connector
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-drm-panel-orientation-v3-6-48775405e7c5@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1851;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=kPzkKBGGRUqhZ85L9V8mo7KF9Xk7XFXDnbVRACZ+UaY=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bu+4RcVxNt1mWRB0K+5QU965Vxb4oLqVbfP0eK2XQpH
 2dM175ORmMWBkYuBlkxRRafgpapMZuSwz7smFoPM4iVCWQKAxenAEzk11n2f9rVXXYVd6fc+h2b
 snKpoX2Da03zkp8+bM9vyb5aYVr9Qf8Vm/rVX1O0vCO8eKPfTRC79lg51EvZp/esCo9ZqY/bi7Y
 /q0MLhE/L/LpWlxR8YGkIx8+kIGFG1znzrk2yy06R1lzlE7lk/kdefoMA3dvm7sfOL547V6+K/c
 tN6Y/3ZswVdfnE2zL5426fEt9fxUpC19g/rtmwhfVK+KUlWyKZZ4qz1cbOdVn+1WptvdryS1vDG
 +UKLYVeWjKusNz22kPJq0zpe9L7jK4b2kX95+al6cdoPNeVrOi/Fppq0dc4+0ZT4vS8NZV3byWc
 ms9SLKl3RSprudmHEzFFTSrNMS5Ox9rvfStZ9PIYM2sBAA==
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

Acked-by: Chen-Yu Tsai <wens@kernel.org>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/sun4i/sun4i_lvds.c | 8 ++++++++
 drivers/gpu/drm/sun4i/sun4i_rgb.c  | 8 ++++++++
 2 files changed, 16 insertions(+)

diff --git a/drivers/gpu/drm/sun4i/sun4i_lvds.c b/drivers/gpu/drm/sun4i/sun4i_lvds.c
index d4c391532bfb..8e525fb13609 100644
--- a/drivers/gpu/drm/sun4i/sun4i_lvds.c
+++ b/drivers/gpu/drm/sun4i/sun4i_lvds.c
@@ -153,6 +153,14 @@ int sun4i_lvds_init(struct drm_device *drm, struct sun4i_tcon *tcon)
 			goto err_cleanup_connector;
 		}
 
+		ret = drm_connector_set_orientation_from_panel(&lvds->connector,
+							       lvds->panel);
+		if (ret) {
+			dev_err(drm->dev, "Couldn't set the lvds panel orientation\n");
+			drm_connector_cleanup(&lvds->connector);
+			goto err_cleanup_connector;
+		}
+
 		drm_connector_attach_encoder(&lvds->connector,
 						  &lvds->encoder);
 	}
diff --git a/drivers/gpu/drm/sun4i/sun4i_rgb.c b/drivers/gpu/drm/sun4i/sun4i_rgb.c
index 0376ea158107..ba5979b5050f 100644
--- a/drivers/gpu/drm/sun4i/sun4i_rgb.c
+++ b/drivers/gpu/drm/sun4i/sun4i_rgb.c
@@ -245,6 +245,14 @@ int sun4i_rgb_init(struct drm_device *drm, struct sun4i_tcon *tcon)
 			goto err_cleanup_connector;
 		}
 
+		ret = drm_connector_set_orientation_from_panel(&rgb->connector,
+							       rgb->panel);
+		if (ret) {
+			dev_err(drm->dev, "Couldn't set the rgb panel orientation\n");
+			drm_connector_cleanup(&rgb->connector);
+			goto err_cleanup_connector;
+		}
+
 		drm_connector_attach_encoder(&rgb->connector,
 						  &rgb->encoder);
 	}

-- 
2.47.3


