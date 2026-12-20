Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91039606A337
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 22:13:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yzUVhJFN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D1FBE10EB30;
	Sun, 20 Dec 2026 22:13:37 +0000 (UTC)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com
 [209.85.128.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9547210E91E
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 22:13:26 +0000 (UTC)
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bc2a925194so31502175e9.3
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 14:13:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797804805; x=1798409605; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2zd5CvrNf3FcxeymsRSxxQW7OmBMqtB/lL6As0Kphp8=;
 b=yzUVhJFN3mlK31F93JAl1pe2AuwhdS5dMnno5TdvF2sgaaTuxTiELF1rL178sq9L9K
 4ZQ3PQ0qwD9e/DjNClOQT4IZewrpPgPaCeYGHTRkvmmJHUnsUy+45qkzXSA2yaLCI8oU
 /TSVKqZ4RCipVNXF2dhCcfb4mNDeCrrdBjhFw7m30tcnrvXsJopRFBO0DULeXUmFK4Vj
 5zYD1yRK4VJmMWAavsoP8CvKPhJVj/N4WjQke8r7sN9hkTptTbGd6TwV2XAvdwwSDLCr
 IUNNKsTY24VmoDVv2y6lldjlLnsaBlDIj+TsHilI4oZbp9sPgO+qS+csOahy46Sm1D/t
 gtcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797804805; x=1798409605;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2zd5CvrNf3FcxeymsRSxxQW7OmBMqtB/lL6As0Kphp8=;
 b=RfCwzMRVcAodoPAeA89PYmhAkAuaJDkgWrITEDJCjO5GmDK/mLlWqSgNlLDprJ5mKf
 MpuhqQV40XYnW1CNbiuubMpx+vufqm+l0/QYNGiFSODLBhilcMiF3ALuQjR4QbfPzSRG
 iJVVwwAWUy0rwGUM+Ja3cE3oRKUWBnYLB0adCAcjOcydDqXBcFIyi/1hgzeYqGpKkqiS
 Hcq9oGGRFzZZ+FTaV5xi1p/sMW7TtlHHjbDzzRpLT3xzDjT0QT+p8PLCtawvbB/ePPtz
 IG5vQF3jHrbOYY9cb+kXYNphwwbROVakeOOJckR2FkiKH8kzRrNUjReHCzY5ZCTZd0mc
 faXA==
X-Forwarded-Encrypted: i=1;
 AL+hErHfdXOqltTKvnSxCvUF8D9K9dvAIUb6x3OhGIlvsg1VolE6S86afRiZDYAXY3/538ODv51cSDOXaHI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH9pyKhrJQPkbB0sDASlj37z2iV5ONl38KOBh4EmgW/xxaTqZMO
 yOxE96d0yVFgZM9YGKfVt53vFKTe6KEv3IkKw5DrksYkl7XMO/MhdI3H
X-Gm-Gg: AZFdTZdz/YbcHFM2W43R6obL8F8t6/2JIImul8ltZRdHFwxWvR6u+swT4Q9VQY9B95M
 5B3GcNmVERwzTXI8BaKCs9HGEi8AszAu5Yt/1uwS+msG0gQBT/5C1IUX4jpUDzJY/23l860vbQc
 i02gGUuDqYAM7dsNySSl2/CKrzsgHNq+P478DccGeC61eP3OUDPuuxFgL8QcI7EexCSloza+xyL
 Bkrhi7amgs6oQG4bKrJXcSxmkBDsT3C6vi77Ul11LMlSpPpzBJqAORLjqkF2XNWleVAx9xTDvSw
 TpEftJ7ZMxtuNVsP97YpDr7XCb5RfauTFcH2aL9Qt+pkLe96GWh/NWHhG9E1/Yk9ynTrNVcmOOa
 iRAIJWlArZF53V2BFVbpxMOGUFp6e9TMcsr9Y7n1eFJLD3hMHlxUZTzGo4w06paBClf85/BKBPY
 rGWKM81JMwl7VthS6kKBFs1SSY9KoBt61eWtaD98AcxNhk/k0Hi5cQnOTrzWcnrDWcIhhppMRb5
 HqcFzCC7u2+MeopX6zFg7OBOrdJGAZlrKrb5qqdWigWtu0LA9ZpHWtb2kh+SOKs+3lKrtuWVWYD
 eHu9MLupwkcym8J2ITc10oxldSrwW3EICz5/Gs6W/hJlQBahyA7UG4i1wo4mSJbx6RNc4Ke4zrW
 AfSHGCerRtK/bseIAfiL+pV6a23+F59rkHk0S0UCUMLon2Fx48xLcckPYHNz5Fe8pdTh0tJKU
X-Received: by 2002:a05:6000:2405:b0:4ab:6077:32a5 with SMTP id
 ffacd0b85a97d-4eee1cc0b4fmr9184645f8f.30.1797804804945; 
 Sun, 20 Dec 2026 14:13:24 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at.
 [80.108.121.211]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef02241455sm13305442f8f.23.2026.12.20.14.13.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 14:13:23 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sun, 20 Dec 2026 23:13:13 +0100
Subject: [PATCH v3 3/9] drm/etnaviv: Don't set up a GPU on resume that is
 not initialized
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-etnaviv-gpu-freq-trace-v3-3-87db5bb351af@igalia.com>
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
index af0db49d351e..a5ad7a13cddc 100644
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
@@ -1870,6 +1872,9 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 		etnaviv_gpu_clk_disable(gpu);
 	}
 
+	/* an unbound GPU is in an unknown state */
+	gpu->state = ETNA_GPU_STATE_UNKNOWN;
+
 	if (gpu->mmu_context)
 		etnaviv_iommu_context_put(gpu->mmu_context);
 
@@ -2015,7 +2020,8 @@ static int etnaviv_gpu_rpm_suspend(struct device *dev)
 
 	etnaviv_gpu_hw_suspend(gpu);
 
-	gpu->state = ETNA_GPU_STATE_IDENTIFIED;
+	if (gpu->state > ETNA_GPU_STATE_IDENTIFIED)
+		gpu->state = ETNA_GPU_STATE_IDENTIFIED;
 
 	return etnaviv_gpu_clk_disable(gpu);
 }

-- 
2.56.1

