Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C232606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 00:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bx/HvsNH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AF7E910E828;
	Wed, 30 Dec 2026 00:42:20 +0000 (UTC)
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com
 [209.85.215.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3A62E10E1CA
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 00:42:08 +0000 (UTC)
Received: by mail-pg1-f170.google.com with SMTP id
 41be03b00d2f7-ce46f965939so1262909a12.2
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 16:42:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798591328; x=1799196128; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aSGAKDO3tkU3zXZa/Y1uzKf7rbn8qEjRJqNx8ASdPjk=;
 b=bx/HvsNHWhiybcQWkn8Wq4vVECKkQUhAMg/NyGSkpRZ2JaTpA9HSJAiLnj8BXaDMv6
 +pkHNw1b6I1P8O88vLusPZYfyGb1iyoJPnn240y6s3x4XTynZDg9awQTcTRqUSflMVlg
 7lzUVAIFGn0J2wZCOSl3/bnawpBQVpZYbcVBwBjhJlRTED54hfk0c43PVIhN5If/raZc
 xpFrU/ps7bRnat4uflk5WSLqmjhuSx6AjEJ7EorMz8bC0lMn97hMAr4XPZHtlcOMFkbk
 fS2GUKI1PBR+XiTbf9UmEi/XTaVrfctPSDSG2ZxTnvf2o6Ba7/EDNJazGbPkzkj4nIVR
 3BVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798591328; x=1799196128;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=aSGAKDO3tkU3zXZa/Y1uzKf7rbn8qEjRJqNx8ASdPjk=;
 b=uwdDcduwM8E414+kUHAiAVEKYXO//pi12gZzvhWq5zOnHvjgYp32AFdiVY89VnL/6s
 1y2WZIDR0GcR7ZRv6brzoHDfvyv3SX458TYZJPVPaMxAI6esaJboAehXcd2bLUm24vlZ
 GKSQA9rFem4MYY3Lu85KzHTUwZPu0Of2NsdmNoWXHkeWpH0S7rOS7q+1SfUx4T33hL4T
 FIBuwFh826YyuGUbkUfMN6Sy85B+KCh3e0434hyMTLlK+IJ4oNRHmEjMMQHsS1dkrkx8
 Zbz+sk8H4VVRGyKCzatl525rWSrEQ2XGqQopaIsFSRIZAxisVDMRccFARaPnmS9I8Fp2
 LFPQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHXVo/+v67BsktasJVuEvCXx42cCRogX++He3GJj51tyQMmBISkzvtLYFLf6+jyRDfzaRGfb1nO0/k=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEXfYN2uU2WZr43DJjlZAZtzYX0YoAtBTemzBekbBK8mPACkeE+
 zirEkDrWNUXirl6+gl6/RDjun+bkKjswDPvUcPrJCwjDPg7Sisy0+pVY
X-Gm-Gg: AZFdTZeJ72ofdpW1FcCj9UbzoA7JOjNnMEwIkXfryUE/4RxvhieskJQ9eDbxjlVQTvy
 ECVjx2ki3CfYfJv/56vMzRDgOr2TU+v5Lj0KFzwdYp5aKvp8mHKHmaLjJY8Tl4GALYHyhYbnXeO
 n6Z7qvv6fIcrUWFpUmc+FPJhBthDKzHXOMHrRxxopTbpzONZqEMzEHdwOWubEVPciwb6a9N5kPp
 V2vJ9D9AbkHUqsWASeN/1DLSeVqokiDtE3zVWSTpblALzuThQD93uUAjX07nK9esc4JWrTPVsdA
 FrapyOrwdSzQUm97qLNvbkSYjGnmHVhSQaPdhKBbeh+vzJ3MRmNnQOAxl6ObOY1osPHodSnz3V+
 UYr53LAnSx8IxXxp9qo0UGfu38M4YUwKbfSId8o/4CICGa8d5mlD/1HmhuUq1fKiT5JpfHORY0S
 YixdB5mWBssQtBb1LzDGWqyq1OAL9osTpE58AS50rCeM15vKbOShT7nLpHiEY9AGkkLzxd9EaQW
 yeOzF3Dr+E1V4xgXe0/1MkPR4glDOeOAMst3neLV6eUrYKLcmQ3ApJ8sfJ2+8SeNvucpv4i8KhG
 1esgvrh8ZKVOMR+JePBFXV8vwcaEy08pLJI1FAeZ5+993usu4EhrFCGtqEu02vEucKLhGyTjblI
 Q825OXrI6QoCf
X-Received: by 2002:a05:6a21:8203:b0:3e2:8f64:e500 with SMTP id
 adf61e73a8af0-430dda185a2mr22285719637.62.1798591327538; 
 Tue, 29 Dec 2026 16:42:07 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce4a0993963sm2669604a12.3.2026.12.29.16.42.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 16:42:07 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org, olvaffe@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
 Wahid Khan <wahidzk0091@gmail.com>, stable@vger.kernel.org
Subject: [PATCH v10 3/4] drm/virtio: release the suspended state on unbind
Date: Wed, 30 Dec 2026 06:11:40 +0530
Message-ID: <20261230004141.3556022-4-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230004141.3556022-1-wahidzk0091@gmail.com>
References: <20261230004141.3556022-1-wahidzk0091@gmail.com>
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
resume, or which is removed while suspended, does not get that far, so
unbinding the driver leaves the reference in place and the drm_device is
never released.

Add drm_mode_config_helper_discard_state(), which keeps suspend_state
private to the helpers, and call it from virtio_gpu_remove().

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/drm_modeset_helper.c | 24 ++++++++++++++++++++++++
 drivers/gpu/drm/virtio/virtgpu_drv.c |  6 ++++++
 include/drm/drm_modeset_helper.h     |  1 +
 3 files changed, 31 insertions(+)

diff --git a/drivers/gpu/drm/drm_modeset_helper.c b/drivers/gpu/drm/drm_modeset_helper.c
index cca623eb23e..d78853668a1 100644
--- a/drivers/gpu/drm/drm_modeset_helper.c
+++ b/drivers/gpu/drm/drm_modeset_helper.c
@@ -22,6 +22,7 @@
 
 #include <linux/export.h>
 
+#include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_client_event.h>
 #include <drm/drm_fourcc.h>
@@ -262,3 +263,26 @@ int drm_mode_config_helper_resume(struct drm_device *dev)
 	return ret;
 }
 EXPORT_SYMBOL(drm_mode_config_helper_resume);
+
+/**
+ * drm_mode_config_helper_discard_state - drop the state saved by suspend
+ * @dev: DRM device
+ *
+ * drm_mode_config_helper_suspend() keeps the modeset state, and with it a
+ * reference on @dev, for drm_mode_config_helper_resume(). A driver whose
+ * device can go away without having been resumed calls this when the device
+ * is removed. It does nothing if there is no saved state.
+ *
+ * The caller must not run concurrently with suspend or resume.
+ */
+void drm_mode_config_helper_discard_state(struct drm_device *dev)
+{
+	struct drm_atomic_commit *state = dev->mode_config.suspend_state;
+
+	if (!state)
+		return;
+
+	dev->mode_config.suspend_state = NULL;
+	drm_atomic_commit_put(state);
+}
+EXPORT_SYMBOL(drm_mode_config_helper_discard_state);
diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index 196003a57a9..d2f3c36eb0e 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.c
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
@@ -142,6 +142,12 @@ static void virtio_gpu_remove(struct virtio_device *vdev)
 	if (drm_core_check_feature(dev, DRIVER_ATOMIC))
 		drm_atomic_helper_shutdown(dev);
 
+	/*
+	 * A failed resume leaves the state saved by suspend behind, which
+	 * holds a reference on the device.
+	 */
+	drm_mode_config_helper_discard_state(dev);
+
 	virtio_gpu_deinit(dev);
 	drm_dev_put(dev);
 }
diff --git a/include/drm/drm_modeset_helper.h b/include/drm/drm_modeset_helper.h
index 7e3d4c5a7f6..68d8b977492 100644
--- a/include/drm/drm_modeset_helper.h
+++ b/include/drm/drm_modeset_helper.h
@@ -42,5 +42,6 @@ int drm_crtc_init(struct drm_device *dev, struct drm_crtc *crtc,
 
 int drm_mode_config_helper_suspend(struct drm_device *dev);
 int drm_mode_config_helper_resume(struct drm_device *dev);
+void drm_mode_config_helper_discard_state(struct drm_device *dev);
 
 #endif
-- 
2.56.1

