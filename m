Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ABFF606A333
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 22:13:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=knrTOHS/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B335510ED49;
	Sun, 20 Dec 2026 22:13:38 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5381110E91E
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 22:13:32 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bd97590eb2so31541955e9.2
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 14:13:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797804811; x=1798409611; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zkl09ELECTQIoD8t2/5xIohYTGj7hlAMHkGsSr4p3zs=;
 b=knrTOHS/mtyVZqli0B8kAKqsSjJ1naO+ysdlqkGcV9DzNW+6++5cTNjtEQgHHqWOX8
 NKICLNibAwsbG3vjvFePlg35qU0ASqMn9/EbrN7eOoBJiUaZrzqlRCw6C71ZKprWDCG9
 KMot1fwmR1pw281XCzKntA9ICpqC5ZQXybfiBOAZh+jLq9WOWQwCcBfP2Ss4sLHTCCqP
 tYOjBX5aTDVfM6PrGCsN3IFxN8aXfYTLFi7r9hsdbnaPPhVlrtDmipR0+rIZR8NTUE8o
 iQXNz/xUKb5QBbkdnzmkDKPatn9Qu9tvLJa8i20Q0XaIXahLOpfNiKIm9USS2FOd+Llr
 HkCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797804811; x=1798409611;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zkl09ELECTQIoD8t2/5xIohYTGj7hlAMHkGsSr4p3zs=;
 b=tR/v9b4nve1+4KwDOo2imjC1uoMVwUnWSur58CfRDCtdrTIbpk3AjuzOErolgcn57W
 WCEs4gKzNzsxJ6VH6h8J59x90ShnABzspj5tkdTbmCQE4VhNgwuKZ9bvnuAxUndXqSAe
 FE2t+i0E/r4HHDhmsB5rY68eJKU4qr+bhUI1bMIPrPHXB7GJl1CfqFsNwpLTYEdHI/Kc
 69Dz9x1rlI05QLVxpeCJIngENAimsQJMfwLIj5xQaHCwgSAZug/tK9c8Qa19Ci/OkdkA
 Ak4hgknY0KoCGL9zKXnSI/JIl34uDywZpHfaWrVg/BM0dtV26iuGPqIuiZjdl9+LOnrZ
 fp2A==
X-Forwarded-Encrypted: i=1;
 AL+hErH468lSGR4zYbxIerXp4KKeL9Na0JBSuSWSpuoUuKhNi9aSrT94OzjTEXFKeoXLzubeUNXiVcSirIk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGlncrsvXuBUSXXlnZbETEd+g5z2EyxOd1Ja4nrk59N1DNTAN1F
 cIpSPJ8/ZXeb2bb4txAa/68AffM3XlHnb+fbNdRxJ59QO0rbk/0fC6ti
X-Gm-Gg: AZFdTZcPTY0NGDqNQpnlp5nBLGKnZ/BoHmKuKkxh3OwBLrrkOisHM11DCogktA+9fy7
 qhr5yZJNrUjH6k63sDdsbkxRPHFZceuTwYuJsyI3Q8HRCMQovg4QhbxSKkgsFnAd73oAUeq2d6G
 odP5rfN0BBvnv8RZcOU1nRgMQeEhXyRfRvOygOSG1eMHYP/x1qZQrfrXVZYZJqOVNI+uzO49e7Z
 WlShdioOCSbfLCKpWQ3s+vse1VZcOfSTbk1GJc/99MHAItV6wYHWxKlYbTBteTE+JdLcT8TZ/yC
 8QGTjPHFMTEI4cx0tqceaJ+a4XDULG6vn8FXBadDqpEUK03x8djCinFyZ+d0vL/MYEKD/y6vhvO
 q1PWXZULJX8JFMsfOdsp6OB2ToeK6mWtlKhONKrvB0Fyag5mTeroN8sJTYITdBMyOnVF6kIqw7A
 Q+h8yvNRhopXhXPlaedJjO1giqf2mDHh0v0O6MDff71hp7n1LmiMRrkprttgk3Ati7uzSCTHYvZ
 duI5VjkHj3HCnontMXfAEVKsCJJukRXFHPFwaOZ34CR6QRkzT4/BGzdftYhHbMT+Dtxlx2K1ha2
 b52xJZs30juTl6iNBASUEozSop0mE0raXRJA9Kli2dUiwVGP+QWah9MxrQKQJs1mwrgHdarlnQy
 VpAUTwxcwneUeXeB4ptLpW7+G0oqDVOyL3lWuDivVUuERks42v9JYQcYfsl8DKJU7vaR+9IB5
X-Received: by 2002:a05:600c:871a:b0:4a3:59c9:a756 with SMTP id
 5b1f17b1804b1-4bdb256b385mr84621095e9.6.1797804810578; 
 Sun, 20 Dec 2026 14:13:30 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at.
 [80.108.121.211]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef02241455sm13305442f8f.23.2026.12.20.14.13.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 14:13:29 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sun, 20 Dec 2026 23:13:15 +0100
Subject: [PATCH v3 5/9] drm/etnaviv: Skip cooling requests that keep the clock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-etnaviv-gpu-freq-trace-v3-5-87db5bb351af@igalia.com>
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
 Christian Gmeiner <cgmeiner@igalia.com>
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

The thermal core does not compare a new cooling state with the current
one. The fair_share governor sets the state on every zone update, and
the step_wise and bang_bang governors and sysfs can repeat a state as
well. Return early in this case instead of programming the same clock
again.

Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
Reviewed-by: Lucas Stach <l.stach@pengutronix.de>
---
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index 693261c947fe..872e0cb61c9e 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -1782,6 +1782,11 @@ etnaviv_gpu_cooling_set_cur_state(struct thermal_cooling_device *cdev,
 	struct etnaviv_gpu *gpu = cdev->devdata;
 
 	mutex_lock(&gpu->lock);
+	if (state == gpu->freq_scale) {
+		mutex_unlock(&gpu->lock);
+		return 0;
+	}
+
 	gpu->freq_scale = state;
 	if (!pm_runtime_suspended(gpu->dev))
 		etnaviv_gpu_update_clock(gpu);

-- 
2.56.1

