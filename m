Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A40E606A331
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:48:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRdoYmrZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D8BB310E3A9;
	Wed, 16 Dec 2026 14:48:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA80711293B
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 14:48:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 938E445B4D;
 Wed, 16 Dec 2026 14:48:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797432494;
 b=I7ciuvLKm1T7ERc50NAQOyl9qlidp5CUPtmrfZg3yXWXRThfRM5K/BjgyGQaPXwedpS5
 KlN1NDKwP+U05aDbhBQ/wUqBBgQWjzZUSjUPK0ZhaH/OdHn4+QPy2PoWLiI5XJlio4JBj
 TB/CPZDlLrUl5LCQdTBDyXKAT1tulPoQClz7HUn5kz+hnwyrC2KHXq9bzjGQOr79ux2+p
 MQzqnafWZOEsUT0sOEr04zA3MJZl22J1ucJGxYHhAU45u9dVkg/QUdxWfNr3p8t0pTVyn
 BfaBvW/DRfwUmlFIaOpqNS8yLYwheEYvrOlEfUYYhmnHXAQKE3MyMOROWZEd0Rg03rw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797432494;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=AOhiToJVN2KM0V8GnOlaAyV8lUSTTk2TgtppHG9qhIo=;
 b=JTQyXT/dA53FYgAWedT8Zg/sR2Apr9nFau3fGfUeTNC8/NguW5Y3q0bpe9/MjZRdioOE
 ENYHDd95TtNn/8ACSjcoUj9Zokg16gp1vOr9HhyxoImZ2y8blK/Uwa7YOoWCimfoJJsRK
 0bPn/1Rej/h5YKv2yMsk04CNaz9JCxzssyj4IYSIqS907bIXS0BJmHeJnkwTK+zX+Kmrs
 pf5herq/sDzdnSvSdmqdUZ+iE7WDcCWrxcQkZHCcMXBCkdU6EANaX6kUJbJ5IFg7J6G5k
 Ex/EvcmlKYM0MTGir/shpoPHiU/843UI8ZsnLqeofoW05QlRUgAnCsu6q+CsR5tBbzQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 3C0AA1F0156B;
 Wed, 16 Dec 2026 14:48:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797432494;
 bh=AOhiToJVN2KM0V8GnOlaAyV8lUSTTk2TgtppHG9qhIo=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=ZRdoYmrZJj59/ad5qkuYcgjIFMkNZ5jrQagMc6QMNgv/SRtMCdoTux4qyyHHpGwz2
 IY17xsqOx3h6vfPdCYWLaed2qekqP+mqpYAwzJVYe5xuJjJocL4rDrgJDz4Mkshj9k
 8VY/d/SgvmKZtnbdLXvxmHzlf3fTQnWm04ZBzcI5w7HtpcI2Tr62V6CGw1toXH9OJI
 x1zzNtQcxssr6j2Zjp9MJjMY0IivF7rHME7UVV0bt6zJ6takIAUifzZ2sR7AyVHuRU
 ooaXbhV1Yf8QR97Fj6xGWTkzTg7hBJS4Hvydzu6RvVh/1emgtj4LHCnqiKuUpzAigm
 5Xrpzm00sd5PQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 425CF5476C;
 Wed, 16 Dec 2026 14:48:10 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Wed, 16 Dec 2026 16:47:41 +0200
Subject: [PATCH v2 05/11] drm/stm: lvds: set the panel orientation on the
 connector
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-drm-panel-orientation-v2-5-10f900a0d5c8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=979;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=jED680bpFwBVjB2SPhgSZGe3vE5WtB4Vfwn2E7xWifc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIqSjawelDzkcHqlB6GhqohOwXgt0P6VqaTxTe
 0akkWeGJqyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayKkowAKCRCLPIo+Aiko
 1TxTB/sGs11qBbHZEon024195g+zf8q/2cUEQW3eiHfXGcooKtd0Nf6DcsYni/+LVFC0z+NVQLD
 xX2e+e7HugHuKJnV6aqItNyl4inxyDfexio+k8zHXR77nR44gsyn67ahnstgvlA/FDvezXgbTzL
 lqaFkLWEyrFnl/g+dT27v8Xd2IfGY4XSGQqPt8evSdt1qS8DFcJZydKgzcVbPsl/mejMG8PDaM6
 gRSTCh6yfOYOObBzhmkyc/WteSpsf2Jdrru9KunLcDaw1/nHCnTW0Q1KCDQTk2HIjFPQxS5kWem
 RTI45eVVIuPOG+EKkxGegQzUKYIyi5uiUKNeWkvvX04No4WG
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
 drivers/gpu/drm/stm/lvds.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/stm/lvds.c b/drivers/gpu/drm/stm/lvds.c
index e72a64f14f47..39359910dbad 100644
--- a/drivers/gpu/drm/stm/lvds.c
+++ b/drivers/gpu/drm/stm/lvds.c
@@ -975,6 +975,12 @@ static int lvds_attach(struct drm_bridge *bridge, struct drm_encoder *encoder,
 
 	drm_connector_helper_add(connector, &lvds_conn_helper_funcs);
 
+	ret = drm_connector_set_orientation_from_panel(connector, lvds->panel);
+	if (ret < 0) {
+		drm_err(bridge->dev, "Failed to set panel orientation: %d\n", ret);
+		return ret;
+	}
+
 	ret = drm_connector_attach_encoder(connector, encoder);
 
 	return ret;

-- 
2.47.3


