Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D84A606A329
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 04:22:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m8vQXLec
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE40E10E4BC;
	Fri, 25 Dec 2026 04:22:24 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1FC3D10E13B
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 04:22:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CE14A43884;
 Fri, 25 Dec 2026 04:22:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798172525;
 b=RwZNaqPR8Zn7v+8jN4G2CqxQyF90LiutNCbh7cLhPfVsNO7YZEjGNF2YGDGM5lKCHMc+
 iMntiSKhGJJyAoW7M90mOEQSr33c0mmUfDX52iotKrmsF98RscSCiPNfR6Kk9WvNYHTWF
 UfQMvWPJRt614YdsRK4x4891QBv5VtBjnLFtwOa0+sBDXIuXIHCJQl126S1eAG+CpF11q
 4cKt0vxA8fqv11x70paHJKcc3YVhUYuvu/ZVgBJuUVgbtsRRGSZ+Bua+gsoVxMT8p0Kqx
 LfTaEhaQf+2G84JMmw9nnywTSjhYqRfkRGYHUfQvoZFA4IahuGhRAMfwoK4MRToPmrQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798172525;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=QD8ltuQcKtBqDMNSC8Kadli0Y5SgZFZv9toD4siCE1Y=;
 b=VQiKzsmY6GQoMfG475dKeekOkcDeg96l9uR6702+VGAVvyXAotEMHWi78VcvKe0zSdPe
 uyinNletJ0vtPnwmDLPNtVZYigdhPNIoYXcMBYZjEc11to1xnuVqvV6QnMM0pYxkb6kWd
 kFfwPkySI+sJ3UB3XZPd/VcwH91IXiGeNJS4gHF87pCkRl6GvvIUc3JTlNA73rv1OLsUi
 vYA/PVyq17O1qdw2R4+Lp4j1Dbs7DxnQ6vmGNHhFboxpKsI9enzi3fyKpRMmJvZFAGzWW
 nT0d+GIeJOozvyY7hOc7ob7JYNWfHapXIuX+ymKMOEPjp0tkmwqzRAfgEZ1prhYnltw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id DA9BC1F000DD;
 Fri, 25 Dec 2026 04:22:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798172525;
 bh=QD8ltuQcKtBqDMNSC8Kadli0Y5SgZFZv9toD4siCE1Y=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=m8vQXLec2BdkbJNmsHyotL7nz7M+RT5Rm+C503U3TVj5kb4eozGNk1PyxjDyv7ZFg
 2p6M5GCjviuO53BRsc6N+beNlX/f0em3b1vudGxuB3AlLFjgOGneiQsQlnNKWI+K67
 x8cGAK4ctVqADWE+zspcN9MlaMccl+74qn/3mAzRU5cScYrnoevSfgsZ9UZZWYsnOp
 PPjaSH8NydICjY/2JEBc5zBB/eS2IVYHJRZJVrZoG0erGL+G8TggVfZJ04PTtQGqlp
 9TaO8x+bP0LCGw6s99Pk5lDCOU4iKlKmX2XTDNHwN1+37ceEBjQNZuKCPkRAwkEwlJ
 8Q8G4X1Uc8UrA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 5F8BE577EB;
 Fri, 25 Dec 2026 04:22:03 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Fri, 25 Dec 2026 06:21:39 +0200
Subject: [PATCH v3 02/16] drm/exynos: dpi: set the panel orientation on the
 connector
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-drm-panel-orientation-v3-2-48775405e7c5@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1070;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZWM7kypjWwJw8GCTp1hmRXiiUDsUs9LtVbiztg590W8=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bu+9hlx878FiiNOv2Ioy4kMkRN+dq7VFazCOW5d7uEP
 rwMv3ipk9GYhYGRi0FWTJHFp6Blasym5LAPO6bWwwxiZQKZwsDFKQATSfnLwbCkd/50tr2n3+wV
 Nk1bmpAXkP5p57ow7dRtTt/Dp69KLP6yvsvjllqTyOzTCtECfnVC8o/1+c8v+v3UycJwy2Ydn/j
 0SIaz/k36rxba1rk89A0qjlKo/zDnR17R5KgYzxN32xsCd8XJOH1/s/Cet8Zry1vPLR69CUtqdu
 o7zrxKvKE0NXVr/n82RqMlxXcMI4RvzQwsOPzURWb1KfVzE880pxx9t0zbPTOST3ZLZER+qs4Oj
 Xer5hQ0RArkx3FPZA+/1GCluiNU89uv1b1c2gfEdXSkjurLZr/t0Am8+drF7cz3ao0Dfw/e/7Vu
 qcTjprh1vunR/zhW1XCJRfkbq6Z2FHOY+73dwHWGs8AHAA==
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

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/exynos/exynos_drm_dpi.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_dpi.c b/drivers/gpu/drm/exynos/exynos_drm_dpi.c
index 69e945290096..c22304712731 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_dpi.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_dpi.c
@@ -109,6 +109,14 @@ static int exynos_dpi_create_connector(struct drm_encoder *encoder)
 	}
 
 	drm_connector_helper_add(connector, &exynos_dpi_connector_helper_funcs);
+
+	ret = drm_connector_set_orientation_from_panel(connector, ctx->panel);
+	if (ret) {
+		DRM_DEV_ERROR(ctx->dev, "failed to set panel orientation\n");
+		drm_connector_cleanup(connector);
+		return ret;
+	}
+
 	drm_connector_attach_encoder(connector, encoder);
 
 	return 0;

-- 
2.47.3


