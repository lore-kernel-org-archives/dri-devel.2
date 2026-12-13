Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A34D4606A329
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:23:42 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AB87110F873;
	Mon, 14 Dec 2026 17:23:41 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0913C10E2E6
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:04:37 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so18236505e9.0
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 02:04:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797156275; x=1797761075;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=4IvKpcfKmtvk6CEz3iECrAnTBq8g+e7/CCfE4s018CQ=;
 b=QER4N/u22IyfDGS0/54+D3uVdDxop1HyYIeWgIXYvjWP7BH6SETH71mM7ip75MjeIC
 je9nG5r9OyN5MgsKo/BsfVDaMEzRJY0aJSuWkVn1xK2xu73Q60U1ASDNvkM7jHyDLJLa
 YHy3ow8moSYwg+4gOQJxO4wnQFGucOGVNV6ouenQrhKXyorQDhvX4v/ZOj6VHqSFg+mO
 guBkvXJCsLCNEPkHO2Ln8LsQqsl2QtNgomZPjKnZk3SGrCkrTNX+FpOu6FBocA2pPESg
 nXmylRrsdO1M5bab+dXJsd0ScSAmE1DfNzdnlMiOga0myZEmwBe7XIrRGhP40WDQ25za
 FGOw==
X-Forwarded-Encrypted: i=1;
 AL+hErFcB3dJRg83212surcLeIgn/9rTy2dgqAbUzRa+ihdpMJh0ciU9/f69mDlCswSCPEfMLiLFc5t7dIo=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8e2V93IU4omT0QixuKVuHj0NeigRTpDUYq37ADtR0zRkiHeftQ
 phyTg0yk5yMGAz8X1aSodSn1n76k2FpRFXLWbtkiw6ONfMgH3jjBf4Kk
X-Gm-Gg: AZFdTZduqVoOX508WrJGSQ3fI+No7F8i4C+7EVP1Ns4Oi8GfYJo9bLZrqmjEOgmwgau
 brjushS73CbXgcQCzNSGZFkcEjyS47awjKnMLNOFGA+geQuu4dJUBGnHiSn5KnIc52XHgsRbSvb
 RM1RdIsr6sYuAyjCKBNxGq+WVhq4uBU+EoG3iNBAKcSmLe/pjW3APpweo4SkACJjGfqNNRrRBzW
 ysYyDl/p+wKhvYzfTZNJbEFZZsW3YbbwvACf/4qBA/p1HztFoaPXAJgKz1P7yzxw6YbWQKMWscD
 IpM6AgaYo6Jyq+n5rxhBlOhclSwInVolhbA8f0IIjWe0zdVjLEFX5SFJYW4DZ0qkclB75JeLY+5
 hfZ/4pQObzI7cA13PUiCXu2jTzxaOg18UsunYfB8ydXxWL7r/jMEMFPPsjJG7pFdOPjGjv7U9a+
 rJ4HD7KKl4x2gzX1gY7adczXUClwXE45eqjb25DiGJJNoZgPG0aQh1nJri6Hq/achv8cp64iTFx
 mnV7ngrff2y/SB3aETYr087af+2OkUQxG4aGEgpdgq0wbj0jcw4oZEtWaovRgsmMmr36CWuShnY
 S3pu7Fmm4ysD0bRTylO//FfYS8lHmb4nzva5z9g7dwi8RaQaEtNm6i4873iUdxVWPO8DjIDn25M
 Bzl90rTHbAc/RuqMMmRonWKxkztZQl3A0XZue2Vvrljlyig==
X-Received: by 2002:a05:600c:350c:b0:4bb:6a5a:7839 with SMTP id
 5b1f17b1804b1-4bc368cb0f6mr56027425e9.34.1797156275197; 
 Sun, 13 Dec 2026 02:04:35 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 02:04:34 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Lee Jones <lee@kernel.org>,
 Kevin Hilman <khilman@baylibre.com>, Vinod Koul <vkoul@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Xianwei Zhao <xianwei.zhao@amlogic.com>, Jian Hu <jian.hu@amlogic.com>,
 Jianxin Pan <jianxin.pan@amlogic.com>, linux-amlogic@lists.infradead.org,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, mfd@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
Subject: [RFC PATCH 09/22] clk: meson: t7: fix the HDMI PLL
Date: Sun, 13 Dec 2026 10:04:08 +0000
Message-ID: <20261213100421.907799-10-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The T7 HDMI PLL description is wrong, so the PLL does not lock, or runs
at a wrong rate:

- the multiplier field has 8 bits, not 9, so the rate search picks a
  pre-divider that does not lock;
- the fractional part of the multiplier is missing;
- the output divider is two 2-bit dividers. The third one divides only
  by 2 or 4, and the HDMI PHY clock comes before it;
- the PLL locks only with its reset held for 50 us after the enable.

The new init values (CTRL3/5 from the vendor U-Boot, CTRL4/6 from
meson-drm) lock on a VIM4 up to 165 MHz. A PLL left running by the
bootloader keeps its settings, so the boot picture stays.

Fixes: 140f074c3127 ("clk: meson: t7: add support for the T7 SoC PLL clock")
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/t7-pll.c | 52 +++++++++++++++++++++++++++++++-------
 1 file changed, 43 insertions(+), 9 deletions(-)

diff --git a/drivers/clk/meson/t7-pll.c b/drivers/clk/meson/t7-pll.c
index 0a622f45fa36..5d668282cc13 100644
--- a/drivers/clk/meson/t7-pll.c
+++ b/drivers/clk/meson/t7-pll.c
@@ -625,12 +625,13 @@ static struct clk_regmap t7_mpll3 = {
 };
 
 static const struct reg_sequence t7_hdmi_init_regs[] = {
+	{ .reg = HDMIPLL_CTRL0, .def = 0x0b100400 },
 	{ .reg = HDMIPLL_CTRL1, .def = 0x00000000 },
 	{ .reg = HDMIPLL_CTRL2, .def = 0x00000000 },
-	{ .reg = HDMIPLL_CTRL3, .def = 0x6a28dc00 },
-	{ .reg = HDMIPLL_CTRL4, .def = 0x65771290 },
-	{ .reg = HDMIPLL_CTRL5, .def = 0x39272000 },
-	{ .reg = HDMIPLL_CTRL6, .def = 0x56540000 }
+	{ .reg = HDMIPLL_CTRL3, .def = 0x6a685c00 },
+	{ .reg = HDMIPLL_CTRL4, .def = 0x33771290 },
+	{ .reg = HDMIPLL_CTRL5, .def = 0x3927200a },
+	{ .reg = HDMIPLL_CTRL6, .def = 0x55540000 }
 };
 
 static struct clk_regmap t7_hdmi_pll_dco = {
@@ -643,13 +644,18 @@ static struct clk_regmap t7_hdmi_pll_dco = {
 		.m = {
 			.reg_off = HDMIPLL_CTRL0,
 			.shift   = 0,
-			.width   = 9,
+			.width   = 8,
 		},
 		.n = {
 			.reg_off = HDMIPLL_CTRL0,
 			.shift   = 10,
 			.width   = 5,
 		},
+		.frac = {
+			.reg_off = HDMIPLL_CTRL1,
+			.shift   = 0,
+			.width   = 17,
+		},
 		.l = {
 			.reg_off = HDMIPLL_CTRL0,
 			.shift   = 31,
@@ -663,6 +669,8 @@ static struct clk_regmap t7_hdmi_pll_dco = {
 		.range = &t7_media_pll_mult_range,
 		.init_regs = t7_hdmi_init_regs,
 		.init_count = ARRAY_SIZE(t7_hdmi_init_regs),
+		.rst_delay_us = 50,
+		.flags = CLK_MESON_PLL_NOINIT_ENABLED,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_dco",
@@ -678,8 +686,8 @@ static struct clk_regmap t7_hdmi_pll_od = {
 	.data = &(struct clk_regmap_div_data){
 		.offset = HDMIPLL_CTRL0,
 		.shift = 16,
-		.width = 4,
-		.flags = CLK_DIVIDER_POWER_OF_TWO,
+		.width = 2,
+		.flags = CLK_DIVIDER_POWER_OF_TWO | CLK_DIVIDER_ROUND_CLOSEST,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_od",
@@ -692,18 +700,43 @@ static struct clk_regmap t7_hdmi_pll_od = {
 	},
 };
 
+static struct clk_regmap t7_hdmi_pll_od2 = {
+	.data = &(struct clk_regmap_div_data){
+		.offset = HDMIPLL_CTRL0,
+		.shift = 18,
+		.width = 2,
+		.flags = CLK_DIVIDER_POWER_OF_TWO | CLK_DIVIDER_ROUND_CLOSEST,
+	},
+	.hw.init = &(struct clk_init_data){
+		.name = "hdmi_pll_od2",
+		.ops = &clk_regmap_divider_ops,
+		.parent_hws = (const struct clk_hw *[]) {
+			&t7_hdmi_pll_od.hw
+		},
+		.num_parents = 1,
+		.flags = CLK_SET_RATE_PARENT,
+	},
+};
+
+static const struct clk_div_table t7_hdmi_pll_od3_table[] = {
+	{ .val = 1, .div = 2 },
+	{ .val = 2, .div = 4 },
+	{ }
+};
+
 static struct clk_regmap t7_hdmi_pll = {
 	.data = &(struct clk_regmap_div_data){
 		.offset = HDMIPLL_CTRL0,
 		.shift = 20,
 		.width = 2,
-		.flags = CLK_DIVIDER_POWER_OF_TWO,
+		.table = t7_hdmi_pll_od3_table,
+		.flags = CLK_DIVIDER_ROUND_CLOSEST,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll",
 		.ops = &clk_regmap_divider_ops,
 		.parent_hws = (const struct clk_hw *[]) {
-			&t7_hdmi_pll_od.hw
+			&t7_hdmi_pll_od2.hw
 		},
 		.num_parents = 1,
 		.flags = CLK_SET_RATE_PARENT,
@@ -976,6 +1009,7 @@ static struct clk_hw *t7_hdmi_hw_clks[] = {
 	[CLKID_HDMI_PLL_DCO]		= &t7_hdmi_pll_dco.hw,
 	[CLKID_HDMI_PLL_OD]		= &t7_hdmi_pll_od.hw,
 	[CLKID_HDMI_PLL]		= &t7_hdmi_pll.hw,
+	[CLKID_HDMI_PLL_OD2]		= &t7_hdmi_pll_od2.hw,
 };
 
 static struct clk_hw *t7_mclk_hw_clks[] = {
-- 
2.56.1

