Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 665A1606A686
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:32:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=grhCM2nC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D223B10F403;
	Mon,  7 Dec 2026 15:32:35 +0000 (UTC)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com
 [209.85.221.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B2E0A10F403
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 15:32:29 +0000 (UTC)
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-498f5fa5103so2271955f8f.2
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 07:32:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796657547; x=1797262347;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ImfR0VeldCAyf4ElwnKhD/PwWHL5+/10Rx5oRaCq0g4=;
 b=grhCM2nC/cy3vSi1uoQCaEVccXw+9CIbRrnt+GMa45zPUE3uIu2A517fdJpK0T5+dV
 8Qo2/AVCghWw3SATHoO4kDkoEdaPtlneyzdb0APVK1/gT+FKCOHlhtY5EHww8xPStQM/
 iMlfJ0q8kigaTY5zVZZWE28JtMVsJvHLjkeus=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796657547; x=1797262347;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ImfR0VeldCAyf4ElwnKhD/PwWHL5+/10Rx5oRaCq0g4=;
 b=HHOQbej2pZaFzGE93SZ5ij6d50bZlru3hIuTRDJOI++iiAWTInLZQm3Xn9sntrdTV5
 Da+rwQbnHkxd9Nfzjau1F3jxcYE2DdF/9KNL9x31jfEeP49x0wKDCkc66Pna8sKz3FNa
 2R8Ml5AfGINU68U6zaRrn3QHMw5hTufQQOJnE8Kdq3KA6He2tWXf52V9PDr0+gJM03VF
 hib5gud8a2JYRqVGk8qSUjSdBuTusu5gtQAeh6CK6732xycYOuHXatElFbx1ko6GG9tl
 eraVxoz/siSSKm61aCkQPzJ5VFa8fbzW70vOqAIGDjAVt8xEUuDrVO7dzx1IxXPy+iHR
 Z5VQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHa7pTcicRSEKSpKQG1X1Zprm2VpVZ2WWJDs19/CYzo5kz/95S6vhk8L2CMghr0oDDzkTT1vRDSWKI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8npngUTEQ7bogJ/orwZDYUjncEq+jxNb8myTW4zr9x4NKUyJ5t
 7Xdwc8oRnJbHyGGEGVdbZLPRJfB+vHwrQkY4nIRt/r8JIk2aIrapuliBXbjjqZTEvrU=
X-Gm-Gg: AZFdTZd1WvdOkGktujhhFb6RAIMeP0vbHv1nQqy00TLonhV04f3T4Ls73yx9uyQSVxA
 SyjrJUGgj2e4eJeRc0HHX09sIiXotGX+eXPDFZzeAuDvFiqRFobVhBWI254vYVvcfIambHgJ0SZ
 wCmSckQqOe0R+EtPComlFByViB+hPKtNFDLMgCXrUhvMA0sShMkZBO+0PAE6PvXQQY1PPYcNNU7
 kifhSEW8AOkL/R0F4P+tXGYbke5/mY4uSDIo7L9V7bEz0tX8ZSk2kpvt9DqJpkfpX370iQN8UD1
 TFb6p4yMs0fJE8BP/iLNgJTrvS5kMdb/XVCJ/18uyneYY5WVMoYPax3ETRSF7uLjKQjmPTtpDL8
 PCF9WCbOeGp6f3nlzBxVBTAghuPQ00o8nBcQsBbT79UzRRih7yKIZGcw8g/QKq9SQxq+waj+Pxc
 RT4Gj+Q84oDyS9OxMCQHumQp+1r5pUmYrBnfoOGs34fVNWt/gFIov+0rfrVxJ7EsMei1pebFUmB
 vXiGRZxON8EH69+s23P1n4OPXlvgqwzaTqwibBT2XmrAe4P5xgkjAXA2KfKBqZ3EYap75kvUOZZ
 rX1na6cevRX35/cXNaOjX/ww5xmu46fh8fGtRXcQfTjzNXAbjP/nPyo11OJhm9QAJHvHKmi1HOe
 g/JgclrhGrLZ5DdP5M4lquL6FeT+iO5z1gyBW7a4DtAFqV01APBGW9tIWnBH5gnpXTsqabwq7Bt
 MZVYmbu8CpRIExE84IKjVkeARGcw==
X-Received: by 2002:a05:600c:670e:b0:4bb:c507:3d74 with SMTP id
 5b1f17b1804b1-4bbeb8fd385mr205298995e9.30.1796657547243; 
 Mon, 07 Dec 2026 07:32:27 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ace7csm22898006f8f.14.2026.12.07.07.32.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 07:32:26 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Yannick Fertre <yannick.fertre@foss.st.com>,
 Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>,
 Philippe Cornu <philippe.cornu@foss.st.com>
Cc: linux-amarula@amarulasolutions.com, michael@amarulasolutions.com,
 linux-kernel@vger.kernel.org,
 Gabriel Fernandez <gabriel.fernandez@foss.st.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 David Airlie <airlied@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org,
 linux-stm32@st-md-mailman.stormreply.com
Subject: [RFC PATCH] drm/stm: ltdc: disable the LTDC left enabled by the
 bootloader
Date: Mon,  7 Dec 2026 16:32:13 +0100
Message-ID: <20261207153223.1582744-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Removing the firmware framebuffer releases the LTDC clocks. If the
bootloader left the LTDC enabled, they are gated while it is still
fetching the framebuffer, which may hang the system, as seen on the
Engicam MicroGEA-STM32MP257D-RMM.

Disable the LTDC before removing the firmware framebuffer and give
it time to stop, as gating the clocks right after disabling it is
not safe either.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---
Tested on the Engicam MicroGEA-STM32MP257D-RMM with the display left
on by U-Boot. Without the patch the board hung in 4 of about 780 cold
boots, with the patch in none of 639.

I do not know why gating the clocks of a running LTDC hangs this
board, hence the RFC. The ST downstream tree keeps the LTDC clocks
enabled across the removal of the firmware framebuffer instead. Would
you rather have that approach in mainline?

 drivers/gpu/drm/stm/drv.c  |  4 +++
 drivers/gpu/drm/stm/ltdc.c | 62 ++++++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/stm/ltdc.h |  3 ++
 3 files changed, 69 insertions(+)

diff --git a/drivers/gpu/drm/stm/drv.c b/drivers/gpu/drm/stm/drv.c
index 0967b9b3451d..97a65e978a9b 100644
--- a/drivers/gpu/drm/stm/drv.c
+++ b/drivers/gpu/drm/stm/drv.c
@@ -190,6 +190,10 @@ static int stm_drm_platform_probe(struct platform_device *pdev)
 
 	DRM_DEBUG("%s\n", __func__);
 
+	ret = ltdc_stop(pdev);
+	if (ret)
+		return ret;
+
 	ret = aperture_remove_all_conflicting_devices(drv_driver.name);
 	if (ret)
 		return ret;
diff --git a/drivers/gpu/drm/stm/ltdc.c b/drivers/gpu/drm/stm/ltdc.c
index 5311e0b3e8dc..c6b1c59a7c5e 100644
--- a/drivers/gpu/drm/stm/ltdc.c
+++ b/drivers/gpu/drm/stm/ltdc.c
@@ -12,6 +12,7 @@
 #include <linux/component.h>
 #include <linux/delay.h>
 #include <linux/interrupt.h>
+#include <linux/io.h>
 #include <linux/media-bus-format.h>
 #include <linux/module.h>
 #include <linux/of.h>
@@ -1921,6 +1922,67 @@ int ltdc_resume(struct drm_device *ddev)
 	return ret;
 }
 
+/*
+ * The clocks of an LTDC left enabled by the bootloader must not be gated while
+ * it is fetching the framebuffer, so disable it before they are released.
+ */
+int ltdc_stop(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct clk *pixel_clk, *bus_clk;
+	struct resource *res;
+	void __iomem *regs;
+	int ret;
+	u32 gcr;
+
+	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
+	if (!res)
+		return -EINVAL;
+
+	pixel_clk = clk_get(dev, "lcd");
+	if (IS_ERR(pixel_clk))
+		return PTR_ERR(pixel_clk);
+
+	bus_clk = clk_get_optional(dev, "bus");
+	if (IS_ERR(bus_clk)) {
+		ret = PTR_ERR(bus_clk);
+		goto put_pixel_clk;
+	}
+
+	ret = clk_prepare_enable(pixel_clk);
+	if (ret)
+		goto put_bus_clk;
+
+	ret = clk_prepare_enable(bus_clk);
+	if (ret)
+		goto disable_pixel_clk;
+
+	regs = ioremap(res->start, resource_size(res));
+	if (!regs) {
+		ret = -ENOMEM;
+		goto disable_bus_clk;
+	}
+
+	gcr = readl(regs + LTDC_GCR);
+	if (gcr & GCR_LTDCEN) {
+		writel(gcr & ~GCR_LTDCEN, regs + LTDC_GCR);
+		/* Let the LTDC stop before its clocks can be gated */
+		usleep_range(5000, 6000);
+	}
+
+	iounmap(regs);
+disable_bus_clk:
+	clk_disable_unprepare(bus_clk);
+disable_pixel_clk:
+	clk_disable_unprepare(pixel_clk);
+put_bus_clk:
+	clk_put(bus_clk);
+put_pixel_clk:
+	clk_put(pixel_clk);
+
+	return ret;
+}
+
 int ltdc_load(struct drm_device *ddev)
 {
 	struct platform_device *pdev = to_platform_device(ddev->dev);
diff --git a/drivers/gpu/drm/stm/ltdc.h b/drivers/gpu/drm/stm/ltdc.h
index 452352e645d7..d319fc054372 100644
--- a/drivers/gpu/drm/stm/ltdc.h
+++ b/drivers/gpu/drm/stm/ltdc.h
@@ -63,6 +63,9 @@ struct ltdc_device {
 	bool crc_active;
 };
 
+struct platform_device;
+
+int ltdc_stop(struct platform_device *pdev);
 int ltdc_load(struct drm_device *ddev);
 void ltdc_unload(struct drm_device *ddev);
 void ltdc_suspend(struct drm_device *ddev);
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
branch: drm-stm-ltdc-stop

-- 
2.43.0

