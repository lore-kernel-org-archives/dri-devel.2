Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0868606A33B
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:00:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJfUcVZG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F32EF112A80;
	Wed, 16 Dec 2026 15:59:54 +0000 (UTC)
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com
 [209.85.208.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1BA5910E19A
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 15:59:49 +0000 (UTC)
Received: by mail-lj1-f173.google.com with SMTP id
 38308e7fff4ca-3b02426c82cso21372651fa.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:59:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797436787; x=1798041587; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=yDdHkvaWUlr7ALGPl1Ad8aCf+83mKNzZSVVmbA98FmY=;
 b=dJfUcVZGtWFxeBn0Jq5e2JEGvNiJ93Ib/tnQyfzyiO2pb9JIS3DbpBtpsqzazfS/mn
 WflLjtn9J5xSrHFLxMHdb2b/rba/z0iL9paBp6jv4iKE+Ykx6tRImt4Ml+2RDpeSabQk
 tsXDk66uwdFnBdzvzWUsIgtcpJ9XX1gQGZoouU5XUV5ssDfuhunkeuke+/kTIEcCFah2
 mdQiBV5/U7wWZFqQ+G6rYCtkAlhg32JhTZnlg67TNNGxXGWnuoHSn6Yd93A10/wqp142
 7KsPlMq1usOiNEmenR90mOJ2TrqbkqR7HgUQbJtpU23tfiqHe10An1Y1H8i1pTdk4oHO
 cE4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797436787; x=1798041587;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yDdHkvaWUlr7ALGPl1Ad8aCf+83mKNzZSVVmbA98FmY=;
 b=0e1VYlK90nP8A1hxRUOx8HoSblONrk+OwgkwLhAQzRLudkjx9D9IymKyBXl+upEp3R
 TRoE76TnlTMGVik4fxuRxyhOglmpaPx4ayNuCI1OuwzzbyAfrwm9TgEzGwxdlPp7PNjn
 GqcWbMW82b2Qd0u//p5sz/FvJ0PtxAv2xjn2m/jksJWBrDTd7y4jjDDe56ZBHro3FMcR
 Nno4xr68FLuAA24+6GY0eOLVlyyl+FKceGNyustKvWlXmSYXk1jW+72r+f50SLd5W2Z/
 r0z8a1gfgWt11eWvCQXQS9QuNJvAxD6iu+BpKTgp1u/JI0m558PgBBA4VEemFtU+gk2Z
 7qcQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEbI13pBxqTL3zXefR7jQk4mpb/nDhdDxooE6RGyUizj0CH65XwH40stn5+hvlECwqhAsziRdbgGKo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEbhr+aOnQQ3hypFTbL5ianobFsB8S5I9DAm1SyUOU3W9E/es/r
 /mREYU1UXTx1Ssy0kvwDYqb6J+5ZCprLtRcf8sCIF2nf/yfQ+TP61Gio
X-Gm-Gg: AZFdTZdSUNxAOIhzMXuxP00jObrXDehqnbOSbjhFEIBp3uywXAcaTTO744k/aKvckpk
 zouU+Q1rnwetipL83c1mZsLJxUBXXD410AaHip2SxaSDR2apU2PCqg4KiVKzqMBcWyC0t4oVu0q
 2EkQ0ab4QhoLNtI1vtZFtkJw1LxCzeXyTDkiV3GTvgjij6BsjY9sYFibiuKoSsws680x38yazeh
 cAoInsOUA+ppScsiITN0hFnYeW0fTBXbfXu3uJhKTU4McjgUaVrn4PJa5Kz3caPZUUU6H1Uufb1
 xU7MQdVVuRbREKGkEw/OVlNTFr8qNV1oQvqTZDjm8Rxu6nQOGEnVS1OhLfXI7+7g7vEPLUnYisQ
 /U1ttijcvSulFqCdxL7MfkYhkcNaCjrl60Bo0d5vGoKModteDFOICYqp3Oy8nzV4MXrnIsxmiyH
 CNAgidDmRSfraRecDSYxFdvoh6A45asCQtbo7YaX0AcmXIQmF8QQVIluxiRAki0CF2DuYeSwNKu
 x/tNbyE4cl5A/c5xPf+KXdUYIn+6w5zOl76h5YRVPHh9v0RrfJM+sOizW/Y1Ta6cwWW85HYBvXf
 kOBB9vcyUu828Fuo4v34xPJWc4S8ik+Os0KAi11sMjFzcMchmtTUAzJP7aBJudyGEewzIZ4PgdZ
 NLyRSZXha+l6NIIBknkpBO3sjFJ718dgpssgz3kTe0ahY4O5q1IlK
X-Received: by 2002:a05:6512:3c90:b0:5c3:98d3:242c with SMTP id
 2adb3069b0e04-5c54ba3f6dcmr980516e87.0.1797436787088; 
 Wed, 16 Dec 2026 07:59:47 -0800 (PST)
Received: from xeon ([188.163.112.69]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c54043b238sm1289434e87.70.2026.12.16.07.59.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 07:59:45 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
 Mark Brown <broonie@kernel.org>, Daniel Thompson <danielt@kernel.org>,
 Jingoo Han <jingoohan1@gmail.com>, Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev,
 dri-devel@lists.freedesktop.org
Subject: [PATCH v9 0/4] mfd: aat2870: Convert to use OF bindings
Date: Wed, 16 Dec 2026 17:59:27 +0200
Message-ID: <20261216155931.420378-1-clamor95@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document Skyworks AAT2870 into schema, convert existing driver to
use OF bindings and remove platform data, add support for
in-supplies.

---
Changes in v2:
- fixed led-max-microamp scaling
- fixed max_brightness parsing
- fixed regulator init_data and of_node passing
- of_platform_populate > devm_of_platform_populate

Changes in v3:
- removed max-brightness property
- switched from dedicated max_brightness property to dynamically
  calculating brightness steps
- update regulator registration to use mostly core regulator framework

Changes in v4:
- set max_brightness form aat2870_bl->max_current instead pdata->max_current
- switch gpiod_set_value() > gpiod_set_value_cansleep()
- constify aat2870_regulators
- max_current in bl switched from int to u32

Changes in v5:
- drop max_current from aat2870_bl_driver_data entirely
- remove legacy gpio and mfd core headers
- headers in aat2870 sorted alphabetically

Changes in v6:
- led current set to default matching driver behavior
- max_current initialized with same default value as pre conversion

Changes in v7:
- rebased to be applicable on top of devm_kzalloc_obj conversion

Changes in v8:
- removed GPIOLIB_LEGACY dependency

Changes in v9:
- set led-max-microamp  before skyworks,channels in example
- removed MFD_CORE and added depends on OF
- dropped .id_table
- rebased on top of "backlight: aat2870: Initialise driver data before registering backlight"
  https://git.kernel.org/pub/scm/linux/kernel/git/lee/backlight.git/commit/?id=92253b8e7ef7ee6251f149888e1b9b1c31ac4add
- rebased on top of "regulator: aat2870: Duplicate regulator data per device"
  https://lore.kernel.org/lkml/20261213175227.3606620-1-lee@kernel.org/

PATCH DEPENDS ON https://lore.kernel.org/lkml/20261213175227.3606620-1-lee@kernel.org/
DEPENDENCY WAS ACCEPTED BUT NOT YET APPLIED (as for 16.12.2026)!

---

Svyatoslav Ryhel (4):
  dt-bindings: leds: Document Skyworks AAT2870
  backlight: aat2870: Derive brightness steps from max current
  mfd: aat2870: Convert to use OF bindings
  mfd: aat2870: Add support for VIN and IN-LDO power supplies

 .../bindings/leds/skyworks,aat2870.yaml       | 124 +++++++++++++
 drivers/mfd/Kconfig                           |   4 +-
 drivers/mfd/aat2870-core.c                    | 133 ++++----------
 drivers/regulator/aat2870-regulator.c         | 168 +++++++-----------
 drivers/video/backlight/aat2870_bl.c          |  79 ++++----
 include/linux/mfd/aat2870.h                   |  95 +---------
 6 files changed, 263 insertions(+), 340 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml

-- 
2.53.0

