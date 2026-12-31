Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B81E1606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 10:42:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ot6WgCdU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 265B610F367;
	Thu, 31 Dec 2026 10:42:14 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C68C910F37B
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 10:42:03 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bdc09f8e68so69843735e9.1
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 02:42:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798713722; x=1799318522; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wDIBkY18agAv4Pks3xCMALRLn8/dUIqedRTmRG8Oi7I=;
 b=Ot6WgCdUk+StWoox/U1RmAAQm9fbwK8GQdMYM9i8VRX/A1fdmFFZ5k2GOZOH14JjKO
 dWUNh0ybQ4z+ciQivpfhuh4XFR+GjCKjO4VXCQGLOfyby/GV002deTzD/MYDDrkpgwIE
 RHCTm3Bms5SGI1Cqzn1dq/hjeKif6SxnQdYYlZIJCShn+MtlBW9NT16d8agq3Tyc4KpF
 fqjR9Z2HaIB7GC7A2bAV1pUUGr/MqdlLSKDAt93NENBsl1zD5BMrj76WZbNbiEAswpIk
 ZOqfr3NA/OsRnTotkJWSvkcJB4cVEEPFYb/SYVVDz09LmVavi4hDSWyvvoCvlmZ1kwVb
 CYWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798713722; x=1799318522;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wDIBkY18agAv4Pks3xCMALRLn8/dUIqedRTmRG8Oi7I=;
 b=jcVr7AN+asI0hcMGRpvRsuRSSOorSlem+f8gtO6f9fyQ8QTOoh2FcftYg/hqb7ugZq
 lgQGXYt/bZiiBTpaB61qmyxUUHhsE93Ih5OmyCVQB6qFueZcFYzKidlOfDUJg6flFJZY
 Yl5KalBAgDT+v5pe748Jgb9FWJpIYAQdMJJWqPGyMz5Jkazw6OpkGbaxCnGmIKulsyjF
 129igRXWHd8PeI+4MCHP1A0OkJ0hLLNhwkvavVQ20aYSwaUYLicyWuBsmuCJAhelpE2W
 9OWYhQS2nlSAt/kBQDn2XkOb7zEFrF+5bkVW8JVF7ao+60qC81qj45MUEHvhsMchbD/7
 zn1Q==
X-Gm-Message-State: AB4q+uEewDIlfhFmM56ULUdd45+Gfz+op+4MNYgY0bdNedpeZ3hDG6hq
 XMYl03eq1ylmtq/MhEu6jJ3kbi9DzIBzqTkpPpPXZanqfGGJ+DCl/9Qx
X-Gm-Gg: AZFdTZcdxuTr1mZkX4lnP5xxftukt9qUAlkMnLVFosB0pymyw2bGdpkFrK5mk7IyPmZ
 0d4vN0nghVZLku5ANshW8mDHh4vIM1+xutzwyRJTt4OHLu63TKJmbSWN5gscnsL77744k6lrFur
 Ue2UJB3t26NhRK30VigJ9S5i0xcApiEsAAC5l0qL89AT6bYgyjOtWQ6yFWymKRd4PwknlIq/Kqb
 /D2iMw10qx3HAZjoyBCKO7p7HQrUzCef1EKx4WCnup3/tnRG+sq9DTIm4mhtZS8Ag7ReJEdkYYk
 QLYhs8ze/E5Qd+lfB9yoKE1FudbND+N278K6dwA7/lX/Dx1+i6xIpsEkYHyrgO3TdWP35WXVMPK
 iKTgXYpLud81THy5LQaINONlbMfFcS3PNnTs0jDltyHMiCEktZspVRXJ98nTtuxE3IQATBMELNt
 Ay28dsH1XpJN8BDo/q06lz/QLoY9TvnqzJq0rgtZCnK9u2v59FCj1nPKC9WPfB0WUZ9CFvoIAmd
 f1QaezG/lHImF/FR2RapziehCRfCPmo2gEUTuZzo0a4bFDyhAVo/qBJoP4vsQWiEJBP3SNVhzB0
 RgmFuWEgJm3F98t8KxjtsClT3U3D0mWkrgHKEZRgMG2yCnAcj3DndCa752nHupqwkQq0wX4g1yL
 q/w==
X-Received: by 2002:a05:600c:46c9:b0:4bb:5f43:23bb with SMTP id
 5b1f17b1804b1-4bdcf8c5864mr441646805e9.33.1798713722079; 
 Thu, 31 Dec 2026 02:42:02 -0800 (PST)
Received: from [192.168.1.1] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf4456d0c0sm108251355e9.13.2026.12.31.02.41.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 02:42:01 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Thu, 31 Dec 2026 11:41:09 +0100
Subject: [PATCH v2 5/5] drm/vc4: Reject async page flips on inactive CRTCs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-vc4-async-flip-fixes-v2-5-a1f55b96d443@gmail.com>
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

The legacy async page flip path does not go through
drm_atomic_helper_page_flip(), so it misses page_flip_common()'s active
CRTC check. On a DPMS-off CRTC, vblank is disabled, so
drm_crtc_vblank_get() fails, yet the completion path still calls an
unmatched drm_crtc_vblank_put().

Return -EINVAL when the CRTC is not active.

Fixes: ee7c10e10b63 ("drm/vc4: Fix drm_vblank_put/get imbalance in page flip path.")
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vc4/vc4_crtc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/vc4/vc4_crtc.c b/drivers/gpu/drm/vc4/vc4_crtc.c
index 8dafa81d6985..1515652a810b 100644
--- a/drivers/gpu/drm/vc4/vc4_crtc.c
+++ b/drivers/gpu/drm/vc4/vc4_crtc.c
@@ -1108,6 +1108,10 @@ int vc4_page_flip(struct drm_crtc *crtc,
 		struct drm_device *dev = crtc->dev;
 		struct vc4_dev *vc4 = to_vc4_dev(dev);
 
+		/* The async path bypasses page_flip_common()'s active check. */
+		if (!crtc->state->active)
+			return -EINVAL;
+
 		/* The async path only updates the HVS pointer word. */
 		if (!vc4_plane_async_fb_compatible(crtc->primary, fb))
 			return -EINVAL;

-- 
2.56.1

