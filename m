Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC236606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=Scagwto8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F0444113776;
	Fri, 18 Dec 2026 14:52:01 +0000 (UTC)
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com
 [209.85.218.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0EC2D113776
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:51:52 +0000 (UTC)
Received: by mail-ej1-f51.google.com with SMTP id
 a640c23a62f3a-c50aaad19fbso242248766b.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 06:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1797605510; x=1798210310; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pe9LJ+8TUzL9s6JzTsU7SF90ep+ZMPD8GzryztrXdNM=;
 b=Scagwto8kKcQ09LDcziTisHCRjb6zkS4r9Cl822Uo8C56wE5iizQ30kvZbMETkGN3g
 zz+eLyuseG7q98WF+++s0izeMMkbxdSRFm34aqBCRGzu4+GwvP5an9soQntM7rI8FyE2
 YrWCde00h4QH2xJYnPaqs+F1F2mGa48y0DsS0pWPRwv5oyX21pfmTWJo2WMk+r65pzmj
 FkiKjWZQ8xIEKZPnwoGjhNquvdLfxLHn+MJAbgEHXmzxXV8++l8HWqSauQRZMQUa4adA
 q/Bpuj0sXgikCWh06SUuGvPfXkoqQp6TITDQM1JuYkeC2NTkmp+IzJtYvYwcG0ggu3Zc
 Vq4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797605510; x=1798210310;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pe9LJ+8TUzL9s6JzTsU7SF90ep+ZMPD8GzryztrXdNM=;
 b=BDQXaysOfi2M2q/UNqIDoDJhISpMEXMZucVn1X/L53/pbMj68gXpuGaBrx3QOVJyPD
 LbEjOCgYIHNK/TTavFyGkM4U3LfpnDvmfDoY75OKDfGY5km2+DqEQvPEiPs0QXsr1R0b
 0Qj60fFdaYHzH62CJsH5Ff1o3tjY8K1USzWBonG4I/HT0FO4KsIf4myjERwDgAHInFFD
 T2J6Zl4YUiQdsNcu4uDr4jh6+silub67NtfKOCNQ8o1BFBqBBcQfHP5xl7ztKBW5brql
 Alx9aHDAFcOFdBFJ0zFDwfK7xy5ndAb3LdrXsnmr6WVLjHmpLhXWohgJTDSQEN+Odv5D
 Xsew==
X-Forwarded-Encrypted: i=1;
 AL+hErGPdpi2a/IANCxvm+6AV0bZqljdj6FUwoMIRbT10gcb5E5B17tC9hONdv/yOeUxk8hQQoloea3PR/Q=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFth7rjp91xjjuuDElkyr2q3ZCEdsRZIfzC68rdMdsT+OCMnNJ+
 48Klz1k+TwVVDzdE+P9tLaFxemq5fvouxSL4wRHyHb+n8eRB0IDx3PY+BkfZCPMPyD+5HZz8r2N
 3rfce+4IHeg==
X-Gm-Gg: AZFdTZdN3LRM55XUoWxY4rpVanSbGfApyKMaIYpBnEc2j3ZGbt+fWjYm6kHUhnik7QD
 hYstV6TK7eaLJjxG+ArEzhN0j2kygKgT6nD9bpea/CNQa9rWAkB0PzEortP/E/Axd4POXRuYvlO
 yWtxkEAY8Kh+ZJPHH4DzAw/nxAdkfr7rNU9vWy0Tp5nMKOfyPWYKbW9tFDnJMBaqKXOqffbsM1H
 MNI5gFpa6O9tV2PsbMsFZV6Eltt93in7IK69+jAZbSA6dLHt7Q5fETMTAIb+ZZ6XRGGN8Wgi8sx
 Asp0vrQZEV6UAoDwjgGPbzrTBRoCEkAniQvO8z1aK+IcImz7ZrhmlErRt0rXCcNWfxvBTc4iYRm
 wtomYIMedxCiilQ4nboepsGHiyFauBpAcRyIySm92IOIfi7ihBSQ5df4l/44+sAQoKCyCD0G0gY
 6Ls+/rQfSBusuQ3MyA71rZoXRXvQY9gzEJ/Yo3rTmhtx7Na20unDPIizqzii5ntlTOjfybAXMW6
 svPc4PvA6UwMmat35mM1aIVo1GHey9mvp/W+NtrZ4zKqtHgSFoBOCHABQVA2aWZMXnjNXhgMj6A
 p8rjWg35zzX8T5T9sb19moXZo1AQwmnfeN3GycT62DbNlo+r2lTd6+uGEbexbWTgOj1Gh4/PsiY
 MyBkhYnkfw4C2SpjLXLbof3rPqL6B
X-Received: by 2002:a17:907:d301:b0:c56:9574:13f8 with SMTP id
 a640c23a62f3a-c56bfc787bcmr206433366b.47.1797605510447; 
 Fri, 18 Dec 2026 06:51:50 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl.
 [144.178.202.138]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670ef4e77sm267801966b.72.2026.12.18.06.51.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 06:51:50 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 15:51:49 +0100
Subject: [PATCH 3/8] drm/msm/dsi_phy_10nm: Protect PHY_CMN_CLK_CFG1 against
 clock driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-10nm-phy-fixes-v1-3-d1cf48dbd918@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797605507; l=4958;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=uHFZP7XieAZtvf5sSBO6jkFd5Ko9apK9+t2wcKwSYwE=;
 b=PjAK+TKZrIjhOJC/iZLT/j3ddu1vlNoiDt3IWBp0SSJw+rKwRLFOsUEizNkJ64qDe4TG8Mcyt
 7ieN3FZqlH/CNmPiGyHCN+qZpGCHTIxgOrwEAhkdo6GCyd4K1gdyA1x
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

PHY_CMN_CLK_CFG1 register is updated by the PHY driver and by a mux
clock from Common Clock Framework:
devm_clk_hw_register_mux_parent_hws().  There could be a path leading to
concurrent and conflicting updates between PHY driver and clock
framework, e.g. changing the mux and enabling PLL clocks.

Add dedicated spinlock to be sure all PHY_CMN_CLK_CFG1 updates are
synchronized.

While shuffling the code, define and use PHY_CMN_CLK_CFG1 bitfields to
make the code more readable and obvious.

Inspired by a change for dsi_phy_7nm by Krzysztof Kozlowski.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c         | 35 ++++++++++++++--------
 .../gpu/drm/msm/registers/display/dsi_phy_10nm.xml |  4 ++-
 2 files changed, 26 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
index fa6e8ec90810..fee2ea345e99 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
@@ -77,6 +77,9 @@ struct dsi_pll_10nm {
 	/* protects REG_DSI_10nm_PHY_CMN_CLK_CFG0 register */
 	spinlock_t postdiv_lock;
 
+	/* protects REG_DSI_10nm_PHY_CMN_CLK_CFG1 register */
+	spinlock_t pclk_mux_lock;
+
 	struct pll_10nm_cached_state cached_state;
 
 	struct dsi_pll_10nm *slave;
@@ -325,20 +328,31 @@ static void dsi_pll_cmn_clk_cfg0_write(struct dsi_pll_10nm *pll, u32 val)
 	spin_unlock_irqrestore(&pll->postdiv_lock, flags);
 }
 
-static void dsi_pll_disable_global_clk(struct dsi_pll_10nm *pll)
+static void dsi_pll_cmn_clk_cfg1_update(struct dsi_pll_10nm *pll, u32 mask,
+					u32 val)
 {
+	unsigned long flags;
 	u32 data;
 
+	spin_lock_irqsave(&pll->pclk_mux_lock, flags);
 	data = readl(pll->phy->base + REG_DSI_10nm_PHY_CMN_CLK_CFG1);
-	writel(data & ~BIT(5), pll->phy->base + REG_DSI_10nm_PHY_CMN_CLK_CFG1);
+	data &= ~mask;
+	data |= val & mask;
+
+	writel(data, pll->phy->base + REG_DSI_10nm_PHY_CMN_CLK_CFG1);
+	spin_unlock_irqrestore(&pll->pclk_mux_lock, flags);
+}
+
+static void dsi_pll_disable_global_clk(struct dsi_pll_10nm *pll)
+{
+	dsi_pll_cmn_clk_cfg1_update(pll, DSI_10nm_PHY_CMN_CLK_CFG1_CLK_EN, 0);
 }
 
 static void dsi_pll_enable_global_clk(struct dsi_pll_10nm *pll)
 {
-	u32 data;
+	u32 cfg_1 = DSI_10nm_PHY_CMN_CLK_CFG1_CLK_EN;
 
-	data = readl(pll->phy->base + REG_DSI_10nm_PHY_CMN_CLK_CFG1);
-	writel(data | BIT(5), pll->phy->base + REG_DSI_10nm_PHY_CMN_CLK_CFG1);
+	dsi_pll_cmn_clk_cfg1_update(pll, cfg_1, cfg_1);
 }
 
 static int dsi_pll_10nm_vco_prepare(struct clk_hw *hw)
@@ -503,7 +517,6 @@ static int dsi_10nm_pll_restore_state(struct msm_dsi_phy *phy)
 {
 	struct dsi_pll_10nm *pll_10nm = to_pll_10nm(phy->vco_hw);
 	struct pll_10nm_cached_state *cached = &pll_10nm->cached_state;
-	void __iomem *phy_base = pll_10nm->phy->base;
 	u32 val;
 	int ret;
 
@@ -515,11 +528,7 @@ static int dsi_10nm_pll_restore_state(struct msm_dsi_phy *phy)
 	dsi_pll_cmn_clk_cfg0_write(pll_10nm,
 				   DSI_10nm_PHY_CMN_CLK_CFG0_DIV_CTRL_3_0(cached->bit_clk_div) |
 				   DSI_10nm_PHY_CMN_CLK_CFG0_DIV_CTRL_7_4(cached->pix_clk_div));
-
-	val = readl(phy_base + REG_DSI_10nm_PHY_CMN_CLK_CFG1);
-	val &= ~0x3;
-	val |= cached->pll_mux;
-	writel(val, phy_base + REG_DSI_10nm_PHY_CMN_CLK_CFG1);
+	dsi_pll_cmn_clk_cfg1_update(pll_10nm, 0x3, cached->pll_mux);
 
 	ret = dsi_pll_10nm_vco_set_rate(phy->vco_hw,
 			pll_10nm->vco_current_rate,
@@ -657,7 +666,8 @@ static int pll_10nm_register(struct dsi_pll_10nm *pll_10nm, struct clk_hw **prov
 				pll_out_div,
 				pll_post_out_div,
 			}), 4, 0, pll_10nm->phy->base +
-				REG_DSI_10nm_PHY_CMN_CLK_CFG1, 0, 2, 0, NULL);
+				REG_DSI_10nm_PHY_CMN_CLK_CFG1,
+				0, 2, 0, &pll_10nm->pclk_mux_lock);
 	if (IS_ERR(pclk_mux)) {
 		ret = PTR_ERR(pclk_mux);
 		goto fail;
@@ -698,6 +708,7 @@ static int dsi_pll_10nm_init(struct msm_dsi_phy *phy)
 	pll_10nm_list[phy->id] = pll_10nm;
 
 	spin_lock_init(&pll_10nm->postdiv_lock);
+	spin_lock_init(&pll_10nm->pclk_mux_lock);
 
 	pll_10nm->phy = phy;
 
diff --git a/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml b/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
index e13c2bf07a20..82b2cc267a53 100644
--- a/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
+++ b/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
@@ -13,7 +13,9 @@ xsi:schemaLocation="https://gitlab.freedesktop.org/freedreno/ rules-fd.xsd">
 		<bitfield name="DIV_CTRL_3_0" low="0" high="3" type="uint"/>
 		<bitfield name="DIV_CTRL_7_4" low="4" high="7" type="uint"/>
 	</reg32>
-	<reg32 offset="0x00014" name="CLK_CFG1"/>
+	<reg32 offset="0x00014" name="CLK_CFG1">
+		<bitfield name="CLK_EN" pos="5" type="boolean"/>
+	</reg32>
 	<reg32 offset="0x00018" name="GLBL_CTRL"/>
 	<reg32 offset="0x0001c" name="RBUF_CTRL"/>
 	<reg32 offset="0x00020" name="VREG_CTRL"/>

-- 
2.56.1

