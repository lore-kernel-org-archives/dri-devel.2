Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9663606A329
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3taxwaE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6D2D9112A73;
	Wed, 16 Dec 2026 16:00:00 +0000 (UTC)
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com
 [209.85.167.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E3C62112A77
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 15:59:53 +0000 (UTC)
Received: by mail-lf1-f44.google.com with SMTP id
 2adb3069b0e04-5c3a4128725so1519655e87.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:59:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797436792; x=1798041592; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Qy/UT9wWP5iwsqVWhmrxDBwuBH+65SnuA3qWtcNQOoA=;
 b=q3taxwaEZ5AoaaRPvAO1TARTCeTkwQmIZ92c8xwYz42GmZwtxSdaaGsvLURsjEXu/x
 cxw3ECr8c525OZyf7cnBCFTMAWwOl3kqODD9GELrmwagDWFuIV8JqlSdJQlgkNOwluwI
 zyBjqmnHlM5BwIrHS1FSuS4QtKy49HhVWzvRNut6xRzoAFrS+15b4IlndAO2fjvioD2j
 SaWZ6SBYdmF4BFPzEiRpI4JB/Ipr1ATuxiRphkHB06/O9XgwfZOxJlfJepgTgz2qcpD3
 YPh8WDtA2NNo2FLQ/m9MYl+J3PvKNR5eJxGGFaY6QeOHuaW+PPVIVP8wY4M7qFNJMa0H
 a25Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797436792; x=1798041592;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Qy/UT9wWP5iwsqVWhmrxDBwuBH+65SnuA3qWtcNQOoA=;
 b=l9LoakAQjIjrEY3eKNscVHXLSxM8SEGLZiHJUmljcyqBNMzlH0Cr2KDUfizNnyKZET
 Wr4MhDfHGNTvkM/UZT///YlpjHTKdadN37e4lMvw2TfTKpPI36sTm/2CVokx2sIpMu7r
 Zx+GStM6XO4bxJTO4M/vBpFp1P/QoJafcgar1HsSRS8f2G/17m3HqXftGQyA4qMPFzjK
 PpyctS62mYjixjgG04VARPL9MOEyLmJLP3Ssn/wwnFkCtelhUj5nolg+CYKHLnnW0FDT
 2zHtbulgnOQ09BSkumzuUImi4zzzINd8gdjLeKCubkniEMoTScPVeqxT/QP0KKT/eBNK
 f2Mg==
X-Forwarded-Encrypted: i=1;
 AL+hErGaWmv/0QVIfN2a6F71zHrM4cbXjLu+/H0QWNai9sxoaqkmrDjL5+4RcJwMEkDBVXIZSkhI6wRSWR8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGz89U2kiEOyuhe9dOwaDgvq4kG+fEEXCtp8KZEoRzD7B6c64bf
 GAAC0ns8BUJqX2AVrRVdZSE8uRyCT8BHQvCOvBSMfO/zB8j4H6J5gGHw
X-Gm-Gg: AZFdTZdID2mwmz0w521oT6LfekEvTdkcKYeUwsBUGMJSBSXlibPQIHQlRkveKStPZ5e
 AYWqdAKDf7mnU98qMTKvOe3loSgwM26yFeNhseChYyu1Rs2kWVApW7LOL2GXtVCS+ERt2a8/XZN
 y9b7a70Tg8Y8dpGsvBdMAuMaT67CvRaM3meCrw3pyjItCLOufBpq3vuL4blNSButqM3a339Skk5
 Gq55R8ETXuO69H4g1Xsx8FyQ23t3c62+dPcEzyipdWhrZgo2QP4lDSxUJ4dWB83ueM9wl2VWodk
 qeY32sIkrtiaygISXLXHZEk/JO6N9M6EV93qETtyYOG6RkzIxAWUyCwxSus0aOyj9XEC7jobO/r
 uKz671cLryWMXEdRe5oT6HK5sEEvoDpw4dW3i1QI8j5rC/JnZX3QiKCWgpOEH6clAMs5hbzvPld
 Nuq+B0236yszng/pYC+VhPY5sdTJdi+Y/XnkyH+8IqJy8XrwWnW+fAt504tjbOjxYOsHAZJqtu9
 uvLSiEzrac63L73B4YATEiTiisr/AC3beRFfEjVvNdAaLWYvBFLqR+PohKHvOQ5JMvpOJDBXsf2
 fyujkcow/V7bUyO6YwG9+khBE1CnfXexfdTMsK002/yXQF0FZmumDYYaG0C26XkQj/h9ou865Ke
 pNPsWRP41xHRgYrH0V9ggGpy9qnYUkdk=
X-Received: by 2002:a05:6512:10d1:b0:5c3:aa1a:5200 with SMTP id
 2adb3069b0e04-5c54c02a6eemr1182206e87.30.1797436791313; 
 Wed, 16 Dec 2026 07:59:51 -0800 (PST)
Received: from xeon ([188.163.112.69]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c54043b238sm1289434e87.70.2026.12.16.07.59.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 07:59:50 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
 Mark Brown <broonie@kernel.org>, Daniel Thompson <danielt@kernel.org>,
 Jingoo Han <jingoohan1@gmail.com>, Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev,
 dri-devel@lists.freedesktop.org
Subject: [PATCH v9 2/4] backlight: aat2870: Derive brightness steps from max
 current
Date: Wed, 16 Dec 2026 17:59:29 +0200
Message-ID: <20261216155931.420378-3-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216155931.420378-1-clamor95@gmail.com>
References: <20261216155931.420378-1-clamor95@gmail.com>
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

The AAT2870 allows only 32 steps of brightness, with this amount defined
by the maximum supported current. Remove the need for max_brightness by
calculating the allowed number of steps from the maximum current.

Reviewed-by: Daniel Thompson (RISCstar) <danielt@kernel.org>
Reviewed-by: Griffin Kroah-Hartman <griffin@kroah.com>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/video/backlight/aat2870_bl.c | 38 ++++++++++------------------
 1 file changed, 13 insertions(+), 25 deletions(-)

diff --git a/drivers/video/backlight/aat2870_bl.c b/drivers/video/backlight/aat2870_bl.c
index 4fc2febd07b25..304f036414373 100644
--- a/drivers/video/backlight/aat2870_bl.c
+++ b/drivers/video/backlight/aat2870_bl.c
@@ -20,22 +20,9 @@ struct aat2870_bl_driver_data {
 	struct backlight_device *bd;
 
 	int channels;
-	int max_current;
 	int brightness; /* current brightness */
 };
 
-static inline int aat2870_brightness(struct backlight_device *bd,
-				     int brightness)
-{
-	struct aat2870_bl_driver_data *aat2870_bl = bl_get_data(bd);
-	int val;
-
-	val = brightness * (aat2870_bl->max_current - 1);
-	val /= bd->props.max_brightness;
-
-	return val;
-}
-
 static inline int aat2870_bl_enable(struct aat2870_bl_driver_data *aat2870_bl)
 {
 	struct aat2870_data *aat2870
@@ -69,10 +56,11 @@ static int aat2870_bl_update_status(struct backlight_device *bd)
 	dev_dbg(&bd->dev, "brightness=%d, power=%d, state=%d\n",
 		 bd->props.brightness, bd->props.power, bd->props.state);
 
-	ret = aat2870->write(aat2870, AAT2870_BLM,
-			     (u8)aat2870_brightness(bd, brightness));
-	if (ret < 0)
-		return ret;
+	if (brightness) {
+		ret = aat2870->write(aat2870, AAT2870_BLM, (u8)brightness - 1);
+		if (ret < 0)
+			return ret;
+	}
 
 	if (brightness == 0) {
 		ret = aat2870_bl_disable(aat2870_bl);
@@ -128,18 +116,18 @@ static int aat2870_bl_probe(struct platform_device *pdev)
 	else
 		aat2870_bl->channels = AAT2870_BL_CH_ALL;
 
-	if (pdata->max_current > 0)
-		aat2870_bl->max_current = pdata->max_current;
-	else
-		aat2870_bl->max_current = AAT2870_CURRENT_27_9;
-
 	memset(&props, 0, sizeof(struct backlight_properties));
 
 	props.type = BACKLIGHT_RAW;
-	if (pdata->max_brightness > 0)
-		props.max_brightness = pdata->max_brightness;
+
+	/*
+	 * The maximum number of brightness steps is determined by the max current.
+	 * The aat2870_current enum maps directly to the allowed brightness steps.
+	 */
+	if (pdata->max_current > 0)
+		props.max_brightness = pdata->max_current;
 	else
-		props.max_brightness = 255;
+		props.max_brightness = AAT2870_CURRENT_27_9;
 
 	aat2870_bl->brightness = 0;
 	props.power = BACKLIGHT_POWER_ON;
-- 
2.53.0

