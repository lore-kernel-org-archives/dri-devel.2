Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27CE3606A32C
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=XRYdV1jH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8887E1120B0;
	Wed,  2 Dec 2026 10:39:13 +0000 (UTC)
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com
 [209.85.221.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A0AE810E80E
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 10:39:07 +0000 (UTC)
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-48dee593f18so12283294f8f.3
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 02:39:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796207946; x=1796812746;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=rKph0XKl+t9ze7ghSBfw7wG9WizEyddx/TTc9h5GTLo=;
 b=XRYdV1jHxbsMcxS7ZAq55UeKi+hEHh7qJnfz8ojN8k0v8dvcHmAvLsx6bFD945yoQO
 IMewY5HfbN9sXlgZ3lePR4FG7SwkXKVS8YAmiu4qXLhiLQYLdb6Udr7eSDzCZOwC2I5a
 oLnkLqqP744iAVXqnMiF7wQid9nCyt5u7yKhM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796207946; x=1796812746;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rKph0XKl+t9ze7ghSBfw7wG9WizEyddx/TTc9h5GTLo=;
 b=CatLIaJnhUlXgblre3Zcju+J/4C8JbG/nS7+ta+AibTqqNRe8P27iXUE4/ZkM76X/7
 xNVNepbf4IgGQ5o41XHJofpyQBiJlNjPefBIRh5ptYJeEOR+AJDCCUtpVfsrxy+Np8r2
 b5VKWhpTvZwuktou6xU0SyUoVrxzHhMjegU7/Nu0nio4necO5a+8xTdqdsz7ofPJsRI7
 jGGcTIoEX09y6NfMkL5WpOI9Rk9h8AqaN4B2sV6XuY7DVgJH7/6FsCCK1cYJLvgOX0T6
 B61RiGAg+1wVD5X2YVyNeTkC0ptbMBbSIfzhnkunuzxIEpDZDstrXnng4fLohrpxl9LG
 oxlw==
X-Forwarded-Encrypted: i=1;
 AL+hErEFwhzQaodYZytiU5bqls/mZYDoQnpRKBtw8q5U0S1/jqad1Cxvpo+OH5s7YyVv5qsCfJSvUi5gSgU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8kEcTGPMbmnF7cgoBCPclsEdPo1XFW3ykFRIyfDBkriy9xScmc
 nQGuqaJtkjT8GSRjvTjsxhl5Ywv4S845DsCzYG6haWJNBcI2xIPCZLEiOOY3AB54FvI=
X-Gm-Gg: AZFdTZfm/ZEhxtyo73l9MJipGeFtG8mtej1GJahi4hPy39xKLRPZHqZkRcRoKsB7tLk
 8m8tcDHYqjB7TmJhq0nLDCyLDjojSdWKj1Gj2LMsCHlV+WXnfQKKoiL+A45WuuLjAbzhc7hc9Ty
 naV6i9m2lEIKf78IDe0S6ONTyXeQf8N+pqmsLmuMAmnim/dl3ZjTMkGG2DKmcp0N4KzxjiJYcyy
 b7NX14iV9sjLR9yBTo7ArkJt1bzMsuV0SKuKVFAMUS8foRe1HEHH9aWFqHCSSSpN9u+PTtoxLeH
 ShN+NKuhy9YMAmfW1x7EDQRQsLwL0h6T1/mnWGKOKl4VpqBfzENhYKUllL4031K7cLndDGX7rBm
 xuMCOAwK4XejJdulhVkLZe0r21S+PmMpZchHpZbd6Yho3sd5g8gG591AEvR3c+aqV+oT/WKBTbN
 MB9ZnxmuS9N0p3t0WA5QaYdTK1lh2T+wxs/p6cfDHa5Mvj8+0GejoaGTlqFPRMoIV+igRSp2Kbz
 WtV9wsYtd+44ZhNJVN3/U2OxX9Dlv9Jj7hKJPmwjKQdc3ddLm32f7Fz0jGouKHDIUTxVXfzMilm
 3nC1n9g8PD2Zo7aN7a3gNVpTVdUpNeOJHmcl6GouJ1aG/rvPCZGFV7ycGR3tevSxoRq5ozf/D7W
 mEknnVZ/q9V7GB5c29ic/
X-Received: by 2002:a05:6000:4b19:b0:48e:3bc4:a367 with SMTP id
 ffacd0b85a97d-4abb3678d71mr72459466f8f.33.1796207945973; 
 Wed, 02 Dec 2026 02:39:05 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf61e8sm79130701f8f.11.2026.12.02.02.39.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 02:39:05 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: Valeriy.Yatsenko@bshg.com, simon.holesch@bshg.com,
 michael@amarulasolutions.com, linux-amarula@amarulasolutions.com,
 Leonhard Hesse <leonhard.hesse@bshg.com>,
 =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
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
Subject: [RFC PATCH v2 0/6] drm: State readout for the i.MX8MN display pipeline
Date: Wed,  2 Dec 2026 11:38:48 +0100
Message-ID: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
It is a proposal for the panel takeover left open by the last patch
of [1].

The series is based on [1] and on the panel fixes [2]. It needs [3]
to keep the power domains of the display on, and a bootloader that
sets up the pipeline as Linux does [4].

Tested on i.MX8MN (BSH SMM S2 PRO).

[1] https://lore.kernel.org/r/20261127-drm-state-readout-v10-0-0259582d45a8@kernel.org
[2] https://lore.kernel.org/r/20261202100443.565075-1-dario.binacchi@amarulasolutions.com
[3] https://lore.kernel.org/r/20261122205136.138173-1-dario.binacchi@amarulasolutions.com
[4] https://lore.kernel.org/r/20261202102716.572884-1-dario.binacchi@amarulasolutions.com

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
  drm/panel: Add sro_enable_resources hook
  drm/mxsfb: Use the bridge connector
  drm/mxsfb: Stop the controller in hw_reset
  drm/mxsfb: Implement hw state readout
  drm/bridge: samsung-dsim: Implement hw state readout
  drm/panel: synaptics-r63353: Support hw state readout

 drivers/gpu/drm/bridge/samsung-dsim.c         | 130 +++++-
 drivers/gpu/drm/drm_panel.c                   |   8 +
 drivers/gpu/drm/mxsfb/Kconfig                 |   2 +
 drivers/gpu/drm/mxsfb/mxsfb_drv.c             |  26 +-
 drivers/gpu/drm/mxsfb/mxsfb_kms.c             | 369 +++++++++++++++++-
 drivers/gpu/drm/mxsfb/mxsfb_regs.h            |   3 +
 .../gpu/drm/panel/panel-synaptics-r63353.c    |  33 +-
 include/drm/drm_panel.h                       |  10 +
 8 files changed, 552 insertions(+), 29 deletions(-)

---
base-commit: d323a163981f3e3b1b8c40bd2aa0c416d0d9c7d8
branch: drm-sro-rfc-v2-send

-- 
2.43.0

