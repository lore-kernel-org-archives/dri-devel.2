Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56BF9606A6B5
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 16:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=fFHahtd5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B5F6310E5BB;
	Wed,  2 Dec 2026 16:28:19 +0000 (UTC)
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com
 [210.118.77.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE34E1122A1
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 16:28:12 +0000 (UTC)
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
 by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id
 20261202162810euoutp0164923752619439bb2a00effb8ada5eae~tfKjRE8i50985009850euoutp01D;
 Wed,  2 Dec 2026 16:28:10 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com
 20261202162810euoutp0164923752619439bb2a00effb8ada5eae~tfKjRE8i50985009850euoutp01D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
 s=mail20170921; t=1796228890;
 bh=hrK/p8z3yX8P1svwyooPoLQIfxCPXNOqDOgFkjL4wSk=;
 h=From:Subject:Date:To:Cc:References:From;
 b=fFHahtd5+NFj46icU8n/kMVNBuoUuOE0F3Pqgv0qq4BSdApY4LHLyj/+IfxISCOO4
 sqOuiwesyZnjd3W+FkZILL5cJl8TSPCfa9JQNzwsK8AEAwQxu2xlF1tPAwOFM/4E9e
 Z7FXKNaINHZu/TpaeP+016L8qUeZOCFeM5haR4I0=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
 eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
 20261202162810eucas1p23142a6a51bbc7676667bdc7641d47d59~tfKi02PNr2380423804eucas1p2I;
 Wed,  2 Dec 2026 16:28:10 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
 [106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
 20261202162808eusmtip27487fe65c63d05be7e4668820dc09101~tfKg8AnhW1198611986eusmtip2p;
 Wed,  2 Dec 2026 16:28:08 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Subject: [PATCH v9 00/16] drm: starfive: jh7110: Enable display subsystem
Date: Wed, 02 Dec 2026 17:27:58 +0100
Message-Id: <20261202-jh7110-clean-send-v9-0-6e546abf0ee8@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAA9HEGsC/4XSS27cMAwG4KsYWkeFRL0or3qPogs9qFhBxk7si
 dHBIHevJikSNzaQJSXwI0j8V7bQXGlhfXdlM611qdPYCn/XsTSE8Z54za1mIMBIoSR/GJyUgqd
 HCiNfaMzcZQANUqIAy1rf00yl/nkzf/1u9VCX8zRf3kascHu9aVYg4IG2AhdcKWlRJIw+y59LO
 C0v4/2PNJ3YzVvVp+GFPjJUM4JIPppYtHf0n3HXfdurURcfyIGTZj9fb+ZLc2ToZhRBumRbICX
 cG2ZjgD8yTDMQos5IKtnk9ob9MKQ4NmwznPHGa9IqpLI33KchhT0yXDMsFkfBe6ly3Bu4MeDwp
 tiMTB6sMjmj+bLL63toZnp+afk7vyeHxbAQb/+neu47Y0uKQSvMxWSbRImRYpvibhc2peiYwSc
 QbJvbvvt3m4+c1XGc+JBPlT8NF46KTCrBakWqb1sc9Epwm6acE58KH6dM3LqQfEAsZGK/yrbF6
 1/sugL3TQMAAA==
X-Change-ID: 20251031-jh7110-clean-send-7d2242118026
To: Neil Armstrong <neil.armstrong@linaro.org>,  Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,  Robert Foss
 <rfoss@kernel.org>,  Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>,  Luca Ceresoli
 <luca.ceresoli@bootlin.com>,  Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>,  Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,  Philipp Zabel
 <p.zabel@pengutronix.de>,  Emil Renner Berthing <kernel@esmil.dk>,  Hal Feng
 <hal.feng@starfivetech.com>, Heiko Stuebner <heiko@sntech.de>,  Paul
 Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,  Albert Ou
 <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,  Dominique
 Belhachemi <db@domibel.de>, Andy Yan <andyshrk@163.com>,  David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,  Yakir Yang
 <kuankuan.y@gmail.com>, Dmitry Baryshkov <lumag@kernel.org>,  Michal
 Wilczynski <m.wilczynski@samsung.com>,  Conor Dooley <conor@kernel.org>,
 William Qiu <william.qiu@starfivetech.com>,  Xingyu Wu
 <xingyu.wu@starfivetech.com>, Sandy Huang <hjc@rock-chips.com>,  Manivannan
 Sadhasivam <mani@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-riscv@lists.infradead.org,  Marek
 Szyprowski <m.szyprowski@samsung.com>,  Maud Spierings
 <maud_spierings@murena.io>,  Graham Markall <hello@big-grey.co.uk>,  Icenowy
 Zheng <zhengxingda@iscas.ac.cn>,  Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Joshua Peisach <jpeisach@ubuntu.com>,  =?utf-8?q?Uwe_Kleine-K=C3=B6nig?=
 <u.kleine-koenig@baylibre.com>,  Cristian Ciocaltea
 <cristian.ciocaltea@collabora.com>,  Conor Dooley
 <conor.dooley@microchip.com>,  Krzysztof Kozlowski
 <krzysztof.kozlowski@oss.qualcomm.com>,  Byron Stanoszek
 <gandalf@winds.org>, Owen O'Hehir <oo.hehir@gmail.com>
X-Mailer: b4 0.15-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=21375;
 i=m.wilczynski@samsung.com; h=from:subject:message-id;
 bh=pUwfr/oU8n0hA0Gyzq4BQbjC0iwqpoTL5jZ1wPLEQKA=;
 b=owGbwMvMwCGWumv6zndzRCIZT6slMWQLuIt9Z1x81/yyqNSupTqvsi72M0217/uypevVIZ39N
 n8XLf61saOUhUGMg0FWTJHl7MZoI8l/DE/Ljz/+BTOHlQlkCAMXpwBMZMtlRobD4b4LV3zSSVhQ
 Feun/dhkgszvh9dVD4tzs/js19ewSlRl+F91RdRk5v2lzzf5qm//ZdkeFSu8euUvpbzW23aWicG
 qjYwA
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
 fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261202162810eucas1p23142a6a51bbc7676667bdc7641d47d59
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202162810eucas1p23142a6a51bbc7676667bdc7641d47d59
X-EPHeader: CA
X-CMS-RootMailID: 20261202162810eucas1p23142a6a51bbc7676667bdc7641d47d59
References: <CGME20261202162810eucas1p23142a6a51bbc7676667bdc7641d47d59@eucas1p2.samsung.com>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series enables the display subsystem on the StarFive JH7110.

Merging: everything except the DT patch goes through drm-misc:

  drm-misc                     1-14, 16
    drivers/gpu/drm/bridge/, include/drm/bridge/, the display bindings,
    and, as Conor asked, the StarFive SoC drivers and bindings (patches
    2-4, 12 and 13, which carry his Acked-by), since the display
    bindings and drivers belong together.

  Conor's tree                 15
    The DT patch is included for review and testing only. As Conor
    asked, I will resend it to him on its own once the rest is applied.

The dc8200 compatible from v7 is already in drm-misc-next, so this
series is based on drm-misc-next.

This series depends on the PHY series for linux-phy, "phy: Add the
StarFive JH7110 Innosilicon HDMI PHY" [1], now at v8: the
jh7110-hdmi-subsystem binding (patch 2) and the vout-subsystem example
(patch 4) reference the PHY binding, so they need it to pass
dt_binding_check, and the DT needs the PHY driver at runtime. There is
no build dependency.

It is also based on "drm/bridge: inno-hdmi: Fix sync polarity, hotplug
and DDC adapter" [2], which carries the two inno-hdmi fixes that were
patches 1 and 2 up to v8, plus a third one. Patch 6 does not apply
without them, so they need to go into drm-misc-next first.

[1] https://lore.kernel.org/all/20261124-jh7110-inno-hdmi-phy-v8-0-5e3008122cba@samsung.com/
[2] https://lore.kernel.org/all/20261127-inno-hdmi-ddc-of-node-v1-0-465622e1b7ad@samsung.com/

There are no out-of-tree dependencies: the dc8200 driver, the th1520
reset controller and the inno-hdmi bridge that the RFC listed as
prerequisites are all upstream now.

The clk patch that was 14/20 in v4 went in through the clk tree and is
in v7.4-rc1 (af384d6e0573). The DT patch needs it at runtime for the
pixel MUXes to follow the PHY.

The dom_vout block holds the display controller (dc8200), the clock
generator (voutcrg) and the HDMI IP, all inside PD_VOUT. The HDMI IP is
a single register block containing both the controller and the PHY,
which are described as separate children because they have separate
resources:

  - the PHY takes only the 24 MHz reference clock, and provides the
    pixel clock that voutcrg routes on to the dc8200 pixel MUXes, and
    the phy the controller uses
  - the controller takes pclk/mclk/bclk from voutcrg

It is the same Innosilicon PHY that the RK3328 describes as its own
hdmiphy node; here it shares a register window with the controller.

The parent maps the register block and owns the regmap its two children
share. Everything in the region sits behind one NoC port whose clock and
reset gate access to it, inside PD_VOUT, so the vout subsystem node from
the RFC is back and owns those for as long as any child exists.

Patch 8 adds a .mode_valid platform op to inno-hdmi.
inno_hdmi_bridge_mode_valid() checks the pixel clock against
hdmi->refclk, but that clock only exists where a "ref" clock is
described. The JH7110 gets its pixel clock from the PHY, so refclk is
NULL and the check was skipped: unsupported modes were advertised, the
modeset then "succeeded" because the atomic enable path cannot fail, and
the display stayed blank.

Patch 9 makes the inno-hdmi PHY configuration table optional. The
JH7110 drives its PHY through a separate driver, so the table only ever
existed to get past a probe time check, and the pre-emphasis and
drive-strength writes it fed belong to the integrated PHY the JH7110
does not have.

Patch 11 makes the HDMI version inno-hdmi advertises selectable. Since
v7.4-rc1 it advertises HDMI 1.2 for every integration, which caps the
TMDS character rate at 165 MHz. That fits Rockchip, but on the JH7110,
which supports HDMI 1.4b, it hid all eight 3840x2160 and 4096x2160
modes. Rockchip keeps HDMI 1.2.

Patches 5-11 change the inno-hdmi bridge, which the Rockchip
RK3036 and RK3128 use as well. Patch 6 moves its register access to a
regmap, Rockchip included. I have no Rockchip hardware, so on Rockchip
they are build tested only (arm and riscv). A Tested-by would help.

Testing
=======

Tested on a VisionFive 2 v1.3B using modetest, with the PHY series
applied.

All 42 modes the sink advertises work, with nothing in dmesg. Pixel
clocks run from 25.175 MHz (640x480@59.94) up to 297 MHz
(4096x2160@30), including 3840x2160 and the full 1920x1080 and 1280x720
rate families.

The four modes the RFC reported as broken work now too: 2560x1440@59.95,
2048x1080@60.00, 2048x1080@24.00 and 720x400@70.08.

Before patch 8, four of the advertised modes failed: 1680x1050@59.95
(146.250 MHz), 1400x1050@59.98 (121.750), 1152x864@59.97 (81.768) and
1280x768@60.35 (80.140). Those pixel clocks are not in the PHY pre-PLL
table, so clk_set_rate() returned -EINVAL and the screen stayed black
while userspace saw a successful modeset. They are rejected in
.mode_valid now; the other refresh rates of those resolutions still work.

The mux the HDMI controller programs in dom_vout_syscon has a DP and a
DPI branch, and the DT wires the DPI one, so the DP branch was checked
separately by moving the input endpoint to the DC8200's DP output on a
throwaway branch. SYSCFG_4 reads 0x4c0b0000 instead of 0x0c0b0000, the
output is identical to the DPI path and all 42 modes set. Sweeping
VOUT_HDMI_DP_YUV_MODE over its four values with a mode held shows only
RGB giving a correct picture, as documented.

Every commit builds for riscv, and the Rockchip inno-hdmi glue also for
arm.

Notes
=====

The JH7110 has no central MAINTAINERS entry and maintainership is
fragmented, so patch 16 adds one for the display subsystem and I am
happy to help maintain it. The PHY series adds its own entry for the
JH7110 HDMI PHY.

checkpatch warns "does MAINTAINERS need updating?" on the patches adding
files, because that entry comes in patch 16.

Thanks to Icenowy Zheng for the dc8200 driver and for explaining how the
SoC and the display pipeline fit together.

Thanks also to Dominique Belhachemi, who got rid of the vout-subsystem
wrapper and helped with the testing, to Maud Spierings for testing on a
Framework 13 panel, to Byron Stanoszek and Owen O'Hehir for testing, and
to Graham Markall for testing the JH7110 display patches independently
and writing up the results:
https://big-grey.co.uk/2026/01/26/testing-starfive-jh7110-display-controller-patches/

Link to v1: https://lore.kernel.org/all/20251108-jh7110-clean-send-v1-0-06bf43bb76b1@samsung.com/

---
Changes in v9:
- The two inno-hdmi fixes (v8 patches 1 and 2) moved to a separate
  series [2], which this one is based on, so all patches shift down by
  two
- Patch 14: make tx_rst a local and use
  devm_reset_control_get_exclusive_deasserted(), called after the
  clocks are enabled (Philipp)
- Patch 1: refer to the hdmi-subsystem binding by file name in the
  example comment, as the file only exists from patch 2 (DT bot)
- Patches 2 and 4: note the PHY series dependency below the fold
- Link to v8: https://lore.kernel.org/r/20261124-jh7110-clean-send-v8-0-de92635dd857@samsung.com

Changes in v8:
- Rebased onto drm-misc-next, which already has the dc8200 compatible
  (v7 patch 6, applied by Icenowy), so that patch is dropped
- Everything except the DT patch now goes through drm-misc, and the DT
  patch is for review and testing only, to be resent separately (Conor)
- Patch 2 reports hotplug through drm_bridge_hpd_notify() instead of
  checking bridge.dev, which also covers the bridge being detached while
  the interrupt is live, and requests the interrupt after the bridge is
  added; Heiko's Reviewed-by dropped because the approach changed
- DT: dc8200 and the HDMI controller are disabled in jh7110.dtsi and
  enabled in jh7110-common.dtsi; dropped the no-op &voutcrg override
- Patch 11 commit message says which writes it skips
- Depends on PHY series v8
- Collected Conor's Acked-by and Owen O'Hehir's Tested-by
- Link to v7: https://lore.kernel.org/r/20261106-jh7110-clean-send-v7-0-68f7ea9913db@samsung.com

Changes in v7:
- Moved the hdmi-subsystem and vout-subsystem bindings from
  bindings/soc/starfive/ to bindings/display/starfive/ (Conor)
- inno-hdmi: access the registers only through a regmap, the parent's
  or an MMIO one over the controller's own resource, instead of keeping
  two register paths (Heiko). Patch 9 is renamed to "Use a regmap for
  register access" and drops its Reviewed-by and Tested-by tags, since
  the Rockchip path changed
- Trimmed the comment in the NULL drm_device fix (Heiko)
- Collected Heiko's Reviewed-by on patches 1 and 2
- Rebased onto v7.4-rc1, which has the clk patch and now creates
  drivers/soc/starfive/ itself, so patches 15 and 16 add their Kconfig
  entries to its existing menu
- New patch 14 makes the advertised HDMI version selectable, and the
  JH7110 advertises HDMI 1.4. The HDMI 1.2 that v7.4-rc1 advertises for
  every inno-hdmi user hid the 3840x2160 and 4096x2160 modes
- Link to v6: https://lore.kernel.org/r/20261029-jh7110-clean-send-v6-0-759594e43acf@samsung.com

Changes in v6:
- Split the PHY patches into their own series (Vinod)
- New patch 2: the hotplug NULL drm_device guard is split out of "Split
  probe out of bind" into its own patch (Heiko)
- inno_hdmi_bind() takes a platform_device, like dw_hdmi_bind() (Heiko)
- Describe the HDMI PHY node by its resources rather than by the probe
  cycle, in the commit messages and the Kconfig help (Krzysztof)
- Rebased onto v7.3, collected tags
- Link to v5: https://lore.kernel.org/r/20260929-jh7110-clean-send-v5-0-82b4d8e3c6c7@samsung.com

Changes in v5:
- Rebased onto v7.3-rc5.
- Dropped the clk patch, applied as af384d6e0573.
- New patch 13 makes the HDMI_SYS_CTRL register clock source selectable
  per platform, and the JH7110 selects the TMDS clock. The driver drove
  the register interface from the system clock for everyone, and a
  Framework 13 panel flickers continuously that way (Maud Spierings).
  Rockchip keeps the system clock, so this is a no-op there. This was
  listed as a known limitation in v4.
- New patch 1 fixes v_HSYNC_POLARITY and v_VSYNC_POLARITY, which have
  been swapped in inno-hdmi since the driver was merged. The hardware
  puts HSYNC in bit 2 and VSYNC in bit 3, and the driver had them the
  other way round. Almost all CEA modes drive both syncs with the same
  polarity, so the two writes are indistinguishable and the bug only
  shows on a mode whose polarities differ - a band of black rows at the
  top of the screen, vsync_end - vsync_start + 1 rows tall. Reported
  independently by Dominique Belhachemi, Maud Spierings and Byron
  Stanoszek, and confirmed against the RK3128 TRM by Icenowy Zheng, so
  this is a Rockchip fix too.
- Added a 201 MHz entry to the JH7110 pre-PLL table for a 2560x1440
  mode Byron Stanoszek runs on a Dell U2711. It is derived the same way
  as the neighbouring entries (fbdiv 134, /16, VCO 3.216 GHz) but I have
  no sink that asks for it, so it is untested on my hardware.
- Moved the hdmi-subsystem binding from bindings/mfd/ to
  bindings/soc/starfive/, next to the vout-subsystem binding and matching
  its driver in drivers/soc/starfive/. The mfd/ path was left over from
  when the driver was called hdmi-mfd; nothing in the series is an MFD
  device, and it meant one isolated binding patch would have had to go
  through the MFD tree on its own.
- The commit message for "Split probe out of bind" claimed a matching
  inno_hdmi_remove(); no such function exists, so the claim is gone.
- Dropped Joshua Peisach's Reviewed-by from the PHY driver patch as well,
  since that patch changed in v5.
- Dropped Joshua Peisach's Reviewed-by from the binding patches; he said
  he is not reviewing DT (Krzysztof Kozlowski). It is kept on the driver
  patches he did look at.
- Removed a probe-time clk_set_rate() from the PHY driver. It programmed
  a default rate, and .set_rate writes PHY registers that live in the
  window gated by the controller's system clock - a clock the PHY cannot
  hold without creating a probe cycle with voutcrg.
- Link to v4: https://lore.kernel.org/r/20260915-jh7110-clean-send-v4-0-f0e4fd6f2cc8@samsung.com

Changes in v4:
- New patch 11 makes the inno-hdmi PHY configuration table optional, so
  the JH7110 controller can drop the dummy two entry table it carried
  only to satisfy the probe time check, along with the integrated PHY
  register writes that table fed (Icenowy Zheng). That table was also
  acting as an upper bound: inno_hdmi_find_phy_config() runs before the
  platform .mode_valid and returns early, so its 297 MHz sentinel
  rejected every mode above that even though the PHY pre-PLL table has a
  594 MHz entry. Nothing here advertises such a mode, so it was latent.
- Fixed a v3 regression: CLK_SET_RATE_NO_REPARENT stops clk_set_rate()
  from reparenting the dc8200 pixel MUXes, so they kept whatever the
  bootloader had selected and the display stayed black on boards where
  that was not the HDMI PHY. They get assigned-clock-parents now (Maud
  Spierings, Dominique Belhachemi).
- vout-subsystem binding: describe the children by compatible instead of
  $ref, as qcom,sm8750-mdss does, and show the whole subsystem with all
  four children in the example (Krzysztof Kozlowski).
- Dropped the vout-syscon example from starfive,jh7110-syscon.yaml, it
  is part of the vout subsystem example now (Krzysztof Kozlowski).
- Renamed the xin24m node to xin24m-clock (Krzysztof Kozlowski).
- Fixed the HDMI HPD pinmux: it drove the pin high (GPOUT_HIGH with the
  output enabled) while also reading it as the hotplug input, so HPD
  could only ever read asserted. It is an input now.
- jh7110-inno-hdmi: dropped a regmap lookup whose result was never used;
  inno_hdmi_probe() fetches the parent regmap itself. The commit message
  claimed otherwise and is corrected.
- phy: rockchip: dropped two now unused RK3328 spread spectrum macros
  the v3 cleanup missed. The register write itself moved to the shared
  helper and is unchanged, so Chaoyi's Reviewed-by is carried over.
- inno-hdmi: the hotplug handler dereferenced bridge.dev unconditionally.
  Splitting probe out of bind moved the interrupt request to probe, so
  an HPD event before the DRM master attaches the bridge would oops.
  Guarded.
- Dropped the <linux/mod_devicetable.h> includes (Uwe Kleine-König).
- jh7110-inno-hdmi: __free(device_node) for the graph lookups, and
  dropped the redundant negative check on clk_round_rate() (Chaoyi Chen).
- phy: rockchip: dropped the recalc_rate debug print that the shared
  helper already emits (Chaoyi Chen).
- Rebased onto v7.3-rc3.
- Link to v3: https://lore.kernel.org/r/20260904-jh7110-clean-send-v3-0-484f9ae72715@samsung.com

Changes in v3:
- Brought back the vout subsystem node and driver, now owning the NoC
  bus clock, its reset and PD_VOUT for the whole region, with dc8200,
  the HDMI block, the syscon and voutcrg as its children (Icenowy Zheng).
- Fixed a hard hang when the bridge is built as a module: the PHY's
  .is_prepared read a register in the window gated by the controller's
  system clock, so clk_disable_unused() wedged the CPU before the
  controller had bound. The op is gone; the framework uses the software
  prepare count instead. (Marek Szyprowski)
- The HDMI controller now programs the display mux in dom_vout_syscon
  from the port graph rather than inheriting whatever the bootloader
  left, with a phandle to the syscon (Icenowy Zheng).
- The register access clock is named "pclk" to match the existing
  inno-hdmi binding, so the generic driver no longer picks up the pixel
  clock. Previously it held the pre-PLL powered from probe and sized the
  DDC divider from the wrong rate.
- Dropped the clk suffixes and the single-entry -names properties from
  the bindings (Conor Dooley). mclk and bclk keep their names: per TRM
  5.3 they are the HDMI audio clocks, not module and bus clocks, so the
  descriptions say that instead.
- Replaced patternProperties with plain properties in the hdmi-subsystem
  binding (Conor Dooley).
- dc8200 gets an SoC specific compatible, and inherits dma-noncoherent
  from the subsystem bus node, so it validates against verisilicon,dc.
- Added the pre-PLL entry for the Framework 13 panel and fixed two
  devicetree whitespace nits (Maud Spierings).
- select REGMAP_MMIO, CLK_SET_RATE_NO_REPARENT on the dc8200 pixel MUXes
  so clk_set_rate() cannot reroute them, and inno-hdmi register reads
  return 0 instead of stack garbage when regmap_read() fails.
- phy: rockchip: dropped the local pre-PLL lookup wrapper and the 28 now
  unused RK3328 pre-PLL macros, and restored the VCO debug output, this
  time in the shared helper so both drivers get it (Jonas Karlman).
- Rebased onto v7.3-rc1.
- Link to v2: https://lore.kernel.org/r/20260828-jh7110-clean-send-v2-0-331680c8b9d1@samsung.com

Changes since the RFC:
- Dropped the vout-subsystem wrapper driver and its binding, along with
  the patch relaxing the voutcrg binding; genpd handles PD_VOUT per
  node.
- Renamed the compatible to starfive,jh7110-hdmi-subsystem, dropping
  "mfd" as a Linux term (Conor Dooley).
- Absolute $refs in the bindings, unused example labels dropped, and the
  examples deduplicated between parent and children (Conor Dooley).
- Added the .mode_valid platform operation (patch 7).
- Split the inno-hdmi rework into a mechanical probe/bind split (patch
  4)
  and the regmap-from-parent change (patch 5). struct inno_hdmi is no
  longer exported; no platform glue dereferences it.
- Replaced the duplicated PHY driver with a shared Innosilicon library
  and moved Rockchip onto it (patches 11-13).
- Fixed pre-PLL lock detection, which masked the status read with the
  register address instead of the lock bit.
- Fixed a pixel clock refcount underflow: enable returns early on
  failure while disable tore down unconditionally.
- voutcrg patch reduced to adding CLK_SET_RATE_PARENT to the two dc8200
  pixel MUXes.
- Rebased onto v7.2.

---
Michal Wilczynski (16):
      dt-bindings: display: bridge: Add starfive,jh7110-inno-hdmi-controller
      dt-bindings: display: starfive: Add starfive,jh7110-hdmi-subsystem
      dt-bindings: soc: starfive: Add starfive,jh7110-vout-syscon
      dt-bindings: display: starfive: Add starfive,jh7110-vout-subsystem
      drm/bridge: inno-hdmi: Split probe out of bind
      drm/bridge: inno-hdmi: Use a regmap for register access
      drm/bridge: inno-hdmi: Add .disable platform operation
      drm/bridge: inno-hdmi: Add .mode_valid platform operation
      drm/bridge: inno-hdmi: Make the PHY configuration table optional
      drm/bridge: inno-hdmi: Make the register clock source selectable
      drm/bridge: inno-hdmi: Make the supported HDMI version selectable
      soc: starfive: Add jh7110-hdmi-subsystem driver
      soc: starfive: Add jh7110-vout-subsystem driver
      drm/bridge: starfive: Add JH7110 HDMI controller driver
      riscv: dts: starfive: jh7110: Update DT for display subsystem
      MAINTAINERS: Add StarFive JH7110 display subsystem entry

 .../starfive,jh7110-inno-hdmi-controller.yaml      | 120 +++++++++
 .../starfive/starfive,jh7110-hdmi-subsystem.yaml   |  95 +++++++
 .../starfive/starfive,jh7110-vout-subsystem.yaml   | 218 ++++++++++++++++
 .../soc/starfive/starfive,jh7110-syscon.yaml       |   1 +
 MAINTAINERS                                        |  11 +
 arch/riscv/boot/dts/starfive/jh7110-common.dtsi    | 117 ++++++++-
 arch/riscv/boot/dts/starfive/jh7110.dtsi           | 107 ++++++--
 drivers/gpu/drm/bridge/Kconfig                     |  12 +
 drivers/gpu/drm/bridge/Makefile                    |   1 +
 drivers/gpu/drm/bridge/inno-hdmi.c                 | 117 +++++++--
 drivers/gpu/drm/bridge/jh7110-inno-hdmi.c          | 285 +++++++++++++++++++++
 drivers/gpu/drm/rockchip/inno_hdmi-rockchip.c      |   2 +-
 drivers/soc/starfive/Kconfig                       |  34 +++
 drivers/soc/starfive/Makefile                      |   2 +
 drivers/soc/starfive/jh7110-hdmi-subsystem.c       |  72 ++++++
 drivers/soc/starfive/jh7110-vout-subsystem.c       |  82 ++++++
 include/drm/bridge/inno_hdmi.h                     |  17 +-
 17 files changed, 1245 insertions(+), 48 deletions(-)
---
base-commit: 56fcba438df5d6c0fbbeb1107fd6f5ff4bd29c20
change-id: 20251031-jh7110-clean-send-7d2242118026
prerequisite-change-id: 20261028-jh7110-inno-hdmi-phy-83e5cfa643e3:v8
prerequisite-patch-id: e78b1dab85d70fa7ec3e551560dfc90891546de9
prerequisite-patch-id: e3b5adebb535b30ccc1690a000cfab7b1d9d7467
prerequisite-patch-id: 4a3488cc151ae0e9ef053ea67e8e520520c7df15
prerequisite-patch-id: a141b181a25039b8ab0f3dd0c8002b62a3c096d2
prerequisite-patch-id: 997da9a6177a5a3fa159178268371a97a5fc1048
prerequisite-change-id: 20261127-inno-hdmi-ddc-of-node-67ac9a88fe5b:v1
prerequisite-patch-id: 7e0bb794370256da4eb714a5ac5f0c57e17c14f6
prerequisite-patch-id: a7dcf56d841b560a935194898f3d0446b435448a
prerequisite-patch-id: 5fed207ed069ca6b45cc81810d01fb26f4e5b00f

Best regards,
-- 
Michal Wilczynski <m.wilczynski@samsung.com>

