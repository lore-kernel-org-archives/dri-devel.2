Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD55606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q/gWVwdm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6476A10FBE1;
	Tue,  8 Dec 2026 15:43:49 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4490A113227
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 00:51:37 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso13895445e9.1
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 16:51:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796431896; x=1797036696; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9NxOPNTQIxvE2eMRd+LDzm7B5Kw7jG3bmhQ0dLcXWV8=;
 b=q/gWVwdm7oX359xrbIvL3xB4SB5N8efg/kwxM8S6WcNP+nG6LTS3v51i4g2tlaQuCI
 jyQ9qVFnGLaNyxiKsbKv6oq4RRwSEoPZ9gdDvm/F3mSw+/qCb8m/3KGjpd/Hy77zmQFS
 L4ebK4trE6ZMrUeklHOJFXFC4TDtWxBVmj28smr4vc+EDJ/+mrYaPDIAjyw4WDki+wns
 +8+MIZO9PfFnHBZztLEC39B4nYNh/u86IVzxrtpEyppTuxZs36C2cVR679mTyXsaVbpG
 5d+YWYFaBOAuCpdQLocj+IaGm9cPsTRf8pZGxtM0rWWwpWUiV39Xd6l3M8aCubhICMa0
 2Gcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796431896; x=1797036696;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9NxOPNTQIxvE2eMRd+LDzm7B5Kw7jG3bmhQ0dLcXWV8=;
 b=g3Ez6wNiJnUnyyyhfFBGVSA9CGiE/yBHe/v4g5dldeqUBBw9YsZC/Bh5LDAoAF8f0F
 eHdUCyJnW1+BN9Qs6w0oANkONlw/6bRFtt50PVRtcSW1I8thXD/P7GUcP4aaq+FOUULK
 NQQj96qDjYpsNK3dMbjTdYzHBGM/TLUDQSfamPQbtuJRAJzEPepmGuTENoSAM0aoi9DJ
 FW3GAz5grt6B0VV4Y5iopAm2e96zHom/IIk5E95Xv3HssfM6FUcKz3iD58o6Wenz9hKs
 UjGZkfPf3hLCh1A03qV2NLszdCGrM8eozRwl1uPvyT3RVk1FjzS8Z2gIMC06zxWVaq+P
 Xq9w==
X-Forwarded-Encrypted: i=1;
 AL+hErGfDuEAHUuNFSGDs2UmFQv8Ib2HCEjYXoAce8HGY51ym3zQ9apSavmoHIW9v5JYpjDJyDGreus82PE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z++4uRHiH9j98PSyePHZ5msmkSN19sgmM7XEhuM2jSGnQUuSy6T
 HWeMh2+h7ZudGUTWYKnasN+SWGk9++7Nq63er0sEDOKtKnFwBNI1zexJ
X-Gm-Gg: AZFdTZeygcZBJkSoRjdQ7jTpKXDK/I8wkj3d3npFaE7TDa23XjuQ7Pl1f8NSom1//Kd
 hIx87x7l/Pza/jWk2peOBMkxD6vaTc7H3qX90wWc/nUeVDnrCvUIpAYflmomzKnSCn52lPdQQZW
 3kN3C74fdHaTZUFRc8RO15q+/M7CzVQt3vkuEZWE345OKhmsE4T6wqW5R1WTSnVU0/X3PyL/j1T
 rNEwuRnQ27PPweNkNRWbVCeAlMcLCVmofDmTw57WS2C7P9Cu5Un/SuBkNmvKOHoKA5fv6zmYXVv
 RYxPRhmvCpjT5zIun0Z0nwpnSCy7xiDa9NcjY1fhRWVdlCY1zR47aFB/m3hK6hpJwapchugN+KY
 hUOFP1QiupwBX7SLxOgxHbz1QrBrRe8ad9dwu5xQaIhrBQHgEtXHmEiw+zDCZdSB7Neq/XtiJHp
 Kykr3Z9y+eKEFvnxzY7uzqXrDIFm/ckKgAB1wfV2VhsPNL82DY2wGRWJtyA3kckiThbdrFDg3xY
 agndjhe5XKwCQT2bTn2C/5kenEvlgujgSxOnPCtIEHdwEOZC5lcTSiTDUS+1qj+vlmWzJImV/WW
 MdBF84vgaUXr9SYQ4FRdrQXKlyTjnBJiDnKGE0pjGg9fvjX1X9fDC4rEy5QTQ1Kxt6Kq9KgVNFt
 IectCZzbzexVg/x711KIiXQmQyqW7nH57n1N6is92Av7xW1mUm3DaPS302bwVy7nMhXgA6gH+sn
 CO3iI=
X-Received: by 2002:a05:600c:1da2:b0:4bb:8701:a2df with SMTP id
 5b1f17b1804b1-4bbeb895a79mr69866565e9.17.1796431895485; 
 Fri, 04 Dec 2026 16:51:35 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::100a])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8d7csm8901839f8f.41.2026.12.04.16.51.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 16:51:34 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com
Cc: pavel@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 deller@gmx.de, griffin@kroah.com, junjie.cao@linux.dev,
 mitltlatltl@gmail.com, andreas@kemnade.info,
 dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org,
 devicetree@vger.kernel.org, linux-fbdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Luka Panio <lukapanio@gmail.com>
Subject: [PATCH v2 3/6] backlight: aw99706: Enable the chip before reading its
 ID
Date: Sat,  5 Dec 2026 01:51:15 +0100
Message-ID: <20261205005118.884885-4-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205005118.884885-1-lukapanio@gmail.com>
References: <20261205005118.884885-1-lukapanio@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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

The chip ID is read before the HWEN GPIO is requested, so the check only
passes if the chip was already enabled, e.g. by the bootloader. Request
and assert HWEN first, and de-assert it again if probe fails afterwards
so the chip is not left powered.

Fixes: 147b38a5ad06 ("backlight: aw99706: Add support for Awinic AW99706 backlight")
Signed-off-by: Luka Panio <lukapanio@gmail.com>
---
 drivers/video/backlight/aw99706.c | 33 ++++++++++++++++++++-----------
 1 file changed, 22 insertions(+), 11 deletions(-)

diff --git a/drivers/video/backlight/aw99706.c b/drivers/video/backlight/aw99706.c
index 43f82c83f91a..c6b0d0122ad6 100644
--- a/drivers/video/backlight/aw99706.c
+++ b/drivers/video/backlight/aw99706.c
@@ -389,11 +389,6 @@ static int aw99706_probe(struct i2c_client *client)
 		return dev_err_probe(dev, PTR_ERR(aw->regmap),
 				     "Failed to init regmap\n");
 
-	ret = aw99706_chip_id_read(aw);
-	if (ret != AW99706_ID)
-		return dev_err_probe(dev, -ENODEV,
-				     "Unknown chip id 0x%02x\n", ret);
-
 	aw99706_dt_parse(aw, &props);
 
 	aw->hwen_gpio = devm_gpiod_get(aw->dev, "enable", GPIOD_OUT_LOW);
@@ -401,23 +396,39 @@ static int aw99706_probe(struct i2c_client *client)
 		return dev_err_probe(dev, PTR_ERR(aw->hwen_gpio),
 				     "Failed to get enable gpio\n");
 
+	gpiod_set_value_cansleep(aw->hwen_gpio, 1);
+
+	ret = aw99706_chip_id_read(aw);
+	if (ret != AW99706_ID) {
+		ret = dev_err_probe(dev, -ENODEV, "Unknown chip id 0x%02x\n",
+				    ret);
+		goto err_power_off;
+	}
+
 	ret = aw99706_hw_init(aw);
-	if (ret < 0)
-		return dev_err_probe(dev, ret,
-				     "Failed to initialize the chip\n");
+	if (ret < 0) {
+		dev_err_probe(dev, ret, "Failed to initialize the chip\n");
+		goto err_power_off;
+	}
 
 	props.type = BACKLIGHT_RAW;
 	props.scale = BACKLIGHT_SCALE_LINEAR;
 
 	bl_dev = devm_backlight_device_register(dev, "aw99706-backlight", dev,
 						aw, &aw99706_bl_ops, &props);
-	if (IS_ERR(bl_dev))
-		return dev_err_probe(dev, PTR_ERR(bl_dev),
-				     "Failed to register backlight!\n");
+	if (IS_ERR(bl_dev)) {
+		ret = dev_err_probe(dev, PTR_ERR(bl_dev),
+				    "Failed to register backlight!\n");
+		goto err_power_off;
+	}
 
 	aw->bl_dev = bl_dev;
 
 	return 0;
+
+err_power_off:
+	gpiod_set_value_cansleep(aw->hwen_gpio, 0);
+	return ret;
 }
 
 static void aw99706_remove(struct i2c_client *client)
-- 
2.55.0

