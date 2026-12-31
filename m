Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 038DC606A683
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 10:41:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=syL6GWS6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5CA9E10F396;
	Thu, 31 Dec 2026 10:41:49 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 98BA310F367
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 10:41:42 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4eff2ca98bdso4879682f8f.2
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 02:41:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798713701; x=1799318501; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uO4DFPS1k/WBns0DLwUWSuItOWu1YE4HgGBaqjJ3sAE=;
 b=syL6GWS6LrvWWjZOMQS2HC/TDHcksK4xrZJ8zlIwh518A3MNQtUfyE4/Vm2jhaFuws
 Z42P/YGQbj9L/U+IAOpO+nkJtT8oWWi/v7rVoCssKG6aR+aFYYhiyFf9qkAhSB1A/fMy
 DnIjxHfMejzueUAGe7Y6nnV89l3jC/+hT8bo5FF08Jm+TJtjcSJZPxhbuiOZsVhkkI9L
 8VLBYHCuou0eAzxx+0cySIE9b+KMI8Hi+yMRQeYaskzL/AHvvEQKEHpjShdca8NytAa6
 FngKOwpB3bKEYKjHPsiKj0lzuv2cxdlXjbLGxyucRPU3TvRniBnKMqdllwtV1/utCPQW
 w52g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798713701; x=1799318501;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uO4DFPS1k/WBns0DLwUWSuItOWu1YE4HgGBaqjJ3sAE=;
 b=gI2mouK4fhIouE3cPqBR2jIGd5FC03J50r5XGwMunp3BSmjZRVlVRPwjpY3VMpkBCX
 3NmlJKCo9Wd+XHpdjlxYdEW9kc99Fj+P49P5OzBRQgO+DukFdABMrGQ5QpWSSRYQwi0l
 Ytg+bBlBnB6WJ3cO0njoFnh1s7meZ5AjYWhzNl6OMe0QjtpfVmB9XtusEZ4uRI4uesYZ
 76wkqfi7ZH9OtaefZuj8be17M29I0tb/qEXJtuhIPywt2UTRxiRcnF9RvLeooLragZIn
 1v7fUNDyLUzJibPfoNVuMfF2CMC/boaLUBCOXNITsVST64fMPbL+VBc/vf/pGKyX1N6W
 V/3g==
X-Gm-Message-State: AB4q+uHhToj1gs5KbK/XUeamE1YLcH5CUfkw8XN1ZIg+T+3md3OlEabV
 11oJG6nL65d1UxA0Jwdg6QsreBdAtK9Hz/3kNDuJOVohK169J9HlB989
X-Gm-Gg: AZFdTZcOOTWxYHPd5J0xW/Fy1OkWRFKOmIpqh9Lb9pyAWQ/AFBoMmWG15FiqpDaOI/G
 YyuWxsiuW9GSc8zR6jdFRv7IsiNX6wz9N3zIRWkV+0CjBFQHOjrI6z3q6flABB9OF3YCnkN7056
 dF6T08mQsNI1dFlPLCr/sOkdZda0nQF58GeZB/xoXtbqjUaMpObOeDZEswrqAk+TuLwe6GXbRp1
 eIAqmskDxk652BGVpbWDqYM128Pw4gXbwjRr5FWPk/aPSSZ3lK4upTC6enpomfjaF7b6EwctYTw
 oWiiH58bKpvIczdzz+objhCwrrDDS6ZVPWQJ1q2ikcWs+AtRoEyWhNnFcqUOgL/iHbd+Wnqrn9E
 h1CrrXUV6Ac+yabzqv2XQ5llbNd/V+bKaxU619SW91EIBXJSa8qrkKuFz4YFyZ+3xfn3Y1ku4j3
 dAFfzBdDK0qHwBoGK7KyXTIi/loK3tTMoKPk6KylpwKmiHMw/wb+UnmF9VO6HeMDAXyafHtLFa9
 AR382c7Jupj/6UVKtQjym/5pPm460vr0/5F7yreJX94uKE/DGTdcgWH61HFgkwggLul1TYQqs0B
 IMlYM79fXNav5EzEfFNrCcpnD2Vx/4xUd0/7rnZcM52Wk+75FIqVhIi3
X-Received: by 2002:a05:600c:a47:b0:4bb:e7e2:ad1b with SMTP id
 5b1f17b1804b1-4bdcf8b79d0mr488307875e9.6.1798713700744; 
 Thu, 31 Dec 2026 02:41:40 -0800 (PST)
Received: from [192.168.1.1] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf4456d0c0sm108251355e9.13.2026.12.31.02.41.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 02:41:40 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Thu, 31 Dec 2026 11:41:06 +0100
Subject: [PATCH v2 2/5] drm/vc4: Validate framebuffer layout before async
 page flips
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-vc4-async-flip-fixes-v2-2-a1f55b96d443@gmail.com>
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

DRM core only checks FOURCC and source coordinates, while the private
async path assumes a compatible layout and can overtake a pending
atomic commit.

Return -EINVAL on a layout mismatch, and keep page flips from overtaking
pending async/atomic commits.

Fixes: b501bacc6060 ("drm/vc4: Add support for async pageflips.")
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vc4/vc4_crtc.c  | 19 +++++++++++++++++
 drivers/gpu/drm/vc4/vc4_drv.h   |  7 +++++++
 drivers/gpu/drm/vc4/vc4_plane.c | 46 +++++++++++++++++++++++++++++++++++++++++
 3 files changed, 72 insertions(+)

diff --git a/drivers/gpu/drm/vc4/vc4_crtc.c b/drivers/gpu/drm/vc4/vc4_crtc.c
index 07a7438d7fa1..8dafa81d6985 100644
--- a/drivers/gpu/drm/vc4/vc4_crtc.c
+++ b/drivers/gpu/drm/vc4/vc4_crtc.c
@@ -31,6 +31,7 @@
 
 #include <linux/clk.h>
 #include <linux/component.h>
+#include <linux/completion.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -899,6 +900,7 @@ static void vc4_async_page_flip_work(struct work_struct *work)
 	struct drm_crtc *crtc = flip_state->crtc;
 	struct drm_device *dev = crtc->dev;
 	struct vc4_dev *vc4 = to_vc4_dev(dev);
+	struct vc4_crtc *vc4_crtc = to_vc4_crtc(crtc);
 	struct drm_plane *plane = crtc->primary;
 
 	vc4_plane_async_set_fb(plane, flip_state->fb);
@@ -934,6 +936,7 @@ static void vc4_async_page_flip_work(struct work_struct *work)
 	}
 
 	dma_fence_put(flip_state->fence);
+	atomic_dec(&vc4_crtc->async_flip_pending);
 	kfree(flip_state);
 }
 
@@ -992,6 +995,7 @@ vc4_async_page_flip_common(struct drm_crtc *crtc,
 {
 	struct drm_gem_dma_object *dma_bo = drm_fb_dma_get_gem_obj(fb, 0);
 	struct drm_plane *plane = crtc->primary;
+	struct vc4_crtc *vc4_crtc = to_vc4_crtc(crtc);
 	struct vc4_async_flip_state *flip_state;
 	int ret;
 
@@ -1035,6 +1039,7 @@ vc4_async_page_flip_common(struct drm_crtc *crtc,
 	 */
 	drm_atomic_set_fb_for_plane(plane->state, fb);
 
+	atomic_inc(&vc4_crtc->async_flip_pending);
 	vc4_async_set_fence_cb(flip_state);
 
 	/* Driver takes ownership of state on successful async commit. */
@@ -1097,15 +1102,29 @@ int vc4_page_flip(struct drm_crtc *crtc,
 		  uint32_t flags,
 		  struct drm_modeset_acquire_ctx *ctx)
 {
+	struct vc4_crtc *vc4_crtc = to_vc4_crtc(crtc);
+
 	if (flags & DRM_MODE_PAGE_FLIP_ASYNC) {
 		struct drm_device *dev = crtc->dev;
 		struct vc4_dev *vc4 = to_vc4_dev(dev);
 
+		/* The async path only updates the HVS pointer word. */
+		if (!vc4_plane_async_fb_compatible(crtc->primary, fb))
+			return -EINVAL;
+
+		/* Don't overtake an atomic commit that has not reached the HVS. */
+		if (crtc->state->commit &&
+		    !try_wait_for_completion(&crtc->state->commit->hw_done))
+			return -EBUSY;
+
 		if (vc4->gen > VC4_GEN_4)
 			return vc5_async_page_flip(crtc, fb, event, flags);
 		else
 			return vc4_async_page_flip(crtc, fb, event, flags);
 	} else {
+		if (atomic_read(&vc4_crtc->async_flip_pending))
+			return -EBUSY;
+
 		return drm_atomic_helper_page_flip(crtc, fb, event, flags, ctx);
 	}
 }
diff --git a/drivers/gpu/drm/vc4/vc4_drv.h b/drivers/gpu/drm/vc4/vc4_drv.h
index dae325a3854d..0702b4ef67e2 100644
--- a/drivers/gpu/drm/vc4/vc4_drv.h
+++ b/drivers/gpu/drm/vc4/vc4_drv.h
@@ -610,6 +610,11 @@ struct vc4_crtc {
 	 * page flips.
 	 */
 	struct workqueue_struct *async_flip_wq;
+
+	/**
+	 * @async_flip_pending: Number of private async page flips in flight.
+	 */
+	atomic_t async_flip_pending;
 };
 
 #define to_vc4_crtc(_crtc)					\
@@ -1066,6 +1071,8 @@ struct drm_plane *vc4_plane_init(struct drm_device *dev,
 int vc4_plane_create_additional_planes(struct drm_device *dev);
 u32 vc4_plane_write_dlist(struct drm_plane *plane, u32 __iomem *dlist);
 u32 vc4_plane_dlist_size(const struct drm_plane_state *state);
+bool vc4_plane_async_fb_compatible(struct drm_plane *plane,
+				   struct drm_framebuffer *fb);
 void vc4_plane_async_set_fb(struct drm_plane *plane,
 			    struct drm_framebuffer *fb);
 
diff --git a/drivers/gpu/drm/vc4/vc4_plane.c b/drivers/gpu/drm/vc4/vc4_plane.c
index 20c9fc9283a8..a4971024e2d5 100644
--- a/drivers/gpu/drm/vc4/vc4_plane.c
+++ b/drivers/gpu/drm/vc4/vc4_plane.c
@@ -2203,6 +2203,52 @@ u32 vc4_plane_dlist_size(const struct drm_plane_state *state)
 	return vc4_state->dlist_count;
 }
 
+bool vc4_plane_async_fb_compatible(struct drm_plane *plane,
+				   struct drm_framebuffer *fb)
+{
+	struct drm_plane_state *state = plane->state;
+	struct drm_framebuffer *old_fb = state ? state->fb : NULL;
+	unsigned int i;
+
+	if (!old_fb || !fb)
+		return false;
+
+	if (old_fb->format != fb->format ||
+	    old_fb->modifier != fb->modifier ||
+	    old_fb->width != fb->width ||
+	    old_fb->height != fb->height)
+		return false;
+
+	/*
+	 * vc4_plane_async_set_fb() only writes the first plane's address and
+	 * does not add the source offset or reflection adjustment that
+	 * mode_set puts into the display list.
+	 */
+	if (state->src.x1 || state->src.y1 ||
+	    state->rotation != DRM_MODE_ROTATE_0 ||
+	    state->crtc_x < 0 || state->crtc_y < 0)
+		return false;
+
+	for (i = 0; i < old_fb->format->num_planes; i++) {
+		if (old_fb->pitches[i] != fb->pitches[i])
+			return false;
+	}
+
+	/* Only the first plane's address can change asynchronously. */
+	for (i = 1; i < old_fb->format->num_planes; i++) {
+		struct drm_gem_dma_object *old_bo =
+			drm_fb_dma_get_gem_obj(old_fb, i);
+		struct drm_gem_dma_object *new_bo =
+			drm_fb_dma_get_gem_obj(fb, i);
+
+		if (old_bo->dma_addr != new_bo->dma_addr ||
+		    old_fb->offsets[i] != fb->offsets[i])
+			return false;
+	}
+
+	return true;
+}
+
 /* Updates the plane to immediately (well, once the FIFO needs
  * refilling) scan out from at a new framebuffer.
  */

-- 
2.56.1

