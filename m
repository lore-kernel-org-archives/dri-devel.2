Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED091606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=C+mZbFMv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0A12E10F1B3;
	Mon, 30 Nov 2026 15:17:22 +0000 (UTC)
Received: from out203-205-221-155.mail.qq.com (out203-205-221-155.mail.qq.com
 [203.205.221.155])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B228A10E4E3
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 13:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1795959832; bh=GD1Tz9Scopje72YpEL1QUQn7q+fhVpT5yYRflfoVLKQ=;
 h=From:To:Cc:Subject:Date;
 b=C+mZbFMvWeQhE2KwgYPK8kuMvbvElN1TMq0GGC5k1H4VIBxLgExb+4fC5sq/7Tchz
 cSz3g7BccZxinYPddr0IPTiQS+8AUAQaoYBhaahH9MlYg/FmnV6Mh06zN+JJxyv+t5
 yhubaAS66XKUl+WUN4JDbYxSjTaNg7xkMtmZ0xQs=
Received: from ws006419.mbzu.ae ([5.195.0.150])
 by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
 id AEF1648D; Sun, 29 Nov 2026 21:43:47 +0800
X-QQ-mid: xmsmtpt1795959827t7uf8q7eq
Message-ID: <tencent_F4BEB14804925057C0890410EDF7B152AD05@qq.com>
X-QQ-XMAILINFO: N0fQvfW76Vv16oHbqOrtNMcNbWq6lycLd91CIcaMmWVgtwERqniDrKNYH1hBMR
 Bc+/GDDjmsjlsyTR780Jt6Nk9fm1lUDgnIPDjw8Zjp7nOvCCij+YaJmBKsAWRU+Db07e+fZCqXLf
 IC20bvQSLFDwLcsrrtTDVgKzSmvWXexqyrUqtq2uKC7tnAIkRrvEw66CuugJ2rst6vS+qEmgQDSM
 BDY12nuLNO0XZvflH6KiMj1g6rpctytb34Na5TItg4WhTmjrYbANJGAjrKfa2jV6EmUvAfHHchYV
 KucguHGPrIHimW2C88GRWB9G1OTzunoxpIaTCKmCxw6kS0IRi7xcmffy287ZAUKydRiNAWFnIEFu
 TVKKXmfjkMedxU8X0OQ4T5WhY4BGYTgKmycM+FZn/mm2KLAaQOeJn2xa/xFxQ9aZtjVjKdbLpGFF
 IrGhlsCXPHPQ064Os4rS3NxPcWxmbeu7bzjv7P3fxjKwaLLAbfZu86+oVsHNx2MNwaMNtDe1pSqV
 6fNyHHi4JYj1YnQwlfmG+gV4HNyJ3PwdpXJGsTOgQWH4e8wY3Z/rOL9S6dXQsm7qHjx4Il8VQzk5
 AJOV5AWCbe9clZJTMHV5DodL/CbSaBOlL9xOf48zm195kCHy1cED2uAhXmGST3Ur7uBNnxLq7+ld
 TV5aHDSnPYcbaXcAMChsMU01gwhgpcGfk/qysjky1mKF+zGC26PBBC9y1fUcP8h0Qqa21Y/fLvsE
 ytnvPE7QlLhhqKliwMVJfdb1crd+QpGi6DGF0x0DDQADa99wimnLZQkr9i/BhfmKhUj97cgrdTmK
 WMjf+Il/CTY0vI4fRuJHQWOT2zT6nVSIvyoA5qEkJhUfHM57g7/rh8GU8o0WLKGvAbduYR0CLSAN
 g0emW8XY770N2qJ/J5Jw5lXmHu05h18M9696cOResp5XTR/nXXZKtFu2xWZ9ULVEvqF036MRW5+Z
 Mpv7xsm+qGRSe7kDbstoan+Yl6aIdfwnkfalpOD396ghzEiLtUEfYVoykRLka0vkyCVjf8y6UgDx
 RkjZFaKs3QSAZhp/RVy+NiSoLky1vcJ89nEMqW6d1vR0BKdBXkVfOxoXb+AJY=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Jiawen Liu <1298662399@qq.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] drm/bridge: dw-mipi-dsi2: fail probe when runtime PM setup
 fails
Date: Sun, 29 Nov 2026 17:43:46 +0400
X-OQ-MSGID: <20261129134346.1516325-1-1298662399@qq.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

devm_pm_runtime_enable() can fail after it has already rolled runtime PM
back to the disabled state. __dw_mipi_dsi2_probe() ignored that error and
could publish a MIPI DSI host whose mode-setting path then issues
pm_runtime_get_sync() calls against a runtime-PM-disabled device.

Propagate the setup error before registering the host.
Leave runtime PM cleanup to devres if host registration then fails, so
runtime PM is not disabled twice.

Fixes: 0d6d86253fef ("drm/bridge/synopsys: Add MIPI DSI2 host controller bridge")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/gpu/drm/bridge/synopsys/dw-mipi-dsi2.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-mipi-dsi2.c b/drivers/gpu/drm/bridge/synopsys/dw-mipi-dsi2.c
index eb7d5713bd285..6ac2ed9378580 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-mipi-dsi2.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-mipi-dsi2.c
@@ -973,14 +973,16 @@ __dw_mipi_dsi2_probe(struct platform_device *pdev,
 		clk_disable_unprepare(dsi2->pclk);
 	}
 
-	devm_pm_runtime_enable(dev);
+	ret = devm_pm_runtime_enable(dev);
+	if (ret)
+		return dev_err_ptr_probe(dev, ret,
+					 "Failed to enable runtime PM\n");
 
 	dsi2->dsi_host.ops = &dw_mipi_dsi2_host_ops;
 	dsi2->dsi_host.dev = dev;
 	ret = mipi_dsi_host_register(&dsi2->dsi_host);
 	if (ret) {
 		dev_err(dev, "Failed to register MIPI host: %d\n", ret);
-		pm_runtime_disable(dev);
 		return ERR_PTR(ret);
 	}
 
-- 
2.34.1

