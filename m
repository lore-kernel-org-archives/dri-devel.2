Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E47D6606A32D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:25:19 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F1BAF10F8D1;
	Mon, 14 Dec 2026 17:25:03 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 02CC510E2E6
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:04:39 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bc35989ec3so8355125e9.0
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 02:04:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797156277; x=1797761077;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=t+Qpk1dtAgAhwhFNonRwqVGT5IoADahoiY8sa2Ede9s=;
 b=BR7u2dUsDSpFea/s8XXeDqYSec0z0+j+fB2FAhbJ7l+3T2J8oYisbCCBgbMttjgGHE
 HqL6ITgCC8HC65q1oIo8CATto1F0WosWgRasOqfd0FAiJwBYw1ap3DtboUxI+KA1FuPI
 QCpzhLeSJDWw9m0l3VHKVSxuQQlecup0HQqxZBqmubxK4ZDvaZr4wVJDQhrZ97oOALCs
 onrAl1AgjkZJeKkFJ33lNuDHrzWzLUdpUjWrRMi5JbQj3UIJImHglkdo1DkyFMzpc/zl
 xNj645u3LT3pgniRyccM0xSm+QLFJbKfrF4uAdCxBnMcU9/8hgyfpEQ7UWgFv+uFrJJn
 qGgA==
X-Forwarded-Encrypted: i=1;
 AL+hErH9GJkRIofuh5xwCXO/s3asEQzFs+aBQW4bdAxUIudDbHgAcyM10n9ReQ4zzgq6Uzx80XUtRMXrdyA=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+ppc8s8Mb6IFQ3/f+GHqk77VgRplQ+hYwZQmN+/73v/LfHJ0w4
 WIoyNfwY9CJtVTtUn1j9GWFnEy7Hi/icdtuMvidSCY9xiSvD30BVWzGO
X-Gm-Gg: AZFdTZfrDkYpeVKSkujfK75jsLF4fvslCy+PPnuXsgvXIZgcqwGH1DHkyeF2btbtyul
 bTy7wBdOEyL24qTa3CcVZ0Y27MuqxBKGJudMaopyUWM3Eh0e5LCd54Ho1EU13vuMMUKZG7l3UU0
 Qm3Sp9V80+mLj6Tbgy9GEECNwr3XueSdQa0e9RfCiQDPCmyikSYbz9oNU7dkNAHtlR8LpXAa8ZE
 mPn5SLqCiE0ZDzIWbPptBvDvINwa5f7sXeoZDcR+DMYaQZQbPaSv8xR4/FTqsBKnhTUUNPc/tNZ
 1+4MNYGkmqIktsr2GyOmKF3kkK/sPJHN46bNMbA+RxMtX7KFzr1A2AqL4KtxeMaK8wJKfpX4sA5
 MxsMZymRgE+KoPWNggItbhy7QV3gUp5iARXgG7D+Xxv7jHVXuXch/d1eWzKV+hV5GoIFRXa73QP
 VkDIrctbuPXFNeHpw3jhSS/Cvlek0KDu2cgXcGL484tQRCb+dUHj/8k+GvV9jm2w7f8tDbaslyj
 55Jo3AlUUxci1h194Un5G/Ko0Nzpz4kgfAeMPydKp/XCtOmfcsM7cuS3sIDI4YUxPYmxQzuYoxe
 F3NrInpFjjElblz3dkEkS4CX791GYTTWdD7rXYDFHoFWpVJls2r9qBdAiuMFj2qtlrZOpR0NUHZ
 MA5e34lqS5py2rI7C3PHlsRt7
X-Received: by 2002:a05:600c:c0c8:b0:4bc:3aff:57b5 with SMTP id
 5b1f17b1804b1-4bc3aff58d4mr23793915e9.6.1797156277357; 
 Sun, 13 Dec 2026 02:04:37 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 02:04:36 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Lee Jones <lee@kernel.org>,
 Kevin Hilman <khilman@baylibre.com>, Vinod Koul <vkoul@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Xianwei Zhao <xianwei.zhao@amlogic.com>, Jian Hu <jian.hu@amlogic.com>,
 Jianxin Pan <jianxin.pan@amlogic.com>, linux-amlogic@lists.infradead.org,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, mfd@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
Subject: [RFC PATCH 11/22] clk: meson: vid-pll-div: add rate setting
Date: Sun, 13 Dec 2026 10:04:10 +0000
Message-ID: <20261213100421.907799-12-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The video PLL divider only has read-only clock operations. The clock
framework cannot change it, so a display that needs another divider for
a new pixel clock keeps the one the bootloader set, and gets a wrong
pixel clock.

Add operations that pick the closest divider from the table and program
it. The current read-only users do not change.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/vid-pll-div.c | 66 +++++++++++++++++++++++++++++++++
 drivers/clk/meson/vid-pll-div.h |  2 +
 2 files changed, 68 insertions(+)

diff --git a/drivers/clk/meson/vid-pll-div.c b/drivers/clk/meson/vid-pll-div.c
index 2a3cdbe6d86a..be36d04d6cf2 100644
--- a/drivers/clk/meson/vid-pll-div.c
+++ b/drivers/clk/meson/vid-pll-div.c
@@ -5,6 +5,7 @@
  */
 
 #include <linux/clk-provider.h>
+#include <linux/math.h>
 #include <linux/module.h>
 
 #include "clk-regmap.h"
@@ -95,6 +96,71 @@ const struct clk_ops meson_vid_pll_div_ro_ops = {
 };
 EXPORT_SYMBOL_NS_GPL(meson_vid_pll_div_ro_ops, "CLK_MESON");
 
+static const struct vid_pll_div *
+meson_vid_pll_div_best(unsigned long rate, unsigned long parent_rate)
+{
+	const struct vid_pll_div *best = NULL;
+	unsigned long best_diff = ULONG_MAX;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(vid_pll_div_table); i++) {
+		const struct vid_pll_div *div = &vid_pll_div_table[i];
+		unsigned long r = DIV_ROUND_UP_ULL((u64)parent_rate * div->multiplier,
+						   div->divider);
+		unsigned long diff = abs_diff(r, rate);
+
+		if (diff < best_diff) {
+			best_diff = diff;
+			best = div;
+		}
+	}
+
+	return best;
+}
+
+static int meson_vid_pll_div_determine_rate(struct clk_hw *hw,
+					    struct clk_rate_request *req)
+{
+	const struct vid_pll_div *div;
+
+	div = meson_vid_pll_div_best(req->rate, req->best_parent_rate);
+	if (!div)
+		return -EINVAL;
+
+	req->rate = DIV_ROUND_UP_ULL((u64)req->best_parent_rate * div->multiplier,
+				     div->divider);
+
+	return 0;
+}
+
+static int meson_vid_pll_div_set_rate(struct clk_hw *hw, unsigned long rate,
+				      unsigned long parent_rate)
+{
+	struct clk_regmap *clk = to_clk_regmap(hw);
+	struct meson_vid_pll_div_data *pll_div = meson_vid_pll_div_data(clk);
+	const struct vid_pll_div *div;
+
+	div = meson_vid_pll_div_best(rate, parent_rate);
+	if (!div)
+		return -EINVAL;
+
+	meson_parm_write(clk->map, &pll_div->preset, 0);
+	meson_parm_write(clk->map, &pll_div->val, div->shift_val);
+	meson_parm_write(clk->map, &pll_div->preset, 1);
+	meson_parm_write(clk->map, &pll_div->sel, div->shift_sel);
+	meson_parm_write(clk->map, &pll_div->preset, 0);
+
+	return 0;
+}
+
+const struct clk_ops meson_vid_pll_div_ops = {
+	.init		= clk_regmap_init,
+	.recalc_rate	= meson_vid_pll_div_recalc_rate,
+	.determine_rate	= meson_vid_pll_div_determine_rate,
+	.set_rate	= meson_vid_pll_div_set_rate,
+};
+EXPORT_SYMBOL_NS_GPL(meson_vid_pll_div_ops, "CLK_MESON");
+
 MODULE_DESCRIPTION("Amlogic video pll divider driver");
 MODULE_AUTHOR("Neil Armstrong <narmstrong@baylibre.com>");
 MODULE_LICENSE("GPL");
diff --git a/drivers/clk/meson/vid-pll-div.h b/drivers/clk/meson/vid-pll-div.h
index c0128e33ccf9..d6f0313e5791 100644
--- a/drivers/clk/meson/vid-pll-div.h
+++ b/drivers/clk/meson/vid-pll-div.h
@@ -13,8 +13,10 @@
 struct meson_vid_pll_div_data {
 	struct parm val;
 	struct parm sel;
+	struct parm preset;
 };
 
 extern const struct clk_ops meson_vid_pll_div_ro_ops;
+extern const struct clk_ops meson_vid_pll_div_ops;
 
 #endif /* __MESON_VID_PLL_DIV_H */
-- 
2.56.1

