Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A442606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LBDGjx8Y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F2D6710FBBF;
	Tue,  8 Dec 2026 15:43:33 +0000 (UTC)
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B0F0110E35E
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 15:49:16 +0000 (UTC)
Received: by mail-dl1-f41.google.com with SMTP id
 a92af1059eb24-1b5d5f9938cso2702740c88.1
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 07:49:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796572156; x=1797176956; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=QCScOkNxLLmxGdI6h0NYobSrkWfisE5mcF8BqMOZur8=;
 b=LBDGjx8YZXslrhbOLF6qYuNOGOHjiCsTJUs1x5ExXzcLY1ilHpc0+zH+pY+EGjesEs
 /DQvKrGMNr/R2d9XAb2OTQbcvbfNWFj/UMoU0ASYCHKH/8gpMNTbRUrWFgBqIr6e4RY5
 mSqRIvpG6j4YV9oHzFmMEkuY+ScqAqx61XPxr2HpFJJh8ZKije2bOlCmZ5JlCx/k658B
 eZqyIhwtPY5x99klWCxanAFyRxk2u06aYNphn8/kXhHDvwxqjH/rybpwEsSiEPmsTRUM
 /1z8NuemK66qU3Nzwlu8InBfWitNhB4Ukg8c0Iomvz2DJ1aDlk0uZQhMgddRIQV9TxLV
 +IKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796572156; x=1797176956;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QCScOkNxLLmxGdI6h0NYobSrkWfisE5mcF8BqMOZur8=;
 b=U8dwUjPU0qTwR3VozNIdh3jaApOxsCU2nmWbtWo/Mpf8HBNajOmU9djXwBwLBfRvcz
 A7/lelGPEGpeFQ9ODmmQnxyhZEU0FzVMkDBj09O+kfp6h1zthcMoLE9++d7EW1foAD0A
 0/u7guih1CFArFbIr+pWDWFfgaUq3TNadn1YcBBz9o1REILZLm3adbgViJYoK/H4gF9Y
 7C6F6KKgJGfdIFvvfRNoRAEbphDA29BVIWJXQAKxAKq1OdCL60cCPprpaaoZCo51pjSl
 ScSLoioMr9Aocs0C1aqkotNNvnh6V58YyiisAq8q+yMwFVL4Rc5ZOCdEeK7k4wvNxdDt
 sI0A==
X-Forwarded-Encrypted: i=1;
 AL+hErHw1vjhqP2U01UBA8diI7txKrR2C9cUEd4S0W2Ds0OPk3qsTcqTiuHa81GXJZwchWeKyukcG4PPOTI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/nP9+MNwX+ietIz877F/UHuBKv6/O6+qRbo5bt5w34ij/WyrNR
 fBBy3w4n2y1CDvnhiqzvP+t1n6k56QdP+uxM3qt1HYPTiY2vPj71mTue
X-Gm-Gg: AZFdTZehYTr3YCdOJEervGAbFA3KC7NPqGvrHISsySFhGfElq0uiiMNO0wtIkzC+M9G
 Pht2D8uhF9zrWYM7ND+DFPx5NuB3QQbsukwcVjoJHkfFJ52aShLyf/aElvIGUfQ6RGUeduWPX9u
 G3j59garKv5JQ12YcN6ITgtyJc5ZBmzDrYd3VoRqKCkGDHG7zg3y7JDVVeDpVcDUkll6GeKTSrX
 OC9QTDrRU4Ht+kLP59S74Yt1X9OzYnYFGh6ZCo0wzlFDu2xwigThQ9n8//vXGsyBqpUI9LB0l65
 3UK7ZtvxI5gR/SltQqLuV7Kbega7/Yw8KDDHYoOGTOEcBVzIeNpMyNEaAfzGscCCBQH3ih/ILJ2
 FJuwNLJppYoPlXioB1HCAC3v4L12k62Cs4Tnep9fLZkDlXF9ryGMLFouC+Z32jKqiblaYnwOpx8
 7sRCB4RT87MOgAwqjhvH10LcWUTozFuZYWJM4f4O/1iLOAT6qYAPe07zyuOuXVdM2RZTAscLcHB
 sq6D9mCu8v5ILpCPTa45fxka3o0KNpbAC57eg4R9FENnxMLze8jjN8w0afHorLldRsEGTP7WiSY
 Fc5a2Z/8fxXlrQp+2oEkqU7iIr3TK5Bc9xdkzDQeQOupQmBBYxKbxw==
X-Received: by 2002:a05:701a:c9dd:10b0:1af:16c4:d06b with SMTP id
 a92af1059eb24-1b5d71035b9mr7310937c88.10.1796572155876; 
 Sun, 06 Dec 2026 07:49:15 -0800 (PST)
Received: from localhost.localdomain ([106.213.86.251])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d6487115sm25674480c88.15.2026.12.06.07.49.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 07:49:15 -0800 (PST)
From: himanshu bakshi <himanshu.bakshi478@gmail.com>
To: andy@kernel.org,
	gregkh@linuxfoundation.org
Cc: dennylin0707@gmail.com, cenzhang@linux.microsoft.com,
 dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 linux-staging@lists.linux.dev,
 Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Subject: [PATCH] staging: fbtft: remove macro trailing semicolon
Date: Sun,  6 Dec 2026 21:18:59 +0530
Message-ID: <20261206154859.87489-1-himanshu.bakshi478@gmail.com>
X-Mailer: git-send-email 2.56.1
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

From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>

Remove trailing semicolons from macros and address checkpatch warning.

Signed-off-by: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
---
Testing:
- Compile tested only
---
 drivers/staging/fbtft/fbtft.h | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/staging/fbtft/fbtft.h b/drivers/staging/fbtft/fbtft.h
index 40a7567df1eb..dceadf052d64 100644
--- a/drivers/staging/fbtft/fbtft.h
+++ b/drivers/staging/fbtft/fbtft.h
@@ -277,7 +277,7 @@ static const struct of_device_id dt_ids[] = {					\
 	{ .compatible = _compatible },						\
 	{},									\
 };										\
-MODULE_DEVICE_TABLE(of, dt_ids);
+MODULE_DEVICE_TABLE(of, dt_ids)
 
 #define FBTFT_SPI_DRIVER(_name, _compatible, _display, _spi_ids)		\
 										\
@@ -301,7 +301,7 @@ static struct spi_driver fbtft_driver_spi_driver = {				\
 	.id_table = _spi_ids,							\
 	.probe = fbtft_driver_probe_spi,					\
 	.remove = fbtft_driver_remove_spi,					\
-};
+}
 
 #define FBTFT_REGISTER_DRIVER(_name, _compatible, _display)                \
 									   \
@@ -317,9 +317,9 @@ static void fbtft_driver_remove_pdev(struct platform_device *pdev)	   \
 	fbtft_remove_common(&pdev->dev, info);                             \
 }                                                                          \
 									   \
-FBTFT_DT_TABLE(_compatible)						   \
+FBTFT_DT_TABLE(_compatible);						   \
 									   \
-FBTFT_SPI_DRIVER(_name, _compatible, _display, NULL)			   \
+FBTFT_SPI_DRIVER(_name, _compatible, _display, NULL);			   \
 									   \
 static struct platform_driver fbtft_driver_platform_driver = {             \
 	.driver = {                                                        \
@@ -351,11 +351,11 @@ static void __exit fbtft_driver_module_exit(void)                          \
 }                                                                          \
 									   \
 module_init(fbtft_driver_module_init);                                     \
-module_exit(fbtft_driver_module_exit);
+module_exit(fbtft_driver_module_exit)
 
 #define FBTFT_REGISTER_SPI_DRIVER(_name, _comp_vend, _comp_dev, _display)	\
 										\
-FBTFT_DT_TABLE(_comp_vend "," _comp_dev)					\
+FBTFT_DT_TABLE(_comp_vend "," _comp_dev);					\
 										\
 static const struct spi_device_id spi_ids[] = {					\
 	{ .name = _comp_dev },							\
@@ -363,9 +363,9 @@ static const struct spi_device_id spi_ids[] = {					\
 };										\
 MODULE_DEVICE_TABLE(spi, spi_ids);						\
 										\
-FBTFT_SPI_DRIVER(_name, _comp_vend "," _comp_dev, _display, spi_ids)		\
+FBTFT_SPI_DRIVER(_name, _comp_vend "," _comp_dev, _display, spi_ids);		\
 										\
-module_spi_driver(fbtft_driver_spi_driver);
+module_spi_driver(fbtft_driver_spi_driver)
 
 /* Debug macros */
 
-- 
2.56.1

