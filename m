Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F0DB606A338
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:33:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=S/vQUDwe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 636CE10F262;
	Fri, 25 Dec 2026 09:33:30 +0000 (UTC)
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E391110E231
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 01:44:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1798163087; bh=D5fF4NkpqOTCrF8gC7K7SCGPBGPXe2tX1txGcNiAy2Y=;
 h=From:To:Cc:Subject:Date;
 b=S/vQUDwe5dlCL0aI3g2pyIPd63QtzbWtVU6c2tDKaXcVQUxkkL+AGMNtCqkO+PQJK
 673aGUL+qxbT/0Kb2EHhoHxZkJjxhLLezKApeyzaIHd8XusznIHJPBo0/+T4NDXE4+
 4qiXE6odhRgq51avIwvQGC38gUMHAK2ThyEAfr/Y=
Received: from DESKTOP-LIN ([240e:3ba:30cf:c1b0:f82e:11f1:afff:47eb])
 by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
 id B2BA0C8B; Fri, 25 Dec 2026 09:44:43 +0800
X-QQ-mid: xmsmtpt1798163083tfqlsk8jz
Message-ID: <tencent_DE2C9B9ED1DA7F3C68F4DDDFD630CCCAD909@qq.com>
X-QQ-XMAILINFO: N4UdDbI9DICHkm1dn6L54/mEo8Ymlc5f8j3qeZQMZswX42SUX8P3wVjVb77I4c
 Twe7yD7MfqU5csOhEvlaEZIr10sxViI3xp+EEiFIJTg2XnTHLUitprU7D3yR7pd/HZIO9Hhe8cjJ
 YK2oNHiWlhhyoubxyLddIntpOkEX6+FroCZ8Wai/XFRN9XJLfzvLt85VBqoplP4id/trPObF8SWU
 e5IuJHAzoixL75XNxI0t/c+hCu41Anw4VTBTL7Jt8XXEt7RcGH9iOzykXWVe0byU40eoLM57tksO
 Cy1PqR+fP4OZZB15JeRJQEe8cmFuAkBvGKjDSiJW5CvrhnkLPiNVxwP6NVogwhWx58LjBDJ0otHo
 BWZnXOCC/qzUj2XHtOJfCo+lOfzQA0K50VEgnvs4rJX8670ctDrxGlfgv6s2fwwSTRugsv86nXvQ
 aoLXBm+MBbcDpI17JaSwHAcOPsv5iAALgNBQ05SItTnr29Dtc17HWyQzeXoyv/UVVdbNNVqfy+Af
 KzXlDmTDrb95geJFtqb4Q+utlrX53zyH4eeV7RV9gVNidd4MPwVp+mRDEiTwUVyQ60ugUmPhhA8y
 4Vk+zFCekIi7pyHh7IzSQStkJOhNB4GafvGfFidWfokFuajoqMcza1VNhqD78MBDiVkPm1hXz1Nm
 /49PAL3b+Ktl5Vj9F87xxlNRS4fhtk70BYH7P7HqDkM5sFy+A4J+3mEV1X3deS3bxv4tEok6eCrl
 sdxBpsFsPsi7i80m8q2AMzbKuMJql3Fw3gkSlPhVswAQc9ez+TkXFLVVu0yBbeB+m1KqpYww+swn
 3nJphHctae0c5eN9zjJIX8M1hFOEcpFQsNpzisl0su16bRFu0AEToAt2b8tAd6kREBqavgAKqF51
 ppPSbfEsk9fOR/i8XgYNebC6eHKhaRfAwLbFxLfXUmeoeGNti0OxVEUbBCxpgueyCelmnTl0N5dv
 kitcDP9RG2rT8/nfA3hV0yZ/NLfN3SDihG8rp3/lrCa4qxMrvDM4Y0GgTlKW5L5az75pXwieU44I
 IQGZuv9apUmC5JccLHbikGjCZBsJND96qm7FDbtAA5WeR/tdF0ft0WfUN4oycWntKfeiI+uIZxWJ
 74rIuV286kWGmM4lp7CDHkNjT4ruMtn7YEy6aQPlE3aX5M9sVL+Cq//tFifYZCQVjNqZzCN62hQa
 HKwWaUqokjZsSrj/VdO1HTmPSs5OEgdNC426EHv+tydhURbQ==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Zhentao Lin <173039613@qq.com>
To: neil.armstrong@linaro.org, jesszhan0024@gmail.com, linusw@kernel.org,
 brgl@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch
Cc: dmitry.baryshkov@oss.qualcomm.com, 895761900@qq.com,
 dave.stevenson@raspberrypi.com, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-gpio@vger.kernel.org,
 linux-kernel@vger.kernel.org, 173039613@qq.com
Subject: [PATCH v2 0/6] Add support for the Freenove FNK0118C DSI panel
Date: Fri, 25 Dec 2026 09:44:39 +0800
X-OQ-MSGID: <20261225014440.2038-1-173039613@qq.com>
X-Mailer: git-send-email 2.56.1.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:33:16 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Freenove FNK0118C is a 7-inch 1024x600 MIPI-DSI touch panel based on
the EK79007 controller. An on-board MCU drives the panel supplies, reset
and backlight, and implements the same register map as the Waveshare DSI
TOUCH GPIO controller.

Patches 1-4 add the vendor prefix and support for the MCU in
gpio-waveshare-dsi. Patches 5-6 add the panel binding and driver; they
depend on patch 1 for the vendor prefix.

panel-lxd-m9189a also drives an EK79007 panel. This panel has its own
driver because it uses two data lanes instead of four, has separate vdd
and avdd supplies, has no standby GPIO, and is not sent the display on
command.

Changes in v2:
- Expand the vendor prefix commit message to name Freenove and
  https://www.freenove.com.
- Rename the MCU compatible from freenove,panel-mcu to freenove,fnk0118c.
- Add an I2C ID table and use i2c_get_match_data(), so devices created
  without firmware description still probe.
- Mark all registers of the Freenove MCU as unreadable, so that regmap
  debugfs does not issue repeated-start reads.
- Use drm_connector_helper_get_modes_fixed() and report orientation only
  through .get_orientation.
- Use mipi_dsi_msleep() after sleep-in.
- Add GPIOLIB and DRM_KMS_HELPER to the panel Kconfig dependencies.
- Use devm_drm_panel_add() and devm_mipi_dsi_attach().
- Add Co-developed-by for SuhaylZhao on the panel binding and driver.
- Collect the Reviewed-by tag on the panel binding.

v1: https://lore.kernel.org/all/tencent_3C94F3588A3C2BB563790CEA93BC85631C0A@qq.com/

Testing: the same driver code was tested on a Raspberry Pi 5 running the
Raspberry Pi OS kernel 6.18.65+rpt-rpi-2712, with the modules built out of
tree: cold boot, reboot, power-off/power-on, display off/on, backlight,
touch and panel rotation. After the compatible rename to
freenove,fnk0118c, display and touch were checked again on the same
setup. The series has not been run on a mainline kernel.

On gpio/for-next (7744d7b5c), both drivers build with W=1 without
warnings, and dt_binding_check passes for the changed bindings.

AI assistance disclosure
(Documentation/process/generated-content.rst)

An AI coding assistant (Cursor agent) was used interactively to rework our
downstream driver after review on
https://github.com/raspberrypi/linux/pull/7870 (now continued in
https://github.com/raspberrypi/linux/pull/7900) and to prepare this series.
It drafted the Freenove match data and shutdown handler in
gpio-waveshare-dsi, rewrote the panel driver around the current DRM panel
helpers, drafted the DT binding changes and commit messages, and ported the
patches to this base. The display mode, init table and power sequencing
come from our earlier driver. As raised in review, the sleep-out delay was
reduced to 5 ms and display on was removed; display off was removed with
it. The hardware facts come from our schematic and MCU firmware. I have
reviewed and tested the changes and take responsibility for them.

SuhaylZhao (1):
  dt-bindings: Add freenove vendor prefix

Zhentao Lin (5):
  dt-bindings: gpio: waveshare,dsi-touch-gpio: Add Freenove panel MCU
  gpio: waveshare-dsi: Add support for the Freenove panel MCU
  gpio: waveshare-dsi: Power off the Freenove panel on shutdown
  dt-bindings: display: panel: Add Freenove EK79007 panel
  drm/panel: Add Freenove EK79007 panel driver

 .../panel/freenove,ek79007-7inch-c.yaml       |  70 ++++++
 .../gpio/waveshare,dsi-touch-gpio.yaml        |   9 +-
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 MAINTAINERS                                   |   6 +
 drivers/gpio/Kconfig                          |   4 +-
 drivers/gpio/gpio-waveshare-dsi.c             | 147 ++++++++++--
 drivers/gpu/drm/panel/Kconfig                 |  12 +
 drivers/gpu/drm/panel/Makefile                |   1 +
 .../gpu/drm/panel/panel-freenove-ek79007.c    | 217 ++++++++++++++++++
 9 files changed, 440 insertions(+), 28 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/display/panel/freenove,ek79007-7inch-c.yaml
 create mode 100644 drivers/gpu/drm/panel/panel-freenove-ek79007.c


base-commit: 7744d7b5ca3e2db8d51101af766cf5dcffb75028
-- 
2.56.1.windows.1

