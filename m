Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 578FB606A682
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:44:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CLGmBL3w
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4425310FBE7;
	Tue,  8 Dec 2026 15:43:51 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4D1ED113224
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 00:51:28 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4c3f0acc1easo1040834f8f.0
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 16:51:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796431886; x=1797036686; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=rZVBUu02xCI2A5MRbkDCsA9sdab8qJGqW34+A5YOA7o=;
 b=CLGmBL3w/IvofJKL0YTUp75U+l/dXUFtrv6i0FCaDcDuRJUTI3VaxGP8sPfdENgVHj
 7BIG4XlEeRrSm1zJc0vEYzbgzFKDJ3NE9toyL2lIhdswYPYzUWJ+YGnEUzAIxORbscll
 BYB3wN5GcwCtF/09DhobK90ZBvnZs0O80KJCwgWyM2yTIxcofcDTBTTJDPGNixHKOFMd
 Uq3Bj8Tku3sPXr/AFQKvevQ46HNB6RgI3NE4dTRu/bWXmT/rhKsvANFf1O29Z3JP7CC6
 qGbsBKpkIQ70HCe5z1Rx7/BOuK1008JKPLJyB7N0N/yH7hTuIGqVPDcy+5nl20NsreW0
 FZBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796431886; x=1797036686;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rZVBUu02xCI2A5MRbkDCsA9sdab8qJGqW34+A5YOA7o=;
 b=KsrZH6/5CL1V/RzLiLb+zskwu1C0f4SKijdAhv+HCsiapTZa/nXY2H5jYrAGZss+Hd
 sVdfGt5dSoW6xN2KW3GZ1wWP0TRDEk4rupjwD00Z0dYRSl1h0gEVvpJ5xrln4/XCP1Zy
 fLSFjGySM2tnj/hysMZGFUA+iMouSp6+7A18bYN1fzpa4y0EE37Dv5w4hIzdwsPDA3xJ
 z15ZGl6DBZv+5UcC2p52vI48IbveFi8/PUyw9VN3GEBiglt8BEpyGLjwlEWo+EJhXxNJ
 2EPDo5TrpkvKDCw+nrPjHKaCANwnmKSluJpZ3bP69DOWvCBB5dWSBZNVgyLjSYfmb0ep
 r2Bg==
X-Forwarded-Encrypted: i=1;
 AL+hErF5CIRMkrNcRIKqZikFLIHQs1vuK2TJrd5mj7aim8MrEssfSnTHZQ77ojXBNahh4CulYsiaA7fr7m8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH/lo6CYKUAyb3k+eoOFyjP2FBtqUl6N4PjFujFbySNb/DkCK9q
 ROd000X0YjEBlbJhyytoVltPV8m+w2ltleVPxvudMQ3scFW4XnGpflSV
X-Gm-Gg: AZFdTZdxWiQMUXwwjfxAiAfCkYG2H8X7elR3Ou+rEFNe4bi83ZVKlefApTBfs2cEPSI
 v1DrY7wIRzJbuLjxkr+bmMYqw3Zz3dBU8K6cg8v8GcqUecAkr+pbCRx1kfwFJjzOaDd01WB2egk
 ah18D+QMfAo974z2NtbWxe1bQwbNdfucCmWBhpWEaa4WptdxefgUHgZOPu/Pw/NLmFQujQnRFqt
 prYbvkulIz56VqdEo0F47NunRCjATEihttRXG27n+5Z/cBCaS9/ofYH7xuUdyNJRAgXNw0BPr/d
 2zwZSkkzpuWF16RBehcdcM/3V6Ep5chgJp3J0KO2ImKSXx9eRzqPCYYNUYZZ3BkpWgwU7rIhawf
 X/QmT3Eq7OrUT67vcOD5MxOGA4vyVwkfNOnHVbM8OKRb8+1DdhuM7eXhOjc6m+N0YONVyrSNPej
 RdWud4hIVB7RtToNCNmT+YGmevDUUs5qsAy23SOrNumaTVo8kqIPlM0XkDlvmYQTma5kVUqIaDE
 58RaMAm3/wEHzi773WtSzMtdapt14I+Qk83Jl2UaRLcrcGYFQkMmV80yBuYJtd0Botf97j7dAsP
 6MeX4p6RtouA2MQSoMzPUMJd7t/U9zF3afDp1jSEnJ4qISnHtHoFKpUOQ64imxyspR/Jf8QoNk9
 Eu3rOLCGWz+1+cgxDdFvdj37QxT5HfNl394De8rQNxjB2emrwwrfa4gB3zLsYNEOElv1Mmv2ygo
 I8/wroLvCFBjlgM4HFSkBFaCL+
X-Received: by 2002:a05:6000:1886:b0:4bb:5041:67f5 with SMTP id
 ffacd0b85a97d-4d1dd3af7cbmr8518558f8f.0.1796431886256; 
 Fri, 04 Dec 2026 16:51:26 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::100a])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8d7csm8901839f8f.41.2026.12.04.16.51.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 16:51:25 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com
Cc: pavel@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 deller@gmx.de, griffin@kroah.com, junjie.cao@linux.dev,
 mitltlatltl@gmail.com, andreas@kemnade.info,
 dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org,
 devicetree@vger.kernel.org, linux-fbdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Luka Panio <lukapanio@gmail.com>
Subject: [PATCH v2 0/6] backlight: aw99706: Add Awinic AW99703 support
Date: Sat,  5 Dec 2026 01:51:12 +0100
Message-ID: <20261205005118.884885-1-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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

The Awinic AW99703 is a 3-channel WLED driver with an integrated boost
converter and 11-bit brightness control over I2C, used for the panel
backlight of the Nexphone (QCM6490).

As suggested on v1, this version adds the AW99703 to the existing aw99706
driver instead of adding a new one. The two chips share the programming
model but have different register maps, so the driver is first converted
to per-chip data. Following the binding review, the AW99703 binding uses
the standard led-sources and led-max-microamp properties, and the
AW99706 binding gains led-max-microamp as well, with the vendor
awinic,iled-max-microamp property deprecated but still read.

Patch 3 is a fix for the existing driver: the chip ID was read before
HWEN was asserted.

Andreas, your Kobo Clara 2e series [1] adds a separate aw99703 driver
and binding for the same chip. Hopefully we can settle  on 1 driver,
please test this driver and let me know if it works for you, or you
have any other ideas.

[1] https://lore.kernel.org/all/20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info/

Changes in v2:
- Add AW99703 support to the aw99706 driver instead of a new driver
- Drop the ramp, transition and mapping properties; use led-sources and
  led-max-microamp
- Add led-max-microamp to the AW99706 binding, deprecate
  awinic,iled-max-microamp and keep reading it as a fallback
- Read the brightness properties into u32 variables
- Assert HWEN before reading the chip ID and drop it again on probe failure
- Add optional vin-supply and label

Luka Panio (6):
  dt-bindings: leds: backlight: aw99706: Use standard led-max-microamp
  dt-bindings: leds: backlight: Add Awinic AW99703 backlight
  backlight: aw99706: Enable the chip before reading its ID
  backlight: aw99706: Introduce per-chip data
  backlight: aw99706: Support the led-max-microamp property
  backlight: aw99706: Add AW99703 support

 .../leds/backlight/awinic,aw99703.yaml        | 118 +++++
 .../leds/backlight/awinic,aw99706.yaml        |  10 +-
 MAINTAINERS                                   |   2 +
 drivers/video/backlight/Kconfig               |   6 +-
 drivers/video/backlight/aw99706.c             | 434 ++++++++++++++----
 5 files changed, 488 insertions(+), 82 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml


base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.55.0

