Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85973606A327
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:36:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=qksy1Qfu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 014C8113456;
	Fri, 11 Dec 2026 14:36:10 +0000 (UTC)
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com
 [209.85.221.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5164C113435
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 14:35:39 +0000 (UTC)
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-48dfc0421d9so725950f8f.1
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:35:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796999738; x=1797604538;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=jNUQOj/gNQ9ZcaFMvWgDIYtAvh1gFamRN0aj3XImEJU=;
 b=qksy1Qfulg5E3xqH7EoLuXVuikmHaKY09No0pLx0B6lbjVEY00RkBgBSxW1Mayv2DZ
 f9qALIao3MtMi6445p1ar55+x2Aet3v24imEzD98meCTXfFPdCjcPo01JbN7Xfm+4nBv
 S5eQa18aro4BlBNi9IDHtTITaK1NRsNWLv0ts=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796999738; x=1797604538;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=jNUQOj/gNQ9ZcaFMvWgDIYtAvh1gFamRN0aj3XImEJU=;
 b=T1WT+a8xR1uBhsZj3ck0Rh245qmayC8byldGYsq9+bb/BCYJD9Hff2gYHuuwp23W0R
 6tvk51uU3kWg1BbO7u9IRHpFabGMcrp9utvPoujugW0KdkG7Zfrn6KOyftz8OqTjJXfA
 3AuxFY997HJumLzLrswFJtyIdbz+/aP0IerxAM1PoKQUSFDxyF4gSDp/DWusJCwKs0+f
 ZH0O8QzehiU2k4e0gjeUbsRaiCWG4E9lBd0CLEHzGUI+u07qWLPadKnnlQ2EGavt6bwS
 5L3xNPSO/s2y/DWu1+YxssFZ0MryDt9okmiEAhEmr6khXxVKNh79jWQs+tvtFqEfHjfg
 aFRg==
X-Forwarded-Encrypted: i=1;
 AL+hErFWGgXgZ42Nx7jT0Yhj28HFhymnvvreVTFGLxHVC7q7gE/7kApOnHnfBwA+nZrpuKwl/QTIg2pZN38=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGCxlYPexZdXqWjrtGLbvlS4ltw0NRwyk6RyGvU2vk5d04cT4rM
 RP4Kvi6jTqGwrih8CA/ooWEZX7kzb/E2n9OBj0WzCyRdQ/u7i20Kcw+I3imUs7FtFqU=
X-Gm-Gg: AZFdTZdTx79blQbdsA/5Bfxsse+X6HUEB4+Lk7J8kvbYOrrOTKH4lYdiSxsRVSh+zOM
 2wZ8XtTcbslDH91b+VW/GiMOUG8htTHXjp4fjMnzFj43U07SSB9VFz50uAvbsat2H+OLPwsXiOf
 ySwqvxCx7cJNQvcAHyU/6KThy0eAhK82wmJVFYqYdBZC9eoF2FjuG7oU9OgKMBSDYhKUGuU1kf0
 rsNhnTzUjsBk8eweT7NOG/epjHhVKV2uYUffNE40de3PM4rDzX0p1JV3NqDcp2qY5a4kB5NqdGc
 Y+477seNcIFNTcCDyED46O6TA3LlGWVQ9f6WPUdNywwzna6uysZblA+EiuZOFVNDsYrSohsfEpa
 wx+nhN9gfXkTIK17glllNDJYCumaoGVn792hFv45d1U0X3AeyZILX/DmcdQScisRYyvBamfhYK1
 SzY4qieonaySu0RlMpt2AW0311fsYcQvSbEy2V5+7yfSTTrP+XWV9M1yEUeQrgZxybbSE3adyEV
 JguTXbUoBtsLiyC+hsUqHFI5RuAFpGBrW+Rio/UgSsvkZGK6vVnX15c7+hsFD1J5k2yClNSaqpa
 zJ4Lpie7IGF1jKsFQcHdOgbJ9TtXH8BoFexLAH3HCVRD0HN6WSYT1LXP1RXRzI5NkmWLEZnH4PS
 qP0bHB485Cf8JWlf0YcZmShKACFww5eImfUtduVAqGjEOn0ZlAK/RSV8WbMmR5s1nvEF8QRJrZN
 NOC30447TCRyeMNFsk8+fgHQtO45eZlA==
X-Received: by 2002:a5d:5958:0:b0:4ad:5e91:8fcb with SMTP id
 ffacd0b85a97d-4e33dee8194mr3649539f8f.25.1796999737274; 
 Fri, 11 Dec 2026 06:35:37 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-82-88-50-146.business.telecomitalia.it. [82.88.50.146])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e341e7ab52sm6229904f8f.28.2026.12.11.06.35.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 06:35:36 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: linux-amarula@amarulasolutions.com, michael@amarulasolutions.com,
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
Subject: [RFC PATCH v3 0/6] drm: State readout for the i.MX8MN display pipeline
Date: Fri, 11 Dec 2026 15:35:05 +0100
Message-ID: <20261211143522.1625424-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
It is standalone and takes the place of the last patch of [1].

The series is based on [1] without its last patch, and on the fix of
the panel reset polarity [2]. It needs [3] to keep the power domains
of the display on, and a bootloader that sets up the pipeline as
Linux does [4].

Tested on i.MX8MN (BSH SMM S2 PRO).

[1] https://lore.kernel.org/r/20261127-drm-state-readout-v10-0-0259582d45a8@kernel.org
[2] https://lore.kernel.org/r/20261211135659.1610084-1-dario.binacchi@amarulasolutions.com
[3] https://lore.kernel.org/r/20261122205136.138173-1-dario.binacchi@amarulasolutions.com
[4] https://lore.kernel.org/r/20261207165536.1403238-1-dario.binacchi@amarulasolutions.com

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

 drivers/gpu/drm/bridge/samsung-dsim.c         | 130 +++++-
 drivers/gpu/drm/drm_panel.c                   |  23 ++
 drivers/gpu/drm/mxsfb/Kconfig                 |   2 +
 drivers/gpu/drm/mxsfb/mxsfb_drv.c             |  26 +-
 drivers/gpu/drm/mxsfb/mxsfb_kms.c             | 369 +++++++++++++++++-
 drivers/gpu/drm/mxsfb/mxsfb_regs.h            |   3 +
 .../gpu/drm/panel/panel-synaptics-r63353.c    |  23 +-
 include/drm/drm_panel.h                       |  10 +
 8 files changed, 557 insertions(+), 29 deletions(-)

---
base-commit: 973326bb9e75dd0eabf6a860b3eb61c09d50f5e5
branch: bsh-sro-rfc

-- 
2.43.0

