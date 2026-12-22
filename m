Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98435606A336
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 20:07:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EBcqappV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D96F410E609;
	Tue, 22 Dec 2026 20:06:57 +0000 (UTC)
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com
 [209.85.221.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 81BEF10E19B
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 20:06:45 +0000 (UTC)
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4ef905a69b2so700636f8f.1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 12:06:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797970004; x=1798574804;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=a0gxND4NbPNMVOq9peGmt33OYj4Z1C+2mA74UYaZrDw=;
 b=EBcqappVe0v8c6YQn9H+fScGGfVnRnWNNfVezhFrhYNzJkU2CqP7tSzb3LSYTDtH02
 GlxBWO68X9modSDOAvBoYp9c6WOag7fX2crR4hIhMxPNCrYHrHV0wSw+Xz77sB1Lzgse
 dQL0HJVo0FY+i9T8IaUm57B7HqXO7SeSr9EBv5AbAYv4kjijaEurAgNhBMpTWi0SzwsW
 kbHQ9+D1Dx/YWR2dW14WDrQq2pisp34txrMUDL48eU1SQUXD6/SNyu1Dus1h0m1ZgNxn
 Qxx0+0/ET8RI5/qlbBHlsM8Lewxv23jVaGt8zurrBw6tUanz4z91iOBj9KdocyJEjyTJ
 QRtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797970004; x=1798574804;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=a0gxND4NbPNMVOq9peGmt33OYj4Z1C+2mA74UYaZrDw=;
 b=F2g3+yi+9YuTgwpGhhyBRC+7zddpe/s9RKBK//y12C4p1JewRFOXNxz1ptB239lhgR
 B9KtHDAmFwO1qLJ1/xRM63z1Gk6ygSa3Pa9D1Jm+/esdP4KI/YrixVDUUGrD8Ky3q4Xg
 HzPiCIpPpn6lvkNQ3hFfCqK2Z6TpO3uNDF4faPcXGYvkt85nyEJB0a//XsbZ5jm3ZQur
 brqMrLXAHpeRUE/r6xdFU3RJd0ds1V+9WE8uXQpbY5msOjatkrAarZWRWn0euJP0ON00
 gfHQloiHX/tKJlSTua2ppIRHLtSZWhWhESmw5s5TmiqJrs9tGNPrtrboq5g439oFnW9i
 XofQ==
X-Gm-Message-State: AB4q+uEQg8jjd84FgmiR/mvFjqKgx1R9awxiiAYPmWSum28eRe8jQt0q
 9WRPTQx/XmlRdqiHfDGpr1HLxPUP1l7Ach2qrcy801/+YYbJcydcxOu4vUkz3vOnIYM=
X-Gm-Gg: AZFdTZcro5doJ3cCsQNXyzhyGTov4Dgt0fSRz7s0c0CR5zd8eKgz3LdYEvLzYODnRhX
 9UxTOJvbqQb4jLdFZajFIZl+9g4cSIp8kwICKJBIg7fL4CQE8JTP63Z+ccxHz6ZT3pWNXa+o41H
 q2H/AhHZ++A0hDRzK13vjSUIcEbDZbX45zUzDl42QZtOE4NfBCoaUBzlctSjZfkn0in9xZQOIK0
 v5TW4AVwSgXr0lo6qTQc2nSyXKshuLI7XS2iRv5OpClk3PetttHhHyYhqbCGcHbOaazwLjxDDQG
 6n7NsZtMeuQbbDLGaAPfUl0C4pK/4aT0D0FQTHoi6QN+h2y0sfCk+kpD9CBSXQciNlk4rE/nubD
 sctoJHdmTkB2PVhOF/rAKg0Myvpe5uYuT+M0CdPzljz4OAhB/Y42SkcVNB5Pp9I/rry3Rm1sdRG
 PxW1OO7yZyWBhpYa3/TSwWswZzvw5imu1P3R0T+0eE+899NLMfEOQVF5I0Sc6QD9TWG0zgL9CZa
 XRNEzIfeZU0JcMuLUGZyWuAeoLHYrw6B1/nZ0xCpzcEX1FIpMnTikhqf3d5CboIXcxtAvOioqvB
 zDhgoFmpgAGnjLza96Mkz+Q/xMFKbgJByqt0ktlUpqKoxAHWq3zOEkUsW+UjTnmEu2wHTPAADw=
 =
X-Received: by 2002:a05:6000:45ca:b0:4ef:d1ec:db47 with SMTP id
 ffacd0b85a97d-4effbcbfc25mr4477939f8f.13.1797970003894; 
 Tue, 22 Dec 2026 12:06:43 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efef94c775sm13005547f8f.31.2026.12.22.12.06.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:06:43 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Tue, 22 Dec 2026 21:04:50 +0100
Subject: [PATCH 6/8] drm/meson: serialize component unbind with shutdown
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-meson-flip-fixes-v1-6-888a015f0f3c@baylibre.com>
References: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
In-Reply-To: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Nicolas Belin <nbelin@baylibre.com>, Sam Ravnborg <sam@ravnborg.org>, 
 Artem Lapkin <art@khadas.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797969996; l=2479;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=QvEqtY3Sn+7CHwtzWSvGMCf706bmPZSKOGzUgKajNNc=;
 b=8WuB0sUawEffRu8Nlaj4CWBGv+jRrCxSbWK3UKEk9VTLW29DIpbHo3sY/4qtlI2qkRtRHXrxW
 grxwb6PQVX8DhcYIydi8rtA26RKfsv+nXzm2vtbs2C+nK4znvZRXLjz
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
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

Platform shutdown can read drvdata just before component unbind
drops the DRM device and releases priv. The modeset locks in
drm_atomic_helper_shutdown() cannot protect the earlier lookup.

Hold the same mutex across the lookup and shutdown, and clear
drvdata under that mutex before unbind drops the DRM device.
Set drvdata only after drm_dev_register() succeeds.

Fixes: fa0c16caf3d7 ("drm: meson_drv add shutdown function")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_drv.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index 910dc3b5be46..dbf5c75b5168 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -461,12 +461,11 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 
 	drm_kms_helper_poll_init(drm);
 
-	platform_set_drvdata(pdev, priv);
-
 	ret = drm_dev_register(drm, 0);
 	if (ret)
 		goto uninstall_irq;
 
+	platform_set_drvdata(pdev, priv);
 	drm_client_setup(drm, NULL);
 
 	return 0;
@@ -505,15 +504,21 @@ static int meson_drv_bind(struct device *dev)
 	return meson_drv_bind_master(dev, true);
 }
 
+/* Serialize shutdown with component unbind until drvdata is cleared. */
+static DEFINE_MUTEX(meson_shutdown_lock);
+
 static void meson_drv_unbind(struct device *dev)
 {
 	struct meson_drm *priv = dev_get_drvdata(dev);
 	struct drm_device *drm = priv->drm;
 
+	mutex_lock(&meson_shutdown_lock);
 	drm_dev_unregister(drm);
 	drm_kms_helper_poll_fini(drm);
 	drm_atomic_helper_shutdown(drm);
 	free_irq(priv->vsync_irq, drm);
+	dev_set_drvdata(dev, NULL);
+	mutex_unlock(&meson_shutdown_lock);
 
 	if (priv->canvas) {
 		meson_canvas_free(priv->canvas, priv->canvas_id_osd[0]);
@@ -570,13 +575,15 @@ static int __maybe_unused meson_drv_pm_resume(struct device *dev)
 
 static void meson_drv_shutdown(struct platform_device *pdev)
 {
-	struct meson_drm *priv = dev_get_drvdata(&pdev->dev);
-
-	if (!priv)
-		return;
+	struct meson_drm *priv;
 
-	drm_kms_helper_poll_fini(priv->drm);
-	drm_atomic_helper_shutdown(priv->drm);
+	mutex_lock(&meson_shutdown_lock);
+	priv = platform_get_drvdata(pdev);
+	if (priv) {
+		drm_kms_helper_poll_fini(priv->drm);
+		drm_atomic_helper_shutdown(priv->drm);
+	}
+	mutex_unlock(&meson_shutdown_lock);
 }
 
 /*

-- 
2.34.1

