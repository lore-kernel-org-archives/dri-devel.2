Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EBA3606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 08:02:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y3Fk+AXE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E308A10E10C;
	Sun,  6 Dec 2026 08:02:49 +0000 (UTC)
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com
 [209.85.210.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9011810E10C
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 08:02:43 +0000 (UTC)
Received: by mail-pf1-f176.google.com with SMTP id
 d2e1a72fcca58-8b2f59de176so1813137b3a.2
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 00:02:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796544163; x=1797148963; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=hLLk9gMZVyR3KQGmJbtZG7IJJwhzseQTWfTW7uOibRg=;
 b=Y3Fk+AXE7UxzqEuRk3fO91b16Nw7zQT+lupGSX7XtSkJVl2abJnIu7G2YV8j16EBHT
 brfKtIN5wU3PLNcMeHb2tzaZIS2abgMMVxfFuy4K916ySyMWZFygIoioHPZQVnSdHZxd
 TlPxK2n2nbNOA8PGWDBn4GKd+P9OuaCXkiMagnxNps8ITCgyrcegS3gzWzE4Zvw3zMmo
 1Z+oRlPZ0kBVhnFatnEyuPckoMYx3Tnc9Y/Nvtx+Mhh21y1nY3Qty6yNN3Vh8BnMb8iI
 NnfExFJl9UFJtFz4SK8jb/TLk+UJMqeCMPBLWJZXt3wSzKnURaxxK1ieg1oYT7Sj6P2Q
 L/OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796544163; x=1797148963;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hLLk9gMZVyR3KQGmJbtZG7IJJwhzseQTWfTW7uOibRg=;
 b=vG6nh7DtMpZcJyH1Niji3/cJYxid7pcIftQv83CKRLFU/hfl37/AGUAsQsv6A5LuTA
 IEvOHb//Z9CqUYTG/pohK//jJd1NYxopoBmGiTTI60BmQtRG71C8QiQK0RLGs/inNUMj
 HLpGhAvMXDZiVx8eFIDBQ7nAaBCbHUDMyq3DcRiGH8CPevWo2FDjseO5S/aSdc+f4DhF
 Dl8x7mcflHjT+XdJn6VxFVIa9CBy0tRnMsopgmIVwH5jxgvvbH/07jL8KzAElA9pk17F
 PG+9uE/V5p7wLNFtBTSdXCDJMbc2Evo0K87FBxX+frH/6NPIm7hi9kPgtq6sworiLvqs
 +I1w==
X-Gm-Message-State: AB4q+uHEqXBWGKdSaf9lZ+mqC/ncPRzgdX/+UKtsN1MXRgHxxM0B1EyY
 vuPaXQnQIw6BTwxHPcfzjRbZeqmUJxl5qbxNmFJa/SpF0yNmwbNxR3KcwLydef0TGUM=
X-Gm-Gg: AZFdTZeJftMXmduvJ+Gs29G1jp7TdID5MGrs02v8gcJLkur5sNcD5cs3c6tjNROO1MF
 /LFSxYLqMIiT4X0pA1FU6Ypjk4KiMrt21Bz44DcPnp8VJgrwv+3a+tjf+0+jek93dSzeDCqmiMK
 UtljOe75bzVGhry2C/JFo4LGuRPU3SdKrmbS0Gr4n+89MPgv/HZXLt//d/b4hG1ZrIahbuXW6Y6
 esU+IVnEBvVz8vMtCn99/Sar29NIqG2sv9ex8tDhluj5iEa71cwlgd+S7Ye4PHJtUjmvIH22Oim
 rwlSb6i7C0SvmeeSsJcddmHNex+Vf1ms9KVArFYgLW+SnY4yilq+rsONza/mmI5QMCg/a0Mnr8e
 7e6FySsjQ7beOOMraJY0+oTZrPGwonl8A1IVqf3gAhQCxrrvVMRRdu37GeMmmFf9NhwZ7a2RyqR
 CCSskYUP8ScAKaErlW11ueA9IWhklFMUwENFziCFXmzMzhz7NNkxZSHC/vkwAYzznYsJG/OLZjC
 A8Wv9ZG7FMq8CgJmhlO2m3nBS/q6RUxDWjRKr6sb/s6TuatGc2g96DO165eeM+iXYs4KdcyJApo
 sLB6iGttNTIdsEQuXwnVmHo3W0orEpMonEoMK4v+44cSI9DP7yhDSGTd0edSyebY+y2orXHg4Af
 I4v1o98jENCdgug3beFRRQicxvz86iKBKJJT9uLtB
X-Received: by 2002:a17:90b:3d8f:b0:3b7:e593:a377 with SMTP id
 98e67ed59e1d1-3b7e593a494mr1236898a91.28.1796544162939; 
 Sun, 06 Dec 2026 00:02:42 -0800 (PST)
Received: from hostname.tail4fb79.ts.net
 ([2401:7400:c804:b668:a144:150d:733a:5ba2])
 by smtp.googlemail.com with ESMTPSA id
 d2e1a72fcca58-8e0c77eab9esm723684b3a.11.2026.12.06.00.02.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 00:02:42 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: Jie Feng <hjf3108@gmail.com>
Subject: [PATCH v3 0/4] drm: Add MacroSilicon MS912x/MS913x USB display support
Date: Sun,  6 Dec 2026 16:02:22 +0800
Message-ID: <20261206080229.102629-1-hjf3108@gmail.com>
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

Changelog v3:
- Replace the USB transfer worker and vmalloc frame buffers
  with eight URBs that send the frame in whole-row chunks using the
  DRM XRGB8888-to-UYVY helper. Send the frame trailer in its own URB.
- Clip damage to the visible source and use scanout-relative offsets.
- Align updates to whole UYVY pixel pairs.
- Let DRM core provide fallback modes when neither EDID nor firmware
  timings supply a mode.

v2: https://patchwork.kernel.org/series/1201949/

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
 drivers/gpu/drm/drm_format_helper.c       | 102 +++--
 drivers/gpu/drm/drm_format_internal.h     |  19 +
 drivers/gpu/drm/ms91xx/Kconfig            |  13 +
 drivers/gpu/drm/ms91xx/Makefile           |   9 +
 drivers/gpu/drm/ms91xx/ms91xx.h           | 210 +++++++++
 drivers/gpu/drm/ms91xx/ms91xx_connector.c | 253 +++++++++++
 drivers/gpu/drm/ms91xx/ms91xx_drv.c       | 497 ++++++++++++++++++++++
 drivers/gpu/drm/ms91xx/ms91xx_registers.c | 393 +++++++++++++++++
 drivers/gpu/drm/ms91xx/ms91xx_transfer.c  | 257 +++++++++++
 include/drm/drm_format_helper.h           |   4 +
 13 files changed, 1740 insertions(+), 26 deletions(-)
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

