Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D900E606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:15:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FlulKp7H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2E22710F7C6;
	Tue, 29 Dec 2026 16:15:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2784610F645;
 Tue, 29 Dec 2026 16:15:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E6C4B445EB;
 Tue, 29 Dec 2026 16:14:56 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798560896;
 b=fsQPeOaQ8wTCCN6o7Ip7PU8qXVciVNGLXazia2/bq3xDY+BjkRxsOtZkEVECyZUCwUpj
 fMYNhWvZCcxovziYPo5GKR2uas/c3GOjAzbFCSO1AyzRUC55P6hWiM1KMhabBg3GssrK4
 zo3OEcRcTcS9VscKICoVN1W+avjOcqtDXKQM3Rmp1ebEvzs9Frsbvm+K7jttlKDD9OQ44
 xeRAhir9270BLcMT12I+Pc5ZTzY2P+OA32h9OwenjJUeuzMMfb7vlGMnhfCucr7FmsHMw
 AWxW4cf7eGub/pQArH0KJhNmngzdfDKrgaVo4xXw5h6TgO7Xdia9E6t5IxTb5tMXr8g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798560896;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=uukmoNA7zIK6211urwqu+5SlOUiEGPaZ4dwsXycy3Bw=;
 b=e+WmwGleiSuXe9zI+BKjhH2KCFkXyOvWCl2ZfJfiFq1QnTwF4L6W9uQXCc1gJX48qVRb
 TxopkgsvZ/0HMOrzL2vW+sM5rCCpIxBY9DQLz+5q2cQOBIrGVeNpiYn3OxdCEKr4Etn+d
 QqmzhnDMhMpYdP2YOhm8vk/mVBx01HVF4gL89t5i74v0CqgJs521ecYD7OC7m7/LKKOYH
 53ZLq+FhVgaqkX9E8p65v1N6ZIG0obJWB3AvdXgfaokVQbGQbCF7tGuwAai8K3IVfzqCM
 GaXiSOYdclC/ka6hcQCUG/PN2suGaw5Yj23+FEVNS9hxZwwV60z26RFXsQO41UE6ecQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id A0A011F000DB;
 Tue, 29 Dec 2026 16:14:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798560896;
 bh=uukmoNA7zIK6211urwqu+5SlOUiEGPaZ4dwsXycy3Bw=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=FlulKp7HFED7mDw0I52qWShE0HeUXVwK6eH8wqCHm+gH/6+hHjxXnttBG+gaOg2Y/
 keVmJY/x00SYhDBaZWDNTBJMMtiXdm47Gs5fxKGkJiw+78pGEUR1AQ8UbRdNXQPKq8
 R3+3GsRrYlvG39UdwSTwbkvb4MPF3yycRLnI9Td8+5rq40Am5cU553MjdbFIQI1UsI
 Pmkv8BqJEUv4W9S29MtQA3WYzUYWs71BvWIYfSuArRwvp3DhpIOtLD2KHuQ/Onjhzi
 E6z5jpffT9g1X2gbR4hJIBUWdgsnPVqdTz+AubtJdvJMM2WdzWxldSq28Dfoc/pSND
 LRjEv7wernhRg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 2E2DE58748;
 Tue, 29 Dec 2026 16:14:54 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:14:32 +0200
Subject: [PATCH v2 07/10] drm/msm/dp: use drm_display_info in mode_valid
 callbacks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-drm-msm-bridge-connectors-v2-7-24c961ad07cc@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1740;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=W0o7X7T3WBjvH1+DqwJaQGOLM72exsKZ2kWvpRt10nk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM9x1/pclb8FBph+bkcuky1NCtHPPrXRYF96Dp
 /mU9uefmU2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPcdQAKCRCLPIo+Aiko
 1YvEB/4h9Mlpbzaig5GXD81k8APTdiX/dKt7p5yFzejF13q5hwu2y1DqbliVnZpTJ0//cAaO+7T
 mvJsF/KWhGYEEWiBtQkUuJZKcmTcrDnLvMnyB10hxeNdkPeaJf5KxiLOamSu2DGQhwWGDHVt9Ho
 bpmt7Iht6nDrzgMlazKOlcRm6S/cIaEluJTD5W8z+rYnsr99K7Krt/TdezHD4Lvq6qYnyML5lQE
 G4rL3Zl1ryPDnzj8CTZwj3wwqoBEPvrbV69u9e+wg5Hcv0bo6GNkt6mH2aAjwRZRBfHXcKfiLls
 hJdtDq8zL4xd6HG2uksE2EL9b1MV0ctt6dqLoWoEqwFx72UR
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

The .mode_valid bridge callback is passed the sink's drm_display_info,
and msm_dp_bridge_mode_valid() hands it on to msm_dp_display_mode_valid().
The latter still reaches into the stored connector for the same
information. Use the supplied info pointer and drop the now-pointless
!dp->connector guard.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index a43ed53a4f48..a24c8effb6ee 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -793,7 +793,7 @@ enum drm_mode_status msm_dp_display_mode_valid(struct msm_dp *dp,
 	int link_pclk_khz;
 	bool is_yuv_420;
 
-	if (!dp || !mode_pclk_khz || !dp->connector) {
+	if (!dp || !mode_pclk_khz) {
 		DRM_ERROR("invalid params\n");
 		return MODE_ERROR;
 	}
@@ -801,7 +801,7 @@ enum drm_mode_status msm_dp_display_mode_valid(struct msm_dp *dp,
 	msm_dp_display = container_of(dp, struct msm_dp_display_private, msm_dp_display);
 	link_info = &msm_dp_display->panel->link_info;
 
-	is_yuv_420 = drm_mode_is_420_only(&dp->connector->display_info, mode);
+	is_yuv_420 = drm_mode_is_420_only(info, mode);
 
 	/*
 	 * YUV 420 is carried over DP by signalling the colorimetry through a
@@ -818,7 +818,7 @@ enum drm_mode_status msm_dp_display_mode_valid(struct msm_dp *dp,
 	if (mode_pclk_khz > DP_MAX_PIXEL_CLK_KHZ)
 		return MODE_CLOCK_HIGH;
 
-	mode_bpp = dp->connector->display_info.bpc * num_components;
+	mode_bpp = info->bpc * num_components;
 	if (!mode_bpp)
 		mode_bpp = default_bpp;
 

-- 
2.47.3


