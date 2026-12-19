Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC315606A334
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 21:39:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G6T2foBN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AB36910EC64;
	Sat, 19 Dec 2026 21:39:41 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4F98E10E7CF
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 21:39:33 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bd8494ac86so17081965e9.1
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 13:39:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797716372; x=1798321172; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DU0x+Dl6Pa39RiqYS3CEVxoZLBJ8cAm4rhbhx355+tE=;
 b=G6T2foBNsZhKpHuHKr2q4WJF1YJEILOxAWAnkUeCFmu/KI3jowdVGo+P6sUmbiS3KY
 dKUou9zHkGQ7x+l2opa6Q4vvQILOdDYNKtF0C4mj27VBThc/rJ5LOaPKMurtJ8mHO2j1
 1KijqLhrwd7O2skz/9NAK/azX+dRbnjoeJHapsda5UeAdsS9hZ34uXH7Y8NH4QHH20Hv
 zVkjTxY7UQ8yh+A1BOYJVcfokkTIc8A01YOl1b934aQhc8jfyki1Kz2AWp0X5+NHhae0
 uUOJwwKTuflEZ1V43Lg/W30pjMV2k6RAcjVOthqwNt0JiK3f4OVorz1UeRwtc8aJ7ujK
 45rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797716372; x=1798321172;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DU0x+Dl6Pa39RiqYS3CEVxoZLBJ8cAm4rhbhx355+tE=;
 b=hf6lR2U9sZlJ83T87kfs8vbM0yYgpWDgs6p+VKhHX6UGgpvtMbbYDJt+I9GG/JfUcs
 8ZMnIeZ+83AnbzzB2xBJOQjqPl/GDP6IY1frEFSL3imavlXSAReL/51FBpMR1ep2RwPR
 P6qB8Y2rqU0PVMKMeUetxoysOQcbOJxsS3C8EoH6Z+OOUaIRoLIc+EwY97GoyAHNiRW9
 0Tie9IrMX8v5CxOvvUYFzm902GV+2vp48DFgn/xkOm88c8hPwk1AZvXgMWCa8u9GFaF+
 66xYGnG/J+WI93JXHVJj30TOpzYRWTp+hqjGA4KLpuniHfx+uhGWXY77Bqszjm1GNjIM
 Q/JQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGse68MTrSSf1eTiRYDvgyg0yKfKPbBqzmuM23feKZ7GmRBYDg+251c4KWUsaVXs6ngy30TG9kVyyM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHgVjNWjUVZm6WlyP433lhTVw9OhdkmTx0Qjl4KYqiVfZQND/aX
 X75g9I+ksDn+x10hIEKXd++U4mY0K6MOMn6QhFSJiUKh8vlOIsA53TYT
X-Gm-Gg: AZFdTZdVCWPIRS8N6PBZOJ+eAKFdsFvzbl7WHCrVdf+2xjVzgogT9ftNLg55qqvUFeK
 UiHwSUcDD4UussefGxhS39xcGR4N7yQmek4uzywHV+I1OaX8BWGOThONc8h1NYp/9U/buLTauda
 5MZgbWS8WFhMBo3n0EXV+OeQgzLI9DEdb8bzQMQjyG8nakp2AE83X6jdDY4o10BQQSNXvhD1g2m
 ukkMtMeH/7/fKq7iNN1mdBhIWP2/PPWVbQKlTSAPnZ4pvwi93/ewVOD3L/D3YGBytgktqWXHdp8
 a0ijj/n1KRQD1qFy1Z/F+RNpNG+zeyOKi/AUNsEth0ufb9hQirJ5kJ4BKgSmOp5aBYURoNQ1cWA
 wLyriTclv/ncbFDC2MX3m+Pg/v+zKAvf0D75T1JLY1X44eMRhmjBvfRhwzvkGQCxdp/hO2ZSDnx
 B4zkLR4CrMKibKwQJg/OzVEc+fQ7GiAOZgf32yc3KUcdZvWlQzutUuIbG69NyJAaxnriTfJnsKY
 LuiK6SQPkZLDZX0mAYjLmK2dtn6RZ42L67lnrWiEk2OKx7ScDhmOxY61Ko9C2jbxArKYBgBBqvh
 LY+pbG54k/GpYG1Vu4tb6vJipm1QCi2/afzcrpPTl2AUVldRPMnhMUZOSwLkWyqp1B30rt3rMZ4
 Y87w0OeCgrrjawiyBdsfbIFDBuFnupXoq+44JJvJcU3RivzPeoCT8LOejwcZM2NNYvcTd/+8I
X-Received: by 2002:a05:600c:440f:b0:4bd:bba8:3ca1 with SMTP id
 5b1f17b1804b1-4bdbba83d48mr988075e9.3.1797716371629; 
 Sat, 19 Dec 2026 13:39:31 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at.
 [80.108.121.211]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4ed232sm85790225e9.10.2026.12.19.13.39.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 13:39:30 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sat, 19 Dec 2026 22:39:15 +0100
Subject: [PATCH v2 4/7] drm/etnaviv: Don't change the clock of a suspended GPU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-etnaviv-gpu-freq-trace-v2-4-3cbae1b35172@igalia.com>
References: <20261219-etnaviv-gpu-freq-trace-v2-0-3cbae1b35172@igalia.com>
In-Reply-To: <20261219-etnaviv-gpu-freq-trace-v2-0-3cbae1b35172@igalia.com>
To: Lucas Stach <l.stach@pengutronix.de>, 
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 Christian Gmeiner <christian.gmeiner@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: kernel-dev@igalia.com, etnaviv@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Christian Gmeiner <cgmeiner@igalia.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christian Gmeiner <cgmeiner@igalia.com>

pm_runtime_suspended(..) only looks at the runtime PM status and takes
no reference. It returns false while a suspend or resume is in flight,
and nothing stops a suspend from starting right after the check. So the
cooling device can write the clock while the GPU turns its clocks off.

Check gpu->state under gpu->lock instead. The state is RESET or higher
only after the runtime resume or the init reset has programmed the
clock. A GPU that is suspended or not reset yet only stores the new
scale, and the next resume or the init reset applies it.

The state must only change under gpu->lock. Then a cooling request that
has passed the check finishes its clock write before the state goes
down. etnaviv_gpu_init(..) holds the lock for the whole init,
etnaviv_gpu_rpm_suspend(..) also across the hardware suspend, and
etnaviv_gpu_unbind(..) after the runtime suspend. Only the IRQ handler
still sets FAULT without it, which keeps the state at RESET or higher.

Fixes: bcdfb5e56dc5 ("drm/etnaviv: add etnaviv cooling device")
Cc: stable@vger.kernel.org # 6.6+
Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
---
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index 3e35516c870e..eacc497e6b36 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -842,6 +842,8 @@ int etnaviv_gpu_init(struct etnaviv_gpu *gpu)
 		goto pm_put;
 	}
 
+	mutex_lock(&gpu->lock);
+
 	ret = etnaviv_gpu_reset_deassert(gpu);
 	if (ret) {
 		dev_err(gpu->dev, "GPU reset deassert failed\n");
@@ -941,8 +943,8 @@ int etnaviv_gpu_init(struct etnaviv_gpu *gpu)
 		complete(&gpu->event_free);
 
 	/* Now program the hardware */
-	mutex_lock(&gpu->lock);
 	etnaviv_gpu_hw_init(gpu);
+
 	mutex_unlock(&gpu->lock);
 
 	pm_runtime_mark_last_busy(gpu->dev);
@@ -953,6 +955,7 @@ int etnaviv_gpu_init(struct etnaviv_gpu *gpu)
 fail:
 	/* the init failed, treat the GPU as in an unknown state */
 	gpu->state = ETNA_GPU_STATE_UNKNOWN;
+	mutex_unlock(&gpu->lock);
 	pm_runtime_mark_last_busy(gpu->dev);
 pm_put:
 	pm_runtime_put_autosuspend(gpu->dev);
@@ -1716,11 +1719,11 @@ int etnaviv_gpu_wait_idle(struct etnaviv_gpu *gpu, unsigned int timeout_ms)
 
 static void etnaviv_gpu_hw_suspend(struct etnaviv_gpu *gpu)
 {
+	lockdep_assert_held(&gpu->lock);
+
 	if (gpu->state == ETNA_GPU_STATE_RUNNING) {
 		/* Replace the last WAIT with END */
-		mutex_lock(&gpu->lock);
 		etnaviv_buffer_end(gpu);
-		mutex_unlock(&gpu->lock);
 
 		/*
 		 * We know that only the FE is busy here, this should
@@ -1784,7 +1787,8 @@ etnaviv_gpu_cooling_set_cur_state(struct thermal_cooling_device *cdev,
 	}
 
 	gpu->freq_scale = state;
-	if (!pm_runtime_suspended(gpu->dev))
+	/* a suspended or not yet reset GPU picks up freq_scale later */
+	if (gpu->state >= ETNA_GPU_STATE_RESET)
 		etnaviv_gpu_update_clock(gpu);
 	mutex_unlock(&gpu->lock);
 
@@ -1873,7 +1877,11 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 	if (IS_ENABLED(CONFIG_PM)) {
 		pm_runtime_get_sync(gpu->dev);
 		pm_runtime_put_sync_suspend(gpu->dev);
-	} else {
+	}
+
+	mutex_lock(&gpu->lock);
+
+	if (!IS_ENABLED(CONFIG_PM)) {
 		etnaviv_gpu_hw_suspend(gpu);
 		etnaviv_gpu_clk_disable(gpu);
 	}
@@ -1889,6 +1897,8 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 
 	gpu->drm = NULL;
 	xa_destroy(&gpu->user_fences);
+
+	mutex_unlock(&gpu->lock);
 }
 
 static const struct component_ops gpu_ops = {
@@ -2020,10 +2030,11 @@ static int etnaviv_gpu_rpm_suspend(struct device *dev)
 		return -EBUSY;
 	}
 
+	mutex_lock(&gpu->lock);
 	etnaviv_gpu_hw_suspend(gpu);
-
 	if (gpu->state > ETNA_GPU_STATE_IDENTIFIED)
 		gpu->state = ETNA_GPU_STATE_IDENTIFIED;
+	mutex_unlock(&gpu->lock);
 
 	return etnaviv_gpu_clk_disable(gpu);
 }

-- 
2.56.1

