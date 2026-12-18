Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C76E6606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:52:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=vhd6IXp2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F5D4113781;
	Fri, 18 Dec 2026 14:52:04 +0000 (UTC)
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com
 [209.85.218.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EC91B113786
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:51:54 +0000 (UTC)
Received: by mail-ej1-f42.google.com with SMTP id
 a640c23a62f3a-c56c646b924so97582666b.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 06:51:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1797605513; x=1798210313; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JiejHtP7aKUJHHcfXInPuFrw1RjOKhwtFdpaK6CvTto=;
 b=vhd6IXp23NvJWMO0Ukj10A0uzJEYGxIs255Md6oVwzUlck0Vfb5hvYAJoLHefqNWO9
 03OwmCKyI1qM8qYnDmSQGo7hHfMWvUuNrjtOGzwHnKw22S6T61OfBbUpnKw9H4+Plpzi
 Wwj2yLoSS4TFPUTwoIQ7VqQh84UXQfgDD8XjI4/ZrQph8x4aIGKowBIbKW2bn0UA+1NF
 xEnBgWGjzQ7JUeTSfo6XRYqbG40xe1M9WjymPAumXM5CqppLzou+mw5V0U2qLVNVJfQR
 4lSB6LNWfP+SF+JXqgLAGEmsMJfuncjysoTVbuJeVJQbRNCQVizDMj0KOr+jFFRAqS9V
 C2wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797605513; x=1798210313;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JiejHtP7aKUJHHcfXInPuFrw1RjOKhwtFdpaK6CvTto=;
 b=YDohqbuO3Wga5Pt1nVfRCxEfSZHdYsTQ3dOQqfZOadqcZu4d7z8lhgRDL6y38ZcrZb
 2LGm96Ijdwwkaw3wgITjlFYDd//qQ6EDwfG8ZaAe+8nOqgZozv5xNAOx+90HCCCg7Nvu
 QGHK8fZV3/8KfodLtujOevEdHKAh86sseQzFJYVpmQISBNA2dNIGAohZ89UurPMBldiu
 CX48y5JEyl+nj9sOU74WMEqPCbFLe8taJ0Lcsyn8KW3gMsp6yLHhBvinJDoKpD4/IxOI
 x/xOcjsMlii4AmW4cMC+JtZA+BQT7qKLHRoJ3hSW8+qYEURZZT1/mE3FLexOGtNRs72q
 vRNA==
X-Forwarded-Encrypted: i=1;
 AL+hErHLyR7QWsMvPy13lmveD4wTuY/tbXq3n8bUzymBtpf/Fw6A+sDA4+wxRO96cOxlwnS1BLQ8qvH9yc8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHeucECktNfMVYt72W9H7t+tRbUPOH/50LONb2fHha56+fTEaRt
 om9LDuzX3BCgZbXtqyU6w6HeGbxiw/TQ70VTG4YY1wU+BQ+LRygkkncuI9+h6ddGsprcU0K+oF/
 b8p8IOMpefg==
X-Gm-Gg: AZFdTZfcyeVPGczw8+1VnsJe2OfZt8Bx+Naw6Dr66d5D+NowgEN3ktGW/3W0iEDEp73
 4lQaP61sWim+UwKx29sk2+dNG0c6UGt4XiQ/OSnORWcxbuPZJkYzsZBhvWYku+p9lZi3jKZNa73
 7hBNlxhLWn6UF1/pgGNfy3jBhXzRDdlV8uenyyNaWSOBEE1Xyy09FOr3aWdFkhD5IgAqugM/P/c
 /PZ7wJacoEtQ+gy84CyAdTzVVwzPRAfgpWHLcGmKPhRkKs9IGE7yJ3K9bnjB7v3wu0t7TMkyFyj
 YVZfqnv72naPJHAdYrv4a/4sx/h0B4mMdn0lqVLoKjKkZAGRUt+qsiP+FnCob2QKlwgJYTz5j2h
 77qrv4Kix3epoQWwVWOd74074XEYwwsUpnKHfkmxafEGwbpOHU5NeNaOxLCLrLD9Y66TrD7EEiu
 LxSh4BqRjWIPWCnvF5xTgGty8gQxY8rGvL3st3YJxIwDcH2bqGV86qufKSEVw9/UHXIpmMpzXbm
 HGQpdVzIzHgLO9c6mtuhTFIpE3fdWULP6DWoMFLKQG2tNAnUg4A+QbGY+9I3owPx4tVKModZa4m
 4dA7e0d3Zbh8EpO5TbvpLc1pMbIuksYKhc4RP0k0AwgejGeDmlFDwx2J7e0j7ea1J1BsGo/lj0N
 SPC/NOZH1Dc1uJzsfX/xtfz2cOGtFcg==
X-Received: by 2002:a17:907:c23:b0:c59:90be:188d with SMTP id
 a640c23a62f3a-c5990be21cdmr16335766b.3.1797605513315; 
 Fri, 18 Dec 2026 06:51:53 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl.
 [144.178.202.138]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670ef4e77sm267801966b.72.2026.12.18.06.51.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 06:51:53 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 15:51:53 +0100
Subject: [PATCH 7/8] drm/msm/dsi_phy_10nm: Fix reading zero as PLL rates
 when unprepared
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-10nm-phy-fixes-v1-7-d1cf48dbd918@fairphone.com>
References: <20261218-10nm-phy-fixes-v1-0-d1cf48dbd918@fairphone.com>
In-Reply-To: <20261218-10nm-phy-fixes-v1-0-d1cf48dbd918@fairphone.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797605507; l=7856;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=7WFTJGvMsrURcIoYLlYgedCCTjw+3uedFZVG5wq/Y0E=;
 b=ZH9g4JoHku6UaCAI9Wa9TTpDd/mD5ZVxI7czKCYQ0tcoNR5Cf7RLg702yjG/ausFzWUgR6tSb
 24+DErhkmmgAWJ5BBy44+gIZCOeUG9efvJ651FH5XF1Oi748DLgiFi5
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hardware Programming Guide for DSI PHY says that PLL_SHUTDOWNB and
DIGTOP_PWRDN_B have to be asserted for any PLL register access.
Whenever dsi_pll_10nm_vco_recalc_rate() or dsi_pll_10nm_vco_set_rate()
were called on unprepared PLL, driver read values of zero leading to all
sort of further troubles, like failing to set pixel and byte clock
rates.

Asserting the PLL shutdown bit is done by dsi_pll_enable_pll_bias() (and
corresponding dsi_pll_disable_pll_bias()) which are called through the
code, including from PLL .prepare() and .unprepare() callbacks.

The .set_rate() and .recalc_rate() can be called almost anytime from
external users including times when PLL is or is not prepared, thus
driver should not interfere with the prepare status.

Implement simple reference counting for the PLL bias, so
set_rate/recalc_rate will not change the status of prepared PLL.

And program PLL_SYSTEM_MUXES on the first PHY enable then as well.

Inspired by a change for dsi_phy_7nm by Krzysztof Kozlowski, with Xu
Qianhui's "program PLL_SYSTEM_MUXES on the first PHY enable" squashed
in.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c | 54 ++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
index d82da58bb644..686f3a02199f 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
@@ -81,6 +81,13 @@ struct dsi_pll_10nm {
 	/* protects REG_DSI_10nm_PHY_CMN_CLK_CFG1 register */
 	spinlock_t pclk_mux_lock;
 
+	/*
+	 * protects REG_DSI_10nm_PHY_CMN_CTRL_0 register and pll_enable_cnt
+	 * member
+	 */
+	spinlock_t pll_enable_lock;
+	int pll_enable_cnt;
+
 	struct pll_10nm_cached_state cached_state;
 
 	struct dsi_pll_10nm *slave;
@@ -106,6 +113,9 @@ struct dsi_phy_10nm_tuning_cfg {
  */
 static struct dsi_pll_10nm *pll_10nm_list[DSI_MAX];
 
+static void dsi_pll_enable_pll_bias(struct dsi_pll_10nm *pll);
+static void dsi_pll_disable_pll_bias(struct dsi_pll_10nm *pll);
+
 static void dsi_pll_setup_config(struct dsi_pll_config *config)
 {
 	config->ssc_freq = 31500;
@@ -258,6 +268,7 @@ static int dsi_pll_10nm_vco_set_rate(struct clk_hw *hw, unsigned long rate,
 	struct dsi_pll_10nm *pll_10nm = to_pll_10nm(hw);
 	struct dsi_pll_config config;
 
+	dsi_pll_enable_pll_bias(pll_10nm);
 	DBG("DSI PLL%d rate=%lu, parent's=%lu", pll_10nm->phy->id, rate,
 	    parent_rate);
 
@@ -275,6 +286,7 @@ static int dsi_pll_10nm_vco_set_rate(struct clk_hw *hw, unsigned long rate,
 
 	dsi_pll_ssc_commit(pll_10nm, &config);
 
+	dsi_pll_disable_pll_bias(pll_10nm);
 	/* flush, ensure all register writes are done*/
 	wmb();
 
@@ -304,25 +316,48 @@ static int dsi_pll_10nm_lock_status(struct dsi_pll_10nm *pll)
 
 static void dsi_pll_disable_pll_bias(struct dsi_pll_10nm *pll)
 {
+	unsigned long flags;
 	u32 data;
 
+	spin_lock_irqsave(&pll->pll_enable_lock, flags);
+	--pll->pll_enable_cnt;
+	if (pll->pll_enable_cnt < 0) {
+		spin_unlock_irqrestore(&pll->pll_enable_lock, flags);
+		DRM_DEV_ERROR_RATELIMITED(&pll->phy->pdev->dev,
+					  "bug: imbalance in disabling PLL bias\n");
+		return;
+	} else if (pll->pll_enable_cnt > 0) {
+		spin_unlock_irqrestore(&pll->pll_enable_lock, flags);
+		return;
+	} /* else: == 0 */
+
 	data = readl(pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
 	data &= ~DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB;
 
 	writel(0, pll->phy->pll_base + REG_DSI_10nm_PHY_PLL_SYSTEM_MUXES);
 	writel(data, pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
+	spin_unlock_irqrestore(&pll->pll_enable_lock, flags);
 	ndelay(250);
 }
 
 static void dsi_pll_enable_pll_bias(struct dsi_pll_10nm *pll)
 {
+	unsigned long flags;
 	u32 data;
 
+	spin_lock_irqsave(&pll->pll_enable_lock, flags);
+	if (pll->pll_enable_cnt++) {
+		spin_unlock_irqrestore(&pll->pll_enable_lock, flags);
+		WARN_ON(pll->pll_enable_cnt == INT_MAX);
+		return;
+	}
+
 	data = readl(pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
 	data |= DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB;
 	writel(data, pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
 
 	writel(0xc0, pll->phy->pll_base + REG_DSI_10nm_PHY_PLL_SYSTEM_MUXES);
+	spin_unlock_irqrestore(&pll->pll_enable_lock, flags);
 	ndelay(250);
 }
 
@@ -447,6 +482,7 @@ static unsigned long dsi_pll_10nm_vco_recalc_rate(struct clk_hw *hw,
 	u32 dec;
 	u64 pll_freq, tmp64;
 
+	dsi_pll_enable_pll_bias(pll_10nm);
 	dec = readl(base + REG_DSI_10nm_PHY_PLL_DECIMAL_DIV_START_1);
 	dec &= 0xff;
 
@@ -471,6 +507,8 @@ static unsigned long dsi_pll_10nm_vco_recalc_rate(struct clk_hw *hw,
 	DBG("DSI PLL%d returning vco rate = %lu, dec = %x, frac = %x",
 	    pll_10nm->phy->id, (unsigned long)vco_rate, dec, frac);
 
+	dsi_pll_disable_pll_bias(pll_10nm);
+
 	return (unsigned long)vco_rate;
 }
 
@@ -504,6 +542,7 @@ static void dsi_10nm_pll_save_state(struct msm_dsi_phy *phy)
 	void __iomem *phy_base = pll_10nm->phy->base;
 	u32 cmn_clk_cfg0, cmn_clk_cfg1;
 
+	dsi_pll_enable_pll_bias(pll_10nm);
 	cached->pll_out_div = readl(pll_10nm->phy->pll_base +
 			REG_DSI_10nm_PHY_PLL_PLL_OUTDIV_RATE);
 	cached->pll_out_div &= 0x3;
@@ -515,6 +554,7 @@ static void dsi_10nm_pll_save_state(struct msm_dsi_phy *phy)
 	cmn_clk_cfg1 = readl(phy_base + REG_DSI_10nm_PHY_CMN_CLK_CFG1);
 	cached->pll_mux = FIELD_GET(DSI_10nm_PHY_CMN_CLK_CFG1_DSICLK_SEL__MASK, cmn_clk_cfg1);
 
+	dsi_pll_disable_pll_bias(pll_10nm);
 	DBG("DSI PLL%d outdiv %x bit_clk_div %x pix_clk_div %x pll_mux %x",
 	    pll_10nm->phy->id, cached->pll_out_div, cached->bit_clk_div,
 	    cached->pix_clk_div, cached->pll_mux);
@@ -717,8 +757,10 @@ static int dsi_pll_10nm_init(struct msm_dsi_phy *phy)
 
 	spin_lock_init(&pll_10nm->postdiv_lock);
 	spin_lock_init(&pll_10nm->pclk_mux_lock);
+	spin_lock_init(&pll_10nm->pll_enable_lock);
 
 	pll_10nm->phy = phy;
+	phy->pll_data = pll_10nm;
 
 	ret = pll_10nm_register(pll_10nm, phy->provided_clocks->hws);
 	if (ret) {
@@ -824,7 +866,9 @@ static int dsi_10nm_phy_enable(struct msm_dsi_phy *phy,
 	u32 const delay_us = 5;
 	u32 const timeout_us = 1000;
 	struct msm_dsi_dphy_timing *timing = &phy->timing;
+	struct dsi_pll_10nm *pll = phy->pll_data;
 	void __iomem *base = phy->base;
+	unsigned long flags;
 	struct dsi_phy_10nm_tuning_cfg *tuning_cfg = phy->tuning_cfg;
 	u32 data;
 
@@ -848,10 +892,14 @@ static int dsi_10nm_phy_enable(struct msm_dsi_phy *phy,
 		return -EINVAL;
 	}
 
+	spin_lock_irqsave(&pll->pll_enable_lock, flags);
+	pll->pll_enable_cnt = 1;
 	/* de-assert digital and pll power down */
 	data = DSI_10nm_PHY_CMN_CTRL_0_DIGTOP_PWRDN_B |
 	       DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB;
 	writel(data, base + REG_DSI_10nm_PHY_CMN_CTRL_0);
+	writel(0xc0, pll->phy->pll_base + REG_DSI_10nm_PHY_PLL_SYSTEM_MUXES);
+	spin_unlock_irqrestore(&pll->pll_enable_lock, flags);
 
 	/* Assert PLL core reset */
 	writel(0x00, base + REG_DSI_10nm_PHY_CMN_PLL_CNTRL);
@@ -914,7 +962,9 @@ static int dsi_10nm_phy_enable(struct msm_dsi_phy *phy,
 
 static void dsi_10nm_phy_disable(struct msm_dsi_phy *phy)
 {
+	struct dsi_pll_10nm *pll = phy->pll_data;
 	void __iomem *base = phy->base;
+	unsigned long flags;
 	u32 data;
 
 	DBG("");
@@ -930,8 +980,12 @@ static void dsi_10nm_phy_disable(struct msm_dsi_phy *phy)
 	writel(data, base + REG_DSI_10nm_PHY_CMN_CTRL_0);
 	writel(0, base + REG_DSI_10nm_PHY_CMN_LANE_CTRL0);
 
+	spin_lock_irqsave(&pll->pll_enable_lock, flags);
+	pll->pll_enable_cnt = 0;
 	/* Turn off all PHY blocks */
 	writel(0x00, base + REG_DSI_10nm_PHY_CMN_CTRL_0);
+	spin_unlock_irqrestore(&pll->pll_enable_lock, flags);
+
 	/* make sure phy is turned off */
 	wmb();
 

-- 
2.56.1

