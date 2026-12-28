Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59867606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 11:12:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=emiGBOn/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5378610EDF6;
	Mon, 28 Dec 2026 11:12:43 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 88D6E10EDDB
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 11:11:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=Cc:To:Subject:From:Reply-To:Content-ID:
 Content-Description:In-Reply-To:References;
 bh=r/KcDl+iNTAc98RKcekUfNcs4NAzp/np2dzgL8isEZ4=; t=1798456316; x=1799665916; 
 b=emiGBOn/Hcg4z/TgBJn3qcMBC7LNEpOTlsIDgSGbverltSMVC0jSGDmPASRLFhPn1+GoWnLB+L+
 r7/k0nIPMFcPftJpbbu1E6NLD2z9Fzo3ajqsw1M8pkUQvolMrr1VTufyqsDfopDBU7Iwa5FTwI2Qo
 j14Bim0186x0la7e8mvJUV4QEdhA/L1VSWnUTSjgF4nDjxeKgdHbiVKWlQs1Sh0EEnYgbS5IW6jHR
 M1GhfHxxKVOvmb/ADwpZbANep2lI8MO2gmnu3wQwxpNl37Q6GSEzcxlIG0KeySBFc22QyY52YKk6C
 uSyJIk0rTMl8mpRPhIKIbnXI0y0HENkfZBag==;
From: Andreas Kemnade <andreas@kemnade.info>
Subject: [PATCH v2 00/11] drm: panel: Add support for Epson Moverio BT 200
 display
Date: Mon, 28 Dec 2026 12:09:53 +0100
Message-Id: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAIJDMmsC/22Oyw6CMBBFf4V0bQ0dag2u/A/DooWpjo+CLTQaw
 r9bUOPG5Z2ce8+MLKAnDGyXjcxjpECtSwFWGatP2h2RU5MygxxUXoLgBninHV55JM2NpyYhRks
 ot9IoAZalZufR0mNZPVTvHAZzxrqfpz6Ex/uQdP0PO1HoW/9cfolivn618FcbBc+53FhbKFMoW
 dv9BW9ON7gmZ1tWTdP0AnyusFbgAAAA
X-Change-ID: 20260921-b2-panel-via-bridge-ba42974b612f
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrzej Hajda <andrzej.hajda@intel.com>, 
 Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Marek Vasut <marex@denx.de>, 
 Aaro Koskinen <aaro.koskinen@iki.fi>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 hns@goldelico.com
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-omap@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=3229; i=andreas@kemnade.info; 
 h=from:subject:message-id;
 bh=YB4TFXWuASELPqV6OfnM6S8dMdnWcS/Pcb4p+qPCl/Y=; 
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrMkOOCI5uetLaEVEb5yicIM81VpM3XtHOTOwYC
 vxLtbnfQXCJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCazJDjgAKCRCEYUX6QCjc
 8eHcD/9dzHLymu5VZ73Mzd8WudcVT70IytHwUk+C8xyOVL4sa+SFpdYvAV2lSn17LVv5OWfipqI
 CuD2wfMfw5Tv3EOYayHlvUpKf2PmOMe3WMavba4HlHEpnPkZ9BwBu7IfQLXHQmmSWYQe7NqqvxQ
 JU748eUu4eTMw5q4+lzOWVBu9N8/zLIxMXlRsa0/zTapCSfr+bpnUFJzCRZlVO2SavB5J7KA7fK
 u2FtvV9TtPReQlSXcpPThm3DQK7lFOkbmVe1y9zp4AvvccqO+9ORsjJ9N8lw9TdSe1FFiDha49O
 hgrhkVH5H428WlKUD9lbPnJ2X2vXoGBV+ARlfgm3FdlTmFpCYng4K7fUmGaL4ZVpp3IG4Bj7da3
 ncNfr0Er07KltsDpoouheGEbKfsl8G3ge6P4LmJHgQCrEfy2Quaj456NDnmfz8ZFwOohfz8Rsfy
 B9NTD8cKJXuNOs5nzNNsSHksREliTvI+WVxy19EgU9N1Xx9B8QciyLXSWPZpdgQOrnVbdPcF1rw
 hyH2yahfi3bbIk+cpTVoZbFrRrtBOEB2t1V0oy75BnwSkC5lUgWfaJpMuEOcVhTszFgTo/cYmBF
 J7c7c2GAReDc+Fj7jvpiIv+nSaT/NNePkWFeHSEfRQ7861ZTR8hNTPVhvjqSnb17fOkEovAhhU3
 BDHxAnu6hEBTZpA==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Epson Moverio BT200 AR glasses have two displays. Each is behind a
TC358762. As disassembly of that unit is not feasible, not much can be
found out about the display chip itself, so no good compatible name for
the panel can be found. Also I do not have access to a full datasheet
for the bridge, so my knowledge there is limited
As the panel needs to be configured via SPI, add support in the bridge
for that, also the initialisation needs to be moved to pre_enable()
to be able to use SPI in the panel driver alse in prepare(). To be able
to properly narrow down any issues, add some read checks. Since two
lanes are in use, the intenal PLL needs to be configured to derive
proper clocks. Check for success there.
Input clock is set to a plausible value derived from vendor
PLL configuration.

Issues / Limitations:
- SPI only works if bridge is pre-enabled, probably does not matter
  as the main use case is to control the display behind it and
  SPI transactions are properly rejected if the bridge is not ready.
- error messages on first read in reinitialisation without reset,
  no practical problems seem to be connected to this.
  As in most cases, a reset will be there, it matters even less.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
Changes in v2:
- proper PLL configuration with input clock
- NVMEM usage for intialisation if available
- display initialisation split up 
- style cleanup
- error message on backlight init failure (Uwe)
- description for lptxtimecnt
- do not move LCDCTRL setup
- wire up backlight
- no mod_devicetable.h include (Uwe)
- Link to v1: https://patch.msgid.link/20260922-b2-panel-via-bridge-v1-0-45ff36b364cf@kemnade.info

---
Andreas Kemnade (11):
      dt-bindings: display: panel: Add panel for Epson Moverio BT-200
      drm: panel: Add panel for Epson Moverio BT200
      dt-bindings: display: bridge: tc358762: Add some missing properties
      drm/bridge: tc358762: Move initialisation to pre_enable
      drm/bridge: tc358762: add SPI master support to control panels
      drm/bridge: tc358762: make LPTXTIMECNT configurable
      drm/bridge: tc358762: read back ID register
      drm/bridge: tc358762: Basic support for 2 lanes
      ARM: OMAP2+: enable shared gpios
      ARM: dts: ti/omap: embt2: add eeprom
      ARM: dts: ti/omap: omap4-embt2ws: Add displays

 .../bindings/display/bridge/toshiba,tc358762.yaml  |  16 +
 .../bindings/display/panel/epson,panel-bt200.yaml  |  52 +++
 arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts  | 178 +++++++++-
 arch/arm/mach-omap2/Kconfig                        |   1 +
 drivers/gpu/drm/bridge/tc358762.c                  | 333 +++++++++++++++++--
 drivers/gpu/drm/panel/Kconfig                      |  10 +
 drivers/gpu/drm/panel/Makefile                     |   1 +
 drivers/gpu/drm/panel/panel-epson-bt200.c          | 367 +++++++++++++++++++++
 8 files changed, 918 insertions(+), 40 deletions(-)
---
base-commit: 9ca8ec2d657977718af097b914509fa4fe7e482a
base-tree: https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
change-id: 20260921-b2-panel-via-bridge-ba42974b612f

Best regards,
--  
Andreas Kemnade <andreas@kemnade.info>

