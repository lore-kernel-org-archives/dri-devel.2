Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12D23606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:52:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=1T9eO+K4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1547611377C;
	Fri, 18 Dec 2026 14:52:08 +0000 (UTC)
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com
 [209.85.208.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F3FF10F226
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:51:55 +0000 (UTC)
Received: by mail-ed1-f45.google.com with SMTP id
 4fb4d7f45d1cf-6bb06dc1fffso2288289a12.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 06:51:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1797605514; x=1798210314; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zVkkuwOs8h8A1Oz6ssebbfciRoM8sOp09wOL9l7ePlg=;
 b=1T9eO+K4qIXzb1ZS45ByoK9iKCGXZ2U6UkyD3OowX1FLeEpifmGo7csW3ytUEjroAD
 +vM6+GXA3+0YqOOJzkJJnGc6YSDMGVnfG2S6rzz4UPL5bZxGxD/UzJYyW70dSGgroKBI
 cRqf17a5CjOoeDIL22GsWSqx79uJy4IKSOoU0D6NAwWCcJBgsFobxed5heDsMR/pqMbT
 UyUL4axfII99aMotuK01DL0mfwI/gwApqSckKHgDCAsZh5g9rFF0bU+G29+kIHcPhDRY
 Ilyrn545onkFT3o4ngfa+j3WDUSE/GcekIZ/46Xk72qkx3m7pNlb0ZaGDrvotPazJONE
 NPnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797605514; x=1798210314;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zVkkuwOs8h8A1Oz6ssebbfciRoM8sOp09wOL9l7ePlg=;
 b=CpK0VV9VpYaoM6a4/mEfgqgrkpo5a1hMd1/QZwuZuGarzLyBnf9nL4JYsUu3cc5LI1
 fqLKNWjY98ejp6aZWdvZFRlySi+VAIC3IgXwmCr0CPNwnuNB3g+pdTJy6I3AhIz9vT4c
 QoIfMeZj+T7YSOHtK82IME6r5Pcx2uN8cFNDQ9KzmlqgFCzgtF7h9p7pMftIJNQr+Vlj
 AjnAIBIha4uuqoc7gCNt2WDNylgTeAsXTRHpeqFmPLA8YdS6COupydGe/nAOWS8pf9bO
 7Xc0QEbqivtiRmi24OsKi+OL5EGAIiWaNJ3MQtt4Qafha4nz4tHhehqSGI5SHP42I2gL
 oy/g==
X-Forwarded-Encrypted: i=1;
 AL+hErHjjz0VKJKFemY2cc+YvhqpPWc2hfxgjqtgqEnjx372HTi00iEYehBlbENjPq393IA1ygwaIdBuz/E=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGSKH9HTcC6G4OPnkW+xa9AJLB02Og4AImBnmqVjItdjsQt9rqj
 xULOHAVmplwnY7C22kJ/4j0VJxHlpIGEVS0mft4CXgaL1KIhLu0EL3Q5eMrQ+FTASp9fGNobW6O
 SXA46LX0uIQ==
X-Gm-Gg: AZFdTZeEWwEO9sCPg3w5AA61D/tCuSfE2x5q+PzMajmADkaOODpttVbut+JCUDyyt4K
 aALdTTLJmP9PLSs40aG4XPB8PCNMdm+g2mMWJJcc5IO4LkjUWCLg7kHHN7+dUsqd1Or84Bi3uh0
 oCPqDttGU6Ixyvi62xRZoRJiYG8PAunkkNwfNT+5+xF6Gel9ZFUSDHJtXqLDXVSPhw6owPhFkDV
 0qkwnZ/6ixNtzs+ShicH03FMbNNVqhtB3Awpnb6wJvA7I8A09uQouCzyAcKL9w41ymxauNe2Dht
 73Uo65rmCuNw8YqjOtFWxcF3k9fb972OIXN2c3UQmKlWhdc3pUI75Vn0uPXsOd3HbHa/c0GzpaO
 0KdKnYOj+9AU8PMbxcXhEKjWr4NpN4ZoqabfX11EdSMub6cX9BRvnKE4NTh+ty885+pSSC9tMA9
 HFEqmtdvs5fBQCmWk8TEiKzpyKuybdSBJ/UQN6/QtTQpxnAvEpzbj+oYjfDrBKf6oLegaBjrsSO
 RyBxs/nbPiwRfiHxUwu3+PODgDLn8nVoR8/mcEAxSYhQPQikCrv97eRJB3CYhU32FqvLu/Fep1N
 zKz+ny7GTex5Jetk9JsbHH2PuVDIaYrzl5QrZd+gijWmXRKBvbNnLY8v60pGAw61gTx/FldkKyl
 fpUzCrSgLybRfXxNgP1m3IIVdrjoK
X-Received: by 2002:a17:907:3d06:b0:c50:5545:b66f with SMTP id
 a640c23a62f3a-c56bfb6d879mr198934966b.23.1797605513891; 
 Fri, 18 Dec 2026 06:51:53 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl.
 [144.178.202.138]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670ef4e77sm267801966b.72.2026.12.18.06.51.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 06:51:53 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 15:51:54 +0100
Subject: [PATCH 8/8] drm/msm/dsi_phy_10nm: power up the digital top before
 starting the PLL
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-10nm-phy-fixes-v1-8-d1cf48dbd918@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797605507; l=1921;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=GN7z41zDPjT0aarQcyeR74+lrCVO/eVclxg8GyI4++Q=;
 b=ZuGStB/9hrSnOLtn2uF+IFLs/jCMKyN1MHNPTyY7yo11mgQ7hQIvSM/PGTQFue3U9r9XtEAlI
 NoReR5RiXRPDiHpKJ3REfYVJ/3hCCkRxk7rKoMHi8W5Uy5e5pZbTamT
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

dsi_pll_10nm_vco_prepare() de-asserts PLL_SHUTDOWNB and starts the PLL,
but leaves the PHY digital top powered down; only dsi_10nm_phy_enable()
sets DIGTOP_PWRDN_B. The PLL cannot lock in that state.

[    0.507234] msm_dsi_phy ae94400.phy: [drm:dsi_pll_10nm_vco_prepare] *ERROR* DSI PLL(0) lock failed, status=0x00000000
[    0.507320] msm_dsi_phy ae94400.phy: [drm:dsi_pll_10nm_vco_prepare] *ERROR* PLL(0) lock failed
[    0.507375] ------------[ cut here ]------------
[    0.507400] dsi0_phy_pll_out_dsiclk already disabled

Inspired by a change for dsi_phy_7nm by Dmitry Baryshkov.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
index 686f3a02199f..4b4ceceb473e 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
@@ -332,7 +332,8 @@ static void dsi_pll_disable_pll_bias(struct dsi_pll_10nm *pll)
 	} /* else: == 0 */
 
 	data = readl(pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
-	data &= ~DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB;
+	data &= ~(DSI_10nm_PHY_CMN_CTRL_0_DIGTOP_PWRDN_B |
+		  DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB);
 
 	writel(0, pll->phy->pll_base + REG_DSI_10nm_PHY_PLL_SYSTEM_MUXES);
 	writel(data, pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
@@ -353,7 +354,8 @@ static void dsi_pll_enable_pll_bias(struct dsi_pll_10nm *pll)
 	}
 
 	data = readl(pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
-	data |= DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB;
+	data |= DSI_10nm_PHY_CMN_CTRL_0_DIGTOP_PWRDN_B |
+		DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB;
 	writel(data, pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
 
 	writel(0xc0, pll->phy->pll_base + REG_DSI_10nm_PHY_PLL_SYSTEM_MUXES);

-- 
2.56.1

