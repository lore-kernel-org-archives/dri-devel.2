Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8BB0606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=SjJBR7D+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA8FA112D2F;
	Fri,  4 Dec 2026 07:59:58 +0000 (UTC)
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com
 [209.85.221.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4FB71112B3A
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 19:22:07 +0000 (UTC)
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4c84abcb549so163876f8f.1
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 11:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796325726; x=1796930526;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RYdUQyagCaVomh7/23VYb3PebK7VC/yRey4kLH2W61k=;
 b=SjJBR7D+HOxoIyA+z8euPM/5AOSSSMbsIGZGMjVZopyS9vfa2TH+kGqGtwCasTnR+5
 H5eSKaq2jR/ZWnH+v8dj1wICfJAn400Dtc7TQ4rYyVpi05tiWIqP9cJASQaVPE/QiyOQ
 SdePiwUXu8LIeLSHp27Tl1Bzbn0Jtg53njoekeYRFEgSEM/V295VwCcSfQ56ed8FgT7X
 HtqtNNEdE1l7+xbhx/G/jt/tjddQiFVjhhCmPb2QmNdf9rHtCvE32L2pvL14323oyzgr
 uP2BdcgL8jospinOADU400/PwCQ0WU0prlRJqCKquZANIkfIHvP5C9Kr7KDzaRp3odsn
 mR9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796325726; x=1796930526;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RYdUQyagCaVomh7/23VYb3PebK7VC/yRey4kLH2W61k=;
 b=f8LpuUlyQKYAF8jjbFkIw6sYNuR5tXyVmKUQ/h+SH9Ke8zg0RxWfZpfGatDv3yBMK8
 wzaIvgNt2w/LKx6Somqs9AIFGBcfvH6n4SePmtbk4SgkEiyqfq85CkH6wKFFdVaqbPXI
 YapT9Zm5vk4pMySC5M76ySSkOyFqCLPjzaInLqFy1vZ+HGNdOl+paDI3xElJLZ1e4gMY
 NKFAdXr6rFblq2WLQhIJ7n4PVnM12R3HsgC+jXAGpKzmf9YLl9kYnwwRmNk1/742iyid
 CAPYxDVUAgE/PV8afl5KLQoEcNyUNH60ap6pLCOJDWD+h80wRqVQMCpjvBOHzE3whFVk
 2myA==
X-Gm-Message-State: APuU4Z+ZsZDYyUiI4Jvc1+91/axDE/zwQvVkGCgzc1hquuErCimy85wU
 nE6iADazjz6K4w4g0qU9NIqDjwN3wWk5wSHJmuhwcb7IcTfkWeoknZrFnOfPbJvCSKU=
X-Gm-Gg: AZFdTZeblioxjbGebmu81gxjFgIzBJ0kauVgDPgzY0imJBIzeNv2gVxbUc7G4fF690W
 bzKaFth8ctXdbH7k3e8R3EvFYQzz/BXZeMf/BEyxurS7/Z+ricPnNexI6/AuL5FxXtnG4733vuO
 AiE6msbBKQgqTv0tl+/lt+nEgDp4mZHuUyBQdraArCK3XPSOefUVqqoUX61roB7E8xodZnt/tHc
 XhRNcCLVek4/hjsZt5bid4KZAQmFe03lGR/YmfUkDbbIDuucpIMfQqEHskGl5++bRE+Fs+yOTMj
 9WM2C26kxhLc5b4loeYbpGzyGbXT3HxxiNYdzNja+JdUecn/r0lzOBuCy2Gptyh5oYzH7n3XUZ6
 t1rWUv3yrGW+td+1EZbvlYGjwMkYeu8AN+LVx9vuvHVOfCxlf4l3AvNNWihVLNc8mK+PFJem7p2
 bBActZUeaEqb2+VwaLh3mniBwCIND8/5JWfjpw6IIbqzdTfeRHEDqUytlC36AwN5gFUqHmwRd9W
 omwNCozTNiwxI/2IMdq/kjnGAFPgjIMh52rjiXyrKWD5GsvsTuGvQNS+E9kAQJ7M4goxzF7ePSP
 obW0VESjGa9GOoPjUEF5rHfSKwpqaI+RSj6bVZ3Dhtb2dUA1pWzj1wWXJy4WWsJEgtXEk0RJ
X-Received: by 2002:a05:6000:298d:10b0:492:9630:6a7f with SMTP id
 ffacd0b85a97d-4abb5db7829mr62602458f8f.55.1796325725722; 
 Thu, 03 Dec 2026 11:22:05 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1723b8a92sm878935f8f.19.2026.12.03.11.22.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 11:22:05 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 03 Dec 2026 20:21:51 +0100
Subject: [PATCH v2 5/9] drm/meson: handle primary plane zpos allocation failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-meson-g12a-osd2-v2-5-8a4a57d32e20@baylibre.com>
References: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
In-Reply-To: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796325720; l=1133;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=/2K6twqJrQawG0dnS82mA4OrQMLQclptCYuLlFHOews=;
 b=G5JpSz3+IiIg++uuLYkcXyEr+MqrB8H/z/RAqycHVcyMnrzUsdLE/qWb4aobgrcZt0H/DiURJ
 0nWPgdy6mpABTO5lONrF+m4prWWSE1zYNKwIXW+PtRGwSIsly8gWHnm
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Return the allocation error and clean up the primary plane if its zpos
property cannot be created. Otherwise probe succeeds without the property
that describes the plane's fixed stacking order.

Fixes: fd311d880c76 ("drm/meson: Add zpos immutable property to planes")
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_plane.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 3c73fd678fb2..1c65aedd3926 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -575,7 +575,11 @@ int meson_plane_create(struct meson_drm *priv)
 	drm_plane_helper_add(plane, &meson_plane_helper_funcs);
 
 	/* For now, OSD Primary plane is always on the front */
-	drm_plane_create_zpos_immutable_property(plane, 1);
+	ret = drm_plane_create_zpos_immutable_property(plane, 1);
+	if (ret) {
+		drm_plane_cleanup(plane);
+		return ret;
+	}
 
 	priv->primary_plane = plane;
 

-- 
2.34.1

