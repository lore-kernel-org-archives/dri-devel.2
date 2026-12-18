Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE71606A69F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:25:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0nBP+vt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 49D73113860;
	Fri, 18 Dec 2026 16:25:40 +0000 (UTC)
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com
 [209.85.208.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B63CA113840
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 16:25:33 +0000 (UTC)
Received: by mail-lj1-f182.google.com with SMTP id
 38308e7fff4ca-3b0323f5ac2so7877211fa.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:25:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797611132; x=1798215932; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=HP/+Y4SYpAcDinRVie34uZdo5zoK1GXlojTMlKKTdiQ=;
 b=f0nBP+vtXujSRibhGcrh84qo6zrZT8/sulF+M5dOUcHHsTNBpvnguZ8a5WMcgyrZYH
 NMBFV/oh2FeBh6Sb4Uv9/H6Cw5qsXTU5VwoSZ2jflX1+xuWoVp1uezox71IV2dNv06D/
 NOE5FzxIouwTyaQwPDOxNEXATTCMidfucORubaz2w3Oy4K34eEx3PCLK8XqAg2x/Kuey
 S25W5RSpQ6WDKYYZgJ3coJ0S+KSLnuanfz6488Ea+cAyYMUXn2LO1GYv/uKePCsW49dz
 UWY1KLVJNS03lsdTO6HLsGGvjIEo3kIFqUoyN2Af2urZGt8tO2wXADfUYMOHPjjUSAfg
 2JxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797611132; x=1798215932;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HP/+Y4SYpAcDinRVie34uZdo5zoK1GXlojTMlKKTdiQ=;
 b=NufN4dQmQKCqOi5nWPlvoD2doMgK4Ku9EXPF6fVglXIV5mR3RUIvIhf2e2qSojcCZm
 RVhKtP88O0PyIu8i5iynLjTK2K6vEeC+tRo0L749UHfjBrLXokUcbqdrWg47TlqcoWao
 XigAv5HC4VyUNJWEVbK8uIn0Tf8rNKNWp+k+Wwen9d+5wLBLtXcx9ztM7U4+ypRToZ3V
 v8hhTed3+cq4EAdvCRswX/0DHuTqpMOXCQ4XGgbiRu7GnERzKSIKznZFWGOIAUoyzBII
 jcoSzoS7GPPlOtvQt/rCHmqpWPiSiiaWeqc6qNsH7ts8cd6Mhh0yuGYbacpHypTiZNbw
 i37Q==
X-Gm-Message-State: AB4q+uEvFyYW23JzUOEfXFS+d8tA3A0ptLznYJldnwVDWyvwipKdkgrU
 S4xxT/i/j6q6XIgeg2ot6A3m0YOyxmy5rFmvdiPmIoIyITZKsloqQp1r
X-Gm-Gg: AZFdTZd2fj3yrR4c/PkKg6nOLmNfcoRwzJfDUMMNVo0IkorQ8XFqdUfc9XMaYJuaPV/
 LB2syv8wdLEqWpZo8G47l0fAgT1Be3DcB9cl/KuC2iRQdmYZ2TzMGG8gcVL8hU/gu6jxavPlTTF
 jN6IKLYhVtW+r+/49sOP2G9eA6RKQTqY7CkwvxC8dDiDl8tVAoJTLgW1L/Kq/HXRtlznB3lF5xU
 Beu2i0X3ms3r0mpJtwyh2DFL4yCy9lmFLtMjB6QZO2MLHDp6+WdkOnpq/oZkC9UPx2pvTd0xq/B
 QYPKzEyVe1C74F9gRPfYlpfYQsecynKO379yvtqTGozjj8lZiq23rf7T06aSbpj9QQYboMSuLla
 HUHL+tu8baId3LNbPZIz4XPxM8FfBa9AIt82F3zG9pCdgyeg18KIa93AkdnnOs0O4pKx6Cl4pXL
 fZzSFQw5NT93gnwAwu/RjnAaVPKo1C7nBXXJwo/iiprWXL954bIeINsEs02zQIwzBrabHQsru9V
 4WGK85fubgnOdMkUmwejU+Z056E3nds5XKLruK/7YdnFI3F1MEOKdOFIvC8qtk1uZGGW7TZOCo6
 Z2IyY8ruZ3WnU95i92Mxj0oAwbspfr1+Hv0b5yCRns5q45b75WHPNuVbDHx6OaGq6/9RqnI26+L
 8DVKTQrmzjmguct1yq4cUTIdcyfsuk6w=
X-Received: by 2002:a05:651c:421c:b0:3b9:9d49:d77b with SMTP id
 38308e7fff4ca-3bddc876134mr1262551fa.2.1797611131280; 
 Fri, 18 Dec 2026 08:25:31 -0800 (PST)
Received: from xeon ([188.163.112.69]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3bb82c1183bsm12371331fa.24.2026.12.18.08.25.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:25:28 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Mikko Perttunen <mperttunen@nvidia.com>,
 Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v12 00/13] drm/tegra: Add support for Tegra20/Tegra30 8-bit
 CPU interface
Date: Fri, 18 Dec 2026 18:24:54 +0200
Message-ID: <20261218162507.144870-1-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The display controller in Tegra20/30 SoCs features an 8-bit SPI interface
that closely resembles the MIPI DBI Type B protocol and is referred to as
'8-bit CPU'.

Add MIPI DBI bus support along with 2 DBI Type B panels used in
LG Optimus 2X which work with the 8-bit CPU interface.

Convert rgb, dsi, hdmi and sor to use atomic versions of
drm_encoder_helper_funcs needed for bridge state requesting.
Refactor and expand DC header. Add DC parametrization options
needed for fine tuning by bridges. Make panel parsing by
tegra_output_probe() optional and document optional DSI port. 
Add 8-bit CPU interface in form of a bridge linking to RGB port.

---
Changes in v2:
- convert enums in the dc header into definitions list
- add check in RGB if bridge_state is not NULL, if yes, use default flags
- inverted FLAG_PIXDATA_SAMPLE flag setup logic since default value is set to
  be on NEGEDGE while v1 set default to be on POSEDGE
- 8bit-cpu schema renamed to dbi, removed compaible and set as DC child
- expanded list of required properties
- 8bit-cpu bridge remodelled into dbi interface as DC child
- improve gpio handling
- rework attach to get drvdata from parent
- add panel supplies description
- split panel driver into per-panel drivers
- get DBI interface from the patent directly

I have deliberately left GPIO parsing from device tree since it seems to
be the most convenient and mainstream method of working with GPIOs.

Changes in v3:
- rgb: fix default bus_flags to match original behavior
- dbi-schema: remove compatible from required props
  remove dc@54200000 wrapper from example
  restrict dbi nodes for tegra20/tegra30 only
- dbi: remove unused idx from tegra_dbi_priv
  wrap dbi registration in dc with devm_add_action_or_reset()
  separate dbi into separate object
  export tegra_dc_commit() and trace_dc_readl()/dc_readl()

Changes in v4:
- reorder patches to avoid errors on checking dbi schema
- dbi schema renamed to nvidia,tegra20-dbi for consistency
- fix DC_DISP_V_PULSE0_POSITION_* > DC_DISP_V_PULSE1_POSITION_*
- add MODULE_ALIAS
- swap width and height in panels
- dropped use of init-sequence and gpios
- dbi driver reworked to use only DC to operate pins

Changes in v5:
- added commit modelling DBI bus (suggested by Mikko Perttunen)
- hitachi and lg panels converted to mipi_dbi_driver
- dc header refactored and completed
- added commit documenting DSI controller port
- added commit which converts drm_encoder_helper_funcs to use atomic
  enable/disable
- added commit which makes panel parsing in tegra_output_probe() optional
- dbi command/data converted to enum
- dc com pins are now backed up into drivers private structure
- magic numbers replaced with pin defines
- dropped tegra_dc_readl() from tegra_dbi_pin_set
- tegra_dbi_pin_set() accepts boolean third argument
- tegra_dbi_write() second argument converted to use tegra_dbi_dc_signal enum
- used field_get() to extract pin value
- extended comment regarding init sequence
- nvidia,index > generic reg property
- adjusted tegra_dbi_atomic_enable() to properly handle shadowed registers
- switched to use of_drm_get_bridge_by_endpoint() since panels are auto-wrapped
  into bridge now
- added support for mipi_dbi_host_ops
- added resource managed helper to register DBI device and provided to DC via
  header
- dbi.o built with all other tegra drm files

Changes in v6:
- improved descriptions of new framework
- mipi dbi bus commit authorship was changed with Mikko's permission
- panel commits swapped with mipi dbi panel conversion commits
- fixed tegra_output_probe() for hdmi
- added CONFIG_DRM_MIPI_DBI select into CONFIG_DRM_TEGRA
- devm_drm_bridge_add() moved into bridge probe to avoid possible issues with
  deferred panel probing
- setting LDC pin to V Pulse 1 moved before GPIO pin reconfiguration
- DC_CMD_STATE_ACCESS is set to read and write in tegra_dbi_atomic_disable()
- platform_driver_register() does not error out if driver is registered

Changes in v7:
- reduce changes in the panels when converting to mipi dbi
- dropped of_node_get() in devm_mipi_dbi_device_register
- remove enable()/disable() operations and add prep prev bridge flag
- drop add DC header changes, add only strictly needed by the dbi
- dropped tegra_dbi_iface and reg_entry enums
- dropped reg from struct tegra_dbi_priv, com_pin_backup converted to u32
- interface dropped from struct tegra_dbi_interface and init call added
- BIT macro converted to PIN_UNMASK in the tegra_dbi_pin_set()
- init functions and tegra_dbi_interface structure moved before probe
- tegra_dbi_atomic_enable() split into pre_enable() and enable() phases
  to squeeze interface into existing framework
- DC_CMD_STATE_ACCESS and setting active true moved into init functions
- reg reading moved before bridge allocation
- reg renamed to nvidia,interface

Changes in v8:
- return of_node_get() in devm_mipi_dbi_device_register
- add mipi_dbi_write_buffer_multi() and mipi_dbi_write_seq_multi()
- remove return doc from void function
- replace disable() removal in panel with mipi_dbi_write_seq_multi() conversion
- removed of_node_get() in tegra_dc_dbi_probe() for dbi node
- switch to drm_bridge_clear_and_put() in tegra_dbi_host_detach()
- add check if DC is idle before reconfiguring pins
- restored original tegra_dbi_atomic_disable() operation from v5

Changes in v9:
- store dbi node pointed in the driver's private structure
- add tegra_dbi_stop_dc() helper
- clarify "Set LDC pin to V Pulse 1" comment
- add check for next_bridge != NULL in enable and disable 
- add probe, remove and shutdown directly into mipi_dbi_device_pm_ops
- removed match and uevent wrappers
- fixed function documentation
- switched to imroved PIN macros (suggested by Mikko Perttunen)
- switched encoder->crtc into conn_state->crtc
- switched struct tegra_dbi_pin to plain u32
- added unified tegra_dbi_init_interface()
- added and documented nvidia,contiguous-rgb-pins property

Changes in v10:
- added driver check into mipi_dbi_bus_shutdown()
- switched to PIN_VALUE_BIT and PIN_UNMASK_BIT macros
- fixed drm helpers in encoder_disable calls of dsi, hdmi and sor
- DISP_ALIGNMENT configuration moved into DBI bridge
- added bus flag checks into rgb atomic_check()
- in dbi base_color_size and disp_data_alignment are determined in
  the attach callback based on bus_width
- dropped nvidia,contiguous-rgb-pins property

Changes in v11:
- tegra_dsi_get_state() dropped, tegra_dsi_state is passed directly to
  tegra_dsi_configure() with co-responding adjustments
- fixed mixing of clock and data polarity
- tegra_dc_stop() and tegra_dc_wait_idle() add to dc.h
- tegra_dbi_stop_dc() dropped
- disp_data_alignment hardcoded to LSB for DBI
- move BASE_COLOR configuration into RGB
- documented port property of RGB

Changes in v12:
- drm_mipi_dbi_bus separated into its own Kconfig
- improved documentation and commit descriptions
- fixed mipi_dbi_write_buffer_multi() export
- fixed mipi_dbi_write_buffer_multi() error logging
- fixed possible panel->enable = false skipping
- fixed function count of DC_COM_PIN_OUTPUT_SELECT() registers
- dropped media-bus-format header from rgb
- added timings->input_bus_flags fallback for bus_flags
- set TEGRA_DEFAULT_BUS_WIDTH to 18
- placed base_color_size parsing before tegra_output_probe()
- switched cs and rw pins sequence in tegra_dbi_write()
- removed bridge->type overwriting
- added fix to avoid glitching active-low cs_pin and rw_pin
  in tegra_dbi_init_interface()
- tegra_dc_commit() set at the end of tegra_dbi_atomic_enable()
- removed tegra_dbi_mode_valid() since there is no documentation
  on actual limits
- switched to -ENODEV return in tegra_dbi_probe() if dbi or
  panel are not configured. DC does not treat -ENODEV as error
  failing DC init and probe.
---

Svyatoslav Ryhel (13):
  drm: Add MIPI DBI bus support for MIPI DBI Type A and B
  drm/panel: panel-hitachi-tx10d07vm0baa: Convert to use MIPI DBI bus
  drm/panel: panel-hitachi-tx10d07vm0baa: Convert to
    mipi_dbi_write_seq_multi()
  drm/panel: panel-lg-lh400wv3: Convert to use MIPI DBI bus
  drm/panel: panel-lg-lh400wv3: Convert to mipi_dbi_write_seq_multi()
  drm/tegra: dc: Add elements required by Tegra MIPI DBI
  dt-bindings: display: tegra: Document Tegra20 DSI port
  dt-bindings: display: tegra: Document Tegra20 RGB port
  drm/tegra: output: Make panel parsing configurable
  drm/tegra: Convert to use atomic versions of drm_encoder_helper_funcs
  drm/tegra: rgb: Parameterize configuration based on bus flags and bus
    width
  dt-bindings: display: tegra: Document 8-bit CPU parallel interface
  drm/tegra: Add support for 8-bit CPU interface

 .../display/tegra/nvidia,tegra20-dbi.yaml     |  97 ++++
 .../display/tegra/nvidia,tegra20-dc.yaml      |  29 +
 .../display/tegra/nvidia,tegra20-dsi.yaml     |   6 +
 drivers/gpu/drm/Kconfig                       |   7 +
 drivers/gpu/drm/Makefile                      |   1 +
 drivers/gpu/drm/drm_mipi_dbi_bus.c            | 272 ++++++++++
 drivers/gpu/drm/panel/Kconfig                 |   4 +-
 .../drm/panel/panel-hitachi-tx10d07vm0baa.c   | 239 ++++-----
 drivers/gpu/drm/panel/panel-lg-lh400wv3.c     | 119 ++---
 drivers/gpu/drm/tegra/Kconfig                 |   2 +
 drivers/gpu/drm/tegra/Makefile                |   1 +
 drivers/gpu/drm/tegra/dbi.c                   | 500 ++++++++++++++++++
 drivers/gpu/drm/tegra/dc.c                    |   8 +-
 drivers/gpu/drm/tegra/dc.h                    | 131 ++++-
 drivers/gpu/drm/tegra/drm.h                   |   2 +-
 drivers/gpu/drm/tegra/dsi.c                   |  54 +-
 drivers/gpu/drm/tegra/hdmi.c                  |  33 +-
 drivers/gpu/drm/tegra/output.c                |  52 +-
 drivers/gpu/drm/tegra/rgb.c                   |  96 +++-
 drivers/gpu/drm/tegra/sor.c                   |  64 ++-
 include/drm/drm_mipi_dbi_bus.h                | 150 ++++++
 21 files changed, 1575 insertions(+), 292 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml
 create mode 100644 drivers/gpu/drm/drm_mipi_dbi_bus.c
 create mode 100644 drivers/gpu/drm/tegra/dbi.c
 create mode 100644 include/drm/drm_mipi_dbi_bus.h

-- 
2.53.0

