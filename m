Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD77606A32D
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CXFpC2tP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E6FB3112D38;
	Fri,  4 Dec 2026 07:59:59 +0000 (UTC)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com
 [209.85.128.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C14310E3A8
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 19:58:34 +0000 (UTC)
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bb64c99d2fso1271625e9.3
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 11:58:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796327912; x=1796932712;
 darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=2GHE0AUfAZy2JGBtSB+K/ZhkbfL/jLgd7W2/enHMId0=;
 b=CXFpC2tPoJcta/2++6VK7bRpSt4Nz672+8YVdW+btSMj8xyjSf6KvkCnSg8zhDtlRM
 5BSp1CMMWgTOpVhL3QZojuELoV4leSQihTMYdRxMQHLMjvZW5bI+uCkTyVLdeiFwRvgV
 oQ+aD+CJwmcDeAX8V9jh30AaRyFCBD6IhpBaao/liDzJ0qn6qtyUoKaqdjsV52E5KxNF
 tFf+uCSTG3rDY2HkFk0CihQDOfsqAtu1ueOkYOpSgyRk+tA9dfPrSPm72x0tKANsg3K6
 16lSTy2V0D5/dcZW/cDGi+gYe+p5Z3iiB/4x/+hpUOx1MthRtQVpGo9WYdDsj62ZGssh
 zsyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796327912; x=1796932712;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=2GHE0AUfAZy2JGBtSB+K/ZhkbfL/jLgd7W2/enHMId0=;
 b=egILZjklc20RhaPr05sasyiIczn4Imeo8+b/MEEA/THS1GjFZmb7HLt7ywqYvBIsHi
 0BzLWw7yRU/G65Sr1VVb6SP2om1zzghMU4apjDFiGhAFCVOMHQlPKJ6hQdh3LHC7i1IY
 RHy9GzJePp8viYCdPxQpDyhuPTtrO9zfqtf3VJR096vrW0RpkfowZNuU8qOC8F+ZGHEI
 mhOCkSXZby1ADCFccpHvtQcMdRn0cJj9SzFsqQuwfLL7sMghqgCV88478LbsOvGZPVNb
 84JX/KQWJRU7VnU1N7DZ0Fst4oARdR1LxwVQ2W7roO7fktbvC/pm19Nn0j1kJsF3H4jL
 lVcQ==
X-Gm-Message-State: APuU4Z9W1Fy4mnyuXs08pQMnvBAFTIQfgF0yMPV2LXYhix/7C7GhCaOH
 1ZjcB3rF7RJataiFdrZkKiLj3/TIYph7IRKtpQfXeyWvkIemcQlbQ5A6BjLYUR3Wa4A=
X-Gm-Gg: AZFdTZcyMCZI6ij2vLNYJadqRvw7dNK+COvTzH33JEESlURtaOjcBRBlaseJuIqKqI1
 CiRRPYDTaROrBjdw5ekIXWoLwoH95tn7sXa+S+3NzyJcJ9+YwvjyX2G8eqh6ksFqSocpNJJ8LCf
 qWrTon2A6eaEbhDpjWFlbzB3q9ckphxNryZzjQzhEW03aSi/zgGud1A8KjzmcQU4Iayk6brNBYF
 EwRkz5LMdNMY2tqYYlWmsvKBX5m+0hoRy1+4GgBLqx3iatGzjLInEYc8HaHsj5SVb60BqHGwxgm
 +QB0e7MvXqiR6xaoDblVLd2gcF7eO16FZLu19usX6XSKs77FFdJJ2QC1bdNv/REivXFgbD0/3ZN
 FovmtO8OulpjLcu6GOE8eFLuGh7/d0EzhalAu4Qv1bCsSiqZ07MN1B0FfbqApGJu9d7GSVXHm98
 dJOa5NDgwvWqRKAscaHZI2soA9Dgq5apV2Jggrnt9IcurcFfn6cYwBLptnP3oqf0UTdLOyk3yUE
 czcg3dvCq1dUYSpqNOOrfNuRPlgnp77XGXaM8JXWlm4ljXu6Qb9cylFrJGI2lty7KMjaJAZ11yY
 wxhrAQvYwH7mXs4P7h9BqI42NrslbIkP5vF4IEWOjfYbEUYqRpo=
X-Received: by 2002:a05:600c:5306:b0:4bb:6ac0:6dc1 with SMTP id
 5b1f17b1804b1-4bb887c994cmr829703345e9.2.1796327912566; 
 Thu, 03 Dec 2026 11:58:32 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00df154sm109336975e9.14.2026.12.03.11.58.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 11:58:32 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Subject: [PATCH v3 0/9] drm/meson: add a second RGB plane on G12A
Date: Thu, 03 Dec 2026 20:55:48 +0100
Message-Id: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAE3JEWsC/2WO0W7CMAxFfwXlGQ/H6Ua3p/3HtAcn9WgQTaa4q
 0Co/76GgSbBm69179E5G5USRc3b6myKTFFjTktw65UJPaedQOyWbAjpxVpqYBDNCXaWGLJ2BNR
 427ILFkNrltV3ka94vBA/Pv+y/vi9hLFiasOzCvjCKfT11ZUBhqhhczsgyXGsxT7qmMvp4jbZC
 rxqOHzQmCwgML+25BADobx7Ph2iL/IU8mCqyUT/CEL3iKAF0XLDz9vOkRDeIeZ5/gWl7/Q8LwE
 AAA==
X-Change-ID: 20261124-meson-g12a-osd2-24b18a3c10c8
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796327911; l=2744;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=uLZNhfk0AeAcLfj+jfqDFd4DpRz9n3+p+CGe9kgpOPA=;
 b=9chJ+aVnHVJ/7ToJUYpn7naBpK37LWFfBAeWHJCxX550+HZOIHr1wwwVyk9b7AzgFyh9fY1oF
 JG/UaELQJW9CAt2+jFfj4tCbIBJHS64tf47fy2zdMvQcO/wMkym7ocP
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

Based on drm-misc-next at a5646fb87c1c.
Built for arm64 with Clang and W=1.

---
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
 drivers/gpu/drm/meson/meson_drv.h         |  45 ++--
 drivers/gpu/drm/meson/meson_encoder_dsi.c |   2 +
 drivers/gpu/drm/meson/meson_osd_afbcd.c   |  36 +--
 drivers/gpu/drm/meson/meson_plane.c       | 397 +++++++++++++++++++-----------
 drivers/gpu/drm/meson/meson_plane.h       |   2 +-
 drivers/gpu/drm/meson/meson_registers.h   |   5 +
 drivers/gpu/drm/meson/meson_viu.c         |  52 ++--
 9 files changed, 472 insertions(+), 235 deletions(-)
---
base-commit: a5646fb87c1c70c9da9f2f173029d5b6cd4773cf
base-tree: https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
change-id: 20261124-meson-g12a-osd2-24b18a3c10c8

Best regards,
--  
Guillaume La Roque <glaroque@baylibre.com>

