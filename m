Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3A3C60A380E
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:38:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=gD0pARGA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 33F7A10E5E0;
	Wed, 23 Dec 2026 12:38:50 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DB33010E5E0
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:38:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1798029522;
 bh=Yh/BXFl6Nk3mNsh+ek4opdGlFR1vY9emqgU4J70ttmg=;
 h=From:Subject:Date:To:Cc:From;
 b=gD0pARGAQZDk8SjaxCgUCuet+UUFbKBlXw5srzzSYK3BWP6Q11FGtTgwFJgNcEb88
 BtpLQPfoAquvF9wzmAnpAc24V15OBAAQJ3o6PhTgXbtYsSB9rXWMo2k8NM6wY1T0jW
 7VsnBzaDpSlqW6jJiPoXFZVRhM16noZPtoJKLbUhvkti0+fH80leTV1lWsVuvB3Iyw
 NVkYOr8qdukoIHZWGoR9tWaCahJ2MWhdFanbEXwTQBsp9vq3WSrJNdu4dByLRXJSFa
 vcWl0IKjlujWiEV15+wCKtUXFPJmqLvjbdz7P4PMT0BpIhdPSNdv6zHAs77Ybfkms2
 XnAVfKXROIpnQ==
Received: from localhost (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 1CF3F17E0522;
 Wed, 23 Dec 2026 13:38:42 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Subject: [PATCH 00/27] drm: Add initial HDMI 2.1 FRL support
Date: Wed, 23 Dec 2026 14:38:28 +0200
Message-Id: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02OQW6DMBBFr4K87qTYxiRh1XtUWdjjIXGFDbUBo
 Ua5ew00ajaj+dK8/+bOEkVHiTXFnUWaXXJ9yIG/FQxvOlwJnM2ZiVLUXAgJN+ud4NDGDkRJEmt
 51IZaloEhUuuWrezzsuc0mS/CcW34u4j0PWXLuJ/9S5piU/Cy2hSQ0GIeUXsDWyscVakqpYWsS
 9nMnL2++KR5BTZ6wD6EvQY70mEawJ7tucITt0immdUKe0pJv9Ii20/qqPiBC6lyFYfol+GnMx9
 Xr113wN6voNGJssJ7NzbFqvMu4ftzgUDLyC6Pxy9QFG4uXAEAAA==
X-Change-ID: 20261223-hdmi21-frl-20e3c637abef
To: Helge Deller <deller@gmx.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>
Cc: kernel@collabora.com, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds HDMI 2.1 Fixed Rate Link (FRL) support to the DRM HDMI
connector framework, and enables it for the Synopsys DesignWare HDMI QP
TX controller found on Rockchip RK3576 and RK3588 SoCs.

FRL replaces TMDS for modes whose bandwidth exceeds the 600 MHz TMDS
character rate limit, e.g. 4K@120Hz at 8/10 bpc.  The source-agnostic
parts, i.e. the FRL mode validation, the SCDC-based link training (FLT)
state machine and the TxFFE level handling, are implemented as generic
helpers, so that drivers only need to provide the IP and PHY specific
programming via a set of connector or bridge callbacks.

Known limitations
=================

- Only the HDMI 2.1 FRL rates (up to 12 Gbps/lane) are supported, as the
  SCDC encoding of the HDMI 2.2-specific ones is not handled yet.

- DSC over FRL is not supported.

- The FRL bandwidth required by a mode is estimated from its TMDS
  character rate and the 16b/18b encoding only, hence the highest rate
  allowed by both ends is used by default.

- A link training failure makes the link fall back to TMDS, but it is
  not yet reported to userspace via the link-status property.

Patch series structure
======================

Patch 1 adds the HDMI 2.1+ FRL limits and helpers validating rate/lane
combinations and computing the FRL bandwidth range required by a mode.

Patch 2 extends the HDMI connector with the FRL callbacks, capability
limits and state, which are validated by drmm_connector_hdmi_init().

Patches 3-5 convert the SCDC bit-field macros to BIT()/GENMASK(), add
the register definitions required by the link training and provide the
SCDC-side primitives to set the FRL rate, read the per-lane LTP requests
and compute the rate fallback.

Patches 6-7 extend hdmi_clock_valid() to validate modes exceeding the
TMDS limits against the FRL capabilities of both ends, and add the
optional .frl_rate_valid() hook allowing drivers to apply further
constraints and select a preferred rate.

Patch 8 implements the generic FRL link training state machine, running
from the existing SCDC work item and controlled via the new
drm_connector_hdmi_{enable,disable}_frl() helpers.

Patch 9 adds the counterpart to drm_hdmi_acr_get_n_cts() for computing
the Audio Clock Regeneration parameters in FRL mode.

Patches 10-12 add the source-side FRL bridge ops and wire them up,
together with the rate validation, in the bridge connector.

Patches 13-17 implement FRL support in the DW HDMI QP bridge and the
Rockchip platform driver, scale the RK3588 VOP2 ACLK up for FRL modes,
and finally advertise HDMI 2.1 when the PHY supports FRL.

Patches 18-22 add the optional TxFFE level control to the connector,
bridge connector, link training helper, DW HDMI QP bridge and Rockchip
platform driver.

Patches 23-27 add a 4K@60Hz EDID advertising 48 Gbps FRL, and KUnit
coverage for the connector initialization, the FRL-related helpers and
the FRL mode validation and rate negotiation in the HDMI state helper.

Testing
=======

The series has been verified on Radxa ROCK 5B (RK3588) and Radxa ROCK 4D
(RK3576), using an Acer XV275K P3 display.

I've been able to exercise modes up to 3840x2160@160Hz 8 bpc and
3840x2160@144Hz 10 bpc, including 3840x2160@120Hz 10 bpc.

Screen flickering has been observed at higher rates (>= 10 Gbps/lane) on
the Radxa ROCK 5B v1.42 board, when using the HDMI0 port (HDMI1 is not
affected). Depending on the testing environment (e.g. HDMI cable
quality, display hardware), the following workarounds can help:

- Limiting the link rate to 10 Gbps or below
- Forcing the minimum TxFFE level to 2 or 3

For now this requires patching the code; I'll consider providing a way
to override these FRL parameters in a follow-up.

Dependencies
============

This series is based on the following patchsets:

- "[PATCH 0/3] drm/display: hdmi: Fix SCDC scrambling corner cases" [1],
  which has already landed in drm-misc-fixes

- "[PATCH v5 0/5] drm: HDMI connector API cleanup and HDMI 2.0 test
  coverage" [2], which now only contains a few remaining unit tests, as
  all the other patches have been applied to drm-misc-next

- "[PATCH v9] drm/bridge: dw-hdmi-qp: serialize HDMI audio callbacks
  with PHY enable/disable" [3], addressing some ALSA/DRM races

[1] https://lore.kernel.org/all/20261104-hdmi-scdc-scramb-fixes-v1-0-16a9bb3d64a6@collabora.com/
[2] https://lore.kernel.org/all/20261223-drm-conn-hdmi-cleanup-v5-0-542723c217b7@collabora.com/
[3] https://lore.kernel.org/all/20261211085751.123514-1-rmxpzlb@gmail.com/

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
Cristian Ciocaltea (27):
      video/hdmi: Add HDMI 2.1+ FRL constants and helpers
      drm/connector: Add HDMI 2.1 FRL infrastructure
      drm/display: scdc: Convert bit-field macros to use BIT() and GENMASK()
      drm/display: scdc: Add missing HDMI 2.1 FRL register definitions
      drm/display: scdc-helper: Add FRL link training control functions
      drm/display: hdmi-state-helper: Support HDMI 2.1 FRL mode validation
      drm/connector: hdmi: Add custom hook to filter FRL rates
      drm/display: hdmi: Add FRL link training helpers
      drm/display: hdmi: Add helper for ACR params in FRL mode
      drm/bridge: Add bridge ops for source-side HDMI 2.1 FRL
      drm/display: bridge-connector: Wire up HDMI 2.1 FRL bridge ops
      drm/display: bridge-connector: Wire up FRL rate validation
      drm/bridge: dw-hdmi-qp: Add HDMI 2.1 FRL support
      drm/rockchip: vop2: Scale ACLK rate up for RK3588 FRL display modes
      drm/rockchip: dw_hdmi_qp: Switch to .atomic_enable() encoder hook
      drm/rockchip: dw_hdmi_qp: Wire up FRL operating mode
      drm/bridge: dw-hdmi-qp: Advertise HDMI 2.1 support
      drm/connector: Add optional HDMI 2.1 TxFFE level control
      drm/display: bridge-connector: Wire up HDMI 2.1 TxFFE level control
      drm/display: hdmi: Add TxFFE level control to FRL helper
      drm/bridge: dw-hdmi-qp: Add TxFFE level control support
      drm/rockchip: dw_hdmi_qp: Wire up TxFFE level control
      drm/tests: edid: Add 4K@60Hz EDID with 48Gbps FRL
      drm/tests: connector: Add HDMI 2.1 FRL init coverage
      drm/tests: hdmi_frl: Add coverage for the HDMI 2.1 FRL helpers
      drm/tests: hdmi_state_helper: Add HDMI 2.1 FRL mode validation coverage
      drm/tests: hdmi_state_helper: Cover HDMI 2.1 FRL rate negotiation

 drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c       | 211 +++++-
 drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.h       |   3 +
 drivers/gpu/drm/display/drm_bridge_connector.c     | 143 +++-
 drivers/gpu/drm/display/drm_hdmi_helper.c          | 820 ++++++++++++++++++++-
 drivers/gpu/drm/display/drm_hdmi_state_helper.c    |  84 ++-
 drivers/gpu/drm/display/drm_scdc_helper.c          | 142 ++++
 drivers/gpu/drm/drm_connector.c                    |  71 +-
 drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c     | 133 +++-
 drivers/gpu/drm/rockchip/rockchip_drm_drv.h        |   1 +
 drivers/gpu/drm/rockchip/rockchip_drm_vop2.c       |  47 ++
 drivers/gpu/drm/rockchip/rockchip_drm_vop2.h       |   3 +
 drivers/gpu/drm/tests/Makefile                     |   1 +
 drivers/gpu/drm/tests/drm_connector_test.c         | 424 ++++++++++-
 drivers/gpu/drm/tests/drm_hdmi_frl_test.c          | 328 +++++++++
 drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c | 709 ++++++++++++++++++
 drivers/gpu/drm/tests/drm_kunit_edid.c             | 134 ++++
 drivers/gpu/drm/tests/drm_kunit_edid.h             |   1 +
 drivers/video/hdmi.c                               | 140 ++++
 include/drm/bridge/dw_hdmi_qp.h                    |  12 +-
 include/drm/display/drm_hdmi_helper.h              |   9 +
 include/drm/display/drm_scdc.h                     | 123 ++--
 include/drm/display/drm_scdc_helper.h              |   7 +
 include/drm/drm_bridge.h                           | 159 ++++
 include/drm/drm_connector.h                        | 279 ++++++-
 include/linux/hdmi.h                               |  54 ++
 25 files changed, 3902 insertions(+), 136 deletions(-)
---
base-commit: a1759ac578acbc52d6ad1513bb5caee47387b114
change-id: 20261223-hdmi21-frl-20e3c637abef
prerequisite-change-id: 20261104-hdmi-scdc-scramb-fixes-750545a23603:v1
prerequisite-patch-id: acfccd9b8cd0a20c56afa2a8f6fa48a82078ea87
prerequisite-patch-id: fee8a647b129c5f7e8e5d193c24904853c7caad3
prerequisite-patch-id: 0b96a56fb3874c7912914d8fb5f31a12819dfa02
prerequisite-change-id: 20261114-drm-conn-hdmi-cleanup-d9d94c81dceb:v5
prerequisite-patch-id: c075029922ca6c0214628f24c95b3a955ddeeb1f
prerequisite-patch-id: 00c3cb8daa9848bd75c399b67ff2521fd370a837
prerequisite-patch-id: 45650b3e9143814938bd78c8b25b5868d731b090
prerequisite-patch-id: 25c8fe632dc7af34f04ecc1f0f28225352468913
prerequisite-patch-id: a33b3d3b8c7608dcf5c122d241f1e06948abf01b
prerequisite-message-id: 20261211085751.123514-1-rmxpzlb@gmail.com
prerequisite-patch-id: 256a6aa0f115aecf5d79f9fcfa54d3c72d58dc71

