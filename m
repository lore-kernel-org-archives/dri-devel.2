Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CDA8606A33C
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 20:06:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Hbn6tUJH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EF5FE10E484;
	Tue, 22 Dec 2026 20:06:45 +0000 (UTC)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com
 [209.85.221.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD4FC10E19B
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 20:06:39 +0000 (UTC)
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4ee2f54783bso917990f8f.3
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 12:06:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797969998; x=1798574798;
 darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=n6JeLUfefnPjKgNmRNyFfxYMeme5fAsE3le6umZFyGE=;
 b=Hbn6tUJHWd6XkFZ6qK9XRdQy8GUWxzDb40Q+EVm8ZvvT7WYdTk0l7tWIUxIlxMI9h6
 4OEx6wA1rBrBux1MzYSYX6p60u+xCTVOBn7osxH3CDJ4TmnuBl+osWya55abc9+/6F0i
 oeZ8IlYiuz8ZvJUIEVGkZik3RV+qBVp/I9T8WDthlj5ESfEZg8MAyEvHDiGlx7lU+mN7
 zn3RGZNd2rujqesl7Tja0nvZHWiwnNcA+w4sfk8CbGx6hUALonqPVmJV7F+cLsB+5UDp
 uN1N4CCmA1EdQvG5BrffrCLw+NBgwjVY3oDeFDbRPhVLI5dbEbEOukLlfDivKpoayQef
 DMHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797969998; x=1798574798;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=n6JeLUfefnPjKgNmRNyFfxYMeme5fAsE3le6umZFyGE=;
 b=S8tmEynncaq91yoVnIIYI5zfFewcdVr0xEPU2dGJol9UeGlO9wt+2UtI+An4rzEugH
 T+SOn3lUnnF1lhaJai6OBjs2TCvujGuKVdjZb5kiQ005bgYLYPvoKrVdSyy68nSWKy/Z
 D3ieVo35rin+hNBYawU+0/RojNFs98d5PI/Kb0WQM65HQOTRsJo5qTMJbJBG2fNyuirS
 vfChq3ZDCt/nWwWyNT4vHUlA+wt03WcY4E3ZRQ4OdbVzWqqQMvvhB8DJP/oDBlQrJoHb
 dWhCYoZSIL0Px1ZwRDdEC7Dc6joj52dRvK6Em3CEe6KwFmIPTTvw7r+wOxJSMGJWHzt6
 djzQ==
X-Gm-Message-State: AB4q+uFJMhTZZtbsaa0aEC4Plt6tsLUSj91g041ryrJi0kDxJ3dzC2sd
 yD/EkcXsdz/mkpDlkzwZGcmEg4nNQalUP0fz5eiM9+PfZTu0aUXZsOCUkV47FraCsLY=
X-Gm-Gg: AZFdTZcSt1gP7n700cI3uzRPE3XGEOI4Tiafyim9N+e3kNVciOZ0kOKmsEo83qG9ANG
 elt0oDzSRMJFJGQTgluBkPKf+E6VwBsM3Ld31dS1oZuRD450IxyQwQWxcrxc8UcKWxOwdrg2M6b
 gtE/CzMjNZD9RWCQj+Q4LTUI65tnPuks59cv7La/0o4nQ6LP5nVwqVzikISuhTvito6dnIkmPXX
 ZhJ5fABF5MgBRtEbzWoS0hAgcklJImvCi92VZGh9QvWggoYNdarZTgLD+wkd2h+nLQhKWL11GCo
 ppaCotMdTK1ai3VolX75RkUsRmRdZyOTwhqUeP1B8JgLb7L0AMyALhBM6J0/RFbgYQF6XMpUbMq
 k3jZKY4/BggKC5Y/Vl7tlrruQL1dcLDUsasPc4k4DYqvpTU5uEkAz+BK6Ha3Ck8aq3rKTLuOBgW
 GZNC0ms5EH40BuCvZ1CbOitJMNHF3z4NxXWLr+58gELFWe/GcRYfPLM0KyiGcPEyFN6MOnLjlVs
 2FgVARfLtWFEF03HIqN7m5yzOODhGff5s/U2Hn+eEJidhhPtTck2H0SXbjGPF6Qp7SLL8Cpy38h
 9HokiiBKX4z3OeGi4717sZ2UmtpthiuDuxLzFR7nnBwM/LP/EPeAdsPPa9CYIuOu8jfG0PzC
X-Received: by 2002:a05:6000:290a:b0:4e4:7bb0:8ffe with SMTP id
 ffacd0b85a97d-4effee7c909mr6451177f8f.12.1797969997987; 
 Tue, 22 Dec 2026 12:06:37 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efef94c775sm13005547f8f.31.2026.12.22.12.06.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:06:37 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Subject: [PATCH 0/8] drm/meson: fix page flips after a vsync timeout
Date: Tue, 22 Dec 2026 21:04:44 +0100
Message-Id: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAOXXKmsC/zWMywrCMBBFf6XM2sEktUX8FXGRx9SOmLRkqhRK/
 91EcXfPfW0glJkELs0Gmd4sPKUC+tCAH226E3IoDEaZXht9wkgyJRyePOPAKwmeA6m27axSfQd
 lNmf6BmV1vf1YXu5Bfqk/teGsELpskx+rFXLEyOKPf4GJ1gX2/QM3F8iNnQAAAA==
X-Change-ID: 20261214-meson-flip-fixes-8de0335a0065
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Nicolas Belin <nbelin@baylibre.com>, Sam Ravnborg <sam@ravnborg.org>, 
 Artem Lapkin <art@khadas.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797969996; l=2637;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=QUhgOjO8qswkyL7f2amnc3j2zleG166jVbHOgFOn2vU=;
 b=Y82LncYgRudpxHaE1aUMQ8TH5PicOTfNxRj+OngsFa5BRMCAdcz9P/AN/3L0ioKCIg6fpL9TE
 Y8Ft8//N0LwCBtaaWyCRKdL+WZvDiG+wbddpybIAdnhGnFVNDu4WETm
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series follows up on two issues reported during review of the
OSD2 series [1]. A late vsync can deliver a flip event after the CRTC
disable event. A lost vsync can leave subsequent nonblocking flips
returning -EBUSY.

To preserve event ordering, drain the vsync IRQ and stop the planes
before completing a pending flip. On G12A, RDMA can replay the AFBC
registers even after the IRQ handler has returned, so stop and reset
RDMA before reusing the table.

On VIM3, reprogramming the VENC interrupt after a timeout gets
flips working again. If the encoder has stopped, we still need to
keep the old buffers until the flip completes or scanout stops.

A flip can still be pending at unbind. The series keeps the CRTC
and planes alive, serializes unbind with shutdown and prevents
delayed commits from programming the VPU after IRQ removal.

Checking the teardown paths also uncovered a bug in the bind error
path. If the CVBS encoder probe fails, the driver tries to unbind
components it has yet to bind. The first patch fixes this.

Testing on VIM3 also showed that changing HDR_OUTPUT_METADATA alone
turned off OSD2. The HDMI bridge requests a modeset after the helpers
have collected the planes. Restore unchanged planes on the next vsync
as they won't get an atomic_update().

[1] https://lore.kernel.org/r/sashiko-outbox-254912@kernel.org

Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
Guillaume La Roque (8):
      drm/meson: only unbind components after a successful bind
      drm/meson: restore planes after an HDMI HDR metadata change
      drm/meson: move the G12A RDMA reset to meson_rdma_setup()
      drm/meson: stop vsync and planes before completing a pending flip
      drm/meson: keep the CRTC and planes alive until DRM device release
      drm/meson: serialize component unbind with shutdown
      drm/meson: serialize commit programming with IRQ removal
      drm/meson: keep the old buffers on a flip timeout

 drivers/gpu/drm/meson/meson_crtc.c    | 332 +++++++++++++++++++++++++++-------
 drivers/gpu/drm/meson/meson_crtc.h    |   6 +
 drivers/gpu/drm/meson/meson_drv.c     |  74 ++++----
 drivers/gpu/drm/meson/meson_overlay.c |  20 +-
 drivers/gpu/drm/meson/meson_plane.c   |  63 +++----
 drivers/gpu/drm/meson/meson_rdma.c    |  14 +-
 6 files changed, 347 insertions(+), 162 deletions(-)
---
base-commit: c4b75eeff93cf05527ce68286612324f7ba2e084
base-tree: https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
change-id: 20261214-meson-flip-fixes-8de0335a0065

Best regards,
--  
Guillaume La Roque <glaroque@baylibre.com>

