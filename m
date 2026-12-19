Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C32606A338
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 21:39:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dypd61d/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 97C5510EC5C;
	Sat, 19 Dec 2026 21:39:41 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8007410E88E
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 21:39:30 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4ef905a69b2so116616f8f.1
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 13:39:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797716369; x=1798321169; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HwVMy+BC9A0ziU7H2QL582hTppbebl/gC9eYAZXBX8U=;
 b=dypd61d/ElzhzJW22v9pcdB6HU9ipzyieaZD9F5KBPxelen4YHLznpDG0FgajLBVYd
 nJeLgXD0uOe1I/YD04FT5u8OY12DC3UkFQMLxFH42zJjBieF79MwMT6Lk8mrJqLYVQDW
 RyBpD/z/zLOZNF5fqVNedXZZ99SDsK9YHN/oSOJ+MrUhT55u/rPTnpOw9VPUav4iSfeo
 2xZB3SfUfkVVnEDXnn+09xE6fw5nRO7QuH/k8Q8dGH/VowiyE+6ZUp7hZYWXeBUU+AZb
 SSPU/N+CFzVN46IlkjhWAuSNVVJfE/B0+ybESw5k9jizGU8Qwxxw5ji3D+ayLPqdAnxm
 WjWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797716369; x=1798321169;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HwVMy+BC9A0ziU7H2QL582hTppbebl/gC9eYAZXBX8U=;
 b=Wei2mi4JPQjX5AebjAwMPCmB5hsx0ckJXntKpEeL8SmELFALOd+o8tLA+/cTugxGFC
 tkQZV0aMcPp7Ghk7Bq4InEoQfnIOk/ucPuPp/BiHWY1PbtNIQP27WMSrVxWhsoNWjSbu
 lPsNjhOr+i8pRS9boV2eZLc2fEmYGnDXHP01z8sJsTq/jkxW0fVDLRW+kKDVAp5q0Cc7
 n/dTQLdwoQvmn7Y6Xq8y5b9sLoYNH3UOvGFHiMuiw85H/ECPxibvD8E9ohwFELs7LmfZ
 C+NgVfOl9f0RRCdMB7I/92KDHbS188cbEMlkMuXlR0dXqCcEBMdetvzmVipFhTD3LY8f
 V1LA==
X-Forwarded-Encrypted: i=1;
 AL+hErFZNtf+fxMaQjXK9yR+gn+U7e2dh7GoDbqU2smd1y/sacvzQ/wo2nQ8RPx4You7ImFS2GB0HMyul3A=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGGyDSKjOJfSAGus1oUm9V22ZcrKP7orfGs0uVxkoKzWgv/oFw2
 wjbU33tuV7EagwMZNbsycXX4d6BuwKjey73PaFBWNV4BrZv+OfTcb4a660y8BnmD
X-Gm-Gg: AZFdTZd8x+EXBZU5INEP3B4LggexrbBOq6EmJc9LziWn2POo9137F0U5nabJq93WZM0
 OK1BCct8b/lBVCTpCTaA9Sok4Y6btLKMzBJUp4VzCmK0Xbfs33/00aP73EAwbi2ay9FLioga2ag
 izvJPvhoa1/Ew7pAHd42uJSkDUQDYmSGkqPICsDciU909skybfOXsxOO3oPcdkS63tiDGKMwtIl
 /Qzdoc+EQ9SNzJ1P5Swm3gvTAOTZ/+fSOxCkONm46iKuh5GKvrQ1SjyhPoL1xM/y7OfgibG6oyg
 vJ8myxbpTd32zWKCznj8l+YeqqGuVNXzbLCTfi6BtVW5EkHiivnVM01OYXf9QyMwK8L/sv/11YH
 aCT9iibyqhymmZUNmEKjM5J+ctbMeQbd53PLnqJUq/rchIa0IhkS2Nf2ySMmcgWlwt1uDevOwct
 YC7fxN7UTiyCOfR2rfbqG5STotEarpMPa/FC3YJTPBKzSITQYptt4HYL5GwKfrCM6ZUqMcVVVqo
 aRuv1O0+xXk/EM1f1yIKa9cHK5DqqUYtI2aacvAoG2fx1crmA7kMnGVVa74dFQCbaHN1brxkpKW
 wF1U5X9ua2rw4+pznspfq9ANQrYjgThBq1MgQzZCi/SUylJi7+yRX2qMScCQIk+6d19C7QFamUm
 ShqL+O+J5jAjBTCbQj40uFzoXsBefNIkJQjhzNcIDxXpSSh9AUT9qzruiCZBnZYNgSfQFcq3N
X-Received: by 2002:a05:600c:3e1b:b0:4bd:b9c9:550 with SMTP id
 5b1f17b1804b1-4bdb9c9092dmr4910335e9.33.1797716368842; 
 Sat, 19 Dec 2026 13:39:28 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at.
 [80.108.121.211]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4ed232sm85790225e9.10.2026.12.19.13.39.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 13:39:28 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sat, 19 Dec 2026 22:39:14 +0100
Subject: [PATCH v2 3/7] drm/etnaviv: Skip cooling requests that keep the clock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-etnaviv-gpu-freq-trace-v2-3-3cbae1b35172@igalia.com>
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
index 827673f8758d..3e35516c870e 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -1778,6 +1778,11 @@ etnaviv_gpu_cooling_set_cur_state(struct thermal_cooling_device *cdev,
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

