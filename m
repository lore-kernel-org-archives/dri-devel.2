Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1BE1606A330
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:45:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNZswDyD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F150610F597;
	Tue, 29 Dec 2026 11:45:51 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2344A10F588;
 Tue, 29 Dec 2026 11:44:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0988F401FE;
 Tue, 29 Dec 2026 11:44:52 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798544691;
 b=KMjBxkt5ErZaO2B9vBZSyHO19wy4tbUs5HIDgFDuf1G+bDD6VRbnp8vKdjSk7+Kw/IQF
 n6vrgM8/NGU1ZggZSh1bSXlIwgbOt2pJUFbY4fjtKdblyemgBjp6sZiRtUWHydgbRaI1S
 VYm6WiTf0d4BKc/udwhzT+Qw7v2fhJc0ClK1Noi/toKy4w8S0JfpPkds8KXRRCtvlFP+b
 rujLN3iTGc6e6A/AMIkSwhfMDhnKIJmrp4vR6y7UWvHKHsqlvOdpkoudCyUXZ0ncN8afW
 Q3VuluZNrADxbLCl7+vLGtF5N/CD4Mt+0I6wjqO9Q0qbYESPGU1vFFlAnf8I7rmVKZg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798544691;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=YAalowTMk8MzgBES+H8HMdwqj/JRdEq7MpA9hUGG+yE=;
 b=ScoS4haro6Orq/3azS+JEeOThT8jKMi1L9muTfW87mx78zKMmh9RYEbMrLwjKsb9M6BO
 KG2IRmUIPVtALWfJT2lh7xhifpZJ1EuPI0bUgafnOlK6ShW4Mlyj1qa3zRun25gIKaKDS
 C0VhK2cNLU2HQ039RzjEch6nWUUZ/fLAWQtPeafubjwxQseFkIOeMgFLmkKOp7gU3geN7
 8sAHgKahaUXIQsAs9v2dnyzQGTUiuGgHo4gEpjnXWmGt4YeH0B4hk9Nbj1DgyeDzerM4K
 bipvMTxHTO0agWC/OUvNAgMiJkwgnSpsGaTSaUAdqK08iBjJqgRNi+IOOajJ/M6fSAA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id CFD8F1F00AF9;
 Tue, 29 Dec 2026 11:44:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798544691;
 bh=YAalowTMk8MzgBES+H8HMdwqj/JRdEq7MpA9hUGG+yE=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=XNZswDyDKhKaX/17f3oFc9lIpEKz0yH4GEN0VGgZ1ruUfT/veVmZHJVAT55RkSTvL
 JdgxdBnvrIVSixgb0NDk6jR3vYBm4cCww6EtyTczD5xv2LJ3JQ4PhoBYojtJgd7417
 AY5eH4/wRSriPwJ3FoixpVZFVySA/8Dnjlv4uh6dhXnzMtl9TWlqNGDJbSC621wiMZ
 0HzTq33jyC7+5cxnjPv3OHqQS3d9vCWbYmmSEbxkdQUzqkAZSKpBeOgqDI8dOV3eIa
 29HTrVHBowa5LFnwke8SHNNc0iK/yzmXhzHEMuXBlIlSjptfQVPQhApqbASkmyt1+L
 h8feqAmqXwxzw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id B5E405864C;
 Tue, 29 Dec 2026 11:44:33 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Tue, 29 Dec 2026 19:44:35 +0800
Subject: [PATCH 11/12] clk: sunxi-ng: Handle divider_get_val() errors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-clk-divider-get-val-checks-v1-11-7a2384e5ab56@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798544668; l=1720;
 i=jian.hu@amlogic.com; s=20261225; h=from:subject:message-id;
 bh=QLwS+lojQPR2Yz8nCusfSg+1O3138iYCgMX65WHMAGA=;
 b=r9I3PxRmuAhNAetzTLIxHx/XljleSYh2ZeGbQEoEudHLzk7HyojD+zACFN0PV+P/QZJVJ/JVo
 qMdA5wTSW11CyB6b/mSgh2m5cHHNwfiiJ2+utFLIJu9UoR531TvPvG6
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
represented by the divider table or flags. ccu_div_set_rate() stores the
result in an unsigned long and writes it shifted into the register
without checking for an error, so an invalid rate corrupts the divider
field instead of failing.

Store the result in an int and return the error before updating the
register.

Fixes: e9b93213103f ("clk: sunxi-ng: Add divider")
Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/sunxi-ng/ccu_div.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/sunxi-ng/ccu_div.c b/drivers/clk/sunxi-ng/ccu_div.c
index c385e0160f13..c27be7be8168 100644
--- a/drivers/clk/sunxi-ng/ccu_div.c
+++ b/drivers/clk/sunxi-ng/ccu_div.c
@@ -103,7 +103,7 @@ static int ccu_div_set_rate(struct clk_hw *hw, unsigned long rate,
 {
 	struct ccu_div *cd = hw_to_ccu_div(hw);
 	unsigned long flags;
-	unsigned long val;
+	int val;
 	u32 reg;
 
 	parent_rate = ccu_mux_helper_apply_prediv(&cd->common, &cd->mux, -1,
@@ -114,6 +114,8 @@ static int ccu_div_set_rate(struct clk_hw *hw, unsigned long rate,
 
 	val = divider_get_val(rate, parent_rate, cd->div.table, cd->div.width,
 			      cd->div.flags);
+	if (val < 0)
+		return val;
 
 	spin_lock_irqsave(cd->common.lock, flags);
 
@@ -122,7 +124,7 @@ static int ccu_div_set_rate(struct clk_hw *hw, unsigned long rate,
 	if (cd->common.features & CCU_FEATURE_UPDATE_BIT)
 		reg |= CCU_SUNXI_UPDATE_BIT;
 
-	writel(reg | (val << cd->div.shift),
+	writel(reg | ((u32)val << cd->div.shift),
 	       cd->common.base + cd->common.reg);
 
 	spin_unlock_irqrestore(cd->common.lock, flags);

-- 
2.53.0


