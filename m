Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B24606A692
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 04:22:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LI1CRZLB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 08FB910E34C;
	Fri, 25 Dec 2026 04:22:20 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D43C10E13C
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 04:22:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 31EBD4468B;
 Fri, 25 Dec 2026 04:22:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798172526;
 b=g/h6MvaBzBE24s4NxWSxurNrwr53xjubZ5d1EzYLQrL7DoryHt6f5woP7BN7nn5tTSgn
 iyu/7FK7csaCbB1qbwD97SobfW0V7E9cDyRhMnnbZdkn7EPoE6G4t1cjaQCBN60COMlhi
 jJEGZ1TDADbUY0w2IOpZ8JZYHr7Nkf+ePC1wH/RBU//7RIbitE8XmTKze/wcUq31eRhBy
 366FcgRkj9jScjM37DmFACNVEdzpa+ZoYWCFGE3D3de7qMY17v6SjSzACHrwGppoJf4dg
 tRbcvNv2cKbwynR8JI2bDVpXZHs22moiHdPqJgXfYA+RLJHgQsIkp3vD/X1p1YpBjkA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798172526;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=cI/0qpyrJMnpMEgwy1dcebscn1VKRQ5SUdZ7ZuH9rSE=;
 b=TBX0u0goxxbKbVqc3bCxaV6ahoMgwlnnYydT/OY+vxNFPHZdD1Dipkz0POeCmSi1HpQ/
 JrvZChV0cexSwJIoUlQ9w4sjaVDxME66PaLfXCRYxkC/EDnawhIMS4TeKJnjno8u71XgO
 xf/QCX/+g/MCSSrMqM8usO0TX3J7qw2h1o0aHtuNF3gh3W3eEzdWZ73vqgJ/Hq3Y31IPh
 Grm+Oj98H+B+nNFHssVYnVkAQAmfnp8cEwf08wksvbeeZ/JenwRteIDsTLknsv/QqXq3q
 Ih57UseA8/ZSs0XZDW1IccwHUsdB0Vn5NEV97SNowt1JP3hYVWD6UL3tOn49RAlKzuw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 2EDC91F000DA;
 Fri, 25 Dec 2026 04:22:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798172526;
 bh=cI/0qpyrJMnpMEgwy1dcebscn1VKRQ5SUdZ7ZuH9rSE=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=LI1CRZLBbFRtqAy+QCvJUDn1HtwqowaIjhIHzD4SJWpalI6g78do0CKTho3c5Jza/
 MV5ohkkfV4DRt+pmdxK8MIEmNdKFVpNIPXV45irQvoWAuKK9Wn+FjE6/SZ7IVVDcwF
 t/LHz6cD0ChOXX1bl+oCUP6T+QGRIIgWaEN/M0AkvfC+P5EGWNdAjNEl+WlSTyfX/s
 Y+PI3+QQBhgTno+QA2rUve492VkBriCAiroMov8flppqeyKKm0dakcaG+b5VyWPbSs
 Sjo/w5s1RcdmrEZO9MbandyQoxbZLBrdD3lHM47e7t6Rv7qf6FiPc+wyaomSbahxzY
 jjrg1C1SXdD+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 98E2F577EF;
 Fri, 25 Dec 2026 04:22:03 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Fri, 25 Dec 2026 06:21:40 +0200
Subject: [PATCH v3 03/16] drm/fsl-dcu: set the panel orientation on the
 connector
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-drm-panel-orientation-v3-3-48775405e7c5@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1064;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=wRqI/sZJxlRcQK4OQEiiwpbar8A7984+/qHFKmpBrUc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLe9e/opRLmXQ8MIlnU5g+48TppnApns1PWNw6
 To+IXkwfIeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay3vXgAKCRCLPIo+Aiko
 1UR4B/9Tedr2+tGTloWiaQC2ywBVRasCTPUpVd2vp4SuPFZSNM6CXkfEmPwzfSKy4euNgqJZbR6
 nHaR0a9Z0LtTuy6BEnvxA9IH03rg/1JkLchUCbVLvqK8TrNk65+Eoj8ZXEq3oDFSLC+iA+riLpX
 4TT3W6/PJ0PGAWuE5v1X9P6GnvyFNLAD20JoGwAYWvWxqj8qwsTzDVlp7O187XCuER5fFESCdM2
 UeyAL7ENGva3WKFr1mJjch4pNKzKBnbwV8vxrIDgXgQy7g82huSt5dk3K5aMW7FZjrI5JT0KfdD
 4do9mDWxdixvoxXOKHOriHSeWe+aqHUHaFXFAS5cwLl+SmbO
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


