Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE343606A332
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:13:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=n+KNC+Z9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E810C10F17B;
	Mon, 30 Nov 2026 15:13:24 +0000 (UTC)
Received: from proxy25212.mail.163.com (proxy25212.mail.163.com
 [103.129.252.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EEB6810E796
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 12:57:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=bg
 GmwDnDQRCCTEKmwGIFQODo2yqAodNgCQQAy1GL0ZU=; b=n+KNC+Z9TBj29l6MTd
 IuIwlnIJGgzFW9o5mErISSqeq1EDEXxD+9bzQ40sPIqy/kO/ULPaooi232h6+Cqs
 /iczH2Qcm/dkx/Rhuja8nvlgDBcnvVa1opEs1TPXF5/D71B+UwqRD8jsyhmAvZ3T
 Hay5BmlOfVxc7fHaJyLzGAAII=
Received: from localhost.localdomain (unknown [])
 by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id
 _____wDXf9FRcA1rPXTrMA--.6923S2; 
 Mon, 30 Nov 2026 20:47:14 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: neil.armstrong@linaro.org
Cc: lumag@kernel.org, rfoss@kernel.org, Laurent.pinchart@ideasonboard.com,
 jernej.skrabec@gmail.com, luca.ceresoli@bootlin.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, dianders@chromium.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 hppiscas@163.com
Subject: [PATCH] drm/bridge: parade-ps8640: select REGMAP_I2C
Date: Mon, 30 Nov 2026 20:47:11 +0800
Message-ID: <20261130124711.75164-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDXf9FRcA1rPXTrMA--.6923S2
X-Coremail-Antispam: 1Uf129KBjvJXoWruFyxWFW3XFyUtw17AF47Arb_yoW8Jr4fpw
 4IgFy5Cr1xJa15tw4jva4xXFy5A3Z2qFWfCr1kJwsY9ryDZF95C3savay3tryDJrn7Grya
 q34kGr97tF4jyrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRm2NAUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7RJOF2sNcFK2nwAA3L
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

parade-ps8640.c initializes an I2C regmap using
devm_regmap_init_i2c(), but DRM_PARADE_PS8640 does not select
REGMAP_I2C. The driver can therefore be enabled without the required
register-transport implementation and fail to build.

Select REGMAP_I2C so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 692d8db0a5ca ("drm/bridge: parade-ps8640: Use regmap APIs")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/gpu/drm/bridge/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/bridge/Kconfig b/drivers/gpu/drm/bridge/Kconfig
index c7da6b0..43f4e0c 100644
--- a/drivers/gpu/drm/bridge/Kconfig
+++ b/drivers/gpu/drm/bridge/Kconfig
@@ -291,6 +291,7 @@ config DRM_PARADE_PS8640
 	select DRM_KMS_HELPER
 	select DRM_MIPI_DSI
 	select DRM_PANEL_BRIDGE
+	select REGMAP_I2C
 	help
 	  Choose this option if you have PS8640 for display
 	  The PS8640 is a high-performance and low-power

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

