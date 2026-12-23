Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68251606A31F
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dgMsjlWF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F8D810ECE0;
	Fri, 25 Dec 2026 09:33:19 +0000 (UTC)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com
 [209.85.221.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5ED5E89EFF
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:13:01 +0000 (UTC)
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4f1416dd8a2so353511f8f.3
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 04:13:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798027980; x=1798632780; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=XTL5ssr4ajGKjSVwtjUM1mdT5CIFrCA3GhZrR/Cvreo=;
 b=dgMsjlWFfo8dG4ia4qLiidXnlj4+F/gnlfOTBjyku6SEzXKqCzld2CNRE8WFPo7url
 w8Vi8DjsHYkcB0rzV9YFN+4tyJnp4rlu/uCcWlWIfvDPFY9bf0neqIDqnAlmr9usLIoV
 8Zcaf0Itvp7ZK6iSYOti4eyzMTuJ0Gqpu8DWkOWRGz6XKMXYNV7IBLp7UJJfNDK0SOef
 esih5pUogmLNE58JicLCV89HVUAr0NUarBrk6rEO1GYnjqAFKEPkPpDedamvviV83J8r
 EHXlbWl3IzZSn5kTOSf3bzH40oIy3b3+SE2ZzIYLvP6xYdt6U0ts/iTaVL5ariYxUKy+
 A/Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798027980; x=1798632780;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XTL5ssr4ajGKjSVwtjUM1mdT5CIFrCA3GhZrR/Cvreo=;
 b=YGDveA58ud9LMzt5gd+Z8X/TXAfPBmTXCtF6hSrNF9KAvGA+eNxj5kIXfU76yFCknS
 6ZYPRwyQDHozZ3ExQoeqMuqL415Fl588K/NkDtGpUPiCccEizyBBTUedtoFtfjFyHN9M
 zK0cFOCYKeVajGudiIzhe+k6rxWq9Alc/+WEyxj5GbG3qs3rbelYfooMGWw5D92f+4JM
 6Ht60Trky9q+F8e+21FSRtPlgx/naNjBM6W+dblX5t9rwRIO/QMf9iCqy9X45tvayvcs
 i2lXqP6i3cCnFaKARfmUMiWTQxl+ssmbQfPCmC454mDfrzL4sD7TbPBideEMdmGLRXqr
 o4Mg==
X-Forwarded-Encrypted: i=1;
 AL+hErHH/rasWPWHubL0Hk2IzFb6FOzLzVnZOyzciyLOnI/WA2C8GIMo1OemHNfp1T0Pe07b37TUO1J4K5c=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFBYUa727I0eZLAngl2sBlbs4n/u7KAw5WMd1FtSblShOqlx+1A
 oii7Pas9M6uw8Yk2F90++yDx1AkUiE5raBghw55/6EHQPebMWR8oLUkV
X-Gm-Gg: AZFdTZcu17jU9L8h4YYSpyawCWeQjMBXm+KiqkOJz6o1nV5XHvYWBWaKg7R9JflRd7p
 rUYoskwZ7VcmmU5VjLcu2IjGx7IPqEk8HmEZF413AibBazNAYdhN+M7j719Rt3SYXvRZbZw8brd
 tMeJP4tRhXqfaqgw72LqFgO5hrm9g7f+m0uGK6c6wSqBw16Qtl/9duqVPJzL9mXsMJ5dIOGihWV
 G0jhFXFjypXwYzLaTkZe6gzac94xycBEx1hh9fOOWOk9xnk1/izRxh88kQpzjZptGBB+5ELEnMy
 Nk3VpEmSlxGBmDQnuBhFYzcRssWTms46DAnDMeM5/1KUymU9Q5pZ8vpDlwEGD84g6DXOd4h/74z
 G7cL8+b+D7D7rrO3paCThNX93i0Jlk/SLLld0dYKv0GhfMfOlJC4kIxFyYUWVD80LBDlWFb1leN
 3tlWlhKahhDBRKHGnKv0TGrH2ABKDbXb9E/3pMQdqhGtQGWpLod//4BwGcP9rzRTP+QrOlYybWT
 TuPSmAU94xNv1Ac2B0icIW33iNbwgtgf6GP88X/V5Gasq0O96MbLk51XfKL4+r6uwDsaxwkrgyN
 fmkuXbn9W1G5TyhKRvsEMCDOG+eN1l/nVhn9V58195kNuNxuDOqlLvriEkiWjJPXhyV2bZK5Vb6
 z3KlwLzceDvMt9K2CgkH39813h26ePeTjMXU3vWilbmxXX6EcLKJm7A==
X-Received: by 2002:a05:6000:26ca:b0:4ef:a2fa:44ec with SMTP id
 ffacd0b85a97d-4f00e0e0c94mr10075548f8f.39.1798027979514; 
 Wed, 23 Dec 2026 04:12:59 -0800 (PST)
Received: from lorenzcoder.home (217-149-162-234.nat.highway.telekom.at.
 [217.149.162.234]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef56b43259sm29102994f8f.30.2026.12.23.04.12.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 04:12:59 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: Helge Deller <deller@gmx.de>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Lorenz Barta <lorenz.b.barta@gmail.com>
Subject: [PATCH] fbdev: sh_mobile_lcdcfb: request and release MMIO region
Date: Wed, 23 Dec 2026 13:12:54 +0100
Message-ID: <20261223121254.99896-1-lorenz.b.barta@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:33:16 +0000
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

sh_mobile_lcdc_probe() maps the controller's register region with
ioremap() but never calls request_mem_region() beforehand, so nothing
prevents another driver from mapping the same physical memory range
at the same time. sh_mobile_lcdc_remove() correspondingly calls
iounmap() without a matching release_mem_region().

Add the missing request_mem_region()/release_mem_region() pair around
the existing ioremap()/iounmap() calls, following the pattern used by
other platform-device framebuffer drivers in this subsystem.

Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
---
 drivers/video/fbdev/sh_mobile_lcdcfb.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/video/fbdev/sh_mobile_lcdcfb.c b/drivers/video/fbdev/sh_mobile_lcdcfb.c
index a8ef7c5993..bca308a3a6 100644
--- a/drivers/video/fbdev/sh_mobile_lcdcfb.c
+++ b/drivers/video/fbdev/sh_mobile_lcdcfb.c
@@ -2300,9 +2300,12 @@ static void sh_mobile_lcdc_remove(struct platform_device *pdev)
 		clk_put(priv->dot_clk);
 	}
 
-	if (priv->base)
+	if (priv->base) {
+		struct resource *res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
 		iounmap(priv->base);
-
+		if (res)
+			release_mem_region(res->start, resource_size(res));
+	}
 	if (priv->irq)
 		free_irq(priv->irq, priv);
 	kfree(priv);
@@ -2586,7 +2589,11 @@ static int sh_mobile_lcdc_probe(struct platform_device *pdev)
 	/* for dual channel LCDC (MAIN + SUB) force shared format setting */
 	if (num_channels == 2)
 		priv->forced_fourcc = pdata->ch[0].fourcc;
-
+	if (!request_mem_region(res->start, resource_size(res), dev_name(&pdev->dev))) {
+		dev_err(&pdev->dev, "unable to request mem region\n");
+		error = -EBUSY;
+		goto err1;
+	}
 	priv->base = ioremap(res->start, resource_size(res));
 	if (!priv->base) {
 		error = -ENOMEM;
-- 
2.53.0

