Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04376606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 10:42:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+kBNYFn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6073910F38B;
	Thu, 31 Dec 2026 10:41:57 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C49610F38B
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 10:41:49 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bdbf05de88so57642515e9.2
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 02:41:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798713708; x=1799318508; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7v52NytcsP4lBRtY/WzGkLWHCc9jmKCdk1lO9GkRJ1s=;
 b=C+kBNYFn/X7ty0HzQXFG7HAEUNA/FSVOdS+rzn4cS8Wqk4nEc6vviWkVmvo4xWoQM1
 Tox7pGucOcfqWhFtS1gU+KmB3wW3kRNkfB5hrqMy2yO6cbW3tf8w5G+ZdpCnAmalQw7h
 F0QeA7hWDxzP5SNziEnv8+yMYh6/F/d3Vl78r73rUJa/ZfkO9JspKvdL0ugJ+u74veYB
 ghCZa7JMNwa1FgxZ0I2m0VOUn1OWXW/IR7yEbPj4VkAKSY3KUaitBTwdjJcWqJatJ/AT
 hMBryPYKuAl/m+FfRI31rwQz20rZpIRHRZTYMOQrzhJoqIFUIV2mzG4Vs1ybnqhXOUVV
 /Iog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798713708; x=1799318508;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7v52NytcsP4lBRtY/WzGkLWHCc9jmKCdk1lO9GkRJ1s=;
 b=btKI7RTtyfKn5eSQZtdn2lLpJYH6SrUGamtIEhow5DplxlGwGMhVXsGYyx0IJ50W1Q
 M2Ae2JOre4ij+RxlEkCCxgsnTMCcep4mhnOJfHrxT2R5U96vwfTn7uOGi1qk6xJcULSu
 9889klTEEY1e1UBpgBtz4w/9dybSCZuazDOHjQ3C6RreK1vGd4vYMHqDm7LMfyGhTonD
 l8t1slIWdqnDY5n7HbelVdTJ2pcL4vB2vo9PMPdpkbked4k6SVLvILRNIC6u8fP+Mb0q
 TimmxrvIk43Qq22RIbtWoklbJ4zPQSkLeMbe2gb60OXzvVkOzwZ9Ul2gMW7NmOIDVDRT
 lRaw==
X-Gm-Message-State: AB4q+uEjeIGVBpEqgLjxxx0NNqPdHx/w4sq5Zspw4TjSx12TNi3srD5z
 3LU+qiMFwAkJc1zdt2JZWu+2aAUnWNrzCQ7QXffr84q7eG2lvqE2SGHK
X-Gm-Gg: AZFdTZeVvhj4cZ2LMLTfWptTJ1h+80Exiex7qA8HA4XaUrSOv+omCbbftzup4qXxFo5
 VPkCvfvAmwsRgXZdUwlypc23BRYKYeEdo87iOL5wJAmC+hOrZbmyFtgaXMdOuhNseaV39XURWn/
 OagqS5issKBxHmdvjyAWbLJF60HiTSwpergz1oAytiC/Bs0pjkzDuE9y8qAUv9XXnU6R3OulIdw
 fRPAwetfQTUmoiRqtozEkmbP63HMdQi5Eo0peg49kWXlu30vraFmNIHUAXIMjjFjFd2i68hJMAt
 k8tB8t/8uR4//7VjRKzSJ+f/zIejw0A0YuT9V95BrQRNrxpXTGbv4ag0Q5IN1Mr4PEPKXHG9oC5
 jBtYRO5RV9VNHRkzgyuVv3518sRdDRq+xgtvIwkzcyBYi19qFWih32HwQDozdk5p3K9ZutR6aEG
 EE86mmClmMwp6YdGuqwNBS/ob4t3UGxc2ALiFWpoCkoXDBUQaRbQfTtY+wVJc+jz395tBgZtPPn
 Wd/8DnWfmIFaGhSM/dQyNzemEqYyLnUvIW3Ionjww6ihK90gXtxL6MYNaUeyMDRHm+PPJHlI12w
 eSu8AlkzEPouY7PtirQvvow1OGB5fGPBvRm27RUCkmLTKl8l7fvdGPuU
X-Received: by 2002:a05:600c:3e0b:b0:4bd:b730:83b7 with SMTP id
 5b1f17b1804b1-4bdcf891a75mr466491965e9.5.1798713707543; 
 Thu, 31 Dec 2026 02:41:47 -0800 (PST)
Received: from [192.168.1.1] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf4456d0c0sm108251355e9.13.2026.12.31.02.41.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 02:41:47 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Thu, 31 Dec 2026 11:41:07 +0100
Subject: [PATCH v2 3/5] drm/vc4: Fix async page flip pointer update on GEN_6_D
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-vc4-async-flip-fixes-v2-3-a1f55b96d443@gmail.com>
References: <20261231-vc4-async-flip-fixes-v2-0-a1f55b96d443@gmail.com>
In-Reply-To: <20261231-vc4-async-flip-fixes-v2-0-a1f55b96d443@gmail.com>
To: Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>, 
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Iago Toral Quiroga <itoral@igalia.com>, Eric Anholt <eric@anholt.net>, 
 =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>, 
 Alex Deucher <alexander.deucher@amd.com>, Simon Ser <contact@emersion.fr>, 
 Mario Kleiner <mario.kleiner.de@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Oarora Etimis <oaroraetimis@gmail.com>
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vc4_plane_async_set_fb() only uses the two-word pointer format for
VC4_GEN_6_C, while vc6_plane_mode_set() also uses it for VC4_GEN_6_D.
The async update therefore writes the address into the wrong word.

Use the two-word format for all generations from VC4_GEN_6_C.

Fixes: b7b14b31c886 ("drm/vc4: plane: Add support for 2712 D-step.")
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vc4/vc4_plane.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/vc4/vc4_plane.c b/drivers/gpu/drm/vc4/vc4_plane.c
index a4971024e2d5..dc8fbbf74e51 100644
--- a/drivers/gpu/drm/vc4/vc4_plane.c
+++ b/drivers/gpu/drm/vc4/vc4_plane.c
@@ -2268,7 +2268,7 @@ void vc4_plane_async_set_fb(struct drm_plane *plane, struct drm_framebuffer *fb)
 	 */
 	WARN_ON_ONCE(plane->state->crtc_x < 0 || plane->state->crtc_y < 0);
 
-	if (vc4->gen == VC4_GEN_6_C) {
+	if (vc4->gen >= VC4_GEN_6_C) {
 		u32 value;
 
 		value = vc4_state->dlist[vc4_state->ptr0_offset[0]] &

-- 
2.56.1

