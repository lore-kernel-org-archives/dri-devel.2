Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C7C606A327
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S0gaq5MM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EFB9C10F715;
	Mon, 14 Dec 2026 15:11:06 +0000 (UTC)
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com
 [209.85.218.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 603EA10F725
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 15:10:57 +0000 (UTC)
Received: by mail-ej1-f51.google.com with SMTP id
 a640c23a62f3a-c52640e8b95so642176666b.1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 07:10:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797261055; x=1797865855; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=gMPzYOwlFYRXesDMhC8wRwkqZ521Fmk7nQALxLoQ/9o=;
 b=S0gaq5MMfxG+LhQvVpUzliZgpxTIJn1f+1l1G+ouyiOa6ZBNJyOl1XNfUeu2ifFQ8U
 Ts/Q2EaBbI4xyJzLKRKlpoz+7dim6B5+Hz/9yodOGEEFdK8plqGx2Ve2I1A2VaK3hyHO
 jnoWajKK3nQq0G0uiFuC5ACfaPtqiJu3yJ5hD8CdnpwBmsbCmGS61tdTVZmOY9L58sYJ
 luQ68GnrqK5PaJmvbxoxyyTo5/Nn++FHZWIRozMo9m/4cU8YDNDJ+aGpntqUD/UXSGY6
 li8sC9zF/ok25fxpKu0XSTD3HZV7ypWPQHOVfqHJr6i4+qDzpyC2pNK6rblA4Kid2cpb
 87ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797261055; x=1797865855;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gMPzYOwlFYRXesDMhC8wRwkqZ521Fmk7nQALxLoQ/9o=;
 b=xjCSSb+YhCKNjRGPTB2GK+23GD0vwLZKkYVkpIPY+Fxn1DlK9chrm1EFvRCoNJWDC0
 LO7cPd807b6RtZMIckvLYAgAFH3lkWPb98n133aJonvmdKJeoMN/EFg7APt5suUL4UU6
 30dA1Og8cKkLQWMSZcDZ3jxEEiCVjbqCkD3YHyG4my2Qq6r2v56UUA7Y0t+psSidttK7
 bR6BEsbL4U1kt2ktHQFund0Pl/cVLHHQYnza0pu+1npcEvm2pwymzr+laJAH920/Eb5B
 HvXSxrZU9OBaOvDOuHO8wUXgBKGlKOjCOeBZIAJQkB06VgiAYFNIe5uEeeCibk+XR2IQ
 VmvQ==
X-Gm-Message-State: AB4q+uESouawtuK6rVjCIiFOvmIwwGhkCfYnVdy5iNguzB/1YLJsdo43
 nwiYVjDlzrCrltCZhp5PxdlWOfolRcYbdQAOBVnsOMabbNeoAVXm2UOz
X-Gm-Gg: AZFdTZdfVy3eHc38errK0h3/10b54yHx0SjmNMOo0ydcFbJfmW2/mqYvmsiGQHMrc9F
 iHoQnB1OrqYmLzQAnlPwlOBUPc6XpvCDZSRkEA4dJaDztr2D30OzRXmp8MClN1ye5vOSWhyoBH0
 wP83SMNWALed6uWtd9JxDe8d6oChYgYIOWJ/J5EGNsb1vRO5hb8x8v1sQGhpkUX0akcDPt1ixtv
 zNo9SlkOeuIBkckr2cfxbRm4FPynm8ve6pixsYgfEHmV+pNtaVDYO8wLmMOjEKZWJo/2w9VsQV3
 s1m6kdyshTkvN9PGqDTuBV5xAVaKcT5xOxxsvrsYsMiolxJtx3oKbxB5OK9lV6rUNHIwUccULWF
 tfmg2jhmx1/EYfG4eSqg56knxDrx3+tCdTFGRNWinfiJkS3oaqufM5qwPO98tIEqS1kdqU+nMNf
 A4VPTg/DjssjDzm5GDx5GdgMxBkWHckARG48g5rzD+4Le0QdfXl7u6kkxic5r7MYdS5I+/0NTkS
 M/WfSSKb/aMLWjlA5IC9v7ylVSwRVh0IolsoiFW70gOnN6FN6gW0SOwRbiSVfw/u45zpU6q2m0+
 uU6pSKvJm+RTFICHuCMBTBl+ELZ28bQ865T+X/52Ozoa4p41GYPbFXbhYcjmHMkhD9N9vjDziT7
 ju1OXZI2aiA==
X-Received: by 2002:a17:906:c113:b0:c55:8349:bceb with SMTP id
 a640c23a62f3a-c55f38649cbmr460085066b.12.1797261054434; 
 Mon, 14 Dec 2026 07:10:54 -0800 (PST)
Received: from xeon ([188.163.112.69]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56017b68c3sm190639066b.55.2026.12.14.07.10.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 07:10:53 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
 Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
 Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v5] video: backlight: lm3533: Support getting LED sources from
 DT
Date: Mon, 14 Dec 2026 17:10:34 +0200
Message-ID: <20261214151034.46226-1-clamor95@gmail.com>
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

Changes in v5:
- platform devices's dev passed to lm3533_bl_setup() for DT parsing
- adjusted format specifier for led_strings[i]
---
 drivers/video/backlight/lm3533_bl.c | 46 +++++++++++++++++++++++++++--
 1 file changed, 44 insertions(+), 2 deletions(-)

diff --git a/drivers/video/backlight/lm3533_bl.c b/drivers/video/backlight/lm3533_bl.c
index fd6e7f4f1f61c..022424e89edca 100644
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
@@ -233,9 +235,13 @@ static const struct attribute_group *lm3533_bl_attribute_groups[] = {
 	NULL,
 };
 
-static int lm3533_bl_setup(struct lm3533_bl *bl)
+static int lm3533_bl_setup(struct device *dev, struct lm3533_bl *bl)
 {
 	int ctrlbank = lm3533_bl_get_ctrlbank_id(bl);
+	u32 led_strings[LM3533_HVCTRLBANK_COUNT] = { };
+	u32 output_cfg_val = 0;
+	u32 output_cfg_mask = 0;
+	int num_leds;
 	int ret;
 
 	ret = regmap_assign_bits(bl->regmap, LM3533_REG_CTRLBANK_AB_BCONF,
@@ -243,6 +249,42 @@ static int lm3533_bl_setup(struct lm3533_bl *bl)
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
+					     "HVLED index exceeds maximum 1: %u\n",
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
@@ -320,7 +362,7 @@ static int lm3533_bl_probe(struct platform_device *pdev)
 
 	device_property_read_u32(&pdev->dev, "ti,pwm-config-mask", &bl->pwm);
 
-	ret = lm3533_bl_setup(bl);
+	ret = lm3533_bl_setup(&pdev->dev, bl);
 	if (ret)
 		return ret;
 
-- 
2.53.0

