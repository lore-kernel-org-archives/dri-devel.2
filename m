Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC2E606A69B
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 17:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNk6riZF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C7CB010F065;
	Mon, 28 Dec 2026 17:29:44 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C5AF510F067
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 17:29:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id ADB3444403;
 Mon, 28 Dec 2026 17:29:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798478978;
 b=wViH8qcYkrIQ7XldZFO+2v8HsLWyPvHwuZcVjwAZFX8NlWr020lXW4llp3X7drahJrIB
 uQ4Z5bGKWWkXGtfdtD6pvmv0RydJc6RYXqqr8x9BQzwujiUUCS51baaAZFb5/lGNrn9Th
 1Yllv9jRt/OMT6j7ySo7y1o6IoeGQ1/CvehUvMo70yXF2xE1YTuA1rdh3a7mfs9gZOrxV
 JS7r/W2kWlcUPIh3wyOcuwuW2VqcvfRmaSsUPDH53Yd7qKRhOjfvnXcOYp3bFjbHqCLbC
 jMsDfqE5vCKdTnoArZ1l/JPUw6QdMW0t63VLvzGFbIy8MzQUMqe/ot7sFn5Kx7qvL3Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798478978;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=qNU8WA3DDxTrxXRMdZeZyUM4BuR7HQTOSEoTW/EkP/s=;
 b=jf8p3eDm3YN9qsW7MWZeKzEv0PSAZU3xWnmduXbjc/M/vboOEEAbKDBjizJ6+Ozb0Fxx
 r0sfXPGv3Ulx8lO690z0R4jyn7Dajm+0MtoNUjjbXi94glDZzRkeDGM7O/ppmxZwUbO9+
 HTJ2y/5/+88HRH4cbVT4L7q1BW1uOBqm6+13HafIWD6P8jvzcs2rgEyZ0FjfVeVF22y4n
 Q2naVvMmINAKuL+PCttvTfYOE4yHR0YDXvMCUsfx885Mrj69Dh6fQv/eE48+A4YeaQ9FM
 le9Lwcxkc/RkDp+acUmq46j+DdtrsNu01Tfmc5WcrC2+1/wEwNoBVkEYLFgqO/2dEjQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 260211F000D9;
 Mon, 28 Dec 2026 17:29:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798478978;
 bh=qNU8WA3DDxTrxXRMdZeZyUM4BuR7HQTOSEoTW/EkP/s=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=QNk6riZF/Wwq/zCeAff6uygegTNAsXoCoWxlW7zw32SNQACndFd7UP2IIDXBNA1SQ
 6gQy5rY18D/aCKXqqgtv9u+/UuMicmfj50SdXgkBsHogcCzzcfCAkq113B4hv0MvHW
 fdt4RhFqiVaaF//zOXc6g7I/bhB52IGVSNjWFprEsunvXWCfXQ3m3DvdUdJImdemRk
 8EM3fBKYkENOeUHj2UGFnLAPRZMR1CgSb21L6GQ0F6INryTrXv5mV3aZ+m5xNvGPh5
 z6eDRvt1ilc0OmgZu72mHLq9G8naQBIzBWXXo0w+fWu7J/CfRFGPGgUFVGQsg/wc+R
 4Y+WOX6+MUPGg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 76EE458416;
 Mon, 28 Dec 2026 17:29:35 +0000 (UTC)
From: Ronald Claveau via B4 Relay
 <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Subject: [PATCH v7 00/11] phy/drm: amlogic: Extract Meson HDMI TX PHY into
 a dedicated driver
Date: Mon, 28 Dec 2026 18:28:37 +0100
Message-Id: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAEacMmsC/4XQy2rDMBAF0F8JWldF70dW/Y+ShSyNapXYDpJjE
 oL/vXJKqfHCWV64nMvMAxXICQo6Hh4ow5RKGvoa9NsB+db1X4BTqBkxwhSlVOIOytDjkDvsM7g
 RcBu6NN7wpb1j4bwgTkkRiEVVuGSI6fbUP0+/uVybb/DjQi6NNpVxyPfn/ESX3t+S3l2aKCbYA
 nHecsoN9R/unOD8HjNahia2ohjZp9hC8aAYC7ZpiN5QfE3RfYpXKpooNNXGEK02lFhTfJ8SleK
 xsSJKyYV3G0quqRe/kpUyxgsOjZVCmQ2l/ilGXhyoKiW9D1Fqp3yUK2qe5x+yh1IgTgIAAA==
X-Change-ID: 20261115-meson-drm-create-hdmitx-phy-4ac40a654d09
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6746;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=m1pHU3caqXwmCfuUFd2gsVWzUhL6smjEyJt8+K4QS3U=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bRnMKvxeahS2rU28rjlU347N8aWvD222vzymu9vOr/P
 CEt4HBHKQuDGBeDrJgiS/9cyxPvLh8983WPegrMHFYmkCEMXJwCMJF13gz/tI0mneGX5dv6wblB
 4ojMu4WPolZb72q43jYp4uU+1rJDuxkZzvAd2ZrxqLN40lf2mo2395gff/0qM+99TICt18rQhJB
 WVgA=
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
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
Reply-To: linux-kernel-dev@aliel.fr
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series moves the Amlogic Meson HDMI TX PHY handling (covering GXBB,
GXL, GXM, and G12A SoCs) out of the meson_dw_hdmi DRM driver and into a
dedicated generic PHY driver.

Until now, meson_dw_hdmi directly manipulated the HHI system controller
registers (HHI_HDMI_PHY_CNTL0..5) to configure analog parameters, toggle
resets, and manage power states, as well as manually ungating HDMI
clocks and power domains already described in the DT.

By extracting this logic into a standalone PHY driver under
drivers/phy/amlogic/:
- Hardware representation in the DT is cleaner, modeling the HDMI TX PHY
  as a child node of the HHI syscon referenced via standard "phys"
  properties.
- The DRM bridge driver relies on the standard generic PHY API
  (phy_init, phy_configure, phy_power_on/off, phy_exit) rather than
  touching syscon registers directly.
- Legacy DTs lacking the "phys" property remain supported via a
  temporary fallback helper (meson_hdmi_phy_create_legacy) to preserve
  backward compatibility to be removed on next phase of component
  removal.

Overview of the series:
- Patches 1-3: Fix compatible matching in meson-gx-hhi-sysctrl bindings,
  add the new amlogic,meson-hdmi-tx-phy DT schema, and allow the
  "hdmi-phy" child node under the HHI syscon.
- Patch 4: Rename the Meson8 HDMI TX PHY driver to be more SoC generic.
- Patch 5: Add GXBB, GXL, GXM and G12A SoCs to the Meson HDMI TX PHY
  driver, implementing the HDMI PHY configuration ops, along with the
  temporary legacy creation helper.
- Patch 6: Document the optional "phys" and properties in the
  amlogic,meson-dw-hdmi binding.
- Patches 7-8: Clean up manual HHI clock/power-domain writes in
  meson_dw_hdmi (relying on runtime PM instead) and convert the driver
  to use the generic PHY framework.
- Patches 9-11: Add the "hdmi-phy" child node and wire up the "phys"
  phandle for G12, GXBB, and GXL Device Trees.

Tested on:
- Khadas VIM1 (GXL)
- dtbs_check and dt_binding_check run cleanly with no new warnings.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
Changes in v7:
- Rebase on next-20261221
- Drop patch 7 merged by pm team.
- Drop the approach taken in v6 and go back to the one from v5.
- Patch 2: Rename Meson 8 HDMI TX PHY binding to be SoC generic and add
           GXBB, GXL and G12A SoCs.
- Patch 3: Add adress-cells size-cells and reg properties for hdmi-phy
           child node in meson-gx-hhi binding..
- Patch 9-11: Add same properties to the DT.
- Link to v6: https://patch.msgid.link/20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr

Changes in v6:
After Rob's feedback:
- Remove Patch 2: Meson gx phy now exposed from hhi sysctrl.
- Patch 2: Add phy-cells to the DT binding.
- Add Patch 3: Add a driver for the hhi sysctrl as phy provider.
- Patch 5: Add a path to register the driver as auxiliary device.
- Patch 10-13: Add phy-cells as SoC-specific hhi sysctrl.
- Link to v5: https://patch.msgid.link/20261127-meson-drm-create-hdmitx-phy-v5-0-88c43eb95468@aliel.fr

Changes in v5:
- Add Patch 4: Rename Meson8 HDMI TX driver to prepare other SoCs
               integration. Martin's review.
- Patch 5: Adapt the GXBB, GXL, GXM and G12A SoCs code to Patch 4.
- Link to v4: https://patch.msgid.link/20261123-meson-drm-create-hdmitx-phy-v4-0-3fb94f5534ca@aliel.fr

Changes in v4:
- Patch 2: Change commit title. Sashiko and Neil review.
- Patch 4: Change the phy min_rate to 15.9 MHz mathematical limit.
           Thanks to Sashiko's review.
- Patch 8: Drop introduced double free with phy_destroy.
           Add missing device_link_remove()
           Change the device_link order and use prepare/complete in the
           VPU drv for drm_mode_config_helper. Sashiko's review.
- Link to v3: https://patch.msgid.link/20261121-meson-drm-create-hdmitx-phy-v3-0-f8f471788076@aliel.fr

Changes in v3:
- Patch 6: reuse meson_ee_pwrc_mem_power_up() in meson_ee_pwrc_on()
  function.
- Patch 8: revert the code to v1 and add a device link to solve
  suspend/resume order in dpm_list.
- Link to v2: https://patch.msgid.link/20261120-meson-drm-create-hdmitx-phy-v2-0-93d622d9bb07@aliel.fr

Changes in v2:
- Patches 5,9-11: Remove unecessary "phy-names" for uniq phy.
                  Thanks to Neil's feedback.
- Add Patch 6: Power up the memories when the domain is already on.
               From Sashiko's feedback.
- Patch 4: Add a 600MHz max_rate and a 25Mhz min_rate check and
           exclude PHY_HDMI_MODE_FRL for phy_validate. Thx Sashiko.
- Patch 8: Move phy_init in dw_hdmi_phy_init and phy_exit
           in dw_hdmi_phy_disable. From Sashiko review.
- Link to v1: https://patch.msgid.link/20261117-meson-drm-create-hdmitx-phy-v1-0-9e0ac931381c@aliel.fr

---
Ronald Claveau (11):
      dt-bindings: soc: amlogic: meson-gx-hhi-sysctrl: Fix compatible matching in conditionals
      dt-bindings: phy: amlogic: add GXBB, GXL and G12A HDMI TX PHY
      dt-bindings: soc: amlogic: meson-gx-hhi-sysctrl: Add hdmi-phy child node
      phy: amlogic: rename Meson8 HDMI TX PHY driver to be SoC-generic
      phy: amlogic: meson-hdmi-tx: Add GXBB, GXL, GXM and G12A support
      dt-bindings: display: amlogic,meson-dw-hdmi: Add phys
      drm/meson: dw-hdmi: Drop manual HHI clock and memory PD setup
      drm/meson: dw-hdmi: Use the generic PHY framework for the HDMI TX PHY
      arm64: dts: amlogic: Add HDMI TX PHY node for G12
      arm64: dts: amlogic: Add HDMI TX PHY node for GXBB
      arm64: dts: amlogic: Add HDMI TX PHY node for GXL

 .../bindings/display/amlogic,meson-dw-hdmi.yaml    |   4 +
 ...-tx-phy.yaml => amlogic,meson-hdmi-tx-phy.yaml} |  17 +-
 .../soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml  |  55 ++-
 arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi  |   9 +
 arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi        |  10 +
 arch/arm64/boot/dts/amlogic/meson-gxl.dtsi         |  10 +
 drivers/gpu/drm/meson/Kconfig                      |   2 +
 drivers/gpu/drm/meson/meson_drv.c                  |  16 +-
 drivers/gpu/drm/meson/meson_dw_hdmi.c              | 223 +++++-------
 drivers/phy/amlogic/Kconfig                        |   9 +-
 drivers/phy/amlogic/Makefile                       |   2 +-
 drivers/phy/amlogic/phy-meson-hdmi-tx.c            | 391 +++++++++++++++++++++
 drivers/phy/amlogic/phy-meson8-hdmi-tx.c           | 160 ---------
 include/linux/phy/phy-meson-hdmi-tx.h              |  19 +
 14 files changed, 610 insertions(+), 317 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261115-meson-drm-create-hdmitx-phy-4ac40a654d09

Best regards,
--  
Ronald Claveau <linux-kernel-dev@aliel.fr>


