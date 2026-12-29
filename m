Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D97BD606A330
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:44:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VycRIdMB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2122410F58B;
	Tue, 29 Dec 2026 11:44:53 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C985A10F568;
 Tue, 29 Dec 2026 11:44:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3B52761518;
 Tue, 29 Dec 2026 11:44:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798544677;
 b=SmdnOoHl0Y3v8iKwBO5Ipp9H868t75LIu3V46zBeRc3g7Z8CkPBKqDmBwRQoWJOO1qhF
 UQ+9mBqM2mT4+unyXZx0qRSVSwu6/TaQ74JaXbTDI1sVrd+0e2+fQH9MuELkX9SEavPey
 pmRx01wZD//rnCPHWcfCUX87QhevTReBNvuOIkYcVNR6QRom2T27KLmaXwaXqrgN1AD4J
 Gxn/SF+GbdUkfd1WlgmTeoiikZtRTs/saTNjMKCo8sSQOH4+WFvp/FDmU44GCS9Poq5vw
 QcmdMq6qXq2cFtZehJAkuDPzx01sw514rc9ujSYkWRMprhFnOzyBT4RfBTPiwkgywig==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798544677;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=yVXKC1uAXJJEaX+tCtaYs4/77ehWGtgpV1u4k+2HYMU=;
 b=wrIC9yK/1MPBQxA8t/6yodI0ix30/AaQ++iZTe8/PNHr1B+XePoTty/ZYY41D3UYtSmX
 WZQEWOJRO6M58Qd3IqzCSmoV1KpC+yxd1KTmk3aFLrEp3OmuIzqdDOkAaWT3I6nmrmPEy
 SzjWPBuIb5uwHhCSuXS1+10B8KWKiHsV7r5Fz6UNndqf4ZgUKUniKR4mt44jiXqB+jnyx
 zK2nTp+2c+ehvOuiPkhtOqloL14jXlc/a1qbEUQTneItU6cOZULd7f11wsYvF3k6nQRZ8
 eSIgyeryv+BNz5nYrCrVCNDJjeOyNmWe6YNDmCml6qnc8e3f4t2GYfC4TTkUK76OrvA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id B6CD31F000DC;
 Tue, 29 Dec 2026 11:44:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798544677;
 bh=yVXKC1uAXJJEaX+tCtaYs4/77ehWGtgpV1u4k+2HYMU=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=VycRIdMBXFd3H8WvDiz/garCDf+0t+Uys+HpmrdT5kQ9Ye8SQq4ZSWlvZ4/wf6cKc
 80vGBkrda4Kpf7cS39Epe/6IeeYBO008b9RaPP74Z5I8BXkl7zkQtI1mnmYrXAmMQG
 C+Fd+61WE+SzjfnNE9vCA6074GAc0fHaobmS/i2UtiEo5+EEr0wgvuGpijO/moJVLB
 w6Sd1h90S/kA81YW675LKtF2F7GalFHBcyHMdVD5aeQLWkqlqin8QLstWEScbvXwx2
 BmT/PtpWToxiW2NyPcnFIewE+aK7bM79tvvCpdaRQmxjy07Kwb8i32anfusZ5wgtSG
 CyRNm9DC3731A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 9E4DF5863F;
 Tue, 29 Dec 2026 11:44:32 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Tue, 29 Dec 2026 19:44:31 +0800
Subject: [PATCH 07/12] clk: sophgo: cv18xx-ip: Handle divider_get_val() errors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-clk-divider-get-val-checks-v1-7-7a2384e5ab56@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798544668; l=2304;
 i=jian.hu@amlogic.com; s=20261225; h=from:subject:message-id;
 bh=zMlGg9+z+8Fh/zH3TNO8gQ/vLGvU3QnUloDgNUpyhZY=;
 b=dPOWT1awMS75noUWz85nMQPfyw5ChxMJwz2yMyjhJEX0l0q1mtoDpORDbdxrpu7nyRx3wjr1X
 4aDrIqXPaZLBFmDvDzCCba0klo0HgP9gHocBtbhw9SXBMWGjARn1OOp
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
represented by the divider table or flags. div_set_rate(), mux_set_rate()
and mmux_set_rate() store the result in an unsigned long and pass it to
div_helper_set_rate() without checking for an error, so an invalid rate
programs a corrupted divider value instead of failing.

Store the result in an int and return the error before updating the
divider in all three functions.

Fixes: 80fd61ec4612 ("clk: sophgo: Add clock support for CV1800 SoC")
Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/sophgo/clk-cv18xx-ip.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/sophgo/clk-cv18xx-ip.c b/drivers/clk/sophgo/clk-cv18xx-ip.c
index e936e3154003..0cc6463abad6 100644
--- a/drivers/clk/sophgo/clk-cv18xx-ip.c
+++ b/drivers/clk/sophgo/clk-cv18xx-ip.c
@@ -281,10 +281,12 @@ static int div_set_rate(struct clk_hw *hw, unsigned long rate,
 			 unsigned long parent_rate)
 {
 	struct cv1800_clk_div *div = hw_to_cv1800_clk_div(hw);
-	unsigned long val;
+	int val;
 
 	val = divider_get_val(rate, parent_rate, NULL,
 			      div->div.width, div->div.flags);
+	if (val < 0)
+		return val;
 
 	return div_helper_set_rate(&div->common, &div->div, val);
 }
@@ -458,10 +460,12 @@ static int mux_set_rate(struct clk_hw *hw, unsigned long rate,
 			unsigned long parent_rate)
 {
 	struct cv1800_clk_mux *mux = hw_to_cv1800_clk_mux(hw);
-	unsigned long val;
+	int val;
 
 	val = divider_get_val(rate, parent_rate, NULL,
 			      mux->div.width, mux->div.flags);
+	if (val < 0)
+		return val;
 
 	return div_helper_set_rate(&mux->common, &mux->div, val);
 }
@@ -715,7 +719,7 @@ static int mmux_set_rate(struct clk_hw *hw, unsigned long rate,
 {
 	struct cv1800_clk_mmux *mmux = hw_to_cv1800_clk_mmux(hw);
 	struct cv1800_clk_regfield *div;
-	unsigned long val;
+	int val;
 
 	if (cv1800_clk_checkbit(&mmux->common, &mmux->bypass))
 		return parent_rate;
@@ -727,6 +731,8 @@ static int mmux_set_rate(struct clk_hw *hw, unsigned long rate,
 
 	val = divider_get_val(rate, parent_rate, NULL,
 			      div->width, div->flags);
+	if (val < 0)
+		return val;
 
 	return div_helper_set_rate(&mmux->common, div, val);
 }

-- 
2.53.0


