Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0AE1606A325
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=yvJEnHkg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 55B4110F177;
	Mon, 30 Nov 2026 15:13:13 +0000 (UTC)
Received: from out162-62-58-211.mail.qq.com (out162-62-58-211.mail.qq.com
 [162.62.58.211])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 75B6210E23A
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 14:23:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1795962235; bh=zoEV54r8Ku0fYGcMCemC7/5pMRyLYpk5R8ISxU1xZIY=;
 h=From:Date:Subject:To:Cc;
 b=yvJEnHkgM3qOvZ8LZoH8nKEC2I9W7MJUV8ZOpbR4ZAUwSE/oK0b10utCLlw2wN+re
 TUvjI6ViCt4DXwZX2QULqtpVqcfrngjcVegCof5UDgcC2Z0Xcxf/goi155nS+T/fK1
 BC7keFphh20Ts1cGdbmClKjhTBOFDFWLx/Ru4b6s=
Received: from [127.0.1.1] ([5.195.0.150])
 by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
 id 25D96625; Sun, 29 Nov 2026 22:09:29 +0800
X-QQ-mid: xmsmtpt1795962171t9iwvjuud
Message-ID: <tencent_FE8075BF4F9599F5D94535907EBA2C4E6708@qq.com>
X-QQ-XMAILINFO: NnYhxYSyuBnLFn5JMTgyEp3EbTn6T4Q+b4ag9n/7JCEUUEfOaZGcntnIC1NJ8G
 xSZkllAWPIAHFRTrYIX47H3cncUNPUqZAaicM0D6xqV/0HOz9PE1Tsr7456y2dyjsB1EiLBqU6h5
 xzhSjhiDRJPw/oWg/RPLDtBVIgRp922u3bRI/Ev4ymBwrBAt5JkL9gWi+ZIDbeqaEQ0hfkbnqsc+
 dg7a8kYz3I0ZgeFgKAVlLvx4PDGK50lzvzZ59VW87xKtm0A5YfMAfJ4OwDCoIWLFtVZfb6mbMf0+
 JlqGXdnYJ9kP7bid7OlUfLdcXtjw/nKOkIUbbM+QZ4Zl/8itEXR/kYXeF6jzmeTVMiRyJL3M8lwo
 QXBhvJmMn3WW1yq7XSi1AzCWf+LEhpAtjSiDujo+1mCcpVT183U8t4Kd2HJjI/8Rw83yr0vvhLAi
 /3xmzaEKQV+cyGijZ08pfoBjQU7YPHs0rhJ4O1XNvFCyOUKWanNuqJaTBSRC7i+52FuPRKHgAZBU
 1jhpCXD4OloYawn+g4BLTknVGc5zhqvm7Ce0fb5FGXiitx3yteoPoCFUAarGFIg9woRF7R+Kf6Cr
 +pcEvOy72IPqJ5JLlsb6mI2dRLeMdxel3tyIAD03PJMReilr94BLN94EoUH1gI2A8OSfLirUuX5K
 9O5cBnnqe68eeYZn8sZR3ct6cURlQI8IO02WmukxkLRQYGgNMj72lNW+ajUU5q1xVLQEXDbVQCzD
 Xsh6z5yfbf5bkeLyuKnOZ/vHkVl2P4GP7R/agOOHT9jOkzJo/51VFSeCYBd3KvQOenacuR5m4NOn
 avRNBnesUH3/pMr4OfGC//fDzOlpwYvZo8BDzob1SjsTCj9CokuNmaSDsheztXsgmK06AGzwAo2S
 aapzlY3e0p5XodXwyPo6ZGZ1WBcnNG15/C6HdT8NGyS3PmuPIg4TiKnVlnLHj/Hi+KQ4MF1BF92e
 EAQ3LIkz2pShauwIFY9K4Z33vuGSSf9syeG38tgSbH1mxDKPuw7d5puv2toofZX9MYrNIPkoXfT7
 bMzTh4ln/9ZPfXM3iHDqleNlrHWo35Ls6aZXOnP+oui/5jW+CzrmlFzN6DS+zFXPo3pomYmg==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Jiawen Liu <1298662399@qq.com>
Date: Sun, 29 Nov 2026 16:58:00 +0400
Subject: [PATCH 1/2] drm/sun4i: frontend: handle runtime resume failures
To: Chen-Yu Tsai <wens@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>
Cc: dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-OQ-MSGID: <fe6c5928c90337afceaa.1.20261129142251759663@1298662399.qq.com>
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sun4i_frontend_runtime_resume() ignores failures from all three clock
enables. It can then touch the frontend registers and report a successful
resume without establishing the clocks required by the hardware. A reset
failure also returns without releasing clocks enabled during that resume.

Check each clock enable in order, unwind only the clocks already enabled,
and use the same unwind path for reset failure.

Fixes: dd0421f47505 ("drm/sun4i: Add a driver for the display frontend")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/gpu/drm/sun4i/sun4i_frontend.c | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/sun4i/sun4i_frontend.c b/drivers/gpu/drm/sun4i/sun4i_frontend.c
index 7dc0a09bb3c54..13cad3a498b36 100644
--- a/drivers/gpu/drm/sun4i/sun4i_frontend.c
+++ b/drivers/gpu/drm/sun4i/sun4i_frontend.c
@@ -647,14 +647,22 @@ static int sun4i_frontend_runtime_resume(struct device *dev)
 
 	clk_set_rate(frontend->mod_clk, 300000000);
 
-	clk_prepare_enable(frontend->bus_clk);
-	clk_prepare_enable(frontend->mod_clk);
-	clk_prepare_enable(frontend->ram_clk);
+	ret = clk_prepare_enable(frontend->bus_clk);
+	if (ret)
+		return ret;
+
+	ret = clk_prepare_enable(frontend->mod_clk);
+	if (ret)
+		goto err_bus;
+
+	ret = clk_prepare_enable(frontend->ram_clk);
+	if (ret)
+		goto err_mod;
 
 	ret = reset_control_reset(frontend->reset);
 	if (ret) {
 		dev_err(dev, "Couldn't reset our device\n");
-		return ret;
+		goto err_ram;
 	}
 
 	regmap_update_bits(frontend->regs, SUN4I_FRONTEND_EN_REG,
@@ -664,6 +672,14 @@ static int sun4i_frontend_runtime_resume(struct device *dev)
 	sun4i_frontend_scaler_init(frontend);
 
 	return 0;
+
+err_ram:
+	clk_disable_unprepare(frontend->ram_clk);
+err_mod:
+	clk_disable_unprepare(frontend->mod_clk);
+err_bus:
+	clk_disable_unprepare(frontend->bus_clk);
+	return ret;
 }
 
 static int sun4i_frontend_runtime_suspend(struct device *dev)
-- 
2.34.1

