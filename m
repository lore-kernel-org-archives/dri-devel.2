Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F47606A683
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 21:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lk2zmdoq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DDB2E10F91A;
	Tue, 29 Dec 2026 21:53:53 +0000 (UTC)
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6E84E10E387
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 21:53:47 +0000 (UTC)
Received: by mail-dl1-f53.google.com with SMTP id
 a92af1059eb24-1b5ade5e0c1so9894507c88.1
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 13:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798581227; x=1799186027; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=McDqBv/nLdVnwFo0HxUwpazxgEOryXRH2HF+FjvRzAQ=;
 b=lk2zmdoqafwGGWmiEnl9eIXbp2V4h+ZfxON02gFmrgUrIT2WjvNyCpt3xyQoaVDMDj
 4oIhNJnICfI1x4vnvdF4ZHcuqLyWdR+mNn440JnFz5wFkMlpHjnmg1c3H4hswFM6LgBG
 /cRbSQpgSenBjyMLX7HYpGSt1650rPso8f3tJ5iann1y6+YEW1rambyFJ93af5o4B8+4
 B7QVbcRPuuoLvVxLgY6LXK1I+gwSIW/+5hDMWXVRGyUQntNNwLHILvz9wujArr0jHqam
 ysU/0nKbtcRttKdaFQpBzw1GAZlFhbOtgiMqCf+4MGjNOGkvuGgHZZOTiGIWyfEslmCF
 ykSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798581227; x=1799186027;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=McDqBv/nLdVnwFo0HxUwpazxgEOryXRH2HF+FjvRzAQ=;
 b=XYL0Tq0ZxaVPWvsBCekZ2s5oYF+ZuUoEhq4zw3RMDdaZRXUzTXb2bZldz45TwkBsKa
 0mT/Z5dB1ficj4e2MxVBCxQ03PTI7n2oUg4UMsW4ZYPpU4Z3+WDwRAiw3b4fYVkaQVAm
 FyZNJWfv/vLTNRMzvsHKwaVPt/lICmMyF22h2m4KBfG5h//u6voO5oeohEJS95pgKEyz
 Hoamk2BCHO1L5ipXYIYQYLwj+uRpb4IkSqc3qF2grtppSt5vBGs32xYyTv0LiX+vSiFZ
 75kiZdsNUYvCiiqlFGmsL85MBmzYyUb66KsV+s1q48hxvRecWGWp+ARIp7gSlns1CbVL
 UpjQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEp1tsYRfk1ACK4eQP8xKA5uQMbwTSJoZV947UH8cLf4pjSt8BDyCUb7JXuDFzngcEXtStget+CxVY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGKgVhWFa8bvBZ/A/V2s3GII+QjVm7N3by0QvJEldItalJLg+to
 z/6o4fOADXGiIed+gqcL2HuMl1v+6uyLR39PausXtLM0Yx2TVaWVV+Cy
X-Gm-Gg: AZFdTZdIbsMaakzI2guoWWFjPZ7MCPfeu7YJFrFAAkAKVuHNVu+QuwXFQ/XRsrvBx9l
 IlKOEqvjSbg9CstxLyMEwbS7+xUeSERsoPHDOBXLabIS/zg7IgQx7kKbP4EQQ+t8wogbZwGxdMD
 kO4dMBNN1N7XkFAUdaF4gNaL+/uI1VI8iIiPEm1/fW1BmMd0W9QqcKplq97S11WhTqiT0eIRZ+f
 L0ef+rzIXGF1S/YRcryfHeVkyNvFytWYgzgYbAHEhawEhJWcLoUT9+WqcB4A7CBJ1WbqoUKeERR
 xAHv3GABHm9zqdUJUihVuXQSztOOyQabxt1PM3/4DRE1w2mQyv28E8kCC6CKKePLDgdk/5jzESV
 HiYHmEUqDamnloKHSGAZKeDJ28SiaZ/5WShujtkgcA7sugfsv0wChMgAywy1/trUxNPa8e0KMGh
 /UXImmuZoac8CVjFSxkC9LOWrfWRglYod2qb2QqW6VtPSFu4k+os7mGOf37aHZcMT2Lqr5c4PKx
 RMOAIGkYM0Bb/WN8jY+Kl4kUYuQ38g8M+a0ZHg5m3JrXa1p2LQSyAHGITKOTLd4u0BnE5WGGbZw
 QoJB4/6xukdr5C7TAVnQlufu0z4gDjOuSQo+EAXbFWw1wCIuIo4VtxLHCR3TW4V4BexLHS/haz2
 gvFKz+TjV2B/7
X-Received: by 2002:a05:7300:6d95:b0:38a:45de:f6e0 with SMTP id
 5a478bee46e88-38b18231d6bmr34519969eec.6.1798581226405; 
 Tue, 29 Dec 2026 13:53:46 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1f6b7ad0sm66359840eec.12.2026.12.29.13.53.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 13:53:46 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org, olvaffe@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
 Wahid Khan <wahidzk0091@gmail.com>, stable@vger.kernel.org
Subject: [PATCH v8 3/4] drm: release the suspended state when the device is
 unregistered
Date: Wed, 30 Dec 2026 03:23:18 +0530
Message-ID: <20261229215320.3412961-4-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229215320.3412961-1-wahidzk0091@gmail.com>
References: <20261229215320.3412961-1-wahidzk0091@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

drm_mode_config_helper_suspend() keeps a duplicate of the modeset state in
dev->mode_config.suspend_state until drm_mode_config_helper_resume() uses
it. The state holds a reference on the drm_device. A device which fails to
resume, or which is removed while suspended, does not get that far, so the
reference stays and the drm_device is never released. virtio-gpu does this
when it cannot set up its virtqueues again.

Drop the state in drm_modeset_unregister_all(). Both drm_dev_unregister()
and drm_dev_unplug() get there, so this also covers drivers which do not
call drm_atomic_helper_shutdown() when they are removed.

Not every caller of drm_mode_config_helper_resume() is serialized against
unregistration, so take the pointer with xchg() on both sides. A suspend
which runs after the unregistration still leaves a state behind, as it
does today.

Fixes: 4e076c73e4f6 ("drm/atomic: Fix potential use-after-free in nonblocking commits")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/drm_mode_config.c    | 10 ++++++++++
 drivers/gpu/drm/drm_modeset_helper.c | 11 ++++++++---
 2 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/drm_mode_config.c b/drivers/gpu/drm/drm_mode_config.c
index 0d814424c69..ec786ff6a9b 100644
--- a/drivers/gpu/drm/drm_mode_config.c
+++ b/drivers/gpu/drm/drm_mode_config.c
@@ -72,10 +72,20 @@ int drm_modeset_register_all(struct drm_device *dev)
 
 void drm_modeset_unregister_all(struct drm_device *dev)
 {
+	struct drm_atomic_commit *state;
+
 	drm_connector_unregister_all(dev);
 	drm_encoder_unregister_all(dev);
 	drm_crtc_unregister_all(dev);
 	drm_plane_unregister_all(dev);
+
+	/*
+	 * A device which goes away while suspended is not resumed, and the
+	 * saved state holds a reference on it.
+	 */
+	state = xchg(&dev->mode_config.suspend_state, NULL);
+	if (state)
+		drm_atomic_commit_put(state);
 }
 
 /**
diff --git a/drivers/gpu/drm/drm_modeset_helper.c b/drivers/gpu/drm/drm_modeset_helper.c
index cca623eb23e..bf28cad7ea0 100644
--- a/drivers/gpu/drm/drm_modeset_helper.c
+++ b/drivers/gpu/drm/drm_modeset_helper.c
@@ -24,6 +24,7 @@
 
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_client_event.h>
+#include <drm/drm_drv.h>
 #include <drm/drm_fourcc.h>
 #include <drm/drm_framebuffer.h>
 #include <drm/drm_modeset_helper.h>
@@ -238,18 +239,22 @@ EXPORT_SYMBOL(drm_mode_config_helper_suspend);
  */
 int drm_mode_config_helper_resume(struct drm_device *dev)
 {
+	struct drm_atomic_commit *state;
 	int ret;
 
 	if (!dev)
 		return 0;
 
-	if (WARN_ON(!dev->mode_config.suspend_state))
+	/* drm_modeset_unregister_all() takes it too, when the device goes. */
+	state = xchg(&dev->mode_config.suspend_state, NULL);
+	if (!state) {
+		WARN_ON(!drm_dev_is_unplugged(dev));
 		return -EINVAL;
+	}
 
-	ret = drm_atomic_helper_resume(dev, dev->mode_config.suspend_state);
+	ret = drm_atomic_helper_resume(dev, state);
 	if (ret)
 		DRM_ERROR("Failed to resume (%d)\n", ret);
-	dev->mode_config.suspend_state = NULL;
 
 	drm_client_dev_resume(dev);
 
-- 
2.56.1

