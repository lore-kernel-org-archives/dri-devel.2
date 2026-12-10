Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 218EF606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 14:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wrSbH2A1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7CB3110EB73;
	Thu, 10 Dec 2026 14:58:02 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D87E10EB73
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 14:57:55 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id B8DCA1A1A15;
 Thu, 10 Dec 2026 14:57:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 7FD24604ED;
 Thu, 10 Dec 2026 14:57:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 0813F11ED12CA; Thu, 10 Dec 2026 15:57:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796914667; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding; bh=zf7BGZ08iifwkLHLKrQros9hz0bmenNTPQB8vNHAt1M=;
 b=wrSbH2A1mjY8AGZzQHwhuyQDHpy82LpOi2FwHHg7ZFANJXl0KoY7tG75tWQnzjMonbdlPh
 CVnuw6rkZ4KAH7JLWmGtwIvu4YXEnpnvLNTGEHmOuekAZDQaWJr34nvYgQuyzeszVVJQOf
 f+skxWBdK+Ooiy9P6JOi6nOIKScV1aez8JugvT9573RBkMXZhklK89EVNtjpm8qaXlZGA/
 SkvAOuszqky6eZDDUdsVklZ9d06qr4hHp0YPj3qGl0+OVg1HUOvG2rm4qXLqip/egipnq/
 EPEzAyC8i6cBcDm/QvGx/2euCKWY2WShicPtOyZ65GEalKFT1jNUE3Izv5Kpzg==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Subject: [PATCH v3 00/21] phy: cadence-torrent: rewrite Torrent PHY driver
Date: Thu, 10 Dec 2026 15:57:08 +0100
Message-Id: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3WNTQ6CMBhEr2K6tqZ/WHDlPYwL2n5AjbakRSIh3
 N0WTYwLNpNMMvPejCIECxGddjMKMNpovUuF73dId7VrAVuTOmKEHSklHPfdhHVtwGnAgw8B3IB
 di0sjKqkMKRpRonTuAzT2tYIv10+PT3UDPWRaXnQ2pv+0mkead18JI1uSkWKCTc2MkpQV2siz8
 n64W3fQ/oGyZmQ/UIpNEEsgokTFeSm5kOoftCzLG7XO57sZAQAA
X-Change-ID: 20261103-phy-cadence-torrent-ng-8d497bd05f48
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, Andrew Davis <afd@ti.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Swapnil Jakhade <sjakhade@cadence.com>, Milind Parab <mparab@cadence.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: thomas.petazzoni@bootlin.com, Abhash Kumar Jha <a-kumar2@ti.com>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-phy@lists.infradead.org, Benjamin Robin <benjamin.robin@bootlin.com>, 
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series rewrites the driver for the Cadence Torrent multi-protocol
PHY (sd0801).

Motivation
----------
The existing phy-cadence-torrent driver hard-codes, for each supported
configuration, the register values to program. The configuration space
is large: protocol and associated PLL frequency, DisplayPort bit rate,
reference clock frequency, spread-spectrum clocking (SSC), number of
lanes, PHY revision and technology. As a result, every new board or
standard combination requires a full extra table of opaque register
values, which is inflexible and hard to maintain.

The rewrite aims to:

  - simplify the addition of support for a new board;
  - support every reference clock frequencies supported by the Cadence
    Torrent PHY;
  - support multiple links per standard without restriction (the previous
    driver, for instance, was limited to two PCIe links);
  - allow, in the future, the dynamic reconfiguration of the SerDes link
    rate (for example, to switch between SGMII and 2500BASE-X).

Because this is a complete rewrite, the diff is large and not well suited
to a line-by-line review. The rewritten driver can be fetched from the
`phy-cadence-torrent` branch at https://github.com/benjarobin/linux

Design
------
The new driver computes the register values instead of hard-coding them:

  - registers that depend on the reference clock frequency or on a PLL
    frequency are computed at run time, from the reference clock
    obtained through the clock framework and from the PLL frequency
    derived from the selected standard;
  - the remaining registers, which only depend on the standard type, the
    PHY revision and the technology, are written through one function per
    register, with an internal table selected by a
    standard/revision/technology key.

The PHY revision and technology are detected from the PHY identification
registers, and the DisplayPort link initialization and rate-change
sequence were rewritten.

Validation
----------
Because the rewritten driver computes register values instead of
hard-coding them, its output was validated against two independent
references:

  - The Cadence "Torrent Programmers Guide" spreadsheet, for the
    registers that depend on the reference clock and on the PLL
    frequencies. The spreadsheet generates (as a CSV) the expected value
    of every register to write; the values computed by the driver were
    compared with these expected values over a large number of
    combinations of reference clock, PLL frequency.
    To make this comparison feasible, the reference-clock and PLL
    computation code was extracted into small userspace harnesses,
    so that many combinations can be swept without booting the hardware,
    and the results are fed to a comparison tool that checks them against
    the spreadsheet CSV.

  - The existing driver, for the complete set of programmed registers.
    Every supported configuration of the old driver was extracted as a
    test case. Two userspace harnesses were generated:
     - tp-full-old, mirroring the old cdns_torrent_phy_init() /
       cdns_torrent_phy_configure_multilink() path;
     - tp-full-new, mirroring the new tp_configure_links() path.
    These 2 userspace harnesses run the same test cases (single
    standards, standard pairs, PCIe-Multilink and internal-SSC variants)
    and then compare, register by register, the writes performed by each
    driver for the same configuration. The registers written by both
    drivers match, with a small number of remaining differences that are
    all explained (for example, values that were fixed in a later
    revision of the spreadsheet, or obsolete/unused registers);

The series adds a debug trace on every register read or write, so the
same comparison can also be performed on real hardware by capturing
the driver logs.

The tooling used for the validation described above is available at:
https://github.com/benjarobin/cadence-torrent-phy-tooling

Status / testing
----------------
The driver has so far been validated on two TI boards:

  - J784S4XEVM: two PCIe links (x2, x4), one DisplayPort link (display
    output working) and one USB-C port (configured as host);
  - J721EXCPXEVM: two PCIe links (x2, x1) and a J721EXENETXPANEVM
    daughter card exposing four Ethernet ports over a single QSGMII
    link (~1 Gbps per port).

Comments on the overall approach are welcome, as is testing on additional
hardware, for which Tested-by tags would be appreciated.

Dependency
----------
This series should be applied on top of v7.4-rc3. This was done this way
since the commit "treewide: Convert devm_kmalloc() family to the
devm_kmalloc_obj() family" introduced conflicts.

To be able to test this driver, it depends on the series [1], which is
needed since the driver requires the consumers to call phy_power_on()
and phy_power_off(). This series [1] is included in this one (among
other things, in order to avoid some messages from Sashiko).

[1] https://lore.kernel.org/all/20261124101747.2432344-1-a-kumar2@ti.com/

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
Changes in v3:
- Patch 1 (Fix QSGMII overlay by adding SERDES PHY):
   - Reference the shared SERDES PHY from all four QSGMII ports, not
     just port 1, so another port can request it when port 1 is disabled.
   - Update the commit message and attribution.
- Patch 3 (dt-bindings: make cdns,num-lanes optional again):
   - Expand the commit message; the binding change is unchanged.
- Patch 5 (make cdns,num-lanes optional again):
   - Expand the commit message; the driver code is unchanged.
- Patch 6 (rename symbols to prepare for rewrite):
   - Add functional-group headings
   - Adjust comments and revise the commit message.
- Patch 7 (replace regmap with readw/writew):
   - Keep the original logic when polling PLL status bits when configuring
     the DisplayPort link. This way this commit does not change anything
     except dropping regmap.
   - Add a section heading and make a pointer const.
   - Expand the commit message.
   - Keep dp->lanes as the loop count for both DP voltage validation
     and programming during the register-access conversion.
- Patch 8 (move refclk clk_init_data to the stack):
   - Describe the parent-index bounds check in the commit message
- Patch 9 (drop diag_tx_drv from DP voltage coeff)
   - Revise the commit message.
- Patch 10 (use link lane count and mlane for DP config):
   - Program rate-dependent registers and single/multi-link lane tables
     for the maximum available lane count, rather than just the
     currently active count.
   - Initialize the default lane count separately for each child.
     Expand the commit message.
   - Keep using dp->lanes for DP voltage validation and programming;
     validate the lane count and check it against max_lanes when either
     set_lanes or set_voltages is set.
- Patch 12 (rework subnode parsing and lane validation):
   - Adapt DP initialization and subnode parsing to the earlier
     maximum-lane and per-child default changes.
   - Expand the commit message.
- Patch 13 (store clock and reset handles only on success):
   - Move the patch before reference-clock cleanup and reword its
     message; the code change is unchanged.
- Patch 14 (rework ref clock init and probe cleanup):
   - Map DPTX registers before inspecting already-configured links and
     skip DP rate programming when reference clocks are uninitialized.
   - On probe failure, release the reset handles and clocks without
     asserting the link, PHY or APB resets. On removal, assert link
     resets before PHY and APB resets. Update the commit message.
- Patch 15 (factor out DP PLL frequency update):
   - Adapt lane programming to the maximum-lane count and clarify the
     commit message.
- Patch 16 (unify link configuration in the probe):
   - Assert the link and PHY resets before probe-time configuration.
   - Deassert resets and check readiness when powering on an
     already-configured PHY.
   - Avoid requesting A3 for DP lanes held in reset, and skip the
     acknowledgement wait for a zero request.
   - Update the commit message.
- Patch 17 (allow config on an already-configured DP link):
   - Add a debug message for an already-configured PHY; the DPTX mapping
     and rate guard are now provided by earlier patches.
   - Clarify the commit message.
- Patch 19 (rework suspend/resume to restore link config):
   - Track PHY reset state and reference-clock changes, check reset
     operation failures, and restart powered links on resume.
   - Rework reset restoration and failure handling
   - Update the commit message.
- Patch 20 (rewrite Torrent PHY driver):
   - Fix second-standard selection for PLL feedback-divider modes.
   - Separate QSGMII link flags from optional standard-mode flags and
     initialize the optional mode to its default.
   - Update lane-register write helpers to use the maximum lane count.
   - Skip the acknowledgement wait for a zero DP power-state request.
   - Add section headings.
- Patch 21 (support 8 lanes on the sd0801 PHY):
   - Clarify in the message that existing compatible-specific lane
     masks are unchanged; the code is unchanged.
- Removed commit:
   - phy: torrent: fix RX_DIAG_NQST_CTRL register address.
- Section markers were added to help the diff engine to produce a
  better diff (generated using the patience algorithm).
- Added a commit to allow forcing a PHY re-configuration:
  Add force_reconfigure kernel parameter.
- Link to v2: https://patch.msgid.link/20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com

Changes in v2:
- Split the series into a series of "smaller" patches
- Addressed the sashiko comments
- Link to v1: https://patch.msgid.link/20261120-phy-cadence-torrent-ng-v1-0-da2db7125cd7@bootlin.com

---
Abhash Kumar Jha (1):
      drm/bridge: cdns-mhdp8546: Power on/off the PHY in probe/remove

Benjamin Robin (20):
      arm64: dts: ti: k3-j7200: Fix QSGMII overlay by adding SERDES PHY
      dt-bindings: phy: cadence-torrent: make cdns,num-lanes optional again
      phy: cadence-torrent: make cdns,num-lanes optional again
      phy: cadence-torrent: rename symbols to prepare for rewrite
      phy: cadence-torrent: replace regmap with readw/writew
      phy: cadence-torrent: move refclk clk_init_data to the stack
      phy: cadence-torrent: drop diag_tx_drv from DP voltage coeff
      phy: cadence-torrent: use link lane count and mlane for DP config
      phy: cadence-torrent: use devm_of_clk_add_hw_provider()
      phy: cadence-torrent: rework subnode parsing and lane validation
      phy: cadence-torrent: store clock and reset handles only on success
      phy: cadence-torrent: rework ref clock init and probe cleanup
      phy: cadence-torrent: factor out DP PLL frequency update
      phy: cadence-torrent: unify link configuration in the probe
      phy: cadence-torrent: allow config on an already-configured DP link
      phy: cadence-torrent: track current DP link bit rate
      phy: cadence-torrent: rework suspend/resume to restore link config
      phy: cadence-torrent: rewrite Torrent PHY driver
      phy: cadence-torrent: support 8 lanes on the sd0801 PHY
      phy: cadence-torrent: allow forcing a PHY re-configuration

 .../bindings/phy/phy-cadence-torrent.yaml          |    1 -
 .../dts/ti/k3-j7200-evm-quad-port-eth-exp.dtso     |   12 +-
 .../gpu/drm/bridge/cadence/cdns-mhdp8546-core.c    |   11 +-
 drivers/phy/cadence/phy-cadence-torrent.c          | 9497 ++++++++++----------
 4 files changed, 4519 insertions(+), 5002 deletions(-)
---
base-commit: 6515d69692fb374d01e3dc95eef53047ca8f947c
change-id: 20261103-phy-cadence-torrent-ng-8d497bd05f48

Best regards,
--  
Benjamin Robin <benjamin.robin@bootlin.com>

