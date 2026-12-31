Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95D38606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 10:42:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rX1Q6VZZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 08BFC10F39F;
	Thu, 31 Dec 2026 10:42:06 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 792A910F37B
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 10:41:56 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bdb24bdafbso56450335e9.0
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 02:41:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798713715; x=1799318515; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Sy2GUNUqskS/T68/7AJqPo3eO94lgZv5HXaMMTDYXCY=;
 b=rX1Q6VZZV/Ns3M20B6Jv0dd0AyP+1l9b44QUB9yDqk7fEtq1lIBnFzjHWipgevnXvt
 5gRiwJJ8LM6GTkoi2VbVTq4Qistiu0wOIIO9I2QW6UA1sFd+os1qB2XftEtLWrcehPxM
 0Z3V0SjN5ECflQtTf83CSYe+3yiwO25khKR64Jk8aoqNhJ+OTJvG4BFMCh2x3bsGB/4P
 m1Fg1+YRfRZze31PoFbyqfyEeeN5Mg5hP/H0FXxMudilbPE84I0pUZ75GbYsTovNbb1J
 tChfETNAWfQV3aV+YZVfyvc7KYZrG/Np2E5C6b6jE+pJ4JagYx8xe0jzqC6pVPQQ7Ct2
 ArsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798713715; x=1799318515;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Sy2GUNUqskS/T68/7AJqPo3eO94lgZv5HXaMMTDYXCY=;
 b=QdBNHVyVqGGV/X4XPyH03RmvQCZ4ri8ln2/ASnaqw8/JJ4I/0hNlKbwY0V7Mf3C+KS
 0ZSybfzJV0yXpouPY9Hunh4oLGC6WzHKfKoIFsDe37jPqJumYOdDMbSbYnLwRspSLyhg
 zXPrh4VnYZxjNUY8n3RVZ6BgUIZ8esS0jaSDOKqNZRpeMqcF7G9o02a/9coK/WP9nRs1
 eM0v5RHrsukUtJ2LRvpqx7PqB7ReYlhcwx1Q2BxQtowcS4wi7nstoxmua8h3JYULaLdY
 YdFY/Qn5KrL+cSo2mZ/zlYQ9ALY1yKymHcu/QTVJ46vBBqZyHuzjLyvUm7S0i3ZVV7tO
 Rzog==
X-Gm-Message-State: AB4q+uGQiI0K/opst5uqTX1LqRgnPPPGYU315W/SnJCurllPt25m7+ws
 6qOpyo01GgL1q00ayK8DqPkAvszndageSX7r0iBw6fH0tQsy9O5N7nVp
X-Gm-Gg: AZFdTZfBWb5Icpx7FYeOma9ZWyuRuT1rbG6I23Fa9bIslWRnnlhv4be/mQcyQSSPYN2
 vJu0gIyKCM7YW0UOvcYJE2D3rhSDx6ix1YcIHlEsKu2DmP2vG+GMTVcNUOkpLB0P9OuTkh/yVtU
 E9r7knoAWhRT+i2YR8pidFZLdbgd38fiaraB9ZA+ZVO0RoeqWJ+tQufkyfDW0zkNCf3yy9baBHZ
 tjhFzGH46zZkKv5qG0Be6n/8sBaNPun7xrTcdwxYYKQfi/gD75dFj8SxSjyzYE+FDP59bfzcpBm
 abvtRRlUpj25/wynib32D7I6UP/byUFFArF1YWTrnWSMz95YBfCYAgb4+FGCbdXHffuVquxQlRr
 Qtd0WQsFv4QDm9MwE81VKy5WjhJ2LPfu3bZgQ329c4k15dFsGCJ6fDh/HcwQMN52uqR44+ACQfc
 D8cF8HknY2P2ii+mMJsVocjvNgORb4exxGcDNDOWnt0Gkyfl4fKBXFo+6cmeocSAqbECo0xbZe8
 01dmDLl0h7hU2Y8QCDatx87gpYEksiBt5tgWsIHasCxz1NVOFaflj/mHK1xhjfIqgl4NQBrY0z+
 dBIzLOOnTlQf9wYSDih33s8pw+uV1Vc+vme5R9Jt9VSWmeudxidQab9X
X-Received: by 2002:a05:600c:4ecd:b0:4bd:bb06:c608 with SMTP id
 5b1f17b1804b1-4bdcf8b8dfemr480700285e9.27.1798713714535; 
 Thu, 31 Dec 2026 02:41:54 -0800 (PST)
Received: from [192.168.1.1] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf4456d0c0sm108251355e9.13.2026.12.31.02.41.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 02:41:54 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Thu, 31 Dec 2026 11:41:08 +0100
Subject: [PATCH v2 4/5] drm/vc4: Reject atomic async page flips
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-vc4-async-flip-fixes-v2-4-a1f55b96d443@gmail.com>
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

vc4 advertises async page flips, but its atomic path ignores
crtc_state->async_flip and completes the flip at the next vblank.

Return -EINVAL for atomic commits with async_flip set. User-space still
sees DRM_CAP_ATOMIC_ASYNC_PAGE_FLIP as supported because the core
derives it from mode_config.async_page_flip, which vc4 still needs for
legacy async flips. Fixing that mismatch requires splitting the
capability in the core.

Fixes: 4b4af74ab971 ("drm: allow DRM_MODE_PAGE_FLIP_ASYNC for atomic commits")
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vc4/vc4_kms.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/vc4/vc4_kms.c b/drivers/gpu/drm/vc4/vc4_kms.c
index 82a7f2ac4c7e..291c5d893f14 100644
--- a/drivers/gpu/drm/vc4/vc4_kms.c
+++ b/drivers/gpu/drm/vc4/vc4_kms.c
@@ -1093,7 +1093,15 @@ vc4_core_clock_atomic_check(struct drm_atomic_commit *state)
 static int
 vc4_atomic_check(struct drm_device *dev, struct drm_atomic_commit *state)
 {
-	int ret;
+	struct drm_crtc_state *crtc_state;
+	struct drm_crtc *crtc;
+	int i, ret;
+
+	/* Atomic async page flips are not supported yet. */
+	for_each_new_crtc_in_state(state, crtc, crtc_state, i) {
+		if (crtc_state->async_flip)
+			return -EINVAL;
+	}
 
 	ret = vc4_pv_muxing_atomic_check(dev, state);
 	if (ret)

-- 
2.56.1

