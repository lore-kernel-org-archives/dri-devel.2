Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EDB6606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:52:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=TGpbjfRu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1169B11378C;
	Fri, 18 Dec 2026 14:52:13 +0000 (UTC)
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com
 [209.85.218.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A905E11377D
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:51:53 +0000 (UTC)
Received: by mail-ej1-f53.google.com with SMTP id
 a640c23a62f3a-c598e30a5a8so28243566b.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 06:51:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1797605512; x=1798210312; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xheySJlO9d514Jjc64KQ30AlM5hua3fIaqo1KNajsak=;
 b=TGpbjfRu7O4gegsGZ8g1lAl3uNaF0wthJESlwmnwoRu30kJjISi1LJBJVII1lbNF2M
 pTQdbUmU73/YVwwDbrigBLzOKvdqT8AEkSLK2v0NrQfZePWiCLb3s2BdZugcACLgdfhE
 BEOOflG7uGPXHIsAZijgIBwWRvxTKEHfhnI/ysq1/PLEo0OYkUv1GaRJL7t+NkjIecAi
 KPUqxRxzVkjiOe+vwnLzvtzI1I/bOLHifGz9MQJpGK7EpcKi528k6MGDqomJFHRcPbcE
 bdJV5xNR9Qif6C+pHrouuqFZF/yOMV6qaKaB0T99Sh27yoH9lcLEmtfxdyF2IJudWWbD
 p4zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797605512; x=1798210312;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xheySJlO9d514Jjc64KQ30AlM5hua3fIaqo1KNajsak=;
 b=wNxgohJ7bMmrxXhWmDjUMOydIe5R74R/jFYlCCoDjL1j78q1TtoLsSYEYvACYouK7u
 V21LgDsefrRlJnfVRjepa8JsLBzGB7uElIPZINGvzVeAeFTXIjbsAMZB+thLDSGBzEYR
 BElt8N51YGDyOdP7nIF/DZPyyndU+g56K8inJoYNL7oJQks/UcpzVM/FP6IK10dYZ/B0
 1eldVg1JBZOCe1AQeOnNdB6tSbXQcrNXmobayjuNdHs+QXvrUnPm/sXZY/r3MM1r6Idi
 I28IfalBIYdeKbU12Zs82sDmB9QUnAYqFNj1Samj+tmqfcUAf/yBpKYL9H2Ht2ETiNt6
 iAkA==
X-Forwarded-Encrypted: i=1;
 AL+hErFKTHPuNSmId1Jz3ijWUDW0XX/8LnmwT8irV2eNawFf1dVMJzat+scRfRSNQTBoczUpsDfm0whpRsU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGrxeDro/sGebQu1wePfbiPYw7+Usyqb8DBpAB/O59zW8+p633G
 Mt0K2t1/Dxh0DG3EYSPBVf6Z2Mbz0ntB8HvwIGdKcQWWmYXf1UIIAweLGstxtAGYgabO5G1Cew/
 MIAob30dHhw==
X-Gm-Gg: AZFdTZcHNCB/kyB9SsU7kRZIZFwSpfKqQO/nhlELta1LFtAZiCmZSm8juhdJVM8DRYL
 GmK+VYrJb1C/LbK0Odq4eyizBJySqVUPE1pLaOdlXg6fwhDqtU5IfHfmmMVbq5+t/x3UXrxAArG
 WDwzMAig5QQ6eFtfnyLSDoBIuTZ8lYl7BG/SoTe5ysPtzI1V03W9g5m2PxefxvicFURuxbWjwly
 jeNHH9bclKkShnWGHqI7H7/NYV2IPOBP9D+8YjXGadH+10mmukiFAOHdt91Iyq5dUYMtSM+1xph
 NAcCb4qBqv9nhErro00ngZ8ummiIWO9MwCV/nWTP8LzCwijX3GBHGrUduJOy7srCglKa1YRXleN
 bVWvkBjnCTfipc+rWhQ9p3CcrmyX6dZouvoeiFcsfYZgbLFtk4RVkhe6mQ53rj/D8uWGrf4wJ9n
 tsd2eqeO3Opj0voN4Yp0cDZbNSx5g+dLPYbbJvTRfERTEJkb8VmdXZiU3/ba01W2fbiIBFSjTsU
 Ay2GanqSQWOosmqpT+vNOPWJG/kvfVRkqKTkeKE+2IXySok4fch5ajomLHVYZGPwq5GRnFgaBo1
 q+ZOm39b6Ai23fOLF1ues2I+YTXdCNEFWvD8OR2Z2JeQOgtbXZNyRYjbyTj4e42kx7xheAs8xct
 7iTgwwO5DxkS/HcG4QMVCM3H9JAU/
X-Received: by 2002:a17:907:8e87:b0:c55:61d3:379 with SMTP id
 a640c23a62f3a-c56a35c5d66mr453569666b.30.1797605511918; 
 Fri, 18 Dec 2026 06:51:51 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl.
 [144.178.202.138]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670ef4e77sm267801966b.72.2026.12.18.06.51.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 06:51:51 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 15:51:51 +0100
Subject: [PATCH 5/8] drm/msm/dsi_phy_10nm: Define PHY_CMN_CLK_CFG[01]
 bitfields and simplify saving
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-10nm-phy-fixes-v1-5-d1cf48dbd918@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797605507; l=2976;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=WRtwhPztdIn+icdgSh9DoPeS4ia72e60HbPyzinuu+4=;
 b=Fu8gyQUL+plIMmbd+sDCjGRE65uoLBKdRIDmWDxeGFGvizU2bguYvkX3LrhFA4NizJwqqTIB9
 iuHk+pLrDmBBVyRuK4NAdDdoyXro+8FM4jnxv+i/coVU+C0Xh1byi5v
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

Add bitfields for PHY_CMN_CLK_CFG0 and PHY_CMN_CLK_CFG1 registers to
avoid hard-coding bit masks and shifts and make the code a bit more
readable.

Inspired by a change for dsi_phy_7nm by Krzysztof Kozlowski.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c             | 10 ++++++----
 drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml |  1 +
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
index fad6a6e679b2..a274a90fa2f6 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
@@ -4,6 +4,7 @@
  */
 
 #include <dt-bindings/clock/qcom,dsi-phy-28nm.h>
+#include <linux/bitfield.h>
 #include <linux/clk.h>
 #include <linux/clk-provider.h>
 #include <linux/iopoll.h>
@@ -502,11 +503,11 @@ static void dsi_10nm_pll_save_state(struct msm_dsi_phy *phy)
 	cached->pll_out_div &= 0x3;
 
 	cmn_clk_cfg0 = readl(phy_base + REG_DSI_10nm_PHY_CMN_CLK_CFG0);
-	cached->bit_clk_div = cmn_clk_cfg0 & 0xf;
-	cached->pix_clk_div = (cmn_clk_cfg0 & 0xf0) >> 4;
+	cached->bit_clk_div = FIELD_GET(DSI_10nm_PHY_CMN_CLK_CFG0_DIV_CTRL_3_0__MASK, cmn_clk_cfg0);
+	cached->pix_clk_div = FIELD_GET(DSI_10nm_PHY_CMN_CLK_CFG0_DIV_CTRL_7_4__MASK, cmn_clk_cfg0);
 
 	cmn_clk_cfg1 = readl(phy_base + REG_DSI_10nm_PHY_CMN_CLK_CFG1);
-	cached->pll_mux = cmn_clk_cfg1 & 0x3;
+	cached->pll_mux = FIELD_GET(DSI_10nm_PHY_CMN_CLK_CFG1_DSICLK_SEL__MASK, cmn_clk_cfg1);
 
 	DBG("DSI PLL%d outdiv %x bit_clk_div %x pix_clk_div %x pll_mux %x",
 	    pll_10nm->phy->id, cached->pll_out_div, cached->bit_clk_div,
@@ -528,7 +529,8 @@ static int dsi_10nm_pll_restore_state(struct msm_dsi_phy *phy)
 	dsi_pll_cmn_clk_cfg0_write(pll_10nm,
 				   DSI_10nm_PHY_CMN_CLK_CFG0_DIV_CTRL_3_0(cached->bit_clk_div) |
 				   DSI_10nm_PHY_CMN_CLK_CFG0_DIV_CTRL_7_4(cached->pix_clk_div));
-	dsi_pll_cmn_clk_cfg1_update(pll_10nm, 0x3, cached->pll_mux);
+	dsi_pll_cmn_clk_cfg1_update(pll_10nm, DSI_10nm_PHY_CMN_CLK_CFG1_DSICLK_SEL__MASK,
+				    cached->pll_mux);
 
 	ret = dsi_pll_10nm_vco_set_rate(phy->vco_hw,
 			pll_10nm->vco_current_rate,
diff --git a/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml b/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
index 884172590ce3..079a980dfa27 100644
--- a/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
+++ b/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
@@ -16,6 +16,7 @@ xsi:schemaLocation="https://gitlab.freedesktop.org/freedreno/ rules-fd.xsd">
 	<reg32 offset="0x00014" name="CLK_CFG1">
 		<bitfield name="CLK_EN" pos="5" type="boolean"/>
 		<bitfield name="BITCLK_SEL" low="2" high="3" type="uint"/>
+		<bitfield name="DSICLK_SEL" low="0" high="1" type="uint"/>
 	</reg32>
 	<reg32 offset="0x00018" name="GLBL_CTRL"/>
 	<reg32 offset="0x0001c" name="RBUF_CTRL"/>

-- 
2.56.1

