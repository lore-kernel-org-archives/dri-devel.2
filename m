Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71CFD606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:52:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=adouByDh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E9E189823;
	Sun, 27 Dec 2026 17:52:28 +0000 (UTC)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com
 [209.85.128.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CFAEC10E2EA
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 06:49:21 +0000 (UTC)
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bd46dde6e3so26011295e9.3
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 22:49:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798354160; x=1798958960; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=zGM307HkEd6oqSma64LqRkhZXh06YL4hJ9YAU5tMz/c=;
 b=adouByDhwCKzwpB2CTkBxMBk+36jrSWxBFV4JvWTwMIRRqEWvWN/0Sk4A/C7xtmOgM
 Cs5KVUPWy3oiK3tvuCj749169BJ1XeB8b36V1J2YIIZSJjimzj5St3CzG9gPWwWeceTR
 pIy6GAZ/XYPn4T3OhwlrDL2btI1BwQdPgMbDaTCO4kxdl6X3/VtNVbULCc5egwIz+zOI
 uF2n3R4Bz3qTMciJ8VsEHnjc6ZKOmPf2uuVX7psTMEuRgLcQZj9tR3pQ2XOAOu/ifBq3
 OsVO0J1pqNNQZBsx0uwrYEuctrmp1ihWttOtjkvlph3SWKgiBPzORCqjtyZVmAJbLghE
 Ilzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798354160; x=1798958960;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=zGM307HkEd6oqSma64LqRkhZXh06YL4hJ9YAU5tMz/c=;
 b=vXmxvc50nUNPvYmXuWMFMwRrVopMLICR7xRsCZKtWWWyCGdGvjrcAHpe37RdUGwUeA
 +8Y2PY5UKCAt0lv2rnR/P8NCnA1hzywx5IAo8cWI/aOvRh+TYkaqvyHQIfmhEzXdDRv0
 v7TSwFd2r+guZqmYGKy+t1Zg0xTGW1QFDmTv6EUzydyd1nsIPWif/PfeaHnp14wsGXJC
 a+kkvWLS6ZCg0xcnqrkQ7iF5polhGrqr7Hq6Kgap9WXJxbj0RTk0nQLEol6Wpvga3A2+
 6eEiTrC/qv+E2E2qo3WoNiGnq/V73s7Ab7XlEb27Rpgt48qkIcnrAZMNETgADF1X4eRv
 hSog==
X-Forwarded-Encrypted: i=1;
 AL+hErE8II3ykQ/55UbRUCBIm+G0s5oSkmN8ruigGl/IjsRiaKVIW0I1pJ5EPZSqPM0SlHrcE7zkOyf+SUU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG9FgVbmoEUnMeM2saitgS73f9Dkc5wu8j3UHXIkME4hb3TkLR8
 3t+vhU9MvoGzK6PSXKvatxz+0kuWbDP61t+sN+xgvWnmcBcDhntDss+/
X-Gm-Gg: AZFdTZfWoSppvORR3UMlAqhG+CdvzMUZhdfziBRSt8nzw72zp69U46LMEkJpO4mxdJe
 LGRr7SDUn5YoCId6cCowUaY5mAXlDBvDH2WkdXKW8wXT9KWM4vtwA2lqpYZrUek0f8f6I4uz/VS
 yZn12cPYTS5PXwtyIZS0kqzeoqe0rvjllDKrZByjYA5oeAyAB8AwtmofrQINbTx8Lqc7+2cdXoG
 C+gthUK6WmG1JON6RyNZadQ5YeSQp3ow5zfiTQAUcXTr1foT+3YvR3nsdWHvoTVJ8rR3Pnrtis2
 0bfpWnbX0TvCs+0LV4pIlMPX7ykUewIUikeR87+CE6d1Pe9Tg03QtoQSV9JAZS8Sc6NxoaeIVcB
 KXu7nXeFmJvY+W9PtU0JOulvzhGn4aFkLLwjDfo0RD+0UkriYgfspvZSC/pbFhhCWTTTQFYHUYy
 bBO/0WwiOucCwPGfk7wI8YdePMTsq616O+iLElADv5uRED1UFicl6M+qHD0+zxXEi80nekf3InZ
 vcWY2syP38Exompe/uX6cb8F2B25ZW45d1BXFJX0EK7fP/AaG00WHzMxJRSldG0l5O2k6fBtO/k
 NKp+Qr0a7Jgwtm2/g3R6daAIzhOYqg8RZRC1ibta/Pi4upfpFM2RuzDcTjGzbJbvWaUX6XMqOw5
 TjWEtvDyrBWhLZ1bOmIokdNIvTadaoSWICsZBoDo2JgSLFA==
X-Received: by 2002:a05:600c:3e11:b0:4bd:c5d1:e11f with SMTP id
 5b1f17b1804b1-4bdcf8ed148mr258438075e9.34.1798354159999; 
 Sat, 26 Dec 2026 22:49:19 -0800 (PST)
Received: from DESKTOP-MARC ([2a00:1d36:9c45:b400:6b:8c9d:91de:5d8d])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f71f3sm620702435e9.12.2026.12.26.22.49.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 22:49:18 -0800 (PST)
From: =?UTF-8?q?Yusuf=20Mira=C3=A7=20=C3=9Cz=C3=BCmc=C3=BCler?=
 <ymiracuzumculer@gmail.com>
To: Sandy Huang <hjc@rock-chips.com>,
 =?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
 Andy Yan <andyshrk@163.com>
Cc: Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Damon Ding <damon.ding@rock-chips.com>, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 =?UTF-8?q?Yusuf=20Mira=C3=A7=20=C3=9Cz=C3=BCmc=C3=BCler?=
 <ymiracuzumculer@gmail.com>
Subject: [PATCH] drm/rockchip: Only expose dirtyfb when self refresh is used
Date: Sun, 27 Dec 2026 09:49:14 +0300
Message-ID: <20261227064914.1999-1-ymiracuzumculer@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:52:27 +0000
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

Commit 6c83ca795f2c ("drm/rockchip: Use dirtyfb helper") made DIRTYFB
go through drm_atomic_helper_dirtyfb() so that frontbuffer rendering
wakes up panels using self refresh (VOP with analogix eDP PSR on
RK3399). The helper does a blocking atomic commit that waits for the
next vblank.

VOP2 (RK3568/RK3588) never initialises the self refresh helpers, so on
those SoCs the hook only adds latency: the Xorg modesetting driver
calls DIRTYFB from its block handler after every damaged frame, and
each call blocks the X server until the next vblank. On an Orange Pi 5
(RK3588S, HDMI 1920x1080@60, Xorg 21.1.16 modesetting with glamor on
Mali-G610) sampling the X server's /proc state every 10 ms while
dragging a window for 20 s gave:

                                  hook present    hook not exposed
  time in D state (wait_for_vblanks)  88-91 %         0 %
  longest uninterrupted wait          ~1000 ms        0 ms
  waits longer than 30 ms             >15             0

The hook causes the same waits with glamor disabled, so this is not a
GPU issue. The visible result is stuttering window moves, which are
smooth without it.

Only expose .dirty when at least one CRTC of the device uses self
refresh. Without it, DIRTYFB returns -ENOSYS and the modesetting driver
disables dirty updates ("Disabling kernel dirty updates, not
required."), which is the correct behaviour for continuously scanned
out displays. Devices whose CRTCs use self refresh keep the current
behaviour.

A similar unconditional removal was proposed for RK3399 in 2021 by Toni
Spets; this version keeps dirtyfb where self refresh needs it.

The cause was tracked down, and the code and this changelog were
drafted, with the help of an AI assistant (Claude). The measurements
were taken by me on real hardware.

Fixes: 6c83ca795f2c ("drm/rockchip: Use dirtyfb helper")
Signed-off-by: Yusuf Miraç Üzümcüler <ymiracuzumculer@gmail.com>
---
Notes:
- The "hook not exposed" column was measured on 6.18.56 with .dirty
  removed unconditionally. On RK3588 this patch takes the same path (no
  CRTC has self_refresh_data), but I have not repeated the measurement
  with this exact version.
- Applies cleanly to mainline. Not tested on RK3399 (no hardware), where
  the VOP CRTCs init the self refresh helpers, so .dirty should still be
  exposed and behaviour should be unchanged.
- I can share the measurement script if useful.

 drivers/gpu/drm/rockchip/rockchip_drm_fb.c | 27 +++++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_fb.c b/drivers/gpu/drm/rockchip/rockchip_drm_fb.c
index 45588b7..028d649 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_fb.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_fb.c
@@ -24,6 +24,29 @@ static const struct drm_framebuffer_funcs rockchip_drm_fb_funcs = {
 	.dirty	       = drm_atomic_helper_dirtyfb,
 };
 
+/*
+ * Without self refresh nothing has to be woken up on DIRTYFB: the CRTC
+ * scans out the framebuffer continuously. Don't expose .dirty in that
+ * case, otherwise every DIRTYFB call from userspace (the Xorg modesetting
+ * driver issues one after each damaged frame) becomes a blocking atomic
+ * commit that waits for the next vblank.
+ */
+static const struct drm_framebuffer_funcs rockchip_drm_fb_funcs_no_dirty = {
+	.destroy       = drm_gem_fb_destroy,
+	.create_handle = drm_gem_fb_create_handle,
+};
+
+static bool rockchip_drm_needs_dirtyfb(struct drm_device *dev)
+{
+	struct drm_crtc *crtc;
+
+	drm_for_each_crtc(crtc, dev)
+		if (crtc->self_refresh_data)
+			return true;
+
+	return false;
+}
+
 static const struct drm_mode_config_helper_funcs rockchip_mode_config_helpers = {
 	.atomic_commit_tail = drm_atomic_helper_commit_tail_rpm,
 };
@@ -42,7 +65,9 @@ rockchip_fb_create(struct drm_device *dev, struct drm_file *file,
 
 	ret = drm_gem_fb_init_with_funcs(dev, &afbc_fb->base,
 					 file, info, mode_cmd,
-					 &rockchip_drm_fb_funcs);
+					 rockchip_drm_needs_dirtyfb(dev) ?
+					 &rockchip_drm_fb_funcs :
+					 &rockchip_drm_fb_funcs_no_dirty);
 	if (ret) {
 		kfree(afbc_fb);
 		return ERR_PTR(ret);
-- 
2.47.3

