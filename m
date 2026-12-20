Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01378606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 22:14:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eKwpv+dx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6863C10E91E;
	Sun, 20 Dec 2026 22:13:59 +0000 (UTC)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com
 [209.85.128.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE8C710ED37
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 22:13:33 +0000 (UTC)
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bce42696e3so33529645e9.0
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 14:13:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797804812; x=1798409612; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GJxrzePN1qZp4aLWQU+tKWaYRG9OtP/AHoE8romVf/s=;
 b=eKwpv+dx7a9Y6ySqJLX4QeIIXcNxRWT0cV/6ve0IapHqCfD8Ufqgl9bbuJUR3mwaT2
 bGaFqfkpAL3yHBiieN0KmI6oV2pyoZ17dS0Nw5SY1TQfjo4XM0kmZBvS1Ee5hwCx7sbw
 uV+w4d4yHqrq13+gDlwvytOdlzSrRdNgP0zc4J3PVPbzC5r2X2iyiopWGEsvnP/CI3Uq
 6mfnNp+/81sWg5uU+DhzmAU42N7kGihVans8ZVb7AMtEgFL/NBRHThEsO8CbiEgiafA5
 qyDuZj/oVABjjBC+aiM9mB4aDxaHbMxPZp0S9bCeZXtsACOQbSOELXHJ10LAYduxL4WS
 wqZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797804812; x=1798409612;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GJxrzePN1qZp4aLWQU+tKWaYRG9OtP/AHoE8romVf/s=;
 b=EL8HOZF7qEXADV6HEB+Ne5G7JeN9XYVPNHGG2aaXcQqmEHJN2aDAk3irDRUKpgKxsh
 ddKR+8pDRdgeOOGOoSF1cc6NcHY1Gkxk//g/6+T4/o588DeP2ntW0+0kD/DSZ+a403om
 LDQvn3ReIfPNR6BJ1Scdol8xOITtj7eVYmGj48iiyYn0ILcJ2vvgUInPWOz/sUUGJ9OC
 Kzr/dzdVSkLEgjhFM9G7E2/wvSnOI+TQqopSzfXdpgOhYxHh94OGZGcCvqvj4dysOThV
 M3qjd613JeLUtZTRk6HCSH8D1uhZo1377sdb3Jnyo54zd6BRh0mTFrbgyUJpKB9tB/hn
 7ktw==
X-Forwarded-Encrypted: i=1;
 AL+hErH2KhyRNi9h48hlAZbpkGIva8zD0TX+SDOiK6RxHOaHmxSxW+mw38/2dQTqJAKhvTx3A6MQfPYEp9c=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEdsktwXlU1BT3MLWiPNUuEdYQxgriFLF7lxOJ8m/b00w2j101n
 lP9U0PghU1o+wQrYyeIFWJX9IBgHrpdF0pbZOdZksShahFIAuVixk7mV
X-Gm-Gg: AZFdTZdzbtH+TEW/GJIH440z/+S/ugaliBKRzeoDcFmMGA8Oy1jzX8gVZDWp/SwviAl
 adfjiDkZ0MBJjJQPF/aTgbHnG1zswRAixROzcH4+K1Tmd65tieCBv3ZlsWwaaZzALx4GBIYM4S7
 9DjUH6d/PZtvIyEJvNOOEpMAjnlEoJXMW+Fysteuy9yZm76ppLucEF+ZKqa5Kx8/7Ky9abx6Jth
 kDSgR9lItUhFTiy4SSzpb748wEj3z5lERoKKIUisYqCaAbraIeLWzkvvushDBWVHlLvHJxGEPsO
 zX8I/xytYVc7JiWkHvdm1vSLX8OnVS0Io5WdggwIIuq9CLBA/blfF9ucdqcK1dQhGklTBeJIu+D
 OHj6H4Sy6nY1GCzcgoHarugFfynCLL2pFFSxjtDFctMkvimA7j/HdPsWfNaaVyICEXx4JzRBVaY
 y0r8VGclSJ2bFExG1+1vEJ/AEX5wFvobcnzRTr1Hl4APCFcjcY9EeSC/YnhpYZjYO28jhtLyYVe
 oUhe8/BtXHN4GUW1zVwDNkv0LynOj2Qy7Bkv5JO+FIyoaKQw0wafj3m2q8nsDSqTlWtg4cEnNJu
 +Cx+3lfHHuyXP9DE0nbr34m2xwwGQ7klcob0cVuXJ2fM7mPluA3zOSB/qji/yp/Fy9n6b5q3GtJ
 wtPErp+5+5FZ0yb2OxDXexB4pfiInzSHibknEuyCpn5MSWnUGfYf/nOlX2sw794yFQBuvmOLS
X-Received: by 2002:a05:600c:a00f:b0:4bc:1aec:987e with SMTP id
 5b1f17b1804b1-4bdb25585a5mr98855735e9.20.1797804812031; 
 Sun, 20 Dec 2026 14:13:32 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at.
 [80.108.121.211]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef02241455sm13305442f8f.23.2026.12.20.14.13.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 14:13:31 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sun, 20 Dec 2026 23:13:16 +0100
Subject: [PATCH v3 6/9] drm/etnaviv: Don't change the clock of a suspended GPU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-etnaviv-gpu-freq-trace-v3-6-87db5bb351af@igalia.com>
References: <20261220-etnaviv-gpu-freq-trace-v3-0-87db5bb351af@igalia.com>
In-Reply-To: <20261220-etnaviv-gpu-freq-trace-v3-0-87db5bb351af@igalia.com>
To: Lucas Stach <l.stach@pengutronix.de>, 
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 Christian Gmeiner <christian.gmeiner@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: kernel-dev@igalia.com, etnaviv@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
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
index 872e0cb61c9e..fb7013609ea0 100644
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
@@ -1720,11 +1723,11 @@ int etnaviv_gpu_wait_idle(struct etnaviv_gpu *gpu, unsigned int timeout_ms)
 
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
@@ -1788,7 +1791,8 @@ etnaviv_gpu_cooling_set_cur_state(struct thermal_cooling_device *cdev,
 	}
 
 	gpu->freq_scale = state;
-	if (!pm_runtime_suspended(gpu->dev))
+	/* a suspended or not yet reset GPU picks up freq_scale later */
+	if (gpu->state >= ETNA_GPU_STATE_RESET)
 		etnaviv_gpu_update_clock(gpu);
 	mutex_unlock(&gpu->lock);
 
@@ -1877,7 +1881,11 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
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
@@ -1893,6 +1901,8 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 
 	gpu->drm = NULL;
 	xa_destroy(&gpu->user_fences);
+
+	mutex_unlock(&gpu->lock);
 }
 
 static const struct component_ops gpu_ops = {
@@ -2024,10 +2034,11 @@ static int etnaviv_gpu_rpm_suspend(struct device *dev)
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

