Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A2D7606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 23:44:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFlwXe9k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD25D10E2C1;
	Sat,  5 Dec 2026 23:44:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A73810E2C1
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 23:44:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CE93640965;
 Sat,  5 Dec 2026 23:44:47 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796514287;
 b=c5etz7njOCwW9euFFVocBHM9aCJztSMGfggVmtM+MVNvydxTWKny4KuzJe1fGzTfaA4M
 Fm/9c5idx8HSG8xdKBfm4Ziro9yXKjnwsjTSrQ+6sYgbUWvbq9+cAKCHFD+8dfjfW8UXc
 V9amFmjKSkooqykQMjo4w0HmJJVKfWtKMiLxHB74tlmxzDAijI78rm8dt+BdOH4F/VHnh
 KeheupKOdK5GwkU8NKoyqVTfJdka9+FsQV0k4Axt2gNuqPA1xAxBF//8Gf2icE+cCEQez
 uOvQFw31QZsRsNQ+l2nac8+rMxyr/DlbQ1r4MUiQyUu1biI6LfAOFBZMfFed2P/f3GA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796514287;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=/1+auuJCdpwQAYlFw5PB0FHiX0nhgf34DYYvZQ4qXOg=;
 b=GMOGUEaKiReWkqAKTK+cthGjwB0AMWH/niZyOeAlSCkDaoksUfC9rhiNQdEmI8BFAWW3
 9XDuGF2DDVkqpdkWik8WLouDKKXQNULZGtiOH8z3mNDz7+7D/FDNiEtWursdxxHJ4rD8j
 avo6hZmtDKb9+r2BS7Yab6JNfzO7dfOnVY6s+v5ejsVoxsMSonDkKYNkZBmwN+GaEo25r
 f0p2dIneBXqLNR04Xv8DsQI2Gogc2Iyns+K4+xf7hOFSXTc251etiuywkOdpIqIG5TST2
 qmL1bJqv72FqFevfMC8GP68KmQF0jo+B+Gz9e7mKAYPl5qA+iOcQ8VET4R6O6OVV/JQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 087AF1F00936;
 Sat,  5 Dec 2026 23:44:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796514287;
 bh=/1+auuJCdpwQAYlFw5PB0FHiX0nhgf34DYYvZQ4qXOg=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=SFlwXe9kNb0kg3b/FyIdcgZq8l7QIdGhiA0PN1aKf9/vfgBhtq0U66ehGIKHNAmgD
 S+xsTIF4d6oHtGuRTuQMfEyQbJQSX3FTN/OAQvxH2UssL3/ryPg+MX3wXaKh/4uLxw
 go7zXQBt6Vs1m/xoLUR+om5W/Ibf9Xu2gFZsVxqe2p4R6wMQw2kHP3ZZutW/vP8cP4
 i4965as/2Hz/Sh3lYfS8x9aqWucXW0BDeDxiGvWzPlIDoEYhQTU6NpGPlLohK4bhyu
 +NBnJpAdiRdl5e0bYc8aau3MXB3K0HTG6cJEP7AO+4eZEwlD0QrK+f4dtbAJB00oLX
 n+wBUmdnQak8w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 587CC50505;
 Sat,  5 Dec 2026 23:44:46 +0000 (UTC)
From: Alexandre Marquet via B4 Relay <devnull+tb.a-marquet.fr@kernel.org>
Subject: [PATCH v2 0/4] DRM Google Nexus 10 display support
Date: Sun, 06 Dec 2026 00:44:24 +0100
Message-Id: <20261206-drm-misc-next-manta-auxbus-v2-0-390b739ce0db@a-marquet.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANihFGsC/32NSw6CMBQAr0K69pl+RNSV9zAs+nmVmlC0H4Ih3
 N2CcetyksnMTCIGh5FcqpkEHF10gy/AdxXRnfR3BGcKE075kVEuwIQeehc1eJwS9NInCTJPKkd
 oVK2oNWdJxYmUwDOgddMWv7Vfjlk9UKe1uBqdi2kI7+0+stX7jZp/o5EBBSEPtRba1oKZqyxCe
 GVMextIuyzLBz4XDIXZAAAA
X-Change-ID: 20261023-drm-misc-next-manta-auxbus-7b5b0fd9a038
To: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jingoo Han <jingoohan1@gmail.com>, Inki Dae <inki.dae@samsung.com>, 
 Inki Dae <daeinki@gmail.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
 Kyungmin Park <kyungmin.park@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Douglas Anderson <dianders@chromium.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 Lukas Timmermann <linux@timmermann.space>, 
 Henrik Grimler <henrik@grimler.se>, Hendrik Noack <hendrik-noack@gmx.de>, 
 Nikita Zhandarovich <n.zhandarovich@fintech.ru>, 
 Alexandre Marquet <tb@a-marquet.fr>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796514285; l=3280;
 i=tb@a-marquet.fr; s=20261023; h=from:subject:message-id;
 bh=+ke+DSmnAtJkPa5efhciC6JxLVWkxsZilovEyOAN6LQ=;
 b=+/I1efluoiQ+ix7AnMlui1bKPDUDhB7jMAMltXdNl2qT/e4KarzV1l8oHdGItnQV3eO9db2Gl
 WTgY17pPgR9AO5APJlIySJmIR9ooNn8SIUtJHPxjDWnaHa2DsrHgIzg
X-Developer-Key: i=tb@a-marquet.fr; a=ed25519;
 pk=zVRSO6FDK46rqmeA2GuzAhM24eFlUq1QpmXi9/KCFyk=
X-Endpoint-Received: by B4 Relay for tb@a-marquet.fr/20261023 with auth_id=1334
X-Original-From: Alexandre Marquet <tb@a-marquet.fr>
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
Reply-To: tb@a-marquet.fr
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series proposes to add an entry in panel_edp for the panel used in
the Google Nexus 10, as well as two modifications in analogix_dp and
exynos_dp, which allow to effectively enable the use of DP AUX channel
on the platform.

Signed-off-by: Alexandre Marquet <tb@a-marquet.fr>
---
This is v2 of the series submitted on 2026-10-27 [2], containing only
the DRM patches (analogix_dp, exynos_dp, panel_edp) that were separated
from the original display support series [1].

Changes in v2:
- PATCH 1/4: Release DP_INC_BG if needed, and make sure not to change
  the current behaviour of analogix_dp_set_analog_power_down() when
  called with ANALOG_TOTAL.
- PATCH 2/4: Fix typos in commit message, better description of the
  changes.
- PATCH 3/4 (new): put the various panel_delay in panel_edp in lexical
  order
- PATCH 4/4 (was 3/3 in v1): - Fix typo in the commit message.
			     - Add and use a new panel_delay
			       delay_200_500_e97.
			     - Document the source and reasoning for the
			       display timings in the commit message

Please note that a functionally equivalent (and better described)
version of PATCH 2/4 can be found in [3].

[1] https://lore.kernel.org/all/20260423-manta-display-v1-0-196f80c5673a@timmermann.space/
[2] https://patch.msgid.link/20261027-drm-misc-next-manta-auxbus-v1-0-3a45c3cf531d@a-marquet.fr
[3] https://lore.kernel.org/all/20261119223843.3694307-1-m.szyprowski@samsung.com/

To: Andrzej Hajda <andrzej.hajda@intel.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Robert Foss <rfoss@kernel.org>
To: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>
To: Jonas Karlman <jonas@kwiboo.se>
To: Jernej Skrabec <jernej.skrabec@gmail.com>
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Jingoo Han <jingoohan1@gmail.com>
To: Inki Dae <inki.dae@samsung.com>
To: Seung-Woo Kim <sw0312.kim@samsung.com>
To: Kyungmin Park <kyungmin.park@samsung.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
To: Peter Griffin <peter.griffin@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>
To: Douglas Anderson <dianders@chromium.org>
To: Jessica Zhang <jesszhan0024@gmail.com>
Cc: dri-devel@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-samsung-soc@vger.kernel.org

---
Alexandre Marquet (4):
      drm/bridge: analogix_dp: deassert DP_PHY_PD on power-on for exynos
      drm/exynos: exynos_dp: change poweron/off to encoder enable/disable
      drm/panel-edp: put panel delays in lexical order
      drm/panel-edp: Add SEC LTL101DL02-002 panel

 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c |  84 +++++++------
 drivers/gpu/drm/exynos/exynos_dp.c                |  40 ++-----
 drivers/gpu/drm/panel/panel-edp.c                 | 138 ++++++++++++----------
 3 files changed, 132 insertions(+), 130 deletions(-)
---
base-commit: b5a1ab58fb6535064d79c26f3d53936e88769339
change-id: 20261023-drm-misc-next-manta-auxbus-7b5b0fd9a038

Best regards,
--  
Alexandre Marquet <tb@a-marquet.fr>


