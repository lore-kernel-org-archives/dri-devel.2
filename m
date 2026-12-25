Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB7C560A5BE2
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 04:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f8o8o/i/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E870310E26D;
	Fri, 25 Dec 2026 04:22:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A727B10E133
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 04:22:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4EEF1443DE;
 Fri, 25 Dec 2026 04:22:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798172525;
 b=cELjHTHI8Qe9h1WJmIsferEMhv6bxyRIFEY812gi5OxevnVIDbtaCo1q9CuNKRmWBMOY
 1GI6BlAN8v+AmWOLuvtmosktPoHpcz28PlZKpoj17xvd7n9zZsCuIDBaLKOSxi2JHLj7A
 jbmIMSplsvJa4ff96n3a9hedSj5qCGcS3me6LSHlzfgI1nmwCb/F6/BUBVcbq853zsu8n
 46sWvuiYQqAqoz+Kpjk4DBjRHVi8ACYII7gC8O0paYSxtXY+cSej4l41qYA22H3RXFotO
 6gMKVWaWcx1TRWQQN5WXIFI/0Ye83uo2cGwsM/MDYJjDgnn4XAecBr5DQo4VsZUlWNQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798172525;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=44VSpqKLai2dhIqsuEXGX5bLddXuSe1Z7bbjNUhABD4=;
 b=cwfC/qKpBFdY6w+4fkpr2QGuTVWUzhQeyFISGn3qh8cBA3tTb2HLRSsgB8ynHV/Gqqdb
 HEdrfska3kOawlH+RQDRbpS4N1+ANQ+Pg67VW+MHm6HmYlllVX+aCOmmsb7NjrGrhfyem
 wXQ1bMmOUbk7uR/HYkBFre6UYzr+3q9yvahL9cB07LrahkTLmc7qdb6McnRECvSh0PXuJ
 Y5TWWsHapinvDgXfXxJi0ce7H9XdLSWTP4mzG9KTuskX0V9UR+clsnyBm2jfrvpYwjr3g
 srSOqeTkkh17RAB+8lMvyuVC1S0ZzWhZP1xETFI31KEy/8dJszSGuzKndM4g4e2Z0ag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id A0B5E1F000DB;
 Fri, 25 Dec 2026 04:22:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798172525;
 bh=44VSpqKLai2dhIqsuEXGX5bLddXuSe1Z7bbjNUhABD4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=f8o8o/i/7PAdU318s3/JXhH37716MOfJSsPgWcB/bax93s6k4yJZZCkH2mWxDbYn8
 G3U1PoDGSkawHBRmqIxPpQi5vqPXu6HhzTmfArNJxBTaccjYOqfSZM+4ezXsdWFtzM
 oQDd1LgwfQEOm1tfzMu9iEIl6bcCGCZHkTyxJ68GlNKzmuE6IZzhTC3mm9yr14EzaY
 i2L3SJ/FzJ+rQxztXYAETq0J/IyuJOBFmnfc8JcuECx6np1IyQESLuPoTzipmCluG+
 zAwJ3GXFa4NgIhgwRxIqrTIb8wWj56CYuZaoSpahp9msoxBEM1COqRBU1XRvfaHRGz
 vYrkXzm4oCJTQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 275AE577E1;
 Fri, 25 Dec 2026 04:22:03 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Fri, 25 Dec 2026 06:21:38 +0200
Subject: [PATCH v3 01/16] drm/bridge: anx6345: set the panel orientation on
 the connector
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-drm-panel-orientation-v3-1-48775405e7c5@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1169;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=VmMT1ICtAyKLxCL3YjyGQuF0GZQQVnVA+PAs1Lendyc=;
 b=kA0DAAoBizyKPgIpKNUByyZiAGst71zI6eG5OlUWwpYU2/0KlHjB2JUaWrnZPKSXWikdW7Erh
 IkBMwQAAQoAHRYhBExwhJVcsmNW8LiVf4s8ij4CKSjVBQJrLe9cAAoJEIs8ij4CKSjVMJMIAKhE
 amwqanps4bJUg6fuQtT2d4rJ2nQFCCJOVw4Ev7F7VrEIIw45CVL3+Z1zjyrQFXq4xszD+/4ltjN
 nBJp4YdBk1EfzKK/lJ3ZCrgzySyG40Dcm3oDcwimbNDpuJzA9y2OUoFRb83KLScpUcbuWQTJAz4
 Ef7oqz2Vx3JWdYH/6sAxPagIkD0fUFILmeIRATkhNjon2PwUuaSO4lUaiT2f+YHuB45C14R+7HA
 Ls5Vy1J464H6l3sIwufVbDT/iPwsDYq8r3PufanY2I280iMSzfrWTpSjbEwrnwH7UbMnYDn1CgF
 f6ERTKiDKJxkV4GeYxuRfkl2GkdAhSda21eurU4=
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

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/bridge/analogix/analogix-anx6345.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c b/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
index 0cff9ff0265a..9baa1c446f59 100644
--- a/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
+++ b/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
@@ -525,6 +525,13 @@ static int anx6345_bridge_attach(struct drm_bridge *bridge,
 
 	anx6345->connector.polled = DRM_CONNECTOR_POLL_HPD;
 
+	err = drm_connector_set_orientation_from_panel(&anx6345->connector,
+						       anx6345->panel);
+	if (err) {
+		DRM_ERROR("Failed to set panel orientation: %d\n", err);
+		goto connector_cleanup;
+	}
+
 	err = drm_connector_attach_encoder(&anx6345->connector,
 					   encoder);
 	if (err) {

-- 
2.47.3


