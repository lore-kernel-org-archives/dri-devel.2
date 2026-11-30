Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF33C606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:13:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BvukanQX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9033F10F16F;
	Mon, 30 Nov 2026 15:13:08 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 38E7B10EFDB
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 13:05:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=NL
 AUSBn7u3ll/ZXknMk683esG2rIeeTEBdnVOi+Tmxk=; b=BvukanQXeoSrPEbNoq
 nk6zZxMVtkTW1HDNz0wf/vutvuP4jngbphfFK4aXf3Ld2YNPgC5oBthLjiWKtT/Y
 /ngSfdDU5yQrWKXbSDds/cYEGijwbPN4417XDI/VsZMZWoGPAx52tunIPuEtPdti
 bpV8nxLVFmEAkQyOAayz7xUNY=
Received: from localhost.localdomain (unknown [])
 by gzsmtp2 (Coremail) with SMTP id PSgvCgD3HyB9dA1roMAkIg--.35938S2;
 Mon, 30 Nov 2026 21:05:02 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: chunkuang.hu@kernel.org
Cc: p.zabel@pengutronix.de, airlied@gmail.com, simona@ffwll.ch,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 dri-devel@lists.freedesktop.org, linux-mediatek@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 hppiscas@163.com
Subject: [PATCH] drm/mediatek: dp: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:04:59 +0800
Message-ID: <20261130130459.78998-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PSgvCgD3HyB9dA1roMAkIg--.35938S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrKw4DJr13uF4xGF4kXrW5Jrb_yoW8Jr13pr
 Z7K34UAFWxJ3yYqF4UAFy8uFWrC3Z2gFW7Gr12qwsxWa45CFyakasYvay7KryUArs7Cry7
 t34kK347tFWUZrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRZ0eDUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7h5aI2sNdH46mwAA3E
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

mtk_dp.c initializes an MMIO regmap using devm_regmap_init_mmio(),
but DRM_MEDIATEK_DP does not select REGMAP_MMIO. The driver can
therefore be enabled without the required register-transport
implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: f70ac097a2cf ("drm/mediatek: Add MT8195 Embedded DisplayPort driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/gpu/drm/mediatek/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/mediatek/Kconfig b/drivers/gpu/drm/mediatek/Kconfig
index ad8c8b8..31f2aad 100644
--- a/drivers/gpu/drm/mediatek/Kconfig
+++ b/drivers/gpu/drm/mediatek/Kconfig
@@ -27,6 +27,7 @@ config DRM_MEDIATEK_DP
 	select DRM_DISPLAY_HELPER
 	select DRM_DISPLAY_DP_HELPER
 	select DRM_DISPLAY_DP_AUX_BUS
+	select REGMAP_MMIO
 	help
 	  DRM/KMS Display Port driver for MediaTek SoCs.
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

