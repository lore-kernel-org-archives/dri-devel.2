Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16420606A32F
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:12:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1a6S5tZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7AC4B112085;
	Wed,  2 Dec 2026 10:12:28 +0000 (UTC)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1F0D4112085
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 10:12:22 +0000 (UTC)
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bb702a7548so117612105e9.1
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 02:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796206340; x=1796811140; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Z8bSPbufXAb5F4vbkDn2+rW3p46u07FhqdsrDJmn0lg=;
 b=m1a6S5tZSlEBHT+awm56W4m3z39sWkE0sD4Ixo4Y3xTIFZA88jNoa7SLGj2WCE5fNm
 GTZRAYRfWyBuOS2n3uVnAXFF2JE2+HA9Ir5Udr5OI93xIgMzv2CM5hUz5yv/zSAytVUB
 uWF9ZOaj1YgeXyx2Bhl5Sd8jJeRLvYW+iPODF3y5fDMG235BwxjOsgkHGz8bZfiOzI05
 Ku/s/xnIXPL38IT5/hCbP6p4zcepOogjJGD3IoWwFMrdlR+8FoH4gyraKwlApf9cBFJX
 nefNdPMuRAz3Idyi4bC3V7eK5xrkTTFhPZ0kzLQZcqmnJOhbsfvlaKBBTEqSnqD6aGKN
 ambw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796206340; x=1796811140;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Z8bSPbufXAb5F4vbkDn2+rW3p46u07FhqdsrDJmn0lg=;
 b=igaLv4WfocboM1KKwApU5cHUAHDm9L9b59GgKmEpuJQu2aYp+IRfuwyB8qLwvYKOkJ
 BTSNXLoFF+G6wSDALhFop6xn4PspbKO6d//CeZhqJRjS11fev6UTuJoBTaoDc3hggev6
 2W6xIaTv38I8PW5b34bHmfeqosgp4oR5UBgzbZDP6G/Zp0wuqOJPqCTVfC79qfN8i8YA
 6xm+fu2SS2rPSHLQJFC4/V196ziz13WwvfwtTeicsAmhEPolFd3/7xzkSxw7vAcvcprv
 5NdNlLsHsLTFeDFSoaSYE+5wZma1CD7KSG7a3+fmbk4fGiejdFJzXFhdp50WotA6QIX9
 VZjw==
X-Gm-Message-State: APuU4Z+mI0lSVFsEj8o8TF9D75WQMpyeTzf0UTyLQKTjE6JbJw5Im0Gm
 k6gpfC3R5fzctmuFpCxv0mjgUcumXV67ZDSTLvE6M3otEWLmQsJvugZJ
X-Gm-Gg: AZFdTZdSMKdYhTPdqRHFSmUpuxs8xN6bZnI3JrZUOy/WU2+sTC6sdxuWbL3wVZK9w7U
 KUPP+JICHKxCX5x7wrY06HDGaV3FKYxV2IDMq8Y8ufMCGTeM92kWyB5HYqRy1EkpRAbTkWvoxqa
 xO3/+BfihWD9d5ErgmQIb2L5+A/zzQWUs9HXbt+c5rlkCECcXBpkin7KHK52EqMAOQQK/kbgwpZ
 CipdUeJlDfAxclBHxESnlCPl/tLKADm9XEe4rZNNNk47guscMFFMyvcDhsSEDfSs0bKO/xqQqkg
 t6PWKf98WC1ip3POr80nZ0JA1+hF5YKNXgjlrGIkNFfWM6lLde9q850hlmuJYkfi1/g7uLHOFwO
 4PVqS4T7Xn5mr7awOOH9p8CgaG6b1sWXfTX7eLvzNqkoYduXwreJQsJR1/Xmxw+mq5PhoUBJGFt
 B4a1H+cwt+GtcoEXJCTrl3vHf8AoegBd5hVbD4lX4xTLh1lNmItlzrrv58mYGGiqrykw+AiF9yJ
 ILL3V7HuAkv8Mskszi3ya6KPpigq/qj6kjMkjXKjE0evP/isBGnFCgt8jJgGbvXnvHiRcYRm57w
 roBrhMD3dNdUp3wfFEUKs9CApF6ryIH4tgJgdOk=
X-Received: by 2002:a05:600c:a088:b0:4bb:6473:cde9 with SMTP id
 5b1f17b1804b1-4bb8880f2d8mr686317665e9.6.1796206340352; 
 Wed, 02 Dec 2026 02:12:20 -0800 (PST)
Received: from [10.185.59.198] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb906cdcc1sm704114235e9.2.2026.12.02.02.12.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 02:12:19 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Wed, 02 Dec 2026 11:11:57 +0100
Subject: [PATCH 2/2] drm/vkms: skip planes that have no framebuffer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-vkms-cursor-ci-v1-2-ff0140820268@gmail.com>
References: <20261202-vkms-cursor-ci-v1-0-ff0140820268@gmail.com>
In-Reply-To: <20261202-vkms-cursor-ci-v1-0-ff0140820268@gmail.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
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

