Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E099606A689
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Of8B8GYb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1685310F572;
	Tue, 29 Dec 2026 11:44:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 17DDB10F56F;
 Tue, 29 Dec 2026 11:44:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B29544400A;
 Tue, 29 Dec 2026 11:44:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798544672;
 b=LKOoEXEyFQn75qC0wYysF8Z5SKxIn0arXO8MDR1ilY5qZPMFrkmPA5Quy9oVwSf/Zzpt
 I8K3fLYYaUhPXQdbyWq7e2WA+2gDfp4jHHeOygoG+B6g9RyQTvR0GY3LAXEfJwJsHQiTg
 6EzRvH3lfGIUtxe569sYb/NT7zRcchJKyA2vLfIxSFn0qk/NrZK0+FfqICaYS/DT+sbiG
 CpJt81g5HS1bDKkN2lzIrabUooK/DTfHAMn7SoaCDrvcSMmA/56h4dbk3kBwzvnSfAKD1
 r6vk/ogIL+//3psC73GUdNMlOPKhThDcZ0DnmIxmvip80qnYBXIFLQw+xPCOu7LEGaQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798544672;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=IduydKOVtsU4ViV8h/44s+7KDSCJD6iIg++bcYDFGVY=;
 b=WrYPGVH3u2n7VOzmqYB/nC/MxgMmkxShgOiXejy1lyADpSjXU7YfDabMwtROcWSWypN5
 YxiVWGVAZUVwygkwJcToc2AKZKCLPl4nQR5Gui0wcQSA5uN7eWlnQERLf8juvAvBAAHPU
 1fnPrnwPx5iIvd5NlMe6coOWvEL1damcqnxon4Iq/OEy9ChjaMQPo0rLPOdAwxco3qzh+
 t49N8uSGnK7232/eAn3ERtEfWV/a2x0Go5S76g+rEIaCdvKeAeUkDQ3+6IkfznHQ3kVY9
 F79iuQkiEksBeVMFrPjU7fMtr+JUXvRacbm5r+UnBKtt3GZcWgvtw16AxEr0ImYQU6Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id B7EFA1F000D9;
 Tue, 29 Dec 2026 11:44:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798544672;
 bh=IduydKOVtsU4ViV8h/44s+7KDSCJD6iIg++bcYDFGVY=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=Of8B8GYbOZmHj27yR3Q+VboUs2HjQ4i9zEIirsDJCfKawFbU2A5qTqW/1mC4Lm497
 1r5POaX24/Ac59f3F875SMZzO2n1h+7+yrBI9XLHzXv4zL/wF/8KYCaVRM7nFJRac7
 l1avRKy/q9F7R68kxjcZnKIUrlGhwIPq+khF3BEQWGHXlsrOS71/DXWQsk2DZH9wUn
 kn1ArKwQEL8W+E0E/Xuk4PmGEVmQWw1Is+sZ7ePbWjVMDUB1veJiC7FQXhfQ141FRM
 +Vw46bsuHs5t0PjHk+O0FAX8VRec6I00zQa44loynLNKe5SG4Cv3p9kt4hCiZWos+t
 ZP1PdbK389C9Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 40CFD5862B;
 Tue, 29 Dec 2026 11:44:31 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Tue, 29 Dec 2026 19:44:26 +0800
Subject: [PATCH 02/12] clk: versaclock3: Handle divider_get_val() errors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-clk-divider-get-val-checks-v1-2-7a2384e5ab56@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798544668; l=1472;
 i=jian.hu@amlogic.com; s=20261225; h=from:subject:message-id;
 bh=k7O1NYnfGzWwePaGmaQsNxK35SBCyILvpi9/YCSEkkI=;
 b=dC+c0XmRlqoCcjI6Dunjskg8uDSHu7vsk4yNpPN6JomOgCqxE9a3zE5+CNUy6hxWsUm7bWT9c
 Nl2WyjAduIFD4LsOizYgZLiDuz51gdtOvY0VtIVVntHOutfjTq/Yf/u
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
represented by the divider table or flags. vc3_div_set_rate() stores the
result in an unsigned int and writes it shifted through
regmap_update_bits() without checking for an error, so an invalid rate
corrupts the divider field instead of failing.

Store the result in an int and return the error before updating the
register.

Fixes: 6e9aff555db7 ("clk: Add support for versa3 clock driver")
Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/clk-versaclock3.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/clk-versaclock3.c b/drivers/clk/clk-versaclock3.c
index 27b6cf70f3ae..b9919764094a 100644
--- a/drivers/clk/clk-versaclock3.c
+++ b/drivers/clk/clk-versaclock3.c
@@ -532,13 +532,15 @@ static int vc3_div_set_rate(struct clk_hw *hw, unsigned long rate,
 {
 	struct vc3_hw_data *vc3 = container_of(hw, struct vc3_hw_data, hw);
 	const struct vc3_div_data *div_data = vc3->data;
-	unsigned int value;
+	int value;
 
 	value = divider_get_val(rate, parent_rate, div_data->table,
 				div_data->width, div_data->flags);
+	if (value < 0)
+		return value;
 	return regmap_update_bits(vc3->regmap, div_data->offs,
 				  VC3_DIV_MASK(div_data->width) << div_data->shift,
-				  value << div_data->shift);
+				  (unsigned int)value << div_data->shift);
 }
 
 static const struct clk_ops vc3_div_ops = {

-- 
2.53.0


