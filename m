Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B8E606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:05:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vyktTGCY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3AAC310E727;
	Sun, 20 Dec 2026 11:04:30 +0000 (UTC)
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9743210F2EE
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 00:09:42 +0000 (UTC)
Received: by mail-dl1-f51.google.com with SMTP id
 a92af1059eb24-1b589050416so3189305c88.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 16:09:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797638982; x=1798243782; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=DB6vlTda/CNuf9EE3Wb20BBfr/Dzh+mp0mlh1kPhWSA=;
 b=vyktTGCY4lNO6fLG2Xc0+KISfEXUm2gMYDAc6q7tr+AJoUDbCqbPqtTOu8SXyF0Sc1
 j8fClVSNWA0gq4B4Ky7VcS/2cpCtGefW0qki1366kORBKzlB5VFnTQesI2hBC07WHubB
 oPMdqlDYiglw0HgViD22SMVrJvLmQ6q1ilqqT2ErLzUcOmFtsyWlf9vqw1Gt49EMyjAW
 US/qE+BJAiZlyLqcxPKvyxLyBFrjztTgkAC57fc8zYl1w8vvzXuFuZ4V8OZj528XjtTW
 QWlthON0FxjsDxWP+wSmYuRzDFcdaHWjmR2OwXB5K4gJYx5Qg30+YVsZbn+lag7TCHpk
 SrCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797638982; x=1798243782;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DB6vlTda/CNuf9EE3Wb20BBfr/Dzh+mp0mlh1kPhWSA=;
 b=NIS/aELBMU6xyumjjYtkcKX6riGDed5v54EAjNOo4XPGOH5IF0GLJqsbp3+IsNsV4p
 VRjg5bUbVdf8qMxjQ+zWdR/dytoVIGZZDs5Fqq9wkydxgMqPDhRcqTHT08tUIYw1n3dK
 kox9pXV1HiXiMw7LCIqyB9vQsWKPjZHWA9W6loXGxkSf4W7NsKYxFjzaZxBdNL0t/KSS
 RKSmYURAk3tn8YNaBHNRFis9qc+r0LIClhFeFp17+TekMaXn7vjFeNEWWPGglg/il33q
 YOYttOvMrZJHjbCFKbb9rChuIc+n+GNfvq7U4KGaiVRCbOn+UEkhfzsGJGpmdF2hfaKL
 yJ7g==
X-Forwarded-Encrypted: i=1;
 AL+hErFA77pQEOeWUaSC6veWuNQyX8fADywV7ihA0M4Z3SkM99lZNBgGAiyiuzYv4W9ZaqdTgLoOegB3mf4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGp0Lq1sVDzRW1E1W3cRQiBO/degKQAvB/EjwQVh5EElkoaeYUa
 jD4hOBAsu1WxljV14v/e+FPFachomJXG186I/rNYMTP9wiKF0s1sweFB
X-Gm-Gg: AZFdTZdJgcZqTMdqcMUCsni7J9fNH7VF/vVCBD/S+714Wh453KZtvXysbsU7eMdEtM7
 PDVKXcsp7vdeY9x1F5JNHbsgR1sPto97etH7cDHDO0VRtp0FGA3a5LI5QOQtsOAbevUgfMBnKkv
 eqPFVOLDQJHv6JiY7kNwSBHVeVf/GI8Dn8AZPTpBPYftkHS3fNU3jWzivqTA9zyOXf7qrDCZ/aL
 2ClO+QH9Z7YAxzoI16EOu6sTxoAbWsVngIMMUGIYz64GZ8B/BD05Se+cJtyHkipR3EhYNHqtmYD
 OSn/GekLpzbDefyrkTHXvNQDVWeBTS4XwxyQQPSb+y8A2YBkEq3DjjrxpN/TRV7+qQue8MiYmoO
 ZqvuYihYV7z5q9gdx/xi4vQSa2M354nx9L/Qy/v15ODUJjwFy/ovfUNF1IWPwxK8bu9096Gc4WA
 4jt0CoAbu0Ubj3bpzMY8XA1mwm4tNQ7Bt0A0AnVqxpegIRo1OrAnHXZMKlf5JXeWVcFmcy+uVo3
 WLR0z/qNjjcq7pQW5jBQHGHw7egI0rQ47A6mG8aLFxxXV+ptadm22Irsjq5VKOBqZ2OmW1rlOAY
 n8QM+6V9p890SqbZ5SZME4DAru2OToCU2wdhz3TSBR4PKpEPOJJfAr1DTJbl5xUnIki1UpMJfaH
 hNw9ZdX/mkTQ=
X-Received: by 2002:a05:7022:299:10b0:1b5:8f84:57c1 with SMTP id
 a92af1059eb24-1c1506ba29fmr330874c88.21.1797638981604; 
 Fri, 18 Dec 2026 16:09:41 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac0:1000:dd7::198:ee])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f6d75a8sm602382c88.9.2026.12.18.16.09.40
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 18 Dec 2026 16:09:41 -0800 (PST)
From: Clemens Zangl <clemens.zangl@gmail.com>
To: Helge Deller <deller@gmx.de>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Clemens Zangl <clemens.zangl@gmail.com>
Subject: [PATCH 0/2] fbdev: tdfxfb: Preserve strap bits when booting and
 enable Banshee
Date: Sat, 19 Dec 2026 09:09:22 +0900
Message-ID: <20261219000924.53230-1-clemens.zangl@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:04 +0000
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

Hello everyone,

I tested tdfxfb with a Voodoo Banshee (16 MiB SGRAM) as a secondary card
on a UEFI machine where the card's video BIOS does not run. Enabling the
existing BIOS OEM config table boot path for Banshee revealed that the
card was reported with 8 MiB of SGRAM instead of 16 MiB.

The reason is that the BIOS OEM config table does not carry the board's
hardware strap bits (physical resistors on the PCB), so writing the table
values directly overwrites the latched memory and PCI straps.

This two-patch series:
1) Preserves the hardware strap bits in DRAMINIT0, DRAMINIT1 and MISCINIT1
   when booting from the BIOS config table, and masks them when checking
   whether the card is already booted.
2) Enables BIOS-table booting for unbooted Voodoo Banshee cards.

Tested on real hardware (Voodoo Banshee PCI, 16 MiB SGRAM, Linux Mint x64,
kernel 6.14):
- Stock tdfxfb: card unbooted, /dev/fb1 readback mismatched.
- Patch 2 only: card booted, but detected VRAM dropped to 8192K.
- Both patches: card booted with full 16384K VRAM preserved, full 16 MiB
  /dev/fb1 write/readback passed, RGB565 output and fbcon on tty2 verified,
  and module reload no longer re-boots the already-initialized card.

Clemens Zangl (2):
  fbdev: tdfxfb: Keep the strap bits when booting a card
  fbdev: tdfxfb: Boot unbooted Banshee cards too

 drivers/video/fbdev/tdfxfb.c | 36 +++++++++++++++++++++++++++++-------
 include/video/tdfx.h         |  1 +
 2 files changed, 30 insertions(+), 7 deletions(-)

-- 
2.56.0
