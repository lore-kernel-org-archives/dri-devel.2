Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A49606A6B5
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 20:46:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=do1kDXSA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E42DF10F08E;
	Sat, 12 Dec 2026 20:46:08 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1532010F0A2
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 20:46:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F0FAA44927;
 Sat, 12 Dec 2026 20:45:59 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797108359;
 b=f7dZ7VO9B8fa5Ui+DkT67p+epuvdxqnc7P34t6mgcVMTXQH56yuGDYdY/rdqo1CZyVTn
 kbaYdT9FqYmS0eG7fgxXvLHLe1+wBYLh/mVKW4pDxjcJqIyH22hS3+fP20QZ7YPJ5kBu5
 YEOmLzwchPzSYzQDPDBoti3oEn+fQm78JS5AK9vsE1AZzv7Iy1EitadaNN6hJTbSiAF/E
 xjFZfInRApuRWmPTISX+hcGAU7i+1CbhpApmLTi1ewFCDpw1ehsnhGMGfuaXbf2+LTRj7
 AmA2yBYjFJ3vaIdqGBAupSkeGpwLs9byH4TCR78DdkCVCnUHkFzjIxjgQnTZftPGW+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797108359;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=xi9iqb7V1PJ6WYrp/xHtGvax6jXtzW+XUztJ2Z/IlFU=;
 b=ZnBW/+C+VYDOJyxnq/bkVSZS8vwE9DYp4Q/wjkYN71eR6pfBr5sLHgTcd/P4jeUILcEI
 NySJA4x/2gQgnkTUJekY+7waWnsFRIlysEUbMkcqTC3kvIrCGYe7i0/wpMu9irhwuuDMT
 w9lY9NNu5k0rWvJ/stwwFKq6QkNJMmWmWMPnRRrGpuzECazsel8SB4Vcp6jHm7TOGuFlS
 3iONTQNW5NoVXeOk+odGldbHZJYzoxeeJ6ot4q6PlPjvCexvqbHfqGVqeRhrGkv77Srnn
 oZIf+7EIwfBiYy0avgfXbchYKjdf0DG6kHsJpU2g0wIeE0b9LNvNLd+7EdoQalo5chQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id CE8551F0157A;
 Sat, 12 Dec 2026 20:45:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797108359;
 bh=xi9iqb7V1PJ6WYrp/xHtGvax6jXtzW+XUztJ2Z/IlFU=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=do1kDXSAYY+XUxC3Eua+UpVfOd+ihNK6A/Z9pEHIGcoZjCTzUCoDk5sG+XS9HLXyu
 OllWhHAlK32dxyBxBIFumH35EuNhyAUG55nwWWVkB60PPXNF//N3d82cr198m/qA8T
 SsMF++b9OsE/Vvv3HyPko86vwyT3IO145VSMi+9rS+O2ZGfedTh0vHE3Uu2qjtoCM+
 UR8YKBH5dlHWCeMZJgR0iggprEhPwel2LqP4DSdwr/5B83qi9RIOtbCBAdJW9P2/zi
 hwRjAtaY0/FtxxRE0+uUMNYN6vSo5/fX2jdoWUMCJwqIDLyrd7QHzVQQo/LNkqOLlr
 m6CuL3qqXhbCw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 39D6C53097;
 Sat, 12 Dec 2026 20:45:55 +0000 (UTC)
From: Ronald Claveau via B4 Relay
 <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Sat, 12 Dec 2026 21:45:07 +0100
Subject: [PATCH RFC/RFT v2 10/18] clk: meson: g12a: enable rate setting for
 HDMI PLL
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-aml_pll_clock-v2-10-e23b60e8a3d8@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4721;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=AaFIgFzvOma6+p6i5qRuPY1wfBGwlwwvdZ+Wuua6pu4=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bsphL73vNt6ypV6tuOtk/Y7bQ7K2zVnMroGdaLAhK8X
 Ky3ax7oKGVhEONikBVTZOmfa3ni3eWjZ77uUU+BmcPKBDKEgYtTACby/i/DPwv55QfDYrjedkx3
 v2jwXfm5b8FesW33YsWyHXxmnOU3fcnI8LgjcGK57ln1HZlMUjuMGnVq9nydtdcmI7pJ5fCD+Xw
 HOQE=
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

The G12A HDMI PLL DCO and its output dividers are currently registered
with read-only operations.

Configure the multiplier range (106 to 247), the initialization register
sequence, and provide a prepare_lock() callback to dynamically adjust
HHI_HDMI_PLL_CNTL3 through HHI_HDMI_PLL_CNTL6 depending on the computed
multiplier (m) and fractional (frac) values before locking the PLL.

Switch `g12a_hdmi_pll_dco` along with the `g12a_hdmi_pll_od`,
`g12a_hdmi_pll_od2`, and `g12a_hdmi_pll` dividers from read-only to
read-write clock ops. Also add `CLK_IGNORE_UNUSED` to the DCO so an
active display clock configured by the bootloader is not gated during
boot, and drop `CLK_SET_RATE_PARENT` from the output dividers so they
can scale independently.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/g12a.c | 55 +++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 47 insertions(+), 8 deletions(-)

diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
index 667ae27dcadc..969b6e9d1003 100644
--- a/drivers/clk/meson/g12a.c
+++ b/drivers/clk/meson/g12a.c
@@ -851,6 +851,40 @@ static struct clk_regmap g12a_hdmi_prediv = {
 	},
 };
 
+static void g12a_hdmi_pll_prepare_lock(struct clk_regmap *clk, unsigned int m,
+				       unsigned int frac)
+{
+	if (m >= 0xf7) {
+		if (frac < 0x10000) {
+			regmap_write(clk->map, HHI_HDMI_PLL_CNTL3, 0x6a685c00);
+			regmap_write(clk->map, HHI_HDMI_PLL_CNTL4, 0x11551293);
+		} else {
+			regmap_write(clk->map, HHI_HDMI_PLL_CNTL3, 0xea68dc00);
+			regmap_write(clk->map, HHI_HDMI_PLL_CNTL4, 0x65771290);
+		}
+		regmap_write(clk->map, HHI_HDMI_PLL_CNTL5, 0x39272000);
+		regmap_write(clk->map, HHI_HDMI_PLL_CNTL6, 0x55540000);
+	} else {
+		regmap_write(clk->map, HHI_HDMI_PLL_CNTL3, 0x0a691c00);
+		regmap_write(clk->map, HHI_HDMI_PLL_CNTL4, 0x33771290);
+		regmap_write(clk->map, HHI_HDMI_PLL_CNTL5, 0x39270000);
+		regmap_write(clk->map, HHI_HDMI_PLL_CNTL6, 0x50540000);
+	}
+}
+
+static const struct pll_mult_range g12a_hdmi_pll_mult_range = {
+	.min = 106,
+	.max = 247,
+};
+
+static const struct reg_sequence g12a_hdmi_pll_init_regs[] = {
+	{ .reg = HHI_HDMI_PLL_CNTL2, .def = 0x00000000 },
+	{ .reg = HHI_HDMI_PLL_CNTL3, .def = 0x0a691c00 },
+	{ .reg = HHI_HDMI_PLL_CNTL4, .def = 0x33771290 },
+	{ .reg = HHI_HDMI_PLL_CNTL5, .def = 0x39270000 },
+	{ .reg = HHI_HDMI_PLL_CNTL6, .def = 0x50540000 },
+};
+
 static struct clk_regmap g12a_hdmi_pll_dco = {
 	.data = &(struct meson_clk_pll_data){
 		.en = {
@@ -878,10 +912,15 @@ static struct clk_regmap g12a_hdmi_pll_dco = {
 			.shift   = 29,
 			.width   = 1,
 		},
+		.range = &g12a_hdmi_pll_mult_range,
+		.init_regs = g12a_hdmi_pll_init_regs,
+		.init_count = ARRAY_SIZE(g12a_hdmi_pll_init_regs),
+		.flags = CLK_MESON_PLL_ROUND_CLOSEST,
+		.prepare_lock = g12a_hdmi_pll_prepare_lock,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_dco",
-		.ops = &meson_clk_pll_ro_ops,
+		.ops = &meson_clk_pll_ops,
 		.parent_hws = (const struct clk_hw *[]) {
 			&g12a_hdmi_prediv.hw
 		},
@@ -890,7 +929,7 @@ static struct clk_regmap g12a_hdmi_pll_dco = {
 		 * Display directly handle hdmi pll registers ATM, we need
 		 * NOCACHE to keep our view of the clock as accurate as possible
 		 */
-		.flags = CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE | CLK_IGNORE_UNUSED,
 	},
 };
 
@@ -915,12 +954,12 @@ static struct clk_regmap g12a_hdmi_pll_od = {
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_od",
-		.ops = &clk_regmap_divider_ro_ops,
+		.ops = &clk_regmap_divider_ops,
 		.parent_hws = (const struct clk_hw *[]) {
 			&g12a_hdmi_pll_dco.hw
 		},
 		.num_parents = 1,
-		.flags = CLK_GET_RATE_NOCACHE | CLK_SET_RATE_PARENT,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 
@@ -933,12 +972,12 @@ static struct clk_regmap g12a_hdmi_pll_od2 = {
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_od2",
-		.ops = &clk_regmap_divider_ro_ops,
+		.ops = &clk_regmap_divider_ops,
 		.parent_hws = (const struct clk_hw *[]) {
 			&g12a_hdmi_pll_od.hw
 		},
 		.num_parents = 1,
-		.flags = CLK_GET_RATE_NOCACHE | CLK_SET_RATE_PARENT,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 
@@ -951,12 +990,12 @@ static struct clk_regmap g12a_hdmi_pll = {
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll",
-		.ops = &clk_regmap_divider_ro_ops,
+		.ops = &clk_regmap_divider_ops,
 		.parent_hws = (const struct clk_hw *[]) {
 			&g12a_hdmi_pll_od2.hw
 		},
 		.num_parents = 1,
-		.flags = CLK_GET_RATE_NOCACHE | CLK_SET_RATE_PARENT,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 

-- 
2.56.1


