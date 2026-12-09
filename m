Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E75460A2604
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:51:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=kky/lmVb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D247E112484;
	Wed,  9 Dec 2026 16:51:04 +0000 (UTC)
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com
 [213.167.242.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D2A85112484
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:50:58 +0000 (UTC)
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi
 [91.158.153.178])
 by perceval.ideasonboard.com (Postfix) with ESMTPSA id E411D5E;
 Wed,  9 Dec 2026 17:48:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
 s=mail; t=1796834893;
 bh=uuuIsslteoI1+5JawKfdAcoUL+40ThjlQMBmKdNIRYU=;
 h=From:Subject:Date:To:Cc:From;
 b=kky/lmVbtOCZ+UGptWPtZUzPPb+Gq80Ghs8WyUrcWOhxzi8Tc4iYs1G8W5DaG2SOV
 poUfaQ4iq4NZmfLGoPL2R1Crr4emytZ3w65HhoKvLP/rNuOgpGJn8Fn1OTgy09IYDc
 IJuLdib2SNFZ4dI5LGXP3JqyVf937KGvMkjvHbW4=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Subject: [PATCH v6 00/12] drm/tidss: Add BeagleY-AI display support
Date: Wed, 09 Dec 2026 18:50:23 +0200
Message-Id: <20261209-beagley-ai-display-v6-0-191e4892223a@ideasonboard.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33QTW7DIBAF4KtErEsFA/gnq96j6gKYIUFKTQqpV
 Svy3YtTqe7C7vKNNN/TzJ0VypEKOx7uLNMYS0xDDc3TgfmzHU7EI9bMQEAjNAjuyJ4uNHEbOcZ
 yvdiJYxsapT2SCZrVxWumEL8e6OvbT8708Vnt2zo8x3JLeXoUj3KZ/tsxSi54aKAzWmFAqV8ik
 i1pcMlmfPbpnS3qCKtkpNqUoEo99c5TQGqc35HUHwn6TUlVqQ2V8QalxbAj6V9Jih1JVwl9G8A
 ZBbrtdiSzSlJsX2eWP0nfoSADzm39aZ7nb5WfQDL4AQAA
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8286;
 i=tomi.valkeinen@ideasonboard.com; h=from:subject:message-id;
 bh=uuuIsslteoI1+5JawKfdAcoUL+40ThjlQMBmKdNIRYU=;
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrGYblhdwqpIPapYCpiaE5d+QH7WNMfaCiZBypa
 5Qq8L9UPSGJAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCaxmG5QAKCRD6PaqMvJYe
 9SDjEACpeantUdhz1DievtVWfZx8aVE+jZSjc9T0xh8rszROT5BDKuBwnujbmKS7tecRym4lzFw
 aqdrek6avqXwU/pm/5qj4cjqZKN9F1a5LM6IDlh5SS/o3Q7CqKmLC5xJCoNx41Dnkt7VTVtVP2t
 SZSmTGTNsBD54pjWqQ8cF1RXU63kXvIyQhOPbvLGCLLDy1iFTEe0VZl2Az2krOBDvpP8Pg7GXgw
 3PoUAuvdxwOqdGDFeh0OwJoWbnBe87zaCf/ByhFUQWoAjUdCFQM/I4FwhjGmLuSHsocabMRuQVy
 r6vEDDXXBo/U7TARt54J+4U0cbNF9XLvMGHR9eaWVtn9zfHFdmAl/UXeV2WlGcpX2FYzL9dt10j
 pONGMsu5yvKfgUQKg4XmRjSCNW7i7TTf/EHSCd0++xINI6z90s6h8MQ/ZdRRBO4DpF7hbeQfHQj
 A97JPbba1etOdkVxq2/sUm+lp5CUX48PO4MGn/vzVllGSVo57MQ+ihne99NoHBkw3Me/zlAqZJT
 Swn1zeVCrfu2bXZkzTqavU5udI2iae/oVJ6eHYDwBTmsaHobM8Dyh/itHmFEnGfsk0en/wzrW1U
 0mKxRwh+B4hGkSx/OiwaNvyfdLy4taSExXIy1xbyrSU5MbxATVLEKqv5NGuKtPMRNgQciStHUDw
 bFlmyBSfW4bvNmQ==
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
  changes to how the OLDI code is designed. In this version the OLDIs
  are aux devices, and tidss uses component model to manage the set up.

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

Tomi Valkeinen (9):
      dt-bindings: display: ti,am65x-dss: Add AM62P DSS
      drm/tidss: oldi: Skip the bridge lookup for a secondary OLDI TX
      drm/tidss: oldi: Remove the next bridge check in the bridge attach
      drm/tidss: oldi: Use of_drm_get_bridge_by_endpoint()
      drm/tidss: oldi: Use a local 'dev' variable in tidss_oldi_init_one()
      drm/tidss: oldi: Use scoped helpers for the OF node references
      drm/tidss: oldi: Skip the unconnected OLDI TXes before the init
      drm/tidss: oldi: Convert the OLDI TXes to auxiliary devices
      drm/tidss: oldi: Add power domain support

 .../bindings/display/ti/ti,am65x-dss.yaml          |  27 ++
 .../boot/dts/ti/k3-am62p-j722s-common-main.dtsi    | 110 ++++++
 arch/arm64/boot/dts/ti/k3-am62p.dtsi               |  20 +
 arch/arm64/boot/dts/ti/k3-am67a-beagley-ai.dts     | 180 +++++++++
 arch/arm64/boot/dts/ti/k3-j722s.dtsi               |  16 +
 drivers/gpu/drm/tidss/Kconfig                      |   1 +
 drivers/gpu/drm/tidss/tidss_drv.c                  | 129 ++++++-
 drivers/gpu/drm/tidss/tidss_drv.h                  |   4 +-
 drivers/gpu/drm/tidss/tidss_oldi.c                 | 411 +++++++++++++++------
 drivers/gpu/drm/tidss/tidss_oldi.h                 |  11 +-
 10 files changed, 779 insertions(+), 130 deletions(-)
---
base-commit: d2764084563d4523cf4d21ba1655656baba67e73
change-id: 20260420-beagley-ai-display-d7f634cde5f4

Best regards,
--  
Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>

