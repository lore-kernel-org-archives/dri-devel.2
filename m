Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F63606A325
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 16:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=VET3mrf0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 081A811351F;
	Fri, 11 Dec 2026 16:12:50 +0000 (UTC)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com
 [209.85.128.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE30511351E
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 16:12:43 +0000 (UTC)
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bc2bef5e0bso5125105e9.0
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 08:12:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1797005562; x=1797610362;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=QREmowjWx/skeZQ0ROGFLN/TaDVL5uybXEVJgEeQ1pI=;
 b=VET3mrf04Wi89xxWM+RU9TBioYESQ11Ot9gmkNFwBaHTXB+/m7ujsou+73yt3NeWlE
 G2N8loLXWmBG+sxYhBHLf2gFZF4pGicoHxCyk53GyVNt3AFfRxsDPJY+ufo8aByoJi9R
 RvlDHkVXP/cyS5rB6BuV8DNvJcWKQXcV0Ne3E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797005562; x=1797610362;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QREmowjWx/skeZQ0ROGFLN/TaDVL5uybXEVJgEeQ1pI=;
 b=BPIQeitGUFjkyLA/Uu5BR+XoE74W+GyWZqFrfK5m/C5/QAuv78YDZxs3DaZH+Wbm+I
 mngfKx17Rvn0fTG9GSzaUjWnOHY6OQlazTK/SJFbwSs1T/uCTatEzJSc0a25TAPPWOTH
 lXWRQNh1uv4THsPWZdvt/hKIzOIxyoDOqD2gfNV8evIFfJfMdwik/fPm75VoqUbQ4ipW
 u6Pcy8B2ZjogKsfoe4filLe8wSG1yGLyi3fJ8xvYuRwFsu5SyEzzUPWBuaXapmKyPDbU
 i58y53aQZBSN5/UlLVQrpuLEdxsL8d7w0/8hs9V44Td6PqhGJYx3Uk64En7iAWy6D9vY
 khkA==
X-Forwarded-Encrypted: i=1;
 AL+hErGS+Bu4BUYtm+c6VOJKEApQdMzKnkLlYnnfnVIwMjX27ojTR1V61FTKjHS3K0cDuOld52gLu0W3W+U=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9GogIp//877RO82KLVs6J0DkqU/7kXAxCaX4AGrgA5778AyzKP
 J1tngWX4DUTKOnycbGaxF0vLyPogG/iakNZUbtsJb/n0BNiwri+qHHKzfc2SRVey4uM=
X-Gm-Gg: AZFdTZfJ+UBRZe39x+n4xZaKJSoZaQR5ZAhASJoGeKJBbGznF/A0DX1q14kbB7WJheT
 G7WVNIUDXNQCJvS6NJ5KqPvW5h8Eu3dZLPcFsVQKuaWEO+d4Z4jcTBIJs8o/OU8zbc3jYHvbSq0
 sVZVbKL5dIOvFnTqGpT0DmHCSqUiUXdlr2tj9w65BYcbx8PXTOE/GvTmLit9YJwwG0PeufKFAwD
 /WuZMHY5gaqG737bHqy9hvrXqLbyADXUz1nRMmW+zFiwE1Yx9C/yfZv32mwVq8XhOtZ+bYfU61y
 YplNdiwkATfCIwkFmbwizHDlon8Xx4USWVdOe1P1POiUcKz8glss8OYPWfhUAp/bDWcuwL0xw9o
 luc3DJtdaNoJKTi0bNBKtywjnyT+1M6AMSPx9Ytf3oSBYoONr3d4tyBOHV5dCeY7Gzsvwq789Sw
 3uj3cjQGih46GZDsSHwWop8AlFaKYJJWAukzWtCayXd9W8XJmZIIJrTvg/i3Zcz7bdsXoOmNI4V
 zqsZgt/0Snh2ja/33mJ2gOwKhHgxhNMiZahCgx6UOG2kUOufPcdAhxuj+MOYxEzo6mlegqIIewK
 vtt1eMjZEt8LZeEa2EYcTiz66O76xtsIp7QYwSfXOe5SN9juNKKyQhOoQhzLapyb9Y3EKnOhJBQ
 +oK207JkRHOtorL8iHotLeDG4ctm/YJgZKA+RHIWsfrrnREQ226d2rmVvPI9j2IpaNFwsT4lr5+
 wPXxDrr92odt3IChMnbP4Z
X-Received: by 2002:a05:600c:8b8c:b0:4bc:866:305 with SMTP id
 5b1f17b1804b1-4bc27b8ad0amr64364765e9.25.1797005562164; 
 Fri, 11 Dec 2026 08:12:42 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-50-146.pool8288.interbusiness.it. [82.88.50.146])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e342348818sm6568922f8f.33.2026.12.11.08.12.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 08:12:41 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Yannick Fertre <yannick.fertre@foss.st.com>
Cc: Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>,
 Gabriel Fernandez <gabriel.fernandez@foss.st.com>,
 michael@amarulasolutions.com, linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Conor Dooley <conor+dt@kernel.org>, David Airlie <airlied@gmail.com>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Maxime Ripard <mripard@kernel.org>,
 Philippe Cornu <philippe.cornu@foss.st.com>, Rob Herring <robh@kernel.org>,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org,
 linux-stm32@st-md-mailman.stormreply.com
Subject: [PATCH 0/2] Make the LTDC RGB output work on STM32MP235 and STM32MP255
Date: Fri, 11 Dec 2026 17:12:32 +0100
Message-ID: <20261211161237.1651668-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On STM32MP235 and STM32MP255 the LTDC pixel clock is selected by the
SYSCFG DISPLAYCLKCR mux. The series [1] registers this mux, which is
the "ref" clock of the LTDC, but nothing selects its source, so only
the LVDS output works.

This series applies on top of [1] and makes the RGB output work too.

- Patch 1 uses the LTDC kernel clock as "lcd" clock in place of a
  fixed clock, which is dropped as asked by Gabriel.
- Patch 2 lets the LTDC driver select the pixel clock source according
  to the encoder it feeds, as asked by Yannick on the previous RFC [2].

Tested on the Engicam MicroGEA-STM32MP257D-RMM board on top of mainline
d06ce6f1eb5e plus [1], with both the LVDS (26 boots) and the RGB (21
boots) panels. Without this series the RGB panel never works.

[1] https://lore.kernel.org/all/20261211-ups_mp25_clk_syscfg-v7-0-f7b709d9eb76@foss.st.com/
[2] https://lore.kernel.org/all/20261028135915.2665857-5-dario.binacchi@amarulasolutions.com/


Dario Binacchi (2):
  arm64: dts: st: use the LTDC kernel clock on stm32mp235 and stm32mp255
  drm/stm: ltdc: select the pixel clock source

 arch/arm64/boot/dts/st/stm32mp231.dtsi |  6 ------
 arch/arm64/boot/dts/st/stm32mp235.dtsi |  2 +-
 arch/arm64/boot/dts/st/stm32mp251.dtsi |  6 ------
 arch/arm64/boot/dts/st/stm32mp255.dtsi |  2 +-
 drivers/gpu/drm/stm/ltdc.c             | 21 +++++++++++++++++++++
 drivers/gpu/drm/stm/ltdc.h             |  1 +
 6 files changed, 24 insertions(+), 14 deletions(-)

---
base-commit: 05d2d5c9c01b9912e9be79be0ba644104f3f4543
branch: stm32mp25-ltdc-rgb

-- 
2.43.0

