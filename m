Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C21F606A332
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dbRntQ2N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC45A112D0A;
	Fri,  4 Dec 2026 07:59:52 +0000 (UTC)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 18386112B24
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 19:22:03 +0000 (UTC)
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so851415e9.2
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 11:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796325721; x=1796930521;
 darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=tviJMIf6jx33TFHe8CwT42aGk+CyQV8dkgPLqs5qtc0=;
 b=dbRntQ2NZ5V0qA389kEW01FVq+QedXc0oyN78zA6zm/FojlUUEo9nBx/nFS9qBLCun
 odVHyI03YKJXrMQfHhz6FaNxoKeds0ADsUghYZYDAk6s1t9vTG26Ylet75gZ/zo1kGJx
 YCzuZvoHVzMTdrLVAXqQL5cu/LPQf/UYVYwlVzmxrugjHXUSik0BFVGg/sm2wwiyMVQl
 rGE8xgz5QOoLQxtuFdIj5YHFNnX0MZA9fDVKAFMns66q9ZsTqJOIM/HmCLg3AVMpemFX
 sxciLj5lU50bIgdRasGyLUTGY4S5jj/nndMgTFhC6YXIz0LJqo6Y+hO7wULju4r9GyDc
 tEiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796325721; x=1796930521;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=tviJMIf6jx33TFHe8CwT42aGk+CyQV8dkgPLqs5qtc0=;
 b=USqIGRkrIk+F0DZA477lE0RGHnxajuCSvvJ+Nk12sqYqP2c9mDgb9uauyQ6yD/d0Nr
 LRbCKDlpEmzc8ZPfgFk4Jxhgmn/VeaM4iQSkBfPL98UbgdRnVvvTjaCMyp6l0X1+/Rmx
 +A2vFt9Rc3L74B+/2VQB/4NTeAFislvdl3QKHEBrK+Ox/UrpNluzUnS74l2er2xeVxEv
 HC7mUNN9OLhvDrFesQGLl6wLh2VYlxysLJ29scC8uFqxNdwsUxhD2pQWGhiAPKRW44mA
 3uHkK/4anBw5dyxFonEhpIY8VdTHsBZ0qLju1rPKw+RgQMu5j75aK9vN1mdCxEuEA9AS
 uH1Q==
X-Gm-Message-State: APuU4Z9Ik2MOY3xefa9gePHhJ/+pPrnR/O9dbxQlkvzTeXMFHiudZ98a
 5n5JQ8DfS0pUjfJbR/GxZwt4ZtTYoEzcRaVIAit+vNbMk08izlpB1N6Nlp42rrZFsNA=
X-Gm-Gg: AZFdTZd/3zvU+b++i7eYESBh4or7qCr5HpFlE/cB4neoJGS7Anhld2LaDbXy5w30imR
 6PjI5T33/pafjg8efuxkrCQVPY00OCcKloYx/4Qrnx1VWKzojeyniHNzfx9HugJugPtJ+X7M1rE
 +ew4xQgAoQnu7YkQXkgWcGgEXdTbh2doyiN1F6TjRCJDMRHCdnsHiOn31tnPr+SaXRe+/CfkOfR
 CvNtkufTMsdFM/O7Lg3cQDvwD5d8BvX1mOtSezbxTXoZuWQLV4If67ekYDfDplY2I/8yDVc571b
 6+LRbyuzoQ3mWXwS3QdHZOyuQJ6Ym9gVLHiN8x2XQjGm/fe5TNZaUPjYCZv+HwDEwk8XtB/0IGj
 DVRqpWuB7cjuf/zKrZ6SJrEXF/Mfm80MhmLkKxRlOw6X8eV3UElmwbIaw+m7E+4+BgarhlPqy9g
 K0fjqR3629jFLmZ3ptO/HEbU3N6ZPMAXNilso0RJKY55W3W8fUAiEhq1oQ4nEGjkmB7ZsMQ/1XR
 fL+3QbkgtHocPhQCkyGEehdPCZop8zTToD6E1H6Nb4lc9iwE1jfxwaNDSde6EbzaPgPfPO8Qixp
 O4N4mIZnpIQPX9HRrZNRoAP1FCG29PURiTsSWw2qrvUKp34QG1Q=
X-Received: by 2002:a05:600c:3493:b0:4bb:e1f0:1fd6 with SMTP id
 5b1f17b1804b1-4bbe1f02166mr53100075e9.4.1796325721289; 
 Thu, 03 Dec 2026 11:22:01 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1723b8a92sm878935f8f.19.2026.12.03.11.22.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 11:22:00 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Subject: [PATCH v2 0/9] drm/meson: add a second RGB plane on G12A
Date: Thu, 03 Dec 2026 20:21:46 +0100
Message-Id: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAErBEWsC/2WOwQ6CMAyGX8XsbM1WiEFPvofh0I0KM7KZFYmE8
 O4y9Obxa/9+f2clnDyLOu9mlXj04mNYAfc75ToKLYNvVlao8WgMltCzxACtQYIoDQKW1lRUOKN
 dpdarZ+Kbf2/Ga/1ledk7uyFrcsKSMNhEwXV51JMMnPKi8zLENG2/jCYLfrWF/qsdDWggOlVYa
 O1Q88XS9PA28cHFXtXLsnwAJ7RNotwAAAA=
X-Change-ID: 20261124-meson-g12a-osd2-24b18a3c10c8
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796325720; l=2577;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=FHS1Oc8llEYWb3F2WRbQRiWbx30pamY4s/AfEwOD9y4=;
 b=dcK2M3GrFwnwzWbFpOaKBR6dlO5+E3Hl3fppMfrMiNokpdpwHUwwfQqN7TYLJVRN6RP1m0KrQ
 PoATBikbKOsCdMhqBHkFyhgiObTFTVYMAIEUtkLpbl9I7gKe9jcDVmG
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-Mailman-Approved-At: Fri, 04 Dec 2026 07:59:46 +0000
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VD1 only accepts YUV buffers. Add OSD2 as a second RGB plane on G12A,
G12B and SM1.

OSD2 supports linear 32-bit RGB buffers, alpha blending and clipping.
Scaling, AFBC and interlaced output are not supported.

Tested on VIM3 with modetest and atomic KMS tests: 1080p, 720p, clipping,
framebuffer offsets, alpha and enable/disable cycles. Canvas pitch limits
and devices-only suspend/resume also pass. A green 100x100 OSD2 plane at
(1000,600) was checked against a border drawn by the primary plane.

Runtime testing is limited to VIM3 (G12B); G12A and SM1 are untested.

Based on v7.4-rc4. Built for arm64 with Clang and W=1.

---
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
Guillaume La Roque (9):
      drm/meson: honor framebuffer offsets for the primary plane
      drm/meson: isolate primary plane scaler setup
      drm/meson: keep RGB scanout state per OSD
      drm/meson: parameterize the G12A OSD color matrix setup
      drm/meson: handle primary plane zpos allocation failure
      drm/meson: select RGB plane registers by OSD index
      drm/meson: serialize OSD state updates with the IRQ
      drm/meson: clear pending primary updates while disabled
      drm/meson: add a linear RGB overlay on G12A OSD2

 drivers/gpu/drm/meson/meson_crtc.c        | 143 ++++++++---
 drivers/gpu/drm/meson/meson_drv.c         |  25 +-
 drivers/gpu/drm/meson/meson_drv.h         |  45 +++-
 drivers/gpu/drm/meson/meson_encoder_dsi.c |   2 +
 drivers/gpu/drm/meson/meson_osd_afbcd.c   |  36 +--
 drivers/gpu/drm/meson/meson_plane.c       | 409 +++++++++++++++++++-----------
 drivers/gpu/drm/meson/meson_plane.h       |   2 +-
 drivers/gpu/drm/meson/meson_registers.h   |   5 +
 drivers/gpu/drm/meson/meson_viu.c         |  52 ++--
 9 files changed, 481 insertions(+), 238 deletions(-)
---
base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
change-id: 20261124-meson-g12a-osd2-24b18a3c10c8

Best regards,
--  
Guillaume La Roque <glaroque@baylibre.com>

