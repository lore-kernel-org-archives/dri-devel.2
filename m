Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87684606A6A1
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:11:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vbtAGBgX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE4D11124B1;
	Wed, 16 Dec 2026 08:11:52 +0000 (UTC)
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com
 [209.85.221.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B6C9B1124C1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:11:46 +0000 (UTC)
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so1353825f8f.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797408705; x=1798013505; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=47ev454+Rurb3soRkteGQAYe+vWDd/NZX2wCfVQKEt0=;
 b=vbtAGBgX5VHfnKrbOhXWBbIYmyS/QhjqQ3H3aEX01zLZRd1c6OagrQcDsui77r7Gfq
 2Xefb2jvQCDWGEHBk9SOSJ9utaWotRUKsjrvgBWRuyy9eUVPRwgXgpVhWdau25PHxEjq
 Vf2LU1PT9BDJSX4jM0FA7SyFSMhYUrEXM2950OirGh//n32c8N1JtgJ1zG1X4b5acm8d
 lu75Y78GiIpGn8ZCD32nnKVUUJjIsS+/IeCbEbcNHJbXT/xs7Yb+ibgO/VRnr4gra2hL
 fYBmZoc5hA4ICcB711BcOk7xgku33SG4bf6Npj9Vb/AjCmbBEQ9AJIVs6Xq7s+7Y9FWV
 Tqkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797408705; x=1798013505;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=47ev454+Rurb3soRkteGQAYe+vWDd/NZX2wCfVQKEt0=;
 b=IfZTBQT5hm0agTAsYUIvAVLZe1glwHwfa7KFa4Drp6VCYAYducN2fRqra/jhT7XQE4
 7zJn1pPLTs3IG4rMePMwPmnHTY+z+VEQhHZAEy6T9IQvlVqTkNy8PSJnqe3Fq43Zv9cz
 REvmgGL5MTJ4nmYUC+NCN+ciWCzlQNWy+EoGURfid8KjmO/83bta3qX7kxO2fEdzboBN
 B0Sq3q7WEX6vt3ef9rby2nla5VR9D761+OZzrZmqC5bKSGEKNJj4VlhpEG4TVB+qqVrz
 ziHMxwjwmC7HcdsS5v2FkXOy8oBqY/AVRbBYkefQSzay7S/LvRtWrkLBxO3wu/4XvA5+
 8b+g==
X-Forwarded-Encrypted: i=1;
 AL+hErGOdUkUkw89y4e+Oi/4uk4rvdPmBEWFgwxuP3hZO07/dvDV//XieidA44hyWBHPJ9Al/bVcafI6Zxs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFXVw1Zc6PyVZ8AdbyVlz8HBxv6fG1IcTgvPT/gOjVbfHW6zSp7
 tjXp3JDrR70+HVDW6vytUJCh6QsOPd0Rlpo9C35qxIkNOmU88x0fn4j3
X-Gm-Gg: AZFdTZd0qUgWh+hWRMiHZjE9XzJsk/KHJcZuC4OzSP7AvGJeI8N6z+mUIYp1yxvVw5F
 LUKdVX2q3LQ0MrAZwJP+BZBVUY61PnsalDGS5HcQd92GMwoCseXTI+qSy41E6hbP9O/+oWXWQ3w
 xwIIXk1lMV4e9EBRbodvn0zHh2Zij675bbs0yC1DcCZR7J7f9sSalVZOfFTMsClKKJps+/pdoKL
 OcxNDD0ldiBI3cuPpzrQyDbTlAqRFiG1wE8eEdfsNoeKaH801BeZhtWam+vNYGmVGyq+I9/F/z8
 mU8UWrTa1QSBDWwyZBGFH3q5bpkWx3GNvUIwtzUzMmBqzzbi+/nGQ5kE2y/YVfw4GTB0fqix+Vg
 WTNplZ9mKS88z7WxPpZJDVjTYTSI+yeRpyKeqLv5xMKg1VH4s0qsgpVJSdZWlU+ZGHkZVxR0X02
 XiLamQvltK8JT6iTHj7XwqlPMIs6y3WWphwnFgh7tZBGVLGtZG83burrEkm/Ir9jyAXvgiAJEtT
 TlbUVSVNxqN31MZGnBdWsF/m0S+cXbcmXWuN8UJ2cvBe9Y2pwqvSr1pE5FMnQlIcFlxZlm61yyL
 f11YRpVoFGy/VA24Q7fYxT1uOQmr3k7BZok4KEeJKX/ArT6+HiiB5PdijAzw9ukFgSOKXPF6kjg
 JXnaSUigS55bxZQyUEVOR
X-Received: by 2002:a05:6000:2087:b0:4e4:5e8c:5270 with SMTP id
 ffacd0b85a97d-4ea7fc2c8e2mr2388948f8f.45.1797408704779; 
 Wed, 16 Dec 2026 00:11:44 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 00:11:44 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org,
 joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 chaoyi.chen@rock-chips.com, xxm@rock-chips.com, gahing@gahingwoo.com,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 00/13] RK3568 NPU support for the rocket accelerator (RFC v6)
Date: Wed, 16 Dec 2026 09:11:29 +0100
Message-Id: <20261216081143.2332759-1-midgy971@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Midgy BALON <midgy971@gmail.com>

RFC v6 of the RK3568 NPU support for the mainline rocket accelerator,
addressing the sashiko review of v5 and Chaoyi Chen's comments, rebased
onto v7.4-rc7 (no changes in the touched files since v7.4-rc4).

Patches are ordered by subsystem (dt-bindings, dts, accel driver, iommu) so
each maintainer can pick theirs; happy to split into separate series if
preferred.

Changes since v5 (series-id 20261215104332.1959585-1-midgy971@gmail.com):

- All split subject lines rejoined; checkpatch --strict clean.
- 08 (was 04): reset-before-detach comment shortened; carries
  Reviewed-by: Chaoyi Chen.
- 09 (was 05): the attached IOMMU domain is tracked via a refcounted
  struct rocket_vm * (attached_vm) instead of a raw iommu_domain *,
  with the kref taken after a successful iommu_attach_group() and
  dropped right after every iommu_detach_group() (domain switch, timeout
  reset, core fini), clearing the pointer at the same time including the
  error path.  This fixes a use-after-free when a client closes its DRM
  fd while its domain is still attached to a core (sashiko Critical),
  and the WARN_ON in rk_iommu_domain_free() from rocket_postclose.
- 11 (was 13): GEM create_bo reads dma_bits from the soc_data cached in
  struct rocket_device (refcounted with the DRM device) instead of the
  devm-allocated cores array, fixing a UAF on unbind while an fd is open.
- 10 (was 09): regcmd_count sanity check is scale-aware (PC_DATA_AMOUNT
  holds ceil(n/scale)-1; on RK3568 the limit is 16 bits, not 17).
- 07 (was 03, folding was-10): the probe-time 1 GHz clock kick is gone
  entirely; the compute clock rate is left to DT assigned-clocks and
  later devfreq, and the NPU works correctly at the assigned 200 MHz.
- 01-04: dt-bindings first, then dts; rockchip,pmu dropped (per Jonas
  Karlman); pd_npu in its own VD_NPU group with PCLK_NPU_PRE; CLK_NPU
  assigned 200 MHz; vdd_npu boot-on/min-825 mV disclosed +
  regulator-enable-ramp-delay; sram-supply and duplicate &power override
  removed (RK3568 has no NPU SRAM rail).
- 13 (was 14): per Simon Xue (via Chaoyi Chen), the RK3568 v2 IOMMU
  walkers are 32-bit for table fetches but PTEs can still carry a 40-bit
  PA, so only the page-table allocation is constrained: GFP_DMA32 with
  the 40-bit DMA mask kept.  Matched on the IOMMU node's own
  "rockchip,rk3568-iommu" compatible (covers RK3566 too).
- 07/10/12 carry Co-developed-by + Signed-off-by of Jiaxing Hu for the
  patches folded from his Armbian work (confirmed by him); 12 keeps
  him as author.
- 06 (was 02): probe bounds check uses rdev->max_cores; soc_data cached
  once in probe.

Verified on a Radxa ROCK 3B (RK3568, 8 GiB): conv2d-cal int8 maxdiff=1,
MobileNetV1 int8 top1 match class 550, maxdiff=1, exact=99.2%, ~129 ms NPU
vs ~156 ms CPU, 0 BUS_ERROR/timeouts, and no WARN_ON on fd close.

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board; the
submit-error patch and the PC_DATA_AMOUNT / clock / IOMMU-compatible
changes are Jiaxing Hu's own work (Armbian build PR #11860).

Jiaxing Hu (1):
      accel: rocket: Return the error when a job of a submit fails

Midgy BALON (12):
      the remaining 12 patches (see shortlog below)

 .../bindings/npu/rockchip,rk3588-rknn-core.yaml    | 21 ++++++-
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts    | 18 +++++-
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi      | 39 ++++++++++++
 drivers/accel/rocket/rocket_core.c                 | 16 ++++-
 drivers/accel/rocket/rocket_core.h                 | 22 +++++++
 drivers/accel/rocket/rocket_device.c               | 17 ++---
 drivers/accel/rocket/rocket_device.h               |  4 +-
 drivers/accel/rocket/rocket_drv.c                  | 28 ++++++++-
 drivers/accel/rocket/rocket_drv.h                  |  6 ++
 drivers/accel/rocket/rocket_gem.c                  | 23 +++++++
 drivers/accel/rocket/rocket_job.c                  | 72 +++++++++++++++++-----
 drivers/iommu/rockchip-iommu.c                     | 26 ++++++++
 12 files changed, 258 insertions(+), 34 deletions(-)
Midgy BALON (ceab4147f):
      iommu: rockchip: Keep RK3568 v2 IOMMU page tables below 4 GiB
Jiaxing Hu (dbb7275a7):
      accel: rocket: Return the error when a job of a submit fails
Midgy BALON (ed19f4456):
      accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
Midgy BALON (ff68c16cc):
      accel: rocket: Count the RK3568 command stream in single entries
Midgy BALON (c1ed03bd8):
      accel: rocket: Keep the IOMMU domain attached across jobs
Midgy BALON (3287c91aa):
      accel: rocket: Reset the NPU before detaching the IOMMU on timeout
Midgy BALON (097f1717d):
      accel: rocket: Add RK3568 SoC support
Midgy BALON (daacac5f6):
      accel: rocket: Derive DMA width and core count from match data
Midgy BALON (635fd3ada):
      accel: rocket: Introduce per-SoC rocket_soc_data
Midgy BALON (56a11a27f):
      arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU compatible for the NPU MMU
Midgy BALON (90c7c7285):
      arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Midgy BALON (4b1d74b49):
      arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Midgy BALON (30ffe6f2d):
      dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
