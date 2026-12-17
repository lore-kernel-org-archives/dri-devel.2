Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51EC0606A69A
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 00:17:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4sHBg9F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D66B10EA65;
	Thu, 17 Dec 2026 00:17:45 +0000 (UTC)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 274BF10E42E
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 00:17:39 +0000 (UTC)
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bce42696e3so1967385e9.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797466657; x=1798071457; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sJpAs21bYDGJgptHchTG/T8gRtnoAzLOX0R2gjo7wH4=;
 b=F4sHBg9FdXqxyxOoOG9jr37WR6v993tazPOsGc1mSAxayqeDAIG0bJPR5NZfyioPAF
 vD4NiXtbb6cXpRe0en+26KaTMc0wac7wd501AjUgZPTtR7x3983gsfdJMmoZTBGg5PKQ
 EQafhP1ZZuaTIvHXsdDA4fICoqU3HdtgwE/9H/MXeDZAYhKi7OqPU5CYrroQyuz0Xthb
 iiv1my0uF2np7wy+4j9w+2W3KlBT6bvYG1BMSsr1j0auVO6+KxtQswOKikhwXHbv9kin
 dFey4GxW0ZfjBF76pCSR6EGaf4qiCAr6YvWRa0zjfWK2Ni/uSNSGIB4lrDiRFVqO8Mxo
 sOUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797466657; x=1798071457;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sJpAs21bYDGJgptHchTG/T8gRtnoAzLOX0R2gjo7wH4=;
 b=J4wjOwF8lXCyq9DWrOiiIhMtKJSuwH2fWFs7xKYWLkhBW7nGdJHajmml3BXlcbSENb
 FUWTjxS8lYLab6fnBesMNrMejEL4rhTQ6iKJ5vXp4fcC9Mkb+uB/83RCc8/DcIOhNsvM
 X405qH6xdBCgwst9TA4H0L4xCRopL5J06R9Z7l8oO93NyJNHUjk3aOkLF7m+Z3nyMBhp
 IFcix4scZPcjbSSoBZWxRGKFK2R4ChTgHHH92R0kEEq4fDk/AGLyfFiHFRIos0w/snzr
 fpuj/Ob+jNmhMRmJsiEaEsgJeGjQSSLMK405zUdS/ntDajv3FBPrUynVmT93GGcgRnIJ
 QHcQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEXhdfrbRsFXIC1tHBMECuhVBAKeJu6tcnT4WJ/27v+Vmn64SCv/1yjlDQyLgoSqDV+ehQIkbJ1OIQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG8O1+g6mBxUVoIgp7gP7kLj4R4S4aGXdkXAyXO7XB1sRFbP2qc
 r2rF0EL4u5YfCAMMk7CFPI95FAS/6TqbSArgeXDPTiOYvX9KswMZ7wEZ
X-Gm-Gg: AZFdTZe3MKSOfL5fEd25oNtNKUZXTqxcUPdUQWYuaoalDSFOuWSpqWlKOpgpYF7Tcf4
 TR/NflnF0UewDII4uaXnyKt7BWdsd8RF3uai3uK8q3RpuXlouhMesDjOYKwwrZhaJ2/uA5SvM4B
 cC/BGtliaVI5IaGOy+fU/BbUm/NDc9+uLgbEjsDKhvZUHxjt4f2tQIlQQMpvdJPk07mpXqZmeua
 Ea+PPCKWYHeipEsBITSTHqJ6KjQJl/EsS7tsroGXJV8Dg8HT0HmXd8T7vL5ZQZrHSxICRkrNVTD
 rlQm5HGMi3J/H+2cRZrVJ66X/siirTyO6aP4Y4V0iPFGtbPa9bgKKJZMaW69GVXxtr67yxf5y0D
 a6WbzvwzK3n2mm6xJ0yLNUsPOp34lxD6JKcc6MntEiR80l6d11DsoDX3qdHpJ3ZEJndO5aYqlcy
 o/ZiVvi0OcZ7gzsY+M4t44zT4rgb4PnHtLjoK0I+PqvvZ7Bh/NvLFn3lgot0C/q7w9wX8uOw1kw
 Bg9NzlMbEF5c1Dx/som82nHGEL63+trr3ZA65OWH6QEvFXBSE74gH5rAmCdLYJXiaNV+uvrHLWE
 EBj+zrloF9SHxYVwYV1PU/WWDCCjGem1Jo1TzjQU6aLDAGa/Lsiu+R/wmeP/VTG+kh8FgLi8YIt
 fEKoj75vkKOPbetHrrs5tTZPGiULvtEJL72nnct9LGNreiZ4=
X-Received: by 2002:a05:6000:1a89:b0:4a6:a704:4b72 with SMTP id
 ffacd0b85a97d-4ec1f0b5d2dmr172312f8f.35.1797466657192; 
 Wed, 16 Dec 2026 16:17:37 -0800 (PST)
Received: from debian.tailb81abf.ts.net
 ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 16:17:36 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v8 00/13] RK3568 NPU support for the rocket accelerator (RFC
 v8)
Date: Thu, 17 Dec 2026 01:17:22 +0100
Message-Id: <20261217001735.3242899-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216095343.2504526-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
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

RFC v8 of the RK3568 NPU support for the mainline rocket accelerator,
addressing the sashiko review of v7, same base (v7.4-rc4).

Patches are ordered by subsystem (dt-bindings, dts, accel driver, iommu) so
each maintainer can pick theirs; happy to split into separate series if
preferred.

Changes since v7 (series-id 20261216095343.2504526-1-midgy971@gmail.com):

- 02: CRU CLK_NPU is now assigned BEFORE SCMI_CLK_NPU (assigned-clock-rates
  are applied in order, and CLK_NPU is a writable mux, so writing it after
  the SCMI clock could reparent it away from its PVTPLL parent and clobber
  the firmware's configuration).
- 03: dropped regulator-boot-on from vdd_npu (the RK809 supports state
  readback; the rail is powered via pd_npu's domain-supply when the domain
  powers up).
- 08: the reset is now serialized against BO map/unmap with a new per-device
  reset_lock (held by rocket_reset() around rocket_core_reset() and by
  create_bo/gem_free around the pending check + iommu_map_sgtable()/
  iommu_unmap()), closing the TOCTOU between the reset.pending check and
  the IOMMU MMIO.
- 09: core->attached_vm is now protected by a per-core vm_lock across job
  run, reset, core fini and postclose (no more unsynchronized double-put);
  postclose skips cores with an in-flight job so we never detach mid-DMA;
  core_fini no longer disable_irq()s the shared line (unbalanced disable
  count), uses synchronize_irq() only, checks the PM reference and puts it
  synchronously.
- 11: the cores array is drmm-allocated now, so it stays valid while any fd
  is open (the reset-pending check and postclose loop were UAFs on unbind);
  comment wording fixed (without ZONE_DMA32, GFP_DMA32 maps to ZONE_NORMAL
  and the BUG_ON is drm_gem_get_pages()'s, not the allocator's).
- 12: only -ERESTARTSYS is remapped to -EAGAIN (the syscall layer
  auto-restarts it, replaying queued jobs); -EINTR is left as the standard
  retry contract.  Comment/message corrected accordingly; two-phase
  submit (panthor-style) noted as follow-up.
- 13: dropped the unneeded forward declarations and a stray blank line;
  of_match_device() picks the highest-specificity compatible (not the first
  table entry) -- comment and commit message fixed.

Verified on a Radxa ROCK 3B (RK3568, 8 GiB) with this series (branch v8), at
both the stock 200 MHz / 825 mV DT clock and a local 900 MHz / 1.0 V DT
(overclock is downstream-only, NOT part of this series):

- stock 200 MHz / 825 mV: conv2d-cal int8 maxdiff=1 (computes),
  MobileNetV1 int8 top1 match (class 550), maxdiff=1, exact=99.2% (122.6 ms
  end-to-end incl. delegate setup vs 157.2 ms CPU; pure inference 17.2 ms);
  20x open/close of /dev/accel/accel0 after submits: 0 WARNING/BUG in dmesg.
- 900 MHz / 1.0 V : identical correctness results; pure inference 5.6 ms
  (3.1x faster than at 200 MHz), 0 WARNING/BUG, ~46 C.
- No BUS_ERROR, no job timeouts in either configuration.

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board; the
submit-error patch and the PC_DATA_AMOUNT / clock / IOMMU-compatible
changes are Jiaxing Hu's own work (Armbian build PR #11860).


Midgy BALON (13):
  dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
  arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
  arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
  arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU compatible for the
    NPU MMU
  accel: rocket: Introduce per-SoC rocket_soc_data
  accel: rocket: Derive DMA width and core count from match data
  accel: rocket: Add RK3568 SoC support
  accel: rocket: Reset the NPU before detaching the IOMMU on timeout
  accel: rocket: Keep the IOMMU domain attached across jobs
  accel: rocket: Count the RK3568 command stream in single entries
  accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
  accel: rocket: Return the error when a job of a submit fails
  iommu: rockchip: Keep RK3568 v2 IOMMU page tables below 4 GiB

 .../npu/rockchip,rk3588-rknn-core.yaml        | 15 ++-
 .../boot/dts/rockchip/rk3568-rock-3b.dts      | 16 +++-
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 39 ++++++++
 drivers/accel/rocket/rocket_core.c            | 43 ++++++++-
 drivers/accel/rocket/rocket_core.h            | 26 ++++++
 drivers/accel/rocket/rocket_device.c          | 22 ++---
 drivers/accel/rocket/rocket_device.h          |  5 +-
 drivers/accel/rocket/rocket_drv.c             | 51 +++++++++-
 drivers/accel/rocket/rocket_drv.h             |  6 ++
 drivers/accel/rocket/rocket_gem.c             | 64 ++++++++++++-
 drivers/accel/rocket/rocket_job.c             | 92 +++++++++++++++----
 drivers/iommu/rockchip-iommu.c                | 28 +++++-
 12 files changed, 365 insertions(+), 42 deletions(-)

-- 
2.39.5

