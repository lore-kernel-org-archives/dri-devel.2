Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 113C6606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 08:00:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pJlYmmo/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8DC0410F53A;
	Tue,  1 Dec 2026 07:59:48 +0000 (UTC)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com
 [209.85.128.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3A9CB10E32A
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 21:58:51 +0000 (UTC)
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso52256485e9.1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 13:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796075929; x=1796680729;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=R3OoP+waTkPQx/suJFqYjvRuHOqbDc/TjiLT0CoWHk0=;
 b=pJlYmmo//QMEloo6W1laG7Y/g7aUc3jwo7OOuyvLkKQUUoJzZv42jTIobqH26t3dA9
 OQbvOYc0dHBRMnnkpJFTCHYdHoiaDqvu4i1kbELRUpDVyS6dMPe7D81qoBjnAdnO/m5d
 1xkMAJSlCbxx9Lw0mZJ3k61bM8ia7JHBkeQx6CCEeb8hZdCowb4zzPxlpY1rWxxrndvn
 FTKXUfDhNN91QUGcw7tGAykJW9ROhFsSiEaPzHngy7twMF5LL21XFuTiQ/UPEtmTiPmH
 7wjdO384wKGhIEq8Q4bf8PXvKFSzvC5SwbkCM0IY4qMwgx6wevSxseakie59SdSJsL/O
 HGaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075929; x=1796680729;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=R3OoP+waTkPQx/suJFqYjvRuHOqbDc/TjiLT0CoWHk0=;
 b=F1og3Hk2QxNAP0Ty5XFI0nYsgXr7yhJSfGsCpBGaggChGaCdBBhyLNYSj08Vt+4lUt
 wn7OO92thXd6PH9y7i9Rr5nlq5OHKVt+YV8EyRGTdb/WsNkc1YQXSaXLX6MTG6wKrchx
 LRbY08tU+aOtG78oKtocorizBEpQXhSRYj3kgJ638g5vDzE4oseY+JqRR80zYGj5yWhF
 umLdNhoh1A2Fjx8j0Nz0wf33Zhlc5NW06FaQbJMa8skwjV87Ym+I0wRhP/LFVQxWXmcg
 Hb3VTSoXHx5V0ZVOUD0uouF+38rl+OHFyakLbL6XupkffwjLj+rmvFej5fLK0ZczO6Uf
 pChg==
X-Gm-Message-State: APuU4Z9y3FpNtsbAu44myO/xumPGq8inNON0f8MCO1Dg1GpQwad/e1vf
 jMEO2RzjIKsiwrWxN7JQz0tyTYj2VSXuP0zrsMKA2mOnXh99YoQ3pllsxL+GWuQRIdA=
X-Gm-Gg: AZFdTZc2d1cN9fTVft0RvgN2oC5wY2f2b3Z74pYzchGjrwCx3s0T9blaQY72kySHHOc
 dypKORNwg3i+rVV+XqpjXGQTw2CIafWs2Bpcl92SS1e+re1pCbb5ASq1QD2OpljxRTGzQumqSEy
 8Ieq/hFhodwjxqcLP6jQ4qnRTS31Qgt+3F1lRlweDYXLnSvH9a7FZ/hWnANbANmjMn1vZhUqN6X
 D9IyeU7AomA1xMhnKPXoE6MwAPEQPLjhWfhF7vvq4AXQ5JWqHZbqeVldzy806nZnSC5vUhBhQgP
 rPHcWK0Bbja9xTeStD4slJLEH6pDbWVGdMcnu7+8VngAZDKpe481fGalT85zAoGh/L8lzpYA1Iq
 7wnr/gbMciA+xPmJ/fh9/3GuZKz2WxPr5l2AZSbGVX9SRKtg6AEELkl7IA7UHdp+uHMjuddw8lq
 FU68Q/8VrwXfXkRrdi1IJYDcBzJ6RkA/LPZwPOL3bj64qcZMlUbqIyOj4LFHb58EJc+C3W/3DcD
 4jZF8y0H286ZZLzMrVT3xJiKXdyfh3JOcr7DEP/2uPu8XdkMK8ZWaJhFmqNKBLhr+WrB3YKOOKF
 R+1xuS7frJSrrR83zWNq+9yAlbsCPdJXsDhGjxbj4XNUF09Yx40=
X-Received: by 2002:a05:600c:6744:b0:4bb:afae:150d with SMTP id
 5b1f17b1804b1-4bbafae24acmr296996085e9.33.1796075929533; 
 Mon, 30 Nov 2026 13:58:49 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b9add26sm67416090f8f.44.2026.11.30.13.58.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:58:49 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 30 Nov 2026 22:57:50 +0100
Subject: [PATCH 1/8] drm/meson: honor framebuffer offsets for the primary plane
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-meson-g12a-osd2-v1-1-aa982300c20e@baylibre.com>
References: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
In-Reply-To: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796075927; l=1022;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=f1tDtREC0kCzfo4uGKAzy4ADx7iIahEw+ui+SHe8KH0=;
 b=03AGAXUbVsOc4L7hSVGccjIqQ9ZNmNyA90H7VKnyszpYiSgD5DUJGRZuRAj5jhCbA2fh5z2pO
 c8Gwznh0WZzBGEcijzo6u72CMqki5ABLLzzJ4hxO8K3u1jDIUCieesn
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-Mailman-Approved-At: Tue, 01 Dec 2026 07:59:46 +0000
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The canvas and AFBC decoder use the GEM object address directly. Include
the framebuffer plane offset so scanout starts at the requested buffer
within the object.

Fixes: bbbe775ec5b5 ("drm: Add support for Amlogic Meson Graphic Controller")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_plane.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 76eb8b80ad8a..639234d2f9d4 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -368,7 +368,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	/* Update Canvas with buffer address */
 	gem = drm_fb_dma_get_gem_obj(fb, 0);
 
-	priv->viu.osd1_addr = gem->dma_addr;
+	priv->viu.osd1_addr = gem->dma_addr + fb->offsets[0];
 	priv->viu.osd1_stride = fb->pitches[0];
 	priv->viu.osd1_height = fb->height;
 	priv->viu.osd1_width = fb->width;

-- 
2.34.1

