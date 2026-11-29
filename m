Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6915606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:18:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5ItMdJc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D8EDA10F1C5;
	Mon, 30 Nov 2026 15:18:41 +0000 (UTC)
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com
 [209.85.221.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F43310E47C
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 00:25:17 +0000 (UTC)
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4b52fcb410dso3871603f8f.1
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 16:25:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795911916; x=1796516716; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=M612Nl4lfju4vo/hLA7z4CkJST4vuSniUzavd9fH82s=;
 b=t5ItMdJc0xVsX+GTkAQmTt3hm3KeicerFK9VYKuUy7CbuwTFmuwDDkt0x9w8I9ZH65
 XSQm4mlx0TQnADPUSaOIOnYPVBxgOmlhCEDtkh45YAm8955XcjDnBFuTjboDl1xoW++v
 V0+lv8eVzUxO7Gp5NzyR/HU6+8EvKFg8nECzoD1GzDLqbaEKrPa1i0DO2snY2mQOiDA9
 ApJ4t5bGr+4pM810XGbMMZ9FaTlMD2AOjVUNuFSm+/SUvngPycee9GG7MrWr4cwTw4hZ
 J5uLym2GJvr69mJkSJsrFqGMMvK+aNTG/wbw3UxQAlE9hzb39t6b7NTsuhtj9GS5VJiR
 kCGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795911916; x=1796516716;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=M612Nl4lfju4vo/hLA7z4CkJST4vuSniUzavd9fH82s=;
 b=p5m5S8xPy5bKZfQbsbNN7p6EnkNGjwItvgVxUxkdxjfe44DypSVSsfKXVCVZW/K9VN
 TWGBy8t2FRsWvueOSbao3E/ZoMG9VVWxezrc6cM5V6j+cAV7qP0P5iuaNF7L9pIPCiME
 o2EoKXjY3+fvFRC/6cNkvoOwCZ+q/m2R49PcF5AKtSwvk65CThpjpMp1DgsYdNnqoIL2
 69n9RUei8TPrq1yxuZWyTK+qMa/8i/qg+Z9S0N4/hNvbinGxNwbBPC8bTvj8+ysEInbK
 Kzz0zhEc6Riqv4Pj0R8NYOGaN7lkTtLhdMeoLLv8FkxXCbfhr4qDWHVfWt7+/hdHaI8s
 zMEg==
X-Forwarded-Encrypted: i=1;
 AL+hErE4im8B0DZu5RXNDIAqTyh3qFaUpPfVOG7tvQnR7Ov+UsE9NN+g355cyRGJEdbzx3Ls5N9KqOsoSFE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/vyOaruHgBVU4pk7WhKLYLYwQXGqsAfqy5dGVhyKfYUKn6bs5z
 4EfX4E8uo3CKEep6b8VSag12TRi394MTC8zP5Ha2aGkUCvpQZ2LD+th+
X-Gm-Gg: AZFdTZfmomt6UCM2ICuoS57iPDI/lBWkL/8RN1Pa9rslcmn9CAINscRllNpPfl34xCT
 AV93gCLVP8xTegBMob2ignn7v4WhJDCDVmnOjsd5aWNxRZuZlVyu11GRLZXyiLCs9tdIMEIXWT5
 HkOt3lCCmgT/dnhiUcbtIsakDUHa9/gpUDO+pRdiItZTRiPd5cVvroPpGfs8wMoa8KrE21RepaN
 tFb3RleStILhhGtPz3saLn052mZXsZsWgurBwK3NbH5QTQKhyw9G+eD+utqyE9qLjifGO/2cjFk
 EGyqtfOpQ9QyAyyFlmD89XdBpjnSff9SKrj+oFXqeg37VgsMpr7cn4a4yIbWmCCbcX/hXM29gwx
 5KF0/KUIHWXJFPeyxzAzJA5iWlN6sjpPq6viE9c2Q6708ukowSTsMmZrPpFzWHDSn37fdPW6xrI
 pPgGb7sytec54AFAjoJphWo5HsAeuyrVQxG+OJsFaqpwyAIkzUXX9aAoo66IR5asXFapOLPq107
 FdgN3+FctB+GWKbXOqkZxuXFzEGufwNR0n7RXfcrhJYwJE2VKlDbdL7Ze0tIuR9JTrvoLRM31Cr
 HVA1OJUkiDHjOh5MxP7G4UI8h/fCDY3yJnYmpLnVzFrCJD/238hm21AjtYb01Pq4MWE2VKB8MSc
 =
X-Received: by 2002:a05:600c:4504:b0:4b4:a551:681a with SMTP id
 5b1f17b1804b1-4bb887fc396mr589799025e9.3.1795911915875; 
 Sat, 28 Nov 2026 16:25:15 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de.
 [188.245.103.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b70c05b9desm31325618f8f.54.2026.11.28.16.25.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 16:25:14 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Michael Srba <Michael.Srba@seznam.cz>, dri-devel@lists.freedesktop.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH 0/3] drm/panel: s6e88a0-ams452ef01: prepare_prev_first, disable,
 and backlight support
Date: Sun, 29 Nov 2026 03:25:09 +0300
Message-ID: <20261129002512.993570-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_LOCAL_NOVOWEL,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series brings up proper power sequencing, glitch-free blanking, and
AMOLED backlight control ("smart dimming") for the Samsung AMS452EF01
panel with S6E88A0 controller (used on Samsung Galaxy A3 2015 / MSM8916):

- Patch 1 sets prepare_prev_first = true so the DSI host is powered on
  before prepare() sends DCS init commands and reads MTP calibration.
- Patch 2 moves MIPI_DCS_SET_DISPLAY_OFF + 35 ms delay into a .disable
  callback so the panel blanks while the video stream is still active,
  avoiding ~160 ms of noise/stripes on screen blank.
- Patch 3 adds full 62-level smart-dimming backlight support (MTP
  calibration read on first prepare, revA/revC gamma generation, AOR and
  ELVSS tables, HS DCS updates) and adds `depends on
  BACKLIGHT_CLASS_DEVICE` in Kconfig.

Note: on MSM8916, smooth video-mode backlight updates also benefit from
the independent drm/msm/dsi patch skipping dsi_wait4video_eng_busy()
when BLOCK_DMA_WITHIN_FRAME is set:
https://lore.kernel.org/linux-arm-msm/20261129000502.983904-1-vlwwwwww@gmail.com/
(no compile-time or API dependency between the two series).

Tested on Samsung Galaxy A3 (SM-A300F, rev C panel).

Vladimir Bely (3):
  drm/panel: s6e88a0-ams452ef01: set prepare_prev_first
  drm/panel: s6e88a0-ams452ef01: move display off to disable callback
  drm/panel: s6e88a0-ams452ef01: add backlight support

 drivers/gpu/drm/panel/Kconfig                 |   1 +
 .../panel/panel-samsung-s6e88a0-ams452ef01.c  | 830 +++++++++++++++++-
 2 files changed, 829 insertions(+), 2 deletions(-)


base-commit: 5ce32a0c94a827ff44ee60898c28060714dcff75
-- 
2.43.0

