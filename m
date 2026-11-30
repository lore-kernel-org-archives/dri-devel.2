Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17481606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eFcGYBy8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8740810F187;
	Mon, 30 Nov 2026 15:15:25 +0000 (UTC)
X-Greylist: delayed 344 seconds by postgrey-1.36 at gabe;
 Mon, 30 Nov 2026 12:56:56 UTC
Received: from mail-proxy25229.mail.163.com (mail-proxy25229.mail.163.com
 [103.129.252.29])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9EBA810E796
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 12:56:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=H1
 DsWpBqBzWvyI9p9wbJqeb/FMPe0dswf/6vv7wXNsY=; b=eFcGYBy8MvYzBdtM7A
 nKs/R41/AXDBsI5RPA4k/DSzhlAHFzicwwYI9XwAAyKYJg/fxiPkoADaklm9kO2r
 4/+HZuoQt9cAmufiXKDvKDJhyQMspd7Ou6uis0vCDVKXOLq6Sf7qLMBLRQ4Y7wGi
 l9pPIFzUMnhtDIBfkgVYIp4Hc=
Received: from localhost.localdomain (unknown [])
 by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id
 _____wD3_0KicA1rjb5LLA--.2689S2; 
 Mon, 30 Nov 2026 20:48:35 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: neil.armstrong@linaro.org
Cc: lumag@kernel.org, rfoss@kernel.org, Laurent.pinchart@ideasonboard.com,
 jernej.skrabec@gmail.com, luca.ceresoli@bootlin.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, jagan@amarulasolutions.com,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 hppiscas@163.com
Subject: [PATCH] drm/bridge: ti-dlpc3433: select REGMAP_I2C
Date: Mon, 30 Nov 2026 20:48:32 +0800
Message-ID: <20261130124832.75426-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3_0KicA1rjb5LLA--.2689S2
X-Coremail-Antispam: 1Uf129KBjvJXoWruFyxWFW7uw1DKrWDXw1DZFb_yoW8Jr4xpF
 sFga47Ar1xXay5tF42yFyxGFyrCa4qqFWfAFn7JwsI93s5ZFyDC3sYvay3tryUJrs7Crya
 q3s7Gr1xAF4UArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRm2NAUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7QNiK2sNcKPDUQAA3A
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ti-dlpc3433.c initializes an I2C regmap using
devm_regmap_init_i2c(), but DRM_TI_DLPC3433 does not select
REGMAP_I2C. The driver can therefore be enabled without the required
register-transport implementation and fail to build.

Select REGMAP_I2C so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 6352cd451ddb ("drm: bridge: Add TI DLPC3433 DSI to DMD bridge")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/gpu/drm/bridge/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/bridge/Kconfig b/drivers/gpu/drm/bridge/Kconfig
index c7da6b0..c9bdc94 100644
--- a/drivers/gpu/drm/bridge/Kconfig
+++ b/drivers/gpu/drm/bridge/Kconfig
@@ -429,6 +429,7 @@ config DRM_TI_DLPC3433
 	depends on OF
 	select DRM_MIPI_DSI
 	select DRM_PANEL_BRIDGE
+	select REGMAP_I2C
 	help
 	  TI DLPC3433 is a MIPI DSI based display controller bridge
 	  for processing high resolution DMD based projectors.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

