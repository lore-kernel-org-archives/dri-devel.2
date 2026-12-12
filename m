Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1031606A6A1
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 20:46:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MegFI+/J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7066610F096;
	Sat, 12 Dec 2026 20:46:09 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8DD6710F0A4
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 20:46:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2BD0161E0B;
 Sat, 12 Dec 2026 20:46:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797108360;
 b=t2OOhJuuzJjY6A1arYqpB7XD1ILIiBDiV1a4sVYtZEpLbfdOuZPKZOfk8wZxvlXDpDs6
 jUmsMh+504BzagXrFQsrxuMOijXoWt1QppyToZu4bKgd37IB4X2tTxGfWSMCwt+6dlHIY
 2KzODc41HCZxuw0n4PXzuHjb6Wf7lEB06Dlz4Y5kqCvFo+iT6FqsWP8cJ9i8thNWzkFiZ
 bJWFGMYuLqjlY7Zi127QzkL0WH0WY8JGCY5YroDr5NUi5UXzOME0qBcg5i31Sf8e3ZnL5
 fVuRGE1c0C2iIBFXjEaVVY5Pz7Gp37MSFX+EZZPKcXh6Nq47dz0A5kFpHG23DXUyWSQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797108360;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=+IizJfV4wNhSkrLJG+x7jHXmsw+JCaL46RZLlvFiFX4=;
 b=3V7ymuABsrhs5fvcT1TMLb5AGNlTmNpkAh8Dd5yIZt+mow9/rW5X5D8yIAzZcibsbRxN
 4M565BlrrY7ACQDQWPmZJXXh3nVddZH0bkM1aaxRKCu9pAHOH/xYASxczK55QDcLe7Gdg
 MNOiFZp4nAJYieLffKdttObXCHNsMkfy5dweW8x4/hB9lS3kqWYoGmqpkMUL3/bFa9JPH
 Obbl2jxzUeFjtKIZSsVQKAwsy2oHp2q2gyuxOZfZC6f226DAuGgLIP3rmKZcs0RMgljBb
 UK7e40mSpdyES0yQsmtSdsvyNKerFHGYGmwP5nnAI1ml+eI85a+3uyJ0W1Pusw04I9Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 4ED321F01577;
 Sat, 12 Dec 2026 20:45:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797108359;
 bh=+IizJfV4wNhSkrLJG+x7jHXmsw+JCaL46RZLlvFiFX4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=MegFI+/JM3okbyuQylDuqyKCosci4pEOhhoEZR69Q07VxEtXuyKz8ToOHFlaGmvI0
 6GkQnXkcSayWeAB7bPebu3BdjoiL4S7W3yPPTQXbXx+fhnqLOra68AZk7D/NybFDDu
 xI9RQGXG3uYxqF933wjfbJPMnTjTWaNOUbGCbmqMH2PyDIFiOlrUd7vsKNSopZnWx3
 xICe+f9g3d4TKueDcz45Sqgie+7wKoDaVaBGuIWkXgD7yF9a2r5DYqGzoRmTg4nxBa
 EGOoQ4gRlX1Ots9y3DSVa8PIgQu3YHKG0zUYq/z4YI1JCyCOyP5+8ck+YZl96ZRdA7
 6Hdn5I2r3yYYQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C6928530B3;
 Sat, 12 Dec 2026 20:45:56 +0000 (UTC)
From: Ronald Claveau via B4 Relay
 <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Sat, 12 Dec 2026 21:45:15 +0100
Subject: [PATCH NOT FOR MERGE RFC/RFT v2 18/18] drm/meson: vclk: debug
 register dumps
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-aml_pll_clock-v2-18-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
In-Reply-To: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4636;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=BeX822S8eTR1kvoiN0xX64/KaFza1aVuAeRVBEQAgvQ=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bsptrz3U97+eulUpfbRmxaMrf6km6E5W2lQ+e6en7/T
 dzC+PFQRykLgxgXg6yYIkv/XMsT7y4fPfN1j3oKzBxWJpAhDFycAjCReUwM/zOYvlrort21sSU2
 hfPAqq6PZ8UOBk2JPdYrOik97ci90EuMDOuWnsxLPT4xLnaxS3aT4gFbgw3fN0x+/aDS4Z9N1Gm
 16zwA
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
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
Reply-To: linux-kernel-dev@aliel.fr
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

This commit is for quick debugging only.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/gpu/drm/meson/meson_vclk.c | 62 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)

diff --git a/drivers/gpu/drm/meson/meson_vclk.c b/drivers/gpu/drm/meson/meson_vclk.c
index 9eebe06dbf3d..0faecf211c3a 100644
--- a/drivers/gpu/drm/meson/meson_vclk.c
+++ b/drivers/gpu/drm/meson/meson_vclk.c
@@ -47,6 +47,23 @@
  * 1.5, 3.5, 3.75... to generate special 2K and 4K 10bit clocks.
  */
 
+/* HHI Registers */
+#define HHI_VID_PLL_CLK_DIV	0x1a0 /* 0x68 offset in data sheet */
+#define HHI_VIID_CLK_DIV	0x128 /* 0x4a offset in data sheet */
+#define HHI_VIID_CLK_CNTL	0x12c /* 0x4b offset in data sheet */
+#define HHI_VID_CLK_DIV		0x164 /* 0x59 offset in data sheet */
+#define HHI_VID_CLK_CNTL	0x17c /* 0x5f offset in data sheet */
+
+#define HHI_HDMI_CLK_CNTL	0x1cc /* 0x73 offset in data sheet */
+
+#define HHI_HDMI_PLL_CNTL	0x320 /* 0xc8 offset in data sheet */
+#define HHI_HDMI_PLL_CNTL2	0x324 /* 0xc9 offset in data sheet */
+#define HHI_HDMI_PLL_CNTL3	0x328 /* 0xca offset in data sheet */
+#define HHI_HDMI_PLL_CNTL4	0x32C /* 0xcb offset in data sheet */
+#define HHI_HDMI_PLL_CNTL5	0x330 /* 0xcc offset in data sheet */
+#define HHI_HDMI_PLL_CNTL6	0x334 /* 0xcd offset in data sheet */
+#define HHI_HDMI_PLL_CNTL7	0x338 /* 0xce offset in data sheet */
+
 #define FREQ_1000_1001(_freq)	DIV_ROUND_CLOSEST_ULL((_freq) * 1000ULL, 1001ULL)
 
 #define MESON_CLK(priv, name)	((priv)->clks[MESON_CLK_##name].clk)
@@ -139,6 +156,9 @@ static void meson_vid_pll_set(struct meson_drm *priv, unsigned int div)
 	}
 
 	parent = clk_get_rate(MESON_CLK(priv, HDMI_PLL));
+	dev_warn(priv->dev, "clk_hdmi_pll rate: %lu\n", parent);
+	dev_warn(priv->dev, "mult: %d, divider: %d, final div: %llu\n", mult, divider,
+		 DIV_ROUND_CLOSEST_ULL((u64)parent * mult, divider));
 	ret = clk_set_parent(MESON_CLK(priv, VID_PLL_SEL),
 			     MESON_CLK(priv, VID_PLL_DIV));
 	if (ret)
@@ -149,6 +169,40 @@ static void meson_vid_pll_set(struct meson_drm *priv, unsigned int div)
 		dev_err(priv->dev, "Set rate vid_pll_div error: %d\n", ret);
 }
 
+static void dump_viid(struct meson_drm *priv, const char *tag)
+{
+	unsigned int v0, v1, v2;
+
+	regmap_read(priv->hhi, HHI_VIID_CLK_CNTL, &v0);
+	regmap_read(priv->hhi, HHI_VIID_CLK_DIV, &v1);
+	regmap_read(priv->hhi, HHI_VID_PLL_CLK_DIV, &v2);
+	dev_warn(priv->dev,
+		 "%s VIID_CNTL=%08x VIID_DIV=%08x VID_PLL_DIV=%08x\n",
+		 tag, v0, v1, v2);
+}
+
+static void dump_pll(struct meson_drm *priv, const char *tag)
+{
+	unsigned int v[10];
+
+	regmap_read(priv->hhi, HHI_HDMI_PLL_CNTL, &v[0]);
+	regmap_read(priv->hhi, HHI_HDMI_PLL_CNTL2, &v[1]);
+	regmap_read(priv->hhi, HHI_HDMI_PLL_CNTL3, &v[2]);
+	regmap_read(priv->hhi, HHI_HDMI_PLL_CNTL4, &v[3]);
+	regmap_read(priv->hhi, HHI_HDMI_PLL_CNTL5, &v[4]);
+	regmap_read(priv->hhi, HHI_HDMI_PLL_CNTL6, &v[5]);
+	regmap_read(priv->hhi, HHI_VID_PLL_CLK_DIV, &v[6]);
+	regmap_read(priv->hhi, HHI_VID_CLK_DIV, &v[7]);
+	regmap_read(priv->hhi, HHI_VID_CLK_CNTL, &v[8]);
+	regmap_read(priv->hhi, HHI_HDMI_CLK_CNTL, &v[9]);
+	dev_warn(priv->dev,
+		 "%s CNTL=%08x CNTL2=%08x CNTL3=%08x CNTL4=%08x CNTL5=%08x CNTL6=%08X\n",
+		 tag, v[0], v[1], v[2], v[3], v[4], v[5]);
+	dev_warn(priv->dev,
+		 "%s VID_PLL_DIV=%08x VID_DIV=%08x VID_CNTL=%08x HDMI_CNTL=%08x\n",
+		 tag, v[6], v[7], v[8], v[9]);
+}
+
 /*
  * Setup VCLK2 for 27MHz, and enable clocks for ENCI and VDAC
  *
@@ -158,6 +212,9 @@ static void meson_venci_cvbs_clock_config(struct meson_drm *priv)
 {
 	unsigned long long rate;
 
+	dump_viid(priv, "before");
+	dump_pll(priv, "before");
+
 	/* Setup PLL to output 1.485GHz */
 	clk_set_rate(MESON_CLK(priv, HDMI_PLL_DCO), 2970000000);
 
@@ -190,6 +247,8 @@ static void meson_venci_cvbs_clock_config(struct meson_drm *priv)
 	clk_prepare_enable(MESON_CLK(priv, CTS_ENCI));
 	/* enable vdac_clk */
 	clk_prepare_enable(MESON_CLK(priv, CTS_VDAC));
+	dump_viid(priv, "after");
+	dump_pll(priv, "after");
 }
 
 enum {
@@ -555,6 +614,8 @@ static void meson_vclk_set(struct meson_drm *priv,
 	unsigned long long rate;
 	int ret;
 
+	dump_pll(priv, "before");
+
 	/* Set HDMI PLL rate */
 	if (!od1 && !od2 && !od3) {
 		pll_params.freq = pll_base_freq;
@@ -611,6 +672,7 @@ static void meson_vclk_set(struct meson_drm *priv,
 
 	/* Enable ENCI/ENCP clock gate */
 	clk_prepare_enable(cts_enc);
+	dump_pll(priv, "after");
 }
 
 void meson_vclk_setup(struct meson_drm *priv, unsigned int target,

-- 
2.56.1


