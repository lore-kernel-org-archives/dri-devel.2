Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 878A3606A686
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:34:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=qrbYQDS4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE9A710F814;
	Tue, 29 Dec 2026 16:34:41 +0000 (UTC)
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com
 [209.85.128.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5606B10F80F
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 16:34:36 +0000 (UTC)
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bf34cbec06so14373745e9.1
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 08:34:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798562075; x=1799166875;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=HsCg2Zds7zKTHTH1b8AJGcdqTyFHTRCMDrsWi7zocTo=;
 b=qrbYQDS4AkdbxwtzVsFjxsKgfL0fwavEhP0FouQhHU0muVrDogkhh+aNWf1jXmvhWw
 8gNWYX5YIAE1lfQMyzsaXeyr422n0yyR02oxMWMe5RnYWDukbGqlrxN46/gd2kgZI0U4
 ON+h3zVd6M/JeSZzCK/6x1Vz5rFtFzFSyJ9/o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798562075; x=1799166875;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HsCg2Zds7zKTHTH1b8AJGcdqTyFHTRCMDrsWi7zocTo=;
 b=GtKX0fQ5+StHx81V8QAF7RFoHrdMyfIwD3k8ZBMt3hTyOufOA2TLYebfRorcJMASV/
 86eAwzPmvIwk6GBHa1lwjV9RIzBhBlaaGK4y2QtAzEIUW2UvVduKtlLKC4Qsh30tOOBV
 9cStr+ILFxoYZRs4LTRqxmHIgfqPn85cLTeIS5GYfhWe2qO87p/5gAJlozXSVS+Xg9kd
 ltMbV0cMe4+qrSC2bmGjGxTJU4Q4QgIkafgUNGu4vL8CDqrM1U6brNjp8uWcy8VUS7mr
 emhgvhvb4NSsu3QqqvCHJI8VcTCrWw72l2zPyCcPwVfdRxfE7oNyoK03hhXoao+usZ7X
 FwlA==
X-Forwarded-Encrypted: i=1;
 AL+hErGxttCWGN0fRAzgjjkKcKd3APu2AOr4/ieBA90jD5I2l/UX26JhMmsl8tlJM+YkVFYX5ymEiGWJqzE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEnjqkfSvxluu15kP4Fl8pQp8F/OWJ89IClqPscd+1wVNnElXhf
 djVciRpdoPmgqb2cUjsiYGyvZ1ViaYg9nrJOAWzbyhM2RK0pGbqcTsO6NK1XXvgE1Zs=
X-Gm-Gg: AZFdTZf+SnkpcA1vWulExIPpKxvfKu68s6NKtoq2HLRrGdAIZQKNDBZpEZM93jK0SOT
 gatm1Jyw1oEU9RIlBVae3RB0nRb27l1g8vTzmjzsG0VKp6KV+idErni4TNGgWKuU1FF+vXxlsrM
 SOibSoo13hY+Q+IY92ycAOftHjCp0rbK0VbEOniLh8xHYSsOEkLOE3tNQ0Kgq2qg2hqe6zjSlwC
 bcNLErzcrwJTx9HPR8gxIsdBnFVDqI1N0KhsuGOw6fhVfk816YPbYX4nATFTFkDg1FkRjYWXZJ5
 ytb2hVvkgFrA+Lfbs34Zp82MaQenJGnMv96eiMMYwA/KpNn081g4ZrWLN8MrCt+SbQK6gyHP3C/
 gaZYrLA38h4Jh8lCjvO0weUKlKwfbdko3PGp1P79kck1hbc6Y1LhAqChtKcq3DlmeINDpHJXwB1
 4B692RPg4s+G/tDJQ33rpxonGskLtaOKJzbXeYjJG55xc62D0tEGi1QYXD+aozgr3xIueFSId6o
 6hmoYrPyGHgoUudlxPxiJdEG4K4cmtOiMc/PsZ6kBF9833ELyGlUvXrVXF650yZkzAElHbMGUpC
 JfY0YayUmjDuLIS8zBhJs93ZdAVOnUhCNCqeqxfyajgE6ezpmSl6sYwhmPahU8cZHa4/NxWoJlQ
 ZooLr9Nv4NxWoh7AOzQsQzaToL9ZjBAHqQjwJKrEBLB0BUEKJ+Bbp6ZX5gNP8ysFb1eiCzkT/Hk
 MnrcmME4njjeq5p7IGC5t8MPJ65G8Ke24QneZY8iGTayFRJ5RfEpZY8C3//mAk/y+SMA==
X-Received: by 2002:a05:600c:3110:b0:4bd:c0fe:61e4 with SMTP id
 5b1f17b1804b1-4bdcf8c940cmr414984835e9.17.1798562074706; 
 Tue, 29 Dec 2026 08:34:34 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f6307sm851597905e9.13.2026.12.29.08.34.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 08:34:34 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: linux-amarula@amarulasolutions.com, michael@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>, David Airlie <airlied@gmail.com>,
 Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Jessica Zhang <jesszhan0024@gmail.com>, Jonas Karlman <jonas@kwiboo.se>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Marek Vasut <marex@denx.de>, Neil Armstrong <neil.armstrong@linaro.org>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Robert Foss <rfoss@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>,
 Simona Vetter <simona@ffwll.ch>, Stefan Agner <stefan@agner.ch>,
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/6] drm: State readout for the i.MX8MP LVDS display
 pipeline
Date: Tue, 29 Dec 2026 17:34:07 +0100
Message-ID: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series implements the hardware state readout [1] for the LVDS
display pipeline of the i.MX8MP (LCDIF, LDB, simple panel), so that
the splash screen shown by the bootloader stays on, without a modeset,
until a client draws.

It does for the i.MX8MP what [2] does for the i.MX8MN, and is based on
it. The panel patch uses the atomic_sro_enable_resources hook added
there.

The last patch is the open point. The clock of the mode read out is
the one of the exact 60 Hz refresh rate (72403 kHz), the mode of the
panel says 72400 kHz, and the video PLL cannot generate the exact
LVDS clock, 7 times the pixel clock, for the former. Without the
patch the first commit of a client is a full modeset.

The series needs [3] to keep the power domains of the display on.

Tested on i.MX8MP (Engicam i.Core MX8M Plus FE C.TOUCH 2.0).

[1] https://lore.kernel.org/r/20261218-drm-state-readout-v12-0-fa96143f4e5b@kernel.org
[2] https://lore.kernel.org/r/20261229161806.384921-1-dario.binacchi@amarulasolutions.com
[3] https://lore.kernel.org/r/20261229161234.381463-1-dario.binacchi@amarulasolutions.com


Dario Binacchi (6):
  drm/lcdif: Enable runtime PM before creating the initial state
  drm/lcdif: Stop the controller in hw_reset
  drm/lcdif: Implement hw state readout
  drm/bridge: fsl-ldb: Implement hw state readout
  drm/panel: simple: Support hw state readout
  drm/lcdif: Skip the modeset for an equivalent mode

 drivers/gpu/drm/bridge/fsl-ldb.c     |  69 ++++++
 drivers/gpu/drm/mxsfb/lcdif_drv.c    |  36 ++-
 drivers/gpu/drm/mxsfb/lcdif_kms.c    | 347 +++++++++++++++++++++++++++
 drivers/gpu/drm/panel/panel-simple.c |   6 +
 4 files changed, 452 insertions(+), 6 deletions(-)

---
base-commit: 77169582385d98c10c4504f725f3761242dbd202
branch: ctouch2-sro-rfc

-- 
2.43.0

