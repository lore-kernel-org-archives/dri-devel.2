Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6E53606A33D
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=cl7fK/W8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3FCF010E445;
	Tue, 22 Dec 2026 16:45:19 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D15A10E445
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 16:45:12 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 7CF70C072A7;
 Tue, 22 Dec 2026 16:45:08 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 00CB0602E5;
 Tue, 22 Dec 2026 16:45:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id D2680103C1016; Tue, 22 Dec 2026 17:44:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797957902; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding; bh=8vazkykRdgrleecVvJKeGcN4tMTj0KpKZRG8UxIN6Vc=;
 b=cl7fK/W8qyXXtAI+ndnDUD8gxKau7202pVkEaWN9ls6k3yvKHWKG0GfxyiyQHwWGeuRA9e
 rmGJOvs84PfPSrbXYoP68ehBqqSXNVV9eUm2WLpqo5UAcH8yploSUIQXw+b/fctok5iKW6
 xKP1vbmgCHxe4QIwUBh1bfxk+67MTeILCwlb22p4GcOTTrCbewUMvikA+L8C/IUzzttUwR
 3VEqn2iYEOe+3aTfl0766RXn/lVXqbmm/t6XmUF7NbW+sjqv0wLSsFvrOnz+/y69Zs9Yax
 tDSyM+IUSePc39ix2/uU91OJ1jvFCHPs07T4XMOpTYPffi0Rg1Q0TRhJUdgTOA==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Subject: [PATCH v4 00/22] phy: cadence-torrent: rewrite Torrent PHY driver
Date: Tue, 22 Dec 2026 17:44:33 +0100
Message-Id: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XOTQrCMBAF4KtI1kbyV1NdeQ9x0WRGG9GkJLVYS
 u9uqoKKdDPwYOZ7M5CE0WEi28VAInYuueBzUMsFsXXlT0gd5EwEE2vOmaRN3VNbAXqLtA0xom+
 pP9ES1EYbYMVRlSQfNxGP7v6E94dXTjdzRttO2rRRu5Tv+2dzx6e9d4lgcyUdp4xCJcBoLgoLe
 mdCaC/Or2y4kqmmEx8oj1lIZIgZtZGy1FJp8w/JL4jPfyQzJKwFUAZVAfALjeP4AImyWL5iAQA
 A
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
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, stable@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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
Changes in v4:
- Patch 05 (rename symbols to prepare for rewrite):
   - Replaced in the commit message the "Move ... functional groups"
     paragraph with "Add various section markers..."
   - Reordered the fields of `struct tp_link` (`lnk_rst`, `phy_type`,
     `mlane` positions) to keep original order (reduce diff).
- Patch 06 (replace regmap with readw/writew):
   - Expanded in the commit message the polling sentence:
     "readl_poll_timeout() for DPTX registers...".
   - `dev_dbg` traces fixed: trailing `\n` added, and 32-bit DPTX values
      logged with `%08X` instead of `%04X`.
   - `tp_dptx_deassert_phy_reset()` only writes PHY_RESET when the
      corresponding bit is not already set.
- Patch 09 (use link lane count and mlane for DP config)
   - Added in the commit message the paragraph "Also reorder the fields
     of struct tp_link ... to reduce ... structure size.".
   - `struct tp_link` fields reordered: `mlane`, `num_lanes`,
     `max_lanes` are now `u8` instead of `u32`.
   - The probe debug print now use `max_lanes` instead of `num_lanes`
     for each link.
- Patch 10 (use devm_of_clk_add_hw_provider()):
   - Replaced in the commit message the "No functional change intended"
     tail with a detailed explanation of the `#clock-cells` check and of
     why it is safe to skip provider registration on nodes without
     `#clock-cells`.
   - devm_of_clk_add_hw_provider() is only called if `#clock-cells`
     property exists for that subnode.
- Patch 11 (rework subnode parsing and lane validation):
   - The lane validation condition in the new `tp_set_used_lanes()` was
     improved to fix `mlane + num_lanes` overflow if the DT contains
     `cdns,num-lanes = 0xffffffff`.
- Patch 12 (get the PHY reset control by name):
   - New commit in v4.
- Patch 14 (rework ref clock init and probe cleanup):
   - `ref_clk_rate` type changed from `u32` to `unsigned long` in
     `tp_ref_clk_init()`.
   - Error message enriched: "Invalid %s ref clock rate: %lu Hz"
     (added the clock name "main" or "PLL1").
   - The APB reset deassert return value in the probe is now checked.
- Patch 16 (unify link configuration in the probe):
   - `tp_dptx_set_power_state()`: the A3 power state avoidance now reads
     PHY_PMA_XCVR_POWER_STATE_ACK (v3 read the PHY_RESET bits) to detect
     lanes already off.
   - `tp_phy_on()` uses `mutex_lock()`/`mutex_unlock()` with only `goto`,
      where v3 used `guard(mutex)` with early returns mixed with `goto`.
   - `tp_suspend_noirq()`/`tp_resume_noirq()` take `tp_data->lock`.
   - The probe asserts links and Torrent PHY resets before configuring
     an unconfigured PHY.
- Patch 17 (allow config on an already-configured DP link):
   - Commit message completely rewritten and expanded.
   - `already_configured` moved from `struct tp_data` to `struct tp_link`.
   - per-link disabled handling at probe.
   - `tp_dp_find_used_lanes()` called from `tp_phy_init()`.
   - `tp_phy_on()` only runs `tp_dp_run()` when the link was not already
     configured, keeps the 5-10ms delay only for the other protocols
     and keeps the already-configured flag cleared after power-on.
   - `tp_phy_off()` uses `has_already_configured_link()` so the Torrent
     PHY reset is only asserted when no already-configured link remains.
- Patch 18 (only enable internal SSC when no external SSC):
   - New commit in v4.
- Patch 19 (track current DP link bit rate):
   - Commit message completely rewritten and expanded.
   - `tp_dp_save_rate_cfg()` added; it saves the requested rate and SSC
     mode (SSC only if not external).
   - `tp_phy_configure()` now saves the configuration even when the
     reference clocks are not initialized to be able to apply it when the
     clocks will be initialized (after resume).
   - `tp_dp_update_pll_freq()` no longer takes `bit_rate`/`ssc` params;
     it reads them from `link->bit_rate` and `link->ssc_mode.
   - `tp_configure_links()` restores the stored rate+SSC on probe and
     on resume.
- Patch 20 (rework suspend/resume to restore link config):
   - Commit message expanded with three new paragraphs: already-
     configured link handling in suspend; DP init moved to phy_power_on();
     tp_dp_set_rate skipping A3/PLL disable when in reset.
   - `tp_start_link()` gained a `from_resume` parameter; DPTX registers
     are no longer accessed from resume.
   - Already-configured links in suspend with `power_count == 0` are put
     in reset and their `already_configured` flag cleared; the Torrent
     PHY is reset when all such links were reset and no link is powered
     on; the APB reset assertion error is ignored (optional line).
   - DP register init moved from `tp_phy_init()` to `tp_phy_on()` through
     `tp_dp_phy_init()`.
   - `tp_dp_set_rate()`: A3 power-state request and PLL-disable are not
     executed if the link is in reset.
- Patch 21 (rewrite Torrent PHY driver):
   - Copyright header and `MODULE_AUTHOR` are kept as upstream.
   - Standard-selection (swap) logic: v4 no longer requires `pll1_refclk`
     to be missing to  swap the two standards, instead logs a `dev_info`.
   - `tp_is_pll_fractional_mode_required()` always return false if the
     PLL is unused.
   - Lane-register write helpers use `link->max_lanes` for all lanes.
   - Many comments reformatted as multi-line C comments.
- Patch 22 (allow forcing a PHY re-configuration):
   - Commit message expanded: explains the APB reset is pulsed so the
     registers revert to their defaults, that the APB reset line is
     optional (no-op when absent), and that there is no register to
     trigger the reset otherwise.
   - When `tp_force_reconfigure` is set, the probe now pulses the APB
     reset so the PHY is reconfigured from a clean state.
- Dropped patch:
   - "phy: cadence-torrent: support 8 lanes on the sd0801 PHY".
- Link to v3: https://patch.msgid.link/20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com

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

Benjamin Robin (21):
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
      phy: cadence-torrent: get the PHY reset control by name
      phy: cadence-torrent: store clock and reset handles only on success
      phy: cadence-torrent: rework ref clock init and probe cleanup
      phy: cadence-torrent: factor out DP PLL frequency update
      phy: cadence-torrent: unify link configuration in the probe
      phy: cadence-torrent: allow config on an already-configured DP link
      phy: cadence-torrent: only enable internal SSC when no external SSC
      phy: cadence-torrent: track current DP link bit rate
      phy: cadence-torrent: rework suspend/resume to restore link config
      phy: cadence-torrent: rewrite Torrent PHY driver
      phy: cadence-torrent: allow forcing a PHY re-configuration

 .../bindings/phy/phy-cadence-torrent.yaml          |    1 -
 .../dts/ti/k3-j7200-evm-quad-port-eth-exp.dtso     |   12 +-
 .../gpu/drm/bridge/cadence/cdns-mhdp8546-core.c    |   11 +-
 drivers/phy/cadence/phy-cadence-torrent.c          | 9646 ++++++++++----------
 4 files changed, 4645 insertions(+), 5025 deletions(-)
---
base-commit: 6515d69692fb374d01e3dc95eef53047ca8f947c
change-id: 20261103-phy-cadence-torrent-ng-8d497bd05f48

Best regards,
--  
Benjamin Robin <benjamin.robin@bootlin.com>

