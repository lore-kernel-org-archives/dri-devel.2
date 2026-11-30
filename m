Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4376B606A335
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 19:09:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=S8kGg4bj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AE01A10E07E;
	Mon, 30 Nov 2026 19:09:12 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B466F10E07E
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 19:09:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=Cc:To:Subject:From:Reply-To:Content-ID:
 Content-Description:In-Reply-To:References;
 bh=rEzu8oe67GDzeQshNnfKmVU++PKImndI65yqKH/Xs4g=; t=1796065746; x=1797275346; 
 b=S8kGg4bjp4WDfmNBZH5uuBbjoKFLT1eajzJYOlsxhPgVdGDbpvgt/CAx/sDzyF/yv2xD66DbvmW
 6CYHhCRlxbdnEBfw3z/Zq+tuYzgFex3RGgkIepNns8WSNb4uG0RdzL5FOY7hH8zjF+D5DhR/hfyWg
 LTd7hnNWdroYvi1NHtt179zK6qLh5fujDO4pCDHavEk39Pu5Lqr0GRRc4QN1xnGR6gN7RAsy5fSNe
 uQK8Ex5nMBzjcgyBh6XQv4UN/5e39LbM1afYLw0iqbqXDzO/JpYIaikD1tGQDaWWfq7gxR+/D/UiI
 K9wjtRgKvuvilOBioaAAkZk1PaUKgXKaFctw==;
From: Andreas Kemnade <andreas@kemnade.info>
Subject: [PATCH 0/4] video: backlight: Backlight for Kobo Clara 2e
Date: Mon, 30 Nov 2026 20:08:06 +0100
Message-Id: <20261130-bl-aw99703-upstr-v1-0-986a15505ad7@kemnade.info>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJrJDWsC/yXMTQqDMBBA4avIrB1IDFjiVYqLZBzbKcVKxj8Q7
 260y2/x3g7KSVihKXZIvIjKb8iwZQH0DsOLUbpsqExVW+sMxi+G1fuHcTiPOiW0taM+UIieIuR
 sTNzLdi+f7d86xw/TdH3gOE41dpkzdAAAAA==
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1412; i=andreas@kemnade.info; 
 h=from:subject:message-id;
 bh=5TTf4njByvKyNJJvquka86HfmdDV2ANWKtJQwzBgEGE=; 
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrDcmnf5B05DiBjwbUXAK1P5B8NOXqLenVFudcE
 B8YpNJ6gKeJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaw3JpwAKCRCEYUX6QCjc
 8TriD/9d5ydfRMPlqHtc+1utpZGMpkBmtlPVPbT+KI7PEDFtZrRbKGZpAzvVcw+hZQsBjEYAQ+A
 NUg3+jP1RKmsyc0FELgY+OuKWnXOFpHVkINI78Nln3kKQDuJ8p+NEJ8LQC+gLQYcq6u0DtWNZOm
 a58kxQ4uv1BttAtiDIIQdYv57NHt/4t9uXRG25eS3PI2/n04bLnFBvEQXkdn3G2GmeVuwNGMoa6
 nvsni261kL3XbEiRXu1wnH4vDri6qb4hwqUqv3iSDPbZ18l4FnoXWaa4OUEwA2g4AlkHC2gMXjW
 va+ns884kCqPQNK1zdViFXWkQwjigeUyS6z30DDkfTQxPDRIJ76pMbuTbouvVz2V8WIJWARFx9n
 D1mT4dq1GYRkvmaL5unFa72wP8K8cmRjSTm7HkiK1uf1EYugQWuOrXagfBvko5rjgEdURHyJcHK
 ah8xOEXJl3VdE81/rdlynr7qL/0lKBy98nLGvHE8CKG3/TP0AX6jY8I0MY/dCw8TtTWPGsZ8FNZ
 KeNWbN0D5tatPRt6U1vh8vXZb9gmchyCLtuk+NCL4uPgFO3W7bPNezHQhwWtUNAI1WVo2EuhXcy
 84W/WqRKVb9XEgipgN/Z470ewfQUteycREheIjulzDOzOgOOChzhj0GWW0Cv4J05iDFlSkpAtyc
 rfkFa+xOJnFJNtw==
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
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
Andreas Kemnade (4):
      dt-bindings: leds: backlight: Add Awinic AW99703 backlight
      video: backlight: Add Awinic AW99703
      ARM: dts: imx: Add backlight for Kobo Clara 2e
      arm: mach-imx: enable shared gpios

 .../bindings/leds/backlight/awinic,aw99703.yaml    |  96 +++++
 .../dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi   |  34 +-
 arch/arm/mach-imx/Kconfig                          |   1 +
 drivers/video/backlight/Kconfig                    |  10 +
 drivers/video/backlight/Makefile                   |   1 +
 drivers/video/backlight/aw99703.c                  | 471 +++++++++++++++++++++
 6 files changed, 611 insertions(+), 2 deletions(-)
---
base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
change-id: 20261130-bl-aw99703-upstr-163cfacab9cb

Best regards,
--  
Andreas Kemnade <andreas@kemnade.info>

