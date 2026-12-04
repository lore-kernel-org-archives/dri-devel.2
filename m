Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F889606A68B
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:48:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=KHGpLko+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 37122112DF1;
	Fri,  4 Dec 2026 08:48:40 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA187112D77
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 08:11:02 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-48dee593f18so641361f8f.3
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 00:11:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796371861; x=1796976661;
 darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=d6mGQjaPqCjItX59xPTnixqbxus9BqAUNuUKbmIosI4=;
 b=KHGpLko++C9i7Vrb27e9O5of11Nk0jYVtddMuNWiuSZabLI4nX6zukN/dq9Xv0W+U/
 1AWNEiDRdZhOwMZQjPdkdRY+1TTXT3qY18hUsD38JTG/NbmeK7WBBQza3wsRBDz+Fl6c
 UZKfBHsL5zWFe11D5dDX8Wv5+qNR1q7DdM+uRJqkLjYfo+MrNtsFL7nIC5ah4AaG6ZMr
 R1wJOIJNzhi1G9ulG7zENpeP4S7Aa1DbKz5eR/dFkaIQxDQTO5krON6zF4KVRxUymkJx
 mk5/3sFv1ZcbpDMaY4zyLsH/3IW36u+bPGg5ch8n6uJrv17WaXaBKIhKPXSaufRM/suF
 JHRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796371861; x=1796976661;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=d6mGQjaPqCjItX59xPTnixqbxus9BqAUNuUKbmIosI4=;
 b=Xy/TxQOFfQxxzX1pFNXMEpYHeln2Dg3TPaM2exN0py9/v8iKDkok6GqWhm1WM/AMWH
 58GHcL5+6aNX0F2MSRXExCh1Xd3cSO7pfipubTAopCmTSs+QHZ+p9HOo7JBABazI34Zv
 CXfr/eNB3+vU2LcOHVmUqDExqtD5xdf0aSau/+dIsR28E7Kk+gvneXEAEcQwwLJ4RkC0
 3YFzkPr6dE2IIVjKSPDuoOI6XL9Xmw0OfGyfjFMD4qtfQQ8cdomNmLQ7VKLYu6cDxBtI
 eDNH1RCERCRliUKb0+GrGbh0jWFED8RIw9EMcuNyeqIKEvP91SeJFNyQlMAV7KANQjoq
 D18w==
X-Gm-Message-State: APuU4Z9X95MX3D5xoP5d0mHzuZvDHhURDCXHpGR7erge00UnHFzbpHtS
 YZKmDDm0B8bHGei3FBgaRXG4KJInR4nWodwGV2eCRu1oy/AR7mjC5biosWUZPv8kUmk=
X-Gm-Gg: AZFdTZfi2EjEDDE7qmZFjQtgsFv5qytQihkh/5/8dsc/K2AuulTTYxNeg+rQG0N+xGK
 DWmAPsiMg3kH4gKBsO8DmdlSnJdhuznm4a+Qe7fAjZqkVJwN+alE4v8vMDBXuatu9z/DUPKA+xm
 qRNct+ZhBR/eR+w3Gie5wH+PsOreV37sIjurFllhD2PQkWTWJQBtnl2624bIEvH19iY7JlXuOhS
 pBcQg5Kph35temamPnaGxPFWvUDfBSZuVP+MiqCc7XVIenzJBqfkbJErbXSjsKY+86jOI9hA4BF
 r8vEjW/o8aNcnohGYX8bnRqx3bOp7Dt7C6iVhNKddhZJf8bCzcvkEvCXekFlz+dNBtriDx8JJbT
 MkXdcrB2cn/+VeorvO/78w4QGbTa3D9YKimbOQauFvfJ6Q3LoYV1VGXgjXStKzfY+qYwK+jNHQZ
 nPQLDTh8NX75BOuUICw8DsmXFnEBolnhb2xOaHvML6+lYiMkAGd8rown5jsBajf+FPu1hfUU56L
 Xi09RS8DulqcldFvjZ7LmdWQebgb2WKHua8kr2Ka1qwTDT0S0lIGUh/G60yxcGOjKWAxX4xrw98
 J/ApKu0dPzWY57vweexRjy+nW6cwMn4d4WVgf068/q4CrRbw5UQ=
X-Received: by 2002:a05:6000:4517:b0:4ac:f59:60de with SMTP id
 ffacd0b85a97d-4d1e909a659mr1606345f8f.18.1796371860846; 
 Fri, 04 Dec 2026 00:11:00 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17445284esm4107729f8f.44.2026.12.04.00.10.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 00:11:00 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Subject: [PATCH v4 0/9] drm/meson: add a second RGB plane on G12A
Date: Fri, 04 Dec 2026 09:08:01 +0100
Message-Id: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAOl0EmsC/4XOwW7CMAwG4FdBOc8scVpadtp7TDs4iaGZ1gQlX
 QVCffclsAkJJu3m37I//WeROXnO4mV1Folnn30MJTRPK2EHCnsG70oWKHGjFDYwco4B9goJYnY
 I2BjVk7ZK2l6Ur0PinT9exLf3a85f5oPtVJl6YSgzmETBDnXl0gijz/b5d4DAx6keDj5PMZ0u3
 WZVwZ8aWj7UmBVIINr2qKW0KPnV0OnTm8RrG0dRm8x4I1DqRwIL0VNDbec0Mso/CP0PoQuBdtd
 tOtya1rV3xLIs31GOK6ZyAQAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796371859; l=3024;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=wM2TZD7Q5KNAVapJxSnTjKaTCi0r+askQaA3vrgnlyY=;
 b=qsZm0ipcHqqB1fRMhw4GWqvabEDz7Ynw4nQSrrObdKHAI2jne+x9vDREmdbmcjn30kJgesxhm
 e1ehfV3ivWcA/UOEJPIE6PO2lHdtl+zxEUEDPm1XPD7IlMLbh04TNb7
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-Mailman-Approved-At: Fri, 04 Dec 2026 08:48:38 +0000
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
Guillaume La Roque (9):
      drm/meson: honor framebuffer offsets for the primary plane
      drm/meson: isolate primary plane scaler setup
      drm/meson: keep RGB scanout state per OSD
      drm/meson: parameterize the G12A OSD color matrix setup
      drm/meson: handle primary plane zpos allocation failure
      drm/meson: select RGB plane registers by OSD index
      drm/meson: serialize OSD state updates with the IRQ
      drm/meson: publish pending OSD updates with the flip event
      drm/meson: add a linear RGB overlay on G12A OSD2

 drivers/gpu/drm/meson/meson_crtc.c        | 172 +++++++++----
 drivers/gpu/drm/meson/meson_drv.c         |  25 +-
 drivers/gpu/drm/meson/meson_drv.h         |  45 +++-
 drivers/gpu/drm/meson/meson_encoder_dsi.c |   2 +
 drivers/gpu/drm/meson/meson_osd_afbcd.c   |  36 +--
 drivers/gpu/drm/meson/meson_plane.c       | 408 +++++++++++++++++++-----------
 drivers/gpu/drm/meson/meson_plane.h       |   2 +-
 drivers/gpu/drm/meson/meson_registers.h   |   5 +
 drivers/gpu/drm/meson/meson_viu.c         |  52 ++--
 9 files changed, 495 insertions(+), 252 deletions(-)
---
base-commit: a5646fb87c1c70c9da9f2f173029d5b6cd4773cf
base-tree: https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
change-id: 20261124-meson-g12a-osd2-24b18a3c10c8

Best regards,
--  
Guillaume La Roque <glaroque@baylibre.com>

