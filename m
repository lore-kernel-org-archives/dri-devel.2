Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49229606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:05:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PZWzt8Bq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B14E10F692;
	Mon, 21 Dec 2026 14:05:11 +0000 (UTC)
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com
 [209.85.221.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 08C5210F680
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:04:59 +0000 (UTC)
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-491f34b4e0fso2110897f8f.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 06:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797861897; x=1798466697; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wU6wnk76HDHht6h4BMT/Trou7IJkoaiLAI+F4kEV7dk=;
 b=PZWzt8BqpaIFIYG6X3FzR6RrnhQYnSVumOT1m2WFu8DTjx/uL4fWydkQZKqxNsAvkh
 faavgQrGnJHxdxlenz87oR1wIWAnE+NNA/+/KF25RntvLbQkat9+sxF+QrCmCZwlTaky
 UIVNBCB0LqzHXCMRmai88nvO5kH5gM9Wqf9BTAs1pXCCgdaSCA5G3Dmok+cxVy0SZJK5
 5xXj2WZIWfW/l8xBLyt1cwyt/Pks6uIINI/qHjjYHhvCIj4kdcutgd+paG5Jypms1lSQ
 gL6EwSL1KpaV38V02ue5CXikIEdAmL8q8w2ZB8+K2JNe6l6c7SAO3GHal8R4UbMBiZXy
 FTEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797861897; x=1798466697;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=wU6wnk76HDHht6h4BMT/Trou7IJkoaiLAI+F4kEV7dk=;
 b=aA0pu+tBM9npAbpOO9Ip1GotBnkhLWTitFkOQZPSTUNg+Z/BLWC58lXEZtAqzkPtlG
 ow1iMpSpQG0d6jWM3mdOiMQco6/E3XnR7UfcDvk0ADJjzPrFT8tXdjdUSUbGqL9JweCl
 Ok/a8mNs8eh62JmLMUZxxGL76k4SVIL6IxaP7Fx5dQtfGXER9ldC0yqIkwKBrfeZnsHD
 NOBK5R416b4sG7LAygLyGmJPi/1figJUqhofpvDIdOdceOIuo0+Eitk+S8307ZySh0Br
 V2aqpCVBr3+sIvPk8qj6Q0IInRs087pBF0heHsFwvaRmP5y0SiHmUdyLfRfEZO9Pmtzg
 HOzg==
X-Forwarded-Encrypted: i=1;
 AL+hErGElIfQ4mwyBCUvIgFQsaJNd0yT76w6r/JCtycVqO08yfrVE8tvZ3Pz/A8lberfaYyZz/Doh+yN69Q=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHIpIxF/DYbKIC6mstxJ8xGh+JBRVgEslDoZW13fEuMI9BsL3MD
 DsY7DbezIvawZlQlZ6RzVllOXspENd6f9CzF6rHQK4WfBSTC42VjaOdT
X-Gm-Gg: AZFdTZe6MbmeQlZac7CK4ZQpWrAIy+2s8Tjw+I726ndnUe4LPkOJmF1Xbqwd/T92+Fk
 47DVRLhi0LYnyEAaMWlFITpRZNoosbz+mAN0qVe2thLcQUwS09seQ6txSDlk0VV2quNmuknrynG
 Co3k8fhDx+IMIr6c7MdP42s9n806TxYPkzyAS2PAUQ67GMGPSUmpNshAow1mtk4RQezHrUugx6B
 y4CWYBtiPNEJaqcQZDXUebMq2KK/U+3mi/N0sl56JLh/eAMkTbBiqGv1psOxx5PJxqOhfYvs0ja
 vwN4njxjUPQkLMmnxy9MzeIAV9vh/e/+hoIBvyGSvnDzUs0fAaVopHZVw1xaS4jgfd4y6pv3atd
 gxjbXjGjnkmUPHoLvwViP8b/0Q+XHULAZxF2L75l49pFchHrtFFXsRP8WVLRtwsCk/n1h+8LYEp
 o6nyLILHrdlWClAG1Ew0V8DaFmT68RodTdYE/qggY2i6T1xkt2l4nBXdffUA5WdEWgbh1MuW0lH
 AWksb3D/pQ453U8hJ0ljAaGBF1VVW/zV/VxjJfKmpxn0oS+B7j+MukpNaJhMw+OcaR3y5TRJUJK
 ueBwVDGCjG1Os6bmuaFSKbpwRsWL6Ca68TAoNNUfMo6qb912vVKTVcHGtRCviTzI1bj8TlTbIQq
 3E09DC4w/bRTtgQBdlv0eNsh5GiPsxB5Z
X-Received: by 2002:a05:6000:1885:b0:4ba:e268:831a with SMTP id
 ffacd0b85a97d-4eeded8be98mr13748903f8f.6.1797861897089; 
 Mon, 21 Dec 2026 06:04:57 -0800 (PST)
Received: from michalis-linux (adsl-75.176.58.251.tellas.gr. [176.58.251.75])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee0f460ecsm17528025f8f.14.2026.12.21.06.04.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 06:04:56 -0800 (PST)
From: Michail Tatas <michail.tatas@gmail.com>
To: Icenowy Zheng <icenowy@aosc.io>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>
Cc: Michail Tatas <michail.tatas@gmail.com>,
 Douglas Anderson <dianders@chromium.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] drm/panel: feixin-k101-im2ba02: Inline init sequence
Date: Mon, 21 Dec 2026 16:04:38 +0200
Message-ID: <20261221140439.916486-4-michail.tatas@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221140439.916486-1-michail.tatas@gmail.com>
References: <20261221140439.916486-1-michail.tatas@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNWANTED_LANGUAGE_BODY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the init command table with an init function. Use
mipi_dsi_dcs_set_tear_on_multi() for the tear-on command and drop the
timed_cmds array. While at it, use lower case hex consistently.

Signed-off-by: Michail Tatas <michail.tatas@gmail.com>
---
 .../gpu/drm/panel/panel-feixin-k101-im2ba02.c | 483 +++++++++---------
 1 file changed, 234 insertions(+), 249 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c b/drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c
index 982e1e391e67..5d56567c0a17 100644
--- a/drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c
+++ b/drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c
@@ -12,7 +12,7 @@
 #include <drm/drm_modes.h>
 #include <drm/drm_panel.h>
 
-#define K101_IM2BA02_INIT_CMD_LEN	2
+#include <video/mipi_display.h>
 
 static const char * const regulator_names[] = {
 	"dvdd",
@@ -33,279 +33,270 @@ static inline struct k101_im2ba02 *panel_to_k101_im2ba02(struct drm_panel *panel
 	return container_of(panel, struct k101_im2ba02, panel);
 }
 
-struct k101_im2ba02_init_cmd {
-	u8 data[K101_IM2BA02_INIT_CMD_LEN];
-};
-
-static const struct k101_im2ba02_init_cmd k101_im2ba02_init_cmds[] = {
+static void k101_im2ba02_init(struct mipi_dsi_multi_context *ctx)
+{
 	/* Switch to page 0 */
-	{ .data = { 0xE0, 0x00 } },
+	mipi_dsi_dcs_write_seq_multi(ctx, 0xe0, 0x00);
 
 	/* Seems to be some password */
-	{ .data = { 0xE1, 0x93} },
-	{ .data = { 0xE2, 0x65 } },
-	{ .data = { 0xE3, 0xF8 } },
+	mipi_dsi_dcs_write_seq_multi(ctx, 0xe1, 0x93);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0xe2, 0x65);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0xe3, 0xf8);
 
 	/* Lane number, 0x02 - 3 lanes, 0x03 - 4 lanes */
-	{ .data = { 0x80, 0x03 } },
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x80, 0x03);
 
 	/* Sequence control */
-	{ .data = { 0x70, 0x02 } },
-	{ .data = { 0x71, 0x23 } },
-	{ .data = { 0x72, 0x06 } },
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x70, 0x02);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x71, 0x23);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x72, 0x06);
 
 	/* Switch to page 1 */
-	{ .data = { 0xE0, 0x01 } },
+	mipi_dsi_dcs_write_seq_multi(ctx, 0xe0, 0x01);
 
 	/* Set VCOM */
-	{ .data = { 0x00, 0x00 } },
-	{ .data = { 0x01, 0x66 } },
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x00, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x01, 0x66);
 	/* Set VCOM_Reverse */
-	{ .data = { 0x03, 0x00 } },
-	{ .data = { 0x04, 0x25 } },
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x03, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x04, 0x25);
 
 	/* Set Gamma Power, VG[MS][PN] */
-	{ .data = { 0x17, 0x00 } },
-	{ .data = { 0x18, 0x6D } },
-	{ .data = { 0x19, 0x00 } },
-	{ .data = { 0x1A, 0x00 } },
-	{ .data = { 0x1B, 0xBF } }, /* VGMN = -4.5V */
-	{ .data = { 0x1C, 0x00 } },
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x17, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x18, 0x6d);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x19, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x1a, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x1b, 0xbf); /* VGMN = -4.5V */
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x1c, 0x00);
 
 	/* Set Gate Power */
-	{ .data = { 0x1F, 0x3E } }, /* VGH_R = 15V */
-	{ .data = { 0x20, 0x28 } }, /* VGL_R = -11V */
-	{ .data = { 0x21, 0x28 } }, /* VGL_R2 = -11V */
-	{ .data = { 0x22, 0x0E } }, /* PA[6:4] = 0, PA[0] = 0 */
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x1f, 0x3e); /* VGH_R = 15V */
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x20, 0x28); /* VGL_R = -11V */
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x21, 0x28); /* VGL_R2 = -11V */
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x22, 0x0e); /* PA[6:4] = 0, PA[0] = 0 */
 
 	/* Set Panel */
-	{ .data = { 0x37, 0x09 } }, /* SS = 1, BGR = 1 */
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x37, 0x09); /* SS = 1, BGR = 1 */
 
 	/* Set RGBCYC */
-	{ .data = { 0x38, 0x04 } }, /* JDT = 100 column inversion */
-	{ .data = { 0x39, 0x08 } }, /* RGB_N_EQ1 */
-	{ .data = { 0x3A, 0x12 } }, /* RGB_N_EQ2 */
-	{ .data = { 0x3C, 0x78 } }, /* set EQ3 for TE_H */
-	{ .data = { 0x3D, 0xFF } }, /* set CHGEN_ON */
-	{ .data = { 0x3E, 0xFF } }, /* set CHGEN_OFF */
-	{ .data = { 0x3F, 0x7F } }, /* set CHGEN_OFF2 */
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x38, 0x04); /* JDT = 100 column inversion */
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x39, 0x08); /* RGB_N_EQ1 */
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x3a, 0x12); /* RGB_N_EQ2 */
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x3c, 0x78); /* set EQ3 for TE_H */
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x3d, 0xff); /* set CHGEN_ON */
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x3e, 0xff); /* set CHGEN_OFF */
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x3f, 0x7f); /* set CHGEN_OFF2 */
 
 	/* Set TCON parameter */
-	{ .data = { 0x40, 0x06 } }, /* RSO = 800 points */
-	{ .data = { 0x41, 0xA0 } }, /* LN = 1280 lines */
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x40, 0x06); /* RSO = 800 points */
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x41, 0xa0); /* LN = 1280 lines */
 
 	/* Set power voltage */
-	{ .data = { 0x55, 0x0F } }, /* DCDCM */
-	{ .data = { 0x56, 0x01 } },
-	{ .data = { 0x57, 0x69 } },
-	{ .data = { 0x58, 0x0A } },
-	{ .data = { 0x59, 0x0A } },
-	{ .data = { 0x5A, 0x45 } },
-	{ .data = { 0x5B, 0x15 } },
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x55, 0x0f); /* DCDCM */
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x56, 0x01);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x57, 0x69);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x58, 0x0a);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x59, 0x0a);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x5a, 0x45);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x5b, 0x15);
 
 	/* Set gamma */
-	{ .data = { 0x5D, 0x7C } },
-	{ .data = { 0x5E, 0x65 } },
-	{ .data = { 0x5F, 0x55 } },
-	{ .data = { 0x60, 0x49 } },
-	{ .data = { 0x61, 0x44 } },
-	{ .data = { 0x62, 0x35 } },
-	{ .data = { 0x63, 0x3A } },
-	{ .data = { 0x64, 0x23 } },
-	{ .data = { 0x65, 0x3D } },
-	{ .data = { 0x66, 0x3C } },
-	{ .data = { 0x67, 0x3D } },
-	{ .data = { 0x68, 0x5D } },
-	{ .data = { 0x69, 0x4D } },
-	{ .data = { 0x6A, 0x56 } },
-	{ .data = { 0x6B, 0x48 } },
-	{ .data = { 0x6C, 0x45 } },
-	{ .data = { 0x6D, 0x38 } },
-	{ .data = { 0x6E, 0x25 } },
-	{ .data = { 0x6F, 0x00 } },
-	{ .data = { 0x70, 0x7C } },
-	{ .data = { 0x71, 0x65 } },
-	{ .data = { 0x72, 0x55 } },
-	{ .data = { 0x73, 0x49 } },
-	{ .data = { 0x74, 0x44 } },
-	{ .data = { 0x75, 0x35 } },
-	{ .data = { 0x76, 0x3A } },
-	{ .data = { 0x77, 0x23 } },
-	{ .data = { 0x78, 0x3D } },
-	{ .data = { 0x79, 0x3C } },
-	{ .data = { 0x7A, 0x3D } },
-	{ .data = { 0x7B, 0x5D } },
-	{ .data = { 0x7C, 0x4D } },
-	{ .data = { 0x7D, 0x56 } },
-	{ .data = { 0x7E, 0x48 } },
-	{ .data = { 0x7F, 0x45 } },
-	{ .data = { 0x80, 0x38 } },
-	{ .data = { 0x81, 0x25 } },
-	{ .data = { 0x82, 0x00 } },
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x5d, 0x7c);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x5e, 0x65);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x5f, 0x55);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x60, 0x49);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x61, 0x44);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x62, 0x35);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x63, 0x3a);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x64, 0x23);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x65, 0x3d);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x66, 0x3c);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x67, 0x3d);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x68, 0x5d);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x69, 0x4d);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x6a, 0x56);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x6b, 0x48);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x6c, 0x45);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x6d, 0x38);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x6e, 0x25);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x6f, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x70, 0x7c);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x71, 0x65);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x72, 0x55);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x73, 0x49);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x74, 0x44);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x75, 0x35);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x76, 0x3a);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x77, 0x23);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x78, 0x3d);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x79, 0x3c);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x7a, 0x3d);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x7b, 0x5d);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x7c, 0x4d);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x7d, 0x56);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x7e, 0x48);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x7f, 0x45);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x80, 0x38);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x81, 0x25);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x82, 0x00);
 
 	/* Switch to page 2, for GIP */
-	{ .data = { 0xE0, 0x02 } },
-
-	{ .data = { 0x00, 0x1E } },
-	{ .data = { 0x01, 0x1E } },
-	{ .data = { 0x02, 0x41 } },
-	{ .data = { 0x03, 0x41 } },
-	{ .data = { 0x04, 0x43 } },
-	{ .data = { 0x05, 0x43 } },
-	{ .data = { 0x06, 0x1F } },
-	{ .data = { 0x07, 0x1F } },
-	{ .data = { 0x08, 0x1F } },
-	{ .data = { 0x09, 0x1F } },
-	{ .data = { 0x0A, 0x1E } },
-	{ .data = { 0x0B, 0x1E } },
-	{ .data = { 0x0C, 0x1F } },
-	{ .data = { 0x0D, 0x47 } },
-	{ .data = { 0x0E, 0x47 } },
-	{ .data = { 0x0F, 0x45 } },
-	{ .data = { 0x10, 0x45 } },
-	{ .data = { 0x11, 0x4B } },
-	{ .data = { 0x12, 0x4B } },
-	{ .data = { 0x13, 0x49 } },
-	{ .data = { 0x14, 0x49 } },
-	{ .data = { 0x15, 0x1F } },
-
-	{ .data = { 0x16, 0x1E } },
-	{ .data = { 0x17, 0x1E } },
-	{ .data = { 0x18, 0x40 } },
-	{ .data = { 0x19, 0x40 } },
-	{ .data = { 0x1A, 0x42 } },
-	{ .data = { 0x1B, 0x42 } },
-	{ .data = { 0x1C, 0x1F } },
-	{ .data = { 0x1D, 0x1F } },
-	{ .data = { 0x1E, 0x1F } },
-	{ .data = { 0x1F, 0x1f } },
-	{ .data = { 0x20, 0x1E } },
-	{ .data = { 0x21, 0x1E } },
-	{ .data = { 0x22, 0x1f } },
-	{ .data = { 0x23, 0x46 } },
-	{ .data = { 0x24, 0x46 } },
-	{ .data = { 0x25, 0x44 } },
-	{ .data = { 0x26, 0x44 } },
-	{ .data = { 0x27, 0x4A } },
-	{ .data = { 0x28, 0x4A } },
-	{ .data = { 0x29, 0x48 } },
-	{ .data = { 0x2A, 0x48 } },
-	{ .data = { 0x2B, 0x1f } },
-
-	{ .data = { 0x2C, 0x1F } },
-	{ .data = { 0x2D, 0x1F } },
-	{ .data = { 0x2E, 0x42 } },
-	{ .data = { 0x2F, 0x42 } },
-	{ .data = { 0x30, 0x40 } },
-	{ .data = { 0x31, 0x40 } },
-	{ .data = { 0x32, 0x1E } },
-	{ .data = { 0x33, 0x1E } },
-	{ .data = { 0x34, 0x1F } },
-	{ .data = { 0x35, 0x1F } },
-	{ .data = { 0x36, 0x1E } },
-	{ .data = { 0x37, 0x1E } },
-	{ .data = { 0x38, 0x1F } },
-	{ .data = { 0x39, 0x48 } },
-	{ .data = { 0x3A, 0x48 } },
-	{ .data = { 0x3B, 0x4A } },
-	{ .data = { 0x3C, 0x4A } },
-	{ .data = { 0x3D, 0x44 } },
-	{ .data = { 0x3E, 0x44 } },
-	{ .data = { 0x3F, 0x46 } },
-	{ .data = { 0x40, 0x46 } },
-	{ .data = { 0x41, 0x1F } },
-
-	{ .data = { 0x42, 0x1F } },
-	{ .data = { 0x43, 0x1F } },
-	{ .data = { 0x44, 0x43 } },
-	{ .data = { 0x45, 0x43 } },
-	{ .data = { 0x46, 0x41 } },
-	{ .data = { 0x47, 0x41 } },
-	{ .data = { 0x48, 0x1E } },
-	{ .data = { 0x49, 0x1E } },
-	{ .data = { 0x4A, 0x1E } },
-	{ .data = { 0x4B, 0x1F } },
-	{ .data = { 0x4C, 0x1E } },
-	{ .data = { 0x4D, 0x1E } },
-	{ .data = { 0x4E, 0x1F } },
-	{ .data = { 0x4F, 0x49 } },
-	{ .data = { 0x50, 0x49 } },
-	{ .data = { 0x51, 0x4B } },
-	{ .data = { 0x52, 0x4B } },
-	{ .data = { 0x53, 0x45 } },
-	{ .data = { 0x54, 0x45 } },
-	{ .data = { 0x55, 0x47 } },
-	{ .data = { 0x56, 0x47 } },
-	{ .data = { 0x57, 0x1F } },
-
-	{ .data = { 0x58, 0x10 } },
-	{ .data = { 0x59, 0x00 } },
-	{ .data = { 0x5A, 0x00 } },
-	{ .data = { 0x5B, 0x30 } },
-	{ .data = { 0x5C, 0x02 } },
-	{ .data = { 0x5D, 0x40 } },
-	{ .data = { 0x5E, 0x01 } },
-	{ .data = { 0x5F, 0x02 } },
-	{ .data = { 0x60, 0x30 } },
-	{ .data = { 0x61, 0x01 } },
-	{ .data = { 0x62, 0x02 } },
-	{ .data = { 0x63, 0x6A } },
-	{ .data = { 0x64, 0x6A } },
-	{ .data = { 0x65, 0x05 } },
-	{ .data = { 0x66, 0x12 } },
-	{ .data = { 0x67, 0x74 } },
-	{ .data = { 0x68, 0x04 } },
-	{ .data = { 0x69, 0x6A } },
-	{ .data = { 0x6A, 0x6A } },
-	{ .data = { 0x6B, 0x08 } },
-
-	{ .data = { 0x6C, 0x00 } },
-	{ .data = { 0x6D, 0x04 } },
-	{ .data = { 0x6E, 0x04 } },
-	{ .data = { 0x6F, 0x88 } },
-	{ .data = { 0x70, 0x00 } },
-	{ .data = { 0x71, 0x00 } },
-	{ .data = { 0x72, 0x06 } },
-	{ .data = { 0x73, 0x7B } },
-	{ .data = { 0x74, 0x00 } },
-	{ .data = { 0x75, 0x07 } },
-	{ .data = { 0x76, 0x00 } },
-	{ .data = { 0x77, 0x5D } },
-	{ .data = { 0x78, 0x17 } },
-	{ .data = { 0x79, 0x1F } },
-	{ .data = { 0x7A, 0x00 } },
-	{ .data = { 0x7B, 0x00 } },
-	{ .data = { 0x7C, 0x00 } },
-	{ .data = { 0x7D, 0x03 } },
-	{ .data = { 0x7E, 0x7B } },
-
-	{ .data = { 0xE0, 0x04 } },
-	{ .data = { 0x2B, 0x2B } },
-	{ .data = { 0x2E, 0x44 } },
-
-	{ .data = { 0xE0, 0x01 } },
-	{ .data = { 0x0E, 0x01 } },
-
-	{ .data = { 0xE0, 0x03 } },
-	{ .data = { 0x98, 0x2F } },
-
-	{ .data = { 0xE0, 0x00 } },
-	{ .data = { 0xE6, 0x02 } },
-	{ .data = { 0xE7, 0x02 } },
-
-	{ .data = { 0x11, 0x00 } },
-};
-
-static const struct k101_im2ba02_init_cmd timed_cmds[] = {
-	{ .data = { 0x29, 0x00 } },
-	{ .data = { 0x35, 0x00 } },
-};
+	mipi_dsi_dcs_write_seq_multi(ctx, 0xe0, 0x02);
+
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x00, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x01, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x02, 0x41);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x03, 0x41);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x04, 0x43);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x05, 0x43);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x06, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x07, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x08, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x09, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x0a, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x0b, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x0c, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x0d, 0x47);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x0e, 0x47);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x0f, 0x45);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x10, 0x45);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x11, 0x4b);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x12, 0x4b);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x13, 0x49);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x14, 0x49);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x15, 0x1f);
+
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x16, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x17, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x18, 0x40);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x19, 0x40);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x1a, 0x42);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x1b, 0x42);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x1c, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x1d, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x1e, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x1f, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x20, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x21, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x22, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x23, 0x46);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x24, 0x46);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x25, 0x44);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x26, 0x44);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x27, 0x4a);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x28, 0x4a);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x29, 0x48);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x2a, 0x48);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x2b, 0x1f);
+
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x2c, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x2d, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x2e, 0x42);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x2f, 0x42);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x30, 0x40);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x31, 0x40);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x32, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x33, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x34, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x35, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x36, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x37, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x38, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x39, 0x48);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x3a, 0x48);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x3b, 0x4a);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x3c, 0x4a);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x3d, 0x44);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x3e, 0x44);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x3f, 0x46);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x40, 0x46);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x41, 0x1f);
+
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x42, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x43, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x44, 0x43);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x45, 0x43);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x46, 0x41);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x47, 0x41);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x48, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x49, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x4a, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x4b, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x4c, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x4d, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x4e, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x4f, 0x49);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x50, 0x49);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x51, 0x4b);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x52, 0x4b);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x53, 0x45);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x54, 0x45);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x55, 0x47);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x56, 0x47);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x57, 0x1f);
+
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x58, 0x10);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x59, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x5a, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x5b, 0x30);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x5c, 0x02);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x5d, 0x40);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x5e, 0x01);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x5f, 0x02);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x60, 0x30);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x61, 0x01);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x62, 0x02);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x63, 0x6a);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x64, 0x6a);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x65, 0x05);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x66, 0x12);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x67, 0x74);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x68, 0x04);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x69, 0x6a);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x6a, 0x6a);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x6b, 0x08);
+
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x6c, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x6d, 0x04);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x6e, 0x04);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x6f, 0x88);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x70, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x71, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x72, 0x06);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x73, 0x7b);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x74, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x75, 0x07);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x76, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x77, 0x5d);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x78, 0x17);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x79, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x7a, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x7b, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x7c, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x7d, 0x03);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x7e, 0x7b);
+
+	mipi_dsi_dcs_write_seq_multi(ctx, 0xe0, 0x04);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x2b, 0x2b);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x2e, 0x44);
+
+	mipi_dsi_dcs_write_seq_multi(ctx, 0xe0, 0x01);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x0e, 0x01);
+
+	mipi_dsi_dcs_write_seq_multi(ctx, 0xe0, 0x03);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x98, 0x2f);
+
+	mipi_dsi_dcs_write_seq_multi(ctx, 0xe0, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0xe6, 0x02);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0xe7, 0x02);
+
+	mipi_dsi_dcs_write_seq_multi(ctx, MIPI_DCS_EXIT_SLEEP_MODE, 0x00);
+}
 
 static int k101_im2ba02_prepare(struct drm_panel *panel)
 {
 	struct k101_im2ba02 *ctx = panel_to_k101_im2ba02(panel);
 	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
-	unsigned int i;
 	int ret;
 
 	ret = regulator_bulk_enable(ARRAY_SIZE(ctx->supplies), ctx->supplies);
@@ -323,12 +314,7 @@ static int k101_im2ba02_prepare(struct drm_panel *panel)
 	gpiod_set_value(ctx->reset, 1);
 	msleep(200);
 
-	for (i = 0; i < ARRAY_SIZE(k101_im2ba02_init_cmds); i++) {
-		const struct k101_im2ba02_init_cmd *cmd = &k101_im2ba02_init_cmds[i];
-
-		mipi_dsi_dcs_write_buffer_multi(&dsi_ctx, cmd->data, K101_IM2BA02_INIT_CMD_LEN);
-	}
-
+	k101_im2ba02_init(&dsi_ctx);
 	if (dsi_ctx.accum_err)
 		goto powerdown;
 
@@ -345,13 +331,12 @@ static int k101_im2ba02_prepare(struct drm_panel *panel)
 static int k101_im2ba02_enable(struct drm_panel *panel)
 {
 	struct k101_im2ba02 *ctx = panel_to_k101_im2ba02(panel);
-	const struct k101_im2ba02_init_cmd *cmd = &timed_cmds[1];
 	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
 
 	mipi_dsi_msleep(&dsi_ctx, 150);
 	mipi_dsi_dcs_set_display_on_multi(&dsi_ctx);
 	mipi_dsi_msleep(&dsi_ctx, 50);
-	mipi_dsi_dcs_write_buffer_multi(&dsi_ctx, cmd->data, K101_IM2BA02_INIT_CMD_LEN);
+	mipi_dsi_dcs_set_tear_on_multi(&dsi_ctx, MIPI_DSI_DCS_TEAR_MODE_VBLANK);
 
 	return dsi_ctx.accum_err;
 }
-- 
2.43.0

