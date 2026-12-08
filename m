Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0AF5606A33E
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 07:54:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=jrCuwwco
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2359810E177;
	Tue,  8 Dec 2026 07:54:14 +0000 (UTC)
Received: from cp2.siel.si (cp2.siel.si [46.19.12.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B9E810E177
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 07:54:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=norik.com; 
 s=default;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=W56Re8tyBGBJKkCXKvNv+zr/OeGoctP6yBDiAaWlZjw=; b=jrCuwwcobp3IjFn6RSYq3Q7qSx
 D6Tnsm3Ad2hlVy4Vn6nfJR5E5WgUSnitUyQQwjs5k1yKnRNeh8SwG2uWy9B1kQNjPdi7E8VT/Xnun
 ZFtGgirZYyVkDNvFGENNH5ej1qy/AaxDz9EMoQRCSYBIxgQBS8HGVLAaeCVLJaZ51c5VvBw6a1/Mp
 dys3vB4vDbYtqhRsi6QWWcSD+1O0qf+PNPs1TbO7m12Dcs9x2PpZlDWYi6UAX/sBlk8ls9OXbhztS
 +HfsY66NzBjluPKMpFt8Wx9HBV2nN2hkA+rYEYRyNo1wPYYj+2cBN6lHMsI5ttml1QRUqhKSdVany
 D69DpbcA==;
Received: from 89-212-21-243.static.t-2.net ([89.212.21.243]:37664
 helo=and-HP-Z4..)
 by cp2.siel.si with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.100.3) (envelope-from <andrej.picej@norik.com>)
 id 1xaq1X-0000000GtRY-23Ov; Tue, 08 Dec 2026 08:54:05 +0100
From: Andrej Picej <andrej.picej@norik.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, kernel@pengutronix.de,
 Fabio Estevam <festevam@gmail.com>,
 Nathan Morrisson <nmorrisson@phytec.com>, Yannic Moog <y.moog@phytec.de>,
 Yashwanth Varakala <y.varakala@phytec.de>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 upstream@lists.phytec.de, Andrej Picej <andrej.picej@norik.com>
Subject: [PATCH 1/3] drm/panel: simple: Use datasheet timings for POWERTIP
 PH128800T006-ZHC01
Date: Tue,  8 Dec 2026 08:53:39 +0100
Message-Id: <20261208075341.1718159-2-andrej.picej@norik.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208075341.1718159-1-andrej.picej@norik.com>
References: <20261208075341.1718159-1-andrej.picej@norik.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse,
 please include it with any abuse report
X-AntiAbuse: Primary Hostname - cp2.siel.si
X-AntiAbuse: Original Domain - lists.freedesktop.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - norik.com
X-Get-Message-Sender-Via: cp2.siel.si: authenticated_id: andrej.picej@norik.com
X-Authenticated-Sender: cp2.siel.si: andrej.picej@norik.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PH128800T006-ZHC01 mode runs at 66.5 MHz with 1368x824 total, which
is below the minimum values of the panel datasheet [1] (Ed.003):
70.0/72.4/76.6 MHz pixel clock, 1410/1440/1470 horizontal and
828/838/868 vertical total.

Describe the panel with a display_timing using the datasheet values. The
datasheet gives only the totals, so the porch and sync lengths are the
ones of the EDT ETML1010G3DRA, which has the same totals. With a
display_timing, panel-simple also accepts a panel-timing node in the
device tree.

[1] https://www.tme.eu/Document/cc3eeaa0c96a5ed98ea714eb7a1bab84/PH128800T006-ZHC01+%281%29.pdf

Signed-off-by: Andrej Picej <andrej.picej@norik.com>
---
 drivers/gpu/drm/panel/panel-simple.c | 27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-simple.c b/drivers/gpu/drm/panel/panel-simple.c
index a944c34642dc..3447c63f54c5 100644
--- a/drivers/gpu/drm/panel/panel-simple.c
+++ b/drivers/gpu/drm/panel/panel-simple.c
@@ -4189,22 +4189,23 @@ static const struct panel_desc powertip_ph128800t004_zza01 = {
 	.connector_type = DRM_MODE_CONNECTOR_LVDS,
 };
 
-static const struct drm_display_mode powertip_ph128800t006_zhc01_mode = {
-	.clock = 66500,
-	.hdisplay = 1280,
-	.hsync_start = 1280 + 12,
-	.hsync_end = 1280 + 12 + 20,
-	.htotal = 1280 + 12 + 20 + 56,
-	.vdisplay = 800,
-	.vsync_start = 800 + 1,
-	.vsync_end = 800 + 1 + 3,
-	.vtotal = 800 + 1 + 3 + 20,
-	.flags = DRM_MODE_FLAG_PHSYNC | DRM_MODE_FLAG_PVSYNC,
+static const struct display_timing powertip_ph128800t006_zhc01_timing = {
+	.pixelclock = { 70000000, 72400000, 76600000 },
+	.hactive = { 1280, 1280, 1280 },
+	.hfront_porch = { 42, 72, 102 },
+	.hback_porch = { 86, 86, 86 },
+	.hsync_len = { 2, 2, 2 },
+	.vactive = { 800, 800, 800 },
+	.vfront_porch = { 5, 15, 45 },
+	.vback_porch = { 21, 21, 21 },
+	.vsync_len = { 2, 2, 2 },
+	.flags = DISPLAY_FLAGS_HSYNC_HIGH | DISPLAY_FLAGS_VSYNC_HIGH |
+		 DISPLAY_FLAGS_DE_HIGH,
 };
 
 static const struct panel_desc powertip_ph128800t006_zhc01 = {
-	.modes = &powertip_ph128800t006_zhc01_mode,
-	.num_modes = 1,
+	.timings = &powertip_ph128800t006_zhc01_timing,
+	.num_timings = 1,
 	.bpc = 8,
 	.size = {
 		.width = 216,
-- 
2.34.1

