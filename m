Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DBEA606A327
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:23:42 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 55BDF10F870;
	Mon, 14 Dec 2026 17:23:41 +0000 (UTC)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3B7DB10E2E6
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:04:40 +0000 (UTC)
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so24638605e9.1
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 02:04:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797156278; x=1797761078;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0cA1VWAX1My7JSLOOhiNWqbJXn7EwlsboAx1kI8Zy58=;
 b=C6rqXdFWdsqT52HNjj1MQAvHrkpdII9C/OVw2LcktGjw37/GWsLEm0VrjpdtiWgho0
 KWf5hb3tGZAWJ3OOHv8/Gn9c7BPap1JKu2k6FgXsKVlfeKcV/YuKObmsilwzXpBDRrrp
 z8a27IqUkz5U1d7F0IEixJCShRpVIWYDHSomtH/XQfEjExmZkdc2IViHE9kMh8i1nhi3
 shtJZVu3jd/pzrvsN1ZcDHkPscou6L2L8dKW5H81I+IcAXr2EKfPj6F4fkLhjZ+Pr79r
 T8bWEgOWG3srWoHY4P8Vf451lY7qPrsLceuuCrmTOevvPV6i8fFqIEdUMwTHSqZMwrta
 2/5A==
X-Forwarded-Encrypted: i=1;
 AL+hErE22M3Z0NjgrRDxK/JUGC7/U0GFS8dB2hghQ0p36mVIRdM4hgPSx5RnwQDgeifXiNVnIV/6QG6EAT4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9i9QqMjngxgmjL+onPe3Xonl9m4pK7ARwpYYqjaRMLX00M5hz6
 MNLOKNhiExIO/ZEdtHUpo9DEQvPz9ND2u7XyVHLCcXc4gJ/W9UuXC654
X-Gm-Gg: AZFdTZcfhTS/c6GveZSkwr6JN8XouDvTGgtKsAQjNG3LhOR5MwgdgmsFofZ3jNQexOS
 iZXjgEZzit8qzQFPRuamWsuWQF1Dso7f4eUVDFXgTTmwpHND+NoUje3mNwDMEmIcC+E5EIlOHc0
 O5wc/nVFz2mWn1RWvZvuyC1ivqSRNe3Ydh5mFaljn2MvmALpCnNStI4TTZuUPewfb3oap+wAsfH
 7pQKZbi7Za6SK+IC9swaqEngG5DYumfLifX2+Ol3w1tOQF3mRg2HLQQZyfhhUtDmks5DyKgb924
 xpTePgP3h6KxVqKPpo5mLecvLa4QIiXq5rhaPcILb5jwxbuLwL/43QFbEq0Dnm1BW9xmmse6A+P
 TQCGmnsF495xv0bouD6dAj8e3NpBcJPyxLm/wa6wokgUPVIipAOJ/uZ+8h9dHvxbxZe7n7+gMIy
 SaG4+oPY2najnMfOcVk9PUKuwXBSJaBZuq/EmCZ63VnZwYoWe0N1darrXQ0BQfK5AkfMxkGk1eY
 SLG6iTiTL/2JD/bMKnh43oRylMPn+kekjHA/0ZI7kyLo/wVVnjKgpt1gQ4zwpVpY3vfT2bm5+x3
 8a3PenRg+uu2wGZKz9T4+tZCbJY/A4QpZOKAqu3e+6ZkhMfMeFrPdW1TvyGtIBpqhQPECPTEVms
 wjMYLsH5GDXHrNROULYQjcJAB
X-Received: by 2002:a05:600c:4513:b0:4a1:da58:1ee with SMTP id
 5b1f17b1804b1-4bc368c02acmr58431775e9.31.1797156278542; 
 Sun, 13 Dec 2026 02:04:38 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 02:04:37 -0800 (PST)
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
Subject: [RFC PATCH 12/22] clk: meson: t7: add the video,
 VPU and HDMI TX clocks
Date: Sun, 13 Dec 2026 10:04:11 +0000
Message-ID: <20261213100421.907799-13-tanure@linux.com>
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNWANTED_LANGUAGE_BODY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The T7 peripheral clock driver does not describe the video clock tree,
the VPU and VAPB clocks, or the HDMI transmitter clocks. A display
driver then has to write these registers behind the clock framework.
The framework sees the clocks as unused, shows wrong rates, and can
gate them while the display uses them.

Add these clocks, so the display can set their rates and parents
through the clock framework.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/Kconfig          |   1 +
 drivers/clk/meson/t7-peripherals.c | 415 +++++++++++++++++++++++++++++
 2 files changed, 416 insertions(+)

diff --git a/drivers/clk/meson/Kconfig b/drivers/clk/meson/Kconfig
index 43de3653afc3..15f1c7086734 100644
--- a/drivers/clk/meson/Kconfig
+++ b/drivers/clk/meson/Kconfig
@@ -280,6 +280,7 @@ config COMMON_CLK_T7_PERIPHERALS
 	select COMMON_CLK_MESON_REGMAP
 	select COMMON_CLK_MESON_CLKC_UTILS
 	select COMMON_CLK_MESON_DUALDIV
+	select COMMON_CLK_MESON_VID_PLL_DIV
 	imply COMMON_CLK_SCMI
 	imply COMMON_CLK_T7_PLL
 	help
diff --git a/drivers/clk/meson/t7-peripherals.c b/drivers/clk/meson/t7-peripherals.c
index 2f429ea86796..b219e2a026d0 100644
--- a/drivers/clk/meson/t7-peripherals.c
+++ b/drivers/clk/meson/t7-peripherals.c
@@ -9,6 +9,7 @@
 #include "clk-dualdiv.h"
 #include "clk-regmap.h"
 #include "meson-clkc-utils.h"
+#include "vid-pll-div.h"
 #include <dt-bindings/clock/amlogic,t7-peripherals-clkc.h>
 
 #define RTC_BY_OSCIN_CTRL0	0x8
@@ -28,8 +29,19 @@
 #define DSPB_CLK_CTRL0		0xa0
 #define CLK12_24_CTRL		0xa8
 #define ANAKIN_CLK_CTRL		0xac
+#define VID_CLK0_CTRL		0xc0
+#define VID_CLK0_CTRL2		0xc4
+#define VID_CLK0_DIV		0xc8
+#define VIID_CLK0_DIV		0xcc
+#define ENC0_HDMI_CLK_CTRL	0xd4
+#define ENC_HDMI_CLK_CTRL	0xdc
+#define HDMI_CLK_CTRL		0xe0
+#define VPU_CLK_CTRL		0xe8
+#define VAPBCLK_CTRL		0xfc
 #define MIPI_CSI_PHY_CLK_CTRL	0x10c
 #define MIPI_ISP_CLK_CTRL	0x110
+#define HTX_CLK_CTRL0		0x11c
+#define HTX_CLK_CTRL1		0x120
 #define TS_CLK_CTRL		0x158
 #define MALI_CLK_CTRL		0x15c
 #define ETH_CLK_CTRL		0x164
@@ -46,6 +58,7 @@
 #define PWM_CLK_AO_GH_CTRL	0x1ac
 #define SPICC_CLK_CTRL1		0x1c0
 #define SPICC_CLK_CTRL2		0x1c4
+#define HDMI_VID_PLL_CLK_DIV	0x204
 
 #define T7_COMP_SEL(_name, _reg, _shift, _mask, _pdata) \
 	MESON_COMP_SEL(t7_, _name, _reg, _shift, _mask, _pdata, NULL, 0, 0)
@@ -1023,6 +1036,347 @@ static T7_SYS_PCLK(sys_pwm_ab,		SYS_CLK_EN0_REG3, 7,	0);
 static T7_SYS_PCLK(sys_pwm_cd,		SYS_CLK_EN0_REG3, 8,	0);
 static T7_SYS_PCLK(sys_pwm_ef,		SYS_CLK_EN0_REG3, 9,	0);
 
+static struct clk_regmap t7_hdmi_vid_pll_div = {
+	.data = &(struct meson_vid_pll_div_data){
+		.val = {
+			.reg_off = HDMI_VID_PLL_CLK_DIV,
+			.shift   = 0,
+			.width   = 15,
+		},
+		.preset = {
+			.reg_off = HDMI_VID_PLL_CLK_DIV,
+			.shift   = 15,
+			.width   = 1,
+		},
+		.sel = {
+			.reg_off = HDMI_VID_PLL_CLK_DIV,
+			.shift   = 16,
+			.width   = 2,
+		},
+	},
+	.hw.init = &(struct clk_init_data) {
+		.name = "hdmi_vid_pll_div",
+		.ops = &meson_vid_pll_div_ops,
+		.parent_data = &(const struct clk_parent_data) {
+			.fw_name = "hdmi_pll",
+		},
+		.num_parents = 1,
+	},
+};
+
+static struct clk_regmap t7_hdmi_vid_pll_sel = {
+	.data = &(struct clk_regmap_mux_data){
+		.offset = HDMI_VID_PLL_CLK_DIV,
+		.mask = 0x1,
+		.shift = 18,
+	},
+	.hw.init = &(struct clk_init_data){
+		.name = "hdmi_vid_pll_sel",
+		.ops = &clk_regmap_mux_ops,
+		.parent_data = (const struct clk_parent_data []) {
+			{ .hw = &t7_hdmi_vid_pll_div.hw },
+			{ .fw_name = "hdmi_pll", },
+		},
+		.num_parents = 2,
+		.flags = CLK_SET_RATE_PARENT | CLK_SET_RATE_NO_REPARENT,
+	},
+};
+
+static struct clk_regmap t7_hdmi_vid_pll = {
+	.data = &(struct clk_regmap_gate_data){
+		.offset = HDMI_VID_PLL_CLK_DIV,
+		.bit_idx = 19,
+	},
+	.hw.init = &(struct clk_init_data) {
+		.name = "hdmi_vid_pll",
+		.ops = &clk_regmap_gate_ops,
+		.parent_hws = (const struct clk_hw *[]) {
+			&t7_hdmi_vid_pll_sel.hw
+		},
+		.num_parents = 1,
+		.flags = CLK_SET_RATE_PARENT,
+	},
+};
+
+static struct clk_regmap t7_vid_pll_sel = {
+	.data = &(struct clk_regmap_mux_data){
+		.offset = HDMI_VID_PLL_CLK_DIV,
+		.mask = 0x1,
+		.shift = 24,
+	},
+	.hw.init = &(struct clk_init_data){
+		.name = "vid_pll_sel",
+		.ops = &clk_regmap_mux_ops,
+		.parent_data = (const struct clk_parent_data []) {
+			{ .fw_name = "vid_pll0", },
+			{ .hw = &t7_hdmi_vid_pll.hw },
+		},
+		.num_parents = 2,
+		.flags = CLK_SET_RATE_PARENT | CLK_SET_RATE_NO_REPARENT,
+	},
+};
+
+static const struct clk_parent_data t7_vclk_parents[] = {
+	{ .hw = &t7_vid_pll_sel.hw },
+	{ .fw_name = "gp0", },
+	{ .fw_name = "hifi", },
+	{ .fw_name = "mpll1", },
+	{ .fw_name = "fdiv3", },
+	{ .fw_name = "fdiv4", },
+	{ .fw_name = "fdiv5", },
+	{ .fw_name = "fdiv7", },
+};
+
+static struct clk_regmap t7_vclk_sel = {
+	.data = &(struct clk_regmap_mux_data){
+		.offset = VID_CLK0_CTRL,
+		.mask = 0x7,
+		.shift = 16,
+	},
+	.hw.init = &(struct clk_init_data){
+		.name = "vclk_sel",
+		.ops = &clk_regmap_mux_ops,
+		.parent_data = t7_vclk_parents,
+		.num_parents = ARRAY_SIZE(t7_vclk_parents),
+		.flags = CLK_SET_RATE_PARENT | CLK_SET_RATE_NO_REPARENT,
+	},
+};
+
+static struct clk_regmap t7_vclk_div = {
+	.data = &(struct clk_regmap_div_data){
+		.offset = VID_CLK0_DIV,
+		.shift = 0,
+		.width = 8,
+	},
+	.hw.init = &(struct clk_init_data){
+		.name = "vclk_div",
+		.ops = &clk_regmap_divider_ops,
+		.parent_hws = (const struct clk_hw *[]) { &t7_vclk_sel.hw },
+		.num_parents = 1,
+		.flags = CLK_SET_RATE_PARENT,
+	},
+};
+
+static struct clk_regmap t7_vclk = {
+	.data = &(struct clk_regmap_gate_data){
+		.offset = VID_CLK0_CTRL,
+		.bit_idx = 19,
+	},
+	.hw.init = &(struct clk_init_data) {
+		.name = "vclk",
+		.ops = &clk_regmap_gate_ops,
+		.parent_hws = (const struct clk_hw *[]) { &t7_vclk_div.hw },
+		.num_parents = 1,
+		.flags = CLK_SET_RATE_PARENT,
+	},
+};
+
+#define T7_VCLK_GATE(_name, _bit)					\
+static struct clk_regmap t7_##_name = {					\
+	.data = &(struct clk_regmap_gate_data){				\
+		.offset = VID_CLK0_CTRL,				\
+		.bit_idx = (_bit),					\
+	},								\
+	.hw.init = &(struct clk_init_data) {				\
+		.name = #_name,						\
+		.ops = &clk_regmap_gate_ops,				\
+		.parent_hws = (const struct clk_hw *[]) { &t7_vclk.hw },\
+		.num_parents = 1,					\
+		.flags = CLK_SET_RATE_PARENT,				\
+	},								\
+}
+
+T7_VCLK_GATE(vclk_div1, 0);
+T7_VCLK_GATE(vclk_div2_en, 1);
+T7_VCLK_GATE(vclk_div4_en, 2);
+T7_VCLK_GATE(vclk_div6_en, 3);
+T7_VCLK_GATE(vclk_div12_en, 4);
+
+#define T7_VCLK_FIXED_DIV(_name, _div)					\
+static struct clk_fixed_factor t7_##_name = {				\
+	.mult = 1,							\
+	.div = (_div),							\
+	.hw.init = &(struct clk_init_data){				\
+		.name = #_name,						\
+		.ops = &clk_fixed_factor_ops,				\
+		.parent_hws = (const struct clk_hw *[]) {		\
+			&t7_##_name##_en.hw				\
+		},							\
+		.num_parents = 1,					\
+		.flags = CLK_SET_RATE_PARENT,				\
+	},								\
+}
+
+T7_VCLK_FIXED_DIV(vclk_div2, 2);
+T7_VCLK_FIXED_DIV(vclk_div4, 4);
+T7_VCLK_FIXED_DIV(vclk_div6, 6);
+T7_VCLK_FIXED_DIV(vclk_div12, 12);
+
+static const struct clk_hw *t7_vclk_div_hws[] = {
+	&t7_vclk_div1.hw,
+	&t7_vclk_div2.hw,
+	&t7_vclk_div4.hw,
+	&t7_vclk_div6.hw,
+	&t7_vclk_div12.hw,
+};
+
+#define T7_VCLK_LEAF(_name, _reg, _shift, _bit)				\
+static struct clk_regmap t7_##_name##_sel = {				\
+	.data = &(struct clk_regmap_mux_data){				\
+		.offset = (_reg),					\
+		.mask = 0xf,						\
+		.shift = (_shift),					\
+	},								\
+	.hw.init = &(struct clk_init_data){				\
+		.name = #_name "_sel",					\
+		.ops = &clk_regmap_mux_ops,				\
+		.parent_hws = t7_vclk_div_hws,				\
+		.num_parents = ARRAY_SIZE(t7_vclk_div_hws),		\
+		.flags = CLK_SET_RATE_PARENT | CLK_SET_RATE_NO_REPARENT,\
+	},								\
+};									\
+static struct clk_regmap t7_##_name = {					\
+	.data = &(struct clk_regmap_gate_data){				\
+		.offset = VID_CLK0_CTRL2,				\
+		.bit_idx = (_bit),					\
+	},								\
+	.hw.init = &(struct clk_init_data) {				\
+		.name = #_name,						\
+		.ops = &clk_regmap_gate_ops,				\
+		.parent_hws = (const struct clk_hw *[]) {		\
+			&t7_##_name##_sel.hw				\
+		},							\
+		.num_parents = 1,					\
+		.flags = CLK_SET_RATE_PARENT,				\
+	},								\
+}
+
+T7_VCLK_LEAF(cts_encp, VID_CLK0_DIV, 24, 2);
+T7_VCLK_LEAF(cts_encl, VIID_CLK0_DIV, 12, 3);
+T7_VCLK_LEAF(hdmi_tx, HDMI_CLK_CTRL, 16, 5);
+T7_VCLK_LEAF(hdmi_tx_fe, HDMI_CLK_CTRL, 20, 9);
+T7_VCLK_LEAF(hdmi_tx_pnx, ENC0_HDMI_CLK_CTRL, 24, 10);
+
+/*
+ * Last stage before the HDMI transmitter: a source select, a divider and a
+ * gate for each of its pixel, front end and PNX clocks. Source 0 is the
+ * encoder 0 clock above; the encoder 2 clocks are not described.
+ */
+#define T7_HDMITX_OUT(_name, _parent, _shift)				\
+static const struct clk_parent_data t7_##_name##_parents[] = {		\
+	{ .hw = &t7_##_parent.hw },					\
+};									\
+static MESON_COMP_SEL(t7_, _name, ENC_HDMI_CLK_CTRL, (_shift) + 5, 0x3,	\
+		      t7_##_name##_parents, NULL, 0,			\
+		      CLK_SET_RATE_PARENT | CLK_SET_RATE_NO_REPARENT);	\
+static T7_COMP_DIV(_name, ENC_HDMI_CLK_CTRL, (_shift), 4);		\
+static T7_COMP_GATE(_name, ENC_HDMI_CLK_CTRL, (_shift) + 4, 0)
+
+T7_HDMITX_OUT(hdmitx_pixel, hdmi_tx, 0);
+T7_HDMITX_OUT(hdmitx_fe, hdmi_tx_fe, 8);
+T7_HDMITX_OUT(hdmitx_pnx, hdmi_tx_pnx, 16);
+
+static const struct clk_parent_data t7_hdmitx_parents[] = {
+	{ .fw_name = "xtal", },
+	{ .fw_name = "fdiv4", },
+	{ .fw_name = "fdiv3", },
+	{ .fw_name = "fdiv5", },
+};
+
+static MESON_COMP_SEL(t7_, hdmitx_sys, HDMI_CLK_CTRL, 9, 0x3, t7_hdmitx_parents,
+		      NULL, 0, CLK_SET_RATE_NO_REPARENT);
+static T7_COMP_DIV(hdmitx_sys, HDMI_CLK_CTRL, 0, 7);
+static T7_COMP_GATE(hdmitx_sys, HDMI_CLK_CTRL, 8, 0);
+
+static MESON_COMP_SEL(t7_, hdmitx_prif, HTX_CLK_CTRL0, 9, 0x3, t7_hdmitx_parents,
+		      NULL, 0, CLK_SET_RATE_NO_REPARENT);
+static T7_COMP_DIV(hdmitx_prif, HTX_CLK_CTRL0, 0, 7);
+static T7_COMP_GATE(hdmitx_prif, HTX_CLK_CTRL0, 8, 0);
+
+static MESON_COMP_SEL(t7_, hdmitx_200m, HTX_CLK_CTRL0, 25, 0x3, t7_hdmitx_parents,
+		      NULL, 0, CLK_SET_RATE_NO_REPARENT);
+static T7_COMP_DIV(hdmitx_200m, HTX_CLK_CTRL0, 16, 7);
+static T7_COMP_GATE(hdmitx_200m, HTX_CLK_CTRL0, 24, 0);
+
+static MESON_COMP_SEL(t7_, hdmitx_aud, HTX_CLK_CTRL1, 9, 0x3, t7_hdmitx_parents,
+		      NULL, 0, CLK_SET_RATE_NO_REPARENT);
+static T7_COMP_DIV(hdmitx_aud, HTX_CLK_CTRL1, 0, 7);
+static T7_COMP_GATE(hdmitx_aud, HTX_CLK_CTRL1, 8, 0);
+
+static const struct clk_parent_data t7_vpu_parents[] = {
+	{ .fw_name = "fdiv3", },
+	{ .fw_name = "fdiv4", },
+	{ .fw_name = "fdiv5", },
+	{ .fw_name = "fdiv7", },
+	{ .fw_name = "mpll1", },
+	{ .hw = &t7_vid_pll_sel.hw },
+	{ .fw_name = "hifi", },
+	{ .fw_name = "gp0", },
+};
+
+static T7_COMP_SEL(vpu_0, VPU_CLK_CTRL, 9, 0x7, t7_vpu_parents);
+static T7_COMP_DIV(vpu_0, VPU_CLK_CTRL, 0, 7);
+static T7_COMP_GATE(vpu_0, VPU_CLK_CTRL, 8, CLK_SET_RATE_GATE);
+
+static T7_COMP_SEL(vpu_1, VPU_CLK_CTRL, 25, 0x7, t7_vpu_parents);
+static T7_COMP_DIV(vpu_1, VPU_CLK_CTRL, 16, 7);
+static T7_COMP_GATE(vpu_1, VPU_CLK_CTRL, 24, CLK_SET_RATE_GATE);
+
+static struct clk_regmap t7_vpu = {
+	.data = &(struct clk_regmap_mux_data){
+		.offset = VPU_CLK_CTRL,
+		.mask = 0x1,
+		.shift = 31,
+	},
+	.hw.init = &(struct clk_init_data){
+		.name = "vpu",
+		.ops = &clk_regmap_mux_ops,
+		.parent_hws = (const struct clk_hw *[]) {
+			&t7_vpu_0.hw,
+			&t7_vpu_1.hw,
+		},
+		.num_parents = 2,
+		.flags = CLK_SET_RATE_NO_REPARENT,
+	},
+};
+
+static const struct clk_parent_data t7_vapb_parents[] = {
+	{ .fw_name = "fdiv4", },
+	{ .fw_name = "fdiv3", },
+	{ .fw_name = "fdiv5", },
+	{ .fw_name = "fdiv7", },
+	{ .fw_name = "mpll1", },
+	{ .hw = &t7_vid_pll_sel.hw },
+	{ .fw_name = "mpll2", },
+	{ .fw_name = "fdiv2p5", },
+};
+
+static T7_COMP_SEL(vapb_0, VAPBCLK_CTRL, 9, 0x7, t7_vapb_parents);
+static T7_COMP_DIV(vapb_0, VAPBCLK_CTRL, 0, 7);
+static T7_COMP_GATE(vapb_0, VAPBCLK_CTRL, 8, CLK_SET_RATE_GATE);
+
+static T7_COMP_SEL(vapb_1, VAPBCLK_CTRL, 25, 0x7, t7_vapb_parents);
+static T7_COMP_DIV(vapb_1, VAPBCLK_CTRL, 16, 7);
+static T7_COMP_GATE(vapb_1, VAPBCLK_CTRL, 24, CLK_SET_RATE_GATE);
+
+static struct clk_regmap t7_vapb = {
+	.data = &(struct clk_regmap_mux_data){
+		.offset = VAPBCLK_CTRL,
+		.mask = 0x1,
+		.shift = 31,
+	},
+	.hw.init = &(struct clk_init_data){
+		.name = "vapb",
+		.ops = &clk_regmap_mux_ops,
+		.parent_hws = (const struct clk_hw *[]) {
+			&t7_vapb_0.hw,
+			&t7_vapb_1.hw,
+		},
+		.num_parents = 2,
+		.flags = CLK_SET_RATE_NO_REPARENT,
+	},
+};
+
 /* Array of all clocks registered by this provider */
 static struct clk_hw *t7_peripherals_hw_clks[] = {
 	[CLKID_RTC_DUALDIV_IN]		= &t7_rtc_dualdiv_in.hw,
@@ -1243,6 +1597,67 @@ static struct clk_hw *t7_peripherals_hw_clks[] = {
 	[CLKID_SYS_PWM_AB]		= &t7_sys_pwm_ab.hw,
 	[CLKID_SYS_PWM_CD]		= &t7_sys_pwm_cd.hw,
 	[CLKID_SYS_PWM_EF]		= &t7_sys_pwm_ef.hw,
+	[CLKID_HDMI_VID_PLL_DIV]	= &t7_hdmi_vid_pll_div.hw,
+	[CLKID_HDMI_VID_PLL_SEL]	= &t7_hdmi_vid_pll_sel.hw,
+	[CLKID_HDMI_VID_PLL]	= &t7_hdmi_vid_pll.hw,
+	[CLKID_VID_PLL_SEL]	= &t7_vid_pll_sel.hw,
+	[CLKID_VCLK_SEL]	= &t7_vclk_sel.hw,
+	[CLKID_VCLK_DIV]	= &t7_vclk_div.hw,
+	[CLKID_VCLK]		= &t7_vclk.hw,
+	[CLKID_VCLK_DIV1]	= &t7_vclk_div1.hw,
+	[CLKID_VCLK_DIV2_EN]	= &t7_vclk_div2_en.hw,
+	[CLKID_VCLK_DIV4_EN]	= &t7_vclk_div4_en.hw,
+	[CLKID_VCLK_DIV6_EN]	= &t7_vclk_div6_en.hw,
+	[CLKID_VCLK_DIV12_EN]	= &t7_vclk_div12_en.hw,
+	[CLKID_VCLK_DIV2]	= &t7_vclk_div2.hw,
+	[CLKID_VCLK_DIV4]	= &t7_vclk_div4.hw,
+	[CLKID_VCLK_DIV6]	= &t7_vclk_div6.hw,
+	[CLKID_VCLK_DIV12]	= &t7_vclk_div12.hw,
+	[CLKID_CTS_ENCP_SEL]	= &t7_cts_encp_sel.hw,
+	[CLKID_CTS_ENCP]	= &t7_cts_encp.hw,
+	[CLKID_HDMI_TX_SEL]	= &t7_hdmi_tx_sel.hw,
+	[CLKID_HDMI_TX]		= &t7_hdmi_tx.hw,
+	[CLKID_HDMI_TX_FE_SEL]	= &t7_hdmi_tx_fe_sel.hw,
+	[CLKID_HDMI_TX_FE]	= &t7_hdmi_tx_fe.hw,
+	[CLKID_HDMITX_SYS_SEL]	= &t7_hdmitx_sys_sel.hw,
+	[CLKID_HDMITX_SYS_DIV]	= &t7_hdmitx_sys_div.hw,
+	[CLKID_HDMITX_SYS]	= &t7_hdmitx_sys.hw,
+	[CLKID_HDMITX_PRIF_SEL]	= &t7_hdmitx_prif_sel.hw,
+	[CLKID_HDMITX_PRIF_DIV]	= &t7_hdmitx_prif_div.hw,
+	[CLKID_HDMITX_PRIF]	= &t7_hdmitx_prif.hw,
+	[CLKID_HDMITX_200M_SEL]	= &t7_hdmitx_200m_sel.hw,
+	[CLKID_HDMITX_200M_DIV]	= &t7_hdmitx_200m_div.hw,
+	[CLKID_HDMITX_200M]	= &t7_hdmitx_200m.hw,
+	[CLKID_HDMITX_AUD_SEL]	= &t7_hdmitx_aud_sel.hw,
+	[CLKID_HDMITX_AUD_DIV]	= &t7_hdmitx_aud_div.hw,
+	[CLKID_HDMITX_AUD]	= &t7_hdmitx_aud.hw,
+	[CLKID_VPU_0_SEL]	= &t7_vpu_0_sel.hw,
+	[CLKID_VPU_0_DIV]	= &t7_vpu_0_div.hw,
+	[CLKID_VPU_0]		= &t7_vpu_0.hw,
+	[CLKID_VPU_1_SEL]	= &t7_vpu_1_sel.hw,
+	[CLKID_VPU_1_DIV]	= &t7_vpu_1_div.hw,
+	[CLKID_VPU_1]		= &t7_vpu_1.hw,
+	[CLKID_VPU]		= &t7_vpu.hw,
+	[CLKID_VAPB_0_SEL]	= &t7_vapb_0_sel.hw,
+	[CLKID_VAPB_0_DIV]	= &t7_vapb_0_div.hw,
+	[CLKID_VAPB_0]		= &t7_vapb_0.hw,
+	[CLKID_VAPB_1_SEL]	= &t7_vapb_1_sel.hw,
+	[CLKID_VAPB_1_DIV]	= &t7_vapb_1_div.hw,
+	[CLKID_VAPB_1]		= &t7_vapb_1.hw,
+	[CLKID_VAPB]		= &t7_vapb.hw,
+	[CLKID_CTS_ENCL_SEL]	= &t7_cts_encl_sel.hw,
+	[CLKID_CTS_ENCL]	= &t7_cts_encl.hw,
+	[CLKID_HDMI_TX_PNX_SEL]	= &t7_hdmi_tx_pnx_sel.hw,
+	[CLKID_HDMI_TX_PNX]	= &t7_hdmi_tx_pnx.hw,
+	[CLKID_HDMITX_PIXEL_SEL]	= &t7_hdmitx_pixel_sel.hw,
+	[CLKID_HDMITX_PIXEL_DIV]	= &t7_hdmitx_pixel_div.hw,
+	[CLKID_HDMITX_PIXEL]	= &t7_hdmitx_pixel.hw,
+	[CLKID_HDMITX_FE_SEL]	= &t7_hdmitx_fe_sel.hw,
+	[CLKID_HDMITX_FE_DIV]	= &t7_hdmitx_fe_div.hw,
+	[CLKID_HDMITX_FE]	= &t7_hdmitx_fe.hw,
+	[CLKID_HDMITX_PNX_SEL]	= &t7_hdmitx_pnx_sel.hw,
+	[CLKID_HDMITX_PNX_DIV]	= &t7_hdmitx_pnx_div.hw,
+	[CLKID_HDMITX_PNX]	= &t7_hdmitx_pnx.hw,
 };
 
 static const struct meson_clkc_data t7_peripherals_data = {
-- 
2.56.1

