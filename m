Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FCF6606A325
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OYgm6f/q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3373010F1D5;
	Mon, 30 Nov 2026 15:18:44 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8883710E2D0
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 12:47:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=jv
 FjoD6cgtieynY/fasLOalEkVr0Yte86vD9Bu9FMF0=; b=OYgm6f/q0WbfVlP/cn
 K0Ve6To1oZ6GiuhILORimjHvHVhGAL1jQDO8dEluMWtF9CfuD9JoIv5Bml/GU4nj
 QQz+JA1CRWgJwSUGSyZrD2MSNqz9Yceiu3F+h2gAZIF2k8T22rvYfm9qjDdmvnOG
 EBa4/89gcDsr9Yat+7nXwHDmY=
Received: from localhost.localdomain (unknown [])
 by gzsmtp5 (Coremail) with SMTP id QCgvCgDHaqIHcA1r290iJA--.9160S2;
 Mon, 30 Nov 2026 20:46:00 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: neil.armstrong@linaro.org
Cc: lumag@kernel.org, rfoss@kernel.org, Laurent.pinchart@ideasonboard.com,
 jernej.skrabec@gmail.com, luca.ceresoli@bootlin.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, hppiscas@163.com
Subject: [PATCH] drm/bridge: chrontel-ch7033: select REGMAP_I2C
Date: Mon, 30 Nov 2026 20:45:57 +0800
Message-ID: <20261130124557.74914-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: QCgvCgDHaqIHcA1r290iJA--.9160S2
X-Coremail-Antispam: 1Uf129KBjvJXoWruFyxWFW7uw1DKrWDXw1DZFb_yoW8JrWfpF
 s7Ka4Yyrn7tayYyF4UAF18WFyrAanrXFWSkr1DKwsI9as8ZF9rC34qvay3t34DArs7Grya
 q34kWryxJF4UAF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRm2NAUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gg8BWsNcAh3SQAA3-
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

chrontel-ch7033.c initializes an I2C regmap using
devm_regmap_init_i2c(), but DRM_CHRONTEL_CH7033 does not select
REGMAP_I2C. The driver can therefore be enabled without the required
register-transport implementation and fail to build.

Select REGMAP_I2C so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: e7f12054a1b9 ("drm/bridge: chrontel-ch7033: Add a new driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/gpu/drm/bridge/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/bridge/Kconfig b/drivers/gpu/drm/bridge/Kconfig
index c7da6b0..e009cc8 100644
--- a/drivers/gpu/drm/bridge/Kconfig
+++ b/drivers/gpu/drm/bridge/Kconfig
@@ -52,6 +52,7 @@ config DRM_CHRONTEL_CH7033
 	tristate "Chrontel CH7033 Video Encoder"
 	depends on OF
 	select DRM_KMS_HELPER
+	select REGMAP_I2C
 	help
 	  Enable support for the Chrontel CH7033 VGA/DVI/HDMI Encoder, as
 	  found in the Dell Wyse 3020 thin client.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

