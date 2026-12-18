Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12841606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:52:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=teNFeDbl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C3F911378D;
	Fri, 18 Dec 2026 14:52:13 +0000 (UTC)
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com
 [209.85.218.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B6245113778
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:51:52 +0000 (UTC)
Received: by mail-ej1-f54.google.com with SMTP id
 a640c23a62f3a-c566eb60272so347630966b.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 06:51:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1797605511; x=1798210311; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OtAJw73dQqeQwiqrt0vhs2r3+nYz4yBZbNBGWcUWq3Q=;
 b=teNFeDbl+BKeMBMZZ8Zoxy3gg7K3txCmzOpSB/EBh4FI5dSLhU3dWcNMR3NlRT8Asf
 7HKoDLosQvYDRtkilKcSv/t3D1yvhfFSGd7MXa7Kvxpogx18c2nqSbOhp9Z8F6rm9C7T
 +GV0WKfaEwJD7pI1tAEChZc+4qdHc5ebZbjn/+MIrrcClS9XXdrJorUZUSqy3ZYzTcVu
 TnlTUG6LOsJqrmOo81web4FK2BDCVuVxFVdd361hIwdRSVo7ryEqDs/9Arxqr7ll5r7w
 WUGWSGqfFUslLdqnIbhKB19rZ5PLkE1cjiTx4MTaIk7fePOj4SPqymnxDx62XEJwEHMF
 axHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797605511; x=1798210311;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OtAJw73dQqeQwiqrt0vhs2r3+nYz4yBZbNBGWcUWq3Q=;
 b=bQaVFypK6i4ezntx1WALEkX2m0Nk1NRo8LQxT91/+FOKQN+zrmUzIGaH9OXgHhjI9M
 l+/jyMOm3Ni6T27IGk0sf9flSJjISGA/AGh2+d7Q7c1tStMSMt196Fu4GBbIWpqXbdsZ
 E8xTJjPl/4VXIxRF7pyaTTHa9QoBvaobWApSkocUITWZqDXWODONyDvUQVscu5ZajHZm
 vOYeUXWAkKGU7jrVLScrv/zjml1glMSPfJvc9ASOracDp1gjWM+X0slXV2akaq002gWX
 etcyTd58oTIif2edT6cQzzCremcP9J9ds4rlXkPiT3mRSsmeFCBLZPjIXOcrJtx8yNXR
 HI8w==
X-Forwarded-Encrypted: i=1;
 AL+hErFmUN1MdHmLhKHBLVv+gE4+GoWwLlrW9L2gFo6u41tavAkW8GcTcMRIG+AAY8SXSfsY7JK0bCerdSw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFkyTN8+gpcC9lkOIQBOG7FSMmxPCPxH8vst/3uj0woNT6hFqam
 JQL/1ZJywJQCJIdphq8L818L3pkoJrCAP5O7UNOnn1XHdi6w5DCxjZSu+KVuJvNTAeBk8ZfFFU9
 9PRhOlO2yyw==
X-Gm-Gg: AZFdTZfXiZOtM7DUsyMlkxnrjLf3ZbMpUxjQhMwAe5lxDoBGR5IGAVH1xUsXJl1+f6U
 pta8Lr22cQtOVzEO/z6jF52IKYFIW3HqG6m8+2qVTCjRw8lcGAgidomNGPkEBndh5uDe6UvkhhJ
 yqDdgoLD3dYaf3CVI39ynD8XWy7YB+3/f+dqdb8Gd7s7+QT5SqbxGzTirmokllaVnpJZO+2JEaA
 9wYX3NVFmjesGGNOe566pSJCAzirhfK7plvUFjySQ3bh0FV8N7/+JAmYUWcDjjCyvCyw7SxkQHR
 CnDQZ/ZrqKeU3HhmSFx8U7WUWjb4lMRahq7CAdr7vIjC9jMod/WE/fXAxYKbjJk5IO5ldhHTk+N
 6vf3sd5tikOb+OYB72G3Mm1y+Yjl2MCrX1ALbt4lYR+SX8+MkOPUkjjAvBgOqLXJvcSoNQJK/3k
 HA0C1ydhdgVCV7H2rw5Kk6jDPHsIT+0zsrcs7QCgHc8nQFr5YF1ODJOJ8FiLGn1NLKtI8Do4xw5
 nFJ4sIpj808K44i1n8reYaq1USAiXG2x7ioHSiG8nK9AvR1/K8ORrP8JJPgAnk2BsY0qAX8K5T7
 uAbrHbO00KimgGphAqeNvWQP7UFDUQhYz2U0IjrId8541g/62712pq7ZcW6DmcsmzZvWzu3ltwr
 lDKtU3/SAxi5CjeAJMcFCx2ABKRfFLg==
X-Received: by 2002:a17:907:3e0b:b0:c55:699d:1b19 with SMTP id
 a640c23a62f3a-c56a35bd0c5mr441333066b.21.1797605511224; 
 Fri, 18 Dec 2026 06:51:51 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl.
 [144.178.202.138]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670ef4e77sm267801966b.72.2026.12.18.06.51.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 06:51:50 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 15:51:50 +0100
Subject: [PATCH 4/8] drm/msm/dsi_phy_10nm: Do not overwrite
 PHY_CMN_CLK_CFG1 when choosing bitclk source
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-10nm-phy-fixes-v1-4-d1cf48dbd918@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797605507; l=2358;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=zgXYRRlQmpHoNx6We8Mv9nTxHBTtGnPq71D725raGTE=;
 b=IJdCYyhy5qIEGs2J+zrRV5193KjiBsEoP9dYFiC8l9C8sJgYzY3/gvgWOF5REfWsCP89zqqaB
 7mWDDshEjK0AsKTKXgNvPlHGE6jfz//4F6Nx33PKA9Li0hj2cH5uEXj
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

PHY_CMN_CLK_CFG1 register has three fields being used in the driver: DSI
clock divider, source of bitclk and one for enabling the DSI PHY PLL
clock.

dsi_10nm_set_usecase() sets only the source of bitclk, so should leave
all other bits untouched.  Use newly introduced
dsi_pll_cmn_clk_cfg1_update() to update respective bits without
overwriting the rest.

While shuffling the code, define and use PHY_CMN_CLK_CFG1 bitfields to
make the code more readable and obvious.

Inspired by a change for dsi_phy_7nm by Krzysztof Kozlowski.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c             | 4 ++--
 drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml | 1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
index fee2ea345e99..fad6a6e679b2 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
@@ -547,7 +547,6 @@ static int dsi_10nm_pll_restore_state(struct msm_dsi_phy *phy)
 static int dsi_10nm_set_usecase(struct msm_dsi_phy *phy)
 {
 	struct dsi_pll_10nm *pll_10nm = to_pll_10nm(phy->vco_hw);
-	void __iomem *base = phy->base;
 	u32 data = 0x0;	/* internal PLL */
 
 	DBG("DSI PLL%d", pll_10nm->phy->id);
@@ -566,7 +565,8 @@ static int dsi_10nm_set_usecase(struct msm_dsi_phy *phy)
 	}
 
 	/* set PLL src */
-	writel(data << 2, base + REG_DSI_10nm_PHY_CMN_CLK_CFG1);
+	dsi_pll_cmn_clk_cfg1_update(pll_10nm, DSI_10nm_PHY_CMN_CLK_CFG1_BITCLK_SEL__MASK,
+				    DSI_10nm_PHY_CMN_CLK_CFG1_BITCLK_SEL(data));
 
 	return 0;
 }
diff --git a/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml b/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
index 82b2cc267a53..884172590ce3 100644
--- a/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
+++ b/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
@@ -15,6 +15,7 @@ xsi:schemaLocation="https://gitlab.freedesktop.org/freedreno/ rules-fd.xsd">
 	</reg32>
 	<reg32 offset="0x00014" name="CLK_CFG1">
 		<bitfield name="CLK_EN" pos="5" type="boolean"/>
+		<bitfield name="BITCLK_SEL" low="2" high="3" type="uint"/>
 	</reg32>
 	<reg32 offset="0x00018" name="GLBL_CTRL"/>
 	<reg32 offset="0x0001c" name="RBUF_CTRL"/>

-- 
2.56.1

