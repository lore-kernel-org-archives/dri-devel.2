Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B374606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:17:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zmQ3otGh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A20D210F1BB;
	Mon, 30 Nov 2026 15:17:27 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8049F10E16F
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 10:30:10 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so8374103f8f.2
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 02:30:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795948209; x=1796553009; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=lorOvDpfcpG+ckD/tufesLsJ9S2u1LpGKFGNcqqsN3I=;
 b=zmQ3otGh8R4WjxPqZD4q+QlSKBQYiOhBVcWtUcbJZkV2MdB7eEotLBlMa/oePD8YlE
 soHWN7zu/EbiJ6ylAJBT2T2cuppTIo/pk35tT7jfGeWGyNdLxP5gInWHceWqJpq5TvYL
 ijKRWnCArXk5/2xkpgRH2fgzHqT9ejO5kt81WX+bKky9B1iCWc/y/1b0A79qLRJzeAAU
 iCadxfFyEu80FmCWNo4LyspKr28z0R+3T8uPpIdQcLq1R+6jUfeaLY0OYc65Ef1nTmd8
 /UEr8G4nfc84Ej1SrHqRsQLKbi7QIa6JUK+mBIG8vM5XNggtuS4acVHysTFBSFoLpWqR
 Pa/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795948209; x=1796553009;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lorOvDpfcpG+ckD/tufesLsJ9S2u1LpGKFGNcqqsN3I=;
 b=M1FKV6OpqBEX9aBcoeTb23IgHe3n7yFafh2pqZC5xcDuXk6C/11UMkDDpjBdsgiht2
 ZkO+x71lW/CCs8RlgeOudjChtamNzjkv5A58waq1M3gdzYdpiL2r4v1xCu/k34Mf9vhG
 MhtfwrAv7Yd9yZKAeU5LnecJ+/uGkns++9hsYSs5YQhnzxJw10SXLz77VfgH7wQikEf5
 ggrmCgT2b7FZCg775ueU/y7ga3mMNmFgdeW6nwhvIin20W1cFJUohQzWzIr6qyLrIw0Q
 wtrGAO0VNxIKo0aenc9dJw+r9HkqfD96so7suJ7wmJAhzrLWBsNX2L0kEIP6+Rheb1WS
 Nrrw==
X-Forwarded-Encrypted: i=1;
 AL+hErFr6RiW+MAoIYWQa2C/xtkgJsEnu4ICzR4OSFM87FOgHNJI0u2dTvnQQ+hMLmvgcgbcnOusa7SKPk4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9KxV4uBOWRKITLswN5niW9nHv47bvpEid9xE14OHObmbmAeSid
 cYvJD+J1vZSH1tr3Lc8l0Q/uIZu+GrGtLcKeZIc3qcKMAMQdNqf8Dfr8
X-Gm-Gg: AZFdTZdsY/eo5M7jCQrvCa91H6K2xCG8f4EX+wI1ZFwAywdnUxZvlcDfgevbNSN1wvL
 TUAa7nEYkXhgY6+pX1A2FTrtg0g3DiepcS8032euKKhsUbuYOfWQi2hqbmTRSC0L5qJ8oJsqH/+
 WuFfRbxMBdVaW/6ZLYFNqZkboSkk/PAO71zM6DXk0NQvh5o0xb37TWrioVuMJVRsseHaJH0UV0d
 inLEmkeYZhxKFaYZk1Wup3PDWohF1GPD5BGPGjlie9GvBNWozGfZZ6Nck+WyaKOCk+1EtwPaiJ9
 CsX4V7OUJZX76eU9gVruwWKns7oPjscmNL0SSJXsGosd4Le9M/wkD2LOgH4SvjQuLgKbtYD+rPq
 nJGbb8WkKOodQG46HQtUTkfe+cxRV1EZ47uj7P2Ni+hDDVaZdGizOUCGfKLOz2EAakagK27DWFT
 0Lv5eDf1rMXQBdv/xq963IdzpUOrCAhSzXVl4AQDP4wgy24JA6sKpplCGzonyVDyTX53szzMcFU
 AHizoFflKI6jZAiciCIsrQT/NlfA0olBOGYUkrGZdKG9mpnMgSHLcauPbzOF89xKdcS876n2vlR
 tgpmWWZw7hUwmbLwcsMMyGyHVdu0duU57YHKnyIoocsROxX5UPOH1+3RBfJWhCmrbnNRrmSF7Jm
 A
X-Received: by 2002:a05:6000:2489:b0:4a5:8f40:a644 with SMTP id
 ffacd0b85a97d-4abb1baa9eamr60726090f8f.9.1795948208646; 
 Sun, 29 Nov 2026 02:30:08 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de.
 [188.245.103.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b110c50sm57165005f8f.37.2026.11.29.02.30.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 02:30:07 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kavan Smith <kavansmith82@gmail.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Vladimir Bely <vlwwwwww@gmail.com>,
 stable@vger.kernel.org
Subject: [PATCH] drm/msm/dsi: phy_28nm: return exact PLL-achievable VCO rate
 in determine_rate
Date: Sun, 29 Nov 2026 13:30:04 +0300
Message-ID: <20261129103004.357862-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_LOCAL_NOVOWEL,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 6cd33b6f4155 ("drm/msm/dsi: round 6G byte clock rate to the
PLL-achievable value") relies on clk_round_rate(byte_clk) returning the
rate the DSI PHY PLL actually achieves so later link_clk_set_rate() calls
from msm_dsi_host_xfer_prepare() become no-ops in the clock framework and
do not re-lock the live PLL during video scanout.

However, dsi_pll_28nm_clk_determine_rate() only clamps req->rate to
[min_pll_rate, max_pll_rate] without quantizing it to the PLL's SDM
fractional-N grid, while dsi_pll_28nm_clk_set_rate() truncates the
multiplier via a 1/1000 intermediate step.  For example, on MSM8916 with
the Samsung AMS452EF01 panel (requested byte clock 57741000 Hz, VCO
461928000 Hz), clk_round_rate() still returns 57741000 Hz whereas
recalc_rate() reads back 57739160 Hz (VCO 461913281 Hz).  Every runtime
DCS command (such as backlight updates) therefore still sees a rate
mismatch and re-programs the live 28nm PLL, producing visible scanout
corruption.

Compute the 16-bit fractional-N divider and resulting VCO rate in a
shared helper dsi_pll_28nm_calc_vco_rate() used by both determine_rate()
and set_rate(), matching the exact mult_frac() formula in recalc_rate().
Also set CLK_DIVIDER_ROUND_CLOSEST on analog_postdiv and
CLK_MUX_ROUND_CLOSEST on byte_mux so rounding the returned byte clock a
second time stays on the same divider/mux path instead of rejecting a
1 Hz higher VCO rate.

Tested on Samsung Galaxy A3 (SM-A300F, MSM8916, AMS452EF01): byte clock
settles at 57740991 Hz (VCO 461927929 Hz, within 5 Hz of pixel clock)
and backlight updates no longer corrupt scanout.

Fixes: 6cd33b6f4155 ("drm/msm/dsi: round 6G byte clock rate to the PLL-achievable value")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_28nm.c | 119 +++++++++++++++------
 1 file changed, 87 insertions(+), 32 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_28nm.c b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_28nm.c
index d00e415b9..2d4a29b54 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_28nm.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_28nm.c
@@ -6,6 +6,7 @@
 #include <dt-bindings/clock/qcom,dsi-phy-28nm.h>
 #include <linux/clk.h>
 #include <linux/clk-provider.h>
+#include <linux/math64.h>
 
 #include "dsi_phy.h"
 #include "dsi.xml.h"
@@ -114,31 +115,101 @@ static void pll_28nm_software_reset(struct dsi_pll_28nm *pll_28nm)
 /*
  * Clock Callbacks
  */
+static unsigned long dsi_pll_28nm_calc_vco_rate(struct dsi_pll_28nm *pll_28nm,
+						unsigned long rate,
+						u32 *div_fb, u32 *frac_n,
+						bool *frac_n_mode)
+{
+	unsigned long min_rate = pll_28nm->phy->cfg->min_pll_rate;
+	unsigned long max_rate = pll_28nm->phy->cfg->max_pll_rate;
+	unsigned long actual;
+	u32 ref_clk, div, frac;
+
+	rate = clamp_t(unsigned long, rate, min_rate, max_rate);
+
+	if (rate % VCO_REF_CLK_RATE == 0) {
+		if (frac_n_mode)
+			*frac_n_mode = false;
+		if (div_fb)
+			*div_fb = rate / VCO_REF_CLK_RATE;
+		if (frac_n)
+			*frac_n = 0;
+		return rate;
+	}
+
+	ref_clk = VCO_REF_CLK_RATE * 2;
+	div = rate / ref_clk;
+	frac = DIV_ROUND_CLOSEST_ULL((u64)(rate % ref_clk) << 16, ref_clk);
+	if (frac >= BIT(16)) {
+		div++;
+		frac = 0;
+	}
+
+	actual = ref_clk * div + mult_frac((unsigned long)ref_clk, frac, BIT(16));
+	if (actual > max_rate) {
+		if (frac > 0) {
+			frac--;
+		} else {
+			div--;
+			frac = BIT(16) - 1;
+		}
+		actual = ref_clk * div + mult_frac((unsigned long)ref_clk, frac, BIT(16));
+	} else if (actual < min_rate) {
+		frac++;
+		if (frac >= BIT(16)) {
+			div++;
+			frac = 0;
+		}
+		actual = ref_clk * div + mult_frac((unsigned long)ref_clk, frac, BIT(16));
+	}
+
+	if (frac == 0) {
+		if (frac_n_mode)
+			*frac_n_mode = false;
+		if (div_fb)
+			*div_fb = actual / VCO_REF_CLK_RATE;
+		if (frac_n)
+			*frac_n = 0;
+		return actual;
+	}
+
+	if (frac_n_mode)
+		*frac_n_mode = true;
+	if (div_fb)
+		*div_fb = div;
+	if (frac_n)
+		*frac_n = frac;
+	return actual;
+}
+
 static int dsi_pll_28nm_clk_set_rate(struct clk_hw *hw, unsigned long rate,
 		unsigned long parent_rate)
 {
 	struct dsi_pll_28nm *pll_28nm = to_pll_28nm(hw);
 	struct device *dev = &pll_28nm->phy->pdev->dev;
 	void __iomem *base = pll_28nm->phy->pll_base;
-	unsigned long div_fbx1000, gen_vco_clk;
-	u32 refclk_cfg, frac_n_mode, frac_n_value;
+	unsigned long gen_vco_clk;
+	bool frac_n_mode;
+	u32 refclk_cfg, div_fb, frac_n_value;
 	u32 sdm_cfg0, sdm_cfg1, sdm_cfg2, sdm_cfg3;
 	u32 cal_cfg10, cal_cfg11;
-	u32 rem;
 	int i;
 
 	VERB("rate=%lu, parent's=%lu", rate, parent_rate);
 
+	gen_vco_clk = dsi_pll_28nm_calc_vco_rate(pll_28nm, rate, &div_fb,
+						 &frac_n_value, &frac_n_mode);
+
 	/* Force postdiv2 to be div-4 */
 	writel(3, base + REG_DSI_28nm_PHY_PLL_POSTDIV2_CFG);
 
 	/* Configure the Loop filter resistance */
 	for (i = 0; i < LPFR_LUT_SIZE; i++)
-		if (rate <= lpfr_lut[i].vco_rate)
+		if (gen_vco_clk <= lpfr_lut[i].vco_rate)
 			break;
 	if (i == LPFR_LUT_SIZE) {
 		DRM_DEV_ERROR(dev, "unable to get loop filter resistance. vco=%lu\n",
-				rate);
+				gen_vco_clk);
 		return -EINVAL;
 	}
 	writel(lpfr_lut[i].resistance, base + REG_DSI_28nm_PHY_PLL_LPFR_CFG);
@@ -147,42 +218,26 @@ static int dsi_pll_28nm_clk_set_rate(struct clk_hw *hw, unsigned long rate,
 	writel(0x70, base + REG_DSI_28nm_PHY_PLL_LPFC1_CFG);
 	writel(0x15, base + REG_DSI_28nm_PHY_PLL_LPFC2_CFG);
 
-	rem = rate % VCO_REF_CLK_RATE;
-	if (rem) {
-		refclk_cfg = DSI_28nm_PHY_PLL_REFCLK_CFG_DBLR;
-		frac_n_mode = 1;
-		div_fbx1000 = rate / (VCO_REF_CLK_RATE / 500);
-		gen_vco_clk = div_fbx1000 * (VCO_REF_CLK_RATE / 500);
-	} else {
-		refclk_cfg = 0x0;
-		frac_n_mode = 0;
-		div_fbx1000 = rate / (VCO_REF_CLK_RATE / 1000);
-		gen_vco_clk = div_fbx1000 * (VCO_REF_CLK_RATE / 1000);
-	}
+	refclk_cfg = frac_n_mode ? DSI_28nm_PHY_PLL_REFCLK_CFG_DBLR : 0x0;
 
 	DBG("refclk_cfg = %d", refclk_cfg);
-
-	rem = div_fbx1000 % 1000;
-	frac_n_value = (rem << 16) / 1000;
-
-	DBG("div_fb = %lu", div_fbx1000);
-	DBG("frac_n_value = %d", frac_n_value);
-
+	DBG("div_fb = %u", div_fb);
+	DBG("frac_n_value = %u", frac_n_value);
 	DBG("Generated VCO Clock: %lu", gen_vco_clk);
-	rem = 0;
+
 	sdm_cfg1 = readl(base + REG_DSI_28nm_PHY_PLL_SDM_CFG1);
 	sdm_cfg1 &= ~DSI_28nm_PHY_PLL_SDM_CFG1_DC_OFFSET__MASK;
 	if (frac_n_mode) {
 		sdm_cfg0 = 0x0;
 		sdm_cfg0 |= DSI_28nm_PHY_PLL_SDM_CFG0_BYP_DIV(0);
 		sdm_cfg1 |= DSI_28nm_PHY_PLL_SDM_CFG1_DC_OFFSET(
-				(u32)(((div_fbx1000 / 1000) & 0x3f) - 1));
+				(div_fb & 0x3f) - 1);
 		sdm_cfg3 = frac_n_value >> 8;
 		sdm_cfg2 = frac_n_value & 0xff;
 	} else {
 		sdm_cfg0 = DSI_28nm_PHY_PLL_SDM_CFG0_BYP;
 		sdm_cfg0 |= DSI_28nm_PHY_PLL_SDM_CFG0_BYP_DIV(
-				(u32)(((div_fbx1000 / 1000) & 0x3f) - 1));
+				(div_fb & 0x3f) - 1);
 		sdm_cfg1 |= DSI_28nm_PHY_PLL_SDM_CFG1_DC_OFFSET(0);
 		sdm_cfg2 = 0;
 		sdm_cfg3 = 0;
@@ -538,9 +593,8 @@ static int dsi_pll_28nm_clk_determine_rate(struct clk_hw *hw,
 {
 	struct dsi_pll_28nm *pll_28nm = to_pll_28nm(hw);
 
-	req->rate = clamp_t(unsigned long, req->rate,
-			    pll_28nm->phy->cfg->min_pll_rate,
-			    pll_28nm->phy->cfg->max_pll_rate);
+	req->rate = dsi_pll_28nm_calc_vco_rate(pll_28nm, req->rate,
+					       NULL, NULL, NULL);
 
 	return 0;
 }
@@ -650,7 +704,7 @@ static int pll_28nm_register(struct dsi_pll_28nm *pll_28nm, struct clk_hw **prov
 			&pll_28nm->clk_hw, CLK_SET_RATE_PARENT,
 			pll_28nm->phy->pll_base +
 				REG_DSI_28nm_PHY_PLL_POSTDIV1_CFG,
-			0, 4, 0, NULL);
+			0, 4, CLK_DIVIDER_ROUND_CLOSEST, NULL);
 	if (IS_ERR(analog_postdiv))
 		return PTR_ERR(analog_postdiv);
 
@@ -675,7 +729,8 @@ static int pll_28nm_register(struct dsi_pll_28nm *pll_28nm, struct clk_hw **prov
 				&pll_28nm->clk_hw,
 				indirect_path_div2,
 			}), 2, CLK_SET_RATE_PARENT, pll_28nm->phy->pll_base +
-				REG_DSI_28nm_PHY_PLL_VREG_CFG, 1, 1, 0, NULL);
+				REG_DSI_28nm_PHY_PLL_VREG_CFG, 1, 1,
+			CLK_MUX_ROUND_CLOSEST, NULL);
 	if (IS_ERR(byte_mux))
 		return PTR_ERR(byte_mux);
 

base-commit: dca2f1b25860f8caa0406f858e76a3a21671a012
-- 
2.43.0

