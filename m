Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB32606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iGW99xIG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E90A010EA84;
	Sun, 27 Dec 2026 17:20:04 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A36A10E3EB
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 14:02:11 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bdbf05de88so33080355e9.2
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 06:02:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798380129; x=1798984929; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:subject:from:cc:to
 :content-language:user-agent:mime-version:date:message-id:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=L8NDOynLLhbMBUCTf3rNPBoOrDLEqD/ZLEL9qf/9pJQ=;
 b=iGW99xIG1ftFgHZx0IQEzV5bFpIyzuAwGO2tYJeF1RReS5001sYZJ9BQ0zek7YJMWj
 EKx4Ucj+LBl1DnL3RmMETGMBHyz45FS0/aMcSS1IZoCRW4dFp/zIfVoL7OyT96LouGyx
 cGkGvBBU0yF03fTNqAgW07xDX0mMgH2nos2iEyfI1QtGKHaU8pNfGHb6jS6zD1CTiRNc
 HWB/yZjOKgx+/cdDcopY2zOtZq8LdrDW8W0F8jwvApZ6vUkliqIxXZ65DOBTdL9ePbMb
 cGY5od1RxzOBXai7d4x+6YfHI0BCOFcxEhVeuGsD+sXW9HqlJY+y3Cgl/Tsw8r+/tq7v
 vMgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798380129; x=1798984929;
 h=content-transfer-encoding:content-type:subject:from:cc:to
 :content-language:user-agent:mime-version:date:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=L8NDOynLLhbMBUCTf3rNPBoOrDLEqD/ZLEL9qf/9pJQ=;
 b=JLDi056JVfRsvrJVbO5QFrGSXwf0yBJCMqopNc/janMkDIw8eZt9kkQk/9DraLGUEI
 A2Jr79Vg1RI1Er5VbS5F6+4Jjoov2X5PzcXNTdd3oy5318XrWeEDYNDvXZrRiXZZE2+i
 chpGo+jhbgYpfHXxUygDAvM4VT3pUDK+BewYeFSDRJXryA6j8IamjJ3/S9A+aSvRC70R
 7HyqfMYn6a0DtBCgdcB06hOlO/dIaDVUzGcxZXcOqVoM7w/alvpy2TQYpZiD7zpavvHe
 27iJRhTbsw6+pfilmey1yQJhEVLDk4uas6OclskOFzoqzMhOEZqL4Gj/va64hQB8jQCz
 054w==
X-Gm-Message-State: AB4q+uFiN7vn0okgX50LrphjAaqgiA0WnAXZCqXcwx4Y83Yh9OSGA9P+
 pAkL7uVFCMNlotHahfSZ3u7Pr26JAPJNn7zxm/aOgvvrlus+cSnxZJ3RmqDz0zzgcSCiwCTi
X-Gm-Gg: AZFdTZfpFg+zLscZkPhcuzJRLjJGmJAOiSEjvcXziiKiuUnq0GGcvt7IeVRKgE+UZA6
 bs+Ixolt7yXLPGrecwMADii3Widsj1f5Xv4gy42vVd+sGuokw75L1AnRVvuV+ReffZe+NMeCJ8b
 7H8wn6KPd4eWE3khYs2ho5cLX11GkuQAt2RqjbK0CJwkKHa2zxhSF87wV/MJ+3Gsk9OoX2/Ggkl
 piEViLFH2GV1i26s2I9xH/dQLgjo5FBasNRBwibsW2iVbmtLHEInn5Li5YUoA04xdUr21eUlEIe
 AI3shb1ds9NC3YmPEi65W5vDZOxwIfBSESazFzt9Cc9Y7nhwGtgzzMGhXwpW2C+67K4xAwKRje8
 5aGwZwW4BudJH4/jh87/NJzfPV7oBNIsglgiD+CckN4nm3VSdnSBjnTy4VBJ5nrn4AoH1pdRFPP
 Iw0TEtO+N7u5uJ/y0bTpDazmZkgqV4KaE5na4+eYtbgwfkqOkuCm+gstn2ZjIRzqgEiKRByIDI+
 RY/36U/bOlRUy8Me9YOX8VwOsRNI867ID78ijZaMNL+0dZQmoVcVVl65+1KF8zlW2KkXXsAW3Yv
 5EiVM9UNRsDvgNBHhtfZRjrw9HLNYSgjU7Nz0r9FqTaKxdlMmm7BzNcyD/9Z5QhUswzdRrg/VMT
 9wMmR4+pagu1Tw4IXjCj5
X-Received: by 2002:a05:600c:3111:b0:4bc:1dce:fa57 with SMTP id
 5b1f17b1804b1-4bdcf8c1317mr275632595e9.35.1798380129479; 
 Sun, 27 Dec 2026 06:02:09 -0800 (PST)
Received: from [192.168.1.119] (189-117-107-89.kamensktel.ru. [89.107.117.189])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5f32b42sm402038775e9.1.2026.12.27.06.02.06
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 27 Dec 2026 06:02:08 -0800 (PST)
Message-ID: <d2356544-c1b9-43ba-8d0f-8fd0304ffe40@gmail.com>
Date: Sun, 27 Dec 2026 19:02:06 +0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: ru
To: Andy Shevchenko <andy@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 linux-staging@lists.linux.dev
From: Nikita Rusakov <nrusakov079@gmail.com>
Subject: [PATCH] staging: fbtft: drop unused argument from FBTFT_SPI_DRIVER()
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:19:51 +0000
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The _compatible argument of the FBTFT_SPI_DRIVER() macro is never
referenced in its body, because the OF device ID table is defined
separately by FBTFT_DT_TABLE() in both callers.

Remove the unused parameter from the macro definition and its two
call sites (FBTFT_REGISTER_DRIVER() and FBTFT_REGISTER_SPI_DRIVER())
to simplify the interface and resolve the checkpatch.pl warning about
an unused macro argument.

Signed-off-by: Nikita Rusakov <nrusakov079@gmail.com>
---
 drivers/staging/fbtft/fbtft.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/fbtft/fbtft.h b/drivers/staging/fbtft/fbtft.h
index 9a9c68b703..7ad3d0299a 100644
--- a/drivers/staging/fbtft/fbtft.h
+++ b/drivers/staging/fbtft/fbtft.h
@@ -279,7 +279,7 @@ static const struct of_device_id dt_ids[] = {					\
 };										\
 MODULE_DEVICE_TABLE(of, dt_ids)
 
-#define FBTFT_SPI_DRIVER(_name, _compatible, _display, _spi_ids)		\
+#define FBTFT_SPI_DRIVER(_name, _display, _spi_ids)				\
 										\
 static int fbtft_driver_probe_spi(struct spi_device *spi)			\
 {										\
@@ -319,7 +319,7 @@ static void fbtft_driver_remove_pdev(struct platform_device *pdev)	   \
 									   \
 FBTFT_DT_TABLE(_compatible);						   \
 									   \
-FBTFT_SPI_DRIVER(_name, _compatible, _display, NULL);			   \
+FBTFT_SPI_DRIVER(_name, _display, NULL);				   \
 									   \
 static struct platform_driver fbtft_driver_platform_driver = {             \
 	.driver = {                                                        \
@@ -363,7 +363,7 @@ static const struct spi_device_id spi_ids[] = {					\
 };										\
 MODULE_DEVICE_TABLE(spi, spi_ids);						\
 										\
-FBTFT_SPI_DRIVER(_name, _comp_vend "," _comp_dev, _display, spi_ids);		\
+FBTFT_SPI_DRIVER(_name, _display, spi_ids);					\
 										\
 module_spi_driver(fbtft_driver_spi_driver)
 
-- 
2.39.2 (Apple Git-143)

