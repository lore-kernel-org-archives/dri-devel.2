Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C9CD606A322
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9qEgmBf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ABB5B11294C;
	Wed, 16 Dec 2026 14:48:22 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BBDE910E97A
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 14:48:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A6E8C60F84;
 Wed, 16 Dec 2026 14:48:10 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797432490;
 b=v5cHdmofTT5leebbu33jPqMDJvhzlFqKLc3m2Nr225hxlp3ryXtvkmxjZJJMXBOZ9oJS
 cXK51zH/JQqa7YNXFPnkT3Dn2HITXKX9q0dCprECI9GggfDPc06MjfGoYX9uj6W+hREhH
 g9uI4rwdW480U1xAszRcLmpF5+bDWoHUvVrhQApPCe+QbT1jtaV3y9h82MkPtxZw6MmF/
 FSKbeSNw9Qm6nbFfYH3JmAckYeCsUQ/R2OfGt0LdzTiMtSuzd+35E65MI28T7bNGFGjTG
 QjYULgqo/puqnv6jHvwohYj7WBiqtx+u0fhE4KRPsPYFyhQ9/dA2HAqOlDRM8C5ZUqw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797432490;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=/ytBRGdNCYy6kDAuYgfedAkXPPDjDI3aQaHt7X1DhQ4=;
 b=yiMH+c6v+V5Dv+ltiuJvB1Iz1kKOFZTq4P7BQQ2eWErnZtxKQXuSN0iJ6UFIr1NdiDeT
 ySLHnHTSBHPar+xysA6buSMzFFOU5+UKJkxTdwBH/31Srbmjz2sU7lXbhDhyZ8kgDpLNo
 1c8w7tqMR3Okt//RAZhxFb9s1TiwJHiaQrNBk+bPpP4iI8SV1Z+VBimw9Nf8lgyJSq+c4
 +ZYSiZISYcB56foEJ8aItSKS8ZbRLf5LYHfbBy/YM2jgVKmqP/OmVsJisOXdmdg3BJPpX
 qiWiEG0tCBI0wHX1sWvWRqZk4fYxQGLsdALvxQnGI5a2lnhAj+/5rApeKw8taQL+q6Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 2FF9B1F01562;
 Wed, 16 Dec 2026 14:48:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797432490;
 bh=/ytBRGdNCYy6kDAuYgfedAkXPPDjDI3aQaHt7X1DhQ4=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=h9qEgmBfeoA6N+LiKTsFmzhdIZp1LEmUmLuoMYjLFFlnL6v+cokjirZRtfpFBcF1N
 EpbuJkFIrIgx9Wurnm0aJ0aDfoEIU3fN+RRi/X92h86QrRNlvMKT5Sxa8e0LfUMc+i
 bjbeyD2wMs80KAGFzkE62So284t5orMpSDRzv/NMOTvF4H5CyaU+IdtDfO95YCGflh
 4ZW5EKWHf5AA24fNtOfUZwe0ItPtUqHyFbeOy+PuphV81ptTA20dyS4sKajz2wNkRz
 un0TwchTpz97qBpjZwqT+OyLSzDHQVQFr0CvWhEYseLgKrf58HWm4a5T+DzLyNskVS
 3pOi5H5H1GQiQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 7B6A15475C;
 Wed, 16 Dec 2026 14:48:08 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Subject: [PATCH v2 00/11] drm/panel: rework orientation handling
Date: Wed, 16 Dec 2026 16:47:36 +0200
Message-Id: <20261216-drm-panel-orientation-v2-0-10f900a0d5c8@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAIikImsC/02Nyw6CMBBFf4V07ZC2yENX/odhUcsgNdBipxAN4
 d8tsHExk5zk3nsWRugNErsmC/M4GzLORpCnhOlO2SeCaSIzyWUhpCig8QOMymIPLhZtUCE2oMk
 bqQSWqsILi93RY2s+++69Ppimxwt12Ma2RGcoOP/dxbPYcocj3p+jnawmmAVwyDHjJVfZuazam
 yNK35PqtRuGND5Wr+v6A/tjckjNAAAA
X-Change-ID: 20261216-drm-panel-orientation-d5d2a1e7a8e9
To: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
 Kyungmin Park <kyungmin.park@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Stefan Agner <stefan@agner.ch>, 
 Alison Wang <alison.wang@nxp.com>, Paul Kocialkowski <paulk@sys-base.io>, 
 Yannick Fertre <yannick.fertre@foss.st.com>, 
 Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>, 
 Philippe Cornu <philippe.cornu@foss.st.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Mikko Perttunen <mperttunen@nvidia.com>, 
 Jonathan Hunter <jonathanh@nvidia.com>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Douglas Anderson <dianders@chromium.org>, Ondrej Jirman <megi@xff.cz>, 
 Javier Martinez Canillas <javierm@redhat.com>, 
 Igor Reznichenko <igor@reznichenko.net>, Michael Walle <mwalle@kernel.org>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Jagan Teki <jagan@edgeble.ai>, Jianhua Lu <lujianhua000@gmail.com>, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Purism Kernel Team <kernel@puri.sm>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, linux-sunxi@lists.linux.dev, 
 linux-tegra@vger.kernel.org, Romain TISSERAND <romain.tisserand@gmail.com>, 
 Linus Walleij <linusw@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7965;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=5oQOXPKJx4gvGFgEjVNYDDUKdOKXx+HI+rc3Q04GYmw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIqSgah3zxja9eopxf0oDgYY6YpejBIWP8Lsbw
 mISGgJhmeGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayKkoAAKCRCLPIo+Aiko
 1YQ6CACKI6aEUwRePu8PW+pUMyMq1wQjx9PPYfWVCuoVqMk+m46wELBqmB4oEyGv8mpFFnrJln3
 TRVMon96uMsO40XHeuRvLhyHU/pZBHQ2VHJZm39zD9TLSMp8BD1K5gVlHKp/XMfHvtPHM93KXvB
 OgvLgV5nVtQWj00+cnRvoLNb+rFg2s+tFdYi1Thhnh1em0WOxYI3TokVx+ENztLfzYqKl14Kded
 KYa8K1OGLNbg/GUyWcZK7d3mTCQP1G39mEv68wfU39YkHIcGDC06mIiYRzaGEzcMFdzcLMEwOu3
 xbVjhN4oZ70SnBWOIe9ROBPhO84+MnRgq9jUwJBtNqaD3eiS
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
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
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The panel orientation comes from the common "rotation" DT property, but
the panel core leaves it to the drivers: 24 of them parse it with
identical code and return it from get_orientation(), the rest ignore it.
Some also set it on the connector from get_modes(), as a stopgap for the
display drivers which use the panel directly and never set it. That is
too late: by then the connector is registered and the property can no
longer be attached properly.

Make the display drivers which use a panel directly set the orientation
when they create the connector, drop the get_modes() workaround, parse
the property once in the panel core and remove the get_orientation()
callback. Converting those display drivers to the bridge API would be
the proper fix, but it is a separate and much bigger project.

These are patches 15-25 of the series letting the panels use the atomic
state; patches 1-14 of it have been applied.

Behaviour changes worth knowing about:

- All panels honour "rotation" now. Among the in-tree DTs this only
  changes the Motorola Mapphone panel (panel-dsi-cm, rotation = <90>).

- An invalid "rotation" value fails devm_drm_panel_alloc() for every
  panel, not only for the drivers which parsed the property.

- sun6i_mipi_dsi, sti_dvo and the Tegra DSI get their panel only after
  the DRM device has been registered. That is a problem of these host
  drivers, not of the panels: at that point it is too late to attach
  the orientation property to the connector, whoever does it. The
  get_modes() workaround in some panel drivers only papered over it,
  with a warning, and it is gone now. None of the in-tree boards using
  these hosts has a rotated panel. Boards with rotated DSI panels on
  sun6i_mipi_dsi are on their way, and Romain Tisserand is reworking the
  sun6i_mipi_dsi driver to handle the panel orientation [1].

[1] https://lore.kernel.org/r/20261101203406.1360656-1-romain.tisserand@gmail.com

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v2:
- Split out patches 15-25 of v1, patches 1-14 were applied
- Made the error handling consistent in the driver patches (Luca)
- Link to v1: https://patch.msgid.link/20261026-drm-panel-funcs-v1-0-5e3070a3478f@oss.qualcomm.com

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
To: Inki Dae <inki.dae@samsung.com>
To: Seung-Woo Kim <sw0312.kim@samsung.com>
To: Kyungmin Park <kyungmin.park@samsung.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
To: Peter Griffin <peter.griffin@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>
To: Stefan Agner <stefan@agner.ch>
To: Alison Wang <alison.wang@nxp.com>
To: Paul Kocialkowski <paulk@sys-base.io>
To: Yannick Fertre <yannick.fertre@foss.st.com>
To: Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>
To: Philippe Cornu <philippe.cornu@foss.st.com>
To: Maxime Coquelin <mcoquelin.stm32@gmail.com>
To: Alexandre Torgue <alexandre.torgue@foss.st.com>
To: Chen-Yu Tsai <wens@kernel.org>
To: Samuel Holland <samuel@sholland.org>
To: Thierry Reding <thierry.reding@kernel.org>
To: Mikko Perttunen <mperttunen@nvidia.com>
To: Jonathan Hunter <jonathanh@nvidia.com>
To: Jessica Zhang <jesszhan0024@gmail.com>
To: Douglas Anderson <dianders@chromium.org>
To: Ondrej Jirman <megi@xff.cz>
To: Javier Martinez Canillas <javierm@redhat.com>
To: Igor Reznichenko <igor@reznichenko.net>
To: Michael Walle <mwalle@kernel.org>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Jagan Teki <jagan@edgeble.ai>
To: Jianhua Lu <lujianhua000@gmail.com>
To: Guido Günther <agx@sigxcpu.org>
To: Purism Kernel Team <kernel@puri.sm>
Cc: dri-devel@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-samsung-soc@vger.kernel.org
Cc: linux-stm32@st-md-mailman.stormreply.com
Cc: linux-sunxi@lists.linux.dev
Cc: linux-tegra@vger.kernel.org
Cc: Romain TISSERAND <romain.tisserand@gmail.com>

---
Dmitry Baryshkov (11):
      drm/bridge: anx6345: set the panel orientation on the connector
      drm/exynos: dpi: set the panel orientation on the connector
      drm/fsl-dcu: set the panel orientation on the connector
      drm/logicvc: set the panel orientation on the connector
      drm/stm: lvds: set the panel orientation on the connector
      drm/sun4i: set the panel orientation on the connector
      drm/tegra: sor: set the panel orientation on the connector
      drm/panel: drop the orientation workaround from get_modes()
      drm/panel: read the panel orientation in the core
      drm/panel: use the orientation from the panel core
      drm/panel: remove the get_orientation() callback

 drivers/gpu/drm/bridge/analogix/analogix-anx6345.c |  7 ++++++
 drivers/gpu/drm/drm_connector.c                    |  8 +++----
 drivers/gpu/drm/drm_panel.c                        |  9 ++++++++
 drivers/gpu/drm/exynos/exynos_drm_dpi.c            |  7 ++++++
 drivers/gpu/drm/fsl-dcu/fsl_dcu_drm_rgb.c          |  7 ++++++
 drivers/gpu/drm/logicvc/logicvc_interface.c        |  7 ++++++
 drivers/gpu/drm/panel/panel-anbernic-td4310.c      | 14 -----------
 .../gpu/drm/panel/panel-boe-th101mb31ig002-28a.c   | 25 --------------------
 drivers/gpu/drm/panel/panel-boe-tv101wum-nl6.c     | 22 ------------------
 drivers/gpu/drm/panel/panel-chipone-icna35xx.c     | 16 -------------
 drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c  | 16 -------------
 drivers/gpu/drm/panel/panel-edp.c                  | 22 ------------------
 drivers/gpu/drm/panel/panel-elida-kd35t133.c       | 16 -------------
 drivers/gpu/drm/panel/panel-focaltech-ota7290b.c   | 17 --------------
 drivers/gpu/drm/panel/panel-himax-hx83102.c        | 14 -----------
 drivers/gpu/drm/panel/panel-himax-hx8394.c         | 16 -------------
 drivers/gpu/drm/panel/panel-ilitek-ili7836a.c      | 16 -------------
 drivers/gpu/drm/panel/panel-ilitek-ili9488.c       | 14 -----------
 drivers/gpu/drm/panel/panel-ilitek-ili9806e-dsi.c  | 14 -----------
 drivers/gpu/drm/panel/panel-ilitek-ili9881c.c      | 27 ++--------------------
 drivers/gpu/drm/panel/panel-ilitek-ili9882t.c      | 16 -------------
 drivers/gpu/drm/panel/panel-jadard-jd9365da-h3.c   | 13 -----------
 drivers/gpu/drm/panel/panel-lvds.c                 | 21 -----------------
 drivers/gpu/drm/panel/panel-novatek-nt36523.c      | 16 -------------
 drivers/gpu/drm/panel/panel-novatek-nt36850.c      | 15 ------------
 drivers/gpu/drm/panel/panel-renesas-r63419.c       | 17 --------------
 drivers/gpu/drm/panel/panel-simple.c               | 21 -----------------
 drivers/gpu/drm/panel/panel-sitronix-st7701.c      | 20 ----------------
 drivers/gpu/drm/panel/panel-sitronix-st7703.c      | 14 -----------
 drivers/gpu/drm/panel/panel-sitronix-st7789v.c     | 20 ----------------
 drivers/gpu/drm/panel/panel-visionox-vtdr6130.c    | 16 -------------
 drivers/gpu/drm/stm/lvds.c                         |  6 +++++
 drivers/gpu/drm/sun4i/sun4i_lvds.c                 |  7 ++++++
 drivers/gpu/drm/sun4i/sun4i_rgb.c                  |  7 ++++++
 drivers/gpu/drm/tegra/sor.c                        |  7 ++++++
 include/drm/drm_panel.h                            | 19 +++++++--------
 36 files changed, 80 insertions(+), 449 deletions(-)
---
base-commit: e46572d1a0d23f5444252492b6a6e7de6c699edc
change-id: 20261216-drm-panel-orientation-d5d2a1e7a8e9

Best regards,
--  
With best wishes
Dmitry


