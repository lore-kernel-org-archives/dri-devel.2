Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE1A8606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:45:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mXCY5Q3u
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E602F10F596;
	Tue, 29 Dec 2026 11:45:51 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D546910F577;
 Tue, 29 Dec 2026 11:44:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 57C016153A;
 Tue, 29 Dec 2026 11:44:48 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798544688;
 b=oyCVp4OpUhkoVWix30gCHKmOlm1pR1pumKRFnLB6r2vFh0fozSnMbz7/zcdqW64dBZyA
 nR1ltYFGMgMNjHEpuZbwmG3YKLCWWuNg9386xhJ1v8UcLCyIDCyWxYwEevQVKFDszKtuV
 znW0G25g+zi7EBDcU6OfH+8SR/yz4uBGB6W7lQC8N3GtTtrAtvIJgglhPGP4zNiQdUb+m
 u8OpNizz9qIjlxIuU7zO5Twt83ssw3xcfnooH0P/8N/YhpKai39uXjMd2z4yeCfuLj5Wu
 9A6k6SIMjn90wJFpGIwqs85+bUjqlxgPwnzg6BmFmT9WUE+OYoDGK53ZN66hKyUYkLQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798544688;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=sM3AkATOocexNPr2ONfBjcQ/pekX4sSBbdIOuX32WL8=;
 b=DT+GJfbgk7/3HtA50/0F5CDIpFXHk1lRQLi5vhh3mt8oYgPczC4jGGdb7sDajISSDOj2
 u5rJrhH8tDEeqXtGG5r0Tf0rkHTS9U8xqEQdZoFclCBo59pDPj9jcmaO3RsbxFIFAa+O7
 pvjyHOQTSjlPfIiSrfw8y6T8ZH5UMrtbpyht/SS5Xx/UrWluKkroAd04XE/YSVIgreIpL
 j9Snllkd7SFtFsW7XlMZ8gDUmv7TgTJPEAbQhTa2Rhi47FqDLgoa8RHVGaT6o9g3djSUg
 NUPty1H3Mwcx+VBgqF7gaaF0ONzRAoS6l1iU8Ki9TGowylwtqhSW6tDakOMJzYMUjzg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 314031F00936;
 Tue, 29 Dec 2026 11:44:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798544688;
 bh=sM3AkATOocexNPr2ONfBjcQ/pekX4sSBbdIOuX32WL8=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=mXCY5Q3uKmZh5XEUcxiLG8Afr8SDa6XJ4BY9xbNpJoihSsEW/3PFVLANtKoDGIBdG
 JaqyWsVJlMmv2JQoXsbsu44IaOf4puKnPKi5V1ePqyeAeVLntdV7qqjAIeszmnl/Cp
 q3aztzJOQ3edYhZnz+UWTLM9qhvlj3QoH9BQKg+5TQilFLP/eea/uOpzOENvJ5eayh
 AWPs40h2qC2Y5Ez+MKmcZJWQks5lvTyegYGfjKJD1u19+2XqltvX88SpKa/ziVTFPM
 kCJ45CKON6m5KFhKp2YN45QpawVyX4qT65c0qUY1WQtg1lRrrYUwr7K3biRBESCAew
 vbgHcQulLfLNA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 0265058650;
 Tue, 29 Dec 2026 11:44:34 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Tue, 29 Dec 2026 19:44:36 +0800
Subject: [PATCH 12/12] drm/msm/dsi: Handle divider_get_val() errors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-clk-divider-get-val-checks-v1-12-7a2384e5ab56@amlogic.com>
References: <20261229-clk-divider-get-val-checks-v1-0-7a2384e5ab56@amlogic.com>
In-Reply-To: <20261229-clk-divider-get-val-checks-v1-0-7a2384e5ab56@amlogic.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 =?utf-8?q?Andreas_F=C3=A4rber?= <afaerber@suse.de>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Biju Das <biju.das.jz@bp.renesas.com>, 
 Zhangfei Gao <zhangfei.gao@linaro.org>, 
 Haojian Zhuang <haojian.zhuang@linaro.org>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Bintian Wang <bintian.wang@huawei.com>, 
 Michael Turquette <mturquette@linaro.org>, 
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
 Vladimir Zapolskiy <vz@mleia.com>, 
 Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>, 
 Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
 Orson Zhai <orsonzhai@gmail.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Chunyan Zhang <zhang.lyra@gmail.com>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Archit Taneja <architt@codeaurora.org>
Cc: linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-actions@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, Inochi Amaoto <inochiama@outlook.com>, 
 sophgo@lists.linux.dev, Chen Wang <unicorn_wang@outlook.com>, 
 Stephen Boyd <sboyd@codeaurora.org>, linux-sunxi@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, Jian Hu <jian.hu@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798544668; l=1749;
 i=jian.hu@amlogic.com; s=20261225; h=from:subject:message-id;
 bh=8imvMQk9FwiYzwk7WXLLd29VKCFyJhhJPSw+MD9HA8s=;
 b=j7iMZZLG2rg2D6kDjdU8Q9tRj9xkXwQuAKf+HTh2U35Us2/5Q4La5Bj9WGSEHMCVNMyFGGtYu
 9RjtLSudEscCuG93yIOFOjTbNe+/MZVGeVeXbJbWuUT8v8jnFLe5i/n
X-Developer-Key: i=jian.hu@amlogic.com; a=ed25519;
 pk=s0vLpX6fGNATP1IjsnrN0QwjwQX4WKz+dLjyhwULRvU=
X-Endpoint-Received: by B4 Relay for jian.hu@amlogic.com/20261225 with
 auth_id=1994
X-Original-From: Jian Hu <jian.hu@amlogic.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: jian.hu@amlogic.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jian Hu <jian.hu@amlogic.com>

divider_get_val() returns -EINVAL when the requested rate cannot be
represented by the divider table or flags.
dsi_pll_14nm_postdiv_set_rate() stores the result in an unsigned int and
writes it shifted into REG_DSI_14nm_PHY_CMN_CLK_CFG0 without checking
for an error, so an invalid rate corrupts the divider field instead of
failing.

Store the result in an int and return the error before updating the
register.

Fixes: f079f6d999cb ("drm/msm/dsi: Add PHY/PLL for 8x96")
Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_14nm.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_14nm.c b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_14nm.c
index a156c7e7cea8..264efd80c1b1 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_14nm.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_14nm.c
@@ -640,7 +640,7 @@ static int dsi_pll_14nm_postdiv_set_rate(struct clk_hw *hw, unsigned long rate,
 	spinlock_t *lock = &pll_14nm->postdiv_lock;
 	u8 shift = postdiv->shift;
 	u8 width = postdiv->width;
-	unsigned int value;
+	int value;
 	unsigned long flags = 0;
 	u32 val;
 
@@ -649,13 +649,15 @@ static int dsi_pll_14nm_postdiv_set_rate(struct clk_hw *hw, unsigned long rate,
 
 	value = divider_get_val(rate, parent_rate, NULL, postdiv->width,
 				postdiv->flags);
+	if (value < 0)
+		return value;
 
 	spin_lock_irqsave(lock, flags);
 
 	val = readl(base + REG_DSI_14nm_PHY_CMN_CLK_CFG0);
 	val &= ~(div_mask(width) << shift);
 
-	val |= value << shift;
+	val |= (u32)value << shift;
 	writel(val, base + REG_DSI_14nm_PHY_CMN_CLK_CFG0);
 
 	/* If we're master in bonded DSI mode, then the slave PLL's post-dividers

-- 
2.53.0


