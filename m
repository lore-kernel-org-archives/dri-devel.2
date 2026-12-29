Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B2F2606A685
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U/fxwB8p
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD85B10F599;
	Tue, 29 Dec 2026 11:44:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9707D10F577;
 Tue, 29 Dec 2026 11:44:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7E50743EE2;
 Tue, 29 Dec 2026 11:44:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798544681;
 b=wDy6jgMTFZ+RGnwmxaigc6nIxrm1NUawgXlqs3w+OCKN5oDivYpTQrHNfI1F6TKE52Ug
 eaQtm/0A8Ldg8Jkizhonp1YNQ7t4O7HDiAV/AgSXmBCSuJJ/5v3JCGg8mOxnLF0bICxX4
 aAY6VJtxy+fNuUUBFdEgRA5keZxiEPS56hKy9bQ0Rq88qEFY3EMBqxj95kuPsTMnaVXmT
 pvRR8637bUGbvY1uAzoxSgBIva7z0oUKupkYNyWm425+egpZ9yL5AmUWxgRWOuJCxOGUS
 O0SNfBoGcRQqsYxoOAQwJJ6RdsFSQjs5Z99z2jcyAwP328a7UQyDdpABn6tBV82vF7g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798544681;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=qGSyihpoor77LWXeDvgE8Ac/8sx8lm//+QWwuF9tn40=;
 b=p+sI6E3TCEVEml37S5UIm66aADPMWNIJq8eC/4fB2Dlpieb4cobLGSmIBDTW3JiaIOk0
 CAhj6V292XVL2CsLbzjeHZMA/lHfDILUApDwBcLvLLA5iALSp5Llvgaoc3gm/50MnT9cx
 29o6jMwpMubWZ5tpwbgixXe/5e6XanZL3kDTSOgO2RU4MTqOesxvixdHsddSxQNdrfWH+
 O98rQId0YnAfpuxfWR8YIhqHVjDtYCNwAGSHnotsinkesWK/RepS5tYoaKreXeQGDPV6F
 eq5rb+wKoTxKsNaJ9EToXuJ7yZ6/BZtZth+go7BzbxyvK9m6POjLi/lgimmPKux3z3Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 0F42F1F00AEC;
 Tue, 29 Dec 2026 11:44:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798544681;
 bh=qGSyihpoor77LWXeDvgE8Ac/8sx8lm//+QWwuF9tn40=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=U/fxwB8p3iRCoUjXRLwFTtUu70TfYoLn5QugGqX8piulGd/f/Av0t9IOlgK+gp9SI
 xQHMmBLBhbfOM8WMY4ZTDr2PFaKgAVS7b4GETEqbUoVq9CyqUGs3ecLPLUuZRXbbsD
 lQ4EPmSddB8har8N5QtPvOFaWIpjKYUYGsLcixLaGlfxPUKj/M0tuFMY9VOTS3X69v
 lIc+oDL2owW8adUWdlPaNFMlFe9VhahCvwpy/kvJSSANHBS8CTpA2EHSYRCqI3gx2K
 kMwzDzmSMca1IVqehioLjoO7rVKUAq/tzSDAcqjrEGvmdkwPlJ0Mzy29sJdtOAMcRi
 soNlpZTRc6qkw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 2E29E58646;
 Tue, 29 Dec 2026 11:44:33 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Tue, 29 Dec 2026 19:44:33 +0800
Subject: [PATCH 09/12] clk: sophgo: sg2044: Handle divider_get_val() errors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-clk-divider-get-val-checks-v1-9-7a2384e5ab56@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798544668; l=1232;
 i=jian.hu@amlogic.com; s=20261225; h=from:subject:message-id;
 bh=X34YJiC5g7/hLXTk7puK+KVCmfpzugFAGSuOkUMdcF0=;
 b=u7LdjFGKIfycQ4pkdVPmHOxoI+3lUOoUxrlVRwWa35JrqgQ5Tw2SRWzwSCWgruErsiyXi9uXj
 B/Dl02SKac7CIy2+tKAtjdv4vFQujQsiGvSAICAGLxMOP1Og0DsEPHi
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
represented by the divider table or flags. sg2044_div_set_rate() stores
the result in a u32 and passes it to sg2044_div_set_reg_div() without
checking for an error, so an invalid rate programs a corrupted divider
value instead of failing.

Store the result in an int and return the error before updating the
divider.

Fixes: 41b08610dd26 ("clk: sophgo: Add clock controller support for SG2044 SoC")
Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/sophgo/clk-sg2044.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/sophgo/clk-sg2044.c b/drivers/clk/sophgo/clk-sg2044.c
index f67f99c926b6..f031e6e9cd57 100644
--- a/drivers/clk/sophgo/clk-sg2044.c
+++ b/drivers/clk/sophgo/clk-sg2044.c
@@ -178,10 +178,12 @@ static int sg2044_div_set_rate(struct clk_hw *hw,
 			       unsigned long rate, unsigned long parent_rate)
 {
 	struct sg2044_div *div = hw_to_sg2044_div(hw);
-	u32 value;
+	int value;
 
 	value = divider_get_val(rate, parent_rate, NULL,
 				div->div.width, div->div.flags);
+	if (value < 0)
+		return value;
 
 	guard(spinlock_irqsave)(div->common.lock);
 

-- 
2.53.0


