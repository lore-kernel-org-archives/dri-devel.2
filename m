Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6BAD606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 13:55:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ixbhbELK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1BDEC1128BF;
	Thu,  3 Dec 2026 13:55:23 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 709BC1128CC
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 13:55:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 77FD361220;
 Thu,  3 Dec 2026 13:55:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 925961F000C1;
 Thu,  3 Dec 2026 13:55:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796306115;
 bh=DqBjnRPBYcfx0TCMT5JeDzBRgnY6Ao7FOBU2JCBB7Qw=;
 h=From:To:Subject:Date;
 b=ixbhbELKmo3JSqNNO8WgXdVuoDCjADTaIWZBEx2INsWSXPXxoZzX5YCL4LgZ1HI+b
 0R+rRRY7DzvXzduEF25WKkEEgRrge0bLf1T2fXeV6VpsIS+fzh2KNYsyDvD5aLwgnS
 sOLL5YTWJp1BN55D4SXLV7XQ4VW+Ok/PttEBqVRb8ftjXdtTQXXC8Kd0km5F8i0Lh7
 G3YDjT1HruiVLhq/GOp3fRlEZrZZ9EKBTN/+L4Rdtzoi8XP41M575ku555wl59wx87
 6yM0SGySmtAknQynsU+EuMtMaHAj7tXxUVrXkjeq68qY6fCIIMmv18/3PINYQlTGJt
 gus3eiA9efF4Q==
From: Chun-Kuang Hu <chunkuang.hu@kernel.org>
To: David Airlie <airlied@linux.ie>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-mediatek@lists.infradead.org,
 Luca Leonardo Scorcia <l.scorcia@gmail.com>, zoan37 <agentzoan@gmail.com>,
 Ben Grisdale <bengris32@protonmail.ch>, Yige Jiang <yigejiang86@gmail.com>,
 Fei Shao <fshao@chromium.org>, Roman Vivchar <rva333@protonmail.com>,
 Zi-Hao Huang <zi-hao.huang@mediatek.com>,
 Haoxiang Li <haoxiang_li2024@163.com>, Ian Rogers <irogers@google.com>,
 Ilia Snezhkov <iasnezhkov@gmail.com>, Ryan Brue <ryanbrue.dev@gmail.com>
Subject: [GIT PULL] mediatek drm fixes - 20261203
Date: Thu,  3 Dec 2026 13:55:09 +0000
Message-ID: <20261203135509.13254-1-chunkuang.hu@kernel.org>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi, Dave & Sima:

This includes:
1. mtk_hdmi: Set tz_disabled for mt8167
2. mtk_hdmi: Improve the secure output bit toggle
3. mtk_crtc: Look up connector routes in the CRTC's own mmsys
4. mtk_crtc: Skip the empty connector route slot in destroy
5. mtk_crtc: Pick the connector route on every CRTC enable
6. dsi: Fix handling of long packet reads
7. Keep the mutex node reference across deferred binds
8. Validate gamma_lut size
9. mtk_dsi: do not enable HS clock in pre-enable for LPM panels
10. dsi: Don't let a signal cut the IRQ wait short
11. dp: Unregister child devices on probe failure
12. mtk_hdmi_common: Fix clock reference leaks
13. Initialize ret in mtk_drm_of_ddp_path_build()
14. dsi: return tx_len for write transfers in mtk_dsi_host_transfer()
15. ovl: Report coverage blending on older SoCs

Regards,
Chun-Kuang.

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/chunkuang.hu/linux.git tags/mediatek-drm-fixes-20261203

for you to fetch changes up to 7f98ed92a6938cc40e20fae551ab8c2fa7db40cc:

  drm/mediatek: ovl: Report coverage blending on older SoCs (2026-12-03 13:24:42 +0000)

----------------------------------------------------------------
Mediatek DRM Fixes - 20261203

1. mtk_hdmi: Set tz_disabled for mt8167
2. mtk_hdmi: Improve the secure output bit toggle
3. mtk_crtc: Look up connector routes in the CRTC's own mmsys
4. mtk_crtc: Skip the empty connector route slot in destroy
5. mtk_crtc: Pick the connector route on every CRTC enable
6. dsi: Fix handling of long packet reads
7. Keep the mutex node reference across deferred binds
8. Validate gamma_lut size
9. mtk_dsi: do not enable HS clock in pre-enable for LPM panels
10. dsi: Don't let a signal cut the IRQ wait short
11. dp: Unregister child devices on probe failure
12. mtk_hdmi_common: Fix clock reference leaks
13. Initialize ret in mtk_drm_of_ddp_path_build()
14. dsi: return tx_len for write transfers in mtk_dsi_host_transfer()
15. ovl: Report coverage blending on older SoCs

----------------------------------------------------------------
Ben Grisdale (1):
      drm/mediatek: dsi: Fix handling of long packet reads

Fei Shao (1):
      drm/mediatek: Validate gamma_lut size

Haoxiang Li (2):
      drm/mediatek: dp: Unregister child devices on probe failure
      drm/mediatek: mtk_hdmi_common: Fix clock reference leaks

Ian Rogers (1):
      drm/mediatek: Initialize ret in mtk_drm_of_ddp_path_build()

Ilia Snezhkov (1):
      drm/mediatek: dsi: return tx_len for write transfers in mtk_dsi_host_transfer()

Luca Leonardo Scorcia (2):
      drm/mediatek: mtk_hdmi: Set tz_disabled for mt8167
      drm/mediatek: mtk_hdmi: Improve the secure output bit toggle

Roman Vivchar (1):
      drm/mediatek: mtk_dsi: do not enable HS clock in pre-enable for LPM panels

Ryan Brue (1):
      drm/mediatek: ovl: Report coverage blending on older SoCs

Yige Jiang (1):
      drm/mediatek: Keep the mutex node reference across deferred binds

Zi-Hao Huang (1):
      drm/mediatek: dsi: Don't let a signal cut the IRQ wait short

zoan37 (3):
      drm/mediatek: mtk_crtc: Look up connector routes in the CRTC's own mmsys
      drm/mediatek: mtk_crtc: Skip the empty connector route slot in destroy
      drm/mediatek: mtk_crtc: Pick the connector route on every CRTC enable

 drivers/gpu/drm/mediatek/mtk_crtc.c        | 26 +++++++++++++++++++-------
 drivers/gpu/drm/mediatek/mtk_disp_ovl.c    | 20 +++++++++++---------
 drivers/gpu/drm/mediatek/mtk_dp.c          | 20 +++++++++++++++-----
 drivers/gpu/drm/mediatek/mtk_drm_drv.c     |  3 +--
 drivers/gpu/drm/mediatek/mtk_dsi.c         | 20 +++++++++++++-------
 drivers/gpu/drm/mediatek/mtk_hdmi.c        |  3 ++-
 drivers/gpu/drm/mediatek/mtk_hdmi_common.c |  6 +++---
 drivers/gpu/drm/mediatek/mtk_hdmi_regs.h   |  1 +
 8 files changed, 65 insertions(+), 34 deletions(-)
