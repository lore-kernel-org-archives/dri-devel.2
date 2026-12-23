Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54DA2606A333
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:47:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=GmeF64zG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E66C10F11F;
	Wed, 23 Dec 2026 08:47:12 +0000 (UTC)
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 041F510EA6F
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 02:29:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797992993; bh=oRD1jZStim68Sc7TLb1gx6CCbCL/d6Gh3/ObGjsd3To=;
 h=From:To:Cc:Subject:Date;
 b=GmeF64zGWcOFXqv1VbbNDJbWBm/aJFNX1HYRi/Hi3osN/yLr1u+4tKQe/EzbMZhix
 dBVzaoSXGngJoBc87twjdqF5JxTRVd3D05sGuwRy0HTX1uo/8PwlnLj/YGlzMgRkzB
 WCMJL6g71gr42yyj/0I5fdzJKPlL7qrepQ0MKC7Y=
Received: from DESKTOP-LIN ([240e:3ba:30cf:4f60:600b:bb6a:ad05:c327])
 by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
 id 771946BC; Wed, 23 Dec 2026 10:29:49 +0800
X-QQ-mid: xmsmtpt1797992989tgp4rzggo
Message-ID: <tencent_3C94F3588A3C2BB563790CEA93BC85631C0A@qq.com>
X-QQ-XMAILINFO: NHtaiulBEB3Grj2WPNHkgQFz0T1JnwE6k9d0F0+jQpOIv0r/BoudY71EdHzblm
 DUBFDdiEuJHZsKRHJ/W6i5KYkX3gsKpUGD4NmJf2Xe1Zv9iSkwb51P9KiWRfLo6Pd0l1tphfbim0
 vUrA+4bQtdEUHS1XTlL33OJFmRQzZF4cpfghSa21HyoWYPsSw67knu3H/1piyiaiZlkCKyBmw/jn
 kdB4V6ZuGZG0sZH8e6hfTuYeCXoaM6P+b/6ioDsG1kP/ELWDSh8+mJC8aXgGGr5y448U6oJjy/ii
 DRbrFos4YSc6aJr6414WemmYsBvezadDMTFJxR6WR4yjxH/IfYrXiEcajuRW5cZtO8w2EZCRmawS
 1T1BqywCkdsVKSfECy/X8GThLLtGq5Akd8SSmXT/6sx87WlVSrkpUx5fJJPqnh3EhVZmM19MFPX8
 XAqipzFwvLbY9LCYf7e95SMlNAis/4qNWhf+ZQTnatbcarG+Tkbgom6FUs50sdJiViYVe/P2iqa3
 2JTqZ54X2xLMHouvPR4/DxRWX+sVJ1rJiH+4GfCEACa7FSP3e3ECgFv6wEglNF8F02zSVBTGCNkp
 Lytz2fCZ/rV9UvjSdj9V9gtJQemWI+pEVblf6WxOAwlqGKCsDHQqui/c/Y6gbLPlj4oXGLMcpzPV
 sMDDGJZxcIdbqCX9pLQvBVxbJqtYTGDmJBEb8uwjJa7FvYxWWNEmOk1OoeyVKow2gLtj+xBuTS97
 +C2VbLNDosMZBP7pt2igIe0vm3M4TdZG9nHk8z4FqPXWWwey7l9zsTxY3UvTw8LCII4qiZMYJeVS
 HfC/5Zbq8KrDyOTI6/7cWtaaZ0NJL0ptd99ZQSG44Q8Q9ymC24k1OG/qHCrJLxGjgd68eNsxNLLA
 sQ3C3nPx2JvIXWoMcBn945KnCIqszFrUmf1L0fbS2yVD0ZE01Pw+JgVP6uNld7uCTYQlU81RIG2e
 Fi4L6Zi8zPzNdwd3B9G7vEKmcz6+isAMiY6a/DvSx19hAdlSRPU+2ve30mQ9FVI0ICkq+UUIKI7V
 VT3ZL2aBffCuVhNuSSVGLJ3u4A23p16vwsbqky4b9MXTQam59aEov5leTnh+x53czL0oC70KzyS6
 5shMR4F/R48uuepF+ebE6qqsw1JW3JyWVlZ9rIWWsbfmaNGPqZLqojJNRvgXA8fLPkPon1YcB592
 UGr4Re6alFrmGrEZG+otnKfCFvhi3FiBKQPiA=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Zhentao Lin <173039613@qq.com>
To: neil.armstrong@linaro.org, jesszhan0024@gmail.com, linusw@kernel.org,
 brgl@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch
Cc: dmitry.baryshkov@oss.qualcomm.com, 895761900@qq.com,
 dave.stevenson@raspberrypi.com, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-gpio@vger.kernel.org,
 linux-kernel@vger.kernel.org, 173039613@qq.com
Subject: [PATCH 0/6] Add support for the Freenove FNK0118C DSI panel
Date: Wed, 23 Dec 2026 10:29:39 +0800
X-OQ-MSGID: <20261223022940.266-1-173039613@qq.com>
X-Mailer: git-send-email 2.56.1.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 23 Dec 2026 08:44:22 +0000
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

Testing: the same driver code was tested on a Raspberry Pi 5 running the
Raspberry Pi OS kernel 6.18.65+rpt-rpi-2712, with the modules built out of
tree: cold boot, reboot, power-off/power-on, display off/on, backlight,
touch and panel rotation. Two source changes were made after that test:
the rename to drm_of_get_panel_orientation() and a check for missing
match data in the GPIO driver. The series has not been run on a mainline
kernel.

On gpio/for-next (7744d7b5c), arm64 defconfig, both drivers build with
W=1 without warnings, and dt_binding_check passes for the changed
bindings.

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

 .../panel/freenove,ek79007-7inch-c.yaml       |  70 +++++
 .../gpio/waveshare,dsi-touch-gpio.yaml        |   9 +-
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 MAINTAINERS                                   |   6 +
 drivers/gpio/Kconfig                          |   4 +-
 drivers/gpio/gpio-waveshare-dsi.c             | 116 +++++++--
 drivers/gpu/drm/panel/Kconfig                 |  10 +
 drivers/gpu/drm/panel/Makefile                |   1 +
 .../gpu/drm/panel/panel-freenove-ek79007.c    | 242 ++++++++++++++++++
 9 files changed, 433 insertions(+), 27 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/display/panel/freenove,ek79007-7inch-c.yaml
 create mode 100644 drivers/gpu/drm/panel/panel-freenove-ek79007.c


base-commit: 7744d7b5ca3e2db8d51101af766cf5dcffb75028
-- 
2.56.1.windows.1

