Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30C0A606A330
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 06:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NdWQjNdu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B81510E173;
	Fri,  4 Dec 2026 06:06:38 +0000 (UTC)
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com
 [209.85.167.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1689110E5A8
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 06:06:32 +0000 (UTC)
Received: by mail-lf1-f44.google.com with SMTP id
 2adb3069b0e04-5c3683264fcso350642e87.2
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 22:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796364390; x=1796969190; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lX4a0Ka8ixKkPEy+ySSNBY0xRQ2Dwb5GC2sClh81gUM=;
 b=NdWQjNduZMic/iZxqRLUHo3RE6iOpILnY07kSc76SjkztKmDoBARv2a8lEoVarG9Cs
 zJEcKDQhaH9zRrMjNpAnk7k2Hzowq3m73vyJ284X9ajixFJIhzJoN4Nkq+GbOLVUTcO1
 cIdMiogOqHpffyDfA61Rzqae/CMvgjGIw+EbQFOYtQkM9b+gu1AFwpVamAfR/UA58Zld
 OscKJ9GQ6lq3O+dIDBYeI+L1aE/xYg0w4TPQlw8Qi0OKsiPVCGC/aPu7fXAw+HTx+Chq
 d+ntKT2Jhjg6dExnEIiDI+1luNZoQhNbyzVJ5XFmPIfnfuZWC2fC3WjJsMZZTEi2q1gr
 B11Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796364390; x=1796969190;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=lX4a0Ka8ixKkPEy+ySSNBY0xRQ2Dwb5GC2sClh81gUM=;
 b=rHKVNrSn0gAbZii/sYJmOx4iLdLmulwsMqsHhvd5cCfjYc1AYyo9bDSoQPK+UR7pr5
 MuowLM2E1j8QhOvmjKKl3z7fdwn6gWLMNy37Ojckmh3gKX/bPv++SPJiY6UHIzoxR1Xx
 hRvNYqs4xwlHjRseQcrBtO3ojK3Mt6fqTgpnL7FWlz3v4ygFL8mTb9BKE0xUDV4N19zH
 3kCzgrIs1bgWjSc0eMf6UvAuar0F3yMb/iXMdXo7MyEknUK4kMJ14MtgvwqjfGdTGr+h
 jKd1+KqhRjyWUc/UQyGGK696lOyiF8UKxGYm7LctPiS/BF3sh7QYPJlfFF6zKmUrPEvn
 vm0w==
X-Forwarded-Encrypted: i=1;
 AL+hErF5UZKBrXImBu1wA47glb72rRsXqzJEvDi3Ue1xmfixjt4jJFfoxzY0UYShXeeiCRoZQH+B0JzbVZw=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+yBHysleIGORT/mr9QnzammD1TFPCr6l+/NG9Ada9nsW8KyW3Y
 2I0/Kz5R4qz367veN987nsspxLfAxDvRiTSvnMcHLxT3KSN4GKpXW4wX
X-Gm-Gg: AZFdTZeD4fbdyyESRGhO7fzb0DtBvMALDCUJKb+W3fW30x078C5HmmHUrFCMeQXNfvJ
 bwsyoSNuPiyOoKWznW0US2RukimYkFc+KfOwFMDjU8OHd/4wnwCYHxIKIGLQ5tTqtG9hRH3kHJz
 8PQAiFjYPY6Z1+P9bQp/2PeCe50U/sDLLSpN8Flq8XHQ/XatP5lQOAB632K9btTZJY7k239Wu6Y
 HqtyVULIF3rrhuy4uX0HHV0Cll2GySS3VXvHZi0R0olmK65pBYpUPDGQFLP01ZgBo3ylrD9vJy7
 kBlFxMEvCNmamZE5qq8tx508oxirAlS4UGDl/asAcl8SKBctyvdYHIz4BDSMxdDxT97Cex7D/Pe
 gqkIc9F/CV+4kK5V41TdP3dgyWghp8KdVa5qRp0YukFSj0hlLrgwr/QQJhIUOeOmtAo1tI2ZZ+/
 0HpvJ/521Qes+xa8r9RE7MyEq5U6p5PKbDb5yhgye5I2MaRVeJhqIDOiOviFS2CIDvIr4P2iCOu
 sOhCTcsJSZqvloV9AHDUMbJWb80nkvvaiqOmSzI6/Jhh9B90rvBF/sHw6QssVKzlPIxdHyvxu92
 82WhMbn0fCNSxirKn+e80EEVF4aUM4tkkuqNBrYwRSi31+r0F6lu6npr/RMPFEH4S0K1lf+JtAx
 uAMtrgXmJTQ==
X-Received: by 2002:a05:6512:3f05:b0:5c1:49fa:a741 with SMTP id
 2adb3069b0e04-5c3861f4118mr167260e87.51.1796364390158; 
 Thu, 03 Dec 2026 22:06:30 -0800 (PST)
Received: from xeon ([188.163.112.54]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c384aa35a4sm340857e87.69.2026.12.03.22.06.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 22:06:28 -0800 (PST)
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
Subject: [PATCH v8 2/4] backlight: aat2870: Derive brightness steps from max
 current
Date: Fri,  4 Dec 2026 08:06:03 +0200
Message-ID: <20261204060605.20688-3-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204060605.20688-1-clamor95@gmail.com>
References: <20261204060605.20688-1-clamor95@gmail.com>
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
 drivers/video/backlight/aat2870_bl.c | 35 +++++++++-------------------
 1 file changed, 11 insertions(+), 24 deletions(-)

diff --git a/drivers/video/backlight/aat2870_bl.c b/drivers/video/backlight/aat2870_bl.c
index 5af36d3784f11..ea955b55bca18 100644
--- a/drivers/video/backlight/aat2870_bl.c
+++ b/drivers/video/backlight/aat2870_bl.c
@@ -20,22 +20,9 @@ struct aat2870_bl_driver_data {
 	struct backlight_device *bd;
 
 	int channels;
-	int max_current;
 	int brightness; /* current brightness */
 };
 
-static inline int aat2870_brightness(struct aat2870_bl_driver_data *aat2870_bl,
-				     int brightness)
-{
-	struct backlight_device *bd = aat2870_bl->bd;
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
-			     (u8)aat2870_brightness(aat2870_bl, brightness));
-	if (ret < 0)
-		return ret;
+	if (brightness) {
+		ret = aat2870->write(aat2870, AAT2870_BLM, (u8)brightness - 1);
+		if (ret < 0)
+			return ret;
+	}
 
 	if (brightness == 0) {
 		ret = aat2870_bl_disable(aat2870_bl);
@@ -143,15 +131,14 @@ static int aat2870_bl_probe(struct platform_device *pdev)
 	else
 		aat2870_bl->channels = AAT2870_BL_CH_ALL;
 
+	/*
+	 * The maximum number of brightness steps is determined by the max current.
+	 * The aat2870_current enum maps directly to the allowed brightness steps.
+	 */
 	if (pdata->max_current > 0)
-		aat2870_bl->max_current = pdata->max_current;
-	else
-		aat2870_bl->max_current = AAT2870_CURRENT_27_9;
-
-	if (pdata->max_brightness > 0)
-		bd->props.max_brightness = pdata->max_brightness;
+		bd->props.max_brightness = pdata->max_current;
 	else
-		bd->props.max_brightness = 255;
+		bd->props.max_brightness = AAT2870_CURRENT_27_9;
 
 	aat2870_bl->brightness = 0;
 	bd->props.power = BACKLIGHT_POWER_ON;
-- 
2.53.0

