Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0FE6606A32C
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dOGgwBQ2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C94A112969;
	Thu,  3 Dec 2026 14:53:46 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0CA1B112969
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 14:53:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 062A3629D0;
 Thu,  3 Dec 2026 14:53:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E74301F00899;
 Thu,  3 Dec 2026 14:53:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796309617;
 bh=dhJf6B/B9+Ywy9E+ouJzvGiiwrHmkyZtJCU3jYyPoY4=;
 h=From:To:Subject:Date;
 b=dOGgwBQ2JP3nB1lsktdRXjdazx+arBh0xIjaqxiRd2ONm08wOmUviURYBQmGgtmOw
 b4scwAA4GpdGBBqBDVQKZdpUZnrrFY2LONnHLT6E1AYpK9hOCJ1TQ0LiJgntiC6wtx
 +N1dNCjF0PoDs5HSJ59azfuqFmajZxXwGqbVNGIQzTwhsEo4LKFGLqoO3/1YxAL4es
 rPYYQGV3Ovec8H9hYgaSLiJc3o1ny2Auc4ET2VLuyKF6EZnsv0+fPfafK5VKwX++pT
 X0vSz5UVzv/FQDduUyFo6Vz/Wj91US4++xYW9J2Cgp94MiUTmyL+IqfKNvaWSNfzzq
 aOKsOt2N/+mGA==
From: Chun-Kuang Hu <chunkuang.hu@kernel.org>
To: David Airlie <airlied@linux.ie>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-mediatek@lists.infradead.org,
 Ryan Brue <ryanbrue.dev@gmail.com>,
 Luca Leonardo Scorcia <l.scorcia@gmail.com>, Peng Fan <peng.fan@nxp.com>
Subject: [GIT PULL] mediatek drm next - 20261203
Date: Thu,  3 Dec 2026 14:53:33 +0000
Message-ID: <20261203145333.5155-1-chunkuang.hu@kernel.org>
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
1. dsi: Force command mode in mtk_dsi_poweron()
2. dpi: Add compatible for mt8167
3. Add support for mt8167 Digital Parallel Interface
4. hdmi: Use regmap_assign_bits() for conditional set/clear

Regards,
Chun-Kuang.

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/chunkuang.hu/linux.git tags/mediatek-drm-next-20261203

for you to fetch changes up to c8c606d4a05a341c85e006667ce64d7600fc08b9:

  drm/mediatek: hdmi: Use regmap_assign_bits() for conditional set/clear (2026-11-16 15:07:37 +0000)

----------------------------------------------------------------
Mediatek DRM Next - 20261203

1. dsi: Force command mode in mtk_dsi_poweron()
2. dpi: Add compatible for mt8167
3. Add support for mt8167 Digital Parallel Interface
4. hdmi: Use regmap_assign_bits() for conditional set/clear

----------------------------------------------------------------
Luca Leonardo Scorcia (2):
      dt-bindings: display: mediatek: dpi: Add compatible for mt8167
      drm/mediatek: Add support for mt8167 Digital Parallel Interface

Peng Fan (1):
      drm/mediatek: hdmi: Use regmap_assign_bits() for conditional set/clear

Ryan Brue (1):
      drm/mediatek: dsi: Force command mode in mtk_dsi_poweron()

 .../bindings/display/mediatek/mediatek,dpi.yaml    |  1 +
 drivers/gpu/drm/mediatek/mtk_dpi.c                 | 23 +++++++++++
 drivers/gpu/drm/mediatek/mtk_drm_drv.c             |  2 +
 drivers/gpu/drm/mediatek/mtk_dsi.c                 |  9 +++++
 drivers/gpu/drm/mediatek/mtk_hdmi_v2.c             | 46 +++++-----------------
 5 files changed, 45 insertions(+), 36 deletions(-)
