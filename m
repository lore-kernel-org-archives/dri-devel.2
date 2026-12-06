Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A35606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 08:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vD0L/vVh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BC2A510E16A;
	Sun,  6 Dec 2026 08:10:30 +0000 (UTC)
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com
 [209.85.216.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7959710E16A
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 08:10:24 +0000 (UTC)
Received: by mail-pj1-f45.google.com with SMTP id
 98e67ed59e1d1-3b501791bb5so1133502a91.1
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 00:10:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796544624; x=1797149424; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=QCxal3LaxlydwMkgBFeGApwWM25r3u1qvZq9zZXVJaQ=;
 b=vD0L/vVhb+eABFdU5cTo+CKv7XdW1kVgt/UNsjIGSYK5s0g2uP4nbSl//FdOrOvjT1
 YqPvtVPPxgRDEFiHNXc+hee0eCK+3JiQ/53P5keNpVkk2bjwvh9Cl7ywN5IZ/2VsGpKP
 +FQHtN/ZuJ4rzilUJBL70kf6N2AwCqdmSAcUw4mdwCcIPw9c4lFkbui+7oGdxozt5I60
 lI0DgIefeCaCt/7lP/V2MWi2GrSDDVjknbmgsYsHkUZzmo92S1s1nrrl4b+Y5rBj8gVQ
 yuKDBj6YGE3e/dquU50gQvL0qkCJ+dg660mz6yI5XgU9fhH2kjZDMVNwPlnFsnJI2F+k
 1m9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796544624; x=1797149424;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QCxal3LaxlydwMkgBFeGApwWM25r3u1qvZq9zZXVJaQ=;
 b=xHgCQkI4VbBr/kobeIcm8ry01TBVNqEIXTT10upLFzt0iPEgLdphdvF0pFn9cqFEow
 9PXaLtsfy4Lk7vPhI+YMbfojpZnQwDnFWZfAD/CegHe9DNGBnAn0WnNMSVx1v7gMXO85
 l+Q1W9lib7JFsINiZOrbCJQEogBz40TfxEQL7hN4n9umCTlFrlVHYsk5A7cpgpYrvgpL
 5kTVsBw8k/XD82FyrMG7mE6WbMtJvNw/j/ciEyBQXRhO0bkdajzpp7E5731uUKNzOohI
 m+LukcNUqP81JH8LGn8Hvh0QMRyDkCJ/x0U6CozQ8s+XQfBthDios9Joti5rr2Dk2TKv
 QN6A==
X-Gm-Message-State: AB4q+uF2YAQXTD0w2SYWOWJntsCyEKePtnOcnH64OOrGq1kZNL72IVqN
 9SJC10uEFxhVqOcVbXNYiukV17OYw04esPvlYeFqw/K/Z+5/lIU1PVjMRgi1AWWl/B4=
X-Gm-Gg: AZFdTZdJBbB9m2ouHPtTqPAqLE9Rvu9VYPCQkN/Ahxvd0QxmQkc0wTbyOwqsME73Kta
 15nzqqF9eKFJfvtpJZd0jAjlu5rCK9xM+6byWcy8nx57rvO0+sBFntLUi7qFVP+I8SGtxKyPxwt
 1/ynvnGiyJAEOes/mFhIO/w2DZOXoA2+xWXLfdabHEBuEDaF12JuhA7ABqBQDGf+tAoxj8qkfPC
 U/2UCnukeZ0RjH1Fizy/ZbVW7SKaoaaOmOUj35XbdzuBZ4Zlvgrwlx3/Iqwzj4CsIRSDc/Jjbd9
 9Hu6DwwOu/oYFNQgk5GHOtFNwXMd+J3/LqDdVoOB5maX3zksSexYdbBn8QA2vrMVYkpiewtnAVM
 4t2wR985pUSlH+54pSgeJLpq2kYfFtfoTOfP0LMHAt9Q3Vyjt4sZjxn6AqQzIBJ1LJjKn73bToG
 9WXWAqPTEznZM0Ll6AXgHsCXQwYK4pv6IDcIXFfPGKPVI6+ZdWwhvJwaEJTQ97anHZnwmYAp/xg
 BdhYHIBvZvDoBLevhaW142xMbZzQDlLHXtpmjIKYIdpSVoAQgoxYqxKaz4NhgJZr59zwx7A4IMR
 EU9XS9qI7QiOY6E0n28AteYZQsnaV35seQzM1ZS2pLUsGrd9mgKKw0etuTdftLDwhPpdCjoeP62
 aI1xhu+myXVuMYR1I3MHNh2Psmn0+rBMztunPAwZH
X-Received: by 2002:a17:90b:4b86:b0:3ac:96a3:77d5 with SMTP id
 98e67ed59e1d1-3b5e06392f9mr5903100a91.36.1796544623821; 
 Sun, 06 Dec 2026 00:10:23 -0800 (PST)
Received: from hostname.tail4fb79.ts.net
 ([2401:7400:c804:b668:a144:150d:733a:5ba2])
 by smtp.googlemail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d78d88sm17613202a91.13.2026.12.06.00.10.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 00:10:23 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: Jie Feng <hjf3108@gmail.com>
Subject: [PATCH v4 0/4] drm: Add MacroSilicon MS912x/MS913x USB display support
Date: Sun,  6 Dec 2026 16:10:10 +0800
Message-ID: <20261206081017.109737-1-hjf3108@gmail.com>
X-Mailer: git-send-email 2.55.0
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jie Feng <hjf3108@gmail.com>

This series adds a DRM/KMS driver for MacroSilicon MS912x/MS913x
USB display adapters. These chips are commonly found in low-cost
USB to HDMI/VGA adapters.

Chip support:
- MS9120 to MS9125 (USB 2)
- MS9132 and MS9133 (USB 3)

The four patches add:
  1. XRGB8888-to-UYVY conversion helper.
  2. Register access and connector support.
  3. Atomic modesetting and USB framebuffer transfers.
  4. Kconfig, Makefile and MAINTAINERS integration.

The custom-timing support is based on MacroSilicon's GPLv2 Linux
driver.

Tested on USB to composite, VGA and HDMI adapters, covering both
USB 2 and USB 3 devices.

Patchwork: https://patchwork.kernel.org/series/1201949/

Changelog v4:
- Revert unintended changes in patch 1

Changelog v3:
- Replace the USB transfer worker and vmalloc frame buffers
  with eight URBs that send the frame in whole-row chunks using the
  DRM XRGB8888-to-UYVY helper. Send the frame trailer in its own URB.
- Clip damage to the visible source and use scanout-relative offsets.
- Align updates to whole UYVY pixel pairs.
- Let DRM core provide fallback modes when neither EDID nor firmware
  timings supply a mode.

Changelog v2:
- Reject custom timings with odd active widths for packed UYVY output.
- Mark only one timing as preferred
- Keep rects for UYVY conversion even width

Ho Jie Feng (4):
  drm/format-helper: Add XRGB8888 to UYVY conversion
  drm/ms91xx: Add register access and connector support
  drm/ms91xx: Add atomic modesetting and USB framebuffer transfers
  drm/ms91xx: Add Kconfig and Makefile integration

 MAINTAINERS                               |   7 +
 drivers/gpu/drm/Kconfig                   |   1 +
 drivers/gpu/drm/Makefile                  |   1 +
 drivers/gpu/drm/drm_format_helper.c       |  50 +++
 drivers/gpu/drm/drm_format_internal.h     |  19 +
 drivers/gpu/drm/ms91xx/Kconfig            |  13 +
 drivers/gpu/drm/ms91xx/Makefile           |   9 +
 drivers/gpu/drm/ms91xx/ms91xx.h           | 210 +++++++++
 drivers/gpu/drm/ms91xx/ms91xx_connector.c | 253 +++++++++++
 drivers/gpu/drm/ms91xx/ms91xx_drv.c       | 497 ++++++++++++++++++++++
 drivers/gpu/drm/ms91xx/ms91xx_registers.c | 393 +++++++++++++++++
 drivers/gpu/drm/ms91xx/ms91xx_transfer.c  | 257 +++++++++++
 include/drm/drm_format_helper.h           |   4 +
 13 files changed, 1714 insertions(+)
 create mode 100644 drivers/gpu/drm/ms91xx/Kconfig
 create mode 100644 drivers/gpu/drm/ms91xx/Makefile
 create mode 100644 drivers/gpu/drm/ms91xx/ms91xx.h
 create mode 100644 drivers/gpu/drm/ms91xx/ms91xx_connector.c
 create mode 100644 drivers/gpu/drm/ms91xx/ms91xx_drv.c
 create mode 100644 drivers/gpu/drm/ms91xx/ms91xx_registers.c
 create mode 100644 drivers/gpu/drm/ms91xx/ms91xx_transfer.c


base-commit: b5a1ab58fb6535064d79c26f3d53936e88769339
-- 
2.55.0

