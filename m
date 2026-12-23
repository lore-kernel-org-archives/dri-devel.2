Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6CBA606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 20:53:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=msgebalr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 377A210E7D4;
	Wed, 23 Dec 2026 20:53:04 +0000 (UTC)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com
 [209.85.128.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A47E910E5B2
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 20:52:39 +0000 (UTC)
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bc2a925194so18531765e9.3
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:52:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798059158; x=1798663958; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4OmYNwUV3uSAuD0wDpDhF12hsv2yoVBE6Ay585c/Vik=;
 b=msgebalr7VejY3cH1+UsGtQuuYAp3nzMO2J1PrRGrw1PPiGb5y7zX2OuiIWbuk4Z8T
 CofNQh6xR7AHZOFNL5aRhOkTUSuzkoyQqS1rUOlU3yq2+GumJqLUFct6WuI8LGUMU3/R
 YUbWsyJOupY3XISII0N2XQ0kZkQ1U0NnJmT4A74lpcMSX5j6676tSD4cXTbfQ4REWA5q
 D6S43/QT9D6Gs5DXXE8FBgyi2Yb3I+t/We7kEbU15fv3eMatUjLMQYerQnnvgZS1gV0E
 ge0pNu+TgFa2US81QJ5m4Y0/NeFntqDyrbTTbCLFebR19wa/KIF9qF9RHxYtzyPnblWv
 GRNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798059158; x=1798663958;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=4OmYNwUV3uSAuD0wDpDhF12hsv2yoVBE6Ay585c/Vik=;
 b=pgcEidHPjfAxYa8jamEibJPMKDg6KKeTDOdXgAUAxDrCN0PyxlHzrgjSvUwpcvpfoL
 J9Mw6aOicGERoiMXluJ1LNLULWDyNgJC90ATW199CVTQVIDNGGXpO2Gcog//iUirnuae
 POWqimgx768ggxqYhP6Q84tpaXN0yOi/tbho+oTN+UKHMu9zXmaLCW7mOO3rbVxpn2JR
 OLKxxjO8IgHHh9TUkizExl4n7UfUEMQXZ+52dj9B3TeQ0n6doW8kHYVqgx66ppRZQg0K
 RjsyRibtilQhjNrkXmMlp6NV7tsLZME8rR/BCYfEy4mINuwJmEffD3Lq2lLiRuNRpdvb
 Nzcg==
X-Forwarded-Encrypted: i=1;
 AL+hErESA+Nhqrvmbr6bKSWGjZ76iL5k2Hj59Qb8/k9mfPiaKrV4E9hBL5/wJ95cbWCm87vb2K/X7mxa1es=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHv7X22mGAiSojNn811xGcahqoWGcK+rBrEXazoXdjstzIst8Ru
 Q89iCr0FcpOovD7xBlitKGPoaWbLHgrx42m91UJGzeVBIr0M2qxEXAiL
X-Gm-Gg: AZFdTZekp8W7tstBJhK5K2KFEo/yw+6qBJJjiv95s0zD7QB0COvAp2FKjKb/6LefzRX
 0/YbQFdTd9WMf3bRKyn7BrxAnkAjIag2ohotnzUn6kFNgz4WhZi2KwygdllLZ70KujOkbjB1yz1
 g25c4ZAL6MZtk2FcCUn7UubhfVeURVwujQVQgH8qFWbi4q4n1gPGBL6fxX4X8pBjmuzF/nEVVEO
 OwkuM2tySkODpP69U8dWWQARIOC/O5WO6/diOABfaG/iCT7YovhZALNO6fFPl6dy3D2O9DYUif8
 60X5l5KLy7jOxsksEMyV47IUAnYaAVjCFrNIvZy4N8Zl0Fy8qjP0p6k6icUO69zQu4pWj/76pVI
 7N9/3fAv4IDk2uX5Je1HilhsRvfRQn24lbskyaFLMtNJ4QOtuJzpD7QfQ87kW34iqXFnX/WaBIo
 /MIdMRFnigJonIC6x7CqyV4mYWCJ4YcovzDOsIwwrz7rLXmlwE6oY+Qf5z3uqiWTNXtqkUmAzlL
 iZGJxNnz/1Hx2OoXDGdd35LyKJane5bqwpAlU2uDyG0RoRfkIXqiq6ekgRmCWmvb9Wx+QrFqbiE
 7IBX08WK6ep12GJUQLqGoVVfgTtc3PiXm8P7Ru6x4ewCpUxt+Ec5n0LWdncy/MlqdnQipkZN
X-Received: by 2002:a05:600c:c83:b0:4bd:b4af:d1ff with SMTP id
 5b1f17b1804b1-4bdcf80d0d7mr122935755e9.0.1798059157816; 
 Wed, 23 Dec 2026 12:52:37 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef44748f1dsm30726620f8f.21.2026.12.23.12.52.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 12:52:37 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Thomas Zimmermann <tzimmermann@suse.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kamlesh Gurudasani <kamlesh.gurudasani@gmail.com>,
 David Lechner <david@lechnology.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>, stable@vger.kernel.org
Subject: [PATCH v2 1/3] drm/ili9486: Don't widen small pixel writes
Date: Wed, 23 Dec 2026 21:52:31 +0100
Message-ID: <20261223205233.1381910-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223205233.1381910-1-angelo.compagnucci@gmail.com>
References: <20261223201438.1149639-1-angelo.compagnucci@gmail.com>
 <20261223205233.1381910-1-angelo.compagnucci@gmail.com>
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

The Waveshare displays need 16 bits for each configuration byte, so
waveshare_command() widens the data of up to 32 bytes. It does this for
the pixel data too. When an update has 16 pixels or less, the display
gets twice as many bytes, with wrong colors.

Never widen the data of MIPI_DCS_WRITE_MEMORY_START.

Fixes: cdb702a65558 ("drm/tiny: add support for tft displays based on ilitek,ili9486")
Cc: stable@vger.kernel.org
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/gpu/drm/tiny/ili9486.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/tiny/ili9486.c b/drivers/gpu/drm/tiny/ili9486.c
index 755aac1f749bb..7167f164c32a5 100644
--- a/drivers/gpu/drm/tiny/ili9486.c
+++ b/drivers/gpu/drm/tiny/ili9486.c
@@ -84,7 +84,7 @@ static int waveshare_command(struct mipi_dbi *mipi, u8 *cmd, u8 *par,
 		goto free;
 
 	/* 8-bit configuration data, not 16-bit pixel data */
-	if (num <= 32) {
+	if (*cmd != MIPI_DCS_WRITE_MEMORY_START && num <= 32) {
 		for (i = 0; i < num; i++)
 			buf[i] = cpu_to_be16(par[i]);
 		num *= 2;
-- 
2.53.0

