Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A68B60A2635
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:33:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jhxygbpi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B515B10EE7A;
	Tue, 22 Dec 2026 12:33:50 +0000 (UTC)
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com
 [209.85.221.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8F49D10E00E
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 12:33:44 +0000 (UTC)
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4ec860521d9so566021f8f.3
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 04:33:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797942823; x=1798547623; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=g3l5HPFAhlS6ldq/Og8NkGvVSy06/UATJd8X6XDhD58=;
 b=JhxygbpiGYiNJWsxJmB/MYui9hAdedBvihH8zksf8cWS0R0/L3LVYH8468d0UfJlXX
 jmhvjn7DXuK4XyyFj/Lf9rihdDZI3GjRzvGKXm0bkc9YlMVn65BwZukyQLbPLGYV5P3a
 QdF8+Gg8lnJzIZ8dNnVE0tpgJ2wBZvOiwT7cc3WS7uVlCMKF26WDOMdMrWBZaqxDVf4J
 9HpACM6cC3a8yOtk4rPAyK29tBMviJHWTAeKN+DUq9878hK3HcL6pZQIPD4cXEkY63pu
 RXQ1he4pX4bvaVulvnLpeTyYjkn9pbbvjm12RDfwMhgKxaO43JKRGr4jZt9lhsqGYfnp
 BLtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797942823; x=1798547623;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=g3l5HPFAhlS6ldq/Og8NkGvVSy06/UATJd8X6XDhD58=;
 b=iKqGWP6aDCF5xTKKi/cS+4PTODjmxOQzh/KMOlgBn78AJeBZx+qEZqIw2O2mr+k807
 iWIRjZwQ9JvhRJfRdxoHgtArTRQEt2k8cOUMJy+1l2bIyrMw2aO2UoZ1UDC7RHT0wzAp
 OV0g6lbrytDLLCAZ4QwjkuNq/aU+rGW4HuMcB9ajL/QLsJovHH9QmW+l3+Sf8NqGWCcd
 4NkGMwZld6hLFKWqNk5cP40paraVN9EXswgdD9MKJ73xUSnsE9dk9SAdUl6MqZc6As8I
 ZZR16zVXdA/hkyIb1bKGRFTIIJJ//ZFyCLEo1pqfgUh/NEXgUytMb7NuPuQWrJ2K8E3/
 3j+w==
X-Forwarded-Encrypted: i=1;
 AL+hErEYvItt6cQUxeOVWdIkDZ9xFjcHNt3oU1tuVuE04Ed+ZYF1CvZYUhUGmf+odczTFaXTseH5Sy3/oZg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG94YUYURlRLgYHq8defKSxRHcpmpSPqFDnLvzWMXLdsre5rVhK
 ihrySSd2YesHdBNmSklgW8qep1gbW5rpzPRrqavMtnpXBR3RETTTSs1e
X-Gm-Gg: AZFdTZdOUbPxlIF/ktLj5CJ/V/Fcn1AmQCfuh6c9agn8NQIYqWsAiu7pBjZ8SL6KIFf
 ecLjjRq2qwKeaVJXSZPIPQ9hUc5g94jWuP3yKQcUdBt7cst2rzVPpLR+6hfGdBN442R6G9oJRTC
 vMhEAZdYzEH9wMU72CXLAXFTrer+iLuj3kUs7Pq2sGxDza3d9wgqsXoWatsaVAD5xeGa1ZOM04+
 XBjfNBGlqvZAyNLP4pje6gOjYrko9WITRoZb+lQYKNoc8kvnSzQC171cQKdVw2Qv6NztRwQ6MN7
 F0QHEPsjZuqsihVa08xyi888o6uR4D1cFYbg9uTYJQwuh0e0JiNelzqkNbJxikHPFSEi0xGXo6/
 uPBGldc68tNe0DcNiji6E23CiIa2MwiSerEeUfVR31bFbjQ/2R4PJBepORTGDLP10RtGdDDIIZj
 ER7un6z+l137YzB8La5cLIFvcoS0A5cNrMFoBZywVSEmQuTIXj/OTX+neZsudHLmzuEEiVGTRpB
 B0vi8OMZ0Ij+oSHA/xLDMmLeby996fly+o0d90iMNqP+2vpORwM4W3OhGBjTNG3Rziyk7u118jp
 3ZQZl//EyKgRIlqdSIrY2fVrFAyMLpccMebFzbxfrUT7V9wEu0YFma9du4I5TJu7AxhCc7niGsd
 2sS4GIYL+3/YjxIFumSZG
X-Received: by 2002:a05:600d:650f:10b0:4bd:46dd:e66e with SMTP id
 5b1f17b1804b1-4bdcf85c5f1mr23763785e9.1.1797942822718; 
 Tue, 22 Dec 2026 04:33:42 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efa786d8b7sm18859168f8f.12.2026.12.22.04.33.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 04:33:42 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Sidong Yang <sidong.yang@furiosa.ai>,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v12 00/09] RK3568 NPU support for the rocket accelerator
Date: Tue, 22 Dec 2026 13:33:32 +0100
Message-Id: <20261222123341.89205-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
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

v12 of the RK3568 NPU support for the mainline rocket accelerator.

This series contains ONLY driver code (drivers/accel/rocket +
drivers/iommu); drivers do not depend on DTS. The dt-bindings and DTS
changes are split into a separate DT series ("[PATCH v12 00/05]
RK3568 NPU device tree support"), which this series does not depend
on: the driver matches rockchip,rk3568-rknn-core from its own OF
match table and simply does not probe until the DT nodes land.

Changes since v11 (sashiko review of v11, 2026-12-21):

- 03/09 now wires pc_data_amount_scale into the command-stream
  accounting together with the new rk3568 compatible, so the scale is
  always set before the compatible can be matched (bisectability);
  06/09 keeps only the RK3588 scale value.
- 04/09: rocket_device.c now includes <drm/drm_managed.h> itself and
  allocates the core array with drmm_kzalloc() (moved up from 07/09),
  so the drmm_mutex_init() calls introduced here are properly declared.
- 04/09: the hardirq handler does no MMIO while the core is off or
  resetting (a pending interrupt can fire from idle while the core is
  runtime-suspended; reading INTERRUPT_RAW_STATUS then aborts).  It
  returns IRQ_NONE when reset.pending or !pm_runtime_active(), and
  otherwise only reads INTERRUPT_RAW_STATUS; the INTERRUPT_MASK write
  lives in the threaded handler's job_lock section.  Found by on-board
  testing: without the pm_runtime_active() guard the first inference
  after autosuspend panicked with a synchronous external abort in
  rocket_job_irq_handler.
- 05/09: per-core vm_lock is now actually initialized
  (mutex_init() loop in rocket_device_init()); the array is zeroed by
  drmm_kzalloc() but a zeroed mutex is not an initialized one.
- 07/09 no longer touches rocket_device.c.
- 08/09: commit message corrected per Jiaxing Hu (2026-12-22):
  drm_gem_lock_reservations() returns -EINTR (not -ERESTARTSYS) on a
  pending signal, and the replay comes from drmIoctl() in libdrm, not
  the syscall layer. Code unchanged.

checkpatch: the whole series was run through scripts/checkpatch.pl
and scripts/checkpatch.pl --strict with 0 errors / 0 warnings (the
remaining "Unknown commit id" notes on Fixes: tags refer to commits
not in every tree and are ignorable).

Same base as v11 (v7.4-rc4; also applies cleanly on v7.4 final).

Verified on a Radxa ROCK 3B (RK3568, 8 GiB) with this exact series:
conv2d-cal int8 maxdiff=1 (computes),
MobileNetV1 int8 top1 match, 20x open/close of /dev/accel/accel0
after submits: 0 WARNING/BUG, no job timeouts, no BUS_ERROR.

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board; the
submit-error patch and the PC_DATA_AMOUNT / clock / IOMMU-compatible
changes are Jiaxing Hu's own work (Armbian build PR #11860).

Jiaxing Hu (1):
  accel: rocket: Return the error when a job of a submit fails

Midgy BALON (8):
  accel: rocket: Introduce per-SoC rocket_soc_data
  accel: rocket: Derive DMA width and core count from match data
  accel: rocket: Add RK3568 SoC support
  accel: rocket: Reset the NPU before detaching the IOMMU on timeout
  accel: rocket: Keep the IOMMU domain attached across jobs
  accel: rocket: Count the RK3568 command stream in single entries
  accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
  iommu: rockchip: Keep RK3568 NPU IOMMU page tables below 4 GiB

 drivers/accel/rocket/rocket_core.c   |  68 ++++++++++++++++-
 drivers/accel/rocket/rocket_core.h   |  26 +++++++
 drivers/accel/rocket/rocket_device.c |  33 ++++++---
 drivers/accel/rocket/rocket_device.h |   5 +-
 drivers/accel/rocket/rocket_drv.c    |  73 ++++++++++++++++--
 drivers/accel/rocket/rocket_drv.h    |   6 ++
 drivers/accel/rocket/rocket_gem.c    | 139 +++++++++++++++++++++++++++--------
 drivers/accel/rocket/rocket_job.c    | 106 ++++++++++++++++++++------
 drivers/iommu/rockchip-iommu.c       |  34 +++++++++
 9 files changed, 415 insertions(+), 75 deletions(-)

-- 
2.39.5

