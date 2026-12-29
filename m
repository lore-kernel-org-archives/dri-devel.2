Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A518606A330
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:45:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTW76iQ7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2839310F58C;
	Tue, 29 Dec 2026 11:44:53 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C792B10F579;
 Tue, 29 Dec 2026 11:44:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D8346611AD;
 Tue, 29 Dec 2026 11:44:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798544676;
 b=pbVPzg8R4ABiIIdccoxZeARsdFAIjerANP17wdd4iziEfJuq1Ti0qRO0N+CgdYZsLr+O
 Nx4otaeKDT8lXkSLVBTTMWIhYVfXdA+xSz5fliIiPoiVzDtjy+d5Nb7ZfEO2PVfxZiOAk
 yHUX1eLUbS9V3eEy6DxFnt8Y+ZbjNjR8y0rDhnbqrNBDYXgQ/HtQGrMoHNEcoQXSd9MYk
 Rqy5J1zJ2LKpXfcZpiHNYVf8GuoBhWSUy2oczMcnb1UqfVkfZhtRxcLCbWEX6s/u+v11n
 o0qz8/aDYNwuIjXMghfkfcVQ+Hs9oxHWfRz+rNKru7ZFuLO9ih/dBTvGqr5jTqfMchA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798544676;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=9/GLlFQXFxHTSqQJtCHDN2AuneXmK5OwEXMPKK3FjYc=;
 b=aDFp/bXUjV7irwgmW8/rUf5M6hNUQs7qvxrlerpddpUCSCdsTcq4uv0S/RvIPg254xSz
 RtrupJLjqwXhA6l22Cs2ERLP2FyCrKc1YSBKrSL548mrBZYRs2qewW4whkyFIrw+eq+it
 TtnnJnq96hVSjMVkbod5RRaAIpE9zEu3WC74ou5gAligbgR5hvZsRoXESn9R/OtlwoLcn
 wWam+Z986iU89R1rwRMuEo/2L9PX34tZVs2Ix+7d9OFCBHByXGtZUXOPii3V+Lcoimauv
 YjnVp1PMVJFMueK710nSMUM+m2dywPmI9JCl+lsSkzuoMP3g/u/nl6w1xJFf43yYogw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 4894E1F00AEF;
 Tue, 29 Dec 2026 11:44:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798544676;
 bh=9/GLlFQXFxHTSqQJtCHDN2AuneXmK5OwEXMPKK3FjYc=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=mTW76iQ7zZImX0oInrZPBWdIGxq2Hrogm6Ama4HEgxR1ts2f1TlZhHtKykitJcO2f
 Q6cGT3f/BrB7bX5h9kDfo/k/kZlAPq58X6nLoEy2kWyqNP0gDDuB9xquWVEmnmP/ya
 aJKCO/YqmobjpTVbOaesGcxb7Vjjk00M7lWaKyC9eHSAQxyicvrv0D++aUb+hvye47
 M9g0wTsqEPgzi6XkNc34DguwgTfxV06Gw6Thi30W2rGUGp9jCZVZxXs8x2m912d4Up
 ECj2NC+fdovlJjTRLbICdcVm7olsFqg70zgkSh3moXhdx7ZbobA7xRDZgR8af74jdH
 sXuKSMH8QD+xw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 5C5F55863B;
 Tue, 29 Dec 2026 11:44:32 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Tue, 29 Dec 2026 19:44:30 +0800
Subject: [PATCH 06/12] clk: renesas: rzg2l: Handle divider_get_val() errors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-clk-divider-get-val-checks-v1-6-7a2384e5ab56@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798544668; l=1364;
 i=jian.hu@amlogic.com; s=20261225; h=from:subject:message-id;
 bh=Wtz7s6MkouGD80iZIEIP97EVSKRXxm3R2fScNNxgs50=;
 b=lgytKlviWulS+ToKYG3rfgeBU7kHsjnZnTQCSSNTPBz7D9mFZptyU66lQso4Cj10oV7E+0+yp
 Li8lzccwwqoB+2jZKDik4ip6dEIxEO85yqB3uSMYd5pw9mBXHdVPtL3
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
represented by the divider table or flags. rzg3s_div_clk_set_rate()
stores the result in a u32 and writes it with CPG_WEN_BIT shifted into
the register without checking for an error, so an invalid rate programs
a corrupted divider value instead of failing.

Store the result in an int and return the error before updating the
register.

Fixes: 62b1feac4858 ("clk: renesas: rzg2l: Add divider clock for RZ/G3S")
Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/renesas/rzg2l-cpg.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/renesas/rzg2l-cpg.c b/drivers/clk/renesas/rzg2l-cpg.c
index f6293c968bcf..50837f003475 100644
--- a/drivers/clk/renesas/rzg2l-cpg.c
+++ b/drivers/clk/renesas/rzg2l-cpg.c
@@ -389,11 +389,13 @@ static int rzg3s_div_clk_set_rate(struct clk_hw *hw, unsigned long rate,
 	u32 off = GET_REG_OFFSET(clk_hw_data->conf);
 	u32 shift = GET_SHIFT(clk_hw_data->conf);
 	unsigned long flags;
-	u32 val;
+	int val;
 	int ret;
 
 	val = divider_get_val(rate, parent_rate, div_hw_data->dtable, div_hw_data->width,
 			      CLK_DIVIDER_ROUND_CLOSEST);
+	if (val < 0)
+		return val;
 
 	spin_lock_irqsave(&priv->rmw_lock, flags);
 	writel((CPG_WEN_BIT | val) << shift, priv->base + off);

-- 
2.53.0


