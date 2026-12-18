Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B24606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:52:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=lvByyxhY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E4CA4113787;
	Fri, 18 Dec 2026 14:51:55 +0000 (UTC)
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com
 [209.85.218.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2144210F226
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:51:50 +0000 (UTC)
Received: by mail-ej1-f48.google.com with SMTP id
 a640c23a62f3a-c566eb60272so347625466b.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 06:51:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1797605508; x=1798210308; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=bb8ZVU9vMI8Rrc8ucdYmBVlyLku3EViZD7pR2uFaZyU=;
 b=lvByyxhYpDKfH7OD1IPtX1jVAqq9CvMly5L/U6n0aeTqr1eoDvT8zY/ca2W0frPZLS
 KxeT8rkfzOeGSrF5EfgjHH433s1MQGq+JfOvADN+Gmm831T3ndEIKof1ed9b/dFQYrA7
 y8U4xB6X2NKllCADO8aSxsy/xCP7vOqjOPVFy0fosv/xRLDhNDYdwb6t73GYiUVlH5oy
 4+BozpWF/omcxQFIz01/6Sf4x0XTcPd0Zq1Ln6kg09EVLuBMsquvAy6MxcMoSaVDwmN5
 KJKrg8u5J04TTZkmXS5E7tLOyDeoiXqcZfByubHc0m6ksNVGXvmxIxxMXWvrqgaf1RZ6
 BSDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797605508; x=1798210308;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=bb8ZVU9vMI8Rrc8ucdYmBVlyLku3EViZD7pR2uFaZyU=;
 b=F8Y4/rRpclgGDxIP6QFEXYlBti4EPv64+uQrG7aQ1Txifu0mjrEPlXT/8+eMaaeyiD
 erawKXQIWiDPb3FWnWXgf6cQMIo112jbO5HkrwrOPaJBXdmgBj9i5SK8r66C5cpqibNZ
 +faHD0QFswvEGROssX2LIws7Pg2Z235HaMjeT6lmFzdpDsjs/zcRzWs9NmmFRskk2TnG
 spRmpRtNcD8KcAkmLdiPmdEtqVdDLZBn9AGJECprK6VNCbyMon5hp+NGpTv5Ubpx4L85
 V/l9H4K9rhFHZDoAVuN721qaKfJ2lR7FnP6nWfbE3hM5U+d8o5LPNG3Lq7vanbQP1a/Q
 wWPA==
X-Forwarded-Encrypted: i=1;
 AL+hErFCxINyCgOtJI6PCglzJ4a0MT44poyx2hShfNaEium6r7hmZhw5J8aJ0dpvq/iwHWOw1vN4R7I5Nro=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHTaHHnPk1TTnh/OsDKh6BcRVH9sDm7SOdeSLk8qqDwI2fc971q
 FssdtNM0z7mL5twvLXKnPyyzTUluAX/zjIOkCBBWiA/qsycVK9RsGsyW3zkF2Be3rqqWSJpAXQR
 7vEAg4o7LSA==
X-Gm-Gg: AZFdTZfLySzyoZJRd5w7mFM8wDUZcLZVKbwgh3GmlNUrjlUsm+JZ27BzvWGOjEi32cT
 Obv3W+EenF1MF6AUYueZ4ceHrh0JsBXY54lGTvLuSOkCHv6pjRXxGQGkLUWMKRT8AV7C4qsv+Yc
 U5K89A+3hcrtKiRavx+KAibNCe7E8Mj3JfWjLaEJ3vxNFtL7Dtd+fKOclp7LKFMEYERR3qQwXnz
 Xr7WOOOVXR1mQNj3WNSEFTw13JhU3Wv3qzXFJIOvKaW/8jlKzj8sxoFxtSgtYbU+H1B/cCi2HXD
 /EeuYZVY06vd5ri5fzC5c/KcHg0Yg0mx4mCxE38/3xDvOtuOCHMpKndmpLgFDOAycmmdBvWIJLd
 euTbkmyfOFFjDb0reL1arFGY3ySo98CW/ngMvBitFueBO2nuh9aVsrt69wK1lWBjPyQKVDK52Pk
 aFBfZWJEP86UyIB8y7nxIfKMPdof/Tu2W9oB+niwgWfyX5gQwZwe0qL2vxDVe0cHu4qFYQ0l8SJ
 OVEMmMpa9zvNsx+1q845KC2yCqyvszvX42SLQIli+rCOKV1ViK1C6XCZRbH0wBLwrLiixVATTkb
 3ycdb1S/UhFnEo8syjeyEWn1sAedogmlTlhVaxNmwV5QtIl/2tNg//UlY+gXstTgzmGqgyj8/UT
 eX+qWUtuXujlsGFhmxLCkpqRbrEbl
X-Received: by 2002:a17:907:969f:b0:c56:9482:717a with SMTP id
 a640c23a62f3a-c56a375c9dfmr450300866b.40.1797605508445; 
 Fri, 18 Dec 2026 06:51:48 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl.
 [144.178.202.138]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670ef4e77sm267801966b.72.2026.12.18.06.51.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 06:51:48 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Subject: [PATCH 0/8] Fix pll_init() missing a runtime PM reference and 10nm
 patch porting
Date: Fri, 18 Dec 2026 15:51:46 +0100
Message-Id: <20261218-10nm-phy-fixes-v1-0-d1cf48dbd918@fairphone.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2NwQ6CMBBEf4Xs2U1oEyrwK4ZDqausSQt2C8EQ/
 t0qHF9m3swGQpFJoC02iLSw8BgyqEsBbrDhScj3zKBLbZRWNaoyeJyGDz54JUGrquraEDW10ZC
 lKdI/yM6tO1jm/kUu/VbORqT3nJ/SUYPeCqEbvefUFoHWhOebgW7fv/Pa5lujAAAA
X-Change-ID: 20261218-10nm-phy-fixes-a15579ee9862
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797605507; l=2288;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=sgcRImrnnpIYZ216O2ea+fapb/EfleDN96VErQFRS6o=;
 b=3RVfi71YeyhClVqDZQLRsaa6l9f6TiCkOvXFTYYmvQwj1ugcrzuZ9XAfUrUnJ/O+QiaCnlGzA
 tt79zn2I8rtDH3b8IPv1SIVodKcIhfm+r0PAnNiU7MC2BVadtd7NR4x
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

Plenty of fixes have made their way into the 7nm PHY driver, but barely
any reached the 10nm PHY driver, which is very similar.

While the display on the Fairphone 4 (SM6350/SM7225) has been working,
there's always been some errors during probe, e.g.

[    0.667282] msm_dsi_phy ae94400.phy: [drm:dsi_pll_10nm_vco_prepare] *ERROR* DSI PLL(0) lock failed, status=0x00000000
[    0.667626] msm_dsi_phy ae94400.phy: [drm:dsi_pll_10nm_vco_prepare] *ERROR* PLL(0) lock failed
[    0.667842] ------------[ cut here ]------------
[    0.667848] dsi0_phy_pll_out_dsiclk already disabled

[    0.943303] ------------[ cut here ]------------
[    0.943315] dsi0_pll_bit_clk: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set

Port the various patches from the 7nm driver to 10nm, and as the last
piece (first patch), hold runtime PM reference during pll_init().

With all these patches in place, the dmesg is clean during boot, DSI PLL
lock succeeds immediately, no zero divisor warnings, and the screen is
working properly.

See also the following for a bit more context:
https://lore.kernel.org/linux-arm-msm/DLNL4OAG2D1L.2EI2N80LMZV8N@fairphone.com/

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
Luca Weiss (8):
      drm/msm/dsi/phy: Hold runtime PM reference during pll_init()
      drm/msm/dsi_phy_10nm: Protect PHY_CMN_CLK_CFG0 updated from driver side
      drm/msm/dsi_phy_10nm: Protect PHY_CMN_CLK_CFG1 against clock driver
      drm/msm/dsi_phy_10nm: Do not overwrite PHY_CMN_CLK_CFG1 when choosing bitclk source
      drm/msm/dsi_phy_10nm: Define PHY_CMN_CLK_CFG[01] bitfields and simplify saving
      drm/msm/dsi_phy_10nm: Define PHY_CMN_CTRL_0 bitfields
      drm/msm/dsi_phy_10nm: Fix reading zero as PLL rates when unprepared
      drm/msm/dsi_phy_10nm: power up the digital top before starting the PLL

 drivers/gpu/drm/msm/dsi/phy/dsi_phy.c              |   5 +
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c         | 138 +++++++++++++++++----
 .../gpu/drm/msm/registers/display/dsi_phy_10nm.xml |  21 +++-
 3 files changed, 135 insertions(+), 29 deletions(-)
---
base-commit: eba5c636b018888a010252f6bc791be6ccb02796
change-id: 20261218-10nm-phy-fixes-a15579ee9862

Best regards,
--  
Luca Weiss <luca.weiss@fairphone.com>

