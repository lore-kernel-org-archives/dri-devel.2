Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1E09606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:18:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iM3K9FIC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1313811296B;
	Wed, 16 Dec 2026 14:18:24 +0000 (UTC)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com
 [209.85.221.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BB30F112975
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 14:18:18 +0000 (UTC)
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4a358881793so1266032f8f.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 06:18:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797430697; x=1798035497; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=PEzbQ48++gG21a/FdCzTygF0e9dm6t5lVC8Xdd992/0=;
 b=iM3K9FICjErFJ0g6oKpozTet+mQnPy0VDjnTp2WeVl3tyzqoXXZp4v90Ug4izJPbvY
 zsn5w1ezG36xHvryXEL3B0rTqsGxeb/NiYxIlY4UCluYP4nzIFt05xZmTXW0qIuG7hJw
 xSOuXed+QZGdFc0x1bqcx97sXBFgKihk9zdRenW9/xV0LKk8a593VNSYXRER0hi57BnH
 q6ug7YWtMmh0xnGrFJAvrV8uQ2vLy14O9UIHlz19j+yr9LfpykRuEA/gWXE9eYZnZhHg
 3oKL3MLPx9tgVe7OmjrMkszTlt/eM9+7MDm13oxhu+BJFFOxhLvdpMH0EWmlBezJaJFw
 YdSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797430697; x=1798035497;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PEzbQ48++gG21a/FdCzTygF0e9dm6t5lVC8Xdd992/0=;
 b=y+PVL84oeBjVkNN5OLTv9ULsFFc2HoEsmeXnxky9LOjHW3aRNhcqN3RjqXX69cRmM0
 ezR6NEGL0HiwNV99cv35/9LYNRPp6JfLoJT1k35JgzUpsTH+4wvt79dtLlXLuFeZYYh6
 i88IU0ckYwBMngSdXH4+7EszjCYJfMwB84lKxe13x4rFgTPOB6tNPx79wU+eV8OoA2HY
 B412LkiQheip5BDjxJujktwInJ85qOVzPMQzxRz/TywJUqlAQoQt1+HEFhy+4sAGc89P
 nZz1ZyhqSxVTxL9A/0pLdm7MYfiz61eugZ2jeyNjafbqdGN37UFbFwUKN5HGdn1agBZS
 3jqw==
X-Forwarded-Encrypted: i=1;
 AL+hErHMAT0m9cVUT3F/dKDxMTZ+BqgHO9wAkLvN9mx0/JnFWMuFWJZSs/vWJzg2C1g74fgd+U8Dhk/2iBU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG2TTnsDQhwhrXYdEFCZWYju4Uiu1ZLgrwHd1+KrAF9o+bBArxS
 nl6AHvULlsCDQ4VRmSeGs0BN6ui/ZqFRppArU2BYXfUDVGNHEvNXUrcX
X-Gm-Gg: AZFdTZez0K4VA7XX4/LlCTZP6B16IrYNGQuAbJ8PuwciIXmIiapIIUe7mc/Mv9ZrA1R
 hzDdTo0HvfsIgc09Ozlc2E9WOx4pswbMUtWkCF5YVY2rDAoqDWSfdAHORNouOH7Eh1k3AjeSJC0
 xmnX80uIgIyT3KWYiKX5MjkXUhL5rF33EOCve/f4qkyeFLp4N1nPi4vNDDW+9wceJTMIyy3oTPL
 xVtlW8TfJXj1q6Gcc+HK+0RY+DNKQMNzo3TFmQYgrWG5Siwdpm3xBgVBd2jvzllORkCKDDsJaYJ
 wSPXm7vykpfb/agVbfBgIlufsY8/sTHnKdGSYITVhDdoO+lhk6hzwAJwlJW1CV3ZtRzsAviW3lX
 aYZorPNp/e/uqnQs+4Xd0xglrYQ/forIro9DP4Oj4zRQOCas0o6rJvOKY1aQYvEusTOFNDE9Wc3
 TgwbT/Y9fbiMIc7CE9xDYQNgxchoKVLSyMTWI3lMl0KJrltRuH7C3jAsgStzfdlI67xd3iA0fhZ
 ilnHV3PxKBb8dEsVNsvIcMxXKxID9bllzzas/39SxllHWCJLXygNu76Y+8IyOcnHzWiR9IwJkJC
 ocbTd3w3wDGdP9z46ZzbqulrtsHTubvKLucYQ+23DI3DUWSNuZGQohPL
X-Received: by 2002:a05:6000:29cd:b0:48d:f470:6b3e with SMTP id
 ffacd0b85a97d-4ea5bb7e0fdmr3903740f8f.13.1797430696782; 
 Wed, 16 Dec 2026 06:18:16 -0800 (PST)
Received: from vitor-21h1cto1ww ([2001:8a0:c4c6:f00:35f3:e36b:1495:eb04])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5848ad47sm6821509f8f.4.2026.12.16.06.18.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 06:18:15 -0800 (PST)
From: Vitor Soares <ivitro@gmail.com>
To: Liu Ying <victor.liu@nxp.com>, Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>
Cc: Vitor Soares <vitor.soares@toradex.com>, dri-devel@lists.freedesktop.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] drm/bridge: imx93-mipi-dsi: Fix D-PHY PLL VCO divider
Date: Wed, 16 Dec 2026 14:18:06 +0000
Message-ID: <20261216141806.987056-2-ivitro@gmail.com>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Vitor Soares <vitor.soares@toradex.com>

On a Toradex Lino iMX93 with the Toradex Capacitive Touch Display 7" DSI
(1024x600, 54 MHz pixel clock, 4 lanes), the panel shows no image and the
TI SN65DSI83 bridge on the display reports DSI sync errors:

  sn65dsi83 2-002c: Unexpected link status 0x80
  sn65dsi83 2-002c: reset the pipe
  sn65dsi83 2-002c: reset the pipe
  ...

The bridge error status stays at 0x81 (CHA_SYNCH_ERR, PLL_UNLOCK) and the
driver resets the pipe every second.

The driver computes M and N with Fvco_div = 8 / DIV_ROUND_UP(Fout, 80 MHz),
but the hardware divides by the Fvco_div that vco_cntl[5:4] selects from
vco_prop_map[]. The two disagree for lane rates of 160 < rate < 166,
320 < rate < 332 and 640 < rate < 662 Mbps, where the PLL then runs at
half the requested rate.

This mode requires a lane rate of 324 Mbps (54 MHz x 24 bpp / 4 lanes).
The driver programs M = 81, N = 6 for Fvco_div = 2, but vco_cntl = 0x27
selects Fvco_div = 4, so the lanes run at 162 Mbps.

Derive Fvco_div from the vco_cntl value that is programmed, so that M and
N always match the hardware divider. The Renesas R-Car DSI driver derives
the divider for R-Car V3U from vco_cntrl[5:4] in the same way. Lane rates
where the two dividers agree get the same M, N and divider as before.

Fixes: ce62f8ea7e3f ("drm/bridge: imx: Add i.MX93 MIPI DSI support")
Cc: stable@vger.kernel.org
Signed-off-by: Vitor Soares <vitor.soares@toradex.com>
---
NXP fixed the same mismatch in their downstream i.MX93 D-PHY driver,
commit 473155e2a5ad ("LF-15978 phy: imx93-mipi-dphy: Fix MIPI DPHY Fout
for some frequencies"), which also takes the divider from vco_cntrl[5:4].
---
 drivers/gpu/drm/bridge/imx/imx93-mipi-dsi.c | 33 +++++++++++----------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/bridge/imx/imx93-mipi-dsi.c b/drivers/gpu/drm/bridge/imx/imx93-mipi-dsi.c
index 6453ea779606..82534fd25b86 100644
--- a/drivers/gpu/drm/bridge/imx/imx93-mipi-dsi.c
+++ b/drivers/gpu/drm/bridge/imx/imx93-mipi-dsi.c
@@ -76,7 +76,6 @@
 #define REF_CLK_RATE_MIN		MHZ(2)
 #define FOUT_MAX			MHZ(1250)
 #define FOUT_MIN			MHZ(40)
-#define FVCO_DIV_FACTOR			MHZ(80)
 
 #define MBPS(x)				((x) * 1000000UL)
 
@@ -89,6 +88,9 @@
 #define N_MAX				16U
 #define N_MIN				1U
 
+/* struct dphy_pll_vco_prop::vco_cntl[5:4]: VCO divider 1, 2, 4 or 8 */
+#define VCO_CNTL_FVCO_DIV_MASK		GENMASK(5, 4)
+
 struct imx93_dsi {
 	struct device *dev;
 	struct regmap *regmap;
@@ -216,6 +218,18 @@ static inline unsigned long data_rate_to_fout(unsigned long data_rate)
 	return data_rate / 2;
 }
 
+static u8 dphy_pll_get_vco(struct phy_configure_opts_mipi_dphy *dphy_opts)
+{
+	unsigned long fout = data_rate_to_fout(dphy_opts->hs_clk_rate) / MHZ(1);
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(vco_prop_map); i++)
+		if (fout <= vco_prop_map[i].max_fout)
+			return vco_prop_map[i].vco_cntl;
+
+	return 0;
+}
+
 static int
 dphy_pll_get_configure_from_opts(struct imx93_dsi *dsi,
 				 struct phy_configure_opts_mipi_dphy *dphy_opts,
@@ -243,8 +257,9 @@ dphy_pll_get_configure_from_opts(struct imx93_dsi *dsi,
 
 	/* DPHY Databook 3.3.6.1 Output Frequency */
 	/* Fout = Fvco / Fvco_div = (Fin * M) / (Fvco_div * N) */
-	/* Fvco_div could be 1/2/4/8 according to Fout range. */
-	fvco_div = 8UL / min(DIV_ROUND_UP(fout, FVCO_DIV_FACTOR), 8UL);
+	/* Fvco_div is selected by vco_cntl[5:4] from vco_prop_map[] */
+	fvco_div = 1 << FIELD_GET(VCO_CNTL_FVCO_DIV_MASK,
+				  dphy_pll_get_vco(dphy_opts));
 
 	/* limitation: 2MHz <= Fin / N <= 8MHz */
 	min_n = DIV_ROUND_UP_ULL((u64)fin, MHZ(8));
@@ -330,18 +345,6 @@ dphy_pll_get_hsfreqrange(struct phy_configure_opts_mipi_dphy *dphy_opts)
 	return 0;
 }
 
-static u8 dphy_pll_get_vco(struct phy_configure_opts_mipi_dphy *dphy_opts)
-{
-	unsigned long fout = data_rate_to_fout(dphy_opts->hs_clk_rate) / MHZ(1);
-	int i;
-
-	for (i = 0; i < ARRAY_SIZE(vco_prop_map); i++)
-		if (fout <= vco_prop_map[i].max_fout)
-			return vco_prop_map[i].vco_cntl;
-
-	return 0;
-}
-
 static u8 dphy_pll_get_prop(struct phy_configure_opts_mipi_dphy *dphy_opts)
 {
 	unsigned long fout = data_rate_to_fout(dphy_opts->hs_clk_rate) / MHZ(1);
-- 
2.53.0

