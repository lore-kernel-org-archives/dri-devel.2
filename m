Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81E97606A322
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fFPAGW1e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E0A581129BA;
	Wed, 16 Dec 2026 14:48:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DFBDC10E996
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 14:48:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8CB7A44785;
 Wed, 16 Dec 2026 14:48:11 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797432491;
 b=aqoyGdo1GHm+PCUNZEZK9nHI38FHkIDAX7eC7JDD1o8gWytdRvW8sVtj43Slah3RYwCS
 7vdJgj6RDhF5objl28JfxoFUwzOzMopwk804LsqJa6xpBUib6J9ju8LCL2lGJ2/aFH3L3
 ms/hUBa8P6tGQdj57zreXZpgDdDFI98PLL9MjuNogqZ/Arrn2tCXYWcqsTMK2rdi4kADW
 LCLn+L0e1K/rIlJWYcvB+GyIE1Y30ZqMyILtpQ0hJTMxHbbcmu3Qyarj9AyNcAAvsL44q
 5T99ZU6BfXlx5O5CNo/hkmpSFsU/PntRd1Ebt62NPVOivAv1mNa5ZKSfCh89UEOnKvw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797432491;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=cI/0qpyrJMnpMEgwy1dcebscn1VKRQ5SUdZ7ZuH9rSE=;
 b=TX/YaFaBxbngZwXpnkqcO5gyz/iyTlZNdJKicDGjZ93QLhguNGMJMx3arMZUyMLnRlYK
 NVyFQw23w2vd9n9ibfCUOxly7XDkchuTgfnHLifJh6wrXn7pROlSf+uZqAe7XtqXdK6En
 8ROOj+5eEwJ9YvXLSMFgVN9h7nwwWFwAB12FrucqUoyc8F9pTEc9T3VN90Ym5FAggrzHQ
 ut+a+YS/PypWy6B8KKFwP0OhgoNIkB0gCkDHe1DB5YEA0AZekCJEtk5h7MJFr6GLDhLG8
 YKXZyd/LO1/M5O7pAgy3MJq/OYS+8KNjNrchwl/21pNJzuZ04aDN7MhgLMOfgLunMxQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id A868D1F0156C;
 Wed, 16 Dec 2026 14:48:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797432491;
 bh=cI/0qpyrJMnpMEgwy1dcebscn1VKRQ5SUdZ7ZuH9rSE=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=fFPAGW1eAJpYfM+qwvkfbdo7784vg4F6yfqTafVztmhHeZqE7Sz3e2rkiL37Xkjv1
 r/4JQ69CxqbRMAAcFGCGffvR90QFVhMKWuHjgJ4MwExfPnTuM0TXv0sElcRrZ5UImW
 Uz7osGkEZm2LRwsOMYseRn78p0fw3MJNpjA+ccYJ7VvxeVQoazww0uYV7ncYE9cKMy
 D2jjZ1YEskko9yq67VFWUOkPIaMBvjI2U6qAd8mKtttw4pwXHbTtSkTTcEU1hDjaQ2
 WY+kHMP9I96IIJ94mU0vaC9LDbNKlesQr2OcZuEQgEsV7rEbfI0uVgi7qYO7FTaAwA
 7sa6R6LLOUO7w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id B3D8254764;
 Wed, 16 Dec 2026 14:48:09 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Wed, 16 Dec 2026 16:47:39 +0200
Subject: [PATCH v2 03/11] drm/fsl-dcu: set the panel orientation on the
 connector
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-drm-panel-orientation-v2-3-10f900a0d5c8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1064;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=wRqI/sZJxlRcQK4OQEiiwpbar8A7984+/qHFKmpBrUc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIqSixsnMa/SXwkJvZ4Ohs8H4p6LSjZGm5ZTCT
 sB7wMAheruJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayKkogAKCRCLPIo+Aiko
 1ar6B/9ThhUpvjZNeuAD8jfn5CT/zqisENfCCtXA6sF4ouGhtSEGY1AdqY4lgSa1w3Z4W3g+1sn
 I/tFTXo3Px8rlKToonImAiYu7UC739QAtkzVN7c0Ko1tpRG2vM7gA/Inq7LhpuiAR3z/IeHlq7R
 njwtW2AtFHHlXwuu17jn/foxR4aicqNk7qtyqTrplK69slFRB5sNYTnTCYUoEbz/DinGJiL+1Ya
 ExoCEuguEJ9LLtySWthmaqA4f546Yu2IDNHxd15iXBYZg4UU9g1TBTqTBI603QyQNW2uZF1I9Hp
 JBhl0ifsAYNlU+scOPvP1/wXlRsJucArjplgtfh8LwYKLILt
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

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/fsl-dcu/fsl_dcu_drm_rgb.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/fsl-dcu/fsl_dcu_drm_rgb.c b/drivers/gpu/drm/fsl-dcu/fsl_dcu_drm_rgb.c
index 9b5ca262d619..3ebbf882a478 100644
--- a/drivers/gpu/drm/fsl-dcu/fsl_dcu_drm_rgb.c
+++ b/drivers/gpu/drm/fsl-dcu/fsl_dcu_drm_rgb.c
@@ -96,6 +96,13 @@ static int fsl_dcu_attach_panel(struct fsl_dcu_drm_device *fsl_dev,
 		return ret;
 
 	drm_connector_helper_add(connector, &connector_helper_funcs);
+
+	ret = drm_connector_set_orientation_from_panel(connector, panel);
+	if (ret < 0) {
+		dev_err(fsl_dev->dev, "failed to set panel orientation: %d\n", ret);
+		goto err_cleanup;
+	}
+
 	ret = drm_connector_register(connector);
 	if (ret < 0)
 		goto err_cleanup;

-- 
2.47.3


