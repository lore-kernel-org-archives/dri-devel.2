Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB82B606A6A6
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 06:06:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xAK42neQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 241E310E544;
	Fri,  4 Dec 2026 06:06:34 +0000 (UTC)
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com
 [209.85.167.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 31BF310E14C
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 06:06:28 +0000 (UTC)
Received: by mail-lf1-f50.google.com with SMTP id
 2adb3069b0e04-5c365b3a5f2so299097e87.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 22:06:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796364386; x=1796969186; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=mTOsy4eZlBWwASL42QAqLXlsd9Rb887ffp7FN2DUMMA=;
 b=xAK42neQ7WWavbkJm53sJJOhSFNiwUORE06Yr2yeeghnlvWRqx4n1nZ1pvW4Rx9dqk
 VRawJIrAKK8x0UFYZrDUEchVGuWQzVvKN1Vr2IvdT8Lzp8CLWVUs2ha9WbrXu1I/1rNK
 1v/8u/syiBRDN5bFAepJy7S007FPNRlHeG/YlG33CKFRdYNrmUdGFIhUTxQqN/sOFIDB
 o06RB9Y5H/6JTxNdaUCYxoyZ8OinSzMrCE/PYGxpIcobvM8tM8oQyk6q7XzaCD73hCDA
 3NhGpYglbL0HW9aEV9OgUZWWUP2liep1r6rW21D0zBo8mAFTodsFd4Qu4oKg6C+9C60h
 0/bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796364386; x=1796969186;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mTOsy4eZlBWwASL42QAqLXlsd9Rb887ffp7FN2DUMMA=;
 b=bipb6tWwcXgPakPMmfI/DkkzxzBHcwHdR5jx342YRHDIl8AwLF2ks98FipQikrv5mj
 D/EeiLuURcdxPJlpeAfFTZojd3aLYXevR55rbZkwG0VDRJxrmVCxRYgd88F9+GEyY/Vi
 Lk1zhL0JJAEucE4PaBl+pxldRjccXaNOjIZ57KMcXMNaYm9JJe+8VU/Pt3N2ZShXeOVQ
 G9yyD1coIHpe7CzgXIiWw3kX8JJAZ075VR2m/7fejI7t1Vn7YEfks4U1lawpq1C8w6m5
 TvVAbbgz3R3hznRSxhI6JAMcjLZwDA1gt82kfIp209ztYjrlume1pxt5veVSnvUoK0K1
 cLPg==
X-Forwarded-Encrypted: i=1;
 AL+hErGGNfpPlnaqLKXqkI21vvvDvrrnryxii4IYNiTLH52BLJnC96e48Ex1/BSvm8R5OPwxvWRO891k9nU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/Q3JLFaZl9hCuIcMEDj2/cTjxqiRPD9V1Mj4wLfGNKQun2JU+m
 3GD9CTzXan0EIcXETPkySIMkfw+Fxzw9zMj2GAkNWH/89KI6WZh978U7
X-Gm-Gg: AZFdTZfewENuO8EdkK2hvMSaGyHQVrMEDYq1d3c76u48txTWltHZ5UAQGnRvdWLMq85
 pLL1PsvR0VsFqU6P6j4tJs6CmKlwuebDqLuwtGWfRL6RPJl9LeZNmR/2XHPS2RUFA8aPgYejJg0
 3jlLwcfZJ6pHCeiMTv1+og8edDhvaKDYxEG9JHX5WdL2AqIkJ6S10NdnAAmDHki8WB2GGK7UELu
 nVkMuPuSsRUB/HZOfa/dl0lcry5dTDCD3xuiq2t/LzX8eq4BnxP5BmPlKTmGEHzE4+Eg5bNrAef
 RY41LXD7Qu1Q0OsEJmAiDWVAntY2TKIu6Fv8a1WsMJJ6rS2by2eh8qEcVwRWYKEaCyUP4U0qHFU
 4yz3WVlOl2Uzdhb+/ivHP/gaF7Wr/JpDj4qrhG7oqyCmjByegL0azx2kyGGGztRABpEghiKSXcZ
 UnxYLIAE+6wrNmJmn4Q+LHL0cIs+zrumlVPcNzfNOTDLD3vkElvfHdxqABgNNSwoNe20Ld+8do1
 K7dKzCsKaeVNhGzwUEIRwaOvkuPpF++NDElwkfFfawg+3+yDpWAvMMPx9B+V9HYGG/fkK0mFNS2
 OELesWIys1xX/Rr8UiVoi8lWBUy/VaPi3SuEBeatFVLX9pF5s2sLZt2WSTewYsmu5sOqy3g9eSt
 TQ8ORSiQSlA==
X-Received: by 2002:a05:6512:b9a:b0:5c3:3776:a345 with SMTP id
 2adb3069b0e04-5c3861cd7eamr212788e87.61.1796364386084; 
 Thu, 03 Dec 2026 22:06:26 -0800 (PST)
Received: from xeon ([188.163.112.54]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c384aa35a4sm340857e87.69.2026.12.03.22.06.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 22:06:24 -0800 (PST)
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
Subject: [PATCH v8 0/4] mfd: aat2870: Convert to use OF bindings
Date: Fri,  4 Dec 2026 08:06:01 +0200
Message-ID: <20261204060605.20688-1-clamor95@gmail.com>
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
---

Svyatoslav Ryhel (4):
  dt-bindings: leds: Document Skyworks AAT2870
  backlight: aat2870: Derive brightness steps from max current
  mfd: aat2870: Convert to use OF bindings
  mfd: aat2870: Add support for VIN and IN-LDO power supplies

 .../bindings/leds/skyworks,aat2870.yaml       | 124 ++++++++++++++
 drivers/mfd/Kconfig                           |   1 -
 drivers/mfd/aat2870-core.c                    | 133 ++++-----------
 drivers/regulator/aat2870-regulator.c         | 160 ++++++++----------
 drivers/video/backlight/aat2870_bl.c          |  78 ++++-----
 include/linux/mfd/aat2870.h                   |  95 +----------
 6 files changed, 264 insertions(+), 327 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml

-- 
2.53.0

