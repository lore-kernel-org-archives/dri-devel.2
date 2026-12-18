Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C83D606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=wZ+rDmoe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 70736113778;
	Fri, 18 Dec 2026 14:52:02 +0000 (UTC)
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com
 [209.85.218.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C91A113762
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:51:51 +0000 (UTC)
Received: by mail-ej1-f45.google.com with SMTP id
 a640c23a62f3a-c530a7692bcso295350166b.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 06:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1797605510; x=1798210310; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+l6MlRDRPL/3CPZeZJA7EKd9hjXfPCXVxUdRAkxsPPQ=;
 b=wZ+rDmoejGP4Eou/oqW2OhfCkM3ovBrCJtsGzbChJesxWOFO3NPeDnG0VVDpv9DA/s
 113ZHk2YcMFmYaye/Hgrp9GnrdNmsIxYS0KBRGF5eELU+vI1tordmjoo6oBdGkIqYPsb
 GC7id0CDuvIHLtfok9OP2UOXQRC0DVnyGfEOdOqkEvvw7IAgI+MM5pq9oGS8Oc9c9pf0
 6XSOVuEeNyBhK+zX6dja11V1CNau1D5/y9TdEMz0N72jcl1BYG8md94ONJdoYxns5J1d
 grTscP3bnrpCiuOTMPGJk/r+hcYF0Nb7PvymU5enu7xVtzBoffQ2almbhN+FItgcNCus
 UcWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797605510; x=1798210310;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+l6MlRDRPL/3CPZeZJA7EKd9hjXfPCXVxUdRAkxsPPQ=;
 b=qlHm6znyuGm9d9vz8U6kT1ZFZWSC/GaDq0XJvIrSEoADZRVSuHnzYYR/F7fzA4yKEb
 PSh5Ia6QVm0gGkhB+ZR8zyOq5zDnNsuDGG2hd6RJoGLHR6LWFcF+csEXbCQnm+Of3dRt
 jyR/K/GeqN5kdPDzTTBTKsdsuAxeGjTJccWP2WhSbzPaurB/V+F41sZviOz4+FFrCkjE
 bpb7jL5l4vsAy3nw/scyczRaFG63zE4+iVjeL6bLCqVyP4k0Lq05/HXHWbdJyrYSHsYe
 CL0Coj4XWmR4lXPZc8gCvGAbQMP8Th+JBLKvjuU9CVTT40aUOo+LrMerJWfEuoF7gDyv
 A2xg==
X-Forwarded-Encrypted: i=1;
 AL+hErEnmcxEfAzmy+nLV98z0NTCPGY6ObrDk/ZWwYXnkj42sLi0PVSgSC0sNjhkmdXJ8MLS8ltiRJYlcdk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uENaCRKjGnE7LSTOy/IzC48k8J6Jd+eVgceMVouo3B+wsLgoGRV
 FXN+vL2XYK/+8rtz/8TL0Qs3Kotpen+S9qpNbGsZBYWeHxrowh891+S+4vwDGZlIwDaCPoaSR1X
 1687nbkfCMA==
X-Gm-Gg: AZFdTZfcKAYAmrucaJ8ywpY1Ok7nurmrqfmlEaFitJojNgaDUwoxYO2/2Xg9obtY5qy
 7/jSHlCvRHvMuQEJzfwZdFxBG/viZb0gYXwOUrbtocGl2+SvNmFe0iVSNs08sfgGh/LIY8gMnzW
 Qvz4cEzU67AaGzNl7aZMkYZaIsY3SpBGwiDD/omVFJ8crnWykH9YuVspBKCIBKsCtoLAEjvR5eI
 OMxv9GeQXguX03YkyqFYLLVSTZe+0XzNEKgutHxS3NDFJjwh9UNmWwqEitZMQyMN6zFnDUKOkaP
 tRoWXBBYpIHOvlgbVJ+u7sN+C7A15uhMuPQ/c/pRn2zisHVvFAWaNk0N7kZLm7a+8hjO2KjNhzZ
 ugdH+E/Clb1ygj82MxIWyXXBHkOVXq2u8s0lNTkOeWnccPCKasJclHc4e5AXPRGzSqjoJrrcNgG
 ntkcimyMWgf+ZvLs2U1yGghtp0h895Cv/4tNoij3LWm6T75nm600NbQJ8ZRZ3Y5zQdAtFLbeE8S
 vB2MrCbL6WYj3tfZYJjqlCFqBr3xblD7ZXmYdwM4ylnFaUIqLB90miOBKmkt9rLyRl8+HZxvlDx
 72ZCH3140xsfQmzMyP5iXLJMY3W9A84dSd9E8DFZrMc5HdDRKSXKP5qva8lUFzDcgA63hqaEpkn
 hs8d7LrkxdDcg3XFUgbCTb9XQ+koA
X-Received: by 2002:a17:907:7b93:b0:c55:6192:70f4 with SMTP id
 a640c23a62f3a-c56a378c1e7mr439103066b.38.1797605509831; 
 Fri, 18 Dec 2026 06:51:49 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl.
 [144.178.202.138]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670ef4e77sm267801966b.72.2026.12.18.06.51.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 06:51:49 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 15:51:48 +0100
Subject: [PATCH 2/8] drm/msm/dsi_phy_10nm: Protect PHY_CMN_CLK_CFG0 updated
 from driver side
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-10nm-phy-fixes-v1-2-d1cf48dbd918@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797605507; l=3182;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=sHjIKg0O06ER5SlJ30IUEHgV9GESygjS4tTMrR7XPts=;
 b=jt5R9RVB4j6lBi4SssqlzEp6XRToeIn2eF29uHWX+IaFmS820KfKPn/Pa72Ys/AWVzGUcWgSO
 XmewT63N8CgBhMxRErov/ZPshSwf3keSBT4Chgr8LQrB0+Y2JydGgQy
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

PHY_CMN_CLK_CFG0 register is updated by the PHY driver and by two
divider clocks from Common Clock Framework:
devm_clk_hw_register_divider_parent_hw().  Concurrent access by the
clocks side is protected with spinlock, however driver's side in
restoring state is not.  Restoring state is called from
msm_dsi_phy_enable(), so there could be a path leading to concurrent and
conflicting updates with clock framework.

Add missing lock usage on the PHY driver side, encapsulated in its own
function so the code will be still readable.

While shuffling the code, define and use PHY_CMN_CLK_CFG0 bitfields to
make the code more readable and obvious.

Inspired by a change for dsi_phy_7nm by Krzysztof Kozlowski.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c             | 14 ++++++++++++--
 drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml |  5 ++++-
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
index 12dac309f3af..fa6e8ec90810 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
@@ -316,6 +316,15 @@ static void dsi_pll_enable_pll_bias(struct dsi_pll_10nm *pll)
 	ndelay(250);
 }
 
+static void dsi_pll_cmn_clk_cfg0_write(struct dsi_pll_10nm *pll, u32 val)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&pll->postdiv_lock, flags);
+	writel(val, pll->phy->base + REG_DSI_10nm_PHY_CMN_CLK_CFG0);
+	spin_unlock_irqrestore(&pll->postdiv_lock, flags);
+}
+
 static void dsi_pll_disable_global_clk(struct dsi_pll_10nm *pll)
 {
 	u32 data;
@@ -503,8 +512,9 @@ static int dsi_10nm_pll_restore_state(struct msm_dsi_phy *phy)
 	val |= cached->pll_out_div;
 	writel(val, pll_10nm->phy->pll_base + REG_DSI_10nm_PHY_PLL_PLL_OUTDIV_RATE);
 
-	writel(cached->bit_clk_div | (cached->pix_clk_div << 4),
-	       phy_base + REG_DSI_10nm_PHY_CMN_CLK_CFG0);
+	dsi_pll_cmn_clk_cfg0_write(pll_10nm,
+				   DSI_10nm_PHY_CMN_CLK_CFG0_DIV_CTRL_3_0(cached->bit_clk_div) |
+				   DSI_10nm_PHY_CMN_CLK_CFG0_DIV_CTRL_7_4(cached->pix_clk_div));
 
 	val = readl(phy_base + REG_DSI_10nm_PHY_CMN_CLK_CFG1);
 	val &= ~0x3;
diff --git a/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml b/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
index 874c3db3e126..e13c2bf07a20 100644
--- a/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
+++ b/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
@@ -9,7 +9,10 @@ xsi:schemaLocation="https://gitlab.freedesktop.org/freedreno/ rules-fd.xsd">
 	<reg32 offset="0x00004" name="REVISION_ID1"/>
 	<reg32 offset="0x00008" name="REVISION_ID2"/>
 	<reg32 offset="0x0000c" name="REVISION_ID3"/>
-	<reg32 offset="0x00010" name="CLK_CFG0"/>
+	<reg32 offset="0x00010" name="CLK_CFG0">
+		<bitfield name="DIV_CTRL_3_0" low="0" high="3" type="uint"/>
+		<bitfield name="DIV_CTRL_7_4" low="4" high="7" type="uint"/>
+	</reg32>
 	<reg32 offset="0x00014" name="CLK_CFG1"/>
 	<reg32 offset="0x00018" name="GLBL_CTRL"/>
 	<reg32 offset="0x0001c" name="RBUF_CTRL"/>

-- 
2.56.1

