Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED5E7606A68E
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=bJxik+fD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 62E8D10F7D7;
	Tue, 29 Dec 2026 16:18:21 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 919BA10F79F
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 16:18:14 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bf34cbec06so14267105e9.1
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 08:18:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798561093; x=1799165893;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=a2AatYbfbfVAj1gz38NI+peb181Coh230+GBgZ0jNP8=;
 b=bJxik+fD63SKaDdrPg6DG0keY8X+TDMOHMLSWpaD9JKBU0MfUUM1ed1iPajaSl+rYT
 DN/NO8dY+TOkfjLAhlR3yRLqYGASyDYe6z5VY7su0RIkodZB8iLkdu93bLAlXHrw2Fwa
 QVHQ+hshc3VPyqHaKzQoBcWBHLSrKu7qugrQY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798561093; x=1799165893;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=a2AatYbfbfVAj1gz38NI+peb181Coh230+GBgZ0jNP8=;
 b=EVTjQi3SseQzL72q8Qyhv0orVwoEzhWrhNDGWTJWdVZ8+m/y5GUUCJuNRR+oD950w+
 OMbSPCBYt9pF5bX24iHr04apay6rs+t4AFNN+fveCnmRGbZe4oVpUQRd7XTwUmejy2Jx
 3yPfYuW/CuKk/G8qJRKl4K9IV+TzbUqVSJG1HibTwAzpX1vG4+X9hCdqYEXelLGSHYIc
 8Jb72sAnDTK9pEBlBaggXcDe9L3x7vjw3hCzpE6Fq7CKpTMQtI4d6Kjoenm1f3c/9FyB
 8NGhx8tLtUpFSECkj7FM+D2jYNpbEch4yfhjM28cIdoI+0IqBk8VnBb1coqdQvVgJfz9
 +Z7w==
X-Forwarded-Encrypted: i=1;
 AL+hErEZ3E8VfOhNRqPmN7uCcZ1OzLaU9k8BF/LIyuCzwWSRTNa9JbFVzmAczhizM0FfEYno5uBgNmzX1l4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFq5A0C7V4YHjQG9GiP/twrIVjFKQxuQss9xAx71VgJ+2ptJrO5
 8KWSAIEuGyZ8ANQ4yVYoIcVUwlt6GXjABk/3Nex4t5p9xdSH/IOHk0IXyfP9oWLBTyY=
X-Gm-Gg: AZFdTZcW+pY0BLzPzhDNOwqAzT6MnFhEkBD1c3colo5jwysPVMWO3sr+mPpZCWrhxVY
 WCvxZoQuLChOym+HA4vU++xAb/8G3itJPTvmFoxU+sFvtScB+fH+ise7kb6fRRQ/LciSivUAuuD
 pLuNX8tGUcdadhMbTNgjiyFrF2fVt5Fr70buU6Sr8bjOXeT3PEhSZgxQxt8/+q5JDtDk2APFJOi
 i5r81XO8t72D1sul6k4IhrbyXdMSoaDVpKc2hNEhtQfDh3Y8zh/8bksYC046H1kr7nIicguET/Y
 3BQycv9RFH/oIPmog1muiZOHtddZZMqYvrYUwTXdujLiiLLZAylnRfkfTStPL5a2KCZgCtUD+dI
 zTjQ+3I2yHnKT/KK3K8f0O/Xp9+LKLfOcV6K4rZgoIA1C24mSlwUJ5XcGoiZjtHPKeorMhmQNzw
 //Uq4cq/XSk2HdjNe29oNVj7ONmgs556P6YPOlc0rB3lDAStvg+Z87+SdtU/BsHz96fSn1j3s8v
 /OPr4DTul7x0LUaef0gvc1hXV26zenCe9yNswaQwTLR3MdW1eO/SB6FDb3a+w0zE2lRUJC19CQO
 OKpSimQRpUylDmrp4Kce41HvWcbNCH+J/IvQxSgqVt1Fd2rqfduw2HgBSBDn0gY5AkRtGE0ih3V
 DJxcS8ihGDc774Ve4Kh5TnkV/YJwVIX75r5p9zhyPJ7Ceo+1qn2k1ouwdqKJp2PpL8iQUnF/TS3
 qOqUGjtTafPa4/hr4R/3oCe+OBof6kQdS6l1lmKTfsq4Z6Og==
X-Received: by 2002:a05:600c:c167:b0:4bd:81fa:b086 with SMTP id
 5b1f17b1804b1-4bdcf8d6318mr389606395e9.20.1798561092900; 
 Tue, 29 Dec 2026 08:18:12 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcc57fe06sm651180005e9.1.2026.12.29.08.18.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 08:18:12 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: michael@amarulasolutions.com, linux-amarula@amarulasolutions.com,
 =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
 simon.holesch@bshg.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>, David Airlie <airlied@gmail.com>,
 Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>,
 Inki Dae <inki.dae@samsung.com>, Jagan Teki <jagan@amarulasolutions.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Jessica Zhang <jesszhan0024@gmail.com>, Jonas Karlman <jonas@kwiboo.se>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Marek Szyprowski <m.szyprowski@samsung.com>, Marek Vasut <marex@denx.de>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Robert Foss <rfoss@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>,
 Simona Vetter <simona@ffwll.ch>, Stefan Agner <stefan@agner.ch>,
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: [RFC PATCH v4 0/6] drm: State readout for the i.MX8MN display pipeline
Date: Tue, 29 Dec 2026 17:17:56 +0100
Message-ID: <20261229161806.384921-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

This series implements the hardware state readout [1] for the display
pipeline of the i.MX8MN (LCDIF, Samsung DSIM, Synaptics R63353 panel),
so that the splash screen shown by the bootloader stays on, without a
modeset, until a client draws.

The first patch adds the hook a panel needs to acquire its resources
when it is found enabled, without being reset and initialized again.

The series is based on drm-misc-next and on [1] without its last two
patches, which are not meant to be merged. It needs [2] to keep the
power domains of the display on, and a bootloader that sets up the
pipeline as Linux does [3].

Tested on i.MX8MN (BSH SMM S2 PRO).

[1] https://lore.kernel.org/r/20261218-drm-state-readout-v12-0-fa96143f4e5b@kernel.org
[2] https://lore.kernel.org/r/20261122205136.138173-1-dario.binacchi@amarulasolutions.com
[3] https://lore.kernel.org/r/20261207165536.1403238-1-dario.binacchi@amarulasolutions.com

Changes in v4:
- Update the note on the bridges used with this driver
- Use drm_atomic_helper_sro_find_refresh_rate(), renamed in v11 of the
  state readout series
- Rebase on v12 of the state readout series
- Drop the dependency on the panel reset polarity fix, merged in
  drm-misc-next

Changes in v3:
- Rename the hook to atomic_sro_enable_resources
- Make the patch standalone. It no longer depends on "drm/panel:
  Prepare and enable panels read out as active"
- Reword the comment on the rate of the clock
- Drop the rounding of the mode clock
- Rename the hook to atomic_sro_enable_resources
- Rebase on the fix of the reset GPIO polarity
- Request the reset GPIO deasserted at probe instead of as is
- Drop the check of the reset line from the hook
- Rebase on drm-misc-next and on the fix of the panel reset polarity
- Make the panel hook patch standalone

Changes in v2:
- Rename the hook to sro_enable_resources
- Call the hook from the panel bridge install state added by the
  state readout series
- Set the atomic_sro_install_state hook of the mode config helpers
- Use drm_atomic_helper_sro_find_refresh_from_clk() for the mode
  clock
- Use drm_atomic_helper_sro_create_gem_dma_object() for the
  framebuffer read out
- Use drm_atomic_helper_plane_compare_state()
- Update the atomic_sro_install_state hook to its new prototype
- Save the mode read out from the hardware, as no mode_set is run and
  the PLL is configured from it when the bridge is enabled again
- Rename the hook to sro_enable_resources
- Rebase on v10 of the state readout series
- Drop "drm/bridge: Add atomic_sro_install_state hook", part of the
  state readout series
- Drop "drm/mxsfb: Switch to drm_mode_config_create_initial_state()",
  merged in drm-misc-next

Dario Binacchi (6):
  drm/panel: Add atomic_sro_enable_resources hook
  drm/mxsfb: Use the bridge connector
  drm/mxsfb: Stop the controller in hw_reset
  drm/mxsfb: Implement hw state readout
  drm/bridge: samsung-dsim: Implement hw state readout
  drm/panel: synaptics-r63353: Support hw state readout

 drivers/gpu/drm/bridge/samsung-dsim.c         | 130 ++++++-
 drivers/gpu/drm/drm_panel.c                   |  23 ++
 drivers/gpu/drm/mxsfb/Kconfig                 |   2 +
 drivers/gpu/drm/mxsfb/mxsfb_drv.c             |  26 +-
 drivers/gpu/drm/mxsfb/mxsfb_kms.c             | 368 +++++++++++++++++-
 drivers/gpu/drm/mxsfb/mxsfb_regs.h            |   3 +
 .../gpu/drm/panel/panel-synaptics-r63353.c    |  23 +-
 include/drm/drm_panel.h                       |  10 +
 8 files changed, 556 insertions(+), 29 deletions(-)

---
base-commit: 2f90014d388a396877f6292c70ddc7d7c3b1e4be
branch: bsh-sro-rfc

-- 
2.43.0

