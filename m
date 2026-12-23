Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9015F606A334
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 16:45:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=GR8w/9SF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D8FB310E5F4;
	Wed, 23 Dec 2026 16:45:01 +0000 (UTC)
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F077B10E38A
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 16:44:48 +0000 (UTC)
Received: from francesco-nb.. (xcpe-178-82-167-143.dyn.res.sunrise.net
 [178.82.167.143])
 by mail11.truemail.it (Postfix) with ESMTPA id 339F01F96C;
 Wed, 23 Dec 2026 17:44:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
 s=default; t=1798044286;
 bh=tYurblPFLPR8wfh+tot7b28RFiIkQDtvBmg4SrgQ2VA=; h=From:To:Subject;
 b=GR8w/9SFbojyjBHr57rkx9hu2+UkzUYHcmMItMJiZy+9hv1b9k5SQqz4fnNSqVNix
 ZKnBoymFell/cEI/8rX0jc0vKvvGwi6bgatln7u6e1cmy+bXWHbLJf7h6b6QXNP5E9
 c8NW13zT3l22wwc/lpsyL8au2TfRMK/XoDLQqJRny9BPBQoMKKVToMrSnEDmAS7wWa
 FOURbikJO17gH0tBF3FHb1jSYbuKOrr/nVV5eoVDZlrsbivWOgILEVUWCS86qNoWin
 KNXyNR3GRxWkEfkvvkFw82GWgAvwRTloz5Z0Pxo8IWV1i9KZ5IKQCxf2GtyH0JTZCZ
 yYE182pwNKYaQ==
From: Francesco Dolcini <francesco@dolcini.it>
To: Francesco Dolcini <francesco@dolcini.it>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>
Cc: Francesco Dolcini <francesco.dolcini@toradex.com>,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-bsp@toradex.com
Subject: [PATCH v3 0/4] drm/bridge: Add Thine THC63LVD827 LVDS encoder and
 10inch LVDS panel on Colibri iMX7
Date: Wed, 23 Dec 2026 17:44:31 +0100
Message-ID: <20261223164437.382072-1-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Francesco Dolcini <francesco.dolcini@toradex.com>

This series adds support for the Thine THC63LVD827 DPI to LVDS encoder and
afterward uses it to add DT overlays to enable the Toradex 10inch LVDS panel
on Colibri iMX6ULL / iMX7 with the Iris v2 carrier board.

v3:
 - driver: name the struct drm_atomic_commit parameter commit, do not
   disable the regulators in atomic_post_disable when atomic_pre_enable
   failed to enable them (Luca)
 - add the tdx vendor prefix and the -v1 display version to the overlay
   file names, add the display datasheet link, update the GPIO comments
   to match the Iris datasheet, place pinctrl-0 before pinctrl-names
 - collect Acked-by tags

v2: https://lore.kernel.org/all/20261005095006.20290-1-francesco@dolcini.it/
 - address review comment on the binding (Frank), document the power
   supplies
 - driver: add power supplies support, enforce the input sampling edge
   via atomic_check, use bridge.next_bridge with
   of_drm_get_bridge_by_endpoint(), drop unused code
 - move the common part of the Colibri iMX7 overlay to a dtsi shared
   between Colibri iMX6ULL and iMX7, minor cleanups to the overlay and
   the Makefile
 - new patch adding the Colibri iMX6ULL overlay

v1: https://lore.kernel.org/all/20260908100230.83796-1-francesco@dolcini.it/

Francesco Dolcini (4):
  dt-bindings: display: bridge: Add THine THC63LVD827
  drm/bridge: Add THine THC63LVD827 LVDS encoder
  ARM: dts: imx7d-colibri-emmc: Add Toradex Capacitive Touch Display 10"
    LVDS
  ARM: dts: imx6ull-colibri-emmc: Add Toradex Capacitive Touch Display
    10" LVDS

 .../display/bridge/thine,thc63lvd827.yaml     | 138 ++++++++++
 MAINTAINERS                                   |   6 +
 arch/arm/boot/dts/nxp/imx/Makefile            |  12 +
 ...is-tdx-panel-cap-touch-10inch-lvds-v1.dtso |  50 ++++
 ...is-tdx-panel-cap-touch-10inch-lvds-v1.dtsi |  71 ++++++
 ...is-tdx-panel-cap-touch-10inch-lvds-v1.dtso |  48 ++++
 drivers/gpu/drm/bridge/Kconfig                |  11 +
 drivers/gpu/drm/bridge/Makefile               |   1 +
 drivers/gpu/drm/bridge/thc63lvd827.c          | 236 ++++++++++++++++++
 9 files changed, 573 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/bridge/thine,thc63lvd827.yaml
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-colibri-emmc-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtso
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-imx7-colibri-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx7d-colibri-emmc-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtso
 create mode 100644 drivers/gpu/drm/bridge/thc63lvd827.c

-- 
2.47.3

