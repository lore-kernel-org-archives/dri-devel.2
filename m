Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B55606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=poorly.run header.i=@poorly.run header.a=rsa-sha256 header.s=google header.b=RLZIDNyW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D73610E905;
	Thu, 10 Dec 2026 15:26:14 +0000 (UTC)
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com
 [209.85.221.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A371B10E905
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:26:08 +0000 (UTC)
Received: by mail-vk1-f172.google.com with SMTP id
 71dfb90a1353d-5f04c29b1aaso420225e0c.2
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 07:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=poorly.run; s=google; t=1796916367; x=1797521167; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=0iTbsPzX85akczWD0KuoXj7dYIVDjQIopTlll9h47kg=;
 b=RLZIDNyWCeURFdkrlYobDhRA1hJWw9r4IqxON7gyMoOMs/NHIdLEzoAtg9+8Cvs/Ty
 ibkDZzPvjqLLEWqGGUKHXFvMPJjBOgu+TH6zLROXx0v5daWjjclpKUNR/Z6cZ81LBenq
 ND/toc3idNryYk2H095l2GvPMpR8d4k2uNRcCwZyBc1IZhAUUM+1P1jjXmHAkFJBJETr
 hNbpuEgRflQsLOKVnLra8hjKyZl1l+6wIImtrzj5xrajHZxcn39TBkdQtRO9JOTkNiE0
 bA0YDX3JFljLTfwXPTNkNNMGKEnfhiAyZVFnseILqiZaLNiyE5BM4dDc9499cNjUXp8Q
 yBqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796916367; x=1797521167;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0iTbsPzX85akczWD0KuoXj7dYIVDjQIopTlll9h47kg=;
 b=pU9XMtGpssSl3YCGujyA/3DqqJuIu9dwY+qz+J4XuyQp1LiCHPrXk+r9D1chHF17Ft
 j2ulZsOrOdm8590PMi7QsSO62dmi3/geg+NDhoZHarH12xssRIf1Lg04FaNRdCosGukj
 W2oKuFVaa0i/pxBNjRc6UKRH4/NGrZ1suO+W4pporLFAVfGMgF3mt5wrlBJ/pwzCGjJc
 VaSYAwmdxdhTiAxKQ0Q5P2++yurhZZWsTVNDw9vNQsZz/n1bQfTzrzuoK23jkh3U0rj9
 nYkzymoPY5TFDDOIykEdb3qAKjbjPRFTF/dQJcZkW85eC4wX3/kpa0eMq6YUkp9COpG3
 RtUQ==
X-Gm-Message-State: AB4q+uHuUj3bE1FdBTDyO9GdL1KyPsbnwVteMj2NbMMMbgvAgzCZv817
 tKtRB/7uxoVksJZg68a9qd4AaQ6DeVSVlcKiBTyd2hEmFW9XhwHJ7Ido2hjEWh4HQwQ2fNUlbp5
 exHVWp8U=
X-Gm-Gg: AZFdTZdiV5gEaQ+zdVOyEyII7WBD7RmV193wCcfGGu1p3ySnhS1JFy20o88yococymu
 U4oW3lAVswBEciORp+jc/sWarHauQazWE0Vea6k/qIsvMkkrNCMqFIjFE0UpySWKY7LCT5ONyqW
 7surh2LZ7sdGtgy48zkNPW5AVm501AsiuTED/QiEKlFYL40d6G6u7C8f5UkNYd8SzNnUed2/dD/
 /i+OGoAOdjL7M7V+wy1a30pSpXXZ4LZSj6b4PmqhAv166HbabcAn50KjvctvUs1o3Q1ZPV8+jes
 tzgoMTW95EoW7RFGrGPazhs7//TZDVAy4rb0SO/x2BvH82PYF0avBP28w6Ue7popWZLegoe4Yub
 61CgD5Iy63Rk+QBRBjUt0X+e8wzm4wN+9ec7bMJtcQDh/Vol7wGYtVbYNP36yaKhMm5KEWoSu6Z
 JRsyPw2Stio4Oz4LPvWDgZBsRtYrG+7764OX1qKGyPnGLYZtRZs6vwN+bfQro1FosHDKpLKWH5K
 HKjL/jyl4Sdc892L3he+0iCPYxDgEQr2onnhbyCZPfJcdb3EQ0cXhmPlMiAzWtU2tzBVH8GrCWl
 gqV5pCjk3/z0/31NRsctzJscK7z938eMTTKB/RbSRFR+HdA7wmd2T0R5meHdTjalVLY3HnMJGQG
 uF2i9
X-Received: by 2002:a05:6122:e44d:b0:5f0:4e7b:1d40 with SMTP id
 71dfb90a1353d-5f0532cf74cmr3511466e0c.8.1796916367330; 
 Thu, 10 Dec 2026 07:26:07 -0800 (PST)
Received: from localhost (15.216.85.34.bc.googleusercontent.com.
 [34.85.216.15]) by smtp.gmail.com with ESMTPSA id
 a1e0cc1a2514c-9a110020b8csm1872438241.2.2026.12.10.07.26.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 07:26:06 -0800 (PST)
From: Sean Paul <sean@poorly.run>
To: dri-devel@lists.freedesktop.org
Cc: Sean Paul <seanpaul@google.com>, stable@vger.kernel.org,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
Subject: [PATCH] drm/probe-helper: prevent output_poll_work race on poll_fini
Date: Thu, 10 Dec 2026 10:25:43 -0500
Message-ID: <20261210152606.1128442-1-sean@poorly.run>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Sean Paul <seanpaul@google.com>

drm_kms_helper_poll_fini() calls drm_kms_helper_poll_disable() to
cancel output_poll_work before clearing dev->mode_config.poll_enabled.
Concurrently, drm_helper_probe_single_connector_modes() (holding
dev->mode_config.mutex), output_poll_execute(), or
drm_kms_helper_poll_reschedule() can observe poll_enabled or
poll_running still set and re-schedule output_poll_work after
cancel_delayed_work_sync() returns, leaving an active delayed work
timer embedded in struct drm_device after the device is freed.

Split out __drm_kms_helper_poll_disable() so drm_kms_helper_poll_fini()
can clear poll_enabled before cancelling output_poll_work without
triggering the uninitialized-polling warning in
drm_kms_helper_poll_disable(), while preserving suspend/resume behavior.
Acquire dev->mode_config.mutex when clearing poll_enabled in
drm_kms_helper_poll_fini() (unlocking it before disabling HPD and
cancelling output_poll_work to avoid deadlocking with
output_poll_execute()), and serialize output_poll_work scheduling and
poll state transitions under a per-device leaf spinlock
(mode_config.poll_work_lock).

Fixes: d33a54e3991d ("drm/probe_helper: sort out poll_running vs poll_enabled")
Cc: stable@vger.kernel.org
Signed-off-by: Sean Paul <seanpaul@google.com>
---
 drivers/gpu/drm/drm_mode_config.c  |  1 +
 drivers/gpu/drm/drm_probe_helper.c | 91 ++++++++++++++++++++++++------
 include/drm/drm_mode_config.h      |  8 +++
 3 files changed, 83 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/drm_mode_config.c b/drivers/gpu/drm/drm_mode_config.c
index 0d814424c698..5d0e2309234c 100644
--- a/drivers/gpu/drm/drm_mode_config.c
+++ b/drivers/gpu/drm/drm_mode_config.c
@@ -658,6 +658,7 @@ int drmm_mode_config_init(struct drm_device *dev)
 	idr_init_base(&dev->mode_config.tile_idr, 1);
 	ida_init(&dev->mode_config.connector_ida);
 	spin_lock_init(&dev->mode_config.connector_list_lock);
+	spin_lock_init(&dev->mode_config.poll_work_lock);
 
 	init_llist_head(&dev->mode_config.connector_free_list);
 	INIT_WORK(&dev->mode_config.connector_free_work, drm_connector_free_work_fn);
diff --git a/drivers/gpu/drm/drm_probe_helper.c b/drivers/gpu/drm/drm_probe_helper.c
index 856b40fdaac4..d063fdc100c3 100644
--- a/drivers/gpu/drm/drm_probe_helper.c
+++ b/drivers/gpu/drm/drm_probe_helper.c
@@ -31,6 +31,7 @@
 
 #include <linux/export.h>
 #include <linux/moduleparam.h>
+#include <linux/spinlock.h>
 
 #include <drm/drm_bridge.h>
 #include <drm/drm_client_event.h>
@@ -268,6 +269,8 @@ static void reschedule_output_poll_work(struct drm_device *dev)
 {
 	unsigned long delay = DRM_OUTPUT_POLL_PERIOD;
 
+	lockdep_assert_held(&dev->mode_config.poll_work_lock);
+
 	if (dev->mode_config.delayed_event)
 		/*
 		 * FIXME:
@@ -304,15 +307,23 @@ static void reschedule_output_poll_work(struct drm_device *dev)
  */
 void drm_kms_helper_poll_enable(struct drm_device *dev)
 {
+	unsigned long flags;
+	bool poll;
+
 	if (drm_WARN_ON_ONCE(dev, !dev->mode_config.poll_enabled) ||
 	    !drm_kms_helper_poll || dev->mode_config.poll_running)
 		return;
 
-	if (drm_kms_helper_enable_hpd(dev) ||
-	    dev->mode_config.delayed_event)
-		reschedule_output_poll_work(dev);
+	poll = drm_kms_helper_enable_hpd(dev);
 
-	dev->mode_config.poll_running = true;
+	spin_lock_irqsave(&dev->mode_config.poll_work_lock, flags);
+	if (dev->mode_config.poll_enabled) {
+		if (poll || dev->mode_config.delayed_event)
+			reschedule_output_poll_work(dev);
+
+		dev->mode_config.poll_running = true;
+	}
+	spin_unlock_irqrestore(&dev->mode_config.poll_work_lock, flags);
 }
 EXPORT_SYMBOL(drm_kms_helper_poll_enable);
 
@@ -334,8 +345,12 @@ EXPORT_SYMBOL(drm_kms_helper_poll_enable);
  */
 void drm_kms_helper_poll_reschedule(struct drm_device *dev)
 {
-	if (dev->mode_config.poll_running)
+	unsigned long flags;
+
+	spin_lock_irqsave(&dev->mode_config.poll_work_lock, flags);
+	if (dev->mode_config.poll_enabled && dev->mode_config.poll_running)
 		reschedule_output_poll_work(dev);
+	spin_unlock_irqrestore(&dev->mode_config.poll_work_lock, flags);
 }
 EXPORT_SYMBOL(drm_kms_helper_poll_reschedule);
 
@@ -626,6 +641,8 @@ int drm_helper_probe_single_connector_modes(struct drm_connector *connector,
 	 * check here, and if anything changed start the hotplug code.
 	 */
 	if (old_status != connector->status) {
+		unsigned long flags;
+
 		drm_dbg_kms(dev, "[CONNECTOR:%d:%s] status updated from %s to %s\n",
 			    connector->base.id, connector->name,
 			    drm_get_connector_status_name(old_status),
@@ -638,10 +655,12 @@ int drm_helper_probe_single_connector_modes(struct drm_connector *connector,
 		 * disable itself again.
 		 */
 		dev->mode_config.delayed_event = true;
+		spin_lock_irqsave(&dev->mode_config.poll_work_lock, flags);
 		if (dev->mode_config.poll_enabled)
 			mod_delayed_work(system_percpu_wq,
 					 &dev->mode_config.output_poll_work,
 					 0);
+		spin_unlock_irqrestore(&dev->mode_config.poll_work_lock, flags);
 	}
 
 	/*
@@ -781,8 +800,13 @@ static void output_poll_execute(struct work_struct *work)
 
 	if (!drm_kms_helper_poll) {
 		if (dev->mode_config.poll_running) {
+			unsigned long flags;
+
 			drm_kms_helper_disable_hpd(dev);
+
+			spin_lock_irqsave(&dev->mode_config.poll_work_lock, flags);
 			dev->mode_config.poll_running = false;
+			spin_unlock_irqrestore(&dev->mode_config.poll_work_lock, flags);
 		}
 
 		scoped_guard(mutex, &dev->mode_config.mutex) {
@@ -797,8 +821,8 @@ static void output_poll_execute(struct work_struct *work)
 	}
 
 	if (!mutex_trylock(&dev->mode_config.mutex)) {
-		schedule_delayed_work(delayed_work, DRM_OUTPUT_POLL_PERIOD);
-		return;
+		repoll = true;
+		goto out;
 	}
 
 	drm_connector_list_iter_begin(dev, &conn_iter);
@@ -869,11 +893,19 @@ static void output_poll_execute(struct work_struct *work)
 
 	mutex_unlock(&dev->mode_config.mutex);
 
+out:
 	if (changed)
 		drm_client_dev_hotplug(dev);
 
-	if (repoll)
-		schedule_delayed_work(delayed_work, DRM_OUTPUT_POLL_PERIOD);
+	if (repoll) {
+		unsigned long flags;
+
+		spin_lock_irqsave(&dev->mode_config.poll_work_lock, flags);
+		if (dev->mode_config.poll_enabled)
+			schedule_delayed_work(delayed_work,
+					      DRM_OUTPUT_POLL_PERIOD);
+		spin_unlock_irqrestore(&dev->mode_config.poll_work_lock, flags);
+	}
 }
 
 /**
@@ -896,6 +928,20 @@ bool drm_kms_helper_is_poll_worker(void)
 }
 EXPORT_SYMBOL(drm_kms_helper_is_poll_worker);
 
+static void __drm_kms_helper_poll_disable(struct drm_device *dev)
+{
+	unsigned long flags;
+
+	if (dev->mode_config.poll_running)
+		drm_kms_helper_disable_hpd(dev);
+
+	cancel_delayed_work_sync(&dev->mode_config.output_poll_work);
+
+	spin_lock_irqsave(&dev->mode_config.poll_work_lock, flags);
+	dev->mode_config.poll_running = false;
+	spin_unlock_irqrestore(&dev->mode_config.poll_work_lock, flags);
+}
+
 /**
  * drm_kms_helper_poll_disable - disable output polling
  * @dev: drm_device
@@ -918,12 +964,7 @@ void drm_kms_helper_poll_disable(struct drm_device *dev)
 	if (drm_WARN_ON(dev, !dev->mode_config.poll_enabled))
 		return;
 
-	if (dev->mode_config.poll_running)
-		drm_kms_helper_disable_hpd(dev);
-
-	cancel_delayed_work_sync(&dev->mode_config.output_poll_work);
-
-	dev->mode_config.poll_running = false;
+	__drm_kms_helper_poll_disable(dev);
 }
 EXPORT_SYMBOL(drm_kms_helper_poll_disable);
 
@@ -948,8 +989,13 @@ EXPORT_SYMBOL(drm_kms_helper_poll_disable);
  */
 void drm_kms_helper_poll_init(struct drm_device *dev)
 {
+	unsigned long flags;
+
 	INIT_DELAYED_WORK(&dev->mode_config.output_poll_work, output_poll_execute);
+
+	spin_lock_irqsave(&dev->mode_config.poll_work_lock, flags);
 	dev->mode_config.poll_enabled = true;
+	spin_unlock_irqrestore(&dev->mode_config.poll_work_lock, flags);
 
 	drm_kms_helper_poll_enable(dev);
 }
@@ -961,12 +1007,23 @@ EXPORT_SYMBOL(drm_kms_helper_poll_init);
  */
 void drm_kms_helper_poll_fini(struct drm_device *dev)
 {
+	unsigned long flags;
+	bool poll_enabled;
+
 	if (!dev->mode_config.poll_enabled)
 		return;
 
-	drm_kms_helper_poll_disable(dev);
-
+	mutex_lock(&dev->mode_config.mutex);
+	spin_lock_irqsave(&dev->mode_config.poll_work_lock, flags);
+	poll_enabled = dev->mode_config.poll_enabled;
 	dev->mode_config.poll_enabled = false;
+	spin_unlock_irqrestore(&dev->mode_config.poll_work_lock, flags);
+	mutex_unlock(&dev->mode_config.mutex);
+
+	if (!poll_enabled)
+		return;
+
+	__drm_kms_helper_poll_disable(dev);
 }
 EXPORT_SYMBOL(drm_kms_helper_poll_fini);
 
diff --git a/include/drm/drm_mode_config.h b/include/drm/drm_mode_config.h
index 545a5b684acc..75906e0467f0 100644
--- a/include/drm/drm_mode_config.h
+++ b/include/drm/drm_mode_config.h
@@ -562,6 +562,14 @@ struct drm_mode_config {
 	bool delayed_event;
 	struct delayed_work output_poll_work;
 
+	/**
+	 * @poll_work_lock:
+	 *
+	 * Spinlock protecting @output_poll_work scheduling and @poll_enabled /
+	 * @poll_running state transitions.
+	 */
+	spinlock_t poll_work_lock;
+
 	/**
 	 * @blob_lock:
 	 *
-- 
Sean Paul, Software Engineer, Google / Chromium OS

