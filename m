Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F743606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 21:46:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=1Tp53rb4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6985210ECC9;
	Fri,  4 Dec 2026 21:46:27 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 06D5010ECEF
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 21:46:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=Cc:To:Subject:From:Reply-To:Content-ID:
 Content-Description:In-Reply-To:References;
 bh=0HEqtl890LJ1M9KgnU+pyaKiLyUnAJQMwOUk14rU9Z4=; t=1796420780; x=1797630380; 
 b=1Tp53rb4/pDpmIpE8QMdgfwGSJPzXmvD235SS+e8O85AS+d0k0GACfhfvbZnHY9OD9mTEcIqzKR
 gw2SRZfgj4P0YKXf2zkcNE4SVBt5y7rBk1f7CatGSIDIsBzGTS6UuPVtAJBPNFlV/BOgQOfJwP8Zj
 xNbYxGwYqim57/3XVbHczfvZLIalLuQy4sR0J2SsCXo2UjCLYj7kYNUUl6MMMjXS640XqlSGNDrne
 GlelATuJ4w9y3KOBmw4yBEqWWVF6NUbyiRSoPoDa0ctjPg8U5w14+ZeDkW2l6wF4TzvLXnl25+tgO
 Q80eYHX1uskEiaUg2MgrhTs5egHqut1u8W2w==;
From: Andreas Kemnade <andreas@kemnade.info>
Subject: [PATCH v3 0/4] video: backlight: Backlight for Kobo Clara 2e
Date: Fri, 04 Dec 2026 22:44:05 +0100
Message-Id: <20261204-bl-aw99703-upstr-v3-0-b98b78720ac2@kemnade.info>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIACk0E2sC/33NTQ7CIBAF4KsY1mIGKK248h7GBVBq8Yc20KKm6
 d2FujAxxs0kL3nzvQkF460JaLeakDfRBtu5FNh6hXQr3clgW6eMKNCSEAZYXbG8C1EBw2MfBo9
 JyXQjtVRCK5Teem8a+1jIw/Gdw6jORg/ZyY3WhqHzz2Uzktz7w0eCAYttKQnnwGVd7S/m5mRtN
 tY1HcoLkX6MdH4YNBlaF4RXoKGA4suY5/kFXh1KPwkBAAA=
X-Change-ID: 20261130-bl-aw99703-upstr-163cfacab9cb
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>, 
 Jingoo Han <jingoohan1@gmail.com>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Helge Deller <deller@gmx.de>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Russell King <linux@armlinux.org.uk>
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-fbdev@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, 
 Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=2269; i=andreas@kemnade.info; 
 h=from:subject:message-id;
 bh=2rHRQgMTTXDerKw1cpGRgB3H751UuIpC5iBF/KVR9nI=; 
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrEzQ5eZnV12aB3XaaB+OZfumor2yyejPvq2EoT
 e/60+m6kSSJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaxM0OQAKCRCEYUX6QCjc
 8ZR/D/94lxRdGooBDZKQYWErBEO2iWLb6jRUcCiH3E/lOmHDtC8IWsyKOPagnUtzaW38PqZ9Y+F
 wGrBsUM70WOho/w1sjjYqrCFxSM9bSmLhv/FRvnF46Hye+CRVmQ9mrq98vIOD9p4bu11oqvuQ6N
 x1wGTbM3irdvE2aRCfvaiq+yiifrRBZLp5VkutWTlWNc2KKAkfunzB2jMoi7A+ez4sS3nNoDGOW
 IMGPOGU6jyG44LHqtn5uSwyv5BLCS0RJ6uf2oQpcAzQWHj1uTdPv/H+cqyoEZ9kFnnguzo9WPZu
 2f7CDFhZsGxCkbHwxtJRuVIKci+GkvHsxdE34EiLgNnDjh+UyQFSqrWzIL/2qZC6taEGXk0X0Zn
 EzCBzD8e/aPK9sw9FdJmE0oRyUAfVbHm3id2XJskTpJ1uAR9Dy5iOP6lM5qmeD1ycGV8LGV+8wl
 3pxkF0BnpLny9QD1IazN9Fr/jZSOu0lQWp1SSgF8K1966jlJGcufp3MtYq3gtyd5CiyNYTaeKRK
 yxATVuB5pHWKDDPJE+TGt48GZgy5h5s/7IkHZBppJSQYPlHSir1IRYv7GNzoa6ZnZO1DZMM1Oxx
 ieOD+n9m1S8PoGBNttdJ6HBXqWweRMOr8SulUuWOwQ4jkEs2SYYpiNTgkaR+iEyLUz8r8j/sD0u
 rUnSce/hlX8DV9g==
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add Backlight for Kobo Clara 2e. It has two backlights with deferent
color temperature. Label them to give userspace a hint what it is and
avoid referencing it by magic numbers. It requires shared
gpio support to be enabled for both backlights to show up,
so if these patches are independently merged, there will be
commits with only one backlight, but I do not consider that as
a regression harming bisecting.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
Changes in v3:
- remove common.yaml due to not implemented properties
- remove unused struct members
- keep enable in sync gpio/regulator state
- ensure regulator gets disabled on remove
- track register initialisation state to ensure
  backlight is only turned on after being properly initialized
- Link to v2: https://patch.msgid.link/20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info

Changes in v2:
- fix number of zeros in binding and code
- remove fading setting (maybe add bit later with a proper sysfs control)
- remove runtime pm and set regulator/pin directly
- use generic suspend from backlight class
- add some more error checking
- fix gpio error handling in probe
- use named intializers
- remove unused includes
- Link to v1: https://patch.msgid.link/20261130-bl-aw99703-upstr-v1-0-986a15505ad7@kemnade.info

---
Andreas Kemnade (4):
      dt-bindings: leds: backlight: Add Awinic AW99703 backlight
      video: backlight: Add Awinic AW99703
      ARM: dts: imx: Add backlight for Kobo Clara 2e
      arm: mach-imx: enable shared gpios

 .../bindings/leds/backlight/awinic,aw99703.yaml    |  94 +++++
 .../dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi   |  34 +-
 arch/arm/mach-imx/Kconfig                          |   1 +
 drivers/video/backlight/Kconfig                    |  10 +
 drivers/video/backlight/Makefile                   |   1 +
 drivers/video/backlight/aw99703.c                  | 467 +++++++++++++++++++++
 6 files changed, 605 insertions(+), 2 deletions(-)
---
base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
change-id: 20261130-bl-aw99703-upstr-163cfacab9cb

Best regards,
--  
Andreas Kemnade <andreas@kemnade.info>

