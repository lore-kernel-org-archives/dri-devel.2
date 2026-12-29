Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8296606A692
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VCepaXtY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0548B10F56F;
	Tue, 29 Dec 2026 11:44:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D2D7710F568;
 Tue, 29 Dec 2026 11:44:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 864B041949;
 Tue, 29 Dec 2026 11:44:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798544672;
 b=I35EwKp6NFWQLBRPGVb2PRz1ZLURoNsE909MnPggMweg3uUaxKTdEp8dILJh1CVOERon
 gyjDolAFFgU7+hzD+SuCKgnAFp5j8htfkwk0Hut8TjKPthtLDOCEY21JW4JTpiabz8j38
 iomBuruZbyX0aszPrTkBlSsms266ghIWpnXToy7l5OI9HSsAPF8KbISV4vth1VvEhjEaj
 w4QO8ZiTwElvshtWlFRUL97LYymS+Yq5xl9hfN/n9TOVinttC1fRdcFBQBDUJv2yeg9PL
 AKgKa4lf6pupH0T7h2jX+9mSvdd00DdyUrWGS0Kl3PHbAY38vw9t0FKuh/syU3acz7g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798544672;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=1Br6dAuJxzvx9RLecYteLg5rzwKW0toFO8bCygcWqvU=;
 b=hx3gGYJsvWGsJW09jNlZynu/Vf5mNCUz6y9+rWzutcEuAICIL3t9YRI41m1lVnxNAJGm
 wMVmlRjuWaDTfPKUz03XiV5jLYpy527E9rzdjT94ZXf+S86nbi++FkZ9UvZi3QpmHnl+u
 GlU7/1wMRUZLWCQ+4mN0e4+9ZBrytqrHQknK6f6Q3c0XGLGaeRqAEVGxfakQ8j41GHP34
 BuufyrFbRGSvwbfNXp4r0x9vGbnmQ78zWdMaUzLGrdeuExqZE7YdZFXcdYXHICDhRCDi+
 uO3Qt9cA5I+T3OCNvHpN9OSuEgTuId7x+S/pt5VT0CKyiNATYbNjO4Siq/WAJN4vAHA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 575151F000DA;
 Tue, 29 Dec 2026 11:44:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798544672;
 bh=1Br6dAuJxzvx9RLecYteLg5rzwKW0toFO8bCygcWqvU=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=VCepaXtYCpazfiFCd6ThqBwn99e3mUfkNBqNtOY62uNyZXtdxhNAkednJQgq1Fvzl
 0RnkQLncXwflLzEF5rpiQIjuSF09Rt/xmYpQVaJBWeyH0xy85/oUr2PO7Q8N2J4bwf
 u59c1HH9YSnqXhFeGbwyWef44PVPDtrVgzxN5BcKQbS4wzP6hMFtGaBb1JSe4qK7KK
 381et0IvWd862owWTj4HLf+HwzAQeTjV6KDOQv3gjvCL6CF50aYAUM97H3rC9qLpuH
 baj4vYwtAVxhX8Jdpd1GY8ky1OQgniVNKYWX/ARNZxCS5zEtLnQAD3Dos7m1+5/JZu
 SvD4uirITFHWQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A618E58627;
 Tue, 29 Dec 2026 11:44:30 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Subject: [PATCH 00/12] clk: Fix unchecked divider_get_val() errors
Date: Tue, 29 Dec 2026 19:44:24 +0800
Message-Id: <20261229-clk-divider-get-val-checks-v1-0-7a2384e5ab56@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqDMBAF0KvIrB3QoWraq0gXkvwkg2JLUkJBv
 LvB5du8gzKSItOrOSihaNbPXtG3Ddm47AGsrpqkk7EXebLdVnZa1CFxwI/LsrGNsGtmP03GPCC
 D6TzV4Jvg9X/n8/s8L3eQ2lVsAAAA
X-Change-ID: 20261229-clk-divider-get-val-checks-f77884e2580f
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798544668; l=2412;
 i=jian.hu@amlogic.com; s=20261225; h=from:subject:message-id;
 bh=TXFVI3lDucqQCJLzygRNpFTjduk8ifh5CkFQh9Rt+5A=;
 b=rFbpd3c7uDvaty7tXxr5vf89Khr97im1vPU4Jc5BmUm8EZRh862qM5OXkSSsUr6Fj4ze0CrRF
 lDJzt0+SIhnBExwHk6pXxLkwtug8WNlHYxk+GKKBQYOXi8MPcGDmkLb
X-Developer-Key: i=jian.hu@amlogic.com; a=ed25519;
 pk=s0vLpX6fGNATP1IjsnrN0QwjwQX4WKz+dLjyhwULRvU=
X-Endpoint-Received: by B4 Relay for jian.hu@amlogic.com/20261225 with
 auth_id=1994
X-Original-From: Jian Hu <jian.hu@amlogic.com>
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

divider_get_val() returns -EINVAL when the requested rate cannot be
represented by the divider table or flags. Several clock drivers store
that return value in an unsigned variable and program it into the
divider register without checking for an error. An invalid rate then
corrupts the divider field instead of making set_rate() fail.

Fix the remaining unchecked callers in drivers/clk and in the MSM DSI
PHY driver by storing the divider_get_val() result in a signed
variable, returning the error before touching the register, and casting
the value to unsigned when shifting it into the register field.

The callers are split by driver so each fix can go through the
corresponding subsystem maintainer.

Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
Jian Hu (12):
      clk: actions: Handle divider_get_val() errors
      clk: versaclock3: Handle divider_get_val() errors
      clk: hisilicon: clkdivider-hi6220: Handle divider_get_val() errors
      clk: nuvoton: ma35d1-divider: Handle divider_get_val() errors
      clk: lpc32xx: Handle divider_get_val() errors
      clk: renesas: rzg2l: Handle divider_get_val() errors
      clk: sophgo: cv18xx-ip: Handle divider_get_val() errors
      clk: sophgo: sg2042-clkgen: Handle divider_get_val() errors
      clk: sophgo: sg2044: Handle divider_get_val() errors
      clk: sprd: Handle divider_get_val() errors
      clk: sunxi-ng: Handle divider_get_val() errors
      drm/msm/dsi: Handle divider_get_val() errors

 drivers/clk/actions/owl-divider.c          |  6 ++++--
 drivers/clk/clk-versaclock3.c              |  6 ++++--
 drivers/clk/hisilicon/clkdivider-hi6220.c  |  4 +++-
 drivers/clk/nuvoton/clk-ma35d1-divider.c   |  4 +++-
 drivers/clk/nxp/clk-lpc32xx.c              |  6 ++++--
 drivers/clk/renesas/rzg2l-cpg.c            |  4 +++-
 drivers/clk/sophgo/clk-cv18xx-ip.c         | 12 +++++++++---
 drivers/clk/sophgo/clk-sg2042-clkgen.c     |  7 +++++--
 drivers/clk/sophgo/clk-sg2044.c            |  4 +++-
 drivers/clk/sprd/div.c                     |  6 ++++--
 drivers/clk/sunxi-ng/ccu_div.c             |  6 ++++--
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_14nm.c |  6 ++++--
 12 files changed, 50 insertions(+), 21 deletions(-)
---
base-commit: 65cf6d500df204cd5bb487773b26c9221d73a247
change-id: 20261229-clk-divider-get-val-checks-f77884e2580f

Best regards,
-- 
Jian Hu <jian.hu@amlogic.com>


