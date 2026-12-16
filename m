Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D370606A324
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 01:58:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEMin3qh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7DC8A10E09A;
	Wed, 16 Dec 2026 01:58:30 +0000 (UTC)
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com
 [209.85.216.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BEB6E10E09A
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 01:58:23 +0000 (UTC)
Received: by mail-pj1-f42.google.com with SMTP id
 98e67ed59e1d1-3b09a83d12aso941561a91.2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797386303; x=1797991103; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ttYAq9toVxsOU+cbooeQ5SQDk22s5AqdfsVVa+ioxPk=;
 b=KEMin3qhMyNW4vieBt//1Nci1LfAR+knA5GyfWyiGIo6Wc0QmW8g44bwidl+n/y93V
 eTfbkfSl6WIQb1TYT+AxjM7DYTm0abCzLaFJsI4Cvwc07+o6khvjrYa1qCpWujrAluwg
 K7h92gXey79S97skMkfZrIgCd7u3xYL3ynSAe1KjCKyw+f71LqXAvyxLNTyeGlAZkUXe
 SXPEFGsgsuAx9FSRfQrk0WD7ntkvl+//Rdk4noKEaQoVVyV9yr7YaU+tKaXbYPJRu5hc
 VqprYgzDCcsrxYWb/QlyjQlJZrvkrYFFAanudnglCBxuV93TSPO6mSacBUQ51ZcX8S/u
 gB1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797386303; x=1797991103;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ttYAq9toVxsOU+cbooeQ5SQDk22s5AqdfsVVa+ioxPk=;
 b=mGCfev0mDx6t1c7HLipYu1cAH6nUbgLYJ9nsuppIaN5hzMpClzqSdiDpPrg7m0IjC6
 WdhOtG68tgcNBg6TI9lq+Q6wh2zZvA5cKcBtQazvAl8I6XJD1RovCeMCEVc+NeK+g4KY
 UCNV47Km5gz8mJKl8RwFsIxT/G2sbtKHLVDUc8jtGX5e3p1/LrHjLqPKs8Y8ieF/kOGC
 IEb0ob3NL+f6MtkXJQP4qpeBhERFfSFpBXwI7H30pt5V/4Igryi3i9wVjDXyJn9hAwyv
 wUYMt08lekL8ttrhyz8oVUzCOo7xk/Tn6DVQzdsRwPMGqXNuqFfOAUcLR6ELcP1jlOg8
 An2Q==
X-Gm-Message-State: AB4q+uHPZCT7KjG92GAyrc5UWQexXtREGJWXQl73BXDDmndH5tJLRzc7
 xK+2rOdgIZHkShT+WU+BysIDaR90QFENyAsvU16OuRUykW4uGArGZH9URGWQWA==
X-Gm-Gg: AZFdTZfMiXDJ4FSvllbH0Xqb6YsWtkHga8xCs1AmN4VorXiv5YlrEe7HMDX+FBHcC3O
 8fidxsLK4QhukzVgfnvkIBou/uooMDoM9wGcoMOd/2+LCsjKi55tj1sv3JcfKpOT/IXNLOFO3TO
 csJ0L9NqFAxunLEYZxjXChHNyvZBQB0KeQSLfuvu/vADIEQLpoIAw8dwMQ9BESEMZxJ0YjLbMja
 Jp9TywGjVEXbzWa+lzbswhRdHdfm7TQGR4muCIMLbBkzT0IA/PWK4erVuq+V6rQ5mHhD5MyeS1a
 XdEqh59o7GyqqTshl9R0ycm8dHNfX+rZs5nDXK8W5Y2of0SM3rQtKGV8Zl7s88P6jXAcfygSOfp
 cHu08cyTN0FMwt4H/kGm4XSPL/CWmC6MZN1D6c5IpCUqIlg3ZGDlE58fvaPmOctEHZuF79Wmudb
 xdx43FGIuBNWRdtb8JqVSk9NZAfNni6QnP09aeqYqq7kWcSM4Z/xwDBdE4fA5/buqTTJX7iRv4M
 GzDA0TsYT3lvhy52PXZRkipYAoE679aSxUu5s5+NJkQAKz4UGjvdr3cozVJ2h7x8tyuQBi/c3NY
 PF974XBhVu/NlzrRTmaMpAlKlfrZs1TPeEESfa5YyHx8iiiaYzB6walWRqziYg8nPeHWr/djIkT
 HmMUNkPHzd9BiSndP864TGhJJ8eO/V/tSwBkPVvRoNb7kKd3eMQ==
X-Received: by 2002:a17:90b:4a90:b0:3b9:440a:704e with SMTP id
 98e67ed59e1d1-3b94c9dac39mr412095a91.50.1797386303182; 
 Tue, 15 Dec 2026 17:58:23 -0800 (PST)
Received: from daeinki-virtual-machine.localdomain ([58.124.60.88])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9352f1945sm6355364a91.14.2026.12.15.17.58.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 17:58:22 -0800 (PST)
From: Inki Dae <inki.dae@samsung.com>
To: airlied@linux.ie,
	simona@ffwll.ch
Cc: dri-devel@lists.freedesktop.org,
	linux-samsung-soc@vger.kernel.org
Subject: [GIT PULL] exynos-drm-fixes for v7.4
Date: Wed, 16 Dec 2026 10:58:18 +0900
Message-Id: <20261216015818.29997-1-inki.dae@samsung.com>
X-Mailer: git-send-email 2.34.1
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
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dave and Sima,

Please pull these Exynos DRM fixes for v7.4.

The main fix moves Exynos DP pipe clock control to the encoder enable and disable callbacks. Marek tested it on an Exynos5250 Snow Chromebook, and Alexandre tested it on a Nexus 10. This also clears the Exynos dependency for the follow-up Analogix DP runtime PM fixes.

The other fixes handle FIMD runtime resume failures, fix resource leaks in the HDMI, scaler, and DPI drivers, and reject zero-sized plane destinations.

If there’s still time, please include these fixes in this week’s DRM pull. Otherwise, I can resend them against drm-next for the v7.5 merge window.

Thanks,
Inki Dae

P.S. It looks like my November 9 pull request [1] wasn’t picked up. I’ve included all four fixes from that pull here.

[1] https://www.mail-archive.com/dri-devel%40lists.freedesktop.org/msg652097.html (https://www.mail-archive.com/dri-devel%40lists.freedesktop.org/msg652097.html?utm_source=chatgpt.com)

The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/daeinki/drm-exynos tags/exynos-drm-fixes-for-v7.4

for you to fetch changes up to da9b42f6ff546bef4e49f757b3c48ecc78908baa:

  drm/exynos: dp: Enable pipe clock from encoder enable/disable callbacks (2026-12-16 10:24:48 +0900)

----------------------------------------------------------------
Exynos FIMD and DP fixes
- Preserve the FIMD DP clock state if runtime resume fails.
- Switch the FIMD-to-DP pipe clock in the encoder enable and disable callbacks to restore video after system resume.

Exynos HDMI and DPI fixes
- Free the HDMI EDID if the connector update fails.
- Release the DPI panel node reference after panel lookup and on error paths.

Exynos scaler fix
- Drop the runtime PM reference if the scaler reset fails.

Exynos plane fix
- Reject a zero destination width or height during atomic plane validation to prevent division by zero.

Exynos FIMC and GSC cleanup
- Embed each formats array in its driver context as a flexible array member annotated with __counted_by for bounds checking.

Exynos GEM fix
- Remove the duplicate 0x prefix from DMA address output.

----------------------------------------------------------------
Avi Weiss (1):
      drm/exynos: hdmi: free EDID on connector update failure

Chen-Yu Tsai (1):
      drm/exynos/gem: Drop extra "0x" prefix in front of "%pad" format

Jiale Yao (1):
      drm/exynos: fimd: handle runtime resume failure for DP clock

Marek Szyprowski (1):
      drm/exynos: dp: Enable pipe clock from encoder enable/disable callbacks

Rosen Penev (2):
      drm/exynos: fimc: allocate formats as a flexible array member
      drm/exynos: gsc: allocate formats as a flexible array member

Shirong Zhao (1):
      drm/exynos: reject zero-sized plane destination

Wentao Liang (1):
      drm/exynos: dpi: fix panel node reference leak

Xiangwu Lai (1):
      drm/exynos: scaler: Fix runtime PM reference leak in scaler_commit

 drivers/gpu/drm/exynos/exynos_dp.c         | 41 +++++++-----------------------
 drivers/gpu/drm/exynos/exynos_drm_dpi.c    |  7 ++++-
 drivers/gpu/drm/exynos/exynos_drm_fimc.c   | 16 ++++--------
 drivers/gpu/drm/exynos/exynos_drm_fimd.c   | 10 ++++++--
 drivers/gpu/drm/exynos/exynos_drm_gem.c    |  2 +-
 drivers/gpu/drm/exynos/exynos_drm_gsc.c    | 17 +++++--------
 drivers/gpu/drm/exynos/exynos_drm_plane.c  |  7 +++++
 drivers/gpu/drm/exynos/exynos_drm_scaler.c |  4 ++-
 drivers/gpu/drm/exynos/exynos_hdmi.c       |  4 ++-
 9 files changed, 48 insertions(+), 60 deletions(-)
