Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CC55606A32A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 06:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PfTY2+kg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BB34310E214;
	Fri, 25 Dec 2026 06:34:05 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DD2C110E214
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 06:33:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AA19E600F0;
 Fri, 25 Dec 2026 06:33:58 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798180438;
 b=WWuI+3ArRw6K8M6eVCgh4YjHpOQlpc4OKXD9p1nkviV27rQGYO/WznPaoYDnv+ouQLVN
 zZZEgiybGR+LuTWwg3dB+91yGI/p5TW/GBkiPBqq/egHjtUTGmetnAZaVkzh1SbfWU+JW
 lWSPTptYjMdhh4mE88aEcu3fncjTs++OFV6Irbvjqoi1Yutx2BG0YwbcG2chbkRxXDyXG
 cZPkbAwtqOpweb2oOWzJgkvMqdz9QhYHQL/q2gm8qvWavj7Sm137sIUNxAdEIs9xTNw/W
 3+BOqcwcV6UQDoZRbrt6DgaIPSFV7ep6JyRl0XBfsjiHdlxoo3dS5kGqKe/Y0hBA49g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798180438;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=zHtXugoFY5Jl3YKdY5jOtq9W/ibe6YDZKDG/Cm63mUA=;
 b=RR2dd5FajDV0XKPVwole0FVUG1PqMHMsOq7y1tzXzR0WTiGcDzQOsdKC3KNhLg7Yygtb
 43nFuUwcBlFHwnUqjOJN+Hcig/2hENU1aUIxJOm3/jO/Es5sLzO6FPuz8uqlRgTtr6KGz
 e930yxjuENw7WU0XLZkqpyBuWjuuMYoG7pGJ1SnhtocyzMN/UNXkLS+MhGbih/Q4LdxGL
 9RRzJ3zR0G3ASP51UuGctcshELakvV0V4JQKcWaawISWfm7GdNbfFqdbCLTj6Rk3UXmBK
 otyoYF6BcoJmtoxZQRR6C2gs67hV67kaP3Ql2RZSyQSKSPjPAI0V40vbf72BDi7320Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id AF3501F000D9;
 Fri, 25 Dec 2026 06:33:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798180438;
 bh=zHtXugoFY5Jl3YKdY5jOtq9W/ibe6YDZKDG/Cm63mUA=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=PfTY2+kgu+AVVH640Bkxu6KWKMjT06w/51gMiL8oW85C9hqC31+pGz13lWSf4iZkY
 VUhp9Ife+JQINxaG8Vp/PYI8OtrO542N6c9ztnZMDhs5ZqTgoCjLxaMWnvHID3FwCk
 9SpzNXseospSZn2qp5QaJenMY+XdIIVjAYbQmb+ecajXjCxmC8ItyeWql1HTJ7D8fn
 qm/vbTOhAvDk7hVVwEPN/PBGGNrnBv7uTiDOLNE3CVXKFwG68YDWyJe7bJVZS/QHG5
 8JnDelbs+8Dg9tE/VbVmJksR3K/mZeUcN5Wlz5v7BXLIX322ozJXEDxpQ/1rA/YnEm
 Q+LGkFHyxVGBA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 0B68657865;
 Fri, 25 Dec 2026 06:33:57 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay
 <devnull+azkali.limited.gmail.com@kernel.org>
Date: Fri, 25 Dec 2026 13:33:56 +0700
Subject: [PATCH v2] drm/tegra: dsi: Compute D-PHY timings in picoseconds
 and fix T_CLK-PRE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-tegra-dsi-dphy-ps-v2-1-548eba43e97f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NSw6CQBAFr0J6bZuZxoBx5T0Ii2GmhTbyyTQSC
 eHuAu5dVlKv3gLKUVjhliwQeRKVvtuATgn4xnU1o4SNgQxllohw5Do6DCoYhmbGQTHNzSUPzgY
 fDGy7IfJDPkezKH+s7+rJftxDu9GIjn2cj9PJ7t6//mTR4rUi6yuTZo7tvW6dvM6+b6Fc1/UL8
 TF2OMQAAAA=
X-Change-ID: 20261222-tegra-dsi-dphy-ps-37047da1dcd0
To: Thierry Reding <thierry.reding@kernel.org>, 
 Mikko Perttunen <mperttunen@nvidia.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jonathan Hunter <jonathanh@nvidia.com>
Cc: Thierry Reding <treding@nvidia.com>, 
 Svyatoslav Ryhel <clamor95@gmail.com>, dri-devel@lists.freedesktop.org, 
 linux-tegra@vger.kernel.org, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798180435; l=8258;
 i=azkali.limited@gmail.com; s=20260510; h=from:subject:message-id;
 bh=ehVyOJOSSWcCUGhDLOlAHaMKnP1j8C5Xy//PH6GSq9U=;
 b=DHDCIBwzbmIcbCJDDki5IbgIY0YnhD/Pz5uaUv9olsl+EvM+gB3IFCZru4utRcZ3aUcW8R3fg
 brtsTV23LVAALZXVyvxan4W9Ntu8XCOj5xdDff78MaJOf8t/PD73af4
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=I0Z0IdCdQJqNGX+FQUnXhrHg950u3cM6Xzz3YT6JOyQ=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20260510 with
 auth_id=774
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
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
Reply-To: azkali.limited@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexandre Hamamdjian <azkali.limited@gmail.com>

tegra_dsi_encoder_atomic_check() computes state->period in integer
nanoseconds via DIV_ROUND_CLOSEST(NSEC_PER_SEC, plld), which introduces
a 50% quantization jump from 2 ns to 3 ns at plld = 400 MHz. In
addition, mipi_dphy_timing_get_default() hardcodes timing->clkpre to 8
(ns) instead of 8 * period (8 UI per MIPI D-PHY spec v1.2, Section 6.9,
Table 14).

Whenever the byte clock period exceeds 16 ns (plld < 400 MHz),
DSI_TIMING_FIELD(timing->clkpre, byte_period, 1) evaluates
DIV_ROUND_CLOSEST(8, byte_period) - 1 = 0 - 1, wrapping & 0xff to 0xff
(255 byte clocks) in DSI_PHY_TIMING_2 and causing DSI command transfers
to time out (-ETIMEDOUT).

Convert state->period (using DIV64_U64_ROUND_CLOSEST(PICO, plld)) and
the Tegra-private mipi-phy timing table/validator to picoseconds, and
express clkpre as 8 * period.

This is a complementary fix for the LG LH500WX1-SD03 panel driver series
(v3), whose 60 Hz mode (66347 kHz, plld = 399 MHz) triggers the bug.
Tested on an NVIDIA SHIELD Portable (tegra114-roth) across boot and
DPMS off/on cycles.

Fixes: dec727399a4b ("drm/tegra: Add DSI support")
Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
I wrote the timing conversion and T_CLK-PRE changes. An AI assistant
helped diagnose the integer-ns rounding and T_CLK-PRE underflow, drafted
this commit message, and ran the builds and on-device tests.
---
Changes in v2:
- Drop accidental revert of commit c5c0e4821938 ("drm/tegra: Convert to
  atomic_create_state") in dsi.c.
- Use DIV64_U64_ROUND_CLOSEST(PICO, plld) with <linux/units.h> and
  <linux/math64.h> to avoid truncating 64-bit plld on arm64.
- Link to v1: https://patch.msgid.link/20261222-tegra-dsi-dphy-ps-v1-1-8b21cb036ae1@gmail.com
---
 drivers/gpu/drm/tegra/dsi.c      |  4 ++-
 drivers/gpu/drm/tegra/mipi-phy.c | 72 ++++++++++++++++++++--------------------
 drivers/gpu/drm/tegra/mipi-phy.h |  2 +-
 3 files changed, 40 insertions(+), 38 deletions(-)

diff --git a/drivers/gpu/drm/tegra/dsi.c b/drivers/gpu/drm/tegra/dsi.c
index b5806a53e75a..03cb67b95467 100644
--- a/drivers/gpu/drm/tegra/dsi.c
+++ b/drivers/gpu/drm/tegra/dsi.c
@@ -7,6 +7,7 @@
 #include <linux/debugfs.h>
 #include <linux/delay.h>
 #include <linux/host1x.h>
+#include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/of_platform.h>
@@ -15,6 +16,7 @@
 #include <linux/regulator/consumer.h>
 #include <linux/reset.h>
 #include <linux/tegra-mipi-cal.h>
+#include <linux/units.h>
 
 #include <video/mipi_display.h>
 
@@ -1013,7 +1015,7 @@ tegra_dsi_encoder_atomic_check(struct drm_encoder *encoder,
 	 * Compute bit clock and round up to the next MHz.
 	 */
 	plld = DIV_ROUND_UP(state->bclk * 8, USEC_PER_SEC) * USEC_PER_SEC;
-	state->period = DIV_ROUND_CLOSEST(NSEC_PER_SEC, plld);
+	state->period = DIV64_U64_ROUND_CLOSEST(PICO, plld);
 
 	err = mipi_dphy_timing_get_default(&state->timing, state->period);
 	if (err < 0)
diff --git a/drivers/gpu/drm/tegra/mipi-phy.c b/drivers/gpu/drm/tegra/mipi-phy.c
index 4fe05f2df637..60f0c34e2265 100644
--- a/drivers/gpu/drm/tegra/mipi-phy.c
+++ b/drivers/gpu/drm/tegra/mipi-phy.c
@@ -17,20 +17,20 @@ int mipi_dphy_timing_get_default(struct mipi_dphy_timing *timing,
 				 unsigned long period)
 {
 	timing->clkmiss = 0;
-	timing->clkpost = 70 + 52 * period;
-	timing->clkpre = 8;
-	timing->clkprepare = 65;
-	timing->clksettle = 95;
+	timing->clkpost = 70000 + 52 * period;
+	timing->clkpre = 8 * period;
+	timing->clkprepare = 65000;
+	timing->clksettle = 95000;
 	timing->clktermen = 0;
-	timing->clktrail = 80;
-	timing->clkzero = 260;
+	timing->clktrail = 80000;
+	timing->clkzero = 260000;
 	timing->dtermen = 0;
 	timing->eot = 0;
-	timing->hsexit = 120;
-	timing->hsprepare = 65 + 5 * period;
-	timing->hszero = 145 + 5 * period;
-	timing->hssettle = 85 + 6 * period;
-	timing->hsskip = 40;
+	timing->hsexit = 120000;
+	timing->hsprepare = 65000 + 5 * period;
+	timing->hszero = 145000 + 5 * period;
+	timing->hssettle = 85000 + 6 * period;
+	timing->hsskip = 40000;
 
 	/*
 	 * The MIPI D-PHY specification (Section 6.9, v1.2, Table 14, Page 40)
@@ -43,14 +43,14 @@ int mipi_dphy_timing_get_default(struct mipi_dphy_timing *timing,
 	 * not parameterize on anything other that period, so this code will
 	 * assumes that reverse-direction HS mode is supported and uses n = 4.
 	 */
-	timing->hstrail = max(4 * 8 * period, 60 + 4 * 4 * period);
+	timing->hstrail = max(4 * 8 * period, 60000 + 4 * 4 * period);
 
-	timing->init = 100000;
-	timing->lpx = 60;
+	timing->init = 100000000;
+	timing->lpx = 60000;
 	timing->taget = 5 * timing->lpx;
 	timing->tago = 4 * timing->lpx;
 	timing->tasure = 2 * timing->lpx;
-	timing->wakeup = 1000000;
+	timing->wakeup = 1000000000;
 
 	return 0;
 }
@@ -62,60 +62,60 @@ int mipi_dphy_timing_get_default(struct mipi_dphy_timing *timing,
 int mipi_dphy_timing_validate(struct mipi_dphy_timing *timing,
 			      unsigned long period)
 {
-	if (timing->clkmiss > 60)
+	if (timing->clkmiss > 60000)
 		return -EINVAL;
 
-	if (timing->clkpost < (60 + 52 * period))
+	if (timing->clkpost < (60000 + 52 * period))
 		return -EINVAL;
 
-	if (timing->clkpre < 8)
+	if (timing->clkpre < 8 * period)
 		return -EINVAL;
 
-	if (timing->clkprepare < 38 || timing->clkprepare > 95)
+	if (timing->clkprepare < 38000 || timing->clkprepare > 95000)
 		return -EINVAL;
 
-	if (timing->clksettle < 95 || timing->clksettle > 300)
+	if (timing->clksettle < 95000 || timing->clksettle > 300000)
 		return -EINVAL;
 
-	if (timing->clktermen > 38)
+	if (timing->clktermen > 38000)
 		return -EINVAL;
 
-	if (timing->clktrail < 60)
+	if (timing->clktrail < 60000)
 		return -EINVAL;
 
-	if (timing->clkprepare + timing->clkzero < 300)
+	if (timing->clkprepare + timing->clkzero < 300000)
 		return -EINVAL;
 
-	if (timing->dtermen > 35 + 4 * period)
+	if (timing->dtermen > 35000 + 4 * period)
 		return -EINVAL;
 
-	if (timing->eot > 105 + 12 * period)
+	if (timing->eot > 105000 + 12 * period)
 		return -EINVAL;
 
-	if (timing->hsexit < 100)
+	if (timing->hsexit < 100000)
 		return -EINVAL;
 
-	if (timing->hsprepare < 40 + 4 * period ||
-	    timing->hsprepare > 85 + 6 * period)
+	if (timing->hsprepare < 40000 + 4 * period ||
+	    timing->hsprepare > 85000 + 6 * period)
 		return -EINVAL;
 
-	if (timing->hsprepare + timing->hszero < 145 + 10 * period)
+	if (timing->hsprepare + timing->hszero < 145000 + 10 * period)
 		return -EINVAL;
 
-	if ((timing->hssettle < 85 + 6 * period) ||
-	    (timing->hssettle > 145 + 10 * period))
+	if ((timing->hssettle < 85000 + 6 * period) ||
+	    (timing->hssettle > 145000 + 10 * period))
 		return -EINVAL;
 
-	if (timing->hsskip < 40 || timing->hsskip > 55 + 4 * period)
+	if (timing->hsskip < 40000 || timing->hsskip > 55000 + 4 * period)
 		return -EINVAL;
 
-	if (timing->hstrail < max(8 * period, 60 + 4 * period))
+	if (timing->hstrail < max(8 * period, 60000 + 4 * period))
 		return -EINVAL;
 
-	if (timing->init < 100000)
+	if (timing->init < 100000000)
 		return -EINVAL;
 
-	if (timing->lpx < 50)
+	if (timing->lpx < 50000)
 		return -EINVAL;
 
 	if (timing->taget != 5 * timing->lpx)
@@ -127,7 +127,7 @@ int mipi_dphy_timing_validate(struct mipi_dphy_timing *timing,
 	if (timing->tasure < timing->lpx || timing->tasure > 2 * timing->lpx)
 		return -EINVAL;
 
-	if (timing->wakeup < 1000000)
+	if (timing->wakeup < 1000000000)
 		return -EINVAL;
 
 	return 0;
diff --git a/drivers/gpu/drm/tegra/mipi-phy.h b/drivers/gpu/drm/tegra/mipi-phy.h
index 41889a75035c..47a1dc2485de 100644
--- a/drivers/gpu/drm/tegra/mipi-phy.h
+++ b/drivers/gpu/drm/tegra/mipi-phy.h
@@ -13,7 +13,7 @@
  * Alliance Specification for D-PHY, Section 5.9 "Global Operation Timing
  * Parameters".
  *
- * All parameters are specified in nanoseconds.
+ * All parameters are specified in picoseconds.
  */
 struct mipi_dphy_timing {
 	unsigned int clkmiss;

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261222-tegra-dsi-dphy-ps-37047da1dcd0

Best regards,
--  
Alexandre Hamamdjian <azkali.limited@gmail.com>


