Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A405B606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 10:52:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D7zb5SbX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0E98510EBCA;
	Thu, 24 Dec 2026 10:52:04 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5BCB310EBCE
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 10:51:44 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BO93bYe1951133; Thu, 24 Dec 2026 10:51:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 o6iJCJ6RFXuih4LDHSne6yATzA7WTklOGumCN77GTJM=; b=D7zb5SbXyR/BD2Mb
 Bg9/Y7vgHWuf0yCyqUuqFAwDkAnAH9Z9iS/EfCgpnvGpASNeFp/AI5oTqJf9RgCQ
 QVz2jD+wHLEGAHYdfujeMQVwuYSblG7GBGMdQciwHz6WQUr8MjNYtg9lYuzuwJr8
 B0V7pArsKnQOW8heRq92YMrttIyaojXUhqQ0bknOsyr5IVo45tJ2gth5OftcyE5S
 BoDNZLvbkPMPEbq0GE9PUt0wrRlxgmGiJBBD83uAjA/lpg6Y+/adnlEWR4yqbnZG
 jAC06zM/2Hblf4IbTcWXiSfcry1gZQr02aJolH1bFKZ5R1txYkW5xtc6j0yGxL82
 k6kcXQ==
Received: from apblrppmta02.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrrpd9tmc-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 24 Dec 2026 10:51:39 +0000 (GMT)
Received: from pps.filterd (apblrppmta02.qualcomm.com [127.0.0.1])
 by APBLRPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BOApb5m2352865; Thu, 24 Dec 2026 10:51:37 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-arpisain-hyd.qualcomm.com
 [10.147.248.17])
 by APBLRPPMTA02.qualcomm.com (PPS) with ESMTPS id 6BOApaqC2352854
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 24 Dec 2026 10:51:36 +0000 (GMT)
Received: from hu-arpisain-hyd.qualcomm.com (localhost [127.0.0.1])
 by hu-devc-hyd-u22-c.qualcomm.com (Postfix) with ESMTP id 9AA69633;
 Thu, 24 Dec 2026 16:21:36 +0530 (+0530)
From: Arpit Saini <arpit.saini@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 16:21:36 +0530
Subject: [PATCH v3 2/2] drm/panel: ili7807s: Add WLED supply
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-wled-supply-series-v3-2-4ba7851bb5b0@oss.qualcomm.com>
References: <20261224-wled-supply-series-v3-0-4ba7851bb5b0@oss.qualcomm.com>
In-Reply-To: <20261224-wled-supply-series-v3-0-4ba7851bb5b0@oss.qualcomm.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Arpit Saini <arpit.saini@oss.qualcomm.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 devicetree@vger.kernel.org, rajeevny@qti.qualcomm.com,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798109496; l=3866;
 i=arpit.saini@oss.qualcomm.com; s=20260929; h=from:subject:message-id;
 bh=qRE73X/pp/qO8sDtvp6podfI4bIvHF8HiVMNsWBKcZE=;
 b=E3CIuNwX7yjshS8309M0oH605BnHnWs2hALumLP2YVBN43Go+ztmJPcGACewMUAhEMgTXvyeC
 momYo5VsQBXCuX6ofYG24H4b887iFs0DrNSA6Tavxw40ptIfKOH7YVe
X-Developer-Key: i=arpit.saini@oss.qualcomm.com; a=ed25519;
 pk=hAgg8uNgzV2UIXcMolGFuWsdQLeg5F/siao+So2kbBc=
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-ORIG-GUID: XC5lKJjEdFZwbr136687e5xqCVuQ7xjq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0MyBTYWx0ZWRfXxiyt4FmbBtBf
 szstonet1r25yLnue7dR0RbbQROYQi6nIajDQSsg9v63zF009XWSQ2H3AsfeFt44UmNDBLsjvde
 4S4QZ2fvC73dBcaKPZqd8gqivvb2xaa0svgQons+go30DzaUYEOvV1ehGBXEvPny+algNrmcQpK
 mkrhw8lFMt2SmElGbdktGy6Rqm9iCEXxuK4BqaKGHug137U20GHGXtqjn6TIRFCKif5RIZKEqR+
 E3F6jeFwRShb3pCstsepbCB9A+X9A5ApDrWoR1pidug3uPmcBBXRNxWmBJ4sLg606x7ZeK8/66L
 pWbo6HFzx1IY57QwI3I7hgv3uNE+TcjhQRgx5XlF6WUf8y2ORKPX0DdY3yabPWzcjmbaGplbMkZ
 2FndcTncMxH4t46CvKiN4yl8jmkkwmJOVTkRXlzAcKe/KNvUwLgWO3b4Y7YLgqzya2bVwfggWoF
 qjfLIKVkQehNGlwPKiw==
X-Authority-Analysis: v=2.4 cv=ALtcAUhV c=1 sm=1 tr=0 ts=6b2cf93c cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=6jWN8yZp3kmgb2opug4A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0MyBTYWx0ZWRfXyRHP0mauyp+t
 +D9VhQkZ146OjeiY+qTTW17U1yxfz22OHQvDKT7bqNVrMPKZBHzSC8AMpkYm5Q+CqJnj06enP8R
 AGPNXZyGgyKIhEC5jRKnI/mrR9W48ww=
X-Proofpoint-GUID: XC5lKJjEdFZwbr136687e5xqCVuQ7xjq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 malwarescore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240043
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On some boards the panel's backlight LEDs are driven by a separate
WLED driver IC whose enable input has to be asserted before the
backlight turns on, while the brightness stays under MIPI DCS control.

Get the optional wled supply when the panel registers its own DCS
backlight, and switch it from the backlight update_status() callback:
enable it before a non-zero brightness is written and disable it once
the brightness has been set to zero. The WLED driver is then only
powered while the backlight is lit, also when the backlight is blanked
or its brightness is set to zero from userspace.

Register the backlight powered off, so that a brightness write before
the first drm_panel_enable() cannot power the WLED driver while the
panel is still dark.

The supply is not requested when an external backlight device is
described in the devicetree, as that driver controls its own power.

Signed-off-by: Arpit Saini <arpit.saini@oss.qualcomm.com>
---
 drivers/gpu/drm/panel/panel-ilitek-ili7807s.c | 39 +++++++++++++++++++++++----
 1 file changed, 34 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-ilitek-ili7807s.c b/drivers/gpu/drm/panel/panel-ilitek-ili7807s.c
index 12b491b0bca4..7882290616da 100644
--- a/drivers/gpu/drm/panel/panel-ilitek-ili7807s.c
+++ b/drivers/gpu/drm/panel/panel-ilitek-ili7807s.c
@@ -31,6 +31,8 @@ struct ili7807s {
 	const struct panel_desc *desc;
 
 	struct regulator_bulk_data *supplies;
+	struct regulator *wled;
+	bool wled_enabled;
 	struct gpio_desc *reset_gpio;
 };
 
@@ -156,16 +158,34 @@ static const struct drm_panel_funcs ili7807s_panel_funcs = {
 
 static int ili7807s_bl_update_status(struct backlight_device *bl)
 {
-	struct mipi_dsi_device *dsi = bl_get_data(bl);
+	struct ili7807s *ctx = bl_get_data(bl);
+	struct mipi_dsi_device *dsi = ctx->dsi;
 	u16 brightness = backlight_get_brightness(bl);
 	int ret;
 
+	if (brightness && ctx->wled && !ctx->wled_enabled) {
+		ret = regulator_enable(ctx->wled);
+		if (ret)
+			return ret;
+
+		ctx->wled_enabled = true;
+	}
+
 	dsi->mode_flags &= ~MIPI_DSI_MODE_LPM;
 
 	ret = mipi_dsi_dcs_set_display_brightness_large(dsi, brightness);
 
 	dsi->mode_flags |= MIPI_DSI_MODE_LPM;
 
+	if (!brightness && ctx->wled_enabled) {
+		int err = regulator_disable(ctx->wled);
+
+		if (err)
+			return err;
+
+		ctx->wled_enabled = false;
+	}
+
 	return ret;
 }
 
@@ -173,16 +193,17 @@ static const struct backlight_ops ili7807s_bl_ops = {
 	.update_status = ili7807s_bl_update_status,
 };
 
-static struct backlight_device *ili7807s_create_backlight(struct mipi_dsi_device *dsi)
+static struct backlight_device *ili7807s_create_backlight(struct ili7807s *ctx)
 {
-	struct device *dev = &dsi->dev;
+	struct device *dev = &ctx->dsi->dev;
 	const struct backlight_properties props = {
 		.type           = BACKLIGHT_RAW,
 		.brightness     = 0x3fff,
 		.max_brightness = 0x3fff,
+		.power          = BACKLIGHT_POWER_OFF,
 	};
 
-	return devm_backlight_device_register(dev, dev_name(dev), dev, dsi,
+	return devm_backlight_device_register(dev, dev_name(dev), dev, ctx,
 					      &ili7807s_bl_ops, &props);
 }
 
@@ -252,7 +273,15 @@ static int ili7807s_probe(struct mipi_dsi_device *dsi)
 		return ret;
 
 	if (!ctx->panel.backlight) {
-		ctx->panel.backlight = ili7807s_create_backlight(dsi);
+		ctx->wled = devm_regulator_get_optional(dev, "wled");
+		if (IS_ERR(ctx->wled)) {
+			if (PTR_ERR(ctx->wled) != -ENODEV)
+				return dev_err_probe(dev, PTR_ERR(ctx->wled),
+						     "failed to get wled supply\n");
+			ctx->wled = NULL;
+		}
+
+		ctx->panel.backlight = ili7807s_create_backlight(ctx);
 		if (IS_ERR(ctx->panel.backlight))
 			return dev_err_probe(dev, PTR_ERR(ctx->panel.backlight),
 					     "failed to create backlight\n");

-- 
2.34.1

