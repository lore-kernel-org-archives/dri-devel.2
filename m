Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6657C606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 22:13:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e4LJC7zW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D22E410ED38;
	Sun, 20 Dec 2026 22:13:42 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 00CE910ED1C
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 22:13:29 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bdb779be7fso5034575e9.1
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 14:13:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797804808; x=1798409608; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=m8+tCXgS/lVUVbb9xS7zLQ7nSy4bw70UKYNP4E/TIIQ=;
 b=e4LJC7zWRlyyuyqQpksPVnt0OJPo3Tfvp2jyjEYJiE3XSFLnuSmJ1fnDFoAx6elthD
 R79xEI01aNeeqo+Foiv6UfGXFYUX1NUWhjKngFMcjVXPgdaw+KC1MFpKT1cAbhRB5x1W
 yg8xhRQ19wWEvwKK2BFhuPsCuO2SYci6+rEpikE0qPK35373YcVO4aE7qulKfCymjY5G
 M+hMYWZhSSlXzk8Yj95BaFtplODsL74C1107AX195BgYvKygDmiqsW7P0Y0FKCdSj9ql
 hO9HVuxznavFG4X5OQAVdjSUWX+Axqrv/fnXdp1IEtzi0F7O54ovHxwjz9qgwLI294e1
 bfFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797804808; x=1798409608;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=m8+tCXgS/lVUVbb9xS7zLQ7nSy4bw70UKYNP4E/TIIQ=;
 b=yNW8SIefHb7b8ek03tVPvzGOAnONTX2/dNSvBPTpaLE8PNSbMKs4iZATtRq2ym91Vk
 W1umTgtbFzMY1cRRHgoOYzQKQaBEVHmDmj72JgcAiDw07RvYIMKlArGXrsoDbFKeUwyJ
 uTPHDtRAVR4cGharjJTSGqAIxwx+HOBmgboJmtdSPRvx8uy+KJyJ1BG6d4+iPYZppnYe
 SxzD+Ron1wy0vNd2JKLVRPTqnVWGNEprh0Ls4CylyN5vVgzt0cnlLZdZaNNhvWbohvI7
 Rbb6Gv0x/sKEHAvpYhy95LEqsEu0ppDgrKfqfAsDkP3/+pco4BHs/XjWDBdNyhEZK75Q
 rZQw==
X-Forwarded-Encrypted: i=1;
 AL+hErHxkhlSsNoy51eKhmXciJO2//VvosQHTfrBYhE9qTXpyx93DdqfgUEgCW77sePC4gflLE/MW+47zjw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHqEMkrCiX1avV4/6ZwEvJt3D56ySyFpJv4Mnp9TVOkdTGmjzTS
 Psf16uxHhRJYfF4kDxPrSspS1+BHcF8NUOTxLgO3UM1fbJm5sulWpUL7
X-Gm-Gg: AZFdTZdJ/afhoMEbDAYJS6XOGedgJlZSY6WoRsOTw6j1KLn6LKqlk/DlZ77VILx1kRJ
 GcH5atZtrYBQtUTBV3yfW3BabpImKnQURxy7NPsYBX7MbqdGRtMlLOACj/X3/u69kvjjrJI5k5V
 AQboDMqlUmQOdEd6UTp06NeM3WM0+Sp3QN6TdrpM6pNOstwUUr5lLCCAQXM443PGgPn19jqRO+k
 Wldu77sknYPTt3BdE6dTxAlrURzPSkoJOEpIQ09ziAnoKXzr4OYp2IxMaQ+RjBwrUJST7TRvRh/
 Z4qIvR4J49d96fkGhRfP/UTFSl7hiOKjRSPidDoaOGbTpfuid0e3E3fav5OAlcCBdKZa39C7fLV
 /ODSkIGTcUkgXc+2fBbOCNemO4HN4OF9WnzrfyK0v9HwA7rc7iCpJBnRWt3FcTarlskxJBOu5Gf
 LdJ7qhmSFViFyzp7BriONpaiy/ojH+mnApWDjYNtQD3+7A2MoJNiWjZFtFeQ3RL4K+5bAEHIuHn
 8W/TVMUNoXjBzGSkw0SilLZFfLehw4YhHNW5xeePfPp5I6d/5Tq8xNkJTcJK76CHwIjTprcdwQp
 K/gz293Q+fEHoa6nUfErT5iZa6bs1KRIYaNOsC1PSdq8YtzkInPiOZ7caheEJrDvy1gmxHdzqyw
 8p1Xfxvrg5Lz+VQYlaFCGwh9o3CTtxRR1vvpmAwAt/OjigT7Npj6CUfUOCUdZmEc6i5nVifZa
X-Received: by 2002:a05:600c:8b17:b0:4bd:8d8c:26cf with SMTP id
 5b1f17b1804b1-4bdb254c0d6mr94429865e9.8.1797804808334; 
 Sun, 20 Dec 2026 14:13:28 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at.
 [80.108.121.211]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef02241455sm13305442f8f.23.2026.12.20.14.13.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 14:13:26 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sun, 20 Dec 2026 23:13:14 +0100
Subject: [PATCH v3 4/9] drm/etnaviv: Register the cooling device last and
 unregister it first
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-etnaviv-gpu-freq-trace-v3-4-87db5bb351af@igalia.com>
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
index a5ad7a13cddc..693261c947fe 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -1804,19 +1804,9 @@ static int etnaviv_gpu_bind(struct device *dev, struct device *master,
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
@@ -1836,20 +1826,31 @@ static int etnaviv_gpu_bind(struct device *dev, struct device *master,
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
 
@@ -1860,6 +1861,10 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 
 	DBG("%s", dev_name(gpu->dev));
 
+	if (IS_ENABLED(CONFIG_DRM_ETNAVIV_THERMAL))
+		thermal_cooling_device_unregister(gpu->cooling);
+	gpu->cooling = NULL;
+
 	destroy_workqueue(gpu->wq);
 
 	etnaviv_sched_fini(gpu);
@@ -1883,10 +1888,6 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 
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

