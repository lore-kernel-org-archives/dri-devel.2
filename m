Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E3BB606A32C
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0hlzOx4E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C732510EA42;
	Wed,  2 Dec 2026 12:50:32 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 813C610EA2F
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 12:50:26 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4b52fcb410dso6094487f8f.1
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 04:50:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796215825; x=1796820625; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Z8bSPbufXAb5F4vbkDn2+rW3p46u07FhqdsrDJmn0lg=;
 b=0hlzOx4Ec72briJywfKRZgIXGln8m2o0znK0stiWEBGjyn546OWt8WnIr7Pcry1k5n
 goRSlXt4C36eG5mwxXmNFIwWCNqXZYYIedYbapbV6aDfuppYMQDSTH/4imhfZWLqLskI
 NUpyRh7nsf8tVlBY8LMFmKv7zCgr0AMynmHKikcI4oMWp941YzvhQdGBe20hUeBQdhJ3
 h0Oa3WwMTGBITxg5IAWHF8BLN8eFouDR2tamLC8LJYS6MdBn/18ApuUshKjAQCnd6wpB
 E3D+l2dT+6JXb3sFylaUpY42SaFEbCznpetgM2Zhioz+t0QHPnla1mmFqTKiy6eIX8iQ
 N3Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796215825; x=1796820625;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Z8bSPbufXAb5F4vbkDn2+rW3p46u07FhqdsrDJmn0lg=;
 b=nkCTYfHeOh8yGjRPlvaWwifFXFMweUFVxldteyzVPKRPL62vYF0vllM3p6bv+9FpJl
 /W1Fu5zLBlwbf4drM+QG0XHvuEfmoDySQ804bEPgoxyFxUAeqF6j//PHU1B3Jiku6kE/
 zsEpVC4Dx702LRSvtgWR1uKFYqZ4RSrvT+5jTNRR8q/KfPwYN+KyU1MT1mefLxR0J6pL
 NC58Qhq3z+YhZRNVDzPSyfftHMa6AAXKDKbkLHsvEAzuq7KSFdIzVZy05OVHKfaf0++p
 oQ62kHeSO7kkaazd+sz+AT5wYpVR9PJbBqdPlfsmusHg/8vAqCjeIDqAG/5a23kv1Uks
 8OlQ==
X-Gm-Message-State: APuU4Z+H8O1tijg+cuc73dzjG5dH0hNuj/j6OLyGEbLSVpmyBVX7RFxd
 v/1DFK0KGzuagVKMQoST2U2Hr3v8GfeD16YwkHM9XdckZt5hlLvxmMyv
X-Gm-Gg: AZFdTZdWHOJgMigEnBRZGhJaKLlVTJ47zU8gmytg6n5drWvdsm7t6EWDpR8hSU8H3la
 g+1RHHP405Q8GFxeyXteV9V1zTHhz8mxpyYNQSoIU8z1vxQfbzZHWj5yh5+b8kcbef1DNMYo45m
 ArdqHCBpNgUpbrZ4A9DT1WX+sfBSow9v9ftqaX8a61SMWmnL6HwEwIQuooRYBFTk0O21zdk45UF
 T/XsJ5VhoLBIkdo3TjK57+olJ4vdzvgXbqYqIjU8deITKl6ek2l322I2u23sdk0yOjBWbgKSUEP
 24Nh+Sce0dY7m7JmfAW8vEUUppDHVzURjTMB3ZyP3VooUqN/JwKvfhzLWhNofqegdchvC+GzMFl
 RbDUU/uQGxMQaexzU6Pfi5euiMo7KOSpUbamjd8G/CyXGfG5kuaUzHb3WcwiRQAOymvbf0mttc+
 AbU8EEirfWAOBe3lJafjyEOJ4V5B3RDr3uNkbk/dBekypsoodj3LuLSJOuYCqmRye9c/U62vDj4
 gWoVNxV/POZVYBUbf1aodaVKwLziTXPS1YoR0fuNAgw87jU55vOBn0XmRMyIOfGZp1DNWd8c+KB
 iw8pOs3TvzBtbcOu2I2K9iWAcxwYSbDUHwdQtcfoFXW4nj1C3tmlEAt6ZS0=
X-Received: by 2002:a5d:588f:0:b0:4a8:f1a5:efb7 with SMTP id
 ffacd0b85a97d-4aa545e25b5mr88930099f8f.9.1796215824845; 
 Wed, 02 Dec 2026 04:50:24 -0800 (PST)
Received: from [10.185.59.198] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b70c05b9desm53198070f8f.54.2026.12.02.04.50.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 04:50:24 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Wed, 02 Dec 2026 13:49:53 +0100
Subject: [PATCH v2 2/2] drm/vkms: skip planes that have no framebuffer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-vkms-cursor-ci-v2-2-210aae7dd3d7@gmail.com>
References: <20261202-vkms-cursor-ci-v2-0-210aae7dd3d7@gmail.com>
In-Reply-To: <20261202-vkms-cursor-ci-v2-0-210aae7dd3d7@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Helen Koike <helen.fornazier@gmail.com>, 
 Vignesh Raman <vignesh.raman@collabora.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A visible plane with no framebuffer has no mapping, so check_iosys_map()
rejects the whole frame. Leave such planes out of active_planes.

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/vkms_crtc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_crtc.c b/drivers/gpu/drm/vkms/vkms_crtc.c
index 019d7bc90cdc..3f98fac7ce92 100644
--- a/drivers/gpu/drm/vkms/vkms_crtc.c
+++ b/drivers/gpu/drm/vkms/vkms_crtc.c
@@ -133,7 +133,7 @@ static int vkms_crtc_atomic_check(struct drm_crtc *crtc,
 		plane_state = drm_atomic_get_new_plane_state(crtc_state->state, plane);
 		WARN_ON(!plane_state);
 
-		if (!plane_state->visible)
+		if (!plane_state->visible || !plane_state->fb)
 			continue;
 
 		i++;
@@ -148,7 +148,7 @@ static int vkms_crtc_atomic_check(struct drm_crtc *crtc,
 	drm_for_each_plane_mask(plane, crtc->dev, crtc_state->plane_mask) {
 		plane_state = drm_atomic_get_new_plane_state(crtc_state->state, plane);
 
-		if (!plane_state->visible)
+		if (!plane_state->visible || !plane_state->fb)
 			continue;
 
 		vkms_state->active_planes[i++] =

-- 
2.56.1

