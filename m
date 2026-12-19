Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EBB5606A69C
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 21:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yFE6Ntgr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 849E710EC4A;
	Sat, 19 Dec 2026 21:39:35 +0000 (UTC)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com
 [209.85.128.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7CB8010E7CF
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 21:39:25 +0000 (UTC)
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bd85564de9so24503865e9.2
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 13:39:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797716364; x=1798321164; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uFqAlXK5HcaA6yeq04JnNBs6dwi4fPgkL54CsVhYBEg=;
 b=yFE6Ntgr2dwq7V3gxbUwL94EDm8CDSrWX9GquiihUrfZa7CpQ/VYK/pu+3oq5ls8MZ
 129jw7umMcLyLOkyGB/p5I1Bj7GiH3vklhRVOhyIRvq3gfswc4Ojke4CAUPUlEgSPCVl
 oYbyobQnELFyziqF11OI3Qs5kNQoIBRoKbUs0NEZja9LhwRQhivbEFtrUXFcSnPfUJMi
 s8rTmEWWw3pggxt+6vOKS5NPATg5TGZG+9R9brC2FoZ0aRwn02CiJQRKPbMCVIrREcsg
 LB9Zjf8D/YT70X0r0eqQ/GXp4/0laBzq6u0nLSGNdpIG82qc6Gg6EEjSJydd0fG2rp5q
 mWfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797716364; x=1798321164;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uFqAlXK5HcaA6yeq04JnNBs6dwi4fPgkL54CsVhYBEg=;
 b=v0WRmk2uiwcs61HmX4pCn/cJBQek6nCFZSh+5VLEy/jAWsP0/TgYuklshf1EXpYysA
 DhrvEnRY+5aR3kqYRxfvQX/Gyc+RarNSwLTazr2GLB5rhXIDtkDMmj4QCYx7snCa+3rh
 pgF4klEJ5MGr48DWheEpR+/NoVnSwS44tlr7Q9fPq8dk06KGuFZ0HD2oqKYyn8tcfMZV
 5/fOuU6P5bh3hbt8CR+I/1aY9ZLopBShOeR/yiBmjE+XJb52RKz2zui1k52syi2oKT60
 tkMNH31PuKoBjeo/8BaEIqv/ZZ4guZqDgswPByeWsBDdHZRqUUnaK+4KEyU6sVGWZgjb
 BBsg==
X-Forwarded-Encrypted: i=1;
 AL+hErH0kbfYETcPGu61SDAzSO9DQXdWZJaVDW+TahtcoRQg8ijT6fDSO8x2NDi/i6WpUjrf6FbRSykGEDo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHDh9maEMQ1P2oFCWieQIyMFPsa6SwS5rIQCiLaB8HuyllB7ZC3
 Q0+q/0YqTxkHdEg4BmhmdcRJmH8NeEChEFXsBWccqiajK9SokQNMuBtE
X-Gm-Gg: AZFdTZeKYsEZpTLGvafPBXW44J0wP0guwJ39llf/USVLpbzPeR5nB2hRkYXMUD3gEJZ
 bvfbhO582BJ3D7OZKACWxv/p34wQN6FdbBPTbLA5eSzNh4d6QG+UyjIRI5btrNuH33dkRI0qYOw
 tnM0A3dKW+sPJudqjZfxcEmP9Y17YMvju3awjMxOLyFnpOAOxmAxlfkX9fFejeSzfg9LC7PaqFv
 cJEbFe3oClsYf9Kiev5JCkh15DJhkiHvzJcETarg6qazVm35Jn0tAa+qNNug9hDH5JmaGztZRJH
 N9AVT1Ish8AtWEHXA7Plv1ksXCxUPvipdXCGS5y/W52UuZ1cjrJEMkLlqxVFDjjx/Ch4FAVORT8
 FjoYWIljyJfDnU9f0aJX/GomphigZKZwwger3lOXcmwnkZoqcNSaVorzWTMR/Ht0j8bnZ96f5+s
 32CWISLOe7gMjms0veTaoMxiCyUzZleFdI/BMDbfzha//xG7aYxWHXnQfWwGMv407aCUKAcuqV0
 IiRX9QLa2o6ZLJHCory2ulhVyR8xXtF23hOuA8QmrXhl8ruETdbpF41xva6GXWQ43Y0Qnsdbql4
 9zFknLovn7flTmLz+RoTSSKIuxe0nTqY6NjO2cuJ7Ph2uiiwNa/j5RcRwSNULChbeA5iAambKqV
 ryZFOr+gKAHE5N8YcrHowYnD9OtkBfOrYgzpTB7oEqor1UUWiosEpUBc6odA6iPc0QXODh+nD
X-Received: by 2002:a05:600d:82c4:b0:4bd:a234:fc32 with SMTP id
 5b1f17b1804b1-4bdb253d3cemr46885115e9.6.1797716363789; 
 Sat, 19 Dec 2026 13:39:23 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at.
 [80.108.121.211]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4ed232sm85790225e9.10.2026.12.19.13.39.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 13:39:22 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sat, 19 Dec 2026 22:39:12 +0100
Subject: [PATCH v2 1/7] drm/etnaviv: Don't set up a GPU on resume that is
 not initialized
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-etnaviv-gpu-freq-trace-v2-1-3cbae1b35172@igalia.com>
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

etnaviv_gpu_init(..) can fail, for example for a VG core with FE2.0,
which is ignored on purpose. The device stays bound and is runtime
suspended and resumed later.

etnaviv_gpu_rpm_suspend(..) sets the state to identified without
looking at the old state. So the next resume programs the clock and
runs etnaviv_gpu_hw_init(..) on a GPU that is not initialized. An
unbound GPU keeps the identified state as well, so the next bind sets
it up before it is reset.

Go back to the unknown state when etnaviv_gpu_init(..) fails and in
etnaviv_gpu_unbind(..), and keep it in etnaviv_gpu_rpm_suspend(..).

Seen on an i.MX6Q with its ignored GC355, and with its GC320 on every
bind after the first.

Fixes: 647d817d8071 ("drm/etnaviv: better track GPU state")
Cc: stable@vger.kernel.org # 6.6+
Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
---
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index 2744a2b6e74e..3a1a81fcf6d2 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -951,6 +951,8 @@ int etnaviv_gpu_init(struct etnaviv_gpu *gpu)
 	return 0;
 
 fail:
+	/* the init failed, treat the GPU as in an unknown state */
+	gpu->state = ETNA_GPU_STATE_UNKNOWN;
 	pm_runtime_mark_last_busy(gpu->dev);
 pm_put:
 	pm_runtime_put_autosuspend(gpu->dev);
@@ -1866,6 +1868,9 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 		etnaviv_gpu_clk_disable(gpu);
 	}
 
+	/* an unbound GPU is in an unknown state */
+	gpu->state = ETNA_GPU_STATE_UNKNOWN;
+
 	if (gpu->mmu_context)
 		etnaviv_iommu_context_put(gpu->mmu_context);
 
@@ -2011,7 +2016,8 @@ static int etnaviv_gpu_rpm_suspend(struct device *dev)
 
 	etnaviv_gpu_hw_suspend(gpu);
 
-	gpu->state = ETNA_GPU_STATE_IDENTIFIED;
+	if (gpu->state > ETNA_GPU_STATE_IDENTIFIED)
+		gpu->state = ETNA_GPU_STATE_IDENTIFIED;
 
 	return etnaviv_gpu_clk_disable(gpu);
 }

-- 
2.56.1

