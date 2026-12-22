Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB9F7606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 20:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=g0gsXKSL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0779110E62E;
	Tue, 22 Dec 2026 20:06:52 +0000 (UTC)
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com
 [209.85.221.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F29D10E62E
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 20:06:42 +0000 (UTC)
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4efa7b71a17so939099f8f.2
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 12:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797970001; x=1798574801;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lh6wPdSvuG7dkn+WW+pmaLP5ICQkBB1uI7vs+2dnZLo=;
 b=g0gsXKSLiyZVrW7UR0cA1wGaHGB7aHcpnnpYXMgHyReQwrjOEBi65c1KOdG3iCF3lX
 EkVfkKcCBR3byHdHa7dBwrwu0zFzVYKawWPK599Yg9EVlP9sU9HMiHxO2XGZj+mXtfWU
 ZQAUBexn0YDf9iAs6jPLYL6kyFonFkVOcrymRRVzUlhm2dm9D86LCFAmx2FZEUUASnMX
 F90sCX6QlV6jpQkzjqiEJvgfRSoNqHvBqebO+iO/CDdByDTlNAl3KBKZ12FjzwbS5ENy
 nLhWB2bppbaNtVY2KGcqnavlkFYbF2KQbWqOJnaVMyt0OT8b2QIhYu3OM2Hl9kF5lRD0
 6Z8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797970001; x=1798574801;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lh6wPdSvuG7dkn+WW+pmaLP5ICQkBB1uI7vs+2dnZLo=;
 b=PIWQrjZLlFUSibj0cUqr23jbMd26C98crtDlXO5gntLTsz9PkR+O9rLBtDANszU1wS
 FzQqKUdn5U3NcXS/e+XQ+05UANchH2/bhcglz5gp6/a/UAzqOqZ3PoErbl93gk3oPMz1
 Zl0jC2pptrHjkxCyr2r63tRGbl/TYmIixNDZfhuYWquYsvjnQhGS1BXbbtqnPOaHDPRP
 ixaUxEAHuJwOSuJn931d17KjUxhPwuxU3xU38S3PQbdGsKEWFyKamhTyWj9Nar7Cjp1V
 H/oC55+UjHYVxV2Pl5f0OzO88gLw3p/SL/0BeL3DpVMj8Byyz1F+rj2LtbqFWUj/k+oY
 fRhA==
X-Gm-Message-State: AB4q+uFFLyLjhBXPSLy69MXgrb/LhtzilaeCPJbNL/a/VKjctShbXR+3
 n0dz9uzRlFb4i5pCw+RuQBmebPCfT8X8RZX2oPUcLxxACEVk0U8tWOqCHz5F28/WFwk=
X-Gm-Gg: AZFdTZdn8uK0GIb7joTy9Lm33lWPyfshVXk5LMs8ORl3izdsmqS/3TyWzF5hLKrY5Ms
 LiFd7iZGzLxgsGylP12wSo1eTAYBCbtrerNCWAA/zohQ1jYCdLa+XPf7fI5xtTvuAixfXmvLyls
 pzI78vE9hb1k4u0I0i+9fDoCk5uhma9H9HdRWfr/dWbRl10CGZcFh60wrgNJHNqAzYQreTGOyQK
 FoiCkovGS0YG7SAxvlb1DY6y3Sx0tdAoKtg1wwAN0j56bwRMBqmeyyNiVLfjgP9ZKti52Jx5LsE
 VHCV8jSlglMpqol4gQQPBAav0a/ywHmhYsujcd4RddUPFIGL4l3QFnRA3IDMkoLdTKrXdzeUkJ+
 /LM7whZyKlNPbstN0kcV2WPoBXtxIjAGvjfxG70UvgWE+w/1StYHQQCcyNFZUbqr7wCjImzJE8m
 UWT4IXw/dOASvonVpaslNZgP1Z8mHCxEiomh+CWi5Ccg/GY1UKW0+EyhwBRJYE4jfM392y6kPJF
 FjOtEyad+I/frwXUPbCoJfIUg3wXUjKs3uYMzuwJ2D3SzvB+lLYLdrtmLxcw/rJn8FsMMIknZ1z
 0K1xS4MLxsywxW/HNt0Em3eNpv2krgUix8z/NwRBtuvHolVkqd8faqSFW8aN8iG3g4K9Ro7IrA=
 =
X-Received: by 2002:a05:6000:2f86:b0:4ef:df65:edcd with SMTP id
 ffacd0b85a97d-4f00def0ed3mr5912325f8f.38.1797970000879; 
 Tue, 22 Dec 2026 12:06:40 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efef94c775sm13005547f8f.31.2026.12.22.12.06.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:06:40 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Tue, 22 Dec 2026 21:04:47 +0100
Subject: [PATCH 3/8] drm/meson: move the G12A RDMA reset to meson_rdma_setup()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-meson-flip-fixes-v1-3-888a015f0f3c@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797969996; l=1557;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=RA1k4RRaUdBDs44UvkHhXYpT4Xw/z+SZqOSvEXb7QU8=;
 b=GHO0KUBndKGjy+bf2AzXvfsX+/Vc4C4cdlaijxujzYrh9g04HbJ68ZGirLcbMeT65rvO8wKHE
 c96vewFmkGbAstFcdZNjL0lEaWGS5GCdsiVXKX491yeqAYtAyaodSoT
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

An RDMA replay can outlive the vsync IRQ. To stop it on a modeset,
we need to reset and configure the controller without allocating
the table again.

Read back RDMA_CTRL before restoring the configuration.

Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_rdma.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_rdma.c b/drivers/gpu/drm/meson/meson_rdma.c
index 130382178c63..02ab3011c568 100644
--- a/drivers/gpu/drm/meson/meson_rdma.c
+++ b/drivers/gpu/drm/meson/meson_rdma.c
@@ -35,13 +35,6 @@ int meson_rdma_init(struct meson_drm *priv)
 
 	priv->rdma.offset = 0;
 
-	writel_relaxed(RDMA_CTRL_SW_RESET,
-		       priv->io_base + _REG(RDMA_CTRL));
-	writel_relaxed(RDMA_DEFAULT_CONFIG |
-		       FIELD_PREP(RDMA_CTRL_AHB_WR_BURST, 3) |
-		       FIELD_PREP(RDMA_CTRL_AHB_RD_BURST, 0),
-		       priv->io_base + _REG(RDMA_CTRL));
-
 	return 0;
 }
 
@@ -61,6 +54,13 @@ void meson_rdma_free(struct meson_drm *priv)
 
 void meson_rdma_setup(struct meson_drm *priv)
 {
+	writel(RDMA_CTRL_SW_RESET, priv->io_base + _REG(RDMA_CTRL));
+	readl(priv->io_base + _REG(RDMA_CTRL));
+	writel_relaxed(RDMA_DEFAULT_CONFIG |
+		       FIELD_PREP(RDMA_CTRL_AHB_WR_BURST, 3) |
+		       FIELD_PREP(RDMA_CTRL_AHB_RD_BURST, 0),
+		       priv->io_base + _REG(RDMA_CTRL));
+
 	/* Channel 1: Write Flag, No Address Increment */
 	writel_bits_relaxed(RDMA_ACCESS_RW_FLAG_CHAN1 |
 			    RDMA_ACCESS_ADDR_INC_CHAN1,

-- 
2.34.1

