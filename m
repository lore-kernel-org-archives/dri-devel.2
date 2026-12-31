Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C29606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 10:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TGW5WMoE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C176B10E202;
	Thu, 31 Dec 2026 10:41:40 +0000 (UTC)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 535F210E202
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 10:41:34 +0000 (UTC)
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bcb9d0f8c0so57196165e9.0
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 02:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798713693; x=1799318493; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=en5y3rx0/NzGluUz8dc+W9m0905nfxLMvd1Ok8yhCkw=;
 b=TGW5WMoE84cGP99bfM3323+y78H6ySk37RBdSnzeBf9gYME6k7d+asjdyUCT01ElqH
 vykTYQpv73mORppBhLD1PKrCB99I1izBkFCYBE+0Dj4/AFXGgZoCFOgO8Gv7NnwfUMuS
 sADrz1yalOhK44lUsuYYhm31WlVtDBrELWK5zby1fNykvbTQpjcdqUaXGCvUFj7Qg0SF
 Sr10buFraJazZE6yeEbRhM+BiwFybDipLuMTeFSdTaKomoerPV5kUzZyGlFRZTYONf+Z
 49aSa2b7GUPOD1RcjMUGl0G9EvK5FkTij4HNqsY0BtI7y6Fi9qj4NXa1c6DUK8IANMO9
 tdpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798713693; x=1799318493;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=en5y3rx0/NzGluUz8dc+W9m0905nfxLMvd1Ok8yhCkw=;
 b=x9KAfqNj8luLDxjVaXR2sCwwmyC4LjepkR3sJOA9CQ8y2DddpZWN+bWrZRrUMQy1wu
 /tWKpYsOxkfj9MpKxjUIIj5rw/nu8iNxp+Bxa/JYN3p6ARlBRuSE3EsL7S3C2t23mjz5
 uCtn1txG1Noo6lMT+6pJeIwrHABEFmqL4IYCgz/0Y/LXvNbqzcpTHxY1NGUBZko5RbP2
 19SWGmZx261ZGqTBi7r7Flts2ry+Jgn6/c+sriR07eqSuzJ5fioxZd1bkiyF208ZLkPi
 NyPvo7xCxoy+o1s0vQtQp1DMc89cQbPVKX3UsGQiiCz/PnYfdhyp2+8pzaOslZJrkKXs
 1Hug==
X-Gm-Message-State: AB4q+uEe4cA6bmRIVW4yBV3hiSxAmgfSBpUxJ9tVBhEQRkeU2Q4vi4Y3
 Res9dPVhEobn91oAUafGrCBqaCp7pZoeCycTh2Jydzck305fKv3xrzwZ
X-Gm-Gg: AZFdTZelOgI0So4Kk1CRdIL3XOzS/wgXpeetUHl6IKbbYLhQwpzclWHoH4oFI7LBSZF
 m1KH4OoeFyBw21PJndrcweO0p43rRsUeKFDoZ/frswZZcR3sQo+F8kaOT+Xzj4bxrh03uX+Td7j
 S/ZdHu5JBZddz4ai+ev7byktr6+dstY0wULcCiymPEAAoZF9rpzx+05SZu4GbxLiHyhcE0/HAzr
 0pVOSpkySryccnle0poBS5oh3vGJLXdJc5Sdd22AsiLhl/Mw2TgfiVCAFWqvUROzFiuNMKYm3TQ
 iQxLIxAug+BeWf0R7/qL50uf5zlFl7UfbuNhBqQhkKtWRAgkla1n2BUfyhB+0RXV2xJMH20dAMz
 xRmnLK1X7WT6ufpsHcFb13ku3fJF+DiHrQv51fcFLHjZyUPZIegUKudVr0Wc74s6q9nsOSUUZX/
 oLaT0luUw8qZmYbRGKIOhfqz5EYi8EmUJ63lPj248wFuGVyAkK4kFqbAEyqbVwWjYFFDfn6ap/S
 X9EN2sZ3+WG5Llu+/XUaRBzdhfHbJYVxCmL9uCI0rGG+HuPGf+UDphrwtdH3z0n9S3GLTfplyaB
 WW69bGdQd/2j6Lit3oewX8U6jZmUNuuDh/ZglJ5MSwHrDhZdCBYNeTb6
X-Received: by 2002:a05:600c:4183:b0:4bd:912e:4f43 with SMTP id
 5b1f17b1804b1-4bdcce55da3mr310483585e9.4.1798713692519; 
 Thu, 31 Dec 2026 02:41:32 -0800 (PST)
Received: from [192.168.1.1] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf4456d0c0sm108251355e9.13.2026.12.31.02.41.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 02:41:31 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Thu, 31 Dec 2026 11:41:05 +0100
Subject: [PATCH v2 1/5] drm/vc4: Create the async page flip workqueue on
 first use
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-vc4-async-flip-fixes-v2-1-a1f55b96d443@gmail.com>
References: <20261231-vc4-async-flip-fixes-v2-0-a1f55b96d443@gmail.com>
In-Reply-To: <20261231-vc4-async-flip-fixes-v2-0-a1f55b96d443@gmail.com>
To: Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>, 
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Iago Toral Quiroga <itoral@igalia.com>, Eric Anholt <eric@anholt.net>, 
 =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>, 
 Alex Deucher <alexander.deucher@amd.com>, Simon Ser <contact@emersion.fr>, 
 Mario Kleiner <mario.kleiner.de@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Oarora Etimis <oaroraetimis@gmail.com>
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The async flip workqueue is created before drm_vblank_init(), so drmm
frees the vblank state before destroying the workqueue. A queued async
flip can then call drm_crtc_vblank_put() on the freed state.

Create the workqueue on the first async page flip instead.

Fixes: 12a321af56c4 ("drm/vc4: Complete async page flips from an ordered workqueue")
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vc4/vc4_crtc.c | 27 ++++++++++++++++++++++-----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/vc4/vc4_crtc.c b/drivers/gpu/drm/vc4/vc4_crtc.c
index 4b6d4a5f7bc9..07a7438d7fa1 100644
--- a/drivers/gpu/drm/vc4/vc4_crtc.c
+++ b/drivers/gpu/drm/vc4/vc4_crtc.c
@@ -966,6 +966,24 @@ static void vc4_async_set_fence_cb(struct vc4_async_flip_state *flip_state)
 	vc4_async_page_flip_work(&flip_state->work);
 }
 
+static int vc4_crtc_ensure_async_flip_wq(struct drm_crtc *crtc)
+{
+	struct vc4_crtc *vc4_crtc = to_vc4_crtc(crtc);
+	struct workqueue_struct *wq;
+
+	if (vc4_crtc->async_flip_wq)
+		return 0;
+
+	wq = drmm_alloc_ordered_workqueue(crtc->dev, "%s-async-flip",
+					  0, crtc->name);
+	if (IS_ERR(wq))
+		return PTR_ERR(wq);
+
+	vc4_crtc->async_flip_wq = wq;
+
+	return 0;
+}
+
 static int
 vc4_async_page_flip_common(struct drm_crtc *crtc,
 			   struct drm_framebuffer *fb,
@@ -977,6 +995,10 @@ vc4_async_page_flip_common(struct drm_crtc *crtc,
 	struct vc4_async_flip_state *flip_state;
 	int ret;
 
+	ret = vc4_crtc_ensure_async_flip_wq(crtc);
+	if (ret)
+		return ret;
+
 	flip_state = kzalloc_obj(*flip_state);
 	if (!flip_state)
 		return -ENOMEM;
@@ -1400,11 +1422,6 @@ int __vc4_crtc_init(struct drm_device *drm,
 
 	drm_crtc_helper_add(crtc, crtc_helper_funcs);
 
-	vc4_crtc->async_flip_wq = drmm_alloc_ordered_workqueue(drm, "%s-async-flip",
-							       0, crtc->name);
-	if (IS_ERR(vc4_crtc->async_flip_wq))
-		return PTR_ERR(vc4_crtc->async_flip_wq);
-
 	if (vc4->gen == VC4_GEN_4) {
 		drm_mode_crtc_set_gamma_size(crtc, ARRAY_SIZE(vc4_crtc->lut_r));
 		drm_crtc_enable_color_mgmt(crtc, 0, false, crtc->gamma_size);

-- 
2.56.1

