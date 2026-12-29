Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17943606A330
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:45:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OgFZXiOZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 951A410F58F;
	Tue, 29 Dec 2026 11:44:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9395B10F572;
 Tue, 29 Dec 2026 11:44:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 45ED1444A7;
 Tue, 29 Dec 2026 11:44:33 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798544673;
 b=MHuEpcsP1fmd59f50vUcNi5wC1/BHBXL01D+hIQkDoQ1hHmoCySMp2ZsQbIdaB4VrOdV
 jqJmbdlqBy4m5hyOUlPajDPhIdTy7/10cdlhpXpwT7cNhVLlC/QFnjKDX+9kJUWs9+mDt
 7ACVh3IhhLVy7C5U1D0JksGrt5+TKAn/dTCY+OKcENbsJJzcQqWj0KpyRTsdnARABDrpI
 6YEd68jQB280uHvFG+TSitk4xtM/LKNDUWM6x7gGl2/lKcX1t1c8+WQa+nhmpwM84jxvp
 L+2vS5c9WtAEkkITDbXK3tLqASoCAM0F4zys14pQTFzF3knpIOxpItKM4eQ0EGl6Z5A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798544673;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=JtPFOBD5Lb/N1dMktos6mxyEg1itByyhAS7QjlbHrDU=;
 b=P76Ouza0jZNYOOtY82GAYN3N8l8IgjMwmF7Y3w8ctDrWVk0GrVH+wCz0FGxsbDVpm/3E
 S32rLbSHhG3hEOL12MGi4EnWBd8EBFtGn27OFYD+9/9KLYblWk2smAWaIDi3od6CP7mOB
 gEJPBwNwIMmgTsmTZhB3Bi8tdMB5RmkCNp6TBmtBFEFloTgcjQoBByCu0Iw2CqSViEH4i
 yuASBVoneXOMbg3l2M3Y501F0lTCgykVTYApF0PUzguozpqilEWLQuKaLXNaSoMsTQ7Nj
 vHllWDW7J7oJBT8CvTYMcbtD2ysSzV+t0xzuDROH5kVH9YIXxfwhn8O4Kp01qWpfbfw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 74B651F000DC;
 Tue, 29 Dec 2026 11:44:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798544673;
 bh=JtPFOBD5Lb/N1dMktos6mxyEg1itByyhAS7QjlbHrDU=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=OgFZXiOZX74jrfN7kX4Kfw1z8g+/bM7RRMFpr+1eNGFZqaMsFVdgh4qURYY19JP24
 SNS9gUV4l5GN9/DibjFb8EX5GrOa4JHRlaIjJQD/p8bLZv8l26gNYSvJ+U5/bMAhQe
 A4C0yWm4B8hdPKc/FJB8dGIydQQ9tmITqiqoAMQlWzEDnNA0S/CX4V1NcZf9QBOnE8
 PrG6Pr5Qn3xjPgIrtlp5N1de5dFlT8tBLRsNlBgGMNQUoPc6+dZJW/1v1IzPDdlLPr
 R9B7UhqUSyA6NkgW1hqHVD1ekV8nkOlWUvtAihemhWEXGqDPuXVWVBW2ehSf5zfATm
 qdyZhFT3o9FIQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id F202758624;
 Tue, 29 Dec 2026 11:44:30 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Tue, 29 Dec 2026 19:44:25 +0800
Subject: [PATCH 01/12] clk: actions: Handle divider_get_val() errors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-clk-divider-get-val-checks-v1-1-7a2384e5ab56@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798544668; l=1459;
 i=jian.hu@amlogic.com; s=20261225; h=from:subject:message-id;
 bh=30BlRuzClKIAaiwnGai+iADKjSA/yZ6oZnTDxSwvuok=;
 b=mL+EDFmTWu8GvmXy9/iE1xrWcLazIL9oDCtt5O8IMqbLEbswlQyh0/d5hleJt8cTzyVLH883X
 PvzAHEr111wB4D3qwG6utTCZzJz09qRVnIfvbLXnyYG7lPd2pu1jZCx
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
represented by the divider table or flags. owl_divider_helper_set_rate()
stores the result in an unsigned long and writes it shifted into the
divider register without checking for an error, so an invalid rate
corrupts the register instead of failing.

Store the result in an int and return the error before updating the
register.

Fixes: e10e29183302 ("clk: actions: Add divider clock support")
Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/actions/owl-divider.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/actions/owl-divider.c b/drivers/clk/actions/owl-divider.c
index 316ace80e87e..5c449950fa75 100644
--- a/drivers/clk/actions/owl-divider.c
+++ b/drivers/clk/actions/owl-divider.c
@@ -53,17 +53,19 @@ int owl_divider_helper_set_rate(const struct owl_clk_common *common,
 				unsigned long rate,
 				unsigned long parent_rate)
 {
-	unsigned long val;
+	int val;
 	unsigned int reg;
 
 	val = divider_get_val(rate, parent_rate, div_hw->table,
 			      div_hw->width, 0);
+	if (val < 0)
+		return val;
 
 	regmap_read(common->regmap, div_hw->reg, &reg);
 	reg &= ~GENMASK(div_hw->width + div_hw->shift - 1, div_hw->shift);
 
 	regmap_write(common->regmap, div_hw->reg,
-			  reg | (val << div_hw->shift));
+			  reg | ((unsigned int)val << div_hw->shift));
 
 	return 0;
 }

-- 
2.53.0


