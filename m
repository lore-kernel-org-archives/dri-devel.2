Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C64A3606A32D
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nFhsVBsF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 32121112D42;
	Fri,  4 Dec 2026 08:00:05 +0000 (UTC)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com
 [209.85.128.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D6AE210EB3C
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 19:58:34 +0000 (UTC)
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bbcb9bccf6so10434315e9.1
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 11:58:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796327913; x=1796932713;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xPS4qO3+v9tUjbj5vcJEHQsRnWz7A+DrgDXmCyEwO48=;
 b=nFhsVBsFbX76CUa8xOqiGz69qZkg73LiQB6K2cn9uMhsEKyOcbcEtT1o3my8syggoW
 UiEmQ0LYGrdLpNANBUBPRnhRtUS1slx8olT1mmoPaJgzpz6YNwf4ztWGdBPn1sC3iWjU
 HrTwfJPtbgzOXksZcDT+rGAzdOtUdf2eRJ5oLiBX+Q9H0nnlvpU1lUBFXJSz3Ucwqd16
 nlfnCJOL9QQGj6Me3rQT25bnOOET23nFHic+vg3DlKBsPmgnFgjgtpZp4h47sVolsJgO
 LCT3lwEPFVFHpxd/xlakRC8kHGbAJIYZj/ftuuMXejlFgybWB6B9E84kheYr1VitLH1X
 0jMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796327913; x=1796932713;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xPS4qO3+v9tUjbj5vcJEHQsRnWz7A+DrgDXmCyEwO48=;
 b=JG62stmHnbjYrFpPlcvhY4gV471M0JQdVPXt2QIJ23n0w9PTdwUs2SwcuJVEd2vfBV
 0lu8At5gbZDESPEEQPZUPvQzXRmEIyrh0Llv1e6loxnit09FeLRf4K22+mI8416fvLcC
 oiQq8SEWVR3afAPHRtwlUMdQOCOoBs/yD23EfbkcKLoxeFTypvUit/W6i4ejIb6reBzV
 cna+vP9s44fMvX1Y0HyuTKml/NDdLLokGjkpHAxImhEdV9O4v5O3tuQ1msy4YUZ9opqF
 I/16yeBduSEsZh+YLOgw8syOBhWat2WdE0op9NDvojHYFXS8AJLwBuZLQy5ujSV91Y8/
 xC8w==
X-Gm-Message-State: APuU4Z/tSzNqKFuKTUD48qfSd9WiEqgcLWHu9Blg5NGA1zkvSFjfsLaG
 tngPgz/jw82GeOungIzCFAmrGEbEFSvTm+O6+MaA7X0/QP9keuGG9lAX/g6los7qsWM=
X-Gm-Gg: AZFdTZf/WETSijx+6s6xEnh4fIxtsRiDdIjoOyRo6cHR+151EdOMVDlMaVk+HGxFJyk
 fT3jkzRmaTOvnqRtgOmpGq6TdUK6zkRRhWfzEBNcIDAfaMaHZtRqouOH4MLkU3NcA+fqoX1k5kC
 9Pali4hKUPbjZVa7+GA1PaXdbyx3Uy7DMHc+uyJONxX++GbzCOic1YToVmBpZqmkL5D06Ixhaql
 xgdf7PJ2Rm0VHx4RbyVVA8kwLmg9d6Q9jRDDN4A9lR8PRDjmpd3jdC7mr+fpvmY2exP/eBcldLN
 2PCPYBPsa9SVYgsAbRyh2VyQbIUXJgcMWbw3gmFII6cysDpUg3fUJB7QAdJU78KNFAzerOndF8Z
 N5GN469SAwFlXhP6+P0lHtjq00SdoAVlqT04GUUGoL0MUtjWqlQXKsrcUlrlLxhxwXhXcbnzyD+
 j5/Gi+iaqQpXZjWSt599wrnOWrrN8k6WCSmCJzUNZhIPGe2HIOzGb65Q694SYLCw62/DjfyW87k
 HM+TVr+aenej2vWjKw/0ERtI2qcy++KmV2ZRmRwQBSesJlY/IfkmimDfMd7QqQdXS+CF97AVONG
 H6D2LST2cdFd407E8S+JXcI8C2nC01vmYUmk6gJvDwR7nCI2FyA=
X-Received: by 2002:a05:600c:c173:b0:4bb:9457:3c93 with SMTP id
 5b1f17b1804b1-4bbe19647admr58572285e9.2.1796327913279; 
 Thu, 03 Dec 2026 11:58:33 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00df154sm109336975e9.14.2026.12.03.11.58.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 11:58:33 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 03 Dec 2026 20:55:49 +0100
Subject: [PATCH v3 1/9] drm/meson: honor framebuffer offsets for the
 primary plane
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-meson-g12a-osd2-v3-1-2cf76729b5d5@baylibre.com>
References: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
In-Reply-To: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796327911; l=1022;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=ICZ5UED1JpM6bi5SdRZzbfLO4Wkk3f/Vgy4CP8vtQ/g=;
 b=zhSYCanqTB2hvtUm7rf2fkCB7u0GjxejA6Bz3k6xXS2Qu3XMS5iiWOzwKu/VOiBwzP4frE+cI
 40NlqrFibyFD/o4boA4gLZ8HkYdtU9vjOtkjYa65mSeIu56tG28+j6S
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-Mailman-Approved-At: Fri, 04 Dec 2026 07:59:46 +0000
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

The canvas and AFBC decoder use the GEM object address directly. Include
the framebuffer plane offset so scanout starts at the requested offset
within the object.

Fixes: bbbe775ec5b5 ("drm: Add support for Amlogic Meson Graphic Controller")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_plane.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index c17afe6712f9..7174093227fd 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -363,7 +363,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	/* Update Canvas with buffer address */
 	gem = drm_fb_dma_get_gem_obj(fb, 0);
 
-	priv->viu.osd1_addr = gem->dma_addr;
+	priv->viu.osd1_addr = gem->dma_addr + fb->offsets[0];
 	priv->viu.osd1_stride = fb->pitches[0];
 	priv->viu.osd1_height = fb->height;
 	priv->viu.osd1_width = fb->width;

-- 
2.34.1

