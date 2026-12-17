Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A032606A333
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:22:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1z4Um6b3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6560310E3F0;
	Thu, 17 Dec 2026 14:21:55 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 435F010E5C8
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 14:21:48 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 043C04E419FE;
 Thu, 17 Dec 2026 14:21:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id BF1DC604ED;
 Thu, 17 Dec 2026 14:21:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C8284103C1015; Thu, 17 Dec 2026 15:21:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797517300; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding; bh=tCDuYwbGx4bP7hVe2QPArc1VL2qoQ3ovSNByN3rKLWc=;
 b=1z4Um6b3TpKfEebsy4la7zCJOW29xCe77rX5ZTI5OMRfuBMnJg5+BHTapQY6A/UE3tnBjf
 NlvjoKsLFkL2M2g8t+4AqSKlx/Bef4E0ofnuPuSpgg5pnuMyD0DALxRhP9YBS69U/tWKZU
 bWSM7NJ8EPLRkZvwV2iXvQM5lMGn+1mnqr7cbVHAmEW+OZXc/KdW6WbmjNtbk37scoucgj
 0OsKnG+VMDEO8G3zUg8Q+KF1DI1A8haEwXpwLmirjSjjhHyu1M4pGMjniIZw9yARztW4ES
 6945EmsHaGqniFW5r2rdnwU0KyWC9LYVWZdrBgWovs43OPl/XObF2Y0thI+5sQ==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Subject: [PATCH 00/23] drm: remove devm_drm_of_get_bridge(), part 1
Date: Thu, 17 Dec 2026 15:21:19 +0100
Message-Id: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-0-ef065e26b301@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zWNQQrCMBAAv1L27IIJVqlfEQlJs6krJimbGoTSv
 xsVj8PAzAqFhKnAuVtBqHLhnBqoXQfjzaaJkH1j0Ht9VEpp9BJxtokexgn75oViroSeajRNmhz
 MRMvfKhxsr/WpD84eBmjZWSjw67u8XH9cnu5O4/L5wLa9AZkHM6qUAAAA
X-Change-ID: 20261112-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-9a52275fba49
To: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>, 
 Jagan Teki <jagan@amarulasolutions.com>, Liu Ying <victor.liu@nxp.com>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Manikandan Muralidharan <manikandan.m@microchip.com>, 
 Dharma Balasubiramani <dharma.b@microchip.com>, 
 Hari Prasath Gujulan Elango <hari.prasathge@microchip.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Douglas Anderson <dianders@chromium.org>
Cc: Hui Pu <Hui.Pu@gehealthcare.com>, Ian Ray <ian.ray@gehealthcare.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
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

devm_drm_of_get_bridge() is deprecated. By now it is just a complicated
wrapper to of_drm_get_bridge_by_endpoint(), and it does not implement
bridge refcounting. Replace all users in drivers/gpu/drm/bridge/.

== Two problematic drivers

Most conversions are trivial, but two drivers (anx7625 and parade-ps8640)
had a semi-theoretical bug that this series would have worsened. So I added
a fix commit for each to fix at least the most dangerous effects in a
relatively simple way.

The fixes are in patches 1 and 15.

@Doug: I think you are the most qualified to look at those fixes in
addition to the respective driver authors, because it involves
devm_of_dp_aux_populate_bus().

== Grand plan

This is part of the work to support hotplug of DRM bridges.

Here's the work breakdown (➜ marks the current series):

1. ➜ add refcounting to DRM bridges struct drm_bridge,
      based on devm_drm_bridge_alloc()
    A. ✔ add new alloc API and refcounting (v6.16)
    B. ✔ convert all bridge drivers to new API (v6.17)
    C. ✔ kunit tests (v6.17)
    D. ✔ add get/put to drm_bridge_add/remove() + attach/detach()
         and warn on old allocation pattern (v6.17)
    E. ➜ add get/put on drm_bridge accessors
       1. ✔ drm_bridge_chain_get_first_bridge(), add cleanup action (v6.18)
       2. ✔ drm_bridge_get_prev_bridge() (v6.18)
       3. ✔ drm_bridge_get_next_bridge() (v6.19)
       4. ✔ drm_for_each_bridge_in_chain() (v6.19)
       5. ✔ drm_bridge_connector_init (v6.19)
       6. ✔ protect encoder bridge chain with a mutex (v7.2)
       7. ✔ of_drm_find_bridge
          a. ✔ add of_drm_get_bridge() (v7.0),
               convert basic direct users (v7.0-v7.1)
          b. ✔ convert direct of_drm_get_bridge() users, part 2 (v7.0)
          c. ✔ convert direct of_drm_get_bridge() users, part 3 (v7.0)
          d. ✔ convert direct of_drm_get_bridge() users, part 4 (v7.1-v7.2)
          e. ✔ bridge-only drm_of_find_panel_or_bridge() users (v7.2)
       8. ➜ panel_bridge lifetime
          a. ✔ cleanup DRM_PANEL in bridge drivers (v7.4)
	  b. ✔ embed a drm_bridge in every drm_panel (v7.4)
	  c. ✔ remove *_of_get_bridge(): non-OF drivers (v7.5)
	  d. ✔ remove drmm_of_get_bridge() (v7.5)
	  e. ➜ remove devm_drm_of_get_bridge(), part 1
	  f.   remove devm_drm_of_get_bridge(), part 2
       9. ✔ enforce drm_bridge_add before drm_bridge_attach (v6.19)
    F. ✔ debugfs improvements
       1. ✔ add top-level 'bridges' file (v6.16)
       2. ✔ show refcount and list lingering bridges (v6.19)
 2. ✔ handle gracefully atomic updates during bridge removal
    A. ✔ Add drm_bridge_enter/exit() to protect device resources (v7.0)
    B. ✔ Add drm_bridge_clear_and_put() (v7.1)
 3. ✕ DSI host-device driver interaction
 4. ✔ removing the need for the "always-disconnected" connector
 5. ✔ Migrate i.MX LCDIF driver to bridge-connector (v7.2)
 6. … DRM bridge hotplug
    A. … Bridge hotplug management in the DRM core
       1. ✔ bridge-connector: attach encoder to the connector (v7.2)
       2. … drm bridge hotplug
    B.   Device tree description

---
Luca Ceresoli (23):
      drm/bridge: anx7625: fix bridge relinking
      drm/bridge: anx7625: stop using devm_drm_of_get_bridge(), handle bridge refcounting
      drm/bridge: aux-bridge: stop using devm_drm_of_get_bridge(), handle bridge refcounting
      drm/bridge: cdns-dsi: stop using devm_drm_of_get_bridge(), handle bridge refcounting
      drm/bridge: chipone-icn6211: stop using devm_drm_of_get_bridge(), handle bridge refcounting
      drm/bridge: imx8*-ldb: stop using devm_drm_of_get_bridge(), handle bridge refcounting
      drm/bridge: imx8*-ldb: simplify and improve error logging
      drm/bridge: imx93-pdfc: stop using devm_drm_of_get_bridge(), handle bridge refcounting
      drm/bridge: ite-it6263: stop using devm_drm_of_get_bridge(), handle bridge refcounting
      drm/bridge: microchip-lvds: fix missing bridge removal
      drm/bridge: microchip-lvds: stop using devm_drm_of_get_bridge(), handle bridge refcounting
      drm/bridge: nwl-dsi: stop using devm_drm_of_get_bridge(), handle bridge refcounting
      drm/bridge: nxp-ptn3460: stop using devm_drm_of_get_bridge(), handle bridge refcounting
      drm/bridge: parade-ps8622: stop using devm_drm_of_get_bridge(), handle bridge refcounting
      drm/bridge: parade-ps8640: fix bridge relinking
      drm/bridge: parade-ps8640: stop using devm_drm_of_get_bridge(), handle bridge refcounting
      drm/bridge: parade-ps8640: replace "panel [bridge]" naming with "next bridge"
      drm/bridge: tc358762: stop using devm_drm_of_get_bridge(), handle bridge refcounting
      drm/bridge: tc358764: stop using devm_drm_of_get_bridge(), handle bridge refcounting
      drm/bridge: tc358775: stop using devm_drm_of_get_bridge(), handle bridge refcounting
      drm/bridge: ti-dlpc3433: stop using devm_drm_of_get_bridge(), handle bridge refcounting
      drm/bridge: ti-sn65dsi83: stop using devm_drm_of_get_bridge(), handle bridge refcounting
      drm/bridge: ti-sn65dsi86: stop using devm_drm_of_get_bridge(), handle bridge refcounting

 drivers/gpu/drm/bridge/analogix/anx7625.c      | 60 ++++++++++++++++++--------
 drivers/gpu/drm/bridge/analogix/anx7625.h      |  2 +-
 drivers/gpu/drm/bridge/aux-bridge.c            | 11 +++--
 drivers/gpu/drm/bridge/cadence/cdns-dsi-core.c |  6 ++-
 drivers/gpu/drm/bridge/chipone-icn6211.c       |  9 ++--
 drivers/gpu/drm/bridge/imx/imx-ldb-helper.c    | 22 +++++-----
 drivers/gpu/drm/bridge/imx/imx-ldb-helper.h    |  1 -
 drivers/gpu/drm/bridge/imx/imx93-pdfc.c        |  5 +--
 drivers/gpu/drm/bridge/ite-it6263.c            | 12 +++---
 drivers/gpu/drm/bridge/microchip-lvds.c        | 16 +++----
 drivers/gpu/drm/bridge/nwl-dsi.c               | 10 ++---
 drivers/gpu/drm/bridge/nxp-ptn3460.c           | 13 +++---
 drivers/gpu/drm/bridge/parade-ps8622.c         | 13 +++---
 drivers/gpu/drm/bridge/parade-ps8640.c         | 59 ++++++++++++++++++-------
 drivers/gpu/drm/bridge/tc358762.c              | 15 +++----
 drivers/gpu/drm/bridge/tc358764.c              | 11 ++---
 drivers/gpu/drm/bridge/tc358775.c              | 13 +++---
 drivers/gpu/drm/bridge/ti-dlpc3433.c           | 11 ++---
 drivers/gpu/drm/bridge/ti-sn65dsi83.c          | 16 +++----
 drivers/gpu/drm/bridge/ti-sn65dsi86.c          | 21 ++++-----
 20 files changed, 177 insertions(+), 149 deletions(-)
---
base-commit: 6d57ffe5e2ee7faf042f39e2a802e304200f7395
change-id: 20261112-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-9a52275fba49

Best regards,
--  
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

