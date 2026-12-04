Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B486C606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 06:12:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f9VJ0ilM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 27F1010E08C;
	Fri,  4 Dec 2026 06:12:49 +0000 (UTC)
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com
 [209.85.167.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE9B210E08C
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 06:12:42 +0000 (UTC)
Received: by mail-lf1-f51.google.com with SMTP id
 2adb3069b0e04-5c15ccd7fb5so325030e87.2
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 22:12:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796364761; x=1796969561; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=c7Dqt+t4/ptxbiquQNWHPDEMa7wJaLJ7c3MDJnItJTQ=;
 b=f9VJ0ilMEgkJBKaPR71bx22QcKY0TDKQKJQQXOM5w54VSN7Cmb5g5Fml9zXj/oMk4u
 k1Quj4M8MLXVJ8hKQUIB8tK5F/1lf0plzgfUEt6lOoXkKUyDxURDlguDTrbNuvk/6Qgg
 S2jKYih6zqtX940yOSR9mrC9bPBMjyS6sPzD2Jnn2YpeMjMt7MN9U4ID88Uyl0wzc912
 01YpaJwYdj+eSAKimqLPFSMi92U6QECbFWY6jQvgwrvpAajH5KBXRMjAZBFEImFbveQx
 CJn24j5r3EuiLAHFoahBUsKuFWf464myfBv2qKK7+J/r/A/+yliPXIpd2V4rhp0ZqoDo
 6QGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796364761; x=1796969561;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=c7Dqt+t4/ptxbiquQNWHPDEMa7wJaLJ7c3MDJnItJTQ=;
 b=y1Kpz3t/leZsOIq0QMUWvjCnQfyFOy5+2LTiXnxdiOhi4P8uv1mtMR41JQhODeJ/H7
 HTJkhd0GKQev1KnNBvaKtTaEdQgeMBREH3CLYVzwlXvPf583lte9WER6XcEmws3VWcbI
 TPEWg77vpz7NBEXcV0paYZ0kFTBad0j/8FigFbiYzfWGZ7R5C57y5HPqR8u3wDqFo4sF
 JGHbL/+aLEE7dQuM66Hoaws6X1kEQcimuvjEIsaIBbOQH0xUUTm86Jrxwx0yFxb6VFty
 kG3sv/r1bYHz0NqGpkKoCocUgzQJAcWKLKmWNP7i2ocLvGrORd1BWLAMs8+gRcUo5ynx
 g49Q==
X-Gm-Message-State: APuU4Z8VwuO/uPj3uzpMTohvbnFc/9xC4oPHJdKSiwy5mGKcYoHL17It
 V0MGDdYY7MjLRRF+a8rUGUpBvuOGSactkcuGyIccim8049n+wA5w1OhG
X-Gm-Gg: AZFdTZc3MZxa0+T1WbnzJJ2uEFgE39iyOxMu+fdK12SF12ze1UV8MEkvbmfl5Wd4yHv
 +lqRdXm/TbRWyghpzWQR6QP2UAfhTB0RysE8D6Ck799RbUN/pd8i/7ZitR6yraMtGDk4t/09XNq
 eRV6ymg7qLGKeqTZ6ZaSMKzUWnwlzEuw15t8pafmJVe4ct7noe4pkO2pSJALEiaVI9IGcEZZ5t3
 hbPf6pNEzF3RPmtIAMA9+94L/JthUxPuNdOzxwz41NPzZFd3MDSclLmCOL1R4xs3kl1P+LCIM/o
 zLLNiH2T37MYsFm8YKLJrMYj/V9YK6lV/1Lf4MSrXN57Y1Q3emoyr7BmaQbL8ZM5o1BjejAG6gO
 2V1YkaGJKcj5dz2tcbQmHk0ubw4+VSZak2U0r0+dOY+WsPEYBC8u4doNlAAhrC8XMEMNfntS5So
 hyCxKyCzGnpX79esxOMBHIuy/ZTxihH3XTnxOTuT1te5wYEspO0vMJ24+vclbKBPe4AvvTLHZBH
 TZzo+RIxlGpZmuCG6pITbdwvt6u1auDoUnA7LHbm347UIYMWlfZgwNr8lihjsikPmTpaT0+lBY0
 trLUBvj4lm6hZ7vnLzST6CTQfvwSQa1M4Ssr/haQM8pt3TCoEe3lElDEC408v3AAsxXwW+6ZD6f
 I+E+8vtvpUg==
X-Received: by 2002:a05:6512:3d27:b0:5bf:dc47:e4c5 with SMTP id
 2adb3069b0e04-5c3861ce618mr215346e87.28.1796364760654; 
 Thu, 03 Dec 2026 22:12:40 -0800 (PST)
Received: from xeon ([188.163.112.54]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c384a4e46dsm343876e87.27.2026.12.03.22.12.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 22:12:40 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
 Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
 Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v4] video: backlight: lm3533: Support getting LED sources from
 DT
Date: Fri,  4 Dec 2026 08:12:28 +0200
Message-ID: <20261204061228.29205-1-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for the standard `led-sources` device tree property to
configure the mapping between control banks and physical high-voltage LED
(HVLED) outputs.

Reviewed-by: Daniel Thompson (RISCstar) <danielt@kernel.org>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
This was part of the original LM3533 controller DT/OF conversion patchset,
but it appears to have been accidentally separated during the final iteration.
Therefore, I am sending it as a follow-up.

Changes in v2:
- leds: switch to macros in regmap_update_bits() calls to apply 0xff mask
  since regmap writes may cause unwanted writing.

Changes in v3:
- leds part moved into a separate patchset
- switched to dev_err_probe()
- for loop moved out of if condition

Changes in v4:
- all code consolidated in lm3533_bl_setup()
- adjusted error messages
---
 drivers/video/backlight/lm3533_bl.c | 43 +++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/drivers/video/backlight/lm3533_bl.c b/drivers/video/backlight/lm3533_bl.c
index fd6e7f4f1f61c..2d9558a4642b9 100644
--- a/drivers/video/backlight/lm3533_bl.c
+++ b/drivers/video/backlight/lm3533_bl.c
@@ -7,6 +7,7 @@
  * Author: Johan Hovold <jhovold@gmail.com>
  */
 
+#include <linux/bits.h>
 #include <linux/module.h>
 #include <linux/init.h>
 #include <linux/platform_device.h>
@@ -21,6 +22,7 @@
 #define LM3533_HVCTRLBANK_COUNT		2
 #define LM3533_BL_MAX_BRIGHTNESS	255
 
+#define LM3533_REG_OUTPUT_CONF1		0x10
 #define LM3533_REG_CTRLBANK_AB_BCONF	0x1a
 #define   CTRLBANK_AB_BCONF_ALS(n)	BIT(2 * (n))
 #define   CTRLBANK_AB_BCONF_MODE(n)	BIT(2 * (n) + 1)
@@ -235,7 +237,12 @@ static const struct attribute_group *lm3533_bl_attribute_groups[] = {
 
 static int lm3533_bl_setup(struct lm3533_bl *bl)
 {
+	struct device *dev = bl->cb.dev;
 	int ctrlbank = lm3533_bl_get_ctrlbank_id(bl);
+	u32 led_strings[LM3533_HVCTRLBANK_COUNT] = { };
+	u32 output_cfg_val = 0;
+	u32 output_cfg_mask = 0;
+	int num_leds;
 	int ret;
 
 	ret = regmap_assign_bits(bl->regmap, LM3533_REG_CTRLBANK_AB_BCONF,
@@ -243,6 +250,42 @@ static int lm3533_bl_setup(struct lm3533_bl *bl)
 	if (ret)
 		return ret;
 
+	/*
+	 * If led-sources property is not set then either this Control Bank uses
+	 * its default HVLED or is not linked to any HVLED at all.
+	 */
+	num_leds = device_property_count_u32(dev, "led-sources");
+	if (num_leds > LM3533_HVCTRLBANK_COUNT)
+		return dev_err_probe(dev, -EINVAL,
+				     "number of LED sources %d exceeds maximum %d\n",
+				     num_leds, LM3533_HVCTRLBANK_COUNT);
+
+	if (num_leds < 0)
+		num_leds = 0;
+
+	if (num_leds > 0) {
+		ret = device_property_read_u32_array(dev, "led-sources", led_strings, num_leds);
+		if (ret)
+			return dev_err_probe(dev, ret, "failed to get led-sources\n");
+	}
+
+	for (int i = 0; i < num_leds; i++) {
+		if (led_strings[i] >= LM3533_HVCTRLBANK_COUNT)
+			return dev_err_probe(dev, -EINVAL,
+					     "HVLED index exceeds maximum 1: %d\n",
+					     led_strings[i]);
+
+		output_cfg_val |= ctrlbank << led_strings[i];
+		output_cfg_mask |= BIT(led_strings[i]);
+	}
+
+	if (num_leds) {
+		ret = regmap_update_bits(bl->regmap, LM3533_REG_OUTPUT_CONF1,
+					 output_cfg_mask, output_cfg_val);
+		if (ret)
+			return ret;
+	}
+
 	ret = lm3533_ctrlbank_set_max_current(&bl->cb, bl->max_current);
 	if (ret)
 		return ret;
-- 
2.53.0

