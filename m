Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE33606A68D
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 04:22:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4Z2naxE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED1C510E271;
	Fri, 25 Dec 2026 04:22:19 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF18A10E13B
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 04:22:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B6C0D446F8;
 Fri, 25 Dec 2026 04:22:11 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798172531;
 b=DDaA98/HjvGKHak0DKKcDgGA8JRYPdF+McHw8ytmsP9mRJuYWXaF0xpzAf6/4o1White
 navlISagLhihG8WZjjju5KmMIMAK8gdPU8kCJUv2MN7Y+bBlGBPrlCJtP+ggIMdWyZGQy
 ZXMLSNUpkWxSkSMNzoDTkJ7Rjw1nJkq8kIZZse8gQfEmfkyL//XZ5DE1H3HK+njKp8mAi
 2Hc22O8dbuHeomGl2YlY2maktW1ULSna4yz14sa5jO4TiwGjs9LZrLDCNq4asmfyQA0Xm
 0OGCUEADUeI9owa86lL2oEM5Varpjzhrm7+B40Ac1svNmp3cMRe6e2XzOod+6ZQwkKA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798172531;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=ETjcHuFUOFEJFpmJztioqdz11qx8jMja68TB8Vigm74=;
 b=ZECJYBvSYSYtxem3kb/nMp2ftKBf0U9vil9XES6m1hhDGaaxrqH67BvhyxLMo7113jkM
 xtO7RkBzUXa7JE/NfyeHi2fwH/Jyxo1DcsUZULNzbrOmdOl5zoHszTtFxSiaDtlOuPoH2
 SmsMMX4xP6UQcZGItn5UKT4pMwrGuL4XD50F3GbPOHwSG4IrMCVXIzuXxSsAMjZKQ2reX
 wknihU1uUjutglpN+r0f15VA+LPIymgGGkf5IJrwczGmW+G1kkTgKj8tX22NfDUfPpWwe
 vj7uvOROKZGqJ0tmR0uNA1FioFWLun53ijSsaRHyfPiKcGZ+DbQqYRkc4HwlATZZsbQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 0DB381F00AC4;
 Fri, 25 Dec 2026 04:22:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798172531;
 bh=ETjcHuFUOFEJFpmJztioqdz11qx8jMja68TB8Vigm74=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=W4Z2naxEGGmw6vhRjNHHH6aD3YofjD1ePSlBbB5Jdr27izWM/sTUvqd6yrxbe7wiV
 IEiIiG1sf829nCswDqxhmzhBITGBlIfLEdJ9vwDj0x8jtjtPypuvGHXHFjhepE7PLj
 J7g/hHWCj3hH/sp2aXlAREF0hpUScapSvEZ5jPBfxjnhk+ucd58/iRrsYNbRDfQyyI
 tVelooyx1klqxOjxQavkEzBKl+Fel0MxW75hZFrHvs8ci7jwR8zmWfDw6WoKWOV8TN
 cNVwHLEqMIup6nPQ+jb5x/S7JMvidu3zxkN6WWuTSndjzsexCbirzy0/w6v1G+text
 IKw5z6DPvw2gw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A12915780D;
 Fri, 25 Dec 2026 04:22:05 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Fri, 25 Dec 2026 06:21:48 +0200
Subject: [PATCH v3 11/16] drm/bridge: tc358767: let the bridges set up the
 connector
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-drm-panel-orientation-v3-11-48775405e7c5@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1296;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=iT/OfkIGSoVoOEmowVuTZOyh3CrIVGkYYxplpoWqqKk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLe9kUkuiYz2T3e1cYL32U5sItVe/CM8gImaUe
 L3TPGiNv4eJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay3vZAAKCRCLPIo+Aiko
 1Rp2B/9fO2Sa8yrykEdklMT+zjFEAyRruamBpmb5nSakFQ1caHUfR6qxy48HZNXkgszIhywgIgY
 sYnp3qF4t2PRyw+meU6LRs6Tzxf45CRbjGS21hb0OeAhK9Ktx97jy/GEZ5zfe9Nl/n4lxyit2Im
 kDahvK3Jkn0ctRralJ6Y3kK8snyS8IRWh/1Ck+hyDzwweDO9NS2gnEjWVUqpoRPuAfVUrZw9Ixj
 b6kXjurfnO7FRVw/VnRwNXNbWwRA6eoeCJ1KYoOtmqcNSCLlzJoVQqMmLkaL9vaD71k9UApxa02
 pVMWr/TvG1IehDZuswZQHseS0QuyGemH4iHp1bSr71zjGd7R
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

Without DRM_BRIDGE_ATTACH_NO_CONNECTOR the eDP bridge creates its own
connector. It is a connector for the bridge chain like any other, but
the next bridge is attached with the flag set, so the bridges behind
tc358767 never get to set it up. Call drm_bridge_chain_connector_init()
for it too.

The panel orientation needs this: the only thing setting it on this
connector is the workaround in the get_modes() of panel-edp and
panel-simple, which is going away.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/bridge/tc358767.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/bridge/tc358767.c b/drivers/gpu/drm/bridge/tc358767.c
index 3735e8db9e82..1e552ea6b5da 100644
--- a/drivers/gpu/drm/bridge/tc358767.c
+++ b/drivers/gpu/drm/bridge/tc358767.c
@@ -1860,6 +1860,13 @@ static int tc_edp_bridge_attach(struct drm_bridge *bridge,
 		DRM_BUS_FLAG_DE_HIGH |
 		DRM_BUS_FLAG_PIXDATA_DRIVE_NEGEDGE |
 		DRM_BUS_FLAG_SYNC_DRIVE_NEGEDGE;
+
+	ret = drm_bridge_chain_connector_init(tc->bridge.encoder, &tc->connector);
+	if (ret) {
+		drm_connector_cleanup(&tc->connector);
+		goto aux_unregister;
+	}
+
 	drm_connector_attach_encoder(&tc->connector, tc->bridge.encoder);
 
 	return 0;

-- 
2.47.3


