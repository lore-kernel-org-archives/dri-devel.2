Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC87606A330
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:00:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DSWyjAaw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F3218112D2A;
	Fri,  4 Dec 2026 07:59:54 +0000 (UTC)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4AF6410EB1A
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 19:22:04 +0000 (UTC)
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4a5b2be99a8so847965e9.2
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 11:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796325723; x=1796930523;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JIqT0r/4mBPTKqj84cRIk6QcOMmKlSiIhm2JWprLtRI=;
 b=DSWyjAawv1w9KM+0u3gY/quRX5F8TU13cnCQ3GUSx1JSIWqpCnCFghSOFqvlWTheYu
 i82DkGNyLB2G+Cl9ekpFbmdeznQume6ZSEIi7eTTJjieoOPJESdAdhiRfcJEDxCcWnxm
 el9CGoXLd4hWEMOPzA0o41gtTfjjBj0kvLsseGbu0ttThInQjdEDvXPTzGl41SN6fp52
 CIk7QjGucz9mVlUDrAyUm9t8EGwIMuPbcFzzNJsoHCiOroST/yOL0xUcgXIjbweDlSSC
 kul0yGpVlckGZ6IoN+UdYGAvb42zgUt9gD2e3SjwW0FFbRVVAdDVMpRX0iJh/IwBs2Rx
 yc+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796325723; x=1796930523;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JIqT0r/4mBPTKqj84cRIk6QcOMmKlSiIhm2JWprLtRI=;
 b=RsfmUBwfEPRZTFTK9MQmw97jWLMyVTtnBSZybWATAs+LXZzYr5MfkYJrV9yJ5/nHuH
 vnDp6hdf9SFysFgx3k+7hcZ6mqCLKXVkBP1lVFnNBtQdxUPabwfRcIG3gS3I7pxB50l5
 2sVv8b+adc6CwKextcYCeKb/O2D5ULLYUEXHIeD6h8M33rXfeEopqFdXvRR+cEyNcbdj
 JustTwEeQ/Nipg5sFKove5f4A1lewdRGQysCYad0mXcVPj/4mtrCAuthsXdr6aq1wUCF
 A1tjE3zp4RC+NxyLxdocS2kQiy2d2By3S7s7YO1w0TOy01OP8jXYFmTS1Ug2Hgeb6dJq
 rcIA==
X-Gm-Message-State: APuU4Z+VsJTdAY9zLCCF3IZrdfoKIARsuTxStxnAGIVJT64swNGciWy2
 7ZCk0tVbDHWtSY3O6r/Wg0ny9BpI74mTEK+w9Yg8yYY3NLdKejly6+RcLo71JdWn+fM=
X-Gm-Gg: AZFdTZeBNKRaDN/8KvkTW5Ag8IY3k7aDCuxZXCwSZPxUjYE+/26YmPpKo2aMCTcRAOd
 fD1fjkBgmXDBNMfpm7lkWgLcYJ9LhQu9IYEbSAUr3goghiP7GMZwuHpuPT78W2qepUPK1+klxCH
 bmhuLRn/YrJRahwu/17gKYgLG8htjOyGTd/UMh8KtkJWUjlQwOTdWT3+7wp0+Q77Hpa9hNu9sfd
 KYQkyL+e2ZCLz92bVN2kxQ9i8KgFUdwTSpwrjvRdhkGSnGMEsr3kLy3UUHYzUL46z8BDH3LebrR
 izp06FUF1gYRJ6+I9QEX4+lPuMMSmySvYZmnR+3RpANQq9mX86vC8P9q7xqyItfYZNk9EGeFgMO
 cL2++Xr2giqcNJYO5mNFmV2bxky3xsnCtTLZnga+dIcc7prZorS5wYkUrTbMvK3a0KcqmrteHut
 TXFs7BrbT+7D/JB0Z3UuMWK2Rb8lCAoNVtFCscMAQSPoojkyv+f21DCU+O6nTr/0VmCRuVjllwv
 vPMF6UzFGJpBqaDQRw67xQZHMRdrPy3iVFcPmps1rqeCxVXW+3jUGhQQdrA2uU0WJNELua//ayY
 c0vy+0c7FucdAkyVPJmY1GCvY8eqVy5QMjVUq1ooV7bvYdYvYaQ=
X-Received: by 2002:a05:600c:1d08:b0:4a2:392:9de2 with SMTP id
 5b1f17b1804b1-4bb8882bd7bmr850635755e9.28.1796325722709; 
 Thu, 03 Dec 2026 11:22:02 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1723b8a92sm878935f8f.19.2026.12.03.11.22.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 11:22:01 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 03 Dec 2026 20:21:47 +0100
Subject: [PATCH v2 1/9] drm/meson: honor framebuffer offsets for the
 primary plane
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-meson-g12a-osd2-v2-1-8a4a57d32e20@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796325720; l=1022;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=k50hqgsVMBvR8tn2O3e6eMCuLoXCMvLmSKGHlcpCxKs=;
 b=uVi5mLb3pZRCLVB2ECerHSFXWDbOWezBV9Fw8rngm/uWAUn7xQT97y2FtPOmJlOvHVfpxhozf
 47GMUKLyDojD75kwD9A6xCx/bebyhFva6YTYivwOSda4sg3aD2ovTtB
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

The canvas and AFBC decoder use the GEM object address directly. Include
the framebuffer plane offset so scanout starts at the requested offset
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

