Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B2F606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:53:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cvtyje/D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 920CA11268A;
	Wed, 16 Dec 2026 09:53:52 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1336111267E
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:53:46 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bc1c346855so17500415e9.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 01:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797414824; x=1798019624; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=f4Zsl4jj/xbtwe0kiLnIG0RSbJdHVzAo3VxQtguq0LA=;
 b=Cvtyje/DhtgOiA3wR+7d8Rnx3b3+BImvKp8NKT9z26Ou6KcalN7P7NpM2jQy5TyS5x
 nvypFz5VrglDtMH564aJzfCGsuDIjrj/31CuZKh46tIBDNZYxqLGsABfZY9RZtYAAh1p
 QRVP/pRlzyaDSoHFePoYi0Vb4FZdLz1WharW+6IfZarjlizvMxj3XXYPx4nNjWizgDR2
 +yiPaQzBGEnm3h5ysUBcXyCnJNEUCjuBJeBfWlYRiCu/RSMM/Nv8sdOYKk/3cuDI4GuZ
 xQoyUR90WoxyP7SCGDGaY9UPHb9aen73srUamuRdyuIXG7XFCDuI2cp0lNfqufzMZGTA
 OITA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797414824; x=1798019624;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=f4Zsl4jj/xbtwe0kiLnIG0RSbJdHVzAo3VxQtguq0LA=;
 b=yVoai3qmqy2CGrEiciuFTuG+lKy8R8KWX4Z8S4JBrCG6jHN1s75KGE3gVLKUS+g+LY
 YOGmbDs4dgQq1DWk59C5fe1daR+9+2qRTp2e44PJUq6ojY8BMzsDDZwoLnCSszBrc2+z
 WRa5j+xi/IZtyU70uJEMhbZ6pnjn1geapKVOPXNnv/HFEd4ffdxE/yqAX0wPtp9aD56I
 VPqbM5Z/gHpu83eMkGbexwclJAORijOrVTMZkU10eeIEQSRzqkuOxpTRkB3y9E4c3FKT
 6bqnI8gQxVn7pctxaadKL+G+VUO8Mm6D4ansFjj50P2GX9QOoYjTjCV1s2ghQedR5XPX
 l9cA==
X-Forwarded-Encrypted: i=1;
 AL+hErFAGZ9zrwxVUTdICaRoiuXazSfDo0ETey3AqvFhUswqq0pX2y5TdmfMApHO/fKSfkABeSn3BVpLytU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEh4Tz+9gjk8BYXNLrIDpCeoI2VA6p8bmwDppR2tIewlzZmgMpZ
 pSD+nrZx/6zTokENPl4xuyR82yZYAfIVupE6eezL26dD+pcmYFFsnx0F
X-Gm-Gg: AZFdTZcGu/iVTfscYvTFRTy5fMUeYis+lB4/KBwsMXJRjwdaSyLJ8AEmaW81seKm2AZ
 cr5M058QzWNy/9gsF1nA40KssJNuYfFH7lfryh2itxN2ifgrK34CviU33lz4OueXr84dyWekBzh
 1ySI1wJNJaCFH17X9aQleAJxFcxqqxsSCw776xfVIVovdtI22oqhus1uc4r6wcHJSPOV5kh6kLc
 RZuKBe7TUx7b1+PAC1+DdW6G6hlrXuZvIKASwhpDr1wO2ii/BQzRuDrgDC/PGB/XnLopF/JDmKm
 sE7vbeXj5iWGIgRHCrxKpb0lahZwn+vtaI7AvIPZQ8PSyDwmrbHrFjf+/DADIX9oSEITmcC32zX
 4bY7/FotfmCI+gAld1dxigFgoU8F4cx77Rprmqa4ADiI0kt8BECHSauoRtKEeggRJT/BYQh4Q7b
 msEsZQatzqekRxF/NXvB7BOruBqfWt6Q4AwACv55LXkkrabypZFOvrey3LI/A3XkVGV5eHL2ckQ
 WG5WLhsGqBrzZN9UOV2uFhXQLamBTLXorTCVjdPLmVlVEZuBgF1MkYhRUaADglzamIG3HmSmDaH
 0+SJ/D8Tyi66mN0ZHGwzIG1fzH4hmkYvNHYGiI/RGMSLd2aX48HhLieTYDUaql359WszUnvM8Eu
 i+0dYUPEZZBO0ajnmqifq
X-Received: by 2002:a05:600c:470d:b0:4bc:1aec:987e with SMTP id
 5b1f17b1804b1-4bd936bde9bmr31410385e9.20.1797414824202; 
 Wed, 16 Dec 2026 01:53:44 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 01:53:43 -0800 (PST)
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
Subject: [PATCH 00/13] RK3568 NPU support for the rocket accelerator (RFC v7)
Date: Wed, 16 Dec 2026 10:53:30 +0100
Message-Id: <20261216095343.2504526-1-midgy971@gmail.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RFC v7 of the RK3568 NPU support for the mainline rocket accelerator,
addressing the sashiko review of v6, same base (v7.4-rc4).

Patches are ordered by subsystem (dt-bindings, dts, accel driver, iommu) so
each maintainer can pick theirs; happy to split into separate series if
preferred.

Changes since v6 (series-id 20261216081143.2332759-1-midgy971@gmail.com):

- 01: single if/then/else with "sram-supply: false" in the else branch
  instead of a second if + "not: required:".
- 03: regulator-enable-ramp-delay is an enable time in microseconds, not
  a slew rate like regulator-ramp-delay: set to 500 us (RK809 enable
  ramp) instead of copying the 6001 uV/us value, which added ~6 ms of
  synchronous latency on every PD_NPU power-on.  NPU phandle overrides
  moved into alphabetical order; trailing blank line at EOF removed.
- 08: rocket_core_reset() now runs with a runtime PM reference held, so
  autosuspend cannot gate the clocks while the reset lines are asserted,
  and rocket_ioctl_create_bo() fails with -EAGAIN while a reset is
  pending on any core, so a concurrent iommu_map_sgtable() cannot issue
  IOMMU MMIO while the AHB/AXI reset is asserted.
- 09: all detach sites go through the new rocket_core_detach_vm();
  rocket_core_fini() stops the scheduler first, then resumes the device
  (which also resumes the IOMMU through the device link), masks and
  synchronizes the IRQ and resets the core before detaching, so no DMA or
  IRQ can race the detach.  rocket_postclose() detaches the closing fd's
  VM from any core still holding it, so its page tables are not pinned
  until the next job on that core.  (The remaining sashiko notes on this
  patch -- the stall handshake now only happening on VM switch, and
  TLB zaps under IRQ-off on BO map/unmap -- are the inherent cost of
  keeping the domain attached and are left as-is.)
- 11: GFP_DMA32 requires CONFIG_ZONE_DMA32 (the page allocator BUG_ONs
  otherwise): fall back to GFP_DMA when only ZONE_DMA exists, and
  fail with -ENOMEM when the kernel has no low-memory zone at all.
- 12 (Jiaxing Hu's patch, kept as author with his Signed-off-by): map
  -EINTR/-ERESTARTSYS from drm_gem_lock_reservations() to -EAGAIN, so the
  DRM core does not restart the ioctl with unchanged parameters and
  replay the jobs already queued in the batch.
- 13: ops selection moved from a probe-time of_device_is_compatible()
  override to the match table: "rockchip,rk3576-iommu" and
  "rockchip,rk3588-iommu" are listed explicitly (plain v2 ops) ahead of
  "rockchip,rk3568-iommu" (GFP_DMA32 + 32-bit DMA mask), because the
  RK3576/RK3588 DT nodes list "rockchip,rk3568-iommu" as a fallback
  compatible and would otherwise have been downgraded too.  The RK3568
  DMA mask is 32 bits since the DTE address field is 32-bit; the PTEs
  themselves can still carry a 40-bit PA (rk_mk_pte_v2).

Verified on a Radxa ROCK 3B (RK3568, 8 GiB), booted as extlinux l19 with this
series (branch v7) plus the Ethernet PHY LED dtb pick: conv2d-cal int8 maxdiff=1
(computes), MobileNetV1 int8 top1 match (class 550), maxdiff=1, exact=99.2%,
122.5 ms NPU vs 156.6 ms CPU (single run incl. delegate setup; NPU clock is the
DT-assigned 200 MHz), 20x open/close of /dev/accel/accel0 after submits: 0
WARNING/BUG in dmesg, no BUS_ERROR, no job timeouts.

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board; the
submit-error patch and the PC_DATA_AMOUNT / clock / IOMMU-compatible
changes are Jiaxing Hu's own work (Armbian build PR #11860).

*** BLURB HERE ***
