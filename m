Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A24606A6A2
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 21:39:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SkCS4HU+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 90BFE10EC56;
	Sat, 19 Dec 2026 21:39:35 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3345810E85A
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 21:39:29 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-49412eb1474so1999356f8f.3
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 13:39:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797716367; x=1798321167; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AxUoW0tr1pPZclb1g2oSRGzRNJtaQ/7UolYwmnka41M=;
 b=SkCS4HU+1OH5xBV3qlGXFItxoU55Wz/li8eYsLyKQ8458Aftlb2Xs6l/jL5ueyUJ9K
 doGgRC7P9HViir6XP6me/c/qOFaqWf+iWvQKhYXKKait29HZcRd3CSYVWZGYWoIRLBMk
 RP0hi1H12bhSU6VpLFPyrj3MBkMp1ujMcCvDlKNvfKrEVdAvicM+QL9Dslj+/ZRlMZZ8
 7CYP9gTP7BGRqHZYB0Ug/Zc6mqHtZ6TsqKCundlddGUB+Pvy8HJ5PTPEYfFkoSYo0JqO
 U4Do565a4/02sVWsluvgXxwkKfY7J0PGn51kJdhD16ei9OLCOz7Og+2sbKD26DzUq6Jl
 bKRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797716367; x=1798321167;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=AxUoW0tr1pPZclb1g2oSRGzRNJtaQ/7UolYwmnka41M=;
 b=v4sg4c12fD/rt3pvJDAbWFkPOcpaNPtSeO4+Bx43GJHz9fmKq/3s/0oRNCLtS0ckEk
 rk2WaiTn3QBC/ZnOrJxse3f1lec4ONEr1JpXyyNUsFdMbz/ujDX6S5l3zc7Z26rrXHUV
 2/Ge7lIYgWUmRFVPY3KiGPzxki6veHic7Va95nYQNqUq38uLb7okdDj7kmY4lRib2z1F
 R6NXgVZCnEyrKfn1P+25j/FCLHgToxvZmeVsLsYXfD6QTYdDhb+CJTkVcy2kNRzsVqcm
 zYLlkhYr3NB74KgmirjBi2PMOmdnuW/A0lElY0Dsu3ynHekRWLdG3BJdGoL527UMd1ua
 bLwQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFgUWw5hOTzra5fBTZ3yZ8Eg8zEHb5JCTCg6TM0eX51iUF7XgKFfBge/V/sBLOupyiUMcvmqV5ToPA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF9//mXPA5xPRy7rueaccDHuoN8RHKtJCN4W3VQeeH/0okQ2CU1
 Ah2bPrr5Fq9UBqps0JUdADxh7vx7jhnFWuc/Qr40Tr9SFMgrRx8SDBW8
X-Gm-Gg: AZFdTZfnQbKgytJZLs/G+JoUcsFw4CxSe6yU7VwxNpT/IksQg54fHXUPR1d0K8duk3M
 CdBArHkl1xbhRXyxxWSuCeNTHW14VHrsm2yJQYaMm7W6U6gJkuffQ7cpAo4YQqYLt8GhgpLEJpt
 AqENOwZ6V98QrexgsJvi8tFyyZLtC4X0gc7NHFPc0v51sXjX36k6q9Ic311JIMKJPxymwC0S8b1
 99hpTcWdly8IYIrR5J5z5KXM36iJ+kQwI20GeF7Otn8JI5XiepO5OUUFRhJgTHQDsuYF6b3Uet/
 kQzM9IjQMWENECsQURqYvGA147jFi4bkA4gs+AaoeRxy2ezOLrNCmCQeMQG3/FNdPHL6RkbW4CV
 TvJx4+o7Cfm+w8tssw7Xbn5spL8REp6O27vVvD5THX1FRcRYdw6S9wJ5y3WOlAB+6H82aFyre3C
 3tMZdTPDeRY/FpnMpqO7ADt6z5x/kBjq70YMoZUXM1zbRWrFedijIFxqz7G0BBIwJR5o1jaukvQ
 DxrwS/RzL9hDoqg2rhtfINGCrRerTBsh1hEUyVdROZW9rrm1B/P6z8J632EOVFvWb+9olsf0fKv
 jmbzA0584AzwAEZH7uafNvAsXGm5cjiR92DmQC86CywTTh4qrWX/y/eJM3dIEg8ni13kEERqoL5
 BzRoK11mJXPunLFNipHoR6Pmo2uUmy0ohydaU+ahuuBtFNA3rw4iT6GMwI5A4OyNoykwbdgxO
X-Received: by 2002:a05:600d:2:b0:4bd:bc2e:8bcd with SMTP id
 5b1f17b1804b1-4bdbc3dd15dmr574995e9.11.1797716367398; 
 Sat, 19 Dec 2026 13:39:27 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at.
 [80.108.121.211]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4ed232sm85790225e9.10.2026.12.19.13.39.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 13:39:25 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sat, 19 Dec 2026 22:39:13 +0100
Subject: [PATCH v2 2/7] drm/etnaviv: Register the cooling device last and
 unregister it first
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-etnaviv-gpu-freq-trace-v2-2-3cbae1b35172@igalia.com>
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

etnaviv_gpu_bind(..) registers the cooling device before the workqueue,
the scheduler and the clocks are set up, and etnaviv_gpu_unbind(..)
unregisters it after they are gone. So a cooling request can come in
while the GPU is not set up yet or already torn down.

With CONFIG_PM the GPU is runtime suspended at these points and the
request only stores the new state. Without CONFIG_PM
pm_runtime_suspended(..) always returns false and the request accesses
a GPU whose clocks are off.

Register the cooling device as the last step of bind and unregister it
as the first step of unbind. A following patch makes cooling requests
wait for the queued jobs and needs this order too.

Fixes: bcdfb5e56dc5 ("drm/etnaviv: add etnaviv cooling device")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
Reviewed-by: Lucas Stach <l.stach@pengutronix.de>
---
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 41 ++++++++++++++++++-----------------
 1 file changed, 21 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index 3a1a81fcf6d2..827673f8758d 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -1800,19 +1800,9 @@ static int etnaviv_gpu_bind(struct device *dev, struct device *master,
 	struct etnaviv_gpu *gpu = dev_get_drvdata(dev);
 	int ret;
 
-	if (IS_ENABLED(CONFIG_DRM_ETNAVIV_THERMAL)) {
-		gpu->cooling = thermal_of_cooling_device_register(dev->of_node, 0,
-								  dev_name(dev),
-								  gpu, &cooling_ops);
-		if (IS_ERR(gpu->cooling))
-			return PTR_ERR(gpu->cooling);
-	}
-
 	gpu->wq = alloc_ordered_workqueue(dev_name(dev), 0);
-	if (!gpu->wq) {
-		ret = -ENOMEM;
-		goto out_thermal;
-	}
+	if (!gpu->wq)
+		return -ENOMEM;
 
 	ret = etnaviv_sched_init(gpu);
 	if (ret)
@@ -1832,20 +1822,31 @@ static int etnaviv_gpu_bind(struct device *dev, struct device *master,
 	INIT_WORK(&gpu->sync_point_work, sync_point_worker);
 	init_waitqueue_head(&gpu->fence_event);
 
+	if (IS_ENABLED(CONFIG_DRM_ETNAVIV_THERMAL)) {
+		gpu->cooling = thermal_of_cooling_device_register(dev->of_node, 0,
+								  dev_name(dev),
+								  gpu, &cooling_ops);
+		if (IS_ERR(gpu->cooling)) {
+			ret = PTR_ERR(gpu->cooling);
+			goto out_clk;
+		}
+	}
+
 	priv->gpu[priv->num_gpus++] = gpu;
 
 	return 0;
 
+out_clk:
+	gpu->drm = NULL;
+	if (!IS_ENABLED(CONFIG_PM))
+		etnaviv_gpu_clk_disable(gpu);
+
 out_sched:
 	etnaviv_sched_fini(gpu);
 
 out_workqueue:
 	destroy_workqueue(gpu->wq);
 
-out_thermal:
-	if (IS_ENABLED(CONFIG_DRM_ETNAVIV_THERMAL))
-		thermal_cooling_device_unregister(gpu->cooling);
-
 	return ret;
 }
 
@@ -1856,6 +1857,10 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 
 	DBG("%s", dev_name(gpu->dev));
 
+	if (IS_ENABLED(CONFIG_DRM_ETNAVIV_THERMAL))
+		thermal_cooling_device_unregister(gpu->cooling);
+	gpu->cooling = NULL;
+
 	destroy_workqueue(gpu->wq);
 
 	etnaviv_sched_fini(gpu);
@@ -1879,10 +1884,6 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 
 	gpu->drm = NULL;
 	xa_destroy(&gpu->user_fences);
-
-	if (IS_ENABLED(CONFIG_DRM_ETNAVIV_THERMAL))
-		thermal_cooling_device_unregister(gpu->cooling);
-	gpu->cooling = NULL;
 }
 
 static const struct component_ops gpu_ops = {

-- 
2.56.1

