Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39248606A6A4
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:15:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=oFKc0Kbt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 30CAE10EA2B;
	Tue, 22 Dec 2026 08:15:04 +0000 (UTC)
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com
 [213.167.242.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 61A4A10E980
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 08:14:55 +0000 (UTC)
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi
 [91.158.153.178])
 by perceval.ideasonboard.com (Postfix) with ESMTPSA id E0BC4177;
 Tue, 22 Dec 2026 09:11:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
 s=mail; t=1797927120;
 bh=Zc84MzEt0/PihzRJlfRaJI7Q+NjDnskD5TjiZRbxStw=;
 h=From:Subject:Date:To:Cc:From;
 b=oFKc0KbtTCz1jc56uKLhPbJtGEYFM+1lXRW0tBu9QHNI9xI9Pv5QVhXPn0BfC42aE
 uXgBgmm/b3ZmlnjFaYJajnEHBKpxwjVNCe/aSFkQ09uqyIn7I7Q+NsIxtirm48AKDi
 ZygzSHnTYS7LqaAvcgetPIU+oXAg5TfAyPQ/jQmQ=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Subject: [PATCH v8 00/11] drm/tidss: Add BeagleY-AI display support
Date: Tue, 22 Dec 2026 10:14:17 +0200
Message-Id: <20261222-beagley-ai-display-v8-0-fabb678aefee@ideasonboard.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33QS07DMBAG4KtUXmNkj18JK+6BWNiecWupJMUpE
 VGVu+MUiXSRsPxHmm8eNzZQyTSwl8ONFRrzkPuuhubpwOLJd0fiGWtmIMAKDYIH8sczTdxnjnm
 4nP3E0SWrdEQySbPaeCmU8vcdfXv/zYU+v6p9XYunPFz7Mt0Hj3Kp/jtjlFzwZKExWmFCqV8zk
 h/6LvS+4HPsP9iijrBKRqpNCarUUhsiJSQb4o6kHiRoNyVVJZcqEw1Kj2lH0n+SFDuSrhJGlyA
 YBdo1O5JZJSm2rzPLn2RsUJCBEPb+ZFcJxPZOtkqylaSbFgCU35HcgyTdpuSqFCOA9cJqQLEhz
 fP8A6HxfoiMAgAA
X-Change-ID: 20260420-beagley-ai-display-d7f634cde5f4
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Aradhya Bhatia <aradhya.bhatia@linux.dev>, Nishanth Menon <nm@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Swamil Jain <s-jain1@ti.com>, 
 Devarsh Thakkar <devarsht@ti.com>, 
 Louis Chauvet <louis.chauvet@bootlin.com>, Jyri Sarha <jyri.sarha@iki.fi>, 
 Jayesh Choudhary <j-choudhary@ti.com>, Aradhya Bhatia <a-bhatia1@ti.com>, 
 Tero Kristo <kristo@kernel.org>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, 
 Jyri Sarha <jsarha@ti.com>, Tomi Valkeinen <tomi.valkeinen@ti.com>, 
 Andrew Davis <afd@ti.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9288;
 i=tomi.valkeinen@ideasonboard.com; h=from:subject:message-id;
 bh=Zc84MzEt0/PihzRJlfRaJI7Q+NjDnskD5TjiZRbxStw=;
 b=owEBbAKT/ZANAwAIAfo9qoy8lh71AcsmYgBrKjFzVZ1XZKz/sh2Nt2vCq/67qEwpaoddXCIyK
 /SFdIdAQ4qJAjIEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCayoxcwAKCRD6PaqMvJYe
 9RpSD/iXjuaDGFCFFxY9rwoI3QuEuKdMo/8pzTc61p3FGTjMamYTebPG83HJ8Ddy3zFG+qe7GDt
 mMvGWgwA/plTn09+rrWEAlCGnOabbvpMTxBh6nXZv6iD2uuk0/HKr1VZJmlAGMZtnKlIu4/lvfn
 l0J0j1pCdua0ZcDNDjAIZBgNuIRZYB2innHeHDcLIm2I34sGPIz8VlO18UcXiXObVajqFMiNR3w
 Fe/+BJCWITie3v4DLq6if39yH89jtsoDxxv2g9Jre3aSkwOORv/2cLjG4G8BhTU1i4U1ZSkSNAO
 LXAkyrAQxuMPxqflvVZ82IPMXQPL9btxeVi8NXSqyaonOrtSd/MGGFKtec9tq2l6rSG90CpeijN
 fHhl4VLU6YEhFMbKjE4VY2Wxih7lz5mS2g1zg8eg/CXDQETbHt/YA/Je+qEBK90NxIdBCieErIe
 b0ck55kcAkp+WSbCgy1dmv5fSFd6x/LvgHoRHy6cTTKeCFTvounsSuGOyJLSVt49JIajqiCw5s2
 DPq6yJejhHlIVGs/NgkIEPcbAj6hTl605FGo7ZTFA7QJe4cU5bAojyulIrVk8nYtyLc5vpSWDC7
 MKc5uNTQoGtI584GW0EW2Ux5yw8Yroi1A6jdVbw9awxuTZJkjtz3TRPNyhtpZqbfQn30cACpC7L
 JSknVbHE0EUHO
X-Developer-Key: i=tomi.valkeinen@ideasonboard.com; a=openpgp;
 fpr=C4380C3E965EFD81079FF3A7FA3DAA8CBC961EF5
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

This series aims to add display support for all display interfaces on
BeagleY-AI board. More generally, it adds display support for TI AM62P,
J722S, and related SoCs.

The main topics to highlight:

- The data and sync signal polarities require accessing a register
  (DPI0_CLK_CTRL) in the CTRL_MMR block. This has already been discussed
  e.g. in
  https://lore.kernel.org/all/20250730-fix-edge-handling-v1-0-1bdfb3fe7922%40bootlin.com/.
  This topic is still open, and it also touches already upstreamed SoCs
  with DSS (AM625). In other words, with this series, we don't have full
  polarity support, and DPI works exactly like upstream AM625's does.

- In the SoC, the two OLDI TX instances are shared between the two DSS
  instances. This has been a bit tricky to solve neatly. In this series
  the result is that in the DT we have three OLDI TX nodes, two under
  DSS0, one under DSS1, representing the OLDIs that the DSS instance
  can use.

- I'm no audio expert, but based on the original dts from Robert Nelson,
  I did get HDMI audio working, but I see "davinci-mcasp
  2b10000.audio-controller: Sample-rate is off by 400 PPM".

- The OLDI TXes have individual power-domains. This required quite large
  changes to how the OLDI code is designed. In this version we add small
  devices and drivers for the OLDI PDs, as aux devices/drivers. The
  only point of these devices is to manage the PDs.

With this series one can use the HDMI output on BeagleY-AI. I have also
tested the DSI output with Raspberry Pi's 7" DSI display, and OLDI
output with an oscilloscope (I don't have a suitable OLDI panel) with
extra DT overlays.

A note: current drm-misc-next, upon which this is based, is -rc2 and
will crash the HDMI pipeline. The fix, d00ba321499c ("ASoC: soc-core:
reset rtd->num_components after allocation"), is in -rc3.

 Tomi

Signed-off-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
---
Changes in v8:
- Use device_is_bound() to detect if OLDI probed
- Add 'auxclk-fs-ratio' for BeagleY-AI's HDMI audio, similar to AM62-SK
  and BeaglePlay
- New patch "drm/tidss: Remove the global dispc_common_regmap" to solve
  the race on dispc_common_regmap
- Link to v7: https://patch.msgid.link/20261217-beagley-ai-display-v7-0-cc226a0642d0@ideasonboard.com

Changes in v7:
- Drop tx-num-evt and rx-num-evt for HDMI from dts (similar to
  3b4a03357aee)
- Drop the component model for DSS and OLDI. I kept finding more and
  more complications, especially when considering how to add the
  bootsplash support (state-readout).
- Support OLDI PDs as separate small aux devices, for the sole purpose
  of managing the PDs. It feels slightly hackish, but no solution so far
  has felt perfect. And this one is small.
- Link to v6: https://patch.msgid.link/20261209-beagley-ai-display-v6-0-191e4892223a@ideasonboard.com

Changes in v6:
- Dropped all dependencies. They are either merged or not needed.
- Dropped the dev_pm_domain_attach_by_node() based solution. This one
  uses aux devices for OLDI and component-model.
- Added quite many restructuring commits in preparation for the
  aux/component-model change.
- Link to v5: https://patch.msgid.link/20261103-beagley-ai-display-v5-0-f1c8d0e52bb4@ideasonboard.com

Changes in v5:
- Add Rb tags from Aradhya
- New cleanup patch: "drm/tidss: Use the AM625 features for AM62A7"
- Ensure tidss_oldi_create_pd_devs() is only called for primary OLDI
- Add missing cbass ranges for DSS1 and DSI (DSS was already there) to k3-am62p.dtsi
- Link to v4: https://patch.msgid.link/20261029-beagley-ai-display-v4-0-dc7f2b532478@ideasonboard.com

Changes in v4:
- Based on today's drm-misc-next
- Dropped the CTRL MMR related code. This means the DPI polarities are
  not quite right (the same as AM625)
- Dropped the commit to convert OLDI to an aux driver. This version uses
  a new (unmerged) PM dev_pm_domain_attach_by_node() to manage the OLDI
  power domains.
- Dropped a bunch of commits which were merged via "[PATCH 00/10]
  drm/tidss: Preparation for AM62P and BeagleY-AI display support"
  series.
- Dropped tested-by tags, as the series has changed quite a bit.
- Includes new fixes and cleanup patches:
  - vp_bus_type removal: 
    - "Add helper to identify the AM65x OLDI video port"
    - "Stop using vp_bus_type for directly connected panels"
    - "Drop the tied off video port check from mode validation"
    - "Remove the unused vp_bus_type feat"
  - OLDI:
    - "Drop unnecessary forward declaration"
    - "Fix wrong return value from tidss_oldi_mode_valid()"
    - "Fix serial clock reference leak"
    - "Fix cleanup on a failed init"
    - "Move the setup of one OLDI TX to its own function"
    - "Add power domain support"
- Link to v3: https://patch.msgid.link/20260529-beagley-ai-display-v3-0-7fefdc5d1adf@ideasonboard.com

Changes in v3:
- Base on "[PATCH 0/6] arm64: ti: Use syscon for the Control Module"
- Drop quotation marks from Rb tags
- Drop Tested-by tags for the bindings patches
- "drm/tidss: Add external data and sync signal edge configuration": Fix
  error handling
- "drm/tidss: Add support for DPIENABLE bit": set/unset DPIENABLE in
  prepare/unprepare
- "drm/tidss: oldi: Convert OLDI to an aux driver": Improve cleanups
  (of_node_put, clk_put, device_link_del)
- Dropped "arm64: dts: ti: k3-am62p-j722s-common-main: Make main_conf a syscon"
- "arm64: dts: ti: k3-am62p-j722s-common-main: Add support for DSS": Add
  missing clocks and ti,oldi-io-ctrl for oldi1 node. Drop unused
  main-gpio0-ioexp-intr-default-pins node. Fix MCASP1_AXR0 pin
  direction. Fix DSS videoport numbering.
- Link to v2: https://lore.kernel.org/r/20260513-beagley-ai-display-v2-0-9e9bcefde6bc@ideasonboard.com

Changes in v2:
- Add Rb and Tb tags
- Drop "dt-bindings: mfd: syscon: Add ti,am625-dss-dpi0-clk-ctrl
  compatible", which is now implemented with the below changes.
- New patch "dt-bindings: display: ti,am65x-dss: Add ti,dpi-io-ctrl"
- Modify "drm/tidss: Add external data and sync signal edge
  configuration" to use the 'ti,dpi-io-ctrl' with offset.
- New patch "arm64: dts: ti: k3-am62p-j722s-common-main: Make main_conf
  a syscon".
- Modify "arm64: dts: ti: k3-am62p-j722s-common-main: Add support for
  DSS" to set 'ti,dpi-io-ctrl' properties
- Drop generic desc in DT bindings for power-domains property
- Fix pm_runtime_get_sync() return value check
- Link to v1: https://lore.kernel.org/r/20260420-beagley-ai-display-v1-0-f628543dfd14@ideasonboard.com

To: Jyri Sarha <jyri.sarha@iki.fi>
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Swamil Jain <s-jain1@ti.com>
To: Jayesh Choudhary <j-choudhary@ti.com>
To: Devarsh Thakkar <devarsht@ti.com>
To: Aradhya Bhatia <a-bhatia1@ti.com>
To: Nishanth Menon <nm@ti.com>
To: Vignesh Raghavendra <vigneshr@ti.com>
To: Tero Kristo <kristo@kernel.org>
Cc: Jyri Sarha <jsarha@ti.com>
Cc: Tomi Valkeinen <tomi.valkeinen@ti.com>
Cc: dri-devel@lists.freedesktop.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org

---
Andrew Davis (1):
      arm64: dts: ti: beagley-ai: Enable HDMI display and audio

Jayesh Choudhary (1):
      arm64: dts: ti: k3-am62p-j722s-common-main: Add support for DSS

Swamil Jain (1):
      drm/tidss: Add support for AM62P display subsystem

Tomi Valkeinen (8):
      dt-bindings: display: ti,am65x-dss: Add AM62P DSS
      drm/tidss: Remove the unused 'is_enabled'
      drm/tidss: oldi: Skip the bridge lookup for a secondary OLDI TX
      drm/tidss: oldi: Remove the next bridge check in the bridge attach
      drm/tidss: oldi: Use of_drm_get_bridge_by_endpoint()
      drm/tidss: oldi: Use scoped helpers for the OF node references
      drm/tidss: oldi: Add power domain support
      drm/tidss: Remove the global dispc_common_regmap

 .../bindings/display/ti/ti,am65x-dss.yaml          |  27 ++
 .../boot/dts/ti/k3-am62p-j722s-common-main.dtsi    | 110 +++++++
 arch/arm64/boot/dts/ti/k3-am62p.dtsi               |  20 ++
 arch/arm64/boot/dts/ti/k3-am67a-beagley-ai.dts     | 179 +++++++++++
 arch/arm64/boot/dts/ti/k3-j722s.dtsi               |  16 +
 drivers/gpu/drm/tidss/Kconfig                      |   1 +
 drivers/gpu/drm/tidss/tidss_dispc.c                |  17 +-
 drivers/gpu/drm/tidss/tidss_dispc_regs.h           |   8 +-
 drivers/gpu/drm/tidss/tidss_drv.c                  |  54 +++-
 drivers/gpu/drm/tidss/tidss_drv.h                  |   4 +
 drivers/gpu/drm/tidss/tidss_oldi.c                 | 331 ++++++++++++++++-----
 drivers/gpu/drm/tidss/tidss_oldi.h                 |   4 +
 12 files changed, 672 insertions(+), 99 deletions(-)
---
base-commit: c4b75eeff93cf05527ce68286612324f7ba2e084
change-id: 20260420-beagley-ai-display-d7f634cde5f4

Best regards,
--  
Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>

