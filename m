Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ABC5606A682
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:45:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2t97GmP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B8AF10F577;
	Tue, 29 Dec 2026 11:44:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F048710F57C;
 Tue, 29 Dec 2026 11:44:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5124F44583;
 Tue, 29 Dec 2026 11:44:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798544676;
 b=t9Cw4xK35UmX/spDqRPvboVL2yUhOtbhwpUUshdm6koCZk0DreLpH/uClyfkBDdE4u/L
 dHtDIEXJpHAw0Xn3Vo/j/3o/zTfUAAqyV9NuMSlQ5TwW/EQ86jJtJbULnWSLlUnZNRFGU
 tuOUq9UenP5kAAw06x47coEAIu5RGpY1PIEsBYiA0aJm3RrfKFQ4Ueyhd0Kut0hQR9dLN
 jnBBG6XnZyFMwljVOhEXNwYNAuwu+SSPlfQlJiYiGnESfQ6LT+FG72YYlCvn9q5H4Blf5
 jkLv8Lz9UUiDez/9k+W8+ncf8OXZP4k2Y3bYeXVWmtumVfWfAmOfm1RPsxnpAfkzchQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798544676;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=Hx3fUHfi3W76K347IoXCTYeNQS0N2lhNeBCwboJ5xO8=;
 b=reICwyfL2HvipXi8AVqLFv3T/s7lrKTazRXX2AAcD0zYmUGwPUmytefGfFiF3sOhID9b
 M6DlaOLfAkFEEQ7aO+T7KXHLgBd4IeJ3hHlhRDLjJ1AS7fG/SJNDkcO9uGVpUWCVAC7rk
 B/tJsxOVyybi2jJ0hoTTMZDTRUjyR/G/2co9qMsIbr4wpS4ZrBeUmRlLcLcl5PEliIstV
 b/kmWENcJnDT5Kkd5Z8iewWW+U1gmizycFCa7GjKL+woO01hKwbzQ8YgmjQqwo/vUe0fW
 PdinkDi6WT/APgrat06o86/uLMwkCKV8KQMy6+5t+wDav8cm7+UnK7SfO+v9+uIhzAg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 30D141F00AC4;
 Tue, 29 Dec 2026 11:44:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798544676;
 bh=Hx3fUHfi3W76K347IoXCTYeNQS0N2lhNeBCwboJ5xO8=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=n2t97GmPgrJFSjW7j4xoaYVv+Ont6LaoeKOAeHQ9dw2AjuBncqVlA4RNy5Sy4+Joo
 khyCVTifKXVUubKKJnjqlc80cbf6NN4GSbeK+4sY/CjX5DqZpKcMkCWeFywlWgefOq
 hz7ehZqT9y9Mhnu172yDLAUq6jEFE3KInsiTyviRVJO1G1QcBz8HQnHo9DN95gkatm
 JoqOsrFxhaXPkOflekIfW0BqLcvjmJY6bY/K207BaZZ1UAWsXDuSTyZP6ZtyHcuHPS
 1l2lFQGkuCL0SJLTZlBt7Th+2MuHrXjkEI71ItMoEs6OpX/fnSgFVzThFWS2yCp5PN
 60zOcnBELfM4g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 1648358637;
 Tue, 29 Dec 2026 11:44:32 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Tue, 29 Dec 2026 19:44:29 +0800
Subject: [PATCH 05/12] clk: lpc32xx: Handle divider_get_val() errors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-clk-divider-get-val-checks-v1-5-7a2384e5ab56@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798544668; l=1455;
 i=jian.hu@amlogic.com; s=20261225; h=from:subject:message-id;
 bh=3BYr2SmwjLJ/t7+YQXV+4uOaPergXe1COf5oA5VZ1tU=;
 b=vLbhYw13k1cwpyLmaUitHYiJkeUvo0etwurzjWFUA3k7A/Zv4RmbMCMulu1QrSTJaJLZ/XdeR
 TgVPiNYk/iIAtXSHTsco/hlq4xS0cmr70HmDiQEtiXylPCmxTLE6mwd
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
represented by the divider table or flags. clk_divider_set_rate() stores
the result in an unsigned int and writes it shifted through
regmap_update_bits() without checking for an error, so an invalid rate
corrupts the divider field instead of failing.

Store the result in an int and return the error before updating the
register.

Fixes: f7c82a60ba26 ("clk: lpc32xx: add common clock framework driver")
Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/nxp/clk-lpc32xx.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/nxp/clk-lpc32xx.c b/drivers/clk/nxp/clk-lpc32xx.c
index ae2fa5341a2e..961985e27bec 100644
--- a/drivers/clk/nxp/clk-lpc32xx.c
+++ b/drivers/clk/nxp/clk-lpc32xx.c
@@ -983,14 +983,16 @@ static int clk_divider_set_rate(struct clk_hw *hw, unsigned long rate,
 				unsigned long parent_rate)
 {
 	struct lpc32xx_clk_div *divider = to_lpc32xx_div(hw);
-	unsigned int value;
+	int value;
 
 	value = divider_get_val(rate, parent_rate, divider->table,
 				divider->width, divider->flags);
+	if (value < 0)
+		return value;
 
 	return regmap_update_bits(clk_regmap, divider->reg,
 				  div_mask(divider->width) << divider->shift,
-				  value << divider->shift);
+				  (unsigned int)value << divider->shift);
 }
 
 static const struct clk_ops lpc32xx_clk_divider_ops = {

-- 
2.53.0


