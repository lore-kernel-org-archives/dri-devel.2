Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96F92606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=Xt6RciQN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A9B99113766;
	Fri, 18 Dec 2026 14:52:07 +0000 (UTC)
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com
 [209.85.208.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 23CA311377F
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:51:54 +0000 (UTC)
Received: by mail-ed1-f45.google.com with SMTP id
 4fb4d7f45d1cf-6b87a1a2babso1105993a12.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 06:51:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1797605512; x=1798210312; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RqMK7Yy+ARjUZyw6/uB0k5cYivLCTt56MtCynPWSgEQ=;
 b=Xt6RciQNIwY8WkefLzWtcJp0EQhjpLGiND3emDVfl84+BtnVOedXa+4P2ZWupnWcPl
 ZsYTBJTnilnABVYb06CUBe4QGt+ZDQH3RmYA/UvqpYwd1WeAitq2xPmKWXokf4vs0/i6
 mw36VGul7QWS8ZA5ExA8BywTbyIB+J0K1bThzb+SYpj+JcTT+mWGsCsKfkU2QtK65ZiP
 Cm1DQK9DJ/XE7J4DF0Mv9oxyh4UUCk5d4UTDOA6Mtgqb2uMNO26iYdMhy3dkB+p1xlpy
 is8lvobHvpAEhKICCIe4+Mb1QY1yMYTnpofBsZ0Qm/u7z4wG0h2hDLQ/aFhy5MmpDBH5
 ZK6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797605512; x=1798210312;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RqMK7Yy+ARjUZyw6/uB0k5cYivLCTt56MtCynPWSgEQ=;
 b=rsIKcgqwFQBxMp8UC7wrsV/LVRVjyLNgVecHpSaj1gOa9yR+Z5NeL4CuPcZ4W+bkvK
 Y9JN5cy6d5inewak6nRTY71tgOTY1qkxW6TuMk9YGXTMYx7YlJqMYH1wFNyL9Icn6qn6
 lzC7o+O/NWLofi8llqeCVT3G7VZ/67Cz8LzwvHTrJkMEDe1wTujDYqI5ng7pgpGRD3Gv
 zUFZ/0hOvBWzClWwHEOQaH5Rkj0PRrG1TSlSmj36ebcVlJrCgsTeBCKbYBu2+4Y2U6L7
 SRsIqD3f3cB9oL2PG1kPElfPI8FUCQZFygurGAXAsCrv92uykRlWVeU9kwKcjY4VpQqB
 RHZA==
X-Forwarded-Encrypted: i=1;
 AL+hErEwrIy1Roaaf0OBARIoiEGJOUaamjARB7CNBwmxpzHnQYtaNWRGeFezlCI8J4c/nWrP0FyreO3rowE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF12o2lLlClMoR8BbJM0ClHRdH+JEHcUFmB22bXabds3wXmwysk
 Wq6CWmXVPiv5q/rtMrMq5H2Bi8VdVHvVL9tV/WmANDPusntEDfCRSa6p/uuU67EcpsBHsfb63Z/
 oZ8gdocawGw==
X-Gm-Gg: AZFdTZeaZGnOYpoBvxvHR2aazAEBiAeyQ3K9GOcdudmoJ0BJqopE2z3ERVPJyFdxVGP
 6LwUtAtB7W2lueA/raCBlIrI2ZTixxIpjczkCVhYtJa+KHbwmNkiLsYUaQt9AMguo5vVoPCk1ko
 KPQStJ5CCk8cIJacaHhS6ZyZTZrT7AlFq64O3k3qcmA2qPSIMdbPRxGTExRK5UePFjWG+mzTmxN
 Rve5Fh8zSF1s0kOl+cIr7HyU1Q9K24R04UMKoOEddKHmFO+soNPkKRizmPb/VtIjpb73a+JitIp
 Zgq0/m+2YJpXwPFEe9ZLAj0QrOr1jYb/NpEZjbfu2duHaErZ8RZINBEnTd7+Y0JlIh+MCaeIDrn
 /gnWZH9BA0p3Ap7adzSpi4K2qMUh5Tey6uuyyRwzXaC7WsmUerKvCl4r0xOa6K1ptk2xfCxgL0U
 ZasH9YXm/6sDvO19Tl8T9QbkUcAP9C/vaKK0GU2pCc9VvyP28SWRYdKpdFdvkbeQ0p8XvxVhBEo
 TYFLZ5FEIx68PvxICPlpDnXoa7jzsGaA3rVm+h2kVgWzI5BlskdCoAkTBhMossA7o3yMv9aWntM
 0csdihrqp8jbKpndU2Z/bnmqdqDZcv95Bgj2EXgTkiOOGzA/Kejy3YcDPgEYC+OvRGXLtf1hKcM
 etRRSM2wuY3aiqnvzW94h3mINsLaYHDT/8O6iB2Am2/dkVjRKGw==
X-Received: by 2002:a17:907:d7c9:b0:c56:10ea:6db7 with SMTP id
 a640c23a62f3a-c599117fdfbmr8365066b.15.1797605512523; 
 Fri, 18 Dec 2026 06:51:52 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl.
 [144.178.202.138]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670ef4e77sm267801966b.72.2026.12.18.06.51.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 06:51:52 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 15:51:52 +0100
Subject: [PATCH 6/8] drm/msm/dsi_phy_10nm: Define PHY_CMN_CTRL_0 bitfields
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-10nm-phy-fixes-v1-6-d1cf48dbd918@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797605507; l=3322;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=659NsSKv8d0PZrVVToVzGLCbwgEHMIOpvj3xHCsd/BI=;
 b=bfJRJfPcxvAyLzFHfXJhev75oDh3uc6Y4BXPDI0oOCAToFHPjnKDiQrD8q0CjHxNK0wC95h+x
 gqy1jJKzQR+CVT8Rdr90oOCjOCDlfMOBXhPt4olsOCBe4a9xtzcDXBL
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

Add bitfields for PHY_CMN_CTRL_0 registers to avoid hard-coding bit
masks and shifts and make the code a bit more readable.

Inspired by a change for dsi_phy_7nm by Krzysztof Kozlowski.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c             | 17 ++++++++++++-----
 drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml | 10 +++++++++-
 2 files changed, 21 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
index a274a90fa2f6..d82da58bb644 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
@@ -304,18 +304,24 @@ static int dsi_pll_10nm_lock_status(struct dsi_pll_10nm *pll)
 
 static void dsi_pll_disable_pll_bias(struct dsi_pll_10nm *pll)
 {
-	u32 data = readl(pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
+	u32 data;
+
+	data = readl(pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
+	data &= ~DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB;
 
 	writel(0, pll->phy->pll_base + REG_DSI_10nm_PHY_PLL_SYSTEM_MUXES);
-	writel(data & ~BIT(5), pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
+	writel(data, pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
 	ndelay(250);
 }
 
 static void dsi_pll_enable_pll_bias(struct dsi_pll_10nm *pll)
 {
-	u32 data = readl(pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
+	u32 data;
+
+	data = readl(pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
+	data |= DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB;
+	writel(data, pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
 
-	writel(data | BIT(5), pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
 	writel(0xc0, pll->phy->pll_base + REG_DSI_10nm_PHY_PLL_SYSTEM_MUXES);
 	ndelay(250);
 }
@@ -843,7 +849,8 @@ static int dsi_10nm_phy_enable(struct msm_dsi_phy *phy,
 	}
 
 	/* de-assert digital and pll power down */
-	data = BIT(6) | BIT(5);
+	data = DSI_10nm_PHY_CMN_CTRL_0_DIGTOP_PWRDN_B |
+	       DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB;
 	writel(data, base + REG_DSI_10nm_PHY_CMN_CTRL_0);
 
 	/* Assert PLL core reset */
diff --git a/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml b/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
index 079a980dfa27..bd5cd769ab5e 100644
--- a/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
+++ b/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
@@ -21,7 +21,15 @@ xsi:schemaLocation="https://gitlab.freedesktop.org/freedreno/ rules-fd.xsd">
 	<reg32 offset="0x00018" name="GLBL_CTRL"/>
 	<reg32 offset="0x0001c" name="RBUF_CTRL"/>
 	<reg32 offset="0x00020" name="VREG_CTRL"/>
-	<reg32 offset="0x00024" name="CTRL_0"/>
+	<reg32 offset="0x00024" name="CTRL_0">
+		<bitfield name="DIGTOP_PWRDN_B" pos="6" type="boolean"/>
+		<bitfield name="PLL_SHUTDOWNB" pos="5" type="boolean"/>
+		<bitfield name="DLN3_SHUTDOWNB" pos="4" type="boolean"/>
+		<bitfield name="DLN2_SHUTDOWNB" pos="3" type="boolean"/>
+		<bitfield name="CLK_SHUTDOWNB" pos="2" type="boolean"/>
+		<bitfield name="DLN1_SHUTDOWNB" pos="1" type="boolean"/>
+		<bitfield name="DLN0_SHUTDOWNB" pos="0" type="boolean"/>
+	</reg32>
 	<reg32 offset="0x00028" name="CTRL_1"/>
 	<reg32 offset="0x0002c" name="CTRL_2"/>
 	<reg32 offset="0x00030" name="LANE_CFG0"/>

-- 
2.56.1

