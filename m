Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A50B606A330
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:22:15 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E44CF10F4BF;
	Tue, 29 Dec 2026 10:22:13 +0000 (UTC)
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6DA3E10E6C4
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 08:51:12 +0000 (UTC)
Received: from droid17-sz (10.28.11.139) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 29 Dec
 2026 00:50:52 -0800
From: Cheng Li <cheng.li@amlogic.com>
To: <vkoul@kernel.org>, <neil.armstrong@linaro.org>, <mani@kernel.org>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <khilman@baylibre.com>, <jbrunet@baylibre.com>,
 <martin.blumenstingl@googlemail.com>, <maarten.lankhorst@linux.intel.com>,
 <mripard@kernel.org>, <tzimmermann@suse.de>, <airlied@gmail.com>,
 <simona@ffwll.ch>
CC: <linux-phy@lists.infradead.org>, <devicetree@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-amlogic@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <dri-devel@lists.freedesktop.org>
Subject: [PATCH v3 0/6] drm/meson: add CVBS DAC PHY support for Amlogic Meson
 SoCs
Date: Tue, 29 Dec 2026 08:50:33 +0000
Message-ID: <20261229-cvbs-community-v3-0-04e920cf14ea@amlogic.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261225-cvbs-community-2f2a4b89f5cf
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)
X-Mailman-Approved-At: Tue, 29 Dec 2026 10:20:10 +0000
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Amlogic Meson SoCs embed a CVBS DAC which converts the digital video
signal from the VPU into the analog composite video baseband signal.

This series models the CVBS DAC as a generic PHY:
patches 1/2 add the dt-bindings and the phy driver for the CVBS DAC,
covering Meson8, Meson8b, GXBB, GXL, GXM, G12A/G12B/SM1 and S4.
patch 3 adds the phy and phy-names properties to the meson-vpu
binding, and patch 4 switches the DRM CVBS encoder to the generic
PHY consumer API, moving all SoC-specific VDAC register handling
into the dedicated PHY driver.
patches 5/6 add the CVBS DAC nodes for the G12A and GXBB/GXL SoCs.

The PHY driver keeps backwards compatibility with old .dtbs through
a platform_device_id table, so boards with old device trees keep
working CVBS output.

Signed-off-by: Cheng Li <cheng.li@amlogic.com>
---
Changes in v3:
- dt-bindings: drop $nodename and the parent syscon compatible snippets
  from the description, use only SoC-specific compatible strings, keep a
  single example, and add #address-cells/#size-cells plus a video-dac
  node to the GX HHI sysctrl example. Constrain video-dac nodes with
  patternProperties and reject them on the AO/AXG sysctrl variants.
- phy: add the HAS_IOMEM dependency, use nvmem_cell_get()/nvmem_cell_put()
  for the trimming cell, fix the S4 ANACTRL description, drop the
  mod_devicetable.h include, and fix the driver struct alignment
  (review comments from Krzysztof Kozlowski and Uwe Kleine-König).
- drm/meson: add a PHY lookup plus consumer proxy device for old DTBs
  without a CVBS DAC node, do not register the CVBS connector when no
  PHY is available, track PHY power state, and select
  PHY_MESON_CVBS_DAC with a HAS_IOMEM dependency.
- arm64: dts: use single SoC-specific compatible strings for the GXBB,
  GXL and G12A CVBS DAC nodes.
- Link to v2: https://patch.msgid.link/20261228-cvbs-community-v2-0-aae2a041b48b@amlogic.com

Changes in v2:
- Fix the build error in the DRM CVBS encoder patch.
- dt-bindings: rename the CVBS DAC binding, fix the sysctrl compatible
  description and nvmem-cells maxItems, correct the S4 example
  indentation, and add video-dac and address/size cells to the GX HHI
  sysctrl binding.
- phy: select GENERIC_PHY, set reg_stride, clear the reserved bits on
  power-off, propagate regmap write errors, fall back to the default
  trimming value for invalid nvmem data, and document that S4 CTRL1
  bits 8..31 are left untouched.
- drm/meson: fix the PHY reference lifetime and clean up the DRM bridge
  on probe failure.
- arm64: dts: add address/size cells and two-cell reg entries for the
  G12A and GX CVBS DAC nodes, and drop the redundant U200 status
  override; update the commit messages accordingly.
- Link to v1: https://patch.msgid.link/20261225-cvbs-community-v1-0-d672929ce26f@amlogic.com

---
Cheng Li (3):
      drm/meson: cvbs: switch to PHY consumer API
      arm64: dts: amlogic: g12a: add CVBS DAC PHY support
      arm64: dts: amlogic: gx: add CVBS DAC PHY support

Martin Blumenstingl (3):
      dt-bindings: phy: Add bindings for the Amlogic Meson CVBS DAC
      phy: amlogic: Add a new driver for the CVBS DAC (CVBS PHY)
      dt-bindings: display: meson-vpu: Add the CVBS DAC properties

 .../bindings/display/amlogic,meson-vpu.yaml        |  11 +
 .../bindings/phy/amlogic,meson-cvbs-dac.yaml       |  65 +++
 .../soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml  |  29 ++
 arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi  |  10 +
 arch/arm64/boot/dts/amlogic/meson-gx.dtsi          |   9 +
 arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi        |   4 +
 arch/arm64/boot/dts/amlogic/meson-gxl.dtsi         |   4 +
 drivers/gpu/drm/meson/Kconfig                      |   2 +
 drivers/gpu/drm/meson/meson_encoder_cvbs.c         | 233 +++++++--
 drivers/gpu/drm/meson/meson_venc.c                 |  13 -
 drivers/phy/amlogic/Kconfig                        |  19 +
 drivers/phy/amlogic/Makefile                       |   1 +
 drivers/phy/amlogic/phy-meson-cvbs-dac.c           | 532 +++++++++++++++++++++
 13 files changed, 883 insertions(+), 49 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261225-cvbs-community-2f2a4b89f5cf

Best regards,
--  
Cheng Li <cheng.li@amlogic.com>
