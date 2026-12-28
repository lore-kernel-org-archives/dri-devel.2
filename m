Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A226606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 08:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cPJIdl5q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D197A10E612;
	Mon, 28 Dec 2026 08:25:44 +0000 (UTC)
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com
 [209.85.210.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 72C9710E104
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 08:17:01 +0000 (UTC)
Received: by mail-pf1-f180.google.com with SMTP id
 d2e1a72fcca58-8b2f59de176so3560105b3a.2
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 00:17:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798445821; x=1799050621; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:sender:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=587ahsgUWTMxU/K4B/GHxP8oUbOXdRxwr856pBTE65E=;
 b=cPJIdl5qn4JEP7FLjYia1L/oorssGpDgOyXxALtwrrxljqCQbgZ3d9bUZJvOzfbSCB
 O9E8M91qFX1rZh+iOQG+S8FCMF3ZQDKB87CTITM+eQLfE03L8eh3Wkoaoj2S95Se6wxv
 gbF2e5AKfpvhkdnoRoaeTM7OczaUYr1pjzdtvgPDfYyeNLU9TkwAdxX8fI2t8CZ7rIxc
 g0zM6qETkJLkuxravrcS5Sjy9Kn1IEg5qFyzRdZckUx03LGSXHWJlBs4iuzPuIiLLOJ4
 lDAqjr3OAbVhK3noRUY8wxDjhZOHp60Q2vKcmYqFXViTckEb2NC0IsseOpCCvTbUmAIJ
 2tUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798445821; x=1799050621;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=587ahsgUWTMxU/K4B/GHxP8oUbOXdRxwr856pBTE65E=;
 b=CSFQWi6uH+liYqVW4uVnUaYqjuNNjLQi3zMJQkHtWo8Thcg+syogFkkUOsUAMeg/1/
 aJWorrjqxkXD7I9JrG960YCTBwNPIgn+dgEP0eUGacCx8nzqTNexs5KNNbTLVOG02qgR
 vPKQMV9ug/u2D9KyRsbV6KXqrQfyd0Uz5QYAWQ5TQxILx8SoXJyuqNb5RKjPzvtoRaFx
 2vlNAvULPYbCBwufhKYmvMb2vFT2VzvavDFAHQgzgStcjz/7ymK9OlTuvTf6aGXa9n6P
 InRPLZt7Z7dC2I0gnW2oHTs3tRkPH0Hp8mcAvNRbMCsrS+yXtYJLDdIzXrukzfCZoFnZ
 x88g==
X-Forwarded-Encrypted: i=1;
 AL+hErHay1mwG2M7KoHhPCyR4POzq5MO+ySUUhlMsPsuQLLV2lWvTHazz5yZbpXGQEslutt2/a+rgRn0l18=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH2M3s5m6QgJV8b4LMAeB/b/34uUSr2uMpU60EIzaCG5JZQycoL
 wVioBDKvMzc1N0xsPGZ5h7bLmtSM5qqwrocXMfWq3tjP0ScwEBJHV7XM
X-Gm-Gg: AZFdTZeQxydapIVUrq1YITXY1HNkkkZLYC1TDX3JDsgMpUxbu8FYf7z1XbY2QoLrd51
 67NY5LHWA0jqWeiSa85sXQwPI9QXmU1L+erBtrNPH+LSfqEEJZC+i19P5GJ1+3NJ2XqHu7WdmCz
 ucxKIMkNbJAevO/xZwZQ5EmopvpldO6ca8hO+/N1uBxr13tmqL2uxr/LctQ3n5S0nu2rlO8FtSe
 6B9iQrge2hZCHDXUOB17KokphRQ6aesVxxOB4MOovJQ/TxYvdtSmIGzVhg8ZPXPJ1v8J04RZx7h
 32ZaXcrKTjclyX5rHYMDC0aK7a/oJRwABrHRrjg4dDeuAq0BxFDbjamDLiht97BrdDDpIDfG2Ja
 hw5nZzZP6LEHdh4ecBoq5kN3OUnrjKQnWGny+rQi8sNcVz9ERCrCHhwUxCQnfsWYuczi8UjvWOG
 Iiht3tDHi1/QQXKgkXgmosnLxSFy9rFZQgAVBZyVPqY2GiTvFNWtwUXkN0pO/eQ3X7CbmCI3A2P
 RDRpt/lzbujoWHf5ab8aE3mTJeSDvrJSU0NYzWL8Tpeoce984Ob4EdRVkkNMQWqxJz6tCXJBwaP
 FC4SDIO5lpYoX5NuJDJ3MOEK5i0RTlHr8T5J/dfgPO5byMCQ1raaHZQXviI6j6p024R4DweP2wz
 miYXjGjipt0QC/cWPTlJtGkQMIFOnBtREJag+U3wTEg06PxvMlehklr1v5Cd0XN5F5Mecr87ZPV
 xoywWG1mUt3a3yndkqPWkdAA==
X-Received: by 2002:a05:6a00:2190:b0:89e:37b0:d1bc with SMTP id
 d2e1a72fcca58-8f274e02541mr14747651b3a.28.1798445820861; 
 Mon, 28 Dec 2026 00:17:00 -0800 (PST)
Received: from james-kubuntu.localdomain
 (n58-110-95-24.mas4.nsw.optusnet.com.au. [58.110.95.24])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626d04dsm20096019b3a.37.2026.12.28.00.16.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 00:17:00 -0800 (PST)
From: James Poulos <supernitsuasnowpee@gmail.com>
To: deller@gmx.de
Cc: tzimmermann@suse.de, linux-fbdev@vger.kernel.org,
 linux-omap@vger.kernel.org, dri-devel@lists.freedesktop.org,
 James Poulos <supernitsuasnowpee@gmail.com>
Subject: [PATCH] fbdev: omapfb: Request memory regions for DISPC, DSS and VENC
Date: Mon, 28 Dec 2026 19:16:52 +1100
Message-ID: <20261228081652.222726-1-supernitsuasnowpee@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 28 Dec 2026 08:25:14 +0000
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
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DISPC, DSS and VENC drivers map their registers with devm_ioremap()
without requesting the memory regions first. The ranges are therefore
not marked as busy in /proc/iomem, and a conflicting driver that maps
the same registers is not detected.

Use devm_platform_ioremap_resource(), which requests the region before
mapping it. The mappings were already device-managed, so their lifetime
does not change. The component framework releases them on unbind, which
allows the regions to be requested again on a later bind.

The register ranges of these blocks do not overlap in the omap3, omap4,
omap5, dra7 and am437x device trees. The omapdrm driver already uses the
same helper for the same blocks.

Remove the DSSERR() messages, as the helper reports errors itself.

This addresses part of the "Request memory regions in all fbdev drivers"
item in Documentation/gpu/todo.rst.

The code and this changelog were generated with Claude Code (Claude Opus
5.6), which was prompted with the text of that TODO item. Compile-tested
only, on x86 with COMPILE_TEST. Not tested on OMAP hardware.

Signed-off-by: James Poulos <supernitsuasnowpee@gmail.com>
---
 drivers/video/fbdev/omap2/omapfb/dss/dispc.c | 16 +++-------------
 drivers/video/fbdev/omap2/omapfb/dss/dss.c   | 16 +++-------------
 drivers/video/fbdev/omap2/omapfb/dss/venc.c  | 16 +++-------------
 3 files changed, 9 insertions(+), 39 deletions(-)

diff --git a/drivers/video/fbdev/omap2/omapfb/dss/dispc.c b/drivers/video/fbdev/omap2/omapfb/dss/dispc.c
index cbe3cc545131..3c2c0c3423f3 100644
--- a/drivers/video/fbdev/omap2/omapfb/dss/dispc.c
+++ b/drivers/video/fbdev/omap2/omapfb/dss/dispc.c
@@ -3902,7 +3902,6 @@ static int dispc_bind(struct device *dev, struct device *master, void *data)
 	struct platform_device *pdev = to_platform_device(dev);
 	u32 rev;
 	int r = 0;
-	struct resource *dispc_mem;
 	struct device_node *np = pdev->dev.of_node;
 
 	dispc.pdev = pdev;
@@ -3913,18 +3912,9 @@ static int dispc_bind(struct device *dev, struct device *master, void *data)
 	if (!dispc.feat)
 		return -ENODEV;
 
-	dispc_mem = platform_get_resource(dispc.pdev, IORESOURCE_MEM, 0);
-	if (!dispc_mem) {
-		DSSERR("can't get IORESOURCE_MEM DISPC\n");
-		return -EINVAL;
-	}
-
-	dispc.base = devm_ioremap(&pdev->dev, dispc_mem->start,
-				  resource_size(dispc_mem));
-	if (!dispc.base) {
-		DSSERR("can't ioremap DISPC\n");
-		return -ENOMEM;
-	}
+	dispc.base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(dispc.base))
+		return PTR_ERR(dispc.base);
 
 	dispc.irq = platform_get_irq(dispc.pdev, 0);
 	if (dispc.irq < 0) {
diff --git a/drivers/video/fbdev/omap2/omapfb/dss/dss.c b/drivers/video/fbdev/omap2/omapfb/dss/dss.c
index 3624a7fbdca8..172298a3cff2 100644
--- a/drivers/video/fbdev/omap2/omapfb/dss/dss.c
+++ b/drivers/video/fbdev/omap2/omapfb/dss/dss.c
@@ -1066,7 +1066,6 @@ static int dss_video_pll_probe(struct platform_device *pdev)
 static int dss_bind(struct device *dev)
 {
 	struct platform_device *pdev = to_platform_device(dev);
-	struct resource *dss_mem;
 	u32 rev;
 	int r;
 
@@ -1076,18 +1075,9 @@ static int dss_bind(struct device *dev)
 	if (!dss.feat)
 		return -ENODEV;
 
-	dss_mem = platform_get_resource(dss.pdev, IORESOURCE_MEM, 0);
-	if (!dss_mem) {
-		DSSERR("can't get IORESOURCE_MEM DSS\n");
-		return -EINVAL;
-	}
-
-	dss.base = devm_ioremap(&pdev->dev, dss_mem->start,
-				resource_size(dss_mem));
-	if (!dss.base) {
-		DSSERR("can't ioremap DSS\n");
-		return -ENOMEM;
-	}
+	dss.base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(dss.base))
+		return PTR_ERR(dss.base);
 
 	r = dss_get_clocks();
 	if (r)
diff --git a/drivers/video/fbdev/omap2/omapfb/dss/venc.c b/drivers/video/fbdev/omap2/omapfb/dss/venc.c
index ed283029ad95..c9082689cd44 100644
--- a/drivers/video/fbdev/omap2/omapfb/dss/venc.c
+++ b/drivers/video/fbdev/omap2/omapfb/dss/venc.c
@@ -806,7 +806,6 @@ static int venc_bind(struct device *dev, struct device *master, void *data)
 {
 	struct platform_device *pdev = to_platform_device(dev);
 	u8 rev_id;
-	struct resource *venc_mem;
 	int r;
 
 	venc.pdev = pdev;
@@ -815,18 +814,9 @@ static int venc_bind(struct device *dev, struct device *master, void *data)
 
 	venc.wss_data = 0;
 
-	venc_mem = platform_get_resource(venc.pdev, IORESOURCE_MEM, 0);
-	if (!venc_mem) {
-		DSSERR("can't get IORESOURCE_MEM VENC\n");
-		return -EINVAL;
-	}
-
-	venc.base = devm_ioremap(&pdev->dev, venc_mem->start,
-				 resource_size(venc_mem));
-	if (!venc.base) {
-		DSSERR("can't ioremap VENC\n");
-		return -ENOMEM;
-	}
+	venc.base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(venc.base))
+		return PTR_ERR(venc.base);
 
 	r = venc_get_clocks(pdev);
 	if (r)
-- 
2.53.0

