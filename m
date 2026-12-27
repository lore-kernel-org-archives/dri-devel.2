Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56732606A323
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 07:16:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RsN5IR3U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A9D6B10E30A;
	Sun, 27 Dec 2026 07:15:55 +0000 (UTC)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com
 [209.85.128.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1877D10E053
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 07:15:49 +0000 (UTC)
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bdd16d737bso37226675e9.3
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 23:15:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798355747; x=1798960547; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=WpQ0mCI74vkDbg4e6srI3VylkPhc5ggztI2CDHVoDmo=;
 b=RsN5IR3UWPdx2JMMCbr0wLQmSthMkkwZZTVm0CXZIDMB5NcEYgLpJobDefJ4OzZr5P
 3FByZgD8tcxbbQG/3B353vhoMIpcdG5WhVZZ+uuVt3O7msIKCephyTzrNeBfjEYz0Bge
 vBc0ER5J9jb6maoS+cRzySbwbT6tRuqSSPi16uxBNmSv15gqclANFvE/EM+k6eQFuP8j
 2s1xJ6N0CDrw1jMtKN5kXn1pFnR6bn4XkQ/iuiWWtqi23SC41qnBwxfbS3ob4ThJbBc3
 pztIjYd4FSlTrbHsBccxp9i8a/UshYZszgimg+2rVeOfIz8gchDLIkU8F2kMIH5jWHSg
 8LYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798355747; x=1798960547;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WpQ0mCI74vkDbg4e6srI3VylkPhc5ggztI2CDHVoDmo=;
 b=kUt7iKF0fjWA8g/YzmCwrUVVOyPMvwiTfiY0mY+IcaS40YGNjYNISVwTO/a7DhZKJG
 DFvC9jCuyItTTE2XjRv7TlWYc0/VqJXsHxYJp6Qk72os8i68sqY3vtOV+llf2BvCB9xe
 d0AhMrLKdvrc1dlUGmB62OQdXS1pwS7zQozHlIXY9DrtDYJ5Y+WUZmSLBuNd7eRbx42s
 H1EO0HUZHPESj7JH3H4TLKOnSBPFhjY7P40f7Vr5/J1zjrZOnvHwmksE9f9qoPmm5K67
 w/6CR17DpZvmW6fEDHwr2XcRh4VoIhM4MMTai4gcYTcGdMuhEO2eZCXH2B8Td90eNybx
 TFUQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFcSvycw2SllbIzWLx2ZBxJCWTV3HNti13K92UqnTgMg6zO41gbjRM9pF/Svi0HoQYbhupy6PIS7x4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGU7QUi23ZMYqWiaQr7Ff6FsOrasNnJcj1i/H0DcAAd2xgf9y2r
 WatEtPpgScN8gbGtu9pcJamx3eNecyBfrnsIzqX9aQvWl/HEvkB8KxDV
X-Gm-Gg: AZFdTZcdsC5nk+4ByhNz8JIbSC8AMEX060xRlkHpY3bERjqiUPX3F9i+fWrZ6F5DWaK
 YEazNoaiz0sitTEolnaPYgKmdXeYE2IGI0UUOqekrcnLfOSlVoUk4crD5MzcY/dfz5YNmnMdkOL
 2Rwejbj/WNrNS6neh+MQodktGCwmjWAj5gh5fj3FOXQbd/Xl8Cfbr9VyDON3U3qxLZZ29SOlkRC
 BZiTcd6eIxMNHdebmGhxeNRr+IBqjD+zaSNEert9QZXFFV/7fXY4stTNJDEVmCTDPf9nHC+YnXx
 VoTYl8k+I/sRFKEJGdmom2ZAT7sxb0lenoU+s5024PuICeY6VL5UkHOKr3UglhjDvGOuLhmU7qX
 I9rKfQibief09+oJ+jr0XnOWI7jhINq/t7Cx9O2NUYRr2vgS+tS6iO3XgJn1zbA6ynQY9tpIVaA
 gm5cadht8GkXYr+XFEGEvom3INRmgdRTcy0FiC4lNDZXZo9OhjQ0UkMECuhrSGmpBbweOVvJ/MZ
 rAuVoHl9DzgKOBes3ZXY4QbCpW6F4hE2RtVAxmTGMc2We6ZD/k92gPkEMPLhQaBlk2DqAaI7JvA
 3Ge75O/GbqtLoIsGfwKMWR+jUkCwBlFB1WuYpnwkPrGoc6Zd+STWPZYfjYhlx2YXuS1IOexWpy8
 3lt5andtbual4fNnHljqiPArh60wIunHEnsRheO5eg/oP
X-Received: by 2002:a05:600d:11:b0:4bd:8192:6e4c with SMTP id
 5b1f17b1804b1-4bdcf8976abmr207400475e9.13.1798355747208; 
 Sat, 26 Dec 2026 23:15:47 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu.
 [85.67.246.30]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdccbcc642sm346374725e9.0.2026.12.26.23.15.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 23:15:46 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Abdur Rofik <rofikcoga@gmail.com>
Subject: [PATCH v10 0/7] arm64: dts: qcom: add LG V60 ThinQ 5G (timelm) support
Date: Sun, 27 Dec 2026 08:15:37 +0100
Message-Id: <20261227071544.11513-1-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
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

This series adds initial mainline device tree and driver support for the
Qualcomm SM8250-based LG V60 ThinQ 5G (timelm / LM-V600) smartphone.

Hardware features supported in this stage:
- Base board devicetree (sm8250-lg-timelm.dts)
- PM8150, PM8150B, PM8150L, and PM8009 PMICs and regulators
- UFS 3.0 storage and MicroSD card slot
- GPIO keys (Volume Down, Assistant) and PON keys (Power, Volume Up)
- Simple framebuffer (continuous splash handed off from bootloader)
- Adreno 650 GPU with GMU and zap shader
- LG SW43103 1080x2460 DSI command mode AMOLED panel with DSC
- LG SW42902 I2C touchscreen controller
- PM8150B USB Type-C controller in dual-role mode with USB-PD and
  orientation switch
- QCA6390 Bluetooth HCI controller on UART6

Changes in v10:
- Mailing list / recipients:
  - Fix bounced DRM list address to dri-devel@lists.freedesktop.org and
    add missing subsystem maintainers from get_maintainer.pl.
- arm64: dts: qcom: sm8250 (patch 6/7, per Dmitry Baryshkov's review):
  - Drop usb-role-switch from sm8250-xiaomi-elish-common.dtsi so the
    property is actually moved to sm8250.dtsi rather than duplicated.
- drm/panel (lg,sw43103):
  - Track panel enabled state alongside prepared under ctx->lock; guard
    ->enable() on prepared, serialize ->enable()/->disable() with the
    backlight path, and gate backlight writes on prepared && enabled.
  - Drop the regulator_bulk_disable() retry in ->unprepare() and return
    its error code directly to avoid unbalanced disable warnings and
    enable_count leaks.
  - Switch from devm_backlight_device_register() to explicit
    backlight_device_register()/backlight_device_unregister() and clear
    ctx->base.backlight before mipi_dsi_detach() (and on attach failure).
  - Fix the active-low reset GPIO comment in sw43103_add().
- Input (lg,sw42902):
  - Return IRQ_NONE on I2C read failure in sw42902_irq() so a stuck
    active-low level interrupt can be detected by the IRQ core.
  - Allow COMPILE_TEST in Kconfig (depends on GPIOLIB || COMPILE_TEST).
- Base board DTS:
  - Fix touchscreen I2C address from 0x48 to 0x28 and switch reg_ts_vcl /
    reg_ts_vdd enable GPIOs from PM8150 8/9 to TLMM 67/68 to match the
    actual board wiring.
  - Set vreg_l17a_3p0 regulator-min-microvolt to 2496000 (8 mV grid,
    supports 2.5 V UFS 3.0).
  - Add mdp_vsync TE pinctrl state on TLMM GPIO66 and attach it to
    panel@0.
  - Rename fixed regulators to regulator-s6c-0p88 and regulator-vph-pwr
    and keep root child nodes sorted alphabetically.

Changes in v9:
- arm64: dts: qcom: sm8250 (new patch 6/7):
  - Move usb-role-switch into sm8250.dtsi (&usb_1_dwc3) per Konrad
    Dybcio's review, matching newer Qualcomm SoC dtsi files.
- Base board DTS (per Konrad Dybcio's v8 review and downstream audit):
  - Switch framebuffer to memory-region referencing cont_splash_mem,
    drop the unit address, and drop unused #address-cells/#size-cells/
    ranges from /chosen.
  - Reorder pinctrl-n ahead of pinctrl-names file-wide.
  - Keep a blank line before status and place status as the last
    property in every node file-wide.
  - Sort &tlmm pin state nodes by pin index (gpio20, gpio21, gpio39,
    gpio77, sdc2_*).
  - Drop &usb_1_dwc3 override (dr_mode = "otg" is the default and
    usb-role-switch is now inherited from sm8250.dtsi).
  - Fix gpio-reserved-ranges from <40 4>, <52 4> to <28 4>, <40 4> to
    match the board's TrustZone-locked GPIOs (downstream
    lge,access-denied-gpios = <1128..1131 1140..1143>, QUPv3 SE0 and
    SE14; the downstream DTS does not name the attached peripherals).
  - Drop bias-pull-up on wlan_en_state. The pinctrl state is applied
    before the PMU driver requests WLAN_EN as GPIOD_OUT_LOW, so the
    pull-up asserted the active-high enable before the QCA6390 supplies
    were on.
- drm/panel (lg,sw43103):
  - Serialize the panel lifecycle and the backlight DCS transfers with a
    mutex, so a sysfs brightness write cannot reach a powered-down or
    detaching DSI link, and sw43103_disable() cannot interleave with a
    brightness update.
  - Stop writing MIPI_DCS_WRITE_CONTROL_DISPLAY on every brightness
    change. The init sequence already programs the default color mode in
    that register, and the write cleared bit 7 of it.
  - Never fail ->unprepare() on a regulator error. drm_panel_unprepare()
    keeps panel->prepared set when the callback fails, which would turn
    every later prepare into a no-op; retry the disable once instead.
  - Request reset-gpios as GPIOD_OUT_HIGH. The line is GPIO_ACTIVE_LOW,
    so this holds the panel in reset until prepare() runs, matching what
    ->unprepare() enforces.
  - Add the missing GPIOLIB dependency to Kconfig.

Changes in v8:
- drm/panel (lg,sw43103):
  - Return 0 from ->disable(). drm_panel_disable() only clears
    panel->enabled when the callback succeeds, so a single transient DSI
    error could leave the panel marked enabled and turn every later
    drm_panel_enable() into a no-op.
  - Populate the DSC configuration before publishing the panel with
    drm_panel_add(), so a host that resolves the bridge without going
    through mipi_dsi_attach() cannot run sw43103_program() with a NULL
    dsi->dsc.
- Input (lg,sw42902):
  - Do not keep the i2c transfer count in a variable named 'error'.
    Use 'ret' for the count, return -EIO explicitly on a short transfer,
    and end on an explicit return 0.
- Base board DTS:
  - Describe the display clocks and the MDSS power domain for the
    simple-framebuffer node. Without them clk_disable_unused() gates the
    bootloader-programmed display clocks and the splash freezes once the
    unused clock cleanup runs.

Changes in v7:
- Rebase onto v7.4-rc6.
- Pick up Reviewed-by tags from Rob Herring on the two new bindings.
- Base board DTS, per Konrad Dybcio's review:
  - Type-C: use dual-role for both power and data, enable the PM8150B VBUS
    regulator, and switch the DWC3 controller to OTG with role switching so
    source mode is actually usable.
  - Touchscreen: move pinctrl-0 ahead of pinctrl-names, keep status last.
  - QCA6390 PMU: match the property order used by glymur-crd.dtsi.
  - Bluetooth and WLAN enable pinctrl states: drop output-low, the PMU
    driver drives those lines itself.

Changes in v6:
- Series structure & DTS:
  - Squash all board DTS additions (base board, panel, touchscreen,
    USB Type-C, Bluetooth) into a single commit per review feedback.
  - Reorder series so DT bindings and drivers precede the board DTS.
  - Sort root and &tlmm child nodes alphabetically in sm8250-lg-timelm.dts.
- Board binding (Documentation/devicetree/bindings/arm/qcom.yaml):
  - Collect Acked-by from Krzysztof Kozlowski.
- MAINTAINERS:
  - Drop the individual board entry for LG V60 ThinQ 5G (timelm).
  - Rename the touchscreen entry to LG SW42902 TOUCHSCREEN DRIVER and
    order entries alphabetically.
- Panel binding & driver (lg,sw43103):
  - Drop redundant literal block indicator '|' from description in
    lg,sw43103.yaml.
  - Clarify vendor as LG only: drop boe,sw43103 compatible and "LG / BOE"
    wording across binding, driver, and Kconfig.
- Touchscreen binding & driver (lg,sw42902):
  - Rename schema title, description, Kconfig text, input device name,
    and MODULE_DESCRIPTION from Silicon Works SW42902 to LG SW42902 for
    vendor consistency.
  - Drop redundant literal block indicator '|' from description in
    lg,sw42902.yaml.

Link: https://lore.kernel.org/r/20261227044623.20952-1-rofikcoga@gmail.com

Abdur Rofik (7):
  dt-bindings: arm: qcom: add LG V60 ThinQ 5G (timelm)
  dt-bindings: display: panel: add LG SW43103
  drm/panel: add LG SW43103 panel driver
  dt-bindings: input: touchscreen: add LG SW42902
  Input: touchscreen: add LG SW42902 support
  arm64: dts: qcom: sm8250: move usb-role-switch to usb_1_dwc3
  arm64: dts: qcom: add LG V60 ThinQ 5G (timelm) support

 .../devicetree/bindings/arm/qcom.yaml         |   1 +
 .../bindings/display/panel/lg,sw43103.yaml    |  67 ++
 .../input/touchscreen/lg,sw42902.yaml         |  72 ++
 MAINTAINERS                                   |  13 +
 arch/arm64/boot/dts/qcom/Makefile             |   1 +
 arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts | 859 ++++++++++++++++++
 .../dts/qcom/sm8250-xiaomi-elish-common.dtsi  |   1 -
 arch/arm64/boot/dts/qcom/sm8250.dtsi          |   1 +
 drivers/gpu/drm/panel/Kconfig                 |  14 +
 drivers/gpu/drm/panel/Makefile                |   1 +
 drivers/gpu/drm/panel/panel-lg-sw43103.c      | 658 ++++++++++++++
 drivers/input/touchscreen/Kconfig             |  13 +
 drivers/input/touchscreen/Makefile            |   1 +
 drivers/input/touchscreen/sw42902.c           | 366 ++++++++
 14 files changed, 2067 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
 create mode 100644 Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml
 create mode 100644 arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
 create mode 100644 drivers/gpu/drm/panel/panel-lg-sw43103.c
 create mode 100644 drivers/input/touchscreen/sw42902.c

-- 
2.39.5

