Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE555606A68A
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 08:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=VgEBqYWL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E3E310F313;
	Mon, 14 Dec 2026 08:29:07 +0000 (UTC)
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com
 [101.71.155.101])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F2C9B10E51D
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 08:29:00 +0000 (UTC)
Received: from AAStation.lan (unknown [58.206.232.49])
 by smtp.qiye.163.com (Hmail) with ESMTP id 70d3818ba;
 Mon, 14 Dec 2026 16:28:56 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Alexey Charkov <alchark@gmail.com>, Krzysztof Kozlowski <krzk@kernel.org>,
 Helge Deller <deller@gmx.de>, linux-fbdev@vger.kernel.org
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
 linux-arm-kernel@lists.infradead.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] fbdev: vt8500lcdfb: init waitqueue before requesting the IRQ
Date: Mon, 14 Dec 2026 16:28:56 +0800
Message-ID: <20261214082856.2496859-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa273ab50e303a1kunm8d6f18641901f4
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGBoeVhhOTU5CGB5OQkMdTlYeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
 NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
 b=VgEBqYWLpLTulG9jM2X7DaHWUGFHSmBczkvn1dnJIUW3oOjHPIIO5jLAbSPKMSGMONVVKacP6NYqWEa8o3OmyTEb3V+1E4xJMxpWWbN1jO9Hwxxk6rQ+XFxJ9wgnMr9Kp9ZtneowhkE2Lg8rhbcY55GSkAEZ6zEAueX5lUTZ1O0=;
 s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1; 
 bh=u0dL3RBnxVayc0f5pj7Tvvuvg+4z/FiqMq5RtvaBhkA=;
 h=date:mime-version:subject:message-id:from;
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

vt8500lcd_probe() requests the LCD interrupt with request_irq() before
init_waitqueue_head() initializes fbi->wait, and probe never masks or
clears the LCDC interrupt status, so an interrupt left pending by the
bootloader reaches vt8500lcd_handle_irq() while the wait queue is
still zeroed.  wake_up_interruptible() then treats head.next == NULL
as a list entry and crashes in hard IRQ context even when no task is
waiting.

Initialize the wait queue before the IRQ is requested; it is embedded
and has nothing to release, so the later error paths need no changes.

Fixes: d6ff7d0fe22c ("ARM: Add support for the display controllers in VT8500 and WM8505")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Compile-tested with the ARM cross toolchain (gcc 13,
vt8500_v6_v7_defconfig with fbdev enabled) in default and W=1
configurations; the patched object builds without warnings, and the
patch applies cleanly to v7.4-rc6 (292ac9b693fa).  Runtime testing on
VT8500 hardware was not possible.  checkpatch --strict is clean.

 drivers/video/fbdev/vt8500lcdfb.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/video/fbdev/vt8500lcdfb.c b/drivers/video/fbdev/vt8500lcdfb.c
index 85c7a99a7d64..d83f85504ef8 100644
--- a/drivers/video/fbdev/vt8500lcdfb.c
+++ b/drivers/video/fbdev/vt8500lcdfb.c
@@ -378,6 +378,8 @@ static int vt8500lcd_probe(struct platform_device *pdev)
 		goto failed_free_palette;
 	}
 
+	init_waitqueue_head(&fbi->wait);
+
 	ret = request_irq(irq, vt8500lcd_handle_irq, 0, "LCD", fbi);
 	if (ret) {
 		dev_err(&pdev->dev, "request_irq failed: %d\n", ret);
@@ -385,8 +387,6 @@ static int vt8500lcd_probe(struct platform_device *pdev)
 		goto failed_free_palette;
 	}
 
-	init_waitqueue_head(&fbi->wait);
-
 	if (fb_alloc_cmap(&fbi->fb.cmap, 256, 0) < 0) {
 		dev_err(&pdev->dev, "Failed to allocate color map\n");
 		ret = -ENOMEM;
-- 
2.43.0

