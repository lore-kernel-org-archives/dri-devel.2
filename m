Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4129606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 07:59:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AipJCFPC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D181610F511;
	Tue,  1 Dec 2026 07:59:47 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5469310E11D
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 21:58:50 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4a357b1c649so6322759f8f.3
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 13:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796075929; x=1796680729;
 darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=z54qtOrzfBvnxdyryZfADGkVz/230wtlZzig39XkqFE=;
 b=AipJCFPCO5p9X/Ii0IsmAIWCFg9duJhEelT6MNUSzUOBof/NGZ7kN0ZjzH0cej/Lsm
 An2vVB4ov25sBgF6ZFcVWdkH6xtbCpbkas4LI8zFDY4t0cyGxMXCmHMiGHTMvZ4PAYwS
 qNM/5ILGySKxZ7idcJoxYvvlFt5Feqp5k5Ks4L14dv4RcMTfOiG7ILvzNPnaIhm5JUp7
 qJMDeh/CgqV69OyH0+e+x983goobDRFeN/oA5APnOa+PVFDDagB6QkNJe7+AV60JpSCT
 FsdVZosNJCe6qnU3k8xHQDNT3F+ULdSZ2lVOw0IMAfa01732UYckPxNSC6zHBBdiNOHS
 /e7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075929; x=1796680729;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=z54qtOrzfBvnxdyryZfADGkVz/230wtlZzig39XkqFE=;
 b=aiso3D5PffWXmn5vCUFGr0etJAg1A9N2ALl4bo1ABNuKmy1w+xFR2Cttyskh6sFVko
 sG1nNTiQvNOvB2yAivmO2PoFiW41DqJSo1TnoBPimKN49KNYNQ0z663uEJ9XXtfsj0wu
 +C1zFxycvNBOPwvlIu4aDkZ0AfdGWjXUZ0DPlQCeix6o9DlL9YFIM1LI0LbxtPNT/e9V
 SVoZoGIIRmSOoWSBfKCQag/gmNejh4N2ZbSaFP7Cwfm+gLmq1nqRt3zfGIaFIXDyIoB1
 t1tF+Q2PSOoUYWExSzgfijWuV+5QgKJmgpcy1DDDsbjuPcWtPStMvNHGN2aNNp8WFjPw
 7Ctg==
X-Gm-Message-State: APuU4Z81RF0rB4T6rOeyZSHbmzJawXyQwnk1DumVNzYt49gGyy91CYjC
 yN6+zHIBuOtZQvmQBQc7OJcD+blUPrFRPRWD/zu8ydfzloqzQRQQr9jrvGSwYgnCYVA=
X-Gm-Gg: AZFdTZeTmkDorXnxI7+e/QnRloAIQqwxh0rVvf8NAOS+IOoPOISgY0Wu8krnDR5GEtO
 V9Ufe2JN/tGZwmG4BDamLXt7N+FuksrlT+TxXGa8yPzWmUj9iIfRP0oEH2HOKEI785mP1OHzFQb
 wsGPDs8/biC/yFIHnPQPuqhb0EH7Yyb4zz7sixY2ZtDvI5U98A6g3AEPaJzS7vVf9o3qTALmP7G
 nwvH0ng+VIDR6uTuAWH5yhfwuHZoychgxektDLZzKPEs61/EQr13cE4+gBTb4m+Zyx2+96c3Ye4
 HwNdwsPoStQeXqJzOqnVF/kTyR58TKfLNJtT4GIOz47sczUwE2ioYaWZ7rUdbBNRcNAGvAHteK8
 bPO4x0S5GHfaeK/NLYYsM0ZBmI+yVGKbhmH7KMawkKJ5w0kuFKxoVyGzahzdwwPKC/sB8e+EqFO
 z9m4vEv2OC06/vIWBHXAwW6HtAItKBKhFv/dCiQAyaKrNnzHr9UKNwWvO2hq/NIOoMfFan2l0oT
 x4InS/n1B5xrR5Tu3c/EUTlKbv94uOHxKqNL6JMdQxRyj0PKZFiAD+toxYBr1jxxajNyt7jNkMm
 GLKGDxT7xuNwz3PQ9oBW0edcS2hrh1Q4ebRR++8jSAvM4ldUW74=
X-Received: by 2002:a05:6000:3102:b0:4a8:9836:90c3 with SMTP id
 ffacd0b85a97d-4abaf7401f2mr66673713f8f.16.1796075928694; 
 Mon, 30 Nov 2026 13:58:48 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b9add26sm67416090f8f.44.2026.11.30.13.58.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:58:48 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Subject: [PATCH 0/8] drm/meson: add a second RGB plane on G12A
Date: Mon, 30 Nov 2026 22:57:49 +0100
Message-Id: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAF7xDWsC/yWM0QqDMAxFf0XyvICJMmS/MvaQ1kw7sB2NjoH47
 7bb47ncc3YwzUENbs0OWT/BQooF6NKAnyVOimEsDNzylYh7XNRSxIlYMNnIyL2jQTpPrR+gWO+
 sz/D9Fe+PP9vmXurXmqkPJ6boskQ/12kRWzXDcZyJUGqGjAAAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796075927; l=1737;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=0MnE3ZbnQeRY5vnSwSMnm8Ym9C5CWNC9A6n0zWHBWq8=;
 b=0Gc/oQoLnX42zM7vbVlyDETQOaMyI5Ne3D3zWndYqbYUd8PhtlR47UEvxvvUxQg8C5mdkcNWc
 nPiEeKm/LWED2Zho9SRSk40iERjCaGCsJiDgGEQTn9Z8Hzg/2joepp/
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-Mailman-Approved-At: Tue, 01 Dec 2026 07:59:46 +0000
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
and devices-only suspend/resume also pass.

Based on v7.4-rc4. Built for arm64 with Clang and W=1.

---
Guillaume La Roque (8):
      drm/meson: honor framebuffer offsets for the primary plane
      drm/meson: isolate primary plane scaler setup
      drm/meson: keep RGB scanout state per OSD
      drm/meson: parameterize the G12A OSD color matrix setup
      drm/meson: handle primary plane zpos allocation failure
      drm/meson: select RGB plane registers by OSD index
      drm/meson: serialize OSD state updates with the IRQ
      drm/meson: add a linear RGB overlay on G12A OSD2

 drivers/gpu/drm/meson/meson_crtc.c      | 132 ++++++++---
 drivers/gpu/drm/meson/meson_drv.c       |  25 +-
 drivers/gpu/drm/meson/meson_drv.h       |  44 ++--
 drivers/gpu/drm/meson/meson_osd_afbcd.c |  36 +--
 drivers/gpu/drm/meson/meson_plane.c     | 409 ++++++++++++++++++++------------
 drivers/gpu/drm/meson/meson_plane.h     |   2 +-
 drivers/gpu/drm/meson/meson_registers.h |   5 +
 drivers/gpu/drm/meson/meson_viu.c       |  52 ++--
 8 files changed, 467 insertions(+), 238 deletions(-)
---
base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
change-id: 20261124-meson-g12a-osd2-24b18a3c10c8

Best regards,
--  
Guillaume La Roque <glaroque@baylibre.com>

