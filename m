Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DF7606A330
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:12:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TyF4Sa17
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8827510F477;
	Mon,  7 Dec 2026 16:12:13 +0000 (UTC)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 84E1810F470
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 16:11:56 +0000 (UTC)
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bb666304fdso39259615e9.0
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 08:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796659915; x=1797264715;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KpfcUAdRui6L3+VV3U9T5nDsSCR8syzuBLzqPAtYSB4=;
 b=TyF4Sa17pl3EbjPpv8ZjK2qmb3pFEkCCkZuZ6zm3JNMiUzzaUfwDDOElZRPxMThlW3
 35WQ9veG7Zl1L2SwVjpVPnjcdz9YF2ZOh7Gn+pkGvIrqdeG9mHNq8xAt/GNE+EsuJ987
 SKhO0+Q6fjCwDGNLPvMBWIbJ090s7GPub31WkeMV0QCGqPo8+kxPf5eDRqh674R+UrUZ
 3WA2XNc1c7CJXXmYtUo+z75MOZxrED2/yDkVcMjuy0yU9GrtAPRmPpu5kPzUaOxzgrXB
 +Qyo44j3bts3IpwkXri1NZ1wO1Iqcq3fo+EfZ26gIJ+FQbLJI/9AxIReoSnz0p6OYf4r
 JGgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796659915; x=1797264715;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=KpfcUAdRui6L3+VV3U9T5nDsSCR8syzuBLzqPAtYSB4=;
 b=WC4WUz5hA1DkCsXeKEBTJiuSVrG69bVLkrQc0rXbjJJRkGfs0L8LlnfswhfCVJ89/w
 S41vN9g4vI85WehKkA2WLc4Q3ateoFJYJ+sf7T+MGBnfyvZx/Ck5hnGHCEl0aA8wmhIZ
 9EAyJ6vQqKHe7UQN/WupqMMorKVtYYXasBRcZ3pUV9CTs0qSUNmUldT6aP+ASqkvt3ak
 SsW1gaMshjGvkoUttNRm+/33crnGRgQMPjA0q8voIon5Cl39vPoAiDbAu8D5IkUuQMpz
 Qx47Gb6XuPT5d8VpSzH3v8UTSlgv+1LnIQdZwPRNoM0CIQwgbc2ZG39mHIK98NMOYRCz
 vE/Q==
X-Gm-Message-State: APuU4Z83SlBDlapww6zAzUtlyQZoYdSjJGY9IIZ8dsZbAoX9CVQhPNBF
 r2hYdSeLC2M9OZCg7jQxX9DJHO5AAhuHa0y+Nn0mTCtOIhdZiZN2aY3ekhYC4jqFywQ=
X-Gm-Gg: AZFdTZcfCbCgXFIsR1p8CXuG0IAzLvbEYJvkrXLz6jllBcxUfwPlH1RP2ScXEUToY0b
 cAaU59AgKBr2+2fQ5XSjSGgQz/v106/d+4wsXD/oSutkJfLuG1pRQwmP+DF/AYh2faEnVJ2dxDY
 2WGuEQFHL9MScltLTWMlUUUauFIMVrobx8XVUntg5JTfh+ObfIEp7VYl3ThLNmzYkp0PTk2YcvC
 VdmNRGOMavHEULIDjR48Jgu2RmlOOilyXENsB1OQUvNxP+bcmzpdXrY7zgBDA34vacO1YkJCS9+
 eYQkACXeoAZd7T3ZaWaLKcnC5mOopwmWLAxyqENM7GyxPlEspZjUdAEZPFauSkG1XAwz/OVCUFc
 xRHkPRun5rPwe//tf8nMPiPz8NJ5tmy2eFnKrSOn44M2rEmgGr5nkWzYIuMb0fDpya1LekXw7ZX
 Zv/cP8Uin/BqoQgPft015SN11SF/0zazr6lBumw6z4ebPB1sa9yf/qOj1V8NEU8jg3hVI39DyLF
 jKP8zA7SPby93CdGavz+eOLX1XvlFCqcENP53imfChnxMEdjhauIFPrW3lNkVsfv5zZ2iKfeqOR
 gvCP4VMZk9Vx3LI1/lpJUyHJV3dQYOSMRZd2HKTrVrNxAZWfHBGJxpTquA==
X-Received: by 2002:a05:600c:4743:b0:4a2:1960:6fa with SMTP id
 5b1f17b1804b1-4bbeb851326mr219818365e9.4.1796659914768; 
 Mon, 07 Dec 2026 08:11:54 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea285a26sm281859075e9.7.2026.12.07.08.11.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:11:53 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 07 Dec 2026 17:10:53 +0100
Subject: [PATCH v5 09/11] drm/meson: release canvas slots after stopping
 scanout
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-meson-g12a-osd2-v5-9-b51b88720aa7@baylibre.com>
References: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
In-Reply-To: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Maxime Jourdan <mjourdan@baylibre.com>, 
 Chris Wilson <chris@chris-wilson.co.uk>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659903; l=1407;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=3cnk9QgDuSF90lCJZftr/I0Mmpa23Uj4NdJfw8zpE4g=;
 b=ggHQGrX2txQPWfZ/n8VaGFQn83d+sPN0Xw9G3j+xVYNu90D2g9ohYDOEzxPkx9gGnXdNAFxCY
 u5QeTgauxtTDghkomH/if8UPSkl7zV2MUXQg0F8OEC2/QnT2rXJDBoR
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

The vblank handler programs canvas descriptors while scanout is active.
Keep the slots reserved until shutdown has disabled the planes and
free_irq() has drained the handler.

Fixes: 66cae477c380 ("drm/meson: Use optional canvas provider")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_drv.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index 0f1552cd1875..8ca096d7c2b8 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -490,6 +490,11 @@ static void meson_drv_unbind(struct device *dev)
 	struct meson_drm *priv = dev_get_drvdata(dev);
 	struct drm_device *drm = priv->drm;
 
+	drm_dev_unregister(drm);
+	drm_kms_helper_poll_fini(drm);
+	drm_atomic_helper_shutdown(drm);
+	free_irq(priv->vsync_irq, drm);
+
 	if (priv->canvas) {
 		meson_canvas_free(priv->canvas, priv->canvas_id_osd[0]);
 		meson_canvas_free(priv->canvas, priv->canvas_id_vd1_0);
@@ -497,10 +502,6 @@ static void meson_drv_unbind(struct device *dev)
 		meson_canvas_free(priv->canvas, priv->canvas_id_vd1_2);
 	}
 
-	drm_dev_unregister(drm);
-	drm_kms_helper_poll_fini(drm);
-	drm_atomic_helper_shutdown(drm);
-	free_irq(priv->vsync_irq, drm);
 	drm_dev_put(drm);
 
 	meson_encoder_dsi_remove(priv);

-- 
2.34.1

