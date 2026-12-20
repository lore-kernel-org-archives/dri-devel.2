Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E09606A337
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 22:13:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vIEpD9rs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5BEFE10ED3F;
	Sun, 20 Dec 2026 22:13:38 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D994110E91E
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 22:13:20 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4eeeb4fbd5aso753025f8f.0
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 14:13:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797804799; x=1798409599; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TqA0wVO1yM7Tl/kTp4QCfeSeSbX7DdkbShBVJg7zycQ=;
 b=vIEpD9rssyFLHZKJBdZNwRaI54s4+J8AGZnMLX2swO/DzBpSp8IfPfLTVvplQdUAW0
 HwZL3gNMbc0crKCM/kcP27GaprjVwMhuT6TTvpcqe7p6GrKjtJ7VrSc5coOSinlq1xwK
 fGQulNa1IHSr2bszEXzvI4kVLhy9WW9N7UOKYIogMMQbtP3qhcU/2VxbFzhXH50ioE57
 QM/8jkMxHTkt2oYaswpxohTFBM9pgugTRmHewPsrt5KjYX8/GbCpwAPcsVaE3jnG7+yx
 jX9mhFl06D7vVCaZBnrO9aeWGMBle0//KVpJ0Ft3CU+CqnRvABNaeFFnsa8mKOPoq4F5
 cXHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797804799; x=1798409599;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TqA0wVO1yM7Tl/kTp4QCfeSeSbX7DdkbShBVJg7zycQ=;
 b=P+4L9s7xdgJWAO4drhi0CIw9mTnL75XYqwnV7SVOY+YNUDxXyt+3hiY1cSNF+ansfx
 pMLG1/nW01a6pG0WS22Pkqwf1SkBKG4Mi2hSFsyMdjy1E6VL9sh1K9TobcrBLmw8kj28
 hSmJnWYGUeAvN7KviqTVwgPdku6MtzIkGC/MSm9MHRkrscINMsw1s2+qKF2MhFn8mpXV
 iE7jFUDjwAtsVETBSa5yfs7ErxrhKAV2U8VlMDHkF8xosvnLEhsbQYmezhox9GZh03sy
 M0gWiFBRVli3APUD0Hm6BYgLX5QMtpXzjqdrUf7mxIn9mCmn6RoLzSFGyIZs6niz0p7N
 0uHQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFIOGa/cqTxcu+uOrI7Lm69Y9xUli5mwIS6qUBcnKmc/B3Tg9EtqJUWXFXiAwR5qzdmK2knf6ZCnqM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHY5NLCQhDW1BVjgB3pEpE9/m1wMplg1JWDYVk4LGzq4YCys9j+
 6oJOzWGuM4pPNUK1Ruq3Q1KYnm06U9tATYobWYHIxpIvq0YH+R8Ei7EN
X-Gm-Gg: AZFdTZcKZ1TfMxnFfO2KPlArJxM8aj7uNYihucrGAxIEu1GTRF7XRA/RULZGxDxJJ4s
 w/hJuZGsBxNXdFV5HPexBSEuCXFJjYENlTOXz0jiWJVvZny4AZuSk/Ek5kZDb+OjzNRVbsKCpgv
 IkNUje66u4RhbarVzVWQ+UtL0ynel6wjlRescgIqYJtoXPibWDbTUXjmyQwQd4zDgb56bPRQT00
 /JxG019hPttGy4x3yzrLoWCBcKrMtjB/mxdBfUwEetaAbncXc9mPKEJ9+bHR6GxeKnUo835ojTD
 4muPep28S9m96hlA/y4s/wGLjZlYbwn/BO7Uu1szE5YXo5DcqOEaxQD8TWU1L/uFBQKLY4zZwUj
 gNmDHFJI97N7mdxiDS3jHv+XnTO+hXbqF+bSnjPc72oYD6ginjPiXsmHRzTWAJQ6vNDBWXZ8AaD
 ejqxShGUYQ/X0S2fsIbFT7gZN6eeCjFCojcBTObZlIMkZ268MNAoeDssDEl6sLsEpxj1y+F8a/f
 8OBlzLDQ+THHc4hoXK5ZaAv5uKa4bCjkE9J6PLIYvCef+WUvj6uQHHIsFoGJNvZ+OFsI7b82Ord
 KcxiWdZC7IcH89o44KwdwF3jubagI6BySjemvDOERriH9cYoqSTM4b2xM5Tx+NaTQ09iJmnxNGq
 DqwOXjkmqA2Lj9z9SQzNnkAE3Dkgvc2wut3jf7D2XpWRf/NUSPxeTWeQ4/gz86ZvezE3na/wU
X-Received: by 2002:a05:6000:2004:b0:4ef:d963:2ed4 with SMTP id
 ffacd0b85a97d-4efd9633549mr1749531f8f.9.1797804799236; 
 Sun, 20 Dec 2026 14:13:19 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at.
 [80.108.121.211]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef02241455sm13305442f8f.23.2026.12.20.14.13.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 14:13:17 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sun, 20 Dec 2026 23:13:11 +0100
Subject: [PATCH v3 1/9] drm/etnaviv: Fix the event_alloc(..) error path on
 a failed runtime resume
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-etnaviv-gpu-freq-trace-v3-1-87db5bb351af@igalia.com>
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christian Gmeiner <cgmeiner@igalia.com>

When pm_runtime_resume_and_get(..) fails, event_alloc(..) leaves the
events marked as used and etnaviv_gpu_submit(..) drops a runtime PM
reference it does not hold. Take the references before marking the
events and drop the extra put.

Fixes: f098f9b8042a ("drm/etnaviv: move runtime PM handling to events")
Cc: stable@vger.kernel.org # 6.6+
---
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index 2744a2b6e74e..5ddc8175dcd5 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -1236,6 +1236,13 @@ static int event_alloc(struct etnaviv_gpu *gpu, unsigned nr_events,
 		timeout = remaining;
 	}
 
+	for (i = 0; i < nr_events; i++) {
+		ret = pm_runtime_resume_and_get(gpu->dev);
+		if (ret)
+			goto out_rpm;
+		rpm_count++;
+	}
+
 	spin_lock(&gpu->event_spinlock);
 
 	for (i = 0; i < nr_events; i++) {
@@ -1248,13 +1255,6 @@ static int event_alloc(struct etnaviv_gpu *gpu, unsigned nr_events,
 
 	spin_unlock(&gpu->event_spinlock);
 
-	for (i = 0; i < nr_events; i++) {
-		ret = pm_runtime_resume_and_get(gpu->dev);
-		if (ret)
-			goto out_rpm;
-		rpm_count++;
-	}
-
 	return 0;
 
 out_rpm:
@@ -1431,7 +1431,6 @@ struct dma_fence *etnaviv_gpu_submit(struct etnaviv_gem_submit *submit)
 	ret = event_alloc(gpu, nr_events, event);
 	if (ret) {
 		DRM_ERROR("no free events\n");
-		pm_runtime_put_noidle(gpu->dev);
 		return NULL;
 	}
 

-- 
2.56.1

