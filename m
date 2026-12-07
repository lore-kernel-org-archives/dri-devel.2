Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C3A6070942
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:11:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=b3EUUj8+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 48F4610F46F;
	Mon,  7 Dec 2026 16:11:52 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7045A10F460
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 16:11:46 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bb85e07aadso40837545e9.1
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 08:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796659905; x=1797264705;
 darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=0f80v41kGzDz6ww3dhajhC9FIw7j9bxuFg69AGSDJFY=;
 b=b3EUUj8+7nRc2+vM0UMiJeuQ5CSXSeExCtpg/eQa5HihAEINmpOs7LH5HHG9jL9EaA
 escxW66lRFUzjCBzxrewA8L/NY4iGDLrKC5EtPz6YewjcbLM/4oGM916OBF9GYNTB5tP
 MbySCnITUJT7JaZAq9Df/sVTcMlv7mYEajSbt3Q8+aSM4imeaovlyHWwWWAkjZvMJb4u
 8h3SuJSKqq9RyKo7sperF9DHX5VEt201rvIAIyrmzarTi8YFTJkOHzAHIhDH1esldxjh
 GIRT3vw5q3x7mMwhl3CM/6/lZ11Z0s527S8jK9HzSAphHupgjfitJVf2vOaLokEPOvDA
 rQCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796659905; x=1797264705;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=0f80v41kGzDz6ww3dhajhC9FIw7j9bxuFg69AGSDJFY=;
 b=ITBe3AzQky/0u78jN1HkmuEbRs65cD3dfgWN/KTULt1vrsHjmXPsvd3EljgZuLARaC
 QjqhO6UqBfZZC8o6LpvGr7htZ2FMDON6Il2qLsdortFphCzMGlcT2NNepzeioKOpe2HI
 uFuh1PxmeJta3Q5WirD7SEPGcxKqFTs60O2+NAdRmt1Th6QYUpNRgoV5YEY0sqlh62PN
 GSuHOJO1fBxkvHzm/OuwVXmBIHLV397hNjIggTFxoCexwr6R++RMzqgFbFl2p0uBrlNh
 UGZC0RQ9KdUR1KWRh6L0kop+zn5RNShz5hWDEKTlH+lrMjaSbdPEhSdW7/DI0HVuo3mI
 kqOg==
X-Gm-Message-State: APuU4Z9LBhYGi+C2vXR35YQlE+oADYgfak4M4u0bIM/VE85nLGUCbicz
 exKPJDsKhDXLaa1zy97oX555D24RT5ArrnOvCNi++Zd3AeiF0yfl2bhKIbeAid30XKM=
X-Gm-Gg: AZFdTZf344WK0//OflUitg0RpUjOBomuBTgz2fyOaY1I6Y+ZbZr+47TG4xgAL4JFO24
 yAkdACkcDDESZyHUb5HcSTdNqHtf1nlRUWXMGic+5iLNmQbNR+LR8KwIAI0RRyoWmp04ss0yuGz
 GDhIO/6J6ioR3PWLWH23x1KfKxujePUpa6hNEBU6NcBRsxrbqBi7guQhZ4mA+iF690o7g/FyhM1
 rlim5mOSv+HyYE3q+F8BhhHYVov0JcEtXQNeEyemuHngiNL4C642vICL2J/qpFxhFuuW36Glo1Q
 BaCaWVIyP727/Q7y4r0xWrFUfLlDplokcD/uGuxXSBlHDYmvHLIOLmgmFV8Flp0pXyaXsOLh1hU
 cJOpnzuPF8iOLupIhL4W/Sfh8GsxHLENL0PvpiDonp4WsXDQi3hWOyUvpD7Vq1iQarZzRuLXkGo
 v6YrA6Mx0k5WWY/S9+bHE/SN+AghbE704tIt4d/CSm1b0z8OafYnaFRcFwBY05584j1GL6eqq0L
 uLJITpU2xUXxPkC0Hen691BvnGJTDoIj891zD1p16tJG4qDqXfJOqkXm9BC4J3fWSFK4WU7V17t
 RlgY6oBxIz/wwrork5MFntA7vkg3xRl+Xa22bwYZbDXneyFkRr0=
X-Received: by 2002:a05:600c:8b10:b0:4bb:5de1:e92c with SMTP id
 5b1f17b1804b1-4bbeb8bf30amr214696205e9.26.1796659904733; 
 Mon, 07 Dec 2026 08:11:44 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea285a26sm281859075e9.7.2026.12.07.08.11.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:11:44 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Subject: [PATCH v5 00/11] drm/meson: add a second RGB plane on G12A
Date: Mon, 07 Dec 2026 17:10:44 +0100
Message-Id: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAIzaFmsC/4XQ3U4DIRAF4FdpuBaFAXa3XvkejRf8TLsYFxrYk
 jbNvrtQNRq3iXccMnw5w5VkTB4zed5cScLis4+hBvWwIXbU4YDUu5oJMOg4B0knzDHQAwdNY3Z
 AQRo+aGE5swOpr44J9/58E3evnzmfzBvauTFtwuiM1CQd7NiuXJro5LN9+j7QgOe5DY4+zzFdb
 t0Kb+BXDcFWNQqnjGq9HUAwZoHhi9GXd28SPto4kdakwA8BTKwJqMSgpVa9E4DA7hDiH0JUAuy
 +73rYGuXUHUL+Jtb/WWRbxAnVCcmccd0fYlmWD45c7aS1AQAA
X-Change-ID: 20261124-meson-g12a-osd2-24b18a3c10c8
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Maxime Jourdan <mjourdan@baylibre.com>, 
 Chris Wilson <chris@chris-wilson.co.uk>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659903; l=4204;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=7/jd2EXE2ZhmYjhtNYxlWoZaXGCzRkgZ2zjJY6ybf/Y=;
 b=4+EqG/kqsPUakWO03/3+8QrcnKT6QcUTOUfLxAtJYdOSf81Ljtjnd1O4mO5yCDYQS2vuAOU/Y
 4kt5EB1rrfUC+ESYufvEXwUzIW8yCLzJwT4Ix2J/VQFeL6dIi+iLOo1
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VD1 only accepts YUV buffers. Add OSD2 as a second RGB plane on G12A,
G12B and SM1.

OSD2 supports linear 32-bit RGB buffers, alpha blending and clipping.
Scaling, AFBC and interlaced output are not supported.

Tested on VIM3 with modetest and atomic KMS tests: 1080p, 720p, clipping,
framebuffer offsets, alpha and enable/disable cycles. Canvas pitch limits
and devices-only suspend/resume also pass. On v2, a green 100x100 OSD2
plane at (1000,600) was checked against a border drawn by the primary
plane.

Runtime testing is limited to VIM3 (G12B); G12A and SM1 are untested.

Based on drm-misc-next at b5a1ab58fb65.
Built for arm64 with Clang and W=1.

---
Changes in v5:
- Sashiko found an early canvas release on unbind (patch 9) and a clipping
  overflow at INT_MIN (patch 10) during local runs.
- Check OSD1 address alignment even when the plane is fully clipped.
- Check the AFBC offset and size at framebuffer creation. Use the
  superblock-aligned height for the G12A decoder.
- Send the flip event after the OSD and VD1 updates. Keep the old
  framebuffer until that flip completes.
- Stop ENCI on CVBS disable.
- Set up the OSD2 canvas before enabling the plane.
- Link to v4: https://patch.msgid.link/20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com

Changes in v4:
- Reject unaligned OSD1 framebuffer offsets.
- Publish page-flip events with the pending updates and clear pending
  OSD1 updates when the plane is disabled.
- Link to v3: https://patch.msgid.link/20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com

Changes in v3:
- Rebase onto drm-misc-next.
- Link to v2: https://patch.msgid.link/20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com

Changes in v2:
- Address Neil's comments and add his Reviewed-by tags.
- Keep the AFBC preparation in the OSD2 patch.
- Lock the legacy CRTC disable path against the IRQ.
- Split out the OSD1 pending-update fix, which also applies to older SoCs.
- Bypass the OSD2 RGB-to-YUV matrix on DSI.
- Flush OSD2 only when its plane is part of the atomic commit.
- Document the DIN0/DIN3 bypass paths and check an offset overlay on VIM3.
- Link to v1: https://patch.msgid.link/20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com

---
Guillaume La Roque (11):
      drm/meson: honor framebuffer offsets for the primary plane
      drm/meson: isolate primary plane scaler setup
      drm/meson: keep RGB scanout state per OSD
      drm/meson: parameterize the G12A OSD color matrix setup
      drm/meson: handle primary plane zpos allocation failure
      drm/meson: select RGB plane registers by OSD index
      drm/meson: serialize OSD state updates with the IRQ
      drm/meson: publish pending plane updates with the flip event
      drm/meson: release canvas slots after stopping scanout
      drm/rect: avoid overflow when clipping distant rectangles
      drm/meson: add a linear RGB overlay on G12A OSD2

 drivers/gpu/drm/drm_gem_framebuffer_helper.c | 116 ++++----
 drivers/gpu/drm/drm_rect.c                   |  19 +-
 drivers/gpu/drm/meson/meson_crtc.c           | 200 +++++++++----
 drivers/gpu/drm/meson/meson_drv.c            | 134 ++++++++-
 drivers/gpu/drm/meson/meson_drv.h            |  46 ++-
 drivers/gpu/drm/meson/meson_encoder_cvbs.c   |   3 +
 drivers/gpu/drm/meson/meson_encoder_dsi.c    |   2 +
 drivers/gpu/drm/meson/meson_osd_afbcd.c      |  36 +--
 drivers/gpu/drm/meson/meson_overlay.c        |   5 +-
 drivers/gpu/drm/meson/meson_plane.c          | 418 +++++++++++++++++----------
 drivers/gpu/drm/meson/meson_plane.h          |   2 +-
 drivers/gpu/drm/meson/meson_registers.h      |   5 +
 drivers/gpu/drm/meson/meson_viu.c            |  57 ++--
 drivers/gpu/drm/meson/meson_vpp.c            |   3 +-
 drivers/gpu/drm/tests/drm_rect_test.c        |  29 ++
 include/drm/drm_gem_framebuffer_helper.h     |   3 +
 16 files changed, 743 insertions(+), 335 deletions(-)
---
base-commit: 215a33db83473a5e9826301b7648084d1568092d
base-tree: https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
change-id: 20261124-meson-g12a-osd2-24b18a3c10c8

Best regards,
--  
Guillaume La Roque <glaroque@baylibre.com>

