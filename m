Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09016606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:34:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PWmhZ0/6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 57B1310F628;
	Mon, 14 Dec 2026 13:34:41 +0000 (UTC)
X-Greylist: delayed 311 seconds by postgrey-1.36 at gabe;
 Mon, 14 Dec 2026 13:34:34 UTC
Received: from proxy25214.mail.163.com (proxy25214.mail.163.com
 [103.129.252.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E56B510F628
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:34:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=W1
 mkk38MEP3WIwplCoe65K9rWekAXtFTdsXbSt3aybI=; b=PWmhZ0/6Ppc2VoufDf
 6CXalSLSLf+FnkB0TbaDsX3S0NlFhLa3jUmdzHHzIwcHEqz7GmRbBxSwKqFXeKdR
 LerZfhROQYRMH5DptI0JyWTXmO98sxmG3biMmZK8JFzMTH7UA9ITCUZOMUo8SDpo
 TS8HAd0bXSI14dcUpv93Robcg=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
 by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id
 _____wDXv7+z7h9rAmSWOA--.30893S2; 
 Mon, 14 Dec 2026 21:27:15 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>,
 Kyungmin Park <kyungmin.park@samsung.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] drm/exynos: mixer: do not free devm-allocated ctx in
 mixer_bind()
Date: Mon, 14 Dec 2026 21:27:15 +0800
Message-ID: <20261214132715.227905-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDXv7+z7h9rAmSWOA--.30893S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WrW3tw1DCr45Cw18Jr15XFb_yoW8AF13pr
 WxCFW5C3y0q3y0qFyjy3WIyFy3J3WxCFZ2g3s3C3s3ur1Yvr1Yyw1FkFy2v3W5Cr97Xr17
 AF4kJry3Aw15CF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jG38nUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RSL22sf7rQbQwAA3f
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In mixer_bind(), ctx->planes[] are registered with the DRM device via
exynos_plane_init() before exynos_drm_crtc_create() is called. When
exynos_drm_crtc_create() fails, mixer_bind() jumps to free_ctx and calls
devm_kfree(dev, ctx).

However, ctx is allocated in mixer_probe() and stored as driver data,
while ctx->planes[].base remain linked into drm_dev->mode_config.plane_list
until drm_mode_config_cleanup() runs during bind unwind, causing
use-after-free in drm_mode_config_cleanup().

Match sibling Exynos drivers (such as exynos_drm_vidi.c) by dropping the
devm_kfree(dev, ctx) error block and returning PTR_ERR(ctx->crtc) directly.

Compile-tested only on x86_64.

Fixes: 93bca243ec96 ("drm/exynos: remove struct exynos_drm_manager")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/gpu/drm/exynos/exynos_mixer.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_mixer.c b/drivers/gpu/drm/exynos/exynos_mixer.c
index 9b210ff7449f..7c59de2c887a 100644
--- a/drivers/gpu/drm/exynos/exynos_mixer.c
+++ b/drivers/gpu/drm/exynos/exynos_mixer.c
@@ -1201,15 +1201,10 @@ static int mixer_bind(struct device *dev, struct device *manager, void *data)
 			EXYNOS_DISPLAY_TYPE_HDMI, &mixer_crtc_ops, ctx);
 	if (IS_ERR(ctx->crtc)) {
 		mixer_ctx_remove(ctx);
-		ret = PTR_ERR(ctx->crtc);
-		goto free_ctx;
+		return PTR_ERR(ctx->crtc);
 	}
 
 	return 0;
-
-free_ctx:
-	devm_kfree(dev, ctx);
-	return ret;
 }
 
 static void mixer_unbind(struct device *dev, struct device *master, void *data)
-- 
2.43.0

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24

