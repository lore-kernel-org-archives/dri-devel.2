Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76713606A683
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:15:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNmtfeir
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 922BF10F7B5;
	Tue, 29 Dec 2026 16:15:15 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC6BE10F67B;
 Tue, 29 Dec 2026 16:14:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5CB7D4186C;
 Tue, 29 Dec 2026 16:14:56 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798560896;
 b=Xynrl64+EkDG/CCaXa6bza27u9dUuFal0TJ0ivHg3VUU/OeC5YEryNhn+175C+LcU4Dd
 fIOpeQuTUI4CxAM7FL6KoEd7FxpnXR7RKXYcUStl+jFjNWvl//BNmnDUP/87aHXiz7plk
 TJWoHYzyQx0x/amg3M8McW4Zz7///StKOCMI7LJab6tPdIahj++rB2LE8dWSmMrSDKfpq
 QdHNjUFnPe0JPU1wIUViim6f8HQiExDZ3lCp4WmF2EikjhUHhhG1mDHFys0Qvcz+SECnu
 YSD7fFc4GzYiE7vWBcSeOaYqlaT+8ndmtKxAZePg00tl7R43szN8ExnbwTepCmo+A9g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798560896;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=rNCLkPZgVDciaqon7sa9ofsWtxcWo+I5ZQPlW1XOcXE=;
 b=o/U0S1+G2lpnOx7Z8wLJhcatlpo4Thk+dnMuRt5AhMbUaJxjy8bbZnhEmPgMrjgGMBIU
 V+wiYTFQIujoG5NzcI9YvfnvL+HZXtIY+ZO54XMIzS5L8nzHEoxmZ5QY1lJHxoOruV5bg
 3qcEZSRMMFTrwfAToSYGznH5NkkvG9wTz0dHCj3sqW0G9jBa2vDHCmjgINVS+wvXyx12U
 ZkvS6wdc9c0Ut4fvzCOdrltqLoF91ZTNiYR25ZZKy6xyHnjeFem52Xe4OZXt3ydYdY22g
 RcZ1WNKra1MEbU8oqHJeG3OJa+u361e01q6Eg5YCbNOtfBRvUTsGUXz6CvwyMEpyWlA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id ED9E61F000DC;
 Tue, 29 Dec 2026 16:14:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798560896;
 bh=rNCLkPZgVDciaqon7sa9ofsWtxcWo+I5ZQPlW1XOcXE=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=TNmtfeirY5A9Ji86eOhqPN9/iTMzl/tfZA+5pR96BlFgMyXDQt2eRdJbBGC2uRYHX
 wVq0dXn+Rfkny5vB9sG6n4ThTaO3pIRdmkyQDtqgNQDKkn8HEV0UFnA2PFqJveJpU8
 AGowRtaeGa5YWNEMgHS1pVJX0ttRbO5t/R4nrPO3Xs2yvyh293QBb5jBW2660mPE95
 0myiad6swqupOIF5dvh6ZnOlENog89GJyo5oqrYKbyAaosdevRkHxccFiN28zjIdZc
 l9mMyoKeSJ60hIjGEvrtt07iP9m9hC0n07MQFa8YD+n2nAinu5r7Atr1AoJri/KtQZ
 EQgfKg8ubCMNw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 751455874C;
 Tue, 29 Dec 2026 16:14:54 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:14:33 +0200
Subject: [PATCH v2 08/10] drm/msm/dp: guard subconnector setup on the
 connector type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-drm-msm-bridge-connectors-v2-8-24c961ad07cc@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1699;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ydb96K5qOAKm/iocJNfv90rcoaifQzqLHthQ0F6qmfY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM9x380L2owKVD5gu3UZQ/PPH/6IfdP+NKVpdY
 wTMI1r/EdaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPcdwAKCRCLPIo+Aiko
 1dN/CACQhBZ6E+7QR8FCbxGVFp+ks5QDBtHVLLWOnfVZgLrGvlj57/r6V54tWTW4kFpNbXj3ni1
 sIcx1LSzvGdRZX+i4VmhEZNuoLmiuo955j6a9YwlaCW13WC8D2WnTVrhLzcNztBoYFkB1OP6H+/
 FocxearcNSvIgQMUZBRI0o2Eznjcw+yBbRuAR8f7+2efASoiN8GHJPR6WyLxVhUy3vZ0yr6zvKm
 bA9VNpcN+6Nu5KS6Xlf+wXaO49Bvij689EOETMh4f0xPmYe28NVpXg1fryYTsGtlCXietl0rvmu
 sfd3AxtfG03QE9AXvJBvhE+rlWK37DXvFycjcGZLgCfiSEP7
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

The DP subconnector property is only attached to DisplayPort connectors,
but the msm DP code updates it on every non-eDP output. Besides eDP,
the DP controller can also drive an HDMI output through a DP-to-HDMI
bridge. Such a sink is not eDP either, so the code updates a property
its connector doesn't have.

Key the DP subconnector updates off the connector type
(DRM_MODE_CONNECTOR_DisplayPort) instead, matching the condition under
which the property gets attached.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index a24c8effb6ee..d81f1f847f41 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -299,7 +299,7 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 
 	msm_dp_link_process_request(dp->link);
 
-	if (!dp->msm_dp_display.is_edp)
+	if (connector->connector_type == DRM_MODE_CONNECTOR_DisplayPort)
 		drm_dp_set_subconnector_property(connector,
 						 connector_status_connected,
 						 dp->panel->dpcd,
@@ -498,7 +498,7 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 	 * We don't need separate work for disconnect as
 	 * connect/attention interrupts are disabled
 	 */
-	if (!dp->msm_dp_display.is_edp)
+	if (dp->msm_dp_display.connector->connector_type == DRM_MODE_CONNECTOR_DisplayPort)
 		drm_dp_set_subconnector_property(dp->msm_dp_display.connector,
 						 connector_status_disconnected,
 						 dp->panel->dpcd,

-- 
2.47.3


